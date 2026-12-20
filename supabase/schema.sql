-- =====================================================================
-- Good Ground Lawn Co. - booking database
-- Run once in a NEW Supabase project: Dashboard > SQL Editor > paste > Run.
-- Customers never read the bookings table directly. They can only:
--   1) see which time ranges are busy (no names or addresses), and
--   2) create a booking through a checked function.
-- Only logged-in admins listed in public.admins can read or update bookings.
-- =====================================================================

create extension if not exists btree_gist;

-- ---------- Tables ----------
create table if not exists public.bookings (
  id            uuid primary key default gen_random_uuid(),
  created_at    timestamptz not null default now(),
  booking_type  text not null check (booking_type in ('walkthrough', 'service', 'plan')),
  service       text,
  plan          text check (plan is null or plan in ('Essential', 'Signature', 'Estate')),
  start_at      timestamptz not null,
  end_at        timestamptz not null,
  status        text not null default 'pending'
                check (status in ('pending', 'confirmed', 'completed', 'cancelled', 'no_show')),
  name          text not null,
  phone         text not null,
  email         text,
  contact_pref  text,
  address       text not null,
  lot_size      text,
  notes         text,
  admin_notes   text,
  constraint valid_range check (end_at > start_at),
  -- One crew: no two active bookings may overlap in time.
  constraint no_overlap exclude using gist (tstzrange(start_at, end_at, '[)') with &&)
    where (status in ('pending', 'confirmed'))
);

create index if not exists bookings_start_idx on public.bookings (start_at);

create table if not exists public.admins (
  email text primary key
);

-- ---------- Row level security ----------
alter table public.bookings enable row level security;
alter table public.admins   enable row level security;

create or replace function public.is_admin()
returns boolean
language sql stable security definer set search_path = public
as $$
  select exists (select 1 from public.admins a where lower(a.email) = lower(auth.jwt() ->> 'email'));
$$;

drop policy if exists "admins read bookings" on public.bookings;
create policy "admins read bookings" on public.bookings
  for select to authenticated using (public.is_admin());

drop policy if exists "admins update bookings" on public.bookings;
create policy "admins update bookings" on public.bookings
  for update to authenticated using (public.is_admin()) with check (public.is_admin());

drop policy if exists "admins see own row" on public.admins;
create policy "admins see own row" on public.admins
  for select to authenticated using (lower(email) = lower(auth.jwt() ->> 'email'));

-- ---------- Public functions ----------
-- Busy time ranges only (no customer details), max 62 days per call.
create or replace function public.get_busy_slots(p_from timestamptz, p_to timestamptz)
returns table (start_at timestamptz, end_at timestamptz)
language sql stable security definer set search_path = public
as $$
  select b.start_at, b.end_at
  from public.bookings b
  where b.status in ('pending', 'confirmed')
    and b.start_at < p_to
    and b.end_at > p_from
    and p_to - p_from <= interval '62 days';
$$;

-- Create a booking with validation. Raises 'slot_taken' if the time overlaps.
create or replace function public.create_booking(p jsonb)
returns uuid
language plpgsql security definer set search_path = public
as $$
declare
  v_id    uuid;
  v_type  text        := p ->> 'booking_type';
  v_start timestamptz := (p ->> 'start_at')::timestamptz;
  v_end   timestamptz := (p ->> 'end_at')::timestamptz;
  v_phone text        := left(coalesce(p ->> 'phone', ''), 30);
begin
  if v_type not in ('walkthrough', 'service', 'plan') then
    raise exception 'invalid_type';
  end if;
  if coalesce(trim(p ->> 'name'), '') = ''
     or length(regexp_replace(v_phone, '\D', '', 'g')) < 10
     or length(coalesce(trim(p ->> 'address'), '')) < 5 then
    raise exception 'invalid_booking';
  end if;
  if v_start < now() or v_start > now() + interval '120 days'
     or v_end <= v_start or v_end - v_start > interval '8 hours' then
    raise exception 'invalid_time';
  end if;
  if (select count(*) from public.bookings
      where phone = v_phone and status = 'pending' and start_at > now()) >= 3 then
    raise exception 'too_many_pending';
  end if;

  insert into public.bookings
    (booking_type, service, plan, start_at, end_at, name, phone, email, contact_pref, address, lot_size, notes)
  values
    (v_type,
     left(p ->> 'service', 100),
     nullif(p ->> 'plan', ''),
     v_start, v_end,
     left(trim(p ->> 'name'), 120),
     v_phone,
     left(nullif(trim(p ->> 'email'), ''), 200),
     left(p ->> 'contact_pref', 20),
     left(trim(p ->> 'address'), 300),
     left(p ->> 'lot_size', 40),
     left(p ->> 'notes', 1000))
  returning id into v_id;

  return v_id;
exception
  when exclusion_violation then
    raise exception 'slot_taken';
end;
$$;

revoke all on function public.get_busy_slots(timestamptz, timestamptz) from public;
revoke all on function public.create_booking(jsonb) from public;
revoke all on function public.is_admin() from public;
grant execute on function public.get_busy_slots(timestamptz, timestamptz) to anon, authenticated;
grant execute on function public.create_booking(jsonb) to anon, authenticated;
grant execute on function public.is_admin() to authenticated;

-- ---------- Admin accounts ----------
-- 1) Dashboard > Authentication > Users > Add user (email + password) for each partner.
-- 2) Dashboard > Authentication > Sign In / Providers: turn OFF "Allow new users to sign up".
-- 3) Add each partner's email here, then run these lines:
-- insert into public.admins (email) values ('you@example.com');
-- insert into public.admins (email) values ('partner@example.com');

# Good Ground Lawn Co. website

Static site for GitHub Pages with online booking. No build step.

Live: https://eloraradianceco-art.github.io/goodgroundlawnco/

## Files

| File | What it is |
| --- | --- |
| `config.js` | **All settings**: business details, plan prices, booking hours and services. Edit this first. |
| `index.html` | Home page |
| `booking.html` | Online booking: walk-throughs, one-time services, plan starts |
| `admin.html` | Bookings dashboard for the two of you (works once Supabase is connected; hidden from Google) |
| `agreement.html` | Fill-and-sign service agreement for walk-throughs; makes a signed PDF on your device (hidden from Google) |
| `styles.css` | Shared look for every page |
| `supabase/schema.sql` | Database setup for when you move bookings to Supabase |
| `404.html`, `sitemap.xml`, `robots.txt` | Broken-link page and search engine files |

## 1. Edit your details (config.js)

- Name, phone, email, service areas.
- `cutPrice` and `cutFrom`: the single-cut price shown on the site ("Most yards $50-55 a cut", "cuts start at $45").
- `plans`: monthly prices and visits per year. The home page and booking page show both the monthly price and "about $X a visit".
- `formEndpoint`: your Formspree URL (see step 2). Quote forms and booking requests are emailed here.
- `showFoundingOffer`, `insured`: on/off switches.
- `booking`: hours, days closed, blackout dates, how far ahead people can book, and which one-time services are bookable (`available: true/false`).

Also update the `<title>` and description tags at the top of `index.html` and `booking.html` if the name changes.

## 2. Turn on email notifications (Formspree, free)

1. Create a free account at formspree.io and make a new form.
2. Paste the form URL into `formEndpoint` in `config.js`.

Until you do, the quote form and booking requests open the visitor's email app instead.

## 3. How booking works today ("request" mode)

- Customers choose a booking type, details, a day and a time, and their contact info.
- The request is emailed to you. You confirm by text or call, and add it to your own calendar.
- Taken times aren't hidden yet, because there's no database. Confirm before you commit.
- Sundays and the blackout dates in `config.js` are closed. Earliest booking is tomorrow.

## 4. Switching to Supabase (when you're ready)

This hides taken times, holds the slot instantly, and turns on `admin.html`.

1. Create a new Supabase project (for example `good-ground-lawn`).
2. Open **SQL Editor**, paste all of `supabase/schema.sql`, and run it.
3. **Authentication > Users > Add user**: create a login (email + password) for each partner.
4. **Authentication > Sign In / Providers**: turn off "Allow new users to sign up".
5. In the SQL Editor, add each partner's email to the admins list:
   `insert into public.admins (email) values ('you@example.com');`
6. **Project Settings > API**: copy the Project URL and the anon/publishable key.
7. In `config.js`, set `backend: "supabase"`, `supabaseUrl` and `supabaseAnonKey`. The anon key is safe in public code; the database rules only let visitors see busy times and create bookings.
8. Sign in at `/admin.html` to see, confirm, complete or cancel bookings and add private notes.

Keep `formEndpoint` set so you still get an email for every new booking.

## Signing agreements

Open `/agreement.html` on your phone or iPad at the walk-through (add it to your Home Screen). Fill it in, have the customer sign, sign it yourself, then text or email the PDF and save a copy. Nothing is stored on the website, so save the PDF before you leave the page. Offer a printed Notice of Cancellation too. If you change the terms, change them here and in the printable agreement doc.

## 5. Publishing changes

GitHub Pages redeploys automatically a minute after each commit to `main`. One-time setup: **Settings > Pages > Deploy from a branch > `main` / `(root)`**.

## 6. Custom domain (optional)

Buy a domain, add it in **Settings > Pages > Custom domain**, add GitHub's DNS records at your registrar, and enable HTTPS. Then update `siteUrl` in `config.js`, the canonical and `og:url` tags in `index.html` and `booking.html`, `sitemap.xml` and `robots.txt`.

## 7. After each update

When you change `styles.css` or `config.js`, bump the `?v=` number on their links in `index.html`, `booking.html` and `admin.html` (for example `?v=20270115`). That makes phones load the new files instead of an old saved copy.

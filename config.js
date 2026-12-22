/* ===========================================================
   GOOD GROUND LAWN CO. - SITE SETTINGS
   Edit this one file. Every page (home, booking, admin) reads it.
   =========================================================== */
window.CONFIG = {
  // ---- Business details ----
  name: "Good Ground Lawn Co.",
  phoneDisplay: "(228) 555-0123",
  phoneE164: "+12285550123",           // +1 then 10 digits, no spaces
  email: "hello@example.com",
  city: "Ocean Springs",
  state: "MS",
  timezone: "America/Chicago",
  areas: ["Ocean Springs", "Gulfport", "Biloxi", "D'Iberville", "Long Beach", "Gautier", "Vancleave"],
  siteUrl: "https://eloraradianceco-art.github.io/goodgroundlawnco/",

  // Formspree URL, e.g. "https://formspree.io/f/abcdwxyz".
  // Quote forms AND booking requests are emailed here. Blank = opens the visitor's email app.
  formEndpoint: "",

  showFoundingOffer: true,             // false when founding spots are full
  insured: false,                      // true once the liability policy is active

  // ---- Pricing (typical 1/4-acre lot) ----
  // Single-cut price range shown on the site. Local yards pay about $40-60 for mow, trim and blow.
  cutPrice: "$50-55",
  cutFrom: 45,                         // smallest lots
  // Monthly plan prices. visitsPerYear is used to show "about $X a visit" next to each plan.
  plans: {
    Essential: { price: 115, visitsPerYear: 26, summary: "Biweekly mow, trim, edge and blow" },
    Signature: { price: 215, visitsPerYear: 45, summary: "Weekly in season, bed weeding, shrub trims" },
    Estate:    { price: 295, visitsPerYear: 45, summary: "Signature plus monthly detailing and priority storm cleanup" }
  },

  // ---- Online booking ----
  booking: {
    // "request"  = customers pick a time; the request is emailed to you to confirm (works today, no database).
    // "supabase" = times are stored in Supabase, taken slots are hidden, and admin.html works.
    backend: "request",
    supabaseUrl: "",                   // e.g. "https://abcd1234.supabase.co"
    supabaseAnonKey: "",               // the project's public anon / publishable key (safe to put here)

    leadDays: 1,                       // earliest booking = tomorrow
    maxDaysOut: 30,                    // how far ahead customers can book
    closedWeekdays: [0],               // 0 = Sunday ... 6 = Saturday
    blackoutDates: ["2026-12-24", "2026-12-25", "2026-12-31", "2027-01-01"],  // YYYY-MM-DD

    types: {
      walkthrough: {
        label: "Free walk-through quote",
        blurb: "We walk your property, answer questions and give you an exact price. About 30 minutes.",
        duration: 30,                  // minutes
        range: { start: "08:00", end: "17:00", step: 30 }
      },
      service: {
        label: "One-time service",
        blurb: "Book a single visit. Final price is confirmed before we start.",
        duration: 120,
        starts: ["08:00", "10:00", "13:00", "15:00"],   // 2-hour arrival windows
        // Set available: false to hide a service until you're equipped for it.
        options: [
          { name: "Leaf cleanup and haul-off", available: true },
          { name: "Pine straw", available: true },
          { name: "Christmas light takedown", available: true },
          { name: "Spring Kickoff package", available: true },
          { name: "One-time cut", available: true },
          { name: "Pressure washing", available: false },
          { name: "Shrub and hedge pruning", available: false },
          { name: "Gutter cleaning", available: false },
          { name: "Storm debris cleanup", available: false }
        ]
      },
      plan: {
        label: "Start a plan",
        blurb: "Pick your plan and first service date. We confirm your price at the first visit.",
        duration: 240,
        starts: ["08:00", "13:00"]      // morning or afternoon first visit
      }
    }
  }
};

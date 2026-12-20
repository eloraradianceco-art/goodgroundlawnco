# Good Ground Lawn Co. website

A single-page static site for GitHub Pages. No build step and no dependencies.

## Files

| File | What it is |
| --- | --- |
| `index.html` | The whole site: content, styles and script |
| `404.html` | Shown for broken links |
| `sitemap.xml` | Tells Google which page to index |
| `robots.txt` | Points search engines to the sitemap |

## 1. Edit your details (5 minutes)

Open `index.html` and change these:

1. **The `CONFIG` block near the bottom.** Name, phone, email, service areas, site URL, form endpoint, and the `showFoundingOffer` and `insured` switches. The name, phone, email and areas on the whole page update from here.
2. **The `<head>` at the top.** Update `<title>`, `meta description`, `canonical` and `og:` tags if the name or URL changes. Search engines read these before the script runs.
3. **Prices.** Search for `$130`, `$215`, `$295` and `$45` if your pricing changes.
4. **Seasonal services.** Delete any service card you don't offer yet. Cards tagged "Booking now" are the ones available today.
5. **Insurance.** Leave `insured: false` until your liability policy is active, then set it to `true` to show the "Fully insured" badge.

The site URL is set to `https://eloraradianceco-art.github.io/goodgroundlawnco/` in `index.html` (canonical, `og:url`, `CONFIG.siteUrl`), `sitemap.xml` and `robots.txt`. If the repo name or domain changes, update all five spots.

## 2. Turn on the quote form (Formspree, free tier)

1. Create a free account at formspree.io and make a new form.
2. Copy the form URL (looks like `https://formspree.io/f/abcdwxyz`).
3. Paste it into `formEndpoint` in the `CONFIG` block.

Until you do, the form opens the visitor's email app with their answers filled in.

## 3. Publish on GitHub Pages (works from an iPad)

1. Repository: `eloraradianceco-art/goodgroundlawnco` (public). To change files later, open one, tap the pencil icon, edit, and commit.
2. Go to **Settings > Pages**. Under "Build and deployment", choose **Deploy from a branch**, branch `main`, folder `/ (root)`. Save.
3. In 1 to 2 minutes the site is live at `https://eloraradianceco-art.github.io/goodgroundlawnco/`.

## 4. Custom domain (optional, about $12/year)

1. Buy the domain (for example `goodgroundlawn.com`) from any registrar.
2. In **Settings > Pages > Custom domain**, enter it and save. GitHub creates a `CNAME` file.
3. At your registrar, add the DNS records GitHub shows you (four `A` records for the root domain and a `CNAME` for `www`).
4. Tick **Enforce HTTPS** once it's available.
5. Update `siteUrl`, the `canonical` and `og:url` tags, `sitemap.xml` and `robots.txt` to the new domain.

## 5. After launch

- Submit the sitemap in Google Search Console.
- Create a Google Business Profile and link it to the site.
- Add real before/after photos once you have them (put them in an `images/` folder and add a section).
- Update `lastmod` in `sitemap.xml` whenever you make a big content change.

# Daniel Efrem — Portfolio

A recruiter-friendly single-page portfolio for a computer science student, built with plain HTML,
CSS, and JavaScript. It uses a fixed left rail with a scrolling case-study column — the structure
that makes hiring portfolios easy to scan — styled with the Color Hunt palette
[`7b9268 · 9cb687 · f2f098 · fbf9ca`](https://colorhunt.co/palette/7b9268 9cb687 f2f098 fbf9ca):
moss, sage, butter, and cream on a deep-forest background.

## What's inside

```
.
├── index.html                 # portfolio
├── work.html                  # four project case studies
├── resume.html                # print-friendly résumé page
├── styles.css                 # design system + layout
├── script.js                  # reveals, cursor, clock, marquee helpers
├── og-image.png               # 1200×630 social preview
├── sitemap.xml                # homepage, work, and résumé
├── robots.txt                 # allows crawling, points to sitemap
└── scripts/generate-og.ps1    # regenerate og-image.png on Windows
```

## Preview locally

Open `index.html` directly, or serve the folder:

```bash
python -m http.server 8000
# then visit http://localhost:8000
```

A tiny server is better than double-clicking because the fonts and links behave exactly as they will online.

## Personalize

The content is sample copy. Search for these and replace them with your real details:

- `hello@danielefrem.dev`
- `github.com/Dannysudo-zoom`
- `linkedin.com/in/danielefrem`
- Project names (`Fernway`, `Lumen`, `Paper Trail`, `Sprout`) and their links
- Education / experience entries in `index.html` and `resume.html`

The name is already set to **Daniel Efrem** in the title, hero, footer, résumé, Open Graph tags,
and the `Person` structured-data block.

## Deploy to GitHub Pages

This repo is public and publishes straight from `main` — no build step, no Actions minutes.

1. Push to `main`.
2. In the repository: **Settings → Pages → Build and deployment → Source: Deploy from a branch**.
3. Choose branch `main` and folder `/ (root)`, then save.
4. The site publishes at `https://dannysudo-zoom.github.io/portfolio/`.

Canonical URLs, Open Graph tags, JSON-LD, `sitemap.xml`, and `robots.txt` already point at
`https://dannysudo-zoom.github.io/portfolio/`. If you rename the repo or move to a custom domain,
find-and-replace that base URL in `index.html`, `work.html`, `resume.html`, `sitemap.xml`,
`robots.txt`, `README.md`, and `scripts/generate-og.ps1`, then regenerate the social image.

### Custom domain

1. Add the domain in **Settings → Pages → Custom domain** and configure DNS as GitHub instructs.
2. Replace the `https://dannysudo-zoom.github.io/portfolio` base URL in the files above.
3. Commit the `CNAME` file GitHub creates in the repo root.

## Get it indexed by Google for “Daniel Efrem”

There is no switch that guarantees a #1 result, but these steps give Google everything it needs.
Indexing typically takes a few days to a few weeks.

### 1. Deploy to the final URL

Use the GitHub Pages URL or your custom domain, and keep it stable. Avoid publishing the same
content at multiple URLs; if you switch to a custom domain, redirect the old GitHub Pages URL.

### 2. Verify the site in Google Search Console

1. Open [Google Search Console](https://search.google.com/search-console) and add a **URL prefix**
   property using the exact deployed URL.
2. Choose **HTML tag** verification and copy only the `content="..."` value.
3. Copy the full `<meta name="google-site-verification" ...>` tag into the `<head>` of
   `index.html`.
4. Commit and push, then return to Search Console and click **Verify**.

For a custom domain, DNS verification is often easier and does not require a redeploy.

### 3. Submit the sitemap

In Search Console: **Indexing → Sitemaps**, enter `sitemap.xml` (or the full URL), and submit.
The file already lists the homepage, the work page, and the résumé page.

> **Project-site note:** crawlers only read `robots.txt` from the host root
> (`https://USERNAME.github.io/robots.txt`), not from `/REPO/`. The copy here is still useful
> on a custom domain or a `USERNAME.github.io` repository. For a project site, submit the
> sitemap directly in Search Console.

### 4. Request indexing

Use **URL Inspection** on the deployed homepage, then click **Request indexing**. Do the same for
`resume.html` if you want it indexed separately.

### 5. Strengthen the name association

- Put “Daniel Efrem” in your GitHub profile name and link to the portfolio from your bio.
- Do the same on LinkedIn, X, Bluesky, or anywhere else that uses your real name.
- Use the same name spelling everywhere (`Daniel Efrem`, not Dan or Danny) and link to the site.
- A custom domain such as `danielefrem.com` helps more than a shared `github.io` subdomain.

### Already included for SEO

- `<title>` and meta description containing the full name
- A visible “Daniel Efrem” line in the hero
- Canonical URL, Open Graph, and Twitter card tags
- `Person` JSON-LD structured data with `sameAs` links
- `sitemap.xml` with fresh `lastmod` on every deploy
- `robots.txt` pointing to the sitemap
- `index, follow` robots directive

## Regenerate the social image

On Windows:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/generate-og.ps1
```

It writes `og-image.png` (1200×630). Update the script if you change your name or tagline.

## Palette

| Token | Hex | Use |
| --- | --- | --- |
| Moss | `#7b9268` | buttons, accents, hovers |
| Sage | `#9cb687` | illustrations, project hover |
| Butter | `#f2f098` | ticker, highlights, contact accent |
| Cream | `#fbf9ca` | page background |
| Deep olive | `#536648` | accessible accent text, contact panel |

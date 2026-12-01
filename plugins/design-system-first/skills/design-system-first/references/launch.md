# Launch: SEO, structured data, sitemap, llms.txt, tracking

Step 9, after the pages are built. Everything here reads from **one page registry** in `@app/core`, so a new page shows up in metadata, the sitemap and `llms.txt` without extra work. It builds on the launch checklist and UTM rules of the existing 8848 website, adapted to the monorepo's App Router setup.

## Create if missing, extend if present

Check first (grep or list the paths below), then act. Never make a second copy of something that exists under another name: extend it.

| File | First launch (missing) | Every later page (present) |
| --- | --- | --- |
| `packages/core/src/types/index.ts` → `PageMeta` | add the interface | nothing |
| `packages/core/src/dataset/pages.ts` | create: `site` + `pages` registry | add the page's `meta` (one line) |
| `packages/core/src/dataset/<page>.ts` | — | add a `meta` block |
| `apps/web/src/seo/toMetadata.ts` | create the helper | nothing |
| `apps/web/app/layout.tsx` | add `metadataBase`, title template, defaults, site-wide JSON-LD | nothing |
| `apps/web/app/<route>/page.tsx` | — | `export const metadata = toMetadata(<page>.meta)` |
| `apps/web/src/seo/JsonLd.tsx` | create the shared component | use it for breadcrumb / FAQ JSON-LD on the page |
| `apps/web/app/sitemap.ts` | create, reading `pages` | nothing (updates itself) |
| `apps/web/app/robots.ts` | create (closed on non-production) | nothing |
| `apps/web/app/llms.txt/route.ts` | create, reading `pages` | nothing (updates itself) |
| `apps/web/app/opengraph-image.png`, `icon.png`, `apple-icon.png` | add from the brand assets | add `public/og/<page>.png` only if the page has its own |
| `apps/web/app/not-found.tsx`, `error.tsx` | create from existing sections | nothing |
| `apps/web/src/seo/redirects.ts` + `redirects()` in `next.config.ts` | create | add the old URL if the page replaces one |
| UTM hook in `@app/core` + optional UTM fields and honeypot in each lead schema | create | new lead forms use them |
| Consent banner + analytics loader | create in the app shell | add the page's key events if it has new CTAs or forms |
| `apps/web/.env.example` | add every variable below (the template has only `NEXT_PUBLIC_API_BASE_URL`) | add any new variable the page's feature needs |
| `apps/web/src/config/env.ts` | create: the one place that reads `process.env` | add the new variable there |

Report what was created and what was extended, so the PR shows it.

## Environment variables (`.env.example`)

Anything that differs between local, staging and production is an environment variable, never a hardcoded value. Claude creates or extends `apps/web/.env.example` whenever the launch step (or any feature) needs one.

```bash
# apps/web/.env.example — copy to apps/web/.env and fill in. Never commit .env.

# Backend (Frappe REST base; already used by app/providers.tsx)
NEXT_PUBLIC_API_BASE_URL=

# Site
NEXT_PUBLIC_SITE_URL=https://example.com      # production origin, no trailing slash; canonical URLs, sitemap, robots, llms.txt, OG
NEXT_PUBLIC_SITE_ENV=development              # development | staging | production; anything but production closes robots and adds noindex

# Analytics (leave empty to turn tracking off)
NEXT_PUBLIC_ANALYTICS_ID=                     # e.g. a GA4 measurement id

# Lead form spam protection (only once the real submit is live)
NEXT_PUBLIC_CAPTCHA_SITE_KEY=
CAPTCHA_SECRET_KEY=                           # server-only: no NEXT_PUBLIC_ prefix
```

Rules:
- **Placeholders only** in `.env.example` (empty, or an obvious `example.com`). Real values live in `apps/web/.env` locally and in the hosting provider's settings; `.env` stays gitignored (check `apps/web/.gitignore`).
- **One comment per variable**: what it is, an example format, and what happens when it's empty.
- **`NEXT_PUBLIC_` only for values the browser may see.** Secrets (captcha secret, CRM tokens) never get the prefix and are read only on the server.
- **One reader:** `apps/web/src/config/env.ts` reads `process.env` once and exports typed values with safe defaults (`siteUrl`, `isProduction`, `analyticsId`…). Components and SEO files import from it; nothing else touches `process.env`.
- **`@app/core` never reads env.** It stays platform-agnostic: the app shell passes values in (for example `siteUrl` into `toMetadata`, the sitemap and `llms.txt`).
- **Don't break the build when optional values are empty**: analytics off, captcha off. Only `NEXT_PUBLIC_SITE_URL` is required in production; warn clearly if it's missing there.
- Tell the developer which variables to fill in after the change, like the package install commands: they set the real values themselves.

## 1. Page meta in the design and the dataset

The design side owns the words; code only carries them.

- **Manifest:** each page lists `seo: { title, description, ogImage? }` and its `breadcrumb` (see [build-manifest.md](build-manifest.md)).
- **Canvas:** every image has real **alt text**; every page has exactly one `<h1>` (in its hero section) and headings in order.
- **Dataset:** each page dataset gets a `meta` block, and `packages/core/src/dataset/pages.ts` lists every page once:

```ts
// packages/core/src/types/index.ts
export interface PageMeta {
  path: string;            // '/product/reporting'
  title: string;           // ≤ 60 characters
  description: string;     // 120–160 characters, real copy from the design
  ogImage?: string;        // '/og/product-reporting.png'; falls back to the site default
  breadcrumb?: CtaLink[];  // Home › Product › Reporting
  changeFrequency?: 'weekly' | 'monthly' | 'yearly';
  priority?: number;       // 0–1
  noindex?: boolean;       // thank-you pages, drafts
}

// packages/core/src/dataset/pages.ts — the registry
export const site = { name: '<Site name>', defaultOgImage: '/og/default.png' }; // the URL comes from NEXT_PUBLIC_SITE_URL in the app shell
export const pages: PageMeta[] = [homePage.meta /* , featureReporting.meta, … */];
```

Never invent copy, ratings, prices or review counts for meta or structured data. Missing facts stay as `[TODO: …]` and block launch.

## 2. Metadata (every page)

- Root `apps/web/app/layout.tsx`: `metadataBase: new URL(siteUrl)` (from `config/env.ts`), a `title.template` (`'%s | <Brand>'`), the site default description, Open Graph and Twitter defaults, icons.
- Each page: `export const metadata = toMetadata(<page>.meta)`, with a small helper in the app shell (`apps/web/src/seo/toMetadata.ts`) that sets title, description, `alternates.canonical`, `openGraph` (title, description, url, image), `twitter` (`summary_large_image`) and `robots: { index: false }` when `noindex`.
- One page, one canonical URL; no duplicate titles or descriptions across pages.

## 3. Structured data (JSON-LD)

- One shared component in the app shell, `apps/web/src/seo/JsonLd.tsx`, renders `<script type="application/ld+json">`. Grep for an existing one before adding it; never inline JSON-LD per page.
- **Site-wide** (root layout): `Organization` (name, url, logo, sameAs) and `WebSite`.
- **Per page, as it fits:** `BreadcrumbList` from `meta.breadcrumb`; `FAQPage` from the page's FAQ section items; `SoftwareApplication` / `Product` for product pages only with real facts.
- Keep it minimal and true to what the page shows. Semantic HTML (one `<h1>`, heading order, meaningful link text) does the rest for crawlers and AI agents alike.

## 4. Sitemap and robots

- `apps/web/app/sitemap.ts` maps `pages` (minus `noindex`) to `{ url, lastModified, changeFrequency, priority }`. No hand-kept list.
- `apps/web/app/robots.ts` allows `/`, disallows drafts and thank-you routes, and points to `${siteUrl}/sitemap.xml` (`siteUrl` from `config/env.ts`). When `NEXT_PUBLIC_SITE_ENV` isn't `production` (local, staging, previews), it disallows everything and pages get `noindex`.

## 5. llms.txt

A plain-text map of the site for AI assistants, served at `/llms.txt`, built from the same registry so it never drifts.

- `apps/web/app/llms.txt/route.ts` returns `text/plain`: an `# <site name>` line, a one-paragraph `> summary`, then sections (`## Product`, `## Solutions`, `## Resources`, `## Company`) of `- [Title](absolute url): description` lines, grouped by the sitemap groups.
- Optional `/llms-full.txt`: the same list plus each page's main copy from its dataset, for assistants that want the content without crawling.
- Exclude `noindex` pages. Plain facts only, the same copy as the pages.

## 6. Social images and icons

- A default `apps/web/app/opengraph-image.png` (1200×630) and, where a page has `ogImage`, that file in `apps/web/public/og/`. Generated images (`opengraph-image.tsx`) are fine if they use the brand tokens.
- Favicon and app icons in `apps/web/app/` (`icon.png`, `apple-icon.png`), from the brand logo.

## 7. Error pages and redirects

- `apps/web/app/not-found.tsx` and `error.tsx`, built from existing sections (Header, a short message, a CTA back home, Footer). `not-found` returns 404.
- `redirects()` in `apps/web/next.config.ts` maps every old URL (the current site) to its new route with `permanent: true`, so rankings and shared links survive. Keep the list in one file (`apps/web/src/seo/redirects.ts`).

## 8. Forms: UTM and spam

- **UTM on every lead form** (the existing 8848 website's rule, carried over): capture `utm_source`, `utm_medium`, `utm_campaign`, `utm_content`, `utm_term`, plus `referrer` and the full page URL, once on landing, kept for the session, and sent with the submit. In the monorepo: a small store or hook in `@app/core` (e.g. `useAttribution()`), read by `UI-LeadForm` and merged into the `useSubmitLead` input, with the fields added to the lead schema as optional.
- **Spam:** a hidden honeypot field that must stay empty (checked in the schema), and a rate limit or captcha on the backend once the real submit is live.

## 9. Analytics and consent

- A consent banner before any non-essential tracking; tracking scripts load only after consent. The cookie policy page matches what is actually set.
- Track page views plus key events: `cta_click` (label, page), `lead_submit` (form, page), `lead_submit_error`.
- Load scripts with `next/script` (`afterInteractive` or `lazyOnload`), never blocking render.

## 10. Performance and accessibility pass

- Large images (heroes, screenshots) render through `next/image` in the app shell or a ui-web image atom that accepts a framework image component; the plain `<img>` in ui-web is for small, fixed assets like the logo. Every image has width, height and alt.
- Fonts through `next/font` (already set up). No layout shift from late-loading content.
- Run Lighthouse (or PageSpeed) on each page type at phone and desktop: aim for 90+ in Performance, Accessibility, Best Practices and SEO, and fix what it reports.
- Run an automated accessibility scan (axe) and a keyboard pass: every link, button, field and the menu reachable and visible on focus.

## Done when

- [ ] Every page has title, description, canonical and an OG image (own or default), from the registry.
- [ ] `apps/web/.env.example` lists every variable with a comment and placeholder; only `config/env.ts` reads `process.env`; staging is `noindex`.
- [ ] `Organization` + `WebSite` JSON-LD site-wide; breadcrumbs and FAQ JSON-LD where they apply.
- [ ] `/sitemap.xml`, `/robots.txt` and `/llms.txt` list exactly the indexable pages.
- [ ] `not-found` returns 404; every old URL redirects permanently.
- [ ] Lead forms send UTM fields and reject a filled honeypot.
- [ ] Tracking waits for consent; key events fire.
- [ ] Lighthouse 90+ and no axe errors on each page type, phone and desktop.

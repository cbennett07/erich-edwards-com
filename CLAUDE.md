# Erich Edwards Mortgage Broker Website

## Project Overview
Static website for Erich Edwards, mortgage broker in Branson, MO. Single-page site with calculator, reviews widget, mortgage guide, and contact info. Supports dark mode.

## Architecture
- **Hosting**: S3 bucket `erichedwards.com` → CloudFront distribution `E24IZ82JZT40L`
- **DNS**: Cloudflare (both `erichedwards.com` and `erich-edwards.com`)
- **Deploy**: GitHub Actions auto-deploys on push to `master` when `html/` changes
- **Repo**: `cbennett07/erich-edwards-com`

## Domain Setup
- `erichedwards.com` — primary domain, serves site
- `www.erichedwards.com` → 301 redirect to root (Cloudflare rule)
- `erich-edwards.com` → 301 redirect to erichedwards.com (Cloudflare rule)
- `www.erich-edwards.com` → 301 redirect to erichedwards.com (Cloudflare rule)

## Key Files
- `html/index.html` — entire site (single file, inline CSS/JS)
- `html/favicon.png` — 32x32 nested E logo
- `html/apple-touch-icon.png` — 180x180 nested E logo
- `html/og-image.png` — 1200x630 Open Graph image for link previews
- `html/sitemap.xml` — sitemap for search engines
- `html/robots.txt` — crawler directives
- `.github/workflows/deploy.yml` — auto-deploy workflow

## AWS
- **S3 bucket**: `erichedwards.com`
- **CloudFront distribution**: `E24IZ82JZT40L`
- **Deploy IAM user**: `erich-edwards-deploy` (scoped to S3 + CloudFront only)
- **Region**: us-east-1
- **Account**: 992382591649

## Calculator Details
- Insurance estimate: 0.4% of home price
- PMI: 0.5% of loan/year, auto-enabled for <20% down
- Interest rate stepper: 1/8 point (0.125%) increments
- Down payment stepper: 1% increments
- Property tax: area rate dropdown with custom rate option
- Donut chart: responsive canvas, scales to container width
- Amortization: CSV and XLSX (SheetJS) export
- SheetJS loaded from CDN: `cdn.sheetjs.com/xlsx-0.20.3`

## Dark Mode
- Toggle button (sun/moon SVG) in nav bar, grouped with hamburger in `.nav-actions` wrapper
- OS preference detection via `prefers-color-scheme` media query
- Manual override saved to `localStorage`, persists across sessions
- FOUC prevention: inline `<script>` in `<head>` sets `data-theme` before CSS renders
- `[data-theme="dark"]` overrides all CSS custom properties (navy, blue, gray, white, borders, shadows)
- Always-dark sections (hero, section-blue/guide, footer) have explicit overrides to stay dark in both modes
- Logo icon keeps original gradient in dark mode
- Canvas charts (`drawDonut()`, `drawChart()`) read theme via `isDark()` helper and adjust colors
- Additional CSS vars added: `--border`, `--border-light`, `--bg-input`

## Experience.com Reviews Widget
- Replaces static testimonials in About section
- Hidden in expandable drawer ("Show Client Reviews" button)
- Two widget instances preloaded: light (`SREBYDI7CeUqHqGA5yOr1g`) and dark (`aOVSB4rWqwlHC-DSgn5C7Q`)
- Loaded sequentially via id swap trick (widget script always targets `id='ss-custom-reviews-widget-root'`)
- Light loads first, after 2s the root id is renamed and dark widget loads into a new root
- Inactive widget kept off-screen (`position: absolute; left: -9999px`) to prevent re-render on theme toggle
- Negative margin crop hides widget header (rating summary, bar chart) since that data is shown in About section
- Crop values differ per theme and breakpoint (desktop vs mobile at 768px)
- `MutationObserver` watches the light widget's `textContent` for pattern `Review{X.XX}Ratings{NNN}Total` and dynamically updates the About section rating + review count + JSON-LD structured data
- API key: `wW5fdOnAg-Z7AVIrSVC5BbpdXFiefUaeyxxSf403ksZ9ONkrf2SF7KFqkiqjdmumYE7xhnk02i6zercl`
- Widget config (colors, review count) managed in Experience.com dashboard (`app.experience.com` under Reviews Management > Widgets)

## SEO
- Structured data: JSON-LD LocalBusiness schema
- Canonical URL set
- Google Search Console submitted
- OG meta tags for social sharing

## Mobile Notes
- Nav uses `position: fixed` with 16px top padding on mobile to handle Android Chrome address bar
- Donut chart scales proportionally using container width
- Hamburger menu items have 1px borders with full-area tap targets
- Theme toggle and hamburger grouped in `.nav-actions` flex container to stay docked right
- Email icons use inline SVGs (not Unicode) for cross-platform consistency
- Breakpoint: 768px

## Future: Multi-Page Breakout
- Considering splitting `index.html` into separate pages: Home/About, Mortgage Guide, Calculator, Reviews, Contact
- Goal: reduce single-file complexity, make site scalable for more content
- Approach: plain HTML (no build tools), separate .html files with shared CSS/JS extracted to own files
- Shared nav/footer duplicated across pages
- Contact info: brief version in footer on every page + dedicated contact page

## Business Info
- **Name**: Erich Edwards
- **Title**: Branch Manager & Mortgage Broker
- **NMLS#**: 264153
- **Phone**: 417-353-6823
- **Email**: info@erichedwards.com
- **Address**: 500 W. Main Street, Suite 205A, Branson, MO 65616
- **Rating**: Dynamic from Experience.com widget (fallback: 4.96/5, 753+ reviews)

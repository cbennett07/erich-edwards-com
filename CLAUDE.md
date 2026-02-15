# Erich Edwards Mortgage Broker Website

## Project Overview
Static website for Erich Edwards, mortgage broker in Branson, MO. Single-page site with calculator, testimonials, mortgage guide, and contact info.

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

## SEO
- Structured data: JSON-LD LocalBusiness schema
- Canonical URL set
- Google Search Console submitted
- OG meta tags for social sharing

## Mobile Notes
- Nav uses `position: fixed` with 16px top padding on mobile to handle Android Chrome address bar
- Donut chart scales proportionally using container width
- Hamburger menu items have 1px borders with full-area tap targets
- Breakpoint: 768px

## Business Info
- **Name**: Erich Edwards
- **Title**: Branch Manager & Mortgage Broker
- **NMLS#**: 264153
- **Phone**: 417-353-6823
- **Email**: info@erichedwards.com
- **Address**: 500 W. Main Street, Suite 205A, Branson, MO 65616
- **Rating**: 4.96/5 (753+ reviews)

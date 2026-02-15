# Erich Edwards — Mortgage Broker

Professional website for **Erich Edwards**, Branch Manager & Mortgage Broker based in Branson, MO. NMLS# 264153.

**Live site**: [erichedwards.com](https://erichedwards.com)

## Features

- **Mortgage Calculator** — Estimate monthly payments with interactive donut chart breakdown, amortization schedule, CSV/Excel export
- **Mortgage Guide** — 8-step accordion walkthrough of the mortgage process
- **Responsive Design** — Optimized for desktop, tablet, and mobile (Android & iOS)
- **SEO Optimized** — Structured data (JSON-LD), Open Graph meta tags, sitemap, canonical URL

## Tech Stack

| Layer | Technology |
|-------|-----------|
| **Frontend** | Single-page HTML/CSS/JS (no framework) |
| **Hosting** | AWS S3 (static site) |
| **CDN** | AWS CloudFront |
| **DNS** | Cloudflare |
| **CI/CD** | GitHub Actions (auto-deploy on push to `master`) |
| **Spreadsheet Export** | SheetJS (CDN) |

## Domains

| Domain | Behavior |
|--------|----------|
| `erichedwards.com` | Primary — serves the site |
| `www.erichedwards.com` | 301 redirect → `erichedwards.com` |
| `erich-edwards.com` | 301 redirect → `erichedwards.com` |
| `www.erich-edwards.com` | 301 redirect → `erichedwards.com` |

## Deployment

Pushes to `master` that modify files in `html/` automatically trigger a GitHub Actions workflow that:

1. Syncs `html/` to the S3 bucket
2. Invalidates the CloudFront cache

Manual deploys can be triggered from the **Actions** tab.

## Project Structure

```
html/
  index.html          # Entire site (inline CSS/JS)
  favicon.png         # 32x32 favicon
  apple-touch-icon.png # 180x180 iOS icon
  og-image.png        # 1200x630 Open Graph image
  sitemap.xml         # Search engine sitemap
  robots.txt          # Crawler directives
.github/
  workflows/
    deploy.yml        # Auto-deploy workflow
```

## Contact

- **Phone**: 417-353-6823
- **Email**: info@erichedwards.com
- **Office**: 500 W. Main Street, Suite 205A, Branson, MO 65616

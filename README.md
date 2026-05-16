# Raiser Energy Corporation — Solar Website

A complete multi-page marketing website for **RAISER Energy Corporation**, matching the layout and structure of the v0 solar reference site with full content across all sections.

## Open the site

Double-click `index.html` or run:

```powershell
Start-Process "C:\Users\ASUS\raiser-solar-website\index.html"
```

For local development with clean URLs, use any static server:

```powershell
npx --yes serve "C:\Users\ASUS\raiser-solar-website"
```

## Pages

| Section | Files |
|---------|--------|
| Home | `index.html` |
| About | `about/index.html`, `team.html`, `mission.html`, `vision.html` |
| Services | `services/index.html`, `installation.html`, `repair.html` |
| Products | `products/index.html`, `panels.html`, `battery.html`, `inverter.html` |
| Projects | `projects/index.html`, `gallery.html` |
| Offers | `offers/index.html` |
| Contact | `contact.html` |
| Auth | `login.html`, `register.html` |
| Dashboard | `dashboard/index.html`, `quotes.html`, `payments.html`, `settings.html`, `support.html` |

## Structure

- `css/styles.css` — Design system and components
- `js/layout.js` — Shared header, footer, CTA
- `js/main.js` — Mobile menu, filters, forms, dashboard nav
- `assets/logo.svg` — Raiser sunburst logo

## Notes

- Forms and login are **demo-only** (no backend). Connect your API when ready.
- Hero image loads from the v0 reference CDN; replace with your own in `index.html` if needed.

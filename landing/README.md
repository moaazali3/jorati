# Jor'ati (جرعتي) — landing page

Bilingual (Arabic-first, RTL / English) landing page for the Jor'ati Android medication-reminder app.
Built with **Next.js (App Router) + TypeScript**, exported as a **fully static site**: pre-rendered HTML/CSS with very little JavaScript (the waitlist form is the only interactive part).

| URL | Language |
|---|---|
| `/` | Arabic (default, RTL) |
| `/en/` | English (LTR) |

Why Next.js static export: real server-rendered HTML for SEO and fast first paint, per-language `<html lang dir>`, `hreflang`/canonical/Open Graph/sitemap built in, and the output is just files, so it can be served from the same ASP.NET backend you are building or from any static host.

## Run it

```bash
npm install
npm run dev          # http://localhost:3000
npm run build        # writes the static site to ./out
npm run typecheck
```

Requires Node 20+ (built and tested on Node 22).

## Before you publish

1. Copy `.env.example` to `.env.production` and set the real address:
   ```
   NEXT_PUBLIC_SITE_URL=https://your-domain.com
   ```
   It feeds canonical links, `hreflang`, the sitemap and Open Graph. `NEXT_PUBLIC_*` values are baked in at **build time**, so rebuild after changing them.
2. Edit `src/lib/site.ts`:
   - `playStoreUrl` — leave empty until the app is on Google Play (the page shows "Coming soon").
   - `githubUrl` — leave empty to hide the footer link.
3. Re-read the **"Where are we?"** section in `src/lib/content.ts` (`status.columns`). It must always match what the app really does today. The page deliberately makes no claim about encryption, caregiver follow-up or cloud sync, because those are not production-ready.
4. Replace the illustrative phone mock with real screenshots when the redesign is done (`src/components/PhoneMock.tsx`), or keep it; the caption already says it is illustrative.

## Deploy

### A) Inside your ASP.NET Core backend (same server)

Copy the contents of `out/` into the backend's `wwwroot/`, then:

```csharp
var app = builder.Build();

app.UseDefaultFiles();   // serves /en/ -> /en/index.html
app.UseStaticFiles();

app.MapGroup("/api");    // your API routes live under /api, so they never clash with the site
// ...
app.Run();
```

Cache hint: `_next/static/*` files are content-hashed, so they can be cached for a year; keep `index.html` files on a short cache.

### B) Any static host
Upload `out/` to Netlify, Cloudflare Pages, Vercel (static), S3 + CDN, Nginx... No server-side runtime is needed.

## Waitlist form

The page is the "notify me at launch" funnel while the app is unreleased.

- **No endpoint configured (default):** the form validates the email and opens a `mailto:` to the address in `src/lib/site.ts`. Nothing is stored anywhere.
- **With your backend:** set `NEXT_PUBLIC_WAITLIST_ENDPOINT` (e.g. `https://your-domain.com/api/waitlist`) and rebuild. The page sends:

```http
POST /api/waitlist
Content-Type: application/json

{ "email": "user@example.com", "lang": "ar", "source": "landing" }
```

Any `2xx` response shows the success message; anything else shows the error message. A hidden honeypot field blocks simple bots (the form silently does nothing if it is filled), but you should still validate and rate-limit on the server.

Minimal ASP.NET Core endpoint:

```csharp
app.MapPost("/api/waitlist", (WaitlistRequest r) =>
{
    if (!MailAddress.TryCreate(r.Email, out _)) return Results.BadRequest();
    // save r.Email (+ consent timestamp), de-duplicate, rate-limit by IP
    return Results.Ok();
});
public record WaitlistRequest(string Email, string Lang, string? Source);
```

If the API is on a different origin than the site, enable CORS for the site's origin only.
Privacy: the page promises the email is used only for the launch message. Keep that true, and add a short privacy page before collecting real emails in production.

## Where things are

```
src/lib/site.ts        site facts: URL, email, Play/GitHub links, waitlist endpoint
src/lib/content.ts     ALL copy, Arabic + English, in one typed file
src/lib/metadata.ts    SEO / Open Graph / hreflang
src/app/globals.css    design tokens (colours, radii, spacing) + all styles
src/app/(ar)/          Arabic root layout + page  -> /
src/app/(en)/en/       English root layout + page -> /en/
src/components/        Landing sections, phone mock, waitlist form, icons
public/brand/          logo mark + lockup (from the brand kit)
public/og.png          social preview image (1280x640)
```

To change a colour or radius, edit the variables at the top of `src/app/globals.css`. Dark mode follows the visitor's system setting.

## Quality notes

- Fonts are bundled (`@fontsource-variable/cairo`), no Google Fonts requests at runtime.
- Accessible by default: skip link, landmarks, visible focus rings, 56px touch targets, `prefers-reduced-motion` respected, form errors announced via `aria-live`, decorative phone mock hidden from screen readers.
- Checked in Chromium at 1440px and 390px, Arabic and English, light and dark: no horizontal scroll, no console errors.
- Not done yet: no analytics, no cookie banner (none is needed while there are no cookies/trackers), no privacy-policy page, no custom 404 design.

## License

Not decided yet. Add the license of your choice before making the repository public.

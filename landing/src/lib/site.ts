// Single place to edit site-wide facts. Empty strings hide the related UI.
export const SITE = {
  url: (process.env.NEXT_PUBLIC_SITE_URL || "http://jorati.runasp.net").replace(/\/$/, ""),
  email: "moaazali3@gmail.com",
  maker: "Foundwerks",
  year: 2026,
  // Fill these when they exist. While empty, the page shows "coming soon" / hides the link.
  playStoreUrl: "",
  githubUrl: "https://github.com/moaazali3/jorati",
  waitlistEndpoint: "/api/v1/waitlist",
} as const;

export type Lang = "ar" | "en";

export const PATHS: Record<Lang, string> = { ar: "/", en: "/en/" };

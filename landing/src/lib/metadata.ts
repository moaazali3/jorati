import type { Metadata, Viewport } from "next";
import { DICTS } from "./content";
import { PATHS, SITE, type Lang } from "./site";

export function buildMetadata(lang: Lang): Metadata {
  const t = DICTS[lang];
  const other: Lang = lang === "ar" ? "en" : "ar";
  return {
    metadataBase: new URL(SITE.url),
    title: t.meta.title,
    description: t.meta.description,
    alternates: {
      canonical: PATHS[lang],
      languages: { ar: PATHS.ar, en: PATHS.en, "x-default": PATHS.ar },
    },
    openGraph: {
      type: "website",
      siteName: t.brand,
      title: t.meta.title,
      description: t.meta.description,
      url: PATHS[lang],
      locale: t.meta.ogLocale,
      alternateLocale: [DICTS[other].meta.ogLocale],
      images: [{ url: "/og.png", width: 1280, height: 640, alt: `${t.brand} — ${t.brandAlt}` }],
    },
    twitter: {
      card: "summary_large_image",
      title: t.meta.title,
      description: t.meta.description,
      images: ["/og.png"],
    },
    icons: { apple: "/apple-touch-icon.png" },
  };
}

export const viewport: Viewport = {
  width: "device-width",
  initialScale: 1,
  themeColor: [
    { media: "(prefers-color-scheme: light)", color: "#005F49" },
    { media: "(prefers-color-scheme: dark)", color: "#0B211B" },
  ],
};

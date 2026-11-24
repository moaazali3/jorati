import type { MetadataRoute } from "next";
import { PATHS, SITE } from "@/lib/site";

export const dynamic = "force-static";

export default function sitemap(): MetadataRoute.Sitemap {
  const languages = { ar: SITE.url + PATHS.ar, en: SITE.url + PATHS.en };
  return [
    { url: SITE.url + PATHS.ar, changeFrequency: "monthly", priority: 1, alternates: { languages } },
    { url: SITE.url + PATHS.en, changeFrequency: "monthly", priority: 0.9, alternates: { languages } },
  ];
}

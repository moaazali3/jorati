import type { MetadataRoute } from "next";
import { PATHS, SITE } from "@/lib/site";

export const dynamic = "force-static";

export default function sitemap(): MetadataRoute.Sitemap {
  const languagesHome = { ar: SITE.url + PATHS.ar, en: SITE.url + PATHS.en };
  const languagesPrivacy = { ar: `${SITE.url}/privacy/`, en: `${SITE.url}/en/privacy/` };

  return [
    { url: SITE.url + PATHS.ar, changeFrequency: "monthly", priority: 1, alternates: { languages: languagesHome } },
    { url: SITE.url + PATHS.en, changeFrequency: "monthly", priority: 0.9, alternates: { languages: languagesHome } },
    { url: `${SITE.url}/privacy/`, changeFrequency: "yearly", priority: 0.5, alternates: { languages: languagesPrivacy } },
    { url: `${SITE.url}/en/privacy/`, changeFrequency: "yearly", priority: 0.5, alternates: { languages: languagesPrivacy } },
  ];
}

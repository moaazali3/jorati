import { DICTS } from "@/lib/content";
import { PrivacyView } from "@/components/PrivacyView";

export const metadata = {
  title: "Privacy Policy — Jor'ati",
  description: "Privacy policy for Jor'ati app and waitlist website.",
};

export default function PrivacyPageEn() {
  return <PrivacyView t={DICTS.en} />;
}

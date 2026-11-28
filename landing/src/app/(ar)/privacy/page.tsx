import { DICTS } from "@/lib/content";
import { PrivacyView } from "@/components/PrivacyView";

export const metadata = {
  title: "سياسة الخصوصية — جرعتي",
  description: "سياسة الخصوصية لتطبيق جرعتي وموقع قائمة الانتظار.",
};

export default function PrivacyPage() {
  return <PrivacyView t={DICTS.ar} />;
}

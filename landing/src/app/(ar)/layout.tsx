import "@fontsource-variable/noto-sans-arabic";
import "@fontsource-variable/noto-sans";
import "../globals.css";
import { buildMetadata, viewport as vp } from "@/lib/metadata";

export const metadata = buildMetadata("ar");
export const viewport = vp;

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="ar" dir="rtl">
      <body>{children}</body>
    </html>
  );
}

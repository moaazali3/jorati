import "@fontsource-variable/noto-sans";
import "@fontsource-variable/noto-sans-arabic";
import "../../globals.css";
import { buildMetadata, viewport as vp } from "@/lib/metadata";

export const metadata = buildMetadata("en");
export const viewport = vp;

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en" dir="ltr">
      <body>{children}</body>
    </html>
  );
}

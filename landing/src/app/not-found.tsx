import Image from "next/image";
import { DICTS } from "@/lib/content";
import "./globals.css";

export const metadata = {
  title: "404 — الصفحة غير موجودة / Page Not Found",
};

export default function NotFound() {
  const ar = DICTS.ar;
  const en = DICTS.en;

  return (
    <html lang="ar" dir="rtl">
      <body>
        <main
          className="section"
          style={{
            minHeight: "100vh",
            display: "grid",
            placeItems: "center",
            padding: "48px 24px",
          }}
        >
          <div
            className="container container--narrow card"
            style={{
              textAlign: "center",
              padding: "clamp(32px, 6vw, 64px) 24px",
            }}
          >
            <div style={{ display: "inline-block", marginBottom: "24px" }}>
              <Image src="/brand/mark.svg" alt="جرعتي" width={64} height={64} />
            </div>

            <p
              style={{
                fontSize: "3.5rem",
                fontWeight: 900,
                color: "var(--primary)",
                margin: "0 0 16px",
                lineHeight: 1,
              }}
            >
              404
            </p>

            {/* Arabic Section */}
            <div style={{ marginBottom: "36px" }}>
              <h1 style={{ fontSize: "1.75rem", marginBottom: "8px" }}>{ar.notFound.title}</h1>
              <p style={{ color: "var(--muted)", fontSize: "1.1rem", marginBottom: "20px" }}>{ar.notFound.lead}</p>
              <a href="/" className="btn btn--primary">
                {ar.notFound.backHome}
              </a>
            </div>

            <hr style={{ border: "none", borderTop: "1px solid var(--border-subtle)", margin: "32px 0" }} />

            {/* English Section */}
            <div dir="ltr">
              <h2 style={{ fontSize: "1.5rem", marginBottom: "8px" }}>{en.notFound.title}</h2>
              <p style={{ color: "var(--muted)", fontSize: "1rem", marginBottom: "20px" }}>{en.notFound.lead}</p>
              <a href="/en/" className="btn btn--ghost">
                {en.notFound.backHome}
              </a>
            </div>
          </div>
        </main>
      </body>
    </html>
  );
}

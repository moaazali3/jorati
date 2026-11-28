import Image from "next/image";
import type { Dict } from "@/lib/content";
import { PATHS, SITE, type Lang } from "@/lib/site";

export function PrivacyView({ t }: { t: Dict }) {
  const p = t.privacyPage;
  const other: Lang = t.lang === "ar" ? "en" : "ar";
  const homePath = PATHS[t.lang];
  const otherPrivacyPath = t.lang === "ar" ? "/en/privacy/" : "/privacy/";

  return (
    <>
      <header className="header">
        <div className="container header-inner">
          <a href={homePath} className="brand">
            <Image src="/brand/mark.svg" alt="" width={32} height={32} />
            <span>{t.brand}</span>
          </a>
          <div className="header-actions">
            <a href={otherPrivacyPath} className="btn btn--ghost" style={{ minHeight: "44px", padding: "0 18px" }}>
              {t.switchLang.short}
            </a>
            <a href={homePath} className="btn btn--primary" style={{ minHeight: "44px", padding: "0 20px" }}>
              {p.backHome}
            </a>
          </div>
        </div>
      </header>

      <main id="main" className="section">
        <div className="container container--narrow">
          <header className="section-head" style={{ marginBottom: "32px" }}>
            <h1 style={{ fontSize: "clamp(2rem, 5vw, 3rem)", marginBottom: "16px" }}>{p.title}</h1>
            <p className="section-lead">{p.lead}</p>
          </header>

          <div style={{ display: "grid", gap: "24px", marginBottom: "48px" }}>
            {p.sections.map((sec) => (
              <article key={sec.heading} className="card">
                <h2 style={{ fontSize: "1.35rem", marginBottom: "12px", color: "var(--ink)" }}>{sec.heading}</h2>
                <p style={{ color: "var(--muted)", lineHeight: "1.8", fontSize: "1.05rem" }}>{sec.body}</p>
              </article>
            ))}
          </div>

          <div style={{ textAlign: "center" }}>
            <a href={homePath} className="btn btn--primary">
              {p.backHome}
            </a>
          </div>
        </div>
      </main>

      <footer className="footer" style={{ marginTop: "64px" }}>
        <div className="container footer-inner">
          <div className="footer-brand">
            <Image src="/brand/mark.svg" alt="" width={36} height={36} />
            <div>
              <strong>{t.brand}</strong>
              <p>{t.footer.tagline}</p>
            </div>
          </div>
          <nav className="footer-links" aria-label="Footer">
            <a href={`mailto:${SITE.email}`}>{t.footer.contact}</a>
            {SITE.githubUrl ? (
              <a href={SITE.githubUrl} rel="noopener">
                {t.footer.github}
              </a>
            ) : null}
          </nav>
          <p className="footer-copy">
            © {SITE.year} {SITE.maker}. {t.footer.rights}.
          </p>
        </div>
      </footer>
    </>
  );
}

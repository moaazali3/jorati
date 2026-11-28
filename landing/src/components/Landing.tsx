import Image from "next/image";
import type { Dict } from "@/lib/content";
import { SITE, PATHS, type Lang } from "@/lib/site";
import { Icon, Check } from "./Icons";
import { Screenshots } from "./Screenshots";
import { WaitlistForm } from "./WaitlistForm";
import { CaregiverSection } from "./CaregiverSection";

function Header({ t }: { t: Dict }) {
  const other: Lang = t.lang === "ar" ? "en" : "ar";
  const links = [
    { href: "#features", label: t.nav.features },
    { href: "#caregiver", label: t.nav.caregiver },
    { href: "#how", label: t.nav.how },
    { href: "#status", label: t.nav.status },
    { href: "#faq", label: t.nav.faq },
  ];
  return (
    <header className="header">
      <div className="container header-inner">
        <a href="#top" className="brand" aria-label={t.brand}>
          <Image src="/brand/mark.svg" alt="" width={40} height={40} priority />
          <span className="brand-name">{t.brand}</span>
        </a>
        <nav className="nav" aria-label="Main">
          {links.map((l) => (
            <a key={l.href} href={l.href}>
              {l.label}
            </a>
          ))}
        </nav>
        <div className="header-actions">
          <a className="lang-switch" href={PATHS[other]} hrefLang={other} lang={other}>
            {t.switchLang.short}
          </a>
          <details className="menu">
            <summary aria-label={t.nav.menu}>
              <span className="menu-bars" aria-hidden="true" />
            </summary>
            <div className="menu-panel">
              {links.map((l) => (
                <a key={l.href} href={l.href}>
                  {l.label}
                </a>
              ))}
              <a href={PATHS[other]} hrefLang={other} lang={other}>
                {t.switchLang.label}
              </a>
            </div>
          </details>
        </div>
      </div>
    </header>
  );
}

function Hero({ t }: { t: Dict }) {
  return (
    <section className="hero" id="top">
      <div className="container hero-grid">
        <div className="hero-copy">
          <p className="badge">
            <span className="badge-dot" aria-hidden="true" />
            {t.hero.badge}
          </p>
          <h1>{t.hero.title}</h1>
          <p className="lead">{t.hero.lead}</p>
          <div className="cta-row">
            {SITE.playStoreUrl ? (
              <a href={SITE.playStoreUrl} className="btn btn--primary" rel="noopener">
                Google Play
              </a>
            ) : (
              <a href="#waitlist" className="btn btn--primary">
                {t.hero.ctaPrimary}
              </a>
            )}
            <a href="#how" className="btn btn--ghost">
              {t.hero.ctaSecondary}
            </a>
          </div>
          <p className="hero-note">{t.hero.note}</p>
        </div>
        <Screenshots t={t} />
      </div>
    </section>
  );
}

function Features({ t }: { t: Dict }) {
  return (
    <section className="section" id="features" aria-labelledby="features-title">
      <div className="container">
        <header className="section-head">
          <h2 id="features-title">{t.features.title}</h2>
          <p className="section-lead">{t.features.lead}</p>
        </header>
        <ul className="grid features">
          {t.features.items.map((f) => (
            <li key={f.title} className="card">
              <span className="card-icon">
                <Icon name={f.icon} />
              </span>
              <h3>{f.title}</h3>
              <p>{f.body}</p>
            </li>
          ))}
        </ul>
      </div>
    </section>
  );
}

function How({ t }: { t: Dict }) {
  return (
    <section className="section section--tint" id="how" aria-labelledby="how-title">
      <div className="container">
        <header className="section-head">
          <h2 id="how-title">{t.how.title}</h2>
        </header>
        <ol className="steps">
          {t.how.steps.map((s, i) => (
            <li key={s.title} className="step">
              <span className="step-num" aria-hidden="true">
                {new Intl.NumberFormat(t.lang === "ar" ? "ar-EG" : "en").format(i + 1)}
              </span>
              <div>
                <h3>{s.title}</h3>
                <p>{s.body}</p>
              </div>
            </li>
          ))}
        </ol>
      </div>
    </section>
  );
}

function Status({ t }: { t: Dict }) {
  return (
    <section className="section" id="status" aria-labelledby="status-title">
      <div className="container">
        <header className="section-head">
          <h2 id="status-title">{t.status.title}</h2>
          <p className="section-lead">{t.status.lead}</p>
        </header>
        <div className="grid status-grid">
          {t.status.columns.map((c) => (
            <div key={c.title} className={`status-col status-col--${c.tone}`}>
              <h3>{c.title}</h3>
              <ul>
                {c.items.map((it) => (
                  <li key={it}>
                    <span className="status-mark" aria-hidden="true">
                      {c.tone === "done" ? <Check size={14} /> : null}
                    </span>
                    <span>{it}</span>
                  </li>
                ))}
              </ul>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}

function Privacy({ t }: { t: Dict }) {
  return (
    <section className="section section--tint" aria-labelledby="privacy-title">
      <div className="container two-col">
        <div>
          <h2 id="privacy-title">{t.privacy.title}</h2>
          <p className="section-lead">{t.privacy.body}</p>
        </div>
        <aside className="notice" aria-labelledby="notice-title">
          <h3 id="notice-title">{t.privacy.disclaimerTitle}</h3>
          <p>{t.privacy.disclaimer}</p>
        </aside>
      </div>
    </section>
  );
}

function Waitlist({ t }: { t: Dict }) {
  return (
    <section className="section" id="waitlist" aria-labelledby="waitlist-title">
      <div className="container">
        <div className="cta-panel">
          <div className="cta-copy">
            <h2 id="waitlist-title">{t.waitlist.title}</h2>
            <p>{t.waitlist.lead}</p>
          </div>
          <WaitlistForm t={t} />
        </div>
      </div>
    </section>
  );
}

function Faq({ t }: { t: Dict }) {
  return (
    <section className="section" id="faq" aria-labelledby="faq-title">
      <div className="container container--narrow">
        <header className="section-head">
          <h2 id="faq-title">{t.faq.title}</h2>
        </header>
        <div className="faq">
          {t.faq.items.map((f) => (
            <details key={f.q}>
              <summary>{f.q}</summary>
              <p>{f.a}</p>
            </details>
          ))}
        </div>
      </div>
    </section>
  );
}

function Footer({ t }: { t: Dict }) {
  const other: Lang = t.lang === "ar" ? "en" : "ar";
  const privacyUrl = t.lang === "ar" ? "/privacy/" : "/en/privacy/";

  return (
    <footer className="footer">
      <div className="container footer-inner">
        <div className="footer-brand">
          <Image src="/brand/mark.svg" alt="" width={36} height={36} />
          <div>
            <strong>{t.brand}</strong>
            <p>{t.footer.tagline}</p>
          </div>
        </div>
        <nav className="footer-links" aria-label="Footer">
          <a href={privacyUrl}>{t.footer.privacy}</a>
          <a href={`mailto:${SITE.email}`}>{t.footer.contact}</a>
          {SITE.githubUrl ? (
            <a href={SITE.githubUrl} rel="noopener">
              {t.footer.github}
            </a>
          ) : null}
          <a href={PATHS[other]} className="footer-lang-switch">
            {t.switchLang.label}
          </a>
        </nav>
        <p className="footer-copy">
          © {SITE.year} {SITE.maker}. {t.footer.rights}.
        </p>
      </div>
    </footer>
  );
}

function JsonLd({ t }: { t: Dict }) {
  const data = {
    "@context": "https://schema.org",
    "@type": "SoftwareApplication",
    name: t.brand,
    alternateName: t.brandAlt,
    applicationCategory: "HealthApplication",
    operatingSystem: "Android",
    description: t.meta.description,
    inLanguage: t.lang,
    url: SITE.url + PATHS[t.lang],
    image: SITE.url + "/og.png",
    publisher: { "@type": "Organization", name: SITE.maker },
  };
  return <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(data) }} />;
}

export function Landing({ t }: { t: Dict }) {
  return (
    <>
      <a className="skip" href="#main">
        {t.nav.skip}
      </a>
      <Header t={t} />
      <main id="main">
        <Hero t={t} />
        <Features t={t} />
        <CaregiverSection t={t} />
        <How t={t} />
        <Status t={t} />
        <Privacy t={t} />
        <Waitlist t={t} />
        <Faq t={t} />
      </main>
      <Footer t={t} />
      <JsonLd t={t} />
    </>
  );
}

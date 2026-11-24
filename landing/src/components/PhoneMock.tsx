import type { Dict } from "@/lib/content";
import { Check } from "./Icons";

function Ring({ done, total }: { done: number; total: number }) {
  const r = 34;
  const c = 2 * Math.PI * r;
  return (
    <svg viewBox="0 0 88 88" width="88" height="88" className="mock-ring">
      {/* Fixed colours: the mock screen looks the same in light and dark mode */}
      <circle cx="44" cy="44" r={r} fill="none" stroke="#a7f3d0" strokeWidth="9" />
      <circle
        cx="44"
        cy="44"
        r={r}
        fill="none"
        stroke="#0f766e"
        strokeWidth="9"
        strokeLinecap="round"
        strokeDasharray={`${(c * done) / total} ${c}`}
        transform="rotate(-90 44 44)"
      />
    </svg>
  );
}

/** Pure HTML/CSS illustration of the app. Decorative: hidden from assistive tech. */
export function PhoneMock({ t }: { t: Dict }) {
  const m = t.mock;
  return (
    <figure className="phones">
      <div className="phones-stage" aria-hidden="true">
        <div className="phone phone--back">
          <div className="phone-notch" />
          <div className="mock-screen">
            <div className="mock-head">
              <strong>{m.today}</strong>
            </div>
            <div className="mock-progress">
              <Ring done={2} total={4} />
              <span>{m.progress}</span>
            </div>
            <ul className="mock-list">
              {m.items.map((it) => (
                <li key={it.name} className={`mock-item mock-item--${it.state}`}>
                  <span className="mock-dot">{it.state === "done" ? <Check size={14} /> : null}</span>
                  <span className="mock-item-main">
                    <b>{it.name}</b>
                    <small>{it.time}</small>
                  </span>
                  <span className="mock-chip">{it.stateLabel}</span>
                </li>
              ))}
            </ul>
          </div>
        </div>

        <div className="phone phone--front">
          <div className="phone-notch" />
          <div className="mock-screen mock-alarm">
            <div className="mock-alarm-ring">
              <svg viewBox="0 0 120 120" width="120" height="120">
                <circle cx="60" cy="60" r="50" fill="none" stroke="rgba(255,255,255,.25)" strokeWidth="10" />
                <circle cx="60" cy="60" r="50" fill="none" stroke="#fff" strokeWidth="10" strokeLinecap="round" strokeDasharray="236 314" transform="rotate(-90 60 60)" />
              </svg>
              <span>{m.time}</span>
            </div>
            <p className="mock-alarm-title">{m.alarmTitle}</p>
            <p className="mock-alarm-name">{m.alarmName}</p>
            <p className="mock-alarm-dose">{m.alarmDose}</p>
            <div className="mock-btn mock-btn--main">{m.taken}</div>
            <div className="mock-btn-row">
              <div className="mock-btn mock-btn--ghost">{m.snooze}</div>
              <div className="mock-btn mock-btn--ghost">{m.skip}</div>
            </div>
          </div>
        </div>
      </div>
      <figcaption className="phones-caption">{t.hero.mockNote}</figcaption>
    </figure>
  );
}

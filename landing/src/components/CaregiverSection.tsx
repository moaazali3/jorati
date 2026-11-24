"use client";

import { useState } from "react";
import type { Dict } from "@/lib/content";
import { Icon, Check } from "./Icons";

export function CaregiverSection({ t }: { t: Dict }) {
  const c = t.caregiver;
  const d = c.demo;
  const [takenOnBehalf, setTakenOnBehalf] = useState(false);

  return (
    <section className="section section--tint caregiver-section" id="caregiver" aria-labelledby="caregiver-title">
      <div className="container">
        <header className="section-head">
          <p className="badge">
            <span className="badge-dot" aria-hidden="true" />
            {c.badge}
          </p>
          <h2 id="caregiver-title">{c.title}</h2>
          <p className="section-lead">{c.lead}</p>
        </header>

        <div className="caregiver-layout">
          {/* 4 Pillars Explanation */}
          <div className="caregiver-pillars">
            {c.pillars.map((pillar) => (
              <div key={pillar.title} className="card caregiver-card">
                <span className="card-icon">
                  <Icon name={pillar.icon} />
                </span>
                <h3>{pillar.title}</h3>
                <p>{pillar.body}</p>
              </div>
            ))}
          </div>

          {/* Peace of Mind Live Mockup */}
          <div className="caregiver-demo-wrapper">
            <div className="caregiver-phone-frame" aria-label={d.title}>
              {/* Header */}
              <div className="caregiver-phone-head">
                <div className="caregiver-avatar" aria-hidden="true">
                  <Icon name="heart" size={20} />
                </div>
                <div className="caregiver-head-info">
                  <strong>{d.patientName}</strong>
                  <small>{d.patientRelation}</small>
                </div>
                <span className={`caregiver-status-chip ${takenOnBehalf ? "caregiver-status-chip--ok" : "caregiver-status-chip--alert"}`}>
                  {takenOnBehalf ? "✓ مستقر ومُطمئن" : d.statusTag}
                </span>
              </div>

              {/* Dose card */}
              <div className="caregiver-dose-box">
                <div className="caregiver-dose-top">
                  <div>
                    <h4 className="caregiver-med-name">{d.medName}</h4>
                    <p className="caregiver-med-dose">{d.medDose}</p>
                  </div>
                  <span className="caregiver-crit-badge">{d.criticalBadge}</span>
                </div>
                <p className="caregiver-event-summary">{d.summary}</p>
              </div>

              {/* Interaction Timeline */}
              <div className="caregiver-timeline-box">
                <h5 className="caregiver-timeline-title">{d.timelineTitle}</h5>
                <ul className="caregiver-timeline">
                  {d.timeline.map((item, idx) => (
                    <li key={idx} className={`caregiver-timeline-item caregiver-timeline-item--${item.state}`}>
                      <span className="timeline-dot" aria-hidden="true" />
                      <span className="timeline-time">{item.time}</span>
                      <span className="timeline-text">{item.text}</span>
                    </li>
                  ))}
                  {takenOnBehalf && (
                    <li className="caregiver-timeline-item caregiver-timeline-item--done">
                      <span className="timeline-dot" aria-hidden="true">
                        <Check size={12} />
                      </span>
                      <span className="timeline-time">الآن</span>
                      <span className="timeline-text">{d.takeOnBehalfDone}</span>
                    </li>
                  )}
                </ul>
              </div>

              {/* Quick Actions */}
              <div className="caregiver-actions">
                <a
                  href={`https://wa.me/?text=${encodeURIComponent(
                    t.lang === "ar"
                      ? "صباح الخير يا والدي، بطمن عليك.. هل أخدت جرعة دواء الضغط صباح اليوم؟"
                      : "Good morning! Just checking in to see if you took your morning blood pressure dose."
                  )}`}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="caregiver-btn caregiver-btn--whatsapp"
                >
                  <span className="wa-icon" aria-hidden="true">💬</span>
                  {d.whatsappAction}
                </a>

                <button
                  type="button"
                  className={`caregiver-btn ${takenOnBehalf ? "caregiver-btn--active" : "caregiver-btn--subtle"}`}
                  onClick={() => setTakenOnBehalf(!takenOnBehalf)}
                >
                  {takenOnBehalf ? `✓ ${d.takeOnBehalfDone}` : d.takeOnBehalfAction}
                </button>
              </div>

              <p className="caregiver-demo-note">{d.footerNote}</p>
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}

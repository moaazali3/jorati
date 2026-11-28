"use client";

import { useState } from "react";
import type { Dict } from "@/lib/content";
import { SITE } from "@/lib/site";

type State = "idle" | "sending" | "success" | "error" | "invalid";

const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/;

export function WaitlistForm({ t }: { t: Dict }) {
  const w = t.waitlist;
  const [state, setState] = useState<State>("idle");
  const [email, setEmail] = useState("");
  const hasEndpoint = SITE.waitlistEndpoint.length > 0;
  const mailto = `mailto:${SITE.email}?subject=${encodeURIComponent(w.mailtoSubject)}`;

  async function onSubmit(e: React.FormEvent<HTMLFormElement>) {
    e.preventDefault();
    const form = new FormData(e.currentTarget);
    if (form.get("website")) return; // honeypot: bots fill hidden fields
    const value = email.trim();
    if (!EMAIL_RE.test(value)) {
      setState("invalid");
      return;
    }
    if (!hasEndpoint) {
      window.location.href = mailto;
      return;
    }
    setState("sending");
    try {
      const res = await fetch(SITE.waitlistEndpoint, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ email: value, lang: t.lang, source: "landing" }),
      });
      if (!res.ok) throw new Error(String(res.status));
      setState("success");
      setEmail("");
    } catch {
      setState("error");
    }
  }

  return (
    <div className="waitlist-box">
      <form className="waitlist-form" onSubmit={onSubmit} noValidate>
        <label htmlFor="wl-email" className="waitlist-label">
          {w.label}
        </label>
        <div className="waitlist-row">
          <input
            id="wl-email"
            name="email"
            type="email"
            inputMode="email"
            autoComplete="email"
            dir="ltr"
            placeholder={w.placeholder}
            value={email}
            onChange={(e) => {
              setEmail(e.target.value);
              if (state !== "idle") setState("idle");
            }}
            aria-invalid={state === "invalid"}
            aria-describedby="wl-msg"
            className="input"
          />
          <input type="text" name="website" tabIndex={-1} autoComplete="off" aria-hidden="true" className="hp" />
          <button type="submit" className="btn btn--primary" disabled={state === "sending"}>
            {state === "sending" ? w.sending : w.button}
          </button>
        </div>
        <p id="wl-msg" className={`waitlist-msg waitlist-msg--${state}`} role="status" aria-live="polite">
          {state === "success" && w.success}
          {state === "error" && w.error}
          {state === "invalid" && w.invalid}
        </p>
      </form>
      <p className="waitlist-fine">
        {w.fine} {w.consentText}{" "}
        <a href={t.lang === "ar" ? "/privacy/" : "/en/privacy/"}>{w.privacyLinkText}</a>.{" "}
        <a href={mailto}>{w.mailtoText}</a>
      </p>
    </div>
  );
}

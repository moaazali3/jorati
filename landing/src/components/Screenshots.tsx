import Image from "next/image";
import type { Dict } from "@/lib/content";
import { screenshots } from "@/lib/screenshots";
import { PhoneMock } from "./PhoneMock";

export function Screenshots({ t }: { t: Dict }) {
  const isAr = t.lang === "ar";

  // When no real screenshots exist, render the illustrative mock
  if (screenshots.length === 0) {
    return <PhoneMock t={t} />;
  }

  return (
    <figure className="phones screenshots-container">
      <div className="phones-stage screenshots-stage">
        {screenshots.slice(0, 2).map((s, idx) => {
          const src = isAr ? s.pathAr : s.pathEn;
          const alt = isAr ? s.altAr : s.altEn;
          const isFront = idx === 0;

          return (
            <div
              key={s.id}
              className={`phone ${isFront ? "phone--front" : "phone--back"}`}
            >
              <div className="phone-notch" />
              <div className="phone-screen-frame">
                <Image
                  src={src}
                  alt={alt}
                  width={1080}
                  height={2340}
                  unoptimized
                  loading="lazy"
                  className="screenshot-img"
                />
              </div>
            </div>
          );
        })}
      </div>
      {screenshots[0] && (
        <figcaption className="phones-caption">
          {isAr ? screenshots[0].captionAr : screenshots[0].captionEn}
        </figcaption>
      )}
    </figure>
  );
}

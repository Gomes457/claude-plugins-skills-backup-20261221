import React from "react";
import { AbsoluteFill, interpolate, random, useCurrentFrame } from "remotion";
import { C, FONT, H, W } from "./theme";

export const Sunburst: React.FC<{ colors: string[] }> = ({ colors }) => {
  const frame = useCurrentFrame();
  const rays = 20;
  const r = 2400;
  const rot = (frame / 30) * 6;
  return (
    <AbsoluteFill style={{ background: colors[1] }}>
      <svg width={W} height={H} viewBox={`${-W / 2} ${-H / 2} ${W} ${H}`}>
        <g transform={`translate(0 120) rotate(${rot})`}>
          {Array.from({ length: rays }).map((_, i) => {
            const a0 = (i / rays) * 2 * Math.PI;
            const a1 = ((i + 0.5) / rays) * 2 * Math.PI;
            return <path key={i} d={`M0 0 L${Math.cos(a0) * r} ${Math.sin(a0) * r} L${Math.cos(a1) * r} ${Math.sin(a1) * r} Z`} fill={colors[0]} />;
          })}
        </g>
      </svg>
    </AbsoluteFill>
  );
};

export const TileField: React.FC = () => {
  const frame = useCurrentFrame();
  return (
    <AbsoluteFill style={{ background: `linear-gradient(${C.purple[0]}, ${C.purple[1]})` }}>
      {Array.from({ length: 28 }).map((_, i) => {
        const x = random(`tx${i}`) * W;
        const y = ((random(`ty${i}`) * H - frame * (1 + random(`ts${i}`) * 2)) % H + H) % H;
        return (
          <div key={i} style={{ position: "absolute", left: x, top: y, width: 54, height: 54, borderRadius: 10, background: C.tilePurple, opacity: 0.55, transform: `rotate(${random(`tr${i}`) * 40 - 20}deg)`, display: "flex", alignItems: "center", justifyContent: "center", fontFamily: FONT, fontWeight: 900, fontSize: 32, color: "#B8A8F0" }}>
            {i % 2 ? "A" : "B"}
          </div>
        );
      })}
    </AbsoluteFill>
  );
};

// `at` = cut frame (absolute); covers the screen exactly on the cut
export const StripeWipe: React.FC<{ at: number }> = ({ at }) => {
  const frame = useCurrentFrame();
  if (frame < at - 10 || frame > at + 8) return null;
  const x = interpolate(frame, [at - 10, at, at + 8], [-3200, -900, 1300]);
  const band = 620;
  return (
    <AbsoluteFill style={{ overflow: "hidden" }}>
      <div style={{ position: "absolute", left: x, top: -400, height: H + 800, display: "flex", transform: "skewX(-20deg)" }}>
        {[C.navy, C.coin, C.red, C.navy].map((c, i) => (
          <div key={i} style={{ width: i === 3 ? 1400 : band, height: "100%", background: c }} />
        ))}
      </div>
    </AbsoluteFill>
  );
};

export const Flash: React.FC<{ at: number }> = ({ at }) => {
  const frame = useCurrentFrame();
  const o = interpolate(frame, [at - 2, at, at + 3], [0, 1, 0], { extrapolateLeft: "clamp", extrapolateRight: "clamp" });
  return o > 0 ? <AbsoluteFill style={{ background: "#fff", opacity: o }} /> : null;
};

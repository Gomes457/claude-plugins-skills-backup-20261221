import React from "react";
import { useCurrentFrame } from "remotion";
import { pop } from "./anim";
import { Icon } from "./icons";
import { C, FONT, outlined, sec } from "./theme";

export type PillSpec = { at: number; label: string; color: string; icon: "coin" | "clock" | "none"; pulseAt?: number; to?: { at: number; label: string } };

const Pill: React.FC<PillSpec> = ({ at, label: first, color, icon, pulseAt: firstPulse, to }) => {
  const frame = useCurrentFrame();
  const changed = to !== undefined && frame >= sec(to.at);
  const label = changed ? to.label : first;
  const pulseAt = changed ? to.at : firstPulse;
  const s = pop(frame, sec(at));
  if (s <= 0) return null;
  const pulse = pulseAt !== undefined && frame >= sec(pulseAt) ? 1 + Math.max(0, Math.sin(((frame - sec(pulseAt)) / 6) * Math.PI)) * 0.18 * Math.max(0, 1 - (frame - sec(pulseAt)) / 24) : 1;
  return (
    <div style={{ transform: `scale(${s * pulse})`, height: 64, borderRadius: 32, background: color, border: `5px solid ${C.out}`, boxShadow: `0 5px 0 ${C.out}`, display: "flex", alignItems: "center", gap: 12, padding: "0 26px 0 14px" }}>
      {icon === "coin" && <Icon name="coin" size={32} />}
      {icon === "clock" && <Icon name="ampulheta" size={34} />}
      <div style={{ fontFamily: FONT, fontWeight: 900, fontSize: 30, color: C.white, whiteSpace: "nowrap" }}>{label}</div>
    </div>
  );
};

export const Hud: React.FC<{ title: string; pills: PillSpec[] }> = ({ title, pills }) => (
  <div style={{ position: "absolute", top: 40, left: 0, right: 0, display: "flex", flexDirection: "column", alignItems: "center", gap: 18 }}>
    <div style={{ ...outlined(6, 0), fontSize: 34, letterSpacing: 1 }}>{title}</div>
    <div style={{ display: "flex", gap: 16 }}>
      {pills.map((p, i) => (
        <Pill key={i} {...p} />
      ))}
    </div>
  </div>
);

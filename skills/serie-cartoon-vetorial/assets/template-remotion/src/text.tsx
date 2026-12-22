import React from "react";
import { useCurrentFrame, spring } from "remotion";
import { pop } from "./anim";
import { Icon } from "./icons";
import { C, FONT, outlined, sec } from "./theme";

export type LabelKind = "nome" | "badge" | "tag" | "titulo" | "valor" | "msg";
export type LabelSpec = { at: number; text: string; kind: LabelKind; x: number; y: number; color?: string; sub?: string };

// `at` is seconds relative to the parent Sequence
export const Label: React.FC<LabelSpec> = ({ at, text, kind, x, y, color, sub }) => {
  const frame = useCurrentFrame();
  const s = pop(frame, sec(at));
  if (s <= 0) return null;
  const wrap: React.CSSProperties = { position: "absolute", left: x, top: y, transform: `translate(-50%, -50%) scale(${s})` };
  if (kind === "nome")
    return (
      <div style={{ ...wrap, background: C.navy, borderRadius: 22, padding: "16px 34px", border: `5px solid ${C.out}`, boxShadow: `0 7px 0 ${C.out}` }}>
        <div style={{ fontFamily: FONT, fontWeight: 900, fontSize: 60, color: C.white, whiteSpace: "nowrap" }}>{text}</div>
      </div>
    );
  if (kind === "badge")
    return (
      <div style={{ ...wrap, width: 220, height: 220, borderRadius: 110, background: color ?? C.coin, border: `7px solid ${C.out}`, boxShadow: `0 8px 0 ${C.out}`, display: "flex", flexDirection: "column", alignItems: "center", justifyContent: "center" }}>
        <div style={{ fontFamily: FONT, fontWeight: 900, fontSize: 92, color: C.out, lineHeight: 0.95 }}>{text}</div>
        {sub && <div style={{ fontFamily: FONT, fontWeight: 900, fontSize: 38, color: C.out }}>{sub}</div>}
      </div>
    );
  if (kind === "tag")
    return (
      <div style={{ ...wrap, transform: `${wrap.transform} rotate(-4deg)`, background: color ?? C.white, borderRadius: 40, padding: "12px 30px", border: `5px solid ${C.out}`, boxShadow: `0 6px 0 ${C.out}` }}>
        <div style={{ fontFamily: FONT, fontWeight: 900, fontSize: 40, color: color && color !== C.white ? C.white : C.out, whiteSpace: "nowrap" }}>{text}</div>
      </div>
    );
  if (kind === "msg")
    // phone notification card: `sub` = sender, `text` = message
    return (
      <div style={{ ...wrap, width: 880, display: "flex", alignItems: "center", gap: 24, background: C.white, borderRadius: 36, padding: "24px 30px", border: `6px solid ${C.out}`, boxShadow: `0 9px 0 ${C.out}` }}>
        <div style={{ width: 84, height: 84, borderRadius: 42, flexShrink: 0, background: color ?? C.green, border: `5px solid ${C.out}`, display: "flex", alignItems: "center", justifyContent: "center" }}>
          <Icon name="balao" size={46} />
        </div>
        <div style={{ fontFamily: FONT, fontWeight: 900, lineHeight: 1.15 }}>
          <div style={{ fontSize: 30, color: "#8A8A96" }}>{sub}</div>
          <div style={{ fontSize: 42, color: C.out }}>{text}</div>
        </div>
      </div>
    );
  if (kind === "titulo")
    return (
      <div style={{ ...wrap, background: color ?? C.red, borderRadius: 24, padding: "20px 40px", border: `6px solid ${C.out}`, boxShadow: `0 9px 0 ${C.out}` }}>
        <div style={{ ...outlined(10, 0), fontSize: 66, whiteSpace: "nowrap" }}>{text}</div>
      </div>
    );
  return <div style={{ ...wrap, ...outlined(16, 12, color ?? C.yellow), fontSize: 170, whiteSpace: "nowrap" }}>{text}</div>;
};

export type Word = { text: string; start: number; end: number };

const blocksOf = (words: Word[]) => {
  const blocks: Word[][] = [];
  let cur: Word[] = [];
  for (const w of words) {
    const len = cur.map((c) => c.text).join(" ").length + w.text.length;
    if (cur.length && (cur.length >= 3 || len > 14)) {
      blocks.push(cur);
      cur = [];
    }
    cur.push(w);
    if (/[.,?!:]$/.test(w.text)) {
      blocks.push(cur);
      cur = [];
    }
  }
  if (cur.length) blocks.push(cur);
  return blocks;
};

export const Caption: React.FC<{ words: Word[] }> = ({ words }) => {
  const frame = useCurrentFrame();
  const t = frame / 30;
  const blocks = blocksOf(words);
  const i = blocks.findIndex((b, k) => t >= b[0].start && t < (blocks[k + 1]?.[0].start ?? b[b.length - 1].end + 0.4));
  if (i < 0) return null;
  const b = blocks[i];
  const enter = spring({ frame: frame - sec(b[0].start), fps: 30, config: { damping: 10, stiffness: 240, mass: 0.6 } });
  const s = 0.6 + 0.4 * enter;
  const lift = (1 - enter) * 40;
  return (
    <div style={{ position: "absolute", left: 60, right: 60, top: 1420, display: "flex", justifyContent: "center", flexWrap: "wrap", gap: "0 32px", transform: `translateY(calc(-50% + ${lift}px)) scale(${s}) rotate(${(1 - enter) * -4}deg)` }}>
      {b.map((w, k) => (
        <span key={k} style={{ ...outlined(12, 7, t >= w.start ? C.yellow : C.white), fontSize: 84, display: "inline-block", transform: `scale(${1 + 0.1 * Math.max(0, 1 - (frame - sec(w.start)) / 6) * (frame >= sec(w.start) ? 1 : 0)})` }}>
          {w.text.replace(/[.,?!:]$/, "")}
        </span>
      ))}
    </div>
  );
};

import React from "react";
import { AbsoluteFill } from "remotion";
import { Sunburst } from "./bg";
import { Expr, LOOKS, Person } from "./chars";
import { Prop, PropSpec } from "./scenes";
import { Label } from "./text";
import { C, outlined } from "./theme";

export type CapaProps = {
  ep: number;
  lines: { text: string; size: number; color?: string }[];
  chars: { who: keyof typeof LOOKS; expr: Expr; x: number; base: number; scale: number }[];
  tags: { text: string; x: number; y: number; color: string }[];
  props?: PropSpec[];
};

// Render with `npx remotion still src/index.ts Capa out/capa.png --frame=30` (frame 30: every pop has settled).
export const Capa: React.FC<CapaProps> = ({ ep, lines, chars, tags, props = [] }) => (
  <AbsoluteFill>
    <Sunburst colors={C.burstOrange} />
    {chars.map((c, i) => (
      <Person key={i} {...c} />
    ))}
    {props.map((p, i) => (
      <Prop key={i} {...p} at={p.at ?? 0} />
    ))}
    <div style={{ position: "absolute", top: 330, left: 40, right: 40, display: "flex", flexDirection: "column", alignItems: "center", gap: 14, transform: "rotate(-3deg)" }}>
      {lines.map((l, i) => (
        <div key={i} style={{ ...outlined(Math.round(l.size / 7), Math.round(l.size / 11), l.color ?? C.white), fontSize: l.size, textAlign: "center" }}>
          {l.text}
        </div>
      ))}
    </div>
    <Label at={0} kind="nome" text={`EP. ${ep}`} x={540} y={200} />
    {tags.map((t, i) => (
      <Label key={i} at={0} kind="tag" text={t.text} x={t.x} y={t.y} color={t.color} />
    ))}
  </AbsoluteFill>
);

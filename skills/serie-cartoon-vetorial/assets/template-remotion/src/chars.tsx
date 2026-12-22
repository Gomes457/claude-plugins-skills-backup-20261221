import React from "react";
import { interpolate, useCurrentFrame } from "remotion";
import { bob, isBlinking } from "./anim";
import { C, sec } from "./theme";

// esforco: straining (shakes, gritted teeth); comemorando: arms up + jumping; chocado: hands to head, mouth open.
// Arms keep the "neutro" angles in esforco so a rod held in the right hand still lines up.
export type Expr = "neutro" | "sorriso" | "preocupado" | "pensando" | "acenando" | "esforco" | "comemorando" | "chocado";

type Look = {
  skin: string;
  hair: "grisalho" | "rabo" | "careca";
  hairColor: string;
  shirt: string;
  pants: string;
  shoes: string;
  vest?: string;
  hat?: string;
  mustache?: boolean;
  glasses?: "rect";
  tie?: string;
  phone?: boolean;
};

export const LOOKS: Record<string, Look> = {
  ze: { skin: "#C98A5E", hair: "grisalho", hairColor: "#D8D8D8", shirt: "#3C78C8", pants: "#C8B48C", shoes: "#6B4226", vest: "#6B7B3A", hat: "#E8D8A8", mustache: true },
  bia: { skin: "#C98A5E", hair: "rabo", hairColor: "#22202A", shirt: "#F88A2C", pants: "#3C64B4", shoes: "#F8F8F8", phone: true },
  paulo: { skin: "#E0A878", hair: "careca", hairColor: "#22202A", shirt: "#23305A", pants: "#23305A", shoes: "#22202A", glasses: "rect", tie: "#E0343C" },
};

const S = { stroke: C.out, strokeWidth: 5, strokeLinejoin: "round" as const, strokeLinecap: "round" as const };
const RED = "#E8483C";

const mix = (a: string, b: string, t: number) => {
  const p = (h: string, i: number) => parseInt(h.slice(1 + i * 2, 3 + i * 2), 16);
  return `rgb(${[0, 1, 2].map((i) => Math.round(p(a, i) + (p(b, i) - p(a, i)) * t)).join(",")})`;
};

export type PersonProps = {
  who: keyof typeof LOOKS;
  expr?: Expr;
  x: number;
  base: number;
  scale?: number;
  flip?: boolean;
  // seen from behind (no face); in this view the arms reach up and pull hand over hand
  back?: boolean;
  // [start, end] seconds (relative to the shot): the skin goes from normal to red, with steam from the head at the end
  flush?: [number, number];
};

export const Person: React.FC<PersonProps> = ({ who, expr = "neutro", x, base, scale = 1.6, flip = false, back = false, flush }) => {
  const frame = useCurrentFrame();
  const L = LOOKS[who];
  const seed = who.length * 1.7;
  const f = flush ? interpolate(frame, [sec(flush[0]), sec(flush[1])], [0, 1], { extrapolateLeft: "clamp", extrapolateRight: "clamp" }) : 0;
  const skin = f > 0 ? mix(L.skin, RED, f * 0.8) : L.skin;
  const blink = isBlinking(frame, who);
  const straining = expr === "esforco" || (back && flush !== undefined);
  const jump = expr === "comemorando" ? -Math.abs(Math.sin(frame / 5)) * 38 : 0;
  const shakeX = straining ? Math.sin(frame * 2.7) * (2.5 + 5 * f) : 0;
  const dy = (straining ? 0 : bob(frame, seed)) + jump;
  const sy = 1 + Math.sin((frame / 33) * 2 * Math.PI + seed) * 0.012;
  const wave = Math.sin(frame / 4) * 15;
  const pull = Math.sin(frame / 3) * 12;
  const armR = back ? -172 + pull : expr === "acenando" ? -150 + wave : expr === "pensando" ? -140 : expr === "comemorando" ? -150 - wave : expr === "chocado" ? -168 : -8;
  const armL = back ? 172 - pull : expr === "comemorando" ? 150 + wave : expr === "chocado" ? 168 : 8;
  const mouthY = L.mustache ? 166 : 160;

  const arm = (side: "L" | "R", angle: number, holdPhone: boolean) => (
    <g transform={`translate(${side === "L" ? 56 : 144} 212) rotate(${angle})`}>
      <rect x={-11} y={0} width={22} height={92} rx={11} fill={L.shirt} {...S} />
      <circle cx={0} cy={98} r={13} fill={skin} {...S} />
      {holdPhone && <rect x={-14} y={84} width={28} height={46} rx={6} fill="#2A2A3A" {...S} />}
    </g>
  );

  const steam = f > 0.55
    ? [0, 1, 2].map((i) => {
        const t = ((frame + i * 9) % 27) / 27;
        return <ellipse key={i} cx={70 + i * 30 + Math.sin(frame / 5 + i) * 6} cy={30 - t * 60} rx={12 + t * 10} ry={8 + t * 6} fill="#FFFFFF" opacity={(1 - t) * 0.85 * (f - 0.5) * 2} />;
      })
    : null;

  const face = back ? null : (
    <>
      {blink && expr !== "chocado" ? (
        <>
          <path d="M62 122 L90 122" {...S} fill="none" />
          <path d="M110 122 L138 122" {...S} fill="none" />
        </>
      ) : (
        <>
          <circle cx={76} cy={120} r={expr === "chocado" ? 20 : 17} fill="#fff" {...S} />
          <circle cx={124} cy={120} r={expr === "chocado" ? 20 : 17} fill="#fff" {...S} />
          <circle cx={expr === "pensando" ? 80 : 77} cy={expr === "pensando" ? 115 : 121} r={expr === "chocado" ? 5 : 6} fill={C.out} />
          <circle cx={expr === "pensando" ? 128 : 125} cy={expr === "pensando" ? 115 : 121} r={expr === "chocado" ? 5 : 6} fill={C.out} />
        </>
      )}
      {L.glasses === "rect" && (
        <>
          <rect x={52} y={102} width={46} height={36} rx={8} fill="none" {...S} />
          <rect x={102} y={102} width={46} height={36} rx={8} fill="none" {...S} />
        </>
      )}
      {(expr === "preocupado" || expr === "esforco") && (
        <>
          <path d="M60 96 L90 104" {...S} fill="none" />
          <path d="M140 96 L110 104" {...S} fill="none" />
          <path d="M168 62 Q160 78 168 84 Q176 78 168 62 Z" fill="#7CC8F8" {...S} strokeWidth={3} />
        </>
      )}
      {expr === "chocado" && (
        <>
          <path d="M60 92 Q76 82 92 90" {...S} fill="none" />
          <path d="M140 92 Q124 82 108 90" {...S} fill="none" />
        </>
      )}
      {L.mustache && <path d="M72 152 Q100 136 128 152 Q113 162 100 154 Q87 162 72 152 Z" fill="#F0F0F0" {...S} />}
      {expr === "sorriso" || expr === "acenando" ? (
        <path d={`M86 ${mouthY} Q100 ${mouthY + 14} 114 ${mouthY}`} {...S} fill="none" />
      ) : expr === "comemorando" ? (
        <path d={`M82 ${mouthY - 2} Q100 ${mouthY + 26} 118 ${mouthY - 2} Z`} fill="#7A2030" {...S} />
      ) : expr === "chocado" ? (
        <ellipse cx={100} cy={mouthY + 8} rx={11} ry={15} fill="#7A2030" {...S} />
      ) : expr === "esforco" ? (
        <>
          <rect x={82} y={mouthY - 2} width={36} height={16} rx={5} fill="#FFFFFF" {...S} />
          <path d={`M94 ${mouthY - 2} V${mouthY + 14} M106 ${mouthY - 2} V${mouthY + 14}`} {...S} strokeWidth={3} />
        </>
      ) : expr === "preocupado" ? (
        <path d={`M88 ${mouthY + 8} Q100 ${mouthY - 2} 112 ${mouthY + 8}`} {...S} fill="none" />
      ) : (
        <path d={`M90 ${mouthY + 4} L110 ${mouthY + 4}`} {...S} fill="none" />
      )}
    </>
  );

  return (
    <svg
      viewBox="0 0 200 420"
      width={200 * scale}
      height={420 * scale}
      style={{
        position: "absolute",
        left: x - 100 * scale + shakeX,
        top: base - 410 * scale + dy,
        transform: `scaleY(${expr === "comemorando" && jump > -4 ? 0.96 : sy}) ${flip ? "scaleX(-1)" : ""}`,
        transformOrigin: "50% 100%",
        overflow: "visible",
      }}
    >
      {/* legs */}
      <rect x={72} y={298} width={24} height={98} rx={12} fill={L.pants} {...S} />
      <rect x={104} y={298} width={24} height={98} rx={12} fill={L.pants} {...S} />
      <ellipse cx={80} cy={402} rx={21} ry={10} fill={L.shoes} {...S} />
      <ellipse cx={120} cy={402} rx={21} ry={10} fill={L.shoes} {...S} />
      {/* back arm (in back view both arms go up in front of the body, drawn last) */}
      {!back && arm("L", armL, !!L.phone && expr !== "pensando" && expr !== "comemorando" && expr !== "chocado")}
      {/* torso */}
      <rect x={90} y={176} width={20} height={30} fill={skin} {...S} />
      <path d="M58 206 Q100 192 142 206 L150 312 Q100 322 50 312 Z" fill={L.shirt} {...S} />
      {L.vest && (
        <>
          <path d="M58 206 L86 202 L84 316 L50 312 Z" fill={L.vest} {...S} />
          <path d="M142 206 L114 202 L116 316 L150 312 Z" fill={L.vest} {...S} />
          {back ? (
            <path d="M84 206 Q100 200 116 206 L116 316 Q100 320 84 316 Z" fill={L.vest} {...S} />
          ) : (
            <>
              <rect x={60} y={250} width={18} height={16} rx={3} fill={L.vest} {...S} />
              <rect x={122} y={250} width={18} height={16} rx={3} fill={L.vest} {...S} />
            </>
          )}
        </>
      )}
      {L.tie && !back && <path d="M100 206 L109 222 L100 276 L91 222 Z" fill={L.tie} {...S} />}
      {!back && arm("R", armR, false)}
      {/* head */}
      <circle cx={38} cy={124} r={12} fill={skin} {...S} />
      <circle cx={162} cy={124} r={12} fill={skin} {...S} />
      {L.hair === "rabo" && <ellipse cx={back ? 34 : 166} cy={92} rx={20} ry={36} transform={`rotate(${back ? -25 : 25} ${back ? 34 : 166} 92)`} fill={L.hairColor} {...S} />}
      <ellipse cx={100} cy={118} rx={62} ry={66} fill={skin} {...S} />
      {back
        ? L.hair !== "careca" && <path d={L.hair === "rabo" ? "M38 118 Q38 50 100 48 Q162 50 162 118 Q160 176 100 182 Q40 176 38 118 Z" : "M42 96 Q100 86 158 96 Q156 132 100 136 Q44 132 42 96 Z"} fill={L.hairColor} {...S} />
        : L.hair !== "careca" && <path d="M38 112 Q40 50 100 48 Q160 50 162 112 Q150 82 100 80 Q52 82 38 112 Z" fill={L.hairColor} {...S} />}
      {L.hat && (
        <>
          <path d="M44 88 L56 40 Q100 26 144 40 L156 88 Z" fill={L.hat} {...S} />
          <ellipse cx={100} cy={88} rx={80} ry={14} fill={L.hat} {...S} />
        </>
      )}
      {face}
      {back && (
        <>
          {arm("L", armL, false)}
          {arm("R", armR, false)}
          {f > 0.3 && <path d="M150 70 Q142 86 150 92 Q158 86 150 70 Z" fill="#7CC8F8" {...S} strokeWidth={3} />}
        </>
      )}
      {steam}
    </svg>
  );
};

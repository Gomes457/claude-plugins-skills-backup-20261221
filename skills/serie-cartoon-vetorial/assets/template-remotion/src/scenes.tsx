import React from "react";
import { AbsoluteFill, Img, interpolate, staticFile, useCurrentFrame } from "remotion";
import { countUp, pop } from "./anim";
import { Sunburst, TileField } from "./bg";
import { Person } from "./chars";
import { Icon, IconName } from "./icons";
import { Label } from "./text";
import { C, FONT, outlined, sec, W } from "./theme";

const S = { stroke: C.out, strokeWidth: 6, strokeLinejoin: "round" as const };

const Cloud: React.FC<{ x: number; y: number; s?: number }> = ({ x, y, s = 1 }) => (
  <g transform={`translate(${x} ${y}) scale(${s})`}>
    <ellipse cx={0} cy={0} rx={70} ry={34} fill={C.cloud} />
    <ellipse cx={-48} cy={10} rx={44} ry={26} fill={C.cloud} />
    <ellipse cx={50} cy={10} rx={46} ry={26} fill={C.cloud} />
  </g>
);

const Bobber: React.FC<{ x: number; y: number }> = ({ x, y }) => (
  <g transform={`translate(${x} ${y})`}>
    <circle r={20} fill={C.white} {...S} strokeWidth={4} />
    <path d="M-20 0 A20 20 0 0 1 20 0 Z" fill={C.red} {...S} strokeWidth={4} />
  </g>
);

// Example series (fishing shop): the sign, rods and bobbers here and in Interior are redrawn for a new series.
export const Street: React.FC = () => {
  const frame = useCurrentFrame();
  return (
    <AbsoluteFill style={{ background: C.sky }}>
      <svg width={1080} height={1920}>
        <Cloud x={180 + ((frame * 0.3) % 1300) - 100} y={300} />
        <Cloud x={820 - ((frame * 0.2) % 1300) + 100} y={430} s={0.8} />
        {/* side buildings */}
        <rect x={-10} y={620} width={230} height={580} fill="#F8A8B8" {...S} />
        <rect x={860} y={560} width={240} height={640} fill="#C8A8F0" {...S} />
        {[680, 820, 960].map((y) => (
          <g key={y}>
            <rect x={40} y={y} width={60} height={70} fill="#F8F8F8" {...S} strokeWidth={4} />
            <rect x={130} y={y} width={60} height={70} fill="#F8F8F8" {...S} strokeWidth={4} />
            <rect x={900} y={y - 40} width={60} height={70} fill="#F8F8F8" {...S} strokeWidth={4} />
            <rect x={990} y={y - 40} width={60} height={70} fill="#F8F8F8" {...S} strokeWidth={4} />
          </g>
        ))}
        {/* shop */}
        <rect x={220} y={600} width={640} height={600} fill="#F2E6CC" {...S} />
        <rect x={300} y={630} width={480} height={100} rx={18} fill={C.white} {...S} />
        <text x={540} y={700} textAnchor="middle" fontFamily={FONT} fontWeight={900} fontSize={60} fill={C.navy}>PESCA DO ZÉ</text>
        {Array.from({ length: 8 }).map((_, i) => (
          <path key={i} d={`M${220 + i * 80} 760 L${300 + i * 80} 760 L${300 + i * 80} 830 Q${260 + i * 80} 860 ${220 + i * 80} 830 Z`} fill={i % 2 ? C.white : "#2E7DD8"} {...S} strokeWidth={4} />
        ))}
        <rect x={420} y={850} width={240} height={44} rx={10} fill={C.coin} {...S} strokeWidth={4} />
        <text x={540} y={883} textAnchor="middle" fontFamily={FONT} fontWeight={900} fontSize={28} fill={C.out}>DESDE 1981</text>
        <rect x={260} y={920} width={330} height={240} fill="#BFE6F8" {...S} />
        {[300, 360, 420, 480, 540].map((x, i) => (
          <path key={x} d={`M${x} 1150 L${x + 30} 940`} stroke={C.out} strokeWidth={5} />
        ))}
        <Bobber x={330} y={1060} />
        <Bobber x={450} y={1020} />
        <Bobber x={540} y={1090} />
        <rect x={640} y={920} width={170} height={280} fill="#2E7DD8" {...S} />
        <circle cx={785} cy={1070} r={10} fill={C.coin} {...S} strokeWidth={3} />
        {/* street */}
        <rect x={-10} y={1200} width={1100} height={70} fill={C.sidewalk} {...S} />
        <rect x={-10} y={1270} width={1100} height={700} fill={C.asphalt} />
        {Array.from({ length: 7 }).map((_, i) => (
          <rect key={i} x={i * 170 - ((frame * 2) % 170)} y={1700} width={100} height={18} fill={C.white} />
        ))}
      </svg>
    </AbsoluteFill>
  );
};

export const Interior: React.FC<{ counter?: boolean; caixa?: string }> = ({ counter, caixa = "R$ 37,00" }) => (
  <AbsoluteFill style={{ background: C.wallBlue }}>
    <svg width={1080} height={1920}>
      {[420, 640].map((y) => (
        <g key={y}>
          <rect x={40} y={y} width={1000} height={26} fill={C.wood} {...S} />
          {Array.from({ length: 9 }).map((_, i) => (
            <path key={i} d={`M${80 + i * 110} ${y} L${110 + i * 110} ${y - 180}`} stroke={C.out} strokeWidth={6} />
          ))}
          {Array.from({ length: 5 }).map((_, i) => (
            <Bobber key={i} x={130 + i * 200} y={y + 70} />
          ))}
        </g>
      ))}
      <rect x={-10} y={1080} width={1100} height={900} fill={C.tile} {...S} />
      {Array.from({ length: 12 }).map((_, i) => (
        <path key={i} d={`M${i * 100} 1080 L${i * 100} 1920`} stroke="#B8D4CC" strokeWidth={3} />
      ))}
      {Array.from({ length: 9 }).map((_, i) => (
        <path key={i} d={`M0 ${1180 + i * 100} L1080 ${1180 + i * 100}`} stroke="#B8D4CC" strokeWidth={3} />
      ))}
      {counter && (
        <g>
          <rect x={560} y={1000} width={500} height={360} fill={C.woodLight} {...S} />
          <rect x={660} y={850} width={300} height={160} rx={16} fill="#8A8A9A" {...S} />
          <rect x={690} y={870} width={240} height={70} rx={8} fill="#1E3A2A" {...S} strokeWidth={4} />
          <text x={810} y={920} textAnchor="middle" fontFamily={FONT} fontWeight={900} fontSize={44} fill="#5CF08C">{caixa}</text>
        </g>
      )}
    </svg>
  </AbsoluteFill>
);

export const Burst: React.FC<{ tone: "red" | "orange" }> = ({ tone }) => <Sunburst colors={tone === "red" ? C.burstRed : C.burstOrange} />;

const OptionHead: React.FC<{ at: number; letter: string; color: string; text: string; y: number }> = ({ at, letter, color, text, y }) => {
  const frame = useCurrentFrame();
  const s = pop(frame, sec(at));
  return (
    <div style={{ position: "absolute", left: 60, top: y, display: "flex", alignItems: "center", gap: 18, transform: `scale(${s})`, transformOrigin: "left center" }}>
      <div style={{ width: 92, height: 92, borderRadius: 46, background: color, border: `6px solid ${C.out}`, display: "flex", alignItems: "center", justifyContent: "center", ...outlined(0, 0), fontSize: 60 }}>{letter}</div>
      <div style={{ ...outlined(9, 6), fontSize: 58 }}>{text}</div>
    </div>
  );
};

export type Pro = [string, string?];
// prosA/prosB default to EP 1's; `custom` drops EP 1's built-in characters and props (place them via the shot instead).
// A new series always passes `custom: true`, or the example's Bia shows up in its choice screen.
export const Split: React.FC<{ a: string; b: string; times: number[]; prosA?: Pro[]; prosB?: Pro[]; custom?: boolean }> = ({
  a, b, times, prosA = [["POUCO"], ["GARANTIDO", C.green]], prosB = [["PODE VIRALIZAR", C.green], ["OU NINGUÉM VER", C.red]], custom,
}) => {
  const [tA, tA1, tA2, tB, tB1, tB2, tVs] = times;
  return (
    <AbsoluteFill>
      <div style={{ position: "absolute", left: 0, right: 0, top: 0, height: 1060, background: "#F8D8A8" }} />
      <div style={{ position: "absolute", left: 0, right: 0, top: 900, height: 160, background: "#4AA8E8", borderTop: `6px solid ${C.out}` }} />
      <div style={{ position: "absolute", left: 0, right: 0, top: 1060, bottom: 0, background: C.tile, borderTop: `6px solid ${C.out}` }} />
      <OptionHead at={tA} letter="A" color={C.red} text={a} y={250} />
      {!custom && (
        <>
          <Person who="bia" expr="sorriso" x={250} base={1010} scale={1.25} />
          <svg width={1080} height={1920} style={{ position: "absolute" }}>
            <rect x={380} y={880} width={110} height={90} rx={12} fill="#C8A070" {...S} />
            <text x={435} y={940} textAnchor="middle" fontFamily={FONT} fontWeight={900} fontSize={26} fill={C.out}>ISCA</text>
            <rect x={700} y={1250} width={230} height={420} rx={30} fill="#2A2A3A" {...S} />
            <rect x={720} y={1280} width={190} height={340} rx={14} fill="#7CC8F8" {...S} strokeWidth={4} />
            <circle cx={760} cy={1310} r={12} fill={C.red} />
            <text x={785} y={1320} fontFamily={FONT} fontWeight={900} fontSize={26} fill={C.red}>LIVE</text>
          </svg>
          <Person who="bia" expr="pensando" x={330} base={1820} scale={1.25} />
        </>
      )}
      <Label at={tA1} kind="tag" text={prosA[0][0]} x={760} y={470} color={prosA[0][1]} />
      <Label at={tA2} kind="tag" text={prosA[1][0]} x={760} y={570} color={prosA[1][1]} />
      <OptionHead at={tB} letter="B" color="#2E7DD8" text={b} y={1120} />
      <Label at={tB1} kind="tag" text={prosB[0][0]} x={560} y={1730} color={prosB[0][1]} />
      <Label at={tB2} kind="tag" text={prosB[1][0]} x={600} y={1830} color={prosB[1][1]} />
      <Label at={tVs} kind="badge" text="VS" x={W / 2} y={1060} />
    </AbsoluteFill>
  );
};

export const Finale: React.FC<{ days: number; next: number }> = ({ days, next }) => {
  const frame = useCurrentFrame();
  const pulse = 1 + Math.sin(frame / 5) * 0.05;
  return (
    <AbsoluteFill>
      <TileField />
      <Label at={0.3} kind="valor" text="COMENTA" x={W / 2} y={420} color={C.white} />
      <Label at={0.9} kind="badge" text="A" x={380} y={680} color={C.red} />
      <div style={{ position: "absolute", left: 0, right: 0, top: 650, textAlign: "center", ...outlined(8, 5), fontSize: 50 }}>OU</div>
      <Label at={1.4} kind="badge" text="B" x={700} y={680} color="#5BA8F8" />
      <Label at={2.0} kind="badge" text={String(days)} sub="DIAS" x={W / 2} y={1000} color={C.white} />
      <div style={{ position: "absolute", left: 0, right: 0, top: 1650, display: "flex", justifyContent: "center" }}>
        <div style={{ transform: `scale(${pop(frame, sec(2.8)) * pulse})`, background: "#2E7DD8", borderRadius: 50, padding: "26px 60px", border: `6px solid ${C.out}`, boxShadow: `0 9px 0 ${C.out}`, ...outlined(8, 0), fontSize: 56, display: "flex", alignItems: "center", gap: 20 }}>
          SEGUIR + EP. {next} <Icon name="mao" size={60} />
        </div>
      </div>
    </AbsoluteFill>
  );
};

export type PerfilSpec = { nome: string; usuario: string; seguindo: number; seguidores: number; curtidas: number; meta: number };

const num = (n: number) => Math.round(n).toLocaleString("pt-BR");

// "Antes de continuarmos..." card (EP 2+): small 4:3 profile card over the shot's scene, with the follower goal.
export const PerfilCard: React.FC<PerfilSpec> = ({ nome, usuario, seguindo, seguidores, curtidas, meta }) => {
  const frame = useCurrentFrame();
  const stats: [number, string][] = [[seguindo, "Seguindo"], [seguidores, "Seguidores"], [curtidas, "Curtidas"]];
  const goal = Math.min(1, seguidores / meta) * interpolate(frame, [sec(1.4), sec(2.2)], [0, 1], { extrapolateLeft: "clamp", extrapolateRight: "clamp" });
  const grey = "#8A8A96";
  return (
    <AbsoluteFill style={{ background: `rgba(20,20,30,${0.2 * Math.min(1, frame / 6)})` }}>
      <div style={{ position: "absolute", left: 180, top: 250, width: 720, height: 540, boxSizing: "border-box", padding: "36px 40px", background: C.white, borderRadius: 36, border: `6px solid ${C.out}`, boxShadow: `0 12px 0 ${C.out}`, transform: `scale(${pop(frame, sec(0.1))}) rotate(-2deg)`, display: "flex", flexDirection: "column", justifyContent: "space-between" }}>
        <div style={{ display: "flex", alignItems: "center", gap: 28 }}>
          <Img src={staticFile("perfil.png")} style={{ width: 170, height: 170, borderRadius: "50%", border: `6px solid ${C.out}`, boxSizing: "border-box" }} />
          <div>
            <div style={{ fontFamily: FONT, fontWeight: 900, fontSize: 46, color: C.out }}>{nome}</div>
            <div style={{ fontFamily: FONT, fontWeight: 900, fontSize: 30, color: grey, marginTop: 6 }}>@{usuario}</div>
          </div>
        </div>
        <div style={{ display: "flex", justifyContent: "space-around" }}>
          {stats.map(([v, l], i) => (
            <div key={l} style={{ textAlign: "center" }}>
              <div style={{ fontFamily: FONT, fontWeight: 900, fontSize: 54, color: i === 1 ? C.red : C.out }}>{num(countUp(frame, sec(0.5 + i * 0.2), 0, v))}</div>
              <div style={{ fontFamily: FONT, fontWeight: 900, fontSize: 26, color: grey }}>{l}</div>
            </div>
          ))}
        </div>
        <div style={{ transform: `scale(${pop(frame, sec(1.2))})` }}>
          <div style={{ ...outlined(8, 5, C.yellow), fontSize: 38, textAlign: "center" }}>META: {num(meta)} SEGUIDORES</div>
          <div style={{ marginTop: 12, height: 48, borderRadius: 24, background: "#E6E6EE", border: `5px solid ${C.out}`, overflow: "hidden", position: "relative" }}>
            <div style={{ width: `${goal * 100}%`, height: "100%", background: C.green }} />
            <div style={{ position: "absolute", inset: 0, display: "flex", alignItems: "center", justifyContent: "center", fontFamily: FONT, fontWeight: 900, fontSize: 26, color: C.out }}>
              {num(seguidores)} / {num(meta)}
            </div>
          </div>
        </div>
      </div>
    </AbsoluteFill>
  );
};

// Mid-episode "segue, curte e comenta" (every episode); `at` is seconds relative to the shot.
export const CtaTriplo: React.FC<{ at: number }> = ({ at }) => {
  const frame = useCurrentFrame();
  const pulse = 1 + Math.sin(frame / 5) * 0.04;
  return (
    <div style={{ position: "absolute", left: 0, right: 0, top: 1600, display: "flex", justifyContent: "center", gap: 22 }}>
      {([["mais", "SEGUE", "#2E7DD8"], ["coracao", "CURTE", C.red], ["balao", "COMENTA", C.green]] as const).map(([ic, t, bg], i) => (
        <div key={t} style={{ transform: `scale(${pop(frame, sec(at + i * 0.25)) * pulse})`, background: bg, borderRadius: 40, padding: "20px 26px", border: `6px solid ${C.out}`, boxShadow: `0 8px 0 ${C.out}`, ...outlined(7, 0), fontSize: 40, whiteSpace: "nowrap", display: "flex", alignItems: "center", gap: 14 }}>
          <Icon name={ic as IconName} size={40} />
          {t}
        </div>
      ))}
    </div>
  );
};

// Example series: every prop kind below and the River scene are fishing; a new series adds its own here.
// Props in screen space. Rod: from the hand (x, y) at `angle` degrees (0 = up), `len` px; bend 0..1 pulls the tip down.
// `until`: hide from this time on; `shake`: jitter in px (rod under strain). Times relative to the shot.
export type PropSpec = { kind: "vara" | "varaQuebrada" | "peixe" | "linha" | "estilhacos"; x: number; y: number; angle?: number; len?: number; bend?: number; at?: number; until?: number; shake?: number; cut?: boolean };

export const Prop: React.FC<PropSpec> = ({ kind, x, y, angle = 30, len = 600, bend = 0, at = 0, until, shake = 0, cut = false }) => {
  const frame = useCurrentFrame();
  const s = kind === "estilhacos" || cut ? 1 : pop(frame, sec(at));
  if (s <= 0 || frame < sec(at) || (until !== undefined && frame >= sec(until))) return null;
  const jx = shake ? Math.sin(frame * 2.3) * shake : 0;
  const jy = shake ? Math.cos(frame * 3.1) * shake : 0;
  const burst = Math.min(1, (frame - sec(at)) / 8);
  const a = (angle * Math.PI) / 180;
  const px = (f: number) => x + Math.sin(a) * len * f;
  const py = (f: number) => y - Math.cos(a) * len * f;
  const rodOut = { fill: "none", stroke: C.out, strokeWidth: 17, strokeLinecap: "round" as const };
  const rodIn = { fill: "none", stroke: "#C89058", strokeWidth: 8, strokeLinecap: "round" as const };
  const Rod: React.FC<{ d: string }> = ({ d }) => (
    <>
      <path d={d} {...rodOut} />
      <path d={d} {...rodIn} />
    </>
  );
  const reel = <circle cx={px(0.12)} cy={py(0.12)} r={20} fill="#B0B0BC" {...S} strokeWidth={5} />;
  return (
    <svg width={1080} height={1920} style={{ position: "absolute", left: 0, top: 0, transform: `translate(${jx}px, ${jy}px) scale(${s})`, transformOrigin: `${x}px ${y}px`, opacity: kind === "estilhacos" ? 1 - Math.max(0, (frame - sec(at) - 10) / 14) : 1 }}>
      {kind === "vara" && (
        <>
          <Rod d={`M${x} ${y} Q${px(0.6)} ${py(0.6)} ${px(1)} ${py(1) + bend * len * 0.4}`} />
          {reel}
        </>
      )}
      {kind === "varaQuebrada" && (
        <>
          <Rod d={`M${x} ${y} L${px(0.5)} ${py(0.5)}`} />
          {reel}
          <Rod d={`M${px(0.5) + 18} ${py(0.5) + 24} L${px(0.5) + 70} ${py(0.5) + len * 0.4}`} />
          <path d={`M${px(0.5) - 30} ${py(0.5) - 10} l18 -28 l12 22 l18 -30`} fill="none" stroke={C.yellow} strokeWidth={7} strokeLinecap="round" strokeLinejoin="round" />
        </>
      )}
      {kind === "linha" && (
        <>
          <path d={`M${x} ${y} L${px(1)} ${py(1)}`} stroke={C.out} strokeWidth={9} strokeLinecap="round" />
          <path d={`M${x} ${y} L${px(1)} ${py(1)}`} stroke="#F4F4F4" strokeWidth={4} strokeLinecap="round" />
        </>
      )}
      {kind === "estilhacos" && (
        <g transform={`translate(${x} ${y})`}>
          <path d="M0 -70 L18 -22 L68 -22 L28 8 L44 58 L0 28 L-44 58 L-28 8 L-68 -22 L-18 -22 Z" transform={`scale(${0.4 + burst * 1.3}) rotate(${burst * 20})`} fill={C.yellow} {...S} />
          {Array.from({ length: 10 }).map((_, i) => {
            const t = (i / 10) * 2 * Math.PI;
            const r0 = 60 + burst * 90;
            const r1 = r0 + 50;
            return <path key={i} d={`M${Math.cos(t) * r0} ${Math.sin(t) * r0} L${Math.cos(t) * r1} ${Math.sin(t) * r1}`} stroke={i % 2 ? C.white : "#C89058"} strokeWidth={12} strokeLinecap="round" />;
          })}
        </g>
      )}
      {kind === "peixe" && (
        <g transform={`translate(${x} ${y})`}>
          <path d="M60 0 L110 -40 L100 0 L110 40 Z" fill="#E8A820" {...S} />
          <ellipse cx={0} cy={0} rx={80} ry={42} fill="#F8C030" {...S} />
          <circle cx={-46} cy={-8} r={8} fill={C.out} />
          <path d="M-10 -40 Q10 -70 40 -36" fill="#E8A820" {...S} />
        </g>
      )}
    </svg>
  );
};

// River bank. `live`: phone-live viewer badge, from → to at `jumpAt`; `fishAt`: golden fish leaps. Times relative to the shot.
export type LiveComment = { at: number; user: string; text: string };
const AVATAR = ["#F8A8B8", "#7CC8F8", "#F8C830", "#9AD870", "#C8A8F0", "#F88A2C"];

// Social-live overlay: the last comments rising bottom-left plus the comment box, like any app. `at` relative to the shot.
export const LiveChat: React.FC<{ comments: LiveComment[] }> = ({ comments }) => {
  const frame = useCurrentFrame();
  const shown = comments.filter((c) => frame >= sec(c.at)).slice(-4);
  return (
    <>
      <div style={{ position: "absolute", left: 40, width: 640, bottom: 150, display: "flex", flexDirection: "column", gap: 12 }}>
        {shown.map((c) => (
          <div key={c.at + c.user} style={{ display: "flex", alignItems: "center", gap: 14, alignSelf: "flex-start", background: "rgba(20,20,30,0.55)", borderRadius: 26, padding: "10px 22px 10px 10px", transform: `scale(${pop(frame, sec(c.at))})`, transformOrigin: "left center" }}>
            <div style={{ width: 44, height: 44, borderRadius: 22, flexShrink: 0, background: AVATAR[c.user.length % AVATAR.length], border: `3px solid ${C.white}` }} />
            <div style={{ fontFamily: FONT, fontWeight: 900, fontSize: 28, color: C.white, lineHeight: 1.2 }}>
              <span style={{ color: "#C8C8D8" }}>{c.user} </span>
              {c.text}
            </div>
          </div>
        ))}
      </div>
      <div style={{ position: "absolute", left: 40, right: 40, bottom: 50, display: "flex", alignItems: "center", gap: 18 }}>
        <div style={{ flex: 1, height: 80, borderRadius: 40, background: "rgba(255,255,255,0.88)", border: `4px solid ${C.out}`, display: "flex", alignItems: "center", padding: "0 30px", fontFamily: FONT, fontWeight: 900, fontSize: 30, color: "#8A8A96" }}>
          Adicione um comentário...
        </div>
        {(["presente", "coracao"] as const).map((e) => (
          <div key={e} style={{ width: 80, height: 80, borderRadius: 40, background: "rgba(255,255,255,0.88)", border: `4px solid ${C.out}`, display: "flex", alignItems: "center", justifyContent: "center" }}><Icon name={e} size={44} color={C.red} /></div>
        ))}
      </div>
    </>
  );
};

// live.steps: [time, viewers][] for a counter that climbs in stages; timer: [start, end] shows 0:00 → 5:00 (the fight). Times relative to the shot.
export type LiveSpec = { from: number; to: number; jumpAt: number; steps?: [number, number][] };
export const River: React.FC<{ live?: LiveSpec; fishAt?: number; timer?: [number, number] }> = ({ live, fishAt, timer }) => {
  const frame = useCurrentFrame();
  const stepped = (st: [number, number][]) => Math.round(interpolate(frame, st.map(([t]) => sec(t)), st.map(([, n]) => n), { extrapolateLeft: "clamp", extrapolateRight: "clamp" }));
  const viewers = live ? (live.steps ? stepped(live.steps) : Math.round(interpolate(frame, [sec(live.jumpAt), sec(live.jumpAt) + 20], [live.from, live.to], { extrapolateLeft: "clamp", extrapolateRight: "clamp" }))) : 0;
  const clock = timer ? Math.round(interpolate(frame, [sec(timer[0]), sec(timer[1])], [0, 300], { extrapolateLeft: "clamp", extrapolateRight: "clamp" })) : 0;
  const jump = fishAt !== undefined ? interpolate(frame, [sec(fishAt), sec(fishAt) + 24], [0, 1], { extrapolateLeft: "clamp", extrapolateRight: "clamp" }) : 0;
  return (
    <AbsoluteFill style={{ background: C.sky }}>
      <svg width={1080} height={1920}>
        <Cloud x={200 + ((frame * 0.3) % 1300) - 100} y={330} />
        <Cloud x={850 - ((frame * 0.2) % 1300) + 100} y={470} s={0.8} />
        <path d="M-10 760 Q200 600 420 720 Q640 590 860 700 Q980 640 1090 690 L1090 800 L-10 800 Z" fill="#58A848" {...S} />
        {[120, 300, 520, 760, 960].map((x, i) => (
          <g key={x}>
            <rect x={x - 10} y={690 - (i % 2) * 30} width={20} height={70} fill={C.wood} {...S} strokeWidth={4} />
            <circle cx={x} cy={660 - (i % 2) * 30} r={54} fill="#3C8C3C" {...S} />
          </g>
        ))}
        <rect x={-10} y={790} width={1100} height={480} fill="#4AA8E8" {...S} />
        {Array.from({ length: 10 }).map((_, i) => (
          <path key={i} d={`M${((i * 230 + frame * 1.5) % 1300) - 150} ${850 + (i % 4) * 100} q30 -16 60 0 q30 16 60 0`} fill="none" stroke="#BFE6F8" strokeWidth={6} strokeLinecap="round" />
        ))}
        <path d="M-10 1260 Q300 1220 600 1250 Q850 1275 1090 1240 L1090 1930 L-10 1930 Z" fill="#78C058" {...S} />
        {Array.from({ length: 14 }).map((_, i) => (
          <path key={i} d={`M${40 + i * 75} 1700 l8 -30 l8 30`} fill="none" stroke="#4A9A3A" strokeWidth={5} strokeLinecap="round" />
        ))}
      </svg>
      {jump > 0 && jump < 1 && (
        <div style={{ position: "absolute", inset: 0, transform: `translate(${-140 * jump}px, ${-Math.sin(jump * Math.PI) * 320}px) rotate(${-30 + 60 * jump}deg)`, transformOrigin: "800px 1000px" }}>
          <Prop kind="peixe" x={800} y={1000} />
        </div>
      )}
      {timer && (
        <div style={{ position: "absolute", left: 60, top: 400, display: "flex", alignItems: "center", gap: 12, background: C.white, borderRadius: 18, padding: "8px 22px", border: `5px solid ${C.out}`, transform: `scale(${pop(frame, sec(timer[0]))})`, transformOrigin: "left center", fontFamily: FONT, fontWeight: 900, fontSize: 44, color: C.out }}>
          <Icon name="ampulheta" size={40} />
          {Math.floor(clock / 60)}:{String(clock % 60).padStart(2, "0")}
        </div>
      )}
      {live && (
        <div style={{ position: "absolute", left: 60, top: 300, display: "flex", gap: 14, transform: `scale(${pop(frame, sec(0.2))})`, transformOrigin: "left center" }}>
          <div style={{ background: C.red, borderRadius: 18, padding: "10px 22px", border: `5px solid ${C.out}`, ...outlined(6, 0), fontSize: 38, display: "flex", alignItems: "center", gap: 10 }}><Icon name="ponto" size={26} />AO VIVO</div>
          <div style={{ background: "rgba(30,30,40,0.85)", borderRadius: 18, padding: "10px 22px", border: `5px solid ${C.out}`, fontFamily: FONT, fontWeight: 900, fontSize: 38, color: C.white, display: "flex", alignItems: "center", gap: 12 }}><Icon name="olho" size={40} />{viewers.toLocaleString("pt-BR")}</div>
        </div>
      )}
    </AbsoluteFill>
  );
};

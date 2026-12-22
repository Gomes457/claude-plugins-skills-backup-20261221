import React from "react";
import { AbsoluteFill, Audio, Easing, interpolate, Sequence, staticFile, useCurrentFrame } from "remotion";
import { slideIn } from "./anim";
import { Flash, StripeWipe } from "./bg";
import { Expr, LOOKS, Person } from "./chars";
import { Hud, PillSpec } from "./hud";
import { Burst, CtaTriplo, Finale, Interior, PerfilCard, PerfilSpec, Pro, Prop, PropSpec, LiveChat, LiveComment, LiveSpec, River, Split, Street } from "./scenes";
import { Caption, Label, LabelSpec, Word } from "./text";
import { FONT, FPS, sec, WATERMARK } from "./theme";

// at/until: show this pose only in [at, until) to switch poses inside one shot; back/flush: see Person. Times are absolute.
type CharSpec = { who: keyof typeof LOOKS; expr: Expr; x: number; base: number; scale: number; enter?: number; at?: number; until?: number; back?: boolean; flush?: [number, number]; flip?: boolean };
type Shot = {
  from: number;
  to: number;
  scene: "street" | "interior" | "interiorCounter" | "burstRed" | "burstOrange" | "split" | "finale" | "river";
  transition: "cut" | "flash" | "stripe";
  chars?: CharSpec[];
  labels?: LabelSpec[];
  split?: { a: string; b: string; times: number[]; prosA?: Pro[]; prosB?: Pro[]; custom?: boolean };
  caixa?: string;
  river?: { live?: LiveSpec; fishAt?: number; comments?: LiveComment[]; timer?: [number, number] };
  props?: PropSpec[];
  finale?: { days: number; next: number };
  perfil?: PerfilSpec;
  cta?: number;
  // camera move over the scene, characters and props (labels stay put): scale goes from → to in `dur` s (default 0.8) around (x, y)
  zoom?: { from: number; to: number; dur?: number; x?: number; y?: number };
};
export type EpisodeData = {
  title: string;
  duration: number;
  sentences: [number, number, string][];
  // per-word times from a transcription; when present they replace the estimate made from `sentences`
  words?: Word[];
  pills: PillSpec[];
  shots: Shot[];
  sfx: { at: number; file: string }[];
  voice: boolean;
  // required: a default here would silently play another episode's narration
  voiceFile: string;
};

// Spread each sentence's time over its words by length.
export const wordsOf = (sentences: [number, number, string][]): Word[] =>
  sentences.flatMap(([start, end, text]) => {
    const toks = text.split(/\s+/);
    const total = toks.reduce((a, t) => a + t.length + 2, 0);
    let t = start;
    return toks.map((tok) => {
      const d = ((tok.length + 2) / total) * (end - start);
      const w = { text: tok, start: t, end: t + d };
      t += d;
      return w;
    });
  });

// Ducking: 0.16 while someone speaks, rising to 0.34 once the nearest sentence is 0.45 s away (pauses, final screen).
export const musicVolume = (sentences: [number, number, string][], t: number) => {
  const gap = Math.min(...sentences.map(([s, e]) => (t < s ? s - t : t > e ? t - e : 0)));
  return 0.16 + 0.18 * Math.min(1, Math.max(0, (gap - 0.15) / 0.3));
};

const SceneView: React.FC<{ shot: Shot }> = ({ shot }) => {
  const frame = useCurrentFrame();
  const rel = (s: number) => s - shot.from;
  const z = shot.zoom;
  const cam = z && {
    transform: `scale(${interpolate(frame, [0, sec(z.dur ?? 0.8)], [z.from, z.to], { extrapolateRight: "clamp", easing: Easing.out(Easing.cubic) })})`,
    transformOrigin: `${z.x ?? 540}px ${z.y ?? 960}px`,
  };
  return (
    <AbsoluteFill>
     <AbsoluteFill style={cam}>
      {shot.scene === "street" && <Street />}
      {shot.scene === "interior" && <Interior />}
      {shot.scene === "interiorCounter" && <Interior counter caixa={shot.caixa} />}
      {shot.scene === "river" && (
        <River
          live={shot.river?.live && { ...shot.river.live, jumpAt: rel(shot.river.live.jumpAt), steps: shot.river.live.steps?.map(([t, n]) => [rel(t), n] as [number, number]) }}
          fishAt={shot.river?.fishAt !== undefined ? rel(shot.river.fishAt) : undefined}
          timer={shot.river?.timer && [rel(shot.river.timer[0]), rel(shot.river.timer[1])]}
        />
      )}
      {shot.scene === "burstRed" && <Burst tone="red" />}
      {shot.scene === "burstOrange" && <Burst tone="orange" />}
      {shot.scene === "split" && shot.split && <Split {...shot.split} times={shot.split.times.map(rel)} />}
      {shot.scene === "finale" && shot.finale && <Finale {...shot.finale} />}
      {shot.chars?.filter((c) => (c.at === undefined || frame >= sec(rel(c.at))) && (c.until === undefined || frame < sec(rel(c.until)))).map((c, i) => (
        <div key={i} style={{ position: "absolute", inset: 0, transform: `translateX(${c.enter !== undefined ? slideIn(frame, sec(rel(c.enter)), 700) : 0}px)` }}>
          <Person who={c.who} expr={c.expr} x={c.x} base={c.base} scale={c.scale} back={c.back} flip={c.flip} flush={c.flush && [rel(c.flush[0]), rel(c.flush[1])]} />
        </div>
      ))}
      {shot.props?.map((p, i) => (
        <Prop key={i} {...p} at={rel(p.at ?? shot.from)} until={p.until !== undefined ? rel(p.until) : undefined} />
      ))}
     </AbsoluteFill>
      {shot.labels?.map((l, i) => (
        <Label key={i} {...l} at={rel(l.at)} />
      ))}
      {shot.river?.comments && <LiveChat comments={shot.river.comments.map((c) => ({ ...c, at: rel(c.at) }))} />}
      {shot.perfil && <PerfilCard {...shot.perfil} />}
      {shot.cta !== undefined && <CtaTriplo at={rel(shot.cta)} />}
    </AbsoluteFill>
  );
};

export const Episode: React.FC<{ data: EpisodeData }> = ({ data }) => (
  <AbsoluteFill style={{ background: "#000" }}>
    {data.shots.map((s, i) => (
      <Sequence key={i} from={sec(s.from)} durationInFrames={sec(s.to) - sec(s.from)}>
        <SceneView shot={s} />
      </Sequence>
    ))}
    <Hud title={data.title} pills={data.pills} />
    <div style={{ position: "absolute", left: 0, right: 0, top: 1290, textAlign: "center", fontFamily: FONT, fontWeight: 900, fontSize: 40, color: "rgba(255,255,255,0.45)", WebkitTextStroke: "2px rgba(30,30,40,0.3)" }}>{WATERMARK}</div>
    <Caption words={data.words ?? wordsOf(data.sentences)} />
    {data.shots.map((s, i) =>
      s.transition === "stripe" ? <StripeWipe key={i} at={sec(s.from)} /> : s.transition === "flash" ? <Flash key={i} at={sec(s.from)} /> : null,
    )}
    <Audio src={staticFile("music.wav")} volume={data.voice ? (f) => musicVolume(data.sentences, f / FPS) : 0.4} />
    {data.voice && <Audio src={staticFile(data.voiceFile)} />}
    {data.sfx.map((s, i) => (
      <Sequence key={i} from={sec(s.at)}>
        <Audio src={staticFile(`sfx/${s.file}.wav`)} volume={0.55} />
      </Sequence>
    ))}
  </AbsoluteFill>
);

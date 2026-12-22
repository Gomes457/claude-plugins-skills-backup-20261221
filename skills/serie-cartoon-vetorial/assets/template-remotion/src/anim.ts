import { interpolate, random, spring, Easing } from "remotion";
import { FPS } from "./theme";

// 0 → ~1.15 → 1 in ~8 frames
export const pop = (frame: number, start: number) =>
  frame < start ? 0 : spring({ frame: frame - start, fps: FPS, config: { damping: 9, stiffness: 220, mass: 0.6 } });

export const bob = (frame: number, seed: number) => Math.sin((frame / 33) * 2 * Math.PI + seed) * 4;

export const isBlinking = (frame: number, seed: string) => {
  const period = 75 + Math.floor(random(seed) * 45);
  return (frame + Math.floor(random(seed + "o") * period)) % period < 3;
};

export const countUp = (frame: number, start: number, from: number, to: number) =>
  interpolate(frame, [start, start + 12], [from, to], {
    extrapolateLeft: "clamp",
    extrapolateRight: "clamp",
    easing: Easing.out(Easing.cubic),
  });

export const slideIn = (frame: number, start: number, dx: number) =>
  interpolate(frame, [start, start + 10], [dx, 0], {
    extrapolateLeft: "clamp",
    extrapolateRight: "clamp",
    easing: Easing.out(Easing.back(1.4)),
  });

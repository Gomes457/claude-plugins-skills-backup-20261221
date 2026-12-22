import { loadFont } from "@remotion/google-fonts/Montserrat";

export const { fontFamily: FONT } = loadFont("normal", { weights: ["900"], subsets: ["latin", "latin-ext"] });

// Channel @ shown as a translucent watermark on every episode.
export const WATERMARK = "@diascontados.tv";

export const FPS = 30;
export const W = 1080;
export const H = 1920;
export const sec = (s: number) => Math.round(s * FPS);

export const C = {
  out: "#1E1E28",
  sky: "#80C8F8",
  cloud: "#F8F8F8",
  asphalt: "#383840",
  sidewalk: "#C0C0C8",
  wallBlue: "#CDE8F5",
  tile: "#D0E8E0",
  wood: "#A06038",
  woodLight: "#C08858",
  green: "#20B058",
  red: "#E0343C",
  orange: "#F89A1C",
  coin: "#F8C830",
  yellow: "#FFD23F",
  navy: "#1E1E3C",
  white: "#FFFFFF",
  burstRed: ["#580820", "#380010"],
  burstOrange: ["#F8A018", "#F8C030"],
  purple: ["#5028B0", "#402098"],
  tilePurple: "#7050D0",
};

export const outlined = (stroke: number, shadow: number, color = C.white) => ({
  fontFamily: FONT,
  fontWeight: 900,
  color,
  WebkitTextStroke: `${stroke}px ${C.out}`,
  paintOrder: "stroke fill" as const,
  textShadow: `0 ${shadow}px 0 ${C.out}`,
  textTransform: "uppercase" as const,
  lineHeight: 1,
});

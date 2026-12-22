import React from "react";
import { C } from "./theme";

// Flat icons drawn in the series style (dark outline, flat fill). Never use emoji glyphs on screen.
export type IconName = "coin" | "ampulheta" | "mais" | "coracao" | "balao" | "olho" | "presente" | "ponto" | "mao";

const S = { stroke: C.out, strokeWidth: 2.4, strokeLinejoin: "round" as const, strokeLinecap: "round" as const };

export const Icon: React.FC<{ name: IconName; size?: number; color?: string }> = ({ name, size = 40, color }) => (
  <svg width={size} height={size} viewBox="0 0 24 24" style={{ flexShrink: 0, overflow: "visible" }}>
    {name === "coin" && (
      <>
        <circle cx={12} cy={12} r={10} fill={color ?? C.coin} {...S} />
        <circle cx={12} cy={12} r={6} fill="none" stroke="#D8A010" strokeWidth={2} />
      </>
    )}
    {name === "ampulheta" && (
      <>
        <path d="M6 2 H18 M6 22 H18" {...S} fill="none" strokeWidth={3} />
        <path d="M7 3 H17 Q17 9 12 12 Q17 15 17 21 H7 Q7 15 12 12 Q7 9 7 3 Z" fill="#BFE6F8" {...S} />
        <path d="M9.5 18.5 Q12 15.5 14.5 18.5 V20.5 H9.5 Z M10 6 H14 Q13.5 8.5 12 9.6 Q10.5 8.5 10 6 Z" fill={color ?? C.coin} />
      </>
    )}
    {name === "mais" && <path d="M12 4 V20 M4 12 H20" stroke={color ?? C.white} strokeWidth={4.5} strokeLinecap="round" />}
    {name === "coracao" && <path d="M12 21 C4 15 2 11 2 8 A5 5 0 0 1 12 6 A5 5 0 0 1 22 8 C22 11 20 15 12 21 Z" fill={color ?? C.white} {...S} />}
    {name === "balao" && <path d="M4 4 H20 Q22 4 22 6 V15 Q22 17 20 17 H10 L5 21 V17 H4 Q2 17 2 15 V6 Q2 4 4 4 Z" fill={color ?? C.white} {...S} />}
    {name === "olho" && (
      <>
        <path d="M1.5 12 Q12 2.5 22.5 12 Q12 21.5 1.5 12 Z" fill={color ?? C.white} {...S} />
        <circle cx={12} cy={12} r={4} fill={C.out} />
      </>
    )}
    {name === "presente" && (
      <>
        <rect x={3} y={9} width={18} height={13} rx={1.5} fill={color ?? C.red} {...S} />
        <rect x={2} y={6} width={20} height={4} rx={1} fill={color ?? C.red} {...S} />
        <path d="M12 6 V22" stroke={C.coin} strokeWidth={3} />
        <path d="M12 6 Q8 1 6 4 Q6 6 12 6 Q16 6 18 4 Q16 1 12 6 Z" fill={C.coin} {...S} strokeWidth={1.6} />
      </>
    )}
    {name === "ponto" && <circle cx={12} cy={12} r={7} fill={color ?? C.white} />}
    {name === "mao" && (
      <path d="M9 21 L6 14 Q5 12 7 12 L9 14 V4 Q9 2.5 10.5 2.5 Q12 2.5 12 4 V10 Q12 9 13.5 9 Q15 9 15 10.5 Q15 9.5 16.5 9.5 Q18 9.5 18 11 Q18 10.5 19.2 10.5 Q20.5 10.5 20.5 12 V16 Q20.5 19 18.5 21 Z" fill={color ?? "#F8D0A8"} {...S} />
    )}
  </svg>
);

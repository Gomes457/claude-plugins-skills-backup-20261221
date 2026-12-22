import React from "react";
import { AbsoluteFill, Composition } from "remotion";
import { Person } from "./chars";
import { Episode } from "./Episode";
import { ep1 } from "./episodes/ep1";
import { Capa } from "./Capa";
import { C, FPS, H, sec, W } from "./theme";

const Sheet: React.FC = () => (
  <AbsoluteFill style={{ background: "#D0E8E0" }}>
    <Person who="ze" expr="sorriso" x={200} base={700} scale={1.4} />
    <Person who="ze" expr="preocupado" x={540} base={700} scale={1.4} />
    <Person who="ze" expr="acenando" x={880} base={700} scale={1.4} />
    <Person who="bia" expr="sorriso" x={200} base={1280} scale={1.4} />
    <Person who="bia" expr="pensando" x={540} base={1280} scale={1.4} />
    <Person who="bia" expr="acenando" x={880} base={1280} scale={1.4} />
    <Person who="paulo" expr="neutro" x={360} base={1860} scale={1.4} />
    <Person who="paulo" expr="preocupado" x={720} base={1860} scale={1.4} />
  </AbsoluteFill>
);

export const Root: React.FC = () => (
  <>
    <Composition id="Ep1" component={Episode} defaultProps={{ data: ep1 }} durationInFrames={sec(ep1.duration)} fps={FPS} width={W} height={H} />
    <Composition id="Personagens" component={Sheet} durationInFrames={1} fps={FPS} width={W} height={H} />
    <Composition
      id="Capa"
      component={Capa}
      durationInFrames={31}
      fps={FPS}
      width={W}
      height={H}
      defaultProps={{
        ep: 1,
        lines: [
          { text: "10 DIAS", size: 220, color: C.yellow },
          { text: "PRA SALVAR", size: 120 },
          { text: "O SEU ZÉ", size: 170 },
        ],
        chars: [
          { who: "ze", expr: "preocupado", x: 380, base: 1900, scale: 2.3 },
          { who: "bia", expr: "pensando", x: 820, base: 1900, scale: 1.9 },
        ],
        tags: [
          { text: "DÍVIDA R$ 8.900", x: 300, y: 960, color: C.red },
          { text: "CAIXA R$ 37", x: 810, y: 1110, color: C.green },
        ],
      }}
    />
  </>
);

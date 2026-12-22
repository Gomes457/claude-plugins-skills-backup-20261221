import type { EpisodeData } from "../Episode";
import { C } from "../theme";

// Code example only: at 35 s this is far too short to be a script model (see roteiro.md §3).
// Phrase times (s) = speech segments between the pauses of public/ep1/voice.mp3 (ffmpeg silencedetect -35dB, 0.18s).
const sentences: [number, number, string][] = [
  [0.05, 1.27, "Esse é o Seu Zé."],
  [1.69, 3.07, "67 anos,"],
  [3.37, 6.09, "40 deles vendendo anzol na mesma esquina."],
  [6.66, 7.65, "Essa é a Bia,"],
  [7.88, 8.36, "a filha."],
  [8.79, 10.64, "Cresceu no meio das varas de pesca."],
  [11.06, 13.87, "Mas o empréstimo da reforma virou uma dívida de"],
  [13.87, 16.15, "8.900 reais com o banco."],
  [16.6, 17.21, "E no caixa?"],
  [17.66, 18.96, "37 reais."],
  [19.41, 20.85, "O banco deu 10 dias."],
  [21.16, 21.77, "Ou paga,"],
  [22.01, 22.87, "ou a loja fecha."],
  [23.38, 24.61, "E como a Bia começa?"],
  [25.24, 25.46, "A:"],
  [25.89, 27.47, "vender isca na beira do rio."],
  [28.0, 28.3, "B:"],
  [28.71, 30.81, "fazer live de pescaria na internet."],
  [31.28, 32.61, "Comenta A ou B."],
  [32.95, 34.26, "Faltam 10 dias."],
];

export const ep1: EpisodeData = {
  title: "10 DIAS PARA SALVAR A LOJA DO SEU ZÉ • EP. 1",
  duration: 35.2,
  sentences,
  pills: [
    { at: 0.2, label: "CAIXA R$ 37,00", color: C.green, icon: "coin", pulseAt: 17.66 },
    { at: 13.9, label: "DÍVIDA R$ 8.900", color: C.red, icon: "none" },
    { at: 20.3, label: "10 DIAS", color: C.orange, icon: "clock" },
  ],
  shots: [
    { from: 0, to: 6.4, scene: "street", transition: "cut",
      zoom: { from: 2.2, to: 1, y: 1400 },
      chars: [{ who: "ze", expr: "sorriso", x: 540, base: 1820, scale: 2.4 }],
      labels: [
        { at: 0.6, kind: "nome", text: "SEU ZÉ", x: 540, y: 330 },
        { at: 1.7, kind: "badge", text: "67", sub: "ANOS", x: 870, y: 620 },
      ] },
    { from: 6.4, to: 10.85, scene: "interior", transition: "flash",
      chars: [
        { who: "ze", expr: "sorriso", x: 300, base: 1380, scale: 1.7 },
        { who: "bia", expr: "acenando", x: 770, base: 1380, scale: 1.7, enter: 6.4 },
      ],
      labels: [
        { at: 6.7, kind: "nome", text: "BIA", x: 770, y: 560 },
        { at: 7.9, kind: "tag", text: "FILHA", x: 770, y: 660 },
      ] },
    { from: 10.85, to: 16.4, scene: "burstRed", transition: "stripe",
      chars: [{ who: "paulo", expr: "neutro", x: 540, base: 1560, scale: 1.7 }],
      labels: [
        { at: 11.1, kind: "titulo", text: "DÍVIDA COM O BANCO", x: 540, y: 330 },
        { at: 13.9, kind: "valor", text: "R$ 8.900", x: 540, y: 560 },
        { at: 15.2, kind: "tag", text: "DR. PAULO", x: 760, y: 820 },
      ] },
    { from: 16.4, to: 19.2, scene: "interiorCounter", transition: "cut",
      chars: [{ who: "ze", expr: "preocupado", x: 330, base: 1380, scale: 1.7 }],
      labels: [{ at: 17.66, kind: "valor", text: "R$ 37", x: 540, y: 520 }] },
    { from: 19.2, to: 23.1, scene: "street", transition: "cut",
      chars: [
        { who: "ze", expr: "preocupado", x: 380, base: 1250, scale: 1.6 },
        { who: "bia", expr: "preocupado", x: 720, base: 1250, scale: 1.6 },
      ],
      labels: [{ at: 20.0, kind: "titulo", text: "10 DIAS", x: 540, y: 330, color: C.orange }] },
    { from: 23.1, to: 31.0, scene: "split", transition: "stripe",
      split: { a: "VENDER ISCA NO RIO", b: "LIVE DE PESCARIA", times: [25.24, 26.3, 27.0, 28.0, 29.4, 30.1, 30.5] } },
    { from: 31.0, to: 35.2, scene: "finale", transition: "flash", finale: { days: 10, next: 2 } },
  ],
  sfx: [
    { at: 0.6, file: "pop" }, { at: 1.7, file: "pop" }, { at: 6.7, file: "pop" }, { at: 7.9, file: "pop" },
    { at: 10.75, file: "whoosh" }, { at: 11.1, file: "pop" }, { at: 13.9, file: "carimbo" }, { at: 15.2, file: "pop" },
    { at: 17.66, file: "caixa" }, { at: 20.0, file: "notificacao" }, { at: 20.3, file: "pop" },
    { at: 23.0, file: "whoosh" }, { at: 25.24, file: "pop" }, { at: 26.3, file: "pop" }, { at: 27.0, file: "pop" },
    { at: 28.0, file: "pop" }, { at: 29.4, file: "pop" }, { at: 30.1, file: "pop" }, { at: 30.5, file: "tada" },
    { at: 31.3, file: "pop" }, { at: 31.9, file: "pop" }, { at: 32.4, file: "pop" }, { at: 33.0, file: "moeda" }, { at: 33.8, file: "pop" },
  ],
  voice: true,
  voiceFile: "ep1/voice.mp3",
};

// Uso: npm run entregar -- <N>   (ou: node entregar.mjs <N>)
// Valida, renderiza o EpN, normaliza o som para o TikTok, faz a cópia leve se passar de 30 MB e gera a capa.
// Antes de rodar: ajuste os defaultProps da composição Capa em Root.tsx para este episódio.
import { spawnSync } from "node:child_process";
import { mkdirSync, statSync } from "node:fs";

// N may carry one letter for a test version: "1b" renders the composition Ep1b into out/ep1b_final.mp4
const n = process.argv[2];
if (!/^\d+[a-z]?$/.test(n ?? "")) {
  console.error("uso: node entregar.mjs <número do episódio>");
  process.exit(2);
}
// n is digits plus at most one letter, so the command strings below carry no user text
const sh = (cmd) => {
  console.log(`\n> ${cmd}`);
  const r = spawnSync(cmd, { stdio: "inherit", shell: true });
  if (r.status !== 0) process.exit(r.status ?? 1);
};

mkdirSync("out", { recursive: true });
sh(`node validar.mjs ${n}`);
sh(`npx remotion render src/index.ts Ep${n} out/ep${n}.mp4 --codec=h264 --crf=18`);
// The raw mix sits near -20 LUFS. One-pass loudnorm landed at -15.3 on EP 2, and at 192k the AAC encoder pushed
// the true peak to +1.7 dBFS. So: measure, apply a plain gain, limit at -2 dB oversampled (catches inter-sample
// peaks), encode at 256k (no overshoot there), then measure the result.
const medir = (file) => {
  const r = spawnSync(`ffmpeg -hide_banner -nostats -i ${file} -af ebur128=peak=true:framelog=quiet -f null -`, { shell: true, encoding: "utf8" });
  const resumo = r.stderr.slice(r.stderr.lastIndexOf("Summary"));
  const I = parseFloat(resumo.match(/I:\s+(-?[\d.]+) LUFS/)?.[1]);
  const pico = parseFloat(resumo.match(/Peak:\s+(-?[\d.]+) dBFS/)?.[1]);
  if (Number.isNaN(I) || Number.isNaN(pico)) {
    console.error(`não consegui medir o som de ${file}`);
    process.exit(1);
  }
  return { I, pico };
};
const bruto = medir(`out/ep${n}.mp4`);
// +0.3 dB: the limiter takes back about that much
const ganho = (-14 - bruto.I + 0.3).toFixed(1);
sh(`ffmpeg -y -v error -i out/ep${n}.mp4 -c:v copy -af "volume=${ganho}dB,aresample=192000,alimiter=limit=0.79:attack=1:release=60:level=false,aresample=48000" -c:a aac -b:a 256k out/ep${n}_final.mp4`);
const som = medir(`out/ep${n}_final.mp4`);
console.log(`som: ${bruto.I} -> ${som.I} LUFS (alvo -14), pico ${som.pico} dBFS (ganho ${ganho} dB)`);
if (Math.abs(som.I + 14) > 1 || som.pico > -1) {
  console.error("AVISO  o som saiu fora do alvo (-14 ± 1 LUFS, pico até -1 dBFS): confira antes de postar");
}
if (statSync(`out/ep${n}_final.mp4`).size > 30e6) sh(`ffmpeg -y -v error -i out/ep${n}_final.mp4 -c:v libx264 -crf 28 -vf scale=720:-2 -c:a copy out/ep${n}_celular.mp4`);
sh(`npx remotion still src/index.ts Capa out/capa_ep${n}.png --frame=30`);
console.log(`\npronto: out/ep${n}_final.mp4 e out/capa_ep${n}.png`);

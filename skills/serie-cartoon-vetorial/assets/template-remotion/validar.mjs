// Uso: npm run validar -- <N>   (ou: node validar.mjs <N>)
// Confere os dados de src/episodes/epN.ts antes do render. ERRO impede a entrega; AVISO é regra de gancho e ritmo (roteiro.md).
// shortcut: usa o esbuild que o Remotion instala como dependência indireta; se uma versão futura deixar de trazer, declarar em package.json.
import { build } from "esbuild";
import { existsSync, readFileSync } from "node:fs";
import { resolve } from "node:path";
import { pathToFileURL } from "node:url";

// N may carry one letter for a test version: "1b" reads src/episodes/ep1b.ts, export ep1b
const n = process.argv[2];
if (!/^\d+[a-z]?$/.test(n ?? "")) {
  console.error("uso: node validar.mjs <número do episódio>");
  process.exit(2);
}
const fonte = `src/episodes/ep${n}.ts`;
if (!existsSync(fonte)) {
  console.error(`não achei ${fonte} (rode de dentro da pasta remotion/ do projeto)`);
  process.exit(2);
}
const out = `node_modules/.cache/validar-ep${n}.mjs`;
await build({ entryPoints: [fonte], bundle: true, packages: "external", format: "esm", platform: "node", outfile: out, logLevel: "error" });
const d = (await import(`${pathToFileURL(resolve(out)).href}?t=${Date.now()}`))[`ep${n}`];
if (!d) {
  console.error(`src/episodes/ep${n}.ts não exporta "ep${n}"`);
  process.exit(2);
}

const erros = [];
const avisos = [];
const s = (t) => `${t.toFixed(2)} s`;
const def = (x) => x !== undefined;
const EPS = 1e-6;

// every absolute time a shot uses, with a name for the message
const temposDoCorte = (c) =>
  [
    ...(c.labels ?? []).map((l) => [`rótulo "${l.text}"`, l.at]),
    ...(c.chars ?? []).flatMap((p) => [[`${p.who} (at)`, p.at], [`${p.who} (until)`, p.until], [`${p.who} (enter)`, p.enter], ...(p.flush ?? []).map((t) => [`${p.who} (flush)`, t])]),
    ...(c.props ?? []).flatMap((p) => [[`objeto ${p.kind} (at)`, p.at], [`objeto ${p.kind} (until)`, p.until]]),
    ["cta", c.cta],
    ...(c.split?.times ?? []).map((t) => ["tela A/B", t]),
    ["live (jumpAt)", c.river?.live?.jumpAt],
    ...(c.river?.live?.steps ?? []).map(([t]) => ["live (steps)", t]),
    ["peixe (fishAt)", c.river?.fishAt],
    ...(c.river?.timer ?? []).map((t) => ["relógio (timer)", t]),
    ...(c.river?.comments ?? []).map((m) => [`comentário de ${m.user}`, m.at]),
  ].filter(([, t]) => def(t));

d.shots.forEach((c, i) => {
  const antes = i ? d.shots[i - 1].to : 0;
  if (Math.abs(c.from - antes) > EPS) erros.push(`corte ${i + 1} começa em ${s(c.from)}, mas devia começar em ${s(antes)} (sem buraco nem sobreposição)`);
  if (c.to <= c.from) erros.push(`corte ${i + 1} termina antes de começar`);
  // a time before the shot is fine (the element is already on screen at its first frame); after the shot it never shows
  for (const [nome, t] of temposDoCorte(c)) if (t > c.to + EPS) erros.push(`corte ${i + 1}: ${nome} em ${s(t)} fica depois do fim do corte (${s(c.to)}) e nunca aparece`);
});
const fim = d.shots.at(-1)?.to ?? 0;
if (Math.abs(fim - d.duration) > EPS) erros.push(`o último corte termina em ${s(fim)}, mas duration é ${s(d.duration)}`);

d.sentences.forEach(([a, b, txt], i) => {
  if (!(a < b)) erros.push(`frase ${i + 1} ("${txt}") termina antes de começar`);
  if (i && a < d.sentences[i - 1][1] - EPS) erros.push(`frase ${i + 1} ("${txt}") começa antes de a anterior terminar`);
  if (b > d.duration + EPS) erros.push(`frase ${i + 1} ("${txt}") passa do fim do episódio`);
  if (txt.includes("*")) erros.push(`frase ${i + 1} tem asterisco, que apareceria na legenda`);
});
for (const p of d.pills) if (p.at > d.duration || p.to?.at > d.duration) erros.push(`pílula "${p.label}" entra depois do fim do episódio`);
for (const x of d.sfx) if (x.at > d.duration) erros.push(`efeito ${x.file} em ${s(x.at)} fica depois do fim do episódio`);

const falta = (p) => !existsSync(`public/${p}`);
if (falta("music.wav")) erros.push("falta public/music.wav (rode scripts/gerar_audio.py)");
if (d.voice && falta(d.voiceFile)) erros.push(`falta a narração public/${d.voiceFile}`);
for (const f of new Set(d.sfx.map((x) => x.file))) if (falta(`sfx/${f}.wav`)) erros.push(`falta o efeito public/sfx/${f}.wav`);
if (d.shots.some((c) => c.perfil) && falta("perfil.png")) erros.push("falta public/perfil.png para o card de perfil");

if (d.duration < 60) avisos.push(`episódio com ${d.duration} s: o normal é 60 a 120 s, e o EP 1 pede 75 ou mais`);
const media = d.duration / d.shots.length;
if (media > 5) avisos.push(`corte médio de ${media.toFixed(1)} s: mire em 3 a 5 s`);
const c0 = d.shots[0];
if (!c0.zoom && !(c0.chars ?? []).some((p) => p.scale >= 4)) avisos.push("o primeiro corte não tem zoom nem close: o primeiro quadro precisa mostrar o problema de perto");
if (![...(c0.labels ?? []), ...d.pills].some((x) => x.at <= 0)) avisos.push("nenhum rótulo ou pílula está na tela no quadro 0: use at negativo (ex.: -1) no texto do problema");
if (d.voice && d.sentences.length) {
  const [ini] = d.sentences[0];
  if (ini > 0.15) avisos.push(`a primeira fala só começa em ${s(ini)}: a voz abre o episódio no quadro 0 (scripts/tratar_voz.py tira o silêncio do começo)`);
  if (d.sfx.some((x) => x.at < ini + 0.3)) avisos.push("há efeito sonoro antes ou em cima da primeira palavra: nada disputa a abertura com a voz");
  const palavras = d.sentences.reduce((n, [, , txt]) => n + txt.split(/\s+/).length, 0);
  const pps = palavras / (d.sentences.at(-1)[1] - ini);
  // words as written: a number in digits counts as one, so the spoken rate is a little higher than this
  if (pps < 2.3) avisos.push(`fala a ${pps.toFixed(1)} palavras por segundo: mire em 2,5 a 2,8 (scripts/tratar_voz.py --palavras ${palavras})`);
  if (pps > 3.0) avisos.push(`fala a ${pps.toFixed(1)} palavras por segundo: está corrida, mire em 2,5 a 2,8 (trate a voz de novo com --palavras ${palavras})`);
  const pausas = d.sentences.filter(([a], i) => i && a - d.sentences[i - 1][1] > 0.45).length;
  if (pausas > 2) avisos.push(`${pausas} pausas de mais de 0,45 s entre frases: a narração arrasta (scripts/tratar_voz.py corta a 0,3 s)`);
}
const eventos = [...new Set([0, d.duration, ...d.shots.flatMap((c) => [c.from, ...temposDoCorte(c).map(([, t]) => t)]), ...d.pills.flatMap((p) => [p.at, p.to?.at]).filter(def)])]
  .filter((t) => t >= 0 && t <= d.duration)
  .sort((a, b) => a - b);
// the finale and the profile card animate on their own, with times that are not in the episode data
const animaSozinho = (t) => d.shots.some((c) => (c.scene === "finale" || c.perfil) && t >= c.from && t < c.to);
eventos.forEach((t, i) => {
  if (i && t - eventos[i - 1] > 3 && !animaSozinho(eventos[i - 1])) avisos.push(`nada novo entra na tela entre ${s(eventos[i - 1])} e ${s(t)}: ponha um close, rótulo, objeto ou troca de pose`);
});

const post = `../ep${n}/post.md`;
if (existsSync(post)) {
  const linha = readFileSync(post, "utf8").split(/\r?\n/).find((l) => l.startsWith("PARTE "));
  if (!linha) avisos.push(`${post} não tem a linha "PARTE N | ..."`);
  else if ([...linha].length > 70) avisos.push(`a legenda do post tem ${[...linha].length} caracteres (máximo ~70)`);
}

for (const a of avisos) console.log(`AVISO  ${a}`);
for (const e of erros) console.error(`ERRO   ${e}`);
console.log(`ep${n}: ${erros.length} erro(s), ${avisos.length} aviso(s)`);
process.exit(erros.length ? 1 : 0);

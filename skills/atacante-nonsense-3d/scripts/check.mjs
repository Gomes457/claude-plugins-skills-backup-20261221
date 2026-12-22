// Finds collisions, z-fighting and blocked faces before rendering: node check.mjs   (exit code 1 when it finds any)
import {bundle} from '@remotion/bundler';
import {openBrowser, renderStill, selectComposition} from '@remotion/renderer';
import path from 'node:path';

const serveUrl = await bundle({entryPoint: path.resolve('src/index.ts')});
const chromiumOptions = {gl: 'angle'};
const puppeteerInstance = await openBrowser('chrome', {chromiumOptions});
const composition = await selectComposition({serveUrl, id: 'Check', puppeteerInstance, chromiumOptions});
const t0 = Date.now();
const r = await new Promise((resolve, reject) => {
  setTimeout(() => reject(new Error('check timed out')), Number(process.env.LIMIT ?? 240) * 1000).unref();
  renderStill({serveUrl, composition, output: path.resolve('out/check.png'), puppeteerInstance, chromiumOptions, timeoutInMilliseconds: 540000,
    onBrowserLog: (l) => { if (l.text.startsWith('CHECK ')) resolve(JSON.parse(l.text.slice(6))); else if (l.type === 'error' || l.text.startsWith('CHECKING')) console.error(`[${((Date.now() - t0) / 1000).toFixed(0)}s]`, l.text.slice(0, 400)); }}).then(() => reject(new Error('page closed before the check ended')), reject);
}).finally(() => puppeteerInstance.close({silent: true}));
if (r.error) { console.error(r.error); process.exit(2); }
const unit = {colisao: (v) => `entra ${Math.round(v * 100)} cm`, 'z-fighting': (v) => `${Math.round(v * 100)}% da face`, camera: (v) => `${Math.round(v * 100)}% tapado`};
for (const kind of Object.keys(unit)) {
  const hs = r.hits.filter((h) => h.kind === kind).sort((a, b) => b.max - a.max);
  console.log(`\n${kind}: ${hs.length}`);
  for (const h of hs) console.log(`  ${h.from.toFixed(1)}-${h.to.toFixed(1)} s  ${h.a}  x  ${h.b}  ${unit[kind](h.max)} (pior em ${h.at.toFixed(1)} s)`);
}
console.log(`\n${r.samples} instantes medidos`);
process.exit(r.hits.length ? 1 : 0);

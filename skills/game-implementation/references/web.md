# Web / JavaScript / TypeScript

Docs: MDN (Canvas, WebGL, Web Audio, Gamepad API) and the chosen library's docs
(Phaser, PixiJS, Three.js, Babylon.js) at the version in `package.json`.

## Detection

`package.json` dependencies and scripts; bundler (Vite, webpack); TypeScript config.
No framework present and a small 2D game → plain TS + Canvas 2D is fine.

## Conventions

- Simulation core in plain TS modules with no DOM access → testable in Node (Vitest).
- Fixed-timestep loop:

```ts
const STEP = 1 / 60;
let acc = 0, last = performance.now();
function frame(now: number) {
  acc += Math.min((now - last) / 1000, 0.25); // clamp to avoid spiral of death
  last = now;
  while (acc >= STEP) { sim.step(STEP, input.sample()); acc -= STEP; }
  render(sim.state, acc / STEP);
  requestAnimationFrame(frame);
}
requestAnimationFrame(frame);
```

- Seeded RNG (e.g. a small mulberry32/xorshift implementation) for reproducibility.
- Input: track key state from `keydown`/`keyup` using `event.code` (layout
  independent); poll `navigator.getGamepads()` each frame; Pointer Events for touch.
- Audio: Web Audio requires a user gesture before starting the `AudioContext`.
- Handle `visibilitychange` (pause) and `devicePixelRatio` (crisp canvas).
- Expose `window.__game` (state + `step`) only in test builds for Playwright.

## Testing

Vitest for the core, Playwright for runtime; see
[test-runners.md](../../game-qa/references/test-runners.md).

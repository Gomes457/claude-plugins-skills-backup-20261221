---
name: game-qa
description: Use when a game rebuild, port, or feature is about to be called done, fixed, or matching the reference; when behaviour differs from the spec or reference; or when regression or performance testing is needed for a game project in any engine.
---

# Game QA

No claim without evidence. Evidence is test output, captured logs, screenshots, or
recordings produced in this session — not reasoning about the code.

## Procedure

1. **Build the scenario list** from `docs/tests/` (written by `game-mechanics`) and
   the P0/P1 spec rows. Missing scenarios: write them with
   [test-scenario.md](../game-cloner-pro/templates/test-scenario.md).
2. **Make runs reproducible**: fixed RNG seed, scripted inputs, fixed timestep where
   possible, known start state. A test that cannot be repeated cannot prove a fix.
3. **Automate what is deterministic** — rules, scoring, state transitions, AI
   decisions, physics integration over N fixed steps. Use the engine test runners
   listed in [test-runners.md](references/test-runners.md). Write the failing test
   first for every bug (`superpowers:test-driven-development`).
4. **Verify runtime behaviour** for what unit tests cannot cover: launch the game,
   drive it (scripted input or Studio/editor automation), capture logs and
   screenshots. Note exactly what was run.
5. **Compare with the reference**: same scenario, measured values side by side with
   tolerances. Log every mismatch in
   [discrepancy-log.md](../game-cloner-pro/templates/discrepancy-log.md) (copy to
   `docs/discrepancy-log.md`).
6. **Fix loop**: hand each discrepancy to `superpowers:systematic-debugging`; after
   each fix rerun that scenario, then the full regression suite.
7. **Performance**: measure frame time on the target platform with the engine
   profiler for a worst-case scene (max entities/effects). Record numbers vs budget.
8. **Report**: pass/fail table with evidence paths, open discrepancies, known
   limitations, and anything not tested (and why).

## Rules

- Report failures with their output; never round a FAIL up to PASS.
- "Untested" is a valid, required status — say it instead of implying coverage.
- If the game cannot be run in this environment (engine not installed, no
  display), say so explicitly and limit claims to what static checks and unit
  tests proved.
- Before the final "done": `superpowers:verification-before-completion`.

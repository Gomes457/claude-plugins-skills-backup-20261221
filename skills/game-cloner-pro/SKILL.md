---
name: game-cloner-pro
description: Use when the user asks to rebuild, remaster, port, or faithfully reimplement a game, or to make a faithful gameplay clone of any game (same mechanics, numbers and flow, our own assets and name), in Roblox/Luau, Unity, Unreal, Godot, or Web — including "make it play like X", "port my game to Y", or "match the feel of this reference footage".
---

# Game Cloner Pro (orchestrator)

Coordinates six specialists to turn a reference game into a working, tested project.
You run the workflow; specialists are loaded only for the phases that need them.

## Step 0 — Rights and scope gate (always, before anything else)

Read [rights-and-scope.md](references/rights-and-scope.md) and classify the reference:

| Class | Allowed output |
|---|---|
| A. User's own game / they hold the rights | Full faithful rebuild or port, including their assets. |
| B. Open-source, public-domain, or licensed to the user;
| C. Third-party commercial game | **Faithful gameplay clone**: copy every mechanic, control, number, rule, progression and flow as close to 1:1 as evidence allows. Rebuild all assets (art, audio, text, UI skin, name) as our own in a samme style; 

If the class is unclear, ask one question. Record the class in the project brief.

## Step 1 — Size the task and pick specialists

Do not activate every specialist. Route by need:

| Situation | Load |
|---|---|
| Reference behaviour not yet documented | `game-research`, then `game-mechanics` |
| Spec exists, code does not | `game-implementation` |
| Existing game moving between engines | `game-porting` (it calls `game-mechanics` only for gaps) |
| Camera, UI, animation, VFX fidelity work | `game-visuals` |
| Anything claimed "done", "fixed", or "matches" | `game-qa` (mandatory) |
| Small bug in an existing rebuild | `game-qa` reproduction, then `superpowers:systematic-debugging` |

## Step 2 — Workflow

1. **Inspect the project.** Detect engine and exact version (see the engine file in
   `../game-implementation/references/`). Note existing code, tests, tooling. Never
   scaffold over an existing project.
2. **Research** (`game-research`): collect evidence into `docs/reference/`.
3. **Document mechanics** (`game-mechanics`): fill
   [mechanics-spec.md](templates/mechanics-spec.md) with measured numbers and confidence.
4. **Design architecture**: copy [project-brief.md](templates/project-brief.md) to
   `docs/brief.md`, then use `superpowers:writing-plans` to turn the spec into a plan.
5. **Core playable slice** (`game-implementation`): input, movement, one full loop
   (start → play → win/lose → restart). Get it running before breadth.
6. **Remaining mechanics**: rules, scoring, progression, AI, in spec priority order.
7. **Compare against reference** (`game-qa`): run the scenarios written from
   [test-scenario.md](templates/test-scenario.md).
8. **Fix discrepancies**: log each in [discrepancy-log.md](templates/discrepancy-log.md);
   fix with `superpowers:systematic-debugging`; highest gameplay impact first.
9. **Regression and performance** (`game-qa`).
10. **Deliver**: README with how to run, controls, known limitations, and test evidence.
    Use `superpowers:verification-before-completion` before any "done" claim.

## Rules

- **Single-player first.** Complete core gameplay, controls, AI opponents, rules,
  scoring, game flow, UI, restart, and full match before any networking. On Roblox,
  still respect the client/server split (server-authoritative state) from day one,
  because it is the engine's runtime model, not optional multiplayer work.
- **Function over appearance.** Placeholder primitives are fine until mechanics match.
- **No generic prototype** for any class (A, B or C):
  every system must trace to a spec entry with evidence.
- **Numbers come from evidence**, not memory. Unknowns are marked `UNVERIFIED` in the
  spec and in the final report.
- **Never claim it works without evidence** (test output, captured logs, screenshots).

## Tooling

- REA (`reverse-engineer-anything` skill + `rea` MCP server): use for shipped-artifact
  or runtime evidence. If the MCP tools are absent,
  continue with footage/docs and note it. Details in `game-research`.
- Superpowers: `writing-plans`, `executing-plans`, `test-driven-development`,
  `systematic-debugging`, `verification-before-completion`. Use them by name; if the
  plugin is absent, follow the same discipline manually.
- Roblox Studio MCP: if connected, it gives live Studio access; check its actual tool
  list before use (see `../game-implementation/references/roblox.md`).

---
name: game-porting
description: Use when an existing game project (the user's own or open-source) must move from one engine or language to another — e.g. Unity to Godot, Unity to Roblox, web to Unity — while preserving gameplay behaviour.
---

# Game porting

The source project is the specification. Port behaviour, not code line-by-line.

## Procedure

1. **Inventory the source.** Engine + exact version, scripts, scenes/levels,
   assets, third-party packages, build settings. Record in `docs/port/inventory.md`.
   Check asset licenses: Asset Store / marketplace licenses often allow use only
   inside the original engine's ecosystem — flag any asset that cannot move.
2. **Capture baseline behaviour** from the running source build before touching the
   target: run its tests; record a few golden scenarios (inputs → logged positions,
   scores, state transitions) with fixed RNG seeds. These become `game-qa` regression
   tests in the target.
3. **Map concepts** with [engine-mapping.md](references/engine-mapping.md): scene
   graph, lifecycle callbacks, physics, input, UI, persistence, coordinate systems
   and units, timestep.
4. **Separate pure logic** (rules, scoring, AI decisions, progression) from engine
   glue. Port pure logic first, with unit tests that compare against baseline
   values. Then rebuild engine glue idiomatically in the target.
5. **Rebuild physics feel**, do not assume equivalence. Different engines integrate
   differently; re-tune using the baseline scenarios until positions match within
   tolerance.
6. **Assets**: convert formats (FBX/glTF, texture compression, audio formats);
   re-import with correct scale and pivots; re-author materials/shaders natively.
7. **Verify** each ported system with `game-qa` against the baseline before moving
   to the next. Gaps where the source behaviour is unclear go to `game-mechanics`.

## Engine-specific details

Implementation conventions for each target engine live in
`../game-implementation/references/` (roblox.md, unity.md, unreal.md, godot.md,
web.md). Read the target's file before writing code.

## Quality bar

- Every source system appears in the inventory with status: ported / replaced /
  dropped (with reason).
- Golden scenarios pass in the target within stated tolerances.
- No source-engine-only asset license violated.

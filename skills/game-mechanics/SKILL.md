---
name: game-mechanics
description: Use when reference evidence for a game exists and its gameplay loop, movement, physics, collisions, timing, controls, rules, scoring, progression, or AI must be turned into a measurable spec — or when an implementation "feels wrong" and the intended values are unknown.
---

# Game mechanics

Turn evidence into `docs/mechanics-spec.md` using
[mechanics-spec.md](../game-cloner-pro/templates/mechanics-spec.md). The spec is the
contract that implementation and QA both test against.

## Procedure

1. **Core loop first.** One paragraph, then the game-state table. If you cannot
   draw the state machine, research is incomplete — go back to `game-research`.
2. **Controls.** Every action, every device, plus input buffering and coyote/grace
   windows. Note whether actions fire on press or release.
3. **Measure movement and physics** with
   [measurement.md](references/measurement.md). Convert pixels/frames to engine units
   once, state the conversion, then derive gravity and jump velocity from apex
   height and time-to-apex rather than guessing either.
4. **Collisions.** Shapes, layers/masks, one-way platforms, slopes, hitbox vs
   hurtbox, invulnerability frames, knockback vectors.
5. **Rules and scoring.** One row per rule with trigger, effect, numbers. Include
   edge cases: ties, simultaneous events, overtime, score caps, what resets on death.
6. **Progression.** Unlock order, difficulty curve (table by level/wave/time),
   economy sinks and sources.
7. **AI.** Per agent: finite state machine (or behaviour tree), perception limits,
   reaction delay, deliberate imperfection (aim error, decision noise), difficulty
   knobs. AI that plays perfectly is a discrepancy, not an improvement.
8. **Prioritise** P0/P1/P2 and list every `UNVERIFIED` value with how to verify it.
9. **Derive test scenarios**: for each P0 row, write one scenario with the
   [test-scenario.md](../game-cloner-pro/templates/test-scenario.md) template into
   `docs/tests/`. These feed `game-qa`.

## Quality bar

- Every number has a unit, a confidence tag (M/D/E/UNVERIFIED), and an evidence id.
- Derived values show the formula (e.g. `g = 2h / t²`).
- Timing values state whether they are per-frame at a fixed rate or in seconds.
- Engine-independent: no engine API names in the spec.

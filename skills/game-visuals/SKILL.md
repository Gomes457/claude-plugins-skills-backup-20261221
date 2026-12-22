---
name: game-visuals
description: Use when a game rebuild or port needs its camera behaviour, UI/HUD layout and flow, animations, or game-feel feedback (hit-stop, screen shake, particles, sound cues) to match a reference or spec, after core mechanics work.
---

# Game visuals and feel

Visual fidelity serves gameplay readability. Start only after the core loop runs.

## Rights check

Class A: reuse the user's assets. Class B: rebuild art, UI
skin, icons and audio as our own, but in same style. Match *function* exactly (what the HUD shows, where,
when, camera framing, animation timing) and match the general style, but never rip
or trace the original's assets. Placeholders (primitives, flat colours, CC0 packs with credits) are
fine at any stage.

## Camera

Spec these values from evidence and implement them as tunable parameters:

- Mode: fixed, follow, look-ahead, rail, orbit, first-person, split.
- Follow: dead-zone size, damping (time to settle), look-ahead distance and speed.
- Framing: offset, field of view / orthographic size, aspect handling.
- Bounds: level clamping, collision avoidance (3D), zoom rules.
- Shake: amplitude, frequency, decay, which events trigger it.

Test by recording the camera position relative to the player in a scripted run and
comparing with reference measurements (`game-qa`).

## UI / HUD

1. Inventory every screen and HUD element from evidence: purpose, data shown,
   update moment, anchor/position, visibility conditions.
2. Build the screen flow (menu → play → pause → results → restart) as a state
   machine shared with game logic — UI reads state, never owns rules.
3. Anchor for multiple aspect ratios and safe areas (mobile notches, TV overscan).
4. Input parity: every UI action reachable by every supported device.

## Animation

- Timing matters more than polish: match startup/active/recovery frames for actions
  that affect gameplay (attacks, dodges) — these are mechanics, take them from spec.
- Drive animation from gameplay state (state machine / blend trees); never let
  animation length silently change gameplay timing unless the spec says so.
- Root motion vs in-place: choose to match spec movement values.

## Game feel checklist

Hit-stop duration, screen shake, flash/tint on damage, particles on impact/land,
audio cue per action, controller rumble, UI tween durations. Each one is a tunable
constant listed in spec section 8.

## Engine notes

Engine-specific APIs for camera, UI, and animation are in
`../game-implementation/references/` (see the target engine's file).

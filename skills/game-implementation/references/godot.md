# Godot / GDScript

Docs: https://docs.godotengine.org/en/stable (switch to the project's version).

## Detection

- `project.godot` → `config/features=PackedStringArray("4.3", ...)`. Godot 3 projects
  (`config_version=4`) use different APIs (`KinematicBody2D`, `yield`) — do not mix.
- Addons in `addons/` (GUT, GdUnit4, etc.).

## Conventions (Godot 4)

- Static typing everywhere: `var speed: float = 200.0`, typed function signatures.
- Pure rules in `RefCounted` scripts with `class_name`, testable headless.
- Config as a custom `Resource` (`.tres`) with `@export` fields mirroring the spec.
- `CharacterBody2D/3D` + `move_and_slide()` in `_physics_process(delta)`
  (default 60 ticks/s, `physics/common/physics_ticks_per_second`).
- Gravity: `ProjectSettings.get_setting("physics/2d/default_gravity")` (980 px/s² by
  default in 2D) — override with the spec value.
- Signals for decoupling; connect with `signal_name.connect(callable)`; autoload
  singletons only for truly global services (game flow, audio).
- `await get_tree().create_timer(t).timeout` for simple delays; `Tween` via
  `create_tween()`.

## Input

Project Settings → Input Map actions; `Input.is_action_just_pressed("jump")`.
Buffer presses in `_unhandled_input` if they must survive to the next physics tick.

## Camera / UI / animation

`Camera2D` (position smoothing, drag margins map to dead zone) / `Camera3D`.
UI with `Control` nodes, anchors, and containers. `AnimationPlayer` /
`AnimationTree` state machines.

## Testing

GUT or GdUnit4 headless; see [test-runners.md](../../game-qa/references/test-runners.md).

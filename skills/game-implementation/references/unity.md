# Unity / C#

Docs: https://docs.unity3d.com (select the exact version from `ProjectSettings/ProjectVersion.txt`).

## Detection

- `ProjectVersion.txt` → `m_EditorVersion` (e.g. `6000.0.23f1`, `2022.3.x`).
- `Packages/manifest.json` → Input System (`com.unity.inputsystem`), URP/HDRP,
  Cinemachine, Test Framework, Netcode (ignore until SP is done).
- Check `ProjectSettings` → Player → Active Input Handling (old, new, or both).

## Conventions

- Pure simulation in plain C# classes (no `MonoBehaviour`) inside an assembly
  definition (`.asmdef`) so EditMode tests can reference it.
- `MonoBehaviour`s are thin adapters: read input, call the core, apply results.
- Config as `ScriptableObject` assets holding spec values.
- Physics in `FixedUpdate` (default `Time.fixedDeltaTime` 0.02 s); input sampled in
  `Update` and consumed in `FixedUpdate` (buffer presses so none are lost).
- `Rigidbody` interpolation on for player-visible bodies; character controllers via
  `CharacterController` or kinematic `Rigidbody` + casts for precise platformer feel.
- Unity 6 renamed `Rigidbody.velocity` to `linearVelocity` — check the version.
- Events: C# `event Action<T>`; unsubscribe in `OnDisable`.
- Avoid per-frame allocations (LINQ, `GetComponent` in `Update`, string concat).

## Input System

Create an `.inputactions` asset with action maps (Gameplay, UI); generate the C#
class or use `PlayerInput`. Bind keyboard, gamepad, and touch per spec.

## Camera / UI / animation

Cinemachine for follow cameras (dead zone, damping map directly to spec values).
uGUI with Canvas Scaler (Scale With Screen Size) or UI Toolkit. Animator state
machines driven by parameters set from simulation state.

## Testing

Unity Test Framework EditMode for core logic, PlayMode for integration. See
[test-runners.md](../../game-qa/references/test-runners.md).

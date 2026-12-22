# Engine concept mapping

Verify names against the exact engine version's documentation; APIs change.

## Core structure

| Concept | Roblox | Unity | Unreal | Godot 4 | Web (TS) |
|---|---|---|---|---|---|
| Object in world | Instance (Part/Model) | GameObject + Components | Actor + Components | Node | your entity type |
| Reusable template | Model in ReplicatedStorage / packages | Prefab | Blueprint class | PackedScene (.tscn) | factory function |
| Level | Place / Workspace | Scene | Level (.umap) | Scene | level data JSON |
| Per-frame update | `RunService.Heartbeat` / `RenderStepped` (client) | `Update()` | `Tick()` | `_process(delta)` | `requestAnimationFrame` |
| Fixed physics step | `RunService.PreSimulation` (engine physics steps internally at 240 Hz) | `FixedUpdate()` (default 0.02 s) | physics substepping settings | `_physics_process(delta)` (default 60 Hz) | own fixed-step accumulator |
| Init | script runs on load / `.Init()` pattern | `Awake()`/`Start()` | `BeginPlay()` | `_ready()` | constructor/init |
| Events | BindableEvent / RemoteEvent / `:Connect` | C# events / UnityEvent | Delegates / multicast | signals | EventTarget / emitter |

## Coordinates and units

| | Up axis | Handedness | Default unit |
|---|---|---|---|
| Roblox | +Y | right-handed | stud (Roblox treats 1 stud ≈ 0.28 m) |
| Unity | +Y | left-handed | 1 unit = 1 m |
| Unreal | +Z | left-handed | 1 uu = 1 cm |
| Godot | +Y | right-handed | 1 unit = 1 m |
| Web 2D canvas | +Y is **down** | — | px |

Convert gravity and speeds when changing units (e.g. Unity 9.81 m/s² ↔ Unreal 981 cm/s²).
Roblox default `Workspace.Gravity` is 196.2 studs/s².

## Input

| Roblox | Unity | Unreal | Godot | Web |
|---|---|---|---|---|
| `ContextActionService`, `UserInputService` | Input System (actions) | Enhanced Input (Input Actions + Mapping Contexts) | InputMap actions, `Input.is_action_pressed` | `keydown`/`keyup`, Gamepad API, Pointer Events |

## UI

| Roblox | Unity | Unreal | Godot | Web |
|---|---|---|---|---|
| ScreenGui + Frames / TextLabels | uGUI Canvas or UI Toolkit | UMG widgets | Control nodes | DOM/CSS or canvas |

## Persistence

| Roblox | Unity | Unreal | Godot | Web |
|---|---|---|---|---|
| DataStoreService (server only) | PlayerPrefs / files | SaveGame objects | `ConfigFile` / `FileAccess` in `user://` | localStorage / IndexedDB |

## Pitfalls

- Coroutines (Unity) vs `task.wait`/`task.spawn` (Roblox) vs `await` signals (Godot):
  rewrite timing logic explicitly; do not emulate frame-for-frame.
- Physics materials (friction/bounciness combine modes) differ per engine — re-tune.
- Rotation representations: quaternions vs Euler order differ; convert through
  quaternions.

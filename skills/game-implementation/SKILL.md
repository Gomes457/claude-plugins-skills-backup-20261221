---
name: game-implementation
description: Use when a game mechanics spec or port plan exists and gameplay code must be written or extended in Roblox/Luau, Unity/C#, Unreal/C++, Godot/GDScript, or Web JavaScript/TypeScript — controls, movement, rules, scoring, AI, game flow, or restart.
---

# Game implementation

Build from `docs/mechanics-spec.md`. Every system traces to a spec row.

## 1. Detect engine and version (before writing code)

| Engine | Where the version lives | Reference |
|---|---|---|
| Roblox | `default.project.json` (Rojo), `wally.toml`, `rokit.toml`/`aftman.toml`; Studio build in Help → About | [roblox.md](references/roblox.md) |
| Unity | `ProjectSettings/ProjectVersion.txt`, `Packages/manifest.json` | [unity.md](references/unity.md) |
| Unreal | `<Project>.uproject` → `EngineAssociation` | [unreal.md](references/unreal.md) |
| Godot | `project.godot` → `config/features` | [godot.md](references/godot.md) |
| Web | `package.json`, lockfile | [web.md](references/web.md) |

Read the matching reference. When unsure of an API in that version, check the
official docs (create.roblox.com/docs, docs.unity3d.com, dev.epicgames.com,
docs.godotengine.org, MDN) rather than relying on memory.

## 2. Architecture (same shape in every engine)

```
Input layer      → maps devices to abstract actions (no game rules here)
Simulation core  → pure rules: state, movement integration, scoring, AI decisions
                   deterministic: fixed timestep, seeded RNG, step(dt, actions)
Presentation     → rendering, camera, UI, audio, VFX; reads state, never writes rules
Game flow        → state machine: Menu → Playing → Paused → RoundEnd → Results → restart
Config           → all tunables from the spec in one data file/module
```

Keep the simulation core testable without the engine running where the engine
allows it (pure C# classes, Luau ModuleScripts, plain TS modules, GDScript
RefCounted classes).

## 3. Build order

1. Config module populated from the spec (values + units + spec row ids in names
   or a mapping table).
2. Input layer for all target devices.
3. Player movement and collision — validate against P0 movement scenarios now.
4. Game flow with a complete loop including **restart that resets all state**.
5. Rules and scoring; then AI; then progression.
6. Hand to `game-visuals` for camera/UI/animation fidelity, `game-qa` for
   verification. Use `superpowers:test-driven-development` for rule/scoring logic.

## 4. Quality bar

- Single-player complete before any networking (except Roblox's mandatory
  client/server split — see roblox.md).
- No magic numbers outside the config module.
- Restart leaves no leaked objects, connections, timers, or stale state (QA checks
  this by restarting 10× and comparing object/connection counts).
- Frame-rate independence: movement uses `dt` or fixed step; verify at 30 and 144 fps
  where the engine allows capping.
- Match the project's existing style, folders, and tooling when extending a project.

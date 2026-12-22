# Test runners per engine

Check what the project already uses before adding anything. Confirm flags against
the installed version (`--help`), since they change between releases.

## Roblox / Luau

- Unit tests: **TestEZ** (Roblox, `describe/it/expect`) or **Jest Lua**
  (`jsdotlua/jest-lua`). Install via Wally if the project uses Wally.
- Running outside Studio: **run-in-roblox** (opens a place in Studio, runs a script,
  streams output) or **Lune** for pure-Luau modules that do not touch Roblox APIs.
- Lint/format: **selene** (`selene src`), **StyLua** (`stylua --check src`).
- Type check: `luau-lsp analyze` (with a Roblox definitions file), or Studio's
  script analysis. Use `--!strict` in new modules.
- Live verification: if the Roblox Studio MCP is connected, use its play-mode,
  Luau execution, console-output, and screen-capture tools (check the session's tool
  list for exact names) to start a play test, drive input, and capture output.

## Unity

- Unity Test Framework: EditMode (pure logic) and PlayMode (runtime) tests.
- CLI: `Unity -batchmode -projectPath . -runTests -testPlatform EditMode -testResults results.xml`
  (repeat with `PlayMode`). Exit code ≠ 0 on failure; read the XML.
- Profiling: Unity Profiler / Profile Analyzer; frame time in the Game view stats is
  editor-inflated — profile a development build.

## Unreal

- Automation framework (`IMPLEMENT_SIMPLE_AUTOMATION_TEST`) and Functional Tests
  placed in maps.
- CLI: `UnrealEditor-Cmd <Project>.uproject -ExecCmds="Automation RunTests <Filter>;Quit" -unattended -nullrhi -log`
- Profiling: Unreal Insights, `stat unit`, `stat fps`.

## Godot 4

- **GUT** or **GdUnit4** (addons). Headless run for GUT:
  `godot --headless -s res://addons/gut/gut_cmdln.gd` — check the addon's README for
  the exact command in its installed version.
- Parse check: `godot --headless --check-only --script res://path.gd`.
- Profiling: built-in Debugger → Profiler/Monitors.

## Web (JS/TS)

- Logic: **Vitest** or Jest. Keep simulation code free of DOM so it runs in Node.
- Runtime/E2E: **Playwright** — load the game, send keyboard input, read state
  exposed on `window.__game` in test builds, compare screenshots.
- Profiling: browser DevTools Performance panel; aim for < 16.7 ms frame at 60 fps.

## Deterministic simulation pattern (all engines)

Expose `step(dt_fixed, inputs)` on the simulation core, seed the RNG, feed a
recorded input list, and assert on state after N steps. This is the backbone of
reference comparison and regression tests.

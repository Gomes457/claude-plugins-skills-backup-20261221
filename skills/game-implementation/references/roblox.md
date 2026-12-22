# Roblox / Luau

Primary docs: https://create.roblox.com/docs and the Luau reference https://luau.org.

## Project detection

- **Rojo project**: `default.project.json` maps `src/` folders to services. Build/sync
  with `rojo serve` (Studio plugin) or `rojo build -o game.rbxl`.
- Toolchain manager: `rokit.toml` (Rokit) or `aftman.toml` (Aftman) pins rojo,
  wally, selene, stylua versions. Use the pinned versions.
- Packages: `wally.toml` → `Packages/` (shared) and `ServerPackages/`.
- **Studio-only project** (no files): work through the Roblox Studio MCP if
  connected, or ask the user to export / set up Rojo. Never assume file access.

## Roblox Studio MCP

When connected, the session lists tools named `mcp__Roblox_Studio__*`. Builds
observed in this environment exposed, among others: `get_studio_state`,
`search_game_tree`, `inspect_instance`, `script_read`, `script_search`,
`script_grep`, `multi_edit`, `execute_luau`, `start_stop_play`,
`get_console_output`, `screen_capture`, `user_keyboard_input`, `user_mouse_input`,
`character_navigation`. Confirm the list in your session; then:

1. `get_studio_state` / `search_game_tree` to inspect the place before editing.
2. Edit scripts; run `start_stop_play` to enter play mode.
3. Drive input (`user_keyboard_input`, `character_navigation`), read
   `get_console_output`, capture `screen_capture` as QA evidence.
4. Stop play mode before further edits.

## Client/server model (mandatory, even for single-player)

| Location | Runs on | Put here |
|---|---|---|
| `ServerScriptService` | server | game flow, rules, scoring, AI, spawning, DataStores |
| `ServerStorage` | server only | maps, NPC templates not needed on client |
| `ReplicatedStorage` | both | shared ModuleScripts (config, pure logic), RemoteEvents, assets |
| `StarterPlayer/StarterPlayerScripts` | client | input, camera, UI controllers, local VFX |
| `StarterGui` | client | ScreenGuis |

- Server is authoritative for rules and score. The client sends *intents* via
  `RemoteEvent` (e.g. `RequestAction:FireServer("Kick", direction)`); the server
  validates (rate, range, state) and applies.
- Use `UnreliableRemoteEvent` for high-frequency cosmetic updates only.
- Never trust client-sent positions or values for scoring.
- For a single-player experience, set the server size to 1 in game settings but
  keep the split — Roblox always runs a server.

## Luau conventions

- `--!strict` at the top of new modules; type annotations on public functions.
- ModuleScript per system returning a table; avoid `_G`/`shared`.
- `task.spawn`, `task.delay`, `task.wait` (not legacy `wait`/`spawn`/`delay`).
- Store every `RBXScriptConnection` and `:Disconnect()` on cleanup; or use a
  maid/trove pattern. Restart must leave zero leaked connections.
- Use `CollectionService` tags for entity behaviours instead of scripts inside
  every clone.
- Deterministic randomness: `Random.new(seed)`, never `math.random` in testable code.

## Movement and physics

- Default character: `Humanoid.WalkSpeed` 16 studs/s; with `UseJumpPower` the
  default `JumpPower` is 50, otherwise `JumpHeight` 7.2 studs; `Workspace.Gravity`
  196.2 studs/s². Derive spec values: `JumpPower = sqrt(2 · Gravity · JumpHeight)`.
- Custom controllers: set `Humanoid` states or use a custom character with
  `LinearVelocity`/`AlignOrientation` constraints; update in
  `RunService.PreSimulation` (physics) or `RunService.Heartbeat`.
- Physics ownership: parts near a player are simulated by that client by default;
  for server-authoritative balls/NPCs call `part:SetNetworkOwner(nil)`, accepting
  extra latency, or `SetNetworkOwner(player)` for responsiveness with server checks.
- Collision filtering: `CollisionGroup` on parts + `PhysicsService:RegisterCollisionGroup`
  / `CollisionGroupSetCollidable`.
- Raycasts: `workspace:Raycast(origin, direction, RaycastParams)`; shape casts:
  `workspace:Spherecast`, `workspace:Blockcast`. Overlap: `workspace:GetPartBoundsInBox`.

## Input

- `ContextActionService:BindAction` for actions with automatic mobile buttons.
- `UserInputService` for raw keyboard/mouse/gamepad/touch; check
  `UserInputService.TouchEnabled`, `GamepadEnabled` for device-specific UI.

## Camera, UI, animation

- Camera: `workspace.CurrentCamera`; custom cameras set `CameraType = Enum.CameraType.Scriptable`
  and update in `RunService:BindToRenderStep(name, Enum.RenderPriority.Camera.Value, fn)`.
- UI: `ScreenGui` (`ResetOnSpawn = false` for persistent HUDs), `UIScale`,
  `UIAspectRatioConstraint`, scale-based `UDim2` sizes; respect `GuiService`
  safe-area insets on mobile.
- Tweens: `TweenService:Create(instance, TweenInfo.new(t, style, dir), goals)`.
- Animation: `Animator:LoadAnimation(animation)` on the Humanoid's `Animator`;
  animations must be owned by the user or group publishing the experience.

## AI / NPCs

- `PathfindingService:CreatePath(agentParams)` + `path:ComputeAsync`, follow
  waypoints with `Humanoid:MoveTo`; recompute on `path.Blocked`.
- Run AI decisions on the server at a fixed tick (e.g. 10 Hz via accumulated
  `Heartbeat` dt), not every frame.

## Persistence

`DataStoreService` (server only, rate-limited, wrap in `pcall` with retries).
Studio needs "Enable Studio Access to API Services" to test DataStores.

## Suggested Rojo layout

```
src/
  shared/      -> ReplicatedStorage.Shared   (Config.luau, pure rule modules)
  server/      -> ServerScriptService.Server (GameFlow, Rules, AI)
  client/      -> StarterPlayer.StarterPlayerScripts.Client (Input, Camera, UI)
tests/         -> TestEZ/Jest Lua specs for shared modules
```

## Quality checks

`selene src`, `stylua --check src`, unit tests (see
[test-runners.md](../../game-qa/references/test-runners.md)), then a Studio play
test with console output captured.

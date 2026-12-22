# /setup-engine — Roblox (Luau, built live in Roblox Studio through its MCP)

> Part of `/setup-engine`. `SKILL.md` names when to read this file; the settings it
> resolved and the rules under its later headings still apply here.

Read when the engine is **Roblox** (`/setup-engine roblox`). For Roblox it replaces
Sections 3, 6, 7 and 7.5 and gives the values Sections 4, 5 and 5.5 write;
Sections 8 and 12 still apply. Never load `godot-language-config.md`.

**In this file:** R1 How the game is built · R2 Studio check · R3 The values to
write · R4 Reference docs · R5 No scaffold · R6 The specialist

## R1. How the game is built

The game lives in a Roblox **place** open in Roblox Studio, not in files. Claude
reads and edits it through the **Roblox Studio MCP** (`mcp__Roblox_Studio__*`):

| Need | Tool |
|---|---|
| See the open place, play state | `get_studio_state`, `search_game_tree`, `inspect_instance` |
| Read scripts | `script_read`, `script_grep`, `script_search` |
| Create or change scripts and instances | `multi_edit`, `execute_luau` |
| Play-test and read output | `start_stop_play`, `get_console_output`, `screen_capture` |
| Save | `save_place` |

There is no version to pin: Roblox updates Studio itself. `src/` is optional — a
place for Luau modules mirrored out of Studio for review and commits, never the
source of truth unless the person adds Rojo later.

## R2. Studio check

Call `get_studio_state`. No Studio connected: say "Open Roblox Studio with the MCP
plugin on and a place open, then run `/setup-engine roblox` again", and stop
writing nothing.

## R3. The values to write (Sections 4, 5 and 5.5)

**CLAUDE.md** (Section 4), with the import line `@docs/engine-reference/roblox/VERSION.md`:

```markdown
- **Engine**: Roblox (Studio, live; edited through the Roblox Studio MCP)
- **Language**: Luau (`--!strict` where practical)
- **Build System**: none — the place is saved and published from Studio
- **Asset Pipeline**: Roblox asset IDs (Creator Store / uploads), referenced in code
```

**technical-preferences.md** (Section 5): Engine Roblox, language Luau. Naming:
ModuleScripts and classes PascalCase (`InventoryService`); locals and functions
camelCase; constants SCREAMING_SNAKE; RemoteEvents PascalCase verbs
(`PurchaseItem`). Specialist row: `roblox-specialist`.

**`project.yaml`** (Section 5.5):

```yaml
engine:
  name: "Roblox"
  version: "live"
  language: "Luau"
  rendering: "Roblox (Future lighting)"
  physics: "Roblox physics"

specialists:
  code: "roblox-specialist"
  shader: "roblox-specialist"
  ui: "roblox-specialist"
  additional: []

naming:
  classes: PascalCase
  variables: camelCase
  constants: SCREAMING_SNAKE
  signals: PascalCase
  files: PascalCase
  scenes: PascalCase
```

- `Roblox` with the capital: the check is case-sensitive.
- No `commands` block: build, test and run happen in Studio through the MCP
  (`start_stop_play` + `get_console_output`), so the shell commands stay unset
  and the checks that run them say NOT ASSESSED.

## R4. Reference docs (Sections 6 and 7)

Write `docs/engine-reference/roblox/VERSION.md` with: engine Roblox, "live
(updated by Roblox)", language Luau, and one line: "Check APIs against the Roblox
skills (`roblox-luau`, `roblox-gui`, `roblox-building`, `roblox-lighting`) and
`mcp__Roblox_Studio__get_roblox_skill` before assuming an API exists."

## R5. No scaffold (Section 7.5)

Nothing is copied into the project. The place is the project.

## R6. The specialist (Section 9)

The specialist is `roblox-specialist` (`.claude/agents/roblox-specialist.md`).

---
name: phantastic-ui-pack
description: Builds a polished, Roblox-simulator-style UI (HUD, Shop, Inventory, Rebirth) in the creator's Roblox Studio place, themed from a fill-in brief or reference image. Use when the user asks for the Phantastic UI Pack, pastes its brief, or wants a shop / inventory / rebirth UI in this style.
---

# Phantastic UI Pack

A free UI kit by **Phantastic Creations**. It installs a complete, ready-to-play simulator UI into the creator's
Roblox Studio place through the Studio MCP connection, then themes it to their game.

What it builds:
- **HUD** — Shop / Rebirth / Items tiles (each opens its window), currency, XP bar, 9-slot hotbar.
  Only working buttons ship by default; the HUD also supports top pills, a right rail and top-right utility tiles
  for buttons the creator's game actually uses (see the commented examples in `Data.HUD`). Never add a HUD button
  unless it opens a window or the creator has a feature for it.
- **Shop** — Robux tab (featured bundle + gamepasses) and Cash tab (egg with odds + item grid)
- **Inventory** — category tabs, rarity item grid, detail panel (Equip / Unequip / Delete), capacity bar, Equip Best
- **Rebirth** — current count, progress to cost, "You will lose / gain", REBIRTH button with confirmation

The code is in `templates/`. **Install it as written — do not rewrite or "improve" the components.**
The look comes from exact values in `Theme.luau` and the layer recipe in `Components.luau`; hand-written replacements
lose it. Customization happens through `Theme.apply(...)` and `Data.luau`, never by restyling components.

## The one rule that keeps it looking good

| Locked — never change unless the creator explicitly asks | Free — change from the brief / reference |
|---|---|
| Component layer recipe (lip, face, rim, gloss, outline) | `Theme.Gradients`, `Theme.Colors`, `Theme.Roles`, `Theme.Rarity` |
| `Theme.Size`, `Theme.Finish`, `Theme.Motion` | Checker strength (`Theme.Texture`) |
| Window structure (icon breaking out of the header, watermark, close button) | All text, items, prices, tabs and HUD buttons in `Data.luau` |
| Fonts stroke weights, 3px Ink outline on every surface | Which icon each slot uses (`Icons.Overrides`) |
| Layout + scaling logic in `init.luau` / `HUD.luau` | Font (only to another bold rounded font) |

A strange request ("make it swampy") only ever recolors a layout that already works. That's what guarantees the UI looks good.

## Workflow

### 1. Read the brief
The creator usually pastes the brief from `BRIEF.md`. Blank lines = defaults. If they sent no brief, **ask only these
questions yourself** (in Portuguese, with AskUserQuestion; never make them copy or paste the brief):
- Game name and theme / vibe.
- Screens: ask only **which to remove** (Shop, Inventory, Rebirth, HUD).
- Main currency name (Cash, Coins, Gems...).
- Extra HUD button: ask if they want **Rebirth or something else** there.
- At the end, "Anything else?".

Decide the rest yourself, to match the game's theme — don't ask:
- Main + accent color: pick a combination that fits the theme.
- Premium currency: always Robux.
- Shop tabs: default (Robux Shop + <currency> Shop).
- Featured bundle and egg/crate name: defaults (or themed names).
- Gamepasses, inventory categories, rebirth reward: choose ones that fit the game.
- Checker texture: decide by the theme (check `reference/style-rules.md`); subtle if unsure.
- Icons: always the Free Icon Pack. The Outline 256px files are already local in
  `C:\Users\fabia\.claude\skills\robloxui\assets\icons\<Category>\<Name>.png` (file name without
  " Outline 256px"); upload them yourself, don't ask the creator to upload.

If they attached a **reference image**, follow `reference/themes.md` → "From a reference image".

### 2. Check Studio
Confirm the Studio MCP connection works (run a tiny Luau snippet like `return game.Name`). If not connected, tell the
creator to open their place in Studio with the MCP plugin enabled, then stop.

### 3. Install the modules
Create this tree (replace existing copies — ask first if `ReplicatedStorage.PhantasticUI` already exists and was edited):

```
ReplicatedStorage
└─ PhantasticUI            (ModuleScript, Source = templates/PhantasticUI/init.luau)
   ├─ Theme                (ModuleScript, templates/PhantasticUI/Theme.luau)
   ├─ Icons                (ModuleScript, templates/PhantasticUI/Icons.luau)
   ├─ Components           (ModuleScript, templates/PhantasticUI/Components.luau)
   ├─ Data                 (ModuleScript, templates/PhantasticUI/Data.luau)
   ├─ HUD                  (ModuleScript, templates/PhantasticUI/HUD.luau)
   ├─ Shop                 (ModuleScript, templates/PhantasticUI/Shop.luau)
   ├─ Inventory            (ModuleScript, templates/PhantasticUI/Inventory.luau)
   └─ Rebirth              (ModuleScript, templates/PhantasticUI/Rebirth.luau)
StarterPlayer.StarterPlayerScripts
└─ PhantasticUIClient      (LocalScript, templates/PhantasticUIClient.client.luau)
```

Set each script's `Source` to the file's exact contents. Wrap the text in a long-bracket string whose level
doesn't appear in the file (e.g. `[====[ ... ]====]`). If a file is too big for one tool call, build it in parts:
`_G.__src = (_G.__src or "") .. [====[part]====]`, then assign `Source = _G.__src` and clear `_G.__src`.
After installing, read one script back and compare its length to the file to confirm nothing was cut off.

### 4. Apply the brief
Put every customization in **one place**: a `Theme.apply({...})` call and edits to `Data.luau`.
- Theme / vibe / colors → pick the nearest preset in `reference/themes.md`, then adjust. Write the overrides at the
  bottom of `Theme.luau` (before `return Theme`) as `Theme.apply({ ... })` so they survive re-installs of other modules.
- Names, currencies, tabs, items, passes, egg odds, HUD buttons, rebirth reward → edit `Data.luau`.
- Icons → `reference/icons.md`.

Keep text short enough to fit: tile labels ≤ 8 characters, pass names ≤ 10, tab labels ≤ 14.

### 5. Preview and check
Run in **Edit** mode (clone first so the module cache doesn't serve stale code):
```lua
local m = game.ReplicatedStorage.PhantasticUI:Clone(); m.Name = "PUI_Run"; m.Parent = game.ReplicatedStorage
require(m).preview("Shop")                          -- desktop
-- require(m).preview("Shop", Vector2.new(844, 390)) -- phone landscape
m:Destroy()
```
Screenshot the viewport for **Shop, Inventory and Rebirth**, at desktop and phone size. Check against
`reference/style-rules.md` → "Review checklist". Fix by changing data/theme values, not component code.
**Delete `StarterGui.PhantasticUI` when done** — the preview copy would otherwise duplicate the real UI in play.

Then start a playtest, click a HUD tile, a buy button and a close button, and check the Output for errors.

### 6. Hand off
Tell the creator, briefly:
- what was built and themed,
- that all purchases/equips currently call stubs in `Data.Adapter` and how to connect real logic (`reference/connecting.md`),
- how to re-theme later ("tell me: make it ice themed").

## Changing it later
- "Make it ___ themed" → new `Theme.apply` block (step 4), preview again.
- "Add a ___ button / item / pass" → edit `Data.luau`. New HUD buttons must do something: open a window
  (`Opens = "Shop"`) or be handled in `Data.Adapter.onHudButton`.
- "Use the Free Icon Pack" → `reference/icons.md`.
- Anything structural ("add a Settings window") → build it **from the existing components** (`C.window`, `C.tabs`,
  `C.card`, `C.button`, `C.progress`…) so it matches.

## Files
- `BRIEF.md` — the fill-in brief creators paste
- `reference/style-rules.md` — what makes it "Roblox-ready", exact numbers, review checklist
- `reference/themes.md` — theme presets and the reference-image procedure
- `reference/icons.md` — the built-in icon set and the Free Icon Pack upgrade
- `reference/connecting.md` — wiring `Data.Adapter` to a real game
- `templates/` — the code to install

Credit: UI pack and icons by Phantastic Creations. Optional icon upgrade uses the "Free Icon Pack" by @gvesster
(downloaded by each creator under its own license — never bundled).

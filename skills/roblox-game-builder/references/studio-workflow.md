# Working in Roblox Studio with the MCP

## Getting code into Studio

Pick the method in the intake (R0 Q0.2) and stick to it.

- **Rojo live sync**: `rojo serve`, then Studio > Rojo plugin > Connect. Files on disk are the truth.
  - It silently disconnects when Studio restarts or the place reloads.
  - Before saying "done", check it is connected, or compare a script's Source in Studio with the file.
  - Error "Http requests can only be executed by game server": the plugin was used in Play mode. Stop Play,
    then reconnect.
- **MCP direct**: write the file on disk first (it stays the source of truth), then push it into Studio by
  setting `.Source` through `execute_luau` (Edit mode only).
  - For large files, send diffs: split the file on blank lines, hash each paragraph in Studio and on disk, and
    replace only the changed ones.
  - Afterwards, compare a hash of the whole file in Studio with the file on disk.

**Never report a change as done without verifying that Studio has it.**

## MCP abilities

| Works | Doesn't |
|---|---|
| Start/stop Play (`start_stop_play`) | Publishing the place (the owner does File > Publish) |
| Console output (`get_console_output`) | Real mouse drags or touch into the running game |
| Game-view screenshots (`screen_capture`), when the Studio window is visible | Roblox's top bar and core prompts (purchase, favourite, invite) in screenshots |
| `execute_luau` in Edit, or inside Play | `execute_luau` in the Edit datamodel while Play is running (stop Play first) |
| Clicking GUI by instance path (`user_mouse_input` with `instance_path`) | Keyboard input reliably reaching game scripts |
| `insert_asset`, `search_asset` | Several clients at once (owner: Test > Clients and Servers) |
| `open_cloud_invoke` for scopes the owner granted (`game-pass:write`, `developer-product:write`, ...) | Place settings without `universe.place:write`; anything with Robux |

When keyboard input can't be simulated, test the logic with a Lune probe that feeds the same input codes to the
sim. That is how the real "held W loops flips forever" bug was diagnosed.

A client `require` in Play is a **separate copy** of the module from the server's. Inspect each side in its own
context.

## Local file vs published place

- Opened from a local `.rbxlx`: placeId 0 and DataStores **off**. Every Play is a new player (tutorial on) and
  leaderboards show "-". Tell the owner this up front.
- Opened from Roblox (published) with Game Settings > Security > "Enable Studio Access to API Services": real
  saves. Studio purchases are free test purchases.
- Want a clean player for testing? Temporarily change the DataStore name in Config, then change it back before
  publishing. Better: give the DEV panel a "reset my profile" button.
- **Roblox treats the creator as owning every pass.** To test buying and resetting, skip the creator's automatic
  grant in Studio.

## Session checklist

- [ ] Studio signed in, window visible, not minimised.
- [ ] The right place is open: local vs published, as needed.
- [ ] Sync method connected.
- [ ] `docs/REVIEW_NOTES.md` read: what's open?
- [ ] Play-tests time-boxed to about 2 minutes each. Never sit idle holding Studio.
- [ ] Remove any test objects or scripts you inserted, right after the test.
- [ ] Save the place (`save_place`) after asset moves. Code on disk doesn't need it, but imported assets do.

## Screenshots and reports

- Screenshot the exact thing changed, in Play, at a realistic moment (mid-air, at the bar, in the shop).
- Use a phone-sized viewport for HUD work (Studio Device emulator), and say if you didn't.
- Report format:

```
Done (3/3):
1. ✅ Launch bar hidden until fully pulled back (ChargeUI.luau) — screenshot attached
2. ✅ Flips allowed in every hop (RunSim.luau) — test added, 111 passing
3. ✅ Landing tolerance 0.07 -> 0.09 turns (~25° -> ~32°) (Config/Physics.luau)
Not checked: real touch drag on a phone.
Placeholders: none new.
You need to: nothing / File > Publish to Roblox when happy.
```

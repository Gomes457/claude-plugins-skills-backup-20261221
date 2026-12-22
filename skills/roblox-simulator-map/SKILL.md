---
name: roblox-simulator-map
description: Designs and builds in Roblox Studio (over MCP) the MAP of a voxel/LEGO-style simulator, copying the exact measurements of the genre's reference game, and keeps the reference economy. At the start it ALWAYS offers 2 map types - "launch track" (throw food/candy/objects to your pet) or "zones in a row" (steal/break eggs). The map comes out CLEAN, with no scripts - plaza, 5 plots, SELL, personal templates, start strip, themed zones and a themed end wall. The user picks the start theme from recommendations or a custom one, and every theme (start and zones) is designed NEW for them with blocks and wedges (building guide per biome), with a builder that adds zones or themes with the same measurements. It also has the value tables (pet income per zone, power/level, item and bar prices, mutations) and optional example scripts. Use it when the user asks for a map, to add a zone/pets/items/bars, economy values, or the master prompt.
---

# Simulator map (Roblox, voxel)

Reply in the user's language. You build with the Roblox Studio MCP tools (`execute_luau`, `screen_capture`, `search_game_tree`).

**This skill is ONLY map design and building.** Whatever game the user is programming is a separate thing. By default you deliver a clean map: Parts, Models, markers and attributes. **No scripts**, no UI, no leaderboards, no data. The scripts in `assets/` are examples: install them **only if the user asks**.

## Skill files

| File | What for |
|---|---|
| `references/reference-measurements.md` | Exact measurements of the reference (track type): plaza, plots, SELL, templates, line, steps, terraces, props |
| `references/economy.md` | Genre **values** per zone: income of each pet, level and power, XP, item prices, bars and fence, mutations, selling, offline. How to compute zone n |
| `references/themes.md` | **Recommended** start and zone themes, the custom option, how to design a theme and its palette, end wall |
| `references/prop-building.md` | **How each prop is built** (read it before designing any decoration): only blocks and wedges, Studs/Universal/Inlet/Weld variants, tilted pieces, Neon only on small glows, 14 techniques and recipes with measurements |
| `references/reference-decoration.md` | Decoration per theme: types, sizes, counts, bands (track/low/high) and a recipe for new themes |
| `references/prompts.md` | Master prompt and prompts to add zones, pets, items and bars |
| `assets/MapBuilder.lua` | Tested builder (track type): `buildLobby/buildPlots/buildShops/buildLine(start)`, `addZone(theme)`, `setStartTheme(start)`, `buildFence(plot, grow)`, `buildAll`. It only ships the `base` test start and zone; **no finished themes** |
| `assets/themes/Theme00_Template.lua.txt` | Template for a theme module. Every theme you design goes in `ThemeNN_Name.lua` as a **child** ModuleScript of `MapBuilder`; it registers its props, its `ZONES[key]` and, for a start theme, its `START[key]`. The builder loads them in name order |
| `assets/README-scripts.md` | Which example scripts exist and where each one goes (only if the user asks) |
| `assets/launch-line/` | (Optional) launch line example scripts |
| `assets/plots/` | (Optional) example scripts: assign a plot, take the player to its entrance, personal shops, grow the fence |

**Loading files into Studio without pasting code:** serve `assets/` with `python -m http.server 34999 --bind 127.0.0.1` (real Python, not the Store alias) and in `execute_luau` use `HttpService:GetAsync("http://127.0.0.1:34999/...")` to fill `.Source`.

Never copy names, models or code from the reference: **only values, measurements and where each thing goes**. Zone, pet and item names belong to the user. The launched object is generic (food, candy, toys…).

## 1. MANDATORY FIRST STEP for a new map

Make one **AskUserQuestion** call with these **2 options**. Skip it only if the user names the type explicitly in that message.
- **Launch track:** plaza with 5 plots, a start strip and a long downhill track between terraces, split into zones.
- **Zones in a row:** plaza with 5 plots and flat zones in a row between walls (steal/break eggs).

In the same call also ask:
- **Start theme (spawn + zone 1):** the start is a package: **the plaza and zone 1 go together** with the same theme (`START[key].Zone1`), and the decor goes on top of the plaza walls (`START[key].Lobby`). Give two paths (`references/themes.md` §1):
  - **Recommendations:** show 3–4 from the recommended starts table that best fit their game (for example Meadow, Beach, Candy, Christmas, Halloween, Farm, Pirate, Space), each with one line about what the plaza and zone 1 would have.
  - **Custom:** the user describes their start in their own words. Research the theme, show them the list of what it would include and 2–3 palettes to choose from.
  - Either way the theme is **designed new** for this user: their module `assets/themes/ThemeNN_Name.lua` with `START[key]`, zone 1 in `ZONES[key]` and its props (§8, new theme procedure). There are no finished themes to copy.
  - The following zone themes can be anything; only zone 1 is tied to the start.
- **Zone themes:** recommend a progression (`references/themes.md` §2) or let them pick their own. Each one is also designed new.
- **What to do:** build in Studio or just give them the prompt.

**By default start with 6 or 7 zones.** Zone names belong to the user (`Display` field in `ZONES`); never use names from the reference.

For value requests (pets, items, bars, new zone) you don't need to ask the type: answer with `references/economy.md`.

## 2. Fixed rules

- **Copy the reference exactly** in sizes and positions: plaza, plots, spawn, SELL, start strip, zones, terraces. Don't invent another layout.
- **No decoration the reference doesn't have.** The reference plaza is **empty**: floor, walls, plots, SELL. No fountain, no trees, no flowers, no leaderboards. Props only go in the zones, with the reference distribution (§5).
- **5 plots**, one per lobby player.
- **Spawn like the reference:** a single invisible 12 × 1 × 12 SpawnLocation at (0, 2, 0). Each plot has an `Entrance` marker (offset 0, 3.5, −5, facing inward): the game takes the owner there every time they spawn. That makes the spawn personal.
- **Shops:** never "HAMMERS". In the track type, like the reference: a **fixed SELL** for everyone; the **personal shop (SHOP)** and the **training spot** are templates that appear in front of the plot only when the owner joins. WEAPONS does not exist in this type's reference: add it only if the user asks.
- **Stepped zones:** each zone drops 3 (the first one 17 from the plaza). No arches, "ZONE N" signs or gates; zones are separated by the step + the color change.
- **End:** a wall with the last zone's theme, **no text and no "COMING SOON"**. It is rebuilt when zones are added.
- **Themes:** LEGENDARY = volcano, MYTHIC = galaxy. Every theme is designed new for each user: even if two users ask for the same theme (for example radioactive), each one gets their own version.
- **Biome props, well designed:** every prop has to live in that biome (no beach umbrellas in the ocean, no planets in the galaxy). Only Part Block and WedgePart: **never spheres, cylinders, rings or planets**. Organic shapes from tilted blocks, Neon only on small glows. Nothing generic like "box on a stick".
- **Pieces don't overlap too much (it looks bad):** each piece of a prop only touches or goes slightly into its neighbor, just enough to join (up to ~0.3–0.5 stud or ~20 % of its thickness). No piling blocks in the same volume, no pieces hidden inside others and no faces on the same plane (they flicker). Fewer well-placed pieces are better than many pieces buried in each other. The same goes between props in a zone: they don't touch.
- **Faithful to each zone's style:** every theme the user asks for has to be recognizable at first glance. Research what that place is really like, use its palette, its shapes and its typical objects, and keep the same style across all props of the zone (same palette, same level of detail). If a prop doesn't read as that theme, redo it.

## 3. Style (like the reference)

- **Classic surfaces** on all 6 faces: plaza floor `SurfaceType.Studs`; dirt, steps, start strip and track floors `SurfaceType.Universal`. That gives the block relief on dirt and grass.
- **"Studs" MaterialVariant** (MaterialService, BaseMaterial Plastic, ColorMap `rbxassetid://10509831729`, NormalMap `rbxassetid://10509831753`, StudsPerTile 1) on: track floors, the dripping grass layer, fence posts and props. **Not** on dirt, the plaza floor or the start strip.
- **The 4 prop variants** (created by `ensureStuds()`): Studs 10509831729/10509831753 (1) for almost everything, Universal 10509840768/10509840812 (2) for needles and thin leaves, Inlet 10509827175/10509827228 (1) for bark and carved stone, Weld 10509843977/10509844001 (2) for metal. Details in `references/prop-building.md`.
- **Checker on top:** Texture `rbxassetid://406701836` on all 6 faces, StudsPerTile 8, Transparency 0.8. `CheckerGrass` with the saturated shade (grass 52,209,0 → 0,255,21); `CheckerDirt` with the darkened dirt (160,95,53 → 124,88,36).
- **Dripping layer (copied from the reference):** ONE continuous layer, not loose blocks. The continuous band is ONLY the 4-thick layer above the dirt (it goes no lower); on dripping faces it sticks out 1 (51 union on a 50 wall, 31 on 30). "Teeth" 4 wide hang straight from that band, flush with the layer (no gaps or ledges), stepping down in steps of 4: up to 12 below the top on the plaza and end wall (16 union) and up to 8 on zone terraces (12 union). **Rhythm measured from the front:** runs of teeth 1 to 5 columns wide separated by 1-column notches (sometimes 2) where the dirt reaches the band; each tooth drops 1 square (~73%), 2 (~20%) or 3 (~7%). The tips of the front walls next to the opening also drip. Tooth checker with a V offset of 4 (otherwise you get stripes instead of squares).
- **Fences:** posts with the Studs MaterialVariant and rails without a MaterialVariant, both with a Universal surface on all 6 faces (that's how they show studs).
- **Stall sign:** BillboardGui 12×5, TextLabel at 70% height, LuckiestGuy, black UIStroke 4.41; SELL in 255,97,100, centered above the roof (circle + (0, 11.8, −3.65)). Circle stripes: SELL 255,0,0, shop 0,145,255. Each tooth's checker has an offset (OffsetStudsU) to follow the slab's. **No overlapping faces** (they flicker): the slab covers exactly the dirt footprint, the 1 overhang is a separate lip from a→b, teeth are 1 thick and only go outward (nothing inside the dirt), and at corners one lip ends 1 before the other.
- **Reference lighting** (`MapBuilder.applyLighting()`, called by `buildAll`): Future, **GlobalShadows = false** (nothing casts shadows), LightingStyle Soft, Ambient 185 grey, OutdoorAmbient 70 grey, Brightness 3, ClockTime 12, EnvironmentSpecularScale 0.3, Fog 192 grey up to 100000. Reference sky (10930707221…10930710574, sun 21, moon 11, 3000 stars), Atmosphere density 0.25 / offset 1 / color and decay 0,255,255 / no glare or haze, SunRays 0.01/0.1, ColorCorrection contrast 0.05 saturation 0.15, Bloom 1/24/threshold 2. If the MCP can't set Technology, ask the user to set it to Future by hand.
- Everything Anchored; small decoration CanCollide = false.

## 4. Plaza, plots, SELL and templates (measurements in `references/reference-measurements.md`)

- **Plaza:** floor 250 × 3 × 140 at (0, 1, 30): X −125..125, Z −40..100, top at Y 2.5. Dirt walls from −0.5 to 26.5 + layer up to 30.5: sides X ±125..±175, back with its face at Z 75, front Z −50..−40 leaving the 80 opening (X −40..40).
- **Plots:** invisible 45 × 1 × 45 base at Y 2, centers X −100, −50, 0, 50, 100 and Z 22.5 (the center one Z 30). PlotIndex left to right 5, 1, 2, 3, 4. About 3 studs between fences (that's how the reference is).
  - **47 × 47 fence:** 1 × 4.5 × 1 posts (165,104,54, Studs) every 11.75; two 0.5 × 1 rails (218,146,63) at +2 and +3.5; ~11.5 entrance at the front (−Z). CanCollide = false.
  - **They grow backward (+Z)** by 11.75 (`FenceGrow`, max 2 like the reference) with an invisible `FloorExtension`. `MapBuilder.buildFence(plot, n)` rebuilds the fence.
  - Attributes `PlotIndex`, `OwnerUserId = 0`, `FenceLevel = 0`, `FenceGrow = 0`; folders `Animals`, `Fence`, `Server`; `Entrance` marker.
- **SELL (fixed):** `workspace.SellPlace`, circle at (53.92, 2.6, −28.49) and the stall behind it, against the front wall, facing +Z. Red/white roof, block shopkeeper, `ZonePad` (UIController = SellShop) and `ActivationCircle`.
- **Personal templates** in `ReplicatedStorage.PlotTemplates` (`PlotOffset` attribute, from the plot center):
  - `PersonalShop`: circle at (10.53, 0.51, −30.8), the stall to its +X facing −X, blue/white roof, `ZonePad` (UIController = ShopController).
  - `TrainingSpot`: 10-wide circle at (−16, 0.5, −30.5) with a Neon stripe and an upgrade button 8.5 toward the front.
  - They are not in the map. The game places the interactive copy on the owner's client and a non-interactive copy for everyone else (example in `assets/plots/`).

## 5. Launch track type

- **Start strip:** `workspace.StarterArea`, 80 × 1 × 10 at (0, 2, −45), orange 255,106,0 (or the theme accent). Child `CrossLine` 80 × 0.25 × 0.5 at Z −40, **transparent** (marker).
- **Zones (`workspace.Biomes`):** one folder per zone toward −Z with attributes `ZoneIndex`, `StartZ`, `EndZ`, `FloorY`.
  - **Step** `Wall` at the start: zone 1 = 80 × 17 × 10 under the start strip (from −15.5 to 1.5); the rest 80 × 3 × 10.
  - **Floor:** 3 Parts of 80 × 1 × (length/3) in 3 shades, and 2 Neon lines 173,173,173 of 80 × 0.2 × 1 (transp. 0.6) between them. Zone 1 top at −14.5; each zone −3.
  - **Zones keep growing** (the reference's 19): 168 × 5, 192, 216, 240, 264, 288 (+24 per zone), 336, 384 (+48), 480, 840, 1080, 1080, 1728, 1728, 1728. After 19 the builder keeps 1728.
  - **From zone 15** the layer is a flat 4-thick slab with simple drips; **from 16** the track is 56 wide and the terraces shift 12 inward. Full zone-by-zone table (Z, floor, step, segments, terraces, props) in `references/reference-measurements.md`. `addZone` applies it automatically by zone number.
  - **Terraces** from floor level: low X 40..70 with its top 45 above the floor; high X 70..175 with its top 80. Dirt + theme layer.
  - **Props (reference recipe, per 168 of zone):** track 29 (4 heroes, 10 mid, 9 edge, 6 unique spread evenly) at |x| 19..34 with the center empty; low terrace 13 (4 heroes, 9 mid) at |x| 48..56; high terrace 10 (8 heroes, 2 big rocks) at |x| 76..110, height floor+36..+70. Native size of each prop + a small random scale (never stretch to the width). **How each prop is built:** `references/prop-building.md`; counts per biome: `references/reference-decoration.md`.
- **End:** themed wall (§7).

## 6. Zones in a row type

- Same plaza and plots. Zones leave through the 80 opening toward −Z.
- **Floor:** 166 wide, 4 thick, top face at Y 2.5. Length 150 and ×1.3 per zone.
- **Line between zones:** a 2 × 0.4 Neon Part with an invisible `ZoneLine` (attributes `ZoneIndex`, `RequiredSpeed = 0`).
- **Side walls:** 60 tall, dirt with the dripping layer. Decoration only in the 25 band next to the walls.

## 7. Themed end wall

Model `EndWall` with the `Theme` attribute, no text, from the last zone's floor up to 92 above it. Guide in `references/themes.md` §5. When a zone is added it is destroyed and the new one is built. Default: a theme wall with a row of its hero props in front.

## 8. Builder

`ServerStorage.MapTools.MapBuilder` (ModuleScript). It is the only thing outside the map. Never delete or clear ServerStorage.
- **CONFIG:** every reference measurement (plaza, plots, offsets, lengths, step, terraces).
- **Functions:** `addZone(theme)` (attributes, terraces, props and end wall), `addZone(theme, n)` / `replaceZone(n, theme)` (rebuilds zone n in place without touching the others), `setStartTheme(start)`, `decorateLobby(start)`, `buildFence(plot, n)`.
- **`setStartTheme(start)`:**
  1. Repaints the plaza, the plots and the start strip. The pieces carry the `Paint` attribute; `StarterArea` gets it even if it doesn't have it.
  2. Places the start decor **only on top of the plaza walls** (top 30.5), mirrored left/right and facing the plaza. The plaza floor stays empty.
  3. **Replaces zone 1** with `START[start].Zone1` if it is different.
  4. Does **not** rebuild `PlotTemplates`, because the game may have changed them.
- **`buildAll(start, zones)`:** zone 1 always comes from `START[start].Zone1`.
- **`ZONES[key]`:** `Name` (folder, no spaces), `Display` (visible name → `ZoneName` attribute), `Floors` (3 shades), `Cap`, `Dirt`, `Leaf`, `Trunk`, `Flowers`, and the prop lists `Hero`, `Mid`, `Edge`, `Unique`, `BigRock` (names of `PROPS` functions, with a short theme prefix). Each theme's module adds the entries (`E.ZONES`, `E.START`). Optional `FaceLane`: props with a face (characters, statues, carts) that must face the player. In the prop, the face/front always points to **local −Z**.
- **Orderly placement (addZone):** each prop measures its footprint and is only placed if it doesn't overlap another and fits fully in its band (track |x| 19..39, low terrace 41..69, high 71..175); otherwise it is dropped. Each band alternates left/right and spreads along in segments; each left/right pair uses the **same prop type** and `Unique` props switch sides on the second pass through the list, so both sides stay even in total and per type (no "more clowns on one side"). The launched object travels toward −Z with the camera behind: `Unique` props and `FaceLane` characters (for example clowns) face +Z, toward the arriving player, turned 25–60° toward the track. Never with their back turned.
- **Sizes per list (key so the zone doesn't look crowded):**
  - `Hero` repeats ~40 times in a long zone: only **vertical tree-like** things (footprint ≤ 14–18, height 18–30): trees, posts, statues, lattice towers. **Never** buildings or attractions.
  - `Mid`: low things (footprint 4–10, height ≤ 9).
  - `Unique`: buildings and attractions (tent, Ferris wheel, bunker, cooling tower…), footprint ≤ 22, appear 1–2 times.
- **Faithful theme:** before designing, list everything that place has in real life and in the genre (for example, horror circus: tent, Ferris wheel, carousel, clowns, jack-in-the-box, popcorn, cages, cannon, drums, half-dead spotlights, red eyes). The floor and layer palette also counts: a radioactive wasteland doesn't get bright green grass.
- **New theme (procedure):**
  1. **Research the theme** and make the full list: what that place has in real life, its iconic characters and what the genre adds (horror: broken, tilted, half-dead spotlights, small red Neon eyes).
  2. Split the list into `Hero` / `Mid` / `Unique` by the sizes above. Put characters in `FaceLane`.
  3. Pick a palette that says the theme at first glance (floor, `Cap`, `Dirt`); compare it with neighboring zones so it doesn't look like another one.
  4. Write the props (only blocks and wedges) and **test them with data**: they compile, only Part (Block) and WedgePart, each one's footprint and height, and the real minY (with rotated corners, not `Size.Y/2`). Also check that pieces don't overlap too much (none with more than ~25 % of its volume inside another) and that each prop reads as the theme.
  5. Check orientations by hand: the wedge's tall face is at local +Z; gable roofs have the tall face toward the center; an octagon's door is centered on a wall (walls at `i·45°`, roof with yaw 0); cannons and pipes tilt upward.
  6. `addZone` and **verify with data**: 0 overlapping props (footprints overlapping > 40 %), even left/right totals and per type, no characters with their back turned (LookVector.Z > 0 and toward the track), a single `EndWall`, no scripts.
- **One module per theme:** a ModuleScript's `Source` can't exceed 200 000 characters, so no themes inside the builder. Each theme goes in its file `assets/themes/ThemeNN_Name.lua` (copy `Theme00_Template.lua.txt`) shaped as `return function(E) local PROPS, ZONES, START, rgb, B = E.PROPS, E.ZONES, E.START, E.rgb, E.B … <palette, props, ZONES.key and, for a start theme, START.key> end`. Also save it in the user's project folder.
- **Rebuilding a zone:** destroy the zones from that one to the last and the `EndWall`, then call `addZone` again in order (each one starts at the previous one's `EndZ`).
- **Full disk:** if the disk fills up, writing the builder leaves it at 0 bytes. Always write to a `.tmp` and then replace (`os.replace`), and check free space first. If it gets lost, the full builder is still in `ServerStorage.MapTools.MapBuilder.Source`: recover it with a one-POST local HTTP receiver (`HttpService:PostAsync`). With a full disk Studio can't save either (neither Ctrl+S nor autosave).
- **`screen_capture`:** on heavy scenes it sometimes times out and **can drop the MCP connection** (seen with 10+ zones). On big maps verify with data (attributes, counts, angles) and let the user look; capture only once at the end, up close. If it times out, don't retry right away. If you leave the camera Scriptable, set `workspace.CurrentCamera.CameraType = Enum.CameraType.Fixed` when done.

At the end give the user the Command Bar line, for example:
`require(game.ServerStorage.MapTools.MapBuilder).addZone("their_theme_key")`

## 9. Adding zones, pets, items and bars

Use `references/economy.md`:
- **§10, new zone:** length, start, level to enter and approximate XP.
- **§3, pets:** `40^(n−1) × [1, 2, 3, 5, 8, 12, 18, 25]` $/s; sell = income × 20.
- **§6, launch items:** 2 per zone; the 1st ~400 s of the previous zone's best pet and the 2nd ×5.
- **§7, bars:** XP ×2 and price ~×6 per bar, ~2 per zone.

Show the values in a table and ask for approval before touching Studio.

### "Add a zone with theme X" (map already built)

1. Read `workspace.Biomes`: the new zone is n = number of zones + 1; it starts at the last zone's `EndZ`.
2. Length = `C.LENGTHS[n]` (reference table: 8→240, 9→264, 10→288, 11→336, 12→384, 13→480, 14→840, 15→1080…). Floor = 3 lower than the previous one. From 15 flat layer; from 16 a 56-wide track.
3. If the theme doesn't exist yet, first design its module (palette: 3 floors, Cap, Dirt; props; `ZONES` entry) following `references/themes.md` §3 and `references/reference-decoration.md` (same counts and distribution as the reference, different shapes).
4. `MapBuilder.addZone("theme")`: builds the zone and **opens the end wall** (destroys `EndWall` and rebuilds it at the end of the new zone with its theme). No wall may remain at the new zone's StartZ.
5. Verify: `Length`, `StartZ`, `EndZ`, `FloorY`, segments = length/24 per side, a single `EndWall`. Capture the joint and `CameraType = Fixed`.

Measured example (7 zones → zone 8): StartZ −1298, EndZ −1538, floor −35.5, 10 segments per side, wall moved to −1538.

## 10. MCP procedure

1. Ask the map type (§1).
2. `list_roblox_studios` and `get_studio_state` (in Edit). If several Studios are open, confirm which. If there is already a map, ask before replacing it.
3. Show the **plan** (zones with length, position and level, palettes) and wait for approval.
4. Install the builder: `MapBuilder.lua` as the Source of `ServerStorage.MapTools.MapBuilder`. Design the start theme and the zone themes (one per child module `ThemeNN_Name`), test them in a showcase and then in a clone of the builder (`require` of the clone, which copies the children) before touching the real one.
5. Build in sections: plaza → plots (+ templates) → SELL → start strip → zone by zone → end wall. `task.wait()` between sections and a `screen_capture` after each one.
6. Verify: 1 SpawnLocation, 5 plots with `Entrance`, attributes on every zone, everything Anchored, **no new scripts**.
7. Only if the user asks: install the example scripts and test in Play.

Don't start Play unless the user asks.

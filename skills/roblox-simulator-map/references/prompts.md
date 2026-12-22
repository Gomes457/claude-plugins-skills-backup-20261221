# Prompts to copy

Two ways to use them:
- **With the skill installed:** the short prompt of each section is enough.
- **In another Claude without the skill:** use the full prompt, which already carries the measurements.

Fill in the [brackets].

---

## 1. MASTER PROMPT: base launch game (map + line)

**Short:**
```text
Use the roblox-simulator-map skill. I want the base LAUNCH TRACK map with [7] zones, start [recommend one, or custom: describe your start], themes: [1 forest, 2 savanna, 3 desert, 4 jungle, 5 ocean, 6 volcano, 7 galaxy]. Only the map, clean and without scripts [or: "and install the example scripts"]. Show me the plan before building.
```

**Full (another Claude):**
```text
You are a Roblox map designer and Luau expert, connected to Roblox Studio over MCP. You will build the MAP of a "throw an object to your pet" simulator: only the map, CLEAN, with no scripts. No pets, UI, data or monetization, and no decoration that isn't in these measurements.

STYLE: voxel. Classic SurfaceType on all 6 faces: Studs on the plaza grass; Universal on dirt, steps, StarterArea and zone floors. "Studs" MaterialVariant in MaterialService (BaseMaterial Plastic, ColorMap rbxassetid://10509831729, NormalMap rbxassetid://10509831753, StudsPerTile 1) on zone floors, grass layers, posts and props (NOT on dirt, the plaza grass or the StarterArea). Also the rbxassetid://406701836 texture (stud checker) on all 6 faces, StudsPerTileU/V=8, Transparency 0.8, tinted: saturated green on grass, 124,88,36 on dirt. Dirt 160,95,53. On top of every wall or terrace, the surface layer as ONE continuous piece: rises 4 above the dirt, sticks out 1 on dripping faces, continuous band only 4 thick (the layer above the dirt) and from it flush 4-wide teeth stepping down in steps of 4 (up to 12 on the plaza and end wall, 8 on terraces). Decoration: Models made of Parts. Everything Anchored; small decoration CanCollide=false.

PLAZA "Lobby": 250x3x140 floor at (0,1,30), top face at Y=2.5. Dirt walls from -0.5 to 26.5 with a layer up to 30.5: sides at X ±125..±175, back with its face at Z=75; at the front (Z -50..-40) an 80 opening in the middle. No decoration at all.

PLOTS "Plots" (5-player lobby): EXACTLY 5 in a row.
- Centers at X=-100,-50,0,50,100, Z=22.5 (the center one at Z=30), base at Y=2. PlotIndex left to right: 5,1,2,3,4. About 3 studs between fences.
- Plots GROW backward (+Z) in 11.75 segments (FenceGrow attribute, up to 2) with a FloorExtension.
- Base: invisible 45x1x45 Part. 47x47 fences; the side ones at Z -1..46 and the center one 7.5 further back.
- Fence: 1x4.5x1 posts (165,104,54) and 0.5 rails (218,146,63) at 2 heights. ~12 opening at the front (-Z).
- Attributes PlotIndex, OwnerUserId=0, FenceLevel=0. Folders Animals, Fence and Server.
- SPAWN: ONE central 12x1x12 SpawnLocation at (0,2,0). Each plot has an invisible "Entrance" Part at plot.Position + (0,3.5,-5) facing +Z (the game takes the owner there).

SHOPS (never "hammers"): fixed SELL, circle at (53.92,2.6,-28.49) with the stall behind it facing +Z. Personal shop and TrainingSpot as TEMPLATES in ReplicatedStorage.PlotTemplates with a PlotOffset attribute (shop (10.53,0.51,-30.8), training (-16,0.5,-30.5)); the map doesn't place them, the game does. WEAPONS only if I ask. Stalls with a tent roof, an invisible "ZonePad" Part (UIController attribute) and a circle on the floor.

NO leaderboards, no fountain, no decoration on the plaza.

START STRIP: "StarterArea" Part 80x1x10 at (0,2,-45), top at Y=2.5, Universal. Child: transparent "CrossLine" Part 80x0.25x0.5 at Z=-40 (CanCollide=false).

TRACK in workspace.Biomes, one folder per zone in order toward -Z.
- First step: 80x17x10 of dirt, dropping from 2.5 to -14.5. Each following zone starts with an 80x3x10 step that drops 3 studs; that step and the color change separate the zones (no arches or signs).
- Each zone: 3 floors of 80x1xL in 3 shades of the theme color, and 2 Neon lines 173,173,173 of 80x0.2x1 (transparency 0.6) between them.
- Lengths per zone (L = length/3): zones 1–5 = 168, zone 6 = 192, zone 7 = 216 (then 240, 264, 288, 336, 384, 480, 840, 1080, 1080, 1728…; from zone 16 the track is 56 wide).
- Props per 168 studs: 29 on the track edges (|x| 19..34), 13 on the low terrace (|x| 48..56), 10 on the high one (|x| 76..110). Track center empty. Only blocks and wedges, biome props (see `prop-building.md`).
- ATTRIBUTES on each zone folder (the script uses them): ZoneIndex, StartZ (Z on the plaza side), EndZ (Z at the far end), FloorY (Y of the floor's top face).
- Terraces on each side in 24-long segments: low 30 wide (top ~45 above the track) and high 105 wide up to X=±175 (top ~80). Both dirt with the theme layer, going down with the track.
- At the end, a wall with the last zone's theme, no text.

EXAMPLE SCRIPTS (ONLY if I ask; by default the map has none):
- ReplicatedStorage.LaunchLine (Folder) with the LaunchConfig ModuleScript.
- ServerScriptService.LaunchLineServer (Script) and StarterPlayerScripts.LaunchLineClient (LocalScript).
- How it works: the client watches on Heartbeat whether the player crosses the CrossLine toward -Z.
  - Inside the strip: anchors them, asks the server to Start, shows a 0–1 meter that goes up and down (0.55 cycles/s) and, on tap, asks to Resolve.
  - Outside the strip or on cooldown (1.5 s): puts them back behind the line.
- The SERVER decides everything: meter = time since Start, distance = power (18 + 5×(Level-1)) + meter×20, first launch = 55. It computes the landing point, the zone and the sub-zone (3 per zone) from the folder attributes, and fires a "Landed" BindableEvent (player, result) for future logic.
- The client animates the object on a parabola (time = 1.6×(dist/55)^0.585, max 6 s; height = dist×0.25 between 12 and 60) with the camera following it, then puts the player back behind the line.
- Meter: PERFECT ≥ 0.92, GREAT ≥ 0.72, GOOD ≥ 0.45, BAD.

Create ServerStorage.MapTools.MapBuilder (ModuleScript) with all these measurements and addZone(theme), and build everything USING that builder. When done verify: 1 SpawnLocation, 5 "Entrance", everything Anchored and no new scripts outside MapTools.
FIRST show me a plan and wait for my approval. Build in sections with task.wait() and take a capture after each section.
START THEME: [a recommended one or custom; it is designed new with its own props]
ZONES: [1 forest, 2 savanna, 3 desert, 4 jungle, 5 ocean, 6 volcano, 7 galaxy]
```

---

## 2. Add a new zone

**Short:**
```text
Use the roblox-simulator-map skill. Add zone [8] with the theme [snow]. Use the economy table for the length, the required level and how much its pets should earn, and tell me the values before building.
```

**Full (another Claude):**
```text
In my launch game (Roblox Studio over MCP) add ZONE [n] with the theme [theme], using ServerStorage.MapTools.MapBuilder.addZone if it exists; otherwise copy exactly the style of the last folder in workspace.Biomes.
- Length from the reference table: zones 1–5 = 168, 6 = 192, 7 = 216, 8 = 240, 9 = 264, 10 = 288, 11 = 336, 12 = 384, 13 = 480, 14 = 840, 15–16 = 1080, 17+ = 1728. From 15 flat layer; from 16 a 56-wide track.
- The end wall OPENS: it is deleted and rebuilt at the end of the new zone.
- Entry step: 80x3x10 dropping 3 studs.
- 3 floors in 3 theme shades and 2 Neon lines between them.
- Attributes ZoneIndex, StartZ, EndZ, FloorY.
- Terraces in 24-long segments, theme props and the end wall moved to the end with the new theme.
Also give me that zone's economy values:
- Level to enter = ceil((StartZ_as_distance - 18)/5)+1.
- Pets (8): base = 40^(n-1) × [1,2,3,5,8,12,18,25] $/s.
- Rarities: the previous zone's pattern shifted up 1 step.
- 2 launch items: the 1st = ~400 s of income of the previous zone's best pet; the 2nd = ×5.
- 2 new bars: XP ×2 each, price ~×6.
Show me the plan before building.
```

---

## 3. Add new pets to a zone

```text
Use the roblox-simulator-map skill (economy). I'm putting [N] pets in zone [n]. Give me their income per second, the rarity of each rank and the sell price (income × 20), following the reference table. Names: [list or "suggest them based on the theme"].
```
Rule for another Claude: `income(n, r) = 40^(n-1) × [1,2,3,5,8,12,18,25][r]`. With 12 pets instead of 8, from pet 8 on ×2 per rank. Rarity doesn't multiply, it is only a label. Sell = income × 20.

---

## 4. Add launch items (food, candy, toys…)

```text
Use the roblox-simulator-map skill (economy). My launch item is [candy]. Give me the [2] items of zone [n] with their price and "bait" (how much they improve the pets), following the table. Names: [list or "suggest them"].
```
Rule: 2–3 items per zone. The 1st costs ~160–570 s of income of the previous zone's best pet and the 2nd ×5. The bait of item k in zone n goes from `2(n-1)+1` to `2(n-1)+3`.

---

## 5. Add training bars

```text
Use the roblox-simulator-map skill (economy). Give me the [2] training bars that go with zone [n]: XP per rep and price.
```
Rule: each bar doubles the XP per rep (1, 2, 4, 8…) and costs ~×5–8 the previous one. ~2 bars per zone. One rep every 0.5 s.

---

## 6. Only the launch line (on an existing map)

```text
Use the roblox-simulator-map skill. Install the launch line on my map: create StarterArea + CrossLine at the track entrance, set the ZoneIndex/StartZ/EndZ/FloorY attributes on the zones and copy the 3 scripts from assets/launch-line.
```

---

## 7. ZONES IN A ROW map type (steal/break eggs)

```text
Use the roblox-simulator-map skill. I want the ZONES IN A ROW map with [6] zones, start [recommend one, or custom], themes [1 meadow, 2 jungle, 3 beach, 4 ice, 5 volcano, 6 galaxy]. Show me the plan before building.
```

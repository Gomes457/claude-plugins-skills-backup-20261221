# Real measurements of the "throw food" reference map

Measured in Studio on a reference game of the genre (throwing objects to your pet). Coordinates are world space and Y is height. The track runs toward **−Z**.

## Texture, surfaces and colors (verified live)

- **Classic surfaces (SurfaceType) on all 6 faces:** plaza floor `Studs`; dirt walls, steps, start strip and track floors `Universal`. That is what gives dirt and grass their block relief.
- **`Studs` MaterialVariant** (MaterialService, Plastic, ColorMap `rbxassetid://10509831729`, NormalMap `rbxassetid://10509831753`, StudsPerTile 1): used by track floors, grass layers (`GrassTop`), fence posts and props. Dirt, the plaza floor and the start strip do **not** have it.
- **Checker:** Texture `rbxassetid://406701836`, StudsPerTile 8, on all 6 faces, transparency 0.8. `CheckerGrass` saturated tint (plaza floor 144,255,26; floors 0,255,21), `CheckerDirt` 124,88,36.
- **Colors:** dirt 160,95,53; top grass 111,255,1; plaza floor 58,217,0; start strip 255,106,0.

## Plaza (Lobby) — the plaza has NO decoration

- **`Grass` floor:** 250 × 3 × 140 centered at (0, 1, 30): top face at **Y = 2.5**, X −125..125, Z −40..100.
- **Dirt walls** from Y −0.5 to 26.5 with a `GrassTop` (16 tall, centered at 22.5 → top 30.5, 1 wider toward the inside):
  - sides: X ±125..±175, Z −50..125;
  - back: inner face at **Z 75** (block Z 75..125);
  - front: Z −50..−40, from X ±40 to ±140, leaving the track's **80** opening.
- **Spawn:** **one** 12 × 1 × 12 SpawnLocation at (0, 2, 0), transparent, Neutral. On join the game takes the owner to their plot entrance: `plot.Position + (0, 3.5, −5)` facing +Z.
- **SellPlace (fixed):** `ActivationCircle` (8.25 diameter, Neon 255,0,132, transp. ~0.75) at (53.92, 2.6, −28.49) with an invisible 8.25 × 12 × 8.25 `ZonePad` on top (UIController = SellShop, CloseMargin = 3). The stall sits behind it (Z −39.9..−30), X 48.4..59.4, facing +Z: back posts 1.76 × 10.2 × 1.57, front posts 1.57 × 7.25 × 1.57 (165,104,54), 3.13-tall counter (218,146,63), roof of 7 strips 1.57 × 0.78 × 10.2 tilted 18° (red/white), a block shopkeeper and a "SELL" BillboardGui.
- **Leaderboards:** the reference has 3 (10 × 17 × 1, X −80..−46, Z −39), but **they are not placed in the map**.

## Plots (5)

- **Base:** invisible 45 × 1 × 45 Part at Y 2. Centers X −100, −50, 0, 50, 100, Z 22.5; **the center one at Z 30**. PlotIndex left to right 5, 1, 2, 3, 4. About 3 studs between fences.
- **Attributes:** `PlotIndex`, `OwnerUserId = 0`, `FenceLevel = 0`, `FenceGrow = 0`. Folders `Animals`, `Fence`, `Server`.
- **Fence (relative to the plot center):** `DarkWood` posts 1 × 4.5 × 1 (165,104,54, Studs). Front at z −22 with posts at x −22, −14.25, −5.75, 5.75, 14.25, 22 (11.5 entrance in the middle). Sides at x −22 and +22 with posts every 11.75 (z −22, −11.75, 0, 11.75, 22). Back at z +21.75 with posts at x −22, −11.75, 0, 11.75, 22. `LightWood` rails 0.5 × 1 (218,146,63) at +2 and +3.5 above the floor; the sides are 47 long. Everything CanCollide = false.
- **Growth:** the plot extends backward (+Z) by `FenceGrow × 11.75` with an invisible `FloorExtension`; max 2. Fence upgrades: 12, 14, 16, 18 and 20 slots (see economy.md).
- **Personal templates** (`ReplicatedStorage.PlotTemplates`; the owner sees them locally, others see a non-interactive copy; empty plot = nothing):
  - **Shop (FoodShop):** circle at offset (10.53, 0.51, −30.8), Neon 18,238,212; the stall to its +X (6.5) facing −X; blue 9,137,207 / white roof; ZonePad UIController = ShopController.
  - **TrainingSpot:** 10-diameter circle at offset (−16, 0.5, −30.5) with 12 Neon stripes; 4 × 4 `UpgradeButton` (91,93,105) with a 3.5 `Top` (255,179,0) at offset (−16, 0.65, −39); the training bar goes at (−16, 8.375, −30.5).

## Track start (StarterArea)

- **Launch strip:** orange (255,106,0), 80 × 1 × 10, between Z −50 and −40, at Y 2.
- **`CrossLine`:** 80 × 0.25 × 0.5 at Z −40, **transparent** (it's a marker, it isn't visible).
- **Drop step:** right after it, the first biome has an 80 × 17 × 10 `Wall` with a dirt checker. It drops from plaza level (2.5) to track level (**−14.5**).

## Track (Biomes): each biome is a Folder

Each biome contains:
- **`Wall`:** the entry step, 80 × 3 × 10, dirt checker with a biome shade. **Each biome drops 3 studs**, so the track is a stepped descent. That step is what separates zones: there are no arches.
- **`FloorSegments`:** 3 floors `1`, `2` and `3`, 80 × 1 × L, each with a **different shade of the biome color** (a gradient), plus 2 `CrossLine`s between them: Neon 80 × 0.25 × 1 (centered 0.125 above the floor), color 173,173,173, transparency 0.6, CanCollide = false.
- **`WallSegments`:** walls and terraces on both sides, in **24-long** `Segment`s.
- **`<Biome>Props`:** Models made of Parts. Recipe per 168 of length: **29 on the track** against the edges (|x| 19..34, center empty), **13 on the low terrace** (|x| 48..56) and **10 on the high one** (|x| 76..110, floor+36..+70); details in `reference-decoration.md` and how each prop is built in `prop-building.md`. Trees ~16 × 28 × 16; bushes 14 × 6 × 10; rocks 10 × 8 × 7; grass patches 2 × 2. Later zones have more (savanna 52, ocean 58, inferno 73).

**Full table of the reference's 19 zones (measured in Studio).** Zones are contiguous and **keep growing**: each one is 3 floors of L. `Z` runs from the plaza side to the far end. "Floor" is the Y of the floor's top face. Segments = 24-long `Segment`s per side.

| Zone | Z start → end | Length | Floor L ×3 | Floor (Y) | Track width | Entry step | Segments | Low terrace (X) | High terrace (X) | Layer | Props |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | −50 → −218 | 168 | 56 | −14.5 | 80 | 80×17×10 (Y −15.5..1.5) | 7 | 40..70 | 70..175 | Union 12, teeth | 39 |
| 2 | −218 → −386 | 168 | 56 | −17.5 | 80 | 80×3×10 | 7 | 40..70 | 70..175 | Union 12, teeth | 52 |
| 3 | −386 → −554 | 168 | 56 | −20.5 | 80 | 80×3×10 | 7 | 40..70 | 70..175 | Union 12, teeth | 53 |
| 4 | −554 → −722 | 168 | 56 | −23.5 | 80 | 80×3×10 | 7 | 40..70 | 70..175 | Union 12, teeth | 56 |
| 5 | −722 → −890 | 168 | 56 | −26.5 | 80 | 80×3×10 | 7 | 40..70 | 70..175 | Union 12, teeth | 58 |
| 6 | −890 → −1082 | 192 | 64 | −29.5 | 80 | 80×3×10 | 8 | 40..70 | 70..175 | Union 12, teeth | 53 |
| 7 | −1082 → −1298 | 216 | 72 | −32.5 | 80 | 80×3×10 | 9 | 40..70 | 70..175 | Union 12, teeth | 63 |
| 8 | −1298 → −1538 | 240 | 80 | −35.5 | 80 | 80×3×10 | 10 | 40..70 | 70..175 | Union 12, teeth | 60 |
| 9 | −1538 → −1802 | 264 | 88 | −38.5 | 80 | 80×3×10 | 11 | 40..70 | 70..175 | Union 12, teeth | 59 |
| 10 | −1802 → −2090 | 288 | 96 | −41.5 | 80 | 80×3×10 | 12 | 40..70 | 70..175 | Union 12, teeth | 59 |
| 11 | −2090 → −2426 | 336 | 112 | −44.5 | 80 | 80×3×10 | 14 | 40..70 | 70..175 | Union 12, teeth | 73 |
| 12 | −2426 → −2810 | 384 | 128 | −47.5 | 80 | 80×3×10 | 16 | 40..70 | 70..175 | Union 12, teeth | 72 |
| 13 | −2810 → −3290 | 480 | 160 | −50.5 | 80 | 80×3×10 | 20 | 40..70 | 70..175 | Union 12, teeth | 95 |
| 14 | −3290 → −4130 | 840 | 280 | −53.5 | 80 | 80×3×10 | 35 | 40..70 | 70..175 | Union 12, teeth | 184 |
| 15 | −4130 → −5210 | 1080 | 360 | −56.5 | 80 | 80×3×10 | 45 | 40..70 | 70..175 | slab 4 + simple drip | 247 |
| 16 | −5210 → −6290 | 1080 | 360 | −59.5 | **56** | 56×3×10 | 45 | **28..58** | **58..163** | slab 4 + simple drip | 253 |
| 17 | −6290 → −8018 | 1728 | 576 | −62.5 | 56 | 56×3×10 | 72 | 28..58 | 58..163 | slab 4 + simple drip | 406 |
| 18 | −8018 → −9746 | 1728 | 576 | −65.5 | 56 | 56×3×10 | 72 | 28..58 | 58..163 | slab 4 + simple drip | 407 |
| 19 | −9746 → −11474 | 1728 | 576 | −68.5 | 56 | 56×3×10 | 72 | 28..58 | 58..163 | slab 4 + simple drip | 403 |

**How lengths grow:** zones 1–5 equal (168); from 6 to 10, **+24 per zone**; 11 and 12, **+48**; 13, **+96**; then big jumps: 840, 1080, 1080, 1728, 1728, 1728. The builder keeps 1728 after 19 (the reference has no more).

**Rules that hold for all of them:**
- Each zone drops **3 studs** (floor −14.5 − 3·(n−1)).
- A zone's `StartZ` = the previous zone's `EndZ`; the 2 `CrossLine`s sit at the thirds (StartZ − L and StartZ − 2L).
- **Entry step:** zone 1 = 80×17×10 under the start strip (Z −50..−40, top 1.5); the rest = (width)×3×10 at StartZ+5, from (previous floor − 1) to (floor − 1), that is **under the end of the previous zone**.
- **Terraces:** start at floor − 1. The low one's dirt ends **+41** above the floor and its layer at **+45**; the high one, dirt **+76** and layer **+80**. Low 30 wide, high 105, in 24-long segments.
- **From zone 15** the layer is no longer a Union with teeth: it is a flat 4-thick slab (31 and 106 wide, sticking out 1 toward the track) with **4 simple drips per segment** (~6 wide, 1.2 thick, random heights).
- **From zone 16** the track narrows to **56** (half track 28): floors, step and lines are 56, and the terraces shift 12 inward (low 28..58, high 58..163).
- **Props:** about 40–58 per 168 of length (≈ 0.24–0.35 per stud), so long zones carry many more.

In the builder: `MapBuilder.lengthFor(n)`, `MapBuilder.laneHalfFor(n)` and the constants `LENGTHS`, `SEGMENT`, `LANE_HALF`, `LANE_HALF_NARROW`, `NARROW_FROM`, `FLAT_CAP_FROM`. `addZone` applies all of this automatically by zone number; tested by building all 19 and comparing with the reference.

## Terraces (one 24-long `Segment` in Z, per side)

Example of the left side of zone 1, with the track between X −40 and 40 and the floor at −14.5:
- **Low terrace:** a Part **30 wide** (X −70 to −40) × **42 tall** (Y −15.5 to 26.5), checkered dirt.
  - On top it has a 31 × 12 `GrassTop` (Union), the grass layer that drips over the edge, with its top face at Y ≈ 30.5.
  - Layer shape (plaza: 51 × 16 × 100 Union over a 50 × 27 wall, from Y 14.5 to 30.5): it rises 4 above the dirt (26.5 → 30.5), sticks out 1 past the dirt face and drops as a single piece flush with its face: the continuous band is only the 4-thick layer above the dirt, and 4-wide teeth hang from it in steps of 4 (4, 8 or 12; a few notches without a tooth), down to 12 below the top. In zones the Union is 12 (drops down to 8). Color 111,255,1 + Studs MaterialVariant + checker tinted 144,255,26. From zone 15 the layer is a flat 4-thick slab with simple drips (see table).
  - It sits **~45 above the track**.
- **High terrace:** a Part **105 wide** (X −175 to −70) × **77 tall** (Y −15.5 to 61.5), checkered dirt.
  - On top it has a 106 × 12 `GrassTop`, with its top face at Y ≈ 65.5.
  - It sits **~80 above the track**.
- **Total map width:** 350 (X −175 to 175).
- **Terrace height:** goes down with the track; always ~45 and ~80 above the biome floor.
- **The right side is a mirror.** Props go on top of the terraces and some next to the wall, at track level.

# Themes: recommendations and how to design them

The skill **ships no finished themes**: each theme (the start one and every zone's) is designed **new** for the user, with its own palette and props, following `prop-building.md` and `reference-decoration.md`. Here are **recommendations** to choose from and how to build them, not designs to copy.

## 1. Start theme (spawn + zone 1)

The start is a **package**: the plaza, zone 1 and the decor on top of the plaza walls share the same theme. When starting a map, offer the user **recommendations** or **custom**.

### Recommended starts

| Start | Idea | Matching zone 1 | Good for |
|---|---|---|---|
| **Meadow** | green, cheerful, the genre classic | forest / flower field | any game; the safest pick |
| **Farm** | countryside with crops and animals | orchard, barn, windmill | pet or harvest games |
| **Beach** | light sand, turquoise water, tropical | coast or reef | summer, fish or sea games |
| **Candy** | pastel colors, everything edible | candy kingdom | food games or games for kids |
| **Christmas** | snow, red and green, small lights | snowy village | December event (easy to swap later) |
| **Halloween** | purple and orange, soft night | haunted forest / pumpkins | October event |
| **Autumn** | oranges, reds and yellows | forest of dry leaves | seasonal or cozy game |
| **Spring** | pink, lilac, light green | blooming meadow | seasonal or relaxed game |
| **Pirate** | wood, sails, gold | port or treasure island | adventure games |
| **Space** | moon base, metal and lights | craters and crystals | sci-fi games |

### Custom

The user describes their start in their own words (for example "a toy city" or "a cloud castle"). Then:
1. Research the theme (§3) and show them the list of what the plaza and zone 1 would include.
2. Propose 2–3 palettes and let them choose.
3. Create its module `ThemeNN_Name.lua` with `START[key]` (Ground, Surface, Dirt, Accent, Zone1, Lobby), the zone 1 `ZONES[key]` and its props.

The following zones can have any theme; only zone 1 is tied to the start.

## 2. Recommended zone themes

A progression that works in the genre (from familiar to fantastic):

1. Forest or meadow · 2. Savanna · 3. Desert · 4. Jungle · 5. Reef / sea · 6. **Volcano** (LEGENDARY) · 7. **Galaxy / nebula** (MYTHIC) · 8. Glacier · 9. Candy · 10. Sky islands.

More ideas after zone 10: medieval, radioactive, horror circus, feudal Japan, pirate, steampunk, futuristic city, graveyard, toy world, ancient temple, deep sea, mushroom kingdom.

**Every theme is designed from scratch for that user**: even if two people ask for "radioactive", each one gets their own version (different props, palette and unique pieces).

## 3. How to design a theme (start or zone)

1. **Research and make the full list:** what that place has in real life, its iconic characters and what the genre adds. Example approach: for "horror" think of broken, tilted things, half-dead spotlights and small Neon eyes.
2. **Split the list by size** (`SKILL.md` §8):
   - `Hero`: vertical tree-like things (trees, posts, statues, thin towers).
   - `Mid`: low things (footprint 4–10, height ≤ 9).
   - `Edge`: grass or biome filler.
   - `Unique`: buildings and attractions (1–2 copies).
   - `FaceLane`: characters that face the player.
3. **Palette** (§4).
4. **Props** only with blocks and wedges (`prop-building.md`), in the module `ThemeNN_Name.lua` (template in `assets/themes/Theme00_Template.lua.txt`).
5. **Showcase:** all props in a row on a grey floor; check with data (part types, footprint, height, minY) and with a close-up capture.
6. `addZone("key")` (or `setStartTheme("key")` for a start) and the verification in `SKILL.md` §8.

## 4. Palette

- **surface / Cap:** the top layer that drips over the edges.
- **Dirt:** the cliff dirt (the checker darkens it automatically).
- **Floors:** 3 shades for the track floor, lightest to darkest.
- **Accent:** awnings and start strip (starts only).
- Each prop material gets a name and 2–3 shades (`Leaves` / `LeavesDark` / `LeavesLight`…).
- It must read at first glance: a radioactive wasteland doesn't get bright green grass; a volcano is dark with small orange Neon.
- Compare it with neighboring zones so they don't look the same.

## 5. End wall (EndWall) — no text

The end wall uses the last zone's palette: a theme dirt wall with the dripping layer and a row of its `Hero` props in front (builder default). If the theme calls for it, give it its own style in `END_STYLE` (for example, a volcano with thin Neon lava streams running down the wall).

## 6. Rules

- **Volcano and galaxy:** the cliff checker gets darker and the layer is not snow. Galaxy without planets, rings or spheres.
- **Theme transition (zones in a row type):** a 20–40 stud band where the layer blocks of both themes mix at random.
- **Changing the start:** `setStartTheme(key)` repaints plaza, plots and start strip, places the start decor on top of the walls and swaps zone 1.

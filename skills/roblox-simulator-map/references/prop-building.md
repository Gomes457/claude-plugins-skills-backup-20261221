# How each prop is built (measured piece by piece on the reference)

Source: 28,782 pieces from the props of zones 1–14 of the reference, plus a piece-by-piece teardown of models of each type.
These are **rules and proportions**, not copies: our models are designed with these techniques, with their own shape.

## 1. Rules that are never broken

| Rule | Measured |
|---|---|
| Only **Part Block** and **WedgePart** | 28,186 Block + 596 Wedge. **Zero** Ball, Cylinder, MeshPart, Union, Texture or Decal |
| Material | **Plastic** (91 %) + **Neon** (9 %, only what glows). No SmoothPlastic, Glass, Wood, Basalt… |
| MaterialVariant | Studs 66 % · Universal 10 % · Inlet 9 % · Weld 0.6 % · none 14 % (Neon and thin pieces) |
| Tilt | **51 % of pieces are tilted** in X/Z; 28 % only rotated in Y; 21 % straight. Organic shapes come from tilting blocks, not from spheres |
| Thickness | 38 % of pieces are < 0.5 on their smallest side; 27 % between 0.5 and 1. Lots of thin plates: leaves, fronds, blades |
| Grid | Sizes are multiples of **0.375** (0.375, 0.75, 1.125, 1.5, 1.875, 2.25, 3, 3.75, 4.5, 6, 7.5…) |
| Pieces | Grass 3 · bush 4 · rock 11 · tree 12–20 · big tree 35–90 · unique piece 20–70 |
| Colors | Each material has its name and 2–3 shades: `Leaves` / `LeavesLight` / `LeavesSecondary` / `LeavesDark`, `Bark` / `BarkDark` / `BarkLight`, `Rock` / `RockDark` / `RockLight`. Alternate shades between neighboring pieces |
| Neon | Only small glowing pieces: crystal tips, lanterns, lava, fireflies, rune slits (0.5–1.5 per side). **A crystal's body is colored Plastic, NOT Neon** |
| Forbidden | Spheres, rings, planets, cylinders; objects that don't belong to the biome (beach umbrellas in an underwater ocean, planets in a magical paradise); "box on a stick" trees |
| No piling up | Each piece goes into its neighbor only enough to join (~0.3–0.5 or ~20 % of its thickness). No blocks piled in the same volume, no pieces hidden inside others, no faces on the same plane. Check it with data: no piece with more than ~25 % of its volume inside another |
| Faithful style | All props of a zone share the same palette and level of detail, and each one reads as the theme at first glance |

### Which variant each piece uses

| Piece | Variant |
|---|---|
| Bark of tilted branches and trunks (`Bark`, `DeadWood`) | **Inlet** |
| Big straight trunk and cubic canopy of the forest tree | **Universal** |
| Pine/fir needles (`Needles`) | **Universal**, always straight (0 % tilted) |
| Leaves, fronds, rocks, bone, cactus, snow, crystal, moss, grass | **Studs** |
| Nailed wooden planks (ship, fences) | Inlet / Weld |
| Neon and very thin pieces (blades, `Twig`) | none |

MaterialService holds 4 variants over Plastic, with these maps (color / normal, StudsPerTile):
- Studs: 10509831729 / 10509831753, 1.
- Universal: 10509840768 / 10509840812, 2.
- Inlet: 10509827175 / 10509827228, 1.
- Weld: 10509843977 / 10509844001, 2.

## 2. Techniques (the building pieces)

1. **Round section from 3 boxes** (saguaro, thick trunks, termite mound, kelp): one box `a × h × a/2`, another `a/2 × h × a` and a central `0.8a × h × 0.8a` in the dark shade, all on the same center. Seen from above it reads as an octagon.
2. **Wedge roots**: 3–4 WedgeParts of 1.5 × 1.1 × 1.9 around the trunk base, each turned outward (Y 0/90/180/−90 + free yaw). Below, a wide low box (≈ 1.3 × the trunk, 3.75 tall) or two thin crossed plates (1.9 × 0.4 × 4.9).
3. **Stepped trunk**: 3–4 stacked boxes that get thinner (4.9 → 3.75 → 3 → 2.25), the first one low and wide. In palms: 6–8 segments of ~2.5 × 2.2 × 2.5, each rotated 45° in Y from the previous one and tilted 2–20° more, to form the curve.
4. **Branches**: thin bars (1.1–1.5 × 1.1–1.5 × 7–11) tilted **30–48°**, each with its own Y rotation; they leave at 1/3–2/3 of the height and end in a leaf block.
5. **Cubic canopy** (forest tree): 5–7 leaf blocks of 3.4–7.5 at the branch ends plus a big block on top (10.5 × 8.25 × 9.75) and a small one at the tip (6 × 4.5 × 6). All straight, offset so it isn't symmetric.
6. **Flat canopy** (acacia): 6–10 plates 1.1–1.9 thick, 3 to 25 wide, **all with the same Y rotation**, stacked between ⅔ and the top of the height. Branches rise to them tilted 32–48°.
7. **Star tiers** (pine/fir): each tier is 2 square plates on the same center, the lower one 3 tall and the upper one 2.6, with −1.5 per side and rotated **44°**. That makes an 8-point star.
   - Tiers every 1.9 of height.
   - The side shrinks ~0.75 per tier (from 12 to 2).
   - Each tier rotates ~20° more than the previous one and shifts ±0.4 sideways.
   - Alternating shades between tiers (`Needles` / `NeedlesDark`) and a light-shade tip.
8. **Frond rings** (palm, fern, bamboo): 4–6 plates of 1.3–2.1 × 0.43 × 2.5–3.4, rotated 360/n in Y and tilted between −80° (hanging) and +55° (rising). The lower ones are dry (`FrondsDry`).
9. **Cluster** (bush, brain coral): 3–5 boxes of different sizes (3.5–7 × 2–4 × 2.5–4.5) overlapping, the biggest in the center, all with the same rotation.
10. **Rock**:
    - 2 big overlapping boxes with the same Y rotation (for example 3 × 4.9 × 3.75 and 3.75 × 6 × 3), with a wedge on top so the summit slopes.
    - A dark box on the side with its wedge.
    - A ~1.1 pebble.
    - A 0.38 moss plate on one stone.
    - 2–3 blades at the base, tilted 10–14° outward.
11. **Blades** (grass): 3 bars of 0.5 × (1.5 / 2 / 2.5) × 0.5, ~1–2 apart, nothing else.
12. **Shrinking stack** (rock spire, floating island, termite mound): 5–8 stacked boxes that shrink ~25 % each, each rotated another angle in Y and shifted ±0.5–3 sideways. On the fire rock, thin Neon slits (0.56 × 2.6 × 0.38) between the layers.
13. **Coral / crystal branches**: 4–8 thin bars of 0.75–2.3 × 3–8 tilted 10–45° outward from a flat dark base. At the tips, 0.75 cubes in the light shade (coral) or 0.5–1.4 Neon (crystal).
14. **Planks**: pieces of 0.75 × 1.8 × 8–12 with the same rotation, like a hull or fence, with a dark shade every 2–3. Rivets or trims of 0.38–0.56.

## 3. Recipes by type (final size and assembly)

| Type | Size | Pieces | Techniques |
|---|---|---|---|
| Forest tree | 21 × 32 × 15 | 18 | 2 + 3 + 4 + 5 |
| Pine/fir | 15 × 36 × 15 (giant 22 × 51) | 36–48 | 2 + short trunk + 7 (16 tiers) |
| Acacia | 27 × 22 × 20 | 22 | base + tilted trunk + 4 + 6 |
| Palm | 21–25 × 23–27 × 19 | 47–87 | wide base + 3 (curve) + 8 at 4–5 heights |
| Saguaro | 9 × 20 × 5 | 20 | 1 (trunk) + 1 (2–3 elbowed arms) + flower on top |
| Bamboo | 11 × 17–21 × 10 | 69–77 | 3 stalks of 1.1–1.5 in 3.4 segments with wider 0.38 nodes + 0.75 × 0.38 × 2.25 leaflets at each node |
| Kelp | 8 × 25 × 8 | 57 | stem of tilted segments + bulbs + blades |
| Rock spire | 15 × 24 × 13 | 68 | 12 on a slab; on fire, a Neon pool at the base and cracks |
| Crystals | 10 × 10 × 8 | 14 | 2 dark rock slabs + 5 crystals (Plastic) tilted 10–37° + 5–6 small Neon |
| Floating island | 12 × 22 × 12 | 22 | 12 inverted (grows upward), leaves as plates, a small tree with a flower, hanging Neon drops |
| Glowing tree | 30 × 35 × 17 | 93 | tilted Inlet trunk + leaf canopy + `Blossom` flowers + 20–40 Neon fireflies of 0.56 |
| Ice spikes | 8 × 20 × 7.5 | 33 | 2 snow slabs + 15–30 ice prisms tilted 0–12° in 2 shades |
| Branching coral | 11 × 9 × 9 | 39 | 13 |
| Bush | 9.5 × 4 × 6.5 | 4 | 9 |
| Small rock | 10 × 8 × 7 | 11 | 10 |
| Grass | 2.5 × 2.5 × 2 | 3 | 11 |
| Shipwreck | 16 × 18 × 25 | 52 | 14 (hull tilted 16°) + mast tilted 48° + 0.38 sail + seaweed + gold rivets + sand mound |

## 4. When designing a new theme

1. Pick 1–2 **heroes** that are the biome's signature (pine in mountains, kelp in the ocean, crystals in magic places) and build them with the techniques above.
2. **Mid** props from the same world (bushes, rocks, biome plants). Nothing that doesn't live there.
3. **Grass/filler** of the biome (blades in the forest, seagrass in the ocean, glowing grass in magic places).
4. **Uniques**: things that tell a story of the place (shipwreck and chest in the ocean, broken gate and skull in hell, portal and rune stone in magic places).
5. Palette: name each material and give it 2–3 shades. Neon only on small glowing pieces.
6. Check: no Ball or Cylinder, tilted pieces on organic shapes and sizes from the table.

## 5. Themes are designed new

The skill ships no theme props: each theme is designed for the user with the §2 techniques and §3 recipes, with its own shape. Each theme goes in its module `assets/themes/ThemeNN_Name.lua` (template in `Theme00_Template.lua.txt`), which registers its props with a short prefix (`xxTree`, `xxRock`…) and its `ZONES` entry (`Name`, `Display`, palette and `Hero`, `Mid`, `Edge`, `Unique`, `BigRock`, `FaceLane` lists).

## 6. Proven assembly tricks

**Wedge roofs:** the WedgePart's tall face is at local +Z and the slope goes down toward −Z. For a gable or pyramid roof, each wedge has its **tall face toward the center**: the −Z side one unrotated, the +Z side one rotated 180° in Y; for a pyramid, 4 wedges shifted −Z/2 and rotated 0/90/180/270°. Wheels without cylinders (the plate rotated 45° must be side/√2 so it doesn't sink into the floor): 2 thin square plates rotated 45° (octagon) + an axle cube. Crooked trunks: correct each segment upward (Y component ≥ 0.9) or the tree lies down.

For a new theme:
1. Create its module from the template: palette, props and its `ZONES` entry (and `START` for a start theme).
2. Write its props with the §2 techniques.
3. Check them in a showcase (all in a row on a grey floor, close-up capture).
4. Use `addZone("key")`.

---
name: blender-to-roblox
description: Takes a model made in Blender into Roblox Studio so it arrives at the right size, under the mesh limits, with working PBR textures and sensible collision. Covers modelling scale in studs, splitting by material, triangle and texture budgets, FBX export settings, the Studio 3D Importer, SurfaceAppearance, CollisionFidelity and checking the imported MeshPart. Use whenever a Blender model, prop, building, weapon, vehicle or character is going into a Roblox game, when the user says "exporta pro Roblox", "importa no Studio", or when an imported mesh is the wrong size, rotated, missing textures, split oddly or too heavy. Load blender-modeling / blender-materials / blender-uv-texturing for the modelling itself and roblox-building for placing the result.
---

# Blender to Roblox

The blender-* skills make the model; roblox-building places it. This skill is the hand-off between them: what the
model has to be before it leaves Blender, how to export it, and how to prove it arrived right in Studio.

Roblox limits change. Treat the numbers below as the working budget and trust the 3D Importer's warnings and the
read-back in Studio over this file.

## 1. Model for Roblox from the start

- **Work in studs: 1 Blender unit = 1 stud.** Put a 2 × 5 × 1 box in the scene as a stand-in player (a Roblox
  character is about 5 studs tall) and build against it. Sizes from `roblox-building`: door 4 × 7, ceiling 10–14,
  counter 3.5–4, seat 1.5, paths 6+.
- **Origin at the base, centred.** Roblox places a MeshPart by its pivot; an origin at the feet means `PivotTo` puts
  it on the ground. Apply rotation and scale (Ctrl+A) so the exported mesh carries no hidden transform.
- **One material per mesh object.** A MeshPart gets one `SurfaceAppearance`. A chair with wood and metal becomes two
  objects (`Chair_Wood`, `Chair_Metal`) that you group as a Model in Studio. Object names become MeshPart names, so
  name them now.
- **Triangle budget.** Hard cap about 20,000 triangles per mesh; split anything bigger. Aim much lower, since most
  players are on phones: small props 200–2,000, normal props up to 5,000, a hero object up to 10,000–20,000. Count
  with modifiers applied. Use Decimate or a low-poly retopo plus a baked normal map (`blender-export` Recipe 10).
- **Size cap.** No axis over 2048 studs per MeshPart; split large terrain pieces.
- **Clean geometry.** Normals facing out, no loose verts, no zero-area faces, no internal faces nobody will see.

## 2. Textures

- **1024 × 1024 max** per image; larger uploads are downscaled. Use 512 or 256 for small props.
- Map set for `SurfaceAppearance`: **ColorMap** (sRGB), **NormalMap** (tangent space, OpenGL / +Y, which is what
  Blender bakes), **RoughnessMap**, **MetalnessMap** (both greyscale, Non-Color in Blender). Bake procedural
  materials to these images before export (`blender-uv-texturing`, `blender-materials`); Roblox does not read
  Blender node trees.
- UVs inside 0–1, no overlapping islands on anything that gets a baked normal map.
- Stylised low-poly can skip textures: flat colours become the MeshPart `Color` and a Roblox `Material` instead.

## 3. Check, then export

Run the preflight inside Blender before every export. It reports triangles, dimensions in studs, unapplied
transforms, material count, origin position and oversized textures per mesh, and ends with `"ok": true/false`.

```python
# through the Blender MCP (execute_blender_code):
exec(open(r"<skill-dir>/scripts/roblox_preflight.py", encoding="utf-8").read())
# or headless: blender -b scene.blend --python <skill-dir>/scripts/roblox_preflight.py
```

Fix every item under `issues`; `notes` are advice. Then export FBX with only the meshes that should go in:

```python
import bpy
bpy.ops.export_scene.fbx(
    filepath=r"C:/path/model.fbx",
    use_selection=True,                 # select only what goes to Roblox
    object_types={'MESH', 'ARMATURE'},
    apply_unit_scale=True,
    apply_scale_options='FBX_SCALE_UNITS',
    bake_space_transform=True,
    axis_forward='-Z', axis_up='Y',
    use_mesh_modifiers=True,
    mesh_smooth_type='FACE',
    use_tspace=True,                    # tangents for the normal map
    embed_textures=True, path_mode='COPY',
    add_leaf_bones=False,               # no stray _end bones on rigs
    bake_anim=False,                    # True only for an animated rig
)
```

Static props with no textures can go out as OBJ instead. Rigged models: keep at most 4 bone weights per vertex
(Weights > Limit Total), and for player avatars follow Roblox's avatar specification rather than this skill.

## 4. Import in Studio and prove it

1. **Avatar → Import 3D** (the 3D Importer). Import as a **Model**, not a single mesh, when there are several
   parts. In the file settings, keep the scale unit consistent with how you modelled (studs).
2. Read the importer's warnings (triangle count, missing textures) and fix them in Blender, not by hand in Studio.
3. **Read back** each MeshPart with the Studio MCP (`inspect_instance` or `execute_luau`): `Size` should match the
   Blender dimensions within a few hundredths of a stud. Off by 100×, 3.57× or 0.28× means a unit mismatch: fix the
   export or importer scale and re-import; never rescale the MeshPart by hand.
4. **Appearance:** confirm a `SurfaceAppearance` with the right maps exists. If only the colour came through, upload
   the maps and create one. Blank or invisible texture usually means asset privacy, not a broken file; see
   `roblox-building` (Asset privacy).
5. **Collision:** decorative or out-of-reach parts `CanCollide = false` or `CollisionFidelity = Box`; props players
   bump into `Hull`; only walkable complex shapes `PreciseConvexDecomposition` (expensive). Anchor static scenery.
6. **Look at it** with `screen_capture` next to a player for scale, in the game's lighting (`roblox-lighting`).

## Common problems

| You see | Cause and fix |
|---|---|
| Huge or tiny after import | Unit mismatch. Check the importer's scale unit and `apply_unit_scale`; re-import |
| Lying on its side | Rotation not applied, or axes. Ctrl+A rotation, `axis_forward='-Z', axis_up='Y'` |
| Floats or sinks | Origin not at the base. Set origin to the bottom centre and re-export |
| Comes in as many parts | One object per material, or loose parts. Join what shares a material |
| Black or flat shading | Flipped normals or missing tangents. Recalculate outside, `use_tspace=True` |
| Normal map looks inverted | Map in DirectX (-Y) convention. Flip the green channel |
| Import refused or simplified | Over the triangle cap. Decimate or split |
| Laggy on phones | Too many triangles or 1024 textures on small props. Lower both |

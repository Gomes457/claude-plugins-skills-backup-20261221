# Art and audio

## Be honest about what each source can do

| Source | Good for | Bad for |
|---|---|---|
| Blender built from Python scripts | Simple props, debris, quick placeholders, clean-up of other meshes | Hero models: owners called 55 of them "awful" / "AI slop" |
| Roblox parts / Toolbox stand-ins | Grey-box slices | Anything shown as final ("still made of parts") |
| Concept image → image-to-3D → Blender clean-up | Recognisable landmarks, vehicles, characters (about 12 credits per model) | Tight budgets: always quote first |
| Creator Store / Sketchfab meshes (check licences) | Hero vehicles; this was the model owners loved | Style mismatch unless recoloured consistently |

## Process

1. **Style lock.** The style point (cartoon / stylised / realistic) and a **one-line theme rule** ("everything
   frozen and snowy") go in the brief and in every asset prompt.
2. **Postcards first.** 2-3 concept images per asset or zone, approved before any 3D spend. Show the cost to
   convert.
3. **One sample, then batch.** Get one approved model in-game before generating the rest.
4. **Clean-up:**
   - roughly 5-8K tris for a hero model, under 3K for vehicles and characters, under 500 for props;
   - 1 Blender unit = 1 stud; pivot at the base centre;
   - check facing (GLBs often face backwards, so store a rotation fix per asset);
   - bake a 1024 px texture; remove loose mesh islands.
5. **Hand-off:** all files for one batch in one folder (`assets/IMPORT_<name>/`) with a numbered checklist.
   Owners got lost with mixed "exports" and "previews" folders and duplicate imports.
6. **Import:** File > Import 3D with World Forward = Front, Up = Top, Scale Unit = Stud, Merge Meshes OFF,
   Anchored ON. Rename and move the model to `ReplicatedStorage.Assets` as `Name > Name_Node > MeshPart`. The
   MCP can do the moving.
7. **Verify in place:**
   - look at each model in its zone through the DEV panel; the colour must be right on the first look;
   - check size against the fitted size;
   - the importer can drop colours, so colour by name suffix (`<Asset>__<PaletteKey>`).
8. **Fallbacks:** the game must run with zero imports. A primitive fallback is acceptable for props only; for
   hero scenery, **showing nothing beats an ugly stand-in**.

## Attachments across many models

When cosmetics or upgrade parts mount on several hulls or characters:

- per-model attach points and a rider seat offset in Config, plus Studio attributes for quick tuning;
- fit by **raycasting each hull** (fins under the hull, boosters tucked under the wings), never by hand-placed
  offsets;
- parts recolour with the vehicle livery;
- before "done", render **every vehicle × every part** and every rider; hands must be on the handlebars;
- ask for a real-world reference for where each part mounts ("fins under the hull like a normal jet ski", "fire
  from the exhaust, not a roof rocket").

## Placeholders

`docs/PLACEHOLDERS.md` lists every stand-in (stock particles, recoloured skins, missing skybox, ...). Say
"placeholder" whenever you show one.

## Audio

- Ask first (R8 Q8.2): the owner's own library, sourced sounds, or a mix. Meme sounds OK? Real owners often
  replace sourced sounds with their own (a fart on a bad landing, a pipe clang, a level-up chime).
- You can't hear. Pick by name and measured loudness (music about -18 LUFS, SFX about -16, peaks at or below
  -1.5 dBTP). Volumes are first guesses: list them in Config and ask the owner to listen.
- **Preload every sound and play clones.** Creating a Sound per hit made effects play late.
- An engine **loop that surges** (pitch/volume with speed) beats separate launch, ramp and nitro sounds.
- Escalate combo sounds; give clean landings and new bests their own cue.
- Uploads: monthly caps per account (lower without ID verification) and moderation delay. Upload as the **same
  owner** (user or group) as the game, or the sound may not play. Batch uploads.
- Keep licence evidence for every sourced sound (CC0 preferred) in `CREDITS.md`.

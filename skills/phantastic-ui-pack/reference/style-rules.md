# Style rules — what makes it "Roblox-ready"

These are the measured values behind the look. They are already encoded in `Theme.luau` and `Components.luau`;
this file explains them so you can check work and build new pieces that match.

## The recipe (in order of impact)

1. **Every pressable thing has 4 layers** (`C.button`):
   - **Lip** — a solid shape under the face, offset 4px down, colored as the face's bottom gradient color pushed
     45% toward Ink, with its own Ink outline. This is what makes buttons look *pressable*.
   - **Face** — vertical gradient (light top → dark bottom), 3px Ink (#1B1B2A) outline, faint tiled checker.
   - **Rim** — 2px inset, 1.5px white stroke at ~45% transparency. Reads as a polished edge.
   - **Gloss** — white film, ~50% at the top, **hard cut at 42%** of the height. The sharp cut, not a soft fade, is
     what makes it look glossy instead of flat.
2. **Windows break their frame**: the big 3D icon overflows the top-left of the header; a second copy of it sits
   faded (86% transparent, tilted −12°) in the middle of the header as a watermark.
3. **Dark merchandise cards** (`C.card`): deep purple gradient, lavender checker, rarity-colored inner rim, sunburst
   rays behind the item. Hero titles get a gradient fill (`C.textGradient`).
4. **Text**: bold rounded font (Fredoka One), white, Ink stroke 1.6px (3px on titles). Text on light paper is
   Slate (#3A4258) with no stroke.
5. **One outline color everywhere**: Ink #1B1B2A, 3px. Never mix outline colors except rarity rims.
6. **Motion**: hover 1.05× (0.12s), press 0.94× (0.07s), windows open from 0.82× with a Back ease (0.34s) and close
   in 0.14s. Badges pulse gently.
7. **Layout**: authored on a 1280×720 canvas in pixels, scaled by one number. Desktop windows scale to 90% of the
   HUD scale so they sit inside the HUD frame; on phones they fill the screen height and the side rails turn into
   2×2 grids. Touch targets stay ≥ 44px.

## Color roles (default "Classic")
| Role | Gradient |
|---|---|
| Shop, Close, Delete, "You will lose" | Red `FF5A6E → D92A4A` |
| Buy, Confirm, Cash, Upgrades | Green `8BE34F → 3DAE2A` |
| Travel / main / Equip / Index | Blue `5CC2FF → 1F86E8` |
| Premium, Rebirth, Inventory, Gifts | Purple `B05CFF → 7A2FE0` |
| XP, Pass, Quests, rebirth progress | Gold `FFD23F → F5961A` |
| Window paper | `D9E4F3 → C9D6EA` |
| Dark cards | `3A2E5C → 2A1F45`, checker/rays `C89BFF` |

## Review checklist (use on every preview screenshot)
- [ ] Every surface has the dark outline; nothing looks flat or borderless.
- [ ] Buttons show a lip under them and a glossy top band.
- [ ] Window header icon overflows the top-left corner and isn't clipped by the screen edge.
- [ ] No text is cut off, overlapping, or wrapping onto an icon. Shorten text in `Data.luau` if it is.
- [ ] Colors keep their meaning: green = buy/confirm, red = close/delete, gold = XP/progress.
- [ ] Contrast: white text on light gradients (yellow, light teal) still readable — if not, darken that gradient.
- [ ] Phone (844×390): rails are 2×2 and don't touch the top-right tiles or the currency display; window fits.
- [ ] Every HUD button does something (opens a window or calls a real feature). No decorative buttons.
- [ ] Only one window opens at a time; Esc / X closes it.
- [ ] Playtest Output shows no errors.

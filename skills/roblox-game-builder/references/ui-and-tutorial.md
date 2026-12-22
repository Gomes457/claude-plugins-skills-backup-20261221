# UI and tutorial

## The HUD table (from the brief) is law

Every element has a row in the brief: Element | Shows when | Hides when | Where. Example:

| Element | Shows when | Hides when | Where |
|---|---|---|---|
| Launch bar | fully pulled back | released / cancelled | bottom centre |
| Hint line | at the harbour | run starts | bottom centre |
| Coins | always | — | top right |
| Distance meter + progress bar | run | results | top centre |
| NITRO / AUTO buttons | run (always visible, equal size) | results | bottom right corner |
| Upgrades / Garage / Shop | harbour only | launch | left side |
| END RUN | run | results | bottom left |

## Rules

1. **Never cover the character.** The HUD lives in the corners.
2. **Show a control only while it's usable.** Hide locked content entirely, or reveal it through darkness as
   it unlocks.
3. **Context-aware hint text**: "Click & drag LEFT to pull back" / "Drag LEFT to pull back" (touch) / "Hold R2
   to pull back" (gamepad). Then "Let go in the GREEN!" with the key word coloured. Use RichText.
4. **Match Roblox's own top-bar buttons** for your round buttons: 44 px circles, 12 px from the top, next to
   Roblox's.
5. **Popups**: big buttons, click anywhere outside to close, no countdown timers, a big "no thanks".
6. **Dimmed overlays cover the full screen**: a shade that stops short leaves a visible line.
7. **One UIScale per element.** Roblox uses only one, so put a single scale on a holder frame. Full-screen GUIs
   measure from under the top bar (`IgnoreGuiInset`).
8. **No boxes inside boxes**, no price clutter on buttons unless the brief's product table says so.
9. **Build UI in code** with a small helper library (rounded frames, strokes, gradients, one font): it can be
   diffed, reviewed and changed by the agent.
10. **Test** on a phone-sized viewport and with a gamepad: stick focus, B double-firing, invisible backdrops
    stealing focus, rotation pushing panels off-screen. Studio emulation isn't the same as a real phone, so say
    what you couldn't test.
11. Hide owner and dev buttons during runs: they once covered END RUN.

## Tutorial pattern that owners accepted (after 5 versions)

- **Dark screen with an iris spotlight** on the one thing to do.
- **1-3 big bouncing words** per step: "DRAG LEFT!" → "PULL BACK!" → "WAIT FOR GREEN..." → "LET GO!" →
  "NICE LAUNCH!". Animated hand or key-caps that press themselves (W A S D).
- **Triggered by real game events**, not timers. Slow motion at key moments: the ramp lip, the nitro moment.
- **Moves on after 2 tries** so nobody gets stuck. Saved per player (`tutorialStep`). Replayable from the DEV
  panel.
- Order matters: teach what's physically possible first. If the first jump is too short to flip, teach upgrades
  first or move the ramp.
- Ends with a free gift → daily rewards → "YOU'RE READY!".
- **Every change to a taught mechanic updates the tutorial in the same change.**

## Loading screen

Make it feel like gameplay: the real vehicle revving while a meter fills, "LAUNCH!", then a blast into the
spawn. Use the logo, keep it under the asset preload time, and cap it at about 45 s.

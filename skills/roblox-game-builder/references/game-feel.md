# Game feel: controls, physics, camera

## The control script is the contract

Before coding any input, write it as numbered steps and get a "yes":

1. The input for each device: mouse, touch, keyboard, gamepad.
2. What appears on screen, and what must **not** appear yet.
3. The success and fail outcomes, with numbers.
4. When it's allowed and when it cancels.
5. Whether it stacks or combos, and the multiplier.

Changing a control means updating the tutorial and re-testing the other core controls in the same change.

## Worked example: timing launch (final, approved version)

1. Click or touch and **drag left** (or down) to pull back. The vehicle follows the drag and the engine revs.
   Space / R2 / A pulls back steadily while held.
2. The timing bar is **hidden until fully pulled back**, then it pops up.
3. Zones red | orange | yellow | GREEN | yellow | orange | red. **Only the marker moves** (1 s per sweep), not
   the vehicle.
4. Let go:

   | Grade | Where | Power |
   |---|---|---|
   | PERFECT | green, half-width 0.06 | 100% |
   | GREAT | half-width 0.17 | 93-100% |
   | GOOD | half-width 0.30 | 85-93% |
   | OK | edge of the bar | 72-85% |

   The floor is 72%, so a new player still reaches the first ramp.
5. Letting go before fully back cancels: no launch.
6. Server: marker = f(server time); the client sends only its release time; accept releases up to 0.5 s old;
   the auto-launch pass = always perfect (checked on the server).
7. Effect size: about 164 / 154 / 143 / 123 m for a new vehicle across the grades. That is felt, but no worse
   than one upgrade tier.

The two rejected versions, so you don't repeat them:

- "The whole thing goes back and forth": the vehicle oscillated. The owner wanted only the marker to move.
- "A counter / slider before I start pulling back": UI was shown before it was relevant.

## Worked example: air tricks

- W/S flip, A/D spin (arrows, phone swipe, stick). Allowed in **every** hop, including after a dive pop-up.
- Rates: flip 1.6 turns/s, spin 1.8 turns/s.
- A clean landing needs to be within `LandingTolerance` of upright: 0.09 turns (about 32°). 0.07 (about 25°) felt
  too strict.
- Reward: +5% speed (+2% per extra trick) and a coin bonus (+4% per landing, +2% per extra trick, cap +80%).
  Tricks stack; label them "BACKFLIP ×2 + 360" **above the vehicle**, not in the screen centre and not over the
  rider's head.
- A missed landing **when too slow to continue settles the run**; otherwise it dives. Without this, holding W
  looped flip → miss → dive → pop-up forever.
- Fuzz test: a bot holding each key for a whole run must still end the run.

## Physics feel rules

- **Sit in, not on.** Each hull has its own water height (config per model). "It looks like it's floating" came
  up again and again.
- **Full-body collision.** Anything the vehicle touches reacts (breaks, bounces). Nothing passes through.
- **No cuts or teleports** between phases (harbour → launch → run → results). Move the camera continuously.
  Build the same scenery seed at the harbour as the run uses, so nothing pops on launch.
- **Soft knees, not hard caps.** Height and speed caps that "just stop" feel broken. Ease into a soft ceiling.
- **Ramps and boosts scale with current speed** if upgrades should matter. If boosts ignore upgrades, "it's
  really easy to go far" and upgrades feel pointless.
- **Rare specials feel special.** Glowing dolphin pads at about 1 per 3 km, orca pads 1 in 10 of those (1.6× the
  launch). Rings at +4 m/s, not +22.
- **Check the tutorial against the physics.** A new player's first jump of 0.8 s was too short to flip; the
  first ramp moved to 75 m.

## Camera

- Ask once (R2 Q2.3), then **lock it**. The usual choice: a fixed chase cam behind and slightly above, the same
  angle in every phase.
- Don't "improve" the camera unasked.
- Effects (snow, particles) follow the camera, or they end up off to one side.
- Make sure big moments are in frame. Fireworks "so zoomed in I can't see them".

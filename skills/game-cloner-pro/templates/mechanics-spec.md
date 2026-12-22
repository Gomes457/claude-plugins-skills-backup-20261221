# Mechanics spec — <game>

Units: state them once (px, m, studs, uu). Time in seconds unless noted.
Confidence: **M** measured from evidence · **D** documented by official source ·
**E** estimated/inferred · **UNVERIFIED** guess pending evidence.

## 1. Core loop

<One paragraph: what the player does every 10 seconds, every minute, every session.>

## 2. Game states

| State | Enters when | Exits to | Notes |
|---|---|---|---|
| Boot / Menu | | | |
| Playing | | | |
| Paused | | | |
| Round end | | | |
| Results | | | |

## 3. Player controls

| Action | Input (KB/M) | Gamepad | Touch | Buffer / coyote window | Evidence |
|---|---|---|---|---|---|

## 4. Movement and physics

| Parameter | Value | Unit | Conf. | Evidence (file @ timestamp) |
|---|---|---|---|---|
| Max ground speed | | | | |
| Acceleration / deceleration | | | | |
| Gravity | | | | |
| Jump apex height / time to apex | | | | |
| Air control factor | | | | |

## 5. Collisions and hit detection

<Shapes, layers, what collides with what, hitbox vs hurtbox, i-frames.>

## 6. Rules, scoring, progression

| Rule ID | Trigger | Effect | Values | Conf. | Evidence |
|---|---|---|---|---|---|

## 7. AI

| Agent | States | Transitions | Perception (range, FOV, delay) | Difficulty knobs | Conf. |
|---|---|---|---|---|---|

## 8. Camera, UI, feedback

<Pointer to game-visuals notes: camera follow, HUD elements, hit-stop, screen shake.>

## 9. Priorities

- **P0** (game is not this game without it):
- **P1** (noticeable if missing):
- **P2** (polish):

## 10. Open questions / UNVERIFIED

-

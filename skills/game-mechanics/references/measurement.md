# Measuring mechanics from footage

## Frame timing

- Get the true frame rate: `ffprobe -v error -select_streams v:0 -show_entries stream=r_frame_rate clip.mp4`.
- Time = frame count / fps. At 60 fps one frame is 16.7 ms — that is your error bar.
- Watch for duplicated frames (game running at 30 in a 60 fps video): count unique
  frames, not video frames.

## Spatial scale

Pick a reference length visible on screen (tile size, character height, known UI
element). `units_per_px = known_length_units / measured_px`. Record it in the spec.
Perspective cameras: only measure along planes parallel to the screen, or use two
references at the same depth.

## Jump arc (constant gravity)

Measure apex height `h` and time from takeoff to apex `t`:

- gravity `g = 2h / t²`
- takeoff velocity `v0 = 2h / t`
- If fall time differs from rise time, the game uses a fall-gravity multiplier:
  `g_fall = 2h / t_fall²`.
- Variable jump height: compare a tap jump and a held jump; the ratio reveals a
  cut-off (velocity multiplied on release) or a hold-duration window.

## Horizontal movement

Track x per frame from standstill. Plot velocity = Δx/Δt:
- Linear ramp → constant acceleration `a = Δv/Δt`.
- Exponential approach → damping/lerp: `v += (target − v) · k·dt`; fit `k`.
- Instant → no acceleration. Do the same for release (deceleration/friction) and
  for turning around (often a separate, larger "turn" deceleration).

## Timing windows

Input buffer, coyote time, combo windows, parry windows: find the largest gap that
still succeeds and the smallest that fails across several attempts. Report as a
range with sample count.

## Randomness

Count outcomes over many samples (drops, spawns, crits). Report observed rates with
sample size; mark distribution `E` unless official data exists. Implementation must
use a seedable RNG so QA can reproduce runs.

## AI observation

Log per encounter: what the agent saw (distance, line of sight), delay until it
reacted, what it did. Ten encounters usually reveal the state machine; record
reaction delay as a range.

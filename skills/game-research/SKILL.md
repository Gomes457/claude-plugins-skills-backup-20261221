---
name: game-research
description: Use when a game rebuild, port, or genre-faithful original needs evidence about how a reference game behaves — from footage, screenshots, manuals, the user's own builds or source, or authorized runtime/binary analysis — before mechanics are specified.
---

# Game research

Produce an evidence pack the mechanics specialist can measure from. Research is
time-boxed: stop when every P0 question has at least one source.

## Before starting

Confirm the rights class from `game-cloner-pro` (A/B/C). Class C limits sources to
observation (footage, docs, play) — no extraction or decompilation.

## Procedure

1. **List the questions.** From the user's request, write 10–30 concrete questions
   into `docs/reference/questions.md` (e.g. "How long is the jump?", "What resets the
   combo counter?", "How does AI pick targets?"). Tag each P0/P1/P2.
2. **Pick sources per question** (cheapest first):
   - User-supplied project/source (class A/B): read it directly — strongest evidence.
   - Official docs, manuals, patch notes, developer talks.
   - Gameplay footage/screenshots the user provides or points to.
   - Live play by the user, with notes on input → result.
   - REA runtime/binary analysis — only for targets the user is authorized to
     analyse; see [evidence-capture.md](references/evidence-capture.md).
3. **Capture evidence** into `docs/reference/` with an index
   `docs/reference/INDEX.md`: one line per item — id, file/URL, what it shows,
   which questions it answers. For video, record exact timestamps.
4. **Extract frames for measurement** when footage exists (ffmpeg, if installed):
   `ffmpeg -ss 00:01:12 -to 00:01:16 -i clip.mp4 -vf fps=60 frames/jump_%04d.png`
   Know the source frame rate (`ffprobe clip.mp4`) before timing anything.
5. **Answer or mark open.** Each question gets an answer with evidence ids, or
   `UNVERIFIED` with the reason. Do not fill gaps from memory of the game.
6. **Hand off** to `game-mechanics` with `questions.md` and `INDEX.md`.

## GitHub / prior-art search

Search only when it saves real time: an open-source reimplementation of a class-B
game, an engine-specific technique (e.g. "Godot 4 coyote time"), or a test harness.
Read the license before reusing any code. Never reuse leaked code of class-C games.

## Quality bar

- Every P0 question answered or explicitly `UNVERIFIED`.
- Every claim traceable to an INDEX id.
- No copyrighted reference media committed into the game project's build output
  (keep it in `docs/reference/`, excluded from builds; class C: link, don't copy).

## Tool availability

If the `rea` MCP server is not connected in the session, say so, continue with the
other sources, and list "REA unavailable" under limitations in `questions.md`.

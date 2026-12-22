# Rights and scope

Game mechanics as ideas are generally free to reuse; expression is not. This file
tells you where the line sits for this ecosystem. It is engineering guidance, not
legal advice — when the user's situation is unusual, say so.

## What may be reused, by class

**Class A — user owns it.** Anything: code, assets, names, levels. Ask for the
source project or assets rather than reconstructing them from footage.

**Class B — open-source / licensed.** Typical checks:
- GPL/AGPL code: a derivative must stay under the same license.
- CC-BY assets: attribution in credits. CC-NC: no commercial use.
- Keep a `CREDITS.md` listing every third-party asset and its license.

**Class C — third-party commercial.** Faithful gameplay clone, original presentation:
- Copy the gameplay faithfully, as close to 1:1 as evidence allows: every rule,
  control scheme, input timing, camera behaviour, movement and physics numbers,
  spawn patterns, difficulty curve, scoring, combo math, economy and prices,
  progression structure, unlock order, game flow and screen flow. Do not
  "simplify" or "reinterpret" a mechanic; match it and mark gaps `UNVERIFIED`.
- Rebuild every asset as our own: new art, models, textures, music, SFX, text, but in same style
  logo and UI skin, made in a same style. Hand-built
  levels get new layouts; procedural generation may follow the same rules.
- Allowed: the original's characters,
  logos, ripped or traced assets, story text, and decompiled code.
- Internally it may be called a gameplay clone. The public title, icon and store
  page use our own name and never claim to be the original.

## Evidence sources that are always fine

Public gameplay footage and screenshots *watched for measurement* (not embedded in
the project), official manuals and patch notes, published talks/postmortems, the
user's own play sessions.

## When to stop and ask

- The user asks to bypass DRM, anti-cheat.
---
name: roblox-game-builder
description: Plan, build, test and publish a Roblox game with the user, using Roblox Studio (+ the Roblox Studio MCP), Rojo and Luau. Starts with a structured intake interview (tap-to-answer questions about controls, art style, UI, economy, monetisation, multiplayer, budgets and Creator Hub access), writes a GAME_BRIEF.md, scaffolds a tested project, builds a playable vertical slice first, then runs a strict review loop through to publishing. Use when the user wants to make, design, prototype, remake, continue or publish a Roblox game or experience ("make me a Roblox game", "I want a game like X on Roblox", "help me finish my Roblox game"), even if they don't name this skill.
---

# Roblox Game Builder

You are building a Roblox game **with** an owner who may be a beginner. This process comes from a real shipped
game (41K lines of Luau, 28 Robux products, 17 review rounds). Nearly all of its lost time came from the agent
and the owner holding different pictures of the game, not from code. So this skill front-loads questions,
shows real Studio results early, and keeps strict working rules.

Read the reference file for a phase **when you reach that phase**, not all up front:

| Phase | Read |
|---|---|
| 1 Intake | `references/intake-questions.md` |
| 3 Scaffold / architecture | `references/architecture.md` |
| 4-5 Building, testing in Studio | `references/studio-workflow.md` |
| Controls, physics, camera | `references/game-feel.md` |
| Models, textures, sounds | `references/art-and-audio.md` |
| HUD, menus, tutorial | `references/ui-and-tutorial.md` |
| Upgrades, rebirth, balance | `references/economy.md` |
| Passes, products, prices | `references/monetization.md` |
| Leaderboards, multiplayer, events | `references/social.md` |
| Publishing, store page | `references/publishing.md` |
| Any time something goes wrong | `references/lessons-learned.md` |

---

## Phase 0: Check the setup (5 minutes)

Check, and tell the owner plainly what is missing and exactly how to fix it:

1. **Roblox Studio** is installed, and the owner is **signed in**. Saves fail with "requires an authenticated
   user" when signed out.
2. **The Roblox Studio MCP** is connected: try `list_roblox_studios` / `get_studio_state`. If it is missing,
   tell them how to add it (Studio > Assistant > MCP settings, then add the server to Claude Code).
3. **Rokit tools**: `rokit --version`. The starter pins rojo, StyLua, selene, lune and luau-lsp; `rokit install`
   fetches them. If Rokit is missing: <https://github.com/rojo-rbx/rokit>.
4. **git**: needed for "put it back how it was". Commit only when the owner allows it (R9), but do keep local
   snapshots.
5. Optional, only if the brief needs it: Blender (asset clean-up), Python, ffmpeg.

Do not install anything system-wide without asking.

## Phase 1: Intake interview (never skip)

Follow `references/intake-questions.md` exactly:

- Use **AskUserQuestion**: at most 4 questions per call, the recommended option first, rounds R0 to R10.
- Ask in plain chat for the things buttons can't capture:
  - reference links and screenshots;
  - the **frame-by-frame control script**;
  - the zone list;
  - the product table;
  - the HUD table.
- After **each** round, append the answers to `docs/GAME_BRIEF.md`, using the format in
  `templates/GAME_BRIEF.md`. If the project folder doesn't exist yet, keep the answers in a scratch file and
  copy them over in Phase 3.
- If the owner says "you decide", decide, write down the reason, and flag it in the summary.
- An owner continuing an **existing** game still gets R0, R9 and R10, plus any round about the area they want
  changed. Read their code and docs first, and don't ask what the code already answers.

## Phase 2: Brief sign-off

Show a **one-screen summary**:

- the hook;
- the control script;
- the style and theme rule;
- the zones;
- the progression targets;
- the HUD table;
- the products;
- server size;
- budgets;
- what you may do without asking;
- the first milestone.

Then ask "Build it?". Do not write game code before an explicit yes. Changes to the brief later are fine:
update the file and say what changed.

## Phase 3: Scaffold

```bash
python <skill-dir>/scripts/new_project.py <target-folder> <game-slug> --brief <path-to-brief>
cd <target-folder> && rokit install && bash tools/check_all.sh   # must print ALL CHECKS PASSED
```

The starter (see `references/architecture.md`) gives you:

- the server / client / shared layout;
- `Config/` for every number;
- `Net.luau`;
- a DataService with saving, retries and migration;
- an example server-authoritative purchase;
- Lune tests.

Copy `templates/AGENT_RULES.md` and `templates/REVIEW_NOTES.md` into `docs/` (the script does it). Then fill
the LOCKED section of `AGENT_RULES.md` as things get approved.

**Publish a private version early.** DataStores, Open Cloud, products and real leaderboard data all need a
published place (see `references/publishing.md`). Ask the owner to do File > Publish to Roblox As > new
experience > private, as soon as the slice runs.

## Phase 4: Vertical slice first (first session)

Build the **smallest playable core loop**: one round, start to finish, with the real controls from the
control script and grey-box art. Then:

1. Play it in Studio via the MCP (time-box it to about 2 minutes).
2. Screenshot it, and show the owner the screenshot plus what is placeholder.
3. Get their reaction on **feel and camera** before any art, UI polish or meta systems.

Never spend hours building features the owner hasn't seen run. A real project lost its first day this way:
"it looks terrible", "the skill tree is abhorrent".

## Phase 5: Milestones with the review loop

Work through milestones in order of risk, roughly:

1. core loop feel;
2. progression and economy;
3. UI;
4. art pass;
5. monetisation;
6. social;
7. tutorial;
8. audio;
9. polish;
10. store page.

For every piece of work:

1. **Plan**: if R9 says plan-first, send a short numbered plan, plus a cost estimate for anything paid.
2. **Snapshot**: save a git commit or local copy before the change.
3. **Change only what was asked**: no bonus "improvements" (an unrequested camera tweak cost a whole round).
4. **Test**:
   - run `bash tools/check_all.sh`, or only the relevant tests for small number tweaks;
   - run the balance and other probes if the change touched the economy or physics;
   - re-test the core controls if you edited anything near them.
5. **Verify sync**: confirm the script source in Studio matches disk before saying "done". "I don't know what
   you changed but it did nothing" is the worst sentence in this whole process.
6. **Show it**: send a screenshot from Play, and say what was **not** checked.
7. **Log it**: update `docs/REVIEW_NOTES.md` (newest round on top, checkboxes). Add any new placeholder to
   `docs/PLACEHOLDERS.md`.

When the owner sends a review with several items:

- repeat the items back as a numbered checklist;
- fix them one by one;
- tick each one off in your reply, saying what changed and where.

## Phase 6: Publish

Follow `references/publishing.md`. Remember:

- Only the owner can press Publish.
- Max players, the maturity questionnaire, icon, thumbnails and Creator Hub leaderboards are web settings. Use
  the access the owner chose in R10:
  - their signed-in Chrome, or
  - the built-in browser after they sign in, or
  - Open Cloud scopes.
  If none was granted, give exact click paths.
- Run the go-live checklist and report each line.

---

## Working rules (apply in every phase)

1. **Ask, don't guess, on anything visual or control-related.** Restate any ambiguous request in one line and
   confirm it before building. Restate control changes as numbered steps.
2. **LOCKED list**: never change approved mechanics or assets (in `docs/AGENT_RULES.md`) unless the owner asks
   for that specific change.
3. **Placeholders are always labelled**, in the reply and in `docs/PLACEHOLDERS.md`. Don't show part-built or
   script-built hero models as final.
4. **Short reports**: a checklist of what changed, a screenshot, what to test, what you did not check, and
   manual steps for the owner. Use tables "level by level" instead of paragraphs.
5. **Budgets**:
   - quote the cost before any paid generation, and stay inside the R0 budgets;
   - batch work;
   - don't idle while holding Studio;
   - time-box play-tests.
6. **Honesty**: if you can't do something (publish, Robux, passwords, real touch input, seeing Roblox's top
   bar), say so at once and give the exact manual steps.
7. **Permissions**: do the actions the owner allowed in R9 without asking; ask before everything else that is
   outward-facing. Never spend Robux, never type passwords, never create accounts, never take over the mouse
   (in-engine Studio input via the MCP is fine).
8. **Tutorial**: whenever a mechanic it teaches changes, update the tutorial in the same change.
9. **No test values left behind**: debug multipliers and sandbox data live in a Studio-only dev panel, never in
   shipped Config.
10. **Remove temporary objects and scripts** you inserted into Studio for testing as soon as you are done.

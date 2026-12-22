# Lessons learned: the mistake file

These come from a real project: 224 owner messages over 12 days, about 115 of them corrections, 17 review rounds
and 65 logged mistakes. Each entry gives what happened, then the rule. When something goes wrong, find it here
first.

## Process

| What happened | Rule |
|---|---|
| An overnight multi-agent build of several milestones was never run in Studio. First look: "it looks terrible". | A vertical slice in Studio with screenshots in the first session; small reviewed steps after that. |
| Approval stops in the spec were skipped, so many identity decisions were baked in (vehicle ladder, chart-style tree, auto tricks) and all later reverted. | Run the intake interview. Get the "yes" on the brief. Stop at milestones. |
| "I don't know what you changed but it did nothing" / "I don't even see your new edits". | Verify that Studio's source matches disk before saying done; or tell them exactly what to reconnect. |
| "You had it right the first time… put it back how it was." A launch change broke flipping. | LOCKED list, snapshot before each change, regression-test the core controls. |
| A camera "improvement" nobody asked for. | Change only what was asked. |
| A 4% distance test value was left in Config when the owner played. | Debug values only in a Studio-only dev panel. |
| "Owner purchase prompt" was built as a custom test prompt; "admin event" was misread; "the extra VIP prompt is not what I meant". | Restate ambiguous requests in one line and confirm. |
| "I am not having a fun time reading all this", "tell me exactly what you are going to do". | Short checklists and level-by-level tables; plan first when R9 says so. |
| "Did nothing for 12 minutes", "20+ minutes to test every time". | Time-box play-tests to about 2 min; never idle holding Studio; batch work. |
| Half a usage window burned in one pass; generator credits gone on rejected renders. | Ask the budgets in R0; quote costs; cheap sample before a batch. |
| Docs went stale after a pivot (said assets weren't imported when they were). | One living REVIEW_NOTES and one PLACEHOLDERS file. |
| The game was renamed mid-way; docs inconsistent. | Lock the final title early: it drives the logo, icon and copy. |
| The description said "12 countries" when there were 13. | Generate store copy from Config facts. |
| Stray renders landed outside the project folder. | Confine every output path to the project. |
| Bare `python` didn't resolve on the owner's PC. | Pin full tool paths in AGENT_RULES once found. |

## Controls and feel

| What happened | Rule |
|---|---|
| Launch rebuilt 3 times (power bar → timing tap → drag-then-time). | Frame-by-frame control script plus a reference clip, read back and approved. |
| Tricks played themselves ("too easy… it does it by itself"). | Ask skill vs assisted (R2). |
| A timing slider showed before the pull-back; "only the bar moves, not the jetski". | The HUD table plus the control script say exactly what shows when. |
| Holding W after a missed landing looped forever; the run never ended. | Fuzz the state machine with held inputs; a test per edge case. |
| Backflips capped at 6 turns per jump. | No hidden caps on player skill; test long holds. |
| Floating on water and ramps, clipping, a cut at the start line, a jump at the start. | Per-hull water height, full collision, continuous camera, the same scenery seed at the harbour and in the run. |
| Removing the launch ramp silently killed the space layer. | Feature probes re-run after physics changes. |
| Ramp heights snapped because the sim treated a ramp as a point. | Give the sim the real shape; visuals derive from the sim. |
| Hard height cap "just kind of stops". | Soft knees. |

## Art and audio

| What happened | Rule |
|---|---|
| 55 script-built Blender models: "awful", "AI slop". | Hero assets from real meshes or image-to-3D; scripts for props only. |
| "Too cartoonish" → "way too realistic" → "in between". | Style point plus postcards before 3D. |
| "What happened to the snowy theme?" | A theme rule in every asset prompt; check against approved assets. |
| Part-built landmarks shipped ("still made of parts"). | Nothing beats an ugly stand-in for hero scenery; list placeholders. |
| Fins, wings and boosters floated or clipped on different hulls; hands off the handlebars. | Raycast fitting, per-model offsets in Config, render every hull × part. |
| Huts drawn 1.2 studs tall; a mustard-yellow Colosseum. | Verify size and colour in place via the DEV panel. |
| A loose plate floated off a jetski mesh. | Check imports for loose islands. |
| The importer dropped wing colours. | Colour by name suffix. |
| "No asset content representation" / "Asset type does not match". | Recheck after processing; track broken ids. |
| Import confusion: "exports or previews?", duplicates. | One folder per batch with a numbered checklist. |
| Sounds played late. | Preload and clone. |
| "Get rid of all of your sound effects and just use mine." | Ask about the owner's library and meme sounds first. |
| Volumes off several times. | Volumes in Config; the owner listens. |

## UI and tutorial

| What happened | Rule |
|---|---|
| Meter "in the way of the penguin"; panels covering END RUN and the boards. | HUD in corners; hide overlays by phase. |
| "The no thanks button is so damn small." | Big buttons, click anywhere to close. |
| A box 58 px too high. | GuiInset: full-screen GUIs measure from under the top bar. |
| Tiles overlapped. | One UIScale per element. |
| A line on the rebirth screen. | Dim overlays cover the full screen. |
| Tutorial redone 5 times. | Dark spotlight, 1-3 words, event-triggered; update it with every mechanic change. |
| The first jump was too short to teach flips. | Check tutorial steps against the physics. |
| Console: stick focus, B double-fire; phone: panels off-screen after rotation. | Test with a gamepad and a phone; list what wasn't tested. |

## Economy, store, social, publishing

| What happened | Rule |
|---|---|
| Rebirth 30 needed 9.4T coins; "only get to Italy"; "really grindy". | Pacing targets in the brief; bot probes for the whole curve. |
| A vehicle tier worse than the previous one. | A monotonic tiers test. |
| Jetskis "don't make an impact". | Measure the distance delta per unlock. |
| Ramp upgrades stopped mattering. | Migrate owned nodes to a useful stat. |
| "Keeps saying you already own this." | The creator owns every pass in Studio; skip that grant; DEV panel resets. |
| The garage froze: a remote with no server handler. | A test that every remote has a handler; client timeouts. |
| A Studio admin event reached live servers. | Guard MessagingService with IsStudio. |
| Product ids stayed 0 until late. | Publish privately early; grant Open Cloud scopes. |
| The maturity rating came out 13+. | Answer carefully; no paid random items. |
| "I meant the leaderboard in Creator Hub… I thought you had access." | Ask about Creator Hub access in R10; explain the two kinds of leaderboard. |
| "I don't know how to make it go onto the live game?" | Explain publishing and server restarts on day one. |
| Studio signed out (saves failed), minimised (no screenshots), local file (no DataStores). | Session checklist. |

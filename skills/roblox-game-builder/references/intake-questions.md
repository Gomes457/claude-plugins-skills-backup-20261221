# Intake interview: the question bank

Every question here exists because skipping it cost a real project hours of rework, wasted credits, or an angry
owner. The "Prevents" line says what went wrong when it was not asked.

## How to run the interview

- Ask with the **AskUserQuestion** tool: **at most 4 questions per call**, 2-4 options each. The tool adds an
  "Other" box automatically, so never add an "Other" option yourself.
- Put the option you would recommend **first**, with "(Recommended)" at the end of its label.
- Go **round by round** (R0 -> R10). After each round, write the answers into `docs/GAME_BRIEF.md` straight away
  so nothing is lost if the session ends.
- Some answers need words, not buttons: control specs, reference links, product lists. For those, ask in plain
  chat after the button round, one short message with a numbered list of exactly what you need.
- Skip a question only when an earlier answer already settles it. If the owner says "you decide", record your
  choice and the reason in the brief, then show it in the summary at the end.
- A **beginner** (R0 Q1) gets plain-English options with no jargon. Explain any term the first time you use it:
  CCU = players online at once, DataStore = Roblox's save system, Rojo = the tool that syncs code files into
  Studio.
- At the end, show a **one-screen summary** of the brief and get an explicit "yes, build it" before writing code.

---

## R0. You, your setup, your budget

**Q0.1 How much have you built on Roblox before?** *(header: Experience)*
- Never opened Studio
- Made small things in Studio
- Published a game before
- I code Luau myself

Prevents: jargon the owner can't follow ("what is CCU"), and steps they don't know how to do (deleting
duplicate imports, finding a setting in Properties).

**Q0.2 How should code get into Roblox Studio?** *(header: Sync)*
- Studio MCP: the AI edits Studio directly (Recommended)
- Rojo live sync from files
- Both: files + Rojo, MCP for testing
- Not sure, set it up for me

Prevents: "I don't know what you changed but it did nothing", where Studio was running stale code because Rojo
had disconnected. Whichever you pick, the agent must check that Studio matches the files before saying "done".

**Q0.3 What AI plan / usage budget are you on?** *(header: AI budget)*
- Max-tier plan, long sessions are fine
- Mid plan: be careful with long runs
- Low: keep every pass small
- Pay-as-you-go: tell me costs

Prevents: "you already used about 50% of your 5 hour usage in that last pass alone".

**Q0.4 Budget for paid generators (AI 3D models, images, video)?** *(header: Gen budget)*
- $0: free tools and Blender only
- Small: ask me before every paid job (Recommended)
- Medium: up to a set monthly amount
- Whatever it takes for quality

Prevents: surprise generator bills ("I'm already bleeding"), and expensive renders the owner then rejected.

---

## R1. The game in one breath

**Q1.1 What kind of game is it?** *(header: Genre)*
- Launch / distance progression (launch, fly, upgrade, repeat)
- Obby / parkour
- Tycoon / simulator
- Something else (describe it)

**Q1.2 Is there a reference game you want to be like?** *(header: Reference)*
- Yes: very close to it (same feel, our own art)
- Yes: loosely inspired
- No reference

Then ask in chat: **game names or links, plus 3-5 screenshots or a short screen recording.** For each one, ask
what to copy, what to change, and what to avoid. Record clips yourself if the agent can't play the game.

Prevents: "remember the references that looked way better, why doesn't ours". Also prevents half the pivots:
hexagon skill tree "exactly like the references", camera behind the character "like the reference".

**Q1.3 How long is one round (one run, one obby stage)?** *(header: Session)*
- Under 30 seconds
- 30-90 seconds (Recommended for launch games)
- 2-5 minutes
- Open-ended

**Q1.4 What is the hook in a single sentence?** (in chat) For example: "Pull back a jetski, time the launch,
fly off a ramp, do flips, see how far you get, upgrade, go farther."

---

## R2. Controls and game feel (most costly to get wrong)

**Q2.1 Should the main action take skill, or be automatic?** *(header: Skill)*
- Skill: timing / aim matters (Recommended)
- Assisted: easy, mostly automatic
- Both: skill, with a paid auto option

Prevents: tricks that "do it by itself" when the owner wanted "a skill thing", and the launch rebuilt three times.

**Q2.2 Which platforms must play well?** *(header: Platforms, multiSelect)*
- PC (mouse + keyboard)
- Phone / tablet (touch)
- Xbox / gamepad
- All of them (Recommended: most Roblox players are on mobile)

**Q2.3 Camera?** *(header: Camera)*
- Chase cam behind the player, fixed (Recommended)
- Side view
- Free camera the player controls
- Changes per phase (describe)

Prevents: "camera should be behind the character not in front" and "the camera angle needs to be the same the
whole time".

**Then in chat, the control script. This is the most important answer of the whole interview.** For each input,
ask for it **frame by frame**:

> 1. What does the player press/drag/hold? (mouse, touch, key, gamepad: each one)
> 2. What appears on screen at that moment, and what must NOT appear yet?
> 3. What makes it a success, what makes it a fail, and what happens in each case?
> 4. Can it be done again or cancelled? When is it allowed (always, only in the air, only at the start)?
> 5. Do actions stack or combo? With what multiplier?

Read it back as a numbered list and get a "yes" **before** coding it. Real example of a script that should have
been written on day one: "Click and drag LEFT to pull back. The bar is hidden until you are fully pulled back,
then it pops up. Only the marker slides back and forth, not the vehicle. Let go in the green = perfect launch,
further out = weaker. Let go early = cancel. Flips (W/S) any time you are in the air; they stack with a
multiplier; a missed landing ends the run."

**Q2.4 Physical feel?** (in chat, short list) Should the vehicle sit IN the water/ground or on top? Should
everything have full-body collision ("nothing goes through the jetski")? Any cuts/teleports allowed between
phases ("needs to be a smooth transition")? What happens at the height limit / world edge (soft ease, fade)?

---

## R3. Look and art direction

**Q3.1 Where on the style scale?** *(header: Style)*
- Cartoon / toy-like
- Stylised: between cartoon and realistic (Recommended)
- Realistic
- Show me samples first

Prevents: "too cartoonish", then "way too realistic", then "so in between". **Always show 2-3 sample images
(concept "postcards") before building anything.**

**Q3.2 Is there one theme EVERY asset must follow?** *(header: Theme rule)* For example "everything frozen and
snowy", "everything neon". Get the rule in words and repeat it in every asset brief.

Prevents: "What happened to the Christmas snowy theme? All of these models aren't snowy anymore."

**Q3.3 Where may 3D assets come from?** *(header: Asset sources, multiSelect)*
- Roblox Creator Store / Toolbox
- Sketchfab / other free-licence stores
- AI 3D generators (paid)
- Blender, built by the AI from scripts

Be honest with the owner here: models the AI builds from scripts or Roblox parts look primitive, and owners
called them "AI slop". The models owners loved came from good meshes (store or AI-generated) with a consistent
recolour. Default plan: source or generate hero assets, and script only the simple props.

**Q3.4 Placeholder policy?** *(header: Placeholders)*
- Placeholders OK, but list them all (Recommended)
- Final quality only, even if slower

Every placeholder goes in `docs/PLACEHOLDERS.md` and is called a placeholder when shown. The owner asked: "if
it's a placeholder, let me know."

**Q3.5 Content rules?** (in chat) What must never appear (animals, obscure landmarks, random rocks, blood)? What
must be instantly recognisable?

---

## R4. World, progression, economy

**Q4.1 How does the world change as you go further / level up?** *(header: Zones)*
- Zones / biomes unlocked by distance or level
- One map, gets harder
- Separate worlds / places

Then in chat: list the zones in order, with one look and 2-3 signature landmarks or props each.

**Q4.2 One vehicle/character, or a ladder of them?** *(header: Vehicles)*
- One, upgraded with parts (Recommended for v1)
- A ladder (tube -> jetski -> boat -> plane...)
- One, plus cosmetic skins

Prevents: the whole vehicle-progression ladder being built and then cut ("keep it to just the jetski").

**Q4.3 Rebirth / prestige?** *(header: Rebirth)*
- Yes: reset for a permanent multiplier + new unlocks
- Yes, cosmetic rewards only
- No rebirth

Then ask what each rebirth gives, **level by level**, in a short table (owners hate walls of text).

**Q4.4 How long until a dedicated player sees the last content?** *(header: Pace)*
- A few hours
- A few days (Recommended)
- Weeks
- Never fully: endless

Also ask: "Should a fully upgraded, max-rebirth player nearly reach the end?" and "Should different
vehicles / upgrades visibly change the result?" Run the balance simulation against these targets after every
economy change.

Prevents: "really grindy", "with full attachments you only get to Italy", "jetskis don't go to space anymore",
"top speed at the first rebirth".

---

## R5. Screens and UI

**Q5.1 UI look?** *(header: UI style)*
- Match Roblox's own top-bar buttons (Recommended)
- Match the reference game's UI
- Custom style (send references)

**Q5.2 HUD rule?** *(header: HUD)*
- Corners only, never cover the character (Recommended)
- Whatever looks best

Then in chat, for **every** HUD element and panel: when it appears, when it hides, and which corner it sits in.
Write it as a table in the brief (Element | Shows when | Hides when | Where).

Prevents: "the slider should not be there until I start pulling back", "in the way of the penguin", "should only
be on the pre-launch screen".

**Q5.3 Popups?** *(header: Popups)*
- Big buttons, click anywhere to close, no timers (Recommended)
- Standard Roblox style

Prevents: "the no thanks button is so damn small", "click anywhere to get out of it".

---

## R6. Money (Robux)

**Q6.1 How pushy should monetisation be?** *(header: Monetisation)*
- Gentle: offers in a shop, no popups
- Balanced: shop + offers at natural moments (Recommended)
- Aggressive: paid continue, paid skip, frequent offers

**Then in chat, the product list.** A table with: product | type (game pass = once, developer product = repeatable)
| price R$ | exactly what it does | where its button lives | the exact button label. Show it back and get a yes.

Prevents: "you didn't add the continue for 50% speed", "get rid of the R$5 on the end run", "the extra VIP prompt
is not what I meant".

**Q6.2 Testing purchases?** *(header: Dev panel)*
- Yes: a dev panel to grant and reset every purchase (Recommended)
- No

Prevents: "keeps saying you already own this", and prompts that never appeared but nobody could test.

---

## R7. Multiplayer and social

**Q7.1 Players per server?** *(header: Server size)*
- 6-8
- 10-12 (Recommended for side-by-side launch games)
- 20-30
- 50+

Set this in **Creator Hub > Creations > the game > Places > (place) > Access > Maximum Visitor Count** at
publish time. It cannot be set from code.

**Q7.2 Can you see other players during a run?** *(header: Others)*
- Yes, as faded ghosts on the same lane (Recommended)
- Yes, solid, in separate lanes
- No, solo runs

Prevents: "all of the players launch from the same spot… ghost form… everyone on one lane".

**Q7.3 Leaderboards?** *(header: Boards, multiSelect)*
- In-game all-time boards (best score, coins, time played, Robux spent)
- Roblox Creator Hub leaderboard too
- Friends-only board
- None

Explain the two kinds clearly. The in-game boards are saved by the game in OrderedDataStores and are shared by
every server, forever. The Creator Hub leaderboard (Configurations > Leaderboard) only reads one of those stores
and lets Roblox show it; just one can be active at a time. They are not the same thing.

---

## R8. Tutorial and sound

**Q8.1 Tutorial?** *(header: Tutorial)*
- Yes: dims the screen, spotlights one action, few words, triggered by real game events (Recommended)
- Simple text tips
- None

The tutorial must change whenever a mechanic it teaches changes. Put "update tutorial" on the checklist of
every control change.

**Q8.2 Sounds?** *(header: Audio)*
- I'll provide my own sounds (Recommended if you have them)
- You source free / licence-safe sounds
- Mix: mine first, fill the gaps

Then ask: meme sounds OK? Music per state (menu / run / event)? Which events escalate (combo sounds)? Note the
upload limit: Roblox caps audio uploads per account per month (100 for many accounts), so batch them.

Prevents: "get rid of all of your sound effects and just use mine".

---

## R9. How we work together

**Q9.1 Before big changes?** *(header: Process)*
- Show me a short plan / sample first, then build (Recommended)
- Just build, I'll review

**Q9.2 Report style?** *(header: Reports)*
- Short checklist: what changed, what to test (Recommended)
- Detailed explanations

**Q9.3 What may the AI do without asking?** *(header: Permissions, multiSelect)*
- Stop / restart Studio play-tests (Recommended)
- Save the place file
- Spend generator credits under a set amount
- Commit to git

**Q9.4 Time limit for testing each change?** *(header: Test time)*
- About 2 minutes (Recommended)
- Up to 10 minutes
- As long as needed

Prevents: "make sure you aren't spending 20+ minutes to test every time", "did nothing for 12 minutes".

**Always (no question needed):**
- keep `docs/REVIEW_NOTES.md` with every review item, ticked off when done;
- keep a **LOCKED** list of approved mechanics and assets that must not change unless the owner asks
  ("you had it right the first time");
- when a message has several items, echo them back as a checklist and tick each one off in the reply.

---

## R10. Publishing

**Q10.1 Launch plan?** *(header: Launch)*
- Private first, friends test, then public (Recommended)
- Public straight away

**Q10.2 Creator Hub access for the AI?** *(header: Creator Hub)*
- Use my signed-in Chrome (Claude in Chrome)
- I'll sign in to the built-in browser
- Grant Open Cloud scopes (universe.place:write etc.)
- I'll do Creator Hub steps myself

Prevents: "I meant make the leaderboard outside of the game, it is a setting in Creator Hub, I thought you had
access". Ask this on day one, not at the end.

**Q10.3 Store page assets?** *(header: Store page)*
- Make icon, thumbnails, title, description for me (Recommended)
- I have my own

Remind them: thumbnails must show the real game (penguin facing the right way, the real jetski). Also prepare the
maturity questionnaire answers, the genre, and the subgenre.

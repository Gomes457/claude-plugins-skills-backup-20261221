# Architecture

The starter in `templates/starter/` implements everything here in a small, tested form. Extend it rather than
replacing it.

## Layout (Rojo `default.project.json`)

```
src/server/   -> ServerScriptService.Server       init.server.luau boots Services/*
src/client/   -> StarterPlayerScripts.Client      init.client.luau boots Controllers/* then UI/*
src/shared/   -> ReplicatedStorage.Shared         Config/, Sim/, Economy/, View/, Util/, Net, ProfileTemplate
tools/lune/   -> offline tests + probe scripts (not synced)
docs/         -> GAME_BRIEF, REVIEW_NOTES, AGENT_RULES, PLACEHOLDERS
```

A service or controller is a ModuleScript with optional `init()` (setup, no yielding) and `start()` (runs after
every module has init'ed).

Keep **imported assets** (meshes, sounds) in `ReplicatedStorage.Assets`, which is **not** under any Rojo
`$path`, so a sync never wipes them. They live only in the place file: save and back it up.

Don't set `Lighting.Technology = "Future"` in the project file: Rojo then tries to replace Lighting. Set
lighting by hand in Studio (Properties > "Lighting Style").

If the player is a vehicle and not an avatar, set `Players.CharacterAutoLoads = false` and script the camera.

## The five rules

1. **Every tunable number lives in `src/shared/Config/`**, with a comment saying what it does and what "bigger"
   means. Owner requests like "make flips a bit easier" then become a one-line change you can quote:
   `Physics.Tricks.LandingTolerance 0.07 -> 0.09`.
2. **The server decides, the client asks.** The client sends *what the player did* (released at time T, wants
   to buy X). The server computes the value (power, coins, price) and validates it: ownership, money, rate
   limits, sanity caps.
3. **Pure modules for logic.** Sim, Economy and View helpers never touch `game`, `workspace`, `Instance` or
   `task` when required. Then Lune tests them in seconds, and the server and client can run the same code.
4. **One `Net.luau`** names every remote. The server creates them; the client waits. Every RemoteFunction
   returns `ok, reason`. Add a test that every remote the client uses has a server handler. A real game froze
   because `SetSetting` had no server side and the client waited forever. Give client calls timeouts.
5. **One `DataService`** owns profiles:
   - `UpdateAsync` with retries and backoff;
   - autosave about every 60 s, save on leave and on `BindToClose`;
   - schema `version` plus `ProfileTemplate.migrate`;
   - kick (never wipe) when a load fails;
   - a loud MEMORY-mode warning when DataStores are off.

   For bigger games add a session lock: a record `{profile, lock = {jobId, time}}`, stolen after about 180 s.

## Deterministic run simulation (for skill / launch / racing games)

The anti-cheat that survived every redesign:

1. The client sends only `releaseTime` (`workspace:GetServerTimeNow()`). The server scores it with the same pure
   function (e.g. the timing-bar marker position is a function of server time) and accepts releases up to about
   0.5 s old.
2. The server picks a `runId` and a seed, computes the player's stats from the profile, and replies.
3. The client runs the **same** fixed-step sim (60 Hz, own seeded PRNG, never `math.random`) for visuals, and
   logs inputs as `{tick, code}`.
4. On finish, the server **replays** the log with the stored seed and stats. It caps sim time to the real
   elapsed time, clamps values to Config maxima, rejects unknown, duplicate or expired runs, and pays from its
   own result.

Keep visuals derived from the sim. Don't fake shapes on the client that the sim doesn't know about: a ramp
treated as a point by the sim made the jump visibly snap.

## Tests and probes

- `bash tools/check_all.sh`: rojo build, selene, stylua --check, lune tests. Add luau-lsp type checking when the
  project grows.
- Unit tests go in `tools/lune/tests/test_*.luau`. Write one for every formula and every owner rule, e.g.:
  - "every vehicle tier is >= the previous";
  - "flips work in every hop";
  - "a held flip still ends the run";
  - "every remote has a handler".
- Probes are Lune scripts that play the game with a bot and print tables:
  - `balance_sim`: coins and distance over 30 minutes;
  - `rebirth_probe`: every prestige cycle;
  - a feature probe (e.g. peak height, seconds in space).

  Re-run them after any physics or economy change. A design change once silently removed a whole feature (the
  space layer) and only a probe would have caught it.
- For small number tweaks, run the relevant test, not the whole suite.

## Owner / dev tools (build early)

- A **Studio-only DEV panel**: grant and remove every purchase, set a rebirth, jump to a zone, preview every
  skin and model in place, replay the tutorial. Refuse its remotes outside Studio (`RunService:IsStudio()`).
- An **owner ADMIN panel** for live events, if the brief wants them. Guard cross-server broadcasts in Studio:
  a Studio test once reached live servers through MessagingService.

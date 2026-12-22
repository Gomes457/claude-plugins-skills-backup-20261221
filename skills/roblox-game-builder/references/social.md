# Leaderboards, multiplayer, events

## Two kinds of leaderboard: explain the difference to the owner

1. **In-game leaderboards (the real ones).**
   - The server writes each player's value to an **OrderedDataStore** (`LB_BestDistance_v1`,
     `LB_LifetimeCoins_v1`, `LB_TimePlayed_v1`, `LB_RobuxSpent_v1`, ...). Key = `tostring(userId)`, written only
     when the value goes up.
   - Every server reads the same stores, so the boards are **global and all-time**.
   - Refresh the top N about once a minute into `ReplicatedStorage.Leaderboards.<id>` (a JSON StringValue).
   - Show them as 3D boards at spawn (big enough to read) and in a Settings > Leaderboards page with tabs, the
     top 10, medals and "YOU: value (#rank)".
   - Never write sandboxed or test profiles.
   - Empty ("-") in Studio when opened from a local file.
2. **Creator Hub leaderboard (optional extra).**
   - Creator Hub > Creations > the game > Configurations > Leaderboard > Create.
   - Name, ordered data store = the **exact** store name, key template `{UserId}` (matching the key the game
     writes), scope `global`, unit.
   - **Only one can be active**; create the others switched off.
   - It **reads** the game's store so Roblox can display it, and stores nothing itself.
   - Needs Creator Hub access (R10): the owner's signed-in browser, or exact click steps.

## Multiplayer presentation (decide in the brief)

- **Shared start, ghosts**: everyone launches from one spot; other players are see-through ghosts offset a few
  studs to the side. This replaced 12 side-by-side lanes, which looked cluttered.
- **Server size**: set in Creator Hub > Places > (place) > Access > **Maximum Visitor Count**. It can't be set
  from code. Open Cloud needs `universe.place:write`.
- **Server races**: on a timer (e.g. every 300 s) show a slim JOIN bar, recall racers, count down 3-2-1-GO
  (releasing early waits for GO), and scale prizes to each player's last run. Allow 1 player in Studio for
  testing.
- **Friends**: +10% coins with a friend in the server. Community group bonus (needs a group, which costs Robux to
  create, so it's the owner's job; hide the button while the group id is 0).
- **VIP look**: tag **over the head** (not on the vehicle root), sized in studs, gold trail, crown on the boards.
  Remember VIPs in a small DataStore so offline VIPs still show crowns.

## Live events

- An owner-only ADMIN panel can start events (snow storm ×4, coin rain, rainbow sky, launch or gravity knobs).
- Broadcast with MessagingService to every server. **Guard with `RunService:IsStudio()`**: a Studio test once
  reached live servers.
- Effects follow the camera. Tune by watching: too weak, then a blizzard, then toned down.
- Event-only currency needs an off-season use (see economy.md).

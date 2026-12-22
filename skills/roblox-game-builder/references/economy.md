# Economy and balance

## Targets come from the brief

R4 gives you the targets. Write them in Config comments and in the probe output:

- the time to the first rebirth or prestige (e.g. about 15 min);
- the time to the last content (e.g. about 18 h);
- what a fully upgraded, max-rebirth player reaches (e.g. "nearly the last zone");
- whether vehicles and upgrades must visibly change the result (they should).

## Balance by simulation, never by formula alone

Build a bot in Lune that plays the real sim with a simple strategy: launch well, buy the cheapest useful
upgrade, rebirth when able. Then probe:

| Probe | Prints |
|---|---|
| `balance_sim` | coins, distance and upgrades over the first 30 min |
| `rebirth_probe` | minutes to each rebirth, the distance reached, the requirement met by coins or by distance |
| `<feature>_probe` | e.g. peak height and seconds in space per rebirth |
| `vehicle_probe` | distance gained per vehicle or unlock vs the starter |

Run them after **every** economy or physics change, and show the owner a table, not adjectives.

Real failures these caught or would have caught:

- Rebirth 30 needed 9.4 **trillion** coins and a 53 km run. Rebalanced to 21.7B and 27 km, about 18 h.
- After removing a launch ramp, maxed players got **0 s** in space: a whole feature silently died.
- The world was 130 km long, so players "only get to Italy". It was pulled in to 55 km (13 zones).
- Vehicle tiers at +1% launch felt like nothing. At +3% per tier, plus perks, distance went up 38% / 76% / 155% /
  202% across tiers.
- Timing launches lowered average power, which broke the pacing (it had assumed full power).

## Design rules

- **Rebirth/prestige:** reset coins and upgrades, keep a permanent multiplier (×1.5, 2, 2.5 … ×12 by r12, then
  +2 each) plus a new look or unlock. Require coins **and** a distance or skill goal for the current cycle.
- **Monotonic tiers:** add a test that every tier is ≥ the previous on every stat.
- **Spread caps:** if 2 of 5 nodes already hit a cap, the rest are useless. Every node should help.
- **No buyable hard caps** ("an unlockable speed cap cheapens the game"). Use soft curves.
- **Removing a stat:** migrate owned nodes into something useful. Never silently delete purchases.
- **Event currencies off-season:** decide what they do when no event runs (e.g. daily snowflake days pay coins).
- **Rare boosts are rare:** a ring at +22 m/s and common made everything trivial; +4 m/s and rarer fixed it.
- **Upgrade trees:** reveal through darkness as you unlock; gate late branches behind rebirths; a node is buyable
  when a neighbour is owned. Tell the owner **exactly what every upgrade does**, in a table.

## Daily rewards

A 7-day streak (UTC) with one big day early (day 2: 6× the last run's coins plus 2× coins for 15 min) and a
cosmetic on day 7.

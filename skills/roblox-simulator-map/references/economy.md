# Reference economy ("throw something to your pet" type game)

These are only **values and formulas**, measured on a genre game that works well. There are no pet or item names: those are yours. The launched object is generic ("launch item"): it can be food, candy, toys, etc.

**The reference game has 19 zones:** 13 at launch and 6 added in updates. Start with **6 or 7** and keep adding with the tables below.

## 1. Power, distance and level

- Launch power (studs) = **18 + 5 × (level − 1)**. Each level adds +5 studs.
- **Accuracy meter:** 0 to 1, bouncing back and forth. Adds **0 to +20 studs**: PERFECT ≥ 0.92, GREAT ≥ 0.72, GOOD ≥ 0.45 and BAD below.
- **First launch ever:** always reaches 55 studs, so it lands in zone 1 and hooks the player.
- **Cooldown between launches:** 1.5 s.
- **Item distance** = power + meter bonus. Measured from the start line, landing with a sideways spread of ±12.
- **Flight time** = 1.6 × (distance / 55)^0.585, max 6 s. Max height = distance × 0.25, clamped between 12 and 60.
- **Level needed to reach distance D:** `ceil((D − 18) / 5) + 1`.

**XP to go from level L to L+1:**

`XP(L) = round( 32.5 × 4^(p(L) − p(1)) × pace(p(L)) )`

- `p(L)` is the zone progress reached by that level's power. For example, 2.5 = halfway through zone 3. `p(1) ≈ 0.08`.
- `pace(p)` interpolates on a log scale the per-zone table: `0.15, 0.08, 0.3, 0.36, 0.42, 0.5, 0.62, 0.75, 0.9, 1, 1, 1, 1, 1, 1.6, 38.4, 54, 2000, 90000, 2700000`.
- Result: each zone asks **~×4–5 more XP per level** than the previous one.

## 2. Per-zone table

**Track width:** 80. Each zone = a 10 step + 3 sub-zones of L/3, and the sub-zones are 24-long segments.

| Zone | Start (studs) | Length | End | Level to enter (with PERFECT) | Level at the end | XP/level on entry | Total XP accumulated on entry |
|---|---|---|---|---|---|---|---|
| 1 | 5 | 168 | 173 | 1 | 32 | 5 | 0 |
| 2 | 173 | 168 | 341 | 33 (29) | 66 | 10 | 216 |
| 3 | 341 | 168 | 509 | 66 (62) | 100 | 143 | 1 822 |
| 4 | 509 | 168 | 677 | 100 (96) | 133 | 698 | 13 447 |
| 5 | 677 | 168 | 845 | 133 (129) | 167 | 3 168 | 66 100 |
| 6 | 845 | 192 | 1 037 | 167 (163) | 205 | 15 326 | 322 742 |
| 7 | 1 037 | 216 | 1 253 | 205 (201) | 248 | 74 682 | 1.72e6 |
| 8 | 1 253 | 240 | 1 493 | 249 (245) | 296 | 3.71e5 | 9.72e6 |
| 9 | 1 493 | 264 | 1 757 | 297 (293) | 349 | 1.77e6 | 5.21e7 |
| 10 | 1 757 | 288 | 2 045 | 349 (345) | 407 | 7.69e6 | 2.59e8 |
| 11 | 2 045 | 336 | 2 381 | 407 (403) | 474 | 3.10e7 | 1.22e9 |
| 12 | 2 381 | 384 | 2 765 | 474 (470) | 551 | 1.23e8 | 5.65e9 |
| 13 | 2 765 | 480 | 3 245 | 551 (547) | 647 | 4.94e8 | 2.61e10 |
| 14 (update) | 3 245 | 840 | 4 085 | 647 | 815 | 1.97e9 | 1.28e11 |
| 15 (update) | 4 085 | 1 080 | 5 165 | 815 | 1 031 | 1.27e10 | 1.09e12 |
| 16 (update) | 5 165 | 1 080 | 6 245 | 1 031 | 1 247 | 1.21e12 | 5.76e13 |
| 17 (update) | 6 245 | 1 728 | 7 973 | 1 247 | 1 592 | 6.83e12 | 7.54e14 |
| 18 (update) | 7 973 | 1 728 | 9 701 | 1 593 | 1 938 | 1.02e15 | 7.01e16 |
| 19 (update) | 9 701 | 1 728 | 11 429 | 1 938 | 2 284 | 1.82e17 | 1.2e19 |

**Length rule:** zones 1–5 are 168. From 6 on, +24 per zone (192, 216, 240, 264, 288), then +48 (336, 384) and +96 (480). Update zones are much longer (840, 1 080, 1 728).

## 3. Pets: how much each one earns ($ per second)

There are 8 pets per zone (12 in zones 17–19), ordered by rank. The income of rank r in zone n is:

**`income(n, r) = base(n) × [1, 2, 3, 5, 8, 12, 18, 25][r]`**, with **`base(n) ≈ 40^(n−1)`**

| Zone | Rank 1 → 8 ($/s) | Rarities per rank (1→8) |
|---|---|---|
| 1 | 1, 2, 3, 5, 8, 12, 18, 25 | C C C U U U R E |
| 2 | 40, 80, 120, 200, 320, 480, 720, 1 000 | C C U U U R R E |
| 3 | 1 500, 3 000, 4 500, 7 500, 12 000, 18 000, 27 000, 38 000 | C U U U R R E E |
| 4 | 60k, 120k, 180k, 300k, 480k, 720k, 1.1M, 1.5M | U U U R R E E L |
| 5 | 2.5M, 5M, 7.5M, 12M, 20M, 30M, 45M, 62M | U U R R E E L L |
| 6 | 100M, 200M, 300M, 500M, 800M, 1.2B, 1.8B, 2.5B | U R R E E L L M |
| 7 | 4B, 8B, 12B, 20B, 32B, 48B, 72B, 100B | R R E E L L M M |
| 8 | 150B, 300B, 450B, 750B, 1.2T, 1.8T, 2.7T, 3.8T | R E E L L M M S |
| 9 | 6T, 12T, 18T, 30T, 48T, 72T, 110T, 150T | E E L L M M S S |
| 10 | 2.5e14 … 6.2e15 | E L L M M S S D |
| 11 | 1e16 … 2.5e17 | L L M M S S D D |
| 12 | 4e17 … 1e19 | L M M S S D D Ce |
| 13 | 1.5e19 … 3.8e20 | M M S S D D Ce Ce |
| 14 | 2.5e23 … 3.2e25 (×2 per rank) | M S S D D Ce Ce Et |
| 15 | 2.5e28 … 3.2e30 | S S D D Ce Ce Et Et |
| 16 | 2e33 … 2.56e35 | S D D Ce Ce Et Et Co |
| 17 | 2e38 … 4.1e41 (12 pets, ×2) | D D Ce Ce Ce Et Et Et Co Co Su Su |
| 18 | 3.2e44 … 6.55e47 (12) | Ce Ce Et Et Et Et Co Co Su Su Su Su |
| 19 | 5.12e50 … 1.05e54 (12) | Et Et Co Co Co Co Su Su Su Su So So |

- **Rarity abbreviations:** C Common, U Uncommon, R Rare, E Epic, L Legendary, M Mythic, S Secret, D Divine, Ce Celestial, Et Eternal, Co Cosmic, Su Supreme, So Sovereign.
- **Jump between zones:** the best pet of zone n earns **×38–41** the best of zone n−1 (zones 1–13). A zone's first pet earns ~×1.5 the previous zone's best. In update zones the jump explodes (×650 to ×80 000) and inside the zone it's ×2 per rank.
- **Rarity doesn't multiply.** It is only a label and a color, and the top rarity goes up ~1 step per zone.
- **Rarities (13, with their color):** Common 190,190,200 · Uncommon 110,230,90 · Rare 80,160,255 · Epic 190,90,255 · Legendary 255,170,40 · Mythic 255,70,110 · Secret 60,60,70 · Divine 255,235,120 · Celestial 140,230,255 · Eternal 175,80,255 · Cosmic 70,110,255 · Supreme 120,255,50 · Sovereign 246,190,58.

## 4. Which pet you get (by distance and by launched item)

- **Sub-zones:** each zone has 3 (thirds of the length). Each one sets a **rank cap**: the 1st gives up to rank 4, the 2nd up to 6 and the 3rd up to 8.
- **Launch item:** its "bait" moves the center of a bell curve (sigma 0.85) over ranks 1–8. Centers per item of the zone: 2 / 5 / 7.7. Inside each sub-zone the center also slides +1.2 toward the far end.
- **Best pet of the new zones:** only appears in the last 90–97 % of the zone.
- **Anti-repeat:** the last 3 caught pets divide their chance by 200, 2.5 and 1.9.

## 5. Mutations, size and luck

**Income formula:** `income = base × mutation × size^1.8`.

**Mutations:**

| Mutation | Chance | Multiplier |
|---|---|---|
| Gold | 13 % | ×1.5 |
| Diamond | 4 % | ×3 |
| Emerald | 2 % | ×5 |
| Ruby | 1 % | ×10 |
| Rainbow | 0.5 % | ×20 |
| None | 79.5 % | ×1 |

**Size:**
- 20 % chance to grow one step (×1.5). The chance rises +5 % per step, up to 40 %, with at most 40 steps.
- Titles per step: BIG, LARGE, HUGE, COLOSSAL, GIGANTIC, TITANIC, MONSTROUS, COSMIC, INFINITE.

**Luck ×N:** roll N times and keep the best result.
- Server purchase: ×2 per purchase for 15 min, stacking up to ×16.
- "Super launch": 100 rolls.

**Luck announcements (by the combo's chance):** 5 %, 2 %, 1 %, 0.2 %, 0.02 % and 0.001 %. Below 0.5 % the whole server is told.

## 6. Launch items (personal shop): price per zone

There are 2–3 items per zone (3 in zone 1, 4 in zones 17–19). Each item improves the odds of the high ranks inside its zone.

| Zone | Item prices | Label rarity |
|---|---|---|
| 1 | 0 (starter), 30, 150 | C |
| 2 | 4 000, 20 000 | U |
| 3 | 200 000, 1M | U, R |
| 4 | 12M, 60M | R |
| 5 | 650M, 3.2B | E |
| 6 | 30B, 150B | E, L |
| 7 | 1.3T, 6.8T | L |
| 8 | 5.7e13, 1.5e15 | M |
| 9 | 5e16, 1.2e17 | M, S |
| 10 | 4e18, 1.8e19 | S |
| 11 | 1.2e20, 7e20 | D |
| 12 | 4e21, 2.7e22 | D, Ce |
| 13 | 1.8e23, 4.5e23, 1.4e24, 3.5e24 | Ce |
| 14 | 2.5e27, 2.8e28, 2.5e29 | Et |
| 15 | 7.5e32, 8.5e33, 7.5e34 | Et |
| 16 | 1.8e37, 2e38, 1.8e39 | Co |
| 17 | 1.2e42, 2e43, 4e44, 9e45 | Su |
| 18 | 3e48, 5.8e49, 9e50, 1.2e52 | Su |
| 19 | 5e54, 1.7e56, 3.5e57, 3.1e58 | So |

**Rule (zones 2–8):**
- The 1st item of zone n costs **~160–570 seconds** of income of zone n−1's best pet.
- The 2nd costs **×5** the 1st.

## 7. Training bars (personal shop)

One rep every 0.5 s gives the bar's `XP per rep`. Every 4–6 s a tappable bonus appears that gives +1 rep. **Each bar doubles the XP** and costs ~×5–8 the previous one; ~2 per zone.

| Zone | Bars (XP/rep : price) |
|---|---|
| 1 | 1 : 1 · 2 : 50 · 4 : 2 000 |
| 2 | 8 : 12 000 · 16 : 100 000 |
| 3 | 32 : 600 000 · 64 : 6M |
| 4 | 128 : 38M · 256 : 320M |
| 5 | 512 : 2B · 1 024 : 15B |
| 6 | 2 048 : 90B · 4 096 : 680B |
| 7 | 8 192 : 4.2T · 16 384 : 28T |
| 8 | 32 768 : 1.7e14 · 65 536 : 1.2e15 · 131 072 : 7e15 |
| 9 | 262 144 : 5e16 · 524 288 : 3e17 · 1.05e6 : 2e18 |
| 10 | 2.1e6 : 1.2e19 · 4.19e6 : 8e19 |
| 11 | 8.39e6 : 5e20 · 1.68e7 : 3e21 |
| 12 | 3.36e7 : 1.8e22 · 6.71e7 : 1.2e23 |
| 13 | 1.34e8 : 7e23 · 2.68e8 : 3e24 · 5.37e8 : 3e26 |
| 14 | 1.07e9 : 6e27 · 2.15e9 : 6e28 · 4.29e9 : 5e29 · 8.59e9 : 2.5e30 · 1.72e10 : 9e31 |
| 15 | 3.44e10 : 1.8e33 · 6.87e10 : 1.8e34 · 1.37e11 : 2.2e36 |
| 16 | 2.75e11 : 4.5e37 · 5.5e11 : 4.5e38 · 1.1e12 : 1.5e41 |
| 17 | 2.2e12 : 6e42 … 1.41e14 : 3.5e47 (6 bars) |
| 18 | 2.81e14 : 2.2e49 … 2.25e16 : 6e53 (6 bars) |
| 19 | 4.5e16 : 7.2e55 … 7.21e17 : 1.9e58 (5 bars) |

## 8. Plot, selling, offline and fence

- **Lobby:** 5 players and 5 plots. Only pets **placed** on the plot earn money, every second. Inventory pets don't.
- **Selling a pet** = income × **20** (20 s of production).
- **Offline:** 2 minutes of income per hour away, up to 48 h. There's a product to double it.
- **Fence:** starts with **10 slots**. Upgrades to 12 (40M), 14 (2e14), 16 (5e19, iron), 18 (1e23, gold) and 20 (5e24, diamond).
- **"OfBest" paid egg:** the pet earns a % of your best pet (×1.1 … ×12), so it's always useful.

## 9. Monetization (Robux prices, for orientation)

- **Passes:** 2× money 60, 2× XP 76.
- **Super launch:** 1 = 9; packs of 3, 5, 10, 35 and 100 = 27, 39, 89, 299 and 499.
- **Server luck:** 25, 50, 100 and 200 (×2 for 15 min, up to ×16).
- **Money:** 2.5, 15, 30 and 90 minutes of income = 4, 39, 79 and 199.
- **Power:** +5, +30, +150 and +500 studs = 2, 9, 39 and 99.
- **Training:** 5, 15 and 30 minutes of XP = 39, 99 and 179.
- **Paid egg:** 1, 3 and 10 = 79, 199 and 649.
- **Double offline:** 49.
- **Single pets:** from 40 to 12 000.

## 10. How to compute a new zone (zone n, n ≥ 8)

1. **Length:** zone n−1's + 24 up to zone 10; after that, +48 per zone.
2. **Start:** the end of zone n−1. **Level to enter:** `ceil((start − 18) / 5) + 1`.
3. **Pets:** `base = 40^(n−1)` (rounded to 1 or 2 significant figures) × [1, 2, 3, 5, 8, 12, 18, 25].
4. **Rarities:** shift zone n−1's pattern one step up.
5. **Items:** 1st = ~400 s of income of n−1's best pet; 2nd = ×5.
6. **Bars:** the next 2 of the series (XP ×2 each; price ~×6, ~×7).
7. **XP per level:** roughly ×4–5 the previous zone.

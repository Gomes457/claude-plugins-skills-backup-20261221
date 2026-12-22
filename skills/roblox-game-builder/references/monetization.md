# Monetisation (Robux)

## Start from the product table in the brief

| Product | Type | R$ | Exactly what it does | Button lives | Button label |
|---|---|---|---|---|---|

- **Game pass**: bought once, owned forever (2× coins, VIP, auto-launch).
- **Developer product**: repeatable (coin packs, refills, continue, skip).
- **Gifts** (buy a pass for a friend) must be developer products: passes can't be bought for someone else.

Get an explicit yes on the table. Labels and placement are part of the spec. Real fixes owners had to ask for:
"get rid of the R$5 on the end run", "remove the icons on End Run and Keep Going", "the extra VIP prompt is not
what I meant", "you didn't add the continue for 50% speed".

## A price ladder that shipped (28 items)

| Tier | Examples |
|---|---|
| Impulse 5-25 R$ | End Run (bank now) 5, Nitro refill 14, Keep Going (continue at 50% speed) 25, Coin pouch 25 |
| Mid 49-149 R$ | Snowflake pack 49, Rocket starter 59, Coin chest 79, Skip rebirth 99, Refill crate 99, Auto Launch 140, Super Nitro 149, Starter bundle 149 |
| High 179-299 R$ | Lucky haul 179 (fixed amount), Coin vault 199, Mega crate 199, 2× Coins 199, VIP 299, Themed pack 299 |
| Whale 399-549 R$ | Money bundle 399, Night Rider bundle 449, Everything bundle 549 |

Every item gets its own 512×512 icon.

## Rules

- **Paid items give fixed amounts, never random ones.** This keeps the maturity questionnaire clean (paid random
  items raise the rating) and avoids loot-box rules.
- **Upsell pacing** (match R6):
  - one shop button;
  - an offer on the results screen at most every 3-5 runs;
  - nothing in the first 10 minutes;
  - an invite at most once per session;
  - Roblox's "favourite" prompt at most once, after a new best from run 3 on, never rewarded.
- **ProcessReceipt is idempotent**: record the receipt id in the profile and save **before** granting; return
  `PurchaseGranted` only after the save.
- **Re-check pass ownership on join** (`UserOwnsGamePassAsync`). Cache it in the profile, but the server re-checks.
- **IDs live in Config.** An id of 0 hides the button and never errors, so the game ships before products exist.
- **Count Robux spent** on the server if a leaderboard wants it.

## Creating products

Needs a **published** place. Two ways:

1. The owner grants Open Cloud scopes `game-pass:write` and `developer-product:write` (Assistant > MCP
   Permissions). Then create every item with `open_cloud_invoke`, paste the ids into Config, and verify each with
   MarketplaceService.
2. Or the owner creates them in Creator Hub > Monetization and pastes the ids to you.

Upload the icons with the items. Prices can be changed later in Creator Hub.

## Testing purchases

- Studio purchases on a published place are free test purchases.
- **Roblox treats the creator as owning every pass**, so "buy" just says "you already own this". In Studio, skip
  the creator's automatic pass grant and make BUY a free test grant.
- The DEV panel needs **grant / remove every purchase** and **reset my purchases**.
- Purchase prompts and Roblox's own windows don't appear in MCP screenshots. Ask the owner to click through each
  prompt once and confirm.
- Test the full flow per item: button → prompt → grant → UI updates → survives a rejoin.

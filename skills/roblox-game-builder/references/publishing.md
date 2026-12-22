# Publishing and the store page

## Publish early, privately

As soon as the vertical slice runs, the owner does **File > Publish to Roblox As > new experience** and keeps it
**private**. Without a published place there are no DataStores, no Open Cloud, no products and no real
leaderboards.

## Every update

1. The owner opens the place, then **File > Publish to Roblox** and picks the **existing** game. Publishing as a
   new game starts with empty saves and empty boards (data belongs to one game).
2. If the place is open from a local `.rbxlx`, Studio asks where to publish: choose the existing experience.
3. Live servers keep old code: Creator Hub > the game > Server management > restart servers, or wait for them to
   empty.
4. No tool can publish for the owner. Say so at once; don't make them wait.

## Settings checklist

| Where | Setting |
|---|---|
| Studio > Game Settings > Security | Enable Studio Access to API Services: **on**. HTTP requests only if needed |
| Creator Hub > Places > (place) > Access | **Maximum Visitor Count** (server size from the brief) |
| Creator Hub > Configure > Basic info | Title, description, genre/subgenre, devices (computer, phone, tablet, console) |
| Creator Hub > Places > Icon / Thumbnails | Icon 512×512; up to 10 thumbnails at 1920×1080 |
| Creator Hub > Maturity & Compliance | Questionnaire: required to go public and to unlock console |
| Creator Hub > Monetization | Passes / products (or via Open Cloud), private server price (free is fine) |
| Creator Hub > Configurations > Leaderboard | Optional (see social.md) |
| Creator Hub > Localization | Auto-translate on |

How the agent helps with Creator Hub: through the access chosen in R10.

- **Claude in Chrome** (the owner's signed-in Chrome). Fastest.
- **The built-in browser** after the owner signs in there. Never type their password.
- **Open Cloud scopes** granted in Assistant > MCP Permissions.

If none of these is available, give exact click paths.

## Maturity questionnaire

Answer carefully. One attempt came out 13+ and blocked under-13 players. Facts that matter:

- chat / voice;
- private servers;
- **paid random items** (keep them none: fixed-amount packs only);
- violence, blood, scary content.

Write each answer with a one-line reason so it can be redone fast.

## Store page

- **Title**: short, searchable, the hook in it ("Penguin Jetski Launch").
- **Description**: what you do, the best features, the update notes. Generate facts from Config (zone counts,
  etc.) so they're true.
- **Icon**: the hero in action, bold, readable at 64 px. Make 3 options.
- **Thumbnails**: show the **real** game (the right vehicle, the character facing the right way), with 1-3 words
  of text each ("LAUNCH TO SPACE!", "HOW FAR CAN YOU GO?", "UNLOCK EPIC JETSKIS!").
- **Store video**:
  - 3 uploads a month, and rejections count;
  - no ads, "PLAY NOW", calls to action or subjective claims;
  - no non-catalog music;
  - cut a muted, store-safe version separate from the social trailer.

## Go-live checklist (report every line)

- [ ] Played on a real phone and with a controller (or listed as not tested).
- [ ] Save → leave → rejoin keeps progress (published place, API access on).
- [ ] Every product: button → prompt → grant → UI → survives rejoin.
- [ ] No "coming soon" buttons, debug multipliers or test DataStore names left in Config.
- [ ] Max players set; API access on.
- [ ] Icon, thumbnails, title, description, genre, devices, maturity done.
- [ ] Placeholders list reviewed. Anything still a placeholder is accepted by the owner.
- [ ] Published to the **existing** game; old servers restarted.

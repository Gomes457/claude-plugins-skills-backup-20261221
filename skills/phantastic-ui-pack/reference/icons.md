# Icons

## Built-in set (default)
26 original 3D icons by Phantastic Creations, already uploaded. IDs are in `templates/PhantasticUI/Icons.luau`.

Screens refer to **slots** (what the icon means), and `Icons.Slots` maps each slot to an icon:

| Slot | Icon | Slot | Icon | Slot | Icon |
|---|---|---|---|---|---|
| Shop | Basket | Index | Book | Pass | Ticket |
| Items | Backpack | Teleport | Pin | Friend | Friends |
| Rebirth | Rebirth | Trade | Trade | Egg | Egg |
| Gifts | Gift | Quests | Scroll | Potion | Potion |
| Settings | Gear | Cash | Cash | Speed | Shoe |
| Upgrades | Upgrade | Sell | Coin | Luck | Clover |
| Base | House | Premium | Gem | Locked | Lock |
| Spin | Wheel | Star | Star | Timer / Daily | Clock |
| Close | Close | Confirm | Check | | |

Anywhere an icon is needed you can pass a slot, an icon name, or a full `rbxassetid://` string.
Creators can use their own art: `Icons.Overrides.Shop = 1234567890` (an **Image** ID — see "Decal vs Image IDs").

## Upgrade: Free Icon Pack (by @gvesster)
The pack's license lets each creator use the icons in their own games but **forbids redistributing them as part
of another asset pack**. So this skill never includes the pack's images. Each creator downloads it themselves.

When the creator asks for the Free Icon Pack:
1. Ask them to download "Free Icon Pack" from @gvesster's official link (linktr.ee/gvesster) if they haven't.
2. Ask them to upload these files from the pack (Creator Hub → Creations → Decals, or Studio's Asset Manager →
   Bulk Import) and paste back the list of `File name: ID`. This list is just the files this UI uses:

| Slot | File in the pack |
|---|---|
| Shop | `Main/Shopping Bag/256px/Red Shopping Bag 1st Outline 256px.png` |
| Items | `Item/Backpack/256px/Backpack 1st Outline 256px.png` |
| Rebirth | `Main/Rebirth and Auto Open/256px/Rebirth 1st Outline 256px.png` |
| Gifts | `Item/Gift/256px/Purple Gift 1st Outline 256px.png` |
| Settings | `Main/Settings/256px/Settings 1 1st Outline 256px.png` |
| Upgrades | `Main/Upgrade/256px/Green Upgrade 1st Outline 256px.png` |
| Base | `Main/House/256px/Blue House 1st Outline 256px.png` |
| Spin | `Main/Wheel/256px/Wheel 1st Outline 256px.png` |
| Index | `Item/Book/256px/Blue Book 1st Outline 256px.png` |
| Teleport | `Item/Location Pin/256px/Location Pin 1st Outline 256px.png` |
| Trade | `Main/Trade/256px/Trade 1st Outline 256px.png` |
| Quests | `Item/Scroll/256px/Scroll 1st Outline 256px.png` |
| Cash | `Currency/Cash/256px/Green Cash 1st Outline 256px.png` |
| Sell | `Currency/Coin/256px/Golden Coin 1st Outline 256px.png` |
| Premium | `Currency/Robux/256px/Green Robux 1st Outline 256px.png` |
| Gem | `Currency/Diamond/256px/Blue Diamond 1st Outline 256px.png` |
| Star | `Main/Star/256px/Golden Star 1st Outline 256px.png` |
| Pass | `Currency/Ticket/256px/Golden Ticket 1st Outline 256px.png` |
| Friend | `Player/Friend/256px/Friend 1st Outline 256px.png` |
| Egg | `Item/Egg/256px/Egg 1st Outline 256px.png` |
| Potion | `Item/Potion/256px/Blue Potion 1st Outline 256px.png` |
| Speed | `Item/Shoe/256px/Red Shoe 1st Outline 256px.png` |
| Luck | `Nature/Clover/256px/Clover 1st Outline 256px.png` |
| Locked | `Item/Lock/256px/Lock 1st Outline 256px.png` |
| Timer | `Item/Clock/256px/Clock 1st Outline 256px.png` |
| Daily | `Item/Calendar/256px/Calendar 1st Outline 256px.png` |
| Confirm | `UI/Checkmark/256px/Checkmark 1st Outline 256px.png` |
| Close | `UI/X/256px/X 1st Outline 256px.png` |

   The "1st Outline" variants match this pack's thick-outline look best. Paths are from v3.1 (Basic); if a file is
   missing in their version, pick the closest "1st Outline" file in the same folder.
3. Convert the IDs (next section) and write them into `Icons.Overrides` at the bottom of `Icons.luau`, keyed by
   **slot and by the built-in icon name** it replaces, so both kinds of reference switch over:
   ```lua
   Icons.Overrides = {
   	Shop = 111, Basket = 111,
   	Luck = 222, Clover = 222,
   	-- ...
   }
   ```
   Any slot without an override keeps the Phantastic icon, so a partial upload still works.
4. Preview again. The pack's icons are flatter than the Phantastic set — if the creator mixes both, suggest using
   one set for the HUD and the other only for items.

Suggest crediting @gvesster in the game description (optional, appreciated by the author).

## Decal vs Image IDs (important)
Creator Hub shows **Decal** IDs. ImageLabels need the **Image** ID inside the decal — a Decal ID shows a blank image.
Convert in Studio (Edit mode) with:
```lua
local InsertService = game:GetService("InsertService")
local function imageIdFromDecal(decalId)
	local model = InsertService:LoadAsset(decalId)
	local decal = model:FindFirstChildWhichIsA("Decal", true)
	local id = decal and tonumber(decal.Texture:match("%d+"))
	model:Destroy()
	return id
end
```
`LoadAsset` works for decals the creator owns. If it fails, the ID may already be an Image ID — test it in an
ImageLabel. Freshly uploaded images can show blank for a few minutes while moderation finishes; wait and re-check
before assuming an ID is wrong.

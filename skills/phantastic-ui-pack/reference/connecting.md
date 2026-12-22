# Connecting the UI to a real game

The UI never changes game state on its own. It **shows** what's in `Data.luau` and **reports** player actions to
`Data.Adapter`. To make it real:

1. **Feed it data.** Replace the demo values in `Data.luau` (or overwrite them at runtime) and call `UI.refresh()`.
   Client scripts reach the running UI through `shared.PhantasticUI`:
   ```lua
   local UI = shared.PhantasticUI
   UI.Data.Player.Cash = newCash
   UI.refresh()
   ```
   Typical source: leaderstats / attributes the server replicates. Listen for changes and refresh.

2. **Handle actions.** Replace each `Data.Adapter` function. Keep them thin: fire a RemoteEvent or prompt a
   purchase, and let the **server** decide. Never trust the client for currency, items or rebirths.

| Adapter function | Called when | Typical real implementation |
|---|---|---|
| `onBuy("Featured" \| "Pass", item)` | Robux buy buttons | `MarketplaceService:PromptProductPurchase` / `PromptGamePassPurchase` with the item's real ID (add `ProductId` / `GamePassId` fields to the Data entries) |
| `onBuy("Egg", egg, amount)` | Buy 1/3/10 | `Remotes.HatchEgg:FireServer(egg.Id, amount)` |
| `onBuy("CashItem", item)` | Cash item buy | `Remotes.BuyItem:FireServer(item.Id)` |
| `onGift(item)` | Gift to a friend | open a friend picker, then a gift product prompt |
| `onEquip / onUnequip / onDelete(item)` | Inventory buttons | `Remotes.Inventory:FireServer("Equip", item.Id)` etc. |
| `onEquipBest()` | Equip Best | `Remotes.Inventory:FireServer("EquipBest")` |
| `onRebirth()` | Confirmed rebirth | `Remotes.Rebirth:FireServer()` |
| `onHudButton(name)` | any HUD tile/pill | open your other menus, teleport, etc. Tiles with `Opens = "Shop"` already open that window |
| `onHotbar(slot)` | hotbar click | equip the tool in that slot |

3. **Refresh after the server answers** (e.g. on a RemoteEvent from the server, update `Data` and call
   `UI.refresh()`).

The demo adapter edits `Data` directly so the UI is clickable out of the box — that's for testing only.

## Opening windows from other scripts
`UI.open("Shop")`, `UI.close("Shop")`, `UI.toggle("Inventory")`, `UI.shopTab("Cash")`.

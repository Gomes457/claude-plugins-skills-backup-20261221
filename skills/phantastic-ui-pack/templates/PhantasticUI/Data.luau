--[[
	Phantastic UI Pack — Data
	Everything the screens SHOW comes from here, and everything the player
	DOES goes out through Data.Adapter. To connect the UI to a real game,
	replace the demo values and the Adapter functions — no screen code changes.

	Icons: use a slot/icon name from Icons.luau ("Gem", "Egg"...) or any rbxassetid string.
	PriceType: "Robux" | "Cash" | "Gems" (shown with the matching currency icon).
]]

local Data = {}

Data.CurrencyIcons = { Robux = "Premium", Cash = "Cash", Gems = "Gem", Coins = "Coin" }

Data.Player = {
	Cash = 572831,
	Rebirths = 4,
	Level = 5,
	XP = 57,
	XPMax = 100,
	FriendBoost = 0, -- percent
}

---------------------------------------------------------------- HUD
Data.HUD = {
	-- Only buttons that do something are included. Each list can hold more tiles —
	-- add an entry and handle its name in Data.Adapter.onHudButton (or set Opens = "Shop" | "Inventory" | "Rebirth").
	-- Examples you can add back once the feature exists in your game:
	--   Top:     { Name = "Sell", Color = "Red" }, { Name = "My Base", Color = "Blue", Wide = true }
	--   Left:    { Name = "Spin", Icon = "Spin", Color = "Blue", Badge = 1 }
	--   Right:   { Name = "Daily", Icon = "Daily", Color = "Green", Badge = "!" }, { Name = "Index", Icon = "Index", Color = "Blue" }
	--   Utility: { Name = "Settings", Icon = "Settings", Color = "Gray" }, { Name = "Trade", Icon = "Trade", Color = "Gold" }
	Top = {},
	Left = {
		{ Name = "Shop", Icon = "Shop", Color = "Red", Opens = "Shop" },
		{ Name = "Rebirth", Icon = "Rebirth", Color = "Purple", Opens = "Rebirth" },
		{ Name = "Items", Icon = "Items", Color = "Pink", Opens = "Inventory" },
	},
	Right = {},
	Utility = {},
	Hotbar = { "Egg", "Potion", "Shoe", "", "", "", "", "", "" },
	SelectedSlot = 1,
}

---------------------------------------------------------------- SHOP
Data.Shop = {
	Title = "Shop",
	Tabs = {
		{ Name = "Premium", Text = "Robux Shop", Color = "TabPremium", Icon = "Premium" },
		{ Name = "Cash", Text = "Cash Shop", Color = "TabCash", Icon = "Cash" },
	},
	Timer = 86352, -- seconds left on the limited offer (nil hides the timer)
	Featured = {
		Id = "StarterPack",
		Name = "Starter Pack",
		Description = "Crystal Egg, 2x Cash, 2x Luck and 5 Sprinkle Eggs",
		Tag = "Limited time only!",
		Icon = "Gift",
		Price = 19,
		PriceType = "Robux",
		Giftable = true,
	},
	Passes = {
		{ Id = "Speed", Name = "2X SPEED", Description = "Move twice as fast.", Icon = "Speed", Color = "Red", Price = 99, PriceType = "Robux" },
		{ Id = "Cash", Name = "2X CASH", Description = "Double every payout.", Icon = "Cash", Color = "Green", Price = 149, PriceType = "Robux" },
		{ Id = "Luck", Name = "2X LUCK", Description = "Hatch rarer pets.", Icon = "Luck", Color = "Purple", Price = 199, PriceType = "Robux" },
	},
	Egg = {
		Id = "StarterEgg",
		Name = "Starter Egg",
		Icon = "Egg",
		PriceType = "Cash",
		Options = { { Amount = 1, Price = 2500 }, { Amount = 3, Price = 7000 }, { Amount = 10, Price = 22000 } },
		Odds = {
			{ Name = "Sprout", Icon = "Clover", Chance = 45, Rarity = "Common" },
			{ Name = "Twinkle", Icon = "Star", Chance = 30, Rarity = "Rare" },
			{ Name = "Crystal", Icon = "Gem", Chance = 20, Rarity = "Epic" },
			{ Name = "Royal", Icon = "Coin", Chance = 5, Rarity = "Legendary" },
		},
	},
	CashItems = {
		{ Id = "Speed1", Name = "Speed Boots", Icon = "Shoe", Price = 5000, PriceType = "Cash", Rarity = "Uncommon" },
		{ Id = "Potion1", Name = "Luck Potion", Icon = "Potion", Price = 12000, PriceType = "Cash", Rarity = "Rare" },
		{ Id = "Clover1", Name = "Lucky Clover", Icon = "Luck", Price = 30000, PriceType = "Cash", Rarity = "Epic" },
		{ Id = "Crown1", Name = "Gold Star", Icon = "Star", Price = 90000, PriceType = "Cash", Rarity = "Legendary" },
	},
}

---------------------------------------------------------------- INVENTORY
Data.Inventory = {
	Title = "Inventory",
	Capacity = 50,
	Tabs = {
		{ Name = "Pets", Color = "Purple" },
		{ Name = "Tools", Color = "Blue" },
		{ Name = "Boosts", Color = "Green" },
	},
	Items = {
		{ Id = "p1", Name = "Royal", Category = "Pets", Icon = "Coin", Rarity = "Legendary", Count = 1, Equipped = true, Stat = "Power +120" },
		{ Id = "p2", Name = "Crystal", Category = "Pets", Icon = "Gem", Rarity = "Epic", Count = 2, Equipped = true, Stat = "Power +48" },
		{ Id = "p3", Name = "Twinkle", Category = "Pets", Icon = "Star", Rarity = "Rare", Count = 3, Stat = "Power +24" },
		{ Id = "p4", Name = "Sprout", Category = "Pets", Icon = "Clover", Rarity = "Common", Count = 4, Stat = "Power +8" },
		{ Id = "p5", Name = "Egg Buddy", Category = "Pets", Icon = "Egg", Rarity = "Uncommon", Count = 2, Stat = "Power +12" },
		{ Id = "t1", Name = "Speed Boots", Category = "Tools", Icon = "Shoe", Rarity = "Uncommon", Count = 1, Stat = "Speed +4" },
		{ Id = "t2", Name = "Golden Key", Category = "Tools", Icon = "Lock", Rarity = "Rare", Count = 1, Stat = "Opens vaults" },
		{ Id = "b1", Name = "Luck Potion", Category = "Boosts", Icon = "Potion", Rarity = "Rare", Count = 3, Stat = "2x Luck, 15 min" },
		{ Id = "b2", Name = "Time Warp", Category = "Boosts", Icon = "Timer", Rarity = "Epic", Count = 1, Stat = "Skip 1 hour" },
	},
}

---------------------------------------------------------------- REBIRTH
Data.Rebirth = {
	Title = "Rebirth",
	Cost = 500000,
	CostType = "Cash",
	Lose = { { Icon = "Cash", Title = "Current cash", Text = "Your balance resets to $0." } },
	Gain = { { Icon = "Rebirth", Title = "+1 Rebirth", Text = "Permanent +25% cash." } },
}

---------------------------------------------------------------- formatting
function Data.short(n)
	n = tonumber(n) or 0
	local units = { { 1e12, "T" }, { 1e9, "B" }, { 1e6, "M" }, { 1e3, "K" } }
	for _, u in units do
		if n >= u[1] * 10 then
			return string.format("%.1f%s", n / u[1], u[2]):gsub("%.0", "")
		end
	end
	return Data.commas(n)
end

function Data.commas(n)
	local s = tostring(math.floor(tonumber(n) or 0))
	local out = s:reverse():gsub("(%d%d%d)", "%1,"):reverse()
	return (out:gsub("^,", ""))
end

function Data.price(price, priceType)
	if priceType == "Cash" then
		return "$" .. Data.short(price)
	end
	return Data.short(price)
end

---------------------------------------------------------------- ADAPTER
-- Replace these with real game logic (MarketplaceService prompts, RemoteEvents...).
-- The UI calls them and, where noted, expects the Data tables above to be updated
-- followed by UI.refresh().
Data.Adapter = {
	onHudButton = function(name)
		print("[PhantasticUI] HUD:", name)
	end,
	onBuy = function(kind, item, amount) -- kind: "Featured" | "Pass" | "Egg" | "CashItem"
		print("[PhantasticUI] Buy:", kind, item.Id or item.Name, amount or 1)
	end,
	onGift = function(item)
		print("[PhantasticUI] Gift:", item.Id)
	end,
	onEquip = function(item)
		item.Equipped = true
	end,
	onUnequip = function(item)
		item.Equipped = false
	end,
	onDelete = function(item)
		for i, it in Data.Inventory.Items do
			if it == item then
				table.remove(Data.Inventory.Items, i)
				break
			end
		end
	end,
	onEquipBest = function()
		print("[PhantasticUI] Equip best")
	end,
	onRebirth = function()
		if Data.Player.Cash >= Data.Rebirth.Cost then
			Data.Player.Cash = 0
			Data.Player.Rebirths += 1
		end
	end,
	onHotbar = function(slot)
		Data.HUD.SelectedSlot = slot
	end,
}

return Data

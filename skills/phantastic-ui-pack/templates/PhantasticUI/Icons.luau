--[[
	Phantastic UI Pack — fallback icon IDs
	Original 3D icons by Phantastic Creations.

	Image = the ID to use in ImageLabel.Image / ImageButton.Image
	Decal = the Creator Hub (decal) ID, kept for reference only.
	        Decal IDs do NOT render in ImageLabels.
]]

local Icons = {
	Backpack = { Image = 105248910672772, Decal = 103633615933071 },
	Basket   = { Image = 97724351174648,  Decal = 105025744206700 },
	Book     = { Image = 130341696678051, Decal = 97346216898273 },
	Cash     = { Image = 83375827512050,  Decal = 89967372778682 },
	Check    = { Image = 92885250663808,  Decal = 132495272592642 },
	Clock    = { Image = 119692308659244, Decal = 84135706315989 },
	Close    = { Image = 88827074298168,  Decal = 133206318773423 },
	Clover   = { Image = 113321247717172, Decal = 101825670370114 },
	Coin     = { Image = 72874580242803,  Decal = 81598223538790 },
	Egg      = { Image = 79074851111241,  Decal = 124701843667320 },
	Friends  = { Image = 83773342920111,  Decal = 107397704245932 },
	Gear     = { Image = 127685016765025, Decal = 139761540625066 },
	Gem      = { Image = 86742578872383,  Decal = 70581533367045 },
	Gift     = { Image = 133525542640586, Decal = 137624583036802 },
	House    = { Image = 70970614241322,  Decal = 125686574237254 },
	Lock     = { Image = 108591657412011, Decal = 96130688051295 },
	Pin      = { Image = 75004336377464,  Decal = 99187674403397 },
	Potion   = { Image = 138599832989938, Decal = 121719320964407 },
	Rebirth  = { Image = 136834376549939, Decal = 125039203450067 },
	Scroll   = { Image = 140676538307388, Decal = 132070966145973 },
	Shoe     = { Image = 128283484345994, Decal = 82589000893452 },
	Star     = { Image = 127019100976697, Decal = 103651611587488 },
	Ticket   = { Image = 134692841208174, Decal = 93767632566832 },
	Trade    = { Image = 105799728930418, Decal = 88497136168107 },
	Upgrade  = { Image = 121127612008724, Decal = 86638553978028 },
	Wheel    = { Image = 74966868393687,  Decal = 118996458645161 },
}

-- Which icon each UI slot uses by default
Icons.Slots = {
	Shop = "Basket", Items = "Backpack", Rebirth = "Rebirth", Gifts = "Gift",
	Settings = "Gear", Upgrades = "Upgrade", Base = "House", Spin = "Wheel",
	Index = "Book", Teleport = "Pin", Trade = "Trade", Quests = "Scroll",
	Cash = "Cash", Sell = "Coin", Premium = "Gem", Star = "Star", Pass = "Ticket",
	Friend = "Friends", Egg = "Egg", Potion = "Potion", Speed = "Shoe",
	Luck = "Clover", Locked = "Lock", Timer = "Clock", Daily = "Clock",
	Close = "Close", Confirm = "Check",
}

-- Swapped-in icons (e.g. from the Free Icon Pack): Overrides[Slot or Icon] = imageId
Icons.Overrides = {}

-- Accepts a slot ("Shop"), an icon name ("Basket"), a number, or a full rbxassetid string.
function Icons.get(slotOrName)
	if slotOrName == nil or slotOrName == "" then
		return ""
	end
	if type(slotOrName) == "number" then
		return "rbxassetid://" .. slotOrName
	end
	if string.find(slotOrName, "^rbx") or string.find(slotOrName, "^http") then
		return slotOrName
	end
	local over = Icons.Overrides[slotOrName]
	if over then
		return type(over) == "number" and ("rbxassetid://" .. over) or over
	end
	local key = Icons.Slots[slotOrName] or slotOrName
	over = Icons.Overrides[key]
	if over then
		return type(over) == "number" and ("rbxassetid://" .. over) or over
	end
	local entry = Icons[key]
	return (type(entry) == "table" and entry.Image) and ("rbxassetid://" .. entry.Image) or ""
end

return Icons

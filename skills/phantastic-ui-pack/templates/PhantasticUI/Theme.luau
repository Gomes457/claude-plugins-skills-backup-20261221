--[[
	Phantastic UI Pack — Theme
	Every SURFACE value (colors, fonts, texture strength, icon picks) lives here.
	STRUCTURE values (layer order, outline weight, lip, gloss shape, motion)
	also live here, but the skill treats them as locked: change them only if
	the creator explicitly asks.

	Colors are hex strings so a brief can override them easily:
	    Theme.apply({ Gradients = { Red = { "FF7A3D", "D9481A" } } })
]]

local Theme = {}

Theme.Name = "Classic"

---------------------------------------------------------------- SURFACE
Theme.Font = Enum.Font.FredokaOne

Theme.Colors = {
	Ink = "1B1B2A", -- every outline + text stroke
	Text = "FFFFFF", -- text on colored surfaces
	Slate = "3A4258", -- text on light paper (section titles, body copy)
	Paper = "C9D6EA", -- window body bottom
	PaperTop = "D9E4F3", -- window body top
	PaperCheck = "FFFFFF", -- checker tint on paper
	Card = "2A1F45", -- dark merchandise cards (top)
	CardBottom = "221838",
	CardCheck = "C89BFF", -- checker + ray tint on dark cards
	Rule = "8096B6", -- section divider lines
	Badge = "FF3B4F",
	Money = "8BE34F", -- big cash number
	Prestige = "C89BFF", -- rebirth count
	Highlight = "FFD23F", -- urgency text, selected slot
	Tray = "4A5D7A", -- empty progress-bar track
}

-- { top, bottom } vertical gradients. Buttons, headers and tiles pick one by name.
Theme.Gradients = {
	Red = { "FF5A6E", "D92A4A" },
	Blue = { "5CC2FF", "1F86E8" },
	Green = { "8BE34F", "3DAE2A" },
	Purple = { "B05CFF", "7A2FE0" },
	Gold = { "FFD23F", "F5961A" },
	Pink = { "FF7AC8", "E8389C" },
	Teal = { "4FE3D6", "17A89C" },
	Gray = { "E4ECF7", "9AAEC6" },
	Dark = { "3A2E5C", "2A1F45" },
	Title = { "FFB5F8", "EF50D9" }, -- gradient-filled hero text (Starter Pack)
}

-- What each job in the UI is colored. Change a role, not every button.
Theme.Roles = {
	Shop = "Red",
	Inventory = "Purple",
	Rebirth = "Purple",
	Buy = "Green",
	BuyPremium = "Green",
	Close = "Red",
	Equip = "Blue",
	Unequip = "Gray",
	Delete = "Red",
	Confirm = "Green",
	Cancel = "Gray",
	TabPremium = "Purple",
	TabCash = "Green",
	XP = "Gold",
	Capacity = "Blue",
	RebirthProgress = "Gold",
	Lose = "Red",
	Gain = "Purple",
}

Theme.Rarity = {
	Common = "B8C2D1",
	Uncommon = "8BE34F",
	Rare = "5CC2FF",
	Epic = "B05CFF",
	Legendary = "FFD23F",
	Mythic = "FF5A6E",
	Secret = "FFFFFF",
}

-- Uploaded textures (Phantastic Creations). Set to "" to fall back (no checker / procedural rays).
Theme.Assets = {
	Checker = "rbxassetid://122313257311792",
	Sunburst = "rbxassetid://99567280539976",
}

Theme.Texture = {
	CheckerTile = 48, -- px per 2x2 tile
	PaperChecker = 0.86, -- ImageTransparency on light paper (1 = off)
	ButtonChecker = 0.92, -- on buttons / tiles
	CardChecker = 0.84, -- on dark cards
	Rays = 0.72, -- sunburst transparency behind items
}

---------------------------------------------------------------- STRUCTURE (locked)
Theme.Size = {
	Outline = 3, -- outer keyline on every surface
	Rim = 1.5, -- inner light rim on buttons
	TextStroke = 1.6,
	TitleStroke = 3,
	Lip = 4, -- solid drop "lip" under buttons/tiles
	PanelLip = 6, -- under windows
	RadiusPanel = 14,
	RadiusButton = 10,
	RadiusPill = 20,
	RadiusCard = 10,
	HeaderHeight = 72,
	WindowSize = Vector2.new(800, 520), -- design pixels
	MinTouch = 44,
}

Theme.Finish = {
	LipDarken = 0.45, -- lip = bottom gradient color pushed this far toward Ink
	RimTransparency = 0.45,
	GlossStrength = 0.5, -- 0 = no gloss, 1 = opaque white at top
	GlossCut = 0.42, -- where the gloss ends (hard edge), 0..1 from the top
	Watermark = 0.86, -- transparency of the big faded header icon
	WatermarkAngle = -12,
	DimInactive = 0.45, -- how much an inactive tab is grayed
}

Theme.Motion = {
	Hover = 1.05,
	Press = 0.94,
	OpenFrom = 0.82,
	HoverTime = 0.12,
	PressTime = 0.07,
	OpenTime = 0.34,
	CloseTime = 0.14,
	BadgePulse = 1.1,
}

-- Design canvas: everything is authored in pixels at this size, then scaled.
Theme.Canvas = Vector2.new(1280, 720)

---------------------------------------------------------------- helpers
local cache = {}
function Theme.color(value)
	if typeof(value) == "Color3" then
		return value
	end
	local key = Theme.Colors[value] or Theme.Rarity[value] or value
	if typeof(key) == "Color3" then
		return key
	end
	local c = cache[key]
	if not c then
		c = Color3.fromHex(key)
		cache[key] = c
	end
	return c
end

-- Returns top, bottom Color3 for a gradient name (or role name).
function Theme.gradient(name)
	name = Theme.Roles[name] or name
	local g = Theme.Gradients[name] or Theme.Gradients.Gray
	return Theme.color(g[1]), Theme.color(g[2])
end

function Theme.lipColor(name)
	local _, bottom = Theme.gradient(name)
	return bottom:Lerp(Theme.color("Ink"), Theme.Finish.LipDarken)
end

local function merge(dst, src)
	for k, v in src do
		if type(v) == "table" and type(dst[k]) == "table" and not v[1] then
			merge(dst[k], v)
		else
			dst[k] = v
		end
	end
end

-- Apply a partial override table (from the brief / a preset).
function Theme.apply(overrides)
	merge(Theme, overrides)
	table.clear(cache)
	return Theme
end

return Theme

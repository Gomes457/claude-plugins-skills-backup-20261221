-- ModuleScript: ServerStorage.MapTools.MapBuilder
-- Builds the LAUNCH TRACK type map (skill roblox-simulator-map).
-- Usage (Command Bar, in Edit mode):
--   local B = require(game.ServerStorage.MapTools.MapBuilder)
--   B.buildAll("base", { "base", "base" })          -- full map with the test zone
--   B.addZone("key")                                 -- adds the next zone with a theme registered by a child module
--   B.setStartTheme("key")                           -- repaints the plaza, places its decor and swaps zone 1
-- Themes are NOT included: each theme (start or zone) is designed for the user in a child ModuleScript
-- (assets/themes/ThemeNN_Name.lua, see assets/themes/Theme00_Template.lua.txt) that registers its props, its ZONES[key] and, for a start theme, its START[key].
local MapBuilder = {}

local CHECKER = "rbxassetid://406701836"
local F = Enum.NormalId
local ALL = { F.Top, F.Bottom, F.Front, F.Back, F.Left, F.Right }

local C = {
	-- every measurement is the reference's (measured live)
	LANE_HALF = 40, -- 80-wide track
	LOW_TOP = 45, -- top of the low terrace (X 40..70) above its zone floor
	HIGH_TOP = 80, -- top of the high terrace (X 70..175)
	CAP = 4, -- the surface layer rises 4 above the dirt
	DRIP_BAND = 0, -- the continuous band is only the 4-thick layer above the dirt; the teeth hang straight from it
	DRIP_W = 4, -- drip teeth: 4 wide, stepping down in steps of 4
	DRIP_OUT = 1, -- the layer sticks out 1 past the dirt face (51 union on a 50 wall, 31 on 30)
	SEGMENT = 24, -- terraces come in 24-long segments (7 per 168 zone)
	LANE_HALF = 40, -- 80-wide track (zones 1..15)
	LANE_HALF_NARROW = 28, -- 56-wide track from zone 16 (terraces shift inward)
	NARROW_FROM = 16,
	FLAT_CAP_FROM = 15, -- from zone 15 the layer is a flat 4-thick slab with simple drips
	DRIP_LOBBY = 12, -- the layer drops up to 12 below the top on the plaza (16 union)
	DRIP_ZONE = 8, -- and up to 8 on zone terraces (12 unions)
	LINE_Z = -40, -- CrossLine
	START_Z = -50, -- where zone 1 starts
	FIRST_FLOOR = -14.5, -- top of zone 1's floor
	STEP_DROP = 3, -- each zone drops 3
	-- length of each zone (the reference's 19; from 16 on the reference narrows the track to 56)
	LENGTHS = { 168, 168, 168, 168, 168, 192, 216, 240, 264, 288, 336, 384, 480, 840, 1080, 1080, 1728, 1728, 1728 },
	LOBBY_TOP = 2.5, -- top of the plaza floor
	WALL_TOP = 30.5, -- top of the plaza walls
	PLOT_X = { -100, -50, 0, 50, 100 }, -- 45 plots, ~3 between fences (like the reference)
	PLOT_INDEX = { 5, 1, 2, 3, 4 },
	GROW_SEGMENT = 11.75, -- the plot grows backward (+Z) by 11.75
	MAX_GROW = 2, -- the reference allows 2 segments
	ENTRANCE_OFFSET = Vector3.new(0, 3.5, -5), -- where the owner appears, from the plot center
	SHOP_OFFSET = Vector3.new(10.53, 0.51, -30.8), -- personal shop circle
	TRAINING_OFFSET = Vector3.new(-16, 0.5, -30.5), -- training circle
	SELL_CIRCLE = Vector3.new(53.92, 2.61, -28.49), -- SELL circle (fixed)
	SHOPS = { "SHOP", "WEAPONS", "SELL" },
}
MapBuilder.CONFIG = C

local function rgb(r, g, b)
	return Color3.fromRGB(r, g, b)
end
local WHITE = rgb(255, 255, 255)
local WOOD = rgb(160, 104, 54)
local WOOD_LIGHT = rgb(218, 146, 63)
local WOOD_DARK = rgb(120, 78, 40)
local STONE = rgb(150, 150, 155)

---------------------------------------------------------------- themes
-- Only "base" comes here: a TEST start and zone with the reference colors and basic filler props,
-- to check that the builder works. Real themes are designed new for each user in child modules
-- (assets/themes/), which add their entries to START and ZONES (see the loader further down).
local START = {
	base = { Ground = rgb(58, 217, 0), Surface = rgb(111, 255, 1), Dirt = rgb(160, 95, 53), Accent = rgb(255, 106, 0),
		Leaf = { rgb(60, 200, 40), rgb(90, 225, 60), rgb(40, 170, 40) }, Trunk = rgb(120, 80, 45),
		Flowers = { rgb(255, 90, 120), rgb(255, 220, 60), WHITE }, Display = "Base", Zone1 = "base" },
	-- A themed start also adds: Zone1 = "<key of its zone 1>" and
	-- Lobby = { Center = "<prop>", Back = { ... }, Sides = { ... }, Front = { ... } } (decor on top of the plaza walls)
}
MapBuilder.START_THEMES = START

-- Zone themes. Shape of each entry:
--   Name (folder, no spaces), Display (visible name -> ZoneName attribute), Floors = { 3 shades }, Cap, Dirt,
--   Leaf, Trunk, Flowers (colors the props use), Hero / Mid / Edge / Unique (lists of PROPS names), BigRock,
--   optional FaceLane (props with a face that look at the player).
local ZONES = {
	base = { Name = "TestZone", Display = "Test Zone", Floors = { rgb(93, 213, 1), rgb(52, 209, 0), rgb(0, 203, 47) }, Cap = rgb(111, 255, 1), Dirt = rgb(160, 95, 53),
		Leaf = { rgb(60, 200, 40), rgb(90, 225, 60), rgb(40, 170, 40) }, Trunk = rgb(120, 80, 45), Flowers = { rgb(255, 90, 120), rgb(255, 220, 60), WHITE },
		Hero = { "tree", "pine", "tree" }, Mid = { "bush", "rock", "stump" }, Edge = { "grass" }, Unique = { "bigtree", "flowers" }, BigRock = "rock" },
}
for _, z in pairs(ZONES) do
	z.Big = z.Hero or z.Big
end

MapBuilder.ZONE_THEMES = ZONES


---------------------------------------------------------------- utilities
-- "Studs" material: the block/stud texture every Plastic Part of the reference has
-- (MaterialVariant over Plastic, stud ColorMap/NormalMap, StudsPerTile 1).
local STUDS = {
	Name = "Studs",
	ColorMap = "rbxassetid://10509831729",
	NormalMap = "rbxassetid://10509831753",
	StudsPerTile = 1,
}
MapBuilder.STUDS = STUDS

-- The other 3 variants the reference props use (bark = Inlet, needles/trunks = Universal, planks = Weld)
local VARIANTS = {
	{ Name = "Universal", ColorMap = "rbxassetid://10509840768", NormalMap = "rbxassetid://10509840812", StudsPerTile = 2 },
	{ Name = "Inlet", ColorMap = "rbxassetid://10509827175", NormalMap = "rbxassetid://10509827228", StudsPerTile = 1 },
	{ Name = "Weld", ColorMap = "rbxassetid://10509843977", NormalMap = "rbxassetid://10509844001", StudsPerTile = 2 },
}
function MapBuilder.ensureStuds()
	local ms = game:GetService("MaterialService")
	for _, v in ipairs(VARIANTS) do
		if not ms:FindFirstChild(v.Name) then
			local mv = Instance.new("MaterialVariant")
			mv.Name = v.Name
			mv.BaseMaterial = Enum.Material.Plastic
			mv.ColorMap = v.ColorMap
			mv.NormalMap = v.NormalMap
			mv.StudsPerTile = v.StudsPerTile
			mv.Parent = ms
		end
	end
	local mv = ms:FindFirstChild(STUDS.Name)
	if not (mv and mv:IsA("MaterialVariant")) then
		mv = Instance.new("MaterialVariant")
		mv.Name = STUDS.Name
		mv.BaseMaterial = Enum.Material.Plastic
		mv.ColorMap = STUDS.ColorMap
		mv.NormalMap = STUDS.NormalMap
		mv.StudsPerTile = STUDS.StudsPerTile
		mv.Parent = ms
	end
	return mv
end

local function P(parent, size, cf, color, material, props)
	local p = Instance.new("Part")
	p.Anchored = true
	p.Size = size
	p.CFrame = cf
	p.Color = color
	p.Material = material or Enum.Material.Plastic
	if p.Material == Enum.Material.Plastic then
		p.MaterialVariant = STUDS.Name
	end
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	if props then
		for k, v in pairs(props) do
			p[k] = v
		end
	end
	p.Parent = parent
	return p
end

-- Checker tint like the reference: surfaces with the saturated bright shade
-- (grass 52,209,0 -> 0,255,21), dirt with the darkened shade (160,95,53 -> 124,88,36).
-- Classic surfaces (SurfaceType) on all 6 faces, like the reference:
-- plaza floor = Studs; dirt, steps and start strip = Universal.
local SIDES = { "Top", "Bottom", "Front", "Back", "Left", "Right" }
local function surf(p, kind)
	for _, f in ipairs(SIDES) do
		p[f .. "Surface"] = kind
	end
	return p
end
MapBuilder.surf = surf

local function checkerTint(c)
	local h, s, v = c:ToHSV()
	if v < 0.7 or s < 0.15 then
		return c:Lerp(Color3.new(0, 0, 0), 0.23), "CheckerDirt"
	end
	return Color3.fromHSV(h, math.min(1, s * 1.15 + 0.1), 1), "CheckerGrass"
end
MapBuilder.checkerTint = checkerTint

local function checker(p, faces, offU, offV)
	-- the reference puts the checker on all 6 faces of each block
	-- offU/offV: offset in studs so the checker lines up with the neighboring part
	local tint, tname = checkerTint(p.Color)
	for _, f in ipairs(ALL) do
		local t = Instance.new("Texture")
		t.Name = tname
		t.Texture = CHECKER
		t.Face = f
		t.StudsPerTileU = 8
		t.StudsPerTileV = 8
		t.OffsetStudsU = offU or 0
		t.OffsetStudsV = offV or 0
		t.Color3 = tint
		t.Transparency = 0.8
		t.Parent = p
	end
	return p
end

local function deco(p)
	p.CanCollide = false
	p.CastShadow = p.Size.Magnitude > 6
	return p
end

local function folder(parent, name)
	local f = parent:FindFirstChild(name)
	if not f then
		f = Instance.new("Folder")
		f.Name = name
		f.Parent = parent
	end
	return f
end

local function reset(parent, name, class)
	local old = parent:FindFirstChild(name)
	if old then
		old:Destroy()
	end
	local f = Instance.new(class or "Folder")
	f.Name = name
	f.Parent = parent
	return f
end

local function model(name)
	local m = Instance.new("Model")
	m.Name = name
	return m
end

-- Drip like the reference: the layer is ONE continuous piece flush with its face (sticks out 0.5 from the dirt).
-- Below the fixed band hang 4-wide "teeth" that step down in steps of 4.
-- a->b = edge on the plane of the dirt face, outward = face normal.
-- teethTop = Y where the fixed band ends; levels = how many steps of 4 a tooth can drop.
-- u0 = studs from the start of the slab face to a (to line up the checker).
local function drips(parent, a, b, outward, teethTop, color, rng, levels, u0)
	if levels < 1 then
		return
	end
	local dir = Vector3.new(b.X - a.X, 0, b.Z - a.Z)
	local len = dir.Magnitude
	dir = dir.Unit
	local n = math.ceil(len / C.DRIP_W - 0.01)
	-- rhythm measured on the reference (plaza wall seen from the front):
	-- runs of teeth 1 to 5 columns wide separated by 1-column notches (sometimes 2) where the
	-- dirt reaches the band. Inside a run each column drops 1 square (~73%), 2 (~20%) or 3 (~7%).
	local W = { 0.73, 0.2, 0.07 }
	local total = 0
	for j = 1, levels do
		total += W[j] or 0
	end
	local function depth()
		local r = rng:NextNumber() * total
		for j = 1, levels do
			r -= W[j] or 0
			if r <= 0 then
				return j
			end
		end
		return 1
	end
	local run = rng:NextInteger(1, 5)
	local gap = 0
	for i = 0, n - 1 do
		local k
		if gap > 0 then
			k = 0
			gap -= 1
			if gap == 0 then
				run = rng:NextInteger(1, 5)
			end
		else
			k = depth()
			run -= 1
			if run == 0 then
				gap = rng:NextNumber() < 0.85 and 1 or 2
			end
		end
		if k > 0 then
			local x = i * C.DRIP_W
			local w = math.min(C.DRIP_W, len - x)
			local h = k * C.DRIP_W
			local c = a + dir * (x + w / 2)
			c = Vector3.new(c.X, teethTop - h / 2, c.Z)
			-- 0.5 thick ONLY outward: nothing sits inside the dirt (avoids flickering
			-- from overlapping faces at the corners) and stays flush with the slab edge
			c += outward * (C.DRIP_OUT / 2)
			local p = P(parent, Vector3.new(w, h, C.DRIP_OUT), CFrame.lookAt(c, c + outward), color)
			p.Name = "Drip"
			p.CastShadow = false
			-- the tooth starts 4 below the band top: vertical offset so the checker lines up
			checker(p, nil, (u0 + x) % 8, C.CAP % 8)
		end
	end
end

-- dirt wall + surface layer dripping over the given faces (reference measurements):
-- the slab is CAP above the dirt + DRIP_BAND downward, and sticks out 0.5 on the dripping faces.
-- dripEdges: list of { a, b, outward }. dripDepth = how far the layer can drop below the dirt top
-- (plaza 12, zones 8: 16- and 12-tall unions in the reference).
-- simple drip of the far zones (15+ in the reference): per 24 segment, 4 drips ~6 wide
-- and 1.2 thick that drop 0.5 to 2.7 below the dirt top (random heights), stuck to the layer.
local function simpleDrips(parent, a, b, outward, dirtTop, color, rng)
	local dir = Vector3.new(b.X - a.X, 0, b.Z - a.Z)
	local len = dir.Magnitude
	dir = dir.Unit
	local n = math.max(1, math.floor(len / 6 + 0.5))
	local w = len / n
	for i = 0, n - 1 do
		local h = rng:NextNumber(0.5, 2.7)
		local c = a + dir * (i * w + w / 2) + outward * (C.DRIP_OUT / 2)
		c = Vector3.new(c.X, dirtTop - h / 2, c.Z)
		local p = P(parent, Vector3.new(w, h, C.DRIP_OUT), CFrame.lookAt(c, c + outward), color)
		p.Name = "Drip"
		p.CastShadow = false
		checker(p)
	end
end

local function cappedBlock(parent, size, center, dirt, cap, dripEdges, rng, texFaces, dripDepth, style)
	dripDepth = dripDepth or 8
	local topY = center.Y + size.Y / 2
	local dirtTop = topY - C.CAP
	local slabH = C.CAP + C.DRIP_BAND
	-- the dirt goes up to where the slab starts (no overlapping faces)
	local bottomY = center.Y - size.Y / 2
	local dirtH = (topY - slabH) - bottomY
	local block = P(parent, Vector3.new(size.X, dirtH, size.Z), CFrame.new(center.X, bottomY + dirtH / 2, center.Z), dirt, nil, { MaterialVariant = "" })
	block.Name = "Wall"
	surf(block, Enum.SurfaceType.Universal)
	checker(block, texFaces)
	-- the slab covers exactly the dirt footprint; the 0.5 overhang is a separate "lip"
	-- that only runs from a to b (so two walls meeting at a corner never overlap)
	local slab = P(parent, Vector3.new(size.X, slabH, size.Z), CFrame.new(center.X, topY - slabH / 2, center.Z), cap)
	slab.Name = "Top"
	checker(slab)
	local minX = slab.Position.X - slab.Size.X / 2
	local minZ = slab.Position.Z - slab.Size.Z / 2
	local levels = math.floor((dripDepth - C.DRIP_BAND) / C.DRIP_W + 0.01)
	for _, e in ipairs(dripEdges or {}) do
		local a, b = e[1], e[2]
		local u0 = (math.abs(b.X - a.X) > math.abs(b.Z - a.Z)) and (math.min(a.X, b.X) - minX) or (math.min(a.Z, b.Z) - minZ)
		if (b - a).X < 0 or (b - a).Z < 0 then
			a, b = b, a
		end
		local len = (b - a).Magnitude
		local mid = (a + b) / 2 + e[3] * (C.DRIP_OUT / 2)
		mid = Vector3.new(mid.X, topY - slabH / 2, mid.Z)
		local lip = P(parent, Vector3.new(len, slabH, C.DRIP_OUT), CFrame.lookAt(mid, mid + e[3]), cap)
		lip.Name = "Drip"
		lip.CastShadow = false
		checker(lip, nil, u0 % 8, 0)
		if style == "flat" then
			simpleDrips(parent, a, b, e[3], dirtTop, cap, rng)
		else
			drips(parent, a, b, e[3], dirtTop - C.DRIP_BAND, cap, rng, levels, u0)
		end
	end
	return block, slab
end

---------------------------------------------------------------- props (Models with their base at y=0)
local PROPS = {}
local function pick(list, rng)
	return list[rng:NextInteger(1, #list)]
end

function PROPS.tree(th, rng, m)
	local h = rng:NextInteger(6, 10)
	deco(P(m, Vector3.new(2, h, 2), CFrame.new(0, h / 2, 0), th.Trunk))
	local s = rng:NextInteger(8, 11)
	deco(P(m, Vector3.new(s, 6, s), CFrame.new(0, h + 2, 0), pick(th.Leaf, rng)))
	deco(P(m, Vector3.new(s - 3, 4, s - 3), CFrame.new(rng:NextNumber(-1, 1), h + 7, rng:NextNumber(-1, 1)), pick(th.Leaf, rng)))
	if th.Snowy then
		deco(P(m, Vector3.new(s - 2.5, 1, s - 2.5), CFrame.new(0, h + 9.5, 0), WHITE))
	end
end

function PROPS.pine(th, rng, m)
	deco(P(m, Vector3.new(1.6, 4, 1.6), CFrame.new(0, 2, 0), th.Trunk))
	local y = 4
	for i, s in ipairs({ 11, 8, 5.5, 3 }) do
		deco(P(m, Vector3.new(s, 3.2, s), CFrame.new(0, y + 1.6, 0), th.Leaf[((i - 1) % #th.Leaf) + 1]))
		y += 3
	end
end

function PROPS.bigtree(th, rng, m)
	deco(P(m, Vector3.new(4, 16, 4), CFrame.new(0, 8, 0), th.Trunk))
	deco(P(m, Vector3.new(18, 9, 18), CFrame.new(0, 18, 0), th.Leaf[1]))
	deco(P(m, Vector3.new(13, 7, 13), CFrame.new(1, 25, -1), th.Leaf[2] or th.Leaf[1]))
	deco(P(m, Vector3.new(8, 5, 8), CFrame.new(-1, 30, 1), th.Leaf[3] or th.Leaf[1]))
end

function PROPS.bush(th, rng, m)
	for i = 1, rng:NextInteger(2, 3) do
		local s = rng:NextNumber(3, 5)
		deco(P(m, Vector3.new(s, s * 0.7, s), CFrame.new(rng:NextNumber(-1.5, 1.5), s * 0.35, rng:NextNumber(-1.5, 1.5)), pick(th.Leaf, rng)))
	end
end

function PROPS.rock(th, rng, m)
	local s = rng:NextNumber(3, 6)
	deco(P(m, Vector3.new(s, s * 0.7, s * 0.9), CFrame.new(0, s * 0.3, 0) * CFrame.Angles(0, 0, math.rad(rng:NextNumber(-8, 8))), STONE))
	deco(P(m, Vector3.new(s * 0.5, s * 0.4, s * 0.5), CFrame.new(s * 0.5, s * 0.2, s * 0.3), rgb(125, 125, 130)))
end

function PROPS.rockred(th, rng, m)
	local s = rng:NextNumber(3, 7)
	deco(P(m, Vector3.new(s, s * 0.8, s), CFrame.new(0, s * 0.4, 0), rgb(200, 110, 70)))
	deco(P(m, Vector3.new(s * 0.6, s * 0.5, s * 0.6), CFrame.new(s * 0.4, s * 0.25, -s * 0.3), rgb(180, 95, 60)))
end

function PROPS.stump(th, rng, m)
	deco(P(m, Vector3.new(3, 2, 3), CFrame.new(0, 1, 0), th.Trunk))
	deco(P(m, Vector3.new(2.4, 0.2, 2.4), CFrame.new(0, 2.05, 0), rgb(200, 160, 100)))
end

function PROPS.flowers(th, rng, m)
	for i = 1, rng:NextInteger(3, 5) do
		local x, z = rng:NextNumber(-2, 2), rng:NextNumber(-2, 2)
		local h = rng:NextNumber(1, 1.8)
		deco(P(m, Vector3.new(0.3, h, 0.3), CFrame.new(x, h / 2, z), rgb(60, 160, 50)))
		deco(P(m, Vector3.new(0.9, 0.9, 0.9), CFrame.new(x, h + 0.3, z), pick(th.Flowers, rng)))
	end
end

function PROPS.grass(th, rng, m)
	for i = 1, rng:NextInteger(3, 5) do
		local h = rng:NextNumber(1.2, 2.4)
		deco(P(m, Vector3.new(0.4, h, 0.4), CFrame.new(rng:NextNumber(-1.5, 1.5), h / 2, rng:NextNumber(-1.5, 1.5)), pick(th.Leaf, rng)))
	end
end

function PROPS.tallgrass(th, rng, m)
	for i = 1, rng:NextInteger(4, 7) do
		local h = rng:NextNumber(2.5, 4.5)
		deco(P(m, Vector3.new(0.5, h, 0.5), CFrame.new(rng:NextNumber(-2, 2), h / 2, rng:NextNumber(-2, 2)), rgb(220, 190, 90)))
	end
end

---------------------------------------------------------------- ZONE PROPS (references/prop-building.md)
-- Only Part and WedgePart, Plastic with a variant (Studs / Universal / Inlet / Weld) and Neon only on small glowing pieces.
-- Organic shapes come from tilting blocks; never Ball or Cylinder. Model base at y = 0.
local SM = Enum.SurfaceType.Smooth
local function B(m, name, size, cf, color, var, wedge)
	local p = Instance.new(wedge and "WedgePart" or "Part")
	p.Anchored = true
	p.CanCollide = false
	p.Size = size
	p.CFrame = cf
	p.Color = color
	p.Material = Enum.Material.Plastic
	p.MaterialVariant = (var == false) and "" or (var or "Studs")
	p.TopSurface = SM
	p.BottomSurface = SM
	p.CastShadow = size.Magnitude > 4
	p.Name = name
	p.Parent = m
	return p
end
local function G(m, name, size, cf, color)
	local p = B(m, name, size, cf, color, false)
	p.Material = Enum.Material.Neon
	p.CastShadow = false
	return p
end
local function dirOf(yaw, pitch)
	return Vector3.new(math.cos(yaw) * math.cos(pitch), math.sin(pitch), math.sin(yaw) * math.cos(pitch))
end
-- bar from 'from' toward 'dir' (technique 4: branches, stems, bones)
local function bar(m, name, from, dir, len, t, col, var)
	local c = from + dir * (len / 2)
	B(m, name, Vector3.new(t, t, len), CFrame.lookAt(c, c + dir), col, var)
	return from + dir * len
end
-- wedge roots (technique 2): tall face against the trunk, slope outward
local function roots(m, n, r, size, col, rng, name, center)
	for i = 1, n do
		local a = (i - 1) * 2 * math.pi / n + rng:NextNumber(-0.35, 0.35)
		local dir = Vector3.new(math.cos(a), 0, math.sin(a))
		local pos = (center or Vector3.zero) + dir * (r + size.Z / 2) + Vector3.new(0, size.Y / 2, 0)
		B(m, name or "BarkDark", size, CFrame.lookAt(pos, pos + dir), col, "Studs", true)
	end
end
-- round section from 3 boxes (technique 1); different heights so the caps don't flicker
local function sect3(m, name, light, dark, a, h, cf, var)
	B(m, name, Vector3.new(a, h, a * 0.5), cf, light, var)
	B(m, name, Vector3.new(a * 0.5, h * 0.97, a), cf, light, var)
	B(m, name .. "Dark", Vector3.new(a * 0.8, h * 1.03, a * 0.8), cf, dark, var)
end
-- star tier (technique 7)
local function starTier(m, s, y, yaw, c1, c2, jx, jz)
	B(m, "Needles", Vector3.new(s, 3, s), CFrame.new(jx, y + 1.5, jz) * CFrame.Angles(0, yaw, 0), c1, "Universal")
	B(m, "NeedlesDark", Vector3.new(s - 1.5, 2.6, s - 1.5), CFrame.new(jx, y + 1.85, jz) * CFrame.Angles(0, yaw + math.rad(44), 0), c2, "Universal")
end
-- chained frond: 3 plates that reach out and droop (technique 8)
local function frond(m, name, from, yaw, pitch0, seg, w, col, droop)
	local p = from
	local pitch = pitch0
	for i = 1, 3 do
		local d = dirOf(yaw, pitch)
		local c = p + d * (seg / 2)
		B(m, name, Vector3.new(w * (1 - (i - 1) * 0.18), 0.4, seg), CFrame.lookAt(c, c + d), col)
		p = p + d * seg
		pitch -= droop
	end
	return p
end
-- blades (technique 11)
local function blades(m, name, cols, n, hMin, hMax, spread, tilt, rng, t)
	for i = 1, n do
		local h = rng:NextNumber(hMin, hMax)
		local x, z = rng:NextNumber(-spread, spread), rng:NextNumber(-spread, spread)
		B(m, name, Vector3.new(t or 0.5, h, t or 0.5), CFrame.new(x, h / 2 - 0.1, z) * CFrame.Angles(math.rad(rng:NextNumber(-tilt, tilt)), rng:NextNumber(0, 3), math.rad(rng:NextNumber(-tilt, tilt))), cols[(i % #cols) + 1], false)
	end
end
-- cluster (technique 9): overlapping blocks of different sizes, same yaw
local function cluster(m, name, cols, list, yaw, var)
	for i, e in ipairs(list) do
		B(m, name, e[1], CFrame.new(e[2]) * CFrame.Angles(0, yaw, 0), cols[((i - 1) % #cols) + 1], var)
	end
end
-- rock (technique 10)
local function rock(m, rng, c, s, moss, grass)
	local yaw = rng:NextNumber(0, math.pi)
	local r = CFrame.Angles(0, yaw, 0)
	B(m, "Rock", Vector3.new(3 * s, 4.9 * s, 3.75 * s), r * CFrame.new(-0.4 * s, 2.45 * s, 0), c[1])
	B(m, "Rock", Vector3.new(3.75 * s, 6 * s, 3 * s), r * CFrame.new(-0.4 * s, 3 * s, 0.05), c[1])
	B(m, "Rock", Vector3.new(3.75 * s, 1.9 * s, 3 * s), r * CFrame.new(-0.4 * s, 6.95 * s, 0.05), c[3] or c[1], "Studs", true)
	B(m, "RockDark", Vector3.new(3 * s, 3 * s, 3.4 * s), r * CFrame.Angles(0, -0.5, 0) * CFrame.new(1.3 * s, 1.5 * s, 2.2 * s), c[2])
	B(m, "RockDark", Vector3.new(3 * s, 1.1 * s, 3.4 * s), r * CFrame.Angles(0, -0.5, 0) * CFrame.new(1.3 * s, 3.55 * s, 2.2 * s) * CFrame.Angles(0, math.pi, 0), c[2], "Studs", true)
	B(m, "Rock", Vector3.new(2.25 * s, 1.5 * s, 1.9 * s), r * CFrame.new(-1.6 * s, 0.75 * s, -2.9 * s), c[3] or c[1])
	B(m, "RockDark", Vector3.new(1.1 * s, 0.75 * s, 1.1 * s), r * CFrame.new(2.6 * s, 0.37 * s, -1.6 * s), c[2])
	if moss then
		B(m, "Moss", Vector3.new(2.6 * s, 0.38, 2.2 * s), r * CFrame.new(-0.6 * s, 6 * s * 0.5 + 0.2, -0.9 * s) * CFrame.new(0, 0, 0), moss)
	end
	if grass then
		for i = 1, 3 do
			local a = yaw + i * 2.1
			local h = rng:NextNumber(1.1, 1.9)
			B(m, "Grass", Vector3.new(0.75, h, 0.75), CFrame.new(math.cos(a) * 3.4 * s, h / 2, math.sin(a) * 3.4 * s) * CFrame.Angles(0, a, math.rad(12)), grass)
		end
	end
end
-- shrinking, twisting stack (technique 12)
local function taperStack(m, name, cols, n, w0, h, shrink, rng, wobble)
	local y, w = 0, w0
	for i = 1, n do
		local hh = h * rng:NextNumber(0.85, 1.15)
		B(m, name, Vector3.new(w, hh, w * rng:NextNumber(0.8, 1)), CFrame.new(rng:NextNumber(-wobble, wobble), y + hh / 2, rng:NextNumber(-wobble, wobble)) * CFrame.Angles(0, rng:NextNumber(0, math.pi), 0), cols[((i - 1) % #cols) + 1])
		y += hh * 0.92
		w *= shrink
	end
	return y
end

---------------------------------------------------------------- PROP CREATION
local function makeProp(name, theme, rng)
	local m = model(name)
	PROPS[name](theme, rng, m)
	m.WorldPivot = CFrame.new()
	return m
end
MapBuilder.makeProp = makeProp

local function place(parent, name, theme, rng, cf)
	local m = makeProp(name, theme, rng)
	m:PivotTo(cf)
	m.Parent = parent
	return m
end

---------------------------------------------------------------- themes in child modules
-- A ModuleScript allows at most 200000 characters of Source, so themes go in ModuleScripts
-- that are children of this one (assets/themes/*.lua). They load in name order and register their props in PROPS.
do
	local E = { PROPS = PROPS, ZONES = ZONES, START = START, P = P, rgb = rgb, WHITE = WHITE, B = B, G = G, bar = bar, roots = roots, sect3 = sect3, cluster = cluster, rock = rock, blades = blades, dirOf = dirOf, taperStack = taperStack, starTier = starTier }
	local kids = script:GetChildren()
	table.sort(kids, function(a, b)
		return a.Name < b.Name
	end)
	for _, c in ipairs(kids) do
		if c:IsA("ModuleScript") then
			require(c)(E)
		end
	end
	for _, z in pairs(ZONES) do
		z.Big = z.Hero or z.Big -- module themes also use Hero as Big
	end
end

---------------------------------------------------------------- stalls / shops
local function stall(parent, name, text, cf, w, h, d, accent, controller)
	local m = model(name)
	local hw, hd = w / 2, d / 2
	for _, sx in ipairs({ -1, 1 }) do
		for _, sz in ipairs({ -1, 1 }) do
			P(m, Vector3.new(1, h - 2, 1), CFrame.new(sx * (hw - 0.5), (h - 2) / 2, sz * (hd - 0.5)), WOOD_DARK)
		end
	end
	P(m, Vector3.new(w, h - 2, 0.6), CFrame.new(0, (h - 2) / 2, hd - 0.3), WOOD) -- back
	P(m, Vector3.new(w - 1, 3, 1.6), CFrame.new(0, 1.5, -hd + 1.5), WOOD_LIGHT) -- counter
	P(m, Vector3.new(w - 0.6, 0.4, 2), CFrame.new(0, 3.2, -hd + 1.5), WOOD) -- counter top
	-- striped awning
	local stripes = math.max(4, math.floor(w / 1.6))
	local sw = w / stripes
	for i = 0, stripes - 1 do
		local x = -hw + sw * (i + 0.5)
		P(m, Vector3.new(sw, 0.4, d + 2), CFrame.new(x, h - 1.4, -1) * CFrame.Angles(math.rad(-12), 0, 0), i % 2 == 0 and accent or WHITE)
	end
	-- sign
	local sign = P(m, Vector3.new(w * 0.8, 2.6, 0.4), CFrame.new(0, h + 0.6, -hd + 0.5), WOOD_DARK)
	sign.Name = "Sign"
	local sg = Instance.new("SurfaceGui")
	sg.Face = F.Front
	sg.PixelsPerStud = 40
	sg.Parent = sign
	local tl = Instance.new("TextLabel")
	tl.Size = UDim2.fromScale(1, 1)
	tl.BackgroundTransparency = 1
	tl.Font = Enum.Font.FredokaOne
	tl.TextScaled = true
	tl.TextColor3 = WHITE
	tl.Text = text
	tl.Parent = sg
	Instance.new("UIStroke", tl).Thickness = 3
	if controller then
		local pad = P(m, Vector3.new(8, 10, 8), CFrame.new(0, 5, -hd - 5), WHITE, nil, { Transparency = 1, CanCollide = false, Name = "ZonePad" })
		pad:SetAttribute("UIController", controller)
		local circle = P(m, Vector3.new(0.2, 7, 7), CFrame.new(0, 0.1, -hd - 5) * CFrame.Angles(0, 0, math.rad(90)), accent, Enum.Material.Neon,
			{ Shape = Enum.PartType.Cylinder, CanCollide = false, Transparency = 0.35, Name = "ActivationCircle" })
		circle.CastShadow = false
	end
	m.WorldPivot = CFrame.new()
	m:PivotTo(cf)
	m.Parent = parent
	return m
end

---------------------------------------------------------------- PLAZA (exact copy of the reference)
local function paint(p, role)
	p:SetAttribute("Paint", role)
	return p
end

-- plaza walls: {center X, center Z, width X, length Z, dripping faces}
-- dirt from -0.5 to 26.5, layer up to 30.5 dripping inward (same as the reference)
local LOBBY_WALLS = {
	{ -150, 37.5, 50, 175, { { Vector3.new(-125, 0, -39), Vector3.new(-125, 0, 74), Vector3.new(1, 0, 0) } } }, -- left
	{ 150, 37.5, 50, 175, { { Vector3.new(125, 0, -39), Vector3.new(125, 0, 74), Vector3.new(-1, 0, 0) } } }, -- right
	{ 0, 100, 250, 50, { { Vector3.new(-125, 0, 75), Vector3.new(125, 0, 75), Vector3.new(0, 0, -1) } } }, -- back (face at Z 75)
	{ -82.5, -45, 85, 10, { { Vector3.new(-125, 0, -40), Vector3.new(-40, 0, -40), Vector3.new(0, 0, 1) }, { Vector3.new(-40, 0, -50), Vector3.new(-40, 0, -39), Vector3.new(1, 0, 0) } } }, -- front left (and its tip next to the opening)
	{ 82.5, -45, 85, 10, { { Vector3.new(40, 0, -40), Vector3.new(125, 0, -40), Vector3.new(0, 0, 1) }, { Vector3.new(40, 0, -50), Vector3.new(40, 0, -39), Vector3.new(-1, 0, 0) } } }, -- front right (and its tip next to the opening)
}

function MapBuilder.buildLobby(startKey)
	MapBuilder.ensureStuds()
	local th = START[startKey or "base"]
	local lobby = reset(workspace, "Lobby")
	lobby:SetAttribute("StartTheme", startKey or "base")
	local rng = Random.new(42)
	-- floor 250 x 3 x 140, top at Y 2.5 (X -125..125, Z -40..100)
	local ground = P(lobby, Vector3.new(250, 3, 140), CFrame.new(0, 1, 30), th.Ground, nil, { MaterialVariant = "" })
	ground.Name = "Grass"
	surf(ground, Enum.SurfaceType.Studs)
	checker(paint(ground, "Ground"))
	local walls = folder(lobby, "Walls")
	local top, bottom = C.WALL_TOP, -0.5
	for _, d in ipairs(LOBBY_WALLS) do
		local h = top - bottom
		local block, slab = cappedBlock(walls, Vector3.new(d[3], h, d[4]), Vector3.new(d[1], bottom + h / 2, d[2]), th.Dirt, th.Surface, d[5], rng, nil, C.DRIP_LOBBY)
		paint(block, "Dirt")
		paint(slab, "Surface")
	end
	for _, p in ipairs(walls:GetChildren()) do
		if p.Name == "Drip" then
			paint(p, "Surface")
		end
	end
	-- reference spawn: just one, 12x1x12 transparent at (0, 2, 0).
	-- On join, the game takes each player to the entrance of THEIR plot ("Entrance" marker).
	local sp = Instance.new("SpawnLocation")
	sp.Name = "SpawnLocation"
	sp.Anchored = true
	sp.Size = Vector3.new(12, 1, 12)
	sp.CFrame = CFrame.new(0, 2, 0)
	sp.Transparency = 1
	sp.CanCollide = false
	sp.Neutral = true
	sp.Duration = 0
	for _, c in ipairs(sp:GetChildren()) do
		if c:IsA("Decal") then
			c:Destroy()
		end
	end
	sp.Parent = lobby
	return lobby
end

-- Plaza decor for the start theme (START[start].Lobby). It goes ONLY on top of the walls (WALL_TOP):
-- the plaza floor stays empty like the reference. Everything mirrored left/right and facing the plaza.
-- Lobby = { Center = back-center prop, Back = back wall row, Sides = side walls, Front = front walls }
function MapBuilder.decorateLobby(startKey)
	local lobby = workspace:FindFirstChild("Lobby")
	if not lobby then
		return
	end
	local old = lobby:FindFirstChild("Decor")
	if old then
		old:Destroy()
	end
	local st = START[startKey or "base"]
	local spec = st and st.Lobby
	if not spec then
		return
	end
	local th = ZONES[st.Zone1 or ""] or st
	local d = Instance.new("Folder")
	d.Name = "Decor"
	local rng = Random.new(77)
	local top = C.WALL_TOP -- real top of the wall layer (measured: 30.5)
	local function put(name, x, z, yaw, s)
		local m = place(d, name, th, rng, CFrame.new(x, top, z) * CFrame.Angles(0, yaw, 0))
		if s and s ~= 1 then
			m:ScaleTo(s)
		end
	end
	if spec.Center then
		put(spec.Center, 0, 98, 0, spec.CenterScale or 1.8)
	end
	for i, name in ipairs(spec.Back or {}) do
		local x = 28 + (i - 1) * 24
		put(name, -x, 96, 0, 1.2)
		put(name, x, 96, 0, 1.2)
	end
	for i, name in ipairs(spec.Sides or {}) do
		local z = -30 + (i - 1) * 24
		local x = (i % 2 == 0) and 136 or 156
		put(name, -x, z, -math.pi / 2, 1.1)
		put(name, x, z, math.pi / 2, 1.1)
	end
	for i, name in ipairs(spec.Front or {}) do
		local x = 52 + (i - 1) * 30
		put(name, -x, -45, math.pi, 1)
		put(name, x, -45, math.pi, 1)
	end
	d.Parent = lobby
	return d
end

---------------------------------------------------------------- PLOTS (exact copy of the reference)
local function post(parent, x, z, y0)
	local p = P(parent, Vector3.new(1, 4.5, 1), CFrame.new(x, y0 + 2.25, z), rgb(165, 104, 54), nil, { CanCollide = false })
	p.Name = "DarkWood"
	surf(p, Enum.SurfaceType.Universal) -- like the reference: Studs + Universal surface
	return p
end
local function rail(parent, a, b, y)
	local l = (b - a).Magnitude
	local c = (a + b) / 2
	local p = P(parent, Vector3.new(0.5, 1, l), CFrame.lookAt(Vector3.new(c.X, y, c.Z), Vector3.new(b.X, y, b.Z)), rgb(218, 146, 63), nil,
		{ CanCollide = false, MaterialVariant = "" })
	p.Name = "LightWood"
	surf(p, Enum.SurfaceType.Universal) -- the reference rail has no MaterialVariant, only Universal
	return p
end

-- 47 x 47 fence (posts every 11.75, two rails at +2 and +3.5) with a ~11.5 entrance at the front (-Z).
-- grow = 11.75 segments the plot grows backward (+Z). The game also uses it when upgrading the fence.
function MapBuilder.buildFence(plot, grow)
	grow = math.clamp(grow or plot:GetAttribute("FenceGrow") or 0, 0, C.MAX_GROW)
	local fence = reset(plot, "Fence")
	local p = plot.Position
	local y0 = p.Y + plot.Size.Y / 2
	local extra = grow * C.GROW_SEGMENT
	local x1, x2 = p.X - 22, p.X + 22
	local zf, zb = p.Z - 22, p.Z + 21.75 + extra
	-- front with entrance
	local gap1, gap2 = p.X - 5.75, p.X + 5.75
	for _, x in ipairs({ x1, p.X - 14.25, gap1, gap2, p.X + 14.25, x2 }) do
		post(fence, x, zf, y0)
	end
	for _, h in ipairs({ 2, 3.5 }) do
		rail(fence, Vector3.new(x1 - 1.25, 0, zf), Vector3.new(gap1, 0, zf), y0 + h)
		rail(fence, Vector3.new(gap2, 0, zf), Vector3.new(x2 + 1.25, 0, zf), y0 + h)
	end
	-- sides: corners + posts every 11.75 counted from the plot center
	local zs = { zf, zb }
	for k = -1, 1 + grow do
		local z = p.Z + k * C.GROW_SEGMENT
		if z > zf + 2 and z < zb - 2 then
			table.insert(zs, z)
		end
	end
	for _, z in ipairs(zs) do
		post(fence, x1, z, y0)
		post(fence, x2, z, y0)
	end
	for _, h in ipairs({ 2, 3.5 }) do
		rail(fence, Vector3.new(x1, 0, zf - 1.5), Vector3.new(x1, 0, zb + 1.5), y0 + h)
		rail(fence, Vector3.new(x2, 0, zf - 1.5), Vector3.new(x2, 0, zb + 1.5), y0 + h)
		rail(fence, Vector3.new(x1 - 1.5, 0, zb), Vector3.new(x2 + 1.5, 0, zb), y0 + h)
	end
	for k = -1, 1 do
		post(fence, p.X + k * C.GROW_SEGMENT, zb, y0)
	end
	local ext = plot:FindFirstChild("FloorExtension")
	if extra > 0 then
		ext = ext or P(plot, Vector3.new(1, 1, 1), CFrame.new(), WHITE, nil, { Transparency = 1, CanCollide = false, CanQuery = false, Name = "FloorExtension" })
		ext.Size = Vector3.new(plot.Size.X, plot.Size.Y, extra)
		ext.CFrame = CFrame.new(p + Vector3.new(0, 0, plot.Size.Z / 2 + extra / 2))
	elseif ext then
		ext:Destroy()
	end
	return fence
end

function MapBuilder.buildPlots(startKey)
	local plots = reset(workspace, "Plots")
	plots:SetAttribute("GrowSegment", C.GROW_SEGMENT)
	plots:SetAttribute("MaxGrow", C.MAX_GROW)
	for i, x in ipairs(C.PLOT_X) do
		local idx = C.PLOT_INDEX[i]
		local cz = (x == 0) and 30 or 22.5 -- the center one sits 7.5 further back
		local base = P(plots, Vector3.new(45, 1, 45), CFrame.new(x, 2, cz), rgb(163, 162, 165), nil,
			{ Transparency = 1, CanCollide = false, MaterialVariant = "" })
		base.Name = tostring(idx)
		base:SetAttribute("PlotIndex", idx)
		base:SetAttribute("OwnerUserId", 0)
		base:SetAttribute("FenceLevel", 0)
		base:SetAttribute("FenceGrow", 0)
		folder(base, "Animals")
		folder(base, "Server")
		MapBuilder.buildFence(base, 0)
		-- plot entrance: the owner appears here (facing inward, +Z)
		local e = P(base, Vector3.new(1, 1, 1), CFrame.lookAt(base.Position + C.ENTRANCE_OFFSET, base.Position + C.ENTRANCE_OFFSET + Vector3.new(0, 0, 1)), WHITE, nil,
			{ Transparency = 1, CanCollide = false, CanQuery = false, CanTouch = false, MaterialVariant = "", Name = "Entrance" })
		e:SetAttribute("PlotIndex", idx)
	end
	MapBuilder.buildPlotTemplates(startKey)
	return plots
end

---------------------------------------------------------------- STALLS (reference measurements)
-- circleCF: circle center on the floor, facing away from the stall (the customer stands on the circle).
local function refStall(parent, name, text, circleCF, roofColor, circleColor, controller, keeper, lineColor)
	local m = model(name)
	local D, L = rgb(165, 104, 54), rgb(218, 146, 63)
	local function part(size, pos, color, extra)
		local p = P(m, size, CFrame.new(pos), color, nil, extra)
		return p
	end
	-- (local: the stall is toward +Z of the circle; the front faces -Z)
	local bz = 6.5
	for _, sx in ipairs({ -1, 1 }) do
		part(Vector3.new(1.76, 10.19, 1.57), Vector3.new(sx * 4.45, 5.1, bz + 3.9), D) -- back post
		part(Vector3.new(1.57, 7.25, 1.57), Vector3.new(sx * 4.5, 3.62, bz - 3.95), D) -- front post
		part(Vector3.new(0.78, 3.13, 7.84), Vector3.new(sx * 4.6, 1.57, bz), L) -- side counter
		part(Vector3.new(1.18, 0.78, 7.25), Vector3.new(sx * 4.6, 2.94, bz + 0.5), D) -- side board
	end
	part(Vector3.new(7.5, 3.13, 0.78), Vector3.new(0, 1.57, bz - 3.56), L) -- counter
	part(Vector3.new(8.5, 0.78, 2.55), Vector3.new(0, 2.94, bz - 2.87), D) -- counter top
	for i = 0, 6 do -- 7-stripe roof tilted 18 degrees
		local x = -4.71 + i * 1.57
		local p = P(m, Vector3.new(1.57, 0.78, 10.19), CFrame.new(x, 8.88, bz) * CFrame.Angles(math.rad(-18), 0, 0), i % 2 == 0 and roofColor or WHITE)
		p.Name = "Roof"
	end
	if keeper then -- block shopkeeper, like the reference
		local Y, B, G = rgb(245, 205, 48), rgb(13, 105, 172), rgb(164, 189, 71)
		part(Vector3.new(1, 2, 1), Vector3.new(-0.5, 0.9, bz), G)
		part(Vector3.new(1, 2, 1), Vector3.new(0.5, 0.9, bz), G)
		part(Vector3.new(2, 2, 1), Vector3.new(0, 2.9, bz), B)
		part(Vector3.new(1, 2, 1), Vector3.new(-1.5, 2.9, bz), Y)
		part(Vector3.new(1, 2, 1), Vector3.new(1.5, 2.9, bz), Y)
		part(Vector3.new(2, 1, 1), Vector3.new(0, 4.4, bz), Y)
	end
	local pad = part(Vector3.new(8.25, 12, 8.25), Vector3.new(0, 6, 0), rgb(163, 162, 165), { Transparency = 1, CanCollide = false, MaterialVariant = "" })
	pad.Name = "ZonePad"
	pad:SetAttribute("UIController", controller)
	pad:SetAttribute("CloseMargin", 3)
	local circle = P(m, Vector3.new(0.05, 8.25, 8.25), CFrame.new(0, 0.03, 0) * CFrame.Angles(0, 0, math.rad(90)), circleColor, Enum.Material.Neon,
		{ Shape = Enum.PartType.Cylinder, Transparency = 0.8, CanCollide = false, Name = "ActivationCircle" })
	circle.CastShadow = false
	for k = 0, 8 do
		local a = k * math.pi * 2 / 9
		local l = P(m, Vector3.new(0.4, 0.2, 1.21), CFrame.new(math.cos(a) * 4.1, 0.05, math.sin(a) * 4.1) * CFrame.Angles(0, -a, 0), lineColor or circleColor, Enum.Material.Neon,
			{ CanCollide = false, Name = "Line" })
		l.CastShadow = false
	end
	local bb = Instance.new("BillboardGui")
	-- sign like the reference: 12 x 5 studs, LuckiestGuy, 4.41 black stroke,
	-- label at 70% height; SELL in red 255,97,100
	bb.Size = UDim2.fromScale(12, 5)
	bb.AlwaysOnTop = false
	bb.Parent = m
	local tl = Instance.new("TextLabel")
	tl.Size = UDim2.fromScale(1, 0.7)
	tl.BackgroundTransparency = 1
	tl.FontFace = Font.new("rbxasset://fonts/families/LuckiestGuy.json")
	tl.TextScaled = true
	tl.TextColor3 = text == "SELL" and rgb(255, 97, 100) or WHITE
	tl.Text = text
	tl.Parent = bb
	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.new(0, 0, 0)
	stroke.Thickness = 4.41
	stroke.Parent = tl
	m.WorldPivot = CFrame.new()
	m:PivotTo(circleCF)
	-- sign position measured on the reference: centered above the stall roof
	-- (circle + (0, 11.8, -3.65) in world space, stall facing +Z)
	local anchor = P(m, Vector3.new(0.2, 0.2, 0.2), CFrame.new(circleCF.Position + Vector3.new(0, 11.8, -3.65)), WHITE, nil,
		{ Transparency = 1, CanCollide = false, CanQuery = false, CanTouch = false, Name = "SignAnchor" })
	bb.Adornee = anchor
	m.Parent = parent
	return m
end
MapBuilder.refStall = refStall

-- Personal templates (ReplicatedStorage.PlotTemplates), like the reference:
-- PersonalShop (food shop) and TrainingSpot (training bar). They are not in the map;
-- the game places them in front of the plot when the owner joins. PlotOffset attribute = from the plot center.
function MapBuilder.buildPlotTemplates(startKey)
	local rs = game:GetService("ReplicatedStorage")
	local t = reset(rs, "PlotTemplates")
	-- shop: circle at +10.53, the stall to its right (+X), facing -X
	local shop = refStall(t, "PersonalShop", C.SHOPS[1], CFrame.Angles(0, math.rad(90), 0), rgb(9, 137, 207), rgb(18, 238, 212), "ShopController", false, rgb(0, 145, 255))
	shop:SetAttribute("PlotOffset", C.SHOP_OFFSET)
	-- training: 10-wide circle with a Neon stripe and an upgrade button 8.5 toward the front
	local tr = model("TrainingSpot")
	local pad = P(tr, Vector3.new(0.25, 10, 10), CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, math.rad(90)), rgb(163, 162, 165), nil,
		{ Shape = Enum.PartType.Cylinder, Transparency = 1, CanCollide = false, MaterialVariant = "", Name = "TrainingSpot" })
	for k = 0, 11 do
		local a = k * math.pi * 2 / 12
		local l = P(tr, Vector3.new(0.5, 0.25, 1.5), CFrame.new(math.cos(a) * 5, 0, math.sin(a) * 5) * CFrame.Angles(0, -a, 0), rgb(163, 162, 165), Enum.Material.Neon,
			{ CanCollide = false, Name = "Line" })
		l.CastShadow = false
	end
	P(tr, Vector3.new(0.25, 4, 4), CFrame.new(0, 0.15, -8.5) * CFrame.Angles(0, 0, math.rad(90)), rgb(91, 93, 105), nil, { Shape = Enum.PartType.Cylinder, Name = "UpgradeButton" })
	P(tr, Vector3.new(0.2, 3.5, 3.5), CFrame.new(0, 0.37, -8.5) * CFrame.Angles(0, 0, math.rad(90)), rgb(255, 179, 0), nil, { Shape = Enum.PartType.Cylinder, Name = "Top" })
	tr.WorldPivot = CFrame.new()
	tr:SetAttribute("PlotOffset", C.TRAINING_OFFSET)
	tr.Parent = t
	return t
end

---------------------------------------------------------------- SELL (fixed, shared by everyone; same spot as the reference)
function MapBuilder.buildShops(startKey)
	for _, n in ipairs({ "Shops", "SellPlace", "Leaderboards" }) do
		local o = workspace:FindFirstChild(n)
		if o then
			o:Destroy()
		end
	end
	-- circle at (53.92, 2.6, -28.49); the stall sits toward -Z (against the wall), facing +Z
	return refStall(workspace, "SellPlace", C.SHOPS[3], CFrame.new(C.SELL_CIRCLE) * CFrame.Angles(0, math.pi, 0), rgb(255, 0, 0), rgb(255, 0, 132), "SellShop", true, rgb(255, 0, 0))
end

---------------------------------------------------------------- LAUNCH LINE
function MapBuilder.buildLine(startKey)
	local th = START[startKey or "base"]
	for _, n in ipairs({ "StarterArea", "LaunchRiser" }) do
		local o = workspace:FindFirstChild(n)
		if o then
			o:Destroy()
		end
	end
	-- start strip 80 x 1 x 10 (Z -50..-40), top at 2.5, accent color
	local area = P(workspace, Vector3.new(80, 1, 10), CFrame.new(0, 2, -45), th.Accent, nil, { MaterialVariant = "" })
	area.Name = "StarterArea"
	surf(area, Enum.SurfaceType.Universal)
	checker(paint(area, "Accent"))
	-- CrossLine: invisible marker at Z -40 (transparent in the reference)
	local cross = P(area, Vector3.new(80, 0.25, 0.5), CFrame.new(0, 2.55, C.LINE_Z), rgb(248, 248, 248), Enum.Material.Neon,
		{ CanCollide = false, CanQuery = false, Transparency = 1, MaterialVariant = "" })
	cross.Name = "CrossLine"
	return area
end

---------------------------------------------------------------- ZONES
local function zoneList()
	local list = {}
	local biomes = workspace:FindFirstChild("Biomes")
	if biomes then
		for _, z in ipairs(biomes:GetChildren()) do
			if z:GetAttribute("ZoneIndex") then
				table.insert(list, z)
			end
		end
	end
	table.sort(list, function(a, b)
		return a:GetAttribute("ZoneIndex") < b:GetAttribute("ZoneIndex")
	end)
	return list
end
MapBuilder.zoneList = zoneList

function MapBuilder.lengthFor(idx)
	if C.LENGTHS[idx] then
		return C.LENGTHS[idx]
	end
	-- the reference ends at zone 19 with 1728; we keep that length
	return C.LENGTHS[#C.LENGTHS]
end

function MapBuilder.laneHalfFor(idx)
	return idx >= C.NARROW_FROM and C.LANE_HALF_NARROW or C.LANE_HALF
end

-- addZone(theme): adds the next zone. addZone(theme, n): REPLACES zone n in place
-- (same StartZ, length and floor); the end wall is only rebuilt if n is the last one.
function MapBuilder.addZone(themeKey, atIdx)
	local th = ZONES[themeKey]
	assert(th, "Unknown zone theme: " .. tostring(themeKey))
	MapBuilder.ensureStuds()
	local biomes = folder(workspace, "Biomes")
	local zones = zoneList()
	local idx = atIdx or (#zones + 1)
	local startZ
	if atIdx then
		local old = zones[atIdx]
		assert(old, "Zone does not exist: " .. tostring(atIdx))
		startZ = old:GetAttribute("StartZ")
		old:Destroy()
	else
		startZ = idx == 1 and C.START_Z or zones[#zones]:GetAttribute("EndZ")
	end
	local floorTop = C.FIRST_FLOOR - C.STEP_DROP * (idx - 1)
	local len = MapBuilder.lengthFor(idx)
	local endZ = startZ - len
	local cz = (startZ + endZ) / 2
	local rng = Random.new(idx * 1000 + 7)
	local H = MapBuilder.laneHalfFor(idx) -- half track: 40 (80 wide) or 28 (56) from zone 16
	local capStyle = idx >= C.FLAT_CAP_FROM and "flat" or nil

	local zf = Instance.new("Folder")
	zf.Name = string.format("%02d_%s", idx, th.Name)
	zf:SetAttribute("ZoneName", th.Display or th.Name) -- display name in the game
	zf:SetAttribute("ZoneIndex", idx)
	zf:SetAttribute("StartZ", startZ)
	zf:SetAttribute("EndZ", endZ)
	zf:SetAttribute("FloorY", floorTop)
	zf:SetAttribute("Theme", themeKey)
	zf:SetAttribute("Length", len)
	zf:SetAttribute("LaneWidth", H * 2)
	zf.Parent = biomes

	-- floor
	local floor = folder(zf, "FloorSegments")
	-- step at the start of the zone (like the reference): zone 1 = 80x17x10 under the start strip; the rest 80x3x10
	local prevTop = idx == 1 and (C.LOBBY_TOP - 1) or (floorTop + C.STEP_DROP - 1)
	local stepH = prevTop - (floorTop - 1)
	local step = P(zf, Vector3.new(H * 2, stepH, 10), CFrame.new(0, (floorTop - 1) + stepH / 2, startZ + 5), th.Dirt, nil, { MaterialVariant = "" })
	step.Name = "Wall"
	surf(step, Enum.SurfaceType.Universal)
	checker(step)
	local seg = len / 3
	for i = 1, 3 do
		local f = P(floor, Vector3.new(H * 2, 1, seg), CFrame.new(0, floorTop - 0.5, startZ - seg * (i - 0.5)), th.Floors[i])
		f.Name = tostring(i)
		surf(f, Enum.SurfaceType.Universal)
		checker(f, { F.Top, F.Front })
		if th.Cracks then
			for k = 1, math.floor(seg / 14) do
				local c = P(floor, Vector3.new(rng:NextNumber(6, 18), 0.1, 0.6), CFrame.new(rng:NextNumber(-(H - 6), H - 6), floorTop + 0.02, startZ - seg * (i - 1) - rng:NextNumber(3, seg - 3)) * CFrame.Angles(0, rng:NextNumber(0, 3), 0), th.Lava, Enum.Material.Neon, { CanCollide = false, CanQuery = false })
				c.Name = "Crack"
				c.CastShadow = false
			end
		end
	end
	for i = 1, 2 do
		-- reference line: 80 x 0.25 x 1, Neon, centered 0.125 above the floor
		local l = P(floor, Vector3.new(H * 2, 0.25, 1), CFrame.new(0, floorTop + 0.125, startZ - seg * i), rgb(173, 173, 173), Enum.Material.Neon, { Transparency = 0.6, CanCollide = false, CanQuery = false })
		l.Name = "SubZoneLine"
	end

	-- terraces
	local walls = folder(zf, "WallSegments")
	local lowTop = floorTop + C.LOW_TOP
	local highTop = floorTop + C.HIGH_TOP
	-- like the reference: 24-long segments (7 per 168), each with its wall and layer
	local nSeg = math.max(1, math.floor(len / C.SEGMENT + 0.5))
	local segLen = len / nSeg
	for k = 0, nSeg - 1 do
		local z1 = startZ - k * segLen
		local z2 = z1 - segLen
		local zc = (z1 + z2) / 2
		for _, s in ipairs({ -1, 1 }) do
			local seg = Instance.new("Model")
			seg.Name = "Segment"
			local laneFace = s == 1 and F.Left or F.Right
			local bottom = floorTop - 1 -- in the reference terraces start at floor level
			local lowH = lowTop - bottom
			-- low terrace: 30 wide next to the track (X 40..70, or 28..58 from zone 16)
			cappedBlock(seg, Vector3.new(30, lowH, segLen), Vector3.new(s * (H + 15), bottom + lowH / 2, zc), th.Dirt, th.Cap,
				{ { Vector3.new(s * H, 0, z1), Vector3.new(s * H, 0, z2), Vector3.new(-s, 0, 0) } }, rng, { laneFace, F.Front }, C.DRIP_ZONE, capStyle)
			local highH = highTop - bottom
			-- high terrace: 105 wide (X 70..175, or 58..163 from zone 16)
			cappedBlock(seg, Vector3.new(105, highH, segLen), Vector3.new(s * (H + 82.5), bottom + highH / 2, zc), th.Dirt, th.Cap,
				{ { Vector3.new(s * (H + 30), 0, z1), Vector3.new(s * (H + 30), 0, z2), Vector3.new(-s, 0, 0) } }, rng, { laneFace, F.Front }, C.DRIP_ZONE, capStyle)
			seg.Parent = walls
		end
	end

	-- decoration: recipe measured on the reference (references/reference-decoration.md)
	-- per 168 of length: track 29 (hero 4, mid 10, edge grass 9, unique 6), low 13 (hero 4, mid 9),
	-- high 10 (hero 8, big rocks 2) = ~52, split ~55/25/20 %. The track center (|x| < 19) stays empty.
	-- Models already come at their real size (references/prop-building.md); here the scale only varies a little.
	local props = folder(zf, th.Name .. "Props")
	-- orderly placement: each prop measures its footprint (XZ radius) and is only placed where it doesn't overlap another
	-- and fits fully inside its band (track |x| 19..39, low 41..69, high 71..175). If it doesn't fit, it is dropped.
	local placed = {}
	local function fits(x, z, r)
		for _, q in ipairs(placed) do
			local need = (r + q[3]) * 0.85
			if (x - q[1]) ^ 2 + (z - q[2]) ^ 2 < need * need then
				return false
			end
		end
		return true
	end
	local function put(name, y, scale, gen, yaw)
		yaw = yaw or rng:NextNumber(0, math.pi * 2)
		local m = place(props, name, th, rng, CFrame.new(0, y, 0) * CFrame.Angles(0, yaw, 0))
		if scale ~= 1 then
			m:ScaleTo(scale)
		end
		local bb, sz = m:GetBoundingBox()
		local off = bb.Position - m:GetPivot().Position
		local r = math.max(sz.X, sz.Z) / 2
		for _ = 1, 16 do
			local x, z = gen(r)
			if fits(x + off.X, z + off.Z, r) then
				m:PivotTo(CFrame.new(x, y, z) * CFrame.Angles(0, yaw, 0))
				table.insert(placed, { x + off.X, z + off.Z, r })
				return m
			end
		end
		m:Destroy()
	end
	-- x inside [a1, a2] (band edge) without the footprint sticking out
	local function clampX(x, r, a1, a2)
		if a1 + r > a2 - r then
			return (a1 + a2) / 2
		end
		return math.clamp(x, a1 + r, a2 - r)
	end
	-- the launched object travels toward -Z with the camera behind: characters and attractions face +Z
	-- (toward the arriving player), turned 'a' radians toward the track center
	local function faceIncoming(side, a)
		return math.pi - side * a
	end
	-- props that face the player (characters): ZONES[theme].FaceLane
	local face = {}
	for _, nm in ipairs(th.FaceLane or {}) do
		face[nm] = true
	end
	-- half and half: alternates side (left/right) and spreads along in segments, so both sides stay even
	local function band(list, count, x1, x2, y, s1, s2, margin, a1, a2)
		local first = rng:NextNumber() < 0.5 and -1 or 1
		local slots = math.ceil(count / 2)
		local slotLen = (len - margin * 2) / slots
		local name
		for i = 1, count do
			local side = (i % 2 == 0) and -first or first
			local z0 = startZ - margin - math.floor((i - 1) / 2) * slotLen
			-- the same prop type for each left/right pair: both sides get the same
			if i % 2 == 1 then
				name = pick(list, rng)
			end
			local yaw = face[name] and faceIncoming(side, math.rad(rng:NextNumber(25, 45))) or nil
			put(name, y, rng:NextNumber(s1, s2), function(r)
				local z = z0 - rng:NextNumber(-0.2, 1.2) * slotLen
				return side * clampX(rng:NextNumber(x1, x2), r, a1, a2), math.clamp(z, endZ + margin + r * 0.5, startZ - margin - r * 0.5)
			end, yaw)
		end
	end
	local k = len / 168
	local function n(v)
		return math.max(1, math.floor(v * k + 0.5))
	end
	local hero, mid, edge = th.Hero or th.Big, th.Mid, th.Edge or th.Small
	-- unique pieces first (big things take their spot): spread along, alternating side
	local uniq = th.Unique or {}
	if #uniq > 0 then
		local nu = n(6)
		local order = table.clone(uniq)
		for i = #order, 2, -1 do
			local j = rng:NextInteger(1, i)
			order[i], order[j] = order[j], order[i]
		end
		for i = 1, nu do
			local zc = startZ - (i - 0.5) * len / nu
			-- on the second pass through the list each unique switches side (otherwise it repeats the same side)
			local flip = (#order % 2 == 0) and math.floor((i - 1) / #order) or 0
			local side = ((i + flip) % 2 == 0) and 1 or -1
			put(order[((i - 1) % #order) + 1], floorTop, 1, function(r)
				return side * clampX(rng:NextNumber(H - 12, H - 8), r, 19, H - 1), zc + rng:NextNumber(-len / nu / 3, len / nu / 3)
			end, faceIncoming(side, math.rad(rng:NextNumber(45, 60)))) -- the front faces the arriving player and the track
		end
	end
	-- track (|x| 19..34)
	band(hero, n(4), H - 12, H - 6, floorTop, 0.9, 1.05, 8, 19, H - 1)
	band(mid, n(10), H - 19, H - 6, floorTop, 0.9, 1.15, 5, 19, H - 1)
	band(edge, n(9), H - 21, H - 15, floorTop, 0.9, 1.2, 3, 19, H - 1)
	-- low terrace (|x| 46..57)
	band(hero, n(4), H + 9, H + 16, lowTop, 0.95, 1.1, 8, H + 1, H + 29)
	band(mid, n(9), H + 6, H + 17, lowTop, 0.95, 1.2, 6, H + 1, H + 29)
	-- high terrace: only big things and only its first ~40 (|x| 76..110)
	band(hero, n(8), H + 36, H + 70, highTop, 1.05, 1.3, 8, H + 31, H + 135)
	band({ th.BigRock or mid[1] }, n(2), H + 36, H + 70, highTop, 1.6, 2, 8, H + 31, H + 135)
	if th.Stars then
		for i = 1, math.floor(len / 6) do
			local p = P(props, Vector3.new(0.6, 0.6, 0.6), CFrame.new(rng:NextNumber(-170, 170), highTop + rng:NextNumber(10, 60), rng:NextNumber(endZ, startZ)), rgb(255, 250, 220), Enum.Material.Neon, { CanCollide = false, CanQuery = false })
			p.CastShadow = false
			p.Name = "Star"
		end
	end

	if not atIdx or atIdx == #zones then
		MapBuilder.buildEndWall()
	end
	return zf
end

function MapBuilder.replaceZone(idx, themeKey)
	return MapBuilder.addZone(themeKey, idx)
end

---------------------------------------------------------------- END WALL
local END_STYLE = {
	volcano = function(m, th, rng, z, floorTop, topY)
		for i = 1, 7 do
			local x = -150 + (i - 1) * 50 + rng:NextNumber(-8, 8)
			local p = P(m, Vector3.new(rng:NextNumber(3, 6), topY - floorTop, 1), CFrame.new(x, (topY + floorTop) / 2, z + 0.6), th.Lava, Enum.Material.Neon, { CanCollide = false })
			p.CastShadow = false
		end
	end,
}

function MapBuilder.buildEndWall()
	local old = workspace:FindFirstChild("EndWall")
	if old then
		old:Destroy()
	end
	local zones = zoneList()
	if #zones == 0 then
		return
	end
	local last = zones[#zones]
	local key = last:GetAttribute("Theme")
	local th = ZONES[key]
	local z = last:GetAttribute("EndZ")
	local floorTop = last:GetAttribute("FloorY")
	local topY = floorTop + C.HIGH_TOP + 12
	local m = model("EndWall")
	m:SetAttribute("Theme", key)
	local rng = Random.new(999)
	local h = topY - (floorTop - 1)
	local wall, cap = cappedBlock(m, Vector3.new(350, h + C.CAP, 12), Vector3.new(0, (floorTop - 1) + (h + C.CAP) / 2, z - 6), th.Dirt, th.Cap,
		{ { Vector3.new(-175, 0, z), Vector3.new(175, 0, z), Vector3.new(0, 0, 1) } }, rng, { F.Back, F.Top }, C.DRIP_LOBBY)
	local style = END_STYLE[key]
	if style then
		style(m, th, rng, z, floorTop, topY)
	else
		-- default: a row of the theme's big props on top of the wall and in front
		for i = 1, 9 do
			place(m, pick(th.Big, rng), th, rng, CFrame.new(-160 + (i - 1) * 40, topY + C.CAP, z - 6))
		end
	end
	m.Parent = workspace
	return m
end

---------------------------------------------------------------- START THEME
function MapBuilder.setStartTheme(startKey)
	local th = START[startKey]
	assert(th, "Unknown start theme: " .. tostring(startKey))
	for _, root in ipairs({ workspace:FindFirstChild("Lobby"), workspace:FindFirstChild("Plots"), workspace:FindFirstChild("StarterArea"), workspace:FindFirstChild("Biomes") }) do
		if root then
			local list = root:GetDescendants()
			table.insert(list, root)
			for _, p in ipairs(list) do
				local role = p:IsA("BasePart") and p:GetAttribute("Paint")
				if role and th[role] then
					p.Color = th[role]
					for _, t in ipairs(p:GetChildren()) do
						if t:IsA("Texture") then
							t.Color3 = checkerTint(p.Color)
						end
					end
				end
			end
		end
	end
	workspace.Lobby:SetAttribute("StartTheme", startKey)
	-- the start strip takes the start's accent even if it was created without the Paint mark
	local area = workspace:FindFirstChild("StarterArea")
	if area and area:IsA("BasePart") then
		area:SetAttribute("Paint", "Accent")
		area.Color = th.Accent
		for _, t in ipairs(area:GetChildren()) do
			if t:IsA("Texture") then
				t.Color3 = checkerTint(area.Color)
			end
		end
	end
	-- start decor on top of the plaza walls
	MapBuilder.decorateLobby(startKey)
	-- zone 1 goes with the start: if it is different, it is replaced in place (other zones untouched)
	-- (PlotTemplates are not rebuilt: the game may have changed them)
	local zones = zoneList()
	if th.Zone1 and zones[1] and zones[1]:GetAttribute("Theme") ~= th.Zone1 then
		MapBuilder.replaceZone(1, th.Zone1)
	end
end

---------------------------------------------------------------- lighting
-- Reference lighting (measured values). No global shadows: that is why the map looks
-- flat and bright, with no dark patches from fences, walls or props.
function MapBuilder.applyLighting()
	local L = game:GetService("Lighting")
	pcall(function()
		L.Technology = Enum.Technology.Future
	end)
	L.GlobalShadows = false
	pcall(function()
		L.LightingStyle = Enum.LightingStyle.Soft
		L.PrioritizeLightingQuality = true
	end)
	L.Ambient = Color3.fromRGB(185, 185, 185)
	L.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
	L.Brightness = 3
	L.ColorShift_Bottom = Color3.new(0, 0, 0)
	L.ColorShift_Top = Color3.new(0, 0, 0)
	L.EnvironmentDiffuseScale = 1
	L.EnvironmentSpecularScale = 0.3
	L.ShadowSoftness = 0.2
	L.ClockTime = 12
	L.GeographicLatitude = 0
	L.ExposureCompensation = 0
	L.FogColor = Color3.fromRGB(192, 192, 192)
	L.FogStart = 0
	L.FogEnd = 100000
	local function one(class, name)
		for _, c in ipairs(L:GetChildren()) do
			if c:IsA(class) then
				c:Destroy()
			end
		end
		local o = Instance.new(class)
		o.Name = name
		o.Parent = L
		return o
	end
	local sky = one("Sky", "Sky")
	local id = "http://www.roblox.com/asset/?id="
	sky.SkyboxBk = id .. "10930707221"
	sky.SkyboxDn = id .. "10930708281"
	sky.SkyboxFt = id .. "10930708925"
	sky.SkyboxLf = id .. "10930709518"
	sky.SkyboxRt = id .. "10930710052"
	sky.SkyboxUp = id .. "10930710574"
	sky.SunAngularSize = 21
	sky.MoonAngularSize = 11
	sky.StarCount = 3000
	local atm = one("Atmosphere", "Atmosphere")
	atm.Density = 0.25
	atm.Offset = 1
	atm.Color = Color3.new(0, 1, 1)
	atm.Decay = Color3.new(0, 1, 1)
	atm.Glare = 0
	atm.Haze = 0
	local rays = one("SunRaysEffect", "SunRays")
	rays.Intensity = 0.01
	rays.Spread = 0.1
	local cc = one("ColorCorrectionEffect", "ColorCorrection")
	cc.Brightness = 0
	cc.Contrast = 0.05
	cc.Saturation = 0.15
	cc.TintColor = Color3.new(1, 1, 1)
	local bloom = one("BloomEffect", "Bloom")
	bloom.Intensity = 1
	bloom.Size = 24
	bloom.Threshold = 2
end

---------------------------------------------------------------- everything together
function MapBuilder.buildAll(startKey, zoneThemes)
	MapBuilder.applyLighting()
	MapBuilder.buildLobby(startKey)
	MapBuilder.buildPlots(startKey)
	MapBuilder.buildShops(startKey)
	MapBuilder.buildLine(startKey)
	MapBuilder.decorateLobby(startKey)
	local b = workspace:FindFirstChild("Biomes")
	if b then
		b:Destroy()
	end
	zoneThemes = table.clone(zoneThemes)
	local st = START[startKey or "base"]
	if st and st.Zone1 then
		zoneThemes[1] = st.Zone1 -- zone 1 always goes with the start
	end
	for _, k in ipairs(zoneThemes) do
		MapBuilder.addZone(k)
		task.wait()
	end
end

return MapBuilder

-- ModuleScript: ReplicatedStorage.LaunchLine.LaunchConfig
-- Shared (server and client) configuration of the launch line.
-- Genre reference values: see the skill's references/economy.md.

local LaunchConfig = {
	-- Map
	LineName = "StarterArea", -- Start strip Part; must have a child Part "CrossLine"
	ZonesFolder = "Biomes", -- folder with one subfolder per zone (attributes ZoneIndex, StartZ, EndZ, FloorY)
	SubZones = 3,

	-- Power
	BasePower = 18, -- studs at level 1
	PowerPerLevel = 5, -- studs per level
	FirstThrowDistance = 55, -- the very first launch always lands here (zone 1)

	-- Accuracy meter (the server computes it from time, the client only draws it)
	MeterBonus = 20, -- extra studs with a full meter
	MeterSpeed = 0.55, -- full back-and-forth cycles per second
	MeterTimeout = 6, -- if the player doesn't tap, it launches by itself
	Ratings = {
		{ Min = 0.92, Text = "PERFECT!", Color = Color3.fromRGB(120, 255, 120) },
		{ Min = 0.72, Text = "GREAT!", Color = Color3.fromRGB(190, 255, 90) },
		{ Min = 0.45, Text = "GOOD", Color = Color3.fromRGB(255, 220, 80) },
		{ Min = 0, Text = "BAD", Color = Color3.fromRGB(255, 90, 90) },
	},

	-- Launch
	Cooldown = 1.5,
	LateralSpread = 12, -- sideways spread (studs)
	EdgeMargin = 8, -- minimum distance from track and zone edges
	Flight = { Base = 1.6, Exponent = 0.585, Max = 6, RefDistance = 55, ApexFactor = 0.25, ApexMin = 12, ApexMax = 60 },
	ReturnDelay = 1.2, -- seconds watching the landing before returning
	ThrowAnimationId = "", -- optional: "rbxassetid://..." character throw animation
	ProjectileName = "Projectile", -- optional: Model or Part in ReplicatedStorage.LaunchLine that gets launched
}

-- 0..1 meter shaped like a triangle wave (goes up and down).
function LaunchConfig.MeterAt(elapsed: number): number
	local x = (math.max(elapsed, 0) * LaunchConfig.MeterSpeed * 2) % 2
	return 1 - math.abs(x - 1)
end

function LaunchConfig.RatingFor(meter: number)
	for _, r in ipairs(LaunchConfig.Ratings) do
		if meter >= r.Min then
			return r
		end
	end
	return LaunchConfig.Ratings[#LaunchConfig.Ratings]
end

function LaunchConfig.PowerForLevel(level: number?): number
	return LaunchConfig.BasePower + LaunchConfig.PowerPerLevel * (math.max(level or 1, 1) - 1)
end

function LaunchConfig.FlightTime(distance: number): number
	local f = LaunchConfig.Flight
	return math.min(f.Base * (math.max(distance, 1) / f.RefDistance) ^ f.Exponent, f.Max)
end

function LaunchConfig.ApexHeight(distance: number): number
	local f = LaunchConfig.Flight
	return math.clamp(distance * f.ApexFactor, f.ApexMin, f.ApexMax)
end

-- Position on the parabola at time t (0..duration).
function LaunchConfig.PositionAt(start: Vector3, target: Vector3, duration: number, apex: number, t: number): Vector3
	local a = math.clamp(t / math.max(duration, 0.05), 0, 1)
	return start:Lerp(target, a) + Vector3.new(0, 4 * apex * a * (1 - a), 0)
end

return LaunchConfig

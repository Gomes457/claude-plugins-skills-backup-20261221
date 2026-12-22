-- Script: ServerScriptService.LaunchLineServer
-- Validates and computes every launch on the server (the client does not decide the distance).
--
-- What it reads from the player (set it from your data system):
--   player:GetAttribute("Level")        level (power = BasePower + PowerPerLevel * (Level-1))
--   player:GetAttribute("ThrowPower")   optional: chosen power (capped at the level's power)
--   player:GetAttribute("LaunchCount")  launches done (0/nil = first launch); this script increments it
--
-- To give rewards, connect to this script's "Landed" BindableEvent:
--   game.ServerScriptService.LaunchLineServer.Landed.Event:Connect(function(player, result) ... end)
--   result = { Distance, Meter, Rating, Landing (Vector3), ZoneIndex, SubZone, Depth, FlightTime, First }

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local folder = ReplicatedStorage:WaitForChild("LaunchLine")
local Config = require(folder:WaitForChild("LaunchConfig"))

local remotes = folder:FindFirstChild("Remotes")
if not remotes then
	remotes = Instance.new("Folder")
	remotes.Name = "Remotes"
	remotes.Parent = folder
end

local function remote(className: string, name: string)
	local r = remotes:FindFirstChild(name)
	if not r then
		r = Instance.new(className)
		r.Name = name
		r.Parent = remotes
	end
	return r
end

local StartRF = remote("RemoteFunction", "Start")
local ResolveRF = remote("RemoteFunction", "Resolve")
local FinishedRE = remote("RemoteEvent", "Finished")

local Landed = script:FindFirstChild("Landed")
if not Landed then
	Landed = Instance.new("BindableEvent")
	Landed.Name = "Landed"
	Landed.Parent = script
end

local sessions = {} -- player -> { Start, Power, Result }
local lastLaunch = {} -- player -> os.clock()

local function getLine()
	local area = workspace:FindFirstChild(Config.LineName, true)
	local cross = area and area:FindFirstChild("CrossLine")
	return area, cross
end

-- Zones: subfolders of ZonesFolder with attributes StartZ (plaza side), EndZ (far side) and FloorY.
local function getZones()
	local list = {}
	local zf = workspace:FindFirstChild(Config.ZonesFolder, true)
	if not zf then
		return list
	end
	for _, z in ipairs(zf:GetChildren()) do
		local s, e = z:GetAttribute("StartZ"), z:GetAttribute("EndZ")
		if typeof(s) == "number" and typeof(e) == "number" then
			table.insert(list, {
				Index = z:GetAttribute("ZoneIndex") or (#list + 1),
				StartZ = math.max(s, e),
				EndZ = math.min(s, e),
				FloorY = z:GetAttribute("FloorY") or 0,
			})
		end
	end
	table.sort(list, function(a, b)
		return a.Index < b.Index
	end)
	return list
end

local function playerPower(player: Player): number
	local maxPower = Config.PowerForLevel(player:GetAttribute("Level"))
	local chosen = player:GetAttribute("ThrowPower")
	if typeof(chosen) == "number" and chosen > 0 then
		return math.clamp(chosen, Config.BasePower, maxPower)
	end
	return maxPower
end

local function nearLine(player: Player): boolean
	local area, cross = getLine()
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not (area and cross and hrp) then
		return false
	end
	local p = hrp.Position
	return math.abs(p.Z - cross.Position.Z) <= 15 and math.abs(p.X - area.Position.X) <= area.Size.X / 2 + 4
end

StartRF.OnServerInvoke = function(player: Player)
	if sessions[player] then
		return { Ok = false, Reason = "Busy" }
	end
	if lastLaunch[player] and os.clock() - lastLaunch[player] < Config.Cooldown then
		return { Ok = false, Reason = "Cooldown" }
	end
	if not nearLine(player) then
		return { Ok = false, Reason = "NotAtLine" }
	end
	local now = workspace:GetServerTimeNow()
	sessions[player] = { Start = now, Power = playerPower(player) }
	player:SetAttribute("Launching", true)
	return { Ok = true, StartTime = now, Power = math.floor(sessions[player].Power) }
end

ResolveRF.OnServerInvoke = function(player: Player)
	local s = sessions[player]
	if not s or s.Result then
		return { Ok = false, Reason = "NoLaunch" }
	end
	local area, cross = getLine()
	if not (area and cross) then
		return { Ok = false, Reason = "NoLine" }
	end

	-- the meter is decided by server time, not the client
	local elapsed = math.min(workspace:GetServerTimeNow() - s.Start, Config.MeterTimeout)
	local meter = Config.MeterAt(elapsed)
	local rating = Config.RatingFor(meter)

	local count = player:GetAttribute("LaunchCount") or 0
	local first = count == 0
	local distance = first and Config.FirstThrowDistance or (s.Power + meter * Config.MeterBonus)

	-- landing point
	local lineZ = cross.Position.Z
	local halfX = area.Size.X / 2 - Config.EdgeMargin
	local x = area.Position.X + math.clamp((math.random() * 2 - 1) * Config.LateralSpread, -halfX, halfX)
	local z = lineZ - distance
	local y = area.Position.Y + area.Size.Y / 2
	local zoneIndex, subZone, depth = 0, 0, 0

	local zones = getZones()
	if #zones > 0 then
		local firstZone, lastZone = zones[1], zones[#zones]
		z = math.clamp(z, lastZone.EndZ + Config.EdgeMargin, firstZone.StartZ - Config.EdgeMargin)
		for _, zone in ipairs(zones) do
			if z <= zone.StartZ and z >= zone.EndZ then
				z = math.clamp(z, zone.EndZ + 2, zone.StartZ - 2)
				zoneIndex = zone.Index
				y = zone.FloorY
				depth = (zone.StartZ - z) / math.max(zone.StartZ - zone.EndZ, 1)
				subZone = math.clamp(math.floor(depth * Config.SubZones) + 1, 1, Config.SubZones)
				break
			end
		end
	end

	local result = {
		Ok = true,
		Distance = lineZ - z,
		Meter = meter,
		Rating = rating.Text,
		Landing = Vector3.new(x, y, z),
		ZoneIndex = zoneIndex,
		SubZone = subZone,
		Depth = depth,
		FlightTime = Config.FlightTime(lineZ - z),
		First = first,
	}
	s.Result = result
	player:SetAttribute("LaunchCount", count + 1)
	lastLaunch[player] = os.clock()

	task.delay(result.FlightTime, function()
		if player.Parent then
			Landed:Fire(player, result)
		end
	end)
	return result
end

FinishedRE.OnServerEvent:Connect(function(player: Player)
	sessions[player] = nil
	player:SetAttribute("Launching", false)
end)

-- if it gets stuck (client closed, error), it frees itself
task.spawn(function()
	while true do
		task.wait(5)
		local now = workspace:GetServerTimeNow()
		for player, s in pairs(sessions) do
			if now - s.Start > Config.MeterTimeout + Config.Flight.Max + 15 then
				sessions[player] = nil
				if player.Parent then
					player:SetAttribute("Launching", false)
				end
			end
		end
	end
end)

Players.PlayerRemoving:Connect(function(player)
	sessions[player] = nil
	lastLaunch[player] = nil
end)

-- Script: ServerScriptService.PlotService
-- EXAMPLE (not part of the skill's map). Assigns a plot to each player on join (max 5),
-- takes them to their plot entrance every time they spawn (like the reference: central spawn + teleport),
-- shows others a non-interactive copy of their personal shops
-- and grows the fence when the plot's FenceGrow attribute changes.
-- To upgrade the fence from another script: plot:SetAttribute("FenceGrow", n)  (0..MaxGrow)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

local plotsFolder = workspace:WaitForChild("Plots")
local templates = ReplicatedStorage:WaitForChild("PlotTemplates")
local MapBuilder = require(ServerStorage:WaitForChild("MapTools"):WaitForChild("MapBuilder"))

local ORDER = { 1, 2, 3, 4, 5 } -- 1..4 on the sides of the center, 5 at the end, like on the plaza

local function getPlot(i)
	return plotsFolder:FindFirstChild(tostring(i))
end

local function plotOf(player)
	for _, plot in ipairs(plotsFolder:GetChildren()) do
		if plot:GetAttribute("OwnerUserId") == player.UserId then
			return plot
		end
	end
end

local function buildShared(plot, player)
	local server = plot:FindFirstChild("Server")
	local old = server:FindFirstChild("SharedPlotProps")
	if old then
		old:Destroy()
	end
	if not player then
		return
	end
	local f = Instance.new("Folder")
	f.Name = "SharedPlotProps"
	f:SetAttribute("OwnerUserId", player.UserId)
	for _, t in ipairs(templates:GetChildren()) do
		local offset = t:GetAttribute("PlotOffset")
		if offset then
			local c = t:Clone()
			c:PivotTo(CFrame.new(plot.Position + offset) * t:GetPivot().Rotation)
			local pad = c:FindFirstChild("ZonePad", true)
			if pad then
				pad:Destroy()
			end
			for _, p in ipairs(c:GetDescendants()) do
				if p:IsA("BasePart") then
					p.Anchored = true
					p.CanTouch = false
				end
			end
			c.Parent = f
		end
	end
	f.Parent = server
end

local function clearPlot(plot)
	plot:SetAttribute("OwnerUserId", 0)
	plot:SetAttribute("FenceLevel", 0)
	plot:SetAttribute("FenceGrow", 0)
	for _, name in ipairs({ "Animals", "Server" }) do
		local f = plot:FindFirstChild(name)
		if f then
			f:ClearAllChildren()
		end
	end
end

local function assign(player)
	if plotOf(player) then
		return
	end
	for _, i in ipairs(ORDER) do
		local plot = getPlot(i)
		if plot and (plot:GetAttribute("OwnerUserId") or 0) == 0 then
			plot:SetAttribute("OwnerUserId", player.UserId)
			player:SetAttribute("PlotIndex", i)
			buildShared(plot, player)
			local function toEntrance(char)
				local e = plot:FindFirstChild("Entrance")
				if not e then
					return
				end
				char:WaitForChild("HumanoidRootPart", 10)
				task.wait()
				if char.Parent and plot:GetAttribute("OwnerUserId") == player.UserId then
					char:PivotTo(e.CFrame)
				end
			end
			player.CharacterAdded:Connect(toEntrance)
			if player.Character then
				task.spawn(toEntrance, player.Character)
			end
			return plot
		end
	end
	warn("[PlotService] No free plot for " .. player.Name)
end

for _, plot in ipairs(plotsFolder:GetChildren()) do
	if plot:IsA("BasePart") then
		plot:GetAttributeChangedSignal("FenceGrow"):Connect(function()
			MapBuilder.buildFence(plot, plot:GetAttribute("FenceGrow"))
		end)
	end
end

Players.PlayerAdded:Connect(assign)
for _, p in ipairs(Players:GetPlayers()) do
	task.spawn(assign, p)
end

Players.PlayerRemoving:Connect(function(player)
	local plot = plotOf(player)
	if plot then
		clearPlot(plot)
	end
end)

-- LocalScript: StarterPlayer.StarterPlayerScripts.PlotPropsClient
-- When the server assigns the player a plot, it places ONLY on their screen
-- the interactive personal shops (SHOP, WEAPONS) with their animated circle,
-- and removes its shared copy (that one is what other players see).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local plotsFolder = workspace:WaitForChild("Plots")
local templates = ReplicatedStorage:WaitForChild("PlotTemplates")

local localFolder
local sharedConn

local function pulse(circle)
	task.spawn(function()
		local info = TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		while circle.Parent do
			TweenService:Create(circle, info, { Transparency = 0.55 }):Play()
			task.wait(1.2)
			TweenService:Create(circle, info, { Transparency = 0.85 }):Play()
			task.wait(1.2)
		end
	end)
end

local function clear()
	if localFolder then
		localFolder:Destroy()
		localFolder = nil
	end
	if sharedConn then
		sharedConn:Disconnect()
		sharedConn = nil
	end
end

local function build(plot)
	clear()
	localFolder = Instance.new("Folder")
	localFolder.Name = "LocalPlotProps"
	localFolder:SetAttribute("PlotIndex", plot:GetAttribute("PlotIndex"))
	for _, t in ipairs(templates:GetChildren()) do
		local offset = t:GetAttribute("PlotOffset")
		if offset then
			local c = t:Clone()
			c:PivotTo(CFrame.new(plot.Position + offset) * t:GetPivot().Rotation)
			for _, p in ipairs(c:GetDescendants()) do
				if p:IsA("BasePart") then
					p.Anchored = true
				end
			end
			local circle = c:FindFirstChild("ActivationCircle", true)
			if circle then
				circle.CanCollide = false
				pulse(circle)
			end
			c.Parent = localFolder
		end
	end
	localFolder.Parent = workspace
	-- the shared copy of MY plot is not needed on my screen
	local server = plot:WaitForChild("Server")
	local function hide(child)
		if child.Name == "SharedPlotProps" then
			task.defer(child.Destroy, child)
		end
	end
	for _, c in ipairs(server:GetChildren()) do
		hide(c)
	end
	sharedConn = server.ChildAdded:Connect(hide)
end

local current
local function check(plot)
	if plot:GetAttribute("OwnerUserId") == player.UserId then
		if current ~= plot then
			current = plot
			build(plot)
		end
	elseif current == plot then
		current = nil
		clear()
	end
end

-- with StreamingEnabled plots may arrive later: also listen to ChildAdded
local function watch(plot)
	if not plot:IsA("BasePart") then
		return
	end
	check(plot)
	plot:GetAttributeChangedSignal("OwnerUserId"):Connect(function()
		check(plot)
	end)
end
plotsFolder.ChildAdded:Connect(watch)
for _, plot in ipairs(plotsFolder:GetChildren()) do
	watch(plot)
end

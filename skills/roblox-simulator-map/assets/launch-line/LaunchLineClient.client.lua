-- LocalScript: StarterPlayer.StarterPlayerScripts.LaunchLineClient
-- If the player crosses the CrossLine inside the start strip, the launch begins:
-- freezes the character, shows the meter, on tap launches the object in a parabola with the camera
-- following it, then returns the player behind the line.
-- If they cross the line outside the strip (or while waiting), it pushes them back.
--
-- Other LocalScripts can listen to: ReplicatedStorage.LaunchLine.ClientLanded.Event (result)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local folder = ReplicatedStorage:WaitForChild("LaunchLine")
local Config = require(folder:WaitForChild("LaunchConfig"))
local remotes = folder:WaitForChild("Remotes")
local StartRF = remotes:WaitForChild("Start")
local ResolveRF = remotes:WaitForChild("Resolve")
local FinishedRE = remotes:WaitForChild("Finished")

local ClientLanded = folder:FindFirstChild("ClientLanded")
if not ClientLanded then
	ClientLanded = Instance.new("BindableEvent")
	ClientLanded.Name = "ClientLanded"
	ClientLanded.Parent = folder
end

local area = workspace:WaitForChild(Config.LineName, 30) or workspace:FindFirstChild(Config.LineName, true)
local cross = area and area:WaitForChild("CrossLine", 10)
if not (area and cross) then
	warn("[LaunchLine] Could not find " .. Config.LineName .. " with its CrossLine")
	return
end
cross.CanTouch = false
local lineZ = cross.Position.Z

local busy = false
local nextAllowed = 0

local function getParts()
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	return char, hrp, hum
end

-- puts the player right behind the line, facing the track
local function placeBehindLine(hrp: BasePart, hum: Humanoid, x: number?)
	local half = area.Size.X / 2 - 2
	local px = math.clamp(x or hrp.Position.X, area.Position.X - half, area.Position.X + half)
	local py = area.Position.Y + area.Size.Y / 2 + hum.HipHeight + hrp.Size.Y / 2 + 0.1
	local p = Vector3.new(px, py, lineZ + 4)
	hrp.AssemblyLinearVelocity = Vector3.zero
	hrp.CFrame = CFrame.lookAt(p, p - Vector3.zAxis)
end

---------------------------------------------------------------- meter UI
local function buildMeter()
	local gui = Instance.new("ScreenGui")
	gui.Name = "LaunchMeter"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true

	local bar = Instance.new("Frame")
	bar.Name = "Bar"
	bar.AnchorPoint = Vector2.new(0.5, 1)
	bar.Position = UDim2.fromScale(0.5, 0.86)
	bar.Size = UDim2.fromScale(0.42, 0.045)
	bar.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
	bar.Parent = gui
	Instance.new("UICorner", bar).CornerRadius = UDim.new(0.5, 0)
	local stroke = Instance.new("UIStroke", bar)
	stroke.Thickness = 3
	stroke.Color = Color3.fromRGB(255, 255, 255)

	local grad = Instance.new("UIGradient", bar)
	grad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 90, 90)),
		ColorSequenceKeypoint.new(0.45, Color3.fromRGB(255, 220, 80)),
		ColorSequenceKeypoint.new(0.72, Color3.fromRGB(190, 255, 90)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 255, 120)),
	})

	local marker = Instance.new("Frame")
	marker.Name = "Marker"
	marker.AnchorPoint = Vector2.new(0.5, 0.5)
	marker.Position = UDim2.fromScale(0, 0.5)
	marker.Size = UDim2.new(0, 8, 1.6, 0)
	marker.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	marker.Parent = bar
	Instance.new("UICorner", marker).CornerRadius = UDim.new(0.5, 0)

	local label = Instance.new("TextLabel")
	label.Name = "Hint"
	label.AnchorPoint = Vector2.new(0.5, 1)
	label.Position = UDim2.new(0.5, 0, 0, -10)
	label.Size = UDim2.fromScale(1, 1.4)
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.FredokaOne
	label.TextScaled = true
	label.TextColor3 = Color3.new(1, 1, 1)
	label.Text = "Tap to launch!"
	label.Parent = bar
	Instance.new("UIStroke", label).Thickness = 2

	gui.Parent = player:WaitForChild("PlayerGui")
	return gui, marker, label
end

local function showRating(text: string, color: Color3)
	local gui = Instance.new("ScreenGui")
	gui.Name = "LaunchRating"
	gui.ResetOnSpawn = false
	local t = Instance.new("TextLabel")
	t.AnchorPoint = Vector2.new(0.5, 0.5)
	t.Position = UDim2.fromScale(0.5, 0.35)
	t.Size = UDim2.fromScale(0.5, 0.12)
	t.BackgroundTransparency = 1
	t.Font = Enum.Font.FredokaOne
	t.TextScaled = true
	t.Text = text
	t.TextColor3 = color
	t.Parent = gui
	Instance.new("UIStroke", t).Thickness = 3
	gui.Parent = player.PlayerGui
	TweenService:Create(t, TweenInfo.new(1.2), { TextTransparency = 1, Position = UDim2.fromScale(0.5, 0.28) }):Play()
	task.delay(1.3, function()
		gui:Destroy()
	end)
end

---------------------------------------------------------------- projectile
local function makeProjectile(): (Instance, BasePart)
	local tpl = folder:FindFirstChild(Config.ProjectileName)
	if tpl then
		local c = tpl:Clone()
		local main = c:IsA("BasePart") and c or c:FindFirstChildWhichIsA("BasePart", true)
		for _, p in ipairs(c:GetDescendants()) do
			if p:IsA("BasePart") then
				p.Anchored = true
				p.CanCollide = false
				p.CanQuery = false
			end
		end
		if c:IsA("BasePart") then
			c.Anchored = true
			c.CanCollide = false
		end
		return c, main
	end
	local ball = Instance.new("Part")
	ball.Shape = Enum.PartType.Ball
	ball.Size = Vector3.new(2, 2, 2)
	ball.Material = Enum.Material.SmoothPlastic
	ball.Color = Color3.fromRGB(255, 120, 60)
	ball.Anchored = true
	ball.CanCollide = false
	ball.CanQuery = false
	local trail0 = Instance.new("Attachment", ball)
	trail0.Position = Vector3.new(0, 0.6, 0)
	local trail1 = Instance.new("Attachment", ball)
	trail1.Position = Vector3.new(0, -0.6, 0)
	local trail = Instance.new("Trail")
	trail.Attachment0, trail.Attachment1 = trail0, trail1
	trail.Lifetime = 0.35
	trail.Color = ColorSequence.new(Color3.new(1, 1, 1))
	trail.Transparency = NumberSequence.new(0.3, 1)
	trail.Parent = ball
	return ball, ball
end

local function landingRing(pos: Vector3)
	local ring = Instance.new("Part")
	ring.Shape = Enum.PartType.Cylinder
	ring.Anchored, ring.CanCollide, ring.CanQuery = true, false, false
	ring.Material = Enum.Material.Neon
	ring.Color = Color3.new(1, 1, 1)
	ring.Size = Vector3.new(0.2, 2, 2)
	ring.CFrame = CFrame.new(pos + Vector3.new(0, 0.15, 0)) * CFrame.Angles(0, 0, math.rad(90))
	ring.Parent = workspace
	TweenService:Create(ring, TweenInfo.new(0.7), { Size = Vector3.new(0.2, 18, 18), Transparency = 1 }):Play()
	task.delay(0.8, function()
		ring:Destroy()
	end)
end

---------------------------------------------------------------- launch
local function launch()
	local char, hrp, hum = getParts()
	if not (char and hrp and hum) then
		return
	end
	busy = true
	hrp.AssemblyLinearVelocity = Vector3.zero
	hrp.Anchored = true

	local ok, start = pcall(StartRF.InvokeServer, StartRF)
	if not ok or type(start) ~= "table" or not start.Ok then
		hrp.Anchored = false
		placeBehindLine(hrp, hum)
		nextAllowed = os.clock() + 0.5
		busy = false
		return
	end

	-- meter
	local gui, marker, hint = buildMeter()
	local tapped = false
	local inputConn = UserInputService.InputBegan:Connect(function(input, processed)
		if processed then
			return
		end
		local t = input.UserInputType
		if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch
			or input.KeyCode == Enum.KeyCode.Space or input.KeyCode == Enum.KeyCode.ButtonA
			or input.KeyCode == Enum.KeyCode.ButtonR2 then
			tapped = true
		end
	end)
	local meterConn = RunService.RenderStepped:Connect(function()
		local m = Config.MeterAt(workspace:GetServerTimeNow() - start.StartTime)
		marker.Position = UDim2.fromScale(m, 0.5)
	end)
	local t0 = os.clock()
	while not tapped and os.clock() - t0 < Config.MeterTimeout do
		task.wait()
	end
	inputConn:Disconnect()
	meterConn:Disconnect()

	local okR, result = pcall(ResolveRF.InvokeServer, ResolveRF)
	gui:Destroy()
	if not okR or type(result) ~= "table" or not result.Ok then
		FinishedRE:FireServer()
		hrp.Anchored = false
		placeBehindLine(hrp, hum)
		nextAllowed = os.clock() + Config.Cooldown
		busy = false
		return
	end
	local rating = Config.RatingFor(result.Meter)
	showRating(rating.Text, rating.Color)

	-- character animation (optional)
	if Config.ThrowAnimationId ~= "" then
		local animator = hum:FindFirstChildOfClass("Animator")
		if animator then
			local anim = Instance.new("Animation")
			anim.AnimationId = Config.ThrowAnimationId
			pcall(function()
				animator:LoadAnimation(anim):Play()
			end)
		end
	end

	-- flight with the camera following
	local projectile, main = makeProjectile()
	projectile.Parent = workspace
	local startPos = hrp.Position + Vector3.new(0, 2, -2)
	local target = result.Landing
	local apex = Config.ApexHeight(result.Distance)
	local duration = result.FlightTime
	local cam = workspace.CurrentCamera
	local oldType = cam.CameraType
	cam.CameraType = Enum.CameraType.Scriptable
	local camCF = cam.CFrame
	local flyStart = os.clock()
	local flyConn
	flyConn = RunService.RenderStepped:Connect(function(dt)
		local t = os.clock() - flyStart
		local pos = Config.PositionAt(startPos, target, duration, apex, t)
		local nextPos = Config.PositionAt(startPos, target, duration, apex, t + 0.05)
		local look = (nextPos - pos).Magnitude > 0.01 and CFrame.lookAt(pos, nextPos) or CFrame.new(pos)
		if projectile:IsA("Model") then
			projectile:PivotTo(look)
		else
			main.CFrame = look
		end
		local want = CFrame.lookAt(pos + Vector3.new(0, 10, 24), pos)
		camCF = camCF:Lerp(want, math.clamp(dt * 6, 0, 1))
		cam.CFrame = camCF
	end)
	task.wait(duration)
	flyConn:Disconnect()
	landingRing(target)
	ClientLanded:Fire(result)
	task.wait(Config.ReturnDelay)

	-- return
	projectile:Destroy()
	cam.CameraType = oldType == Enum.CameraType.Scriptable and Enum.CameraType.Custom or oldType
	cam.CameraSubject = hum
	FinishedRE:FireServer()
	local _, hrp2, hum2 = getParts()
	if hrp2 and hum2 then
		hrp2.Anchored = false
		placeBehindLine(hrp2, hum2)
		hrp2.CFrame = CFrame.lookAt(hrp2.Position, hrp2.Position + Vector3.zAxis) -- back to the track
	end
	nextAllowed = os.clock() + Config.Cooldown
	busy = false
end

---------------------------------------------------------------- watch the line
RunService.Heartbeat:Connect(function()
	if busy then
		return
	end
	local _, hrp, hum = getParts()
	if not (hrp and hum) or hum.Health <= 0 or hrp.Anchored then
		return
	end
	local p = hrp.Position
	-- only acts right when crossing the line (toward -Z), not elsewhere in the map
	if p.Z >= lineZ or p.Z < lineZ - 30 then
		return
	end
	local half = area.Size / 2
	local inside = math.abs(p.X - area.Position.X) <= half.X + 0.5 and p.Y >= area.Position.Y + half.Y - 3
	if inside and os.clock() >= nextAllowed then
		task.spawn(launch)
	else
		placeBehindLine(hrp, hum)
	end
end)

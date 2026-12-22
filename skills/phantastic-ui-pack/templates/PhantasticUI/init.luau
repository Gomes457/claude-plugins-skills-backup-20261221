--[[
	Phantastic UI Pack — main module (ReplicatedStorage.PhantasticUI)

	Client:   require(ReplicatedStorage.PhantasticUI).start()
	Preview:  require(ReplicatedStorage.PhantasticUI).preview("Shop")   -- edit mode, into StarterGui

	API (returned by start/preview):
	    UI.open(name) / UI.close(name) / UI.toggle(name)   -- "Shop" | "Inventory" | "Rebirth"
	    UI.shopTab("Premium" | "Cash")
	    UI.refresh()                                        -- after changing Data
	    UI.scale()                                          -- current fit scale
	    UI.Theme, UI.Data, UI.Icons, UI.Components          -- for extending
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Theme = require(script.Theme)
local Icons = require(script.Icons)
local Data = require(script.Data)
local C = require(script.Components)

local PhantasticUI = {}
PhantasticUI.Theme = Theme
PhantasticUI.Icons = Icons
PhantasticUI.Data = Data
PhantasticUI.Components = C

local function build(parent, viewport, deviceSize)
	local gui = C.new("ScreenGui", {
		Name = "PhantasticUI",
		ResetOnSpawn = false,
		IgnoreGuiInset = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets,
		DisplayOrder = 5,
		Parent = parent,
	})
	local screen = gui
	if deviceSize then
		-- device preview: render the whole UI inside a phone/tablet-sized frame
		screen = C.new("Frame", {
			Name = "Device",
			BackgroundColor3 = Color3.fromRGB(70, 140, 220),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(deviceSize.X, deviceSize.Y),
			ClipsDescendants = true,
			Parent = gui,
		})
		C.outline(screen, 6)
		viewport = deviceSize
	end

	local UI = setmetatable({}, { __index = PhantasticUI })
	UI.screen = gui
	local windows = {}
	local fitScales = {}
	local currentScale = 1

	function UI.scale()
		return currentScale
	end
	function UI.open(name)
		for n, w in windows do
			if n ~= name and w.isOpen() then
				w.close()
			end
		end
		local w = windows[name]
		if w then
			w.refresh()
			w.open()
		end
	end
	function UI.close(name)
		if windows[name] then
			windows[name].close()
		end
	end
	function UI.toggle(name)
		local w = windows[name]
		if w and w.isOpen() then
			w.close()
		else
			UI.open(name)
		end
	end
	function UI.shopTab(tab)
		if windows.Shop then
			windows.Shop.tab(tab)
		end
	end

	local hud = require(script.HUD).build(screen, UI)
	windows.Shop = require(script.Shop).build(screen, UI)
	windows.Inventory = require(script.Inventory).build(screen, UI)
	windows.Rebirth = require(script.Rebirth).build(screen, UI)
	UI.windows = windows

	function UI.refresh()
		hud.refresh()
		for _, w in windows do
			if w.isOpen() then
				w.refresh()
			end
		end
	end

	-- one number scales everything; phones get a boost so touch targets stay >= 44px
	for _, g in hud.groups do
		table.insert(fitScales, g:FindFirstChild("FitScale"))
	end
	for _, w in windows do
		table.insert(fitScales, w.fit)
	end
	local function rescale(size)
		size = size or screen.AbsoluteSize
		if size.X < 2 then
			return
		end
		local s = math.min(size.X / Theme.Canvas.X, size.Y / Theme.Canvas.Y)
		local touch = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local hudScale = s
		if touch or size.Y < 500 then
			hudScale = math.min(s * 1.25, 1.2)
		end
		local small = touch or size.Y < 500
		if small then
			-- phones: windows fill the screen height (they cover the HUD while open)
			local w = Theme.Size.WindowSize
			currentScale = math.min(size.X / (w.X + 40), size.Y / (w.Y + 46))
		else
			currentScale = s * 0.9 -- desktop: windows sit inside the HUD frame
		end
		currentScale = math.clamp(currentScale, 0.45, 1.6)
		for _, f in fitScales do
			f.Scale = currentScale
		end
		for _, w in windows do
			w.fit.Parent.Position = UDim2.fromScale(0.5, small and 0.53 or 0.47)
		end
		for _, g in hud.groups do
			g.FitScale.Scale = math.clamp(hudScale, 0.45, 1.6)
			-- side rails: one column on desktop, 2x2 grid on short screens
			local list = g:FindFirstChildOfClass("UIListLayout")
			if g:GetAttribute("Rail") and list then
				local n = #g:GetChildren() - 2
				if small then
					list.Wraps = true
					g.Size = UDim2.fromOffset(88 * 2 + 14, 88 * 2 + 14)
					g.Position = UDim2.new(g.Position.X.Scale, g.Position.X.Offset, 0.47, 0)
				else
					list.Wraps = false
					g.Size = UDim2.fromOffset(88, n * 98)
					g.Position = UDim2.new(g.Position.X.Scale, g.Position.X.Offset, 0.46, 0)
				end
			end
		end
	end
	if viewport then
		rescale(viewport)
	else
		screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			rescale()
		end)
		task.defer(rescale)
	end

	UserInputService.InputBegan:Connect(function(input, processed)
		if not processed and input.KeyCode == Enum.KeyCode.Escape then
			for _, w in windows do
				if w.isOpen() then
					w.close()
				end
			end
		end
	end)

	UI.refresh()
	for _, w in windows do
		w.refresh()
	end
	return UI
end

function PhantasticUI.start()
	local player = Players.LocalPlayer
	assert(player, "PhantasticUI.start() must run from a LocalScript")
	return build(player:WaitForChild("PlayerGui"))
end

-- Edit-mode preview: builds into StarterGui so it shows in the Studio viewport.
-- deviceSize (optional Vector2): e.g. Vector2.new(844, 390) for a phone in landscape.
function PhantasticUI.preview(openWindow, deviceSize)
	local old = game:GetService("StarterGui"):FindFirstChild("PhantasticUI")
	if old then
		old:Destroy()
	end
	local cam = workspace.CurrentCamera
	local UI = build(game:GetService("StarterGui"), cam and cam.ViewportSize or Theme.Canvas, deviceSize)
	UI.screen:SetAttribute("Preview", true)
	if openWindow then
		local w = UI.windows[openWindow]
		w.refresh()
		w.show()
	end
	return UI
end

return PhantasticUI

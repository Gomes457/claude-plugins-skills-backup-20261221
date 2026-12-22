--[[
	Phantastic UI Pack — HUD
	Top pills, left/right tile rails, top-right utilities, currency (bottom-left),
	XP bar + hotbar (bottom-center). Every group is anchored to a screen edge and
	gets its own FitScale so the whole HUD scales from one number.
]]

local Theme = require(script.Parent.Theme)
local C = require(script.Parent.Components)
local Data = require(script.Parent.Data)

local px = C.px
local HUD = {}

local function group(screen, name, anchor, position, size, dir, gap, align)
	local f = C.new("Frame", {
		Name = name,
		BackgroundTransparency = 1,
		AnchorPoint = anchor,
		Position = position,
		Size = size,
		Parent = screen,
	})
	C.new("UIScale", { Name = "FitScale", Parent = f })
	if dir then
		C.new("UIListLayout", {
			FillDirection = dir,
			Padding = UDim.new(0, gap or 10),
			HorizontalAlignment = align or Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = f,
		})
	end
	return f
end

function HUD.build(screen, ui)
	local H = Data.HUD
	local api = { groups = {} }
	local function onTile(t)
		return function()
			if t.Opens then
				ui.toggle(t.Opens)
			end
			Data.Adapter.onHudButton(t.Name)
		end
	end

	local groups = {}
	-- top pills
	local top = #H.Top > 0 and group(screen, "HUD_Top", Vector2.new(0.5, 0), UDim2.new(0.5, 0, 0, 14), px(620, 66), Enum.FillDirection.Horizontal, 16)
	if top then table.insert(groups, top) end
	for i, t in H.Top do
		C.pill(top, {
			Name = t.Name:gsub(" ", ""),
			Text = t.Name,
			Color = t.Color,
			Size = t.Wide and px(210, 62) or px(170, 54),
			TextSize = t.Wide and 32 or 28,
			LayoutOrder = i,
			OnClick = onTile(t),
		})
	end

	-- side rails
	local left = #H.Left > 0 and group(screen, "HUD_Left", Vector2.new(0, 0.5), UDim2.new(0, 16, 0.46, 0), px(88, 400), Enum.FillDirection.Vertical, 14)
	if left then
		left:SetAttribute("Rail", true)
		table.insert(groups, left)
	end
	for i, t in H.Left do
		C.hudTile(left, { Name = t.Name, Icon = t.Icon, Color = t.Color, Badge = t.Badge, LayoutOrder = i, OnClick = onTile(t) })
	end
	local right = #H.Right > 0 and group(screen, "HUD_Right", Vector2.new(1, 0.5), UDim2.new(1, -16, 0.46, 0), px(88, 400), Enum.FillDirection.Vertical, 14)
	if right then
		right:SetAttribute("Rail", true)
		right.UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
		table.insert(groups, right)
	end
	for i, t in H.Right do
		C.hudTile(right, { Name = t.Name, Icon = t.Icon, Color = t.Color, Badge = t.Badge, LayoutOrder = i, OnClick = onTile(t) })
	end

	-- top-right utilities
	local util = #H.Utility > 0 and group(screen, "HUD_Utility", Vector2.new(1, 0), UDim2.new(1, -14, 0, 14), px(4 * 70, 66), Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Right)
	if util then table.insert(groups, util) end
	for i, t in H.Utility do
		C.hudTile(util, { Name = t.Name, Icon = t.Icon, Color = t.Color, Badge = t.Badge, Diameter = 62, TextSize = 13, LayoutOrder = i, OnClick = onTile(t) })
	end

	-- currency (bottom-left)
	local cur = group(screen, "HUD_Currency", Vector2.new(0, 1), UDim2.new(0, 18, 1, -14), px(300, 130))
	C.icon(cur, "Rebirth", { Size = px(38, 38), Position = px(0, 0) })
	local rebirths = C.label(cur, { Name = "Rebirths", Text = "", TextSize = 30, Color = "Prestige", Align = Enum.TextXAlignment.Left, Size = px(150, 38), Position = px(44, 0) })
	local row = C.new("Frame", { Name = "CashRow", BackgroundTransparency = 1, Size = px(300, 56), Position = px(0, 38), Parent = cur })
	C.new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = row })
	local cash = C.label(row, { Name = "Cash", Text = "", TextSize = 44, Color = "Money", Stroke = 3, Align = Enum.TextXAlignment.Left, Size = px(0, 54), AutoSize = Enum.AutomaticSize.X })
	cash.LayoutOrder = 1
	local plus = C.button(row, { Name = "AddCash", Text = "+", TextSize = 30, Color = "Buy", Size = px(40, 42), Radius = 20, LayoutOrder = 2, OnClick = function()
		ui.open("Shop")
		ui.shopTab("Cash")
	end })
	C.icon(cur, "Friend", { Size = px(28, 28), Position = px(0, 96) })
	local boost = C.label(cur, { Name = "Boost", Text = "", TextSize = 22, Align = Enum.TextXAlignment.Left, Size = px(260, 28), Position = px(34, 96) })

	-- XP + hotbar (bottom-center)
	local bottom = group(screen, "HUD_Bottom", Vector2.new(0.5, 1), UDim2.new(0.5, 0, 1, -10), px(9 * 54, 112))
	local _, xp = C.progress(bottom, { Name = "XPBar", Size = px(380, 30), Position = px(60, 4), Color = "XP", Radius = 14, TextSize = 18 })
	C.icon(bottom, "Star", { Size = px(58, 58), Position = px(26, -10), ZIndex = 6 })
	local level = C.label(bottom, { Name = "Level", Text = "", TextSize = 22, Size = px(58, 38), Position = px(26, 0), ZIndex = 7 })
	local slots = {}
	for i = 1, 9 do
		local key = H.Hotbar[i]
		local b = C.button(bottom, {
			Name = "Slot_" .. i,
			Color = "Gray",
			Size = px(48, 52),
			Position = px((i - 1) * 54, 56),
			Radius = 8,
			Checker = false,
			OnClick = function()
				Data.Adapter.onHotbar(i)
				api.refresh()
			end,
		})
		C.label(b.Face, { Name = "Number", Text = tostring(i), TextSize = 14, Size = px(14, 16), Position = px(3, 1), ZIndex = 8 })
		if key and key ~= "" then
			C.icon(b.Face, key, { Size = UDim2.new(1, -8, 1, -8), Position = px(4, 4), ZIndex = 6 })
		end
		slots[i] = b
	end

	function api.refresh()
		local P = Data.Player
		rebirths.Text = tostring(P.Rebirths)
		cash.Text = "$" .. Data.commas(P.Cash)
		boost.Text = "Friend Boost: +" .. tostring(P.FriendBoost) .. "%"
		level.Text = tostring(P.Level)
		xp.set(P.XP / math.max(P.XPMax, 1), string.format("%d / %d XP", P.XP, P.XPMax))
		for i, b in slots do
			b.Face.Outline.Color = (i == H.SelectedSlot) and Theme.color("Highlight") or Theme.color("Ink")
		end
	end

	table.insert(groups, cur)
	table.insert(groups, bottom)
	api.groups = groups
	return api
end

return HUD

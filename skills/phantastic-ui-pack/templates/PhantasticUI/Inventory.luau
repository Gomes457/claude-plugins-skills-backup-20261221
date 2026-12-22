--[[
	Phantastic UI Pack — Inventory window
	Category tabs, item grid (rarity rims, stack counts, equipped badges),
	detail panel with Equip/Unequip/Delete, capacity bar and Equip Best.
]]

local Theme = require(script.Parent.Theme)
local C = require(script.Parent.Components)
local Data = require(script.Parent.Data)

local px = C.px
local Inventory = {}

function Inventory.build(screen, ui)
	local I = Data.Inventory
	local window, win = C.window(screen, { Name = "Inventory", Title = I.Title, Color = "Inventory", Icon = "Items" })
	local body = win.body

	local gridPanel = C.card(body, { Name = "GridPanel", Position = px(0, 62), Size = UDim2.new(1, -292, 0, 296), Rays = false })
	local grid = C.new("ScrollingFrame", {
		Name = "Grid",
		BackgroundTransparency = 1,
		Position = px(8, 8),
		Size = UDim2.new(1, -16, 1, -16),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 6,
		ScrollBarImageColor3 = Theme.color("CardCheck"),
		ZIndex = 4,
		Parent = gridPanel,
	})
	C.new("UIPadding", { PaddingTop = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 10), Parent = grid })
	C.new("UIGridLayout", { CellSize = px(106, 122), CellPadding = UDim2.fromOffset(10, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = grid })

	local detail = C.card(body, { Name = "Detail", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 62), Size = px(280, 296), Rays = false })
	detail.AnchorPoint = Vector2.new(1, 0)
	C.rays(detail, px(240, 240)).Position = UDim2.new(0.5, 0, 0, 84)
	local dIcon = C.icon(detail, "", { Slot = "Detail", Size = px(136, 136), Position = UDim2.new(0.5, 0, 0, 14), Anchor = Vector2.new(0.5, 0), ZIndex = 6 })
	local dRarity = C.label(detail, { Name = "Rarity", Text = "", TextSize = 18, Size = UDim2.new(1, 0, 0, 20), Position = px(0, 152) })
	local dName = C.label(detail, { Name = "ItemName", Text = "", TextSize = 30, Stroke = 2.4, Size = UDim2.new(1, -10, 0, 34), Position = px(5, 172) })
	local dStat = C.label(detail, { Name = "Stat", Text = "", TextSize = 19, Size = UDim2.new(1, -10, 0, 24), Position = px(5, 206) })
	local actions = C.new("Frame", { Name = "Actions", BackgroundTransparency = 1, Position = UDim2.new(0, 12, 1, -62), Size = UDim2.new(1, -24, 0, 50), ZIndex = 5, Parent = detail })

	local bar, cap = C.progress(body, { Name = "Capacity", Color = "Capacity", Position = UDim2.new(0, 0, 1, -48), Size = UDim2.new(1, -292, 0, 40), Radius = 14, TextSize = 20 })
	C.button(body, {
		Name = "EquipBest",
		Text = "Equip Best",
		Color = "Buy",
		TextSize = 26,
		Size = px(280, 52),
		Anchor = Vector2.new(1, 1),
		Position = UDim2.new(1, 0, 1, -2),
		OnClick = function()
			Data.Adapter.onEquipBest()
			ui.refresh()
		end,
	})

	local api = win
	local current = I.Tabs[1].Name
	local selected

	local function showDetail(item)
		selected = item
		actions:ClearAllChildren()
		detail.Visible = item ~= nil
		if not item then
			return
		end
		dIcon.Image = require(script.Parent.Icons).get(item.Icon)
		dRarity.Text = string.upper(item.Rarity or "")
		dRarity.TextColor3 = Theme.color(item.Rarity or "Text")
		dName.Text = item.Name
		dStat.Text = (item.Stat or "") .. ((item.Count or 1) > 1 and ("  •  x" .. item.Count) or "")
		C.new("UIGridLayout", { CellSize = UDim2.new(0.5, -6, 1, 0), CellPadding = UDim2.fromOffset(12, 0), SortOrder = Enum.SortOrder.LayoutOrder, Parent = actions })
		C.button(actions, {
			Name = item.Equipped and "Unequip" or "Equip",
			Text = item.Equipped and "Unequip" or "Equip",
			Color = item.Equipped and "Unequip" or "Equip",
			TextSize = 22,
			LayoutOrder = 1,
			OnClick = function()
				if item.Equipped then
					Data.Adapter.onUnequip(item)
				else
					Data.Adapter.onEquip(item)
				end
				api.refresh()
			end,
		})
		C.button(actions, {
			Name = "Delete",
			Text = "Delete",
			Color = "Delete",
			TextSize = 22,
			LayoutOrder = 2,
			OnClick = function()
				C.popup(screen, {
					Name = "Delete",
					Title = "Delete item?",
					Text = "Delete " .. item.Name .. "? This can't be undone.",
					Color = "Delete",
					Yes = "Delete",
					YesColor = "Delete",
					Scale = ui.scale(),
					OnYes = function()
						Data.Adapter.onDelete(item)
						selected = nil
						api.refresh()
					end,
				})
			end,
		})
	end

	local function rebuildGrid()
		for _, ch in grid:GetChildren() do
			if ch:IsA("GuiObject") then
				ch:Destroy()
			end
		end
		local first
		for i, item in I.Items do
			if item.Category == current then
				first = first or item
				local card = C.card(grid, {
					Name = "Item_" .. item.Id,
					Rarity = item.Rarity,
					Clickable = true,
					Rays = false,
					LayoutOrder = (item.Equipped and 0 or 1000) + i,
					OnClick = function()
						showDetail(item)
						api.refresh()
					end,
				})
				if item == selected then
					card.Outline.Color = Theme.color("Highlight")
					card.Outline.Thickness = 4
				end
				C.icon(card, item.Icon, { Size = px(80, 80), Position = UDim2.new(0.5, 0, 0, 8), Anchor = Vector2.new(0.5, 0), ZIndex = 6 })
				C.label(card, { Text = item.Name, TextSize = 16, Size = UDim2.new(1, -6, 0, 20), Position = UDim2.new(0, 3, 1, -26) })
				if (item.Count or 1) > 1 then
					C.label(card, { Text = "x" .. item.Count, TextSize = 15, Align = Enum.TextXAlignment.Right, Size = px(40, 18), Position = UDim2.new(1, -46, 0, 6) })
				end
				if item.Equipped then
					local b = C.badge(card, "", { Color = "Uncommon", Diameter = 26, Position = px(14, 14) })
					C.icon(b, "Confirm", { Size = UDim2.fromScale(0.8, 0.8), Position = UDim2.fromScale(0.5, 0.5), Anchor = Vector2.new(0.5, 0.5), ZIndex = 10 })
				end
			end
		end
		if not selected or selected.Category ~= current then
			selected = first
		end
		showDetail(selected)
	end

	local _, select = C.tabs(body, I.Tabs, function(name)
		current = name
		selected = nil
		rebuildGrid()
	end, { TabWidth = 244 })

	function api.refresh()
		local used = 0
		for _, it in I.Items do
			used += (it.Count or 1)
		end
		cap.set(used / math.max(I.Capacity, 1), string.format("Capacity  %d / %d", used, I.Capacity))
		rebuildGrid()
	end
	select(current)
	api.window = window
	return api
end

return Inventory

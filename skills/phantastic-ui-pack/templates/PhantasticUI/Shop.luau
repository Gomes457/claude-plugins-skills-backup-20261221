--[[
	Phantastic UI Pack — Shop window
	Premium tab: featured bundle banner + gamepass cards.
	Cash tab:    egg with odds + cash item grid.
]]

local Theme = require(script.Parent.Theme)
local C = require(script.Parent.Components)
local Data = require(script.Parent.Data)

local px = C.px
local Shop = {}

local function priceButton(parent, item, kind, opts)
	return C.button(parent, {
		Name = opts.Name or "Buy",
		Text = Data.price(opts.Price or item.Price, item.PriceType),
		Icon = Data.CurrencyIcons[item.PriceType] or "Cash",
		IconScale = 0.62,
		Color = item.PriceType == "Robux" and "BuyPremium" or "Buy",
		TextSize = opts.TextSize or 26,
		Size = opts.Size or px(170, 50),
		Position = opts.Position or UDim2.new(),
		Anchor = opts.Anchor,
		LayoutOrder = opts.LayoutOrder,
		OnClick = function()
			Data.Adapter.onBuy(kind, item, opts.Amount)
		end,
	})
end

local function featured(parent, f, order)
	local card = C.card(parent, { Name = "Featured_" .. f.Id, Size = UDim2.new(1, 0, 0, 184), RimColor = "CardCheck", Rays = false, LayoutOrder = order })
	C.rays(card, px(230, 230), nil).Position = UDim2.new(0, 100, 0.5, 0)
	C.icon(card, f.Icon, { Slot = "Featured", Size = px(176, 176), Position = UDim2.new(0, 100, 0.5, -4), Anchor = Vector2.new(0.5, 0.5), ZIndex = 6 })
	C.icon(card, f.Icon, { Slot = "FeaturedWatermark", Size = px(150, 150), Position = UDim2.new(0.66, 0, 0.5, 0), Anchor = Vector2.new(0.5, 0.5), Transparency = Theme.Finish.Watermark, ZIndex = 3 })
	local left = Enum.TextXAlignment.Left
	local title = C.label(card, { Name = "Title", Text = f.Name, TextSize = 42, Stroke = 3, Align = left, Size = px(330, 48), Position = px(200, 22) })
	C.textGradient(title, "Title")
	C.label(card, { Name = "Description", Text = f.Description, TextSize = 20, Wrap = true, Align = left, AlignY = Enum.TextYAlignment.Top, Size = px(300, 52), Position = px(200, 76) })
	if f.Tag then
		C.label(card, { Name = "Tag", Text = f.Tag, TextSize = 22, Color = "Highlight", Align = left, Size = px(300, 28), Position = px(200, 138) })
	end
	if f.Giftable then
		C.button(card, {
			Name = "Gift",
			Text = "Gift to a friend",
			Icon = "Gift",
			Color = "Purple",
			TextSize = 18,
			Size = px(190, 40),
			Anchor = Vector2.new(1, 0),
			Position = UDim2.new(1, -16, 0, 16),
			OnClick = function()
				Data.Adapter.onGift(f)
			end,
		})
	end
	priceButton(card, f, "Featured", { Size = px(190, 58), TextSize = 32, Anchor = Vector2.new(1, 1), Position = UDim2.new(1, -16, 1, -18) })
end

local function passes(parent, list, order)
	local grid = C.new("Frame", { Name = "Passes", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 250), LayoutOrder = order, Parent = parent })
	C.new("UIGridLayout", { CellSize = UDim2.new(1 / 3, -10, 0, 246), CellPadding = UDim2.fromOffset(14, 0), SortOrder = Enum.SortOrder.LayoutOrder, Parent = grid })
	for i, p in list do
		local card = C.card(grid, { Name = "Pass_" .. p.Id, Rarity = (Theme.gradient(p.Color)), LayoutOrder = i, Rays = false })
		C.rays(card, px(210, 210), (Theme.gradient(p.Color))).Position = UDim2.new(0.5, 0, 0, 72)
		C.icon(card, p.Icon, { Slot = "Pass" .. p.Id, Size = px(118, 118), Position = UDim2.new(0.5, 0, 0, 10), Anchor = Vector2.new(0.5, 0), ZIndex = 6 })
		local t = C.label(card, { Name = "Title", Text = p.Name, TextSize = 32, Stroke = 3, Size = UDim2.new(1, -8, 0, 36), Position = px(4, 128) })
		C.textGradient(t, p.Color)
		C.label(card, { Name = "Description", Text = p.Description or "", TextSize = 18, Size = UDim2.new(1, -12, 0, 22), Position = px(6, 164) })
		priceButton(card, p, "Pass", { Size = UDim2.new(0.72, 0, 0, 46), TextSize = 24, Anchor = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -12) })
	end
end

local function egg(parent, e, order)
	local row = C.new("Frame", { Name = "Egg_" .. e.Id, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 236), LayoutOrder = order, Parent = parent })
	local big = C.card(row, { Name = "EggCard", Size = px(170, 236), Rays = false })
	C.rays(big, px(220, 220)).Position = UDim2.new(0.5, 0, 0.45, 0)
	C.icon(big, e.Icon, { Slot = "EggBig", Size = px(140, 150), Position = UDim2.new(0.5, 0, 0.42, 0), Anchor = Vector2.new(0.5, 0.5), ZIndex = 6 })
	C.label(big, { Text = e.Name, TextSize = 22, Wrap = true, Size = UDim2.new(1, -10, 0, 50), Position = UDim2.new(0, 5, 1, -56) })

	local odds = C.new("Frame", { Name = "Odds", BackgroundTransparency = 1, Position = px(184, 0), Size = UDim2.new(1, -184, 0, 164), Parent = row })
	C.new("UIGridLayout", { CellSize = UDim2.new(1 / #e.Odds, -8, 1, 0), CellPadding = UDim2.fromOffset(10, 0), SortOrder = Enum.SortOrder.LayoutOrder, Parent = odds })
	for i, o in e.Odds do
		local c = C.card(odds, { Name = "Odd_" .. o.Name, Rarity = o.Rarity, LayoutOrder = i })
		C.icon(c, o.Icon, { Size = UDim2.new(0.8, 0, 0.6, 0), Position = UDim2.new(0.5, 0, 0.06, 0), Anchor = Vector2.new(0.5, 0), ZIndex = 6 })
		C.label(c, { Text = o.Name, TextSize = 18, Size = UDim2.new(1, -6, 0, 22), Position = UDim2.new(0, 3, 1, -50) })
		C.label(c, { Text = tostring(o.Chance) .. "%", TextSize = 22, Color = o.Rarity, Size = UDim2.new(1, -6, 0, 26), Position = UDim2.new(0, 3, 1, -30) })
	end
	local buys = C.new("Frame", { Name = "BuyRow", BackgroundTransparency = 1, Position = px(184, 178), Size = UDim2.new(1, -184, 0, 58), Parent = row })
	C.new("UIGridLayout", { CellSize = UDim2.new(1 / #e.Options, -8, 1, 0), CellPadding = UDim2.fromOffset(10, 0), SortOrder = Enum.SortOrder.LayoutOrder, Parent = buys })
	for i, opt in e.Options do
		local b = priceButton(buys, e, "Egg", { Name = "Buy" .. opt.Amount, Price = opt.Price, Amount = opt.Amount, TextSize = 22, LayoutOrder = i })
		-- prefix "Buy N ·"
		for _, d in b:GetDescendants() do
			if d:IsA("TextLabel") and d.Name == "Label" then
				d.Text = "Buy " .. opt.Amount .. " · " .. d.Text
			end
		end
	end
end

local function cashItems(parent, list, order)
	local rows = math.ceil(#list / 4)
	local grid = C.new("Frame", { Name = "CashItems", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, rows * 226), LayoutOrder = order, Parent = parent })
	C.new("UIGridLayout", { CellSize = UDim2.new(0.25, -11, 0, 212), CellPadding = UDim2.fromOffset(14, 14), SortOrder = Enum.SortOrder.LayoutOrder, Parent = grid })
	for i, it in list do
		local card = C.card(grid, { Name = "Item_" .. it.Id, Rarity = it.Rarity, LayoutOrder = i, Rays = false })
		C.rays(card, px(180, 180)).Position = UDim2.new(0.5, 0, 0, 66)
		C.icon(card, it.Icon, { Size = px(104, 104), Position = UDim2.new(0.5, 0, 0, 12), Anchor = Vector2.new(0.5, 0), ZIndex = 6 })
		C.label(card, { Text = it.Name, TextSize = 21, Size = UDim2.new(1, -8, 0, 24), Position = px(4, 118) })
		C.label(card, { Text = it.Rarity or "", TextSize = 16, Color = it.Rarity or "Text", Size = UDim2.new(1, -8, 0, 18), Position = px(4, 142) })
		priceButton(card, it, "CashItem", { Size = UDim2.new(0.8, 0, 0, 42), TextSize = 22, Anchor = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -10) })
	end
end

function Shop.build(screen, ui)
	local S = Data.Shop
	local window, win = C.window(screen, { Name = "Shop", Title = S.Title, Color = "Shop", Icon = "Shop" })
	local body = win.body

	if S.Timer then
		local pill = C.new("Frame", {
			Name = "Timer",
			BackgroundColor3 = Theme.color("Card"),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -78, 0.5, 0),
			Size = px(164, 40),
			ZIndex = 6,
			Parent = win.header,
		})
		C.corner(pill, 20)
		C.outline(pill)
		C.icon(pill, "Timer", { Size = px(30, 30), Position = px(8, 5), ZIndex = 7 })
		win.timerLabel = C.label(pill, { Name = "Time", Text = "", TextSize = 20, Color = "Highlight", Size = UDim2.new(1, -44, 1, 0), Position = px(40, 0), ZIndex = 7 })
	end

	local scroll
	local current = S.Tabs[1].Name
	local function rebuild()
		if scroll then
			scroll:Destroy()
		end
		scroll = C.scroll(body, { Name = "List", Position = px(0, 60), Size = UDim2.new(1, 0, 1, -60), Gap = 12 })
		if current == "Premium" then
			C.divider(scroll, "Featured", { LayoutOrder = 1 })
			featured(scroll, S.Featured, 2)
			C.divider(scroll, "Gamepasses", { LayoutOrder = 3 })
			passes(scroll, S.Passes, 4)
		else
			C.divider(scroll, S.Egg.Name, { LayoutOrder = 1 })
			egg(scroll, S.Egg, 2)
			C.divider(scroll, "Items", { LayoutOrder = 3 })
			cashItems(scroll, S.CashItems, 4)
		end
	end
	local _, select = C.tabs(body, S.Tabs, function(name)
		current = name
		rebuild()
	end, { TabWidth = 250 })
	select(current)

	local api = win
	function api.tab(name)
		select(name)
	end
	function api.refresh()
		if win.timerLabel and S.Timer then
			local t = math.max(0, S.Timer)
			win.timerLabel.Text = string.format("%02d:%02d:%02d", t // 3600, (t % 3600) // 60, t % 60)
		end
	end
	api.window = window
	return api
end

return Shop

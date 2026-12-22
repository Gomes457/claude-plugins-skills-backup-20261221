--[[
	Phantastic UI Pack — Rebirth window
	Current count, progress to cost, "You will lose / You will gain" columns,
	big REBIRTH button with confirmation.
]]

local Theme = require(script.Parent.Theme)
local C = require(script.Parent.Components)
local Data = require(script.Parent.Data)

local px = C.px
local Rebirth = {}

local function column(parent, title, color, entries, xScale)
	local col = C.paper(parent, { Name = title:gsub(" ", ""), Position = UDim2.new(xScale, xScale == 0 and 0 or 8, 0, 172), Size = UDim2.new(0.5, -8, 0, 168) })
	local head = C.new("Frame", { Name = "Header", Size = UDim2.new(1, 0, 0, 40), ZIndex = 3, Parent = col })
	C.corner(head, Theme.Size.RadiusCard)
	C.gradient(head, color)
	C.outline(head)
	C.gloss(head, Theme.Size.RadiusCard)
	C.label(head, { Text = title, TextSize = 24, ZIndex = 6 })
	for i, e in entries do
		local y = 50 + (i - 1) * 56
		C.icon(col, e.Icon, { Size = px(80, 80), Position = px(10, y), ZIndex = 5 })
		C.label(col, { Text = e.Title, TextSize = 24, Color = "Slate", Stroke = false, Align = Enum.TextXAlignment.Left, Size = UDim2.new(1, -110, 0, 30), Position = px(100, y + 6) })
		C.label(col, { Text = e.Text, TextSize = 18, Color = "Slate", Stroke = false, Wrap = true, Align = Enum.TextXAlignment.Left, AlignY = Enum.TextYAlignment.Top, Size = UDim2.new(1, -110, 0, 50), Position = px(100, y + 40) })
	end
	return col
end

function Rebirth.build(screen, ui)
	local R = Data.Rebirth
	local window, win = C.window(screen, { Name = "Rebirth", Title = R.Title, Color = "Rebirth", Icon = "Rebirth" })
	local body = win.body

	local stats = C.card(body, { Name = "Stats", Size = UDim2.new(1, 0, 0, 104), Rays = false })
	C.rays(stats, px(170, 170)).Position = UDim2.new(0, 60, 0.5, 0)
	C.icon(stats, "Rebirth", { Slot = "RebirthStats", Size = px(92, 92), Position = UDim2.new(0, 60, 0.5, 0), Anchor = Vector2.new(0.5, 0.5), ZIndex = 6 })
	C.label(stats, { Text = "CURRENT REBIRTHS", TextSize = 17, Color = "CardCheck", Align = Enum.TextXAlignment.Left, Size = px(240, 22), Position = px(124, 16) })
	local count = C.label(stats, { Name = "Count", Text = "", TextSize = 50, Stroke = 3, Align = Enum.TextXAlignment.Left, Size = px(240, 54), Position = px(122, 38) })
	local milestone = C.new("Frame", { Name = "Milestone", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0), Size = px(300, 72), ZIndex = 4, Parent = stats })
	C.corner(milestone, 12)
	C.gradient(milestone, "Purple")
	C.outline(milestone)
	C.gloss(milestone, 12)
	C.label(milestone, { Text = "NEXT MILESTONE", TextSize = 15, Size = UDim2.new(1, 0, 0, 22), Position = px(0, 8), ZIndex = 6 })
	local nextLabel = C.label(milestone, { Name = "Next", Text = "", TextSize = 26, Size = UDim2.new(1, 0, 0, 30), Position = px(0, 32), ZIndex = 6 })

	local _, prog = C.progress(body, { Name = "Progress", Color = "RebirthProgress", Position = px(0, 118), Size = UDim2.new(1, 0, 0, 42), Radius = 14, TextSize = 22 })

	column(body, "You will lose", "Lose", R.Lose, 0)
	column(body, "You will gain", "Gain", R.Gain, 0.5)

	local api = win
	local btn = C.button(body, {
		Name = "RebirthButton",
		Text = "REBIRTH",
		Icon = "Rebirth",
		IconScale = 0.8,
		Color = "Rebirth",
		TextSize = 36,
		Size = px(420, 62),
		Anchor = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, 2),
		OnClick = function()
			C.popup(screen, {
				Name = "Rebirth",
				Title = "Rebirth?",
				Text = "You'll reset your cash for +1 Rebirth and a permanent boost.",
				Color = "Rebirth",
				Yes = "Rebirth",
				YesColor = "Rebirth",
				Scale = ui.scale(),
				OnYes = function()
					Data.Adapter.onRebirth()
					ui.refresh()
				end,
			})
		end,
	})
	for _, d in btn:GetDescendants() do
		if d:IsA("TextLabel") then
			C.textGradient(d, "Gold")
		end
	end

	function api.refresh()
		local P = Data.Player
		count.Text = tostring(P.Rebirths)
		nextLabel.Text = "Rebirth " .. (P.Rebirths + 1)
		local cost = R.Cost
		prog.set(P.Cash / math.max(cost, 1), string.format("%s / %s", Data.price(P.Cash, R.CostType), Data.price(cost, R.CostType)))
		btn:SetAttribute("Disabled", P.Cash < cost)
		C.setDim(btn, P.Cash < cost)
	end
	api.window = window
	return api
end

return Rebirth

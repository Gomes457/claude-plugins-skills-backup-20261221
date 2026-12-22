--[[
	Phantastic UI Pack — Components
	Reusable building blocks. Every screen is made only from these, so the
	"Roblox-ready" look stays consistent no matter what the brief changes.

	Layer recipe for anything pressable (Button, HudTile, Pill, Tab):
	    Root (TextButton, transparent, UIScale for motion)
	      ├ Lip    solid darker shape, offset down by Theme.Size.Lip, Ink outline
	      └ Face   vertical gradient + Ink outline
	           ├ Checker  tiled texture, very faint
	           ├ Rim      inset 2px, white 1.5px stroke, ~45% transparent
	           ├ Gloss    white film, hard cut ~42% down
	           └ content  icon + stroked label
]]

local TweenService = game:GetService("TweenService")

local Theme = require(script.Parent.Theme)
local Icons = require(script.Parent.Icons)

local C = {}

---------------------------------------------------------------- primitives
function C.new(className, props, children)
	local inst = Instance.new(className)
	local parent
	for k, v in props or {} do
		if k == "Parent" then
			parent = v
		else
			inst[k] = v
		end
	end
	for _, child in children or {} do
		child.Parent = inst
	end
	if inst:IsA("GuiObject") and props and props.BorderSizePixel == nil then
		inst.BorderSizePixel = 0
	end
	inst.Parent = parent
	return inst
end
local new = C.new

local function px(x, y)
	return UDim2.fromOffset(x, y)
end
C.px = px

function C.corner(parent, radius)
	return new("UICorner", { CornerRadius = UDim.new(0, radius or Theme.Size.RadiusButton), Parent = parent })
end

function C.outline(parent, thickness, color, transparency)
	return new("UIStroke", {
		Name = "Outline",
		Thickness = thickness or Theme.Size.Outline,
		Color = Theme.color(color or "Ink"),
		Transparency = transparency or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		LineJoinMode = Enum.LineJoinMode.Round,
		Parent = parent,
	})
end

function C.gradient(parent, name, rotation)
	local top, bottom = Theme.gradient(name)
	parent.BackgroundColor3 = Color3.new(1, 1, 1)
	return new("UIGradient", {
		Name = "Fill",
		Color = ColorSequence.new(top, bottom),
		Rotation = rotation or 90,
		Parent = parent,
	})
end

function C.textGradient(label, name)
	local top, bottom = Theme.gradient(name)
	label.TextColor3 = Color3.new(1, 1, 1)
	return new("UIGradient", { Color = ColorSequence.new(top, bottom), Rotation = 90, Parent = label })
end

-- Faint tiled checker. Gets its own UICorner so it never pokes past rounded corners.
function C.checker(parent, transparency, tint, radius)
	if Theme.Assets.Checker == "" or transparency >= 1 then
		return nil
	end
	local img = new("ImageLabel", {
		Name = "Checker",
		BackgroundTransparency = 1,
		Image = Theme.Assets.Checker,
		ImageColor3 = Theme.color(tint or "PaperCheck"),
		ImageTransparency = transparency,
		ScaleType = Enum.ScaleType.Tile,
		TileSize = px(Theme.Texture.CheckerTile, Theme.Texture.CheckerTile),
		Size = UDim2.fromScale(1, 1),
		ZIndex = 0,
		Parent = parent,
	})
	C.corner(img, radius)
	return img
end

-- Glossy top highlight with a hard cut.
function C.gloss(parent, radius)
	local s, cut = Theme.Finish.GlossStrength, Theme.Finish.GlossCut
	if s <= 0 then
		return nil
	end
	local film = new("Frame", {
		Name = "Gloss",
		BackgroundColor3 = Color3.new(1, 1, 1),
		Size = UDim2.fromScale(1, 1),
		ZIndex = 2,
		Parent = parent,
	})
	C.corner(film, radius)
	new("UIGradient", {
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1 - s),
			NumberSequenceKeypoint.new(cut - 0.03, 1 - s * 0.35),
			NumberSequenceKeypoint.new(cut, 1),
			NumberSequenceKeypoint.new(1, 1),
		}),
		Parent = film,
	})
	return film
end

-- Sunburst rays behind featured items. Uses the texture if uploaded, otherwise builds rays from frames.
function C.rays(parent, size, tint, transparency)
	transparency = transparency or Theme.Texture.Rays
	local holder = new("Frame", {
		Name = "Rays",
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = size or UDim2.fromScale(1, 1),
		ZIndex = 0,
		Parent = parent,
	})
	new("UIAspectRatioConstraint", { AspectRatio = 1, Parent = holder })
	if Theme.Assets.Sunburst ~= "" then
		new("ImageLabel", {
			BackgroundTransparency = 1,
			Image = Theme.Assets.Sunburst,
			ImageColor3 = Theme.color(tint or "CardCheck"),
			ImageTransparency = transparency,
			Size = UDim2.fromScale(1, 1),
			ZIndex = 0,
			Parent = holder,
		})
	else
		for i = 0, 7 do
			local bar = new("Frame", {
				BackgroundColor3 = Theme.color(tint or "CardCheck"),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromScale(0.09, 1),
				Rotation = i * 22.5,
				ZIndex = 0,
				Parent = holder,
			})
			new("UIGradient", {
				Rotation = 90,
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1),
					NumberSequenceKeypoint.new(0.5, transparency),
					NumberSequenceKeypoint.new(1, 1),
				}),
				Parent = bar,
			})
		end
	end
	return holder
end

-- Text with the signature dark stroke. opts: Text, Size(textSize), Color, Stroke(bool/number), Align, Font
function C.label(parent, opts)
	local stroke = opts.Stroke
	if stroke == nil then
		stroke = true
	end
	local l = new("TextLabel", {
		Name = opts.Name or "Label",
		BackgroundTransparency = 1,
		Text = opts.Text or "",
		Font = opts.Font or Theme.Font,
		TextSize = opts.TextSize or 22,
		TextColor3 = Theme.color(opts.Color or "Text"),
		TextXAlignment = opts.Align or Enum.TextXAlignment.Center,
		TextYAlignment = opts.AlignY or Enum.TextYAlignment.Center,
		TextWrapped = opts.Wrap or false,
		RichText = opts.Rich or false,
		Size = opts.Size or UDim2.fromScale(1, 1),
		Position = opts.Position or UDim2.new(),
		AnchorPoint = opts.Anchor or Vector2.zero,
		AutomaticSize = opts.AutoSize or Enum.AutomaticSize.None,
		ZIndex = opts.ZIndex or 4,
		Parent = parent,
	})
	if stroke then
		new("UIStroke", {
			Name = "TextStroke",
			Thickness = type(stroke) == "number" and stroke or Theme.Size.TextStroke,
			Color = Theme.color("Ink"),
			ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
			LineJoinMode = Enum.LineJoinMode.Round,
			Parent = l,
		})
	end
	return l
end

function C.icon(parent, key, opts)
	opts = opts or {}
	return new("ImageLabel", {
		Name = "Icon_" .. tostring(opts.Slot or key),
		BackgroundTransparency = 1,
		Image = Icons.get(key),
		ScaleType = Enum.ScaleType.Fit,
		ImageTransparency = opts.Transparency or 0,
		Size = opts.Size or UDim2.fromScale(1, 1),
		Position = opts.Position or UDim2.new(),
		AnchorPoint = opts.Anchor or Vector2.zero,
		Rotation = opts.Rotation or 0,
		ZIndex = opts.ZIndex or 5,
		Parent = parent,
	})
end

---------------------------------------------------------------- motion
local function tween(inst, time, props, style, dir)
	local t = TweenService:Create(inst, TweenInfo.new(time, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
	t:Play()
	return t
end
C.tween = tween

function C.pressable(root, onClick)
	local scale = root:FindFirstChildOfClass("UIScale") or new("UIScale", { Parent = root })
	local M = Theme.Motion
	local hovering = false
	root.MouseEnter:Connect(function()
		hovering = true
		tween(scale, M.HoverTime, { Scale = M.Hover })
	end)
	root.MouseLeave:Connect(function()
		hovering = false
		tween(scale, M.HoverTime, { Scale = 1 })
	end)
	root.MouseButton1Down:Connect(function()
		tween(scale, M.PressTime, { Scale = M.Press })
	end)
	root.MouseButton1Up:Connect(function()
		tween(scale, M.HoverTime, { Scale = hovering and M.Hover or 1 })
	end)
	if onClick then
		root.Activated:Connect(function()
			if root:GetAttribute("Disabled") then
				return
			end
			onClick(root)
		end)
	end
	return scale
end

---------------------------------------------------------------- pressable surfaces
--[[ C.button(parent, opts)
	opts.Name, opts.Text, opts.Color (gradient or role name), opts.Size (UDim2),
	opts.Position, opts.Anchor, opts.Icon, opts.IconScale (0-1 of height),
	opts.TextSize, opts.Radius, opts.Dim (inactive tab look), opts.OnClick,
	opts.LayoutOrder, opts.Checker (false to skip)
]]
function C.button(parent, opts)
	local T, S = Theme, Theme.Size
	local radius = opts.Radius or S.RadiusButton
	local lip = opts.Lip or S.Lip
	local root = new("TextButton", {
		Name = opts.Name or ("Button_" .. tostring(opts.Text)),
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Size = opts.Size or px(180, 52),
		Position = opts.Position or UDim2.new(),
		AnchorPoint = opts.Anchor or Vector2.zero,
		LayoutOrder = opts.LayoutOrder or 0,
		ZIndex = opts.ZIndex or 3,
		Parent = parent,
	})
	local color = opts.Color or "Green"
	local lipFrame = new("Frame", {
		Name = "Lip",
		BackgroundColor3 = T.lipColor(color),
		Position = px(0, lip),
		Size = UDim2.new(1, 0, 1, -lip),
		ZIndex = 1,
		Parent = root,
	})
	C.corner(lipFrame, radius)
	C.outline(lipFrame)
	local face = new("Frame", {
		Name = "Face",
		Size = UDim2.new(1, 0, 1, -lip),
		ZIndex = 2,
		ClipsDescendants = false,
		Parent = root,
	})
	C.corner(face, radius)
	C.gradient(face, color)
	C.outline(face)
	if opts.Checker ~= false then
		C.checker(face, T.Texture.ButtonChecker, "PaperCheck", radius)
	end
	local rim = new("Frame", {
		Name = "Rim",
		BackgroundTransparency = 1,
		Position = px(2, 2),
		Size = UDim2.new(1, -4, 1, -4),
		ZIndex = 2,
		Parent = face,
	})
	C.corner(rim, math.max(radius - 2, 2))
	C.outline(rim, S.Rim, Color3.new(1, 1, 1), T.Finish.RimTransparency)
	C.gloss(face, radius)

	-- content: optional icon + label, centered together
	local content = new("Frame", {
		Name = "Content",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 3,
		Parent = face,
	})
	new("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = content,
	})
	if opts.Icon then
		local h = (opts.Size and opts.Size.Y.Offset or 52) - lip
		local d = math.floor(h * (opts.IconScale or 0.66))
		C.icon(content, opts.Icon, { Size = px(d, d), ZIndex = 5 }).LayoutOrder = 1
	end
	if opts.Text and opts.Text ~= "" then
		local l = C.label(content, {
			Text = opts.Text,
			TextSize = opts.TextSize or 22,
			Size = UDim2.fromScale(0, 1),
			AutoSize = Enum.AutomaticSize.X,
			ZIndex = 5,
		})
		l.LayoutOrder = 2
	end
	if opts.Dim then
		C.setDim(root, true)
	end
	C.pressable(root, opts.OnClick)
	return root
end

-- Gray out an inactive tab / disabled button without rebuilding it.
function C.setDim(button, dim)
	local face = button:FindFirstChild("Face")
	if not face then
		return
	end
	local fill = face:FindFirstChild("Fill")
	if fill then
		local k = dim and Theme.Finish.DimInactive or 0
		local kp = {}
		for i, p in fill.Color.Keypoints do
			local base = p.Value
			if not button:GetAttribute("BaseColor" .. i) then
				button:SetAttribute("BaseColor" .. i, base)
			end
			local orig = button:GetAttribute("BaseColor" .. i)
			kp[i] = ColorSequenceKeypoint.new(p.Time, orig:Lerp(Color3.fromRGB(110, 120, 140), k))
		end
		fill.Color = ColorSequence.new(kp)
	end
	for _, d in face:GetDescendants() do
		if d:IsA("TextLabel") then
			d.TextTransparency = dim and 0.25 or 0
		elseif d:IsA("ImageLabel") and d.Name ~= "Checker" then
			d.ImageTransparency = dim and 0.35 or 0
		end
	end
end

function C.badge(parent, text, opts)
	opts = opts or {}
	local d = opts.Diameter or 26
	local b = new("Frame", {
		Name = "Badge",
		BackgroundColor3 = Theme.color(opts.Color or "Badge"),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = opts.Position or UDim2.new(1, -4, 0, 4),
		Size = px(d, d),
		ZIndex = 8,
		Parent = parent,
	})
	C.corner(b, d)
	C.outline(b, 2.5)
	C.label(b, { Text = tostring(text), TextSize = math.floor(d * 0.66), ZIndex = 9 })
	local s = new("UIScale", { Parent = b })
	TweenService:Create(
		s,
		TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
		{ Scale = Theme.Motion.BadgePulse }
	):Play()
	return b
end

-- Square HUD tile: icon pops out of the top, label along the bottom.
function C.hudTile(parent, opts)
	local d = opts.Diameter or 84
	local tile = C.button(parent, {
		Name = "HudTile_" .. opts.Name,
		Color = opts.Color,
		Size = px(d, d),
		Radius = 12,
		LayoutOrder = opts.LayoutOrder,
		OnClick = opts.OnClick,
	})
	local face = tile.Face
	C.icon(face, opts.Icon, {
		Slot = opts.Name,
		Size = UDim2.fromScale(0.86, 0.86),
		Position = UDim2.fromScale(0.5, 0.34),
		Anchor = Vector2.new(0.5, 0.5),
		ZIndex = 6,
	})
	if opts.Label ~= false then
		C.label(face, {
			Text = opts.Label or opts.Name,
			TextSize = opts.TextSize or math.floor(d * 0.22),
			Size = UDim2.new(1, -4, 0.3, 0),
			Position = UDim2.new(0, 2, 0.68, 0),
			ZIndex = 7,
		})
	end
	if opts.Badge then
		C.badge(face, opts.Badge, { Position = UDim2.new(1, -2, 0, 2), Diameter = math.floor(d * 0.3) })
	end
	return tile
end

-- Big top-of-screen pill with a soft glow behind it.
function C.pill(parent, opts)
	local size = opts.Size or px(160, 52)
	local holder = new("Frame", {
		Name = "Pill_" .. opts.Name,
		BackgroundTransparency = 1,
		Size = size,
		LayoutOrder = opts.LayoutOrder or 0,
		Parent = parent,
	})
	local top = Theme.gradient(opts.Color)
	local glow = new("Frame", {
		Name = "Glow",
		BackgroundColor3 = top,
		BackgroundTransparency = 0.72,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.new(1, 14, 1, 14),
		ZIndex = 1,
		Parent = holder,
	})
	C.corner(glow, Theme.Size.RadiusPill + 6)
	C.button(holder, {
		Name = "Button",
		Text = opts.Text or opts.Name,
		Color = opts.Color,
		Size = UDim2.fromScale(1, 1),
		Radius = Theme.Size.RadiusPill,
		TextSize = opts.TextSize or 28,
		OnClick = opts.OnClick,
		ZIndex = 2,
	})
	return holder
end

---------------------------------------------------------------- panels
-- Dark merchandise card with rarity rim, checker and optional rays.
function C.card(parent, opts)
	local radius = opts.Radius or Theme.Size.RadiusCard
	local card = new(opts.Clickable and "TextButton" or "Frame", {
		Name = opts.Name or "Card",
		Size = opts.Size or px(150, 170),
		Position = opts.Position or UDim2.new(),
		LayoutOrder = opts.LayoutOrder or 0,
		ZIndex = 2,
		Parent = parent,
	})
	if card:IsA("TextButton") then
		card.Text = ""
		card.AutoButtonColor = false
	end
	C.corner(card, radius)
	C.gradient(card, opts.Color or "Dark")
	C.outline(card)
	C.checker(card, Theme.Texture.CardChecker, "CardCheck", radius)
	if opts.Rarity or opts.RimColor then
		local rim = new("Frame", {
			Name = "RarityRim",
			BackgroundTransparency = 1,
			Position = px(3, 3),
			Size = UDim2.new(1, -6, 1, -6),
			ZIndex = 3,
			Parent = card,
		})
		C.corner(rim, math.max(radius - 3, 2))
		C.outline(rim, 2.5, opts.RimColor or opts.Rarity)
	end
	if opts.Rays ~= false then
		C.rays(card, UDim2.fromScale(1.1, 1.1), opts.RayTint)
	end
	if opts.Clickable then
		C.pressable(card, opts.OnClick)
	end
	return card
end

-- Light "paper" panel used inside windows.
function C.paper(parent, opts)
	local f = new("Frame", {
		Name = opts.Name or "Paper",
		Size = opts.Size or UDim2.fromScale(1, 1),
		Position = opts.Position or UDim2.new(),
		AnchorPoint = opts.Anchor or Vector2.zero,
		LayoutOrder = opts.LayoutOrder or 0,
		ZIndex = 2,
		Parent = parent,
	})
	C.corner(f, opts.Radius or Theme.Size.RadiusCard)
	local top, bottom = Theme.color("PaperTop"), Theme.color("Paper")
	f.BackgroundColor3 = Color3.new(1, 1, 1)
	new("UIGradient", { Color = ColorSequence.new(top, bottom), Rotation = 90, Parent = f })
	C.outline(f)
	C.checker(f, Theme.Texture.PaperChecker, "PaperCheck", opts.Radius)
	return f
end

-- "——— Featured ———" centered divider.
function C.divider(parent, text, opts)
	opts = opts or {}
	local row = new("Frame", {
		Name = "Divider_" .. text,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 34),
		LayoutOrder = opts.LayoutOrder or 0,
		Parent = parent,
	})
	for i, x in { 0, 1 } do
		new("Frame", {
			Name = "Rule" .. i,
			BackgroundColor3 = Theme.color("Rule"),
			AnchorPoint = Vector2.new(x, 0.5),
			Position = UDim2.new(x, x == 0 and 10 or -10, 0.5, 0),
			Size = UDim2.new(0.5, -110, 0, 2),
			Parent = row,
		})
	end
	C.label(row, { Text = text, TextSize = 24, Color = "Slate", Stroke = false, Size = px(200, 34), Position = UDim2.fromScale(0.5, 0), Anchor = Vector2.new(0.5, 0) })
	return row
end

function C.progress(parent, opts)
	local bar = new("Frame", {
		Name = opts.Name or "Progress",
		BackgroundColor3 = Theme.color("Tray"),
		Size = opts.Size or px(300, 28),
		Position = opts.Position or UDim2.new(),
		AnchorPoint = opts.Anchor or Vector2.zero,
		LayoutOrder = opts.LayoutOrder or 0,
		ZIndex = 2,
		Parent = parent,
	})
	local r = opts.Radius or 10
	C.corner(bar, r)
	C.outline(bar)
	local fill = new("Frame", {
		Name = "Fill",
		Size = UDim2.fromScale(math.clamp(opts.Value or 0, 0, 1), 1),
		ZIndex = 3,
		Parent = bar,
	})
	C.corner(fill, r)
	C.gradient(fill, opts.Color or "Gold")
	C.gloss(fill, r)
	local text = C.label(bar, { Text = opts.Text or "", TextSize = opts.TextSize or 18, ZIndex = 5 })
	local api = {}
	function api.set(value, newText)
		local goal = UDim2.fromScale(math.clamp(value, 0, 1), 1)
		if game:GetService("RunService"):IsRunning() then
			tween(fill, 0.25, { Size = goal })
		else
			fill.Size = goal
		end
		if newText then
			text.Text = newText
		end
	end
	bar:SetAttribute("Progress", opts.Value or 0)
	return bar, api
end

function C.scroll(parent, opts)
	local s = new("ScrollingFrame", {
		Name = opts.Name or "Scroll",
		BackgroundTransparency = 1,
		Size = opts.Size or UDim2.fromScale(1, 1),
		Position = opts.Position or UDim2.new(),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = 6,
		ScrollBarImageColor3 = Theme.color("Rule"),
		ZIndex = 2,
		Parent = parent,
	})
	new("UIPadding", {
		PaddingLeft = UDim.new(0, 8),
		PaddingRight = UDim.new(0, 14),
		PaddingTop = UDim.new(0, 6),
		PaddingBottom = UDim.new(0, 12),
		Parent = s,
	})
	new("UIListLayout", { Padding = UDim.new(0, opts.Gap or 10), SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Center, Parent = s })
	return s
end

---------------------------------------------------------------- windows
--[[ C.window(screen, opts) -> window, api
	opts.Name, opts.Title, opts.Color (header gradient), opts.Icon, opts.Size (Vector2 design px)
	api.body (Frame to fill), api.open(), api.close(), api.isOpen()
]]
function C.window(screen, opts)
	local S = Theme.Size
	local size = opts.Size or S.WindowSize
	local holder = new("Frame", {
		Name = opts.Name .. "_Window",
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.47),
		Size = px(size.X, size.Y),
		Visible = false,
		ZIndex = 10,
		Parent = screen,
	})
	local fit = new("UIScale", { Name = "FitScale", Parent = holder })
	local pop = new("Frame", { Name = "Pop", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = holder })
	local popScale = new("UIScale", { Name = "PopScale", Parent = pop })

	local lip = new("Frame", {
		Name = "Lip",
		BackgroundColor3 = Theme.color("Ink"),
		BackgroundTransparency = 0.35,
		Position = px(0, S.PanelLip),
		Size = UDim2.fromScale(1, 1),
		Parent = pop,
	})
	C.corner(lip, S.RadiusPanel)
	local win = new("Frame", { Name = "Body", Size = UDim2.fromScale(1, 1), Parent = pop })
	C.corner(win, S.RadiusPanel)
	win.BackgroundColor3 = Color3.new(1, 1, 1)
	new("UIGradient", { Color = ColorSequence.new(Theme.color("PaperTop"), Theme.color("Paper")), Rotation = 90, Parent = win })
	C.outline(win)
	C.checker(win, Theme.Texture.PaperChecker, "PaperCheck", S.RadiusPanel)

	-- header
	local hh = S.HeaderHeight
	local header = new("Frame", { Name = "Header", Size = UDim2.new(1, 0, 0, hh), ZIndex = 3, Parent = win })
	C.corner(header, S.RadiusPanel)
	C.gradient(header, opts.Color)
	C.outline(header)
	C.checker(header, Theme.Texture.ButtonChecker, "PaperCheck", S.RadiusPanel)
	C.gloss(header, S.RadiusPanel)
	-- square off the header's bottom corners
	local _, bottom = Theme.gradient(opts.Color)
	new("Frame", {
		Name = "SquareOff",
		BackgroundColor3 = bottom,
		Position = UDim2.new(0, 0, 1, -S.RadiusPanel),
		Size = UDim2.new(1, 0, 0, S.RadiusPanel),
		ZIndex = 1,
		Parent = header,
	})
	new("Frame", {
		Name = "HeaderRule",
		BackgroundColor3 = Theme.color("Ink"),
		Position = UDim2.new(0, 0, 1, -1),
		Size = UDim2.new(1, 0, 0, S.Outline),
		ZIndex = 4,
		Parent = header,
	})
	if opts.Icon then
		C.icon(header, opts.Icon, {
			Slot = opts.Name .. "Watermark",
			Size = px(hh * 1.5, hh * 1.2),
			Position = UDim2.new(0.5, 40, 0.5, 0),
			Anchor = Vector2.new(0.5, 0.5),
			Rotation = Theme.Finish.WatermarkAngle,
			Transparency = Theme.Finish.Watermark,
			ZIndex = 3,
		})
		C.icon(header, opts.Icon, {
			Slot = opts.Name,
			Size = px(hh * 1.55, hh * 1.55),
			Position = px(-hh * 0.42, -hh * 0.38),
			ZIndex = 7,
		})
	end
	C.label(header, {
		Name = "Title",
		Text = opts.Title or opts.Name,
		TextSize = 44,
		Stroke = S.TitleStroke,
		Align = Enum.TextXAlignment.Left,
		Size = UDim2.new(0.6, 0, 1, 0),
		Position = px(opts.Icon and hh * 1.3 or 24, 0),
		ZIndex = 6,
	})
	local api = {}
	local closeBtn = C.button(header, {
		Name = "Close",
		Text = "X",
		TextSize = 34,
		Color = "Close",
		Size = px(52, 52),
		Anchor = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		ZIndex = 6,
		OnClick = function()
			api.close()
		end,
	})
	closeBtn.Name = "Close"

	local body = new("Frame", {
		Name = "Content",
		BackgroundTransparency = 1,
		Position = px(16, hh + 10),
		Size = UDim2.new(1, -32, 1, -(hh + 24)),
		ZIndex = 2,
		Parent = win,
	})
	api.body = body
	api.header = header
	api.fit = fit

	local isOpen = false
	function api.open()
		if isOpen then
			return
		end
		isOpen = true
		holder.Visible = true
		popScale.Scale = Theme.Motion.OpenFrom
		tween(popScale, Theme.Motion.OpenTime, { Scale = 1 }, Enum.EasingStyle.Back)
		if opts.OnOpen then
			opts.OnOpen()
		end
	end
	function api.close()
		if not isOpen then
			return
		end
		isOpen = false
		local t = tween(popScale, Theme.Motion.CloseTime, { Scale = Theme.Motion.OpenFrom }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		t.Completed:Connect(function()
			if not isOpen then
				holder.Visible = false
			end
		end)
		if opts.OnClose then
			opts.OnClose()
		end
	end
	function api.isOpen()
		return isOpen
	end
	-- show instantly (edit-mode previews / screenshots)
	function api.show()
		isOpen = true
		holder.Visible = true
		popScale.Scale = 1
	end
	return holder, api
end

-- Tabs row. tabs = { {Name=, Text=, Color=, Icon=} }, onSelect(name)
function C.tabs(parent, tabs, onSelect, opts)
	opts = opts or {}
	local row = new("Frame", {
		Name = "Tabs",
		BackgroundTransparency = 1,
		Size = opts.Size or UDim2.new(1, 0, 0, 50),
		Position = opts.Position or UDim2.new(),
		LayoutOrder = opts.LayoutOrder or 0,
		Parent = parent,
	})
	new("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		Padding = UDim.new(0, opts.Gap or 10),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = row,
	})
	local buttons = {}
	local function select(name)
		for n, b in buttons do
			C.setDim(b, n ~= name)
		end
		if onSelect then
			onSelect(name)
		end
	end
	for i, t in tabs do
		buttons[t.Name] = C.button(row, {
			Name = "Tab_" .. t.Name,
			Text = t.Text or t.Name,
			Color = t.Color,
			Icon = t.Icon,
			IconScale = 0.6,
			TextSize = 22,
			Size = opts.TabSize or px(opts.TabWidth or 240, 48),
			LayoutOrder = i,
			OnClick = function()
				select(t.Name)
			end,
		})
	end
	return row, select, buttons
end

-- Yes/No confirmation over everything.
function C.popup(screen, opts)
	local shade = new("TextButton", {
		Name = "Popup_" .. (opts.Name or "Confirm"),
		Text = "",
		AutoButtonColor = false,
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 0.45,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 50,
		Parent = screen,
	})
	local box = new("Frame", {
		Name = "Box",
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = px(460, 250),
		Parent = shade,
	})
	if opts.Scale then
		new("UIScale", { Scale = opts.Scale, Parent = box })
	end
	local p = C.paper(box, { Radius = Theme.Size.RadiusPanel })
	local head = new("Frame", { Name = "Header", Size = UDim2.new(1, 0, 0, 54), ZIndex = 3, Parent = p })
	C.corner(head, Theme.Size.RadiusPanel)
	C.gradient(head, opts.Color or "Purple")
	C.outline(head)
	C.gloss(head, Theme.Size.RadiusPanel)
	C.label(head, { Text = opts.Title or "Are you sure?", TextSize = 30, ZIndex = 6 })
	C.label(p, {
		Text = opts.Text or "",
		TextSize = 22,
		Color = "Slate",
		Stroke = false,
		Wrap = true,
		Size = UDim2.new(1, -40, 0, 90),
		Position = px(20, 64),
	})
	local function close()
		shade:Destroy()
	end
	C.button(p, {
		Name = "Cancel",
		Text = opts.No or "Cancel",
		Color = "Cancel",
		Size = px(190, 56),
		Position = UDim2.new(0.5, -10, 1, -18),
		Anchor = Vector2.new(1, 1),
		OnClick = close,
	})
	C.button(p, {
		Name = "Confirm",
		Text = opts.Yes or "Confirm",
		Color = opts.YesColor or "Confirm",
		Size = px(190, 56),
		Position = UDim2.new(0.5, 10, 1, -18),
		Anchor = Vector2.new(0, 1),
		OnClick = function()
			close()
			if opts.OnYes then
				opts.OnYes()
			end
		end,
	})
	return shade
end

return C

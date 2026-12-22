---
name: robloxui
description: Cria GUIs de Roblox no estilo "Glossy Cartoon Simulator" (contorno preto grosso, gradiente claro→escuro, "lábio" 3D sob cada botão, textura de studs, Montserrat Black, animações com TweenService). Use sempre que o usuário pedir "robloxui", HUD, botão, loja, inventário, janela, menu ou qualquer interface de jogo Roblox, mesmo sem citar a skill.
---

Siga o guia abaixo à risca: toda GUI usa a MESMA anatomia de botão (seção 11) e de janela (seção 12), com nomes fixos. Termine passando pelo checklist da seção 18. Responda em português.

# Roblox GUI Style Guide — "Glossy Cartoon Simulator" Style

A complete tutorial and rulebook for building GUIs in the style used by **Open a Chest**:
thick black outlines, vertical gradients, a 3D "lip" under every button, studs texture,
Montserrat Black text, and bouncy TweenService animations.

> **The one rule above all others:** every button and every window is built from the **same
> anatomy**. If you copy the structure exactly, the style comes for free. If you improvise the
> structure, it will never look right.

---

## Table of Contents

1. [Core Principles](#1-core-principles)
2. [ScreenGui Setup](#2-screengui-setup)
3. [Scaling Rules](#3-scaling-rules)
4. [Position & AnchorPoint Rules](#4-position--anchorpoint-rules)
5. [Layout Rules (UIListLayout, Padding, Grids)](#5-layout-rules)
6. [ZIndex & Layering](#6-zindex--layering)
7. [Naming & Hierarchy Structure](#7-naming--hierarchy-structure)
8. [Color Palette & Themes](#8-color-palette--themes)
9. [Typography](#9-typography)
10. [Strokes, Corners & Textures](#10-strokes-corners--textures)
11. [Button Anatomy](#11-button-anatomy)
12. [Window / Panel Anatomy](#12-window--panel-anatomy)
13. [Animation Rules](#13-animation-rules)
14. [Code Architecture](#14-code-architecture)
15. [Full Examples](#15-full-examples)
16. [Mobile & Performance](#16-mobile--performance)
17. [Common Mistakes](#17-common-mistakes)
18. [Final Checklist](#18-final-checklist)

---

## 1. Core Principles

| # | Principle | What it means in practice |
|---|-----------|---------------------------|
| 1 | **One look everywhere** | Every button uses the same anatomy, only the theme colour changes. |
| 2 | **Thick outlines** | Every visible element has a black `UIStroke` (2.5–4 px). No "floating" shapes. |
| 3 | **Light on top, dark on bottom** | All gradients go top → bottom, bright → dark (`Rotation = 90`). |
| 4 | **3D lip** | The button's face is 5 px shorter than its body, so the darker base shows as a "lip". |
| 5 | **Offset sizes + one UIScale** | Design in pixels at a reference resolution, then scale the whole HUD with one `UIScale`. |
| 6 | **Input on one object** | Only `HitTarget` (a transparent `TextButton`) receives input. Everything else is visual. |
| 7 | **The client only animates** | The server decides results (rewards, purchases). The UI only shows what the server said. |
| 8 | **Every number is a setting** | Animation timings, scales and colours live in Attributes/Config, not as magic numbers. |

---

## 2. ScreenGui Setup

Every `ScreenGui` uses these properties:

| Property | Value | Why |
|---|---|---|
| `ResetOnSpawn` | `false` | The HUD must not rebuild when the player dies (it would lose its state). |
| `ZIndexBehavior` | `Sibling` | ZIndex is resolved among siblings, which is predictable. |
| `IgnoreGuiInset` | `false` for the HUD, `true` for full-screen overlays (blur, fade) | |
| `ScreenInsets` | `CoreUISafeInsets` | Keeps buttons away from the Roblox top bar and phone notches. |
| `ClipToDeviceSafeArea` | `true` | |
| `DisplayOrder` | HUD `0`, Windows `10`, Popups/Toasts `20`, Fullscreen FX `30` | A fixed ladder, so nothing fights for the top. |

**One ScreenGui per layer, not per button:**

```
StarterGui
├─ HUD          (DisplayOrder 0)   side buttons, currency, bottom bar
├─ Windows      (DisplayOrder 10)  Shop, Inventory, Settings, Index...
├─ Popups       (DisplayOrder 20)  toasts, reward reveal, confirm dialogs
└─ Overlay      (DisplayOrder 30)  fade/blur/transition, IgnoreGuiInset = true
```

---

## 3. Scaling Rules

This style uses **offset (pixel) sizes plus one UIScale**, not `Scale` sizes on every element.

### Why not `Scale` everywhere?

`Size = UDim2.fromScale(0.2, 0.1)` stretches with the screen's aspect ratio, so buttons turn into
pancakes on wide screens and towers on phones. Strokes, corners and text do **not** scale with it,
which breaks the look.

### The rule

1. Design everything at a **reference height of 760 px** using **Offset** values.
2. Put **one `UIScale`** at the root of each ScreenGui (named `RootScale`).
3. Set its scale from the viewport height, clamped:

```lua
-- RootScale controller (one per ScreenGui, or one shared module)
local REF_HEIGHT = 760
local MIN_SCALE, MAX_SCALE = 0.55, 1.25

local function updateScale(uiScale: UIScale)
	local vp = workspace.CurrentCamera.ViewportSize
	uiScale.Scale = math.clamp(vp.Y / REF_HEIGHT, MIN_SCALE, MAX_SCALE)
end

local cam = workspace.CurrentCamera
local scale = script.Parent.RootScale
updateScale(scale)
cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
	updateScale(scale)
end)
```

`UIScale` multiplies **everything**: size, position offset, stroke thickness, corner radius and
text size. That is exactly why the style stays consistent on every device.

### When `Scale` IS allowed

| Use `Scale` for... | Example |
|---|---|
| Filling a parent | `Size = UDim2.fromScale(1, 1)` for `HitTarget`, `ButtonBackground`, overlays |
| Fill minus a fixed amount | `UDim2.new(1, 0, 1, -5)` for the button face (lip) |
| Anchoring to screen edges | `Position = UDim2.new(1, -16, 0.5, 0)` (right edge, 16 px in) |
| Progress bars | `Fill.Size = UDim2.fromScale(progress, 1)` |

### Size reference (at 760 px reference height)

| Element | Size (px) | Corner radius | OuterStroke |
|---|---|---|---|
| Small icon button (side HUD) | 72 × 72 | 12 | 3 |
| Medium button (Buy, Equip) | 160 × 54 | 10 | 3 |
| Large button (main CTA) | 232 × 66 | 12 | 4 |
| Sidebar tab | 232 × 60 | 10 | 3 |
| Close button | 48 × 48 | 10 | 3 |
| Standard window | 600 × 370 | 14 | 3 + 8.3 shadow |
| Large window (Admin/Index) | 820 × 520 | 16 | 3 + 8.3 shadow |
| Window header height | 82–92 | — | — |
| Item card | 110 × 130 | 10 | 3 |

### Text scaling

- Prefer **fixed `TextSize`** (it scales with `RootScale`).
- If you use `TextScaled = true`, **always** add a `UITextSizeConstraint` (`MaxTextSize` around
  1.2× the design size). Otherwise short labels become huge.

---

## 4. Position & AnchorPoint Rules

### AnchorPoint decides "which corner of me sits on the Position"

| Placement | AnchorPoint | Position |
|---|---|---|
| Center of screen (windows) | `(0.5, 0.5)` | `UDim2.fromScale(0.5, 0.5)` |
| Top center (nav bar) | `(0.5, 0)` | `UDim2.new(0.5, 0, 0, 8)` |
| Left middle (side buttons) | `(0, 0.5)` | `UDim2.new(0, 12, 0.5, 0)` |
| Right middle | `(1, 0.5)` | `UDim2.new(1, -12, 0.5, 0)` |
| Bottom center (hotbar) | `(0.5, 1)` | `UDim2.new(0.5, 0, 1, -10)` |
| Bottom left (currency) | `(0, 1)` | `UDim2.new(0, 12, 1, -12)` |
| Top right (close button in a header) | `(1, 0.5)` | `UDim2.new(1, -16, 0.5, 0)` |

### Rules

1. **Windows always use AnchorPoint `(0.5, 0.5)`** so the pop animation scales from the centre.
2. **Screen-edge elements:** use Scale `0` or `1` for the edge, and an Offset margin of 8–16 px.
3. **Never hand-place children of a list.** If there are 2 or more similar siblings, use a
   layout object (section 5).
4. **Margins:** screen edge 12 px, inside windows 16 px, between items 8–12 px.
5. **Icons that "pop out"** (a crown on a header, an icon above a button) may go outside the
   parent's bounds. The parent must then have `ClipsDescendants = false`.

---

## 5. Layout Rules

### UIListLayout (rows and columns)

```lua
local list = Instance.new("UIListLayout")
list.FillDirection = Enum.FillDirection.Vertical
list.HorizontalAlignment = Enum.HorizontalAlignment.Center
list.VerticalAlignment = Enum.VerticalAlignment.Top
list.SortOrder = Enum.SortOrder.LayoutOrder   -- ALWAYS LayoutOrder, never Name
list.Padding = UDim.new(0, 10)
```

- **Always `SortOrder = LayoutOrder`** and set `LayoutOrder` on every child (10, 20, 30... so you
  can insert items between them later).
- Side HUD buttons: a vertical list with `Padding` 10, or a 2-column grid (below).

### UIGridLayout (inventories, shops, indexes)

```lua
local grid = Instance.new("UIGridLayout")
grid.CellSize = UDim2.fromOffset(110, 130)
grid.CellPadding = UDim2.fromOffset(10, 10)
grid.SortOrder = Enum.SortOrder.LayoutOrder
grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
```

### UIPadding (inner spacing)

Every container that holds content gets a `UIPadding`:

| Container | Padding (all sides) |
|---|---|
| Window body | 16 |
| Card | 8 |
| ScrollingFrame | 10 (and 14 on the right, for the scrollbar) |

### ScrollingFrame rules

```lua
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.CanvasSize = UDim2.new()            -- let AutomaticCanvasSize handle it
scroll.ScrollBarThickness = 6
scroll.ScrollBarImageColor3 = Color3.fromRGB(120, 120, 165)
scroll.ScrollingDirection = Enum.ScrollingDirection.Y
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
```

### Layout do's and don'ts

| ✅ Do | ❌ Don't |
|---|---|
| Use `UIListLayout` / `UIGridLayout` for repeated items | Position 20 cards by hand |
| Use `AutomaticSize` for labels whose text length changes | Hard-code widths for dynamic text |
| Use `UIAspectRatioConstraint` on square icons | Let icons stretch |
| Put spacing in `Padding` | Add invisible spacer frames |

---

## 6. ZIndex & Layering

Use `ZIndexBehavior = Sibling` and keep a fixed ladder **inside** each component:

| Layer | ZIndex | Objects |
|---|---|---|
| Shadow / back outline | 0 | `ShadowStroke` holder, glow |
| Body | 1 | Base frame (the 3D lip colour) |
| Face | 2 | `ButtonBackground`, gradient, highlights |
| Content | 3 | `Icon`, `Label`, `Title` |
| Badges | 4 | Notification dot, "NEW" tag, price tag |
| Input | 5 | `HitTarget` (top, so it always receives the click) |

**Rule:** `HitTarget` must be the top-most child. If a badge sits above it, clicks on the badge
are lost.

---

## 7. Naming & Hierarchy Structure

### Naming rules

- **PascalCase** for everything: `ShopButton`, `ButtonBackground`, `InnerStroke`.
- **Suffix by role:** `...Button`, `...Window`, `...Card`, `...Template`, `...Label`, `...Icon`.
- **Fixed child names.** Scripts find parts by name (`button.HitTarget`, `window.Header.Title`),
  so the names below are a contract. Never rename them.
- **Templates** live in a `Templates` folder, have `Visible = false`, and are cloned at runtime.

### Folder structure per window

```
ShopWindow [Frame]
├─ Header
├─ Body
│   ├─ Sidebar      (tabs)
│   └─ Pages
│       ├─ ShovelsPage
│       └─ GamepassPage
├─ Templates [Folder]
│   ├─ ItemCard
│   └─ TabButton
├─ PopScale [UIScale]
├─ EdgeStroke [UIStroke]
└─ ShadowStroke [UIStroke]
```

---

## 8. Color Palette & Themes

Each theme has **3 colours**: the gradient (top → bottom), the inner stroke gradient, and the
base (the dark lip colour).

| Theme | Gradient top → bottom | InnerStroke gradient | Base (lip) | Use for |
|---|---|---|---|---|
| **Gold** | `255,230,90` → `255,150,20` | `255,200,40` → white | `170,95,0` | Shop, premium, currency |
| **Green** | `150,255,90` → `50,205,40` | `90,255,100` → white | `20,120,30` | Buy, confirm, claim |
| **Blue** | `100,190,255` → `25,100,235` | `70,160,255` → white | `15,55,160` | Teleport, info, Dig Site |
| **Cyan** | `120,235,255` → `20,170,235` | `60,220,255` → white | `0,110,160` | Codes, secondary |
| **Red** | `255,90,120` → `225,25,60` | `255,120,140` → white | `150,10,40` | Close, cancel, danger, Home |
| **Purple** | `220,120,255` → `150,40,230` | `200,100,255` → white | `90,20,150` | Inventory, rare items |
| **Neutral** | `82,82,112` → `54,54,78` | `120,120,165` → `190,190,230` | `24,24,36` | Tabs, settings, disabled |

### Surface colours

| Surface | RGB |
|---|---|
| Window background | `50, 50, 65` |
| Dark card | `30, 30, 44` |
| Window edge stroke | `82, 82, 107` |
| Window shadow stroke | `21, 21, 21` |
| Primary text | `255, 255, 255` |
| Secondary text | `215, 215, 240` |

### Rarity colours

| Rarity | Colour |
|---|---|
| Common | Green |
| Uncommon | Pink |
| Rare | Cyan / Blue |
| Epic | Purple |
| Legendary | Gold |
| Mythic | Red |

### Theme table in code (put it in a shared module)

```lua
-- ReplicatedStorage.Shared.UITheme
local C = Color3.fromRGB
local UITheme = {
	Gold    = { top = C(255,230,90),  bottom = C(255,150,20), stroke = C(255,200,40),  base = C(170,95,0) },
	Green   = { top = C(150,255,90),  bottom = C(50,205,40),  stroke = C(90,255,100),  base = C(20,120,30) },
	Blue    = { top = C(100,190,255), bottom = C(25,100,235), stroke = C(70,160,255),  base = C(15,55,160) },
	Cyan    = { top = C(120,235,255), bottom = C(20,170,235), stroke = C(60,220,255),  base = C(0,110,160) },
	Red     = { top = C(255,90,120),  bottom = C(225,25,60),  stroke = C(255,120,140), base = C(150,10,40) },
	Purple  = { top = C(220,120,255), bottom = C(150,40,230), stroke = C(200,100,255), base = C(90,20,150) },
	Neutral = { top = C(82,82,112),   bottom = C(54,54,78),   stroke = C(120,120,165), base = C(24,24,36) },
}
UITheme.Surface = {
	Window = C(50,50,65), Card = C(30,30,44),
	Edge = C(82,82,107), Shadow = C(21,21,21),
	Text = C(255,255,255), TextDim = C(215,215,240),
}
return UITheme
```

---

## 9. Typography

| Rule | Value |
|---|---|
| Font | **Montserrat, weight Heavy (900)** for all labels and titles |
| Text colour | White |
| Text outline | `UIStroke` black, `Thickness` 2.5 (3 for titles), `ApplyStrokeMode = Contextual` |
| Titles | Add a `TitleShadow`: a copy of the title in black, offset `Y +4`, ZIndex one lower |
| Accent font | `PressStart2P` (pixel), **only** for roll/retro accents |
| Numbers | Abbreviate (`1.2K`, `3.4M`, `360.39Un`), never show raw 20-digit numbers |

```lua
label.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy)
label.TextColor3 = Color3.new(1, 1, 1)

local outline = Instance.new("UIStroke")
outline.Name = "TextOutline"
outline.Color = Color3.new(0, 0, 0)
outline.Thickness = 2.5
outline.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual -- outlines the TEXT, not the box
outline.Parent = label
```

### Text sizes (at the reference height)

| Use | TextSize |
|---|---|
| Window title | 34–40 |
| Big button label | 26–30 |
| Normal button label | 20–24 |
| Body text | 16–18 |
| Small hint / tag | 12–14 |

---

## 10. Strokes, Corners & Textures

### Two kinds of UIStroke

| Purpose | `ApplyStrokeMode` | Example |
|---|---|---|
| Outline around a **box** | `Border` | `OuterStroke`, `InnerStroke`, `EdgeStroke` |
| Outline around **text** | `Contextual` | `TextOutline` on a TextLabel |

> ⚠️ A `UIStroke` with mode `Border` placed inside a **TextLabel** outlines the label's box,
> not the letters. For text outlines always use `Contextual`.

### Stroke values

| Stroke | Colour | Thickness | Notes |
|---|---|---|---|
| `OuterStroke` (buttons) | Black | 3 (large buttons: 4) | |
| `InnerStroke` (button face) | White + gradient | 3 | `BorderStrokePosition = Inner` |
| `TextOutline` | Black | 2.5–3 | Contextual |
| `EdgeStroke` (window) | `82,82,107` | 3 | |
| `ShadowStroke` (window) | `21,21,21` | 8.3 | Sits behind the edge stroke and gives the thick double outline |

### Corners

- Every frame with a visible background gets a `UICorner`.
- **The face and the body must use the same `CornerRadius`**, or the lip looks broken.
- Radius: 10 for normal elements, 12–16 for big windows, `UDim.new(1, 0)` for pills and circles.

### Textures

| Texture | Where | Settings |
|---|---|---|
| Tile pattern (`rbxassetid://6927295847`) | Button face | `ScaleType = Tile`, `TileSize` 46–60 px, `ImageTransparency = 0.5` |
| Studs | Window body (`BodyStuds`) | Tile, `ImageTransparency = 0.75` |
| Shine lines | Window header | `ImageTransparency` around 0.6 |

> Always check that a texture asset loads in your own game. Ideally upload your own copy.

### Icons: Free Icon Pack v3.1 (Basic), s� vers�o Outline (obrigat�rio)

Todo `Icon` vem do pack em `assets/icons/` (só as versões **Outline 256px**, já extraídas do zip
`assets/Free Icon Pack v3.1 (Basic).zip`). Nada de emoji, Material Symbols ou Toolbox.

1. **Escolher** em `assets/icons/INDEX.md` (pastas: Animal, Currency, Exclusive, Food, Item, Main,
   Nature, Player, Social, UI). Arquivo: `assets/icons/<Pasta>/<Nome>.png`. "1st"/"2nd" s�o variantes;
   "Golden ..." � a vers�o dourada.
2. **Subir** com `upload_image` do Studio MCP e usar o `rbxassetid://`. Os �cones j� s�o coloridos e
   têm contorno embutido: `ImageColor3` branco, **sem** UIGradient por cima.
3. Guardar os IDs em `UITheme.Icons = { Shop = "rbxassetid://...", ... }`.
4. Licen�a (`assets/icons/License.txt`): uso comercial ok; **n�o** revender nem redistribuir como pack.

#### Quando o �cone pedido n�o existe no pack: criar no PhotoCraft no mesmo estilo

Medido do pack (ex.: `UI/Info 1st.png`). Canvas **256×256, fundo transparente**:
- **Contorno** azul-marinho quase preto `#0A0A33`, ~10–12 px, cantos arredondados, envolvendo a forma toda.
- **Preenchimento chapado** na cor do objeto, com uma **faixa lateral esquerda mais escura/saturada**
  (~20% da largura, acompanhando a borda) que dá volume.
- **Brilho**: faixa diagonal (≈45°) um pouco mais clara cortando a forma, sutil.
- **Símbolo interno** (quando houver) branco, sem contorno próprio, levemente inclinado.
- Forma simples, cartunesca, ocupando ~90% do canvas, levemente torta (nada de geometria perfeita).

Fluxo: `doc_new` 256×256 transparente, desenhar com `command_run` (shapes/paths), `render_preview`
para comparar lado a lado com 2 ícones do pack, depois `doc_save` em
`assets/icons/Custom/<Nome>.png` e adicionar o nome ao `INDEX.md` (se��o Custom).

## 11. Button Anatomy

**This exact tree is used for every button in the game.**

```
<Name>Button [Frame]               BackgroundColor3 = theme.base, BorderSizePixel 0
│                                  UICorner (10)
├─ ButtonBackground [ImageLabel]   Size (1,0, 1,-5)   ← the 5 px left at the bottom is the 3D lip
│   │                              BackgroundColor3 white, Image = tile texture, ImageTransparency 0.5
│   ├─ UICorner (same radius)
│   ├─ BackgroundGradient [UIGradient]   Rotation 90, theme.top → theme.bottom
│   ├─ BackgroundHighlights [CanvasGroup] Size (1,0,1,0), transparent, clips its children
│   │   ├─ NarrowHighlight [Frame]  white, transparency 0.55–0.6, width 12–28, Rotation -20
│   │   └─ WideHighlight   [Frame]  white, transparency 0.55–0.72, width 26–53, Rotation -20
│   └─ InnerStroke [UIStroke]       white, Thickness 3, BorderStrokePosition Inner
│       └─ InnerStrokeGradient [UIGradient]  theme.stroke → white (rotates 60°/s)
├─ Icon [ImageLabel]               optional, �cone Outline do Free Icon Pack (see section 10), aspect 1
├─ Label [TextLabel]               Montserrat 900, white
│   └─ TextOutline [UIStroke]      black 2.5, Contextual
├─ HitTarget [TextButton]          Size (1,0,1,0), BackgroundTransparency 1, Text "",
│                                  AutoButtonColor false, top ZIndex  ← the ONLY input object
├─ ButtonScale [UIScale]           used by the hover/press animation
└─ OuterStroke [UIStroke]          black, Thickness 3
```

**Optional:** a glow (`UIShadow`-style image, BlurRadius 20, theme colour, transparency 0.16) for
the main call-to-action button only.

### Why each part exists

| Part | Job |
|---|---|
| Base frame + 5 px gap | Creates the 3D "lip" without any extra image |
| Tile texture | Gives the face a subtle pattern so it isn't flat |
| Highlights | Two diagonal white bars that make the face look glossy |
| InnerStroke + rotating gradient | A light rim that slowly shimmers |
| OuterStroke | The cartoon black outline |
| HitTarget | One clean click area, so the icon and label never steal input |
| ButtonScale | Lets the animation scale the button without touching `Size` |

---

## 12. Window / Panel Anatomy

```
<Name>Window [Frame]        AnchorPoint (.5,.5), Position (.5,0,.5,0)
│                           BackgroundColor3 50,50,65, Size e.g. 600×370, UICorner 14
├─ Header [Frame]           Size (1,0, 0,86), BackgroundColor3 = theme.base, UICorner
│   ├─ ButtonBackground     same face as a button (gradient + InnerStroke), Size (1,0,1,-5)
│   ├─ ShineLines [ImageLabel]
│   ├─ Icon / Crown         may stick out above the header
│   ├─ TitleShadow [TextLabel]   black copy of Title, Position Y +4
│   ├─ Title [TextLabel]    Montserrat 900, white, TextOutline 3
│   ├─ CloseButton          a Red-theme button, 48×48, AnchorPoint (1,.5), Position (1,-16,.5,0)
│   └─ OuterStroke          black 3–4
├─ Body [Frame]             Position (0,0, 0,86), Size (1,0, 1,-86), transparent, UIPadding 16
├─ BodyStuds [ImageLabel]   studs tile, ImageTransparency 0.75, behind Body
├─ PopScale [UIScale]       the open/close animation scales this
├─ EdgeStroke [UIStroke]    82,82,107, Thickness 3
└─ ShadowStroke [UIStroke]  21,21,21, Thickness 8.3   ← gives the thick double outline
```

> Two `UIStroke`s cannot be on the same object with different thicknesses and both show
> correctly in every case. If the double outline looks wrong, put `ShadowStroke` on a
> transparent `ShadowHolder` frame (same size, `ZIndex 0`) behind the window.

### Big panel layout (Admin / Shop / Index)

```
Window
├─ Header
├─ Sidebar   (left, width ~250)  vertical UIListLayout of Neutral-theme TabButtons (232×60)
├─ Main      (right, fills the rest)
│   └─ Pages   (one Frame per tab, only one Visible at a time)
├─ Templates (CardTemplate, ToggleTemplate, SliderTemplate, ButtonTemplate)
└─ Toasts    (UIListLayout, bottom-right)
```

---

## 13. Animation Rules

All animations use **TweenService**. All timings are settings (section 14), not literals.

| Animation | Target | Values |
|---|---|---|
| Hover | `ButtonScale.Scale` | 1 → **1.06**, 0.18 s, Quad Out |
| Press | `ButtonScale.Scale` | → **0.94**, 0.08 s, Quad Out |
| Release | `ButtonScale.Scale` | → 1.06 (still hovered) or 1, 0.18 s, Back Out |
| Icon tilt on hover | `Icon.Rotation` | 0 → ±8°, 0.18 s |
| Inner stroke shimmer | `InnerStrokeGradient.Rotation` | +60°/s, continuously |
| Window open | `PopScale.Scale` | 0 → 1, **0.3 s, Back Out**, plus `BlurEffect.Size` 0 → 16 in 0.25 s |
| Window close | `PopScale.Scale` | 1 → 0, **0.18 s, Back In**, blur → 0 in 0.2 s |
| Currency counter | displayed number | counts up over 0.5 s, Quad Out, with a "+N" popup (Back Out 0.18 s) |
| Toast in / out | Position / scale | in: Back Out 0.3 s, out: Back In 0.2 s |
| Hover/click SFX | Sound | random pitch ±0.06 so repeated clicks don't sound robotic |

### Rules

1. **Animate `UIScale`, never `Size`.** Tweening `Size` reflows layouts and moves siblings.
2. **One shimmer loop for all buttons.** A single `RenderStepped`/`Heartbeat` connection rotates
   every `InnerStrokeGradient`. Never one loop per button.
3. **Cancel before you play.** Store the last tween per object and `:Cancel()` it before starting
   a new one, so fast hover/unhover can't fight.
4. **Only one window open at a time.** Opening a window closes the current one.
5. **Respect the player's settings.** If the player turned on Reduced Motion / Potato Mode, skip
   the blur and the shimmer.

---

## 14. Code Architecture

### One controller per screen

```
StarterPlayerScripts
└─ Client
    ├─ UIController        (opens/closes windows, owns the blur, one window at a time)
    ├─ ButtonFX            (hover/press/shimmer for every button, one module)
    ├─ HUDController       (currency counters, side buttons)
    └─ ShopController      (fills the shop and fires purchase remotes)
```

### Settings through Attributes

```lua
local function setting(name: string, fallback: any)
	local v = script:GetAttribute(name)
	if v == nil then return fallback end
	return v
end

local HOVER_SCALE = setting("HoverScale", 1.06)
local PRESS_SCALE = setting("PressScale", 0.94)
local HOVER_TIME  = setting("HoverTime", 0.18)
```

Designers can then tweak values in the Properties panel without touching code.

### Signals

Use `BindableEvent`s (or a tiny signal module) for UI-wide events:
`ButtonClicked`, `OpenPage`, `Toast`, `RewardWon`.

### Server authority

```lua
-- ❌ WRONG: the client picks the reward
local reward = rewards[math.random(#rewards)]
playReveal(reward)

-- ✅ RIGHT: the server picks, the client only animates to the answer
local result = Remotes.OpenChest:InvokeServer(chestId)
if result.ok then playReveal(result.reward) end
```

---

## 15. Full Examples

### 15.1 Button builder (shared module)

```lua
-- ReplicatedStorage.Shared.UIBuild
local UITheme = require(script.Parent.UITheme)

local MONTSERRAT = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy)
local TILE = "rbxassetid://6927295847"

local UIBuild = {}

local function corner(parent, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = parent
	return c
end

local function stroke(parent, name, color, thickness, mode)
	local s = Instance.new("UIStroke")
	s.Name = name
	s.Color = color
	s.Thickness = thickness
	s.ApplyStrokeMode = mode or Enum.ApplyStrokeMode.Border
	s.Parent = parent
	return s
end

local function gradient(parent, name, a, b, rotation)
	local g = Instance.new("UIGradient")
	g.Name = name
	g.Color = ColorSequence.new(a, b)
	g.Rotation = rotation or 90
	g.Parent = parent
	return g
end

function UIBuild.Label(text: string, size: number, parent: Instance?)
	local l = Instance.new("TextLabel")
	l.Name = "Label"
	l.BackgroundTransparency = 1
	l.Size = UDim2.fromScale(1, 1)
	l.FontFace = MONTSERRAT
	l.Text = text
	l.TextSize = size
	l.TextColor3 = Color3.new(1, 1, 1)
	l.ZIndex = 3
	stroke(l, "TextOutline", Color3.new(0, 0, 0), 2.5, Enum.ApplyStrokeMode.Contextual)
	l.Parent = parent
	return l
end

--[[
	UIBuild.Button({
		name = "BuyButton", theme = "Green", size = Vector2.new(160, 54),
		text = "BUY", textSize = 24, radius = 10, outline = 3,
	})
]]
function UIBuild.Button(o)
	local t = UITheme[o.theme or "Neutral"]
	local radius = o.radius or 10

	-- Body (the 3D lip colour)
	local btn = Instance.new("Frame")
	btn.Name = o.name or "Button"
	btn.Size = UDim2.fromOffset(o.size.X, o.size.Y)
	btn.BackgroundColor3 = t.base
	btn.BorderSizePixel = 0
	btn.ZIndex = 1
	corner(btn, radius)

	-- Face
	local face = Instance.new("ImageLabel")
	face.Name = "ButtonBackground"
	face.Size = UDim2.new(1, 0, 1, -5)          -- leave 5 px for the lip
	face.BackgroundColor3 = Color3.new(1, 1, 1)
	face.BorderSizePixel = 0
	face.Image = TILE
	face.ScaleType = Enum.ScaleType.Tile
	face.TileSize = UDim2.fromOffset(52, 52)
	face.ImageTransparency = 0.5
	face.ZIndex = 2
	corner(face, radius)
	gradient(face, "BackgroundGradient", t.top, t.bottom, 90)
	face.Parent = btn

	-- Glossy highlights
	local hl = Instance.new("CanvasGroup")
	hl.Name = "BackgroundHighlights"
	hl.Size = UDim2.fromScale(1, 1)
	hl.BackgroundTransparency = 1
	hl.ZIndex = 2
	corner(hl, radius)
	for _, spec in { { "NarrowHighlight", 18, 0.58, 0.25 }, { "WideHighlight", 40, 0.65, 0.42 } } do
		local bar = Instance.new("Frame")
		bar.Name = spec[1]
		bar.AnchorPoint = Vector2.new(0.5, 0.5)
		bar.Position = UDim2.fromScale(spec[4], 0.5)
		bar.Size = UDim2.new(0, spec[2], 2, 0)
		bar.Rotation = -20
		bar.BackgroundColor3 = Color3.new(1, 1, 1)
		bar.BackgroundTransparency = spec[3]
		bar.BorderSizePixel = 0
		bar.Parent = hl
	end
	hl.Parent = face

	-- Shimmering inner rim
	local inner = stroke(face, "InnerStroke", Color3.new(1, 1, 1), 3)
	inner.BorderStrokePosition = Enum.BorderStrokePosition.Inner
	gradient(inner, "InnerStrokeGradient", t.stroke, Color3.new(1, 1, 1), 0)

	-- Label
	if o.text then
		local label = UIBuild.Label(o.text, o.textSize or 22, btn)
		label.Size = UDim2.new(1, -12, 1, -5)
		label.Position = UDim2.fromOffset(6, 0)
	end

	-- Input (top-most)
	local hit = Instance.new("TextButton")
	hit.Name = "HitTarget"
	hit.Size = UDim2.fromScale(1, 1)
	hit.BackgroundTransparency = 1
	hit.Text = ""
	hit.AutoButtonColor = false
	hit.ZIndex = 5
	hit.Parent = btn

	local scale = Instance.new("UIScale")
	scale.Name = "ButtonScale"
	scale.Parent = btn

	stroke(btn, "OuterStroke", Color3.new(0, 0, 0), o.outline or 3)

	btn:AddTag("StyledButton")  -- ButtonFX finds every button by this tag
	return btn
end

return UIBuild
```

### 15.2 Button FX (hover, press, shimmer). One module for the whole game.

```lua
-- StarterPlayerScripts.Client.ButtonFX
local CollectionService = game:GetService("CollectionService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local HOVER, PRESS = 1.06, 0.94
local HOVER_INFO = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local PRESS_INFO = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local BACK_INFO  = TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local SHIMMER_SPEED = 60 -- degrees per second

local gradients = {} :: { [UIGradient]: true }
local running = {} :: { [Instance]: Tween }

local function play(obj, info, goal)
	if running[obj] then running[obj]:Cancel() end
	local tw = TweenService:Create(obj, info, goal)
	running[obj] = tw
	tw:Play()
end

local function setup(btn: Instance)
	local hit = btn:FindFirstChild("HitTarget")
	local scale = btn:FindFirstChild("ButtonScale")
	if not (hit and scale) then return end

	local hovered = false
	hit.MouseEnter:Connect(function() hovered = true;  play(scale, HOVER_INFO, { Scale = HOVER }) end)
	hit.MouseLeave:Connect(function() hovered = false; play(scale, HOVER_INFO, { Scale = 1 }) end)
	hit.MouseButton1Down:Connect(function() play(scale, PRESS_INFO, { Scale = PRESS }) end)
	hit.MouseButton1Up:Connect(function() play(scale, BACK_INFO, { Scale = hovered and HOVER or 1 }) end)

	local g = btn:FindFirstChild("InnerStrokeGradient", true)
	if g then gradients[g] = true end
end

for _, b in CollectionService:GetTagged("StyledButton") do setup(b) end
CollectionService:GetInstanceAddedSignal("StyledButton"):Connect(setup)
CollectionService:GetInstanceRemovedSignal("StyledButton"):Connect(function(b)
	local g = b:FindFirstChild("InnerStrokeGradient", true)
	if g then gradients[g] = nil end
end)

-- ONE loop rotates every shimmer gradient
RunService.RenderStepped:Connect(function(dt)
	for g in gradients do
		if g.Parent then
			g.Rotation = (g.Rotation + SHIMMER_SPEED * dt) % 360
		else
			gradients[g] = nil
		end
	end
end)
```

### 15.3 Window open / close with blur

```lua
-- StarterPlayerScripts.Client.UIController
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local OPEN  = TweenInfo.new(0.30, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local CLOSE = TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.In)

local blur = Lighting:FindFirstChild("UIBlur") or Instance.new("BlurEffect")
blur.Name = "UIBlur"
blur.Size = 0
blur.Parent = Lighting

local current: Frame? = nil
local UIController = {}

function UIController.Close()
	local w = current
	if not w then return end
	current = nil
	local tw = TweenService:Create(w.PopScale, CLOSE, { Scale = 0 })
	tw.Completed:Once(function()
		if current ~= w then w.Visible = false end
	end)
	tw:Play()
	TweenService:Create(blur, TweenInfo.new(0.2), { Size = 0 }):Play()
end

function UIController.Open(window: Frame)
	if current == window then UIController.Close() return end -- toggle
	if current then UIController.Close() end
	current = window
	window.PopScale.Scale = 0
	window.Visible = true
	TweenService:Create(window.PopScale, OPEN, { Scale = 1 }):Play()
	TweenService:Create(blur, TweenInfo.new(0.25), { Size = 16 }):Play()
end

return UIController
```

### 15.4 Putting it together: a side-HUD button that opens the Shop

```lua
local UIBuild = require(game.ReplicatedStorage.Shared.UIBuild)
local UIController = require(script.Parent.UIController)

local hud = script.Parent.Parent:WaitForChild("HUD") -- your HUD ScreenGui
local side = hud.SideButtons                          -- Frame with a vertical UIListLayout

local shopBtn = UIBuild.Button({
	name = "ShopButton", theme = "Gold",
	size = Vector2.new(156, 54), text = "SHOP", textSize = 28, outline = 3,
})
shopBtn.LayoutOrder = 10
shopBtn.Parent = side

shopBtn.HitTarget.Activated:Connect(function()
	UIController.Open(hud.Parent.Windows.ShopWindow)
end)
```

> Use `Activated` (not `MouseButton1Click`) for the real action. It works for mouse, touch and
> gamepad.

### 15.5 Item card template (for grids)

```
ItemCard [Frame]          110×130, BackgroundColor3 30,30,44, UICorner 10, OuterStroke black 3
├─ RarityBar [Frame]      Size (1,0,0,6) at the top, rarity colour
├─ Icon [ImageLabel]      Size (0,72,0,72), AnchorPoint (.5,0), Position (.5,0,0,14), aspect 1
├─ NameLabel [TextLabel]  Montserrat 900, 14, white + outline, bottom area
├─ PriceTag [Frame]       small Green/Gold pill, bottom, ZIndex 4
└─ HitTarget [TextButton] full size, transparent, ZIndex 5
```

---

## 16. Mobile & Performance

### Mobile rules

- **Minimum touch target: 44 × 44 px after scaling.** With `MIN_SCALE = 0.55`, design small
  buttons at **80 px or more**, or raise the minimum scale for touch devices.
- Keep important buttons out of the **bottom-right** (the jump button) and the **bottom-left**
  (the thumbstick).
- Test with the Studio **Device Emulator** on a small phone (e.g. 667 × 375), a tablet and 1080p.
- Use `Activated`, never keyboard-only interactions.

### Performance rules

| Rule | Why |
|---|---|
| One `RenderStepped` loop for all shimmer gradients | 50 loops = 50× the cost |
| Disconnect connections when a window is destroyed | Prevents memory leaks |
| Use `CanvasGroup` sparingly (highlights only) | Each one renders to its own texture |
| Clone templates and re-use cards instead of rebuilding the grid every time | Avoids hitches when a big inventory opens |
| Hide windows with `Visible = false` when closed | Invisible GUIs cost (almost) nothing |
| Turn off blur and shimmer in Potato Mode | Big win on low-end phones |

---

## 17. Common Mistakes

| Mistake | Result | Fix |
|---|---|---|
| Sizes with `Scale` everywhere | Stretched buttons on wide or tall screens | Offset sizes plus `RootScale` |
| Tweening `Size` for hover | Layout jitter, siblings move | Tween `ButtonScale.Scale` |
| `UIStroke` Border mode on a TextLabel | Box outline instead of letter outline | `ApplyStrokeMode = Contextual` |
| Face and body with different corner radius | The lip looks broken at the corners | Same `CornerRadius` on both |
| Clicking the Icon/Label does nothing | Input eaten by a child | One `HitTarget` on top (ZIndex 5) |
| `TextScaled` without a constraint | Giant text on short labels | `UITextSizeConstraint` |
| `SortOrder = Name` | Items in a random-looking order | `SortOrder = LayoutOrder` |
| Client decides rewards or prices | Exploitable | The server decides, the client animates |
| `ResetOnSpawn = true` on the HUD | UI rebuilds and loses state on death | `ResetOnSpawn = false` |
| One shimmer loop per button | Lag on mobile | One shared loop |
| Gradient rotated 0 or -90 | Dark on top looks "upside down" | `Rotation = 90`, bright → dark |

---

## 18. Final Checklist

Before calling a GUI done, check every line:

**Structure**
- [ ] Every button follows the exact anatomy in section 11 (names included).
- [ ] Every window follows section 12 (Header / Body / PopScale / EdgeStroke / ShadowStroke).
- [ ] Repeated items use `UIListLayout` / `UIGridLayout` with `LayoutOrder`.
- [ ] Templates sit in a `Templates` folder with `Visible = false`.

**Scaling & position**
- [ ] Sizes are Offset, designed at a 760 px reference height.
- [ ] One `RootScale` per ScreenGui, clamped 0.55–1.25.
- [ ] Windows use AnchorPoint `(0.5, 0.5)`.
- [ ] Screen-edge items use 0/1 Scale plus a 12 px Offset margin.

**Style**
- [ ] Gradients go top → bottom, bright → dark (`Rotation 90`).
- [ ] Black `OuterStroke` on every button and card; `TextOutline` on every label.
- [ ] Montserrat Heavy (900) everywhere (Pixel font only for retro accents).
- [ ] Every icon is an Outline icon from `assets/icons` (or a PhotoCraft custom in the same style).
- [ ] Colours come from `UITheme`, not typed by hand.

**Behaviour**
- [ ] Only `HitTarget` receives input, and it uses `Activated`.
- [ ] Hover 1.06, press 0.94, window Back Out 0.3 s / Back In 0.18 s.
- [ ] One window open at a time; blur in and out with it.
- [ ] The server decides every result; the client only animates.

**Devices**
- [ ] Tested on a small phone, a tablet and 1080p in the Device Emulator.
- [ ] Touch targets are 44 px or larger after scaling.
- [ ] Nothing important is hidden under the jump button or the thumbstick.
- [ ] Potato Mode turns off blur and shimmer.

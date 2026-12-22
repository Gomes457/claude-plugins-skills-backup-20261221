# Themes

Re-theming only touches **surface** values. Put the chosen block at the bottom of `Theme.luau`, just above
`return Theme`. Keep the role meanings (green = buy, red = close) unless the creator asks otherwise.

## Picking from the brief
1. Match the "Game theme / vibe" line to the closest preset below (spooky → Spooky, winter/snow → Frost, etc.).
2. If the brief gives a **main color**, use it for the window body tint (`Paper`/`PaperTop`) and the `Dark` card
   gradient's hue; if it gives an **accent color**, swap it into whichever gradient is closest in hue.
3. Build every gradient as `{ lighter top, darker bottom }` with the same hue, ~15–25% apart in brightness.
   Keep saturation high — this style never uses gray-ish mid tones except the Gray gradient.
4. White text sits on every gradient, so the **bottom** color must be dark enough for white text (aim for
   luminance below ~60%). Yellows and light teals need a darker bottom than you'd expect.

## Presets

### Classic (default — no block needed)

### Spooky
```lua
Theme.apply({
	Name = "Spooky",
	Colors = { Paper = "2E2440", PaperTop = "3A2E52", PaperCheck = "8C6BC8", Slate = "E8DEFF", Rule = "7A62A8",
		Card = "1E1430", CardBottom = "150E22", CardCheck = "FF9A3D", Tray = "3A2E52", Money = "FFB347", Prestige = "C3FF4F" },
	Gradients = { Red = { "FF7A3D", "D9481A" }, Purple = { "9B5CFF", "5E2BB8" }, Green = { "A6F04F", "4FA82A" },
		Gold = { "FFB347", "E2761A" }, Dark = { "2E2046", "1E1430" }, Title = { "FFD08A", "FF7A3D" } },
	Texture = { PaperChecker = 0.9 },
})
```

### Frost (ice, winter, snow)
```lua
Theme.apply({
	Name = "Frost",
	Colors = { Paper = "BFE3F7", PaperTop = "E4F5FF", Rule = "7FB2D6", Card = "1C3A63", CardBottom = "142B4A",
		CardCheck = "9FE3FF", Money = "7FE8FF" },
	Gradients = { Blue = { "7FE0FF", "2A9BE0" }, Purple = { "8FA6FF", "4F62D9" }, Dark = { "254A7A", "1C3A63" },
		Title = { "FFFFFF", "7FE0FF" } },
})
```

### Candy (sweets, bakery, pastel)
```lua
Theme.apply({
	Name = "Candy",
	Colors = { Paper = "FFD6EC", PaperTop = "FFEAF5", Rule = "E38FBE", Slate = "6B2B57", Card = "5A1E57", CardBottom = "45163F",
		CardCheck = "FFB3E1", Money = "7CF0B5" },
	Gradients = { Red = { "FF6FA8", "E0347A" }, Purple = { "D07AFF", "9A3FE0" }, Blue = { "6FD6FF", "2A9FE0" },
		Green = { "7CF0B5", "2FBF7A" }, Dark = { "6E2A6A", "5A1E57" }, Title = { "FFF0A0", "FF6FA8" } },
})
```

### Jungle (nature, dinos, safari)
```lua
Theme.apply({
	Name = "Jungle",
	Colors = { Paper = "D6E8C3", PaperTop = "EAF4DC", Rule = "8AAE6A", Slate = "33452A", Card = "1F3A26", CardBottom = "162B1C",
		CardCheck = "B8F07A" },
	Gradients = { Green = { "9BE35A", "3E9E2A" }, Gold = { "FFD23F", "D98A14" }, Dark = { "2A4A31", "1F3A26" },
		Title = { "FFF27A", "9BE35A" } },
})
```

### Space (galaxy, sci-fi)
```lua
Theme.apply({
	Name = "Space",
	Colors = { Paper = "1B2140", PaperTop = "262E57", PaperCheck = "6F7DFF", Slate = "DDE3FF", Rule = "5560A8",
		Card = "0F1330", CardBottom = "0A0D22", CardCheck = "7FA0FF", Tray = "262E57" },
	Gradients = { Blue = { "5CC2FF", "2A5FE0" }, Purple = { "B05CFF", "6A2FE0" }, Dark = { "1A1F45", "0F1330" },
		Title = { "9FF7FF", "B05CFF" } },
	Texture = { PaperChecker = 0.9 },
})
```

### Lava (volcano, fire, dragons)
```lua
Theme.apply({
	Name = "Lava",
	Colors = { Paper = "3A2420", PaperTop = "4A2E28", PaperCheck = "FF8A4F", Slate = "FFE2D2", Rule = "A8624A",
		Card = "2A1210", CardBottom = "1E0C0A", CardCheck = "FF9A4F", Tray = "4A2E28", Money = "FFD23F" },
	Gradients = { Red = { "FF6A3D", "D02A1A" }, Gold = { "FFC23F", "F06A14" }, Purple = { "E05CFF", "9A2FC0" },
		Dark = { "3A1A16", "2A1210" }, Title = { "FFF07A", "FF6A3D" } },
	Texture = { PaperChecker = 0.9 },
})
```

### Ocean (water, fishing, beach)
```lua
Theme.apply({
	Name = "Ocean",
	Colors = { Paper = "BFE9F0", PaperTop = "E0F7FA", Rule = "6FB8C8", Slate = "1E4752", Card = "0F3A4A", CardBottom = "0A2B38",
		CardCheck = "7FF0E8" },
	Gradients = { Blue = { "4FD3FF", "1A86D0" }, Teal = { "4FE3D6", "17A89C" }, Dark = { "164A5C", "0F3A4A" },
		Title = { "FFFFFF", "4FE3D6" } },
	Roles = { Shop = "Teal", Inventory = "Blue" },
})
```

**Dark presets** (Spooky, Space, Lava) flip the paper to dark. Section titles and body copy on paper use `Slate`, so
each dark preset sets `Slate` to a light color. If you make a new dark theme, do the same.

## From a reference image
1. Look at the image and note: window body color, header color(s), button colors, card color, outline color, and
   whether it uses a checker/pattern.
2. Map them onto the theme: header + main buttons → the matching `Gradients`, body → `Paper`/`PaperTop`, dark item
   cards → `Card`/`CardBottom`/`Dark`, pattern strength → `Texture`.
3. **Only colors and texture come from the image.** Keep the structure rules (lip, gloss, 3px outline, icon breaking
   out of the header) even if the reference doesn't have them — they are what makes this pack look good.
4. Don't copy logos, characters, text or artwork from the reference.

## Custom checker strength
`Texture = { PaperChecker = 0.86 (subtle, default) | 0.78 (strong) | 1 (off), ButtonChecker = 0.92, CardChecker = 0.84 }`

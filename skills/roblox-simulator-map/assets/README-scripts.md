# Example scripts (OPTIONAL)

The map the skill builds comes out **clean, with no scripts**. The only thing always installed is the builder:

- `MapBuilder.lua` → `ServerStorage.MapTools.MapBuilder` (ModuleScript, only for building; it doesn't run in the game).
- `themes/ThemeNN_*.lua` → child ModuleScripts of `MapBuilder` with the same name (the themes you design for the user; the builder loads them by itself). Start from `themes/Theme00_Template.lua.txt`.

These folders are **examples** and are installed only if the user asks:

| Folder | File | Where it goes |
|---|---|---|
| `launch-line/` | `LaunchConfig.lua` | ReplicatedStorage (ModuleScript) |
| | `LaunchLineServer.server.lua` | ServerScriptService (Script) |
| | `LaunchLineClient.client.lua` | StarterPlayerScripts (LocalScript) |
| `plots/` | `PlotService.server.lua` | ServerScriptService (Script): assigns a plot, takes the owner to their `Entrance`, grows the fence |
| | `PlotPropsClient.client.lua` | StarterPlayerScripts (LocalScript): the owner's personal shop and training spot |

They are loaded into Studio with the local server (`python -m http.server 34999 --bind 127.0.0.1` from `assets/`) and `HttpService:GetAsync` to fill `.Source`.

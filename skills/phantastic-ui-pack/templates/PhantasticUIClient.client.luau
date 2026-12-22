-- StarterPlayer.StarterPlayerScripts.PhantasticUIClient (LocalScript)
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local UI = require(ReplicatedStorage:WaitForChild("PhantasticUI")).start()

-- Other client scripts can reach the UI through this shared reference:
--     local UI = shared.PhantasticUI
--     UI.Data.Player.Cash = 1000; UI.refresh()
shared.PhantasticUI = UI

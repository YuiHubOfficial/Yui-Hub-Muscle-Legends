local cloneref = (type(cloneref) == "function" and cloneref) or function(inst)
    return inst
end

local Players = cloneref(game:GetService("Players"))
local localPlayer = Players.LocalPlayer

if not localPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
    localPlayer = Players.LocalPlayer
end

local kickMessage = "illegal activity\npay first gng🥀"

if localPlayer then
    pcall(function()
        localPlayer:Kick(kickMessage)
    end)
end

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local RocketParts = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("RocketParts"))
local DataManager = require(script.Parent:WaitForChild("DataManager"))

local LaunchManager = {}
local LAUNCH_COOLDOWN = 5
local playerCooldowns = {}

function LaunchManager.launchRocket(player: Player): (boolean, number?)
    if playerCooldowns[player.UserId] then
        local elapsed = tick() - playerCooldowns[player.UserId]
        if elapsed < LAUNCH_COOLDOWN then
            return false, nil
        end
    end
    
    local equippedParts = DataManager.getEquippedParts(player)
    
    if not equippedParts.NoseCone or equippedParts.NoseCone == "" then
        return false, nil
    end
    if not equippedParts.Body or equippedParts.Body == "" then
        return false, nil
    end
    if not equippedParts.FuelTank or equippedParts.FuelTank == "" then
        return false, nil
    end
    if not equippedParts.Engine or equippedParts.Engine == "" then
        return false, nil
    end
    
    local launchValue = RocketParts.calculateLaunchValue(equippedParts)
    local reward = math.floor(launchValue * 1.5)
    
    DataManager.addMoney(player, reward)
    
    playerCooldowns[player.UserId] = tick()
    
    return true, reward
end

function LaunchManager.onPlayerRemoving(player: Player)
    playerCooldowns[player.UserId] = nil
end

return LaunchManager
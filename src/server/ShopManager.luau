local ReplicatedStorage = game:GetService("ReplicatedStorage")

local RocketParts = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("RocketParts"))
local DataManager = require(script.Parent:WaitForChild("DataManager"))

local ShopManager = {}

function ShopManager.purchasePart(player: Player, partId: string): (boolean, string?)
    local part = RocketParts.getPart(partId)
    if not part then
        return false, "Invalid part"
    end
    
    if DataManager.isPartOwned(player, partId) then
        return false, "Already owned"
    end
    
    if DataManager.getMoney(player) < part.cost then
        return false, "Not enough money!"
    end
    
    DataManager.removeMoney(player, part.cost)
    DataManager.addPart(player, partId)
    
    return true, nil
end

function ShopManager.equipPart(player: Player, category: string, partId: string): (boolean, string?)
    if partId == "" then
        DataManager.equipPart(player, category, "")
        return true, nil
    end
    
    if not DataManager.isPartOwned(player, partId) then
        return false, "Part not owned"
    end
    
    local part = RocketParts.getPart(partId)
    if not part then
        return false, "Invalid part"
    end
    
    if part.category ~= category then
        return false, "Invalid category"
    end
    
    local success = DataManager.equipPart(player, category, partId)
    if success then
        return true, nil
    else
        return false, "Failed to equip"
    end
end

function ShopManager.getOwnedParts(player: Player): { [string]: boolean }
    local data = DataManager.getPlayerData(player)
    if data then
        return data.ownedParts
    end
    return {}
end

function ShopManager.getEquippedParts(player: Player): { [string]: string }
    return DataManager.getEquippedParts(player)
end

return ShopManager
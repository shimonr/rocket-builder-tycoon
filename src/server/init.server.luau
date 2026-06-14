local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local DataManager = require(script:WaitForChild("DataManager"))
local ShopManager = require(script:WaitForChild("ShopManager"))
local LaunchManager = require(script:WaitForChild("LaunchManager"))
local LaunchPad = require(script:WaitForChild("LaunchPad"))

local function setupRemoteEvents()
    local events = Instance.new("Folder")
    events.Name = "RemoteEvents"
    events.Parent = ReplicatedStorage

    local eventNames = {
        "MoneyUpdated",
        "OwnershipUpdated",
        "EquipUpdated",
        "PurchasePart",
        "EquipPart",
        "LaunchRocket",
        "LaunchCompleted",
    }

    for _, name in eventNames do
        local event = Instance.new("RemoteEvent")
        event.Name = name
        event.Parent = events
    end

    local func = Instance.new("RemoteFunction")
    func.Name = "GetShopData"
    func.Parent = events

    return events
end

local function setupRemotes(events)
    local RocketParts = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("RocketParts"))

    events.PurchasePart.OnServerEvent:Connect(function(player, partId)
        local success, error = ShopManager.purchasePart(player, partId)
        if not success then
            warn(player.Name .. " failed to purchase " .. partId .. ": " .. (error or "unknown"))
        end
    end)

    events.EquipPart.OnServerEvent:Connect(function(player, category, partId)
        local success, error = ShopManager.equipPart(player, category, partId)
        if not success then
            warn(player.Name .. " failed to equip " .. partId .. ": " .. (error or "unknown"))
        end
    end)

    events.LaunchRocket.OnServerEvent:Connect(function(player)
        local success, reward = LaunchManager.launchRocket(player)
        if success then
            events.LaunchCompleted:FireClient(player, reward)
        else
            warn(player.Name .. " failed to launch rocket")
        end
    end)

    events.GetShopData.OnServerInvoke = function(player)
        return {
            parts = RocketParts.getAllParts(),
            ownedParts = ShopManager.getOwnedParts(player),
            equippedParts = ShopManager.getEquippedParts(player),
        }
    end
end

local events = setupRemoteEvents()
setupRemotes(events)

Players.PlayerAdded:Connect(function(player)
    DataManager.onPlayerAdded(player)
end)

Players.PlayerRemoving:Connect(function(player)
    DataManager.onPlayerRemoving(player)
    LaunchManager.onPlayerRemoving(player)
end)

DataManager.startAutoSave()

LaunchPad.init()

print("Rocket Builder Tycoon server initialized!")
local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local RocketParts = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("RocketParts"))

local DataManager = {}
local playerData = {}

local dataStore = nil
local success, store = pcall(function()
    return DataStoreService:GetDataStore("RocketBuilderTycoon")
end)
if success then
    dataStore = store
else
    warn("DataStore not available in Studio mode")
end

local SAVE_KEY = "PlayerData_"
local AUTO_SAVE_INTERVAL = 120

local function getRemoteEvents()
    return ReplicatedStorage:WaitForChild("RemoteEvents", 10)
end

function DataManager.loadPlayerData(player: Player)
    local data = {
        money = 0,
        ownedParts = {},
        equippedParts = {
            NoseCone = "nosecone_basic",
            Body = "body_basic",
            FuelTank = "fuel_basic",
            Engine = "engine_basic",
            Wings = "",
        },
    }

    if dataStore then
        local key = SAVE_KEY .. player.UserId
        local success, savedData = pcall(function()
            return dataStore:GetAsync(key)
        end)

        if success and savedData then
            data.money = savedData.money or 0
            data.ownedParts = savedData.ownedParts or {}
            data.equippedParts = savedData.equippedParts or data.equippedParts
            print("Loaded data for " .. player.Name)
        else
            print("Created new data for " .. player.Name)
        end
    else
        print("Studio mode: using default data for " .. player.Name)
    end

    playerData[player.UserId] = data
    return data
end

function DataManager.savePlayerData(player: Player)
    local data = playerData[player.UserId]
    if not data or not dataStore then return end

    local key = SAVE_KEY .. player.UserId
    local success, err = pcall(function()
        dataStore:SetAsync(key, data)
    end)

    if success then
        print("Saved data for " .. player.Name)
    else
        warn("Failed to save data for " .. player.Name .. ": " .. err)
    end
end

function DataManager.getPlayerData(player: Player)
    return playerData[player.UserId]
end

function DataManager.getMoney(player: Player): number
    local data = playerData[player.UserId]
    if data then
        return data.money
    end
    return 0
end

function DataManager.addMoney(player: Player, amount: number)
    local data = playerData[player.UserId]
    if data then
        data.money = data.money + amount
        DataManager.fireMoneyUpdate(player, data.money)
    end
end

function DataManager.removeMoney(player: Player, amount: number): boolean
    local data = playerData[player.UserId]
    if data and data.money >= amount then
        data.money = data.money - amount
        DataManager.fireMoneyUpdate(player, data.money)
        return true
    end
    return false
end

function DataManager.fireMoneyUpdate(player: Player, money: number)
    local events = getRemoteEvents()
    if events then
        local event = events:FindFirstChild("MoneyUpdated")
        if event then
            event:FireClient(player, money)
        end
    end
end

function DataManager.isPartOwned(player: Player, partId: string): boolean
    local data = playerData[player.UserId]
    if data then
        return data.ownedParts[partId] == true
    end
    return false
end

function DataManager.addPart(player: Player, partId: string)
    local data = playerData[player.UserId]
    if data then
        data.ownedParts[partId] = true
        DataManager.fireOwnershipUpdate(player)
    end
end

function DataManager.fireOwnershipUpdate(player: Player)
    local events = getRemoteEvents()
    if events then
        local event = events:FindFirstChild("OwnershipUpdated")
        if event then
            local data = playerData[player.UserId]
            event:FireClient(player, data.ownedParts, data.equippedParts)
        end
    end
end

function DataManager.equipPart(player: Player, category: string, partId: string): boolean
    local data = playerData[player.UserId]
    if data and data.ownedParts[partId] then
        local part = RocketParts.getPart(partId)
        if part and part.category == category then
            data.equippedParts[category] = partId
            DataManager.fireEquipUpdate(player, data.equippedParts)
            return true
        end
    end
    return false
end

function DataManager.getEquippedParts(player: Player): { [string]: string }
    local data = playerData[player.UserId]
    if data then
        return data.equippedParts
    end
    return {}
end

function DataManager.fireEquipUpdate(player: Player, equippedParts: { [string]: string })
    local events = getRemoteEvents()
    if events then
        local event = events:FindFirstChild("EquipUpdated")
        if event then
            event:FireClient(player, equippedParts)
        end
    end
end

function DataManager.startAutoSave()
    spawn(function()
        while true do
            wait(AUTO_SAVE_INTERVAL)
            for _, player in Players:GetPlayers() do
                DataManager.savePlayerData(player)
            end
        end
    end)
end

function DataManager.onPlayerAdded(player: Player)
    DataManager.loadPlayerData(player)
    local data = DataManager.getPlayerData(player)

    local events = getRemoteEvents()
    if events then
        local moneyEvent = events:FindFirstChild("MoneyUpdated")
        if moneyEvent then
            moneyEvent:FireClient(player, data.money)
        end

        local ownershipEvent = events:FindFirstChild("OwnershipUpdated")
        if ownershipEvent then
            ownershipEvent:FireClient(player, data.ownedParts, data.equippedParts)
        end
    end
end

function DataManager.onPlayerRemoving(player: Player)
    DataManager.savePlayerData(player)
    playerData[player.UserId] = nil
end

return DataManager
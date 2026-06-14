local LaunchManager = require(game:GetService("ServerScriptService"):WaitForChild("Server"):WaitForChild("LaunchManager"))
local DataManager = require(game:GetService("ServerScriptService"):WaitForChild("Server"):WaitForChild("DataManager"))

local function test(name, fn)
    local success, err = pcall(fn)
    if success then
        print("[PASS] " .. name)
    else
        print("[FAIL] " .. name .. ": " .. tostring(err))
    end
end

local function assert(condition, message)
    if not condition then
        error(message or "Assertion failed")
    end
end

local function assertEquals(actual, expected, message)
    if actual ~= expected then
        error((message or " assertEquals") .. " expected " .. tostring(expected) .. " got " .. tostring(actual))
    end
end

test("LaunchManager.launchRocket succeeds with valid rocket", function()
    local mockPlayer = {UserId = 77777}
    DataManager.loadPlayerData(mockPlayer)
    local success, reward = LaunchManager.launchRocket(mockPlayer)
    assert(success, "Launch should succeed")
    assert(reward > 0, "Reward should be positive")
end)

test("LaunchManager.launchRocket gives money reward", function()
    local mockPlayer = {UserId = 77776}
    DataManager.loadPlayerData(mockPlayer)
    local _, reward = LaunchManager.launchRocket(mockPlayer)
    local money = DataManager.getMoney(mockPlayer)
    assertEquals(money, reward, "Money should equal reward")
end)

test("LaunchManager.launchRocket fails on cooldown", function()
    local mockPlayer = {UserId = 77775}
    DataManager.loadPlayerData(mockPlayer)
    LaunchManager.launchRocket(mockPlayer)
    local success, _ = LaunchManager.launchRocket(mockPlayer)
    assert(not success, "Should fail on cooldown")
end)

test("LaunchManager.launchRocket respects cooldown", function()
    local mockPlayer = {UserId = 77774}
    DataManager.loadPlayerData(mockPlayer)
    LaunchManager.launchRocket(mockPlayer)
    LaunchManager.onPlayerRemoving(mockPlayer)
    DataManager.loadPlayerData(mockPlayer)
    local success, _ = LaunchManager.launchRocket(mockPlayer)
    assert(success, "Should succeed after clearing cooldown")
end)

test("LaunchManager gives higher reward for better parts", function()
    local mockPlayer1 = {UserId = 77773}
    local mockPlayer2 = {UserId = 77772}
    DataManager.loadPlayerData(mockPlayer1)
    DataManager.loadPlayerData(mockPlayer2)
    
    DataManager.addMoney(mockPlayer2, 1000)
    DataManager.addPart(mockPlayer2, "engine_plasma")
    DataManager.equipPart(mockPlayer2, "Engine", "engine_plasma")
    
    local _, reward1 = LaunchManager.launchRocket(mockPlayer1)
    LaunchManager.onPlayerRemoving(mockPlayer1)
    DataManager.loadPlayerData(mockPlayer1)
    local _, reward2 = LaunchManager.launchRocket(mockPlayer2)
    
    assert(reward2 > reward1, "Better parts should give higher reward")
end)

print("\n=== LaunchManager Tests Complete ===")
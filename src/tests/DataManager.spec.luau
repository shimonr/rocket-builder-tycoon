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

local function assertNotNil(value, message)
    if value == nil then
        error(message or "Value is nil")
    end
end

test("DataManager.getMoney returns 0 for new player", function()
    local mockPlayer = {UserId = 99999}
    DataManager.loadPlayerData(mockPlayer)
    local money = DataManager.getMoney(mockPlayer)
    assertEquals(money, 0)
end)

test("DataManager.addMoney increases money", function()
    local mockPlayer = {UserId = 99998}
    DataManager.loadPlayerData(mockPlayer)
    DataManager.addMoney(mockPlayer, 100)
    local money = DataManager.getMoney(mockPlayer)
    assertEquals(money, 100)
end)

test("DataManager.removeMoney decreases money", function()
    local mockPlayer = {UserId = 99997}
    DataManager.loadPlayerData(mockPlayer)
    DataManager.addMoney(mockPlayer, 100)
    local success = DataManager.removeMoney(mockPlayer, 50)
    assert(success)
    local money = DataManager.getMoney(mockPlayer)
    assertEquals(money, 50)
end)

test("DataManager.removeMoney fails with insufficient funds", function()
    local mockPlayer = {UserId = 99996}
    DataManager.loadPlayerData(mockPlayer)
    DataManager.addMoney(mockPlayer, 10)
    local success = DataManager.removeMoney(mockPlayer, 50)
    assert(not success, "Should fail with insufficient funds")
    local money = DataManager.getMoney(mockPlayer)
    assertEquals(money, 10, "Money should not change")
end)

test("DataManager.isPartOwned returns false for unowned part", function()
    local mockPlayer = {UserId = 99995}
    DataManager.loadPlayerData(mockPlayer)
    local owned = DataManager.isPartOwned(mockPlayer, "nosecone_streamlined")
    assert(not owned)
end)

test("DataManager.addPart marks part as owned", function()
    local mockPlayer = {UserId = 99994}
    DataManager.loadPlayerData(mockPlayer)
    DataManager.addPart(mockPlayer, "nosecone_streamlined")
    local owned = DataManager.isPartOwned(mockPlayer, "nosecone_streamlined")
    assert(owned)
end)

test("DataManager.equipPart equips valid part", function()
    local mockPlayer = {UserId = 99993}
    DataManager.loadPlayerData(mockPlayer)
    DataManager.addPart(mockPlayer, "nosecone_streamlined")
    local success = DataManager.equipPart(mockPlayer, "NoseCone", "nosecone_streamlined")
    assert(success)
    local equipped = DataManager.getEquippedParts(mockPlayer)
    assertEquals(equipped.NoseCone, "nosecone_streamlined")
end)

test("DataManager.equipPart fails for unowned part", function()
    local mockPlayer = {UserId = 99992}
    DataManager.loadPlayerData(mockPlayer)
    local success = DataManager.equipPart(mockPlayer, "NoseCone", "nosecone_streamlined")
    assert(not success, "Should fail for unowned part")
end)

test("DataManager.getEquippedParts returns default parts", function()
    local mockPlayer = {UserId = 99991}
    DataManager.loadPlayerData(mockPlayer)
    local equipped = DataManager.getEquippedParts(mockPlayer)
    assertNotNil(equipped)
    assertEquals(equipped.NoseCone, "nosecone_basic")
    assertEquals(equipped.Body, "body_basic")
    assertEquals(equipped.FuelTank, "fuel_basic")
    assertEquals(equipped.Engine, "engine_basic")
    assertEquals(equipped.Wings, "")
end)

test("DataManager.onPlayerAdding creates default data", function()
    local mockPlayer = {UserId = 99990}
    DataManager.onPlayerAdded(mockPlayer)
    local data = DataManager.getPlayerData(mockPlayer)
    assertNotNil(data)
    assertEquals(data.money, 0)
    assertNotNil(data.ownedParts)
    assertNotNil(data.equippedParts)
end)

print("\n=== DataManager Tests Complete ===")
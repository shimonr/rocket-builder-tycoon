local ShopManager = require(game:GetService("ServerScriptService"):WaitForChild("Server"):WaitForChild("ShopManager"))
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

test("ShopManager.purchasePart succeeds with enough money", function()
    local mockPlayer = {UserId = 88888}
    DataManager.loadPlayerData(mockPlayer)
    DataManager.addMoney(mockPlayer, 200)
    local success, error = ShopManager.purchasePart(mockPlayer, "nosecone_streamlined")
    assert(success, "Purchase should succeed: " .. tostring(error))
end)

test("ShopManager.purchasePart fails with insufficient money", function()
    local mockPlayer = {UserId = 88887}
    DataManager.loadPlayerData(mockPlayer)
    DataManager.addMoney(mockPlayer, 10)
    local success, error = ShopManager.purchasePart(mockPlayer, "nosecone_streamlined")
    assert(not success, "Purchase should fail")
    assertEquals(error, "Not enough money!")
end)

test("ShopManager.purchasePart fails for invalid part", function()
    local mockPlayer = {UserId = 88886}
    DataManager.loadPlayerData(mockPlayer)
    DataManager.addMoney(mockPlayer, 1000)
    local success, error = ShopManager.purchasePart(mockPlayer, "invalid_part")
    assert(not success, "Purchase should fail for invalid part")
    assertEquals(error, "Invalid part")
end)

test("ShopManager.purchasePart fails for already owned part", function()
    local mockPlayer = {UserId = 88885}
    DataManager.loadPlayerData(mockPlayer)
    DataManager.addMoney(mockPlayer, 500)
    ShopManager.purchasePart(mockPlayer, "nosecone_streamlined")
    local success, error = ShopManager.purchasePart(mockPlayer, "nosecone_streamlined")
    assert(not success, "Purchase should fail for owned part")
    assertEquals(error, "Already owned")
end)

test("ShopManager.purchasePart deducts money", function()
    local mockPlayer = {UserId = 88884}
    DataManager.loadPlayerData(mockPlayer)
    DataManager.addMoney(mockPlayer, 500)
    ShopManager.purchasePart(mockPlayer, "nosecone_streamlined")
    local money = DataManager.getMoney(mockPlayer)
    assertEquals(money, 400, "Should deduct 100 for nosecone_streamlined")
end)

test("ShopManager.purchasePart adds part to inventory", function()
    local mockPlayer = {UserId = 88883}
    DataManager.loadPlayerData(mockPlayer)
    DataManager.addMoney(mockPlayer, 500)
    ShopManager.purchasePart(mockPlayer, "nosecone_streamlined")
    local owned = ShopManager.getOwnedParts(mockPlayer)
    assert(owned["nosecone_streamlined"], "Part should be owned")
end)

test("ShopManager.equipPart succeeds for owned part", function()
    local mockPlayer = {UserId = 88882}
    DataManager.loadPlayerData(mockPlayer)
    DataManager.addMoney(mockPlayer, 500)
    ShopManager.purchasePart(mockPlayer, "nosecone_streamlined")
    local success, error = ShopManager.equipPart(mockPlayer, "NoseCone", "nosecone_streamlined")
    assert(success, "Equip should succeed: " .. tostring(error))
end)

test("ShopManager.equipPart fails for unowned part", function()
    local mockPlayer = {UserId = 88881}
    DataManager.loadPlayerData(mockPlayer)
    local success, error = ShopManager.equipPart(mockPlayer, "NoseCone", "nosecone_streamlined")
    assert(not success, "Equip should fail for unowned part")
    assertEquals(error, "Part not owned")
end)

test("ShopManager.equipPart fails for wrong category", function()
    local mockPlayer = {UserId = 88880}
    DataManager.loadPlayerData(mockPlayer)
    DataManager.addMoney(mockPlayer, 500)
    ShopManager.purchasePart(mockPlayer, "nosecone_streamlined")
    local success, error = ShopManager.equipPart(mockPlayer, "Body", "nosecone_streamlined")
    assert(not success, "Equip should fail for wrong category")
    assertEquals(error, "Invalid category")
end)

test("ShopManager.getEquippedParts returns equipped parts", function()
    local mockPlayer = {UserId = 88879}
    DataManager.loadPlayerData(mockPlayer)
    local equipped = ShopManager.getEquippedParts(mockPlayer)
    assertEquals(equipped.NoseCone, "nosecone_basic")
end)

print("\n=== ShopManager Tests Complete ===")
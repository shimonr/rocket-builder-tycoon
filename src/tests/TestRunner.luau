local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local function runTests()
    print("\n========================================")
    print("  Rocket Builder Tycoon - Test Suite")
    print("========================================\n")
    
    local passed = 0
    local failed = 0
    local errors = {}
    
    local function test(name, fn)
        local success, err = pcall(fn)
        if success then
            passed = passed + 1
            print("[PASS] " .. name)
        else
            failed = failed + 1
            print("[FAIL] " .. name)
            print("       Error: " .. tostring(err))
            table.insert(errors, {name = name, error = err})
        end
    end
    
    local function assert(condition, message)
        if not condition then
            error(message or "Assertion failed")
        end
    end
    
    local function assertEquals(actual, expected, message)
        if actual ~= expected then
            error((message or "assertEquals") .. " expected " .. tostring(expected) .. " got " .. tostring(actual))
        end
    end
    
    local function assertNotNil(value, message)
        if value == nil then
            error(message or "Value is nil")
        end
    end
    
    print("--- RocketParts Tests ---")
    
    local RocketParts = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("RocketParts"))
    
    test("getPart returns valid part", function()
        local part = RocketParts.getPart("nosecone_basic")
        assertNotNil(part)
        assertEquals(part.name, "Basic Nose Cone")
    end)
    
    test("getPart returns nil for invalid id", function()
        local part = RocketParts.getPart("invalid")
        assertEquals(part, nil)
    end)
    
    test("getAllParts returns 25 parts", function()
        local parts = RocketParts.getAllParts()
        local count = 0
        for _ in pairs(parts) do count = count + 1 end
        assertEquals(count, 25)
    end)
    
    test("getPartsByCategory returns correct count", function()
        local noseCones = RocketParts.getPartsByCategory("NoseCone")
        assertEquals(#noseCones, 5)
    end)
    
    test("calculateLaunchValue sums correctly", function()
        local value = RocketParts.calculateLaunchValue({
            NoseCone = "nosecone_basic",
            Body = "body_basic",
            FuelTank = "fuel_basic",
            Engine = "engine_basic",
        })
        assertEquals(value, 40)
    end)
    
    test("calculateTotalStats returns all stats", function()
        local stats = RocketParts.calculateTotalStats({
            NoseCone = "nosecone_basic",
            Body = "body_basic",
            FuelTank = "fuel_basic",
            Engine = "engine_basic",
        })
        assertNotNil(stats.launchValue)
        assertNotNil(stats.fuelCapacity)
        assertNotNil(stats.stability)
        assertNotNil(stats.thrust)
    end)
    
    print("\n--- DataManager Tests ---")
    
    local DataManager = require(ServerScriptService:WaitForChild("Server"):WaitForChild("DataManager"))
    
    test("loadPlayerData creates default data", function()
        local mockPlayer = {UserId = 66666}
        DataManager.loadPlayerData(mockPlayer)
        local data = DataManager.getPlayerData(mockPlayer)
        assertNotNil(data)
        assertEquals(data.money, 0)
    end)
    
    test("addMoney increases balance", function()
        local mockPlayer = {UserId = 66665}
        DataManager.loadPlayerData(mockPlayer)
        DataManager.addMoney(mockPlayer, 100)
        assertEquals(DataManager.getMoney(mockPlayer), 100)
    end)
    
    test("removeMoney decreases balance", function()
        local mockPlayer = {UserId = 66664}
        DataManager.loadPlayerData(mockPlayer)
        DataManager.addMoney(mockPlayer, 100)
        DataManager.removeMoney(mockPlayer, 30)
        assertEquals(DataManager.getMoney(mockPlayer), 70)
    end)
    
    test("removeMoney fails with insufficient funds", function()
        local mockPlayer = {UserId = 66663}
        DataManager.loadPlayerData(mockPlayer)
        DataManager.addMoney(mockPlayer, 10)
        local success = DataManager.removeMoney(mockPlayer, 50)
        assert(not success)
    end)
    
    test("addPart marks as owned", function()
        local mockPlayer = {UserId = 66662}
        DataManager.loadPlayerData(mockPlayer)
        DataManager.addPart(mockPlayer, "nosecone_streamlined")
        assert(DataManager.isPartOwned(mockPlayer, "nosecone_streamlined"))
    end)
    
    test("equipPart works for owned part", function()
        local mockPlayer = {UserId = 66661}
        DataManager.loadPlayerData(mockPlayer)
        DataManager.addPart(mockPlayer, "nosecone_streamlined")
        local success = DataManager.equipPart(mockPlayer, "NoseCone", "nosecone_streamlined")
        assert(success)
        assertEquals(DataManager.getEquippedParts(mockPlayer).NoseCone, "nosecone_streamlined")
    end)
    
    test("getEquippedParts returns defaults", function()
        local mockPlayer = {UserId = 66660}
        DataManager.loadPlayerData(mockPlayer)
        local equipped = DataManager.getEquippedParts(mockPlayer)
        assertEquals(equipped.NoseCone, "nosecone_basic")
        assertEquals(equipped.Engine, "engine_basic")
    end)
    
    print("\n--- ShopManager Tests ---")
    
    local ShopManager = require(ServerScriptService:WaitForChild("Server"):WaitForChild("ShopManager"))
    
    test("purchasePart succeeds with enough money", function()
        local mockPlayer = {UserId = 55555}
        DataManager.loadPlayerData(mockPlayer)
        DataManager.addMoney(mockPlayer, 200)
        local success = ShopManager.purchasePart(mockPlayer, "nosecone_streamlined")
        assert(success)
    end)
    
    test("purchasePart fails without money", function()
        local mockPlayer = {UserId = 55554}
        DataManager.loadPlayerData(mockPlayer)
        local success, err = ShopManager.purchasePart(mockPlayer, "nosecone_streamlined")
        assert(not success)
        assertEquals(err, "Not enough money!")
    end)
    
    test("purchasePart fails for duplicate", function()
        local mockPlayer = {UserId = 55553}
        DataManager.loadPlayerData(mockPlayer)
        DataManager.addMoney(mockPlayer, 500)
        ShopManager.purchasePart(mockPlayer, "nosecone_streamlined")
        local success, err = ShopManager.purchasePart(mockPlayer, "nosecone_streamlined")
        assert(not success)
        assertEquals(err, "Already owned")
    end)
    
    test("equipPart fails for unowned", function()
        local mockPlayer = {UserId = 55552}
        DataManager.loadPlayerData(mockPlayer)
        local success, err = ShopManager.equipPart(mockPlayer, "NoseCone", "nosecone_streamlined")
        assert(not success)
        assertEquals(err, "Part not owned")
    end)
    
    print("\n--- LaunchManager Tests ---")
    
    local LaunchManager = require(ServerScriptService:WaitForChild("Server"):WaitForChild("LaunchManager"))
    
    test("launchRocket succeeds with valid rocket", function()
        local mockPlayer = {UserId = 44444}
        DataManager.loadPlayerData(mockPlayer)
        local success, reward = LaunchManager.launchRocket(mockPlayer)
        assert(success)
        assert(reward > 0)
    end)
    
    test("launchRocket adds money", function()
        local mockPlayer = {UserId = 44443}
        DataManager.loadPlayerData(mockPlayer)
        local _, reward = LaunchManager.launchRocket(mockPlayer)
        assertEquals(DataManager.getMoney(mockPlayer), reward)
    end)
    
    test("launchRocket fails on cooldown", function()
        local mockPlayer = {UserId = 44442}
        DataManager.loadPlayerData(mockPlayer)
        LaunchManager.launchRocket(mockPlayer)
        local success = LaunchManager.launchRocket(mockPlayer)
        assert(not success)
    end)
    
    test("clearing player removes cooldown", function()
        local mockPlayer = {UserId = 44441}
        DataManager.loadPlayerData(mockPlayer)
        LaunchManager.launchRocket(mockPlayer)
        LaunchManager.onPlayerRemoving(mockPlayer)
        DataManager.loadPlayerData(mockPlayer)
        local success = LaunchManager.launchRocket(mockPlayer)
        assert(success)
    end)
    
    print("\n========================================")
    print("  Results: " .. passed .. " passed, " .. failed .. " failed")
    print("========================================\n")
    
    if failed > 0 then
        print("Failed tests:")
        for _, err in errors do
            print("  - " .. err.name .. ": " .. err.error)
        end
    end
    
    return passed, failed
end

return runTests
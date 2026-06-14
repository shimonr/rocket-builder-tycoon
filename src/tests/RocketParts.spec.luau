local RocketParts = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("RocketParts"))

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

test("RocketParts.getPart returns valid part", function()
    local part = RocketParts.getPart("nosecone_basic")
    assertNotNil(part)
    assertEquals(part.name, "Basic Nose Cone")
    assertEquals(part.category, "NoseCone")
    assertEquals(part.cost, 0)
end)

test("RocketParts.getPart returns nil for invalid id", function()
    local part = RocketParts.getPart("invalid_part")
    assertEquals(part, nil)
end)

test("RocketParts.getAllParts returns all parts", function()
    local parts = RocketParts.getAllParts()
    assertNotNil(parts)
    local count = 0
    for _ in pairs(parts) do
        count = count + 1
    end
    assertEquals(count, 25, "Should have 25 parts")
end)

test("RocketParts.getPartsByCategory returns correct parts", function()
    local noseCones = RocketParts.getPartsByCategory("NoseCone")
    assertNotNil(noseCones)
    assertEquals(#noseCones, 5, "Should have 5 nose cones")
    
    for _, part in noseCones do
        assertEquals(part.category, "NoseCone")
    end
end)

test("RocketParts.getCategories returns all categories", function()
    local categories = RocketParts.getCategories()
    assertNotNil(categories)
    assertEquals(#categories, 5, "Should have 5 categories")
end)

test("RocketParts.calculateLaunchValue sums part values", function()
    local equipped = {
        NoseCone = "nosecone_basic",
        Body = "body_basic",
        FuelTank = "fuel_basic",
        Engine = "engine_basic",
        Wings = "",
    }
    local value = RocketParts.calculateLaunchValue(equipped)
    assertEquals(value, 40, "Basic rocket should have launch value of 40")
end)

test("RocketParts.calculateLaunchValue handles empty parts", function()
    local equipped = {}
    local value = RocketParts.calculateLaunchValue(equipped)
    assertEquals(value, 0)
end)

test("RocketParts.calculateTotalStats returns correct stats", function()
    local equipped = {
        NoseCone = "nosecone_basic",
        Body = "body_basic",
        FuelTank = "fuel_basic",
        Engine = "engine_basic",
        Wings = "",
    }
    local stats = RocketParts.calculateTotalStats(equipped)
    assertNotNil(stats)
    assertEquals(stats.launchValue, 40)
    assertEquals(stats.fuelCapacity, 25)
    assertEquals(stats.stability, 4)
    assertEquals(stats.thrust, 20)
end)

test("Parts have required properties", function()
    local parts = RocketParts.getAllParts()
    for id, part in parts do
        assertNotNil(part.id, id .. " missing id")
        assertNotNil(part.name, id .. " missing name")
        assertNotNil(part.description, id .. " missing description")
        assertNotNil(part.category, id .. " missing category")
        assertNotNil(part.cost, id .. " missing cost")
        assertNotNil(part.rarity, id .. " missing rarity")
        assertNotNil(part.stats, id .. " missing stats")
        assertNotNil(part.visual, id .. " missing visual")
    end
end)

print("\n=== RocketParts Tests Complete ===")
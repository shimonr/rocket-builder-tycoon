local RocketParts = {}

export type RocketPart = {
    id: string,
    name: string,
    description: string,
    category: string,
    cost: number,
    rarity: string,
    stats: {
        launchValue: number,
        fuelCapacity: number,
        stability: number,
        thrust: number,
        styleBonus: number,
    },
    visual: {
        color: { number },
        size: { number },
    },
}

local parts: { [string]: RocketPart } = {
    -- Nose Cones
    nosecone_basic = {
        id = "nosecone_basic",
        name = "Basic Nose Cone",
        description = "A simple pointed nose cone for beginners.",
        category = "NoseCone",
        cost = 0,
        rarity = "Common",
        stats = {
            launchValue = 10,
            fuelCapacity = 0,
            stability = 1,
            thrust = 0,
            styleBonus = 0,
        },
        visual = {
            color = { 0.8, 0.8, 0.8 },
            size = { 2, 3, 2 },
        },
    },
    nosecone_streamlined = {
        id = "nosecone_streamlined",
        name = "Streamlined Nose Cone",
        description = "Aerodynamic design for better fuel efficiency.",
        category = "NoseCone",
        cost = 100,
        rarity = "Common",
        stats = {
            launchValue = 25,
            fuelCapacity = 10,
            stability = 2,
            thrust = 0,
            styleBonus = 5,
        },
        visual = {
            color = { 0.2, 0.6, 0.9 },
            size = { 2, 3, 2 },
        },
    },
    nosecone_conical = {
        id = "nosecone_conical",
        name = "Conical Nose Cone",
        description = "Classic conical shape with improved aerodynamics.",
        category = "NoseCone",
        cost = 250,
        rarity = "Uncommon",
        stats = {
            launchValue = 40,
            fuelCapacity = 15,
            stability = 3,
            thrust = 0,
            styleBonus = 10,
        },
        visual = {
            color = { 0.9, 0.4, 0.2 },
            size = { 2, 4, 2 },
        },
    },
    nosecone_ogive = {
        id = "nosecone_ogive",
        name = "Ogive Nose Cone",
        description = "Advanced ogive shape for optimal performance.",
        category = "NoseCone",
        cost = 500,
        rarity = "Uncommon",
        stats = {
            launchValue = 60,
            fuelCapacity = 20,
            stability = 4,
            thrust = 0,
            styleBonus = 15,
        },
        visual = {
            color = { 0.1, 0.8, 0.3 },
            size = { 2, 4, 2 },
        },
    },
    nosecone_aerospike = {
        id = "nosecone_aerospike",
        name = "Aerospike Nose Cone",
        description = "Cutting-edge aerospike design for maximum efficiency.",
        category = "NoseCone",
        cost = 1000,
        rarity = "Rare",
        stats = {
            launchValue = 100,
            fuelCapacity = 30,
            stability = 5,
            thrust = 0,
            styleBonus = 25,
        },
        visual = {
            color = { 0.9, 0.2, 0.9 },
            size = { 2, 5, 2 },
        },
    },

    -- Bodies
    body_basic = {
        id = "body_basic",
        name = "Basic Body",
        description = "A simple cylindrical rocket body.",
        category = "Body",
        cost = 0,
        rarity = "Common",
        stats = {
            launchValue = 10,
            fuelCapacity = 5,
            stability = 1,
            thrust = 0,
            styleBonus = 0,
        },
        visual = {
            color = { 0.7, 0.7, 0.7 },
            size = { 3, 8, 3 },
        },
    },
    body_lightweight = {
        id = "body_lightweight",
        name = "Lightweight Body",
        description = "Aluminum alloy body for reduced weight.",
        category = "Body",
        cost = 150,
        rarity = "Common",
        stats = {
            launchValue = 30,
            fuelCapacity = 10,
            stability = 2,
            thrust = 5,
            styleBonus = 5,
        },
        visual = {
            color = { 0.9, 0.9, 0.9 },
            size = { 3, 8, 3 },
        },
    },
    body_reinforced = {
        id = "body_reinforced",
        name = "Reinforced Body",
        description = "Titanium-reinforced for high-stress launches.",
        category = "Body",
        cost = 300,
        rarity = "Uncommon",
        stats = {
            launchValue = 50,
            fuelCapacity = 15,
            stability = 3,
            thrust = 10,
            styleBonus = 10,
        },
        visual = {
            color = { 0.4, 0.4, 0.4 },
            size = { 3, 10, 3 },
        },
    },
    body_aerodynamic = {
        id = "body_aerodynamic",
        name = "Aerodynamic Body",
        description = "Sleek design with minimal air resistance.",
        category = "Body",
        cost = 600,
        rarity = "Uncommon",
        stats = {
            launchValue = 80,
            fuelCapacity = 20,
            stability = 4,
            thrust = 15,
            styleBonus = 20,
        },
        visual = {
            color = { 0.2, 0.4, 0.8 },
            size = { 3, 12, 3 },
        },
    },
    body_advanced = {
        id = "body_advanced",
        name = "Advanced Composite Body",
        description = "Carbon fiber composite for ultimate performance.",
        category = "Body",
        cost = 1200,
        rarity = "Rare",
        stats = {
            launchValue = 120,
            fuelCapacity = 30,
            stability = 5,
            thrust = 25,
            styleBonus = 30,
        },
        visual = {
            color = { 0.1, 0.1, 0.1 },
            size = { 3, 14, 3 },
        },
    },

    -- Fuel Tanks
    fuel_basic = {
        id = "fuel_basic",
        name = "Basic Fuel Tank",
        description = "Standard fuel tank with limited capacity.",
        category = "FuelTank",
        cost = 0,
        rarity = "Common",
        stats = {
            launchValue = 10,
            fuelCapacity = 20,
            stability = 1,
            thrust = 0,
            styleBonus = 0,
        },
        visual = {
            color = { 0.6, 0.6, 0.6 },
            size = { 3, 6, 3 },
        },
    },
    fuel_extended = {
        id = "fuel_extended",
        name = "Extended Fuel Tank",
        description = "Larger tank for longer burn times.",
        category = "FuelTank",
        cost = 120,
        rarity = "Common",
        stats = {
            launchValue = 25,
            fuelCapacity = 40,
            stability = 2,
            thrust = 5,
            styleBonus = 5,
        },
        visual = {
            color = { 0.8, 0.6, 0.2 },
            size = { 3, 8, 3 },
        },
    },
    fuel_insulated = {
        id = "fuel_insulated",
        name = "Insulated Fuel Tank",
        description = "Temperature-controlled for optimal fuel efficiency.",
        category = "FuelTank",
        cost = 280,
        rarity = "Uncommon",
        stats = {
            launchValue = 45,
            fuelCapacity = 60,
            stability = 3,
            thrust = 10,
            styleBonus = 10,
        },
        visual = {
            color = { 0.9, 0.3, 0.3 },
            size = { 3, 10, 3 },
        },
    },
    fuel_cryo = {
        id = "fuel_cryo",
        name = "Cryogenic Fuel Tank",
        description = "Advanced cryo tank for high-energy fuels.",
        category = "FuelTank",
        cost = 550,
        rarity = "Uncommon",
        stats = {
            launchValue = 75,
            fuelCapacity = 80,
            stability = 4,
            thrust = 15,
            styleBonus = 15,
        },
        visual = {
            color = { 0.3, 0.7, 0.9 },
            size = { 3, 12, 3 },
        },
    },
    fuel_quantum = {
        id = "fuel_quantum",
        name = "Quantum Fuel Tank",
        description = "Experimental quantum containment for maximum fuel.",
        category = "FuelTank",
        cost = 1100,
        rarity = "Rare",
        stats = {
            launchValue = 120,
            fuelCapacity = 120,
            stability = 5,
            thrust = 25,
            styleBonus = 25,
        },
        visual = {
            color = { 0.7, 0.2, 0.9 },
            size = { 3, 14, 3 },
        },
    },

    -- Engines
    engine_basic = {
        id = "engine_basic",
        name = "Basic Engine",
        description = "Simple chemical rocket engine.",
        category = "Engine",
        cost = 0,
        rarity = "Common",
        stats = {
            launchValue = 10,
            fuelCapacity = 0,
            stability = 1,
            thrust = 20,
            styleBonus = 0,
        },
        visual = {
            color = { 0.5, 0.5, 0.5 },
            size = { 3, 4, 3 },
        },
    },
    engine_improved = {
        id = "engine_improved",
        name = "Improved Chemical Engine",
        description = "Better thrust-to-weight ratio.",
        category = "Engine",
        cost = 130,
        rarity = "Common",
        stats = {
            launchValue = 30,
            fuelCapacity = 0,
            stability = 2,
            thrust = 40,
            styleBonus = 5,
        },
        visual = {
            color = { 0.9, 0.6, 0.1 },
            size = { 3, 4, 3 },
        },
    },
    engine_ion = {
        id = "engine_ion",
        name = "Ion Drive Engine",
        description = "Electric propulsion for efficient thrust.",
        category = "Engine",
        cost = 300,
        rarity = "Uncommon",
        stats = {
            launchValue = 50,
            fuelCapacity = 0,
            stability = 3,
            thrust = 60,
            styleBonus = 10,
        },
        visual = {
            color = { 0.2, 0.8, 0.9 },
            size = { 3, 5, 3 },
        },
    },
    engine_nuclear = {
        id = "engine_nuclear",
        name = "Nuclear Thermal Engine",
        description = "Nuclear-powered for incredible thrust.",
        category = "Engine",
        cost = 650,
        rarity = "Uncommon",
        stats = {
            launchValue = 80,
            fuelCapacity = 0,
            stability = 4,
            thrust = 90,
            styleBonus = 20,
        },
        visual = {
            color = { 0.9, 0.9, 0.2 },
            size = { 4, 6, 4 },
        },
    },
    engine_plasma = {
        id = "engine_plasma",
        name = "Plasma Thruster",
        description = "Advanced plasma propulsion system.",
        category = "Engine",
        cost = 1300,
        rarity = "Rare",
        stats = {
            launchValue = 130,
            fuelCapacity = 0,
            stability = 5,
            thrust = 150,
            styleBonus = 30,
        },
        visual = {
            color = { 0.5, 0.1, 0.9 },
            size = { 4, 7, 4 },
        },
    },

    -- Wings/Fins
    fins_basic = {
        id = "fins_basic",
        name = "Basic Fins",
        description = "Simple stabilizer fins for basic rockets.",
        category = "Wings",
        cost = 0,
        rarity = "Common",
        stats = {
            launchValue = 5,
            fuelCapacity = 0,
            stability = 2,
            thrust = 0,
            styleBonus = 2,
        },
        visual = {
            color = { 0.6, 0.6, 0.6 },
            size = { 6, 3, 1 },
        },
    },
    fins_swept = {
        id = "fins_swept",
        name = "Swept Wings",
        description = "Swept-back design for better aerodynamics.",
        category = "Wings",
        cost = 80,
        rarity = "Common",
        stats = {
            launchValue = 15,
            fuelCapacity = 0,
            stability = 3,
            thrust = 0,
            styleBonus = 8,
        },
        visual = {
            color = { 0.2, 0.5, 0.8 },
            size = { 8, 3, 1 },
        },
    },
    fins_delta = {
        id = "fins_delta",
        name = "Delta Wings",
        description = "Delta-shaped fins for high-speed stability.",
        category = "Wings",
        cost = 200,
        rarity = "Uncommon",
        stats = {
            launchValue = 30,
            fuelCapacity = 0,
            stability = 4,
            thrust = 5,
            styleBonus = 15,
        },
        visual = {
            color = { 0.8, 0.2, 0.2 },
            size = { 10, 4, 1 },
        },
    },
    fins_canard = {
        id = "fins_canard",
        name = "Canard Fins",
        description = "Forward-mounted canards for superior control.",
        category = "Wings",
        cost = 400,
        rarity = "Uncommon",
        stats = {
            launchValue = 50,
            fuelCapacity = 0,
            stability = 5,
            thrust = 10,
            styleBonus = 20,
        },
        visual = {
            color = { 0.3, 0.8, 0.3 },
            size = { 6, 3, 2 },
        },
    },
    fins_hyper = {
        id = "fins_hyper",
        name = "Hypersonic Fins",
        description = "Advanced fins for hypersonic flight stability.",
        category = "Wings",
        cost = 800,
        rarity = "Rare",
        stats = {
            launchValue = 80,
            fuelCapacity = 0,
            stability = 6,
            thrust = 20,
            styleBonus = 30,
        },
        visual = {
            color = { 0.9, 0.1, 0.5 },
            size = { 12, 5, 1 },
        },
    },
}

function RocketParts.getPart(id: string): RocketPart?
    return parts[id]
end

function RocketParts.getAllParts(): { [string]: RocketPart }
    return parts
end

function RocketParts.getPartsByCategory(category: string): { RocketPart }
    local result = {}
    for _, part in parts do
        if part.category == category then
            table.insert(result, part)
        end
    end
    return result
end

function RocketParts.getCategories(): { string }
    return { "NoseCone", "Body", "FuelTank", "Engine", "Wings" }
end

function RocketParts.calculateLaunchValue(equippedParts: { [string]: string }): number
    local total = 0
    for _, partId in equippedParts do
        local part = parts[partId]
        if part then
            total = total + part.stats.launchValue
        end
    end
    return total
end

function RocketParts.calculateTotalStats(equippedParts: { [string]: string })
    local stats = {
        launchValue = 0,
        fuelCapacity = 0,
        stability = 0,
        thrust = 0,
        styleBonus = 0,
    }
    for _, partId in equippedParts do
        local part = parts[partId]
        if part then
            stats.launchValue = stats.launchValue + part.stats.launchValue
            stats.fuelCapacity = stats.fuelCapacity + part.stats.fuelCapacity
            stats.stability = stats.stability + part.stats.stability
            stats.thrust = stats.thrust + part.stats.thrust
            stats.styleBonus = stats.styleBonus + part.stats.styleBonus
        end
    end
    return stats
end

return RocketParts
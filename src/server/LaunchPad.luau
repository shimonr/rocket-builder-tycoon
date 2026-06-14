local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local LaunchPad = {}

local LAUNCH_PAD_POSITION = Vector3.new(0, 0.5, 50)
local LAUNCH_PAD_SIZE = Vector3.new(30, 1, 30)
local LAUNCH_PAD_COLOR = Color3.fromRGB(60, 60, 60)

function LaunchPad.createLaunchPad()
    local launchPadModel = Instance.new("Model")
    launchPadModel.Name = "LaunchPad"
    
    local basePart = Instance.new("Part")
    basePart.Name = "Base"
    basePart.Anchored = true
    basePart.Size = LAUNCH_PAD_SIZE
    basePart.Position = LAUNCH_PAD_POSITION
    basePart.Color = LAUNCH_PAD_COLOR
    basePart.Material = Enum.Material.Metal
    basePart.TopSurface = Enum.SurfaceType.Smooth
    basePart.BottomSurface = Enum.SurfaceType.Smooth
    basePart.Parent = launchPadModel
    
    local centerPart = Instance.new("Part")
    centerPart.Name = "Center"
    centerPart.Anchored = true
    centerPart.Size = Vector3.new(10, 1, 10)
    centerPart.Position = LAUNCH_PAD_POSITION + Vector3.new(0, 0.1, 0)
    centerPart.Color = Color3.fromRGB(255, 100, 50)
    centerPart.Material = Enum.Material.Neon
    centerPart.TopSurface = Enum.SurfaceType.Smooth
    centerPart.BottomSurface = Enum.SurfaceType.Smooth
    centerPart.Parent = launchPadModel
    
    local edgeSize = 2
    local edgePositions = {
        Vector3.new(0, 0, -15),
        Vector3.new(0, 0, 15),
        Vector3.new(-15, 0, 0),
        Vector3.new(15, 0, 0),
    }
    
    for i, pos in ipairs(edgePositions) do
        local edgePart = Instance.new("Part")
        edgePart.Name = "Edge_" .. i
        edgePart.Anchored = true
        edgePart.Size = Vector3.new(30, 1, edgeSize)
        edgePart.Position = LAUNCH_PAD_POSITION + pos + Vector3.new(0, 0.2, 0)
        edgePart.Color = Color3.fromRGB(255, 50, 50)
        edgePart.Material = Enum.Material.Neon
        edgePart.TopSurface = Enum.SurfaceType.Smooth
        edgePart.BottomSurface = Enum.SurfaceType.Smooth
        edgePart.Parent = launchPadModel
    end
    
    launchPadModel.PrimaryPart = basePart
    launchPadModel.Parent = Workspace
    
    return launchPadModel
end

function LaunchPad.createRocketDisplay()
    local rocketModel = Instance.new("Model")
    rocketModel.Name = "RocketDisplay"
    
    local noseCone = Instance.new("Part")
    noseCone.Name = "NoseCone"
    noseCone.Anchored = true
    noseCone.Size = Vector3.new(2, 3, 2)
    noseCone.Position = LAUNCH_PAD_POSITION + Vector3.new(0, 15, 0)
    noseCone.Color = Color3.fromRGB(200, 200, 200)
    noseCone.Material = Enum.Material.Metal
    noseCone.TopSurface = Enum.SurfaceType.Smooth
    noseCone.BottomSurface = Enum.SurfaceType.Smooth
    noseCone.Parent = rocketModel
    
    local body = Instance.new("Part")
    body.Name = "Body"
    body.Anchored = true
    body.Size = Vector3.new(3, 8, 3)
    body.Position = LAUNCH_PAD_POSITION + Vector3.new(0, 10, 0)
    body.Color = Color3.fromRGB(180, 180, 180)
    body.Material = Enum.Material.Metal
    body.TopSurface = Enum.SurfaceType.Smooth
    body.BottomSurface = Enum.SurfaceType.Smooth
    body.Parent = rocketModel
    
    local fuelTank = Instance.new("Part")
    fuelTank.Name = "FuelTank"
    fuelTank.Anchored = true
    fuelTank.Size = Vector3.new(3, 6, 3)
    fuelTank.Position = LAUNCH_PAD_POSITION + Vector3.new(0, 3, 0)
    fuelTank.Color = Color3.fromRGB(150, 150, 150)
    fuelTank.Material = Enum.Material.Metal
    fuelTank.TopSurface = Enum.SurfaceType.Smooth
    fuelTank.BottomSurface = Enum.SurfaceType.Smooth
    fuelTank.Parent = rocketModel
    
    local engine = Instance.new("Part")
    engine.Name = "Engine"
    engine.Anchored = true
    engine.Size = Vector3.new(3, 4, 3)
    engine.Position = LAUNCH_PAD_POSITION + Vector3.new(0, -1, 0)
    engine.Color = Color3.fromRGB(100, 100, 100)
    engine.Material = Enum.Material.Metal
    engine.TopSurface = Enum.SurfaceType.Smooth
    engine.BottomSurface = Enum.SurfaceType.Smooth
    engine.Parent = rocketModel
    
    local firePart = Instance.new("Part")
    firePart.Name = "Fire"
    firePart.Anchored = true
    firePart.Size = Vector3.new(2, 3, 2)
    firePart.Position = LAUNCH_PAD_POSITION + Vector3.new(0, -3, 0)
    firePart.Color = Color3.fromRGB(255, 150, 50)
    firePart.Material = Enum.Material.Neon
    firePart.TopSurface = Enum.SurfaceType.Smooth
    firePart.BottomSurface = Enum.SurfaceType.Smooth
    firePart.Transparency = 0.5
    firePart.Parent = rocketModel
    
    local smokePart = Instance.new("Part")
    smokePart.Name = "Smoke"
    smokePart.Anchored = true
    smokePart.Size = Vector3.new(4, 5, 4)
    smokePart.Position = LAUNCH_PAD_POSITION + Vector3.new(0, -5, 0)
    smokePart.Color = Color3.fromRGB(150, 150, 150)
    smokePart.Material = Enum.Material.SmoothPlastic
    smokePart.TopSurface = Enum.SurfaceType.Smooth
    smokePart.BottomSurface = Enum.SurfaceType.Smooth
    smokePart.Transparency = 0.7
    smokePart.Parent = rocketModel
    
    rocketModel.PrimaryPart = body
    rocketModel.Parent = Workspace
    
    return rocketModel
end

function LaunchPad.init()
    LaunchPad.createLaunchPad()
    LaunchPad.createRocketDisplay()
    print("Launch pad created!")
end

return LaunchPad
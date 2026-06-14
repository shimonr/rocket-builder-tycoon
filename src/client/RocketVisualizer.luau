local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local remoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")

local RocketVisualizer = {}
local rocketModel = nil
local equippedParts = {}

function RocketVisualizer.init()
    RocketVisualizer.createRocketPreview()
    RocketVisualizer.setupEventListeners()
end

function RocketVisualizer.createRocketPreview()
    local screenGui = playerGui:FindFirstChild("RocketBuilderHUD")
    if not screenGui then return end

    local previewFrame = Instance.new("Frame")
    previewFrame.Name = "RocketPreviewFrame"
    previewFrame.Size = UDim2.new(0, 150, 0, 250)
    previewFrame.Position = UDim2.new(1, -170, 0, 20)
    previewFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    previewFrame.BackgroundTransparency = 0.2
    previewFrame.BorderSizePixel = 0
    previewFrame.Parent = screenGui

    local previewCorner = Instance.new("UICorner")
    previewCorner.CornerRadius = UDim.new(0, 10)
    previewCorner.Parent = previewFrame

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, 0, 0, 30)
    titleLabel.Position = UDim2.new(0, 0, 0, 5)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "Rocket Preview"
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.TextSize = 14
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.Parent = previewFrame

    local rocketDisplay = Instance.new("Frame")
    rocketDisplay.Name = "RocketDisplay"
    rocketDisplay.Size = UDim2.new(1, -20, 1, -40)
    rocketDisplay.Position = UDim2.new(0, 10, 0, 35)
    rocketDisplay.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    rocketDisplay.BorderSizePixel = 0
    rocketDisplay.Parent = previewFrame

    local displayCorner = Instance.new("UICorner")
    displayCorner.CornerRadius = UDim.new(0, 8)
    displayCorner.Parent = rocketDisplay

    rocketModel = Instance.new("Frame")
    rocketModel.Name = "RocketModel"
    rocketModel.Size = UDim2.new(1, 0, 1, 0)
    rocketModel.BackgroundTransparency = 1
    rocketModel.ClipsDescendants = true
    rocketModel.Parent = rocketDisplay
end

function RocketVisualizer.updateRocketPreview()
    if not rocketModel then return end

    for _, child in rocketModel:GetChildren() do
        child:Destroy()
    end

    local RocketParts = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("RocketParts"))

    local categories = {"Engine", "FuelTank", "Body", "NoseCone"}
    local yPos = 220

    for _, category in categories do
        local partId = equippedParts[category]
        if partId and partId ~= "" then
            local part = RocketParts.getPart(partId)
            if part then
                local w = math.min(part.visual.size[1] * 12, 120)
                local h = math.min(part.visual.size[2] * 8, 80)
                local color = part.visual.color

                local partFrame = Instance.new("Frame")
                partFrame.Name = category
                partFrame.Size = UDim2.new(0, w, 0, h)
                partFrame.Position = UDim2.new(0.5, -w / 2, 0, yPos - h)
                partFrame.BackgroundColor3 = Color3.fromRGB(color[1] * 255, color[2] * 255, color[3] * 255)
                partFrame.BorderSizePixel = 0
                partFrame.Parent = rocketModel

                local partCorner = Instance.new("UICorner")
                partCorner.CornerRadius = UDim.new(0, 4)
                partCorner.Parent = partFrame

                local nameLabel = Instance.new("TextLabel")
                nameLabel.Size = UDim2.new(1, 0, 0, 14)
                nameLabel.Position = UDim2.new(0, 0, 1, -14)
                nameLabel.BackgroundTransparency = 0.5
                nameLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                nameLabel.Text = part.name
                nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                nameLabel.TextSize = 9
                nameLabel.Font = Enum.Font.GothamBold
                nameLabel.Parent = partFrame

                yPos = yPos - h - 4
            end
        end
    end

    local wingsId = equippedParts["Wings"]
    if wingsId and wingsId ~= "" then
        local part = RocketParts.getPart(wingsId)
        if part then
            local color = part.visual.color
            local wingFrame = Instance.new("Frame")
            wingFrame.Name = "Wings"
            wingFrame.Size = UDim2.new(0, 130, 0, 20)
            wingFrame.Position = UDim2.new(0.5, -65, 0, 100)
            wingFrame.BackgroundColor3 = Color3.fromRGB(color[1] * 255, color[2] * 255, color[3] * 255)
            wingFrame.BorderSizePixel = 0
            wingFrame.Parent = rocketModel

            local wingCorner = Instance.new("UICorner")
            wingCorner.CornerRadius = UDim.new(0, 4)
            wingCorner.Parent = wingFrame
        end
    end
end

function RocketVisualizer.setupEventListeners()
    remoteEvents.EquipUpdated.OnClientEvent:Connect(function(newEquipped)
        equippedParts = newEquipped
        RocketVisualizer.updateRocketPreview()
    end)

    remoteEvents.OwnershipUpdated.OnClientEvent:Connect(function(_, newEquipped)
        equippedParts = newEquipped
        RocketVisualizer.updateRocketPreview()
    end)
end

function RocketVisualizer.startRocketLaunchAnimation(reward: number)
    local launchGui = Instance.new("ScreenGui")
    launchGui.Name = "LaunchAnimationGui"
    launchGui.ResetOnSpawn = false
    launchGui.Parent = playerGui

    local launchFrame = Instance.new("Frame")
    launchFrame.Name = "LaunchFrame"
    launchFrame.Size = UDim2.new(1, 0, 1, 0)
    launchFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    launchFrame.BackgroundTransparency = 0.3
    launchFrame.BorderSizePixel = 0
    launchFrame.Parent = launchGui

    local pad = Instance.new("Frame")
    pad.Name = "Pad"
    pad.Size = UDim2.new(0, 200, 0, 20)
    pad.Position = UDim2.new(0.5, -100, 0.7, 0)
    pad.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    pad.BorderSizePixel = 0
    pad.Parent = launchFrame

    local padCorner = Instance.new("UICorner")
    padCorner.CornerRadius = UDim.new(0, 6)
    padCorner.Parent = pad

    local rocket = Instance.new("Frame")
    rocket.Name = "LaunchRocket"
    rocket.Size = UDim2.new(0, 60, 0, 180)
    rocket.Position = UDim2.new(0.5, -30, 0.7, -180)
    rocket.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
    rocket.BorderSizePixel = 0
    rocket.Parent = launchFrame

    local rocketCorner = Instance.new("UICorner")
    rocketCorner.CornerRadius = UDim.new(0, 10)
    rocketCorner.Parent = rocket

    local noseCone = Instance.new("Frame")
    noseCone.Size = UDim2.new(0, 30, 0, 30)
    noseCone.Position = UDim2.new(0.5, -15, 0, -25)
    noseCone.BackgroundColor3 = Color3.fromRGB(220, 220, 220)
    noseCone.BorderSizePixel = 0
    noseCone.Parent = rocket

    local noseCorner = Instance.new("UICorner")
    noseCorner.CornerRadius = UDim.new(0.5, 0)
    noseCorner.Parent = noseCone

    local engine = Instance.new("Frame")
    engine.Name = "Engine"
    engine.Size = UDim2.new(0, 50, 0, 25)
    engine.Position = UDim2.new(0.5, -25, 1, -25)
    engine.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    engine.BorderSizePixel = 0
    engine.Parent = rocket

    local engineCorner = Instance.new("UICorner")
    engineCorner.CornerRadius = UDim.new(0, 6)
    engineCorner.Parent = engine

    local fire = Instance.new("Frame")
    fire.Name = "Fire"
    fire.Size = UDim2.new(0, 40, 0, 0)
    fire.Position = UDim2.new(0.5, -20, 1, 5)
    fire.BackgroundColor3 = Color3.fromRGB(255, 150, 50)
    fire.BorderSizePixel = 0
    fire.Parent = engine

    local fireCorner = Instance.new("UICorner")
    fireCorner.CornerRadius = UDim.new(0, 20)
    fireCorner.Parent = fire

    local smoke = Instance.new("Frame")
    smoke.Name = "Smoke"
    smoke.Size = UDim2.new(0, 80, 0, 0)
    smoke.Position = UDim2.new(0.5, -40, 1, 10)
    smoke.BackgroundColor3 = Color3.fromRGB(180, 180, 180)
    smoke.BackgroundTransparency = 0.5
    smoke.BorderSizePixel = 0
    smoke.Parent = engine

    local smokeCorner = Instance.new("UICorner")
    smokeCorner.CornerRadius = UDim.new(0, 40)
    smokeCorner.Parent = smoke

    local countdownText = Instance.new("TextLabel")
    countdownText.Size = UDim2.new(0, 200, 0, 100)
    countdownText.Position = UDim2.new(0.5, -100, 0.2, 0)
    countdownText.BackgroundTransparency = 1
    countdownText.Text = "3"
    countdownText.TextColor3 = Color3.fromRGB(255, 255, 255)
    countdownText.TextSize = 64
    countdownText.Font = Enum.Font.GothamBold
    countdownText.Parent = launchFrame

    local rewardText = Instance.new("TextLabel")
    rewardText.Size = UDim2.new(0, 300, 0, 60)
    rewardText.Position = UDim2.new(0.5, -150, 0.3, 0)
    rewardText.BackgroundTransparency = 1
    rewardText.Text = ""
    rewardText.TextColor3 = Color3.fromRGB(255, 215, 0)
    rewardText.TextSize = 36
    rewardText.Font = Enum.Font.GothamBold
    rewardText.TextTransparency = 1
    rewardText.Parent = launchFrame

    task.spawn(function()
        for i = 3, 1, -1 do
            countdownText.Text = tostring(i)
            task.wait(1)
        end

        countdownText.Text = "IGNITION"
        task.wait(0.3)

        local fireGrow = TweenService:Create(fire, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0, 40, 0, 60)
        })
        fireGrow:Play()

        local smokeGrow = TweenService:Create(smoke, TweenInfo.new(0.5), {
            Size = UDim2.new(0, 80, 0, 80),
            BackgroundTransparency = 0.7
        })
        smokeGrow:Play()

        task.wait(0.5)

        countdownText.Text = "LIFTOFF!"
        task.wait(0.3)

        local rocketUp = TweenService:Create(rocket, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Position = UDim2.new(0.5, -30, 0.7, -600)
        })
        rocketUp:Play()

        local fireLong = TweenService:Create(fire, TweenInfo.new(2), {
            Size = UDim2.new(0, 50, 0, 200)
        })
        fireLong:Play()

        local smokeLong = TweenService:Create(smoke, TweenInfo.new(2), {
            Size = UDim2.new(0, 120, 0, 300),
            BackgroundTransparency = 0.9
        })
        smokeLong:Play()

        task.wait(2)

        countdownText.Text = ""
        rewardText.Text = "MISSION COMPLETE"
        rewardText.TextTransparency = 0

        task.wait(1)
        rewardText.Text = "+$" .. tostring(reward) .. " Earned!"
        task.wait(1.5)

        local fadeOut = TweenService:Create(launchFrame, TweenInfo.new(0.5), {
            BackgroundTransparency = 1
        })
        fadeOut:Play()

        local fadeReward = TweenService:Create(rewardText, TweenInfo.new(0.5), {
            TextTransparency = 1
        })
        fadeReward:Play()

        task.wait(0.5)
        launchGui:Destroy()
    end)
end

return RocketVisualizer
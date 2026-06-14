local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local remoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")

local UIManager = {}
local currentMoney = 0
local ownedParts = {}
local equippedParts = {}
local currentShopCategory = "NoseCone"

local screenGui = nil
local moneyLabel = nil
local shopFrame = nil
local inventoryFrame = nil
local launchButton = nil
local shopButton = nil
local inventoryButton = nil

function UIManager.init()
    UIManager.createMainHUD()
    UIManager.createShopUI()
    UIManager.createInventoryUI()
    UIManager.setupEventListeners()
end

function UIManager.createMainHUD()
    screenGui = Instance.new("ScreenGui")
    screenGui.Name = "RocketBuilderHUD"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui
    
    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "MainFrame"
    mainFrame.Size = UDim2.new(0, 200, 0, 100)
    mainFrame.Position = UDim2.new(0, 20, 0, 20)
    mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    mainFrame.BackgroundTransparency = 0.2
    mainFrame.BorderSizePixel = 0
    mainFrame.Parent = screenGui
    
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(0, 10)
    uiCorner.Parent = mainFrame
    
    local moneyFrame = Instance.new("Frame")
    moneyFrame.Name = "MoneyFrame"
    moneyFrame.Size = UDim2.new(1, -20, 0, 50)
    moneyFrame.Position = UDim2.new(0, 10, 0, 10)
    moneyFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    moneyFrame.BorderSizePixel = 0
    moneyFrame.Parent = mainFrame
    
    local moneyCorner = Instance.new("UICorner")
    moneyCorner.CornerRadius = UDim.new(0, 8)
    moneyCorner.Parent = moneyFrame
    
    moneyLabel = Instance.new("TextLabel")
    moneyLabel.Name = "MoneyLabel"
    moneyLabel.Size = UDim2.new(1, -20, 1, 0)
    moneyLabel.Position = UDim2.new(0, 10, 0, 0)
    moneyLabel.BackgroundTransparency = 1
    moneyLabel.Text = "Money: $0"
    moneyLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
    moneyLabel.TextSize = 24
    moneyLabel.Font = Enum.Font.GothamBold
    moneyLabel.TextXAlignment = Enum.TextXAlignment.Left
    moneyLabel.Parent = moneyFrame
    
    local buttonFrame = Instance.new("Frame")
    buttonFrame.Name = "ButtonFrame"
    buttonFrame.Size = UDim2.new(1, -20, 0, 35)
    buttonFrame.Position = UDim2.new(0, 10, 1, -45)
    buttonFrame.BackgroundTransparency = 1
    buttonFrame.Parent = mainFrame
    
    local uiListLayout = Instance.new("UIListLayout")
    uiListLayout.FillDirection = Enum.FillDirection.Horizontal
    uiListLayout.Padding = UDim.new(0, 8)
    uiListLayout.Parent = buttonFrame
    
    launchButton = Instance.new("TextButton")
    launchButton.Name = "LaunchButton"
    launchButton.Size = UDim2.new(0, 55, 0, 35)
    launchButton.BackgroundColor3 = Color3.fromRGB(255, 100, 50)
    launchButton.Text = "Launch"
    launchButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    launchButton.TextSize = 14
    launchButton.Font = Enum.Font.GothamBold
    launchButton.BorderSizePixel = 0
    launchButton.Parent = buttonFrame
    
    local launchCorner = Instance.new("UICorner")
    launchCorner.CornerRadius = UDim.new(0, 8)
    launchCorner.Parent = launchButton
    
    shopButton = Instance.new("TextButton")
    shopButton.Name = "ShopButton"
    shopButton.Size = UDim2.new(0, 55, 0, 35)
    shopButton.BackgroundColor3 = Color3.fromRGB(50, 150, 255)
    shopButton.Text = "Shop"
    shopButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    shopButton.TextSize = 14
    shopButton.Font = Enum.Font.GothamBold
    shopButton.BorderSizePixel = 0
    shopButton.Parent = buttonFrame
    
    local shopCorner = Instance.new("UICorner")
    shopCorner.CornerRadius = UDim.new(0, 8)
    shopCorner.Parent = shopButton
    
    inventoryButton = Instance.new("TextButton")
    inventoryButton.Name = "InventoryButton"
    inventoryButton.Size = UDim2.new(0, 65, 0, 35)
    inventoryButton.BackgroundColor3 = Color3.fromRGB(100, 200, 100)
    inventoryButton.Text = "Rocket"
    inventoryButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    inventoryButton.TextSize = 14
    inventoryButton.Font = Enum.Font.GothamBold
    inventoryButton.BorderSizePixel = 0
    inventoryButton.Parent = buttonFrame
    
    local inventoryCorner = Instance.new("UICorner")
    inventoryCorner.CornerRadius = UDim.new(0, 8)
    inventoryCorner.Parent = inventoryButton
    
    launchButton.MouseButton1Click:Connect(function()
        UIManager.onLaunchClicked()
    end)
    
    shopButton.MouseButton1Click:Connect(function()
        UIManager.onShopClicked()
    end)
    
    inventoryButton.MouseButton1Click:Connect(function()
        UIManager.onInventoryClicked()
    end)
end

function UIManager.createShopUI()
    shopFrame = Instance.new("Frame")
    shopFrame.Name = "ShopFrame"
    shopFrame.Size = UDim2.new(0.6, 0, 0.7, 0)
    shopFrame.Position = UDim2.new(0.2, 0, 0.15, 0)
    shopFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    shopFrame.BackgroundTransparency = 0.1
    shopFrame.BorderSizePixel = 0
    shopFrame.Visible = false
    shopFrame.Parent = screenGui
    
    local shopCorner = Instance.new("UICorner")
    shopCorner.CornerRadius = UDim.new(0, 10)
    shopCorner.Parent = shopFrame
    
    local shopTitle = Instance.new("TextLabel")
    shopTitle.Name = "Title"
    shopTitle.Size = UDim2.new(1, 0, 0, 40)
    shopTitle.BackgroundTransparency = 1
    shopTitle.Text = "Rocket Parts Shop"
    shopTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    shopTitle.TextSize = 24
    shopTitle.Font = Enum.Font.GothamBold
    shopTitle.Parent = shopFrame
    
    local closeButton = Instance.new("TextButton")
    closeButton.Name = "CloseButton"
    closeButton.Size = UDim2.new(0, 40, 0, 40)
    closeButton.Position = UDim2.new(1, -50, 0, 5)
    closeButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    closeButton.Text = "X"
    closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeButton.TextSize = 20
    closeButton.Font = Enum.Font.GothamBold
    closeButton.BorderSizePixel = 0
    closeButton.Parent = shopFrame
    
    local closeCorner = Instance.new("UICorner")
    closeCorner.CornerRadius = UDim.new(0, 8)
    closeCorner.Parent = closeButton
    
    closeButton.MouseButton1Click:Connect(function()
        UIManager.closeShop()
    end)
    
    local categoryFrame = Instance.new("Frame")
    categoryFrame.Name = "CategoryFrame"
    categoryFrame.Size = UDim2.new(1, -20, 0, 50)
    categoryFrame.Position = UDim2.new(0, 10, 0, 50)
    categoryFrame.BackgroundTransparency = 1
    categoryFrame.Parent = shopFrame
    
    local categoryScroll = Instance.new("UIListLayout")
    categoryScroll.FillDirection = Enum.FillDirection.Horizontal
    categoryScroll.Padding = UDim.new(0, 10)
    categoryScroll.Parent = categoryFrame
    
    local categories = {"NoseCone", "Body", "FuelTank", "Engine", "Wings"}
    local categoryNames = {"Nose Cones", "Bodies", "Fuel Tanks", "Engines", "Wings"}
    
    for i, category in ipairs(categories) do
        local catButton = Instance.new("TextButton")
        catButton.Name = category .. "Button"
        catButton.Size = UDim2.new(0, 100, 0, 40)
        catButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
        catButton.Text = categoryNames[i]
        catButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        catButton.TextSize = 12
        catButton.Font = Enum.Font.GothamBold
        catButton.BorderSizePixel = 0
        catButton.Parent = categoryFrame
        
        local catCorner = Instance.new("UICorner")
        catCorner.CornerRadius = UDim.new(0, 8)
        catCorner.Parent = catButton
        
        catButton.MouseButton1Click:Connect(function()
            UIManager.showCategory(category)
        end)
    end
    
    local partsScrollFrame = Instance.new("ScrollingFrame")
    partsScrollFrame.Name = "PartsScrollFrame"
    partsScrollFrame.Size = UDim2.new(1, -20, 1, -120)
    partsScrollFrame.Position = UDim2.new(0, 10, 0, 110)
    partsScrollFrame.BackgroundTransparency = 1
    partsScrollFrame.BorderSizePixel = 0
    partsScrollFrame.ScrollBarThickness = 8
    partsScrollFrame.Parent = shopFrame
    
    local partsGrid = Instance.new("UIGridLayout")
    partsGrid.CellSize = UDim2.new(0, 160, 0, 180)
    partsGrid.CellPadding = UDim2.new(0, 10, 0, 10)
    partsGrid.Parent = partsScrollFrame
end

function UIManager.createInventoryUI()
    inventoryFrame = Instance.new("Frame")
    inventoryFrame.Name = "InventoryFrame"
    inventoryFrame.Size = UDim2.new(0.4, 0, 0.5, 0)
    inventoryFrame.Position = UDim2.new(0.3, 0, 0.25, 0)
    inventoryFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    inventoryFrame.BackgroundTransparency = 0.1
    inventoryFrame.BorderSizePixel = 0
    inventoryFrame.Visible = false
    inventoryFrame.Parent = screenGui
    
    local invCorner = Instance.new("UICorner")
    invCorner.CornerRadius = UDim.new(0, 10)
    invCorner.Parent = inventoryFrame
    
    local invTitle = Instance.new("TextLabel")
    invTitle.Name = "Title"
    invTitle.Size = UDim2.new(1, 0, 0, 40)
    invTitle.BackgroundTransparency = 1
    invTitle.Text = "Your Rocket"
    invTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    invTitle.TextSize = 24
    invTitle.Font = Enum.Font.GothamBold
    invTitle.Parent = inventoryFrame
    
    local closeInvButton = Instance.new("TextButton")
    closeInvButton.Name = "CloseButton"
    closeInvButton.Size = UDim2.new(0, 40, 0, 40)
    closeInvButton.Position = UDim2.new(1, -50, 0, 5)
    closeInvButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    closeInvButton.Text = "X"
    closeInvButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeInvButton.TextSize = 20
    closeInvButton.Font = Enum.Font.GothamBold
    closeInvButton.BorderSizePixel = 0
    closeInvButton.Parent = inventoryFrame
    
    local closeInvCorner = Instance.new("UICorner")
    closeInvCorner.CornerRadius = UDim.new(0, 8)
    closeInvCorner.Parent = closeInvButton
    
    closeInvButton.MouseButton1Click:Connect(function()
        UIManager.closeInventory()
    end)
    
    local partsListFrame = Instance.new("ScrollingFrame")
    partsListFrame.Name = "PartsListFrame"
    partsListFrame.Size = UDim2.new(1, -20, 1, -50)
    partsListFrame.Position = UDim2.new(0, 10, 0, 45)
    partsListFrame.BackgroundTransparency = 1
    partsListFrame.BorderSizePixel = 0
    partsListFrame.ScrollBarThickness = 8
    partsListFrame.Parent = inventoryFrame
    
    local uiListLayout = Instance.new("UIListLayout")
    uiListLayout.Padding = UDim.new(0, 8)
    uiListLayout.Parent = partsListFrame
end

function UIManager.showShop()
    UIManager.closeInventory()
    shopFrame.Visible = true
    UIManager.showCategory("NoseCone")
end

function UIManager.closeShop()
    shopFrame.Visible = false
end

function UIManager.showInventory()
    UIManager.closeShop()
    inventoryFrame.Visible = true
    UIManager.updateInventoryDisplay()
end

function UIManager.closeInventory()
    inventoryFrame.Visible = false
end

function UIManager.updateInventoryDisplay()
    local RocketParts = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("RocketParts"))
    
    local partsListFrame = inventoryFrame:FindFirstChild("PartsListFrame")
    if not partsListFrame then return end
    
    for _, child in partsListFrame:GetChildren() do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end
    
    local categories = {"NoseCone", "Body", "FuelTank", "Engine", "Wings"}
    local categoryNames = {"Nose Cone", "Body", "Fuel Tank", "Engine", "Wings"}
    
    for i, category in ipairs(categories) do
        local partId = equippedParts[category]
        local partName = "None equipped"
        local partColor = Color3.fromRGB(60, 60, 60)
        local partStats = ""
        
        if partId and partId ~= "" then
            local part = RocketParts.getPart(partId)
            if part then
                partName = part.name
                partColor = Color3.fromRGB(part.visual.color[1] * 255, part.visual.color[2] * 255, part.visual.color[3] * 255)
                partStats = "Value: +" .. part.stats.launchValue .. "  Thrust: " .. part.stats.thrust .. "  Stability: " .. part.stats.stability
            end
        end
        
        local itemFrame = Instance.new("Frame")
        itemFrame.Name = category
        itemFrame.Size = UDim2.new(1, -10, 0, 70)
        itemFrame.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
        itemFrame.BorderSizePixel = 0
        itemFrame.Parent = partsListFrame
        
        local itemCorner = Instance.new("UICorner")
        itemCorner.CornerRadius = UDim.new(0, 8)
        itemCorner.Parent = itemFrame
        
        local colorPreview = Instance.new("Frame")
        colorPreview.Name = "ColorPreview"
        colorPreview.Size = UDim2.new(0, 50, 0, 50)
        colorPreview.Position = UDim2.new(0, 10, 0.5, -25)
        colorPreview.BackgroundColor3 = partColor
        colorPreview.BorderSizePixel = 0
        colorPreview.Parent = itemFrame
        
        local previewCorner = Instance.new("UICorner")
        previewCorner.CornerRadius = UDim.new(0, 6)
        previewCorner.Parent = colorPreview
        
        local catLabel = Instance.new("TextLabel")
        catLabel.Name = "CategoryLabel"
        catLabel.Size = UDim2.new(1, -80, 0, 18)
        catLabel.Position = UDim2.new(0, 70, 0, 8)
        catLabel.BackgroundTransparency = 1
        catLabel.Text = categoryNames[i]
        catLabel.TextColor3 = Color3.fromRGB(140, 140, 140)
        catLabel.TextSize = 11
        catLabel.Font = Enum.Font.Gotham
        catLabel.TextXAlignment = Enum.TextXAlignment.Left
        catLabel.Parent = itemFrame
        
        local nameLabel = Instance.new("TextLabel")
        nameLabel.Name = "NameLabel"
        nameLabel.Size = UDim2.new(1, -80, 0, 22)
        nameLabel.Position = UDim2.new(0, 70, 0, 26)
        nameLabel.BackgroundTransparency = 1
        nameLabel.Text = partName
        nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        nameLabel.TextSize = 14
        nameLabel.Font = Enum.Font.GothamBold
        nameLabel.TextXAlignment = Enum.TextXAlignment.Left
        nameLabel.Parent = itemFrame
        
        if partStats ~= "" then
            local statsLabel = Instance.new("TextLabel")
            statsLabel.Name = "StatsLabel"
            statsLabel.Size = UDim2.new(1, -80, 0, 16)
            statsLabel.Position = UDim2.new(0, 70, 0, 50)
            statsLabel.BackgroundTransparency = 1
            statsLabel.Text = partStats
            statsLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
            statsLabel.TextSize = 10
            statsLabel.Font = Enum.Font.Gotham
            statsLabel.TextXAlignment = Enum.TextXAlignment.Left
            statsLabel.Parent = itemFrame
        end
    end
    
    partsListFrame.CanvasSize = UDim2.new(0, 0, 0, #categories * 78)
end

function UIManager.showCategory(category: string)
    currentShopCategory = category
    local RocketParts = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("RocketParts"))
    local parts = RocketParts.getPartsByCategory(category)
    
    local scrollFrame = shopFrame:FindFirstChild("PartsScrollFrame")
    if not scrollFrame then return end
    
    for _, child in scrollFrame:GetChildren() do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end
    
    for i, part in ipairs(parts) do
        local partFrame = Instance.new("Frame")
        partFrame.Name = part.id
        partFrame.Size = UDim2.new(0, 160, 0, 180)
        partFrame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        partFrame.BorderSizePixel = 0
        partFrame.Parent = scrollFrame
        
        local partCorner = Instance.new("UICorner")
        partCorner.CornerRadius = UDim.new(0, 8)
        partCorner.Parent = partFrame
        
        local previewFrame = Instance.new("Frame")
        previewFrame.Name = "Preview"
        previewFrame.Size = UDim2.new(1, -20, 0, 80)
        previewFrame.Position = UDim2.new(0, 10, 0, 10)
        previewFrame.BackgroundColor3 = Color3.fromRGB(part.visual.color[1] * 255, part.visual.color[2] * 255, part.visual.color[3] * 255)
        previewFrame.BorderSizePixel = 0
        previewFrame.Parent = partFrame
        
        local previewCorner = Instance.new("UICorner")
        previewCorner.CornerRadius = UDim.new(0, 6)
        previewCorner.Parent = previewFrame
        
        local nameLabel = Instance.new("TextLabel")
        nameLabel.Name = "NameLabel"
        nameLabel.Size = UDim2.new(1, -20, 0, 20)
        nameLabel.Position = UDim2.new(0, 10, 0, 95)
        nameLabel.BackgroundTransparency = 1
        nameLabel.Text = part.name
        nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        nameLabel.TextSize = 12
        nameLabel.Font = Enum.Font.GothamBold
        nameLabel.TextXAlignment = Enum.TextXAlignment.Left
        nameLabel.Parent = partFrame
        
        local descLabel = Instance.new("TextLabel")
        descLabel.Name = "DescLabel"
        descLabel.Size = UDim2.new(1, -20, 0, 30)
        descLabel.Position = UDim2.new(0, 10, 0, 115)
        descLabel.BackgroundTransparency = 1
        descLabel.Text = part.description
        descLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
        descLabel.TextSize = 10
        descLabel.Font = Enum.Font.Gotham
        descLabel.TextXAlignment = Enum.TextXAlignment.Left
        descLabel.TextWrapped = true
        descLabel.Parent = partFrame
        
        local costLabel = Instance.new("TextLabel")
        costLabel.Name = "CostLabel"
        costLabel.Size = UDim2.new(1, -20, 0, 20)
        costLabel.Position = UDim2.new(0, 10, 0, 145)
        costLabel.BackgroundTransparency = 1
        costLabel.Text = "Cost: $" .. part.cost
        costLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
        costLabel.TextSize = 12
        costLabel.Font = Enum.Font.GothamBold
        costLabel.TextXAlignment = Enum.TextXAlignment.Left
        costLabel.Parent = partFrame
        
        local actionButton = Instance.new("TextButton")
        actionButton.Name = "ActionButton"
        actionButton.Size = UDim2.new(1, -20, 0, 30)
        actionButton.Position = UDim2.new(0, 10, 1, -40)
        actionButton.BorderSizePixel = 0
        actionButton.Font = Enum.Font.GothamBold
        actionButton.TextSize = 12
        actionButton.Parent = partFrame
        
        local actionCorner = Instance.new("UICorner")
        actionCorner.CornerRadius = UDim.new(0, 6)
        actionCorner.Parent = actionButton
        
        local isOwned = ownedParts[part.id] == true
        local isEquipped = equippedParts[category] == part.id
        
        if isEquipped then
            actionButton.BackgroundColor3 = Color3.fromRGB(100, 200, 100)
            actionButton.Text = "Equipped"
            actionButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        elseif isOwned then
            actionButton.BackgroundColor3 = Color3.fromRGB(100, 150, 255)
            actionButton.Text = "Equip"
            actionButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            actionButton.MouseButton1Click:Connect(function()
                UIManager.onEquipPart(category, part.id)
            end)
        else
            actionButton.BackgroundColor3 = Color3.fromRGB(255, 150, 50)
            actionButton.Text = "Buy $" .. part.cost
            actionButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            actionButton.MouseButton1Click:Connect(function()
                UIManager.onBuyPart(part.id)
            end)
        end
    end
    
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, math.ceil(#parts / 3) * 190)
end

function UIManager.updateMoney(amount: number)
    currentMoney = amount
    if moneyLabel then
        moneyLabel.Text = "Money: $" .. tostring(amount)
    end
end

function UIManager.updateOwnedParts(newOwned: { [string]: boolean }, newEquipped: { [string]: string })
    ownedParts = newOwned
    equippedParts = newEquipped
    if shopFrame.Visible then
        UIManager.showCategory(currentShopCategory)
    end
    if inventoryFrame.Visible then
        UIManager.updateInventoryDisplay()
    end
end

function UIManager.updateEquippedParts(newEquipped: { [string]: string })
    equippedParts = newEquipped
    if inventoryFrame.Visible then
        UIManager.updateInventoryDisplay()
    end
    if shopFrame.Visible then
        UIManager.showCategory(currentShopCategory)
    end
end

function UIManager.onLaunchClicked()
    remoteEvents.LaunchRocket:FireServer()
end

function UIManager.onShopClicked()
    UIManager.showShop()
end

function UIManager.onInventoryClicked()
    UIManager.showInventory()
end

function UIManager.onBuyPart(partId: string)
    remoteEvents.PurchasePart:FireServer(partId)
end

function UIManager.onEquipPart(category: string, partId: string)
    remoteEvents.EquipPart:FireServer(category, partId)
end

function UIManager.setupEventListeners()
    remoteEvents.MoneyUpdated.OnClientEvent:Connect(function(money)
        UIManager.updateMoney(money)
    end)
    
    remoteEvents.OwnershipUpdated.OnClientEvent:Connect(function(newOwned, newEquipped)
        UIManager.updateOwnedParts(newOwned, newEquipped)
    end)
    
    remoteEvents.EquipUpdated.OnClientEvent:Connect(function(newEquipped)
        UIManager.updateEquippedParts(newEquipped)
    end)
end

return UIManager
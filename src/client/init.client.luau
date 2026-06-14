local ReplicatedStorage = game:GetService("ReplicatedStorage")

local UIManager = require(script:WaitForChild("UIManager"))
local RocketVisualizer = require(script:WaitForChild("RocketVisualizer"))

UIManager.init()
RocketVisualizer.init()

local remoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
remoteEvents.LaunchCompleted.OnClientEvent:Connect(function(reward)
    RocketVisualizer.startRocketLaunchAnimation(reward)
end)

print("Rocket Builder Tycoon client initialized!")
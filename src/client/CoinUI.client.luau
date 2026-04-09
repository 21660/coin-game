local Players = game:GetService("Players")
local player = Players.LocalPlayer

local leaderstats = player:WaitForChild("leaderstats")
local coins = leaderstats:WaitForChild("Coins")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CoinUI"
screenGui.Parent = player:WaitForChild("PlayerGui")

local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.new(0, 200, 0, 50)
textLabel.Position = UDim2.new(0, 10, 0, 10)
textLabel.BackgroundTransparency = 1
textLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
textLabel.TextScaled = true
textLabel.Font = Enum.Font.GothamBold
textLabel.Text = "💰 " .. coins.Value
textLabel.Parent = screenGui

coins:GetPropertyChangedSignal("Value"):Connect(function()
    textLabel.Text = "💰 " .. coins.Value
end)
local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")

local dataStore = DataStoreService:GetDataStore("PlayerCoins_V1")
local savingPlayers = {}

local function saveCoins(player)
    if savingPlayers[player.UserId] then return end
    savingPlayers[player.UserId] = true

    local leaderstats = player:FindFirstChild("leaderstats")
    if leaderstats then
        local coins = leaderstats:FindFirstChild("Coins")
        if coins then
            pcall(function()
                dataStore:SetAsync("Player_" .. player.UserId, coins.Value)
            end)
        end
    end

    savingPlayers[player.UserId] = nil
end

local function loadCoins(player)
    local success, saved = pcall(function()
        return dataStore:GetAsync("Player_" .. player.UserId)
    end)

    local leaderstats = player:WaitForChild("leaderstats")
    local coins = leaderstats:WaitForChild("Coins")
    if success and saved then
        coins.Value = saved
    else
        coins.Value = 0
    end
end

Players.PlayerAdded:Connect(loadCoins)
Players.PlayerRemoving:Connect(saveCoins)

-- 每60秒自动保存一次
task.spawn(function()
    while true do
        task.wait(60)
        for _, player in ipairs(Players:GetPlayers()) do
            saveCoins(player)
        end
    end
end)
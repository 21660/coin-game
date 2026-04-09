local ReplicatedStorage = game:GetService("ReplicatedStorage")
local coinTemplate = ReplicatedStorage:FindFirstChild("Coin")
local spawnZone = workspace:FindFirstChild("SpawnZone")  -- 可选，后面可手动添加一个Part

local MAX_COINS = 15
local SPAWN_INTERVAL = 6
local activeCoins = {}

local function getRandomPosition()
    if spawnZone then
        local sizeX = spawnZone.Size.X / 2
        local sizeZ = spawnZone.Size.Z / 2
        local x = spawnZone.Position.X + math.random(-sizeX, sizeX)
        local z = spawnZone.Position.Z + math.random(-sizeZ, sizeZ)
        local y = spawnZone.Position.Y + 1
        return Vector3.new(x, y, z)
    else
        return Vector3.new(math.random(-50, 50), 5, math.random(-50, 50))
    end
end

local function spawnCoin()
    if #activeCoins >= MAX_COINS then return end
    if not coinTemplate then return end

    local newCoin = coinTemplate:Clone()
    newCoin.Position = getRandomPosition()
    newCoin.Parent = workspace
    table.insert(activeCoins, newCoin)

    local connection
    connection = newCoin.AncestryChanged:Connect(function()
        if newCoin.Parent == nil then
            for i, coin in ipairs(activeCoins) do
                if coin == newCoin then
                    table.remove(activeCoins, i)
                    break
                end
            end
            connection:Disconnect()
        end
    end)
end

task.spawn(function()
    while true do
        task.wait(SPAWN_INTERVAL)
        spawnCoin()
    end
end)

-- 开局生成5个金币
for i = 1, 5 do
    task.wait(0.5)
    spawnCoin()
end
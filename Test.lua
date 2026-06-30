-- KING LEGACY 20x FRUIT LUCK SCRIPT
-- Использовать на свой страх и риск

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local gameData = game:GetService("ReplicatedStorage"):FindFirstChild("GameData") or game:GetService("ReplicatedStorage"):FindFirstChild("Data")

local originalLuck = 1
local modifiedLuck = 20
local active = true

-- Функция для изменения удачи
local function modifyLuck()
    if not active or not gameData then return end
    
    -- Перехват удачи через метатаблицы
    local oldIndex = hookmetamethod(game, "__index", function(self, key)
        if key == "LuckMultiplier" or key == "FruitChance" or key == "RarityChance" then
            return modifiedLuck
        end
        return oldIndex(self, key)
    end)
    
    -- Поиск удаленного события прокрутки
    local rollRemote = game:GetService("ReplicatedStorage"):FindFirstChild("RollFruit") or 
                       game:GetService("ReplicatedStorage"):FindFirstChild("GetFruit") or
                       game:GetService("ReplicatedStorage"):FindFirstChild("FruitGacha")
    
    if rollRemote and rollRemote:IsA("RemoteEvent") then
        local oldFire = rollRemote.FireServer
        rollRemote.FireServer = function(...)
            if active then
                local args = {...}
                table.insert(args, modifiedLuck)
                return oldFire(rollRemote, unpack(args))
            end
            return oldFire(rollRemote, ...)
        end
    end
end

-- GUI для управления
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 250, 0, 150)
mainFrame.Position = UDim2.new(0.5, -125, 0.5, -75)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
mainFrame.BackgroundTransparency = 0.15
mainFrame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Text = "King Legacy 20x Luck"
title.Size = UDim2.new(1, 0, 0, 30)
title.TextColor3 = Color3.fromRGB(255, 215, 0)
title.BackgroundTransparency = 1
title.Parent = mainFrame

local status = Instance.new("TextLabel")
status.Text = "Статус: АКТИВЕН"
status.Size = UDim2.new(1, 0, 0, 30)
status.Position = UDim2.new(0, 0, 0, 30)
status.TextColor3 = Color3.fromRGB(0, 255, 0)
status.BackgroundTransparency = 1
status.Parent = mainFrame

local toggleButton = Instance.new("TextButton")
toggleButton.Text = "ВЫКЛЮЧИТЬ"
toggleButton.Size = UDim2.new(0, 120, 0, 40)
toggleButton.Position = UDim2.new(0.5, -60, 0, 80)
toggleButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.Parent = mainFrame

local function toggleLuck()
    active = not active
    if active then
        status.Text = "Статус: АКТИВЕН"
        status.TextColor3 = Color3.fromRGB(0, 255, 0)
        toggleButton.Text = "ВЫКЛЮЧИТЬ"
        toggleButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    else
        status.Text = "Статус: ОТКЛЮЧЕН"
        status.TextColor3 = Color3.fromRGB(255, 0, 0)
        toggleButton.Text = "ВКЛЮЧИТЬ"
        toggleButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    end
end

toggleButton.MouseButton1Click:Connect(toggleLuck)

-- Запуск
modifyLuck()

-- Уведомление
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "King Legacy 20x Luck",
    Text = "Скрипт активирован! Удача увеличена x20",
    Duration = 5
})

print("King Legacy 20x Fruit Luck Script загружен!")

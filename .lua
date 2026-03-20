-- Настройки
local ids = {"rbxassetid://1838183188", "rbxassetid://9043887091", "rbxassetid://1843358057"} 
local player = game:GetService("Players").LocalPlayer

-- 1. Функция поиска рабочего звука
local function playWorkingSound()
    local soundService = game:GetService("SoundService")
    
    for _, id in pairs(ids) do
        local s = Instance.new("Sound")
        s.SoundId = id
        s.Volume = 2 -- Погромче
        s.Parent = soundService
        
        -- Проверка загрузки
        local success = pcall(function()
            if not s.IsLoaded then s.Loaded:Wait() end
        end)

        if success and s.TimeLength > 0 then
            s:Play()
            print("Звук найден и запущен: " .. id)
            return -- Выходим, если нашли рабочий
        else
            s:Destroy()
            warn("ID " .. id .. " не работает, пробую следующий...")
        end
    end
    print("Рабочих гимнов в базе нет, мир — желток.")
end

-- 2. Флаг на весь экран (Auto-Restore)
local function createFlag()
    local pgui = player:WaitForChild("PlayerGui")
    if pgui:FindFirstChild("PatriotScreen") then return end

    local sg = Instance.new("ScreenGui", pgui)
    sg.Name = "PatriotScreen"
    sg.IgnoreGuiInset = true
    sg.DisplayOrder = 999
    
    local f = Instance.new("Frame", sg)
    f.Size = UDim2.new(1, 0, 1, 0)
    f.BackgroundTransparency = 0.4
    f.BorderSizePixel = 0
    
    local red = Instance.new("Frame", f)
    red.Size = UDim2.new(1, 0, 0.5, 0)
    red.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
    red.BorderSizePixel = 0
    
    local black = Instance.new("Frame", f)
    black.Size = UDim2.new(1, 0, 0.5, 0)
    black.Position = UDim2.new(0, 0, 0.5, 0)
    black.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    black.BorderSizePixel = 0
end

-- Полный автомат
task.spawn(playWorkingSound)
task.spawn(function()
    while true do
        createFlag()
        task.wait(1)
    end
end)

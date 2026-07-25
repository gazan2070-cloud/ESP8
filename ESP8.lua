-- ============================================
-- PRO KILL SCRIPT v1.0 - Duels Murder Mystery
-- ============================================

-- Сервисы
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local UIS = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Настройки
local ESP_Enabled = false
local ESP_Color = Color3.fromRGB(255, 0, 0) -- Красный по умолчанию
local AutoKill_Enabled = false

-- Хранилище
local ESP_Objects = {}

-- ============================================
-- СОЗДАНИЕ ИНТЕРФЕЙСА
-- ============================================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ProKillGUI"
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false

-- Главная кнопка
local MainButton = Instance.new("TextButton")
MainButton.Name = "MainButton"
MainButton.Parent = ScreenGui
MainButton.Size = UDim2.new(0, 65, 0, 65)
MainButton.Position = UDim2.new(0.02, 0, 0.02, 0)
MainButton.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainButton.BorderSizePixel = 0
MainButton.Text = "👁️"
MainButton.TextSize = 30
MainButton.Font = Enum.Font.SourceSansBold
MainButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MainButton.Active = true
MainButton.Draggable = true
MainButton.ZIndex = 10

Instance.new("UICorner", MainButton).CornerRadius = UDim.new(0, 15)

-- Главное меню
local MainMenu = Instance.new("Frame")
MainMenu.Name = "MainMenu"
MainMenu.Parent = ScreenGui
MainMenu.Size = UDim2.new(0, 320, 0, 350)
MainMenu.Position = UDim2.new(0.5, -160, 0.5, -175)
MainMenu.BackgroundColor3 = Color3.fromRGB(12, 12, 18)
MainMenu.BorderSizePixel = 0
MainMenu.Visible = false
MainMenu.Active = true
MainMenu.Draggable = true
MainMenu.ZIndex = 100

Instance.new("UICorner", MainMenu).CornerRadius = UDim.new(0, 16)

-- Рамка меню
local MenuStroke = Instance.new("UIStroke")
MenuStroke.Parent = MainMenu
MenuStroke.Thickness = 2
MenuStroke.Color = Color3.fromRGB(255, 60, 60)

-- Заголовок
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Parent = MainMenu
TitleBar.Size = UDim2.new(1, 0, 0, 45)
TitleBar.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
TitleBar.BorderSizePixel = 0

Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 16)

local TitleText = Instance.new("TextLabel")
TitleText.Parent = TitleBar
TitleText.Size = UDim2.new(0.7, 0, 1, 0)
TitleText.Position = UDim2.new(0.05, 0, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "⚡ PRO KILL"
TitleText.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleText.Font = Enum.Font.GothamBold
TitleText.TextSize = 16
TitleText.TextXAlignment = Enum.TextXAlignment.Left

-- Кнопка закрытия
local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "CloseBtn"
CloseBtn.Parent = TitleBar
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -38, 0, 8)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseBtn.BorderSizePixel = 0
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.TextSize = 14

Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

-- Контент
local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Parent = MainMenu
Content.Size = UDim2.new(1, -10, 1, -50)
Content.Position = UDim2.new(0, 5, 0, 50)
Content.BackgroundColor3 = Color3.fromRGB(12, 12, 18)
Content.BorderSizePixel = 0

local UIList = Instance.new("UIListLayout")
UIList.Parent = Content
UIList.Padding = UDim.new(0, 6)
UIList.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIList.SortOrder = Enum.SortOrder.LayoutOrder

-- ============================================
-- ЭЛЕМЕНТЫ МЕНЮ
-- ============================================

-- Секция
local function AddSection(text)
    local sec = Instance.new("Frame")
    sec.Parent = Content
    sec.Size = UDim2.new(0.95, 0, 0, 28)
    sec.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    sec.BorderSizePixel = 0
    Instance.new("UICorner", sec).CornerRadius = UDim.new(0, 6)
    
    local lbl = Instance.new("TextLabel")
    lbl.Parent = sec
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = "  " .. text
    lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Position = UDim2.new(0.03, 0, 0, 0)
    
    return sec
end

-- Тоггл
local function AddToggle(name, callback)
    local frame = Instance.new("Frame")
    frame.Parent = Content
    frame.Size = UDim2.new(0.95, 0, 0, 45)
    frame.BackgroundColor3 = Color3.fromRGB(18, 18, 25)
    frame.BorderSizePixel = 0
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
    
    local lbl = Instance.new("TextLabel")
    lbl.Parent = frame
    lbl.Size = UDim2.new(0.6, 0, 1, 0)
    lbl.Position = UDim2.new(0.05, 0, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = name
    lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 14
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    
    local btn = Instance.new("TextButton")
    btn.Parent = frame
    btn.Size = UDim2.new(0.3, 0, 0.55, 0)
    btn.Position = UDim2.new(0.67, 0, 0.22, 0)
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    btn.BorderSizePixel = 0
    btn.Text = "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.AutoButtonColor = false
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    
    local state = false
    
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(50, 50, 60)
        btn.Text = state and "ON" or "OFF"
        callback(state)
    end)
    
    return frame, function() return state end
end

-- Кнопка
local function AddButton(name, callback)
    local frame = Instance.new("Frame")
    frame.Parent = Content
    frame.Size = UDim2.new(0.95, 0, 0, 45)
    frame.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    frame.BorderSizePixel = 0
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
    
    local btn = Instance.new("TextButton")
    btn.Parent = frame
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    btn.AutoButtonColor = false
    
    btn.MouseButton1Click:Connect(callback)
    
    return frame
end

-- Статус
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Parent = Content
StatusLabel.Size = UDim2.new(0.9, 0, 0, 25)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "💤 Готов"
StatusLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 12
StatusLabel.TextXAlignment = Enum.TextXAlignment.Center

-- ============================================
-- МЕНЮ ПАЛИТРЫ
-- ============================================

local ColorMenu = Instance.new("Frame")
ColorMenu.Name = "ColorMenu"
ColorMenu.Parent = ScreenGui
ColorMenu.Size = UDim2.new(0, 300, 0, 400)
ColorMenu.Position = UDim2.new(0.5, -150, 0.5, -200)
ColorMenu.BackgroundColor3 = Color3.fromRGB(12, 12, 18)
ColorMenu.BorderSizePixel = 0
ColorMenu.Visible = false
ColorMenu.Active = true
ColorMenu.Draggable = true
ColorMenu.ZIndex = 200

Instance.new("UICorner", ColorMenu).CornerRadius = UDim.new(0, 16)
Instance.new("UIStroke", ColorMenu).Thickness = 2
Instance.new("UIStroke", ColorMenu).Color = Color3.fromRGB(255, 80, 80)

-- Заголовок палитры
local ColorTitle = Instance.new("Frame")
ColorTitle.Parent = ColorMenu
ColorTitle.Size = UDim2.new(1, 0, 0, 45)
ColorTitle.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
ColorTitle.BorderSizePixel = 0
Instance.new("UICorner", ColorTitle).CornerRadius = UDim.new(0, 16)

local ColorTitleText = Instance.new("TextLabel")
ColorTitleText.Parent = ColorTitle
ColorTitleText.Size = UDim2.new(0.7, 0, 1, 0)
ColorTitleText.Position = UDim2.new(0.05, 0, 0, 0)
ColorTitleText.BackgroundTransparency = 1
ColorTitleText.Text = "🎨 Палитра"
ColorTitleText.TextColor3 = Color3.fromRGB(255, 255, 255)
ColorTitleText.Font = Enum.Font.GothamBold
ColorTitleText.TextSize = 16
ColorTitleText.TextXAlignment = Enum.TextXAlignment.Left

local CloseColorBtn = Instance.new("TextButton")
CloseColorBtn.Parent = ColorTitle
CloseColorBtn.Size = UDim2.new(0, 30, 0, 30)
CloseColorBtn.Position = UDim2.new(1, -38, 0, 8)
CloseColorBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseColorBtn.BorderSizePixel = 0
CloseColorBtn.Text = "✕"
CloseColorBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseColorBtn.Font = Enum.Font.SourceSansBold
CloseColorBtn.TextSize = 14
Instance.new("UICorner", CloseColorBtn).CornerRadius = UDim.new(0, 8)

-- Контент палитры
local ColorContent = Instance.new("Frame")
ColorContent.Parent = ColorMenu
ColorContent.Size = UDim2.new(1, -10, 1, -50)
ColorContent.Position = UDim2.new(0, 5, 0, 50)
ColorContent.BackgroundColor3 = Color3.fromRGB(12, 12, 18)
ColorContent.BorderSizePixel = 0

-- Превью
local PreviewFrame = Instance.new("Frame")
PreviewFrame.Parent = ColorContent
PreviewFrame.Size = UDim2.new(0.85, 0, 0, 55)
PreviewFrame.Position = UDim2.new(0.075, 0, 0.02, 0)
PreviewFrame.BackgroundColor3 = ESP_Color
PreviewFrame.BorderSizePixel = 0
Instance.new("UICorner", PreviewFrame).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", PreviewFrame).Thickness = 2
Instance.new("UIStroke", PreviewFrame).Color = Color3.fromRGB(255, 255, 255)

local PreviewText = Instance.new("TextLabel")
PreviewText.Parent = PreviewFrame
PreviewText.Size = UDim2.new(1, 0, 1, 0)
PreviewText.BackgroundTransparency = 1
PreviewText.Text = "ТЕКУЩИЙ ЦВЕТ"
PreviewText.TextColor3 = Color3.fromRGB(255, 255, 255)
PreviewText.Font = Enum.Font.GothamBold
PreviewText.TextSize = 13
PreviewText.TextStrokeTransparency = 0.5

-- Цвета
local colors = {
    {Color3.fromRGB(255, 0, 0), "КРАСН"},
    {Color3.fromRGB(255, 80, 80), "СВ.КР"},
    {Color3.fromRGB(255, 120, 0), "ОРАНЖ"},
    {Color3.fromRGB(255, 180, 0), "ЗОЛОТ"},
    {Color3.fromRGB(255, 255, 0), "ЖЕЛТ"},
    {Color3.fromRGB(150, 255, 0), "ЛАЙМ"},
    {Color3.fromRGB(0, 255, 0), "ЗЕЛЕН"},
    {Color3.fromRGB(0, 255, 180), "МЯТА"},
    {Color3.fromRGB(0, 220, 255), "ГОЛУБ"},
    {Color3.fromRGB(0, 100, 255), "СИНИЙ"},
    {Color3.fromRGB(80, 0, 255), "ФИОЛ"},
    {Color3.fromRGB(200, 0, 255), "ПУРПУР"},
    {Color3.fromRGB(255, 0, 180), "РОЗОВ"},
    {Color3.fromRGB(255, 0, 60), "АЛЫЙ"},
    {Color3.fromRGB(255, 255, 255), "БЕЛЫЙ"},
}

for i, c in ipairs(colors) do
    local row = math.floor((i-1) / 5)
    local col = (i-1) % 5
    
    local cb = Instance.new("TextButton")
    cb.Parent = ColorContent
    cb.Size = UDim2.new(0.16, 0, 0, 38)
    cb.Position = UDim2.new(0.06 + col * 0.175, 0, 0.2 + row * 0.16, 0)
    cb.BackgroundColor3 = c[1]
    cb.BorderSizePixel = 0
    cb.Text = c[2]
    cb.TextColor3 = Color3.fromRGB(255, 255, 255)
    cb.Font = Enum.Font.GothamBold
    cb.TextSize = 7
    cb.TextStrokeTransparency = 0.7
    cb.AutoButtonColor = false
    Instance.new("UICorner", cb).CornerRadius = UDim.new(0, 6)
    
    local s = Instance.new("UIStroke")
    s.Parent = cb
    s.Thickness = 2
    s.Color = Color3.fromRGB(255, 255, 255)
    s.Transparency = 1
    
    cb.MouseEnter:Connect(function()
        s.Transparency = 0
        PreviewFrame.BackgroundColor3 = c[1]
    end)
    cb.MouseLeave:Connect(function()
        s.Transparency = 1
    end)
    cb.MouseButton1Click:Connect(function()
        SetColor(c[1])
    end)
end

-- Кнопка применить
local ApplyBtn = Instance.new("TextButton")
ApplyBtn.Parent = ColorContent
ApplyBtn.Size = UDim2.new(0.85, 0, 0, 42)
ApplyBtn.Position = UDim2.new(0.075, 0, 0.86, 0)
ApplyBtn.BackgroundColor3 = Color3.fromRGB(255, 40, 40)
ApplyBtn.BorderSizePixel = 0
ApplyBtn.Text = "✅ ПРИМЕНИТЬ"
ApplyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ApplyBtn.Font = Enum.Font.GothamBold
ApplyBtn.TextSize = 14
Instance.new("UICorner", ApplyBtn).CornerRadius = UDim.new(0, 10)

-- ============================================
-- ФУНКЦИИ
-- ============================================

function SetColor(color)
    ESP_Color = color
    PreviewFrame.BackgroundColor3 = color
    MainButton.TextColor3 = color
    
    for _, esp in pairs(ESP_Objects) do
        if esp and esp.Enabled and ESP_Enabled then
            esp.OutlineColor = color
        end
    end
end

-- Создание ESP
local function CreateESP(player)
    if player == LocalPlayer then return end
    
    local function Setup(character)
        if not character then return end
        task.wait(0.3)
        
        local highlight = Instance.new("Highlight")
        highlight.Name = "ESP_Highlight"
        highlight.Parent = character
        highlight.FillTransparency = 1
        highlight.OutlineColor = ESP_Color
        highlight.OutlineTransparency = 0
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        highlight.Enabled = ESP_Enabled
        
        ESP_Objects[player] = highlight
        
        local humanoid = character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.Died:Connect(function()
                if ESP_Objects[player] then
                    ESP_Objects[player].Enabled = false
                end
            end)
        end
    end
    
    player.CharacterAdded:Connect(Setup)
    if player.Character then
        Setup(player.Character)
    end
end

-- ============================================
-- АВТОКИЛЛ (ПРАВИЛЬНАЯ ВЕРСИЯ)
-- ============================================

-- Проверка видимости
local function IsVisible(target)
    if not target or not target.Character then return false end
    
    local char = target.Character
    local head = char:FindFirstChild("Head")
    local humanoid = char:FindFirstChild("Humanoid")
    
    if not head or not humanoid or humanoid.Health <= 0 then return false end
    
    local myChar = LocalPlayer.Character
    if not myChar then return false end
    local myHead = myChar:FindFirstChild("Head")
    if not myHead then return false end
    
    local rayOrigin = myHead.Position
    local rayDirection = (head.Position - rayOrigin).Unit * 500
    
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Blacklist
    params.FilterDescendantsInstances = {myChar}
    
    local result = workspace:Raycast(rayOrigin, rayDirection, params)
    
    if result then
        return result.Instance:IsDescendantOf(char)
    end
    return false
end

-- Получить оружие игрока
local function GetWeapon()
    local char = LocalPlayer.Character
    if not char then return nil, nil end
    
    -- Ищем пистолет
    for _, tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") then
            local name = tool.Name:lower()
            if name:find("gun") or name:find("pistol") or name:find("revolver") or name:find("deagle") then
                return "gun", tool
            elseif name:find("knife") or name:find("sword") or name:find("blade") then
                return "knife", tool
            end
        end
    end
    
    -- Ищем в backpack
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    if backpack then
        for _, tool in ipairs(backpack:GetChildren()) do
            if tool:IsA("Tool") then
                local name = tool.Name:lower()
                if name:find("gun") or name:find("pistol") or name:find("revolver") or name:find("deagle") then
                    return "gun", tool
                elseif name:find("knife") or name:find("sword") or name:find("blade") then
                    return "knife", tool
                end
            end
        end
    end
    
    return "unknown", nil
end

-- Симуляция выстрела
local function FireGun(gun, target)
    if not gun or not target then return end
    
    local char = LocalPlayer.Character
    if not char then return end
    local humanoid = char:FindFirstChild("Humanoid")
    if not humanoid then return end
    
    -- Экипируем оружие если не в руках
    if gun.Parent ~= char then
        humanoid:EquipTool(gun)
        task.wait(0.1)
    end
    
    -- Активируем оружие (выстрел)
    if gun:FindFirstChild("Handle") then
        -- Пробуем разные методы активации
        local args = {
            [1] = target.Character,
            [2] = target.Character:FindFirstChild("Head") or target.Character:FindFirstChild("HumanoidRootPart"),
        }
        
        -- Метод 1: FireServer
        for _, remote in ipairs(ReplicatedStorage:GetDescendants()) do
            if remote:IsA("RemoteEvent") and (remote.Name:lower():find("shoot") or remote.Name:lower():find("fire") or remote.Name:lower():find("damage")) then
                remote:FireServer(target.Character)
                return
            end
        end
        
        -- Метод 2: Активация инструмента
        gun:Activate()
        task.wait(0.1)
        gun:Deactivate()
    end
end

-- Бросок ножа
local function ThrowKnife(knife, target)
    if not knife or not target then return end
    
    local char = LocalPlayer.Character
    if not char then return end
    local humanoid = char:FindFirstChild("Humanoid")
    if not humanoid then return end
    
    -- Экипируем нож
    if knife.Parent ~= char then
        humanoid:EquipTool(knife)
        task.wait(0.1)
    end
    
    -- Активируем нож (бросок)
    knife:Activate()
    task.wait(0.05)
    
    -- Если нож всё ещё у нас, телепортируем его к врагу
    if knife.Parent == char then
        local targetHead = target.Character and target.Character:FindFirstChild("Head")
        if targetHead then
            local handle = knife:FindFirstChild("Handle")
            if handle then
                handle.CFrame = targetHead.CFrame
                handle.Velocity = (targetHead.Position - handle.Position).Unit * 100
            end
        end
    end
end

-- Главный цикл автокилла
local function AutoKillLoop()
    while true do
        if AutoKill_Enabled then
            local weaponType, weapon = GetWeapon()
            
            if weaponType == "gun" and weapon then
                -- Ищем видимого врага
                local killed = false
                for _, player in ipairs(Players:GetPlayers()) do
                    if player ~= LocalPlayer and IsVisible(player) then
                        FireGun(weapon, player)
                        StatusLabel.Text = "🔫 СТРЕЛЬБА: " .. player.Name
                        StatusLabel.TextColor3 = Color3.fromRGB(255, 200, 50)
                        killed = true
                        break
                    end
                end
                if not killed then
                    StatusLabel.Text = "🔍 Поиск врага..."
                    StatusLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
                end
                
            elseif weaponType == "knife" and weapon then
                local killed = false
                for _, player in ipairs(Players:GetPlayers()) do
                    if player ~= LocalPlayer and IsVisible(player) then
                        ThrowKnife(weapon, player)
                        StatusLabel.Text = "🔪 БРОСОК: " .. player.Name
                        StatusLabel.TextColor3 = Color3.fromRGB(255, 150, 50)
                        killed = true
                        break
                    end
                end
                if not killed then
                    StatusLabel.Text = "🔍 Поиск врага..."
                    StatusLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
                end
            else
                StatusLabel.Text = "⚠️ Нет оружия"
                StatusLabel.TextColor3 = Color3.fromRGB(255, 200, 50)
            end
        end
        task.wait(0.15)
    end
end

-- ============================================
-- СОЗДАНИЕ МЕНЮ
-- ============================================

AddSection("🔰 ОСНОВНОЕ")

AddToggle("👁️ ESP Обводка", function(state)
    ESP_Enabled = state
    if state then
        MainButton.TextColor3 = ESP_Color
    else
        MainButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    end
    for _, highlight in pairs(ESP_Objects) do
        if highlight then
            highlight.Enabled = state
            if state then
                highlight.OutlineColor = ESP_Color
            end
        end
    end
end)

AddToggle("💀 Автокилл", function(state)
    AutoKill_Enabled = state
    if not state then
        StatusLabel.Text = "💤 Ожидание"
        StatusLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
    end
end)

AddSection("🎨 ЦВЕТ")

AddButton("🎨 Выбрать цвет обводки", function()
    ColorMenu.Visible = true
    PreviewFrame.BackgroundColor3 = ESP_Color
end)

-- ============================================
-- ОБРАБОТЧИКИ
-- ============================================

MainButton.MouseButton1Click:Connect(function()
    MainMenu.Visible = not MainMenu.Visible
    ColorMenu.Visible = false
end)

CloseBtn.MouseButton1Click:Connect(function()
    MainMenu.Visible = false
end)

CloseColorBtn.MouseButton1Click:Connect(function()
    ColorMenu.Visible = false
end)

ApplyBtn.MouseButton1Click:Connect(function()
    SetColor(PreviewFrame.BackgroundColor3)
    ColorMenu.Visible = false
end)

-- ============================================
-- ПОДКЛЮЧЕНИЕ ИГРОКОВ
-- ============================================

for _, player in ipairs(Players:GetPlayers()) do
    CreateESP(player)
end

Players.PlayerAdded:Connect(function(player)
    CreateESP(player)
end)

Players.PlayerRemoving:Connect(function(player)
    if ESP_Objects[player] then
        ESP_Objects[player]:Destroy()
        ESP_Objects[player] = nil
    end
end)

-- ============================================
-- ПЕРЕПОДКЛЮЧЕНИЕ ESP ПРИ СМЕНЕ КАРТЫ (ДУЭЛИ)
-- ============================================

LocalPlayer.CharacterAdded:Connect(function(character)
    -- Пересоздаём ESP для всех при респавне
    task.wait(0.5)
    for player, highlight in pairs(ESP_Objects) do
        if highlight and highlight.Parent ~= player.Character then
            highlight:Destroy()
            ESP_Objects[player] = nil
            CreateESP(player)
        end
    end
end)

-- Защита от удаления ESP
game:GetService("RunService").Heartbeat:Connect(function()
    for player, highlight in pairs(ESP_Objects) do
        if highlight and not highlight.Parent then
            ESP_Objects[player] = nil
            CreateESP(player)
        end
    end
end)

-- ============================================
-- ЗАПУСК
-- ============================================

task.spawn(AutoKillLoop)

-- Адаптация для телефона
if UIS.TouchEnabled then
    MainButton.Size = UDim2.new(0, 75, 0, 75)
    MainButton.TextSize = 32
    MainMenu.Size = UDim2.new(0, 350, 0, 400)
    MainMenu.Position = UDim2.new(0.5, -175, 0.5, -200)
    ColorMenu.Size = UDim2.new(0, 330, 0, 450)
    ColorMenu.Position = UDim2.new(0.5, -165, 0.5, -225)
end

print("========================================")
print("✅ PRO KILL SCRIPT ЗАГРУЖЕН!")
print("👁️ ESP - работает всегда")
print("🔫 Автокилл - пистолет/нож")
print("🎨 Палитра цветов работает")
print("🚶 Ходьба не блокируется")
print("🔄 Не пропадает при дуэлях")
print("========================================")

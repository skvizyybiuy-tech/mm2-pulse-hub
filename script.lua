-- ====================================================================
--  PULSE PREMIUM DELUXE HUB FOR MM2 (NO KEY SYSTEM - ROBLOX 2026)
--  DEVELOPED FOR DELTA, HYDROGEN AND ARCEUS X EXECUTORS
-- ====================================================================

local Fluent = loadstring(game:HttpGet("https://github.com"))()

-- Словарь локализации (Поддержка 3 языков: RU, EN, UA)
local Lang = {
    Current = "RU",
    RU = {
        Title = "Pulse Hub | MM2 Издание", Combat = "Бой", Farm = "Автофарм", Fling = "Флинг игроков", Troll = "Троллинг", Settings = "Настройки",
        EspRoles = "ESP Ролей (Сквозь стены)", EspCoins = "ESP Монеток на карте", EspGun = "ESP Пистолета Шерифа",
        TouchFling = "Тач-Флинг (Подходишь — улетают)", Boltanka = "Активировать Болтанку", Druchka = "Дрочка R15",
        FakeSheriff = "Фейковая роль Шерифа", FakeHeadless = "Фейковый Headless", ScreenStretch = "Растяг экрана (FOV)", ChoosePlayer = "Выбрать игрока (С меткой роли)",
        ThemeColor = "Цвет темы меню"
    },
    EN = {
        Title = "Pulse Hub | MM2 Edition", Combat = "Combat", Farm = "Auto Farm", Fling = "Player Fling", Troll = "Trolling", Settings = "Settings",
        EspRoles = "ESP Roles (Wallhack)", EspCoins = "ESP Coins On Map", EspGun = "ESP Sheriff Gun",
        TouchFling = "Touch Fling (Approach to fling)", Boltanka = "Activate Lag Walk", Druchka = "R15 Glitch Animation",
        FakeSheriff = "Fake Sheriff Role", FakeHeadless = "Fake Headless", ScreenStretch = "Screen Stretch (FOV)", ChoosePlayer = "Select Player (With Role Tag)",
        ThemeColor = "Menu Theme Color"
    },
    UA = {
        Title = "Pulse Hub | MM2 Видання", Combat = "Бій", Farm = "Автофарм", Fling = "Флінг гравців", Troll = "Тролінг", Settings = "Налаштування",
        EspRoles = "ESP Ролей (Крізь стіни)", EspCoins = "ESP Монеток на мапі", EspGun = "ESP Пістолета Шерифа",
        TouchFling = "Тач-Флінг (Підходиш — відлітають)", Boltanka = "Активувати Болтанку", Druchka = "Дрочка R15",
        FakeSheriff = "Фейкова роль Шерифа", FakeHeadless = "Фейковий Headless", ScreenStretch = "Розтяг екрану (FOV)", ChoosePlayer = "Обрати гравця (З міткою ролі)",
        ThemeColor = "Колір темы меню"
    }
}

local Window = Fluent:CreateWindow({
    Title = Lang[Lang.Current].Title, SubTitle = "by твой ник", TabWidth = 160,
    Size = UDim2.new(0, 580, 0, 460), Acrylic = true, Theme = "Dark"
})

local Tabs = {
    Main = Window:AddTab({ Title = "Главная", Icon = "home" }),
    Combat = Window:AddTab({ Title = Lang[Lang.Current].Combat, Icon = "sword" }),
    Farm = Window:AddTab({ Title = Lang[Lang.Current].Farm, Icon = "coins" }),
    Fling = Window:AddTab({ Title = Lang[Lang.Current].Fling, Icon = "user-minus" }),
    Troll = Window:AddTab({ Title = Lang[Lang.Current].Troll, Icon = "laugh" }),
    Settings = Window:AddTab({ Title = Lang[Lang.Current].Settings, Icon = "settings" })
}

local SelectedPlayer = ""
local LP = game:GetService("Players").LocalPlayer

-- Локальные функции для точного сканирования ролей на сервере
local function GetMurderer()
    for _, p in pairs(game:GetService("Players"):GetPlayers()) do
        if p.Backpack:FindFirstChild("Knife") or (p.Character and p.Character:FindFirstChild("Knife")) then return p end
    end
    return nil
end

local function GetSheriff()
    for _, p in pairs(game:GetService("Players"):GetPlayers()) do
        if p.Backpack:FindFirstChild("Gun") or (p.Character and p.Character:FindFirstChild("Gun")) then return p end
    end
    return nil
end

-- СОРТИРОВКА ИГРОКОВ И ОПРЕДЕЛЕНИЕ МЕТОК [ГЕРОЙ / МАНЬЯК / ШЕРИФ / МИРНЫЙ]
local PlayerList = {}
local RawNameToTaggedName = {}

local function UpdatePlayers()
    PlayerList = {}
    RawNameToTaggedName = {}
    for _, p in pairs(game:GetService("Players"):GetPlayers()) do
        if p ~= LP then
            local roleTag = "[МИРНЫЙ] "
            if p.Backpack:FindFirstChild("Knife") or p.Character:FindFirstChild("Knife") then
                roleTag = "[МАНЬЯК] "
            elseif p.Backpack:FindFirstChild("Gun") or p.Character:FindFirstChild("Gun") then
                if p.PlayerGui:FindFirstChild("MainGui") and p.PlayerGui.MainGui:FindFirstChild("Game") and p.PlayerGui.MainGui.Game:FindFirstChild("HeroLabel") then
                    roleTag = "[ГЕРОЙ] "
                else
                    roleTag = "[ШЕРИФ] "
                end
            end
            local displayString = roleTag .. p.Name
            table.insert(PlayerList, displayString)
            RawNameToTaggedName[displayString] = p.Name
        end
    end
end
UpdatePlayers()

-- ====================================================================
-- ВКЛАДКА: БОЙ (ПРОДВИНУТЫЕ АИМБОТЫ И МАНУАЛЬНЫЕ НАСТРОЙКИ)
-- ====================================================================
Tabs.Combat:AddParagraph({Title = "Настройки Аимбота", Content = "Автоматические режимы прицеливания и ведения огня"})

-- 1. Сайлент Аим (Резкий авто-выстрел в Маньяка)
local SilentAimToggle = Tabs.Combat:AddToggle("SilentAimActive", {Title = "Silent Aim (Авто-наводка + Мгновенный выстрел в Маньяка)", Default = false})
task.spawn(function()
    while task.wait(0.01) do
        if SilentAimToggle.Value then
            local Murd = GetMurderer()
            if Murd and Murd.Character and Murd.Character:FindFirstChild("HumanoidRootPart") and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
                workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, Murd.Character.HumanoidRootPart.Position)
                local Gun = LP.Character:FindFirstChild("Gun") or LP.Backpack:FindFirstChild("Gun")
                if Gun and LP.Character:FindFirstChild("Gun") then
                    Gun.Activated:Fire()
                end
            end
        end
    end
end)

-- 2. Обычный Аимбот в Мардера (Удержание камеры при зажатии)
local AimbotToggle = Tabs.Combat:AddToggle("MurdAimbotActive", {Title = "Обычный Аимбот на Маньяка (Слежка камеры)", Default = false})
task.spawn(function()
    while task.wait() do
        if AimbotToggle.Value then
            local Murd = GetMurderer()
            if Murd and Murd.Character and Murd.Character:FindFirstChild("HumanoidRootPart") then
                workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, Murd.Character.HumanoidRootPart.Position)
            end
        end
    end
end)

-- 3. Аимбот на Шерифа (Специальный режим для Маньяка)
local SheriffAimToggle = Tabs.Combat:AddToggle("SheriffAimActive", {Title = "Аимбот на Шерифа/Героя (Для Маньяка)", Default = false})
task.spawn(function()
    while task.wait() do
        if SheriffAimToggle.Value then
            local Sher = GetSheriff()
            if Sher and Sher.Character and Sher.Character:FindFirstChild("HumanoidRootPart") then
                workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, Sher.Character.HumanoidRootPart.Position)
            end
        end
    end
end)

Tabs.Combat:AddParagraph({Title = "Ближний бой", Content = "Модификации оружия маньяка"})

-- 4. Раскачка ножа (Бешеный взмах + Расширенный радиус поражения)
local KnifeAuraToggle = Tabs.Combat:AddToggle("KnifeAuraActive", {Title = "Раскачка ножа (Удары на расстоянии)", Default = false})
task.spawn(function()
    while task.wait(0.1) do
        if KnifeAuraToggle.Value and LP.Character and LP.Character:FindFirstChild("Knife") then
            local Knife = LP.Character:FindFirstChild("Knife")
            if Knife:FindFirstChild("Handle") then
                Knife.Handle.Size = Vector3.new(15, 15, 15)
                Knife.Handle.Massless = true
            end
        end
    end
end)

-- ====================================================================
-- ВКЛАДКА: ГЛАВНАЯ (ОРУЖИЕ, ХОДЬБА, ПРЫЖКИ, ESP)
-- ====================================================================
Tabs.Main:AddParagraph({Title = "Взаимодействие с оружием", Content = "Автоматические триггеры сбора пистолета"})

-- Авто-подбор выпавшего пистолета
local AutoPickToggle = Tabs.Main:AddToggle("AutoPickGunActive", {Title = "Auto Pick Gun (Подбор с пола)", Default = false})
task.spawn(function()
    while task.wait(0.5) do
        if AutoPickToggle.Value and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
            local GunDrop = workspace:FindFirstChild("GunDrop") or workspace:FindFirstChild("Gun")
            if GunDrop then
                local currentPos = LP.Character.HumanoidRootPart.CFrame
                LP.Character.HumanoidRootPart.CFrame = GunDrop.CFrame
                task.wait(0.2)
                LP.Character.HumanoidRootPart.CFrame = currentPos
            end
        end
    end
end)

-- Мгновенная кража пистолета у живого Шерифа/Героя через скрытый килл
Tabs.Main:AddButton({
    Title = "Auto Grab Gun (Забрать у живого Шерифа)",
    Description = "Ликвидирует игрока с пистолетом и крадет его оружие",
    Callback = function()
        local TargetSheriff = GetSheriff()
        if TargetSheriff and TargetSheriff.Character and TargetSheriff.Character:FindFirstChild("HumanoidRootPart") then
            local oldPos = LP.Character.HumanoidRootPart.CFrame
            LP.Character.HumanoidRootPart.CFrame = TargetSheriff.Character.HumanoidRootPart.CFrame
            local BV = Instance.new("BodyAngularVelocity", LP.Character.HumanoidRootPart)
            BV.AngularVelocity = Vector3.new(0, 99999, 0)
            BV.MaxTorque = Vector3.new(0, 99999, 0)
            LP.Character.HumanoidRootPart.Velocity = Vector3.new(999, 999, 999)
            task.wait(0.3)
            BV:Destroy()
            LP.Character.HumanoidRootPart.CFrame = oldPos
        else
            Fluent:Notify({Title = "Pulse Hub", Content = "Игрок с пистолетом не найден!", Duration = 3})
        end
    end
})


-- Kylian Hub | Interface demonstrativa para Roblox Studio
-- Coloque este LocalScript em StarterPlayer > StarterPlayerScripts
-- Este projeto cria apenas uma interface: não automatiza nem altera o jogo Blox Fruits.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local oldGui = playerGui:FindFirstChild("KylianHub")
if oldGui then
    oldGui:Destroy()
end

local Theme = {
    Background = Color3.fromRGB(18, 18, 26),
    Sidebar = Color3.fromRGB(25, 25, 36),
    Panel = Color3.fromRGB(32, 32, 46),
    Accent = Color3.fromRGB(105, 75, 220),
    Text = Color3.fromRGB(245, 245, 250),
    Muted = Color3.fromRGB(165, 165, 180),
    Danger = Color3.fromRGB(185, 65, 75),
}

local gui = Instance.new("ScreenGui")
gui.Name = "KylianHub"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Window"
main.Size = UDim2.fromOffset(620, 390)
main.Position = UDim2.new(0.5, -310, 0.5, -195)
main.BackgroundColor3 = Theme.Background
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = main

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Theme.Accent
mainStroke.Thickness = 1.5
mainStroke.Parent = main

local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 42)
titleBar.BackgroundColor3 = Theme.Sidebar
titleBar.BorderSizePixel = 0
titleBar.Parent = main

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = titleBar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -100, 1, 0)
title.Position = UDim2.fromOffset(14, 0)
title.BackgroundTransparency = 1
title.Text = "Kylan Hub"
title.TextColor3 = Theme.Text
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = titleBar

local function makeTopButton(name, text, xOffset, color)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.fromOffset(30, 28)
    button.Position = UDim2.new(1, xOffset, 0, 7)
    button.BackgroundColor3 = color
    button.Text = text
    button.TextColor3 = Theme.Text
    button.Font = Enum.Font.GothamBold
    button.TextSize = 16
    button.BorderSizePixel = 0
    button.Parent = titleBar

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = button
    return button
end

local minimizeButton = makeTopButton("Minimize", "-", -70, Theme.Panel)
local closeButton = makeTopButton("Close", "X", -35, Theme.Danger)

local sidebar = Instance.new("Frame")
sidebar.Name = "Sidebar"
sidebar.Size = UDim2.new(0, 158, 1, -54)
sidebar.Position = UDim2.fromOffset(8, 48)
sidebar.BackgroundColor3 = Theme.Sidebar
sidebar.BorderSizePixel = 0
sidebar.Parent = main

local sideCorner = Instance.new("UICorner")
sideCorner.CornerRadius = UDim.new(0, 9)
sideCorner.Parent = sidebar

local sidePadding = Instance.new("UIPadding")
sidePadding.PaddingTop = UDim.new(0, 8)
sidePadding.PaddingLeft = UDim.new(0, 8)
sidePadding.PaddingRight = UDim.new(0, 8)
sidePadding.Parent = sidebar

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 5)
sideLayout.SortOrder = Enum.SortOrder.LayoutOrder
sideLayout.Parent = sidebar

local content = Instance.new("Frame")
content.Name = "Content"
content.Size = UDim2.new(1, -182, 1, -54)
content.Position = UDim2.fromOffset(170, 48)
content.BackgroundColor3 = Theme.Panel
content.BorderSizePixel = 0
content.Parent = main

local contentCorner = Instance.new("UICorner")
contentCorner.CornerRadius = UDim.new(0, 9)
contentCorner.Parent = content

local pages = {}
local tabButtons = {}
local activeTab = nil

local function addLabel(parent, text, height)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, height or 28)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Theme.Text
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.TextWrapped = true
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = parent
    return label
end

local function addButton(parent, text, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 34)
    button.BackgroundColor3 = Theme.Accent
    button.Text = text
    button.TextColor3 = Theme.Text
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.BorderSizePixel = 0
    button.AutoButtonColor = true
    button.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 7)
    corner.Parent = button

    button.Activated:Connect(callback)
    return button
end

local function createPage(name, order)
    local tabButton = Instance.new("TextButton")
    tabButton.Name = name .. "Tab"
    tabButton.Size = UDim2.new(1, 0, 0, 34)
    tabButton.BackgroundColor3 = Theme.Panel
    tabButton.Text = name
    tabButton.TextColor3 = Theme.Muted
    tabButton.Font = Enum.Font.GothamSemibold
    tabButton.TextSize = 12
    tabButton.BorderSizePixel = 0
    tabButton.LayoutOrder = order
    tabButton.Parent = sidebar

    local tabCorner = Instance.new("UICorner")
    tabCorner.CornerRadius = UDim.new(0, 7)
    tabCorner.Parent = tabButton

    local page = Instance.new("ScrollingFrame")
    page.Name = name .. "Page"
    page.Size = UDim2.new(1, -20, 1, -20)
    page.Position = UDim2.fromOffset(10, 10)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 4
    page.ScrollBarImageColor3 = Theme.Accent
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.Parent = content

    local padding = Instance.new("UIPadding")
    padding.PaddingRight = UDim.new(0, 6)
    padding.PaddingBottom = UDim.new(0, 8)
    padding.Parent = page

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 8)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page

    pages[name] = page
    tabButtons[name] = tabButton

    tabButton.Activated:Connect(function()
        if activeTab and pages[activeTab] then
            pages[activeTab].Visible = false
            tabButtons[activeTab].BackgroundColor3 = Theme.Panel
            tabButtons[activeTab].TextColor3 = Theme.Muted
        end

        activeTab = name
        page.Visible = true
        tabButton.BackgroundColor3 = Theme.Accent
        tabButton.TextColor3 = Theme.Text
    end)

    return page
end

local names = {
    "Main",
    "Farm",
    "Settings",
    "Fruits And Dungeons",
    "Misc",
    "Trials",
    "Player",
    "Credits",
}

local page = {}
for index, name in ipairs(names) do
    page[name] = createPage(name, index)
end

-- MAIN
addLabel(page.Main, "Bem-vindo ao Kylian Hub!", 30)
addLabel(page.Main, "Interface demonstrativa para Roblox Studio.", 24)
addLabel(page.Main, "Use o menu lateral para abrir cada seção.", 24)
addLabel(page.Main, "Esta versão contém controles de interface e informações; não executa automações no Blox Fruits.", 48)

-- FARM
addLabel(page.Farm, "Farm - painel informativo", 28)
addLabel(page.Farm, "Esta seção pode ser usada para exibir metas, anotações e informações de progresso.", 48)
local farmStatus = addLabel(page.Farm, "Status: aguardando seleção.", 28)
addButton(page.Farm, "Atualizar status", function()
    farmStatus.Text = "Status: painel atualizado."
end)

-- SETTINGS
addLabel(page.Settings, "Configurações visuais", 28)
local themeStatus = addLabel(page.Settings, "Tema atual: roxo", 24)

local function setTheme(color, label)
    Theme.Accent = color
    mainStroke.Color = color
    for _, button in pairs(tabButtons) do
        if button.Name == (activeTab or "") .. "Tab" then
            button.BackgroundColor3 = color
        end
    end
    themeStatus.Text = "Tema atual: " .. label
    for _, child in ipairs(gui:GetDescendants()) do
        if child:IsA("TextButton") and child.Parent ~= titleBar then
            if child.Name ~= "Close" and child.Name ~= "Minimize" then
                child.BackgroundColor3 = color
            end
        end
    end
end

addButton(page.Settings, "Tema roxo", function()
    setTheme(Color3.fromRGB(105, 75, 220), "roxo")
end)
addButton(page.Settings, "Tema azul", function()
    setTheme(Color3.fromRGB(45, 115, 225), "azul")
end)
addButton(page.Settings, "Tema verde", function()
    setTheme(Color3.fromRGB(40, 155, 95), "verde")
end)

-- FRUITS AND DUNGEONS
addLabel(page["Fruits And Dungeons"], "Fruits And Dungeons", 28)
addLabel(page["Fruits And Dungeons"], "Área reservada para informações e anotações sobre frutas e dungeons.", 48)
local fruitStatus = addLabel(page["Fruits And Dungeons"], "Aviso: nenhum dado de jogo conectado.", 28)
addButton(page["Fruits And Dungeons"], "Mostrar aviso", function()
    fruitStatus.Text = "Aviso: consulte as informações dentro do próprio jogo."
end)

-- MISC
addLabel(page.Misc, "Utilidades da interface", 28)
local miscStatus = addLabel(page.Misc, "Status: pronto.", 24)
addButton(page.Misc, "Mostrar mensagem", function()
    miscStatus.Text = "Kylan Hub está funcionando."
end)

-- TRIALS
addLabel(page.Trials, "Trials - painel informativo", 28)
addLabel(page.Trials, "Use esta página para registrar requisitos, dicas e seu progresso manual.", 48)
local trialStatus = addLabel(page.Trials, "Progresso: não informado.", 24)
addButton(page.Trials, "Marcar como revisado", function()
    trialStatus.Text = "Progresso: seção revisada."
end)

-- PLAYER
addLabel(page.Player, "Informações do jogador", 28)
addLabel(page.Player, "Nome: " .. player.Name, 24)
addLabel(page.Player, "Nome de exibição: " .. player.DisplayName, 24)
addLabel(page.Player, "UserId: " .. tostring(player.UserId), 24)
addLabel(page.Player, "Tempo de conta: " .. tostring(player.AccountAge) .. " dias", 24)

local healthLabel = addLabel(page.Player, "Vida: aguardando personagem...", 24)
local function updateHealth()
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        healthLabel.Text = "Vida: " .. math.floor(humanoid.Health) .. " / " .. math.floor(humanoid.MaxHealth)
    else
        healthLabel.Text = "Vida: personagem indisponível."
    end
end

player.CharacterAdded:Connect(function(character)
    character:WaitForChild("Humanoid", 10)
    updateHealth()
end)
updateHealth()

-- CREDITS
addLabel(page.Credits, "Créditos", 30)
addLabel(page.Credits, "Kylian Hub", 24)
addLabel(page.Credits, "Interface criada para uso legítimo no Roblox Studio.", 42)
addLabel(page.Credits, "Obrigado por utilizar!", 24)

-- Abrir a primeira aba
tabButtons.Main.BackgroundColor3 = Theme.Accent
tabButtons.Main.TextColor3 = Theme.Text
pages.Main.Visible = true
activeTab = "Main"

-- Minimizar e reabrir
local reopenButton = Instance.new("TextButton")
reopenButton.Name = "Reopen"
reopenButton.Size = UDim2.fromOffset(130, 38)
reopenButton.Position = UDim2.new(0, 18, 0.5, -19)
reopenButton.BackgroundColor3 = Theme.Accent
reopenButton.Text = "Abrir Kylian Hub"
reopenButton.TextColor3 = Theme.Text
reopenButton.Font = Enum.Font.GothamBold
reopenButton.TextSize = 13
reopenButton.Visible = false
reopenButton.BorderSizePixel = 0
reopenButton.Parent = gui

local reopenCorner = Instance.new("UICorner")
reopenCorner.CornerRadius = UDim.new(0, 8)
reopenCorner.Parent = reopenButton

minimizeButton.Activated:Connect(function()
    main.Visible = false
    reopenButton.Visible = true
end)

reopenButton.Activated:Connect(function()
    main.Visible = true
    reopenButton.Visible = false
end)

closeButton.Activated:Connect(function()
    gui:Destroy()
end)

-- Arrastar pela barra de título (mouse e toque)
local dragging = false
local dragInput = nil
local dragStart = nil
local startPosition = nil

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragInput = input
        dragStart = input.Position
        startPosition = main.Position
    end
end)

titleBar.InputEnded:Connect(function(input)
    if input == dragInput
        or input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
        dragInput = nil
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

print("[Kylian Hub] Interface carregada.")

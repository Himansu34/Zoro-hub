-- ZORO HUB v1.0 — Android-friendly Roblox Studio UI prototype
-- Install as a LocalScript in StarterPlayer > StarterPlayerScripts.
-- This is a UI prototype for your own Roblox experience.
-- It does NOT exploit Steal an Egg, steal other players' items, bypass anti-cheat,
-- or implement game-specific egg/server/mutation data.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("ZORO_HUB")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "ZORO_HUB"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 50
gui.Parent = playerGui

local COLORS = {
    bg = Color3.fromRGB(15, 16, 21),
    panel = Color3.fromRGB(25, 27, 35),
    panel2 = Color3.fromRGB(35, 37, 47),
    red = Color3.fromRGB(210, 45, 55),
    redDark = Color3.fromRGB(110, 28, 37),
    text = Color3.fromRGB(245, 245, 248),
    muted = Color3.fromRGB(165, 169, 180),
    green = Color3.fromRGB(70, 175, 115),
}

local function corner(instance, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
    c.Parent = instance
end

local function stroke(instance, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color or COLORS.red
    s.Thickness = thickness or 1
    s.Parent = instance
end

local function makeLabel(parent, text, size, position, textSize, color, font)
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = size
    label.Position = position
    label.Text = text
    label.TextColor3 = color or COLORS.text
    label.TextSize = textSize or 14
    label.Font = font or Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = parent
    return label
end

local main = Instance.new("Frame")
main.Name = "Main"
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.fromScale(0.5, 0.5)
main.Size = UDim2.new(0.88, 0, 0, 390)
main.BackgroundColor3 = COLORS.bg
main.BorderSizePixel = 0
main.Parent = gui
corner(main, 14)
stroke(main, COLORS.red, 2)

local sizeConstraint = Instance.new("UISizeConstraint")
sizeConstraint.MinSize = Vector2.new(280, 52)
sizeConstraint.MaxSize = Vector2.new(430, 500)
sizeConstraint.Parent = main

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 54)
header.BackgroundColor3 = COLORS.panel
header.BorderSizePixel = 0
header.Parent = main
corner(header, 12)

makeLabel(header, "⚔  ZORO HUB", UDim2.new(1, -110, 1, 0),
    UDim2.fromOffset(15, 0), 21, COLORS.red, Enum.Font.GothamBold)

local version = makeLabel(header, "ANDROID", UDim2.fromOffset(70, 18),
    UDim2.new(1, -150, 0, 19), 10, COLORS.muted, Enum.Font.GothamBold)
version.TextXAlignment = Enum.TextXAlignment.Right

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(38, 36)
minimize.Position = UDim2.new(1, -46, 0, 9)
minimize.BackgroundColor3 = COLORS.panel2
minimize.Text = "−"
minimize.TextColor3 = COLORS.text
minimize.TextSize = 24
minimize.Font = Enum.Font.GothamBold
minimize.Parent = header
corner(minimize, 9)

local body = Instance.new("Frame")
body.Position = UDim2.fromOffset(10, 64)
body.Size = UDim2.new(1, -20, 1, -74)
body.BackgroundTransparency = 1
body.Parent = main

local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1, 0, 0, 38)
tabBar.BackgroundTransparency = 1
tabBar.Parent = body

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0, 6)
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Parent = tabBar

local page = Instance.new("Frame")
page.Position = UDim2.fromOffset(0, 46)
page.Size = UDim2.new(1, 0, 1, -46)
page.BackgroundColor3 = COLORS.panel
page.BorderSizePixel = 0
page.Parent = body
corner(page, 10)

local pagePadding = Instance.new("UIPadding")
pagePadding.PaddingTop = UDim.new(0, 12)
pagePadding.PaddingBottom = UDim.new(0, 10)
pagePadding.PaddingLeft = UDim.new(0, 12)
pagePadding.PaddingRight = UDim.new(0, 12)
pagePadding.Parent = page

local pageList = Instance.new("UIListLayout")
pageList.Padding = UDim.new(0, 9)
pageList.SortOrder = Enum.SortOrder.LayoutOrder
pageList.Parent = page

local function clearPage()
    for _, child in ipairs(page:GetChildren()) do
        if child ~= pagePadding and child ~= pageList then
            child:Destroy()
        end
    end
end

local function infoRow(title, detail)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 58)
    row.BackgroundColor3 = COLORS.panel2
    row.BorderSizePixel = 0
    row.Parent = page
    corner(row, 8)

    makeLabel(row, title, UDim2.new(1, -16, 0, 23),
        UDim2.fromOffset(10, 6), 14, COLORS.text, Enum.Font.GothamBold)
    local sub = makeLabel(row, detail, UDim2.new(1, -16, 0, 19),
        UDim2.fromOffset(10, 31), 11, COLORS.muted)
    sub.TextWrapped = true
end

local function actionButton(title, description, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 58)
    button.BackgroundColor3 = COLORS.panel2
    button.BorderSizePixel = 0
    button.Text = ""
    button.AutoButtonColor = true
    button.Parent = page
    corner(button, 8)

    makeLabel(button, title, UDim2.new(1, -18, 0, 23),
        UDim2.fromOffset(10, 5), 14, COLORS.text, Enum.Font.GothamBold)
    local sub = makeLabel(button, description, UDim2.new(1, -18, 0, 19),
        UDim2.fromOffset(10, 31), 11, COLORS.muted)
    sub.TextWrapped = true
    button.Activated:Connect(callback)
    return button
end

local function showHome()
    clearPage()
    infoRow("Welcome back", "ZORO HUB • Touch-friendly interface prototype")
    infoRow("Egg Finder", "Connect this to data from your own Roblox game.")
    infoRow("5B+ Server Filter", "Requires an authorized server listing and egg-value data.")
    infoRow("Ore & Mutation Tracker", "Requires game-owned ore and mutation data.")
end

local function showEggs()
    clearPage()
    infoRow("Egg Finder", "No live egg data connected.")
    actionButton("Refresh egg data", "Prototype button — connect to your own game's data API.",
        function()
            warn("ZORO HUB: connect your own game's authorized egg data here.")
        end)
    actionButton("Auto Collect", "Only for collectibles your own game permits the player to collect.",
        function()
            warn("ZORO HUB: implement collection through your own game's server-validated RemoteEvent.")
        end)
end

local function showServers()
    clearPage()
    infoRow("Server Browser", "No server data connected.")
    actionButton("Find 5B+ servers", "Needs public/authorized server metadata and verified egg values.",
        function()
            warn("ZORO HUB: connect an authorized server browser for your own experience.")
        end)
end

local function showMutations()
    clearPage()
    infoRow("Ore Tracker", "No ore data connected.")
    infoRow("Mutation Tracker", "No mutation data connected.")
    actionButton("Refresh tracker", "Connect to server-provided data in your own game.",
        function()
            warn("ZORO HUB: connect your own game's ore and mutation data.")
        end)
end

local function showSecurity()
    clearPage()
    infoRow("Security", "This prototype does not collect passwords or account credentials.")
    infoRow("Safe integration", "Validate all gameplay actions on the Roblox server.")
    infoRow("Anti-ban", "No script can guarantee immunity from moderation or bans.")
end

local pages = {
    Home = showHome,
    Eggs = showEggs,
    Servers = showServers,
    Mutations = showMutations,
    Security = showSecurity,
}

local activeTab
local function selectTab(name)
    activeTab = name
    for _, child in ipairs(tabBar:GetChildren()) do
        if child:IsA("TextButton") then
            child.BackgroundColor3 = child.Name == name and COLORS.redDark or COLORS.panel2
        end
    end
    pages[name]()
end

for _, name in ipairs({"Home", "Eggs", "Servers", "Mutations", "Security"}) do
    local tab = Instance.new("TextButton")
    tab.Name = name
    tab.Size = UDim2.new(0, name == "Mutations" and 83 or 65, 1, 0)
    tab.BackgroundColor3 = COLORS.panel2
    tab.BorderSizePixel = 0
    tab.Text = name
    tab.TextColor3 = COLORS.text
    tab.TextSize = 10
    tab.Font = Enum.Font.GothamBold
    tab.Parent = tabBar
    corner(tab, 7)
    tab.Activated:Connect(function()
        selectTab(name)
    end)
end

local minimized = false
minimize.Activated:Connect(function()
    minimized = not minimized
    body.Visible = not minimized
    main.Size = minimized and UDim2.new(0.88, 0, 0, 54) or UDim2.new(0.88, 0, 0, 390)
    minimize.Text = minimized and "+" or "−"
end)

-- Drag with mouse or touch by holding the header.
local dragging = false
local dragInput
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
        )
    end
end)

selectTab("Home")
print("ZORO HUB UI prototype loaded.")

-- THIEN BAO PRO VIP | Green Glass UI
-- UI template for Roblox Studio (LocalScript).
-- This file contains interface components only; it does not automate gameplay.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("ThienBaoProVIP")
if old then old:Destroy() end

local C = {
    bg = Color3.fromRGB(9, 17, 13),
    panel = Color3.fromRGB(15, 27, 20),
    panel2 = Color3.fromRGB(20, 36, 26),
    green = Color3.fromRGB(65, 220, 125),
    green2 = Color3.fromRGB(30, 150, 83),
    text = Color3.fromRGB(235, 247, 238),
    muted = Color3.fromRGB(145, 170, 151),
    line = Color3.fromRGB(52, 105, 72),
}

local gui = Instance.new("ScreenGui")
gui.Name = "ThienBaoProVIP"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local function corner(obj, radius)
    local x = Instance.new("UICorner")
    x.CornerRadius = UDim.new(0, radius or 12)
    x.Parent = obj
    return x
end

local function stroke(obj, color, transparency)
    local x = Instance.new("UIStroke")
    x.Color = color or C.line
    x.Thickness = 1
    x.Transparency = transparency or 0.25
    x.Parent = obj
    return x
end

local function label(parent, text, size, color, font)
    local x = Instance.new("TextLabel")
    x.BackgroundTransparency = 1
    x.Text = text
    x.TextColor3 = color or C.text
    x.Font = font or Enum.Font.Gotham
    x.TextSize = size or 13
    x.TextXAlignment = Enum.TextXAlignment.Left
    x.Parent = parent
    return x
end

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(590, 390)
main.Position = UDim2.new(0.5, -295, 0.5, -195)
main.BackgroundColor3 = C.bg
main.Parent = gui
corner(main, 18)
stroke(main, C.green2, 0.12)

local mainGradient = Instance.new("UIGradient")
mainGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(17, 34, 23)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 14, 11))
})
mainGradient.Rotation = 35
mainGradient.Parent = main

local top = Instance.new("Frame")
top.Size = UDim2.new(1, -20, 0, 58)
top.Position = UDim2.fromOffset(10, 10)
top.BackgroundColor3 = C.panel2
top.Parent = main
corner(top, 13)
stroke(top, C.line, 0.45)

local logo = Instance.new("Frame")
logo.Size = UDim2.fromOffset(38, 38)
logo.Position = UDim2.fromOffset(11, 10)
logo.BackgroundColor3 = C.green2
logo.Parent = top
corner(logo, 11)

local logoText = label(logo, "TB", 15, Color3.new(1,1,1), Enum.Font.GothamBold)
logoText.Size = UDim2.fromScale(1,1)
logoText.TextXAlignment = Enum.TextXAlignment.Center

local title = label(top, "THIÊN BẢO PRO VIP", 16, C.text, Enum.Font.GothamBold)
title.Position = UDim2.fromOffset(60, 8)
title.Size = UDim2.new(0, 260, 0, 22)

local subtitle = label(top, "GREEN EDITION  •  CONTROL CENTER", 9, C.muted, Enum.Font.GothamMedium)
subtitle.Position = UDim2.fromOffset(61, 31)
subtitle.Size = UDim2.new(0, 280, 0, 15)

local status = Instance.new("Frame")
status.Size = UDim2.fromOffset(82, 25)
status.Position = UDim2.new(1, -95, 0.5, -12)
status.BackgroundColor3 = Color3.fromRGB(24, 65, 42)
status.Parent = top
corner(status, 20)
local dot = Instance.new("Frame")
dot.Size = UDim2.fromOffset(7,7)
dot.Position = UDim2.fromOffset(9,9)
dot.BackgroundColor3 = C.green
dot.Parent = status
corner(dot, 10)
local statusText = label(status, "READY", 9, C.green, Enum.Font.GothamBold)
statusText.Position = UDim2.fromOffset(22, 0)
statusText.Size = UDim2.new(1, -25, 1, 0)

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 145, 1, -82)
sidebar.Position = UDim2.fromOffset(10, 76)
sidebar.BackgroundColor3 = C.panel
sidebar.Parent = main
corner(sidebar, 13)
stroke(sidebar, C.line, 0.6)

local sideTitle = label(sidebar, "MENU", 9, C.muted, Enum.Font.GothamBold)
sideTitle.Position = UDim2.fromOffset(14, 13)
sideTitle.Size = UDim2.new(1, -25, 0, 16)

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -170, 1, -82)
content.Position = UDim2.fromOffset(160, 76)
content.BackgroundColor3 = C.panel
content.Parent = main
corner(content, 13)
stroke(content, C.line, 0.6)

local pageTitle = label(content, "Dashboard", 17, C.text, Enum.Font.GothamBold)
pageTitle.Position = UDim2.fromOffset(17, 14)
pageTitle.Size = UDim2.new(1, -34, 0, 24)

local pageDesc = label(content, "Welcome back. Your hub interface is ready.", 10, C.muted)
pageDesc.Position = UDim2.fromOffset(18, 41)
pageDesc.Size = UDim2.new(1, -36, 0, 18)

local body = Instance.new("Frame")
body.BackgroundTransparency = 1
body.Position = UDim2.fromOffset(17, 72)
body.Size = UDim2.new(1, -34, 1, -86)
body.Parent = content

local pages = {}
local currentPage = nil

local function makePage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.fromScale(1,1)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = C.green2
    page.CanvasSize = UDim2.new(0,0,0,0)
    page.Visible = false
    page.Parent = body
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 9)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.new(0,0,0,layout.AbsoluteContentSize.Y + 8)
    end)
    pages[name] = page
    return page
end

local function section(parent, heading, detail)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, -4, 0, 65)
    card.BackgroundColor3 = C.panel2
    card.Parent = parent
    corner(card, 10)
    stroke(card, C.line, 0.72)
    local h = label(card, heading, 12, C.text, Enum.Font.GothamBold)
    h.Position = UDim2.fromOffset(12, 9)
    h.Size = UDim2.new(1, -24, 0, 19)
    local d = label(card, detail, 10, C.muted)
    d.Position = UDim2.fromOffset(12, 31)
    d.Size = UDim2.new(1, -24, 0, 20)
    return card
end

local function toggle(parent, name, description, default)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -4, 0, 56)
    row.BackgroundColor3 = C.panel2
    row.Parent = parent
    corner(row, 10)
    stroke(row, C.line, 0.75)

    local h = label(row, name, 11, C.text, Enum.Font.GothamSemibold)
    h.Position = UDim2.fromOffset(12, 7)
    h.Size = UDim2.new(1, -75, 0, 18)
    local d = label(row, description, 9, C.muted)
    d.Position = UDim2.fromOffset(12, 28)
    d.Size = UDim2.new(1, -75, 0, 16)

    local switch = Instance.new("TextButton")
    switch.Size = UDim2.fromOffset(42, 23)
    switch.Position = UDim2.new(1, -55, 0.5, -11)
    switch.Text = ""
    switch.AutoButtonColor = false
    switch.BackgroundColor3 = default and C.green2 or Color3.fromRGB(48,61,52)
    switch.Parent = row
    corner(switch, 20)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(17,17)
    knob.Position = default and UDim2.new(1,-20,0.5,-8) or UDim2.fromOffset(3,3)
    knob.BackgroundColor3 = Color3.fromRGB(240,255,243)
    knob.Parent = switch
    corner(knob, 20)

    local enabled = default or false
    switch.MouseButton1Click:Connect(function()
        enabled = not enabled
        TweenService:Create(switch, TweenInfo.new(0.16), {
            BackgroundColor3 = enabled and C.green2 or Color3.fromRGB(48,61,52)
        }):Play()
        TweenService:Create(knob, TweenInfo.new(0.16), {
            Position = enabled and UDim2.new(1,-20,0.5,-8) or UDim2.fromOffset(3,3)
        }):Play()
    end)
end

local dashboard = makePage("Dashboard")
section(dashboard, "THIÊN BẢO PRO VIP", "A fresh green interface inspired by your original hub.")
section(dashboard, "Interface status", "UI loaded successfully • Green Glass theme")
section(dashboard, "Quick note", "This build is an interface template. Connect your own permitted features in Studio.")

local farm = makePage("Farm")
section(farm, "FARM SETTINGS", "Visual controls only — no gameplay automation is attached.")
toggle(farm, "Enable option A", "Example toggle for a feature you add later.", false)
toggle(farm, "Enable option B", "Example toggle for a feature you add later.", true)
toggle(farm, "Safe mode", "Keeps this template UI-only.", true)

local items = makePage("Items")
section(items, "ITEMS", "Place your own inventory or item information here.")
section(items, "Inventory panel", "No player inventory is read or transmitted by this template.")

local settings = makePage("Settings")
section(settings, "PREFERENCES", "Customize the interface.")
toggle(settings, "Compact layout", "Example setting toggle.", false)
toggle(settings, "Notifications", "Example setting toggle.", true)

local navNames = {"Dashboard", "Farm", "Items", "Settings"}
local function showPage(name)
    if currentPage then pages[currentPage].Visible = false end
    currentPage = name
    pages[name].Visible = true
    pageTitle.Text = name
    pageDesc.Text = ({
        Dashboard = "Overview and hub information.",
        Farm = "Feature controls and preferences.",
        Items = "Inventory-related interface section.",
        Settings = "Adjust your interface preferences."
    })[name]
    for _, child in ipairs(sidebar:GetChildren()) do
        if child:IsA("TextButton") then
            local active = child.Name == name
            child.BackgroundColor3 = active and Color3.fromRGB(27, 78, 48) or C.panel
            child.TextColor3 = active and C.green or C.muted
        end
    end
end

for i, name in ipairs(navNames) do
    local b = Instance.new("TextButton")
    b.Name = name
    b.Size = UDim2.new(1, -16, 0, 35)
    b.Position = UDim2.fromOffset(8, 39 + (i-1)*43)
    b.BackgroundColor3 = C.panel
    b.Text = "   " .. name
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.TextColor3 = C.muted
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 11
    b.AutoButtonColor = false
    b.Parent = sidebar
    corner(b, 9)
    b.MouseButton1Click:Connect(function() showPage(name) end)
end
showPage("Dashboard")

-- Drag window using the top bar.
local dragging, dragStart, startPos = false, nil, nil
top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(25,25)
close.Position = UDim2.new(1,-34,0,26)
close.BackgroundColor3 = Color3.fromRGB(100,45,45)
close.Text = "×"
close.TextColor3 = C.text
close.Font = Enum.Font.GothamBold
close.TextSize = 17
close.Parent = top
corner(close,8)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

print("[THIEN BAO PRO VIP] Green UI loaded.")

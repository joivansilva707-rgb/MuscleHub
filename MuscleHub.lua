
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "MuscleHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(260, 190)
frame.Position = UDim2.new(0.5, -130, 0.5, -95)
frame.BackgroundColor3 = Color3.fromRGB(12, 12, 20)
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 0, 40)
title.Position = UDim2.fromOffset(10, 0)
title.BackgroundTransparency = 1
title.Text = "MUSCLE HUB"
title.TextColor3 = Color3.fromRGB(0, 170, 255)
title.TextSize = 22
title.Parent = frame

local minimized = false

local function makeButton(name, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 40)
    button.Position = UDim2.fromOffset(10, y)
    button.BackgroundColor3 = Color3.fromRGB(15, 90, 180)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 16
    button.Text = name .. ": OFF"
    button.Parent = frame

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    local active = false

    button.MouseButton1Click:Connect(function()
        active = not active
        button.Text = name .. ": " ..
            (active and "ON" or "OFF")
    end)

    return button
end

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(30, 30)
minimize.Position = UDim2.new(1, -35, 0, 5)
minimize.Text = "-"
minimize.Parent = frame

makeButton("Auto Train", 55)
makeButton("Auto Rebirth", 105)

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(65, 45)
open.Position = UDim2.new(0, 15, 0.5, 0)
open.Text = "OPEN"
open.Visible = false
open.Parent = gui

minimize.MouseButton1Click:Connect(function()
    frame.Visible = false
    open.Visible = true
end)

open.MouseButton1Click:Connect(function()
    frame.Visible = true
    open.Visible = false
end)

print("MuscleHub carregado!")

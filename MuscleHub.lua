
-- MUSCLE HUB | GUI
-- Versão demonstrativa

local Players = game:GetService("Players")
local player = Players.LocalPlayer

if not player then return end

local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("MuscleHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "MuscleHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(270, 210)
frame.Position = UDim2.new(0.5, -135, 0.5, -105)
frame.BackgroundColor3 = Color3.fromRGB(12, 12, 22)
frame.BorderSizePixel = 0
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(0, 140, 255)
stroke.Thickness = 2
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -45, 0, 40)
title.Position = UDim2.fromOffset(10, 0)
title.BackgroundTransparency = 1
title.Text = "MUSCLE HUB"
title.TextColor3 = Color3.fromRGB(0, 170, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.Parent = frame

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(30, 30)
minimize.Position = UDim2.new(1, -35, 0, 5)
minimize.Text = "-"
minimize.Parent = frame

local mini = Instance.new("TextButton")
mini.Size = UDim2.fromOffset(65, 45)
mini.Position = UDim2.new(0, 15, 0.5, 0)
mini.Text = "M HUB"
mini.Visible = false
mini.Parent = gui

local function toggleButton(name, y)
    local active = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 42)
    button.Position = UDim2.fromOffset(10, y)
    button.BackgroundColor3 = Color3.fromRGB(20, 65, 120)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 16
    button.Parent = frame

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    local function update()
        button.Text = name .. ": " ..
            (active and "ON" or "OFF")

        button.BackgroundColor3 = active
            and Color3.fromRGB(0, 125, 220)
            or Color3.fromRGB(20, 65, 120)
    end

    button.Activated:Connect(function()
        active = not active
        update()
    end)

    update()
    return button
end

toggleButton("Auto Train", 55)
toggleButton("Auto Rebirth", 105)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 25)
status.Position = UDim2.fromOffset(10, 165)
status.BackgroundTransparency = 1
status.Text = "MUSCLE HUB V1.0"
status.TextColor3 = Color3.fromRGB(120, 170, 210)
status.TextSize = 12
status.Parent = frame

minimize.Activated:Connect(function()
    frame.Visible = false
    mini.Visible = true
end)

mini.Activated:Connect(function()
    frame.Visible = true
    mini.Visible = false
end)

print("MuscleHub carregado!")

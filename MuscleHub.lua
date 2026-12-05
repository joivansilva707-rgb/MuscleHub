
-- MUSCLE HUB
-- Interface demonstrativa

local Players = game:GetService("Players")
local player = Players.LocalPlayer

if not player then return end

local old = player.PlayerGui:FindFirstChild("MuscleHub")
if old then
    old:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "MuscleHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(260, 190)
frame.Position = UDim2.new(0.5, -130, 0.5, -95)
frame.BackgroundColor3 = Color3.fromRGB(10, 10, 18)
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -45, 0, 40)
title.Position = UDim2.fromOffset(10, 0)
title.BackgroundTransparency = 1
title.Text = "MUSCLE HUB"
title.TextColor3 = Color3.fromRGB(0, 170, 255)
title.TextSize = 23
title.Font = Enum.Font.GothamBold
title.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -35, 0, 5)
close.Text = "-"
close.Parent = frame

local mini = Instance.new("TextButton")
mini.Size = UDim2.fromOffset(65, 45)
mini.Position = UDim2.new(0, 15, 0.5, 0)
mini.Text = "OPEN"
mini.Visible = false
mini.Parent = gui

local running = {
    Train = false,
    Rebirth = false
}

local function createToggle(name, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 40)
    button.Position = UDim2.fromOffset(10, y)
    button.BackgroundColor3 = Color3.fromRGB(15, 75, 145)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 17
    button.Font = Enum.Font.Gotham
    button.Parent = frame

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    local active = false

    local function update()
        button.Text = name .. ": " ..
            (active and "ON" or "OFF")

        button.BackgroundColor3 = active
            and Color3.fromRGB(0, 130, 220)
            or Color3.fromRGB(15, 75, 145)
    end

    button.MouseButton1Click:Connect(function()
        active = not active
        running[name] = active
        update()
    end)

    update()
    return button
end

createToggle("Train", 55)
createToggle("Rebirth", 105)

close.MouseButton1Click:Connect(function()
    frame.Visible = false
    mini.Visible = true
end)

mini.MouseButton1Click:Connect(function()
    frame.Visible = true
    mini.Visible = false
end)

gui.Destroying:Connect(function()
    running.Train = false
    running.Rebirth = false
end)

print("MuscleHub carregado!")

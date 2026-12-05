
--==================================
--          EZ HUB V1.0
--==================================

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("EZHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "EZHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(290, 235)
frame.Position = UDim2.new(0.5, -145, 0.5, -117)
frame.BackgroundColor3 = Color3.fromRGB(12, 12, 20)
frame.BorderSizePixel = 0
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 12)

local outline = Instance.new("UIStroke")
outline.Color = Color3.fromRGB(0, 145, 255)
outline.Thickness = 2
outline.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -45, 0, 45)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "EZ HUB"
title.TextColor3 = Color3.fromRGB(0, 170, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 25
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = frame

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(32, 32)
minimize.Position = UDim2.new(1, -40, 0, 7)
minimize.Text = "-"
minimize.TextSize = 22
minimize.BackgroundColor3 = Color3.fromRGB(25, 75, 125)
minimize.TextColor3 = Color3.new(1,1,1)
minimize.Parent = frame

Instance.new("UICorner", minimize).CornerRadius =
    UDim.new(0, 8)

local mini = Instance.new("TextButton")
mini.Size = UDim2.fromOffset(65, 45)
mini.Position = UDim2.new(0, 15, 0.5, 0)
mini.Text = "EZ HUB"
mini.TextColor3 = Color3.new(1,1,1)
mini.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
mini.Visible = false
mini.Parent = gui

Instance.new("UICorner", mini).CornerRadius =
    UDim.new(0, 10)

local function createToggle(name, y)
    local active = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -24, 0, 42)
    button.Position = UDim2.fromOffset(12, y)
    button.BackgroundColor3 = Color3.fromRGB(25, 55, 90)
    button.TextColor3 = Color3.new(1,1,1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 15
    button.Parent = frame

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    local function update()
        button.Text = name .. " : " ..
            (active and "ON" or "OFF")

        button.BackgroundColor3 = active
            and Color3.fromRGB(0, 115, 210)
            or Color3.fromRGB(25, 55, 90)
    end

    button.Activated:Connect(function()
        active = not active
        update()
    end)

    update()
end

createToggle("Auto Train", 60)
createToggle("Auto Rebirth", 110)

local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, -20, 0, 25)
footer.Position = UDim2.fromOffset(10, 170)
footer.BackgroundTransparency = 1
footer.Text = "EZ HUB | VERSION 1.0"
footer.TextColor3 = Color3.fromRGB(100, 160, 210)
footer.TextSize = 11
footer.Font = Enum.Font.Gotham
footer.Parent = frame

minimize.Activated:Connect(function()
    frame.Visible = false
    mini.Visible = true
end)

mini.Activated:Connect(function()
    frame.Visible = true
    mini.Visible = false
end)

print("EZ HUB carregado!")

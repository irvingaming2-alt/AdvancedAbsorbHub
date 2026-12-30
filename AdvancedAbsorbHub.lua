
-- ADVANCED ABSORB HUB
-- Roblox Studio / Authorized experiences
-- Version 1.0

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Cleanup previous GUI
local old = PlayerGui:FindFirstChild("AdvancedAbsorbHub")
if old then old:Destroy() end

-- Configuration
local Config = {
    Accent = Color3.fromRGB(160, 90, 255),
    Background = Color3.fromRGB(25, 22, 35),
    Panel = Color3.fromRGB(38, 33, 52),
    Text = Color3.fromRGB(245, 240, 255)
}

local enabled = {
    AreaLock = false,
    Tracking = true
}

local homePosition = nil
local lockedPosition = nil
local collectionCount = 0

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "AdvancedAbsorbHub"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(290, 390)
Main.Position = UDim2.new(0.5, -145, 0.5, -195)
Main.BackgroundColor3 = Config.Background
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = Gui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Config.Accent
Stroke.Thickness = 1.5
Stroke.Parent = Main

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -50, 0, 45)
Title.Position = UDim2.fromOffset(12, 0)
Title.BackgroundTransparency = 1
Title.Text = "ADVANCED ABSORB HUB"
Title.TextColor3 = Config.Text
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Main

-- Minimize
local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(35, 30)
Minimize.Position = UDim2.new(1, -43, 0, 7)
Minimize.Text = "-"
Minimize.TextSize = 22
Minimize.TextColor3 = Config.Text
Minimize.BackgroundColor3 = Config.Panel
Minimize.Parent = Main

Instance.new("UICorner", Minimize).CornerRadius =
    UDim.new(0, 7)

local function createLabel(name, text, y)
    local label = Instance.new("TextLabel")
    label.Name = name
    label.Size = UDim2.new(1, -24, 0, 32)
    label.Position = UDim2.fromOffset(12, y)
    label.BackgroundColor3 = Config.Panel
    label.TextColor3 = Config.Text
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.Text = text
    label.Parent = Main

    Instance.new("UICorner", label).CornerRadius =
        UDim.new(0, 6)

    return label
end

local function createButton(name, text, y, callback)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.new(1, -24, 0, 36)
    button.Position = UDim2.fromOffset(12, y)
    button.BackgroundColor3 = Config.Panel
    button.TextColor3 = Config.Text
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.Text = text
    button.Parent = Main

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    button.MouseButton1Click:Connect(callback)

    return button
end

-- Status displays
local SpeedLabel = createLabel(
    "Speed",
    "Speed: Loading...",
    55
)

local PowerLabel = createLabel(
    "Power",
    "Power: Not available",
    94
)

local BiomeLabel = createLabel(
    "Biome",
    "Biome: Unknown",
    133
)

local CollectionLabel = createLabel(
    "Collection",
    "Collected: 0",
    172
)

local HomeLabel = createLabel(
    "Home",
    "Home: Not recorded",
    211
)

local AreaLabel = createLabel(
    "Area",
    "Area Lock: OFF",
    250
)

-- Area Lock
local AreaButton = createButton(
    "AreaButton",
    "Set Area Lock",
    292,
    function()
        local character = Player.Character
        local root = character and
            character:FindFirstChild("HumanoidRootPart")

        if not root then return end

        if not enabled.AreaLock then
            lockedPosition = root.Position
            enabled.AreaLock = true
            AreaLabel.Text = "Area Lock: ON"
        else
            enabled.AreaLock = false
            lockedPosition = nil
            AreaLabel.Text = "Area Lock: OFF"
        end
    end
)

-- Home tracking
local HomeButton = createButton(
    "HomeButton",
    "Record Home Position",
    334,
    function()
        local character = Player.Character
        local root = character and
            character:FindFirstChild("HumanoidRootPart")

        if root then
            homePosition = root.Position
            HomeLabel.Text = "Home: Recorded"
        end
    end
)

-- Minimize functionality
local minimized = false

Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized

    for _, item in ipairs(Main:GetChildren()) do
        if item:IsA("TextLabel") or
           item:IsA("TextButton") then

            if item ~= Title and item ~= Minimize then
                item.Visible = not minimized
            end
        end
    end

    Main.Size = minimized
        and UDim2.fromOffset(290, 45)
        or UDim2.fromOffset(290, 390)

    Minimize.Text = minimized and "+" or "-"
end)

-- Live monitoring
local updateTimer = 0

RunService.Heartbeat:Connect(function(dt)
    updateTimer += dt

    if updateTimer < 0.5 then return end
    updateTimer = 0

    local character = Player.Character
    local humanoid = character and
        character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        SpeedLabel.Text =
            "Speed: " .. math.floor(humanoid.WalkSpeed)
    end

    -- Read public leaderstats if available
    local leaderstats = Player:FindFirstChild("leaderstats")

    if leaderstats then
        local power = leaderstats:FindFirstChild("Power")

        if power then
            PowerLabel.Text = "Power: " .. tostring(power.Value)
        end

        local biome = leaderstats:FindFirstChild("Biome")

        if biome then
            BiomeLabel.Text = "Biome: " .. tostring(biome.Value)
        end
    end
end)

-- Character respawn handling
Player.CharacterAdded:Connect(function()
    task.wait(1)

    if homePosition then
        HomeLabel.Text = "Home: Recorded"
    end
end)

print("Advanced Absorb Hub loaded successfully!")

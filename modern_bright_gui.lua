local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local player = Players.LocalPlayer

-- Remote references
local REEquipToolFromHotbar = ReplicatedStorage.Packages._Index["sleitnick_net@0.2.0"].net["RE/EquipToolFromHotbar"]
local RFChargeFishingRod = ReplicatedStorage.Packages._Index["sleitnick_net@0.2.0"].net["RF/ChargeFishingRod"]
local Skibidi1 = ReplicatedStorage.Packages._Index["sleitnick_net@0.2.0"].net["RF/RequestFishingMinigameStarted"]
local REFishingCompleted = ReplicatedStorage.Packages._Index["sleitnick_net@0.2.0"].net["RE/FishingCompleted"]
local RFSellAllItems = ReplicatedStorage.Packages._Index["sleitnick_net@0.2.0"].net["RF/SellAllItems"]

-- Main settings
local normalSize = UDim2.new(0, 300, 0, 270)
local normalPos  = UDim2.new(0.5, 0, 0.5, -28)
local minSize    = UDim2.new(0, 160, 0, 40)
local minPos     = UDim2.new(0.5, -80, 0, 18)
local isMinimized = false

local screenGui = Instance.new("ScreenGui", player.PlayerGui)
screenGui.Name = "AutoFishUI"

local mainFrame = Instance.new("Frame", screenGui)
mainFrame.Size = normalSize
mainFrame.Position = normalPos
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.BackgroundColor3 = Color3.fromRGB(245, 250, 255)
mainFrame.BackgroundTransparency = 0.05
mainFrame.BorderSizePixel = 0
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 16)
mainFrame.ClipsDescendants = true

-- Gradient background untuk main frame - VIBRANT & BRIGHT
local mainGradient = Instance.new("UIGradient", mainFrame)
mainGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(135, 206, 250)),    -- Sky Blue
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 182, 193)),  -- Light Pink
    ColorSequenceKeypoint.new(1, Color3.fromRGB(221, 160, 221))     -- Plum
}
mainGradient.Rotation = 135

-- Title Bar - BRIGHT
local titleBar = Instance.new("Frame", mainFrame)
titleBar.Size = UDim2.new(1, 0, 0, 42)
titleBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
titleBar.BackgroundTransparency = 0.2
Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 16)
titleBar.ZIndex = 10

local titleGradient = Instance.new("UIGradient", titleBar)
titleGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(138, 43, 226)),   -- Blue Violet
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(75, 0, 130)),   -- Indigo
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 20, 147))    -- Deep Pink
}
titleGradient.Rotation = 90
titleGradient.Transparency = NumberSequence.new{
    NumberSequenceKeypoint.new(0, 0.3),
    NumberSequenceKeypoint.new(1, 0.5)
}

local closeBtn = Instance.new("TextButton", titleBar)
closeBtn.Position = UDim2.new(1, -44, 0.5, -14)
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
closeBtn.BackgroundTransparency = 0.15
closeBtn.Text = "✕"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 16
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.ZIndex = 11
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)

local closeBtnGradient = Instance.new("UIGradient", closeBtn)
closeBtnGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 20, 147)),   -- Deep Pink
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 105, 180))   -- Hot Pink
}
closeBtnGradient.Rotation = 45
closeBtnGradient.Transparency = NumberSequence.new(0.15)

local minBtn = Instance.new("TextButton", titleBar)
minBtn.Position = UDim2.new(1, -76, 0.5, -14)
minBtn.Size = UDim2.new(0, 28, 0, 28)
minBtn.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
minBtn.BackgroundTransparency = 0.15
minBtn.Text = "–"
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 18
minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minBtn.ZIndex = 11
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 8)

local minBtnGradient = Instance.new("UIGradient", minBtn)
minBtnGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 191, 255)),    -- Deep Sky Blue
    ColorSequenceKeypoint.new(1, Color3.fromRGB(135, 206, 250))   -- Sky Blue
}
minBtnGradient.Rotation = 45
minBtnGradient.Transparency = NumberSequence.new(0.15)

local titleLabel = Instance.new("TextLabel", titleBar)
titleLabel.Text = "🎣 SaiFoza Project - Fish It"
titleLabel.Size = UDim2.new(1, -90, 1, 0)
titleLabel.Position = UDim2.new(0, 16, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 17
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.TextStrokeTransparency = 0.5
titleLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)

-- Maximize bar (min mode) - BRIGHT
local maximizeBar = Instance.new("Frame", screenGui)
maximizeBar.Size = minSize
maximizeBar.Position = minPos
maximizeBar.AnchorPoint = Vector2.new(0, 0)
maximizeBar.BackgroundColor3 = Color3.fromRGB(240, 248, 255)
maximizeBar.BackgroundTransparency = 0.1
maximizeBar.Visible = false
maximizeBar.Active = true
Instance.new("UICorner", maximizeBar).CornerRadius = UDim.new(0, 20)

local maxBarGradient = Instance.new("UIGradient", maximizeBar)
maxBarGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(138, 43, 226)),   -- Blue Violet
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(75, 0, 130)),   -- Indigo
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 20, 147))    -- Deep Pink
}
maxBarGradient.Rotation = 90
maxBarGradient.Transparency = NumberSequence.new(0.3)

local maxBtn = Instance.new("TextButton", maximizeBar)
maxBtn.Size = UDim2.new(0, 28, 0, 26)
maxBtn.Position = UDim2.new(1, -34, 0.5, -13)
maxBtn.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
maxBtn.BackgroundTransparency = 0.15
maxBtn.Text = "▢"
maxBtn.Font = Enum.Font.GothamBold
maxBtn.TextSize = 16
maxBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", maxBtn).CornerRadius = UDim.new(0, 8)

local maxBtnGradient = Instance.new("UIGradient", maxBtn)
maxBtnGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 191, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(135, 206, 250))
}
maxBtnGradient.Transparency = NumberSequence.new(0.15)

local miniLabel = Instance.new("TextLabel", maximizeBar)
miniLabel.Text = "🎣 SaiFoza"
miniLabel.AnchorPoint = Vector2.new(0, 0.5)
miniLabel.Position = UDim2.new(0, 12, 0.5, 0)
miniLabel.Size = UDim2.new(1, -48, 1, -10)
miniLabel.TextXAlignment = Enum.TextXAlignment.Left
miniLabel.BackgroundTransparency = 1
miniLabel.Font = Enum.Font.GothamBold
miniLabel.TextSize = 15
miniLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
miniLabel.TextStrokeTransparency = 0.6

-- Dragging for both states
local function dragify(frame, bar)
    local dragging, dragInput, dragStart, startPos
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    bar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end
dragify(mainFrame, titleBar)
dragify(maximizeBar, maximizeBar)

-- Minimize/maximize logic
minBtn.MouseButton1Click:Connect(function()
    if not isMinimized then
        TweenService:Create(mainFrame, TweenInfo.new(.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = minSize, Position = minPos}):Play()
        wait(.3)
        mainFrame.Visible = false
        maximizeBar.Visible = true
        isMinimized = true
    end
end)
maxBtn.MouseButton1Click:Connect(function()
    if isMinimized then
        mainFrame.Visible = true
        TweenService:Create(mainFrame, TweenInfo.new(.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = normalSize, Position = normalPos}):Play()
        maximizeBar.Visible = false
        isMinimized = false
    end
end)
closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- Menu Bar
local menuBar = Instance.new("Frame", mainFrame)
menuBar.Size = UDim2.new(1, -20, 0, 32)
menuBar.Position = UDim2.new(0, 10, 0, 48)
menuBar.BackgroundTransparency = 1

local function menuBtn(name, text, order)
    local t = Instance.new("TextButton", menuBar)
    t.Name = name
    t.Text = text
    t.Size = UDim2.new(0.25, -3, 1, 0)
    t.Position = UDim2.new((order - 1) * 0.25, (order - 1) * 4, 0, 0)
    t.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    t.BackgroundTransparency = 0.2
    t.TextColor3 = Color3.fromRGB(100, 50, 150)
    t.Font = Enum.Font.GothamBold
    t.TextSize = 13
    Instance.new("UICorner", t).CornerRadius = UDim.new(0, 8)
    
    local btnGradient = Instance.new("UIGradient", t)
    btnGradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(147, 112, 219)),  -- Medium Purple
        ColorSequenceKeypoint.new(1, Color3.fromRGB(186, 85, 211))    -- Medium Orchid
    }
    btnGradient.Transparency = NumberSequence.new(0.2)
    btnGradient.Rotation = 90
    
    return t
end

local btnAutoFish1 = menuBtn("AutoFish1", "Shake", 1)
local btnAutoFish2 = menuBtn("AutoFish2", "Fishing", 2)
local btnAutoSell = menuBtn("AutoSell", "Auto Sell", 3)
local btnTeleport = menuBtn("Teleport", "Teleport", 4)

btnAutoFish2.BackgroundTransparency = 0.05
btnAutoFish2.TextColor3 = Color3.fromRGB(255, 255, 255)

local function createDelayInput(parent, label, y, defText)
    local lbl = Instance.new("TextLabel", parent)
    lbl.Text = label
    lbl.Size = UDim2.new(0.55, 0, 0, 26)
    lbl.Position = UDim2.new(0, 8, 0, y)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = Color3.fromRGB(75, 0, 130)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    
    local box = Instance.new("TextBox", parent)
    box.Size = UDim2.new(0.35, 0, 0, 26)
    box.Position = UDim2.new(0.6, 0, 0, y)
    box.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    box.BackgroundTransparency = 0.2
    box.TextColor3 = Color3.fromRGB(138, 43, 226)
    box.Text = defText
    box.Font = Enum.Font.GothamBold
    box.TextSize = 13
    box.ClearTextOnFocus = false
    box.PlaceholderText = "sec"
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)
    
    local boxGradient = Instance.new("UIGradient", box)
    boxGradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(240, 230, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(230, 240, 255))
    }
    boxGradient.Transparency = NumberSequence.new(0.2)
    
    box.Focused:Connect(function()
        TweenService:Create(box, TweenInfo.new(0.2), {BackgroundTransparency = 0.05}):Play()
    end)
    box.FocusLost:Connect(function()
        TweenService:Create(box, TweenInfo.new(0.2), {BackgroundTransparency = 0.2}):Play()
    end)
    return box
end

-- Panel: Auto Fishing 1 - BRIGHT
local panelAutoFish1 = Instance.new("Frame", mainFrame)
panelAutoFish1.Size = UDim2.new(1, -18, 1, -92)
panelAutoFish1.Position = UDim2.new(0, 9, 0, 83)
panelAutoFish1.BackgroundColor3 = Color3.fromRGB(255, 250, 250)
panelAutoFish1.BackgroundTransparency = 0.15
panelAutoFish1.Visible = false
Instance.new("UICorner", panelAutoFish1).CornerRadius = UDim.new(0, 12)

local panel1Gradient = Instance.new("UIGradient", panelAutoFish1)
panel1Gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(250, 240, 230)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 240, 245)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(240, 248, 255))
}
panel1Gradient.Transparency = NumberSequence.new(0.15)
panel1Gradient.Rotation = 135

local delayShake = createDelayInput(panelAutoFish1, "⚡ Delay Shake:", 10, "0.001")

local btnToggleShake = Instance.new("TextButton", panelAutoFish1)
btnToggleShake.Size = UDim2.new(0.92, 0, 0, 36)
btnToggleShake.Position = UDim2.new(0.04, 0, 0, 55)
btnToggleShake.Text = "✨ Auto Shake: OFF"
btnToggleShake.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
btnToggleShake.BackgroundTransparency = 0.15
btnToggleShake.TextColor3 = Color3.fromRGB(255, 255, 255)
btnToggleShake.Font = Enum.Font.GothamBold
btnToggleShake.TextSize = 15
Instance.new("UICorner", btnToggleShake).CornerRadius = UDim.new(0, 10)

local shakeGradient = Instance.new("UIGradient", btnToggleShake)
shakeGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 191, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(30, 144, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(65, 105, 225))
}
shakeGradient.Transparency = NumberSequence.new(0.15)
shakeGradient.Rotation = 45

local isAutoShaking = false

local function safeDelay(box, fallback)
    local n = tonumber(box.Text)
    return (n and n >= 0) and n or fallback
end

local function startAutoShake()
    while isAutoShaking do
        local x, y = 400, 400
        VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 0)
        wait(safeDelay(delayShake, 0.001))
        VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 0)
        wait(safeDelay(delayShake, 0.001))
    end
end

btnToggleShake.MouseButton1Click:Connect(function()
    isAutoShaking = not isAutoShaking
    if isAutoShaking then
        btnToggleShake.Text = "✨ Auto Shake: ON"
        shakeGradient.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 20, 147)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 105, 180)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 182, 193))
        }
        spawn(startAutoShake)
    else
        btnToggleShake.Text = "✨ Auto Shake: OFF"
        shakeGradient.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 191, 255)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(30, 144, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(65, 105, 225))
        }
    end
end)

-- Panel: Auto Fishing 2 - BRIGHT
local panelAutoFish2 = Instance.new("Frame", mainFrame)
panelAutoFish2.Size = UDim2.new(1, -18, 1, -92)
panelAutoFish2.Position = UDim2.new(0, 9, 0, 83)
panelAutoFish2.BackgroundColor3 = Color3.fromRGB(255, 250, 250)
panelAutoFish2.BackgroundTransparency = 0.15
Instance.new("UICorner", panelAutoFish2).CornerRadius = UDim.new(0, 12)

local panel2Gradient = Instance.new("UIGradient", panelAutoFish2)
panel2Gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(250, 240, 230)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 240, 245)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(240, 248, 255))
}
panel2Gradient.Transparency = NumberSequence.new(0.15)
panel2Gradient.Rotation = 135

local delayEquip2 = createDelayInput(panelAutoFish2, "🎣 Delay Equip:", 10, "0.1")
local delayCharge2 = createDelayInput(panelAutoFish2, "⚡ Delay Charge:", 42, "0.3")
local delayStartMini2 = createDelayInput(panelAutoFish2, "🎮 Delay Minigame:", 74, "0.8")
local delayComplete2 = createDelayInput(panelAutoFish2, "✅ Delay Complete:", 106, "0.5")

local btnStart2 = Instance.new("TextButton", panelAutoFish2)
btnStart2.Size = UDim2.new(0.46, 0, 0, 36)
btnStart2.Position = UDim2.new(0.04, 0, 0, 148)
btnStart2.Text = "▶ START"
btnStart2.BackgroundColor3 = Color3.fromRGB(50, 205, 50)
btnStart2.BackgroundTransparency = 0.15
btnStart2.TextColor3 = Color3.fromRGB(255, 255, 255)
btnStart2.Font = Enum.Font.GothamBold
btnStart2.TextSize = 15
Instance.new("UICorner", btnStart2).CornerRadius = UDim.new(0, 10)

local startGradient = Instance.new("UIGradient", btnStart2)
startGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 127)),    -- Spring Green
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(50, 205, 50)),  -- Lime Green
    ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 139, 34))     -- Forest Green
}
startGradient.Transparency = NumberSequence.new(0.15)
startGradient.Rotation = 45

local btnStop2 = Instance.new("TextButton", panelAutoFish2)
btnStop2.Size = UDim2.new(0.46, 0, 0, 36)
btnStop2.Position = UDim2.new(0.5, 0, 0, 148)
btnStop2.Text = "⬛ STOP"
btnStop2.BackgroundColor3 = Color3.fromRGB(255, 69, 0)
btnStop2.BackgroundTransparency = 0.15
btnStop2.TextColor3 = Color3.fromRGB(255, 255, 255)
btnStop2.Font = Enum.Font.GothamBold
btnStop2.TextSize = 15
Instance.new("UICorner", btnStop2).CornerRadius = UDim.new(0, 10)

local stopGradient = Instance.new("UIGradient", btnStop2)
stopGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 99, 71)),    -- Tomato
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 69, 0)),   -- Orange Red
    ColorSequenceKeypoint.new(1, Color3.fromRGB(220, 20, 60))     -- Crimson
}
stopGradient.Transparency = NumberSequence.new(0.15)
stopGradient.Rotation = 45

local isFishing2 = false

local function autoFish2()
    while isFishing2 do
        REEquipToolFromHotbar:FireServer(1)
        wait(safeDelay(delayEquip2, 0.1))
        RFChargeFishingRod:InvokeServer(workspace:GetServerTimeNow())
        wait(safeDelay(delayCharge2, 0.3))
        Skibidi1:InvokeServer(math.random(-1, 1), math.random(), workspace:GetServerTimeNow())
        wait(safeDelay(delayStartMini2, 0.8))
        REFishingCompleted:FireServer()
        wait(safeDelay(delayComplete2, 0.5))
    end
end

btnStart2.MouseButton1Click:Connect(function()
    if not isFishing2 then
        isFishing2 = true
        spawn(autoFish2)
        startGradient.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, Color3.fromRGB(144, 238, 144)),  -- Light Green
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(152, 251, 152)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(50, 205, 50))
        }
        stopGradient.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, Color3.fromRGB(200, 200, 220)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(180, 180, 200))
        }
    end
end)

btnStop2.MouseButton1Click:Connect(function()
    isFishing2 = false
    startGradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 127)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(50, 205, 50)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 139, 34))
    }
    stopGradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 99, 71)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 69, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(220, 20, 60))
    }
end)

-- Panel: AutoSell - BRIGHT
local panelAutoSell = Instance.new("Frame", mainFrame)
panelAutoSell.Size = panelAutoFish2.Size
panelAutoSell.Position = panelAutoFish2.Position
panelAutoSell.BackgroundColor3 = Color3.fromRGB(255, 250, 250)
panelAutoSell.BackgroundTransparency = 0.15
panelAutoSell.Visible = false
Instance.new("UICorner", panelAutoSell).CornerRadius = UDim.new(0, 12)

local panel3Gradient = Instance.new("UIGradient", panelAutoSell)
panel3Gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 250, 205)),  -- Lemon Chiffon
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 228, 181)), -- Moccasin
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 218, 185))   -- Peach Puff
}
panel3Gradient.Transparency = NumberSequence.new(0.15)
panel3Gradient.Rotation = 135

local autoSellLabel = Instance.new("TextLabel", panelAutoSell)
autoSellLabel.Text = "💰 Auto Sell Settings"
autoSellLabel.Position = UDim2.new(0, 0, 0, 15)
autoSellLabel.Size = UDim2.new(1, 0, 0, 24)
autoSellLabel.BackgroundTransparency = 1
autoSellLabel.Font = Enum.Font.GothamBold
autoSellLabel.TextSize = 17
autoSellLabel.TextColor3 = Color3.fromRGB(255, 140, 0)

local delayAutoSell = createDelayInput(panelAutoSell, "⏱️ Delay Auto Sell:", 52, "3")

local btnToggleSell = Instance.new("TextButton", panelAutoSell)
btnToggleSell.Size = UDim2.new(0.92, 0, 0, 36)
btnToggleSell.Position = UDim2.new(0.04, 0, 0, 97)
btnToggleSell.Text = "💰 Auto Sell: OFF"
btnToggleSell.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
btnToggleSell.BackgroundTransparency = 0.15
btnToggleSell.TextColor3 = Color3.fromRGB(255, 255, 255)
btnToggleSell.Font = Enum.Font.GothamBold
btnToggleSell.TextSize = 15
Instance.new("UICorner", btnToggleSell).CornerRadius = UDim.new(0, 10)

local sellGradient = Instance.new("UIGradient", btnToggleSell)
sellGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 215, 0)),    -- Gold
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 185, 15)), -- Darker Gold
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 140, 0))     -- Dark Orange
}
sellGradient.Transparency = NumberSequence.new(0.15)
sellGradient.Rotation = 45

local isAutoSellOn, lastSellTime = false, 0

local function autoSell()
    if tick() - lastSellTime > safeDelay(delayAutoSell, 3) and isAutoSellOn then
        pcall(function()
            RFSellAllItems:InvokeServer()
        end)
        lastSellTime = tick()
    end
end

btnToggleSell.MouseButton1Click:Connect(function()
    isAutoSellOn = not isAutoSellOn
    if isAutoSellOn then
        btnToggleSell.Text = "💰 Auto Sell: ON"
        sellGradient.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 127)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(50, 205, 50)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 139, 34))
        }
    else
        btnToggleSell.Text = "💰 Auto Sell: OFF"
        sellGradient.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 215, 0)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 185, 15)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 140, 0))
        }
    end
end)

-- Panel: Teleport - BRIGHT
local panelTeleport = Instance.new("Frame", mainFrame)
panelTeleport.Size = panelAutoFish2.Size
panelTeleport.Position = panelAutoFish2.Position
panelTeleport.BackgroundColor3 = Color3.fromRGB(255, 250, 250)
panelTeleport.BackgroundTransparency = 0.15
panelTeleport.Visible = false
Instance.new("UICorner", panelTeleport).CornerRadius = UDim.new(0, 12)

local panel4Gradient = Instance.new("UIGradient", panelTeleport)
panel4Gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(230, 230, 250)),  -- Lavender
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(216, 191, 216)), -- Thistle
    ColorSequenceKeypoint.new(1, Color3.fromRGB(221, 160, 221))   -- Plum
}
panel4Gradient.Transparency = NumberSequence.new(0.15)
panel4Gradient.Rotation = 135

local teleportOptions = {
    {"Sisyphus Statue", Vector3.new(-3745.74, -135.07, -1007.42)},
    {"Treasure Room", Vector3.new(-3600.08, -275.96, -1641.17)},
    {"Contoh Pulau", Vector3.new(-3712, -140, -990)},
}

local OptionLabel = Instance.new("TextLabel", panelTeleport)
OptionLabel.Text = "🌍 Tujuan:"
OptionLabel.Size = UDim2.new(0, 70, 0, 26)
OptionLabel.Position = UDim2.new(0, 8, 0, 14)
OptionLabel.BackgroundTransparency = 1
OptionLabel.TextColor3 = Color3.fromRGB(138, 43, 226)
OptionLabel.Font = Enum.Font.GothamBold
OptionLabel.TextSize = 13
OptionLabel.TextXAlignment = Enum.TextXAlignment.Left

local Dropdown = Instance.new("TextButton", panelTeleport)
Dropdown.Size = UDim2.new(0, 125, 0, 28)
Dropdown.Position = UDim2.new(0, 85, 0, 13)
Dropdown.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Dropdown.BackgroundTransparency = 0.2
Dropdown.TextColor3 = Color3.fromRGB(138, 43, 226)
Dropdown.Font = Enum.Font.GothamBold
Dropdown.TextSize = 12
Dropdown.Text = teleportOptions[1][1]
Instance.new("UICorner", Dropdown).CornerRadius = UDim.new(0, 8)

local dropGradient = Instance.new("UIGradient", Dropdown)
dropGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(240, 230, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(230, 240, 255))
}
dropGradient.Transparency = NumberSequence.new(0.2)

local TeleportBtn = Instance.new("TextButton", panelTeleport)
TeleportBtn.Size = UDim2.new(0, 60, 0, 28)
TeleportBtn.Position = UDim2.new(0, 216, 0, 13)
TeleportBtn.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
TeleportBtn.BackgroundTransparency = 0.15
TeleportBtn.Text = "🚀 GO"
TeleportBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TeleportBtn.Font = Enum.Font.GothamBold
TeleportBtn.TextSize = 13
Instance.new("UICorner", TeleportBtn).CornerRadius = UDim.new(0, 8)

local tpGradient = Instance.new("UIGradient", TeleportBtn)
tpGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 191, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(30, 144, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(65, 105, 225))
}
tpGradient.Transparency = NumberSequence.new(0.15)
tpGradient.Rotation = 45

local OptionsFrame = Instance.new("Frame", panelTeleport)
OptionsFrame.Size = UDim2.new(0, 125, 0, #teleportOptions * 28)
OptionsFrame.Position = UDim2.new(0, 85, 0, 43)
OptionsFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
OptionsFrame.BackgroundTransparency = 0.1
OptionsFrame.Visible = false
Instance.new("UICorner", OptionsFrame).CornerRadius = UDim.new(0, 8)

local optionsGradient = Instance.new("UIGradient", OptionsFrame)
optionsGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(245, 240, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(240, 245, 255))
}
optionsGradient.Transparency = NumberSequence.new(0.1)

for i, opt in ipairs(teleportOptions) do
    local btn = Instance.new("TextButton", OptionsFrame)
    btn.Size = UDim2.new(1, -4, 0, 26)
    btn.Position = UDim2.new(0, 2, 0, (i - 1) * 28 + 1)
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.BackgroundTransparency = 0.2
    btn.TextColor3 = Color3.fromRGB(138, 43, 226)
    btn.Font = Enum.Font.GothamBold
    btn.Text = opt[1]
    btn.TextSize = 12
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    
    local optGrad = Instance.new("UIGradient", btn)
    optGrad.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(240, 235, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(235, 240, 255))
    }
    optGrad.Transparency = NumberSequence.new(0.2)
    
    btn.MouseButton1Click:Connect(function()
        Dropdown.Text = opt[1]
        OptionsFrame.Visible = false
    end)
end

Dropdown.MouseButton1Click:Connect(function()
    OptionsFrame.Visible = not OptionsFrame.Visible
end)

TeleportBtn.MouseButton1Click:Connect(function()
    local selectedPos
    for _, opt in ipairs(teleportOptions) do
        if opt[1] == Dropdown.Text then
            selectedPos = opt[2]
            break
        end
    end
    if selectedPos then
        local char = player.Character or player.CharacterAdded:Wait()
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.CFrame = CFrame.new(selectedPos + Vector3.new(0, 5, 0))
        end
    end
end)

-- Panel swap logic
local function setActive(name)
    -- Reset semua button
    btnAutoFish1.BackgroundTransparency = 0.2
    btnAutoFish1.TextColor3 = Color3.fromRGB(100, 50, 150)
    btnAutoFish2.BackgroundTransparency = 0.2
    btnAutoFish2.TextColor3 = Color3.fromRGB(100, 50, 150)
    btnAutoSell.BackgroundTransparency = 0.2
    btnAutoSell.TextColor3 = Color3.fromRGB(100, 50, 150)
    btnTeleport.BackgroundTransparency = 0.2
    btnTeleport.TextColor3 = Color3.fromRGB(100, 50, 150)
    
    panelAutoFish1.Visible = false
    panelAutoFish2.Visible = false
    panelAutoSell.Visible = false
    panelTeleport.Visible = false
    
    if name == "AutoFish1" then
        btnAutoFish1.BackgroundTransparency = 0.05
        btnAutoFish1.TextColor3 = Color3.fromRGB(255, 255, 255)
        panelAutoFish1.Visible = true
    elseif name == "AutoFish2" then
        btnAutoFish2.BackgroundTransparency = 0.05
        btnAutoFish2.TextColor3 = Color3.fromRGB(255, 255, 255)
        panelAutoFish2.Visible = true
    elseif name == "AutoSell" then
        btnAutoSell.BackgroundTransparency = 0.05
        btnAutoSell.TextColor3 = Color3.fromRGB(255, 255, 255)
        panelAutoSell.Visible = true
    elseif name == "Teleport" then
        btnTeleport.BackgroundTransparency = 0.05
        btnTeleport.TextColor3 = Color3.fromRGB(255, 255, 255)
        panelTeleport.Visible = true
    end
end

btnAutoFish1.MouseButton1Click:Connect(function()
    setActive("AutoFish1")
end)
btnAutoFish2.MouseButton1Click:Connect(function()
    setActive("AutoFish2")
end)
btnAutoSell.MouseButton1Click:Connect(function()
    setActive("AutoSell")
end)
btnTeleport.MouseButton1Click:Connect(function()
    setActive("Teleport")
end)

setActive("AutoFish2")

-- AutoSell loop
spawn(function()
    while true do
        autoSell()
        wait(1)
    end
end)

print("✨ Modern BRIGHT GUI dengan gradient cerah dan tampilan keren telah dimuat! 🌈")

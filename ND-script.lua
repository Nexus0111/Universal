--[[
    ND Script v1.0
    Fly | Noclip | ESP | Aimbot | Speed | MM2 ESP
    PC: RightShift to toggle GUI
    Mobile: Circle button to toggle GUI
]]

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

-- Device detection
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and not UserInputService.MouseEnabled

-- Create GUI
local gui = Instance.new("ScreenGui")
gui.Name = "NDScript"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = game.CoreGui

-- ==================== CIRCLE BUTTON (MOBILE ONLY) ====================
local circleBtn = nil

if isMobile then
    circleBtn = Instance.new("TextButton")
    circleBtn.Size = UDim2.new(0, 56, 0, 56)
    circleBtn.Position = UDim2.new(0.8, -28, 0.7, -28)
    circleBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    circleBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
    circleBtn.BorderSizePixel = 2
    circleBtn.Text = "ND"
    circleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    circleBtn.TextSize = 18
    circleBtn.Font = Enum.Font.SourceSansBold
    circleBtn.ZIndex = 1000
    circleBtn.Parent = gui

    local circleCorner = Instance.new("UICorner")
    circleCorner.CornerRadius = UDim.new(1, 0)
    circleCorner.Parent = circleBtn

    local circleDragging = false
    local circleDragStart = nil
    local circleStartPos = nil

    circleBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            circleDragging = true
            circleDragStart = input.Position
            circleStartPos = circleBtn.Position
        end
    end)

    circleBtn.InputEnded:Connect(function(input)
        if circleDragging then
            local dist = (input.Position - circleDragStart).Magnitude
            if dist < 10 then
                main.Visible = not main.Visible
            end
        end
        circleDragging = false
    end)

    UserInputService.TouchMoved:Connect(function(input, gameProcessed)
        if circleDragging then
            local delta = input.Position - circleDragStart
            circleBtn.Position = UDim2.new(
                circleStartPos.X.Scale, circleStartPos.X.Offset + delta.X,
                circleStartPos.Y.Scale, circleStartPos.Y.Offset + delta.Y
            )
        end
    end)
end

-- ==================== MAIN GUI ====================
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, isMobile and 360 or 320, 0, isMobile and 520 or 420)
main.Position = UDim2.new(0.5, -(isMobile and 180 or 160), 0.5, -(isMobile and 260 or 210))
main.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
main.BorderColor3 = Color3.fromRGB(255, 255, 255)
main.BorderSizePixel = 1
main.Active = true
main.Draggable = true
main.Visible = true
main.ZIndex = 100
main.Parent = gui

-- Top bar
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, isMobile and 44 or 32)
topBar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
topBar.BorderSizePixel = 0
topBar.Parent = main

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(0, 180, 1, 0)
titleLabel.Position = UDim2.new(0, 14, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "ND SCRIPT v1.0"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = isMobile and 16 or 14
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = topBar

local deviceLabel = Instance.new("TextLabel")
deviceLabel.Size = UDim2.new(0, 70, 1, 0)
deviceLabel.Position = UDim2.new(0, 185, 0, 0)
deviceLabel.BackgroundTransparency = 1
deviceLabel.Text = isMobile and "MOBILE" or "PC"
deviceLabel.TextColor3 = isMobile and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(100, 150, 255)
deviceLabel.TextSize = 10
deviceLabel.Font = Enum.Font.SourceSansBold
deviceLabel.TextXAlignment = Enum.TextXAlignment.Left
deviceLabel.Parent = topBar

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, isMobile and 36 or 28, 0, isMobile and 36 or 28)
closeBtn.Position = UDim2.new(1, -(isMobile and 40 or 32), 0, isMobile and 4 or 2)
closeBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
closeBtn.BorderSizePixel = 0
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = isMobile and 18 or 14
closeBtn.Font = Enum.Font.SourceSansBold
closeBtn.Parent = topBar
closeBtn.MouseButton1Click:Connect(function()
    shutdown()
    gui:Destroy()
end)

-- Tab buttons
local tabFrame = Instance.new("Frame")
tabFrame.Size = UDim2.new(1, 0, 0, isMobile and 36 or 28)
tabFrame.Position = UDim2.new(0, 0, 0, isMobile and 45 or 33)
tabFrame.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
tabFrame.BorderSizePixel = 0
tabFrame.Parent = main

local flyPage = Instance.new("Frame")
flyPage.Size = UDim2.new(1, 0, 1, -(isMobile and 83 or 63))
flyPage.Position = UDim2.new(0, 0, 0, isMobile and 82 or 62)
flyPage.BackgroundTransparency = 1
flyPage.Visible = true
flyPage.Parent = main

local combatPage = Instance.new("Frame")
combatPage.Size = UDim2.new(1, 0, 1, -(isMobile and 83 or 63))
combatPage.Position = UDim2.new(0, 0, 0, isMobile and 82 or 62)
combatPage.BackgroundTransparency = 1
combatPage.Visible = false
combatPage.Parent = main

local visualPage = Instance.new("Frame")
visualPage.Size = UDim2.new(1, 0, 1, -(isMobile and 83 or 63))
visualPage.Position = UDim2.new(0, 0, 0, isMobile and 82 or 62)
visualPage.BackgroundTransparency = 1
visualPage.Visible = false
visualPage.Parent = main

local mm2Page = Instance.new("Frame")
mm2Page.Size = UDim2.new(1, 0, 1, -(isMobile and 83 or 63))
mm2Page.Position = UDim2.new(0, 0, 0, isMobile and 82 or 62)
mm2Page.BackgroundTransparency = 1
mm2Page.Visible = false
mm2Page.Parent = main

local allPages = {flyPage, combatPage, visualPage, mm2Page}
local allTabBtns = {}

local function switchTab(page, btn)
    for _, p in pairs(allPages) do p.Visible = false end
    for _, b in pairs(allTabBtns) do
        b.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
        b.TextColor3 = Color3.fromRGB(180, 180, 180)
    end
    page.Visible = true
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextColor3 = Color3.fromRGB(0, 0, 0)
end

local function createTab(name, x, page)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.25, -1, 1, 0)
    btn.Position = UDim2.new(x, 0, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    btn.BorderSizePixel = 0
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(180, 180, 180)
    btn.TextSize = isMobile and 13 or 11
    btn.Font = Enum.Font.SourceSansBold
    btn.Parent = tabFrame
    btn.MouseButton1Click:Connect(function()
        switchTab(page, btn)
    end)
    table.insert(allTabBtns, btn)
    return btn
end

createTab("FLY", 0, flyPage)
createTab("AIM", 0.25, combatPage)
createTab("ESP", 0.5, visualPage)
createTab("MM2", 0.75, mm2Page)

if allTabBtns[1] then
    allTabBtns[1].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    allTabBtns[1].TextColor3 = Color3.fromRGB(0, 0, 0)
end

local function makeScroller(parent)
    local sc = Instance.new("ScrollingFrame")
    sc.Size = UDim2.new(1, 0, 1, 0)
    sc.BackgroundTransparency = 1
    sc.ScrollBarThickness = isMobile and 8 or 4
    sc.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
    sc.CanvasSize = UDim2.new(0, 0, 0, 900)
    sc.ScrollingDirection = Enum.ScrollingDirection.Y
    sc.Parent = parent
    return sc
end

local flyScroller = makeScroller(flyPage)
local aimScroller = makeScroller(combatPage)
local espScroller = makeScroller(visualPage)
local mm2Scroller = makeScroller(mm2Page)

-- Sizes
local btnH = isMobile and 38 or 30
local lblH = isMobile and 22 or 18
local sliderH = isMobile and 50 or 38
local txtSize = isMobile and 14 or 11
local smallTxt = isMobile and 12 or 10
local gap = isMobile and 8 or 5

local function notify(msg)
    spawn(function()
        for _, v in pairs(main:GetChildren()) do
            if v.Name == "Notif" then v:Destroy() end
        end
        local n = Instance.new("TextLabel")
        n.Name = "Notif"
        n.Size = UDim2.new(0, 220, 0, isMobile and 28 or 22)
        n.Position = UDim2.new(1, -230, 0, isMobile and 48 or 35)
        n.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        n.BorderColor3 = Color3.fromRGB(255, 255, 255)
        n.BorderSizePixel = 1
        n.Text = msg
        n.TextColor3 = Color3.fromRGB(255, 255, 255)
        n.TextSize = isMobile and 12 or 10
        n.Font = Enum.Font.SourceSansBold
        n.Parent = main
        n.ZIndex = 10
        wait(2.5)
        n:Destroy()
    end)
end

local function inTable(tbl, val)
    for _, v in pairs(tbl) do
        if v == val then return true end
    end
    return false
end

local function addLabel(sc, text, y)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -28, 0, lblH)
    lbl.Position = UDim2.new(0, 14, 0, y)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
    lbl.TextSize = smallTxt
    lbl.Font = Enum.Font.SourceSansBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = sc
end

local function addDivider(sc, y)
    local div = Instance.new("Frame")
    div.Size = UDim2.new(1, -28, 0, 1)
    div.Position = UDim2.new(0, 14, 0, y + lblH)
    div.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    div.BorderSizePixel = 0
    div.Parent = sc
end

local function addToggle(sc, text, y, callback)
    local state = false
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -28, 0, btnH)
    btn.Position = UDim2.new(0, 14, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    btn.BorderColor3 = Color3.fromRGB(100, 100, 100)
    btn.BorderSizePixel = 1
    btn.Text = "  " .. text .. ": OFF"
    btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    btn.TextSize = txtSize
    btn.Font = Enum.Font.SourceSansBold
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = sc

    btn.MouseButton1Click:Connect(function()
        state = not state
        if state then
            btn.Text = "  " .. text .. ": ON"
            btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            btn.TextColor3 = Color3.fromRGB(0, 0, 0)
            btn.BorderColor3 = Color3.fromRGB(255, 255, 255)
        else
            btn.Text = "  " .. text .. ": OFF"
            btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            btn.TextColor3 = Color3.fromRGB(220, 220, 220)
            btn.BorderColor3 = Color3.fromRGB(100, 100, 100)
        end
        callback(state)
    end)
end

local sliderDragging = false

local function addSlider(sc, text, min, max, default, y, callback)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -28, 0, lblH)
    lbl.Position = UDim2.new(0, 14, 0, y)
    lbl.BackgroundTransparency = 1
    lbl.Text = text .. ": " .. default
    lbl.TextColor3 = Color3.fromRGB(180, 180, 180)
    lbl.TextSize = smallTxt
    lbl.Font = Enum.Font.SourceSans
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = sc

    local barBg = Instance.new("Frame")
    barBg.Size = UDim2.new(1, -28, 0, isMobile and 32 or 24)
    barBg.Position = UDim2.new(0, 14, 0, y + lblH + 2)
    barBg.BackgroundTransparency = 1
    barBg.Parent = sc

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, 0, 0, isMobile and 10 or 5)
    bar.Position = UDim2.new(0, 0, 0, isMobile and 11 or 9)
    bar.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    bar.BorderSizePixel = 0
    bar.Parent = barBg

    local fill = Instance.new("Frame")
    local ratio = (default - min) / (max - min)
    fill.Size = UDim2.new(ratio, 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    fill.BorderSizePixel = 0
    fill.Parent = bar

    local dragging = false

    local function updateFromPos(inputX)
        local relX = math.clamp(inputX - bar.AbsolutePosition.X, 0, bar.AbsoluteSize.X)
        local pos = relX / bar.AbsoluteSize.X
        local val = math.floor(min + (max - min) * pos + 0.5)
        fill.Size = UDim2.new(pos, 0, 1, 0)
        lbl.Text = text .. ": " .. val
        callback(val)
    end

    bar.InputBegan:Connect(function(input)
        if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) and not sliderDragging then
            dragging = true
            sliderDragging = true
            updateFromPos(input.Position.X)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
            sliderDragging = false
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateFromPos(input.Position.X)
        end
    end)
end

-- ==================== FLY ====================
local flyEnabled = false
local flySpeed = 50
local flyBodyGyro = nil
local flyBodyVelocity = nil
local flyConnection = nil
local flyAnimTrack = nil
local currentFlyAnim = "Superhero"

local flyAnimIds = {
    Superhero = "rbxassetid://507766388",
    Floating = "rbxassetid://507766666",
    Swim = "rbxassetid://507765000",
    Sit = "rbxassetid://507768375",
    Hover = "rbxassetid://507766666",
}

local flyAnimNames = {"Superhero", "Floating", "Swim", "Sit", "Hover"}

local function flyCleanup()
    if flyBodyGyro then flyBodyGyro:Destroy(); flyBodyGyro = nil end
    if flyBodyVelocity then flyBodyVelocity:Destroy(); flyBodyVelocity = nil end
    if flyConnection then flyConnection:Disconnect(); flyConnection = nil end
    if flyAnimTrack then
        pcall(function() flyAnimTrack:Stop() end)
        flyAnimTrack:Destroy()
        flyAnimTrack = nil
    end
end

local function playFlyAnimation(char, animName)
    if flyAnimTrack then
        pcall(function() flyAnimTrack:Stop() end)
        flyAnimTrack:Destroy()
        flyAnimTrack = nil
    end
    local hum = char:FindFirstChild("Humanoid")
    if not hum then return end
    local animId = flyAnimIds[animName]
    if not animId then return end
    local anim = Instance.new("Animation")
    anim.AnimationId = animId
    anim.Parent = hum
    local animator = hum:FindFirstChild("Animator") or Instance.new("Animator")
    animator.Parent = hum
    flyAnimTrack = animator:LoadAnimation(anim)
    if flyAnimTrack then
        flyAnimTrack.Priority = Enum.AnimationPriority.Action4
        flyAnimTrack.Looped = true
        flyAnimTrack:Play()
    end
end

local function flyAttach(root, char)
    flyCleanup()
    if not root then return end
    flyBodyGyro = Instance.new("BodyGyro")
    flyBodyGyro.MaxTorque = Vector3.new(400000, 400000, 400000)
    flyBodyGyro.P = 15000
    flyBodyGyro.D = 500
    flyBodyGyro.CFrame = root.CFrame
    flyBodyGyro.Parent = root
    flyBodyVelocity = Instance.new("BodyVelocity")
    flyBodyVelocity.MaxForce = Vector3.new(400000, 400000, 400000)
    flyBodyVelocity.Velocity = Vector3.zero
    flyBodyVelocity.P = 1000
    flyBodyVelocity.Parent = root
    if char then playFlyAnimation(char, currentFlyAnim) end
end

local smoothVelocity = Vector3.zero

local function flyStart()
    local char = LocalPlayer.Character
    if not char then notify("No character!"); return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then notify("No root!"); return end
    smoothVelocity = Vector3.zero
    flyAttach(root, char)
    flyConnection = RunService.Heartbeat:Connect(function()
        if not flyEnabled then return end
        local char = LocalPlayer.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        if flyBodyVelocity and flyBodyVelocity.Parent ~= root then flyAttach(root, char) end
        if flyAnimTrack and not flyAnimTrack.IsPlaying then playFlyAnimation(char, currentFlyAnim) end
        local cam = Workspace.CurrentCamera
        if not cam then return end
        local targetDir = Vector3.zero
        if not isMobile then
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then targetDir += cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then targetDir -= cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then targetDir -= cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then targetDir += cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then targetDir += Vector3.yAxis end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then targetDir -= Vector3.yAxis end
        else
            local hum = char:FindFirstChild("Humanoid")
            if hum and hum.MoveDirection.Magnitude > 0 then
                local moveDir = hum.MoveDirection
                targetDir = cam.CFrame.LookVector * moveDir.Z + cam.CFrame.RightVector * moveDir.X
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.ButtonR2) then targetDir += Vector3.yAxis end
            if UserInputService:IsKeyDown(Enum.KeyCode.ButtonL2) then targetDir -= Vector3.yAxis end
        end
        local targetVelocity = targetDir.Magnitude > 0 and targetDir.Unit * flySpeed or Vector3.zero
        smoothVelocity = smoothVelocity:Lerp(targetVelocity, 0.15)
        if flyBodyVelocity then flyBodyVelocity.Velocity = smoothVelocity end
        if flyBodyGyro then
            local lookTarget = root.Position + cam.CFrame.LookVector
            local currentLook = flyBodyGyro.CFrame.LookVector
            local targetLook = (lookTarget - root.Position).Unit
            local smoothLook = currentLook:Lerp(targetLook, 0.1)
            flyBodyGyro.CFrame = CFrame.new(root.Position, root.Position + smoothLook)
        end
    end)
    notify("Fly ON - " .. currentFlyAnim)
end

local function flyStop()
    flyEnabled = false
    smoothVelocity = Vector3.zero
    flyCleanup()
    notify("Fly OFF")
end

local function changeFlyAnim(animName)
    currentFlyAnim = animName
    if flyEnabled then
        local char = LocalPlayer.Character
        if char then playFlyAnimation(char, animName) end
    end
    notify("Anim: " .. animName)
end

LocalPlayer.CharacterAdded:Connect(function(char)
    if flyEnabled then
        task.wait(0.5)
        local root = char:FindFirstChild("HumanoidRootPart")
        if root then
            smoothVelocity = Vector3.zero
            flyAttach(root, char)
        end
    end
end)

-- ==================== NOCLIP ====================
local noclipEnabled = false
local noclipConnection = nil

local function noclipStart()
    if noclipConnection then noclipConnection:Disconnect() end
    noclipConnection = RunService.Stepped:Connect(function()
        if not noclipEnabled then return end
        pcall(function()
            local char = LocalPlayer.Character
            if char then
                for _, p in pairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            end
        end)
    end)
end

local function noclipStop()
    if noclipConnection then noclipConnection:Disconnect(); noclipConnection = nil end
    pcall(function()
        local char = LocalPlayer.Character
        if char then
            for _, p in pairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = true end
            end
        end
    end)
end

-- ==================== SPEED ====================
local speedEnabled = false
local speedVal = 50
local speedConnection = nil

local function speedStart()
    if speedConnection then speedConnection:Disconnect() end
    speedConnection = RunService.Heartbeat:Connect(function()
        if not speedEnabled then return end
        pcall(function()
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChild("Humanoid")
                if hum then hum.WalkSpeed = speedVal end
            end
        end)
    end)
    pcall(function()
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChild("Humanoid")
            if hum then hum.WalkSpeed = speedVal end
        end
    end)
end

local function speedStop()
    if speedConnection then speedConnection:Disconnect(); speedConnection = nil end
    pcall(function()
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChild("Humanoid")
            if hum then hum.WalkSpeed = 16 end
        end
    end)
end

-- ==================== ESP ====================
local espEnabled = false
local espHighlights = {}

local function espCleanup()
    for _, h in pairs(espHighlights) do
        pcall(function() h:Destroy() end)
    end
    espHighlights = {}
end

local function espAddHighlight(part)
    if not part:IsA("BasePart") then return end
    local h = Instance.new("Highlight")
    h.FillColor = Color3.fromRGB(255, 255, 255)
    h.FillTransparency = 0.85
    h.OutlineColor = Color3.fromRGB(255, 255, 255)
    h.OutlineTransparency = 0
    h.Adornee = part
    h.Parent = part
    table.insert(espHighlights, h)
end

local function espAddPlayer(player)
    local function onChar(char)
        for _, p in pairs(char:GetDescendants()) do
            espAddHighlight(p)
        end
        char.DescendantAdded:Connect(function(p) espAddHighlight(p) end)
    end
    if player.Character then onChar(player.Character) end
    player.CharacterAdded:Connect(onChar)
end

local function espStart()
    espCleanup()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then espAddPlayer(p) end
    end
    Players.PlayerAdded:Connect(function(p)
        if espEnabled then espAddPlayer(p) end
    end)
end

local function espStop()
    espCleanup()
end

-- ==================== AIMBOT ====================
local aimbotEnabled = false
local aimbotFov = 200
local aimbotSmooth = 5
local aimbotWallCheck = true
local aimbotTargetPart = "Head"
local aimbotConnection = nil
local aimbotCircle = nil

local function aimbotCleanup()
    if aimbotConnection then aimbotConnection:Disconnect(); aimbotConnection = nil end
    if aimbotCircle then aimbotCircle:Destroy(); aimbotCircle = nil end
end

local function aimbotUpdateCircle()
    if aimbotCircle then
        aimbotCircle.Size = UDim2.new(0, aimbotFov * 2, 0, aimbotFov * 2)
        aimbotCircle.Position = UDim2.new(0.5, -aimbotFov, 0.5, -aimbotFov)
    end
end

local function isVisible(part)
    if not aimbotWallCheck then return true end
    local cam = Workspace.CurrentCamera
    if not cam then return true end
    local origin = cam.CFrame.Position
    local dir = (part.Position - origin)
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Blacklist
    local char = LocalPlayer.Character
    rayParams.FilterDescendantsInstances = char and {char} or {}
    local result = Workspace:Raycast(origin, dir.Unit * dir.Magnitude, rayParams)
    if result and result.Instance then
        if result.Instance:IsDescendantOf(part.Parent) then return true end
        return false
    end
    return true
end

local function aimbotGetTarget()
    local cam = Workspace.CurrentCamera
    if not cam then return nil end
    local center = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
    local best, bestDist = nil, aimbotFov
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local targetPart = p.Character:FindFirstChild(aimbotTargetPart)
            if not targetPart and aimbotTargetPart == "Legs" then
                targetPart = p.Character:FindFirstChild("LeftLowerLeg") or p.Character:FindFirstChild("RightLowerLeg")
            end
            if not targetPart and aimbotTargetPart == "Torso" then
                targetPart = p.Character:FindFirstChild("UpperTorso") or p.Character:FindFirstChild("Torso") or p.Character:FindFirstChild("HumanoidRootPart")
            end
            local hum = p.Character:FindFirstChild("Humanoid")
            if targetPart and hum and hum.Health > 0 then
                if not isVisible(targetPart) then continue end
                local sp, onScreen = cam:WorldToViewportPoint(targetPart.Position)
                if onScreen then
                    local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                    if d < bestDist then
                        bestDist = d
                        best = targetPart
                    end
                end
            end
        end
    end
    return best
end

local function aimbotStart()
    aimbotCleanup()
    aimbotCircle = Instance.new("Frame")
    aimbotCircle.Size = UDim2.new(0, aimbotFov * 2, 0, aimbotFov * 2)
    aimbotCircle.Position = UDim2.new(0.5, -aimbotFov, 0.5, -aimbotFov)
    aimbotCircle.BackgroundTransparency = 1
    aimbotCircle.ZIndex = 999
    aimbotCircle.Parent = gui
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(255, 255, 255)
    stroke.Thickness = 1
    stroke.Transparency = 0.5
    stroke.Parent = aimbotCircle
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = aimbotCircle
    aimbotConnection = RunService.Heartbeat:Connect(function()
        if not aimbotEnabled then return end
        if not UserInputService:IsMouseButtonPressed(1) then return end
        local targetPart = aimbotGetTarget()
        if targetPart then
            local cam = Workspace.CurrentCamera
            if cam then
                local goal = CFrame.new(cam.CFrame.Position, targetPart.Position)
                cam.CFrame = cam.CFrame:Lerp(goal, aimbotSmooth / 100)
            end
        end
    end)
end

local function aimbotStop()
    aimbotCleanup()
end

-- ==================== MM2 ESP ====================
local mm2espEnabled = false
local mm2espObjects = {}
local mm2espUpdate = nil
local playerRoles = {}

local function detectMM2Role(player)
    local char = player.Character
    if not char then return playerRoles[player] or "Innocent" end
    
    local foundRole = nil
    
    for _, t in pairs(char:GetChildren()) do
        if t:IsA("Tool") then
            local n = t.Name:lower()
            if n:find("knife") or n:find("blade") or n:find("shank") then
                foundRole = "Murderer"
                break
            end
        end
    end
    
    if not foundRole then
        local bp = player:FindFirstChild("Backpack")
        if bp then
            for _, t in pairs(bp:GetChildren()) do
                if t:IsA("Tool") then
                    local n = t.Name:lower()
                    if n:find("knife") or n:find("blade") or n:find("shank") then
                        foundRole = "Murderer"
                        break
                    end
                end
            end
        end
    end
    
    if not foundRole then
        for _, t in pairs(char:GetChildren()) do
            if t:IsA("Tool") then
                local n = t.Name:lower()
                if n:find("sheriff") then
                    foundRole = "Sheriff"
                    break
                end
            end
        end
    end
    
    if not foundRole then
        for _, t in pairs(char:GetChildren()) do
            if t:IsA("Tool") then
                local n = t.Name:lower()
                if n:find("gun") or n:find("pistol") or n:find("revolver") then
                    foundRole = "Hero"
                    break
                end
            end
        end
    end
    
    if foundRole then
        playerRoles[player] = foundRole
        return foundRole
    end
    
    return playerRoles[player] or "Innocent"
end

local function getRoleColor(role)
    if role == "Murderer" then return Color3.fromRGB(255, 0, 0)
    elseif role == "Sheriff" then return Color3.fromRGB(0, 100, 255)
    elseif role == "Hero" then return Color3.fromRGB(255, 255, 0)
    else return Color3.fromRGB(0, 255, 0) end
end

local function mm2espCleanup()
    for _, d in pairs(mm2espObjects) do
        for _, h in pairs(d.Highlights) do
            pcall(function() h:Destroy() end)
        end
    end
    mm2espObjects = {}
    if mm2espUpdate then mm2espUpdate:Disconnect(); mm2espUpdate = nil end
    playerRoles = {}
end

local function mm2espAdd(player)
    local data = {Player = player, Highlights = {}}
    
    local function addH(part, col)
        if not part:IsA("BasePart") then return end
        local h = Instance.new("Highlight")
        h.FillColor = col
        h.FillTransparency = 0.7
        h.OutlineColor = col
        h.OutlineTransparency = 0
        h.Adornee = part
        h.Parent = part
        table.insert(data.Highlights, h)
    end
    
    local function updateAllHighlights()
        local role = detectMM2Role(player)
        local col = getRoleColor(role)
        for _, h in pairs(data.Highlights) do
            if h and h.Parent then
                h.FillColor = col
                h.OutlineColor = col
            end
        end
    end
    
    local function onChar(char)
        local role = detectMM2Role(player)
        local col = getRoleColor(role)
        for _, p in pairs(char:GetDescendants()) do
            addH(p, col)
        end
        char.DescendantAdded:Connect(function(p)
            local currentRole = detectMM2Role(player)
            local currentCol = getRoleColor(currentRole)
            addH(p, currentCol)
            updateAllHighlights()
        end)
    end
    
    if player.Character then onChar(player.Character) end
    player.CharacterAdded:Connect(function(char)
        onChar(char)
    end)
    
    table.insert(mm2espObjects, data)
end

local function mm2espUpdateColors()
    for _, d in pairs(mm2espObjects) do
        local role = detectMM2Role(d.Player)
        local col = getRoleColor(role)
        for _, h in pairs(d.Highlights) do
            if h and h.Parent then
                h.FillColor = col
                h.OutlineColor = col
            end
        end
    end
end

local function mm2espStart()
    mm2espCleanup()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then mm2espAdd(p) end
    end
    Players.PlayerAdded:Connect(function(p)
        if mm2espEnabled then mm2espAdd(p) end
    end)
    mm2espUpdate = RunService.Heartbeat:Connect(function()
        if not mm2espEnabled then return end
        pcall(mm2espUpdateColors)
    end)
end

local function mm2espStop()
    mm2espCleanup()
end

-- ==================== SHUTDOWN ====================
function shutdown()
    flyEnabled = false
    noclipEnabled = false
    espEnabled = false
    aimbotEnabled = false
    speedEnabled = false
    mm2espEnabled = false
    smoothVelocity = Vector3.zero
    flyCleanup()
    noclipStop()
    espCleanup()
    aimbotCleanup()
    mm2espCleanup()
    if speedConnection then speedConnection:Disconnect(); speedConnection = nil end
    pcall(function()
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChild("Humanoid")
            if hum then hum.WalkSpeed = 16 end
            for _, p in pairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = true end
            end
        end
    end)
end

-- ==================== PC BIND ====================
if not isMobile then
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.KeyCode == Enum.KeyCode.RightShift then
            main.Visible = not main.Visible
        end
    end)
end

-- ==================== BUILD UI ====================

-- FLY TAB
local y = 5
addLabel(flyScroller, "SMOOTH FLY", y)
addDivider(flyScroller, y)
y = y + lblH + gap
addToggle(flyScroller, "Fly", y, function(s)
    flyEnabled = s
    if s then flyStart() else flyStop() end
end)
y = y + btnH + gap
addSlider(flyScroller, "Speed", 10, 200, 50, y, function(v) flySpeed = v end)
y = y + sliderH + gap
addLabel(flyScroller, "ANIMATION", y)
addDivider(flyScroller, y)
y = y + lblH + gap

for _, animName in pairs(flyAnimNames) do
    local animBtn = Instance.new("TextButton")
    animBtn.Size = UDim2.new(1, -28, 0, btnH - 4)
    animBtn.Position = UDim2.new(0, 14, 0, y)
    animBtn.BackgroundColor3 = animName == currentFlyAnim and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(35, 35, 35)
    animBtn.BorderColor3 = Color3.fromRGB(100, 100, 100)
    animBtn.BorderSizePixel = 1
    animBtn.Text = animName
    animBtn.TextColor3 = animName == currentFlyAnim and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(220, 220, 220)
    animBtn.TextSize = smallTxt
    animBtn.Font = Enum.Font.SourceSansBold
    animBtn.Parent = flyScroller
    animBtn.MouseButton1Click:Connect(function()
        changeFlyAnim(animName)
        for _, c in pairs(flyScroller:GetChildren()) do
            if c:IsA("TextButton") and inTable(flyAnimNames, c.Text) then
                c.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
                c.TextColor3 = Color3.fromRGB(220, 220, 220)
            end
        end
        animBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        animBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
    end)
    y = y + btnH - 2
end

y = y + gap
addLabel(flyScroller, "NOCLIP", y)
addDivider(flyScroller, y)
y = y + lblH + gap
addToggle(flyScroller, "Noclip", y, function(s)
    noclipEnabled = s
    if s then noclipStart() else noclipStop() end
end)
y = y + btnH + gap
addLabel(flyScroller, "SPEED", y)
addDivider(flyScroller, y)
y = y + lblH + gap
addToggle(flyScroller, "Speed Boost", y, function(s)
    speedEnabled = s
    if s then speedStart() else speedStop() end
end)
y = y + btnH + gap
addSlider(flyScroller, "Walk Speed", 16, 200, 50, y, function(v)
    speedVal = v
    if speedEnabled then
        pcall(function()
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChild("Humanoid")
                if hum then hum.WalkSpeed = v end
            end
        end)
    end
end)
y = y + sliderH + 15
flyScroller.CanvasSize = UDim2.new(0, 0, 0, y)

-- AIM TAB
y = 5
addLabel(aimScroller, "AIMBOT", y)
addDivider(aimScroller, y)
y = y + lblH + gap
addToggle(aimScroller, "Aimbot", y, function(s)
    aimbotEnabled = s
    if s then aimbotStart() else aimbotStop() end
end)
y = y + btnH + gap
addSlider(aimScroller, "FOV", 50, 500, 200, y, function(v)
    aimbotFov = v
    aimbotUpdateCircle()
end)
y = y + sliderH + gap
addSlider(aimScroller, "Smooth", 1, 30, 5, y, function(v) aimbotSmooth = v end)
y = y + sliderH + gap
addToggle(aimScroller, "Wall Check", y, function(s)
    aimbotWallCheck = s
end)
y = y + btnH + gap
addLabel(aimScroller, "TARGET PART", y)
addDivider(aimScroller, y)
y = y + lblH + gap

local targetParts = {"Head", "Torso", "Legs"}
for idx, partName in pairs(targetParts) do
    local partBtn = Instance.new("TextButton")
    partBtn.Size = UDim2.new(0.3, -6, 0, btnH - 4)
    partBtn.Position = UDim2.new(0.03 + (idx - 1) * 0.32, 0, 0, y)
    partBtn.BackgroundColor3 = partName == aimbotTargetPart and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(35, 35, 35)
    partBtn.BorderColor3 = Color3.fromRGB(100, 100, 100)
    partBtn.BorderSizePixel = 1
    partBtn.Text = partName
    partBtn.TextColor3 = partName == aimbotTargetPart and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(220, 220, 220)
    partBtn.TextSize = smallTxt - 1
    partBtn.Font = Enum.Font.SourceSansBold
    partBtn.Parent = aimScroller
    
    partBtn.MouseButton1Click:Connect(function()
        aimbotTargetPart = partName
        for _, c in pairs(aimScroller:GetChildren()) do
            if c:IsA("TextButton") and inTable(targetParts, c.Text) then
                c.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
                c.TextColor3 = Color3.fromRGB(220, 220, 220)
            end
        end
        partBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        partBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
    end)
end
y = y + btnH + gap + 15
aimScroller.CanvasSize = UDim2.new(0, 0, 0, y)

-- ESP TAB
y = 5
addLabel(espScroller, "PLAYER ESP", y)
addDivider(espScroller, y)
y = y + lblH + gap
addToggle(espScroller, "ESP", y, function(s)
    espEnabled = s
    if s then espStart() else espStop() end
end)
y = y + btnH + 15
espScroller.CanvasSize = UDim2.new(0, 0, 0, y)

-- MM2 TAB
y = 5
addLabel(mm2Scroller, "MM2 ESP", y)
addDivider(mm2Scroller, y)
y = y + lblH + gap
addToggle(mm2Scroller, "MM2 ESP", y, function(s)
    mm2espEnabled = s
    if s then mm2espStart() else mm2espStop() end
end)
y = y + btnH + gap
addLabel(mm2Scroller, "ROLE COLORS (Constant):", y)
y = y + lblH + gap

local roleInfo = {
    {"Murderer - RED", Color3.fromRGB(255, 0, 0)},
    {"Sheriff - BLUE", Color3.fromRGB(0, 100, 255)},
    {"Hero - YELLOW", Color3.fromRGB(255, 255, 0)},
    {"Innocent - GREEN", Color3.fromRGB(0, 255, 0)},
}

for _, info in pairs(roleInfo) do
    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, isMobile and 14 or 12, 0, isMobile and 14 or 12)
    dot.Position = UDim2.new(0, 16, 0, y + 3)
    dot.BackgroundColor3 = info[2]
    dot.BorderSizePixel = 0
    dot.Parent = mm2Scroller
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = dot

    local roleLabel = Instance.new("TextLabel")
    roleLabel.Size = UDim2.new(1, -38, 0, lblH)
    roleLabel.Position = UDim2.new(0, isMobile and 34 or 30, 0, y)
    roleLabel.BackgroundTransparency = 1
    roleLabel.Text = info[1]
    roleLabel.TextColor3 = info[2]
    roleLabel.TextSize = smallTxt
    roleLabel.Font = Enum.Font.SourceSansBold
    roleLabel.TextXAlignment = Enum.TextXAlignment.Left
    roleLabel.Parent = mm2Scroller
    y = y + lblH + 3
end
y = y + 15
mm2Scroller.CanvasSize = UDim2.new(0, 0, 0, y)

notify("ND Script loaded! " .. (isMobile and "Tap ND" or "RightShift"))

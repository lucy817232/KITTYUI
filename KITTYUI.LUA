-- ==========================================
-- KITTYUI BY LUCY_817232 (PART 1 / 14)
-- ==========================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

for _, name in ipairs({"KittyUI", "kittyGUI", "MobileHatOrbitUI", "KittyKeyUI"}) do
    if player.PlayerGui:FindFirstChild(name) then
        player.PlayerGui[name]:Destroy()
    end
end

local function addCorner(inst, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 7)
    c.Parent = inst
    return c
end

local function addStroke(inst, col, thick, trans)
    local s = Instance.new("UIStroke")
    s.Color = col or Color3.fromRGB(255, 255, 255)
    s.Thickness = thick or 1.2
    s.Transparency = trans or 0.35
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = inst
    return s
end

local function addTextShadow(lbl)
    local s = Instance.new("UIStroke")
    s.Color = Color3.fromRGB(55, 55, 70)
    s.Thickness = 1
    s.Transparency = 0.3
    s.Parent = lbl
end
-- ==========================================
-- KITTYUI BY LUCY_817232 (PART 2 / 14)
-- ==========================================
local isDevLogin = false
do
    local VALID_KEY = "KITTYHUBZr4E"
    local DEV_KEY = "LUCY817232 LOVE"
    local keyVerified = false
    local keyCancelled = false

    local keyGui = Instance.new("ScreenGui")
    keyGui.Name = "KittyKeyUI"
    keyGui.ResetOnSpawn = false
    keyGui.Parent = player:WaitForChild("PlayerGui")

    local keyFrame = Instance.new("Frame")
    keyFrame.Size = UDim2.new(0, 290, 0, 155)
    keyFrame.Position = UDim2.new(0.5, -145, 0.5, -77)
    keyFrame.BackgroundColor3 = Color3.fromRGB(245, 245, 250)
    keyFrame.BackgroundTransparency = 0.2
    keyFrame.BorderSizePixel = 0
    keyFrame.Active = true
    keyFrame.Draggable = true
    keyFrame.Parent = keyGui
    addCorner(keyFrame, 12)
    addStroke(keyFrame, Color3.fromRGB(255, 255, 255), 1.8, 0.1)

    local keyTitleBar = Instance.new("Frame")
    keyTitleBar.Size = UDim2.new(1, 0, 0, 32)
    keyTitleBar.BackgroundColor3 = Color3.fromRGB(220, 220, 232)
    keyTitleBar.BackgroundTransparency = 0.2
    keyTitleBar.BorderSizePixel = 0
    keyTitleBar.Parent = keyFrame
    addCorner(keyTitleBar, 12)

    local keyTitle = Instance.new("TextLabel")
    keyTitle.Size = UDim2.new(1, -66, 1, 0)
    keyTitle.Position = UDim2.new(0, 10, 0, 0)
    keyTitle.BackgroundTransparency = 1
    keyTitle.Text = "KittyUI by Lucy_817232 • Key"
    keyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    keyTitle.Font = Enum.Font.GothamBold
    keyTitle.TextSize = 11
    keyTitle.TextXAlignment = Enum.TextXAlignment.Left
    keyTitle.Parent = keyTitleBar
    addTextShadow(keyTitle)

    local minKeyBtn = Instance.new("TextButton")
    minKeyBtn.Size = UDim2.new(0, 22, 0, 20)
    minKeyBtn.Position = UDim2.new(1, -54, 0.5, -10)
    minKeyBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    minKeyBtn.BackgroundTransparency = 0.45
    minKeyBtn.Text = "-"
    minKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    minKeyBtn.Font = Enum.Font.GothamBold
    minKeyBtn.TextSize = 12
    minKeyBtn.Parent = keyTitleBar
    addCorner(minKeyBtn, 5)
    addStroke(minKeyBtn, Color3.fromRGB(255, 255, 255), 1, 0.2)
    addTextShadow(minKeyBtn)

    local closeKeyBtn = Instance.new("TextButton")
    closeKeyBtn.Size = UDim2.new(0, 22, 0, 20)
    closeKeyBtn.Position = UDim2.new(1, -28, 0.5, -10)
    closeKeyBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    closeKeyBtn.BackgroundTransparency = 0.45
    closeKeyBtn.Text = "X"
    closeKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeKeyBtn.Font = Enum.Font.GothamBold
    closeKeyBtn.TextSize = 10
    closeKeyBtn.Parent = keyTitleBar
    addCorner(closeKeyBtn, 5)
    addStroke(closeKeyBtn, Color3.fromRGB(255, 255, 255), 1, 0.2)
    addTextShadow(closeKeyBtn)
-- ==========================================
-- KITTYUI BY LUCY_817232 (PART 3 / 14)
-- ==========================================
    local keyBody = Instance.new("Frame")
    keyBody.Size = UDim2.new(1, 0, 1, -32)
    keyBody.Position = UDim2.new(0, 0, 0, 32)
    keyBody.BackgroundTransparency = 1
    keyBody.Parent = keyFrame

    local keyBox = Instance.new("TextBox")
    keyBox.Size = UDim2.new(0.86, 0, 0, 34)
    keyBox.Position = UDim2.new(0.07, 0, 0, 14)
    keyBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    keyBox.BackgroundTransparency = 0.45
    keyBox.PlaceholderText = "Enter Key Here..."
    keyBox.PlaceholderColor3 = Color3.fromRGB(235, 235, 245)
    keyBox.Text = ""
    keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    keyBox.Font = Enum.Font.GothamBold
    keyBox.TextSize = 12
    keyBox.ClearTextOnFocus = false
    keyBox.Parent = keyBody
    addCorner(keyBox, 7)
    addStroke(keyBox, Color3.fromRGB(255, 255, 255), 1.2, 0.2)
    addTextShadow(keyBox)

    local statusLbl = Instance.new("TextLabel")
    statusLbl.Size = UDim2.new(0.86, 0, 0, 18)
    statusLbl.Position = UDim2.new(0.07, 0, 0, 52)
    statusLbl.BackgroundTransparency = 1
    statusLbl.Text = "Enter key to unlock & run FE 21-hat bypass"
    statusLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    statusLbl.Font = Enum.Font.Gotham
    statusLbl.TextSize = 10
    statusLbl.Parent = keyBody
    addTextShadow(statusLbl)

    local submitBtn = Instance.new("TextButton")
    submitBtn.Size = UDim2.new(0.86, 0, 0, 32)
    submitBtn.Position = UDim2.new(0.07, 0, 0, 76)
    submitBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    submitBtn.BackgroundTransparency = 0.3
    submitBtn.Text = "Unlock KittyUI"
    submitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    submitBtn.Font = Enum.Font.GothamBold
    submitBtn.TextSize = 12
    submitBtn.Parent = keyBody
    addCorner(submitBtn, 7)
    addStroke(submitBtn, Color3.fromRGB(255, 255, 255), 1.2, 0.15)
    addTextShadow(submitBtn)

    local keyMinimized = false
    minKeyBtn.MouseButton1Click:Connect(function()
        keyMinimized = not keyMinimized
        keyBody.Visible = not keyMinimized
        keyFrame.Size = keyMinimized and UDim2.new(0, 290, 0, 32) or UDim2.new(0, 290, 0, 155)
        minKeyBtn.Text = keyMinimized and "+" or "-"
    end)

    closeKeyBtn.MouseButton1Click:Connect(function()
        keyCancelled = true
        keyGui:Destroy()
    end)

    submitBtn.MouseButton1Click:Connect(function()
        local trimmed = string.match(keyBox.Text, "^%s*(.-)%s*$") or ""
        if trimmed == VALID_KEY then
            isDevLogin = false
            keyVerified = true
            keyGui:Destroy()
        elseif string.upper(trimmed) == DEV_KEY or string.upper(string.gsub(trimmed, "%s+", "")) == "LUCY817232LOVE" then
            isDevLogin = true
            keyVerified = true
            keyGui:Destroy()
        else
            statusLbl.Text = "Invalid Key! Try again."
            keyBox.Text = ""
        end
    end)

    repeat task.wait(0.1) until keyVerified or keyCancelled
    if keyCancelled then return end
end
-- ==========================================
-- KITTYUI BY LUCY_817232 (PART 4 / 14)
-- ==========================================
local MAX_HATS = 21

local settings = {
    activeCount = 21,
    speed = 3.00,
    radius = 6.00,
    height = 0.00,
    angle = 15.00,
    bobHeight = 1.00,
    bobSpeed = 4.00,
    bobEnabled = false,
    bobSync = false,
    spinSelf = true,
    stopped = false,
    feBypass = true,
    unusedMode = "Backpack",
    mode = "DragonTail",
    wordText = "KITTY",
    walkSpeed = 16,
    jumpPower = 50,
    flySpeed = 40,
    flyEnabled = false,
    swimEnabled = false,
    noclipEnabled = false,
    infJumpEnabled = false
}

local modes = {
    "DragonTail", "DomainSphere",
    "WordText", "SolarSystem",
    "Crown", "Wings",
    "DNAHelix", "Atom",
    "Star", "Galaxy",
    "Cube", "Infinity",
    "Heart", "Ring",
    "Halo", "Wave",
    "Figure8", "BackWheel",
    "TornadoCone", "TornadoWedge",
    "TornadoCylinder", "TornadoHourglass"
}

local modeLabels = {
    DragonTail = "DragonTail",
    DomainSphere = "DomainSphere",
    WordText = "WordText",
    SolarSystem = "SolarSystem",
    Crown = "Crown",
    Wings = "Wings",
    DNAHelix = "DNA Helix",
    Atom = "Atom",
    Star = "Star",
    Galaxy = "Spiral Galaxy",
    Cube = "3D Cube",
    Infinity = "Infinity",
    Heart = "Heart",
    Ring = "Ring",
    Halo = "Halo",
    Wave = "Wave",
    Figure8 = "Figure8",
    BackWheel = "BackWheel",
    TornadoCone = "Tornado: Cone",
    TornadoWedge = "Tornado: Wedge",
    TornadoCylinder = "Tornado: Cylinder",
    TornadoHourglass = "Tornado: Hourglass"
}

local hats = {}
local hatSet = {}
local detachedAccessories = {}
local tailNodes = {}
local refreshBtn

local function updateRefreshLabel()
    if refreshBtn then
        refreshBtn.Text = string.format("Refresh (%d/%d)", #hats, MAX_HATS)
    end
end

local function resetTailChain()
    tailNodes = {}
    if not hrp then return end
    local spacing = math.max(0.32, settings.radius * 0.10)
    for i = 1, #hats do
        tailNodes[i] = (hrp.CFrame * CFrame.new(0, -0.95 + settings.height, 0.65 + ((i - 1) * spacing))).Position
    end
end

local function bypassAndClaimAccessory(acc)
    if not acc or not acc:IsA("Accessory") then return end
    local handle = acc:FindFirstChild("Handle") or acc:WaitForChild("Handle", 2)
    if not handle or hatSet[handle] or #hats >= MAX_HATS then return end

    hatSet[handle] = true
    handle:BreakJoints()
    handle.CanCollide = false
    handle.Massless = true

    if settings.feBypass then
        pcall(function()
            acc.Parent = workspace
        end)
        table.insert(detachedAccessories, acc)
    end

    table.insert(hats, handle)
    tailNodes[#hats] = (hrp.CFrame * CFrame.new(0, -0.95 + settings.height, 0.65 + ((#hats - 1) * 0.35))).Position
    updateRefreshLabel()
end

local function refreshHats()
    local validHats = {}
    hatSet = {}
    for _, h in ipairs(hats) do
        if h and h.Parent then
            hatSet[h] = true
            table.insert(validHats, h)
        end
    end
    hats = validHats

    if char then
        for _, v in ipairs(char:GetChildren()) do
            if #hats >= MAX_HATS then break end
            if v:IsA("Accessory") then
                bypassAndClaimAccessory(v)
            end
        end
    end
    resetTailChain()
    updateRefreshLabel()
end
-- ==========================================
-- KITTYUI BY LUCY_817232 (PART 5 / 14)
-- ==========================================
char.ChildAdded:Connect(function(child)
    if child:IsA("Accessory") then
        task.wait(0.05)
        bypassAndClaimAccessory(child)
    end
end)

local function sendChatMsg(msg)
    local sent = false
    pcall(function()
        if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
            local channels = TextChatService:FindFirstChild("TextChannels")
            local rbxGeneral = channels and channels:FindFirstChild("RBXGeneral")
            if rbxGeneral then
                rbxGeneral:SendAsync(msg)
                sent = true
            end
        end
    end)
    if not sent then
        pcall(function()
            local chatEvents = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
            local sayReq = chatEvents and chatEvents:FindFirstChild("SayMessageRequest")
            if sayReq then
                sayReq:FireServer(msg, "All")
            end
        end)
    end
end

local ghBatch1 = "-gh 2649326901, 2649326901, 2649326901, 2649326901, 2649326901, 2649326901, 2649326901, 2649326901, 2649326901, 2649326901, 2649326901, 2649326901, 2649326901, 2649326901, 2649326901, 2649326901"
local ghBatch2 = "-gh 2649326901, 2649326901, 2649326901, 2649326901, 2649326901"

local function runFE64Spawn()
    task.spawn(function()
        if #hats < MAX_HATS then
            refreshHats()
            sendChatMsg(ghBatch1)
            task.wait(2.4)
            refreshHats()
        end
        if #hats < MAX_HATS then
            sendChatMsg(ghBatch2)
            task.wait(2.4)
            refreshHats()
        end
        task.wait(0.8)
        sendChatMsg("-net")
        if not isDevLogin then
            task.wait(0.6)
            sendChatMsg("KITTYHUB BY LUCY_817232")
        end
    end)
end

runFE64Spawn()

local STROKE_FONT = {
    A = {{-0.4,-0.5}, {0,0.5}, {0.4,-0.5}, {0.2,0}, {-0.2,0}},
    B = {{-0.4,-0.5}, {-0.4,0.5}, {0.15,0.5}, {0.35,0.25}, {0.15,0}, {-0.4,0}, {0.15,0}, {0.4,-0.25}, {0.15,-0.5}, {-0.4,-0.5}},
    C = {{0.35,0.4}, {0.05,0.5}, {-0.3,0.35}, {-0.35,0}, {-0.3,-0.35}, {0.05,-0.5}, {0.35,-0.4}},
    D = {{-0.4,-0.5}, {-0.4,0.5}, {0.1,0.5}, {0.38,0.25}, {0.38,-0.25}, {0.1,-0.5}, {-0.4,-0.5}},
    E = {{0.35,0.5}, {-0.35,0.5}, {-0.35,0}, {0.2,0}, {-0.35,0}, {-0.35,-0.5}, {0.35,-0.5}},
    F = {{0.35,0.5}, {-0.35,0.5}, {-0.35,0}, {0.2,0}, {-0.35,0}, {-0.35,-0.5}},
    G = {{0.35,0.4}, {0,0.5}, {-0.35,0.35}, {-0.35,-0.35}, {0,-0.5}, {0.35,-0.35}, {0.35,0}, {0.05,0}},
    H = {{-0.35,0.5}, {-0.35,-0.5}, {-0.35,0}, {0.35,0}, {0.35,0.5}, {0.35,-0.5}},
    I = {{0,0.5}, {0,-0.5}},
    J = {{-0.1,0.5}, {0.3,0.5}, {0.15,0.5}, {0.15,-0.35}, {-0.05,-0.5}, {-0.25,-0.35}},
    K = {{-0.35,0.5}, {-0.35,-0.5}, {-0.35,0}, {0.35,0.5}, {-0.35,0}, {0.35,-0.5}},
    L = {{-0.35,0.5}, {-0.35,-0.5}, {0.35,-0.5}},
    M = {{-0.4,-0.5}, {-0.4,0.5}, {0,0.05}, {0.4,0.5}, {0.4,-0.5}},
    N = {{-0.35,-0.5}, {-0.35,0.5}, {0.35,-0.5}, {0.35,0.5}},
    O = {{0,0.5}, {-0.35,0.3}, {-0.35,-0.3}, {0,-0.5}, {0.35,-0.3}, {0.35,0.3}, {0,0.5}},
    P = {{-0.35,-0.5}, {-0.35,0.5}, {0.2,0.5}, {0.35,0.25}, {0.2,0}, {-0.35,0}},
    Q = {{0,0.5}, {-0.35,0.3}, {-0.35,-0.3}, {0,-0.5}, {0.35,-0.3}, {0.35,0.3}, {0,0.5}, {0.35,0.3}, {0.35,-0.3}, {0.15,-0.25}, {0.4,-0.5}},
    R = {{-0.35,-0.5}, {-0.35,0.5}, {0.2,0.5}, {0.35,0.25}, {0.2,0}, {-0.35,0}, {0,0}, {0.35,-0.5}},
    S = {{0.35,0.4}, {0,0.5}, {-0.35,0.3}, {0,0}, {0.35,-0.3}, {0,-0.5}, {-0.35,-0.4}},
    T = {{-0.38,0.5}, {0.38,0.5}, {0,0.5}, {0,-0.5}},
    U = {{-0.35,0.5}, {-0.35,-0.35}, {-0.15,-0.5}, {0.15,-0.5}, {0.35,-0.35}, {0.35,0.5}},
    V = {{-0.38,0.5}, {0,-0.5}, {0.38,0.5}},
    W = {{-0.4,0.5}, {-0.2,-0.5}, {0,0.1}, {0.2,-0.5}, {0.4,0.5}},
    X = {{-0.35,0.5}, {0.35,-0.5}, {0,0}, {0.35,0.5}, {-0.35,-0.5}},
    Y = {{-0.35,0.5}, {0,0}, {0.35,0.5}, {0,0}, {0,-0.5}},
    Z = {{-0.35,0.5}, {0.35,0.5}, {-0.35,-0.5}, {0.35,-0.5}}
}
-- ==========================================
-- KITTYUI BY LUCY_817232 (PART 6 / 14)
-- ==========================================
STROKE_FONT["0"] = {{0,0.5}, {-0.35,0.3}, {-0.35,-0.3}, {0,-0.5}, {0.35,-0.3}, {0.35,0.3}, {0,0.5}}
STROKE_FONT["1"] = {{-0.2,0.35}, {0,0.5}, {0,-0.5}}
STROKE_FONT["2"] = {{-0.35,0.35}, {0,0.5}, {0.35,0.35}, {-0.35,-0.5}, {0.35,-0.5}}
STROKE_FONT["3"] = {{-0.35,0.45}, {0.1,0.5}, {0.35,0.25}, {0,0}, {0.35,-0.25}, {0.1,-0.5}, {-0.35,-0.45}}
STROKE_FONT["4"] = {{0.2,-0.5}, {0.2,0.5}, {-0.4,-0.1}, {0.4,-0.1}}
STROKE_FONT["5"] = {{0.35,0.5}, {-0.35,0.5}, {-0.35,0.05}, {0.2,0.05}, {0.35,-0.25}, {0.1,-0.5}, {-0.35,-0.45}}
STROKE_FONT["6"] = {{0.3,0.45}, {-0.1,0.5}, {-0.35,0.1}, {-0.35,-0.3}, {0,-0.5}, {0.35,-0.3}, {0.35,-0.05}, {-0.35,-0.05}}
STROKE_FONT["7"] = {{-0.35,0.5}, {0.35,0.5}, {-0.15,-0.5}}
STROKE_FONT["8"] = {{0,0}, {-0.3,0.25}, {0,0.5}, {0.3,0.25}, {-0.3,-0.25}, {0,-0.5}, {0.3,-0.25}, {0,0}}
STROKE_FONT["9"] = {{0.35,0.05}, {-0.35,0.05}, {-0.35,0.3}, {0,0.5}, {0.35,0.3}, {0.35,-0.3}, {0,-0.5}, {-0.3,-0.45}}
STROKE_FONT["!"] = {{0,0.5}, {0,-0.2}, {0,-0.45}, {0,-0.5}}
STROKE_FONT["?"] = {{-0.3,0.35}, {0,0.5}, {0.3,0.35}, {0,0.05}, {0,-0.2}, {0,-0.45}, {0,-0.5}}
STROKE_FONT["."] = {{-0.06,-0.42}, {0.06,-0.42}, {0.06,-0.5}, {-0.06,-0.5}, {-0.06,-0.42}}
STROKE_FONT[","] = {{0.05,-0.3}, {-0.08,-0.5}}
STROKE_FONT[":"] = {{0,0.25}, {0,0.15}, {0,-0.25}, {0,-0.35}}
STROKE_FONT[";"] = {{0,0.25}, {0,0.15}, {0.05,-0.3}, {-0.08,-0.5}}
STROKE_FONT["-"] = {{-0.35,0}, {0.35,0}}
STROKE_FONT["_"] = {{-0.4,-0.5}, {0.4,-0.5}}
STROKE_FONT["+"] = {{-0.35,0}, {0.35,0}, {0,0}, {0,0.35}, {0,-0.35}}
STROKE_FONT["="] = {{-0.35,0.15}, {0.35,0.15}, {-0.35,-0.15}, {0.35,-0.15}}
STROKE_FONT["*"] = {{-0.3,0.3}, {0.3,-0.3}, {0,0}, {-0.3,-0.3}, {0.3,0.3}, {0,0}, {0,0.35}, {0,-0.35}}
STROKE_FONT["/"] = {{-0.35,-0.5}, {0.35,0.5}}
STROKE_FONT["\\"] = {{-0.35,0.5}, {0.35,-0.5}}
STROKE_FONT["%"] = {{-0.35,-0.5}, {0.35,0.5}, {-0.25,0.35}, {-0.35,0.25}, {-0.25,0.15}, {-0.15,0.25}, {0.25,-0.15}, {0.15,-0.25}, {0.25,-0.35}, {0.35,-0.25}}
STROKE_FONT["^"] = {{-0.3,0.15}, {0,0.5}, {0.3,0.15}}
STROKE_FONT["~"] = {{-0.4,0}, {-0.2,0.15}, {0.2,-0.15}, {0.4,0}}
STROKE_FONT["("] = {{0.2,0.5}, {-0.1,0.25}, {-0.1,-0.25}, {0.2,-0.5}}
STROKE_FONT[")"] = {{-0.2,0.5}, {0.1,0.25}, {0.1,-0.25}, {-0.2,-0.5}}
STROKE_FONT["["] = {{0.2,0.5}, {-0.15,0.5}, {-0.15,-0.5}, {0.2,-0.5}}
STROKE_FONT["]"] = {{-0.2,0.5}, {0.15,0.5}, {0.15,-0.5}, {-0.2,-0.5}}
STROKE_FONT["{"] = {{0.2,0.5}, {0,0.4}, {0,0.1}, {-0.2,0}, {0,-0.1}, {0,-0.4}, {0.2,-0.5}}
STROKE_FONT["}"] = {{-0.2,0.5}, {0,0.4}, {0,0.1}, {0.2,0}, {0,-0.1}, {0,-0.4}, {-0.2,-0.5}}
STROKE_FONT["<"] = {{0.3,0.35}, {-0.3,0}, {0.3,-0.35}}
STROKE_FONT[">"] = {{-0.3,0.35}, {0.3,0}, {-0.3,-0.35}}
STROKE_FONT["'"] = {{0,0.5}, {0,0.2}}
STROKE_FONT["\""] = {{-0.15,0.5}, {-0.15,0.25}, {0.15,0.5}, {0.15,0.25}}
STROKE_FONT["|"] = {{0,0.5}, {0,-0.5}}
STROKE_FONT["@"] = {{0.2,0.1}, {0,0.2}, {-0.2,0}, {0,-0.2}, {0.2,0}, {0.25,-0.2}, {0.4,0.1}, {0.25,0.45}, {-0.2,0.5}, {-0.4,0.2}, {-0.4,-0.25}, {-0.15,-0.5}, {0.3,-0.45}}
STROKE_FONT["#"] = {{-0.2,0.5}, {-0.2,-0.5}, {0.2,0.5}, {0.2,-0.5}, {-0.4,0.18}, {0.4,0.18}, {-0.4,-0.18}, {0.4,-0.18}}
STROKE_FONT["$"] = {{0.35,0.35}, {0,0.45}, {-0.35,0.25}, {0,0}, {0.35,-0.25}, {0,-0.45}, {-0.35,-0.35}, {0,-0.5}, {0,0.5}}
STROKE_FONT["&"] = {{0.4,-0.5}, {-0.3,0.25}, {-0.1,0.5}, {0.15,0.35}, {-0.35,-0.2}, {-0.15,-0.5}, {0.2,-0.35}, {0.4,0}}
-- ==========================================
-- KITTYUI BY LUCY_817232 (PART 7 / 14)
-- ==========================================
local letterStrokes = {}

local function rebuildWordStrokes()
    letterStrokes = {}
    local raw = string.upper(settings.wordText or "KITTY")
    if #raw == 0 then raw = "KITTY" end

    local validChars = {}
    for i = 1, #raw do
        local ch = string.sub(raw, i, i)
        if ch == " " or STROKE_FONT[ch] then
            table.insert(validChars, {char = ch, slot = i})
        end
    end
    if #validChars == 0 then
        table.insert(validChars, {char = "K", slot = 1})
    end

    local totalSlots = #raw
    local letterSpacing = 1.15

    for _, item in ipairs(validChars) do
        local path = STROKE_FONT[item.char]
        if path then
            local centerOffsetX = (item.slot - ((totalSlots + 1) / 2)) * letterSpacing
            local worldPath = {}
            local segLengths = {}
            local totalLen = 0

            for pIdx, pt in ipairs(path) do
                local v = Vector3.new(centerOffsetX + pt[1], pt[2], 0)
                worldPath[pIdx] = v
                if pIdx > 1 then
                    local d = (v - worldPath[pIdx - 1]).Magnitude
                    segLengths[pIdx - 1] = d
                    totalLen = totalLen + d
                end
            end

            table.insert(letterStrokes, {
                points = worldPath,
                lengths = segLengths,
                totalLength = math.max(0.01, totalLen)
            })
        end
    end
end
rebuildWordStrokes()

local function sampleStroke(stroke, tNorm)
    local pts = stroke.points
    if #pts == 1 then return pts[1], Vector3.new(1, 0, 0) end
    local targetDist = math.clamp(tNorm, 0, 1) * stroke.totalLength
    local walked = 0
    for i = 1, #stroke.lengths do
        local segLen = stroke.lengths[i]
        if walked + segLen >= targetDist then
            local alpha = (segLen > 0) and ((targetDist - walked) / segLen) or 0
            local dir = (segLen > 0) and (pts[i + 1] - pts[i]).Unit or Vector3.new(1, 0, 0)
            return pts[i]:Lerp(pts[i + 1], alpha), dir
        end
        walked = walked + segLen
    end
    local lastIdx = #pts
    local diff = pts[lastIdx] - pts[lastIdx - 1]
    local lastDir = (diff.Magnitude > 0) and diff.Unit or Vector3.new(1, 0, 0)
    return pts[lastIdx], lastDir
end
-- ==========================================
-- KITTYUI BY LUCY_817232 (PART 8 / 14)
-- ==========================================
local sliderUpdaters = {}
local modeButtons = {}

local gui = Instance.new("ScreenGui")
gui.Name = "KittyUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local hoverBar = Instance.new("Frame")
hoverBar.Name = "BottomHoverBar"
hoverBar.Size = UDim2.new(0, 340, 0, 38)
hoverBar.AnchorPoint = Vector2.new(0.5, 1)
hoverBar.Position = UDim2.new(0.5, 0, 1, -12)
hoverBar.BackgroundColor3 = Color3.fromRGB(245, 245, 250)
hoverBar.BackgroundTransparency = 0.22
hoverBar.BorderSizePixel = 0
hoverBar.Active = true
hoverBar.Parent = gui
addCorner(hoverBar, 19)
addStroke(hoverBar, Color3.fromRGB(255, 255, 255), 1.6, 0.12)

local popupFrame = Instance.new("Frame")
popupFrame.Name = "CategoryPopup"
popupFrame.Size = UDim2.new(0, 345, 0, 232)
popupFrame.AnchorPoint = Vector2.new(0.5, 1)
popupFrame.Position = UDim2.new(0.5, 0, 1, -58)
popupFrame.BackgroundColor3 = Color3.fromRGB(245, 245, 250)
popupFrame.BackgroundTransparency = 0.22
popupFrame.BorderSizePixel = 0
popupFrame.Active = true
popupFrame.Draggable = true
popupFrame.Visible = false
popupFrame.Parent = gui
addCorner(popupFrame, 12)
addStroke(popupFrame, Color3.fromRGB(255, 255, 255), 1.8, 0.1)

local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 28)
titleBar.BackgroundColor3 = Color3.fromRGB(220, 220, 232)
titleBar.BackgroundTransparency = 0.2
titleBar.BorderSizePixel = 0
titleBar.Parent = popupFrame
addCorner(titleBar, 12)

local titleFix = Instance.new("Frame")
titleFix.Size = UDim2.new(1, 0, 0, 10)
titleFix.Position = UDim2.new(0, 0, 1, -10)
titleFix.BackgroundColor3 = Color3.fromRGB(220, 220, 232)
titleFix.BackgroundTransparency = 0.2
titleFix.BorderSizePixel = 0
titleFix.Parent = titleBar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -105, 1, 0)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "KittyUI by Lucy_817232 • Main"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 11
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = titleBar
addTextShadow(title)

local resetAllBtn = Instance.new("TextButton")
resetAllBtn.Size = UDim2.new(0, 54, 0, 18)
resetAllBtn.Position = UDim2.new(1, -86, 0.5, -9)
resetAllBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
resetAllBtn.BackgroundTransparency = 0.55
resetAllBtn.Text = "Reset 0"
resetAllBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
resetAllBtn.Font = Enum.Font.GothamBold
resetAllBtn.TextSize = 10
resetAllBtn.Parent = titleBar
addCorner(resetAllBtn, 5)
addStroke(resetAllBtn, Color3.fromRGB(255, 255, 255), 1, 0.2)
addTextShadow(resetAllBtn)

local closePopupBtn = Instance.new("TextButton")
closePopupBtn.Size = UDim2.new(0, 22, 0, 18)
closePopupBtn.Position = UDim2.new(1, -28, 0.5, -9)
closePopupBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
closePopupBtn.BackgroundTransparency = 0.55
closePopupBtn.Text = "X"
closePopupBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closePopupBtn.Font = Enum.Font.GothamBold
closePopupBtn.TextSize = 10
closePopupBtn.Parent = titleBar
addCorner(closePopupBtn, 5)
addStroke(closePopupBtn, Color3.fromRGB(255, 255, 255), 1, 0.2)
addTextShadow(closePopupBtn)
-- ==========================================
-- KITTYUI BY LUCY_817232 (PART 9 / 14)
-- ==========================================
local bodyContainer = Instance.new("Frame")
bodyContainer.Size = UDim2.new(1, 0, 1, -28)
bodyContainer.Position = UDim2.new(0, 0, 0, 28)
bodyContainer.BackgroundTransparency = 1
bodyContainer.Parent = popupFrame

local pages = {}
local dockButtons = {}
local categoryNames = {"Main", "Shapes", "Player", "Miscellaneous"}
local currentCategory = nil

local function updateDockHighlight()
    for _, name in ipairs(categoryNames) do
        local isOpen = (popupFrame.Visible and currentCategory == name)
        dockButtons[name].BackgroundTransparency = isOpen and 0.18 or 0.72
        pages[name].Visible = (currentCategory == name)
    end
end

closePopupBtn.MouseButton1Click:Connect(function()
    popupFrame.Visible = false
    currentCategory = nil
    updateDockHighlight()
end)

for idx, catName in ipairs(categoryNames) do
    local dBtn = Instance.new("TextButton")
    dBtn.Size = UDim2.new(1 / #categoryNames, -5, 1, -8)
    dBtn.Position = UDim2.new((idx - 1) / #categoryNames, 2.5, 0, 4)
    dBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    dBtn.BackgroundTransparency = 0.72
    dBtn.Text = catName
    dBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    dBtn.Font = Enum.Font.GothamBold
    dBtn.TextSize = 10.5
    dBtn.Parent = hoverBar
    addCorner(dBtn, 15)
    addStroke(dBtn, Color3.fromRGB(255, 255, 255), 1, 0.35)
    addTextShadow(dBtn)

    local page = Instance.new("Frame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.Position = UDim2.new(0, 0, 0, 0)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = bodyContainer

    dockButtons[catName] = dBtn
    pages[catName] = page

    dBtn.MouseButton1Click:Connect(function()
        if popupFrame.Visible and currentCategory == catName then
            popupFrame.Visible = false
            currentCategory = nil
        else
            currentCategory = catName
            title.Text = "KittyUI by Lucy_817232 • " .. catName
            popupFrame.Visible = true
        end
        updateDockHighlight()
    end)
end

local mainPage = pages["Main"]
local activeSlider = nil

local function makeSlider(xPos, yPos, widthScale, labelPrefix, minVal, maxVal, defaultVal, stepSize, isInt, onChange, customParent)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(widthScale, 0, 0, 32)
    holder.Position = UDim2.new(xPos, 0, 0, yPos)
    holder.BackgroundTransparency = 1
    holder.Parent = customParent or mainPage

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -24, 0, 13)
    lbl.Position = UDim2.new(0, 0, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 10
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = holder
    addTextShadow(lbl)

    local resetBtn = Instance.new("TextButton")
    resetBtn.Size = UDim2.new(0, 18, 0, 15)
    resetBtn.Position = UDim2.new(1, -18, 0, 14)
    resetBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    resetBtn.BackgroundTransparency = 0.45
    resetBtn.Text = isInt and tostring(defaultVal) or "0"
    resetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    resetBtn.Font = Enum.Font.GothamBold
    resetBtn.TextSize = 9
    resetBtn.Parent = holder
    addCorner(resetBtn, 4)
    addStroke(resetBtn, Color3.fromRGB(255, 255, 255), 1, 0.2)
    addTextShadow(resetBtn)
-- ==========================================
-- KITTYUI BY LUCY_817232 (PART 10 / 14)
-- ==========================================
    local track = Instance.new("TextButton")
    track.Size = UDim2.new(1, -23, 0, 14)
    track.Position = UDim2.new(0, 0, 0, 15)
    track.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    track.BackgroundTransparency = 0.65
    track.BorderSizePixel = 0
    track.Text = ""
    track.AutoButtonColor = false
    track.Active = true
    track.Parent = holder
    addCorner(track, 6)
    addStroke(track, Color3.fromRGB(255, 255, 255), 1, 0.3)

    local fill = Instance.new("Frame")
    fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    fill.BackgroundTransparency = 0.2
    fill.BorderSizePixel = 0
    fill.Parent = track
    addCorner(fill, 6)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 12, 0, 16)
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.BorderSizePixel = 0
    knob.Parent = track
    addCorner(knob, 6)
    addStroke(knob, Color3.fromRGB(120, 120, 140), 1, 0.2)

    local function setValue(newVal)
        local snapped = math.floor((newVal / stepSize) + 0.5) * stepSize
        local clamped = math.clamp(snapped, minVal, maxVal)
        local ratio = (clamped - minVal) / math.max(0.0001, (maxVal - minVal))
        fill.Size = UDim2.new(ratio, 0, 1, 0)
        knob.Position = UDim2.new(ratio, 0, 0.5, 0)
        if isInt then
            lbl.Text = string.format("%s: %d", labelPrefix, clamped)
        else
            lbl.Text = string.format("%s: %.2f", labelPrefix, clamped)
        end
        onChange(clamped)
    end

    setValue(defaultVal)
    local resetTarget = isInt and defaultVal or math.clamp(0, minVal, maxVal)
    table.insert(sliderUpdaters, function()
        setValue(resetTarget)
    end)

    resetBtn.MouseButton1Click:Connect(function()
        setValue(resetTarget)
    end)

    local function updateFromInput(inputPos)
        local trackWidth = math.max(1, track.AbsoluteSize.X)
        local relX = math.clamp((inputPos.X - track.AbsolutePosition.X) / trackWidth, 0, 1)
        local rawVal = minVal + (relX * (maxVal - minVal))
        setValue(rawVal)
    end

    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            activeSlider = updateFromInput
            popupFrame.Draggable = false
            updateFromInput(input.Position)
        end
    end)

    track.InputChanged:Connect(function(input)
        if activeSlider == updateFromInput and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
            updateFromInput(input.Position)
        end
    end)
end

resetAllBtn.MouseButton1Click:Connect(function()
    for _, fn in ipairs(sliderUpdaters) do
        fn()
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if activeSlider and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        activeSlider(input.Position)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        activeSlider = nil
        popupFrame.Draggable = true
    end
end)

makeSlider(0.03, 4, 0.94, "Active Hats (Unused = Backpack / Planetal)", 1, 21, settings.activeCount, 1, true, function(v)
    settings.activeCount = v
end)

makeSlider(0.03, 38, 0.45, "Orbit/Draw Speed", 0, 50, settings.speed, 0.25, false, function(v) settings.speed = v end)
makeSlider(0.52, 38, 0.45, "Tail/Size", 0, 50, settings.radius, 0.25, false, function(v) settings.radius = v end)

makeSlider(0.03, 72, 0.45, "Base Height", -50, 50, settings.height, 0.25, false, function(v) settings.height = v end)
makeSlider(0.52, 72, 0.45, "Angle/Lift", -50, 50, settings.angle, 0.25, false, function(v) settings.angle = v end)

makeSlider(0.03, 106, 0.45, "Up/Down Range", 0, 50, settings.bobHeight, 0.25, false, function(v) settings.bobHeight = v end)
makeSlider(0.52, 106, 0.45, "Up/Down Speed", 0, 50, settings.bobSpeed, 0.25, false, function(v) settings.bobSpeed = v end)
-- ==========================================
-- KITTYUI BY LUCY_817232 (PART 11 / 14)
-- ==========================================
local function makeWhiteBtn(parent, xPos, yPos, wScale, hPx, text, onClick)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(wScale, 0, 0, hPx)
    btn.Position = UDim2.new(xPos, 0, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.BackgroundTransparency = 0.55
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 10
    btn.Parent = parent
    addCorner(btn, 6)
    addStroke(btn, Color3.fromRGB(255, 255, 255), 1, 0.2)
    addTextShadow(btn)
    btn.MouseButton1Click:Connect(function() onClick(btn) end)
    return btn
end

makeWhiteBtn(mainPage, 0.03, 146, 0.22, 26, "Bob: [ ]", function(b)
    settings.bobEnabled = not settings.bobEnabled
    b.Text = settings.bobEnabled and "Bob: [✓]" or "Bob: [ ]"
    b.BackgroundTransparency = settings.bobEnabled and 0.3 or 0.65
end)

makeWhiteBtn(mainPage, 0.265, 146, 0.22, 26, "Sync: [ ]", function(b)
    settings.bobSync = not settings.bobSync
    b.Text = settings.bobSync and "Sync: [✓]" or "Sync: [ ]"
    b.BackgroundTransparency = settings.bobSync and 0.3 or 0.65
end)

makeWhiteBtn(mainPage, 0.50, 146, 0.22, 26, "Spin: [✓]", function(b)
    settings.spinSelf = not settings.spinSelf
    b.Text = settings.spinSelf and "Spin: [✓]" or "Spin: [ ]"
    b.BackgroundTransparency = settings.spinSelf and 0.3 or 0.65
end)

refreshBtn = makeWhiteBtn(mainPage, 0.735, 146, 0.235, 26, "Refresh (0/21)", function()
    refreshHats()
end)

local stopBtn

local function updateModeCheckboxes()
    for name, btn in pairs(modeButtons) do
        local isSelected = (not settings.stopped) and (settings.mode == name)
        local display = modeLabels[name] or name
        btn.Text = string.format("%s: [%s]", display, isSelected and "✓" or " ")
        btn.BackgroundTransparency = isSelected and 0.25 or 0.68
    end
end

do
    local shapesPage = pages["Shapes"]
    local wordBox = Instance.new("TextBox")
    wordBox.Size = UDim2.new(0.64, 0, 0, 25)
    wordBox.Position = UDim2.new(0.03, 0, 0, 5)
    wordBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    wordBox.BackgroundTransparency = 0.45
    wordBox.PlaceholderText = "Type word..."
    wordBox.PlaceholderColor3 = Color3.fromRGB(235, 235, 245)
    wordBox.Text = settings.wordText
    wordBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    wordBox.Font = Enum.Font.GothamBold
    wordBox.TextSize = 11
    wordBox.ClearTextOnFocus = false
    wordBox.Parent = shapesPage
    addCorner(wordBox, 6)
    addStroke(wordBox, Color3.fromRGB(255, 255, 255), 1, 0.2)
    addTextShadow(wordBox)

    makeWhiteBtn(shapesPage, 0.69, 5, 0.28, 25, "Draw Word [✓]", function()
        settings.wordText = wordBox.Text
        rebuildWordStrokes()
        settings.mode = "WordText"
        if settings.stopped then
            settings.stopped = false
            if stopBtn then
                stopBtn.Text = "Stop All & Collapse Back: [ ]"
                stopBtn.BackgroundTransparency = 0.6
            end
        end
        updateModeCheckboxes()
    end)

    local modeScroll = Instance.new("ScrollingFrame")
    modeScroll.Size = UDim2.new(0.94, 0, 1, -37)
    modeScroll.Position = UDim2.new(0.03, 0, 0, 34)
    modeScroll.BackgroundTransparency = 1
    modeScroll.BorderSizePixel = 0
    modeScroll.ScrollBarThickness = 3
    modeScroll.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
    modeScroll.CanvasSize = UDim2.new(0, 0, 0, math.ceil(#modes / 2) * 28)
    modeScroll.Parent = shapesPage

    for idx, modeName in ipairs(modes) do
        local col = (idx - 1) % 2
        local row = math.floor((idx - 1) / 2)
        local xPos = col * 0.505
        local yPos = row * 28
        local display = modeLabels[modeName] or modeName

        local mBtn = makeWhiteBtn(modeScroll, xPos, yPos, 0.485, 24, display .. ": [ ]", function()
            settings.mode = modeName
            if modeName == "DragonTail" then
                resetTailChain()
            elseif modeName == "WordText" then
                settings.wordText = wordBox.Text
                rebuildWordStrokes()
            end
            if settings.stopped then
                settings.stopped = false
                if stopBtn then
                    stopBtn.Text = "Stop All & Collapse Back: [ ]"
                    stopBtn.BackgroundTransparency = 0.6
                end
            end
            updateModeCheckboxes()
        end)
        modeButtons[modeName] = mBtn
    end
end
-- ==========================================
-- KITTYUI BY LUCY_817232 (PART 12 / 14)
-- ==========================================
local flyBV, flyBG
do
    local playerPage = pages["Player"]
    local savedClothes = {}
    local nakedEnabled = false

    local function toggleNakedMode(enabled)
        nakedEnabled = enabled
        if not char then return end
        if enabled then
            savedClothes = {}
            for _, item in ipairs(char:GetChildren()) do
                if item:IsA("Shirt") or item:IsA("Pants") or item:IsA("ShirtGraphic") then
                    table.insert(savedClothes, item)
                    item.Parent = nil
                end
            end
        else
            for _, item in ipairs(savedClothes) do
                if item then
                    pcall(function()
                        item.Parent = char
                    end)
                end
            end
            savedClothes = {}
        end
    end

    local function setFlyState(enabled)
        settings.flyEnabled = enabled
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if enabled and hrp then
            if flyBV then flyBV:Destroy() end
            if flyBG then flyBG:Destroy() end
            flyBV = Instance.new("BodyVelocity")
            flyBV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
            flyBV.Velocity = Vector3.zero
            flyBV.Parent = hrp

            flyBG = Instance.new("BodyGyro")
            flyBG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
            flyBG.P = 9e4
            flyBG.CFrame = hrp.CFrame
            flyBG.Parent = hrp
            if hum then hum.PlatformStand = true end
        else
            if flyBV then flyBV:Destroy() flyBV = nil end
            if flyBG then flyBG:Destroy() flyBG = nil end
            if hum then hum.PlatformStand = false end
        end
    end

    local function setSwimState(enabled)
        settings.swimEnabled = enabled
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        if enabled then
            hum:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
            hum:ChangeState(Enum.HumanoidStateType.Swimming)
        else
            hum:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)
            hum:ChangeState(Enum.HumanoidStateType.Freefall)
        end
    end

    UserInputService.JumpRequest:Connect(function()
        if settings.infJumpEnabled and char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end
    end)

    makeSlider(0.03, 4, 0.45, "Walk Speed", 0, 150, 16, 1, true, function(v)
        settings.walkSpeed = v
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = v end
    end, playerPage)

    makeSlider(0.52, 4, 0.45, "Jump Boost", 0, 200, 50, 1, true, function(v)
        settings.jumpPower = v
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.UseJumpPower = true
            hum.JumpPower = v
        end
    end, playerPage)

    makeSlider(0.03, 38, 0.94, "Fly Speed", 5, 150, 40, 1, true, function(v)
        settings.flySpeed = v
    end, playerPage)

    makeWhiteBtn(playerPage, 0.03, 76, 0.45, 26, "Fly: [ ]", function(b)
        setFlyState(not settings.flyEnabled)
        b.Text = settings.flyEnabled and "Fly: [✓]" or "Fly: [ ]"
        b.BackgroundTransparency = settings.flyEnabled and 0.25 or 0.68
    end)

    makeWhiteBtn(playerPage, 0.52, 76, 0.45, 26, "Force Swim: [ ]", function(b)
        setSwimState(not settings.swimEnabled)
        b.Text = settings.swimEnabled and "Force Swim: [✓]" or "Force Swim: [ ]"
        b.BackgroundTransparency = settings.swimEnabled and 0.25 or 0.68
    end)

    makeWhiteBtn(playerPage, 0.03, 108, 0.45, 26, "Noclip: [ ]", function(b)
        settings.noclipEnabled = not settings.noclipEnabled
        b.Text = settings.noclipEnabled and "Noclip: [✓]" or "Noclip: [ ]"
        b.BackgroundTransparency = settings.noclipEnabled and 0.25 or 0.68
    end)

    makeWhiteBtn(playerPage, 0.52, 108, 0.45, 26, "Inf Jump: [ ]", function(b)
        settings.infJumpEnabled = not settings.infJumpEnabled
        b.Text = settings.infJumpEnabled and "Inf Jump: [✓]" or "Inf Jump: [ ]"
        b.BackgroundTransparency = settings.infJumpEnabled and 0.25 or 0.68
    end)

    makeWhiteBtn(playerPage, 0.03, 140, 0.94, 28, "Naked Mode: [ ]", function(b)
        toggleNakedMode(not nakedEnabled)
        b.Text = nakedEnabled and "Naked Mode: [✓]" or "Naked Mode: [ ]"
        b.BackgroundTransparency = nakedEnabled and 0.25 or 0.68
    end)
end
-- ==========================================
-- KITTYUI BY LUCY_817232 (PART 13 / 14)
-- ==========================================
do
    local miscPage = pages["Miscellaneous"]
    local backpackBtn, planetalBtn

    local function updateUnusedModeButtons()
        if backpackBtn and planetalBtn then
            local isPack = (settings.unusedMode == "Backpack")
            backpackBtn.Text = isPack and "Unused: Backpack [✓]" or "Unused: Backpack [ ]"
            backpackBtn.BackgroundTransparency = isPack and 0.25 or 0.68

            planetalBtn.Text = (not isPack) and "Unused: Planetal [✓]" or "Unused: Planetal [ ]"
            planetalBtn.BackgroundTransparency = (not isPack) and 0.25 or 0.68
        end
    end

    backpackBtn = makeWhiteBtn(miscPage, 0.05, 6, 0.435, 28, "Unused: Backpack [✓]", function()
        settings.unusedMode = "Backpack"
        updateUnusedModeButtons()
    end)

    planetalBtn = makeWhiteBtn(miscPage, 0.515, 6, 0.435, 28, "Unused: Planetal [ ]", function()
        settings.unusedMode = "Planetal"
        updateUnusedModeButtons()
    end)

    makeWhiteBtn(miscPage, 0.05, 40, 0.435, 28, "FE Bypass: [✓]", function(b)
        settings.feBypass = not settings.feBypass
        b.Text = settings.feBypass and "FE Bypass: [✓]" or "FE Bypass: [ ]"
        b.BackgroundTransparency = settings.feBypass and 0.25 or 0.68
        if settings.feBypass then
            refreshHats()
        end
    end)

    makeWhiteBtn(miscPage, 0.515, 40, 0.435, 28, "Bypass + Spawn 21", function()
        runFE64Spawn()
    end)

    stopBtn = makeWhiteBtn(miscPage, 0.05, 74, 0.90, 32, "Stop All & Collapse Back: [ ]", function(b)
        settings.stopped = not settings.stopped
        if settings.stopped then
            b.Text = "Stop All & Collapse Back: [✓]"
            b.BackgroundTransparency = 0.25
        else
            b.Text = "Stop All & Collapse Back: [ ]"
            b.BackgroundTransparency = 0.6
            resetTailChain()
        end
        updateModeCheckboxes()
    end)

    local miscInfo = Instance.new("TextLabel")
    miscInfo.Size = UDim2.new(0.90, 0, 0, 56)
    miscInfo.Position = UDim2.new(0.05, 0, 0, 112)
    miscInfo.BackgroundTransparency = 1
    miscInfo.Text = "FE Bypass moves accessory wrappers into Workspace so all 21 real hats stay active. Tap Bypass + Spawn 21 if any batch was rate-limited."
    miscInfo.TextColor3 = Color3.fromRGB(255, 255, 255)
    miscInfo.Font = Enum.Font.Gotham
    miscInfo.TextSize = 10
    miscInfo.TextWrapped = true
    miscInfo.TextYAlignment = Enum.TextYAlignment.Top
    miscInfo.Parent = miscPage
    addTextShadow(miscInfo)

    updateUnusedModeButtons()
end

updateModeCheckboxes()
refreshHats()

local goldenAngle = math.pi * (3 - math.sqrt(5))
local smoothCFrames = {}

local function packHatOnBack(handle, index)
    local row = math.floor((index - 1) / 8)
    local col = ((index - 1) % 8) - 3.5
    local packOffset = CFrame.new(col * 0.14, 0.35 - (row * 0.14), 0.72 + (row * 0.10))
    local cf = hrp.CFrame * packOffset
    smoothCFrames[handle] = cf
    handle.CFrame = cf
    handle.Velocity = Vector3.new(0, 25.1, 0)
    handle.RotVelocity = Vector3.zero
end

local function orbitHatPlanetal(handle, index, totalUnused, planetAngle)
    local band = (index % 3)
    local orbitR = 3.2 + (band * 1.15)
    local dir = (band == 1) and -1 or 1
    local theta = (planetAngle * dir * (1 + band * 0.25)) + (index * (math.pi * 2 / math.max(1, totalUnused)))
    local tilt = CFrame.Angles(math.rad((band - 1) * 24), 0, math.rad((band - 1) * 14))
    local localOrbit = Vector3.new(math.cos(theta) * orbitR, math.sin(theta * 2) * 0.35, math.sin(theta) * orbitR)
    local worldPos = hrp.Position + (tilt * localOrbit)
    local cf = CFrame.new(worldPos) * CFrame.Angles(0, theta * 2, 0)
    smoothCFrames[handle] = cf
    handle.CFrame = cf
    handle.Velocity = Vector3.new(0, 25.1, 0)
    handle.RotVelocity = Vector3.zero
end
-- ==========================================
-- KITTYUI BY LUCY_817232 (PART 14 / 14)
-- ==========================================
local angle, bobTimer, drawTimer, planetTimer = 0, 0, 0, 0
local connection
connection = RunService.Heartbeat:Connect(function(dt)
    if not char or not char.Parent or not hrp or not hrp.Parent then
        connection:Disconnect()
        gui:Destroy()
        return
    end

    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then
        if settings.walkSpeed ~= 16 then hum.WalkSpeed = settings.walkSpeed end
        if settings.jumpPower ~= 50 then
            hum.UseJumpPower = true
            hum.JumpPower = settings.jumpPower
        end
        if settings.swimEnabled and hum:GetState() ~= Enum.HumanoidStateType.Swimming then
            hum:ChangeState(Enum.HumanoidStateType.Swimming)
        end
        if settings.flyEnabled and flyBV and flyBG then
            local cam = workspace.CurrentCamera
            local moveDir = hum.MoveDirection
            if cam then
                flyBG.CFrame = cam.CFrame
                if moveDir.Magnitude > 0 then
                    local camFlat = Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z)
                    local forwardAmt = (camFlat.Magnitude > 0) and moveDir:Dot(camFlat.Unit) or 0
                    local rightAmt = moveDir:Dot(cam.CFrame.RightVector)
                    local flyVec = (cam.CFrame.LookVector * forwardAmt) + (cam.CFrame.RightVector * rightAmt)
                    flyBV.Velocity = (flyVec.Magnitude > 0) and (flyVec.Unit * settings.flySpeed) or Vector3.zero
                else
                    flyBV.Velocity = Vector3.zero
                end
            end
        end
    end

    if settings.noclipEnabled then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end

    local totalHats = #hats
    if totalHats == 0 then return end

    if settings.stopped then
        for i, handle in ipairs(hats) do
            if handle and handle.Parent then
                packHatOnBack(handle, i)
            end
        end
        return
    end

    local activeLimit = math.min(totalHats, settings.activeCount)
    local effectiveActive = activeLimit

    planetTimer = planetTimer + dt * math.max(1.2, settings.speed * 0.7)
    local unusedTotal = totalHats - effectiveActive

    for i = effectiveActive + 1, totalHats do
        local handle = hats[i]
        if handle and handle.Parent then
            local uIdx = i - effectiveActive
            if settings.unusedMode == "Planetal" then
                orbitHatPlanetal(handle, uIdx, unusedTotal, planetTimer)
            else
                packHatOnBack(handle, uIdx)
            end
        end
    end

    angle = angle + dt * settings.speed
    bobTimer = bobTimer + dt * settings.bobSpeed
    drawTimer = drawTimer + dt * (settings.speed * 0.25)

    local tiltCF = CFrame.Angles(math.rad(settings.angle), 0, 0)
    local count = math.max(1, effectiveActive)

    if settings.mode == "DragonTail" then
        local maxLinkDist = math.max(0.28, settings.radius * 0.10)
        local liftStep = (settings.angle / 90) * 0.06
        local rootAnchor = (hrp.CFrame * CFrame.new(0, -0.95 + settings.height, 0.65)).Position

        if not tailNodes[1] or (tailNodes[1] - rootAnchor).Magnitude > 25 then
            resetTailChain()
        end
        tailNodes[1] = rootAnchor

        for i = 1, count do
            local handle = hats[i]
            if handle and handle.Parent then
                if i > 1 then
                    local leaderPos = tailNodes[i - 1]
                    local backDir = -hrp.CFrame.LookVector
                    local currentPos = tailNodes[i] or (leaderPos + backDir * maxLinkDist)
                    local waveY = settings.bobEnabled and (math.sin(bobTimer - i * 0.45) * (settings.bobHeight * 0.05)) or 0
                    currentPos = currentPos + Vector3.new(0, liftStep + waveY, 0)
                    local diff = currentPos - leaderPos
                    local dist = diff.Magnitude
                    if dist > maxLinkDist then
                        currentPos = leaderPos + (diff.Unit * maxLinkDist)
                    elseif dist < 0.001 then
                        currentPos = leaderPos + (backDir * maxLinkDist)
                    end
                    tailNodes[i] = currentPos
                end

                local pos = tailNodes[i]
                local targetLook = (i == 1) and (hrp.CFrame * CFrame.new(0, -0.95 + settings.height, 0)).Position or tailNodes[i - 1]
                local cf
                if (targetLook - pos).Magnitude > 0.01 then
                    cf = CFrame.lookAt(pos, targetLook)
                else
                    cf = CFrame.new(pos) * hrp.CFrame.Rotation
                end
                smoothCFrames[handle] = cf
                handle.CFrame = cf
                handle.Velocity = Vector3.new(0, 25.1, 0)
                handle.RotVelocity = Vector3.zero
            end
        end
    else
        for i = 1, count do
            local handle = hats[i]
            if handle and handle.Parent then
                local offset = angle + (i * (math.pi * 2 / count))
                local phase = settings.bobSync and 0 or (i * 0.7)
                local verticalBob = settings.bobEnabled and (math.sin(bobTimer + phase) * settings.bobHeight) or 0
                local localPos
                local strokeAngle = 0

                if settings.mode == "WordText" then
                    local numLetters = math.max(1, #letterStrokes)
                    local baseHats = math.floor(count / numLetters)
                    local extraHats = count % numLetters

                    local letterIdx = 1
                    local indexInLetter = 0
                    local hatsForThisLetter = 1
                    local acc = 0

                    for l = 1, numLetters do
                        local alloc = baseHats + ((l <= extraHats) and 1 or 0)
                        if i <= acc + alloc then
                            letterIdx = l
                            indexInLetter = i - acc - 1
                            hatsForThisLetter = math.max(1, alloc)
                            break
                        end
                        acc = acc + alloc
                    end

                    local stroke = letterStrokes[letterIdx] or letterStrokes[1]
                    local baseT = (hatsForThisLetter > 1) and (indexInLetter / (hatsForThisLetter - 1)) or 0.5
                    local tNorm
                    if hatsForThisLetter == 1 then
                        tNorm = (settings.speed > 0) and (1 - math.abs((drawTimer % 2) - 1)) or 0.5
                    else
                        local stepSpan = 1 / (hatsForThisLetter - 1)
                        local shimmer = (settings.speed > 0) and (math.sin(drawTimer * 2.5) * (stepSpan * 0.35)) or 0
                        tNorm = math.clamp(baseT + shimmer, 0, 1)
                    end
                    local pt, dir = sampleStroke(stroke, tNorm)

                    local wordAutoScale = (numLetters > 5) and math.clamp(5 / numLetters, 0.35, 1) or 1
                    local letterScaleX = math.max(0.55, settings.radius * 0.45 * wordAutoScale)
                    local letterScaleY = letterScaleX * 1.45
                    localPos = Vector3.new(pt.X * letterScaleX, (pt.Y * letterScaleY) + 3.8 + (letterScaleY * 0.4) + verticalBob, 0)

                    local scaledDirX = dir.X * letterScaleX
                    local scaledDirY = dir.Y * letterScaleY
                    strokeAngle = math.atan2(scaledDirY, scaledDirX)
                elseif settings.mode == "Crown" then
                    local crownR = math.max(1.2, settings.radius * 0.32)
                    local spikeY = math.abs(math.sin(offset * 2.5)) * (crownR * 0.75)
                    localPos = Vector3.new(math.cos(offset) * crownR, 2.6 + spikeY + verticalBob, math.sin(offset) * crownR)
                elseif settings.mode == "Wings" then
                    local side = (i % 2 == 0) and 1 or -1
                    local wingIdx = math.ceil(i / 2)
                    local wingTotal = math.ceil(count / 2)
                    local t = wingIdx / math.max(1, wingTotal)
                    local flap = math.sin(angle * 2.5) * 0.45
                    local span = (1.2 + t * settings.radius * 0.85)
                    local wx = side * math.cos(flap) * span
                    local wy = 1.2 + math.sin(t * math.pi * 0.85) * (settings.radius * 0.55) - (t * 0.8) + verticalBob
                    local wz = 1.4 + math.sin(flap) * span * 0.6
                    localPos = Vector3.new(wx, wy, wz)
                elseif settings.mode == "DNAHelix" then
                    local strand = (i % 2 == 0) and 0 or math.pi
                    local tier = (i - 1) / math.max(1, count - 1)
                    local twist = (tier * math.pi * 4) + angle
                    local dnaR = math.max(1.2, settings.radius * 0.45)
                    localPos = Vector3.new(math.cos(twist + strand) * dnaR, -2.5 + (tier * 7) + verticalBob, math.sin(twist + strand) * dnaR)
                elseif settings.mode == "Atom" then
                    local ringIdx = (i % 3)
                    local atomR = math.max(2.0, settings.radius * 0.75)
                    local theta = (angle * 1.8) + (i * (math.pi * 2 / math.max(1, count / 3)))
                    local ringTilt = CFrame.Angles(math.rad(60), math.rad(ringIdx * 120), 0)
                    local orbitPt = ringTilt * Vector3.new(math.cos(theta) * atomR, 0, math.sin(theta) * atomR)
                    localPos = orbitPt + Vector3.new(0, 1.0 + verticalBob, 0)
                elseif settings.mode == "Star" then
                    local starR = math.max(1.5, settings.radius * 0.65)
                    local rWave = starR * (0.55 + 0.45 * math.cos(5 * offset))
                    localPos = Vector3.new(math.cos(offset) * rWave, math.sin(offset) * rWave + 2.5 + verticalBob, 2.2)
                elseif settings.mode == "Galaxy" then
                    local arm = i % 3
                    local tier = i / count
                    local galR = 1.2 + (tier * settings.radius * 1.1)
                    local spiralTheta = (tier * math.pi * 3) + (arm * (math.pi * 2 / 3)) + angle
                    localPos = Vector3.new(math.cos(spiralTheta) * galR, verticalBob, math.sin(spiralTheta) * galR)
                elseif settings.mode == "Cube" then
                    local s = math.max(1.5, settings.radius * 0.55)
                    local corner = (i - 1) % 8
                    local cx = ((corner % 2 == 0) and 1 or -1) * s
                    local cy = ((math.floor(corner / 2) % 2 == 0) and 1 or -1) * s
                    local cz = ((math.floor(corner / 4) % 2 == 0) and 1 or -1) * s
                    local spinCube = CFrame.Angles(angle * 0.7, angle, angle * 0.5)
                    localPos = (spinCube * Vector3.new(cx, cy, cz)) + Vector3.new(0, 1.5 + verticalBob, 0)
                elseif settings.mode == "Infinity" then
                    local scale = math.max(1.5, settings.radius * 0.65)
                    local denom = 1 + (math.sin(offset) ^ 2)
                    local ix = (scale * math.cos(offset)) / denom
                    local iy = (scale * math.sin(offset) * math.cos(offset)) / denom
                    localPos = Vector3.new(ix, iy + 2.5 + verticalBob, 2.2)
                elseif settings.mode == "DomainSphere" then
                    local yNorm = 1 - ((i - 0.5) / count) * 2
                    local rAtY = math.sqrt(math.max(0, 1 - yNorm * yNorm))
                    local theta = (i * goldenAngle) + angle
                    local currentR = settings.radius + (verticalBob * 0.5)
                    localPos = Vector3.new(math.cos(theta) * rAtY * currentR, yNorm * currentR, math.sin(theta) * rAtY * currentR)
                elseif settings.mode == "Heart" then
                    local t = offset
                    local scale = settings.radius * 0.25
                    local hx = 16 * (math.sin(t) ^ 3) * scale
                    local hy = (13 * math.cos(t) - 5 * math.cos(2 * t) - 2 * math.cos(3 * t) - math.cos(4 * t)) * scale
                    localPos = Vector3.new(hx, hy + 2.5 + verticalBob, 2.2)
                elseif settings.mode == "Ring" then
                    localPos = Vector3.new(math.cos(offset) * settings.radius, verticalBob, math.sin(offset) * settings.radius)
                elseif settings.mode == "Halo" then
                    localPos = Vector3.new(math.cos(offset) * (settings.radius * 0.5), 2.5 + verticalBob, math.sin(offset) * (settings.radius * 0.5))
                elseif settings.mode == "Wave" then
                    localPos = Vector3.new(math.cos(offset) * settings.radius, math.sin(offset * 2) * 1.5 + verticalBob, math.sin(offset) * settings.radius)
                elseif settings.mode == "Figure8" then
                    localPos = Vector3.new(math.sin(offset) * settings.radius, verticalBob, math.sin(offset * 2) * (settings.radius * 0.6))
                elseif settings.mode == "BackWheel" then
                    localPos = Vector3.new(math.cos(offset) * settings.radius, math.sin(offset) * settings.radius + verticalBob, 2.2)
                elseif string.sub(settings.mode, 1, 7) == "Tornado" then
                    local tier = (i - 1) / math.max(1, count - 1)
                    local maxR = math.max(1.2, settings.radius * 0.65)
                    local r
                    if settings.mode == "TornadoWedge" then
                        r = 0.6 + (tier ^ 1.8) * maxR
                    elseif settings.mode == "TornadoCylinder" then
                        r = maxR * 0.55
                    elseif settings.mode == "TornadoHourglass" then
                        r = 0.7 + (math.abs(tier - 0.5) * 2) * maxR
                    else
                        r = 0.8 + (tier * maxR)
                    end
                    local spinTheta = (angle * 2.2) + (tier * math.pi * 6)
                    local vortexHeight = -1.5 + (tier * math.max(5.5, settings.radius * 1.35))
                    localPos = Vector3.new(math.cos(spinTheta) * r, vortexHeight + verticalBob, math.sin(spinTheta) * r)
                elseif settings.mode == "SolarSystem" then
                    local layerStep = math.max(0.65, settings.radius * 0.18)
                    local orbitR = 2.4 + ((i - 1) * layerStep)
                    local planetSpeed = 1.6 / math.sqrt(i)
                    local planetTheta = (angle * planetSpeed) + (i * 1.35)
                    local inclination = math.sin(planetTheta) * math.min(1.5, (i * 0.08))
                    localPos = Vector3.new(math.cos(planetTheta) * orbitR, inclination + verticalBob, math.sin(planetTheta) * orbitR)
                end

                local rotatedPos = (tiltCF * localPos) + Vector3.new(0, settings.height, 0)
                local worldPos
                if settings.mode == "Heart" or settings.mode == "BackWheel" or settings.mode == "WordText" or settings.mode == "Wings" or settings.mode == "Star" or settings.mode == "Infinity" then
                    worldPos = hrp.CFrame:PointToWorldSpace(rotatedPos)
                else
                    worldPos = hrp.Position + rotatedPos
                end

                local targetCF
                if settings.mode == "WordText" then
                    local dynamicRot = CFrame.Angles(0, 0, strokeAngle)
                    targetCF = CFrame.new(worldPos) * hrp.CFrame.Rotation * tiltCF * dynamicRot
                else
                    local rot = settings.spinSelf and CFrame.Angles(0, offset * 2, 0) or CFrame.Angles(0, 0, 0)
                    targetCF = CFrame.new(worldPos) * tiltCF * rot
                end

                smoothCFrames[handle] = targetCF
                handle.CFrame = targetCF

                handle.Velocity = Vector3.new(0, 25.1, 0)
                handle.RotVelocity = Vector3.zero
            end
        end
    end
end)


local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")

local ICON_ASSET_ID = "rbxassetid://81069588413317"

local REPO_RAW = "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-Hub-V8/main/"
local BUILD_ID = "v8"

local HUB_CANDIDATES = {
    "src/core/hub.lua",
    "core/hub.lua",
    "hub.lua",
}

local DEVICE_OPTIONS = {
    {id = "Tablet", label = "Tablet", desc = "Ecrã grande touch + UI adaptada"},
    {id = "Mobile", label = "Mobile (Celular)", desc = "Controlos touch compactos"},
    {id = "PC", label = "PC", desc = "Teclado, rato e atalho F8"},
    {id = "VR", label = "VR", desc = "Modo launcher VR (Meta Quest)"},
}

local player = Players.LocalPlayer
if not player then return end

local playerGui = player:FindFirstChildOfClass("PlayerGui")
    or player:WaitForChild("PlayerGui", 15)

if not playerGui then return end

local cancelled = false

local function httpGetDetailed(url)
    local ok, result = pcall(function()
        return game:HttpGet(url, true)
    end)

    if not ok then
        ok, result = pcall(function()
            return game:HttpGet(url)
        end)
    end

    if not ok or type(result) ~= "string" then
        return nil, "Erro HttpGet: " .. tostring(result)
    end

    if #result < 15 then
        return nil, "Resposta vazia ou curta"
    end

    result = result:gsub("\r\n", "\n")

    local head = result:sub(1, 220):lower()

    if head:find("<!doctype html", 1, true)
        or head:find("<html", 1, true)
        or head:find("404: not found", 1, true) then
        return nil, "404 ou HTML recebido"
    end

    return result, nil
end

local function fetchRaw(path)
    if cancelled then
        return nil, "Cancelado"
    end

    local clean = tostring(path or ""):gsub("^/+", "")

    if clean == "" then
        return nil, "Caminho vazio"
    end

    local nonce = tostring(os.clock()):gsub("%.", "")

    local source, reason = httpGetDetailed(
        REPO_RAW .. clean .. "?cb=" .. nonce
    )

    if source then
        return source
    end

    return httpGetDetailed(REPO_RAW .. clean)
end

local function compileSource(source, name)
    local fn, err = loadstring(source, name)

    if not fn then
        return nil, "Erro ao compilar " .. name .. ": " .. tostring(err)
    end

    return fn
end

local function autoSuggestDevice()
    local ok, enabled = pcall(function()
        return game:GetService("VRService").VREnabled
    end)

    if ok and enabled then
        return "VR"
    end

    if GuiService:IsTenFootInterface() then
        return "PC"
    end

    if UserInputService.TouchEnabled
        and not UserInputService.KeyboardEnabled then

        local camera = workspace.CurrentCamera
        local vp = camera and camera.ViewportSize
            or Vector2.new(1280, 720)

        local diag = math.sqrt(vp.X^2 + vp.Y^2)

        return (diag >= 1350 and math.min(vp.X, vp.Y) >= 700)
            and "Tablet" or "Mobile"
    end

    return "PC"
end

-- MADE BY SPLASH

local function showMadeBySplash()
    local old = playerGui:FindFirstChild("YuriHubSplash")
    if old then old:Destroy() end

    local gui = Instance.new("ScreenGui")
    gui.Name = "YuriHubSplash"
    gui.IgnoreGuiInset = true
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 1000
    gui.Parent = playerGui

    local bg = Instance.new("Frame")
    bg.Size = UDim2.fromScale(1, 1)
    bg.BackgroundColor3 = Color3.fromRGB(12, 8, 18)
    bg.BorderSizePixel = 0
    bg.Parent = gui

    local holder = Instance.new("Frame")
    holder.Size = UDim2.fromOffset(440, 110)
    holder.Position = UDim2.new(0.5, -220, 0.5, -55)
    holder.BackgroundTransparency = 1
    holder.Parent = bg

    local made = Instance.new("TextLabel")
    made.Size = UDim2.new(1, 0, 0, 36)
    made.Position = UDim2.fromOffset(0, 8)
    made.BackgroundTransparency = 1
    made.Text = "made by"
    made.TextColor3 = Color3.new(1, 1, 1)
    made.TextTransparency = 1
    made.Font = Enum.Font.GothamBold
    made.TextSize = 26
    made.Parent = holder

    local author = Instance.new("TextLabel")
    author.Size = UDim2.new(1, 0, 0, 42)
    author.Position = UDim2.fromOffset(0, 56)
    author.BackgroundTransparency = 1
    author.Text = "giselecorreglian"
    author.TextColor3 = Color3.fromRGB(185, 105, 255)
    author.TextTransparency = 1
    author.Font = Enum.Font.GothamBold
    author.TextSize = 30
    author.Parent = holder

    TweenService:Create(made, TweenInfo.new(0.45), {
        TextTransparency = 0,
        Position = UDim2.fromOffset(0, 4)
    }):Play()

    task.wait(0.65)

    TweenService:Create(author, TweenInfo.new(0.55), {
        TextTransparency = 0,
        Position = UDim2.fromOffset(0, 44)
    }):Play()

    task.wait(1.35)

    local a = TweenService:Create(made, TweenInfo.new(0.35), {
        TextTransparency = 1
    })

    local b = TweenService:Create(author, TweenInfo.new(0.35), {
        TextTransparency = 1
    })

    local c = TweenService:Create(bg, TweenInfo.new(0.35), {
        BackgroundTransparency = 1
    })

    a:Play()
    b:Play()
    c:Play()
    c.Completed:Wait()

    gui:Destroy()
end

showMadeBySplash()

-- LOADING SCREEN

local function createLoading()
    for _, name in ipairs({
        "YuriHubLoading",
        "DeviceSelectorYuriHubV8",
        "YuriHubV8_LoadError"
    }) do
        local old = playerGui:FindFirstChild(name)
        if old then old:Destroy() end
    end

    local gui = Instance.new("ScreenGui")
    gui.Name = "YuriHubLoading"
    gui.IgnoreGuiInset = true
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 999
    gui.Parent = playerGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(420, 186)
    frame.Position = UDim2.new(0.5, -210, 0.5, -93)
    frame.BackgroundColor3 = Color3.fromRGB(18, 11, 28)
    frame.BorderSizePixel = 0
    frame.Parent = gui

    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(168, 85, 247)
    stroke.Thickness = 1.6
    stroke.Parent = frame

    local icon = Instance.new("ImageLabel")
    icon.Size = UDim2.fromOffset(72, 72)
    icon.Position = UDim2.fromOffset(16, 20)
    icon.BackgroundTransparency = 1
    icon.Image = ICON_ASSET_ID
    icon.Parent = frame

    Instance.new("UICorner", icon).CornerRadius = UDim.new(1, 0)

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -146, 0, 24)
    title.Position = UDim2.fromOffset(98, 14)
    title.BackgroundTransparency = 1
    title.Text = "YURI HUB V8"
    title.TextColor3 = Color3.fromRGB(247, 238, 255)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 18
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = frame

    local credit = Instance.new("TextLabel")
    credit.Size = UDim2.new(1, -114, 0, 18)
    credit.Position = UDim2.fromOffset(98, 40)
    credit.BackgroundTransparency = 1
    credit.Text = "made by giselecorreglian"
    credit.TextColor3 = Color3.fromRGB(196, 181, 253)
    credit.Font = Enum.Font.GothamSemibold
    credit.TextSize = 12
    credit.TextXAlignment = Enum.TextXAlignment.Left
    credit.Parent = frame

    local status = Instance.new("TextLabel")
    status.Name = "Status"
    status.Size = UDim2.new(1, -114, 0, 44)
    status.Position = UDim2.fromOffset(98, 60)
    status.BackgroundTransparency = 1
    status.Text = "A preparar..."
    status.TextColor3 = Color3.fromRGB(216, 180, 254)
    status.Font = Enum.Font.Gotham
    status.TextSize = 11
    status.TextWrapped = true
    status.TextXAlignment = Enum.TextXAlignment.Left
    status.Parent = frame

    local pct = Instance.new("TextLabel")
    pct.Size = UDim2.fromOffset(60, 18)
    pct.Position = UDim2.new(1, -76, 1, -56)
    pct.BackgroundTransparency = 1
    pct.Text = "0%"
    pct.TextColor3 = Color3.fromRGB(216, 180, 254)
    pct.Font = Enum.Font.GothamBold
    pct.TextSize = 11
    pct.Parent = frame

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -32, 0, 10)
    bar.Position = UDim2.new(0, 16, 1, -30)
    bar.BackgroundColor3 = Color3.fromRGB(45, 28, 66)
    bar.BorderSizePixel = 0
    bar.Parent = frame

    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(168, 85, 247)
    fill.BorderSizePixel = 0
    fill.Parent = bar

    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local startClock = os.clock()
    local bopClock = 0

    local bopConn = RunService.RenderStepped:Connect(function(dt)
        bopClock += math.min(dt, 0.05) * 7.5

        if icon.Parent then
            icon.Rotation = math.sin(bopClock * 0.5) * 5
            icon.Position = UDim2.fromOffset(
                16,
                20 - math.abs(math.sin(bopClock)) * 4
            )
        end
    end)

    local function stopBop()
        if bopConn then
            bopConn:Disconnect()
            bopConn = nil
        end
    end

    local function setStatus(message, progress)
        if status.Parent then
            status.Text = tostring(message)
        end

        if type(progress) == "number" then
            local value = math.clamp(progress, 0, 1)
            fill.Size = UDim2.new(value, 0, 1, 0)
            pct.Text = math.floor(value * 100) .. "%"
        end
    end

    return gui, frame, setStatus, stopBop
end

local loadingGui, panelFrame, setStatus, stopBop = createLoading()

local function closeLoading()
    stopBop()
    if loadingGui and loadingGui.Parent then
        loadingGui:Destroy()
    end
end

local function showError(message)
    stopBop()

    setStatus("Erro: " .. tostring(message), 1)

    warn("[YURI HUB V8] " .. tostring(message))

    local retry = Instance.new("TextButton")
    retry.Size = UDim2.fromOffset(120, 28)
    retry.Position = UDim2.new(1, -136, 1, -50)
    retry.BackgroundColor3 = Color3.fromRGB(124, 58, 237)
    retry.Text = "Fechar"
    retry.TextColor3 = Color3.new(1, 1, 1)
    retry.Font = Enum.Font.GothamBold
    retry.TextSize = 12
    retry.Parent = panelFrame

    Instance.new("UICorner", retry).CornerRadius = UDim.new(0, 6)

    retry.MouseButton1Click:Connect(closeLoading)
end

-- DEVICE SELECTOR

local function promptDeviceSelection()
    local suggested = autoSuggestDevice()

    local gui = Instance.new("ScreenGui")
    gui.Name = "DeviceSelectorYuriHubV8"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 999
    gui.Parent = playerGui

    local box = Instance.new("Frame")
    box.Size = UDim2.fromOffset(420, 310)
    box.Position = UDim2.new(0.5, -210, 0.5, -155)
    box.BackgroundColor3 = Color3.fromRGB(18, 11, 28)
    box.BorderSizePixel = 0
    box.Parent = gui

    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 14)

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(168, 85, 247)
    stroke.Thickness = 1.6
    stroke.Parent = box

    local heading = Instance.new("TextLabel")
    heading.Size = UDim2.new(1, -24, 0, 28)
    heading.Position = UDim2.fromOffset(12, 12)
    heading.BackgroundTransparency = 1
    heading.Text = "Selecione o seu dispositivo"
    heading.TextColor3 = Color3.fromRGB(247, 238, 255)
    heading.Font = Enum.Font.GothamBold
    heading.TextSize = 18
    heading.TextXAlignment = Enum.TextXAlignment.Left
    heading.Parent = box

    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1, -24, 0, 20)
    sub.Position = UDim2.fromOffset(12, 38)
    sub.BackgroundTransparency = 1
    sub.Text = "Sugestão automática: " .. suggested
    sub.TextColor3 = Color3.fromRGB(196, 181, 253)
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 12
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.Parent = box

    local grid = Instance.new("Frame")
    grid.Size = UDim2.new(1, -24, 1, -76)
    grid.Position = UDim2.fromOffset(12, 64)
    grid.BackgroundTransparency = 1
    grid.Parent = box

    local layout = Instance.new("UIGridLayout")
    layout.CellSize = UDim2.new(0.5, -6, 0.5, -6)
    layout.CellPadding = UDim2.fromOffset(12, 12)
    layout.Parent = grid

    local chosen
    local done = false

    for _, opt in ipairs(DEVICE_OPTIONS) do
        local btn = Instance.new("TextButton")
        btn.BackgroundColor3 = opt.id == suggested
            and Color3.fromRGB(64, 34, 102)
            or Color3.fromRGB(36, 22, 54)

        btn.Text = ""
        btn.BorderSizePixel = 0
        btn.Parent = grid

        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -14, 0, 26)
        lbl.Position = UDim2.fromOffset(7, 14)
        lbl.BackgroundTransparency = 1
        lbl.Text = opt.label
        lbl.TextColor3 = Color3.fromRGB(247, 238, 255)
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 15
        lbl.Parent = btn

        local desc = Instance.new("TextLabel")
        desc.Size = UDim2.new(1, -14, 0, 38)
        desc.Position = UDim2.fromOffset(7, 42)
        desc.BackgroundTransparency = 1
        desc.Text = opt.desc
        desc.TextColor3 = Color3.fromRGB(205, 182, 235)
        desc.Font = Enum.Font.Gotham
        desc.TextSize = 11
        desc.TextWrapped = true
        desc.Parent = btn

        btn.MouseButton1Click:Connect(function()
            chosen = opt.id
            done = true
        end)
    end

    while not done and gui.Parent do
        task.wait(0.05)
    end

    if gui.Parent then
        gui:Destroy()
    end

    return chosen
end

-- FIND HUB

local selectedPath
local hubSource
local lastError = "hub.lua não encontrado."

setStatus("A procurar hub.lua...", 0.15)

for i, path in ipairs(HUB_CANDIDATES) do
    if cancelled then
        closeLoading()
        return
    end

    setStatus("A procurar " .. path .. "...", 0.2 + i * 0.15)

    local source, err = fetchRaw(path)

    if source then
        selectedPath = path
        hubSource = source
        break
    end

    if err then
        lastError = err
    end
end

if not hubSource then
    showError(lastError)
    return
end

setStatus("A compilar Yuri Hub V8...", 0.82)

local hubFunction, compileError = compileSource(
    hubSource,
    selectedPath
)

if not hubFunction then
    showError(compileError)
    return
end

setStatus("Carregamento concluído!", 1)

task.wait(0.4)
closeLoading()

local selectedDevice = promptDeviceSelection()

if not selectedDevice then
    return
end

local function fetchScoped(path)
    return fetchRaw(path)
end

local success, err = pcall(function()
    hubFunction({
        repoRaw = REPO_RAW,
        buildId = BUILD_ID,
        fetchRaw = fetchScoped,
        device = selectedDevice,
        isVR = selectedDevice == "VR",
    })
end)

if not success then
    warn("[YURI HUB V8] Erro ao iniciar: " .. tostring(err))
end

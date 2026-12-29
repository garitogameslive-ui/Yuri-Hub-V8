-- YURI HUB V8 | hub.lua
local args = ...
args = type(args) == "table" and args or {}

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")
local Workspace = workspace

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer and (LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 15))
if not PlayerGui then return end

local ICON_ASSET_ID = args.iconAssetId or "rbxassetid://81069588413317"
local AUTHOR = args.author or "giselecorreglian"
local DEVICE = args.device or "PC"

local HUB_NAME = "YuriHubV8_Main"
local GAME_WIN_NAME = "YuriHubV8_GameWindows"
local CONFIG_FOLDER = "YuriHubV8"
local CONFIG_FILE = CONFIG_FOLDER .. "/config_v8.json"

for _, n in ipairs({ HUB_NAME, GAME_WIN_NAME, "YuriHubV8_Mini", "YuriHubV8_Toasts" }) do
	local old = PlayerGui:FindFirstChild(n)
	if old then pcall(function() old:Destroy() end) end
end

local Config = {
	WalkSpeed = 16, WalkSpeedEnabled = false,
	JumpPower = 50, JumpPowerEnabled = false,
	FOV = 70, FOVEnabled = false,
	Gravity = 196.2, GravityEnabled = false,
	InfJump = false, Noclip = false, Fly = false, FlySpeed = 65,
	Spin = false, AntiAFK = true,
	ESP = false, ESPBox = false, ESPNames = true, ESPDist = true, ESPTeam = true, ESPTracers = false,
	Fullbright = false, NoFog = false, NoShadows = false,
	ActiveGame = "Universal",
}

local function saveConfig()
	pcall(function()
		if type(writefile) == "function" then
			if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder(CONFIG_FOLDER) then
				makefolder(CONFIG_FOLDER)
			end
			writefile(CONFIG_FILE, HttpService:JSONEncode(Config))
		end
	end)
end

local function loadConfig()
	pcall(function()
		if type(isfile) == "function" and type(readfile) == "function" and isfile(CONFIG_FILE) then
			local d = HttpService:JSONDecode(readfile(CONFIG_FILE))
			if type(d) == "table" then
				for k, v in pairs(d) do
					if Config[k] ~= nil and type(Config[k]) == type(v) then
						Config[k] = v
					end
				end
			end
		end
	end)
end
loadConfig()

local State = {
	Destroyed = false,
	Connections = {},
	ESP = {},
	Tracers = {},
	FlyBV = nil,
	FlyBG = nil,
	CartoonParts = {},
}

local function track(c) if c then table.insert(State.Connections, c) end return c end
local function getChar() return LocalPlayer.Character end
local function getHum() local c = getChar(); return c and c:FindFirstChildOfClass("Humanoid") end
local function getRoot() local c = getChar(); return c and c:FindFirstChild("HumanoidRootPart") end

-- Toast
local toastGui = Instance.new("ScreenGui")
toastGui.Name = "YuriHubV8_Toasts"; toastGui.ResetOnSpawn = false; toastGui.IgnoreGuiInset = true; toastGui.DisplayOrder = 300; toastGui.Parent = PlayerGui
local toastHolder = Instance.new("Frame", toastGui)
toastHolder.Size = UDim2.fromOffset(300, 180); toastHolder.Position = UDim2.new(1, -314, 0, 14); toastHolder.BackgroundTransparency = 1
Instance.new("UIListLayout", toastHolder).Padding = UDim.new(0, 6)

local function notify(title, msg, col)
	col = col or Color3.fromRGB(168, 85, 247)
	local card = Instance.new("Frame", toastHolder)
	card.Size = UDim2.new(1, 0, 0, 44); card.BackgroundColor3 = Color3.fromRGB(18, 15, 28); card.BorderSizePixel = 0
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)
	local st = Instance.new("UIStroke", card); st.Color = col; st.Thickness = 1.4
	local t = Instance.new("TextLabel", card); t.Size = UDim2.new(1, -10, 0, 18); t.Position = UDim2.fromOffset(6, 3); t.BackgroundTransparency = 1; t.Text = title; t.TextColor3 = col; t.Font = Enum.Font.GothamBold; t.TextSize = 11; t.TextXAlignment = Enum.TextXAlignment.Left
	local m = Instance.new("TextLabel", card); m.Size = UDim2.new(1, -10, 0, 18); m.Position = UDim2.fromOffset(6, 21); m.BackgroundTransparency = 1; m.Text = msg; m.TextColor3 = Color3.new(1,1,1); m.Font = Enum.Font.Gotham; m.TextSize = 10; m.TextXAlignment = Enum.TextXAlignment.Left
	task.delay(2.4, function() if card.Parent then pcall(function() card:Destroy() end) end end)
end

-- Cartoon Fall: Part 2048
local function createCartoonPart2048(mode)
	local root = getRoot()
	local basePos = root and (root.Position - Vector3.new(0, 16, 0)) or Vector3.new(0, -16, 0)
	local sizeVec = (mode == "cube") and Vector3.new(2048, 2048, 2048) or Vector3.new(2048, 24, 2048)

	local part = Instance.new("Part")
	part.Name = "YuriHub_CartoonFall_2048"
	part.Size = sizeVec
	part.Position = (mode == "cube") and (basePos - Vector3.new(0, 1024, 0)) or basePos
	part.Anchored = true
	part.CanCollide = true
	part.Material = Enum.Material.SmoothPlastic
	part.Color = Color3.fromRGB(168, 85, 247)
	part.Transparency = (mode == "cube") and 0.65 or 0.15
	part.Parent = Workspace

	table.insert(State.CartoonParts, part)
	notify("Cartoon Fall", "Part 2048 criada (" .. (mode == "cube" and "2048x2048x2048" or "2048x24x2048") .. ")", Color3.fromRGB(45, 212, 191))
	return part
end

local function clearCartoonParts()
	for _, p in ipairs(State.CartoonParts) do
		if p and p.Parent then pcall(function() p:Destroy() end) end
	end
	table.clear(State.CartoonParts)
	notify("Cartoon Fall", "Parts 2048 removidas.", Color3.fromRGB(220, 38, 38))
end

-- Fly
local function stopFly()
	if State.FlyBV then pcall(function() State.FlyBV:Destroy() end); State.FlyBV = nil end
	if State.FlyBG then pcall(function() State.FlyBG:Destroy() end); State.FlyBG = nil end
end

local function setFly(v)
	Config.Fly = v
	if not v then stopFly(); return end
	local r = getRoot(); if not r then return end
	stopFly()
	local bv = Instance.new("BodyVelocity"); bv.MaxForce = Vector3.new(1e5, 1e5, 1e5); bv.Velocity = Vector3.zero; bv.Parent = r
	local bg = Instance.new("BodyGyro"); bg.MaxTorque = Vector3.new(1e5, 1e5, 1e5); bg.P = 9e4; bg.CFrame = r.CFrame; bg.Parent = r
	State.FlyBV = bv; State.FlyBG = bg
end

-- ESP + Tracers + Team Color
local function clearESP()
	for _, e in pairs(State.ESP) do
		if e.hl then pcall(function() e.hl:Destroy() end) end
		if e.bb then pcall(function() e.bb:Destroy() end) end
		if e.box then pcall(function() e.box:Destroy() end) end
	end
	table.clear(State.ESP)
	for _, tr in pairs(State.Tracers) do pcall(function() tr:Remove() end) end
	table.clear(State.Tracers)
end

local function getPlrColor(plr)
	if Config.ESPTeam and plr.TeamColor then return plr.TeamColor.Color end
	return Color3.fromRGB(168, 85, 247)
end

local function updateESP()
	if not Config.ESP and not Config.ESPBox and not Config.ESPTracers then
		clearESP(); return
	end
	local myR = getRoot()
	local cam = Workspace.CurrentCamera
	local canDraw = (type(Drawing) == "table" and type(Drawing.new) == "function")

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			local r = plr.Character:FindFirstChild("HumanoidRootPart")
			if r then
				local col = getPlrColor(plr)
				local dist = myR and math.floor((r.Position - myR.Position).Magnitude) or 0
				local e = State.ESP[plr] or {}; State.ESP[plr] = e

				if Config.ESP then
					if not e.hl then
						local hl = Instance.new("Highlight"); hl.Adornee = plr.Character; hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop; hl.FillTransparency = 0.65; hl.Parent = plr.Character
						e.hl = hl
					end
					e.hl.FillColor = col; e.hl.OutlineColor = col
				elseif e.hl then pcall(function() e.hl:Destroy() end); e.hl = nil end

				if Config.ESPBox then
					if not e.box then
						local box = Instance.new("SelectionBox"); box.Adornee = plr.Character; box.LineThickness = 0.05; box.Parent = plr.Character
						e.box = box
					end
					e.box.Color3 = col
				elseif e.box then pcall(function() e.box:Destroy() end); e.box = nil end

				if Config.ESPNames or Config.ESPDist then
					if not e.bb then
						local bb = Instance.new("BillboardGui"); bb.Adornee = r; bb.Size = UDim2.fromOffset(180, 22); bb.StudsOffset = Vector3.new(0, 3, 0); bb.AlwaysOnTop = true; bb.Parent = r
						local lbl = Instance.new("TextLabel", bb); lbl.Size = UDim2.fromScale(1, 1); lbl.BackgroundTransparency = 1; lbl.TextStrokeTransparency = 0.2; lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 11
						e.bb = bb; e.lbl = lbl
					end
					e.lbl.TextColor3 = col
					local txt = (Config.ESPNames and plr.DisplayName or "") .. (Config.ESPDist and (" [" .. dist .. "m]") or "")
					e.lbl.Text = txt
				elseif e.bb then pcall(function() e.bb:Destroy() end); e.bb = nil; e.lbl = nil end

				if canDraw and Config.ESPTracers and cam then
					local pos, onScreen = cam:WorldToViewportPoint(r.Position)
					local tr = State.Tracers[plr]
					if not tr then
						tr = Drawing.new("Line"); tr.Thickness = 1.5; tr.Transparency = 0.9; State.Tracers[plr] = tr
					end
					tr.Color = col
					if onScreen then
						tr.From = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y)
						tr.To = Vector2.new(pos.X, pos.Y)
						tr.Visible = true
					else
						tr.Visible = false
					end
				elseif State.Tracers[plr] then
					State.Tracers[plr].Visible = false
				end
			end
		end
	end
end

-- Janelas individuais por jogo
local winGui = Instance.new("ScreenGui")
winGui.Name = GAME_WIN_NAME; winGui.ResetOnSpawn = false; winGui.IgnoreGuiInset = true; winGui.DisplayOrder = 200; winGui.Parent = PlayerGui
local openWindows = {}

local function openGameWindow(gameName, category)
	if openWindows[gameName] and openWindows[gameName].Parent then
		openWindows[gameName].Visible = true
		return
	end

	local win = Instance.new("Frame", winGui)
	win.Name = "Win_" .. gameName
	win.Size = UDim2.fromOffset(330, 265)
	win.Position = UDim2.new(0.5, 40 + (math.random(-60, 60)), 0.5, -130)
	win.BackgroundColor3 = Color3.fromRGB(16, 14, 26); win.Active = true; win.Draggable = true
	Instance.new("UICorner", win).CornerRadius = UDim.new(0, 12)
	local st = Instance.new("UIStroke", win); st.Color = Color3.fromRGB(45, 212, 191); st.Thickness = 1.5

	local hdr = Instance.new("Frame", win); hdr.Size = UDim2.new(1, 0, 0, 38); hdr.BackgroundColor3 = Color3.fromRGB(24, 20, 38)
	Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 12)

	local hTitle = Instance.new("TextLabel", hdr); hTitle.Size = UDim2.new(1, -46, 1, 0); hTitle.Position = UDim2.fromOffset(10, 0); hTitle.BackgroundTransparency = 1
	hTitle.Text = gameName .. " (" .. category .. ")"; hTitle.TextColor3 = Color3.new(1,1,1); hTitle.Font = Enum.Font.GothamBold; hTitle.TextSize = 11; hTitle.TextXAlignment = Enum.TextXAlignment.Left

	local xBtn = Instance.new("TextButton", hdr); xBtn.Size = UDim2.fromOffset(26, 26); xBtn.Position = UDim2.new(1, -32, 0.5, -13); xBtn.BackgroundColor3 = Color3.fromRGB(220, 38, 38); xBtn.Text = "X"; xBtn.TextColor3 = Color3.new(1,1,1); xBtn.Font = Enum.Font.GothamBold
	Instance.new("UICorner", xBtn).CornerRadius = UDim.new(0, 6)
	xBtn.MouseButton1Click:Connect(function() win:Destroy(); openWindows[gameName] = nil end)

	local list = Instance.new("ScrollingFrame", win); list.Size = UDim2.new(1, -16, 1, -50); list.Position = UDim2.fromOffset(8, 44); list.BackgroundTransparency = 1; list.ScrollBarThickness = 3; list.AutomaticCanvasSize = Enum.AutomaticSize.Y; list.CanvasSize = UDim2.new(0,0,0,0)
	Instance.new("UIListLayout", list).Padding = UDim.new(0, 6)

	local function addWinBtn(label, col, cb)
		local b = Instance.new("TextButton", list); b.Size = UDim2.new(1, -4, 0, 32); b.BackgroundColor3 = col; b.Text = label; b.TextColor3 = Color3.new(1,1,1); b.Font = Enum.Font.GothamBold; b.TextSize = 11
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
		b.MouseButton1Click:Connect(function() pcall(cb, b) end)
	end

	Config.ActiveGame = gameName
	addWinBtn("Speed Boost (36)", Color3.fromRGB(168, 85, 247), function() Config.WalkSpeed = 36; Config.WalkSpeedEnabled = true; notify(gameName, "Speed 36 ON") end)
	addWinBtn("Jump Boost (85)", Color3.fromRGB(168, 85, 247), function() Config.JumpPower = 85; Config.JumpPowerEnabled = true; notify(gameName, "Jump 85 ON") end)
	addWinBtn("ESP + Team Color + Tracers", Color3.fromRGB(45, 212, 191), function() Config.ESP = true; Config.ESPTeam = true; Config.ESPTracers = true; updateESP(); notify(gameName, "ESP ON") end)
	addWinBtn("Noclip Toggle", Color3.fromRGB(99, 102, 241), function(b) Config.Noclip = not Config.Noclip; b.Text = "Noclip: " .. (Config.Noclip and "ON" or "OFF") end)
	addWinBtn("Cartoon Fall: Part 2048", Color3.fromRGB(234, 179, 8), function() createCartoonPart2048("floor") end)
	addWinBtn("Resetar Tudo", Color3.fromRGB(220, 38, 38), function()
		Config.WalkSpeedEnabled = false; Config.JumpPowerEnabled = false; Config.Noclip = false; Config.ESP = false; Config.ESPTracers = false; clearESP()
		local h = getHum(); if h then h.WalkSpeed = 16; h.JumpPower = 50 end
	end)

	openWindows[gameName] = win
	notify("Janela aberta", gameName, Color3.fromRGB(45, 212, 191))
end

-- Hub principal
local gui = Instance.new("ScreenGui"); gui.Name = HUB_NAME; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true; gui.DisplayOrder = 100; gui.Parent = PlayerGui
local uiScale = Instance.new("UIScale", gui); uiScale.Scale = (DEVICE == "Mobile") and 0.84 or (DEVICE == "Tablet" and 0.93 or 1)

local main = Instance.new("Frame", gui); main.Size = UDim2.fromOffset(740, 460); main.Position = UDim2.new(0.5, -370, 0.5, -230)
main.BackgroundColor3 = Color3.fromRGB(13, 12, 20); main.Active = true; main.Draggable = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)
local stroke = Instance.new("UIStroke", main); stroke.Color = Color3.fromRGB(168, 85, 247); stroke.Thickness = 1.6

local top = Instance.new("Frame", main); top.Size = UDim2.new(1, 0, 0, 46); top.BackgroundColor3 = Color3.fromRGB(20, 17, 32)
Instance.new("UICorner", top).CornerRadius = UDim.new(0, 14)

local logo = Instance.new("ImageLabel", top); logo.Size = UDim2.fromOffset(30, 30); logo.Position = UDim2.fromOffset(10, 8); logo.Image = ICON_ASSET_ID; logo.ScaleType = Enum.ScaleType.Crop
Instance.new("UICorner", logo).CornerRadius = UDim.new(1, 0)

local title = Instance.new("TextLabel", top); title.Size = UDim2.new(1, -150, 1, 0); title.Position = UDim2.fromOffset(48, 0); title.BackgroundTransparency = 1
title.Text = "YURI HUB V8  •  JANELAS POR JOGO  •  made by " .. AUTHOR; title.TextColor3 = Color3.new(1,1,1); title.Font = Enum.Font.GothamBold; title.TextSize = 11; title.TextXAlignment = Enum.TextXAlignment.Left

local minBtn = Instance.new("TextButton", top); minBtn.Size = UDim2.fromOffset(30, 30); minBtn.Position = UDim2.new(1, -72, 0.5, -15); minBtn.BackgroundColor3 = Color3.fromRGB(168, 85, 247); minBtn.Text = "-"; minBtn.TextColor3 = Color3.new(1,1,1); minBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 8)
local closeBtn = Instance.new("TextButton", top); closeBtn.Size = UDim2.fromOffset(30, 30); closeBtn.Position = UDim2.new(1, -38, 0.5, -15); closeBtn.BackgroundColor3 = Color3.fromRGB(220, 38, 38); closeBtn.Text = "X"; closeBtn.TextColor3 = Color3.new(1,1,1); closeBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)

local miniBtn = Instance.new("ImageButton", gui); miniBtn.Size = UDim2.fromOffset(58, 58); miniBtn.Position = UDim2.new(0, 16, 1, -76); miniBtn.Image = ICON_ASSET_ID; miniBtn.ScaleType = Enum.ScaleType.Crop; miniBtn.Active = true; miniBtn.Draggable = true; miniBtn.Visible = false
Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(1, 0)

local side = Instance.new("ScrollingFrame", main); side.Size = UDim2.fromOffset(172, 396); side.Position = UDim2.fromOffset(10, 54); side.BackgroundColor3 = Color3.fromRGB(16, 14, 26); side.ScrollBarThickness = 2; side.AutomaticCanvasSize = Enum.AutomaticSize.Y; side.CanvasSize = UDim2.new(0,0,0,0)
Instance.new("UICorner", side).CornerRadius = UDim.new(0, 10)
Instance.new("UIListLayout", side).Padding = UDim.new(0, 4)

local body = Instance.new("Frame", main); body.Size = UDim2.new(1, -200, 0, 396); body.Position = UDim2.fromOffset(190, 54); body.BackgroundColor3 = Color3.fromRGB(16, 14, 26)
Instance.new("UICorner", body).CornerRadius = UDim.new(0, 10)

local pages, tabs = {}, {}
local function openTab(name)
	for k, p in pairs(pages) do p.Visible = (k == name) end
	for k, b in pairs(tabs) do b.BackgroundColor3 = (k == name) and Color3.fromRGB(168, 85, 247) or Color3.fromRGB(26, 23, 40) end
end

local function makeTab(name)
	local b = Instance.new("TextButton", side); b.Size = UDim2.new(1, -8, 0, 30); b.BackgroundColor3 = Color3.fromRGB(26, 23, 40); b.Text = name; b.TextColor3 = Color3.new(1,1,1); b.Font = Enum.Font.GothamBold; b.TextSize = 11
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7); tabs[name] = b
	local p = Instance.new("ScrollingFrame", body); p.Size = UDim2.new(1, -14, 1, -14); p.Position = UDim2.fromOffset(7, 7); p.BackgroundTransparency = 1; p.ScrollBarThickness = 4; p.AutomaticCanvasSize = Enum.AutomaticSize.Y; p.CanvasSize = UDim2.new(0,0,0,0); p.Visible = false
	Instance.new("UIListLayout", p).Padding = UDim.new(0, 5); pages[name] = p
	b.MouseButton1Click:Connect(function() openTab(name) end)
	return p
end

local function addAction(page, labelText, btnText, col, cb)
	local row = Instance.new("Frame", page); row.Size = UDim2.new(1, -6, 0, 32); row.BackgroundColor3 = Color3.fromRGB(26, 23, 40)
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 7)
	local lbl = Instance.new("TextLabel", row); lbl.Size = UDim2.new(1, -110, 1, 0); lbl.Position = UDim2.fromOffset(8, 0); lbl.BackgroundTransparency = 1; lbl.Text = labelText; lbl.TextColor3 = Color3.new(1,1,1); lbl.Font = Enum.Font.GothamSemibold; lbl.TextSize = 11; lbl.TextXAlignment = Enum.TextXAlignment.Left
	local btn = Instance.new("TextButton", row); btn.Size = UDim2.fromOffset(94, 22); btn.Position = UDim2.new(1, -100, 0.5, -11); btn.BackgroundColor3 = col; btn.Text = btnText; btn.TextColor3 = Color3.new(1,1,1); btn.Font = Enum.Font.GothamBold; btn.TextSize = 10
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
	btn.MouseButton1Click:Connect(function() pcall(cb, btn) end)
	return btn
end

local function addToggle(page, labelText, key, onChange)
	local col = Config[key] and Color3.fromRGB(45, 212, 191) or Color3.fromRGB(168, 85, 247)
	local b
	b = addAction(page, labelText, Config[key] and "ON" or "OFF", col, function()
		Config[key] = not Config[key]
		b.Text = Config[key] and "ON" or "OFF"
		b.BackgroundColor3 = Config[key] and Color3.fromRGB(45, 212, 191) or Color3.fromRGB(168, 85, 247)
		if onChange then pcall(onChange, Config[key]) end
		saveConfig()
	end)
end

local pHome    = makeTab("Home")
local pPlayer  = makeTab("Player")
local pVisual  = makeTab("Visuals / ESP")
local pCartoon = makeTab("Cartoon Fall")
local pGames   = makeTab("Jogos (Janelas)")
local pSys     = makeTab("Sistema")

-- Home
addAction(pHome, "Fechar Todas as Janelas de Jogo", "Fechar", Color3.fromRGB(220, 38, 38), function()
	for k, w in pairs(openWindows) do if w and w.Parent then pcall(function() w:Destroy() end) end openWindows[k] = nil end
end)
addAction(pHome, "Salvar Config JSON", "Salvar", Color3.fromRGB(45, 212, 191), saveConfig)

-- Player
addToggle(pPlayer, "WalkSpeed (36)", "WalkSpeedEnabled", function(v) Config.WalkSpeed = v and 36 or 16 end)
addToggle(pPlayer, "JumpPower (85)", "JumpPowerEnabled", function(v) Config.JumpPower = v and 85 or 50 end)
addToggle(pPlayer, "Infinite Jump", "InfJump")
addToggle(pPlayer, "Noclip", "Noclip")
addToggle(pPlayer, "Fly", "Fly", setFly)
addToggle(pPlayer, "Spin", "Spin")
addToggle(pPlayer, "Anti-AFK", "AntiAFK")

-- Visuals / ESP
addToggle(pVisual, "ESP Highlight", "ESP", updateESP)
addToggle(pVisual, "ESP Box", "ESPBox", updateESP)
addToggle(pVisual, "ESP Team Color", "ESPTeam", updateESP)
addToggle(pVisual, "ESP Tracers", "ESPTracers", updateESP)
addToggle(pVisual, "Fullbright", "Fullbright")
addToggle(pVisual, "No Fog", "NoFog")
addToggle(pVisual, "No Shadows", "NoShadows")

-- Cartoon Fall
addAction(pCartoon, "Criar Part 2048 (Piso 2048x24x2048)", "Criar 2048", Color3.fromRGB(45, 212, 191), function() createCartoonPart2048("floor") end)
addAction(pCartoon, "Criar Part 2048 (Cubo 2048³)", "Cubo 2048", Color3.fromRGB(168, 85, 247), function() createCartoonPart2048("cube") end)
addAction(pCartoon, "Remover Parts 2048", "Limpar", Color3.fromRGB(220, 38, 38), clearCartoonParts)

-- Jogos (cada um abre sua propria janela)
local GamesList = {
	{ name = "Cartoon Fall", cat = "Physics" },
	{ name = "Fling Things and People", cat = "Chaos" },
	{ name = "Murder Mystery 2", cat = "Mystery" },
	{ name = "Piggy", cat = "Horror" },
	{ name = "DOORS", cat = "Horror" },
	{ name = "Natural Disaster Survival", cat = "Survival" },
	{ name = "Tower of Hell", cat = "Obby" },
	{ name = "Brookhaven RP", cat = "RP" },
	{ name = "Arsenal", cat = "FPS" },
	{ name = "BedWars", cat = "PvP" },
	{ name = "Blox Fruits", cat = "RPG" },
	{ name = "Evade", cat = "Action" },
	{ name = "3008", cat = "Survival" },
	{ name = "Blade Ball", cat = "Action" },
	{ name = "Rivals", cat = "FPS" },
}
for _, g in ipairs(GamesList) do
	addAction(pGames, g.name .. "  [" .. g.cat .. "]", "Abrir Janela", Color3.fromRGB(168, 85, 247), function()
		openGameWindow(g.name, g.cat)
	end)
end

-- Sistema
addAction(pSys, "Rejoin Servidor", "Rejoin", Color3.fromRGB(168, 85, 247), function()
	pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end)
end)
addAction(pSys, "Resetar Config JSON", "Reset", Color3.fromRGB(220, 38, 38), function()
	if type(delfile) == "function" and type(isfile) == "function" and isfile(CONFIG_FILE) then pcall(delfile, CONFIG_FILE) end
	notify("JSON", "Resetado.", Color3.fromRGB(220, 38, 38))
end)

minBtn.MouseButton1Click:Connect(function() main.Visible = false; miniBtn.Visible = true end)
miniBtn.MouseButton1Click:Connect(function() main.Visible = true; miniBtn.Visible = false end)
closeBtn.MouseButton1Click:Connect(function()
	State.Destroyed = true; stopFly(); clearESP(); clearCartoonParts()
	for _, c in ipairs(State.Connections) do pcall(function() c:Disconnect() end) end
	pcall(function() gui:Destroy() end); pcall(function() winGui:Destroy() end); pcall(function() toastGui:Destroy() end)
end)

track(UserInputService.InputBegan:Connect(function(inp, gp)
	if not gp and inp.KeyCode == Enum.KeyCode.F8 then main.Visible = not main.Visible; miniBtn.Visible = not main.Visible end
end))
track(UserInputService.JumpRequest:Connect(function()
	if Config.InfJump and not State.Destroyed then
		local h = getHum(); if h then pcall(function() h:ChangeState(Enum.HumanoidStateType.Jumping) end) end
	end
end))
track(LocalPlayer.Idled:Connect(function()
	if Config.AntiAFK and not State.Destroyed then
		pcall(function() VirtualUser:Button2Down(Vector2.zero, Workspace.CurrentCamera.CFrame); task.wait(0.2); VirtualUser:Button2Up(Vector2.zero, Workspace.CurrentCamera.CFrame) end)
	end
end))
track(RunService.RenderStepped:Connect(function()
	if not State.Destroyed and Config.ESPTracers then pcall(updateESP) end
end))
track(RunService.Stepped:Connect(function()
	if State.Destroyed then return end
	local h, r, c = getHum(), getRoot(), getChar()
	if h then
		if Config.WalkSpeedEnabled then pcall(function() h.WalkSpeed = Config.WalkSpeed end) end
		if Config.JumpPowerEnabled then pcall(function() h.UseJumpPower = true; h.JumpPower = Config.JumpPower end) end
	end
	if Config.Noclip and c then
		for _, p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then pcall(function() p.CanCollide = false end) end end
	end
	if Config.Spin and r then pcall(function() r.CFrame = r.CFrame * CFrame.Angles(0, math.rad(25), 0) end) end
	if Config.Fly and State.FlyBV and State.FlyBG and r and Workspace.CurrentCamera then
		local cam = Workspace.CurrentCamera; local dir = Vector3.zero
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir -= Vector3.new(0,1,0) end
		State.FlyBV.Velocity = (dir.Magnitude > 0 and dir.Unit or Vector3.zero) * Config.FlySpeed
		State.FlyBG.CFrame = cam.CFrame
	end
	if Config.Fullbright then Lighting.Brightness = 2.6; Lighting.GlobalShadows = false end
	if Config.NoFog then Lighting.FogEnd = 1e6 end
	if Config.NoShadows then Lighting.GlobalShadows = false end
end))

task.spawn(function() while not State.Destroyed do pcall(updateESP); task.wait(0.8) end end)
openTab("Home")
notify("YURI HUB V8", "Carregado com janelas por jogo!", Color3.fromRGB(168, 85, 247))

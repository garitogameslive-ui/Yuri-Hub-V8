-- YURI HUB V8 | hub.lua (17 abas preenchidas + sliders reais + janelas únicas por jogo + Cartoon Fall)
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
	SpinSpeed = 25, SpinEnabled = false,
	Gravity = 196.2, GravityEnabled = false,
	FlySpeed = 65, Fly = false,
	InfJump = false, Noclip = false, AntiAFK = true,
	ESP = false, ESPBox = false, ESPNames = true, ESPDist = true, ESPTeam = true, ESPTracers = false,
	Fullbright = false, NoFog = false, NoShadows = false,
	ThirdPersonLock = false, HipHeight = 0,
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
	SavedCFrame = nil,
	SafePart = nil,
	CartoonParts = {},
	WinSlot = 0,
}

local function track(c) if c then table.insert(State.Connections, c) end return c end
local function getChar() return LocalPlayer.Character end
local function getHum() local c = getChar(); return c and c:FindFirstChildOfClass("Humanoid") end
local function getRoot() local c = getChar(); return c and c:FindFirstChild("HumanoidRootPart") end

-- Toasts
local toastGui = Instance.new("ScreenGui")
toastGui.Name = "YuriHubV8_Toasts"; toastGui.ResetOnSpawn = false; toastGui.IgnoreGuiInset = true; toastGui.DisplayOrder = 300; toastGui.Parent = PlayerGui
local toastHolder = Instance.new("Frame", toastGui)
toastHolder.Size = UDim2.fromOffset(310, 190); toastHolder.Position = UDim2.new(1, -324, 0, 14); toastHolder.BackgroundTransparency = 1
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
	part.Color = Color3.fromRGB(234, 179, 8)
	part.Transparency = (mode == "cube") and 0.65 or 0.15
	part.Parent = Workspace

	table.insert(State.CartoonParts, part)
	notify("Cartoon Fall", "Part 2048 criada (" .. (mode == "cube" and "2048³" or "2048x24x2048") .. ")", Color3.fromRGB(234, 179, 8))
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
	if not Config.ESP and not Config.ESPBox and not Config.ESPTracers then clearESP(); return end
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
					e.lbl.Text = (Config.ESPNames and plr.DisplayName or "") .. (Config.ESPDist and (" [" .. dist .. "m]") or "")
				elseif e.bb then pcall(function() e.bb:Destroy() end); e.bb = nil; e.lbl = nil end
				if canDraw and Config.ESPTracers and cam then
					local pos, onScreen = cam:WorldToViewportPoint(r.Position)
					local tr = State.Tracers[plr]
					if not tr then tr = Drawing.new("Line"); tr.Thickness = 1.5; tr.Transparency = 0.9; State.Tracers[plr] = tr end
					tr.Color = col
					if onScreen then tr.From = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y); tr.To = Vector2.new(pos.X, pos.Y); tr.Visible = true
					else tr.Visible = false end
				elseif State.Tracers[plr] then State.Tracers[plr].Visible = false end
			end
		end
	end
end

-- Perfis únicos de janela por jogo
local GameProfiles = {
	["Cartoon Fall"] = {
		cat = "Physics", color = Color3.fromRGB(234, 179, 8), tag = "2048 FALL",
		actions = {
			{ "Criar Part 2048 (Piso)", Color3.fromRGB(234, 179, 8), function() createCartoonPart2048("floor") end },
			{ "Criar Cubo 2048³", Color3.fromRGB(168, 85, 247), function() createCartoonPart2048("cube") end },
			{ "Remover Parts 2048", Color3.fromRGB(220, 38, 38), clearCartoonParts },
			{ "Anti-Void Safe TP", Color3.fromRGB(45, 212, 191), function() local r = getRoot(); if r then r.CFrame = r.CFrame + Vector3.new(0, 60, 0) end end },
		}
	},
	["Fling Things and People"] = {
		cat = "Chaos", color = Color3.fromRGB(249, 115, 22), tag = "FTAP",
		actions = {
			{ "SpinSpeed Boost (65)", Color3.fromRGB(249, 115, 22), function() Config.SpinSpeed = 65; Config.SpinEnabled = true end },
			{ "Impulso Vertical", Color3.fromRGB(168, 85, 247), function() local r = getRoot(); if r then r.AssemblyLinearVelocity = Vector3.new(0, 110, 0) end end },
			{ "Piso 2048 Anti-Queda", Color3.fromRGB(234, 179, 8), function() createCartoonPart2048("floor") end },
		}
	},
	["Murder Mystery 2"] = {
		cat = "Mystery", color = Color3.fromRGB(168, 85, 247), tag = "MM2",
		actions = {
			{ "ESP Jogadores + Team", Color3.fromRGB(168, 85, 247), function() Config.ESP = true; Config.ESPTeam = true; updateESP() end },
			{ "Fullbright Mapa", Color3.fromRGB(45, 212, 191), function() Config.Fullbright = true; Config.NoFog = true end },
			{ "Speed Sherif/Runner (28)", Color3.fromRGB(59, 130, 246), function() Config.WalkSpeed = 28; Config.WalkSpeedEnabled = true end },
		}
	},
	["Piggy"] = {
		cat = "Horror", color = Color3.fromRGB(239, 68, 68), tag = "PIGGY",
		actions = {
			{ "Fullbright + NoFog", Color3.fromRGB(239, 68, 68), function() Config.Fullbright = true; Config.NoFog = true; Config.NoShadows = true end },
			{ "ESP Entidades/Players", Color3.fromRGB(45, 212, 191), function() Config.ESP = true; updateESP() end },
			{ "Speed Fuga (26)", Color3.fromRGB(168, 85, 247), function() Config.WalkSpeed = 26; Config.WalkSpeedEnabled = true end },
		}
	},
	["DOORS"] = {
		cat = "Horror", color = Color3.fromRGB(225, 29, 72), tag = "DOORS",
		actions = {
			{ "Luz Máxima (Fullbright)", Color3.fromRGB(225, 29, 72), function() Config.Fullbright = true; Config.NoFog = true end },
			{ "FOV 95", Color3.fromRGB(168, 85, 247), function() Config.FOV = 95; Config.FOVEnabled = true end },
			{ "Speed Corredor (24)", Color3.fromRGB(45, 212, 191), function() Config.WalkSpeed = 24; Config.WalkSpeedEnabled = true end },
		}
	},
	["Natural Disaster Survival"] = {
		cat = "Survival", color = Color3.fromRGB(45, 212, 191), tag = "NDS",
		actions = {
			{ "Plataforma 2048 Segura", Color3.fromRGB(45, 212, 191), function() createCartoonPart2048("floor") end },
			{ "Jump Alto (110)", Color3.fromRGB(168, 85, 247), function() Config.JumpPower = 110; Config.JumpPowerEnabled = true end },
			{ "NoFog Tempestade", Color3.fromRGB(59, 130, 246), function() Config.NoFog = true end },
		}
	},
	["Tower of Hell"] = {
		cat = "Obby", color = Color3.fromRGB(34, 197, 94), tag = "TOH",
		actions = {
			{ "JumpPower 105", Color3.fromRGB(34, 197, 94), function() Config.JumpPower = 105; Config.JumpPowerEnabled = true end },
			{ "Infinite Jump", Color3.fromRGB(168, 85, 247), function() Config.InfJump = not Config.InfJump end },
			{ "Salvar Posição", Color3.fromRGB(45, 212, 191), function() local r = getRoot(); if r then State.SavedCFrame = r.CFrame; notify("TOH", "Checkpoint salvo.") end end },
		}
	},
	["Arsenal"] = {
		cat = "FPS", color = Color3.fromRGB(59, 130, 246), tag = "FPS",
		actions = {
			{ "Tracers + Team Color", Color3.fromRGB(59, 130, 246), function() Config.ESPTeam = true; Config.ESPTracers = true; updateESP() end },
			{ "FOV 110", Color3.fromRGB(168, 85, 247), function() Config.FOV = 110; Config.FOVEnabled = true end },
			{ "ESP Box", Color3.fromRGB(45, 212, 191), function() Config.ESPBox = not Config.ESPBox; updateESP() end },
		}
	},
}

local winGui = Instance.new("ScreenGui")
winGui.Name = GAME_WIN_NAME; winGui.ResetOnSpawn = false; winGui.IgnoreGuiInset = true; winGui.DisplayOrder = 200; winGui.Parent = PlayerGui
local openWindows = {}

local function openGameWindow(gameName, fallbackCat)
	if openWindows[gameName] and openWindows[gameName].Parent then
		openWindows[gameName].Visible = true
		return
	end
	local prof = GameProfiles[gameName]
	local cat = prof and prof.cat or (fallbackCat or "Universal")
	local col = prof and prof.color or Color3.fromRGB(168, 85, 247)
	local tag = prof and prof.tag or string.upper(string.sub(cat, 1, 6))

	State.WinSlot = (State.WinSlot + 1) % 6
	local win = Instance.new("Frame", winGui)
	win.Name = "Win_" .. gameName; win.Size = UDim2.fromOffset(340, 250)
	win.Position = UDim2.new(0.5, 110 + (State.WinSlot * 32), 0.5, -155 + (State.WinSlot * 26))
	win.BackgroundColor3 = Color3.fromRGB(15, 13, 25); win.Active = true; win.Draggable = true
	Instance.new("UICorner", win).CornerRadius = UDim.new(0, 12)
	local st = Instance.new("UIStroke", win); st.Color = col; st.Thickness = 1.6

	local hdr = Instance.new("Frame", win); hdr.Size = UDim2.new(1, 0, 0, 40); hdr.BackgroundColor3 = Color3.fromRGB(24, 20, 38)
	Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 12)

	local badge = Instance.new("TextLabel", hdr); badge.Size = UDim2.fromOffset(82, 20); badge.Position = UDim2.fromOffset(8, 10)
	badge.BackgroundColor3 = col; badge.Text = tag; badge.TextColor3 = Color3.new(0.05,0.05,0.08); badge.Font = Enum.Font.GothamBold; badge.TextSize = 9
	Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 5)

	local hTitle = Instance.new("TextLabel", hdr); hTitle.Size = UDim2.new(1, -132, 1, 0); hTitle.Position = UDim2.fromOffset(96, 0); hTitle.BackgroundTransparency = 1
	hTitle.Text = gameName; hTitle.TextColor3 = Color3.new(1,1,1); hTitle.Font = Enum.Font.GothamBold; hTitle.TextSize = 11; hTitle.TextXAlignment = Enum.TextXAlignment.Left

	local xBtn = Instance.new("TextButton", hdr); xBtn.Size = UDim2.fromOffset(26, 26); xBtn.Position = UDim2.new(1, -32, 0.5, -13); xBtn.BackgroundColor3 = Color3.fromRGB(220, 38, 38); xBtn.Text = "X"; xBtn.TextColor3 = Color3.new(1,1,1); xBtn.Font = Enum.Font.GothamBold
	Instance.new("UICorner", xBtn).CornerRadius = UDim.new(0, 6)
	xBtn.MouseButton1Click:Connect(function() win:Destroy(); openWindows[gameName] = nil end)

	local list = Instance.new("ScrollingFrame", win); list.Size = UDim2.new(1, -16, 1, -50); list.Position = UDim2.fromOffset(8, 44); list.BackgroundTransparency = 1; list.ScrollBarThickness = 3; list.AutomaticCanvasSize = Enum.AutomaticSize.Y; list.CanvasSize = UDim2.new(0,0,0,0)
	Instance.new("UIListLayout", list).Padding = UDim.new(0, 6)

	local actions = prof and prof.actions or {
		{ "Preset " .. cat .. " Speed", col, function() Config.WalkSpeed = 38; Config.WalkSpeedEnabled = true end },
		{ "ESP + Team Color", Color3.fromRGB(45, 212, 191), function() Config.ESP = true; Config.ESPTeam = true; updateESP() end },
		{ "Cartoon Fall Part 2048", Color3.fromRGB(234, 179, 8), function() createCartoonPart2048("floor") end },
	}
	for _, act in ipairs(actions) do
		local b = Instance.new("TextButton", list); b.Size = UDim2.new(1, -4, 0, 34); b.BackgroundColor3 = act[2]; b.Text = act[1]; b.TextColor3 = Color3.new(1,1,1); b.Font = Enum.Font.GothamBold; b.TextSize = 11
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
		b.MouseButton1Click:Connect(function() pcall(act[3], b) end)
	end

	openWindows[gameName] = win
	notify("Janela [" .. tag .. "]", gameName, col)
end

-- Hub principal
local gui = Instance.new("ScreenGui"); gui.Name = HUB_NAME; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true; gui.DisplayOrder = 100; gui.Parent = PlayerGui
local uiScale = Instance.new("UIScale", gui); uiScale.Scale = (DEVICE == "Mobile") and 0.84 or (DEVICE == "Tablet" and 0.93 or 1)

local main = Instance.new("Frame", gui); main.Size = UDim2.fromOffset(760, 470); main.Position = UDim2.new(0.5, -380, 0.5, -235)
main.BackgroundColor3 = Color3.fromRGB(13, 12, 20); main.Active = true; main.Draggable = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)
Instance.new("UIStroke", main).Color = Color3.fromRGB(168, 85, 247)

local top = Instance.new("Frame", main); top.Size = UDim2.new(1, 0, 0, 46); top.BackgroundColor3 = Color3.fromRGB(20, 17, 32)
Instance.new("UICorner", top).CornerRadius = UDim.new(0, 14)

local logo = Instance.new("ImageLabel", top); logo.Size = UDim2.fromOffset(30, 30); logo.Position = UDim2.fromOffset(10, 8); logo.Image = ICON_ASSET_ID; logo.ScaleType = Enum.ScaleType.Crop
Instance.new("UICorner", logo).CornerRadius = UDim.new(1, 0)

local title = Instance.new("TextLabel", top); title.Size = UDim2.new(1, -150, 1, 0); title.Position = UDim2.fromOffset(48, 0); title.BackgroundTransparency = 1
title.Text = "YURI HUB V8  •  17 ABAS  •  made by " .. AUTHOR; title.TextColor3 = Color3.new(1,1,1); title.Font = Enum.Font.GothamBold; title.TextSize = 11; title.TextXAlignment = Enum.TextXAlignment.Left

local minBtn = Instance.new("TextButton", top); minBtn.Size = UDim2.fromOffset(30, 30); minBtn.Position = UDim2.new(1, -72, 0.5, -15); minBtn.BackgroundColor3 = Color3.fromRGB(168, 85, 247); minBtn.Text = "-"; minBtn.TextColor3 = Color3.new(1,1,1); minBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 8)
local closeBtn = Instance.new("TextButton", top); closeBtn.Size = UDim2.fromOffset(30, 30); closeBtn.Position = UDim2.new(1, -38, 0.5, -15); closeBtn.BackgroundColor3 = Color3.fromRGB(220, 38, 38); closeBtn.Text = "X"; closeBtn.TextColor3 = Color3.new(1,1,1); closeBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)

local miniBtn = Instance.new("ImageButton", gui); miniBtn.Size = UDim2.fromOffset(58, 58); miniBtn.Position = UDim2.new(0, 16, 1, -76); miniBtn.Image = ICON_ASSET_ID; miniBtn.ScaleType = Enum.ScaleType.Crop; miniBtn.Active = true; miniBtn.Draggable = true; miniBtn.Visible = false
Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(1, 0)

local side = Instance.new("ScrollingFrame", main); side.Size = UDim2.fromOffset(176, 406); side.Position = UDim2.fromOffset(10, 54); side.BackgroundColor3 = Color3.fromRGB(16, 14, 26); side.ScrollBarThickness = 2; side.AutomaticCanvasSize = Enum.AutomaticSize.Y; side.CanvasSize = UDim2.new(0,0,0,0)
Instance.new("UICorner", side).CornerRadius = UDim.new(0, 10)
Instance.new("UIListLayout", side).Padding = UDim.new(0, 4)

local body = Instance.new("Frame", main); body.Size = UDim2.new(1, -204, 0, 406); body.Position = UDim2.fromOffset(194, 54); body.BackgroundColor3 = Color3.fromRGB(16, 14, 26)
Instance.new("UICorner", body).CornerRadius = UDim.new(0, 10)

local pages, tabs = {}, {}
local function openTab(name)
	for k, p in pairs(pages) do p.Visible = (k == name) end
	for k, b in pairs(tabs) do b.BackgroundColor3 = (k == name) and Color3.fromRGB(168, 85, 247) or Color3.fromRGB(26, 23, 40) end
end

local function makeTab(name)
	local b = Instance.new("TextButton", side); b.Size = UDim2.new(1, -8, 0, 28); b.BackgroundColor3 = Color3.fromRGB(26, 23, 40); b.Text = name; b.TextColor3 = Color3.new(1,1,1); b.Font = Enum.Font.GothamBold; b.TextSize = 11
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7); tabs[name] = b
	local p = Instance.new("ScrollingFrame", body); p.Size = UDim2.new(1, -14, 1, -14); p.Position = UDim2.fromOffset(7, 7); p.BackgroundTransparency = 1; p.ScrollBarThickness = 4; p.AutomaticCanvasSize = Enum.AutomaticSize.Y; p.CanvasSize = UDim2.new(0,0,0,0); p.Visible = false
	Instance.new("UIListLayout", p).Padding = UDim.new(0, 5); pages[name] = p
	b.MouseButton1Click:Connect(function() openTab(name) end)
	return p
end

local function addAction(page, labelText, btnText, col, cb)
	local row = Instance.new("Frame", page); row.Size = UDim2.new(1, -6, 0, 32); row.BackgroundColor3 = Color3.fromRGB(26, 23, 40)
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 7)
	local lbl = Instance.new("TextLabel", row); lbl.Size = UDim2.new(1, -116, 1, 0); lbl.Position = UDim2.fromOffset(8, 0); lbl.BackgroundTransparency = 1; lbl.Text = labelText; lbl.TextColor3 = Color3.new(1,1,1); lbl.Font = Enum.Font.GothamSemibold; lbl.TextSize = 11; lbl.TextXAlignment = Enum.TextXAlignment.Left
	local btn = Instance.new("TextButton", row); btn.Size = UDim2.fromOffset(100, 22); btn.Position = UDim2.new(1, -106, 0.5, -11); btn.BackgroundColor3 = col; btn.Text = btnText; btn.TextColor3 = Color3.new(1,1,1); btn.Font = Enum.Font.GothamBold; btn.TextSize = 10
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

-- Barra arrastável real (Touch + Mouse)
local function addSlider(page, labelText, minVal, maxVal, key, onChange)
	local card = Instance.new("Frame", page); card.Size = UDim2.new(1, -6, 0, 46); card.BackgroundColor3 = Color3.fromRGB(26, 23, 40)
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 7)

	local lbl = Instance.new("TextLabel", card); lbl.Size = UDim2.new(1, -16, 0, 18); lbl.Position = UDim2.fromOffset(8, 3); lbl.BackgroundTransparency = 1
	lbl.Text = string.format("%s: %s", labelText, tostring(Config[key])); lbl.TextColor3 = Color3.new(1,1,1); lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 11; lbl.TextXAlignment = Enum.TextXAlignment.Left

	local trackBar = Instance.new("Frame", card); trackBar.Size = UDim2.new(1, -18, 0, 10); trackBar.Position = UDim2.fromOffset(9, 27)
	trackBar.BackgroundColor3 = Color3.fromRGB(48, 42, 72)
	Instance.new("UICorner", trackBar).CornerRadius = UDim.new(1, 0)

	local pct = math.clamp((Config[key] - minVal) / math.max(1e-5, (maxVal - minVal)), 0, 1)
	local fill = Instance.new("Frame", trackBar); fill.Size = UDim2.new(pct, 0, 1, 0); fill.BackgroundColor3 = Color3.fromRGB(45, 212, 191)
	Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

	local dragging = false
	local function setFromX(x)
		local p = math.clamp((x - trackBar.AbsolutePosition.X) / math.max(1, trackBar.AbsoluteSize.X), 0, 1)
		local val = math.floor((minVal + (maxVal - minVal) * p) + 0.5)
		Config[key] = val
		fill.Size = UDim2.new(p, 0, 1, 0)
		lbl.Text = string.format("%s: %d", labelText, val)
		if onChange then pcall(onChange, val) end
	end

	trackBar.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dragging = true; setFromX(inp.Position.X)
		end
	end)
	track(UserInputService.InputChanged:Connect(function(inp)
		if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
			setFromX(inp.Position.X)
		end
	end))
	track(UserInputService.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			if dragging then dragging = false; saveConfig() end
		end
	end))
end

local tabNames = {
	"Home", "Player", "Movement", "Visuals / ESP", "Camera & FOV", "Combat",
	"Teleporte", "Cartoon Fall", "FTAP", "MM2", "Piggy", "Horror",
	"Obby", "Natural Dis.", "PvP / FPS", "Simulators", "Sistema"
}
local P = {}
for _, n in ipairs(tabNames) do P[n] = makeTab(n) end

-- 1. Home
addAction(P["Home"], "Abrir Janela Cartoon Fall", "Abrir", Color3.fromRGB(234, 179, 8), function() openGameWindow("Cartoon Fall", "Physics") end)
addAction(P["Home"], "Fechar Todas as Janelas", "Fechar", Color3.fromRGB(220, 38, 38), function()
	for k, w in pairs(openWindows) do if w and w.Parent then pcall(function() w:Destroy() end) end openWindows[k] = nil end
end)

-- 2. Player (WalkSpeed + JumpPower + SpinSpeed com sliders)
addToggle(P["Player"], "Velocidade WalkSpeed", "WalkSpeedEnabled")
addSlider(P["Player"], "WalkSpeed", 16, 150, "WalkSpeed", function(v) Config.WalkSpeedEnabled = true end)
addToggle(P["Player"], "JumpPower (Força do Pulo)", "JumpPowerEnabled")
addSlider(P["Player"], "JumpPower", 50, 250, "JumpPower", function(v) Config.JumpPowerEnabled = true end)
addToggle(P["Player"], "SpinSpeed Toggle", "SpinEnabled")
addSlider(P["Player"], "SpinSpeed", 0, 90, "SpinSpeed", function(v) Config.SpinEnabled = true end)

-- 3. Movement
addToggle(P["Movement"], "Infinite Jump", "InfJump")
addToggle(P["Movement"], "Noclip", "Noclip")
addToggle(P["Movement"], "Fly", "Fly", setFly)
addSlider(P["Movement"], "FlySpeed", 20, 180, "FlySpeed")

-- 4. Visuals / ESP
addToggle(P["Visuals / ESP"], "ESP Highlight", "ESP", updateESP)
addToggle(P["Visuals / ESP"], "ESP Box", "ESPBox", updateESP)
addToggle(P["Visuals / ESP"], "ESP Team Color", "ESPTeam", updateESP)
addToggle(P["Visuals / ESP"], "ESP Tracers", "ESPTracers", updateESP)
addToggle(P["Visuals / ESP"], "Fullbright", "Fullbright")
addToggle(P["Visuals / ESP"], "No Fog", "NoFog")
addToggle(P["Visuals / ESP"], "No Shadows", "NoShadows")

-- 5. Camera & FOV
addToggle(P["Camera & FOV"], "FOV Personalizado", "FOVEnabled")
addSlider(P["Camera & FOV"], "FOV", 50, 120, "FOV", function(v) Config.FOVEnabled = true end)

-- 6. Combat
addToggle(P["Combat"], "Spin Combat", "SpinEnabled")
addAction(P["Combat"], "Impulso pra Frente", "Boost", Color3.fromRGB(168, 85, 247), function() local r = getRoot(); if r then r.CFrame = r.CFrame + r.CFrame.LookVector * 25 end end)

-- 7. Teleporte
addAction(P["Teleporte"], "Salvar Posição", "Salvar", Color3.fromRGB(45, 212, 191), function() local r = getRoot(); if r then State.SavedCFrame = r.CFrame; notify("TP", "Posição salva.") end end)
addAction(P["Teleporte"], "Ir pra Posição Salva", "TP", Color3.fromRGB(168, 85, 247), function() local r = getRoot(); if r and State.SavedCFrame then r.CFrame = State.SavedCFrame end end)

-- 8. Cartoon Fall (aba + janela)
addAction(P["Cartoon Fall"], "Abrir Janela Cartoon Fall", "Janela", Color3.fromRGB(234, 179, 8), function() openGameWindow("Cartoon Fall", "Physics") end)
addAction(P["Cartoon Fall"], "Criar Part 2048 (Piso)", "Criar 2048", Color3.fromRGB(45, 212, 191), function() createCartoonPart2048("floor") end)
addAction(P["Cartoon Fall"], "Criar Cubo 2048³", "Cubo 2048", Color3.fromRGB(168, 85, 247), function() createCartoonPart2048("cube") end)
addAction(P["Cartoon Fall"], "Remover Parts 2048", "Limpar", Color3.fromRGB(220, 38, 38), clearCartoonParts)

-- 9–16. Abas de Jogos (cada uma abre sua janela única)
local tabGamesMap = {
	["FTAP"] = "Fling Things and People",
	["MM2"] = "Murder Mystery 2",
	["Piggy"] = "Piggy",
	["Horror"] = "DOORS",
	["Obby"] = "Tower of Hell",
	["Natural Dis."] = "Natural Disaster Survival",
	["PvP / FPS"] = "Arsenal",
	["Simulators"] = "Blox Fruits",
}
for tabN, gName in pairs(tabGamesMap) do
	addAction(P[tabN], "Abrir Janela de " .. gName, "Abrir", Color3.fromRGB(168, 85, 247), function() openGameWindow(gName, tabN) end)
	for i = 1, 18 do
		local sub = gName .. " #" .. tostring(i)
		addAction(P[tabN], sub, "Janela", Color3.fromRGB(45, 212, 191), function() openGameWindow(sub, tabN) end)
	end
end

-- 17. Sistema
addToggle(P["Sistema"], "Anti-AFK", "AntiAFK")
addAction(P["Sistema"], "Salvar JSON", "Salvar", Color3.fromRGB(45, 212, 191), saveConfig)
addAction(P["Sistema"], "Rejoin", "Rejoin", Color3.fromRGB(168, 85, 247), function() pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end) end)

minBtn.MouseButton1Click:Connect(function() main.Visible = false; miniBtn.Visible = true end)
miniBtn.MouseButton1Click:Connect(function() main.Visible = true; miniBtn.Visible = false end)
closeBtn.MouseButton1Click:Connect(function()
	State.Destroyed = true; stopFly(); clearESP(); clearCartoonParts()
	for _, c in ipairs(State.Connections) do pcall(function() c:Disconnect() end) end
	pcall(function() gui:Destroy() end); pcall(function() winGui:Destroy() end); pcall(function() toastGui:Destroy() end)
end)

track(UserInputService.InputBegan:Connect(function(inp, gp) if not gp and inp.KeyCode == Enum.KeyCode.F8 then main.Visible = not main.Visible; miniBtn.Visible = not main.Visible end end))
track(UserInputService.JumpRequest:Connect(function() if Config.InfJump and not State.Destroyed then local h = getHum(); if h then pcall(function() h:ChangeState(Enum.HumanoidStateType.Jumping) end) end end end))
track(LocalPlayer.Idled:Connect(function() if Config.AntiAFK and not State.Destroyed then pcall(function() VirtualUser:Button2Down(Vector2.zero, Workspace.CurrentCamera.CFrame); task.wait(0.2); VirtualUser:Button2Up(Vector2.zero, Workspace.CurrentCamera.CFrame) end) end end))
track(RunService.RenderStepped:Connect(function() if not State.Destroyed and Config.ESPTracers then pcall(updateESP) end end))
track(RunService.Stepped:Connect(function()
	if State.Destroyed then return end
	local h, r, c = getHum(), getRoot(), getChar()
	if h then
		if Config.WalkSpeedEnabled then pcall(function() h.WalkSpeed = Config.WalkSpeed end) end
		if Config.JumpPowerEnabled then pcall(function() h.UseJumpPower = true; h.JumpPower = Config.JumpPower end) end
	end
	if Config.Noclip and c then for _, p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then pcall(function() p.CanCollide = false end) end end end
	if Config.SpinEnabled and r then pcall(function() r.CFrame = r.CFrame * CFrame.Angles(0, math.rad(Config.SpinSpeed), 0) end) end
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
	local cam = Workspace.CurrentCamera
	if cam and Config.FOVEnabled then pcall(function() cam.FieldOfView = Config.FOV end) end
end))

task.spawn(function() while not State.Destroyed do pcall(updateESP); task.wait(0.8) end end)
openTab("Player")
notify("YURI HUB V8", "Sliders + 17 abas + janelas por jogo!", Color3.fromRGB(168, 85, 247))

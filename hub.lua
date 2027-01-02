-- =========================================================
-- HOTEL HUB | hub.lua (Exclusivo para DOORS - Edicao Completa v3.1)
-- Modos: The Hotel, Hotel -, The Mines, The Outdoors, The Rooms,
--   The Backdoor, The Archives, The Stairwell, Super Hard Mode,
--   Retro Mode, Rush Mode, Trick or Treat, O Cofre de Doces,
--   Cringle Workshop, Movement & Visual, Settings
-- Suporte: Mobile, Tablet e PC | Delta Executor Friendly
-- made by giselecorreglian
-- =========================================================

local args = ...
args = type(args) == "table" and args or {}

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local SoundService = game:GetService("SoundService")

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then return end

local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 15)
if not PlayerGui then return end

local HUB_NAME = "HotelHub_DOORS_Main"
local MINI_NAME = "HotelHub_DOORS_Mini"
local CONFIG_FOLDER = "HotelHub_DOORS"
local CONFIG_FILE = CONFIG_FOLDER .. "/config_v3_1.json"
local ICON_ASSET_ID = (type(args.iconAssetId) == "string" and args.iconAssetId ~= "") and args.iconAssetId or "rbxassetid://12434169015"
local DEVICE = tostring(args.device or "PC")

for _, name in ipairs({ HUB_NAME, MINI_NAME, "HotelHub_Toasts" }) do
	local old = PlayerGui:FindFirstChild(name)
	if old then pcall(function() old:Destroy() end) end
end

-- =========================================================
-- MODULO 1: CONFIGURACAO E PERSISTENCIA EM JSON
-- =========================================================
local Config = {}

Config.Defaults = {
	-- The Hotel
	HotelDoorESP = false, HotelKeyESP = false, HotelLeverESP = false,
	HotelBookESP = true, HotelBreakerESP = false, HotelChestESP = false,
	HotelItemESP = false, HotelWardrobeESP = false, HotelEntityESP = false,
	HotelEntityAlerts = true, HotelSilenceLookmanDread = true,
	HotelAutoKey = false, HotelAutoLever = false, HotelAutoLoot = false, HotelAutoDoor = false,
	-- Hotel - (Hotel Minus)
	HotelMinusESP = true, HotelMinusBookESP = true, HotelMinusEntityESP = true,
	HotelMinusAlerts = true, HotelMinusSilenceLookmanDread = true,
	-- The Mines
	MinesGrumbleAlert = true, MinesGiggleAlert = true, MinesHaltAlert = true,
	MinesDreadAlert = true, MinesGloombatWarn = true, MinesBatteryESP = false,
	MinesGeneratorESP = false, MinesExitESP = true, MinesAutoPrompt = false,
	-- The Outdoors
	OutdoorsGroundskeeperAlert = true, OutdoorsMonumentAlert = true,
	OutdoorsMandrakeAlert = true, OutdoorsSurgeAlert = true,
	OutdoorsEyestalkAlert = true, OutdoorsBrambleAlert = true,
	OutdoorsEntityESP = true,
	OutdoorsShearsESP = true, OutdoorsPetalESP = true, OutdoorsShelterESP = true,
	OutdoorsAutoShears = false,
	-- The Rooms
	RoomsLockerESP = false, RoomsA60Alert = true, RoomsA90Alert = true,
	RoomsA120Alert = true, RoomsA90Banner = true, RoomsFullbright = false,
	RoomsAutoLockerMark = false,
	-- The Backdoor
	BackdoorTimerLeverESP = true, BackdoorKeyESP = true, BackdoorExitESP = true,
	BackdoorBlitzAlert = true, BackdoorLookmanAlert = false, BackdoorHasteAlert = true,
	BackdoorVacuumESP = true, BackdoorAutoTimerLever = false, BackdoorAutoKey = false,
	BackdoorTimerHUD = true,
	-- The Archives
	ArchivesHonchoAlert = true, ArchivesDronesAlert = true, ArchivesAlmaAlert = true,
	ArchivesPortraitESP = false, ArchivesBoxESP = false, ArchivesDepotESP = false,
	ArchivesTerminalESP = false, ArchivesExitESP = false, ArchivesAutoBoxPrompt = false,
	ArchivesCycleHUD = true,
	-- The Stairwell
	StairwellCreakAlert = true, StairwellNoiseAlert = true,
	StairwellHijackAlert = true, StairwellStemAlert = true,
	StairwellExitESP = true, StairwellAutoHUD = true,
	-- Super Hard Mode
	SHMTrapESP = false, SHMEntityAlert = true, SHMAntiBlur = false,
	SHMAntiShake = false, SHMItemHighlight = false, SHMKeyAuto = false,
	-- Retro Mode
	RetroDoorESP = false, RetroKeyESP = false, RetroEntityAlert = true,
	RetroClassicLight = false, RetroAutoInteract = false,
	-- Rush Mode
	RushRapidAlert = true, RushNearestLockerESP = false, RushDoorWaypoint = false,
	RushDistanceHUD = true, RushAutoEquipLight = false,
	-- Eventos / Modos Extras
	EventTrickAlert = true, EventTrickESP = false,
	CandyVaultESP = true, CandyVaultAlert = true, CandyVaultAutoPrompt = false,
	EventCringleAlert = true, EventCringleESP = false,
	-- Movement & Visual
	WalkSpeed = 16, WalkSpeedEnabled = false, FOV = 70, FOVEnabled = false,
	Fullbright = false, RemoveFog = false, NoCameraShake = false, Noclip = false,
	-- Settings
	SoundAlert = true,
	UiScale = (DEVICE == "Mobile") and 0.86 or (DEVICE == "Tablet" and 0.94 or 1.0),
	UiTransparency = 0.04,
	ESPMaxDistance = 300,
}

Config.Values = {}
for k, v in pairs(Config.Defaults) do Config.Values[k] = v end

function Config.Load()
	pcall(function()
		if type(isfile) == "function" and type(readfile) == "function" and isfile(CONFIG_FILE) then
			local decoded = HttpService:JSONDecode(readfile(CONFIG_FILE))
			if type(decoded) == "table" then
				for k, def in pairs(Config.Defaults) do
					if decoded[k] ~= nil and type(decoded[k]) == type(def) then
						Config.Values[k] = decoded[k]
					end
				end
			end
		end
	end)
end

function Config.Save()
	pcall(function()
		if type(writefile) == "function" then
			if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder(CONFIG_FOLDER) then
				makefolder(CONFIG_FOLDER)
			end
			writefile(CONFIG_FILE, HttpService:JSONEncode(Config.Values))
		end
	end)
end

function Config.Reset()
	for k, v in pairs(Config.Defaults) do Config.Values[k] = v end
	Config.Save()
end

Config.Load()

-- =========================================================
-- MODULO 2: ESTADO GLOBAL E UTILITARIOS
-- =========================================================
local State = {
	Destroyed = false,
	Connections = {},
	CurrentRoomLabel = "0",
	CurrentRoomNumber = 0,
	LastEntityAlertTime = {},
	OriginalLighting = {
		Brightness = Lighting.Brightness, Ambient = Lighting.Ambient,
		OutdoorAmbient = Lighting.OutdoorAmbient, FogEnd = Lighting.FogEnd,
		FogStart = Lighting.FogStart, GlobalShadows = Lighting.GlobalShadows,
		ClockTime = Lighting.ClockTime,
	},
	ESPObjects = {},
	ActiveEntities = {},
	NearestLockerDist = -1,
	NearestDoorDist = -1,
	BackdoorTimerText = "--",
	ArchivesCycleText = "--",
	SubfloorHint = "Hotel/Lobby",
}

local function track(conn)
	if conn then table.insert(State.Connections, conn) end
	return conn
end

local function getCharacterParts()
	local char = LocalPlayer.Character
	if not char then return nil, nil, nil end
	return char, char:FindFirstChildOfClass("Humanoid"), char:FindFirstChild("HumanoidRootPart")
end

local function getDistanceFromPlayer(pos)
	local _, _, root = getCharacterParts()
	if not root or not pos then return math.huge end
	return (pos - root.Position).Magnitude
end

local function getInstancePosition(inst)
	if not inst then return nil end
	if inst:IsA("BasePart") then return inst.Position end
	if inst:IsA("Model") then
		if inst.PrimaryPart then return inst.PrimaryPart.Position end
		local bp = inst:FindFirstChildWhichIsA("BasePart", true)
		if bp then return bp.Position end
	end
	return nil
end

local function getLatestRoomModel()
	local cr = workspace:FindFirstChild("CurrentRooms")
	if not cr then return nil end
	local bestNum, bestModel = -math.huge, nil
	for _, child in ipairs(cr:GetChildren()) do
		local n = tonumber(child.Name)
		if n and n > bestNum then bestNum = n; bestModel = child end
	end
	if bestModel then
		State.CurrentRoomNumber = bestNum
		State.CurrentRoomLabel = bestModel.Name
		if bestNum >= 100 then
			State.SubfloorHint = "The Mines"
		elseif bestNum < 0 then
			State.SubfloorHint = "The Backdoor"
		else
			State.SubfloorHint = "The Hotel"
		end
	end
	return bestModel
end

local function firePromptSafe(prompt)
	if not prompt or not prompt:IsA("ProximityPrompt") or not prompt.Enabled then return end
	if type(fireproximityprompt) == "function" then
		pcall(function() fireproximityprompt(prompt, 0) end)
		pcall(function() fireproximityprompt(prompt) end)
	end
end

-- =========================================================
-- MODULO 3: NOTIFICACOES, SOM E BANNER A-90
-- =========================================================
local NotifySystem = {}

local toastGui = Instance.new("ScreenGui")
toastGui.Name = "HotelHub_Toasts"
toastGui.ResetOnSpawn = false; toastGui.IgnoreGuiInset = true; toastGui.DisplayOrder = 150
toastGui.Parent = PlayerGui

local toastContainer = Instance.new("Frame")
toastContainer.Size = UDim2.fromOffset(315, 240); toastContainer.Position = UDim2.new(1, -329, 0, 14)
toastContainer.BackgroundTransparency = 1; toastContainer.Parent = toastGui
local toastList = Instance.new("UIListLayout", toastContainer)
toastList.SortOrder = Enum.SortOrder.LayoutOrder; toastList.VerticalAlignment = Enum.VerticalAlignment.Top; toastList.Padding = UDim.new(0, 6)

local a90Banner = Instance.new("Frame")
a90Banner.Size = UDim2.fromOffset(300, 66); a90Banner.Position = UDim2.new(0.5, -150, 0.14, 0)
a90Banner.BackgroundColor3 = Color3.fromRGB(127, 29, 29); a90Banner.BorderSizePixel = 0; a90Banner.Visible = false; a90Banner.Parent = toastGui
Instance.new("UICorner", a90Banner).CornerRadius = UDim.new(0, 12)
local a90Stroke = Instance.new("UIStroke", a90Banner); a90Stroke.Color = Color3.fromRGB(248, 113, 113); a90Stroke.Thickness = 2
local a90Label = Instance.new("TextLabel", a90Banner)
a90Label.Size = UDim2.new(1, -16, 1, 0); a90Label.Position = UDim2.fromOffset(8, 0); a90Label.BackgroundTransparency = 1
a90Label.Text = "A-90 DETECTADO! PARE DE SE MOVER!"; a90Label.TextColor3 = Color3.new(1, 1, 1); a90Label.Font = Enum.Font.GothamBlack; a90Label.TextSize = 14; a90Label.TextWrapped = true

local function playAlertBeep(pitch)
	if not Config.Values.SoundAlert then return end
	pcall(function()
		local s = Instance.new("Sound")
		s.SoundId = "rbxassetid://4590662766"; s.Volume = 0.7; s.PlaybackSpeed = pitch or 1.0; s.Parent = SoundService
		s:Play(); task.delay(1.8, function() pcall(function() s:Destroy() end) end)
	end)
end

function NotifySystem.Push(title, msg, color)
	color = color or Color3.fromRGB(217, 164, 65)
	local card = Instance.new("Frame")
	card.Size = UDim2.new(1, 0, 0, 54); card.BackgroundColor3 = Color3.fromRGB(22, 18, 30); card.BackgroundTransparency = 0.08; card.BorderSizePixel = 0; card.Parent = toastContainer
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 9)
	local st = Instance.new("UIStroke", card); st.Color = color; st.Thickness = 1.4

	local tLbl = Instance.new("TextLabel", card)
	tLbl.Size = UDim2.new(1, -16, 0, 18); tLbl.Position = UDim2.fromOffset(8, 5); tLbl.BackgroundTransparency = 1
	tLbl.Text = tostring(title); tLbl.TextColor3 = color; tLbl.Font = Enum.Font.GothamBold; tLbl.TextSize = 12; tLbl.TextXAlignment = Enum.TextXAlignment.Left

	local mLbl = Instance.new("TextLabel", card)
	mLbl.Size = UDim2.new(1, -16, 0, 26); mLbl.Position = UDim2.fromOffset(8, 22); mLbl.BackgroundTransparency = 1
	mLbl.Text = tostring(msg); mLbl.TextColor3 = Color3.fromRGB(241, 245, 249); mLbl.Font = Enum.Font.Gotham; mLbl.TextSize = 11; mLbl.TextWrapped = true; mLbl.TextXAlignment = Enum.TextXAlignment.Left

	task.delay(3.4, function() if card and card.Parent then pcall(function() card:Destroy() end) end end)
end

function NotifySystem.AlertEntity(entityName, detail, color, pitch, cooldownOverride)
	local now = os.clock()
	local cd = cooldownOverride or 4.5
	if now - (State.LastEntityAlertTime[entityName] or 0) < cd then return end
	State.LastEntityAlertTime[entityName] = now
	playAlertBeep(pitch or 1.05)
	NotifySystem.Push("ENTIDADE: " .. entityName, detail or "Cuidado!", color or Color3.fromRGB(239, 68, 68))
	if entityName == "A-90" and Config.Values.RoomsA90Banner then
		a90Banner.Visible = true
		task.delay(2.4, function() if a90Banner then a90Banner.Visible = false end end)
	end
end

-- =========================================================
-- MODULO 4: ESP CENTRAL E VISUAL / MOVIMENTO
-- =========================================================
local ESP = {}

function ESP.Remove(inst)
	local entry = State.ESPObjects[inst]
	if not entry then return end
	if entry.highlight then pcall(function() entry.highlight:Destroy() end) end
	if entry.billboard then pcall(function() entry.billboard:Destroy() end) end
	State.ESPObjects[inst] = nil
end

function ESP.ClearByCategory(category)
	local keys = {}
	for inst, entry in pairs(State.ESPObjects) do
		if entry.category == category then table.insert(keys, inst) end
	end
	for _, inst in ipairs(keys) do ESP.Remove(inst) end
end

function ESP.ClearAll()
	local keys = {}
	for inst in pairs(State.ESPObjects) do table.insert(keys, inst) end
	for _, inst in ipairs(keys) do ESP.Remove(inst) end
end

function ESP.Add(inst, category, labelText, color)
	if not inst or not inst.Parent then return end
	local existing = State.ESPObjects[inst]
	if existing then
		if existing.category ~= category then
			ESP.Remove(inst)
		else
			local d = getDistanceFromPlayer(getInstancePosition(inst))
			if existing.label and d < math.huge then
				existing.label.Text = string.format("%s [%dm]", labelText, math.floor(d))
			end
			return
		end
	end
	local adornee = inst:IsA("BasePart") and inst or inst:FindFirstChildWhichIsA("BasePart", true)
	if not adornee then return end

	local hl = Instance.new("Highlight")
	hl.Name = "HotelHub_HL"; hl.Adornee = inst; hl.FillColor = color; hl.FillTransparency = 0.62
	hl.OutlineColor = color; hl.OutlineTransparency = 0.1; hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop; hl.Parent = inst

	local bb = Instance.new("BillboardGui")
	bb.Name = "HotelHub_BB"; bb.Adornee = adornee; bb.Size = UDim2.fromOffset(170, 26); bb.StudsOffset = Vector3.new(0, 2.2, 0); bb.AlwaysOnTop = true; bb.Parent = adornee
	local lbl = Instance.new("TextLabel", bb)
	lbl.Size = UDim2.fromScale(1, 1); lbl.BackgroundTransparency = 1; lbl.Text = labelText; lbl.TextColor3 = color
	lbl.TextStrokeTransparency = 0.2; lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 11

	State.ESPObjects[inst] = { highlight = hl, billboard = bb, label = lbl, category = category }
end

function ESP.PruneInvalid()
	local maxDist = Config.Values.ESPMaxDistance or 300
	local keys = {}
	for inst in pairs(State.ESPObjects) do
		if not inst or not inst.Parent then
			table.insert(keys, inst)
		else
			local pos = getInstancePosition(inst)
			if pos and getDistanceFromPlayer(pos) > maxDist then table.insert(keys, inst) end
		end
	end
	for _, inst in ipairs(keys) do ESP.Remove(inst) end
end

local Visual = {}

function Visual.ApplyLighting()
	if Config.Values.Fullbright or Config.Values.RoomsFullbright then
		Lighting.Brightness = 2.6; Lighting.Ambient = Color3.fromRGB(215, 215, 215); Lighting.OutdoorAmbient = Color3.fromRGB(215, 215, 215)
		Lighting.GlobalShadows = false; Lighting.ClockTime = 14
	elseif Config.Values.RetroClassicLight then
		Lighting.Brightness = 1.9; Lighting.Ambient = Color3.fromRGB(165, 165, 165); Lighting.OutdoorAmbient = Color3.fromRGB(165, 165, 165); Lighting.GlobalShadows = true
	else
		Lighting.Brightness = State.OriginalLighting.Brightness; Lighting.Ambient = State.OriginalLighting.Ambient
		Lighting.OutdoorAmbient = State.OriginalLighting.OutdoorAmbient; Lighting.GlobalShadows = State.OriginalLighting.GlobalShadows; Lighting.ClockTime = State.OriginalLighting.ClockTime
	end
	Lighting.FogStart = Config.Values.RemoveFog and 0 or State.OriginalLighting.FogStart
	Lighting.FogEnd = Config.Values.RemoveFog and 100000 or State.OriginalLighting.FogEnd
	if Config.Values.SHMAntiBlur then
		for _, eff in ipairs(Lighting:GetChildren()) do
			if eff:IsA("BlurEffect") or eff:IsA("ColorCorrectionEffect") then eff.Enabled = false end
		end
	end
end

function Visual.ApplyPlayerAndCamera()
	local _, hum = getCharacterParts()
	if hum and Config.Values.WalkSpeedEnabled then
		pcall(function() hum.WalkSpeed = math.clamp(tonumber(Config.Values.WalkSpeed) or 16, 12, 32) end)
	end
	local cam = workspace.CurrentCamera
	if cam and Config.Values.FOVEnabled then
		pcall(function() cam.FieldOfView = math.clamp(tonumber(Config.Values.FOV) or 70, 50, 120) end)
	end
end

-- =========================================================
-- MODULO 5: CATALOGO DE ENTIDADES (TODOS OS PISOS/MODOS)
-- =========================================================
local ENTITY_CATALOG = {
	-- Hotel
	{ key = "rushmoving",    label = "Rush",           mode = "Hotel",     color = Color3.fromRGB(239, 68, 68),   pitch = 1.0,  tip = "Esconda-se no armario!" },
	{ key = "ambushmoving",  label = "Ambush",         mode = "Hotel",     color = Color3.fromRGB(34, 197, 94),   pitch = 1.25, tip = "Rebote multiplo!" },
	{ key = "eyes",          label = "Eyes",           mode = "Hotel",     color = Color3.fromRGB(168, 85, 247),  pitch = 0.9,  tip = "Desvie o olhar!" },
	{ key = "seekmoving",    label = "Seek",           mode = "Hotel",     color = Color3.fromRGB(239, 68, 68),   pitch = 0.85, tip = "Perseguicao ativa!" },
	{ key = "figurerig",     label = "Figure",         mode = "Hotel",     color = Color3.fromRGB(249, 115, 22),  pitch = 0.8,  tip = "Agache e evite barulho!" },
	{ key = "screech",       label = "Screech",        mode = "Hotel",     color = Color3.fromRGB(148, 163, 184), pitch = 1.3,  tip = "Olhe ao redor!" },
	{ key = "dupe",          label = "Dupe",           mode = "Hotel",     color = Color3.fromRGB(239, 68, 68),   pitch = 0.95, tip = "Porta falsa!" },
	{ key = "lookman",       label = "Lookman",        mode = "Backdoor",  color = Color3.fromRGB(168, 85, 247),  pitch = 0.85, tip = "Nao encare!" },
	-- Mines
	{ key = "grumble",       label = "Grumble",        mode = "Mines",     color = Color3.fromRGB(249, 115, 22),  pitch = 0.85, tip = "Evite o campo de visao!" },
	{ key = "giggle",        label = "Giggle",         mode = "Mines",     color = Color3.fromRGB(250, 204, 21),  pitch = 1.3,  tip = "Olhe para cima!" },
	{ key = "halt",          label = "Halt",           mode = "Mines",     color = Color3.fromRGB(56, 189, 248),  pitch = 1.1,  tip = "Vire de costas quando avisar!" },
	{ key = "dread",         label = "Dread",          mode = "Mines",     color = Color3.fromRGB(148, 163, 184), pitch = 0.8,  tip = "Avance de sala!" },
	-- Outdoors
	{ key = "groundskeeper", label = "Groundskeeper",  mode = "Outdoors",  color = Color3.fromRGB(34, 197, 94),   pitch = 0.85, tip = "NAO PISE NA GRAMA!" },
	{ key = "monument",      label = "Monument",       mode = "Outdoors",  color = Color3.fromRGB(148, 163, 184), pitch = 1.0,  tip = "Mantenha na tela!" },
	{ key = "mandrake",      label = "Mandrake",       mode = "Outdoors",  color = Color3.fromRGB(234, 179, 8),   pitch = 1.35, tip = "Replante ou corra!" },
	{ key = "surge",         label = "Surge",          mode = "Outdoors",  color = Color3.fromRGB(56, 189, 248),  pitch = 1.25, tip = "Entre sob um teto/abrigo!" },
	{ key = "eyestalk",      label = "Eyestalk",       mode = "Outdoors",  color = Color3.fromRGB(168, 85, 247),  pitch = 1.15, tip = "Continue correndo!" },
	{ key = "bramble",       label = "Bramble",        mode = "Outdoors",  color = Color3.fromRGB(249, 115, 22),  pitch = 0.95, tip = "Pare quando a luz acender!" },
	-- Rooms
	{ key = "a60",           label = "A-60",           mode = "Rooms",     color = Color3.fromRGB(239, 68, 68),   pitch = 1.35, tip = "Esconda-se no Locker!" },
	{ key = "a90",           label = "A-90",           mode = "Rooms",     color = Color3.fromRGB(248, 113, 113), pitch = 1.5,  tip = "PARE DE SE MOVER!" },
	{ key = "a120",          label = "A-120",          mode = "Rooms",     color = Color3.fromRGB(148, 163, 184), pitch = 1.15, tip = "Retorna pela sala!" },
	-- Backdoor
	{ key = "blitz",         label = "Blitz",          mode = "Backdoor",  color = Color3.fromRGB(250, 204, 21),  pitch = 1.2,  tip = "Abrigo! Cuidado com timer." },
	{ key = "haste",         label = "Haste",          mode = "Backdoor",  color = Color3.fromRGB(239, 68, 68),   pitch = 1.45, tip = "Puxe Timer Lever!" },
	-- Archives
	{ key = "honcho",        label = "Honcho",         mode = "Archives",  color = Color3.fromRGB(220, 38, 38),   pitch = 0.9,  tip = "Boss das caixas/esteiras!" },
	{ key = "drone",         label = "Drones",         mode = "Archives",  color = Color3.fromRGB(249, 115, 22),  pitch = 1.2,  tip = "Debandada de Drones!" },
	{ key = "alma",          label = "Alma",           mode = "Archives",  color = Color3.fromRGB(192, 132, 252), pitch = 1.15, tip = "Cuidado com olhar/minigame!" },
	{ key = "portrait",      label = "Portrait",       mode = "Archives",  color = Color3.fromRGB(56, 189, 248),  pitch = 1.0,  tip = "Espelho ativo!" },
	-- Stairwell
	{ key = "creak",         label = "Creak",          mode = "Stairwell", color = Color3.fromRGB(239, 68, 68),   pitch = 0.85, tip = "Risco no Stairwell!" },
	{ key = "noise",         label = "Noise",          mode = "Stairwell", color = Color3.fromRGB(250, 204, 21),  pitch = 1.3,  tip = "Controle o som!" },
	{ key = "hijack",        label = "Hijack",         mode = "Stairwell", color = Color3.fromRGB(168, 85, 247),  pitch = 1.1,  tip = "Alerta Hijack!" },
	{ key = "stem",          label = "Stem",           mode = "Stairwell", color = Color3.fromRGB(34, 197, 94),   pitch = 1.2,  tip = "Ameaca Stem!" },
	-- Eventos / SHM / Retro
	{ key = "treater",       label = "Treater",        mode = "Trick",     color = Color3.fromRGB(249, 115, 22),  pitch = 1.1,  tip = "Evento Trick or Treat!" },
	{ key = "candyvault",    label = "Candy Vault",    mode = "Vault",     color = Color3.fromRGB(236, 72, 153),  pitch = 1.2,  tip = "Cofre de Doces ativo!" },
	{ key = "cringle",       label = "Cringle",        mode = "Cringle",   color = Color3.fromRGB(56, 189, 248),  pitch = 1.0,  tip = "Evento Cringle Workshop!" },
	{ key = "jeffthekiller", label = "Jeff The Killer",mode = "SHM",       color = Color3.fromRGB(239, 68, 68),   pitch = 0.9,  tip = "Super Hard Mode!" },
	{ key = "retro",         label = "Entidade Retro", mode = "Retro",     color = Color3.fromRGB(56, 189, 248),  pitch = 1.1,  tip = "Retro Mode!" },
}

local Scanner = {}

function Scanner.ScanEntities()
	table.clear(State.ActiveEntities)
	local hasGloombat = false
	local isMinus = (State.SubfloorHint == "Hotel -")

	if not Config.Values.HotelEntityESP then ESP.ClearByCategory("entity") end
	if not Config.Values.OutdoorsEntityESP then ESP.ClearByCategory("outdoors_entity") end
	if not Config.Values.HotelMinusEntityESP then ESP.ClearByCategory("minus_entity") end

	for _, child in ipairs(workspace:GetChildren()) do
		local n = child.Name:lower():gsub("%s+", "")
		if n:find("gloombat", 1, true) then hasGloombat = true end

		for _, spec in ipairs(ENTITY_CATALOG) do
			if n:find(spec.key, 1, true) then
				table.insert(State.ActiveEntities, spec.label)

				local alertOn = false
				local cooldown = 5.0
				if spec.mode == "Hotel" then
					alertOn = isMinus and Config.Values.HotelMinusAlerts or Config.Values.HotelEntityAlerts
				elseif spec.mode == "Mines" then
					if spec.label == "Grumble" then alertOn = Config.Values.MinesGrumbleAlert
					elseif spec.label == "Giggle" then alertOn = Config.Values.MinesGiggleAlert
					elseif spec.label == "Halt" then alertOn = Config.Values.MinesHaltAlert
					elseif spec.label == "Dread" then alertOn = Config.Values.MinesDreadAlert; cooldown = 24.0 end
				elseif spec.mode == "Outdoors" then
					if spec.label == "Groundskeeper" then alertOn = Config.Values.OutdoorsGroundskeeperAlert
					elseif spec.label == "Monument" then alertOn = Config.Values.OutdoorsMonumentAlert
					elseif spec.label == "Mandrake" then alertOn = Config.Values.OutdoorsMandrakeAlert
					elseif spec.label == "Surge" then alertOn = Config.Values.OutdoorsSurgeAlert
					elseif spec.label == "Eyestalk" then alertOn = Config.Values.OutdoorsEyestalkAlert
					elseif spec.label == "Bramble" then alertOn = Config.Values.OutdoorsBrambleAlert end
				elseif spec.mode == "Rooms" then
					if spec.label == "A-60" then alertOn = Config.Values.RoomsA60Alert
					elseif spec.label == "A-90" then alertOn = Config.Values.RoomsA90Alert
					elseif spec.label == "A-120" then alertOn = Config.Values.RoomsA120Alert end
				elseif spec.mode == "Backdoor" then
					if spec.label == "Blitz" then alertOn = Config.Values.BackdoorBlitzAlert
					elseif spec.label == "Lookman" then alertOn = Config.Values.BackdoorLookmanAlert; cooldown = 22.0
					elseif spec.label == "Haste" then alertOn = Config.Values.BackdoorHasteAlert end
				elseif spec.mode == "Archives" then
					if spec.label == "Honcho" then alertOn = Config.Values.ArchivesHonchoAlert
					elseif spec.label == "Drones" then alertOn = Config.Values.ArchivesDronesAlert
					elseif spec.label == "Alma" then alertOn = Config.Values.ArchivesAlmaAlert end
				elseif spec.mode == "Stairwell" then
					if spec.label == "Creak" then alertOn = Config.Values.StairwellCreakAlert
					elseif spec.label == "Noise" then alertOn = Config.Values.StairwellNoiseAlert
					elseif spec.label == "Hijack" then alertOn = Config.Values.StairwellHijackAlert
					elseif spec.label == "Stem" then alertOn = Config.Values.StairwellStemAlert end
				elseif spec.mode == "Trick" then alertOn = Config.Values.EventTrickAlert
				elseif spec.mode == "Vault" then alertOn = Config.Values.CandyVaultAlert
				elseif spec.mode == "Cringle" then alertOn = Config.Values.EventCringleAlert
				elseif spec.mode == "SHM" then alertOn = Config.Values.SHMEntityAlert
				elseif spec.mode == "Retro" then alertOn = Config.Values.RetroEntityAlert end

				-- Anti-spam Lookman e Dread no Hotel / Hotel -
				if spec.label == "Lookman" or spec.label == "Dread" then
					local silence = isMinus and Config.Values.HotelMinusSilenceLookmanDread or Config.Values.HotelSilenceLookmanDread
					if silence then alertOn = false end
					local dist = getDistanceFromPlayer(getInstancePosition(child))
					if dist > 65 then alertOn = false end
				end

				if Config.Values.RushRapidAlert and (spec.label == "Rush" or spec.label == "Ambush" or spec.label == "Blitz" or spec.label == "Drones") then
					alertOn = true
				end
				if alertOn then NotifySystem.AlertEntity(spec.label, spec.tip, spec.color, spec.pitch, cooldown) end

				if spec.mode == "Outdoors" and Config.Values.OutdoorsEntityESP then
					ESP.Add(child, "outdoors_entity", spec.label, spec.color)
				elseif isMinus and Config.Values.HotelMinusEntityESP then
					ESP.Add(child, "minus_entity", spec.label, spec.color)
				elseif Config.Values.HotelEntityESP then
					ESP.Add(child, "entity", spec.label, spec.color)
				end
			end
		end
	end

	if hasGloombat and Config.Values.MinesGloombatWarn then
		local char = LocalPlayer.Character
		if char and char:FindFirstChildWhichIsA("Tool") then
			NotifySystem.AlertEntity("Gloombats", "Apague luzes/lanternas!", Color3.fromRGB(168, 85, 247), 1.25, 8.0)
		end
	end
end

function Scanner.ScanSubfloorHUD()
	State.BackdoorTimerText = "--"
	State.ArchivesCycleText = "--"
	for _, desc in ipairs(workspace:GetDescendants()) do
		local n = desc.Name:lower()
		if n:find("minus", 1, true) or n:find("hotel-", 1, true) then
			State.SubfloorHint = "Hotel -"
		elseif n:find("candyvault", 1, true) or n:find("vault", 1, true) then
			State.SubfloorHint = "Cofre de Doces"
		end
		if desc:IsA("StringValue") or desc:IsA("NumberValue") or desc:IsA("IntValue") then
			if n:find("timer", 1, true) or n:find("haste", 1, true) then
				State.BackdoorTimerText = tostring(desc.Value) .. "s"
			elseif n:find("clock", 1, true) or n:find("cycle", 1, true) or n:find("archive", 1, true) then
				State.ArchivesCycleText = tostring(desc.Value)
			end
		end
	end
end

function Scanner.ScanRooms()
	local latest = getLatestRoomModel()
	local cr = workspace:FindFirstChild("CurrentRooms")
	if not cr then return end
	local nearestLocker, nearestLockerDist = nil, math.huge
	local nearestDoor, nearestDoorDist = nil, math.huge

	-- Limpeza rigorosa de categorias quando desligadas (evita vazamento do Archives para outros modos)
	if not Config.Values.ArchivesBoxESP then ESP.ClearByCategory("box") end
	if not Config.Values.ArchivesDepotESP then ESP.ClearByCategory("depot") end
	if not Config.Values.ArchivesPortraitESP then ESP.ClearByCategory("portrait") end
	if not Config.Values.ArchivesTerminalESP then ESP.ClearByCategory("terminal") end
	if not (Config.Values.HotelBookESP or Config.Values.HotelMinusBookESP) then ESP.ClearByCategory("book") end
	if not Config.Values.CandyVaultESP then ESP.ClearByCategory("vault") end

	for _, room in ipairs(cr:GetChildren()) do
		local roomNum = tonumber(room.Name) or 0
		if math.abs(roomNum - State.CurrentRoomNumber) <= 2 then
			for _, desc in ipairs(room:GetDescendants()) do
				local n = desc.Name:lower()
				if desc:IsA("Model") and (n == "door" or n:find("exit", 1, true)) then
					local d = getDistanceFromPlayer(getInstancePosition(desc))
					if d < nearestDoorDist then nearestDoorDist = d; nearestDoor = desc end
					if Config.Values.HotelDoorESP or Config.Values.RetroDoorESP then
						ESP.Add(desc, "door", "Porta " .. room.Name, Color3.fromRGB(56, 189, 248))
					elseif (Config.Values.MinesExitESP or Config.Values.BackdoorExitESP or Config.Values.StairwellExitESP) and n:find("exit", 1, true) then
						ESP.Add(desc, "exit", "Saida " .. room.Name, Color3.fromRGB(34, 197, 94))
					end
				end
				-- Livros da biblioteca (The Hotel e Hotel -)
				if (Config.Values.HotelBookESP or Config.Values.HotelMinusBookESP)
					and (n:find("book", 1, true) or n:find("hintpaper", 1, true) or n:find("libraryhint", 1, true)) then
					ESP.Add(desc, "book", "Livro Biblioteca", Color3.fromRGB(250, 204, 21))
				end
				if (Config.Values.HotelKeyESP or Config.Values.RetroKeyESP or Config.Values.BackdoorKeyESP) and n == "keyobtain" then
					ESP.Add(desc, "key", "Chave", Color3.fromRGB(250, 204, 21))
					if Config.Values.HotelAutoKey or Config.Values.SHMKeyAuto or Config.Values.RetroAutoInteract or Config.Values.BackdoorAutoKey then
						local pr = desc:FindFirstChildWhichIsA("ProximityPrompt", true)
						if pr and getDistanceFromPlayer(getInstancePosition(desc)) < 16 then firePromptSafe(pr) end
					end
				end
				if n:find("timelever", 1, true) or n == "leverforgate" then
					if Config.Values.BackdoorTimerLeverESP or Config.Values.HotelLeverESP then ESP.Add(desc, "lever", "Timer Lever", Color3.fromRGB(249, 115, 22)) end
					if Config.Values.BackdoorAutoTimerLever or Config.Values.HotelAutoLever then
						local pr = desc:FindFirstChildWhichIsA("ProximityPrompt", true)
						if pr and getDistanceFromPlayer(getInstancePosition(desc)) < 18 then firePromptSafe(pr) end
					end
				end
				if Config.Values.BackdoorVacuumESP and n:find("vacuum", 1, true) then ESP.Add(desc, "vacuum", "VACUUM", Color3.fromRGB(239, 68, 68)) end
				if Config.Values.OutdoorsShearsESP and (n:find("shear", 1, true) or n:find("ironkey", 1, true)) then
					ESP.Add(desc, "shears", desc.Name, Color3.fromRGB(34, 197, 94))
					if Config.Values.OutdoorsAutoShears then
						local pr = desc:FindFirstChildWhichIsA("ProximityPrompt", true)
						if pr and getDistanceFromPlayer(getInstancePosition(desc)) < 15 then firePromptSafe(pr) end
					end
				end
				if Config.Values.OutdoorsPetalESP and n:find("petal", 1, true) then ESP.Add(desc, "petal", "Lotus Petal", Color3.fromRGB(236, 72, 153)) end
				if Config.Values.OutdoorsShelterESP and (n:find("shed", 1, true) or n:find("crypt", 1, true) or n:find("cabin", 1, true)) then
					ESP.Add(desc, "shelter", "Abrigo", Color3.fromRGB(56, 189, 248))
				end
				if Config.Values.MinesBatteryESP and n:find("battery", 1, true) then ESP.Add(desc, "battery", "Bateria", Color3.fromRGB(250, 204, 21)) end
				if Config.Values.MinesGeneratorESP and n:find("generator", 1, true) then ESP.Add(desc, "gen", "Gerador", Color3.fromRGB(168, 85, 247)) end
				if Config.Values.ArchivesBoxESP and (n:find("mail", 1, true) or n:find("box", 1, true)) then
					ESP.Add(desc, "box", "Caixa Archives", Color3.fromRGB(250, 204, 21))
					if Config.Values.ArchivesAutoBoxPrompt then
						local pr = desc:FindFirstChildWhichIsA("ProximityPrompt", true)
						if pr and getDistanceFromPlayer(getInstancePosition(desc)) < 14 then firePromptSafe(pr) end
					end
				end
				if Config.Values.ArchivesDepotESP and (n:find("depot", 1, true) or n:find("conveyor", 1, true)) then ESP.Add(desc, "depot", "Esteira", Color3.fromRGB(168, 85, 247)) end
				if Config.Values.CandyVaultESP and (n:find("candy", 1, true) or n:find("vault", 1, true) or n:find("sweet", 1, true)) then
					ESP.Add(desc, "vault", "Doce / Cofre", Color3.fromRGB(236, 72, 153))
					if Config.Values.CandyVaultAutoPrompt then
						local pr = desc:FindFirstChildWhichIsA("ProximityPrompt", true)
						if pr and getDistanceFromPlayer(getInstancePosition(desc)) < 14 then firePromptSafe(pr) end
					end
				end
				if Config.Values.EventTrickESP and (n:find("pumpkin", 1, true) or n:find("trick", 1, true)) then ESP.Add(desc, "trick", "Evento", Color3.fromRGB(249, 115, 22)) end
				if Config.Values.EventCringleESP and (n:find("gift", 1, true) or n:find("snow", 1, true)) then ESP.Add(desc, "cringle", "Cringle", Color3.fromRGB(56, 189, 248)) end
				if n == "wardrobe" or n == "rooms_locker" or n == "locker" then
					local d = getDistanceFromPlayer(getInstancePosition(desc))
					if d < nearestLockerDist then nearestLockerDist = d; nearestLocker = desc end
					if Config.Values.HotelWardrobeESP or Config.Values.RoomsLockerESP then ESP.Add(desc, "locker", "Armario", Color3.fromRGB(96, 165, 250)) end
				end
				if (Config.Values.HotelAutoLoot or Config.Values.RetroAutoInteract or Config.Values.MinesAutoPrompt) and desc:IsA("ProximityPrompt") then
					local pn = desc.Parent and desc.Parent.Name:lower() or ""
					if pn:find("key", 1, true) or pn:find("gold", 1, true) or pn:find("drawer", 1, true) then
						local pPos = getInstancePosition(desc.Parent)
						if pPos and getDistanceFromPlayer(pPos) < 12 then firePromptSafe(desc) end
					end
				end
				if Config.Values.HotelAutoDoor and latest and room == latest and n == "door" and desc:IsA("Model") then
					local pr = desc:FindFirstChildWhichIsA("ProximityPrompt", true)
					if pr and getDistanceFromPlayer(getInstancePosition(desc)) < 11 then firePromptSafe(pr) end
				end
			end
		end
	end

	State.NearestLockerDist = (nearestLockerDist < math.huge) and math.floor(nearestLockerDist) or -1
	State.NearestDoorDist = (nearestDoorDist < math.huge) and math.floor(nearestDoorDist) or -1
	if (Config.Values.RushNearestLockerESP or Config.Values.RoomsAutoLockerMark) and nearestLocker then
		ESP.Add(nearestLocker, "rush_locker", "ABRIGO PROXIMO", Color3.fromRGB(34, 197, 94))
	end
	if Config.Values.RushDoorWaypoint and nearestDoor then
		ESP.Add(nearestDoor, "rush_door", "PROXIMA PORTA", Color3.fromRGB(250, 204, 21))
	end
end

-- =========================================================
-- MODULO 6: INTERFACE (TEMA OBSIDIAN + OURO + ROXO)
-- =========================================================
local Theme = {
	Bg = Color3.fromRGB(16, 14, 22), Top = Color3.fromRGB(24, 20, 34), Side = Color3.fromRGB(20, 17, 28),
	Card = Color3.fromRGB(31, 26, 44), Gold = Color3.fromRGB(217, 164, 65), Purple = Color3.fromRGB(168, 85, 247),
	Text = Color3.fromRGB(245, 243, 255), SubText = Color3.fromRGB(196, 181, 253), Danger = Color3.fromRGB(220, 38, 38),
}

local gui = Instance.new("ScreenGui")
gui.Name = HUB_NAME; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true; gui.DisplayOrder = 100; gui.Parent = PlayerGui
local uiScale = Instance.new("UIScale", gui); uiScale.Scale = Config.Values.UiScale or 1

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(680, 450); main.Position = UDim2.new(0.5, -340, 0.5, -225)
main.BackgroundColor3 = Theme.Bg; main.BackgroundTransparency = Config.Values.UiTransparency or 0.04; main.BorderSizePixel = 0
main.Active = true; main.Draggable = true; main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)
local mainStroke = Instance.new("UIStroke", main); mainStroke.Color = Theme.Gold; mainStroke.Thickness = 1.6

local topBar = Instance.new("Frame", main)
topBar.Size = UDim2.new(1, 0, 0, 46); topBar.BackgroundColor3 = Theme.Top; topBar.BorderSizePixel = 0
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 14)

local logo = Instance.new("ImageLabel", topBar)
logo.Size = UDim2.fromOffset(30, 30); logo.Position = UDim2.fromOffset(10, 8); logo.Image = ICON_ASSET_ID
logo.ScaleType = Enum.ScaleType.Crop; logo.BackgroundColor3 = Theme.Card
Instance.new("UICorner", logo).CornerRadius = UDim.new(1, 0)

local titleLbl = Instance.new("TextLabel", topBar)
titleLbl.Size = UDim2.new(1, -160, 1, 0); titleLbl.Position = UDim2.fromOffset(48, 0); titleLbl.BackgroundTransparency = 1
titleLbl.Text = "HOTEL HUB v3.1 • DOORS  |  " .. DEVICE .. "  •  made by giselecorreglian"
titleLbl.TextColor3 = Theme.Text; titleLbl.Font = Enum.Font.GothamBold; titleLbl.TextSize = 13; titleLbl.TextXAlignment = Enum.TextXAlignment.Left

local minBtn = Instance.new("TextButton", topBar)
minBtn.Size = UDim2.fromOffset(30, 30); minBtn.Position = UDim2.new(1, -72, 0.5, -15); minBtn.BackgroundColor3 = Theme.Purple
minBtn.Text = "-"; minBtn.TextColor3 = Color3.new(1, 1, 1); minBtn.Font = Enum.Font.GothamBold; minBtn.TextSize = 16
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 8)

local closeBtn = Instance.new("TextButton", topBar)
closeBtn.Size = UDim2.fromOffset(30, 30); closeBtn.Position = UDim2.new(1, -38, 0.5, -15); closeBtn.BackgroundColor3 = Theme.Danger
closeBtn.Text = "X"; closeBtn.TextColor3 = Color3.new(1, 1, 1); closeBtn.Font = Enum.Font.GothamBold; closeBtn.TextSize = 13
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)

local miniBtn = Instance.new("ImageButton", gui)
miniBtn.Name = MINI_NAME; miniBtn.Size = UDim2.fromOffset(56, 56); miniBtn.Position = UDim2.new(0, 16, 1, -74)
miniBtn.Image = ICON_ASSET_ID; miniBtn.ScaleType = Enum.ScaleType.Crop; miniBtn.BackgroundColor3 = Theme.Top; miniBtn.Active = true; miniBtn.Draggable = true; miniBtn.Visible = false
Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(1, 0)
local miniStroke = Instance.new("UIStroke", miniBtn); miniStroke.Color = Theme.Gold; miniStroke.Thickness = 2

local statusBar = Instance.new("Frame", main)
statusBar.Size = UDim2.new(1, -20, 0, 28); statusBar.Position = UDim2.new(0, 10, 1, -34); statusBar.BackgroundColor3 = Theme.Side; statusBar.BorderSizePixel = 0
Instance.new("UICorner", statusBar).CornerRadius = UDim.new(0, 7)
local statusText = Instance.new("TextLabel", statusBar)
statusText.Size = UDim2.new(1, -16, 1, 0); statusText.Position = UDim2.fromOffset(8, 0); statusText.BackgroundTransparency = 1
statusText.Text = "Piso: Hotel | Sala: 0 | Armario: -- | Porta: -- | Entidades: Nenhuma"
statusText.TextColor3 = Theme.Gold; statusText.Font = Enum.Font.GothamSemibold; statusText.TextSize = 10; statusText.TextXAlignment = Enum.TextXAlignment.Left

local sideBar = Instance.new("ScrollingFrame", main)
sideBar.Size = UDim2.fromOffset(176, 354); sideBar.Position = UDim2.fromOffset(10, 56); sideBar.BackgroundColor3 = Theme.Side; sideBar.BorderSizePixel = 0
sideBar.ScrollBarThickness = 2; sideBar.AutomaticCanvasSize = Enum.AutomaticSize.Y; sideBar.CanvasSize = UDim2.new(0, 0, 0, 0)
Instance.new("UICorner", sideBar).CornerRadius = UDim.new(0, 10)
local sideList = Instance.new("UIListLayout", sideBar); sideList.Padding = UDim.new(0, 5)
local sidePad = Instance.new("UIPadding", sideBar); sidePad.PaddingTop = UDim.new(0, 8); sidePad.PaddingLeft = UDim.new(0, 8); sidePad.PaddingRight = UDim.new(0, 8); sidePad.PaddingBottom = UDim.new(0, 8)

local contentArea = Instance.new("Frame", main)
contentArea.Size = UDim2.new(1, -204, 0, 354); contentArea.Position = UDim2.fromOffset(194, 56); contentArea.BackgroundColor3 = Theme.Side; contentArea.BorderSizePixel = 0
Instance.new("UICorner", contentArea).CornerRadius = UDim.new(0, 10)

local pages, tabBtns = {}, {}
local function selectTab(name)
	for k, p in pairs(pages) do p.Visible = (k == name) end
	for k, b in pairs(tabBtns) do
		local active = (k == name)
		b.BackgroundColor3 = active and Theme.Purple or Theme.Card
		b.TextColor3 = active and Color3.new(1, 1, 1) or Theme.SubText
	end
end

local function createTab(name)
	local btn = Instance.new("TextButton", sideBar)
	btn.Size = UDim2.new(1, 0, 0, 31); btn.BackgroundColor3 = Theme.Card; btn.Text = name; btn.TextColor3 = Theme.SubText
	btn.Font = Enum.Font.GothamBold; btn.TextSize = 11; btn.BorderSizePixel = 0
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
	tabBtns[name] = btn

	local page = Instance.new("ScrollingFrame", contentArea)
	page.Name = name; page.Size = UDim2.new(1, -14, 1, -14); page.Position = UDim2.fromOffset(7, 7); page.BackgroundTransparency = 1
	page.ScrollBarThickness = 4; page.AutomaticCanvasSize = Enum.AutomaticSize.Y; page.CanvasSize = UDim2.new(0, 0, 0, 0); page.Visible = false
	local layout = Instance.new("UIListLayout", page); layout.Padding = UDim.new(0, 6)
	pages[name] = page
	btn.MouseButton1Click:Connect(function() selectTab(name) end)
	return page
end

local function addHeader(page, text)
	local lbl = Instance.new("TextLabel", page)
	lbl.Size = UDim2.new(1, -6, 0, 22); lbl.BackgroundTransparency = 1; lbl.Text = "  " .. string.upper(text)
	lbl.TextColor3 = Theme.Gold; lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 11; lbl.TextXAlignment = Enum.TextXAlignment.Left
end

local function addToggle(page, labelText, key, onChanged)
	local row = Instance.new("Frame", page); row.Size = UDim2.new(1, -6, 0, 36); row.BackgroundColor3 = Theme.Card; row.BorderSizePixel = 0
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
	local lbl = Instance.new("TextLabel", row); lbl.Size = UDim2.new(1, -96, 1, 0); lbl.Position = UDim2.fromOffset(12, 0); lbl.BackgroundTransparency = 1
	lbl.Text = labelText; lbl.TextColor3 = Theme.Text; lbl.Font = Enum.Font.GothamSemibold; lbl.TextSize = 11; lbl.TextXAlignment = Enum.TextXAlignment.Left
	local btn = Instance.new("TextButton", row); btn.Size = UDim2.fromOffset(66, 25); btn.Position = UDim2.new(1, -76, 0.5, -12.5); btn.Font = Enum.Font.GothamBold; btn.TextSize = 11
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
	local function paint()
		local on = Config.Values[key] == true
		btn.Text = on and "ON" or "OFF"; btn.BackgroundColor3 = on and Theme.Purple or Color3.fromRGB(58, 52, 74); btn.TextColor3 = Color3.new(1, 1, 1)
	end
	paint()
	btn.MouseButton1Click:Connect(function()
		Config.Values[key] = not (Config.Values[key] == true); paint(); Config.Save()
		if onChanged then pcall(onChanged, Config.Values[key]) end
	end)
end

local function addButton(page, labelText, btnText, cb)
	local row = Instance.new("Frame", page); row.Size = UDim2.new(1, -6, 0, 36); row.BackgroundColor3 = Theme.Card; row.BorderSizePixel = 0
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
	local lbl = Instance.new("TextLabel", row); lbl.Size = UDim2.new(1, -124, 1, 0); lbl.Position = UDim2.fromOffset(12, 0); lbl.BackgroundTransparency = 1
	lbl.Text = labelText; lbl.TextColor3 = Theme.Text; lbl.Font = Enum.Font.GothamSemibold; lbl.TextSize = 11; lbl.TextXAlignment = Enum.TextXAlignment.Left
	local btn = Instance.new("TextButton", row); btn.Size = UDim2.fromOffset(104, 25); btn.Position = UDim2.new(1, -114, 0.5, -12.5)
	btn.BackgroundColor3 = Theme.Gold; btn.Text = btnText; btn.TextColor3 = Color3.fromRGB(16, 14, 22); btn.Font = Enum.Font.GothamBold; btn.TextSize = 11
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
	btn.MouseButton1Click:Connect(function() pcall(cb, btn) end)
end

local function addNumber(page, labelText, key, minV, maxV, step, onChanged)
	local row = Instance.new("Frame", page); row.Size = UDim2.new(1, -6, 0, 36); row.BackgroundColor3 = Theme.Card; row.BorderSizePixel = 0
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
	local lbl = Instance.new("TextLabel", row); lbl.Size = UDim2.new(1, -168, 1, 0); lbl.Position = UDim2.fromOffset(12, 0); lbl.BackgroundTransparency = 1
	lbl.Text = labelText; lbl.TextColor3 = Theme.Text; lbl.Font = Enum.Font.GothamSemibold; lbl.TextSize = 11; lbl.TextXAlignment = Enum.TextXAlignment.Left
	local m = Instance.new("TextButton", row); m.Size = UDim2.fromOffset(32, 25); m.Position = UDim2.new(1, -152, 0.5, -12.5); m.BackgroundColor3 = Color3.fromRGB(58, 52, 74); m.Text = "-"; m.TextColor3 = Color3.new(1, 1, 1); m.Font = Enum.Font.GothamBold
	Instance.new("UICorner", m).CornerRadius = UDim.new(0, 6)
	local vLbl = Instance.new("TextLabel", row); vLbl.Size = UDim2.fromOffset(66, 25); vLbl.Position = UDim2.new(1, -114, 0.5, -12.5); vLbl.BackgroundColor3 = Theme.Bg; vLbl.Text = tostring(Config.Values[key]); vLbl.TextColor3 = Theme.Gold; vLbl.Font = Enum.Font.GothamBold; vLbl.TextSize = 11
	Instance.new("UICorner", vLbl).CornerRadius = UDim.new(0, 6)
	local p = Instance.new("TextButton", row); p.Size = UDim2.fromOffset(32, 25); p.Position = UDim2.new(1, -42, 0.5, -12.5); p.BackgroundColor3 = Theme.Purple; p.Text = "+"; p.TextColor3 = Color3.new(1, 1, 1); p.Font = Enum.Font.GothamBold
	Instance.new("UICorner", p).CornerRadius = UDim.new(0, 6)
	local function apply(d)
		local nv = math.clamp(math.floor(((tonumber(Config.Values[key]) or minV) + d) * 100 + 0.5) / 100, minV, maxV)
		Config.Values[key] = nv; vLbl.Text = tostring(nv); Config.Save()
		if onChanged then pcall(onChanged, nv) end
	end
	m.MouseButton1Click:Connect(function() apply(-step) end)
	p.MouseButton1Click:Connect(function() apply(step) end)
end

-- =========================================================
-- MODULO 7: ABAS COMPLETAS
-- =========================================================
local pHotel      = createTab("The Hotel")
local pHotelMinus = createTab("Hotel -")
local pMines      = createTab("The Mines")
local pOutdoors   = createTab("The Outdoors")
local pRooms      = createTab("The Rooms")
local pBackdoor   = createTab("The Backdoor")
local pArchives   = createTab("The Archives")
local pStair      = createTab("The Stairwell")
local pSHM        = createTab("Super Hard Mode")
local pRetro      = createTab("Retro Mode")
local pRush       = createTab("Rush Mode")
local pEvents     = createTab("Eventos")
local pVault      = createTab("Cofre de Doces")
local pMove       = createTab("Movement & Visual")
local pSettings   = createTab("Settings")

addHeader(pHotel, "The Hotel (Portas 0-100)")
addToggle(pHotel, "ESP Portas", "HotelDoorESP"); addToggle(pHotel, "ESP Chaves", "HotelKeyESP")
addToggle(pHotel, "ESP Alavancas", "HotelLeverESP"); addToggle(pHotel, "ESP Livros Biblioteca", "HotelBookESP", function(v) if not v then ESP.ClearByCategory("book") end end)
addToggle(pHotel, "ESP Fusiveis (100)", "HotelBreakerESP"); addToggle(pHotel, "ESP Baus", "HotelChestESP")
addToggle(pHotel, "ESP Itens", "HotelItemESP"); addToggle(pHotel, "ESP Armarios", "HotelWardrobeESP")
addToggle(pHotel, "ESP Entidades", "HotelEntityESP", function(v) if not v then ESP.ClearByCategory("entity") end end)
addToggle(pHotel, "Alertas Entidades", "HotelEntityAlerts")
addToggle(pHotel, "Silenciar Spam Lookman/Dread", "HotelSilenceLookmanDread")
addToggle(pHotel, "Auto Pegar Chaves", "HotelAutoKey"); addToggle(pHotel, "Auto Puxar Alavancas", "HotelAutoLever")
addToggle(pHotel, "Auto Loot", "HotelAutoLoot"); addToggle(pHotel, "Auto Abrir Porta", "HotelAutoDoor")

addHeader(pHotelMinus, "Hotel - (Versao Invertida)")
addToggle(pHotelMinus, "ESP Salas / Alvos", "HotelMinusESP")
addToggle(pHotelMinus, "ESP Livros Biblioteca", "HotelMinusBookESP", function(v) if not v then ESP.ClearByCategory("book") end end)
addToggle(pHotelMinus, "ESP Entidades", "HotelMinusEntityESP", function(v) if not v then ESP.ClearByCategory("minus_entity") end end)
addToggle(pHotelMinus, "Alertas Hotel -", "HotelMinusAlerts")
addToggle(pHotelMinus, "Silenciar Spam Lookman/Dread", "HotelMinusSilenceLookmanDread")

addHeader(pMines, "The Mines (Portas 100-200)")
addToggle(pMines, "Alerta Grumble / Queen", "MinesGrumbleAlert"); addToggle(pMines, "Alerta Giggle", "MinesGiggleAlert")
addToggle(pMines, "Alerta Halt", "MinesHaltAlert"); addToggle(pMines, "Alerta Dread", "MinesDreadAlert")
addToggle(pMines, "Aviso Gloombats (Luz)", "MinesGloombatWarn"); addToggle(pMines, "ESP Baterias", "MinesBatteryESP")
addToggle(pMines, "ESP Geradores", "MinesGeneratorESP"); addToggle(pMines, "ESP Saidas", "MinesExitESP")
addToggle(pMines, "Auto Prompt Proximo", "MinesAutoPrompt")

addHeader(pOutdoors, "The Outdoors (Jardim / Metros)")
addToggle(pOutdoors, "ESP Entidades Outdoors", "OutdoorsEntityESP", function(v) if not v then ESP.ClearByCategory("outdoors_entity") end end)
addToggle(pOutdoors, "Alerta Groundskeeper (Grama)", "OutdoorsGroundskeeperAlert"); addToggle(pOutdoors, "Alerta Monument (Olhar)", "OutdoorsMonumentAlert")
addToggle(pOutdoors, "Alerta Mandrake", "OutdoorsMandrakeAlert"); addToggle(pOutdoors, "Alerta Surge (Abrigo)", "OutdoorsSurgeAlert")
addToggle(pOutdoors, "Alerta Eyestalk", "OutdoorsEyestalkAlert"); addToggle(pOutdoors, "Alerta Bramble (Luz)", "OutdoorsBrambleAlert")
addToggle(pOutdoors, "ESP Shears / Iron Keys", "OutdoorsShearsESP"); addToggle(pOutdoors, "ESP Lotus Petals", "OutdoorsPetalESP")
addToggle(pOutdoors, "ESP Cabanas / Crypts", "OutdoorsShelterESP"); addToggle(pOutdoors, "Auto Coletar Shears", "OutdoorsAutoShears")

addHeader(pRooms, "The Rooms (A-000)")
addToggle(pRooms, "Alerta A-60", "RoomsA60Alert"); addToggle(pRooms, "Alerta A-90", "RoomsA90Alert")
addToggle(pRooms, "Banner A-90 (PARE!)", "RoomsA90Banner"); addToggle(pRooms, "Alerta A-120", "RoomsA120Alert")
addToggle(pRooms, "ESP Lockers", "RoomsLockerESP"); addToggle(pRooms, "Marcar Locker Proximo", "RoomsAutoLockerMark")
addToggle(pRooms, "Fullbright The Rooms", "RoomsFullbright", function() Visual.ApplyLighting() end)

addHeader(pBackdoor, "The Backdoor (-51 a -01)")
addToggle(pBackdoor, "Alerta Haste", "BackdoorHasteAlert"); addToggle(pBackdoor, "Alerta Blitz", "BackdoorBlitzAlert")
addToggle(pBackdoor, "Alerta Lookman", "BackdoorLookmanAlert"); addToggle(pBackdoor, "ESP The Vacuum", "BackdoorVacuumESP")
addToggle(pBackdoor, "ESP Timer Levers", "BackdoorTimerLeverESP"); addToggle(pBackdoor, "Auto Timer Levers", "BackdoorAutoTimerLever")
addToggle(pBackdoor, "ESP Chaves", "BackdoorKeyESP"); addToggle(pBackdoor, "Auto Pegar Chaves", "BackdoorAutoKey")
addToggle(pBackdoor, "ESP Saida 0000", "BackdoorExitESP"); addToggle(pBackdoor, "HUD Timer", "BackdoorTimerHUD")

addHeader(pArchives, "The Archives (A-000 a Z)")
addToggle(pArchives, "Alerta Honcho", "ArchivesHonchoAlert"); addToggle(pArchives, "Alerta Drones", "ArchivesDronesAlert")
addToggle(pArchives, "Alerta Alma", "ArchivesAlmaAlert"); addToggle(pArchives, "ESP Portrait", "ArchivesPortraitESP", function(v) if not v then ESP.ClearByCategory("portrait") end end)
addToggle(pArchives, "ESP Caixas", "ArchivesBoxESP", function(v) if not v then ESP.ClearByCategory("box") end end)
addToggle(pArchives, "ESP Esteiras/Depots", "ArchivesDepotESP", function(v) if not v then ESP.ClearByCategory("depot") end end)
addToggle(pArchives, "Auto Caixas", "ArchivesAutoBoxPrompt"); addToggle(pArchives, "ESP Terminais", "ArchivesTerminalESP", function(v) if not v then ESP.ClearByCategory("terminal") end end)
addToggle(pArchives, "ESP Saidas", "ArchivesExitESP"); addToggle(pArchives, "HUD Ciclo", "ArchivesCycleHUD")

addHeader(pStair, "The Stairwell (Porta 152)")
addToggle(pStair, "Alerta Creak", "StairwellCreakAlert"); addToggle(pStair, "Alerta Noise", "StairwellNoiseAlert")
addToggle(pStair, "Alerta Hijack", "StairwellHijackAlert"); addToggle(pStair, "Alerta Stem", "StairwellStemAlert")
addToggle(pStair, "ESP Saidas", "StairwellExitESP"); addToggle(pStair, "HUD Ativo", "StairwellAutoHUD")

addHeader(pSHM, "Super Hard Mode")
addToggle(pSHM, "Alerta SHM", "SHMEntityAlert"); addToggle(pSHM, "ESP Minas/Banana", "SHMTrapESP")
addToggle(pSHM, "Highlight Itens", "SHMItemHighlight"); addToggle(pSHM, "Auto Chaves", "SHMKeyAuto")
addToggle(pSHM, "Anti-Blur", "SHMAntiBlur", function() Visual.ApplyLighting() end); addToggle(pSHM, "Anti-Shake", "SHMAntiShake")

addHeader(pRetro, "Retro Mode")
addToggle(pRetro, "ESP Portas", "RetroDoorESP"); addToggle(pRetro, "ESP Chaves", "RetroKeyESP")
addToggle(pRetro, "Luz Classica", "RetroClassicLight", function() Visual.ApplyLighting() end)
addToggle(pRetro, "Alerta Entidades", "RetroEntityAlert"); addToggle(pRetro, "Auto Interagir", "RetroAutoInteract")

addHeader(pRush, "Rush Mode")
addToggle(pRush, "Alerta Rapido", "RushRapidAlert"); addToggle(pRush, "ESP Abrigo Proximo", "RushNearestLockerESP")
addToggle(pRush, "Waypoint Porta", "RushDoorWaypoint"); addToggle(pRush, "Distancia HUD", "RushDistanceHUD")
addToggle(pRush, "Auto Lanterna/Isqueiro", "RushAutoEquipLight")

addHeader(pEvents, "Modos de Evento")
addToggle(pEvents, "Alerta Trick or Treat", "EventTrickAlert"); addToggle(pEvents, "ESP Trick or Treat", "EventTrickESP")
addToggle(pEvents, "Alerta Cringle Workshop", "EventCringleAlert"); addToggle(pEvents, "ESP Cringle Workshop", "EventCringleESP")

addHeader(pVault, "O Cofre de Doces (Candy Vault)")
addToggle(pVault, "ESP Doces / Cofres", "CandyVaultESP", function(v) if not v then ESP.ClearByCategory("vault") end end)
addToggle(pVault, "Alertas Cofre de Doces", "CandyVaultAlert")
addToggle(pVault, "Auto Coletar Doces", "CandyVaultAutoPrompt")

addHeader(pMove, "Movement & Visual")
addToggle(pMove, "WalkSpeed Custom", "WalkSpeedEnabled", function() Visual.ApplyPlayerAndCamera() end)
addNumber(pMove, "WalkSpeed", "WalkSpeed", 12, 32, 1, function() Visual.ApplyPlayerAndCamera() end)
addToggle(pMove, "Noclip", "Noclip")
addToggle(pMove, "FOV Custom", "FOVEnabled", function() Visual.ApplyPlayerAndCamera() end)
addNumber(pMove, "FOV", "FOV", 50, 120, 5, function() Visual.ApplyPlayerAndCamera() end)
addToggle(pMove, "Fullbright", "Fullbright", function() Visual.ApplyLighting() end)
addToggle(pMove, "No Fog", "RemoveFog", function() Visual.ApplyLighting() end)
addToggle(pMove, "No Camera Shake", "NoCameraShake")

addHeader(pSettings, "Sistema")
addToggle(pSettings, "Alertas Sonoros", "SoundAlert")
addNumber(pSettings, "Escala UI", "UiScale", 0.7, 1.15, 0.05, function(v) uiScale.Scale = v end)
addNumber(pSettings, "Distancia Max ESP", "ESPMaxDistance", 80, 500, 20)
addButton(pSettings, "Limpar ESPs", "Limpar", function() ESP.ClearAll(); NotifySystem.Push("ESP", "Removidos.", Theme.Gold) end)
addButton(pSettings, "Salvar JSON", "Salvar", function() Config.Save(); NotifySystem.Push("Config", "Salvo.", Theme.Purple) end)
addButton(pSettings, "Restaurar Padroes", "Reset", function() Config.Reset(); uiScale.Scale = Config.Values.UiScale; Visual.ApplyLighting(); Visual.ApplyPlayerAndCamera() end)
addButton(pSettings, "Reentrar", "Rejoin", function() pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end) end)

-- =========================================================
-- MODULO 8: EVENTOS E LOOP PRINCIPAL
-- =========================================================
minBtn.MouseButton1Click:Connect(function() main.Visible = false; miniBtn.Visible = true end)
miniBtn.MouseButton1Click:Connect(function() main.Visible = true; miniBtn.Visible = false end)
closeBtn.MouseButton1Click:Connect(function()
	State.Destroyed = true; ESP.ClearAll()
	for _, c in ipairs(State.Connections) do pcall(function() c:Disconnect() end) end
	pcall(function() gui:Destroy() end); pcall(function() toastGui:Destroy() end)
end)

track(UserInputService.InputBegan:Connect(function(inp, gp)
	if not gp and inp.KeyCode == Enum.KeyCode.F8 then main.Visible = not main.Visible; miniBtn.Visible = not main.Visible end
end))

track(RunService.Stepped:Connect(function()
	if State.Destroyed or not Config.Values.Noclip then return end
	local char = LocalPlayer.Character
	if char then
		for _, part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") then part.CanCollide = false end
		end
	end
end))

track(RunService.RenderStepped:Connect(function()
	if State.Destroyed then return end
	if Config.Values.WalkSpeedEnabled or Config.Values.FOVEnabled then Visual.ApplyPlayerAndCamera() end
	if Config.Values.RushAutoEquipLight then
		local char = LocalPlayer.Character
		local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
		if char and bp and not char:FindFirstChildOfClass("Tool") then
			for _, t in ipairs(bp:GetChildren()) do
				local n = t.Name:lower()
				if t:IsA("Tool") and (n:find("flashlight", 1, true) or n:find("lighter", 1, true) or n:find("candle", 1, true)) then
					pcall(function() t.Parent = char end); break
				end
			end
		end
	end
end))

task.spawn(function()
	while not State.Destroyed do
		pcall(Scanner.ScanEntities); pcall(Scanner.ScanSubfloorHUD); pcall(Scanner.ScanRooms)
		pcall(ESP.PruneInvalid); pcall(Visual.ApplyLighting)

		local lockerStr = (State.NearestLockerDist >= 0) and (tostring(State.NearestLockerDist) .. "m") or "--"
		local doorStr = (State.NearestDoorDist >= 0) and (tostring(State.NearestDoorDist) .. "m") or "--"
		local entStr = (#State.ActiveEntities > 0) and table.concat(State.ActiveEntities, ", ") or "Nenhuma"
		statusText.Text = string.format(
			"%s | Sala: %s | Armario: %s | Porta: %s | Timer: %s | Ciclo: %s | Entidades: %s",
			State.SubfloorHint, State.CurrentRoomLabel, lockerStr, doorStr, State.BackdoorTimerText, State.ArchivesCycleText, entStr
		)
		task.wait(0.65)
	end
end)

selectTab("The Hotel")
NotifySystem.Push("Hotel Hub v3.1 carregado", "Hotel -, Cofre de Doces, Outdoors ESP e Biblioteca • " .. DEVICE, Theme.Gold)

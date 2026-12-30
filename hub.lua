-- YURI HUB V8 | hub.lua (Rayfield + BR/USA/ES + Emote sem chat + Part 2048 Invisível + Aba Scripts)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = workspace

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then return end

local ICON_ID = 81069588413317
local ICON_ASSET = "rbxassetid://81069588413317"
local AUTHOR = "giselecorreglian"

local Lang = "BR"
local I18N = {
	BR = {
		title = "YURI HUB V8  •  made by " .. AUTHOR,
		tab_lang = "Idioma / Setup",
		tab_games = "200 Jogos",
		tab_ftap = "FTAP+",
		tab_scripts = "Scripts",
		tab_special = "Seus Hubs",
		part_on = "Part 2048: ATIVADA (Invisível)",
		part_off = "Part 2048: DESATIVADA",
		part_toggle = "Ativar / Desativar Part 2048",
		part_vis = "Alternar Visibilidade (Invisível / Ver)",
		emote_btn = "Fazer Emote 👋",
	},
	USA = {
		title = "YURI HUB V8  •  made by " .. AUTHOR,
		tab_lang = "Language / Setup",
		tab_games = "200 Games",
		tab_ftap = "FTAP+",
		tab_scripts = "Scripts",
		tab_special = "Your Hubs",
		part_on = "Part 2048: ON (Invisible)",
		part_off = "Part 2048: OFF",
		part_toggle = "Toggle Part 2048",
		part_vis = "Toggle Visibility (Invisible / Show)",
		emote_btn = "Play Emote 👋",
	},
	ES = {
		title = "YURI HUB V8  •  made by " .. AUTHOR,
		tab_lang = "Idioma / Config",
		tab_games = "200 Juegos",
		tab_ftap = "FTAP+",
		tab_scripts = "Scripts",
		tab_special = "Tus Hubs",
		part_on = "Part 2048: ON (Invisible)",
		part_off = "Part 2048: OFF",
		part_toggle = "Activar / Desactivar Part 2048",
		part_vis = "Alternar Visibilidad (Invisible / Ver)",
		emote_btn = "Hacer Emote 👋",
	},
}
local function T(k) return (I18N[Lang] and I18N[Lang][k]) or I18N.BR[k] end

local okRay, Rayfield = pcall(function()
	return loadstring(game:HttpGet("https://sirius.menu/rayfield"))()
end)
if not okRay or not Rayfield then
	warn("[Yuri Hub V8] Falha ao carregar Rayfield.")
	return
end

local Config = {
	WalkSpeed = 16, WalkSpeedEnabled = false,
	JumpPower = 50, JumpPowerEnabled = false,
	FOV = 70, FOVEnabled = false,
	SpinSpeed = 0, SpinEnabled = false,
	ESP = false, ESPTeam = true, ESPTracers = false,
	Part2048Enabled = false,
	Part2048Invisible = true,
	Part2048Mode = "floor",
}

local State = {
	Part2048 = nil,
	ESP = {},
	Tracers = {},
	CartoonWindowGui = nil,
	Destroyed = false,
}

local function getChar() return LocalPlayer.Character end
local function getHum() local c = getChar(); return c and c:FindFirstChildOfClass("Humanoid") end
local function getRoot() local c = getChar(); return c and c:FindFirstChild("HumanoidRootPart") end

local function destroyPart2048()
	if State.Part2048 and State.Part2048.Parent then
		pcall(function() State.Part2048:Destroy() end)
	end
	State.Part2048 = nil
end

local function syncPart2048()
	if not Config.Part2048Enabled then
		destroyPart2048()
		return
	end
	local root = getRoot()
	local basePos = root and (root.Position - Vector3.new(0, 16, 0)) or Vector3.new(0, -16, 0)
	local p = State.Part2048
	if not p or not p.Parent then
		p = Instance.new("Part")
		p.Name = "YuriHub_CartoonFall_2048"
		p.Anchored = true
		p.CanCollide = true
		p.Material = Enum.Material.SmoothPlastic
		p.Color = Color3.fromRGB(168, 85, 247)
		p.Parent = Workspace
		State.Part2048 = p
	end
	if Config.Part2048Mode == "cube" then
		p.Size = Vector3.new(2048, 2048, 2048)
		p.Position = basePos - Vector3.new(0, 1024, 0)
	else
		p.Size = Vector3.new(2048, 24, 2048)
		p.Position = basePos
	end
	p.Transparency = Config.Part2048Invisible and 1 or 0.35
end

-- Emote real (sem enviar nada no chat)
local function playWaveEmote()
	local hum = getHum()
	if not hum then return end

	local playedNative = false
	pcall(function()
		if hum.PlayEmote then
			playedNative = hum:PlayEmote("wave") == true
		end
	end)
	if playedNative then return end

	local animator = hum:FindFirstChildOfClass("Animator")
	if not animator then
		animator = Instance.new("Animator")
		animator.Parent = hum
	end

	local anim = Instance.new("Animation")
	anim.AnimationId = "rbxassetid://507770239" -- Wave padrão R15
	local okTrack, track = pcall(function() return animator:LoadAnimation(anim) end)
	if okTrack and track then
		track.Priority = Enum.AnimationPriority.Action
		pcall(function() track:Play() end)
	end
end

local function loadRemoteScript(label, url)
	local ok, src = pcall(function() return game:HttpGet(url) end)
	if not ok or type(src) ~= "string" or #src < 10 then
		Rayfield:Notify({ Title = "Yuri Hub V8", Content = "Falha ao baixar: " .. label, Duration = 3 })
		return
	end
	local fn, err = loadstring(src)
	if type(fn) ~= "function" then
		Rayfield:Notify({ Title = "Yuri Hub V8", Content = "Erro em " .. label .. ": " .. tostring(err), Duration = 3.5 })
		return
	end
	local runOk, runErr = pcall(fn)
	if not runOk then
		Rayfield:Notify({ Title = "Yuri Hub V8", Content = "Falha ao rodar " .. label .. ": " .. tostring(runErr), Duration = 3.5 })
	else
		Rayfield:Notify({ Title = "Yuri Hub V8", Content = label .. " carregado!", Duration = 2.5 })
	end
end

local function clearESP()
	for _, e in pairs(State.ESP) do
		if e.hl then pcall(function() e.hl:Destroy() end) end
		if e.bb then pcall(function() e.bb:Destroy() end) end
	end
	table.clear(State.ESP)
	for _, tr in pairs(State.Tracers) do pcall(function() tr:Remove() end) end
	table.clear(State.Tracers)
end

local function updateESP()
	if not Config.ESP and not Config.ESPTracers then clearESP(); return end
	local myR = getRoot()
	local cam = Workspace.CurrentCamera
	local canDraw = (type(Drawing) == "table" and type(Drawing.new) == "function")
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			local r = plr.Character:FindFirstChild("HumanoidRootPart")
			if r then
				local col = (Config.ESPTeam and plr.TeamColor and plr.TeamColor.Color) or Color3.fromRGB(168, 85, 247)
				local e = State.ESP[plr] or {}; State.ESP[plr] = e
				if Config.ESP then
					if not e.hl then
						local hl = Instance.new("Highlight")
						hl.Adornee = plr.Character
						hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
						hl.FillTransparency = 0.65
						hl.Parent = plr.Character
						e.hl = hl
					end
					e.hl.FillColor = col; e.hl.OutlineColor = col
					if not e.bb then
						local bb = Instance.new("BillboardGui")
						bb.Adornee = r; bb.Size = UDim2.fromOffset(170, 20); bb.StudsOffset = Vector3.new(0, 3, 0); bb.AlwaysOnTop = true; bb.Parent = r
						local lbl = Instance.new("TextLabel", bb)
						lbl.Size = UDim2.fromScale(1, 1); lbl.BackgroundTransparency = 1; lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 11
						e.bb = bb; e.lbl = lbl
					end
					local dist = myR and math.floor((r.Position - myR.Position).Magnitude) or 0
					e.lbl.TextColor3 = col
					e.lbl.Text = plr.DisplayName .. " [" .. dist .. "m]"
				end
				if canDraw and Config.ESPTracers and cam then
					local pos, onScreen = cam:WorldToViewportPoint(r.Position)
					local tr = State.Tracers[plr]
					if not tr then tr = Drawing.new("Line"); tr.Thickness = 1.5; tr.Transparency = 0.9; State.Tracers[plr] = tr end
					tr.Color = col
					if onScreen then
						tr.From = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y)
						tr.To = Vector2.new(pos.X, pos.Y)
						tr.Visible = true
					else
						tr.Visible = false
					end
				end
			end
		end
	end
end

-- Janela dedicada do Cartoon Fall (sem chat, só emote + Part 2048 invisível)
local function openCartoonFallWindow()
	local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	if not playerGui then return end
	if State.CartoonWindowGui and State.CartoonWindowGui.Parent then
		State.CartoonWindowGui.Enabled = true
		return
	end

	local gui = Instance.new("ScreenGui")
	gui.Name = "YuriHubV8_CartoonFall_Window"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 250
	gui.Parent = playerGui
	State.CartoonWindowGui = gui

	local win = Instance.new("Frame", gui)
	win.Size = UDim2.fromOffset(320, 235)
	win.Position = UDim2.new(0.5, -160, 0.5, -118)
	win.BackgroundColor3 = Color3.fromRGB(16, 13, 27)
	win.Active = true; win.Draggable = true
	Instance.new("UICorner", win).CornerRadius = UDim.new(0, 12)
	local st = Instance.new("UIStroke", win); st.Color = Color3.fromRGB(168, 85, 247); st.Thickness = 1.6

	local hdr = Instance.new("Frame", win)
	hdr.Size = UDim2.new(1, 0, 0, 38)
	hdr.BackgroundColor3 = Color3.fromRGB(26, 21, 42)
	Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 12)

	local icon = Instance.new("ImageLabel", hdr)
	icon.Size = UDim2.fromOffset(24, 24); icon.Position = UDim2.fromOffset(8, 7)
	icon.Image = ICON_ASSET; icon.ScaleType = Enum.ScaleType.Crop
	Instance.new("UICorner", icon).CornerRadius = UDim.new(1, 0)

	local lblTitle = Instance.new("TextLabel", hdr)
	lblTitle.Size = UDim2.new(1, -74, 1, 0); lblTitle.Position = UDim2.fromOffset(38, 0)
	lblTitle.BackgroundTransparency = 1; lblTitle.Text = "Cartoon Fall • 2048"
	lblTitle.TextColor3 = Color3.new(1, 1, 1); lblTitle.Font = Enum.Font.GothamBold; lblTitle.TextSize = 12
	lblTitle.TextXAlignment = Enum.TextXAlignment.Left

	local closeX = Instance.new("TextButton", hdr)
	closeX.Size = UDim2.fromOffset(26, 26); closeX.Position = UDim2.new(1, -32, 0.5, -13)
	closeX.BackgroundColor3 = Color3.fromRGB(220, 38, 38); closeX.Text = "X"; closeX.TextColor3 = Color3.new(1, 1, 1); closeX.Font = Enum.Font.GothamBold
	Instance.new("UICorner", closeX).CornerRadius = UDim.new(0, 6)
	closeX.MouseButton1Click:Connect(function() gui.Enabled = false end)

	local statusLbl = Instance.new("TextLabel", win)
	statusLbl.Size = UDim2.new(1, -20, 0, 24); statusLbl.Position = UDim2.fromOffset(10, 46)
	statusLbl.BackgroundTransparency = 1; statusLbl.Font = Enum.Font.GothamBold; statusLbl.TextSize = 11
	statusLbl.TextColor3 = Color3.fromRGB(45, 212, 191)

	local function refreshStatus()
		statusLbl.Text = Config.Part2048Enabled and T("part_on") or T("part_off")
	end
	refreshStatus()

	local function makeBtn(y, label, col, fn)
		local b = Instance.new("TextButton", win)
		b.Size = UDim2.new(1, -20, 0, 34); b.Position = UDim2.fromOffset(10, y)
		b.BackgroundColor3 = col; b.Text = label; b.TextColor3 = Color3.new(1, 1, 1); b.Font = Enum.Font.GothamBold; b.TextSize = 11
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
		b.MouseButton1Click:Connect(function() pcall(fn, b) end)
		return b
	end

	local togglePartBtn
	togglePartBtn = makeBtn(76, T("part_toggle"), Color3.fromRGB(168, 85, 247), function()
		Config.Part2048Enabled = not Config.Part2048Enabled
		syncPart2048()
		refreshStatus()
		togglePartBtn.BackgroundColor3 = Config.Part2048Enabled and Color3.fromRGB(45, 212, 191) or Color3.fromRGB(168, 85, 247)
	end)

	makeBtn(118, T("part_vis"), Color3.fromRGB(59, 130, 246), function(b)
		Config.Part2048Invisible = not Config.Part2048Invisible
		syncPart2048()
		b.Text = Config.Part2048Invisible and "Invisível: ON" or "Invisível: OFF"
	end)

	makeBtn(160, T("emote_btn"), Color3.fromRGB(239, 68, 68), function()
		playWaveEmote()
		Rayfield:Notify({ Title = "Cartoon Fall", Content = T("emote_btn"), Duration = 2 })
	end)
end

-- Rayfield Window
local Window = Rayfield:CreateWindow({
	Name = T("title"),
	Icon = ICON_ID,
	LoadingTitle = "YURI HUB V8",
	LoadingSubtitle = "made by " .. AUTHOR,
	Theme = "Default",
	ConfigurationSaving = { Enabled = true, FolderName = "YuriHubV8", FileName = "rayfield_v8" },
	KeySystem = false,
})

local TabSetup = Window:CreateTab(T("tab_lang"), 4483362458)
TabSetup:CreateDropdown({
	Name = "Language / Idioma (BR / USA / ES)",
	Options = { "BR", "USA", "ES" },
	CurrentOption = { Lang },
	Callback = function(opt) Lang = opt[1] or "BR" end,
})
TabSetup:CreateToggle({ Name = "WalkSpeed Toggle", CurrentValue = false, Callback = function(v) Config.WalkSpeedEnabled = v end })
TabSetup:CreateSlider({ Name = "WalkSpeed", Range = {16, 150}, Increment = 1, CurrentValue = 16, Callback = function(v) Config.WalkSpeed = v; Config.WalkSpeedEnabled = true end })
TabSetup:CreateToggle({ Name = "JumpPower Toggle", CurrentValue = false, Callback = function(v) Config.JumpPowerEnabled = v end })
TabSetup:CreateSlider({ Name = "JumpPower", Range = {50, 250}, Increment = 1, CurrentValue = 50, Callback = function(v) Config.JumpPower = v; Config.JumpPowerEnabled = true end })
TabSetup:CreateToggle({ Name = "SpinSpeed Toggle", CurrentValue = false, Callback = function(v) Config.SpinEnabled = v end })
TabSetup:CreateSlider({ Name = "SpinSpeed", Range = {0, 90}, Increment = 1, CurrentValue = 0, Callback = function(v) Config.SpinSpeed = v; Config.SpinEnabled = v > 0 end })
TabSetup:CreateToggle({ Name = "Custom FOV Toggle", CurrentValue = false, Callback = function(v) Config.FOVEnabled = v end })
TabSetup:CreateSlider({ Name = "FOV", Range = {50, 120}, Increment = 1, CurrentValue = 70, Callback = function(v) Config.FOV = v; Config.FOVEnabled = true end })
TabSetup:CreateToggle({ Name = "ESP + Team Color", CurrentValue = false, Callback = function(v) Config.ESP = v; updateESP() end })
TabSetup:CreateToggle({ Name = "ESP Tracers", CurrentValue = false, Callback = function(v) Config.ESPTracers = v; updateESP() end })

local TabFTAP = Window:CreateTab(T("tab_ftap"), 4483362458)
TabFTAP:CreateButton({ Name = "Abrir Janela Cartoon Fall (Part 2048 Invisível + Emote)", Callback = openCartoonFallWindow })
TabFTAP:CreateButton({
	Name = "Ativar / Desativar Part 2048 (Invisível)",
	Callback = function()
		Config.Part2048Enabled = not Config.Part2048Enabled
		syncPart2048()
	end,
})
TabFTAP:CreateButton({ Name = T("emote_btn"), Callback = playWaveEmote })

local TabScripts = Window:CreateTab(T("tab_scripts"), 4483362458)
TabScripts:CreateButton({
	Name = "DOORS — Hotel Hub",
	Callback = function()
		loadRemoteScript("DOORS (Hotel Hub)", "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-Hub-V8/main/modules/hotel_hub.lua")
	end,
})
TabScripts:CreateButton({
	Name = "Infinite Yield (ScriptBlox)",
	Callback = function()
		loadRemoteScript("Infinite Yield", "https://scriptblox.com/raw/Universal-Script-Infinite-Yield-238263")
	end,
})

local TabSpecial = Window:CreateTab(T("tab_special"), 4483362458)
local SpecialModules = {
	{ name = "DOORS — Hotel Hub", url = "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-Hub-V8/main/modules/hotel_hub.lua" },
	{ name = "Animal Hospital Hub", url = "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-Hub-V8/main/modules/animal_hospital.lua" },
	{ name = "Weird Strict Dad Hub", url = "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-Hub-V8/main/modules/weird_strict_dad.lua" },
	{ name = "Cartoon Fall (Janela)", localWin = true },
}
for _, mod in ipairs(SpecialModules) do
	TabSpecial:CreateButton({
		Name = "Load: " .. mod.name,
		Callback = function()
			if mod.localWin then openCartoonFallWindow(); return end
			loadRemoteScript(mod.name, mod.url)
		end,
	})
end

local TabGames = Window:CreateTab(T("tab_games"), 4483362458)
local Featured = {
	"Cartoon Fall", "Fling Things and People", "Murder Mystery 2", "Piggy", "DOORS",
	"Natural Disaster Survival", "Tower of Hell", "Brookhaven RP", "Arsenal", "BedWars",
	"Blox Fruits", "Evade", "3008", "Blade Ball", "Rivals", "Animal Hospital", "Weird Strict Dad",
}
local Catalog200 = {}
for i = 1, 200 do Catalog200[i] = Featured[i] or string.format("Game #%03d", i) end
local SelectedGame = Catalog200[1]
TabGames:CreateDropdown({
	Name = "Selecionar Jogo (200)",
	Options = Catalog200,
	CurrentOption = { SelectedGame },
	Callback = function(opt) SelectedGame = opt[1] or SelectedGame end,
})
TabGames:CreateButton({
	Name = "Abrir Perfil / Janela",
	Callback = function()
		if SelectedGame == "Cartoon Fall" then
			openCartoonFallWindow()
		elseif SelectedGame == "DOORS" then
			loadRemoteScript("DOORS (Hotel Hub)", "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-Hub-V8/main/modules/hotel_hub.lua")
		else
			Rayfield:Notify({ Title = SelectedGame, Content = "Perfil ativo (" .. Lang .. ")", Duration = 2.5 })
		end
	end,
})

RunService.Stepped:Connect(function()
	if State.Destroyed then return end
	local h = getHum()
	local r = getRoot()
	if h then
		if Config.WalkSpeedEnabled then pcall(function() h.WalkSpeed = Config.WalkSpeed end) end
		if Config.JumpPowerEnabled then pcall(function() h.UseJumpPower = true; h.JumpPower = Config.JumpPower end) end
	end
	if Config.SpinEnabled and r and Config.SpinSpeed > 0 then
		pcall(function() r.CFrame = r.CFrame * CFrame.Angles(0, math.rad(Config.SpinSpeed), 0) end)
	end
	local cam = Workspace.CurrentCamera
	if cam and Config.FOVEnabled then pcall(function() cam.FieldOfView = Config.FOV end) end
end)

task.spawn(function()
	while not State.Destroyed do
		pcall(updateESP)
		task.wait(0.8)
	end
end)

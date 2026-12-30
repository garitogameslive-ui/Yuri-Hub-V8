-- YURI HUB V8 | hub.lua (Rayfield + BR/USA/ES em tudo + R6/R15 Emote + Part 2048 Invisível + Aba Scripts)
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
		title = "YURI HUB V8  •  feito por " .. AUTHOR,
		loading_sub = "feito por " .. AUTHOR,
		tab_lang = "Idioma / Setup",
		tab_games = "200 Jogos",
		tab_ftap = "FTAP+",
		tab_scripts = "Scripts",
		tab_special = "Seus Hubs",
		lang_dd = "Idioma (BR / USA / ES)",
		ws_toggle = "Ativar WalkSpeed",
		ws_slider = "WalkSpeed",
		jp_toggle = "Ativar JumpPower",
		jp_slider = "JumpPower (Força do Pulo)",
		spin_toggle = "Ativar SpinSpeed",
		spin_slider = "SpinSpeed",
		fov_toggle = "Ativar FOV Personalizado",
		fov_slider = "FOV",
		esp_toggle = "ESP + Cor do Time",
		tracers_toggle = "ESP Tracers",
		open_cf_win = "Abrir Janela Cartoon Fall (2048 Invisível + Emote)",
		toggle_2048 = "Ativar / Desativar Part 2048 (Invisível)",
		mode_2048 = "Modo da Part 2048",
		mode_floor = "Piso 2048x24x2048",
		mode_cube = "Cubo 2048³",
		emote_btn = "Fazer Emote 👋",
		cf_win_title = "Cartoon Fall • 2048",
		part_on = "Part 2048: ATIVADA (Invisível)",
		part_on_vis = "Part 2048: ATIVADA (Visível)",
		part_off = "Part 2048: DESATIVADA",
		part_toggle = "Ativar / Desativar Part 2048",
		part_vis_on = "Invisível: ON (Clique p/ Ver)",
		part_vis_off = "Invisível: OFF (Clique p/ Esconder)",
		doors_btn = "DOORS — Hotel Hub",
		iy_btn = "Infinite Yield (ScriptBlox)",
		load_prefix = "Carregar: ",
		select_game = "Selecionar Jogo (200)",
		open_profile = "Abrir Perfil / Janela",
		rayfield_err = "Falha ao carregar Rayfield.",
		fetch_err = "Falha ao baixar: ",
		compile_err = "Erro em ",
		run_err = "Falha ao rodar ",
		loaded_ok = " carregado!",
		mod_missing = "Módulo ainda não publicado: ",
		profile_active = "Perfil ativo: ",
		lang_applied = "Idioma aplicado: ",
		cf_notified = "Emote acionado!",
		game_prefix = "Jogo #",
	},
	USA = {
		title = "YURI HUB V8  •  made by " .. AUTHOR,
		loading_sub = "made by " .. AUTHOR,
		tab_lang = "Language / Setup",
		tab_games = "200 Games",
		tab_ftap = "FTAP+",
		tab_scripts = "Scripts",
		tab_special = "Your Hubs",
		lang_dd = "Language (BR / USA / ES)",
		ws_toggle = "Enable WalkSpeed",
		ws_slider = "WalkSpeed",
		jp_toggle = "Enable JumpPower",
		jp_slider = "JumpPower",
		spin_toggle = "Enable SpinSpeed",
		spin_slider = "SpinSpeed",
		fov_toggle = "Enable Custom FOV",
		fov_slider = "FOV",
		esp_toggle = "ESP + Team Color",
		tracers_toggle = "ESP Tracers",
		open_cf_win = "Open Cartoon Fall Window (Invisible 2048 + Emote)",
		toggle_2048 = "Toggle Part 2048 (Invisible)",
		mode_2048 = "Part 2048 Mode",
		mode_floor = "Floor 2048x24x2048",
		mode_cube = "Cube 2048³",
		emote_btn = "Play Emote 👋",
		cf_win_title = "Cartoon Fall • 2048",
		part_on = "Part 2048: ON (Invisible)",
		part_on_vis = "Part 2048: ON (Visible)",
		part_off = "Part 2048: OFF",
		part_toggle = "Toggle Part 2048",
		part_vis_on = "Invisible: ON (Click to Show)",
		part_vis_off = "Invisible: OFF (Click to Hide)",
		doors_btn = "DOORS — Hotel Hub",
		iy_btn = "Infinite Yield (ScriptBlox)",
		load_prefix = "Load: ",
		select_game = "Select Game (200)",
		open_profile = "Open Profile / Window",
		rayfield_err = "Failed to load Rayfield.",
		fetch_err = "Failed to fetch: ",
		compile_err = "Compile error in ",
		run_err = "Runtime error in ",
		loaded_ok = " loaded!",
		mod_missing = "Module not published yet: ",
		profile_active = "Active profile: ",
		lang_applied = "Language applied: ",
		cf_notified = "Emote played!",
		game_prefix = "Game #",
	},
	ES = {
		title = "YURI HUB V8  •  hecho por " .. AUTHOR,
		loading_sub = "hecho por " .. AUTHOR,
		tab_lang = "Idioma / Config",
		tab_games = "200 Juegos",
		tab_ftap = "FTAP+",
		tab_scripts = "Scripts",
		tab_special = "Tus Hubs",
		lang_dd = "Idioma (BR / USA / ES)",
		ws_toggle = "Activar WalkSpeed",
		ws_slider = "WalkSpeed",
		jp_toggle = "Activar JumpPower",
		jp_slider = "JumpPower",
		spin_toggle = "Activar SpinSpeed",
		spin_slider = "SpinSpeed",
		fov_toggle = "Activar FOV Personalizado",
		fov_slider = "FOV",
		esp_toggle = "ESP + Color de Equipo",
		tracers_toggle = "ESP Tracers",
		open_cf_win = "Abrir Ventana Cartoon Fall (2048 Invisible + Emote)",
		toggle_2048 = "Activar / Desactivar Part 2048 (Invisible)",
		mode_2048 = "Modo de Part 2048",
		mode_floor = "Piso 2048x24x2048",
		mode_cube = "Cubo 2048³",
		emote_btn = "Hacer Emote 👋",
		cf_win_title = "Cartoon Fall • 2048",
		part_on = "Part 2048: ON (Invisible)",
		part_on_vis = "Part 2048: ON (Visible)",
		part_off = "Part 2048: OFF",
		part_toggle = "Activar / Desactivar Part 2048",
		part_vis_on = "Invisible: ON (Toca p/ Ver)",
		part_vis_off = "Invisible: OFF (Toca p/ Ocultar)",
		doors_btn = "DOORS — Hotel Hub",
		iy_btn = "Infinite Yield (ScriptBlox)",
		load_prefix = "Cargar: ",
		select_game = "Seleccionar Juego (200)",
		open_profile = "Abrir Perfil / Ventana",
		rayfield_err = "Error al cargar Rayfield.",
		fetch_err = "Error al descargar: ",
		compile_err = "Error de sintaxis en ",
		run_err = "Error al ejecutar ",
		loaded_ok = " cargado!",
		mod_missing = "Módulo aún no publicado: ",
		profile_active = "Perfil activo: ",
		lang_applied = "Idioma aplicado: ",
		cf_notified = "¡Emote activado!",
		game_prefix = "Juego #",
	},
}
local function T(k) return (I18N[Lang] and I18N[Lang][k]) or I18N.BR[k] end

local okRay, Rayfield = pcall(function()
	return loadstring(game:HttpGet("https://sirius.menu/rayfield"))()
end)
if not okRay or not Rayfield then
	warn("[Yuri Hub V8] " .. T("rayfield_err"))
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
	CartoonRefresh = nil,
	RayfieldWindow = nil,
	RebuildingUI = false,
	Destroyed = false,
	SelectedGame = nil,
}

local function getChar() return LocalPlayer.Character end
local function getHum() local c = getChar(); return c and c:FindFirstChildOfClass("Humanoid") end
local function getRoot() local c = getChar(); return c and c:FindFirstChild("HumanoidRootPart") end

local function notify(title, content, dur)
	pcall(function()
		Rayfield:Notify({ Title = title, Content = content, Duration = dur or 2.5 })
	end)
end

local function destroyPart2048()
	if State.Part2048 and State.Part2048.Parent then
		pcall(function() State.Part2048:Destroy() end)
	end
	State.Part2048 = nil
end

local function syncPart2048()
	if not Config.Part2048Enabled then
		destroyPart2048()
		if State.CartoonRefresh then pcall(State.CartoonRefresh) end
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
	if State.CartoonRefresh then pcall(State.CartoonRefresh) end
end

-- Emote real (R15 + R6 + fallback procedural, sem enviar nada no chat)
local function playWaveEmote()
	local char = getChar()
	local hum = getHum()
	if not char or not hum then return end

	local playedNative = false
	for _, emoteName in ipairs({ "wave", "Wave" }) do
		pcall(function()
			if hum.PlayEmote and hum:PlayEmote(emoteName) == true then
				playedNative = true
			end
		end)
		if playedNative then return end
	end

	local animator = hum:FindFirstChildOfClass("Animator")
	if not animator then
		animator = Instance.new("Animator")
		animator.Parent = hum
	end

	local isR6 = hum.RigType == Enum.HumanoidRigType.R6
	local animIds = isR6
		and { "rbxassetid://128777973", "rbxassetid://507770239" }
		or { "rbxassetid://507770239", "rbxassetid://128777973" }

	for _, id in ipairs(animIds) do
		local anim = Instance.new("Animation")
		anim.AnimationId = id
		local okLoad, track = pcall(function() return animator:LoadAnimation(anim) end)
		if okLoad and track then
			track.Priority = Enum.AnimationPriority.Action
			local okPlay = pcall(function() track:Play(0.15, 1, 1) end)
			if okPlay then
				task.delay(1.8, function() pcall(function() track:Stop(0.2) end) end)
				return
			end
		end
	end

	local rightShoulder = char:FindFirstChild("Right Shoulder", true)
		or (char:FindFirstChild("RightUpperArm") and char.RightUpperArm:FindFirstChild("RightShoulder"))
	if rightShoulder and rightShoulder:IsA("Motor6D") then
		local orig = rightShoulder.C0
		task.spawn(function()
			for i = 1, 6 do
				local angle = (i % 2 == 0) and 0.65 or -0.35
				pcall(function() rightShoulder.C0 = orig * CFrame.Angles(0, 0, angle) end)
				task.wait(0.2)
			end
			pcall(function() rightShoulder.C0 = orig end)
		end)
	end
end

local function loadRemoteScript(label, url)
	local ok, src = pcall(function() return game:HttpGet(url) end)
	if not ok or type(src) ~= "string" or #src < 10 then
		notify("Yuri Hub V8", T("fetch_err") .. label, 3)
		return
	end
	local fn, err = loadstring(src)
	if type(fn) ~= "function" then
		notify("Yuri Hub V8", T("compile_err") .. label .. ": " .. tostring(err), 3.5)
		return
	end
	local runOk, runErr = pcall(fn)
	if not runOk then
		notify("Yuri Hub V8", T("run_err") .. label .. ": " .. tostring(runErr), 3.5)
	else
		notify("Yuri Hub V8", label .. T("loaded_ok"), 2.5)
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

-- Janela dedicada do Cartoon Fall (Part 2048 invisível + Emote, traduzida)
local function openCartoonFallWindow()
	local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	if not playerGui then return end
	if State.CartoonWindowGui and State.CartoonWindowGui.Parent then
		State.CartoonWindowGui:Destroy()
		State.CartoonWindowGui = nil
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
	lblTitle.BackgroundTransparency = 1; lblTitle.Text = T("cf_win_title")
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

	local function makeBtn(y, label, col, fn)
		local b = Instance.new("TextButton", win)
		b.Size = UDim2.new(1, -20, 0, 34); b.Position = UDim2.fromOffset(10, y)
		b.BackgroundColor3 = col; b.Text = label; b.TextColor3 = Color3.new(1, 1, 1); b.Font = Enum.Font.GothamBold; b.TextSize = 11
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
		b.MouseButton1Click:Connect(function() pcall(fn, b) end)
		return b
	end

	local togglePartBtn = makeBtn(76, T("part_toggle"), Color3.fromRGB(168, 85, 247), function()
		Config.Part2048Enabled = not Config.Part2048Enabled
		syncPart2048()
	end)

	local visBtn = makeBtn(118, T("part_vis_on"), Color3.fromRGB(59, 130, 246), function()
		Config.Part2048Invisible = not Config.Part2048Invisible
		syncPart2048()
	end)

	makeBtn(160, T("emote_btn"), Color3.fromRGB(239, 68, 68), function()
		playWaveEmote()
		notify("Cartoon Fall", T("cf_notified"), 2)
	end)

	State.CartoonRefresh = function()
		if not gui.Parent then return end
		lblTitle.Text = T("cf_win_title")
		togglePartBtn.Text = T("part_toggle")
		visBtn.Text = Config.Part2048Invisible and T("part_vis_on") or T("part_vis_off")
		if not Config.Part2048Enabled then
			statusLbl.Text = T("part_off")
			togglePartBtn.BackgroundColor3 = Color3.fromRGB(168, 85, 247)
		else
			statusLbl.Text = Config.Part2048Invisible and T("part_on") or T("part_on_vis")
			togglePartBtn.BackgroundColor3 = Color3.fromRGB(45, 212, 191)
		end
	end
	State.CartoonRefresh()
end

local function buildWindow()
	if State.RayfieldWindow then
		pcall(function()
			if Rayfield.Destroy then Rayfield:Destroy() end
		end)
		State.RayfieldWindow = nil
	end

	local Window = Rayfield:CreateWindow({
		Name = T("title"),
		Icon = ICON_ID,
		LoadingTitle = "YURI HUB V8",
		LoadingSubtitle = T("loading_sub"),
		Theme = "Default",
		ConfigurationSaving = { Enabled = true, FolderName = "YuriHubV8", FileName = "rayfield_v8_" .. Lang },
		KeySystem = false,
	})
	State.RayfieldWindow = Window

	-- 1. Idioma / Setup
	local TabSetup = Window:CreateTab(T("tab_lang"), 4483362458)
	TabSetup:CreateDropdown({
		Name = T("lang_dd"),
		Options = { "BR", "USA", "ES" },
		CurrentOption = { Lang },
		Callback = function(opt)
			local chosen = opt[1] or "BR"
			if chosen ~= Lang and not State.RebuildingUI then
				Lang = chosen
				State.RebuildingUI = true
				task.defer(function()
					buildWindow()
					if State.CartoonWindowGui and State.CartoonWindowGui.Enabled then
						openCartoonFallWindow()
					end
					notify("Yuri Hub V8", T("lang_applied") .. Lang, 2)
					State.RebuildingUI = false
				end)
			end
		end,
	})
	TabSetup:CreateToggle({ Name = T("ws_toggle"), CurrentValue = Config.WalkSpeedEnabled, Callback = function(v) Config.WalkSpeedEnabled = v end })
	TabSetup:CreateSlider({ Name = T("ws_slider"), Range = {16, 150}, Increment = 1, CurrentValue = Config.WalkSpeed, Callback = function(v) Config.WalkSpeed = v; Config.WalkSpeedEnabled = true end })
	TabSetup:CreateToggle({ Name = T("jp_toggle"), CurrentValue = Config.JumpPowerEnabled, Callback = function(v) Config.JumpPowerEnabled = v end })
	TabSetup:CreateSlider({ Name = T("jp_slider"), Range = {50, 250}, Increment = 1, CurrentValue = Config.JumpPower, Callback = function(v) Config.JumpPower = v; Config.JumpPowerEnabled = true end })
	TabSetup:CreateToggle({ Name = T("spin_toggle"), CurrentValue = Config.SpinEnabled, Callback = function(v) Config.SpinEnabled = v end })
	TabSetup:CreateSlider({ Name = T("spin_slider"), Range = {0, 90}, Increment = 1, CurrentValue = Config.SpinSpeed, Callback = function(v) Config.SpinSpeed = v; Config.SpinEnabled = v > 0 end })
	TabSetup:CreateToggle({ Name = T("fov_toggle"), CurrentValue = Config.FOVEnabled, Callback = function(v) Config.FOVEnabled = v end })
	TabSetup:CreateSlider({ Name = T("fov_slider"), Range = {50, 120}, Increment = 1, CurrentValue = Config.FOV, Callback = function(v) Config.FOV = v; Config.FOVEnabled = true end })
	TabSetup:CreateToggle({ Name = T("esp_toggle"), CurrentValue = Config.ESP, Callback = function(v) Config.ESP = v; updateESP() end })
	TabSetup:CreateToggle({ Name = T("tracers_toggle"), CurrentValue = Config.ESPTracers, Callback = function(v) Config.ESPTracers = v; updateESP() end })

	-- 2. FTAP+
	local TabFTAP = Window:CreateTab(T("tab_ftap"), 4483362458)
	TabFTAP:CreateButton({ Name = T("open_cf_win"), Callback = openCartoonFallWindow })
	TabFTAP:CreateButton({
		Name = T("toggle_2048"),
		Callback = function()
			Config.Part2048Enabled = not Config.Part2048Enabled
			syncPart2048()
		end,
	})
	TabFTAP:CreateDropdown({
		Name = T("mode_2048"),
		Options = { T("mode_floor"), T("mode_cube") },
		CurrentOption = { Config.Part2048Mode == "cube" and T("mode_cube") or T("mode_floor") },
		Callback = function(opt)
			local sel = opt[1]
			Config.Part2048Mode = (sel == T("mode_cube")) and "cube" or "floor"
			if Config.Part2048Enabled then syncPart2048() end
		end,
	})
	TabFTAP:CreateButton({ Name = T("emote_btn"), Callback = playWaveEmote })

	-- 3. Scripts
	local TabScripts = Window:CreateTab(T("tab_scripts"), 4483362458)
	TabScripts:CreateButton({
		Name = T("doors_btn"),
		Callback = function()
			loadRemoteScript(T("doors_btn"), "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-Hub-V8/main/modules/hotel_hub.lua")
		end,
	})
	TabScripts:CreateButton({
		Name = T("iy_btn"),
		Callback = function()
			loadRemoteScript(T("iy_btn"), "https://scriptblox.com/raw/Universal-Script-Infinite-Yield-238263")
		end,
	})

	-- 4. Seus Hubs
	local TabSpecial = Window:CreateTab(T("tab_special"), 4483362458)
	local SpecialModules = {
		{ name = T("doors_btn"), url = "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-Hub-V8/main/modules/hotel_hub.lua" },
		{ name = "Animal Hospital Hub", url = "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-Hub-V8/main/modules/animal_hospital.lua" },
		{ name = "Weird Strict Dad Hub", url = "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-Hub-V8/main/modules/weird_strict_dad.lua" },
		{ name = T("cf_win_title"), localWin = true },
	}
	for _, mod in ipairs(SpecialModules) do
		TabSpecial:CreateButton({
			Name = T("load_prefix") .. mod.name,
			Callback = function()
				if mod.localWin then openCartoonFallWindow(); return end
				loadRemoteScript(mod.name, mod.url)
			end,
		})
	end

	-- 5. 200 Jogos
	local TabGames = Window:CreateTab(T("tab_games"), 4483362458)
	local Featured = {
		"Cartoon Fall", "Fling Things and People", "Murder Mystery 2", "Piggy", "DOORS",
		"Natural Disaster Survival", "Tower of Hell", "Brookhaven RP", "Arsenal", "BedWars",
		"Blox Fruits", "Evade", "3008", "Blade Ball", "Rivals", "Animal Hospital", "Weird Strict Dad",
	}
	local Catalog200 = {}
	for i = 1, 200 do
		Catalog200[i] = Featured[i] or string.format("%s%03d", T("game_prefix"), i)
	end
	local SelectedGame = State.SelectedGame or Catalog200[1]
	State.SelectedGame = SelectedGame

	TabGames:CreateDropdown({
		Name = T("select_game"),
		Options = Catalog200,
		CurrentOption = { SelectedGame },
		Callback = function(opt)
			SelectedGame = opt[1] or SelectedGame
			State.SelectedGame = SelectedGame
		end,
	})
	TabGames:CreateButton({
		Name = T("open_profile"),
		Callback = function()
			if SelectedGame == "Cartoon Fall" then
				openCartoonFallWindow()
			elseif SelectedGame == "DOORS" then
				loadRemoteScript(T("doors_btn"), "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-Hub-V8/main/modules/hotel_hub.lua")
			else
				notify(SelectedGame, T("profile_active") .. SelectedGame .. " (" .. Lang .. ")", 2.5)
			end
		end,
	})
end

buildWindow()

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

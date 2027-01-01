-- YURI HUB V8 | hub.lua (Rayfield + BR/USA/ES + Janela Hub c/ 200 Botoes de Jogos + Janela Individual p/ Cada Jogo)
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
		ai_hub_btn = "Yuri AI Hub (Loader)",
		fling_scp_btn = "Touch Fling + FE SCP-096 (Juntos)",
		wsd_btn = "Weird Strict Dad Hub",
		yarhm_btn = "YARHM",
		shiftlock_btn = "Shiftlock Script",
		coquette_btn = "Brookhaven RP — Coquette Hub",
		v7_btn = "Yuri Hub V7 Reworked",
		antislap_btn = "Anti-Slap",
		mm2_btn = "Murder Mystery 2 (Yuri Hub V6)",
		nds_btn = "NDS Scripter Hub v2",
		load_prefix = "Carregar: ",
		select_game = "Selecionar Jogo (200)",
		open_profile = "Abrir Perfil / Janela",
		open_200_hub = "Abrir Hub dos 200 Jogos (200 Botões)",
		search_ph = "Buscar entre os 200 jogos...",
		all_cats = "Todos",
		game_win_run = "Executar Script Mapeado",
		game_win_local = "Ativar Perfil Local do Hub",
		game_win_close = "Fechar",
		game_win_mapped = "Script externo mapeado disponível",
		game_win_unmapped = "Sem script externo: modo Hub Local ativo",
		rayfield_err = "Falha ao carregar Rayfield.",
		fetch_err = "Falha ao baixar: ",
		compile_err = "Erro em ",
		run_err = "Falha ao rodar ",
		loaded_ok = " carregado!",
		profile_active = "Janela hub aberta: ",
		lang_applied = "Idioma aplicado: ",
		cf_notified = "Emote acionado!",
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
		ai_hub_btn = "Yuri AI Hub (Loader)",
		fling_scp_btn = "Touch Fling + FE SCP-096 (Together)",
		wsd_btn = "Weird Strict Dad Hub",
		yarhm_btn = "YARHM",
		shiftlock_btn = "Shiftlock Script",
		coquette_btn = "Brookhaven RP — Coquette Hub",
		v7_btn = "Yuri Hub V7 Reworked",
		antislap_btn = "Anti-Slap",
		mm2_btn = "Murder Mystery 2 (Yuri Hub V6)",
		nds_btn = "NDS Scripter Hub v2",
		load_prefix = "Load: ",
		select_game = "Select Game (200)",
		open_profile = "Open Profile / Window",
		open_200_hub = "Open 200 Games Hub Window (200 Buttons)",
		search_ph = "Search across 200 games...",
		all_cats = "All",
		game_win_run = "Run Mapped Script",
		game_win_local = "Enable Local Hub Profile",
		game_win_close = "Close",
		game_win_mapped = "Mapped external script available",
		game_win_unmapped = "No external script: Local Hub mode active",
		rayfield_err = "Failed to load Rayfield.",
		fetch_err = "Failed to fetch: ",
		compile_err = "Compile error in ",
		run_err = "Runtime error in ",
		loaded_ok = " loaded!",
		profile_active = "Hub window opened: ",
		lang_applied = "Language applied: ",
		cf_notified = "Emote played!",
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
		ai_hub_btn = "Yuri AI Hub (Loader)",
		fling_scp_btn = "Touch Fling + FE SCP-096 (Juntos)",
		wsd_btn = "Weird Strict Dad Hub",
		yarhm_btn = "YARHM",
		shiftlock_btn = "Shiftlock Script",
		coquette_btn = "Brookhaven RP — Coquette Hub",
		v7_btn = "Yuri Hub V7 Reworked",
		antislap_btn = "Anti-Slap",
		mm2_btn = "Murder Mystery 2 (Yuri Hub V6)",
		nds_btn = "NDS Scripter Hub v2",
		load_prefix = "Cargar: ",
		select_game = "Seleccionar Juego (200)",
		open_profile = "Abrir Perfil / Ventana",
		open_200_hub = "Abrir Hub de 200 Juegos (200 Botones)",
		search_ph = "Buscar entre 200 juegos...",
		all_cats = "Todos",
		game_win_run = "Ejecutar Script Mapeado",
		game_win_local = "Activar Perfil Local del Hub",
		game_win_close = "Cerrar",
		game_win_mapped = "Script externo mapeado disponible",
		game_win_unmapped = "Sin script externo: modo Hub Local activo",
		rayfield_err = "Error al cargar Rayfield.",
		fetch_err = "Error al descargar: ",
		compile_err = "Error de sintaxis en ",
		run_err = "Error al ejecutar ",
		loaded_ok = " cargado!",
		profile_active = "Ventana hub abierta: ",
		lang_applied = "Idioma aplicado: ",
		cf_notified = "¡Emote activado!",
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
	GamesHubGui = nil,
	GameWindowGui = nil,
	RayfieldWindow = nil,
	RebuildingUI = false,
	Destroyed = false,
	SelectedGame = nil,
	ActiveGameProfile = nil,
}

local function getChar() return LocalPlayer.Character end
local function getHum() local c = getChar(); return c and c:FindFirstChildOfClass("Humanoid") end
local function getRoot() local c = getChar(); return c and c:FindFirstChild("HumanoidRootPart") end

local function notify(title, content, dur)
	pcall(function()
		Rayfield:Notify({ Title = title, Content = content, Duration = dur or 2.5 })
	end)
end

local function cacheBust()
	return tostring(os.time()) .. "_" .. tostring(math.random(1000, 9999))
end

local function fetchAndRun(label, url, useCacheBust)
	local finalUrl = url
	if useCacheBust then
		local sep = string.find(url, "?", 1, true) and "&" or "?"
		finalUrl = url .. sep .. "cb=" .. cacheBust()
	end
	local ok, src = pcall(function() return game:HttpGet(finalUrl, true) end)
	if not ok or type(src) ~= "string" or #src < 10 then
		notify("Yuri Hub V8", T("fetch_err") .. label, 3)
		return false
	end
	local fn, err = loadstring(src)
	if type(fn) ~= "function" then
		notify("Yuri Hub V8", T("compile_err") .. label .. ": " .. tostring(err), 3.5)
		return false
	end
	local runOk, runErr = pcall(fn)
	if not runOk then
		notify("Yuri Hub V8", T("run_err") .. label .. ": " .. tostring(runErr), 3.5)
		return false
	end
	return true
end

local function loadRemoteScript(label, url, useCacheBust)
	if fetchAndRun(label, url, useCacheBust) then
		notify("Yuri Hub V8", label .. T("loaded_ok"), 2.5)
	end
end

local function loadBundleScripts(label, list)
	local okCount = 0
	for _, item in ipairs(list) do
		if fetchAndRun(item.label, item.url, item.cb) then
			okCount += 1
		end
		task.wait(0.25)
	end
	if okCount > 0 then
		notify("Yuri Hub V8", label .. " (" .. tostring(okCount) .. "/" .. tostring(#list) .. ")", 3)
	end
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

-- Catálogo de 200 jogos nomeados
local NamedGames = {
	"Cartoon Fall", "Fling Things and People", "Murder Mystery 2", "Piggy", "DOORS",
	"Natural Disaster Survival", "Tower of Hell", "Brookhaven RP", "Arsenal", "BedWars",
	"Blox Fruits", "Evade", "3008", "Blade Ball", "Rivals", "Animal Hospital", "Weird Strict Dad",
	"Adopt Me!", "MeepCity", "Royale High", "Bee Swarm Simulator", "Pet Simulator 99",
	"Jailbreak", "MeepCity RP", "Phantom Forces", "Da Hood", "Combat Warriors", "Shindo Life",
	"King Legacy", "Anime Defenders", "Sol's RNG", "Fisch", "Dress to Impress", "Mic Up",
	"Survive the Killer", "Fleeting Light", "Piggy: Book 2", "Rainbow Friends", "Doors Floor 2",
	"Pressure", "Grace", "Dead Rails", "99 Nights in the Forest", "Forsaken", "Dandy's World",
	"Regretevator", "Slap Battles", "Ability Wars", "Legends of Speed", "Ninja Legends",
	"Muscle Legends", "Strongman Simulator", "Anime Fighters", "Fruit Battlegrounds", "Grand Piece Online",
	"Project Slayers", "Type Soul", "Blue Lock: Rivals", "Volleyball Legends", "Basketball Legends",
	"Football Fusion 2", "Goalbound", "Untitled Boxing Game", "Strongest Battlegrounds", "Jujutsu Shenanigans",
	"Heroes Battlegrounds", "TDS (Tower Defense Simulator)", "Toilet Tower Defense", "Anime Vanguard", "Bizarre Lineage",
	"A Universal Time", "YBA (Your Bizarre Adventure)", "Funky Friday", "Friday Night Bloxxin", "Theme Park Tycoon 2",
	"Restaurant Tycoon 2", "Retail Tycoon 2", "Lumber Tycoon 2", "Miner's Haven", "Build A Boat For Treasure",
	"Plane Crazy", "Work at a Pizza Place", "Welcome to Bloxburg", "Berry Avenue RP", "Livetopia RP",
	"Emergency Response: Liberty County", "Greenville", "Driving Empire", "Car Crushers 2", "Vehicle Legends",
	"Midnight Racing Tokyo", "Drift Paradise", "Mount Everest Climbing", "Expedition Antarctica", "Death Ball",
	"Blade League", "Fencing", "Sword Fight on the Heights", "Kat", "Epic Minigames",
	"Super Bomb Survival", "Flood Escape 2", "Speed Run 4", "Obby Creator", "Juke's Towers of Hell",
	"Eternal Towers of Hell", "Plates of Fate", "Ragdoll Engine", "Ragdoll Universe", "Zombie Attack",
	"Apocalypse Rising 2", "Phantom Forces Test", "Bad Business", "Frontlines", "Recoil",
	"Counter Blox", "Strucid", "Island Royale", "Murder vs Sheriffs", "Breaking Point",
	"Flicker", "Epic Minigames Party", "Hide and Seek Extreme", "Prop Hunt", "Freeze Tag",
	"Color or Die", "Survive the Disaster 2", "Boss Fighting Stages", "World // Zero", "Dungeon Quest",
	"Deepwoken", "Rogue Lineage", "Arcane Odyssey", "Pilgrammed", "Vesteria",
	"Loomian Legacy", "Doodle World", "Creatures of Sonaria", "Dragon Adventures", "Horse Life",
	"Wild Horse Islands", "SharkBite 2", "Survive the Shark", "Sink or Float", "Titanic SOS",
	"Naval Warfare", "Stormworks RP", "Military Tycoon", "War Tycoon", "Base Battles",
	"Frontline Warfare", "Trenches", "Centaura", "Dead Ahead", "Entry Point",
	"Notoriety", "Jailbird", "Prison Life", "Redwood Prison", "Southwest Florida",
	"Pacifico 2", "Oaklands", "Refinery Caves 2", "Mining Simulator 2", "Bubble Gum Simulator",
	"Clicker Simulator", "Tapping Legends X", "Pet Catchers", "RNG Odyssey", "Anime Last Stand",
	"All Star Tower Defense", "Five Nights TD", "Doomspire Brickbattle", "Crossroads Classic", "SFOTH IV",
	"Natural Disaster Survival Classic", "Survive the Killer Classic", "Murder Mystery X", "Zombie Uprising", "Those Who Remain",
	"Blackhawk Rescue Mission 5", "SCP: Roleplay", "Site-76", "Area-47", "Innovation Inc Thermal Power Plant",
	"Pinewood Computer Core", "MeepCity Classic", "Work at a Pizza Place Classic", "Super Golf!", "Golf+",
	"Bowling Simulator", "Tennis Zero", "Racket Rivals", "Blue Lock Project", "Haikyuu Legends",
	"Corpse Grinder", "Apeirophobia", "Monkey's Paw", "Jim's Computer", "The Mimic",
	"Book 1: The Mimic", "FNAF Coop", "Fazbear Tycoon", "Tattletail RP", "Poppy Playtime RP",
	"Garden of Banban RP", "Hello Neighbor RP", "Granny Multiplayer", "Bear (Alpha)", "Piggy Hunt",
	"Bake a Cake", "Cart Ride Into Rdite", "Cart Ride Around Nothing", "Toilet Fight", "Skibidi Tower Defense",
	"SpongeBob Simulator", "Patrick Obby", "Phineas and Ferb RP", "Rick and Morty Arena", "MonsterVerse Kaiju Arena",
}
local Catalog200 = {}
for i = 1, 200 do
	Catalog200[i] = NamedGames[i] or ("Roblox Experience " .. tostring(i))
end

local GameModules = {
	["DOORS"] = { label = "DOORS — Hotel Hub", url = "https://raw.githubusercontent.com/garitogameslive-ui/hotel-hub/refs/heads/main/loader.lua", cb = true },
	["Doors Floor 2"] = { label = "DOORS — Hotel Hub", url = "https://raw.githubusercontent.com/garitogameslive-ui/hotel-hub/refs/heads/main/loader.lua", cb = true },
	["Murder Mystery 2"] = { label = "Murder Mystery 2 (Yuri Hub V6)", url = "https://raw.githubusercontent.com/garitogameslive-ui/murder-mystery-2/main/src/LoadingScreenYuriHubV6.lua", cb = false },
	["Natural Disaster Survival"] = { label = "NDS Scripter Hub v2", url = "https://raw.githubusercontent.com/garitogameslive-ui/NDS-Scripter-Hub-v2/main/loader.lua", cb = true },
	["Brookhaven RP"] = { label = "Brookhaven RP — Coquette Hub", url = "https://rawscripts.net/raw/Brookhaven-RP-Coquette-Hub-41921", cb = false },
	["Weird Strict Dad"] = { label = "Weird Strict Dad Hub", url = "https://raw.githubusercontent.com/garitogameslive-ui/weird-strict-dad-hub-reworked/main/loader.lua", cb = true },
}

local function getGameCategory(index, name)
	local low = string.lower(name)
	if string.find(low, "doors", 1, true) or string.find(low, "piggy", 1, true) or string.find(low, "mimic", 1, true) or string.find(low, "pressure", 1, true) then
		return "Horror"
	elseif string.find(low, "rp", 1, true) or string.find(low, "brookhaven", 1, true) or string.find(low, "adopt me", 1, true) then
		return "RP"
	elseif string.find(low, "battlegrounds", 1, true) or string.find(low, "combat", 1, true) or string.find(low, "arsenal", 1, true) or string.find(low, "blade", 1, true) then
		return "PvP"
	elseif index <= 20 then
		return "Main"
	end
	return "Arcade"
end

-- Janela Hub individual para qualquer um dos 200 jogos
local function openGameWindow(gameName, index)
	local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	if not playerGui then return end
	if State.GameWindowGui and State.GameWindowGui.Parent then
		State.GameWindowGui:Destroy()
		State.GameWindowGui = nil
	end

	local idx = index or table.find(Catalog200, gameName) or 1
	local cat = getGameCategory(idx, gameName)
	local mod = GameModules[gameName]

	local gui = Instance.new("ScreenGui")
	gui.Name = "YuriHubV8_GameHub_" .. tostring(idx)
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 270
	gui.Parent = playerGui
	State.GameWindowGui = gui

	local win = Instance.new("Frame", gui)
	win.Size = UDim2.fromOffset(370, 260)
	win.Position = UDim2.new(0.5, -185, 0.5, -130)
	win.BackgroundColor3 = Color3.fromRGB(16, 13, 27)
	win.Active = true; win.Draggable = true
	Instance.new("UICorner", win).CornerRadius = UDim.new(0, 12)
	local st = Instance.new("UIStroke", win); st.Color = Color3.fromRGB(168, 85, 247); st.Thickness = 1.6

	local hdr = Instance.new("Frame", win)
	hdr.Size = UDim2.new(1, 0, 0, 40)
	hdr.BackgroundColor3 = Color3.fromRGB(26, 21, 42)
	Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 12)

	local lblTitle = Instance.new("TextLabel", hdr)
	lblTitle.Size = UDim2.new(1, -50, 1, 0); lblTitle.Position = UDim2.fromOffset(12, 0)
	lblTitle.BackgroundTransparency = 1
	lblTitle.Text = string.format("#%03d • %s", idx, gameName)
	lblTitle.TextColor3 = Color3.new(1, 1, 1); lblTitle.Font = Enum.Font.GothamBold; lblTitle.TextSize = 13
	lblTitle.TextXAlignment = Enum.TextXAlignment.Left

	local closeX = Instance.new("TextButton", hdr)
	closeX.Size = UDim2.fromOffset(26, 26); closeX.Position = UDim2.new(1, -32, 0.5, -13)
	closeX.BackgroundColor3 = Color3.fromRGB(220, 38, 38); closeX.Text = "X"; closeX.TextColor3 = Color3.new(1, 1, 1); closeX.Font = Enum.Font.GothamBold
	Instance.new("UICorner", closeX).CornerRadius = UDim.new(0, 6)
	closeX.MouseButton1Click:Connect(function() gui:Destroy() end)

	local info = Instance.new("TextLabel", win)
	info.Size = UDim2.new(1, -24, 0, 44); info.Position = UDim2.fromOffset(12, 48)
	info.BackgroundTransparency = 1; info.TextWrapped = true
	info.Font = Enum.Font.GothamBold; info.TextSize = 11
	info.TextColor3 = Color3.fromRGB(192, 132, 252)
	info.Text = string.format("[%s • %s]\n%s", cat, Lang, mod and T("game_win_mapped") or T("game_win_unmapped"))

	local localBtn = Instance.new("TextButton", win)
	localBtn.Size = UDim2.new(1, -24, 0, 34); localBtn.Position = UDim2.fromOffset(12, 98)
	localBtn.BackgroundColor3 = Color3.fromRGB(59, 130, 246); localBtn.Text = T("game_win_local")
	localBtn.TextColor3 = Color3.new(1, 1, 1); localBtn.Font = Enum.Font.GothamBold; localBtn.TextSize = 12
	Instance.new("UICorner", localBtn).CornerRadius = UDim.new(0, 8)
	localBtn.MouseButton1Click:Connect(function()
		State.ActiveGameProfile = gameName
		Config.WalkSpeed = math.max(Config.WalkSpeed, 28)
		Config.WalkSpeedEnabled = true
		notify(gameName, T("profile_active") .. gameName, 2.5)
	end)

	local runBtn = Instance.new("TextButton", win)
	runBtn.Size = UDim2.new(1, -24, 0, 34); runBtn.Position = UDim2.fromOffset(12, 138)
	runBtn.BackgroundColor3 = mod and Color3.fromRGB(147, 51, 234) or Color3.fromRGB(75, 85, 99)
	runBtn.Text = mod and (T("game_win_run") .. " (" .. mod.label .. ")") or (gameName == "Cartoon Fall" and T("open_cf_win") or T("game_win_unmapped"))
	runBtn.TextColor3 = Color3.new(1, 1, 1); runBtn.Font = Enum.Font.GothamBold; runBtn.TextSize = 11
	Instance.new("UICorner", runBtn).CornerRadius = UDim.new(0, 8)
	runBtn.MouseButton1Click:Connect(function()
		if gameName == "Cartoon Fall" then
			openCartoonFallWindow()
		elseif mod then
			loadRemoteScript(mod.label, mod.url, mod.cb)
		else
			State.ActiveGameProfile = gameName
			notify(gameName, T("game_win_unmapped"), 2.5)
		end
	end)

	local espRowBtn = Instance.new("TextButton", win)
	espRowBtn.Size = UDim2.new(0.5, -16, 0, 32); espRowBtn.Position = UDim2.fromOffset(12, 180)
	espRowBtn.BackgroundColor3 = Color3.fromRGB(16, 185, 129); espRowBtn.Text = T("esp_toggle")
	espRowBtn.TextColor3 = Color3.new(1, 1, 1); espRowBtn.Font = Enum.Font.GothamBold; espRowBtn.TextSize = 11
	Instance.new("UICorner", espRowBtn).CornerRadius = UDim.new(0, 8)
	espRowBtn.MouseButton1Click:Connect(function()
		Config.ESP = not Config.ESP
		updateESP()
	end)

	local closeBtn = Instance.new("TextButton", win)
	closeBtn.Size = UDim2.new(0.5, -16, 0, 32); closeBtn.Position = UDim2.new(0.5, 4, 0, 180)
	closeBtn.BackgroundColor3 = Color3.fromRGB(55, 65, 81); closeBtn.Text = T("game_win_close")
	closeBtn.TextColor3 = Color3.new(1, 1, 1); closeBtn.Font = Enum.Font.GothamBold; closeBtn.TextSize = 11
	Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
	closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

	notify(gameName, T("profile_active") .. gameName, 2)
end

-- Janela Hub com 200 botoes individuais (1 para cada jogo)
local function openGamesHubWindow()
	local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	if not playerGui then return end
	if State.GamesHubGui and State.GamesHubGui.Parent then
		State.GamesHubGui:Destroy()
		State.GamesHubGui = nil
	end

	local gui = Instance.new("ScreenGui")
	gui.Name = "YuriHubV8_200GamesHub"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 255
	gui.Parent = playerGui
	State.GamesHubGui = gui

	local win = Instance.new("Frame", gui)
	win.Size = UDim2.fromOffset(480, 380)
	win.Position = UDim2.new(0.5, -240, 0.5, -190)
	win.BackgroundColor3 = Color3.fromRGB(16, 13, 27)
	win.Active = true; win.Draggable = true
	Instance.new("UICorner", win).CornerRadius = UDim.new(0, 12)
	local st = Instance.new("UIStroke", win); st.Color = Color3.fromRGB(168, 85, 247); st.Thickness = 1.6

	local hdr = Instance.new("Frame", win)
	hdr.Size = UDim2.new(1, 0, 0, 40)
	hdr.BackgroundColor3 = Color3.fromRGB(26, 21, 42)
	Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 12)

	local lblTitle = Instance.new("TextLabel", hdr)
	lblTitle.Size = UDim2.new(1, -50, 1, 0); lblTitle.Position = UDim2.fromOffset(12, 0)
	lblTitle.BackgroundTransparency = 1; lblTitle.Text = T("open_200_hub")
	lblTitle.TextColor3 = Color3.new(1, 1, 1); lblTitle.Font = Enum.Font.GothamBold; lblTitle.TextSize = 13
	lblTitle.TextXAlignment = Enum.TextXAlignment.Left

	local closeX = Instance.new("TextButton", hdr)
	closeX.Size = UDim2.fromOffset(26, 26); closeX.Position = UDim2.new(1, -32, 0.5, -13)
	closeX.BackgroundColor3 = Color3.fromRGB(220, 38, 38); closeX.Text = "X"; closeX.TextColor3 = Color3.new(1, 1, 1); closeX.Font = Enum.Font.GothamBold
	Instance.new("UICorner", closeX).CornerRadius = UDim.new(0, 6)
	closeX.MouseButton1Click:Connect(function() gui:Destroy() end)

	local searchBox = Instance.new("TextBox", win)
	searchBox.Size = UDim2.new(1, -20, 0, 30); searchBox.Position = UDim2.fromOffset(10, 48)
	searchBox.PlaceholderText = T("search_ph"); searchBox.Text = ""
	searchBox.TextColor3 = Color3.new(1, 1, 1); searchBox.BackgroundColor3 = Color3.fromRGB(30, 25, 48)
	searchBox.Font = Enum.Font.Gotham; searchBox.TextSize = 12
	Instance.new("UICorner", searchBox).CornerRadius = UDim.new(0, 7)

	local scroll = Instance.new("ScrollingFrame", win)
	scroll.Size = UDim2.new(1, -20, 1, -92); scroll.Position = UDim2.fromOffset(10, 84)
	scroll.BackgroundColor3 = Color3.fromRGB(12, 10, 20)
	scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	scroll.ScrollBarThickness = 6
	Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 8)

	local grid = Instance.new("UIGridLayout", scroll)
	grid.CellSize = UDim2.fromOffset(220, 32)
	grid.CellPadding = UDim2.fromOffset(6, 6)

	local function rebuildButtons()
		for _, ch in ipairs(scroll:GetChildren()) do
			if ch:IsA("TextButton") then ch:Destroy() end
		end
		local q = string.lower(searchBox.Text or "")
		for i = 1, 200 do
			local gName = Catalog200[i]
			if q == "" or string.find(string.lower(gName), q, 1, true) or string.find(tostring(i), q, 1, true) then
				local btn = Instance.new("TextButton", scroll)
				btn.Text = string.format("#%03d %s", i, gName)
				btn.BackgroundColor3 = (State.SelectedGame == gName) and Color3.fromRGB(126, 34, 206) or Color3.fromRGB(28, 24, 44)
				btn.TextColor3 = Color3.new(1, 1, 1); btn.Font = Enum.Font.GothamSemibold; btn.TextSize = 11
				btn.TextTruncate = Enum.TextTruncate.AtEnd
				Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
				btn.MouseButton1Click:Connect(function()
					State.SelectedGame = gName
					openGameWindow(gName, i)
				end)
			end
		end
	end

	searchBox:GetPropertyChangedSignal("Text"):Connect(rebuildButtons)
	rebuildButtons()
end

-- Janela dedicada do Cartoon Fall
function openCartoonFallWindow()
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
	TabScripts:CreateButton({ Name = T("doors_btn"), Callback = function() loadRemoteScript(T("doors_btn"), "https://raw.githubusercontent.com/garitogameslive-ui/hotel-hub/refs/heads/main/loader.lua", true) end })
	TabScripts:CreateButton({ Name = T("iy_btn"), Callback = function() loadRemoteScript(T("iy_btn"), "https://scriptblox.com/raw/Universal-Script-Infinite-Yield-238263", false) end })
	TabScripts:CreateButton({ Name = T("ai_hub_btn"), Callback = function() loadRemoteScript(T("ai_hub_btn"), "https://raw.githubusercontent.com/garitogameslive-ui/Yuri_AI_Hub/refs/heads/main/loader.lua", true) end })
	TabScripts:CreateButton({
		Name = T("fling_scp_btn"),
		Callback = function()
			loadBundleScripts(T("fling_scp_btn"), {
				{ label = "Touch Fling", url = "https://rawscripts.net/raw/Universal-Script-Touch-Fling-Script-by-Mirac-74775", cb = false },
				{ label = "FE SCP-096", url = "https://rawscripts.net/raw/Universal-Script-Fe-SCP-096-32293", cb = false },
			})
		end,
	})
	TabScripts:CreateButton({ Name = T("wsd_btn"), Callback = function() loadRemoteScript(T("wsd_btn"), "https://raw.githubusercontent.com/garitogameslive-ui/weird-strict-dad-hub-reworked/main/loader.lua", true) end })
	TabScripts:CreateButton({ Name = T("yarhm_btn"), Callback = function() loadRemoteScript(T("yarhm_btn"), "https://rawscripts.net/raw/Universal-Script-YARHM-12403", false) end })
	TabScripts:CreateButton({ Name = T("shiftlock_btn"), Callback = function() loadRemoteScript(T("shiftlock_btn"), "https://rawscripts.net/raw/Universal-Script-Shiftlock-script-42373", false) end })
	TabScripts:CreateButton({ Name = T("coquette_btn"), Callback = function() loadRemoteScript(T("coquette_btn"), "https://rawscripts.net/raw/Brookhaven-RP-Coquette-Hub-41921", false) end })
	TabScripts:CreateButton({ Name = T("v7_btn"), Callback = function() loadRemoteScript(T("v7_btn"), "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-hub-v7-reworked/main/src/%E2%80%8Bcore/loader.lua", false) end })
	TabScripts:CreateButton({ Name = T("antislap_btn"), Callback = function() loadRemoteScript(T("antislap_btn"), "https://scriptblox.com/raw/Universal-Script-anti-slap-134370", false) end })
	TabScripts:CreateButton({ Name = T("mm2_btn"), Callback = function() loadRemoteScript(T("mm2_btn"), "https://raw.githubusercontent.com/garitogameslive-ui/murder-mystery-2/main/src/LoadingScreenYuriHubV6.lua", false) end })
	TabScripts:CreateButton({ Name = T("nds_btn"), Callback = function() loadRemoteScript(T("nds_btn"), "https://raw.githubusercontent.com/garitogameslive-ui/NDS-Scripter-Hub-v2/main/loader.lua", true) end })

	-- 4. Seus Hubs
	local TabSpecial = Window:CreateTab(T("tab_special"), 4483362458)
	local SpecialModules = {
		{ name = T("doors_btn"), url = "https://raw.githubusercontent.com/garitogameslive-ui/hotel-hub/refs/heads/main/loader.lua", cb = true },
		{ name = T("ai_hub_btn"), url = "https://raw.githubusercontent.com/garitogameslive-ui/Yuri_AI_Hub/refs/heads/main/loader.lua", cb = true },
		{ name = T("wsd_btn"), url = "https://raw.githubusercontent.com/garitogameslive-ui/weird-strict-dad-hub-reworked/main/loader.lua", cb = true },
		{ name = T("v7_btn"), url = "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-hub-v7-reworked/main/src/%E2%80%8Bcore/loader.lua", cb = false },
		{ name = T("nds_btn"), url = "https://raw.githubusercontent.com/garitogameslive-ui/NDS-Scripter-Hub-v2/main/loader.lua", cb = true },
		{ name = T("cf_win_title"), localWin = true },
	}
	for _, mod in ipairs(SpecialModules) do
		TabSpecial:CreateButton({
			Name = T("load_prefix") .. mod.name,
			Callback = function()
				if mod.localWin then openCartoonFallWindow(); return end
				loadRemoteScript(mod.name, mod.url, mod.cb)
			end,
		})
	end

	-- 5. 200 Jogos (Janela c/ 200 botoes + Janela hub individual de cada jogo)
	local TabGames = Window:CreateTab(T("tab_games"), 4483362458)
	local SelectedGame = State.SelectedGame or Catalog200[1]
	State.SelectedGame = SelectedGame

	TabGames:CreateButton({
		Name = T("open_200_hub"),
		Callback = openGamesHubWindow,
	})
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
			openGameWindow(SelectedGame, table.find(Catalog200, SelectedGame))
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

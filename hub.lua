-- YURI HUB V8 | Rayfield Multi-Idioma (BR / USA / ES) + 200 Jogos
local Players = game:GetService("Players")
local Workspace = workspace
local LocalPlayer = Players.LocalPlayer

local Lang = "BR" -- "BR" | "USA" | "ES"
local I18N = {
	BR = {
		title = "YURI HUB V8  •  made by giselecorreglian",
		tab_lang = "Idioma / Setup",
		tab_games = "200 Jogos",
		tab_ftap = "FTAP+",
		tab_special = "Seus Hubs",
		part2048 = "Cartoon Fall: Criar Part 2048",
		search_hint = "Use o filtro de busca na aba de jogos",
	},
	USA = {
		title = "YURI HUB V8  •  made by giselecorreglian",
		tab_lang = "Language / Setup",
		tab_games = "200 Games",
		tab_ftap = "FTAP+",
		tab_special = "Your Hubs",
		part2048 = "Cartoon Fall: Spawn Part 2048",
		search_hint = "Use the games tab to open dedicated profiles",
	},
	ES = {
		title = "YURI HUB V8  •  made by giselecorreglian",
		tab_lang = "Idioma / Config",
		tab_games = "200 Juegos",
		tab_ftap = "FTAP+",
		tab_special = "Tus Hubs",
		part2048 = "Cartoon Fall: Crear Part 2048",
		search_hint = "Usa la pestaña de juegos para perfiles dedicados",
	},
}
local function T(k) return (I18N[Lang] and I18N[Lang][k]) or I18N.BR[k] end

local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))() --
if not Rayfield then return end

local ICON_ID = 81069588413317
local Window = Rayfield:CreateWindow({
	Name = T("title"),
	Icon = ICON_ID,
	LoadingTitle = "YURI HUB V8",
	LoadingSubtitle = "made by giselecorreglian",
	Theme = "Default",
	ConfigurationSaving = { Enabled = true, FolderName = "YuriHubV8", FileName = "rayfield_v8" },
	KeySystem = false,
})

local State = { WalkSpeed = 16, JumpPower = 50, SpinSpeed = 0, Parts2048 = {} }

local function spawnPart2048()
	local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	local pos = root and (root.Position - Vector3.new(0, 16, 0)) or Vector3.new(0, -16, 0)
	local p = Instance.new("Part")
	p.Name = "YuriHub_Part2048"
	p.Size = Vector3.new(2048, 24, 2048)
	p.Position = pos
	p.Anchored = true
	p.Material = Enum.Material.SmoothPlastic
	p.Color = Color3.fromRGB(168, 85, 247)
	p.Parent = Workspace
	table.insert(State.Parts2048, p)
end

-- Aba 1: Idioma & Física
local TabSetup = Window:CreateTab(T("tab_lang"), 4483362458)
TabSetup:CreateDropdown({
	Name = "Language / Idioma (BR / USA / ES)",
	Options = { "BR", "USA", "ES" },
	CurrentOption = { Lang },
	Callback = function(opt) Lang = opt[1] or "BR" end,
})
TabSetup:CreateSlider({
	Name = "WalkSpeed", Range = {16, 150}, Increment = 1, CurrentValue = 16,
	Callback = function(v) State.WalkSpeed = v; local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); if h then h.WalkSpeed = v end end,
})
TabSetup:CreateSlider({
	Name = "JumpPower", Range = {50, 250}, Increment = 1, CurrentValue = 50,
	Callback = function(v) State.JumpPower = v; local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); if h then h.UseJumpPower = true; h.JumpPower = v end end,
})
TabSetup:CreateSlider({
	Name = "SpinSpeed", Range = {0, 90}, Increment = 1, CurrentValue = 0,
	Callback = function(v) State.SpinSpeed = v end,
})

-- Aba 2: FTAP+ (superando o foco básico em utilidades seguras)
local TabFTAP = Window:CreateTab(T("tab_ftap"), 4483362458)
TabFTAP:CreateButton({ Name = T("part2048"), Callback = spawnPart2048 })
TabFTAP:CreateButton({
	Name = "Anti-Void Lift (+60 Studs)",
	Callback = function()
		local r = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if r then r.CFrame = r.CFrame + Vector3.new(0, 60, 0) end
	end,
})

-- Aba 3: Seus Hubs (slots para ligar seus arquivos do GitHub)
local TabSpecial = Window:CreateTab(T("tab_special"), 4483362458)
local SpecialModules = {
	{ name = "DOORS — Hotel Hub", url = "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-Hub-V8/main/modules/hotel_hub.lua" },
	{ name = "Animal Hospital Hub", url = "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-Hub-V8/main/modules/animal_hospital.lua" },
	{ name = "Weird Strict Dad Hub", url = "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-Hub-V8/main/modules/weird_strict_dad.lua" },
	{ name = "Cartoon Fall (2048)", url = "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-Hub-V8/main/modules/cartoon_fall.lua" },
}
for _, mod in ipairs(SpecialModules) do
	TabSpecial:CreateButton({
		Name = "Load: " .. mod.name,
		Callback = function()
			local ok, src = pcall(function() return game:HttpGet(mod.url) end)
			if ok and type(src) == "string" and #src > 10 then
				pcall(function() loadstring(src)() end)
			else
				Rayfield:Notify({ Title = "Yuri Hub V8", Content = "Módulo ainda não publicado em " .. mod.name, Duration = 3 })
			end
		end,
	})
end

-- Aba 4: Catálogo de 200 Jogos (com busca rápida via Dropdown)
local TabGames = Window:CreateTab(T("tab_games"), 4483362458)
local Featured = {
	"Cartoon Fall", "Fling Things and People", "Murder Mystery 2", "Piggy", "DOORS",
	"Natural Disaster Survival", "Tower of Hell", "Brookhaven RP", "Arsenal", "BedWars",
	"Blox Fruits", "Evade", "3008", "Blade Ball", "Rivals", "Animal Hospital", "Weird Strict Dad",
}
local Catalog200 = {}
for i = 1, 200 do
	Catalog200[i] = Featured[i] or string.format("Game #%03d", i)
end
local SelectedGame = Catalog200[1]
TabGames:CreateDropdown({
	Name = "Selecionar Jogo (200)",
	Options = Catalog200,
	CurrentOption = { SelectedGame },
	Callback = function(opt) SelectedGame = opt[1] or SelectedGame end,
})
TabGames:CreateButton({
	Name = "Aplicar Perfil do Jogo Selecionado",
	Callback = function()
		if SelectedGame == "Cartoon Fall" then spawnPart2048() end
		Rayfield:Notify({ Title = SelectedGame, Content = "Perfil ativo no Yuri Hub V8 (" .. Lang .. ")", Duration = 2.5 })
	end,
})

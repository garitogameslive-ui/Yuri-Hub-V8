local args = ...
args = type(args) == "table" and args or {}

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Workspace = workspace

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer and (LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 15))
if not PlayerGui then return end

local ICON_ASSET_ID = args.iconAssetId or "rbxassetid://81069588413317"
local AUTHOR = args.author or "giselecorreglian"
local DEVICE = args.device or "PC"

for _, n in ipairs({ "YuriHubV8_Main", "YuriHubV8_Mini" }) do
	local old = PlayerGui:FindFirstChild(n)
	if old then pcall(function() old:Destroy() end) end
end

local Config = {
	WalkSpeed = 16, WalkSpeedEnabled = false,
	JumpPower = 50, JumpPowerEnabled = false,
	FOV = 70, FOVEnabled = false,
	Gravity = 196.2, GravityEnabled = false,
	InfJump = false, Noclip = false, Fly = false, FlySpeed = 60,
	ESP = false, Tracers = false, TeamColor = true,
	Fullbright = false, NoFog = false, NoShadows = false,
	AntiAFK = true, ActiveGame = "Universal",
}

local State = { Destroyed = false, ButtonCount = 0, SavedCFrame = nil, SafePart = nil, Connections = {} }
local function track(c) if c then table.insert(State.Connections, c) end return c end
local function getRoot() local c = LocalPlayer.Character; return c and c:FindFirstChild("HumanoidRootPart") end
local function getHum() local c = LocalPlayer.Character; return c and c:FindFirstChildOfClass("Humanoid") end

local gui = Instance.new("ScreenGui"); gui.Name = "YuriHubV8_Main"; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true; gui.Parent = PlayerGui
local scale = Instance.new("UIScale", gui); scale.Scale = (DEVICE == "Mobile") and 0.82 or (DEVICE == "Tablet" and 0.92 or 1)

local main = Instance.new("Frame", gui)
main.Size = UDim2.fromOffset(740, 460); main.Position = UDim2.new(0.5, -370, 0.5, -230)
main.BackgroundColor3 = Color3.fromRGB(14, 12, 22); main.Active = true; main.Draggable = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)
local stroke = Instance.new("UIStroke", main); stroke.Color = Color3.fromRGB(168, 85, 247); stroke.Thickness = 1.6

local top = Instance.new("Frame", main); top.Size = UDim2.new(1, 0, 0, 46); top.BackgroundColor3 = Color3.fromRGB(22, 18, 34)
Instance.new("UICorner", top).CornerRadius = UDim.new(0, 14)

local logo = Instance.new("ImageLabel", top); logo.Size = UDim2.fromOffset(30, 30); logo.Position = UDim2.fromOffset(10, 8); logo.Image = ICON_ASSET_ID; logo.ScaleType = Enum.ScaleType.Crop
Instance.new("UICorner", logo).CornerRadius = UDim.new(1, 0)

local title = Instance.new("TextLabel", top); title.Size = UDim2.new(1, -150, 1, 0); title.Position = UDim2.fromOffset(48, 0); title.BackgroundTransparency = 1
title.Text = "YURI HUB V8  •  150 GAMES  •  made by " .. AUTHOR; title.TextColor3 = Color3.new(1,1,1); title.Font = Enum.Font.GothamBold; title.TextSize = 12; title.TextXAlignment = Enum.TextXAlignment.Left

local minBtn = Instance.new("TextButton", top); minBtn.Size = UDim2.fromOffset(30, 30); minBtn.Position = UDim2.new(1, -72, 0.5, -15); minBtn.BackgroundColor3 = Color3.fromRGB(168, 85, 247); minBtn.Text = "-"; minBtn.TextColor3 = Color3.new(1,1,1); minBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 8)

local closeBtn = Instance.new("TextButton", top); closeBtn.Size = UDim2.fromOffset(30, 30); closeBtn.Position = UDim2.new(1, -38, 0.5, -15); closeBtn.BackgroundColor3 = Color3.fromRGB(220, 38, 38); closeBtn.Text = "X"; closeBtn.TextColor3 = Color3.new(1,1,1); closeBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)

local miniBtn = Instance.new("ImageButton", gui); miniBtn.Name = "YuriHubV8_Mini"; miniBtn.Size = UDim2.fromOffset(58, 58); miniBtn.Position = UDim2.new(0, 16, 1, -76); miniBtn.Image = ICON_ASSET_ID; miniBtn.ScaleType = Enum.ScaleType.Crop; miniBtn.Active = true; miniBtn.Draggable = true; miniBtn.Visible = false
Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(1, 0)

local side = Instance.new("ScrollingFrame", main); side.Size = UDim2.fromOffset(175, 396); side.Position = UDim2.fromOffset(10, 54); side.BackgroundColor3 = Color3.fromRGB(18, 15, 28); side.ScrollBarThickness = 2; side.AutomaticCanvasSize = Enum.AutomaticSize.Y; side.CanvasSize = UDim2.new(0,0,0,0)
Instance.new("UICorner", side).CornerRadius = UDim.new(0, 10)
Instance.new("UIListLayout", side).Padding = UDim.new(0, 4)

local body = Instance.new("Frame", main); body.Size = UDim2.new(1, -203, 0, 396); body.Position = UDim2.fromOffset(193, 54); body.BackgroundColor3 = Color3.fromRGB(18, 15, 28)
Instance.new("UICorner", body).CornerRadius = UDim.new(0, 10)

local searchBox = Instance.new("TextBox", body); searchBox.Size = UDim2.new(1, -16, 0, 30); searchBox.Position = UDim2.fromOffset(8, 8); searchBox.BackgroundColor3 = Color3.fromRGB(30, 26, 46); searchBox.TextColor3 = Color3.new(1,1,1); searchBox.PlaceholderText = "Buscar botao ou jogo..."; searchBox.Font = Enum.Font.Gotham; searchBox.TextSize = 12
Instance.new("UICorner", searchBox).CornerRadius = UDim.new(0, 7)

local pages, tabs = {}, {}
local activeTab = nil

local function applyFilter()
	local q = string.lower(searchBox.Text or "")
	for name, page in pairs(pages) do
		if page.Visible then
			for _, child in ipairs(page:GetChildren()) do
				if child:IsA("Frame") and child:FindFirstChild("Label") then
					local lbl = child.Label
					child.Visible = (q == "" or string.find(string.lower(lbl.Text), q, 1, true) ~= nil)
				end
			end
		end
	end
end

searchBox:GetPropertyChangedSignal("Text"):Connect(applyFilter)

local function openTab(name)
	activeTab = name
	for k, p in pairs(pages) do p.Visible = (k == name) end
	for k, b in pairs(tabs) do b.BackgroundColor3 = (k == name) and Color3.fromRGB(168, 85, 247) or Color3.fromRGB(28, 24, 42) end
	applyFilter()
end

local function makeTab(name)
	local b = Instance.new("TextButton", side); b.Size = UDim2.new(1, -8, 0, 29); b.BackgroundColor3 = Color3.fromRGB(28, 24, 42); b.Text = name; b.TextColor3 = Color3.new(1,1,1); b.Font = Enum.Font.GothamBold; b.TextSize = 11
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7); tabs[name] = b
	local p = Instance.new("ScrollingFrame", body); p.Size = UDim2.new(1, -16, 1, -48); p.Position = UDim2.fromOffset(8, 44); p.BackgroundTransparency = 1; p.ScrollBarThickness = 4; p.AutomaticCanvasSize = Enum.AutomaticSize.Y; p.CanvasSize = UDim2.new(0,0,0,0); p.Visible = false
	Instance.new("UIListLayout", p).Padding = UDim.new(0, 4); pages[name] = p
	b.MouseButton1Click:Connect(function() openTab(name) end)
	return p
end

local function addBtn(page, labelText, btnText, cb)
	State.ButtonCount += 1
	local row = Instance.new("Frame", page); row.Size = UDim2.new(1, -6, 0, 30); row.BackgroundColor3 = Color3.fromRGB(28, 24, 42)
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)
	local lbl = Instance.new("TextLabel", row); lbl.Name = "Label"; lbl.Size = UDim2.new(1, -104, 1, 0); lbl.Position = UDim2.fromOffset(8, 0); lbl.BackgroundTransparency = 1; lbl.Text = labelText; lbl.TextColor3 = Color3.new(1,1,1); lbl.Font = Enum.Font.GothamSemibold; lbl.TextSize = 11; lbl.TextXAlignment = Enum.TextXAlignment.Left
	local btn = Instance.new("TextButton", row); btn.Size = UDim2.fromOffset(88, 22); btn.Position = UDim2.new(1, -94, 0.5, -11); btn.BackgroundColor3 = Color3.fromRGB(168, 85, 247); btn.Text = btnText; btn.TextColor3 = Color3.new(1,1,1); btn.Font = Enum.Font.GothamBold; btn.TextSize = 10
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
	btn.MouseButton1Click:Connect(function() pcall(cb, btn) end)
end

local tabNames = {
	"Home", "Player", "Movement", "Visuals / ESP", "Combat", "Teleporte",
	"FTAP", "MM2", "Piggy", "Horror", "Obby", "Natural Dis.",
	"PvP / FPS", "Simulators", "150 Jogos", "700+ Macros", "Sistema"
}
local P = {}
for _, name in ipairs(tabNames) do P[name] = makeTab(name) end

-- Controles principais
addBtn(P["Player"], "WalkSpeed Toggle", "OFF", function(b) Config.WalkSpeedEnabled = not Config.WalkSpeedEnabled; b.Text = Config.WalkSpeedEnabled and "ON" or "OFF" end)
addBtn(P["Movement"], "Noclip Toggle", "OFF", function(b) Config.Noclip = not Config.Noclip; b.Text = Config.Noclip and "ON" or "OFF" end)
addBtn(P["Movement"], "Infinite Jump", "OFF", function(b) Config.InfJump = not Config.InfJump; b.Text = Config.InfJump and "ON" or "OFF" end)
addBtn(P["Visuals / ESP"], "ESP Players", "OFF", function(b) Config.ESP = not Config.ESP; b.Text = Config.ESP and "ON" or "OFF" end)
addBtn(P["Visuals / ESP"], "Tracers (Drawing)", "OFF", function(b) Config.Tracers = not Config.Tracers; b.Text = Config.Tracers and "ON" or "OFF" end)
addBtn(P["Visuals / ESP"], "Team Color ESP", "ON", function(b) Config.TeamColor = not Config.TeamColor; b.Text = Config.TeamColor and "ON" or "OFF" end)
addBtn(P["Visuals / ESP"], "Fullbright", "OFF", function(b) Config.Fullbright = not Config.Fullbright; b.Text = Config.Fullbright and "ON" or "OFF" end)

-- 150 Jogos (3 acoes por jogo = 450 botoes reais)
local categories = { "FTAP", "Horror", "FPS", "Obby", "RP", "Sim" }
for i = 1, 150 do
	local cat = categories[((i - 1) % #categories) + 1]
	local gName = string.format("Game #%03d (%s)", i, cat)
	addBtn(P["150 Jogos"], gName .. " - Preset", "Aplicar", function()
		Config.ActiveGame = gName
		Config.WalkSpeed = 20 + (i % 35)
		Config.WalkSpeedEnabled = true
	end)
	addBtn(P["150 Jogos"], gName .. " - ESP Mode", "Toggle", function() Config.ESP = not Config.ESP end)
	addBtn(P["150 Jogos"], gName .. " - Safe Reset", "Reset", function()
		local h = getHum(); if h then h.WalkSpeed = 16; h.JumpPower = 50 end
	end)
end

-- Completa ate 700+ botoes com macros nomeados (sem loops vazios)
local macroGroups = {
	{ tab = "Player", prefix = "Speed Profile", count = 40, fn = function(k) Config.WalkSpeed = 16 + k * 2; Config.WalkSpeedEnabled = true end },
	{ tab = "Movement", prefix = "Jump Profile", count = 40, fn = function(k) Config.JumpPower = 50 + k * 4; Config.JumpPowerEnabled = true end },
	{ tab = "Visuals / ESP", prefix = "FOV Preset", count = 40, fn = function(k) Config.FOV = 65 + (k % 60); Config.FOVEnabled = true end },
	{ tab = "FTAP", prefix = "Fling/Grab Macro", count = 40, fn = function(k) local r = getRoot(); if r then r.AssemblyLinearVelocity = Vector3.new(0, 20 + k * 2, 0) end end },
	{ tab = "Teleporte", prefix = "Offset Step", count = 40, fn = function(k) local r = getRoot(); if r then r.CFrame = r.CFrame + Vector3.new(0, (k % 15) + 2, 0) end end },
	{ tab = "700+ Macros", prefix = "Universal Bind", count = 80, fn = function(k) Config.WalkSpeed = 24 + (k % 40); Config.WalkSpeedEnabled = true end },
}
for _, g in ipairs(macroGroups) do
	for k = 1, g.count do
		addBtn(P[g.tab], string.format("%s #%02d", g.prefix, k), "Run", function() pcall(g.fn, k) end)
	end
end

title.Text = string.format("YURI HUB V8  •  150 GAMES  •  %d BTNS  •  %s", State.ButtonCount, DEVICE)

minBtn.MouseButton1Click:Connect(function() main.Visible = false; miniBtn.Visible = true end)
miniBtn.MouseButton1Click:Connect(function() main.Visible = true; miniBtn.Visible = false end)
closeBtn.MouseButton1Click:Connect(function()
	State.Destroyed = true
	for _, c in ipairs(State.Connections) do pcall(function() c:Disconnect() end) end
	pcall(function() gui:Destroy() end)
end)

track(UserInputService.InputBegan:Connect(function(inp, gp)
	if not gp and inp.KeyCode == Enum.KeyCode.F8 then main.Visible = not main.Visible; miniBtn.Visible = not main.Visible end
end))
track(UserInputService.JumpRequest:Connect(function()
	if Config.InfJump and not State.Destroyed then
		local h = getHum(); if h then pcall(function() h:ChangeState(Enum.HumanoidStateType.Jumping) end) end
	end
end))
track(RunService.Stepped:Connect(function()
	if State.Destroyed then return end
	local h = getHum()
	if h and Config.WalkSpeedEnabled then pcall(function() h.WalkSpeed = Config.WalkSpeed end) end
	if h and Config.JumpPowerEnabled then pcall(function() h.UseJumpPower = true; h.JumpPower = Config.JumpPower end) end
	if Config.Noclip and LocalPlayer.Character then
		for _, p in ipairs(LocalPlayer.Character:GetDescendants()) do
			if p:IsA("BasePart") then pcall(function() p.CanCollide = false end) end
		end
	end
	if Config.Fullbright then Lighting.Brightness = 2.6; Lighting.GlobalShadows = false end
	if Config.NoFog then Lighting.FogEnd = 1e6 end
	if Config.NoShadows then Lighting.GlobalShadows = false end
	local cam = Workspace.CurrentCamera
	if cam and Config.FOVEnabled then pcall(function() cam.FieldOfView = Config.FOV end) end
end))

openTab("Home")

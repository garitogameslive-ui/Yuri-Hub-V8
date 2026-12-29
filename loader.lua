-- ============================================================================
-- YURI HUB V8 | loader.lua
-- Repo: garitogameslive-ui/Yuri-hub-v8
-- Icon: rbxassetid://81069588413317 | made by giselecorreglian
-- ============================================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
	Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
	LocalPlayer = Players.LocalPlayer
end

local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 15)
local AUTHOR = "giselecorreglian"
local ICON_ASSET_ID = "rbxassetid://81069588413317"
local BASE_URL = "https://raw.githubusercontent.com/garitogameslive-ui/Yuri-hub-v8/main/"

local function detectDevice()
	if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
		local cam = workspace.CurrentCamera
		local vp = cam and cam.ViewportSize or Vector2.new(800, 600)
		return (math.min(vp.X, vp.Y) >= 600) and "Tablet" or "Mobile"
	end
	return "PC"
end

local function fetchRaw(path)
	local cb = tostring(os.time()) .. "_" .. tostring(math.random(1000, 9999))
	local url = BASE_URL .. path .. "?cb=" .. cb
	local ok, src = pcall(function() return game:HttpGet(url, true) end)
	if not ok or type(src) ~= "string" or #src < 10 then
		ok, src = pcall(function() return game:HttpGet(BASE_URL .. path) end)
	end
	return (ok and type(src) == "string") and src or nil
end

local function compileSource(src, chunkName)
	local fn, err = loadstring(src, chunkName)
	if type(fn) ~= "function" then
		warn("[Yuri Hub V8] Erro ao compilar " .. tostring(chunkName) .. ": " .. tostring(err))
		return nil
	end
	return fn
end

if PlayerGui then
	local old = PlayerGui:FindFirstChild("YuriHubV8_Splash")
	if old then pcall(function() old:Destroy() end) end

	local gui = Instance.new("ScreenGui")
	gui.Name = "YuriHubV8_Splash"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 1000
	gui.Parent = PlayerGui

	local bg = Instance.new("Frame", gui)
	bg.Size = UDim2.fromScale(1, 1)
	bg.BackgroundColor3 = Color3.fromRGB(10, 9, 14)
	bg.BorderSizePixel = 0

	local madeBy = Instance.new("TextLabel", bg)
	madeBy.Size = UDim2.new(1, 0, 0, 36)
	madeBy.Position = UDim2.new(0, 0, 0.5, -36)
	madeBy.BackgroundTransparency = 1
	madeBy.Text = "made by"
	madeBy.TextColor3 = Color3.new(1, 1, 1)
	madeBy.TextTransparency = 1
	madeBy.Font = Enum.Font.GothamBold
	madeBy.TextSize = 28

	local author = Instance.new("TextLabel", bg)
	author.Size = UDim2.new(1, 0, 0, 42)
	author.Position = UDim2.new(0, 0, 0.5, 14)
	author.BackgroundTransparency = 1
	author.Text = AUTHOR
	author.TextColor3 = Color3.fromRGB(185, 105, 255)
	author.TextTransparency = 1
	author.Font = Enum.Font.GothamBold
	author.TextSize = 34

	TweenService:Create(madeBy, TweenInfo.new(0.4), { TextTransparency = 0, Position = UDim2.new(0, 0, 0.5, -44) }):Play()
	task.wait(0.55)
	TweenService:Create(author, TweenInfo.new(0.5), { TextTransparency = 0, Position = UDim2.new(0, 0, 0.5, 2) }):Play()
	task.wait(0.95)
	TweenService:Create(madeBy, TweenInfo.new(0.3), { TextTransparency = 1 }):Play()
	TweenService:Create(author, TweenInfo.new(0.3), { TextTransparency = 1 }):Play()
	local fade = TweenService:Create(bg, TweenInfo.new(0.3), { BackgroundTransparency = 1 })
	fade:Play()
	fade.Completed:Wait()
	if gui.Parent then pcall(function() gui:Destroy() end) end
end

local hubSrc = fetchRaw("hub.lua")
if not hubSrc then
	warn("[Yuri Hub V8] Nao foi possivel baixar hub.lua")
	return
end

local hubFn = compileSource(hubSrc, "@Yuri-hub-v8/hub.lua")
if not hubFn then return end

hubFn({
	device = detectDevice(),
	author = AUTHOR,
	iconAssetId = ICON_ASSET_ID,
})

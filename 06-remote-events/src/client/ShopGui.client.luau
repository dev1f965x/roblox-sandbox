-- Shows a button that asks the server for a speed boost and displays the server's answer.

local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local MESSAGE_SECONDS = 2

local player = Players.LocalPlayer
local remotes = ReplicatedStorage:WaitForChild("Remotes")
local buySpeedBoost = remotes:WaitForChild("BuySpeedBoost") :: RemoteEvent

local loaded, result = pcall(function()
	return LocalizationService:GetTranslatorForPlayerAsync(player)
end)
if not loaded then
	warn(`Failed to load translations: {result}`)
	return
end
local translator: Translator = result

local function getText(key: string, args: { [string]: any }?): string
	local success, text = pcall(function()
		return translator:FormatByKey(key, args or {})
	end)
	if success then
		return text
	end
	warn(`Missing localization key "{key}": {text}`)
	return key
end

-- The server sets the price; wait for it if this script runs first
local cost = buySpeedBoost:GetAttribute("Cost")
while cost == nil do
	buySpeedBoost:GetAttributeChangedSignal("Cost"):Wait()
	cost = buySpeedBoost:GetAttribute("Cost")
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ShopGui"
screenGui.ResetOnSpawn = false

local container = Instance.new("Frame")
container.AnchorPoint = Vector2.new(0.5, 1)
container.Position = UDim2.fromScale(0.5, 0.95)
container.Size = UDim2.fromScale(0.3, 0.15)
container.BackgroundTransparency = 1
container.Parent = screenGui

local layout = Instance.new("UIListLayout")
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.Padding = UDim.new(0, 8)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = container

-- AutoLocalize is off because the text is already translated by key
local button = Instance.new("TextButton")
button.AutoLocalize = false
button.LayoutOrder = 1
button.Size = UDim2.fromScale(1, 0.6)
button.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
button.TextColor3 = Color3.fromRGB(30, 30, 30)
button.TextScaled = true
button.Text = getText("Shop.BuySpeedBoost", { cost = cost })
button.Parent = container

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = button

local message = Instance.new("TextLabel")
message.AutoLocalize = false
message.LayoutOrder = 2
message.Size = UDim2.fromScale(1, 0.3)
message.BackgroundTransparency = 1
message.TextColor3 = Color3.fromRGB(255, 255, 255)
message.TextStrokeTransparency = 0.5
message.TextScaled = true
message.Text = ""
message.Parent = container

screenGui.Parent = player:WaitForChild("PlayerGui")

-- Only the newest message clears itself, so quick clicks do not erase each other early
local messageVersion = 0

local function showMessage(text: string)
	messageVersion += 1
	local version = messageVersion
	message.Text = text
	task.delay(MESSAGE_SECONDS, function()
		if messageVersion == version then
			message.Text = ""
		end
	end)
end

-- Activated covers mouse, touch, and gamepad
button.Activated:Connect(function()
	buySpeedBoost:FireServer()
end)

buySpeedBoost.OnClientEvent:Connect(function(purchaseResult: string)
	showMessage(getText(`Shop.{purchaseResult}`))
end)

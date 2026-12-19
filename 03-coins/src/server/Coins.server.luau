-- Spawns coins in a ring. Touching one awards a coin and hides it until it respawns.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local COIN_COUNT = 8
local RING_RADIUS = 16
local COIN_HEIGHT = 3
local COIN_SIZE = Vector3.new(0.4, 3, 3)
local COIN_VALUE = 1
local RESPAWN_SECONDS = 5

local function createCoin(index: number, parent: Instance): Part
	local angle = (index / COIN_COUNT) * math.pi * 2
	local position = Vector3.new(math.cos(angle) * RING_RADIUS, COIN_HEIGHT, math.sin(angle) * RING_RADIUS)

	local coin = Instance.new("Part")
	coin.Name = "Coin"
	coin.Shape = Enum.PartType.Cylinder
	coin.Size = COIN_SIZE
	coin.CFrame = CFrame.new(position)
	coin.Anchored = true
	coin.CanCollide = false
	coin.Color = Color3.fromRGB(255, 200, 0)
	coin.Material = Enum.Material.Neon
	coin.Parent = parent
	return coin
end

local function setCollected(coin: Part, collected: boolean)
	coin:SetAttribute("Collected", collected)
	coin.Transparency = if collected then 1 else 0
	coin.CanTouch = not collected
end

local function awardCoin(player: Player)
	local leaderstats = player:FindFirstChild("leaderstats")
	local coins = leaderstats and leaderstats:FindFirstChild("Coins")
	if coins and coins:IsA("IntValue") then
		coins.Value += COIN_VALUE
	end
end

local function onCoinTouched(coin: Part, hit: BasePart)
	if coin:GetAttribute("Collected") then
		return
	end

	local character = hit.Parent
	if not character then
		return
	end

	local player = Players:GetPlayerFromCharacter(character)
	if not player then
		return
	end

	setCollected(coin, true)
	awardCoin(player)
	task.delay(RESPAWN_SECONDS, setCollected, coin, false)
end

local coinsFolder = Instance.new("Folder")
coinsFolder.Name = "Coins"
coinsFolder.Parent = Workspace

for index = 1, COIN_COUNT do
	local coin = createCoin(index, coinsFolder)
	coin.Touched:Connect(function(hit: BasePart)
		onCoinTouched(coin, hit)
	end)
end

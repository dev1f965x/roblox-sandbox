-- Makes every part tagged "Coin" collectible. Touching one awards a coin and hides it until it respawns.

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")

local COIN_TAG = "Coin"
local COIN_VALUE = 1
local RESPAWN_SECONDS = 5

local function setCollected(coin: BasePart, collected: boolean)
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

local function onCoinTouched(coin: BasePart, hit: BasePart)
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

local function setupCoin(instance: Instance)
	if not instance:IsA("BasePart") then
		warn(`{instance:GetFullName()} is tagged "{COIN_TAG}" but is not a BasePart`)
		return
	end

	instance.Touched:Connect(function(hit: BasePart)
		onCoinTouched(instance, hit)
	end)
end

CollectionService:GetInstanceAddedSignal(COIN_TAG):Connect(setupCoin)

for _, instance in CollectionService:GetTagged(COIN_TAG) do
	setupCoin(instance)
end

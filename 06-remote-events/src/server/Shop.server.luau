-- Sells a temporary speed boost for coins. The server decides the price and whether a purchase is allowed.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local SPEED_BOOST_COST = 5
local BOOSTED_WALK_SPEED = 32
local BOOST_SECONDS = 10

local remotes = ReplicatedStorage:WaitForChild("Remotes")
local buySpeedBoost = remotes:WaitForChild("BuySpeedBoost") :: RemoteEvent

-- Attributes replicate, so the client can show the price without keeping its own copy
buySpeedBoost:SetAttribute("Cost", SPEED_BOOST_COST)

-- Players whose boost is still active
local boostedPlayers: { [Player]: boolean } = {}

local function getCoins(player: Player): IntValue?
	local leaderstats = player:FindFirstChild("leaderstats")
	local coins = leaderstats and leaderstats:FindFirstChild("Coins")
	if coins and coins:IsA("IntValue") then
		return coins
	end
	return nil
end

-- Any arguments the client sends are ignored: the client only asks, the server decides
local function onBuySpeedBoost(player: Player)
	if boostedPlayers[player] then
		buySpeedBoost:FireClient(player, "AlreadyBoosted")
		return
	end

	local coins = getCoins(player)
	if not coins or coins.Value < SPEED_BOOST_COST then
		buySpeedBoost:FireClient(player, "NotEnoughCoins")
		return
	end

	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not humanoid or humanoid.Health <= 0 then
		return
	end

	coins.Value -= SPEED_BOOST_COST
	boostedPlayers[player] = true

	local normalWalkSpeed = humanoid.WalkSpeed
	humanoid.WalkSpeed = BOOSTED_WALK_SPEED
	buySpeedBoost:FireClient(player, "Purchased")

	task.delay(BOOST_SECONDS, function()
		boostedPlayers[player] = nil
		-- The character may have respawned with a new humanoid in the meantime
		if humanoid.Parent then
			humanoid.WalkSpeed = normalWalkSpeed
		end
	end)
end

buySpeedBoost.OnServerEvent:Connect(onBuySpeedBoost)

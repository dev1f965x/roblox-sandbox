-- Sells a temporary speed boost for coins. The server decides whether a purchase is allowed.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local CoinBalance = require(script.Parent.CoinBalance)
local ShopConfig = require(ReplicatedStorage.Shared.ShopConfig)

local remotes = ReplicatedStorage:WaitForChild("Remotes")
local buySpeedBoost = remotes:WaitForChild("BuySpeedBoost") :: RemoteEvent

-- Players whose boost is still active
local boostedPlayers: { [Player]: boolean } = {}

-- Any arguments the client sends are ignored: the client only asks, the server decides
local function onBuySpeedBoost(player: Player)
	if boostedPlayers[player] then
		buySpeedBoost:FireClient(player, "AlreadyBoosted")
		return
	end

	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not humanoid or humanoid.Health <= 0 then
		return
	end

	if not CoinBalance.trySpend(player, ShopConfig.SPEED_BOOST_COST) then
		buySpeedBoost:FireClient(player, "NotEnoughCoins")
		return
	end

	boostedPlayers[player] = true

	local normalWalkSpeed = humanoid.WalkSpeed
	humanoid.WalkSpeed = ShopConfig.BOOSTED_WALK_SPEED
	buySpeedBoost:FireClient(player, "Purchased")

	task.delay(ShopConfig.BOOST_SECONDS, function()
		boostedPlayers[player] = nil
		-- The character may have respawned with a new humanoid in the meantime
		if humanoid.Parent then
			humanoid.WalkSpeed = normalWalkSpeed
		end
	end)
end

buySpeedBoost.OnServerEvent:Connect(onBuySpeedBoost)

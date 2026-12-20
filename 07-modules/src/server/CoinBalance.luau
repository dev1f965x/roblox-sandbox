-- Reads and changes a player's coin balance stored in leaderstats. Server only.

local CoinBalance = {}

local function findCoins(player: Player): IntValue?
	local leaderstats = player:FindFirstChild("leaderstats")
	local coins = leaderstats and leaderstats:FindFirstChild("Coins")
	if coins and coins:IsA("IntValue") then
		return coins
	end
	return nil
end

-- Returns nil while the player's data has not loaded yet
function CoinBalance.get(player: Player): number?
	local coins = findCoins(player)
	return if coins then coins.Value else nil
end

function CoinBalance.add(player: Player, amount: number)
	local coins = findCoins(player)
	if coins then
		coins.Value += amount
	end
end

-- Checks and deducts in one step, so no caller can charge without checking the balance
function CoinBalance.trySpend(player: Player, amount: number): boolean
	local coins = findCoins(player)
	if not coins or coins.Value < amount then
		return false
	end
	coins.Value -= amount
	return true
end

return CoinBalance

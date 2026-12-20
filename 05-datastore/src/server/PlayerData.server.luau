-- Creates leaderstats for every player and saves their coins with DataStoreService.

local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")

local coinStore = DataStoreService:GetDataStore("PlayerCoins_v1")

local MAX_ATTEMPTS = 3
local RETRY_DELAY_SECONDS = 1

-- Players whose data loaded successfully and still needs to be saved
local pendingSave: { [Player]: boolean } = {}

-- Number of saves still waiting for a DataStore response
local activeSaves = 0

local function getKey(player: Player): string
	return `Player_{player.UserId}`
end

local function retry(callback: () -> any): (boolean, any)
	local success, result
	for attempt = 1, MAX_ATTEMPTS do
		success, result = pcall(callback)
		if success then
			return true, result
		end
		if attempt < MAX_ATTEMPTS then
			task.wait(RETRY_DELAY_SECONDS)
		end
	end
	return false, result
end

local function onPlayerAdded(player: Player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"

	local coins = Instance.new("IntValue")
	coins.Name = "Coins"
	coins.Value = 0
	coins.Parent = leaderstats

	local success, result = retry(function()
		return coinStore:GetAsync(getKey(player))
	end)

	-- The player may have left while the data was loading
	if not player.Parent then
		return
	end

	if success then
		coins.Value = if typeof(result) == "number" then result else 0
		pendingSave[player] = true
	else
		warn(`Failed to load coins for {player.Name}, progress will not be saved: {result}`)
	end

	leaderstats.Parent = player
end

local function savePlayer(player: Player)
	if not pendingSave[player] then
		return
	end
	-- Clear first so PlayerRemoving and BindToClose never save the same player twice
	pendingSave[player] = nil

	local leaderstats = player:FindFirstChild("leaderstats")
	local coins = leaderstats and leaderstats:FindFirstChild("Coins")
	if not (coins and coins:IsA("IntValue")) then
		return
	end

	activeSaves += 1
	local value = coins.Value
	local success, result = retry(function()
		coinStore:SetAsync(getKey(player), value, { player.UserId })
	end)
	activeSaves -= 1

	if not success then
		warn(`Failed to save coins for {player.Name}: {result}`)
	end
end

local function onServerClosing()
	for _, player in Players:GetPlayers() do
		task.spawn(savePlayer, player)
	end

	-- Also waits for saves PlayerRemoving started before the server began closing
	while activeSaves > 0 do
		task.wait()
	end
end

Players.PlayerAdded:Connect(onPlayerAdded)
Players.PlayerRemoving:Connect(savePlayer)
game:BindToClose(onServerClosing)

-- Players who joined before this script ran (common in Studio play tests)
for _, player in Players:GetPlayers() do
	task.spawn(onPlayerAdded, player)
end

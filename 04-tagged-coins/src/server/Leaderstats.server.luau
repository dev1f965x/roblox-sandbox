-- Creates a leaderstats folder with a Coins value for every player.

local Players = game:GetService("Players")

local function onPlayerAdded(player: Player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"

	local coins = Instance.new("IntValue")
	coins.Name = "Coins"
	coins.Value = 0
	coins.Parent = leaderstats

	leaderstats.Parent = player
end

Players.PlayerAdded:Connect(onPlayerAdded)

-- Players who joined before this script ran (common in Studio play tests)
for _, player in Players:GetPlayers() do
	onPlayerAdded(player)
end

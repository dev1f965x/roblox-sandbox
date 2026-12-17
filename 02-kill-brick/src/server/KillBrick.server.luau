-- Spawns a kill brick that resets any character touching it.

local Workspace = game:GetService("Workspace")

local KILL_BRICK_SIZE = Vector3.new(8, 1, 8)
local KILL_BRICK_POSITION = Vector3.new(0, 0.5, -20)

local function createKillBrick(): Part
	local part = Instance.new("Part")
	part.Name = "KillBrick"
	part.Size = KILL_BRICK_SIZE
	part.Position = KILL_BRICK_POSITION
	part.Anchored = true
	part.Color = Color3.fromRGB(255, 0, 0)
	part.Material = Enum.Material.Neon
	part.Parent = Workspace
	return part
end

local function onTouched(hit: BasePart)
	local character = hit.Parent
	if not character then
		return
	end

	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if humanoid then
		humanoid.Health = 0
	end
end

local killBrick = createKillBrick()
killBrick.Touched:Connect(onTouched)

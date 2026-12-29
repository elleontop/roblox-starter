--!strict
-- Gives every player a Coins stat and pays them on a timer.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local coinsByPlayer: { [Player]: IntValue } = {}

local function onPlayerAdded(player: Player)
	if coinsByPlayer[player] then
		return
	end

	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"

	local coins = Instance.new("IntValue")
	coins.Name = "Coins"
	coins.Value = Config.StartingCoins
	coins.Parent = leaderstats

	leaderstats.Parent = player
	coinsByPlayer[player] = coins
end

Players.PlayerAdded:Connect(onPlayerAdded)
Players.PlayerRemoving:Connect(function(player)
	coinsByPlayer[player] = nil
end)

-- Catch anyone who joined before this script started.
for _, player in Players:GetPlayers() do
	onPlayerAdded(player)
end

while true do
	task.wait(Config.PayoutSeconds)
	for _, coins in coinsByPlayer do
		coins.Value += Config.CoinsPerPayout
	end
end

local GachData = require(game.ReplicatedStorage.GachaData)
local RollGEv = game.ReplicatedStorage.RollGEvent

local totalWeight = 0 

for _, v in ipairs(GachData.Loot) do 

	totalWeight = totalWeight + v.weight
	print(totalWeight)
end

game.Players.PlayerAdded:Connect(function(player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Parent = player
	leaderstats.Name = "leaderstats"

	local Gems = Instance.new("IntValue")
	Gems.Name = "Gems"
	Gems.Value = 1000
	Gems.Parent = leaderstats
	
	local rolls = Instance.new("IntValue")
	rolls.Name = "TotalRolls"
	rolls.Value = 0
	rolls.Parent = leaderstats
end)

RollGEv.OnServerEvent:Connect(function(player)
	
	local leaderstats = player:FindFirstChild("leaderstats")
	if leaderstats then 
		local gems = leaderstats:FindFirstChild("Gems")
		if gems and gems.Value >= GachData.CPR then
			gems.Value -= GachData.CPR
			player.leaderstats.TotalRolls.Value += 1 
			
			local ranNum = math.random() * totalWeight
			local chosenItem = nil 
			
			for _, v in ipairs(GachData.Loot) do
				ranNum = ranNum - v.weight

				if ranNum <= 0 then 
					chosenItem = v 
					break
				end
			end
			RollGEv:FireClient(player, chosenItem, 
				player.leaderstats.TotalRolls.Value)
		end
	end	
end)






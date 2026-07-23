local RollEvent = game.ReplicatedStorage.RollGEvent
local TxtButton = script.Parent

local frame = TxtButton.Parent
local itemDisplay = frame:WaitForChild("ItemDP")
local rollsDisplay = frame:WaitForChild("RDP")

TxtButton.MouseButton1Click:Connect(function()
	RollEvent:FireServer()
end)

RollEvent.OnClientEvent:Connect(function(chosenItem, TotalRolls)
	
	if chosenItem then 
		itemDisplay.Text = "You Got: " .. chosenItem.Name .. " (" .. chosenItem.Rarity.. ")"
		rollsDisplay.Text = "Total Rolls: " .. tostring(TotalRolls)
	end
	
end)


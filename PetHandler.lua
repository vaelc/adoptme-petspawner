lua

local RS = game:GetService("ReplicatedStorage")

local SpawnPet = RS:WaitForChild("SpawnPet")
local TradePet = RS:WaitForChild("TradePet")

local activePets = {}

SpawnPet.OnServerEvent:Connect(function(player, rarity, petName)
	local folder = RS.Pets:FindFirstChild(rarity)
	if not folder then return end

	local petModel = folder:FindFirstChild(petName)
	if not petModel then return end

	if activePets[player] then
		activePets[player]:Destroy()
	end

	local pet = petModel:Clone()
	pet.Parent = workspace
	pet:SetPrimaryPartCFrame(
		player.Character.HumanoidRootPart.CFrame * CFrame.new(3,0,0)
	)

	activePets[player] = pet
end)

TradePet.OnServerEvent:Connect(function(playerFrom, playerTo)
	local pet = activePets[playerFrom]
	if not pet then return end

	activePets[playerFrom] = nil
	pet:SetPrimaryPartCFrame(
		playerTo.Character.HumanoidRootPart.CFrame * CFrame.new(3,0,0)
	)
	activePets[playerTo] = pet
end)

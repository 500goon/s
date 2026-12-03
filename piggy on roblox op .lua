--[[
    Тhіs Fіle Ԝаѕ Dеоbfuѕсаtеԁ Ву LеaκD
    https://leakd.fr
]]

Vector3.new(-514, -8, -23)
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local v12

local function func()
	if v12 then
		return v12
	end

	local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")

	if not PlayerScripts then
		return nil
	end

	local PlayerModule = PlayerScripts:FindFirstChild("PlayerModule")

	if not PlayerModule then
		return nil
	end

	local ok, result = pcall(require, PlayerModule)

	if not ok or not result then
		return nil
	end

	local ok1, result1 = pcall(function()
		return result:GetControls()
	end)

	if not ok1 or not result1 then
		return nil
	end

	v12 = result1
	return v12
end

local flag = false
UserInputService.JumpRequest:Connect(function()
	flag = true
end)
local resultRef
local v1 = setmetatable({}, {__mode = "k"})

local function func1(arg1)
	if not arg1 then
		return nil
	end

	local Humanoid = arg1:FindFirstChildOfClass("Humanoid")

	if Humanoid then
		return Humanoid
	end

	for _, descendant in ipairs(arg1:GetDescendants()) do
		if descendant:IsA("Humanoid") then
			return descendant
		end
	end

	return nil
end

local function func2(character)
	if not character then
		return nil
	end

	if character:IsA("BasePart") then
		return character
	end

	local HumanoidRootPart = character:FindFirstChild("HumanoidRootPart")

	if HumanoidRootPart then
		return HumanoidRootPart
	end

	for _, descendant in ipairs(character:GetDescendants()) do
		if descendant.Name == "HumanoidRootPart" and descendant:IsA("BasePart") then
			return descendant
		end
	end

	local v1 = func1(character)

	if v1 and v1.RootPart then
		return v1.RootPart
	end

	for _, descendant1 in ipairs(character:GetDescendants()) do
		if descendant1:IsA("BasePart") then
			return descendant1
		end
	end

	return nil
end

local function func3(arg1)
	local tbl = {}

	if arg1:IsA("Model") then
		for _, descendant in pairs(arg1:GetDescendants()) do
			if descendant:IsA("BasePart") then
				table.insert(tbl, descendant)
			end
		end
	elseif arg1:IsA("BasePart") then
		table.insert(tbl, arg1)
	end

	return tbl
end

local function func4(simulationRadius)
	if sethiddenproperty then
		pcall(sethiddenproperty, LocalPlayer, "SimulationRadius", simulationRadius)
	else
		pcall(function()
			LocalPlayer.SimulationRadius = simulationRadius
		end)
	end
end

local function func5(arg1)
	if not arg1 or arg1.Anchored or not arg1.Parent then
		return
	end

	func4(math.huge)
	pcall(function()
		arg1:SetNetworkOwner(LocalPlayer)
	end)
	pcall(function() end)
	pcall(function() end)
	pcall(function() end)
	pcall(function() end)
end

local function func6(arg1)
	if not arg1 or arg1.Anchored or not arg1.Parent then
		return
	end

	func4(math.huge)
	pcall(function()
		arg1:SetNetworkOwner(LocalPlayer)
	end)
	pcall(function() end)
	pcall(function() end)
	pcall(function() end)
	pcall(function() end)
	pcall(function() end)
	pcall(function() end)
	pcall(function() end)
	pcall(function() end)
	pcall(function() end)
	pcall(function()
		arg1.CFrame = arg1.CFrame
	end)
	func4(math.huge)
	pcall(function()
		arg1:SetNetworkOwner(LocalPlayer)
	end)
	pcall(function() end)
	pcall(function() end)
	pcall(function() end)
	pcall(function() end)
end

local function func7(arg1)
	if not arg1 then
		return
	end
	for _, descendant in pairs(arg1:GetDescendants()) do
		if descendant:IsA("BasePart") then
			pcall(function()
				descendant.Anchored = false
			end)
		end
	end
end

local function func8(arg1)
	local tbl = {}

	if not arg1 then
		return tbl
	end

	for _, descendant in pairs(arg1:GetDescendants()) do
		if
			(descendant:IsA("Script") or descendant:IsA("LocalScript")) and not descendant.Disabled
		then
			pcall(function()
				descendant.Disabled = true
				table.insert(tbl, descendant)
			end)
		end
	end

	return tbl
end

local function func9(arg1)
	local v1 = func1(arg1)

	if not v1 then
		return
	end

	pcall(function()
		v1.PlatformStand = false
		v1.AutoRotate = true

		if v1.WalkSpeed == 0 then
			v1.WalkSpeed = 16
		end

		if v1.JumpPower == 0 then
			v1.JumpPower = 50
		end

		v1:ChangeState(Enum.HumanoidStateType.Running)
	end)
end

local function func10(arg1)
	if not arg1 then
		return nil
	end

	local v1 = func1(arg1)

	if v1 then
		return v1
	end

	for _, descendant in pairs(arg1:GetDescendants()) do
		if descendant:IsA("BasePart") and descendant.Name:lower():find("head") then
			return descendant
		end
	end

	return (func2(arg1))
end

local function func11(arg1)
	if not arg1 then
		return
	end
	for _, descendant in pairs(arg1:GetDescendants()) do
		if descendant:IsA("BasePart") then
			pcall(function()
				descendant.AssemblyLinearVelocity = Vector3.zero
				descendant.AssemblyAngularVelocity = Vector3.zero
			end)
		end
	end
end

local function func12(arg1)
	if not arg1 or arg1 == "" then
		return nil
	end

	local v1 = arg1:lower()

	for _, descendant in ipairs(Workspace:GetDescendants()) do
		if descendant:IsA("Model") and descendant.Name:lower() == v1 then
			if descendant:FindFirstChildOfClass("Humanoid") then
				return descendant
			end
		end
	end

	return nil
end

local function func13(arg1)
	local tbl = {}

	if not arg1 then
		return tbl
	end

	for _, descendant in pairs(arg1:GetDescendants()) do
		if descendant:IsA("BasePart") then
			tbl[descendant] = descendant.CanCollide
		end
	end

	return tbl
end

local function func14(arg1, arg2)
	if not arg1 then
		return
	end
	for _, descendant in pairs(arg1:GetDescendants()) do
		if descendant:IsA("BasePart") then
			if arg2 and arg2[descendant] == nil then
				arg2[descendant] = descendant.CanCollide
			end
			pcall(function()
				descendant.CanCollide = false
			end)
		end
	end
end

local function func15(arg1, arg2)
	if not arg1 then
		return
	end

	local flag = false

	if arg2 then
		for k, v1 in pairs(arg2) do
			if k and k.Parent then
				pcall(function()
					k.CanCollide = v1
				end)
				flag = true
			end
		end
	end

	if not flag then
		for _, descendant in pairs(arg1:GetDescendants()) do
			if descendant:IsA("BasePart") then
				pcall(function()
					descendant.CanCollide = true
				end)
			end
		end
	end
end

local function func16(arg1)
	local tbl = {}

	if not arg1 then
		return tbl
	end

	for _, descendant in pairs(arg1:GetDescendants()) do
		if descendant:IsA("BasePart") or descendant:IsA("Decal") then
			tbl[descendant] = descendant.Transparency
		end
	end

	return tbl
end

local function func17(arg1)
	if not arg1 then
		return
	end
	for _, descendant in pairs(arg1:GetDescendants()) do
		if descendant:IsA("BasePart") or descendant:IsA("Decal") then
			pcall(function()
				descendant.Transparency = 1
			end)
		end
	end
end

local function func18(arg1, arg2)
	if not arg1 then
		return
	end

	if not arg2 then
		return
	end

	for k, v1 in pairs(arg2) do
		if k and k.Parent then
			pcall(function()
				k.Transparency = v1
			end)
		end
	end
end

local tbl = {
	Unloading = false,
	Controlling = false,
	HideChar = true,
	RespawnEnabled = false,
	ViewActive = false,
	ClickSelect = false
}

tbl.CurrentNPC = nil
tbl.RealCharacter = nil
tbl.SavedCollision = {}
tbl.SavedTransparency = {}
tbl.SavedPosition = nil
tbl.SavedWalkSpeed = 16
tbl.SavedAutoRotate = true
tbl.SavedJumpPower = 50
tbl.CurrentDepth = 0.1
tbl.DisabledNPCScripts = {}
tbl.PreexistingMovers = {}
tbl.ControlCons = nil
tbl.ControlTpcon = nil
tbl.OwnershipReclaimThread = nil
tbl.NpcMissingCount = 0
tbl.LastOwnershipState = false
tbl.OwnershipLostNotified = false
tbl.DeathConnection = nil
tbl.InputBeganConn = nil
tbl.InputEndedConn = nil
tbl.ShiftHeld = false
tbl.AnimTrack = nil
tbl.ViewCon = nil
tbl.ClickSelectCon = nil
tbl.WSValue = 16
tbl.WSEditing = false
tbl.WSTarget = nil
tbl.WSOriginal = nil
tbl.WSCon = nil
tbl.WSTag = nil
tbl.NPCMapping = {}
tbl.NPCDiscoveryReady = false
tbl.GuiHidden = false
tbl.SavedPlayerGui = {}
tbl.SavedVignetteVisible = nil
tbl.StunNotified = false
tbl.BypassDoors = false
tbl.LastNonZeroWS = nil
tbl.NpcESP = false
tbl.PlayerESP = false
tbl.NpcEspHL = {}
tbl.PlayerEspHL = {}
local v13
local v14
local v15
local v8

local function func19(arg1)
	if not arg1 then
		return false
	end

	if tbl.Controlling and tbl.CurrentNPC == arg1 then
		return false
	end

	if Players:GetPlayerFromCharacter(arg1) then
		return true
	end

	local v1 = arg1.Name:lower()

	for _, player in ipairs(Players:GetPlayers()) do
		if v1 == player.Name:lower() then
			return true
		end
	end

	return false
end

local function func20()
	local GameRunning = ReplicatedStorage:FindFirstChild("GameRunning")

	if GameRunning and GameRunning:IsA("BoolValue") and GameRunning.Value then
		return true
	end

	if Workspace:FindFirstChild("LoadedMap") then
		return true
	end

	local GameFolder = Workspace:FindFirstChild("GameFolder")

	if GameFolder then
		local currentMap = GameFolder:GetAttribute("CurrentMap")
		if currentMap and currentMap ~= "None" and currentMap ~= "" then
			return true
		end
	end

	return false
end

local function func21()
	local Character = LocalPlayer.Character

	if not Character then
		return false
	end

	local Humanoid = Character:FindFirstChildOfClass("Humanoid")

	if Humanoid and Humanoid.Health <= 0 then
		return true
	end

	if Character.Name:lower():find("ghost") then
		return true
	end

	for _, descendant in ipairs(Character:GetDescendants()) do
		if descendant:IsA("StringValue") and descendant.Name:lower():find("ghost") then
			return true
		end
		if
			descendant:IsA("BoolValue")
				and descendant.Name:lower():find("ghost")
				and descendant.Value
		then
			return true
		end
	end

	local Team = LocalPlayer.Team

	if Team and Team.Name:lower():find("ghost") then
		return true
	end

	return false
end

local function func22(arg1)
	if not arg1 or arg1 == "" then
		return false
	end
	return arg1:match("^%d+$") ~= nil
end

local function func23(arg1)
	local v1 = arg1:find(" (use view npc first to see what npc this is)", 1, true)

	if v1 then
		return arg1:sub(1, v1 - 1)
	end

	return arg1
end

local function func24(arg1)
	if not arg1 then
		return nil, false
	end

	local Name = arg1.Name
	local v2 = v1[arg1]
	local v3 = func2(arg1)

	if not v2 then
		local tbl = {ogName = Name, lastSeen = Name, logged = false, seenUnanchored = false}
		v1[arg1] = tbl

		if v3 and not v3.Anchored then
			tbl.seenUnanchored = true
		end

		return tbl, true
	end

	if v3 and not v3.Anchored then
		v2.seenUnanchored = true
	end

	local v4 = Name ~= v2.lastSeen
	v2.lastSeen = Name
	local v5 = func22(v2.ogName)
	local v6 = func22(Name)

	if v4 and v5 and not v6 then
		v2.ogName = Name
		return v2, false, "upgraded"
	end

	if v4 and not v5 and not v6 then
		return v2, false, "renamed"
	end

	return v2, false
end

local function func25(arg1)
	if not arg1 then
		return ""
	end

	local v2 = v1[arg1]
	local ogName

	if v2 and v2.ogName then
		ogName = v2.ogName
	else
		ogName = arg1.Name
	end

	local v3 = func2(arg1)
	local v4 = v2 and v2.seenUnanchored and v3 and v3.Anchored
	local v5

	if func22(ogName) then
		v5 = ogName .. " (use view npc first to see what npc this is)"
	else
		v5 = ogName
	end

	if v4 then
		return v5 .. " (stunned)"
	end

	return v5
end

local function func26()
	local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

	if not PlayerGui then
		return nil
	end

	local MainMenu = PlayerGui:FindFirstChild("MainMenu")

	if not MainMenu then
		return nil
	end

	local Vignette = MainMenu:FindFirstChild("Vignette")

	if Vignette and Vignette:IsA("ImageLabel") then
		return Vignette
	end

	return nil
end

local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local tbl1 = {enabled = false, on = false, detectMethod = "Neon"}
tbl1.gui = nil
tbl1.shades = nil
tbl1.col = Color3.new(1, 0, 0)
tbl1.emotion = nil
tbl1.eyePart = nil
tbl1.eyeMode = nil
tbl1.lastEyeCheck = 0
tbl1.t = 0
tbl1.nextShade = 0
tbl1.cons = {}
local tbl2 = {targetCache = {}, lastScan = 0, pool = {}}
tbl2.targetContainer = nil
tbl2.states = {}

local tbl3 = {
	["family grief"] = {shadeGap = 1.4, blur = 6, sat = 0.9, bright = -0.18},
	["TIO's pawn"] = {shadeGap = 1, blur = 9, sat = 0.35, bright = -0.28},
	community = {shadeGap = 2.6, blur = 4, sat = 0.85, bright = -0.1},
	independence = {shadeGap = 5.2, blur = 2, sat = 0.95, bright = -0.14},
	loyalty = {shadeGap = 3.8, blur = 5, sat = 0.7, bright = -0.16},
	empathy = {shadeGap = 5.5, blur = 6, sat = 0.45, bright = -0.08},
	innocence = {shadeGap = 5, blur = 3, sat = 0.55, bright = -0.06},
	obsession = {shadeGap = 2.4, blur = 5, sat = 0.8, bright = -0.15}
}

local obsession = tbl3.obsession

local function func27()
	for _, v1 in ipairs({"VisionCC", "VisionBlur", "VisionBloom"}) do
		local v2 = Lighting:FindFirstChild(v1)
		if v2 then
			v2:Destroy()
		end
	end
end

local tbl4 = {"eye", "eyeball", "pupil", "iris", "gaze", "socket"}

local function func28(arg1, arg2)
	if not arg1 or not arg2 then
		return false
	end
	return
		math.abs(arg1.R - arg2.R) < 0.02
			and math.abs(arg1.G - arg2.G) < 0.02
			and math.abs(arg1.B - arg2.B) < 0.02
end

local function func29(arg1)
	if not arg1 then
		return nil
	end

	if arg1:IsA("BasePart") then
		return arg1.Color
	end

	if arg1:IsA("Decal") or arg1:IsA("Texture") then
		return arg1.Color3
	end

	if arg1:IsA("PointLight") or arg1:IsA("SpotLight") or arg1:IsA("SurfaceLight") then
		return arg1.Color
	end

	if arg1:IsA("ParticleEmitter") then
		return arg1.Color
	end

	if arg1:IsA("BillboardGui") or arg1:IsA("SurfaceGui") then
		local ImageLabel = arg1:FindFirstChildOfClass("ImageLabel")
		if ImageLabel then
			return ImageLabel.ImageColor3
		end
	end

	return nil
end

local function func30(arg1)
	if not arg1 then
		return false
	end

	for _, descendant in ipairs(arg1:GetDescendants()) do
		if descendant:IsA("BasePart") and descendant.Name:lower() == "eyepatch" then
			return true
		end
	end

	return false
end

local function func31(arg1)
	if not arg1 then
		return false
	end

	for _, descendant in ipairs(arg1:GetDescendants()) do
		if descendant:IsA("BasePart") and descendant.Name == "RobbyStraps" then
			return true
		end
	end

	return false
end

local function func32(arg1)
	if not arg1 then
		return nil, nil
	end

	local tbl = {}

	for _, descendant in ipairs(arg1:GetDescendants()) do
		local Name = descendant.Name
		local flag

		if Name then
			local v1 = Name:lower()
			local v2, v3, v4 = ipairs(tbl4)
			flag = false

			for _, v5 in v2, v3, v4 do
				if v1:find(v5, 1, true) then
					flag = true
					break
				end
			end
		else
			flag = false
		end

		if flag then
			table.insert(tbl, descendant)
		end
	end

	for _, v6 in ipairs(tbl) do
		local v7 = func29(v6)
		if v7 and not (v7.R < 0.1 and v7.G < 0.1 and v7.B < 0.1) then
			return v7, v6
		end
	end

	return nil, nil
end

local function func33(arg1)
	if not arg1 then
		return nil, nil
	end

	for _, descendant in ipairs(arg1:GetDescendants()) do
		if descendant:IsA("BasePart") and descendant.Material == Enum.Material.Neon then
			local Color = descendant.Color
			local v1

			if Color then
				v1 = Color.R < 0.1 and Color.G < 0.1 and Color.B < 0.1
			else
				v1 = false
			end

			if not v1 then
				return descendant.Color, descendant
			end
		end
	end

	return nil, nil
end

local function func34(arg1)
	if not arg1 then
		return nil, nil
	end

	if tbl1.detectMethod == "Keyword" then
		return func32(arg1)
	end

	return func33(arg1)
end

local function func35(arg1)
	if not arg1 then
		return nil
	end

	local v1, v2, v3 = Color3.toHSV(arg1)

	if v2 < 0.12 then
		if v3 > 0.7 then
			return "innocence"
		end
		return nil
	end

	local v4 = v1 * 360 % 360

	if v4 < 15 or v4 >= 345 then
		return "family grief"
	end

	if v4 < 45 then
		return "TIO's pawn"
	end

	if v4 < 70 then
		return "community"
	end

	if v4 < 160 then
		return "independence"
	end

	if v4 < 220 then
		return "loyalty"
	end

	if v4 < 280 then
		return "empathy"
	end

	return "obsession"
end

local function func36()
	if tbl.GuiHidden then
		return
	end

	tbl.SavedPlayerGui = {}
	local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

	if not PlayerGui then
		return
	end

	for _, descendant in ipairs(PlayerGui:GetDescendants()) do
		if
			descendant:IsA("ScreenGui")
				and descendant ~= tbl1.gui
				and descendant.Name ~= "VisionGui"
		then
			if tbl.SavedPlayerGui[descendant] == nil then
				tbl.SavedPlayerGui[descendant] = descendant.Enabled
			end
			pcall(function()
				descendant.Enabled = false
			end)
		end
	end

	tbl.GuiHidden = true
	local connection = PlayerGui.ChildAdded:Connect(function(child)
		if not tbl.GuiHidden then
			return
		end
		if child:IsA("ScreenGui") and child ~= tbl1.gui then
			if child.Name ~= "VisionGui" then
				if tbl.SavedPlayerGui[child] == nil then
					tbl.SavedPlayerGui[child] = child.Enabled
				end
				pcall(function()
					child.Enabled = false
				end)
			end
		end
	end)
	table.insert(tbl1.cons, connection)
end

local function func37()
	if not tbl.GuiHidden then
		return
	end

	for k, v1 in pairs(tbl.SavedPlayerGui) do
		if k and k.Parent then
			pcall(function()
				k.Enabled = v1
			end)
		end
	end

	tbl.SavedPlayerGui = {}
	tbl.GuiHidden = false
end

local function func38(character)
	if not character then
		return true
	end

	local Humanoid = character:FindFirstChildOfClass("Humanoid")

	if Humanoid and Humanoid.Health <= 0 then
		return true
	end

	if character.Name:lower():find("ghost", 1, true) then
		return true
	end

	local v1 = character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")

	if v1 and v1:IsA("BasePart") then
		return v1.Transparency >= 0.95
	end

	local HumanoidRootPart = character:FindFirstChild("HumanoidRootPart")

	if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
		return HumanoidRootPart.Transparency >= 0.95
	end

	return false
end

local function func39()
	local tbl1 = {}
	local CurrentNPC = tbl.CurrentNPC

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			local Character = player.Character
			if Character and Character.Parent then
				local Humanoid = Character:FindFirstChildOfClass("Humanoid")
				if Humanoid and Humanoid.Health > 0 then
					local v1 = Humanoid.RootPart or Character:FindFirstChild("HumanoidRootPart")
					if v1 then
						table.insert(tbl1, {root = v1, model = Character})
					end
				end
			end
		end
	end

	for _, child in ipairs(Workspace:GetChildren()) do
		if child:IsA("Model") and child ~= CurrentNPC then
			if not func19(child) then
				local flag

				if not child or not child:IsA("Model") then
					flag = false
				else
					local v2

					if child then
						v2 = child:FindFirstChildOfClass("Humanoid") ~= nil
					else
						v2 = false
					end

					if not v2 then
						flag = false
					elseif func19(child) then
						flag = false
					else
						flag = true
					end
				end

				if flag then
					local Humanoid1 = child:FindFirstChildOfClass("Humanoid")
					if Humanoid1 and Humanoid1.Health > 0 then
						local v3 = Humanoid1.RootPart or child:FindFirstChild("HumanoidRootPart")
						if v3 then
							table.insert(tbl1, {root = v3, model = child})
						end
					end
				end
			end
		end
	end

	return tbl1
end

local function func40(arg1)
	local v1 = tbl2.pool[arg1]

	if v1 then
		return v1
	end

	local frame = Instance.new("Frame")
	frame.Name = "Tgt" .. arg1
	frame.BackgroundTransparency = 1
	frame.BorderSizePixel = 2
	frame.BorderColor3 = tbl1.col
	frame.Visible = false
	frame.ZIndex = 4
	frame.Parent = tbl2.targetContainer
	tbl2.pool[arg1] = frame
	return frame
end

local function func41(arg1, arg2)
	local tbl = {}

	for _, descendant in ipairs(arg1:GetDescendants()) do
		if descendant:IsA("BasePart") then
			tbl[descendant] = true
			local v1 = arg2.boxes[descendant]

			if not v1 or not v1.Parent then
				local robbyVisionBox = Instance.new("SelectionBox")
				robbyVisionBox.Name = "RobbyVisionBox"
				robbyVisionBox.Adornee = descendant
				robbyVisionBox.Color3 = tbl1.col
				robbyVisionBox.SurfaceColor3 = tbl1.col
				robbyVisionBox.LineThickness = 0.02
				robbyVisionBox.SurfaceTransparency = 1
				robbyVisionBox.Visible = true
				robbyVisionBox.Parent = descendant
				arg2.boxes[descendant] = robbyVisionBox
			else
				v1.Color3 = tbl1.col
				v1.SurfaceColor3 = tbl1.col
			end
		end
	end

	for k, boxe in pairs(arg2.boxes) do
		if not tbl[k] or not k.Parent then
			if boxe and boxe.Parent then
				pcall(function()
					boxe:Destroy()
				end)
			end
			arg2.boxes[k] = nil
		end
	end
end

local function func42(arg1)
	if not arg1 then
		return
	end

	if arg1.hl and arg1.hl.Parent then
		pcall(function()
			arg1.hl:Destroy()
		end)
		arg1.hl = nil
	end

	if arg1.boxes then
		for _, boxe in pairs(arg1.boxes) do
			if boxe and boxe.Parent then
				pcall(function()
					boxe:Destroy()
				end)
			end
		end
		arg1.boxes = {}
	end
end

local function func43()
	local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

	if not PlayerGui then
		return
	end

	local VisionGui = PlayerGui:FindFirstChild("VisionGui")

	if VisionGui then
		VisionGui:Destroy()
	end

	local visionGui = Instance.new("ScreenGui")
	visionGui.Name = "VisionGui"
	visionGui.IgnoreGuiInset = true
	visionGui.ResetOnSpawn = false
	visionGui.DisplayOrder = 5000
	visionGui.Parent = PlayerGui
	local wash = Instance.new("Frame")
	wash.Name = "Wash"
	wash.Size = UDim2.fromScale(1, 1)
	wash.BackgroundColor3 = tbl1.col
	wash.BackgroundTransparency = 0.88
	wash.BorderSizePixel = 0
	wash.ZIndex = 1
	wash.Parent = visionGui

	local function func(name, position, size)
		local frame = Instance.new("Frame")
		frame.Name = name
		frame.Position = position
		frame.Size = size
		frame.BackgroundColor3 = Color3.new(0, 0, 0)
		frame.BorderSizePixel = 0
		frame.ZIndex = 3
		frame.Parent = visionGui
	end

	func("EdgeTop", UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0, 8))
	func("EdgeBottom", UDim2.new(0, 0, 1, -8), UDim2.new(1, 0, 0, 8))
	func("EdgeLeft", UDim2.new(0, 0, 0, 0), UDim2.new(0, 8, 1, 0))
	func("EdgeRight", UDim2.new(1, -8, 0, 0), UDim2.new(0, 8, 1, 0))
	local targets = Instance.new("Frame")
	targets.Name = "Targets"
	targets.Size = UDim2.fromScale(1, 1)
	targets.BackgroundTransparency = 1
	targets.ZIndex = 4
	targets.Parent = visionGui
	tbl2.targetContainer = targets
	tbl1.gui = visionGui
end

local function func44(arg1)
	tbl1.col = arg1 or Color3.fromRGB(235, 30, 30)
	tbl1.emotion = nil
	tbl1.on = true
	tbl2.targetCache = {}
	tbl2.lastScan = 0
	tbl2.pool = {}
	tbl2.states = {}
	func27()
	local visionCC = Instance.new("ColorCorrectionEffect")
	visionCC.Name = "VisionCC"
	visionCC.Brightness = -0.05
	visionCC.Contrast = 0.4
	visionCC.Saturation = 0.35
	visionCC.TintColor = Color3.new(
		math.clamp(tbl1.col.R * 0.35 + 0.5, 0, 1),
		math.clamp(tbl1.col.G * 0.35 + 0.5, 0, 1),
		math.clamp(tbl1.col.B * 0.35 + 0.5, 0, 1)
	)
	visionCC.Parent = Lighting
	local visionBloom = Instance.new("BloomEffect")
	visionBloom.Name = "VisionBloom"
	visionBloom.Intensity = 0.7
	visionBloom.Size = 22
	visionBloom.Threshold = 0.85
	visionBloom.Parent = Lighting
	func43()
	func36()
	local connection
	connection = RunService.RenderStepped:Connect(function(deltaTime)
		if not tbl1.on then
			if connection then
				connection:Disconnect()
			end
			return
		end

		local CurrentCamera = Workspace.CurrentCamera

		if not CurrentCamera then
			return
		end

		local Position = CurrentCamera.CFrame.Position
		local v1 = os.clock()

		if v1 - tbl2.lastScan > 0.3 then
			tbl2.lastScan = v1
			tbl2.targetCache = func39()
		end

		local num = 0
		local tbl = {}

		for _, v2 in ipairs(tbl2.targetCache) do
			local root = v2.root
			local model = v2.model

			if root and root.Parent and model and model.Parent then
				tbl[model] = true
				local v3 = func38(model)
				local v4 = tbl2.states[model]

				if not v4 then
					local robbyVisionHL = Instance.new("Highlight")
					robbyVisionHL.Name = "RobbyVisionHL"
					robbyVisionHL.FillColor = tbl1.col
					robbyVisionHL.OutlineColor = tbl1.col
					robbyVisionHL.FillTransparency = 1
					robbyVisionHL.OutlineTransparency = 1
					robbyVisionHL.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					robbyVisionHL.Enabled = false
					robbyVisionHL.Parent = model

					local tbl3 = {
						hl = robbyVisionHL,
						boxes = {},
						samplePos = root.Position,
						sampleTime = v1 - 0.11,
						alpha = 0,
						lastSync = 0
					}

					v4 = tbl3
					tbl2.states[model] = tbl3
				elseif v4.hl then
					v4.hl.FillColor = tbl1.col
					v4.hl.OutlineColor = tbl1.col
				end

				if v3 then
					if v4.hl then
						v4.hl.Enabled = false
					end
					for _, boxe in pairs(v4.boxes) do
						if boxe and boxe.Parent then
							boxe.Visible = false
						end
					end
				else
					if v1 - (v4.lastSync or 0) > 0.5 then
						func41(model, v4)
						v4.lastSync = v1
					end

					for _, boxe1 in pairs(v4.boxes) do
						if boxe1 and boxe1.Parent then
							boxe1.Visible = true
						end
					end

					local v5 = v1 - v4.sampleTime
					local num1 = 0

					if v5 >= 0.1 then
						num1 = (root.Position - v4.samplePos).Magnitude / v5
						v4.samplePos = root.Position
						v4.sampleTime = v1
					end

					local v6 = num1 > 2 and 1 or 0
					local v7 = v6 > v4.alpha
					v4.alpha =
						v4.alpha + (v6 - v4.alpha) * math.min(1, deltaTime * (v7 and 15 or 2.5))

					if v4.hl then
						if v4.alpha > 0.01 then
							v4.hl.Enabled = true
							v4.hl.FillTransparency = 1 - v4.alpha * 0.55
							v4.hl.OutlineTransparency = 1 - v4.alpha
						else
							v4.hl.Enabled = false
						end
					end

					local v8, v9 = CurrentCamera:WorldToViewportPoint(
						root.Position + Vector3.new(0, 2, 0)
					)

					if v9 then
						local v10 = Position - root.Position
						local v11 = math.clamp(900 / v10.Magnitude, 24, 120)
						local v12 = func40(num + 1)
						v12.BorderColor3 = tbl1.col
						v12.Position = UDim2.fromOffset(v8.X - v11 / 2, v8.Y - v11 / 2)
						v12.Size = UDim2.fromOffset(v11, v11)
						v12.Visible = true
						num = num + 1
					end
				end
			end
		end

		local v13 = num + 1
		local v14 = #tbl2.pool

		for i = tonumber(v13), v14 do
			tbl2.pool[i].Visible = false
		end

		for k, state in pairs(tbl2.states) do
			if not tbl[k] or not k.Parent then
				func42(state)
				tbl2.states[k] = nil
			end
		end
	end)
	table.insert(tbl1.cons, connection)
end

local function func45(backgroundColor3, text)
	local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

	if not PlayerGui then
		return
	end

	local VisionGui = PlayerGui:FindFirstChild("VisionGui")

	if VisionGui then
		VisionGui:Destroy()
	end

	local visionGui = Instance.new("ScreenGui")
	visionGui.Name = "VisionGui"
	visionGui.IgnoreGuiInset = true
	visionGui.ResetOnSpawn = false
	visionGui.DisplayOrder = 5000
	visionGui.Parent = PlayerGui
	local wash = Instance.new("Frame")
	wash.Name = "Wash"
	wash.Size = UDim2.fromScale(1, 1)
	wash.BackgroundColor3 = backgroundColor3
	wash.BackgroundTransparency = 0.93
	wash.BorderSizePixel = 0
	wash.ZIndex = 1
	wash.Parent = visionGui
	local topFade = Instance.new("Frame")
	topFade.Name = "TopFade"
	topFade.AnchorPoint = Vector2.new(0.5, 0)
	topFade.Position = UDim2.fromScale(0.5, 0)
	topFade.Size = UDim2.fromScale(1, 0.4)
	topFade.BackgroundColor3 = Color3.new(0, 0, 0)
	topFade.BorderSizePixel = 0
	topFade.ZIndex = 2
	topFade.Parent = visionGui
	local uiGradient = Instance.new("UIGradient")
	uiGradient.Rotation = 90
	uiGradient.Transparency = NumberSequence.new(
		{NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)}
	)
	uiGradient.Parent = topFade
	local v1 = topFade:Clone()
	v1.Name = "BotFade"
	v1.AnchorPoint = Vector2.new(0.5, 1)
	v1.Position = UDim2.fromScale(0.5, 1)
	v1.Parent = visionGui
	local UIGradient = v1:FindFirstChildOfClass("UIGradient")

	if UIGradient then
		UIGradient.Rotation = 270
	end

	if text and text ~= "" then
		local feel = Instance.new("TextLabel")
		feel.Name = "Feel"
		feel.Size = UDim2.new(0, 500, 0, 16)
		feel.Position = UDim2.new(0.5, -250, 1, -30)
		feel.BackgroundTransparency = 1
		feel.Text = text
		feel.TextColor3 = backgroundColor3
		feel.TextTransparency = 0.55
		feel.Font = Enum.Font.Code
		feel.TextSize = 11
		feel.TextXAlignment = Enum.TextXAlignment.Center
		feel.ZIndex = 3
		feel.Parent = visionGui
	end

	tbl1.gui = visionGui
end

local function func46()
	if not tbl1.gui then
		return
	end

	local bunnyHalfBlack = Instance.new("Frame")
	bunnyHalfBlack.Name = "BunnyHalfBlack"
	bunnyHalfBlack.Size = UDim2.fromScale(0.5, 1)
	bunnyHalfBlack.Position = UDim2.fromScale(0, 0)
	bunnyHalfBlack.BackgroundColor3 = Color3.new(0, 0, 0)
	bunnyHalfBlack.BackgroundTransparency = 0
	bunnyHalfBlack.BorderSizePixel = 0
	bunnyHalfBlack.ZIndex = 4
	bunnyHalfBlack.Parent = tbl1.gui
end

local function func47(parent, color)
	local RealCharacter = tbl.RealCharacter

	if not RealCharacter or not RealCharacter.Parent then
		RealCharacter = LocalPlayer.Character
	end

	if not RealCharacter or not RealCharacter.Parent then
		return nil, nil
	end

	local v1 = RealCharacter:Clone()

	if not v1 then
		return nil, nil
	end

	v1.Name = "hallucination"

	for _, descendant in ipairs(v1:GetDescendants()) do
		if descendant:IsA("BaseScript") or descendant:IsA("ModuleScript") then
			pcall(function()
				descendant:Destroy()
			end)
		elseif descendant:IsA("Humanoid") then
			pcall(function()
				descendant:Destroy()
			end)
		elseif descendant:IsA("Animator") then
			pcall(function()
				descendant:Destroy()
			end)
		elseif descendant:IsA("Animation") then
			pcall(function()
				descendant:Destroy()
			end)
		end
	end

	local tbl1 = {}

	for _, descendant1 in ipairs(v1:GetDescendants()) do
		if descendant1:IsA("BasePart") then
			descendant1.Anchored = true
			descendant1.CanCollide = false
			descendant1.CanQuery = false
			descendant1.CanTouch = false

			if descendant1.Name == "HumanoidRootPart" then
				descendant1.Transparency = 1
			elseif
				descendant1.Name == "Handle"
					and descendant1.Parent
					and descendant1.Parent:IsA("Accessory")
			then
				descendant1.Transparency = 1
			else
				descendant1.Transparency = 0
			end

			table.insert(tbl1, descendant1)
		elseif descendant1:IsA("Decal") or descendant1:IsA("Texture") then
			descendant1.Transparency = 0
			table.insert(tbl1, descendant1)
		end
	end

	local Head = v1:FindFirstChild("Head")

	if Head and Head:IsA("BasePart") then
		for _, v2 in ipairs({-0.22, 0.22}) do
			local eyeglow = Instance.new("Part")
			eyeglow.Name = "eyeglow"
			eyeglow.Shape = Enum.PartType.Ball
			eyeglow.Size = Vector3.new(0.22, 0.22, 0.12)
			eyeglow.Color = color
			eyeglow.Material = Enum.Material.Neon
			eyeglow.Transparency = 0
			eyeglow.Anchored = true
			eyeglow.CanCollide = false
			eyeglow.CanQuery = false
			eyeglow.CanTouch = false
			eyeglow.Parent = v1
			eyeglow.CFrame = Head.CFrame * CFrame.new(v2, 0.1, -0.5)
			table.insert(tbl1, eyeglow)
		end

		local pointLight = Instance.new("PointLight")
		pointLight.Color = color
		pointLight.Brightness = 3
		pointLight.Range = 6
		pointLight.Shadows = false
		pointLight.Parent = Head
	end

	local v3 =
		v1:FindFirstChild("HumanoidRootPart")
			or v1:FindFirstChild("UpperTorso")
			or v1:FindFirstChild("Torso")

	if not v3 then
		v3 = v1:FindFirstChild("Head")
		if not v3 then
			v1.Parent = parent
			return v1, tbl1
		end
	end

	v1.PrimaryPart = v3
	v1.Parent = parent
	return v1, tbl1
end

local function func48()
	if not tbl1.on then
		return
	end

	local CurrentCamera = Workspace.CurrentCamera

	if not CurrentCamera then
		return
	end

	if not tbl1.shades or not tbl1.shades.Parent then
		tbl1.shades = Instance.new("Folder")
		tbl1.shades.Name = "VisionShades"
		tbl1.shades.Parent = Workspace
	end

	local CFrame1 = CurrentCamera.CFrame
	local Position = CFrame1.Position
	local v1 = math.random() < 0.5 and -1 or 1
	local v2 = 14 + math.random() * 18
	local v3 = v1 * math.rad(35 + math.random() * 55)
	local vector3 = Vector3.new(CFrame1.LookVector.X, 0, CFrame1.LookVector.Z)

	if vector3.Magnitude < 0.01 then
		vector3 = Vector3.new(0, 0, -1)
	end

	local Unit = vector3.Unit
	local v4 = Position + CFrame.Angles(0, v3, 0) * Unit * v2
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	local tbl2 = {}

	if LocalPlayer.Character then
		table.insert(tbl2, LocalPlayer.Character)
	end

	if tbl.CurrentNPC then
		table.insert(tbl2, tbl.CurrentNPC)
	end

	if tbl.RealCharacter then
		table.insert(tbl2, tbl.RealCharacter)
	end

	if tbl1.shades then
		table.insert(tbl2, tbl1.shades)
	end

	raycastParams.FilterDescendantsInstances = tbl2
	local v5 = Workspace:Raycast(v4 + Vector3.new(0, 30, 0), Vector3.new(0, -200, 0), raycastParams)

	if v5 then
		v4 = Vector3.new(v4.X, v5.Position.Y + 3, v4.Z)
	end

	local v6 =
		CFrame.lookAt(v4, Vector3.new(Position.X, v4.Y, Position.Z))
			* CFrame.Angles(0, math.rad(math.random(-15, 15)), 0)
	local v7, v8 = func47(tbl1.shades, tbl1.col)

	if not v7 then
		return
	end

	pcall(function()
		v7:PivotTo(v6)
	end)

	for _, v9 in ipairs(v8) do
		TweenService:Create(v9, TweenInfo.new(0.45, Enum.EasingStyle.Sine), {Transparency = 0.15})
			:Play()
	end

	task.spawn(function()
		local num = 0
		while num < 1.6 and v7.Parent do
			task.wait(0.08 + math.random() * 0.06)
			num = num + 0.14

			if not v7.Parent then
				break
			end

			local v1 =
				CFrame.new(
					math.rad(math.random(-3, 3)) * 0.3,
					0,
					math.rad(math.random(-3, 3)) * 0.3
				)
					* CFrame.Angles(0, math.rad(math.random(-4, 4)), 0)
			pcall(function()
				v7:PivotTo(v6 * v1)
			end)
		end
	end)
	local v10 = 1.8 + math.random() * 2.2
	task.delay(
		v10,
		function()
			if not v7.Parent then
				return
			end

			for _, v1 in ipairs(v8) do
				if v1.Parent then
					TweenService:Create(
						v1,
						TweenInfo.new(0.6, Enum.EasingStyle.Sine),
						{Transparency = 1}
					)
						:Play()
				end
			end

			task.delay(
				0.7,
				function()
					if v7.Parent then
						v7:Destroy()
					end
				end
			)
		end
	)
end

function tbl1.stop()
	if not tbl1.on and not tbl1.gui then
		return
	end

	tbl1.on = false

	for _, con in ipairs(tbl1.cons) do
		pcall(function()
			con:Disconnect()
		end)
	end

	tbl1.cons = {}
	func27()
	local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

	if PlayerGui then
		local VisionGui = PlayerGui:FindFirstChild("VisionGui")
		if VisionGui then
			VisionGui:Destroy()
		end
	end

	tbl1.gui = nil

	if tbl1.shades then
		tbl1.shades:Destroy()
		tbl1.shades = nil
	end

	for _, state in pairs(tbl2.states) do
		func42(state)
	end

	tbl2.states = {}
	tbl2.targetCache = {}
	tbl2.pool = {}
	tbl2.targetContainer = nil
	tbl2.lastScan = 0
	tbl1.eyePart = nil
	tbl1.eyeMode = nil
	func37()
end

function tbl1.start()
	if tbl1.on then
		return
	end

	local CurrentNPC = tbl.CurrentNPC

	if not CurrentNPC then
		return
	end

	if not CurrentNPC.Parent then
		return
	end

	local v2 = v1[CurrentNPC]
	local v3 = (v2 and v2.ogName or CurrentNPC.Name or ""):lower()
	local v4 = v3:find("robby", 1, true) ~= nil
	local v5 = v3:find("bunny", 1, true) ~= nil or func30(CurrentNPC)
	local v6 = v3:find("zompiggy", 1, true) ~= nil

	if func31(CurrentNPC) then
		func44(Color3.fromRGB(0, 220, 230))
		return
	end

	if v4 then
		func44()
		return
	end

	local color
	local v7
	local flag2
	local flag = false
	local flag1 = false
	local v10

	if v6 then
		color = Color3.fromRGB(245, 245, 245)
		v7 = nil
		flag2 = false
		flag = true
		flag1 = true
	else
		local v8, v9 = func34(CurrentNPC)
		if v8 then
			color = v8
			v10 = v9
			flag = true
			v7 = func35(color)
			flag2 = v7 ~= nil
		end
	end

	if not flag and not v5 then
		return
	end

	color = color or Color3.fromRGB(20, 20, 20)
	tbl1.col = color
	tbl1.emotion = v7
	tbl1.eyePart = v10
	tbl1.eyeMode = tbl1.detectMethod
	tbl1.lastEyeCheck = os.clock()
	local v11 = v7 and tbl3[v7] or obsession
	func27()

	if flag and not flag1 then
		pcall(function()
			local visionCC = Instance.new("ColorCorrectionEffect")
			visionCC.Name = "VisionCC"
			visionCC.Brightness = v11.bright
			visionCC.Contrast = 0.25
			visionCC.Saturation = v11.sat
			visionCC.TintColor = Color3.new(
				math.clamp(color.R * 0.35 + 0.5, 0, 1),
				math.clamp(color.G * 0.25 + 0.4, 0, 1),
				math.clamp(color.B * 0.25 + 0.4, 0, 1)
			)
			visionCC.Parent = Lighting
			local visionBlur = Instance.new("BlurEffect")
			visionBlur.Name = "VisionBlur"
			visionBlur.Size = v11.blur
			visionBlur.Parent = Lighting
			local visionBloom = Instance.new("BloomEffect")
			visionBloom.Name = "VisionBloom"
			visionBloom.Intensity = 0.8
			visionBloom.Size = 20
			visionBloom.Threshold = 0.85
			visionBloom.Parent = Lighting
		end)
	end

	local v12

	if flag2 and v7 then
		v12 = v7
	end

	pcall(func45, color, v12)

	if v5 then
		pcall(func46)
	end

	pcall(func36)
	tbl1.on = true
	tbl1.t = 0
	tbl1.nextShade = os.clock() + 1.5 + math.random()
	local connection
	connection = RunService.Heartbeat:Connect(function(deltaTime)
		if not tbl1.on then
			if connection then
				connection:Disconnect()
			end
			return
		end

		tbl1.t = tbl1.t + deltaTime
		local VisionCC = Lighting:FindFirstChild("VisionCC")

		if VisionCC then
			local v1 = math.sin(tbl1.t * 2.1) * 0.04 + math.sin(tbl1.t * 5.7) * 0.02
			VisionCC.Brightness = v11.bright + v1
		end

		if tbl1.gui then
			local Wash = tbl1.gui:FindFirstChild("Wash")

			if Wash then
				Wash.BackgroundTransparency = 0.93 + math.sin(tbl1.t * 4.3) * 0.02
			end

			local Feel = tbl1.gui:FindFirstChild("Feel")

			if Feel then
				Feel.TextTransparency = 0.55 + math.sin(tbl1.t * 3.1) * 0.12
			end
		end

		local v2 = os.clock()

		if v2 >= tbl1.nextShade and flag then
			func48()
			tbl1.nextShade = v2 + v11.shadeGap + math.random() * 1.5
		end

		if v2 - tbl1.lastEyeCheck >= 2 then
			tbl1.lastEyeCheck = v2
			if tbl1.eyePart and tbl1.eyePart.Parent then
				local v3 = func29(tbl1.eyePart)
				if v3 and not func28(v3, tbl1.col) then
					local CurrentNPC = tbl.CurrentNPC
					if CurrentNPC and CurrentNPC.Parent then
						tbl1.stop()
						tbl1.start()
						return
					end
				end
			else
				local CurrentNPC1 = tbl.CurrentNPC
				if CurrentNPC1 and CurrentNPC1.Parent then
					local v4 = func34(CurrentNPC1)
					if v4 and not func28(v4, tbl1.col) then
						tbl1.stop()
						tbl1.start()
						return
					end
				end
			end
		end

		if not tbl.CurrentNPC or not tbl.CurrentNPC.Parent then
			tbl1.stop()
		end
	end)
	table.insert(tbl1.cons, connection)
end

task.spawn(function()
	local flag = false
	while not tbl.Unloading do
		task.wait(0.2)
		local v1 = tbl.Controlling and tbl.CurrentNPC ~= nil and tbl.CurrentNPC.Parent ~= nil

		if v1 and not flag then
			if tbl1.enabled then
				tbl1.start()
			end
		elseif not v1 and flag then
			if tbl1.on then
				tbl1.stop()
			end
		end

		flag = v1
	end
end)
task.spawn(function()
	while not tbl.Unloading do
		task.wait(0.5)

		if tbl.PlayerESP then
			for k, v1 in pairs(tbl.PlayerEspHL) do
				if not k or not k.Parent then
					if v1 and v1.Parent then
						pcall(function()
							v1:Destroy()
						end)
					end
					tbl.PlayerEspHL[k] = nil
				else
					local Humanoid = k:FindFirstChildOfClass("Humanoid")
					if Humanoid and Humanoid.Health <= 0 then
						if v1 and v1.Parent then
							pcall(function()
								v1:Destroy()
							end)
						end
						tbl.PlayerEspHL[k] = nil
					end
				end
			end
			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= LocalPlayer then
					local Character = player.Character
					if Character and Character.Parent then
						local Humanoid1 = Character:FindFirstChildOfClass("Humanoid")
						if Humanoid1 and Humanoid1.Health > 0 then
							local v2 = tbl.PlayerEspHL[Character]
							if not v2 or not v2.Parent then
								local tioEspPlayer = Instance.new("Highlight")
								tioEspPlayer.Name = "TIOEspPlayer"
								tioEspPlayer.FillColor = Color3.fromRGB(60, 120, 255)
								tioEspPlayer.OutlineColor = Color3.fromRGB(60, 120, 255)
								tioEspPlayer.FillTransparency = 0.55
								tioEspPlayer.OutlineTransparency = 0
								tioEspPlayer.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								tioEspPlayer.Parent = Character
								tbl.PlayerEspHL[Character] = tioEspPlayer
							end
						end
					end
				end
			end
		end

		if tbl.NpcESP then
			for k1, v3 in pairs(tbl.NpcEspHL) do
				if not k1 or not k1.Parent then
					if v3 and v3.Parent then
						pcall(function()
							v3:Destroy()
						end)
					end
					tbl.NpcEspHL[k1] = nil
				elseif tbl.Controlling and k1 == tbl.CurrentNPC then
					if v3 and v3.Parent then
						pcall(function()
							v3:Destroy()
						end)
					end
					tbl.NpcEspHL[k1] = nil
				else
					local Humanoid2 = k1:FindFirstChildOfClass("Humanoid")
					if Humanoid2 and Humanoid2.Health <= 0 then
						if v3 and v3.Parent then
							pcall(function()
								v3:Destroy()
							end)
						end
						tbl.NpcEspHL[k1] = nil
					end
				end
			end
			for _, descendant in ipairs(Workspace:GetDescendants()) do
				local v4 = descendant:IsA("Model")

				if v4 then
					if not descendant or not descendant:IsA("Model") then
						v4 = false
					else
						local v5

						if descendant then
							v5 = descendant:FindFirstChildOfClass("Humanoid") ~= nil
						else
							v5 = false
						end

						if not v5 then
							v4 = false
						elseif func19(descendant) then
							v4 = false
						else
							v4 = true
						end
					end
				end

				if v4 and not (tbl.Controlling and descendant == tbl.CurrentNPC) then
					local Humanoid3 = descendant:FindFirstChildOfClass("Humanoid")
					if Humanoid3 and Humanoid3.Health > 0 then
						local v6 = tbl.NpcEspHL[descendant]
						if not v6 or not v6.Parent then
							local tioEspNpc = Instance.new("Highlight")
							tioEspNpc.Name = "TIOEspNpc"
							tioEspNpc.FillColor = Color3.fromRGB(255, 60, 60)
							tioEspNpc.OutlineColor = Color3.fromRGB(255, 60, 60)
							tioEspNpc.FillTransparency = 0.55
							tioEspNpc.OutlineTransparency = 0
							tioEspNpc.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							tioEspNpc.Parent = descendant
							tbl.NpcEspHL[descendant] = tioEspNpc
						end
					end
				end
			end
		end
	end
end)
task.spawn(function()
	while not tbl.Unloading do
		task.wait(0.1)
		if tbl.BypassDoors and tbl.Controlling and tbl.CurrentNPC and tbl.CurrentNPC.Parent then
			local v1 = func1(tbl.CurrentNPC)
			if v1 then
				local WalkSpeed = v1.WalkSpeed
				if WalkSpeed and WalkSpeed > 0 then
					tbl.LastNonZeroWS = WalkSpeed
				elseif WalkSpeed == 0 and tbl.LastNonZeroWS and tbl.LastNonZeroWS > 0 then
					pcall(function()
						v1.WalkSpeed = tbl.LastNonZeroWS
					end)
				end
			end
		end
	end
end)
local tbl5 = {on = false}
tbl5.con = nil
tbl5.targetCache = {}
tbl5.lastScan = 0
tbl5.pool = {}
tbl5.targetContainer = nil
tbl5.states = {}
tbl5.color = Color3.fromRGB(0, 220, 230)

local function func49()
	local tbl1 = {}
	local CurrentNPC = tbl.CurrentNPC
	local RealCharacter = tbl.RealCharacter

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			local Character = player.Character
			if Character and Character.Parent and Character ~= RealCharacter then
				local Humanoid = Character:FindFirstChildOfClass("Humanoid")
				if Humanoid and Humanoid.Health > 0 then
					local v1 = Humanoid.RootPart or Character:FindFirstChild("HumanoidRootPart")
					if v1 then
						table.insert(tbl1, {root = v1, model = Character})
					end
				end
			end
		end
	end

	for _, child in ipairs(Workspace:GetChildren()) do
		if child:IsA("Model") and child ~= CurrentNPC and child ~= RealCharacter then
			if not func19(child) then
				local flag

				if not child or not child:IsA("Model") then
					flag = false
				else
					local v2

					if child then
						v2 = child:FindFirstChildOfClass("Humanoid") ~= nil
					else
						v2 = false
					end

					if not v2 then
						flag = false
					elseif func19(child) then
						flag = false
					else
						flag = true
					end
				end

				if flag then
					local Humanoid1 = child:FindFirstChildOfClass("Humanoid")
					if Humanoid1 and Humanoid1.Health > 0 then
						local v3 = Humanoid1.RootPart or child:FindFirstChild("HumanoidRootPart")
						if v3 then
							table.insert(tbl1, {root = v3, model = child})
						end
					end
				end
			end
		end
	end

	return tbl1
end

local function func50(arg1)
	if not arg1 then
		return
	end

	if arg1.hl and arg1.hl.Parent then
		pcall(function()
			arg1.hl:Destroy()
		end)
		arg1.hl = nil
	end

	if arg1.boxes then
		for _, boxe in pairs(arg1.boxes) do
			if boxe and boxe.Parent then
				pcall(function()
					boxe:Destroy()
				end)
			end
		end
		arg1.boxes = {}
	end
end

local function func51()
	local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

	if not PlayerGui then
		return
	end

	local StrapsGui = PlayerGui:FindFirstChild("StrapsGui")

	if StrapsGui then
		StrapsGui:Destroy()
	end

	local strapsGui = Instance.new("ScreenGui")
	strapsGui.Name = "StrapsGui"
	strapsGui.IgnoreGuiInset = true
	strapsGui.ResetOnSpawn = false
	strapsGui.DisplayOrder = 5001
	strapsGui.Parent = PlayerGui
	local targets = Instance.new("Frame")
	targets.Name = "Targets"
	targets.Size = UDim2.fromScale(1, 1)
	targets.BackgroundTransparency = 1
	targets.ZIndex = 4
	targets.Parent = strapsGui
	tbl5.targetContainer = targets
end

local function func52()
	if tbl5.on then
		return
	end

	tbl5.on = true
	tbl5.targetCache = {}
	tbl5.lastScan = 0
	tbl5.pool = {}
	tbl5.states = {}
	func51()

	if not tbl5.targetContainer then
		tbl5.on = false
		return
	end

	local connection
	connection = RunService.RenderStepped:Connect(function(deltaTime)
		if not tbl5.on then
			if connection then
				connection:Disconnect()
			end
			return
		end

		local CurrentCamera = Workspace.CurrentCamera

		if not CurrentCamera then
			return
		end

		local Position = CurrentCamera.CFrame.Position
		local v1 = os.clock()

		if v1 - tbl5.lastScan > 0.3 then
			tbl5.lastScan = v1
			tbl5.targetCache = func49()
		end

		local num = 0
		local tbl = {}

		for _, v2 in ipairs(tbl5.targetCache) do
			local root = v2.root
			local model = v2.model

			if root and root.Parent and model and model.Parent then
				tbl[model] = true
				local v3 = func38(model)
				local v4 = tbl5.states[model]

				if not v4 then
					local tioStrapsHL = Instance.new("Highlight")
					tioStrapsHL.Name = "TIOStrapsHL"
					tioStrapsHL.FillColor = tbl5.color
					tioStrapsHL.OutlineColor = tbl5.color
					tioStrapsHL.FillTransparency = 1
					tioStrapsHL.OutlineTransparency = 1
					tioStrapsHL.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					tioStrapsHL.Enabled = false
					tioStrapsHL.Parent = model

					local tbl1 = {
						hl = tioStrapsHL,
						boxes = {},
						samplePos = root.Position,
						sampleTime = v1 - 0.11,
						alpha = 0,
						lastSync = 0
					}

					v4 = tbl1
					tbl5.states[model] = tbl1
				end

				if v3 then
					if v4.hl then
						v4.hl.Enabled = false
					end
					for _, boxe in pairs(v4.boxes) do
						if boxe and boxe.Parent then
							boxe.Visible = false
						end
					end
				else
					if v1 - (v4.lastSync or 0) > 0.5 then
						local tbl2 = {}

						for _, descendant in ipairs(model:GetDescendants()) do
							if descendant:IsA("BasePart") then
								tbl2[descendant] = true
								local v5 = v4.boxes[descendant]

								if not v5 or not v5.Parent then
									local tioStrapsBox = Instance.new("SelectionBox")
									tioStrapsBox.Name = "TIOStrapsBox"
									tioStrapsBox.Adornee = descendant
									tioStrapsBox.Color3 = tbl5.color
									tioStrapsBox.SurfaceColor3 = tbl5.color
									tioStrapsBox.LineThickness = 0.02
									tioStrapsBox.SurfaceTransparency = 1
									tioStrapsBox.Visible = true
									tioStrapsBox.Parent = descendant
									v4.boxes[descendant] = tioStrapsBox
								end
							end
						end

						for k, boxe1 in pairs(v4.boxes) do
							if not tbl2[k] or not k.Parent then
								if boxe1 and boxe1.Parent then
									pcall(function()
										boxe1:Destroy()
									end)
								end
								v4.boxes[k] = nil
							end
						end

						v4.lastSync = v1
					end

					for _, boxe2 in pairs(v4.boxes) do
						if boxe2 and boxe2.Parent then
							boxe2.Visible = true
						end
					end

					local v6 = v1 - v4.sampleTime
					local num1 = 0

					if v6 >= 0.1 then
						num1 = (root.Position - v4.samplePos).Magnitude / v6
						v4.samplePos = root.Position
						v4.sampleTime = v1
					end

					local v7 = num1 > 2 and 1 or 0
					local v8 = v7 > v4.alpha
					v4.alpha =
						v4.alpha + (v7 - v4.alpha) * math.min(1, deltaTime * (v8 and 15 or 2.5))

					if v4.hl then
						if v4.alpha > 0.01 then
							v4.hl.Enabled = true
							v4.hl.FillTransparency = 1 - v4.alpha * 0.55
							v4.hl.OutlineTransparency = 1 - v4.alpha
						else
							v4.hl.Enabled = false
						end
					end

					local v9, v10 = CurrentCamera:WorldToViewportPoint(
						root.Position + Vector3.new(0, 2, 0)
					)

					if v10 then
						local v11 = Position - root.Position
						local v12 = math.clamp(900 / v11.Magnitude, 24, 120)
						local v13 = tbl5.pool[num + 1]

						if not v13 then
							local frame = Instance.new("Frame")
							v13 = frame
							frame.Name = "Tgt" .. num + 1
							frame.BackgroundTransparency = 1
							frame.BorderSizePixel = 2
							frame.BorderColor3 = tbl5.color
							frame.Visible = false
							frame.ZIndex = 4
							frame.Parent = tbl5.targetContainer
							tbl5.pool[num + 1] = frame
						end

						v13.Position = UDim2.fromOffset(v9.X - v12 / 2, v9.Y - v12 / 2)
						v13.Size = UDim2.fromOffset(v12, v12)
						v13.Visible = true
						num = num + 1
					end
				end
			end
		end

		local v14 = num + 1
		local v15 = #tbl5.pool

		for i = tonumber(v14), v15 do
			tbl5.pool[i].Visible = false
		end

		for k1, state in pairs(tbl5.states) do
			if not tbl[k1] or not k1.Parent then
				func50(state)
				tbl5.states[k1] = nil
			end
		end
	end)
	tbl5.con = connection
end

local function func53()
	if not tbl5.on then
		return
	end

	tbl5.on = false

	if tbl5.con then
		tbl5.con:Disconnect()
		tbl5.con = nil
	end

	for _, state in pairs(tbl5.states) do
		func50(state)
	end

	tbl5.states = {}
	tbl5.targetCache = {}
	tbl5.pool = {}
	tbl5.targetContainer = nil
	local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

	if PlayerGui then
		local StrapsGui = PlayerGui:FindFirstChild("StrapsGui")
		if StrapsGui then
			StrapsGui:Destroy()
		end
	end
end

task.spawn(function()
	while not tbl.Unloading do
		task.wait(0.3)
		local flag = false

		if tbl.Controlling and tbl.CurrentNPC and tbl.CurrentNPC.Parent then
			if func31(tbl.CurrentNPC) then
				flag = true
			end
		end

		if flag and not tbl5.on then
			func52()
		elseif not flag and tbl5.on then
			func53()
		end
	end
end)

local function func54()
	if tbl.AnimTrack then
		pcall(function()
			tbl.AnimTrack:Stop()
		end)
		tbl.AnimTrack = nil
	end
end

local function func55(arg1)
	func54()

	if not arg1 then
		return
	end

	local v1 = arg1 and arg1:FindFirstChildOfClass("Humanoid")
	local RigType

	if v1 then
		RigType = v1.RigType
	else
		RigType = nil
	end

	if RigType ~= Enum.HumanoidRigType.R15 then
		return
	end

	local Humanoid = arg1:FindFirstChildOfClass("Humanoid")

	if not Humanoid then
		return
	end

	local Animator = Humanoid:FindFirstChildOfClass("Animator")

	if not Animator then
		pcall(function()
			Animator = Instance.new("Animator")
			Animator.Parent = Humanoid
		end)
	end

	if not Animator then
		return
	end

	local animation = Instance.new("Animation")
	animation.AnimationId = "rbxassetid://507771019"
	local ok, result = pcall(function()
		return Animator:LoadAnimation(animation)
	end)

-- https://leakd.fr
	if ok and result then
		result.Priority = Enum.AnimationPriority.Action
		result.Looped = true
		pcall(function()
			result:Play(0, 0, 0)
		end)
		tbl.AnimTrack = result
	end
end

local function func56()
	local RealCharacter = tbl.RealCharacter

	if not RealCharacter or not RealCharacter.Parent then
		return
	end

	local v1 = func1(RealCharacter)

	if v1 then
		pcall(function()
			v1.PlatformStand = false
		end)
		pcall(function()
			v1.AutoRotate = tbl.SavedAutoRotate
		end)
		pcall(function()
			v1.WalkSpeed = tbl.SavedWalkSpeed
		end)
		pcall(function()
			v1.JumpPower = tbl.SavedJumpPower
		end)
		pcall(function()
			v1:ChangeState(Enum.HumanoidStateType.Running)
		end)
	end

	func15(RealCharacter, tbl.SavedCollision)
	func18(RealCharacter, tbl.SavedTransparency)
	tbl.SavedCollision = {}
	tbl.SavedTransparency = {}
end

local func58

local function func57(currentNPC)
	if tbl.Controlling then
		return
	end

	if not currentNPC or not currentNPC.Parent then
		return
	end

	if not func1(currentNPC) then
		if resultRef then
			pcall(function() end)
		end
		return
	end

	func7(currentNPC)
	func4(math.huge)
	local v1 = func12(LocalPlayer.Name) or LocalPlayer.Character

	if not v1 or not v1.Parent then
		if resultRef then
			pcall(function() end)
		end
		return
	end

	tbl.RealCharacter = v1
	tbl.SavedCollision = func13(v1)
	tbl.SavedTransparency = func16(v1)
	local v2 = v1:FindFirstChild("HumanoidRootPart") or func2(v1)
	tbl.SavedPosition = v2 and v2.CFrame or nil
	local v3 = func1(v1)

	if v3 then
		tbl.SavedWalkSpeed = v3.WalkSpeed
		tbl.SavedAutoRotate = v3.AutoRotate
		tbl.SavedJumpPower = v3.JumpPower
		pcall(function()
			v3.PlatformStand = true
		end)
		pcall(function()
			v3.AutoRotate = false
		end)
		pcall(function()
			v3.WalkSpeed = 0
		end)
		pcall(function()
			v3.JumpPower = 0
		end)
	end

	func14(v1, tbl.SavedCollision)
	func11(v1)

	if tbl.HideChar then
		func17(v1)
	end

	func55(v1)
	tbl.Controlling = true
	tbl.CurrentNPC = currentNPC
	tbl.NpcMissingCount = 0
	tbl.LastOwnershipState = false
	tbl.OwnershipLostNotified = false
	tbl.StunNotified = false
	tbl.CurrentDepth = tbl.RespawnEnabled and 9 or 0.1
	tbl.SavedVignetteVisible = nil
	tbl.LastNonZeroWS = nil
	local v4 = func26()

	if v4 then
		tbl.SavedVignetteVisible = v4.Visible
		pcall(function()
			v4.Visible = false
		end)
	end

	func7(currentNPC)
	tbl.DisabledNPCScripts = func8(currentNPC)
	func9(currentNPC)
	local v5 = func1(currentNPC)

	if v5 and v5.WalkSpeed > 0 then
		tbl.LastNonZeroWS = v5.WalkSpeed
	end

	tbl.PreexistingMovers = {}
	pcall(function()
		for _, descendant in pairs(currentNPC:GetDescendants()) do
			if
				descendant:IsA("BodyVelocity")
					or descendant:IsA("BodyForce")
					or descendant:IsA("BodyThrust")
					or descendant:IsA("BodyGyro")
					or descendant:IsA("AlignPosition")
					or descendant:IsA("AlignOrientation")
					or descendant:IsA("LinearVelocity")
					or descendant:IsA("VectorVelocity")
			then
				tbl.PreexistingMovers[descendant] = true
			end
		end
	end)
	pcall(function()
		LocalPlayer.Character = currentNPC
	end)
	local v6 = func10(currentNPC)

	if v6 then
		pcall(function()
			Workspace.CurrentCamera.CameraSubject = v6
		end)
	end

	local tbl1 = {}
	tbl.OwnershipReclaimThread = tbl1
	task.spawn(function()
		while tbl.Controlling and tbl.OwnershipReclaimThread == tbl1 do
			local v1 = func2(currentNPC)
			if not v1 or not v1.Parent or v1.Anchored then
				task.wait(0.1)
			else
				local huge = math.huge

				if sethiddenproperty then
					pcall(sethiddenproperty, LocalPlayer, "SimulationRadius", huge)
				else
					pcall(function()
						LocalPlayer.SimulationRadius = huge
					end)
				end

				pcall(function()
					v1:SetNetworkOwner(LocalPlayer)
				end)
				pcall(function() end)
				pcall(function() end)
				local num = 1
				pcall(function()
					num = v1.ReceiveAge
				end)

				if num ~= 0 then
					func6(v1)
				end

				task.wait(0.05)
			end
		end
	end)
	task.spawn(function()
		local v1 = func2(currentNPC)

		if not v1 then
			return
		end

		func4(math.huge)

		for _ = 1, 30 do
			if not tbl.Controlling then
				return
			end

			func6(v1)
			task.wait(0.05)
			local huge = math.huge

			if sethiddenproperty then
				pcall(sethiddenproperty, LocalPlayer, "SimulationRadius", huge)
			else
				pcall(function()
					LocalPlayer.SimulationRadius = huge
				end)
			end

			local num = 1
			pcall(function()
				num = v1.ReceiveAge
			end)

			if num == 0 then
				tbl.LastOwnershipState = true
				break
			end
		end
	end)

	if tbl.DeathConnection then
		tbl.DeathConnection:Disconnect()
		tbl.DeathConnection = nil
	end

	if v3 then
		tbl.DeathConnection = v3.Died:Connect(function()
			if tbl.Controlling then
				func58()
			end
		end)
	end

	local num = 0.01

	if tbl.ControlCons then
		tbl.ControlCons:Disconnect()
	end

	tbl.ControlCons = RunService.PreSimulation:Connect(function()
		if tbl.Unloading then
			return
		end

		if not tbl.Controlling then
			return
		end

		func4(math.huge)
		local Character = LocalPlayer.Character

		if Character ~= currentNPC then
			if currentNPC and currentNPC.Parent then
				pcall(function()
					LocalPlayer.Character = currentNPC
				end)
				pcall(function()
					Workspace.CurrentCamera.CameraSubject = func10(currentNPC)
				end)
				Character = currentNPC
			end
		end

		if not Character then
			return
		end

		local v1 = func1(Character)
		local v2 = v1 and (v1.RootPart or func2(Character))

		if not v1 or not v2 then
			return
		end

		func5(v2)
		local num1 = 1
		pcall(function()
			num1 = v2.ReceiveAge
		end)
		local v3 = num1 == 0

		if tbl.LastOwnershipState == true and v3 == false then
			tbl.LastOwnershipState = false
			if not tbl.OwnershipLostNotified then
				tbl.OwnershipLostNotified = true
				if resultRef then
					pcall(function() end)
				end
			end
		elseif tbl.LastOwnershipState == false and v3 == true then
			tbl.LastOwnershipState = true

			if tbl.OwnershipLostNotified then
				if resultRef then
					pcall(function() end)
				end
			end

			tbl.OwnershipLostNotified = false
		end

		local v4 = func()
		local zero = Vector3.zero
		local v5, v6, v7, v8, v9, CFrame1, vector3, vector31, v10, pcallRef, str, str1, num2

		if v4 then
			local ok, result = pcall(function()
				return v4:GetMoveVector()
			end)

			if ok and result then
				zero = result
			end

			if v4 then
				v5 = v1.FloorMaterial ~= Enum.Material.Air
				v6 = UserInputService:GetFocusedTextBox() ~= nil
				v7 = not v6 and (math.abs(zero.X) > 0.05 or math.abs(zero.Z) > 0.05)
				v8 = not v6 and (UserInputService:IsKeyDown(Enum.KeyCode.Space) or flag)
				flag = false
				v9 =
					v2:FindFirstChildOfClass("BodyVelocity")
						or v2:FindFirstChildOfClass("BodyGyro")
						or v2:FindFirstChildOfClass("BodyPosition")
						or v2:FindFirstChildOfClass("AlignPosition")
						or v2:FindFirstChildOfClass("LinearVelocity")
						or v2:FindFirstChildOfClass("VectorVelocity")

				if v7 then
					CFrame1 = Workspace.CurrentCamera.CFrame
					vector3 = Vector3.new(CFrame1.LookVector.X, 0, CFrame1.LookVector.Z)
					vector31 = Vector3.new(CFrame1.RightVector.X, 0, CFrame1.RightVector.Z)

					if vector3.Magnitude > 0.01 then
						vector3 = vector3.Unit
					end

					if vector31.Magnitude > 0.01 then
						vector31 = vector31.Unit
					end

					v10 = vector3 * -zero.Z + vector31 * zero.X

					if v10.Magnitude > 1 then
						v10 = v10.Unit
					end

					pcall(function()
						v1:Move(v10, false)

						if not v5 and not v9 then
							local v3 = v1.WalkSpeed > 0 and v1.WalkSpeed or 0
							v2.AssemblyLinearVelocity = Vector3.new(
								v10.X * v3,
								v2.AssemblyLinearVelocity.Y,
								v10.Z * v3
							)
						end

						if v8 and v5 then
							v1.Jump = true
						end
					end)
				else
					pcall(function()
						v1:MoveTo(v2.Position)
						v1:Move(Vector3.zero, false)

						if not v9 then
							local AssemblyLinearVelocity = v2.AssemblyLinearVelocity
							if
								math.abs(AssemblyLinearVelocity.X) > 0.25
									or math.abs(AssemblyLinearVelocity.Z) > 0.25
							then
								v2.AssemblyLinearVelocity = Vector3.new(
									0,
									AssemblyLinearVelocity.Y,
									0
								)
							end
						end
					end)
				end

				if v3 then
					pcallRef = pcall
					pcallRef(function()
						if v1.Health < v1.MaxHealth then
							v1.Health = v1.MaxHealth
						end
					end)
					pcallRef(function()
						if v5 then
							if v1.PlatformStand then
								v1.PlatformStand = false
							end

							if not v1.AutoRotate then
								v1.AutoRotate = true
							end

							local State = v1:GetState()

							if
								State == Enum.HumanoidStateType.Ragdoll
									or State == Enum.HumanoidStateType.Physics
							then
								v1:ChangeState(Enum.HumanoidStateType.Running)
							end
						elseif not v1.AutoRotate then
							v1.AutoRotate = true
						end
					end)

					if not v2.Anchored and v5 then
						pcall(function()
							v2.CFrame = v2.CFrame + Vector3.new(0, num, 0)
						end)
					end

					num = -num
				else
					pcall(function()
						if v1 and v1.Parent and v1.Health < v1.MaxHealth then
							v1.Health = v1.MaxHealth
						end
					end)
					func6(v2)
				end

				if not currentNPC or not currentNPC.Parent then
					tbl.NpcMissingCount = tbl.NpcMissingCount + 1
					if tbl.NpcMissingCount >= 60 then
						func58()
						str = "gone"
						str1 = "selected went missing"
						num2 = 3

						if resultRef then
							pcall(function()
								resultRef:Notify(
									{
										Title = tostring(str),
										Content = tostring(str1),
										Duration = num2 or 5,
										Icon = "info"
									}
								)
							end)
						end
					end
				else
					tbl.NpcMissingCount = 0
				end

				return
			end
		end

		if UserInputService:IsKeyDown(Enum.KeyCode.W) then
			zero = zero + Vector3.new(0, 0, -1)
		end

		if UserInputService:IsKeyDown(Enum.KeyCode.S) then
			zero = zero + Vector3.new(0, 0, 1)
		end

		if UserInputService:IsKeyDown(Enum.KeyCode.A) then
			zero = zero + Vector3.new(-1, 0, 0)
		end

		if UserInputService:IsKeyDown(Enum.KeyCode.D) then
			zero = zero + Vector3.new(1, 0, 0)
		end

		v5 = v1.FloorMaterial ~= Enum.Material.Air
		v6 = UserInputService:GetFocusedTextBox() ~= nil
		v7 = not v6 and (math.abs(zero.X) > 0.05 or math.abs(zero.Z) > 0.05)
		v8 = not v6 and (UserInputService:IsKeyDown(Enum.KeyCode.Space) or flag)
		flag = false
		v9 =
			v2:FindFirstChildOfClass("BodyVelocity")
				or v2:FindFirstChildOfClass("BodyGyro")
				or v2:FindFirstChildOfClass("BodyPosition")
				or v2:FindFirstChildOfClass("AlignPosition")
				or v2:FindFirstChildOfClass("LinearVelocity")
				or v2:FindFirstChildOfClass("VectorVelocity")

		if v7 then
			CFrame1 = Workspace.CurrentCamera.CFrame
			vector3 = Vector3.new(CFrame1.LookVector.X, 0, CFrame1.LookVector.Z)
			vector31 = Vector3.new(CFrame1.RightVector.X, 0, CFrame1.RightVector.Z)

			if vector3.Magnitude > 0.01 then
				vector3 = vector3.Unit
			end

			if vector31.Magnitude > 0.01 then
				vector31 = vector31.Unit
			end

			v10 = vector3 * -zero.Z + vector31 * zero.X

			if v10.Magnitude > 1 then
				v10 = v10.Unit
			end

			pcall(function()
				v1:Move(v10, false)

				if not v5 and not v9 then
					local v3 = v1.WalkSpeed > 0 and v1.WalkSpeed or 0
					v2.AssemblyLinearVelocity = Vector3.new(
						v10.X * v3,
						v2.AssemblyLinearVelocity.Y,
						v10.Z * v3
					)
				end

				if v8 and v5 then
					v1.Jump = true
				end
			end)
		else
			pcall(function()
				v1:MoveTo(v2.Position)
				v1:Move(Vector3.zero, false)

				if not v9 then
					local AssemblyLinearVelocity = v2.AssemblyLinearVelocity
					if
						math.abs(AssemblyLinearVelocity.X) > 0.25
							or math.abs(AssemblyLinearVelocity.Z) > 0.25
					then
						v2.AssemblyLinearVelocity = Vector3.new(0, AssemblyLinearVelocity.Y, 0)
					end
				end
			end)
		end

		if v3 then
			pcallRef = pcall
			pcallRef(function()
				if v1.Health < v1.MaxHealth then
					v1.Health = v1.MaxHealth
				end
			end)
			pcallRef(function()
				if v5 then
					if v1.PlatformStand then
						v1.PlatformStand = false
					end

					if not v1.AutoRotate then
						v1.AutoRotate = true
					end

					local State = v1:GetState()

					if
						State == Enum.HumanoidStateType.Ragdoll
							or State == Enum.HumanoidStateType.Physics
					then
						v1:ChangeState(Enum.HumanoidStateType.Running)
					end
				elseif not v1.AutoRotate then
					v1.AutoRotate = true
				end
			end)

			if not v2.Anchored and v5 then
				pcall(function()
					v2.CFrame = v2.CFrame + Vector3.new(0, num, 0)
				end)
			end

			num = -num
		else
			pcall(function()
				if v1 and v1.Parent and v1.Health < v1.MaxHealth then
					v1.Health = v1.MaxHealth
				end
			end)
			func6(v2)
		end

		if not currentNPC or not currentNPC.Parent then
			tbl.NpcMissingCount = tbl.NpcMissingCount + 1
			if tbl.NpcMissingCount >= 60 then
				func58()
				str = "gone"
				str1 = "selected went missing"
				num2 = 3

				if resultRef then
					pcall(function()
						resultRef:Notify(
							{
								Title = tostring(str),
								Content = tostring(str1),
								Duration = num2 or 5,
								Icon = "info"
							}
						)
					end)
				end
			end
		else
			tbl.NpcMissingCount = 0
		end
	end)

	if tbl.ControlTpcon then
		tbl.ControlTpcon:Disconnect()
	end

	tbl.ControlTpcon = RunService.Heartbeat:Connect(function()
		if tbl.Unloading then
			return
		end

		if not tbl.Controlling then
			return
		end

		func4(math.huge)
		local v1 = func26()

		if v1 then
			if tbl.SavedVignetteVisible == nil then
				tbl.SavedVignetteVisible = v1.Visible
			end
			if v1.Visible then
				pcall(function()
					v1.Visible = false
				end)
			end
		end

		if currentNPC and currentNPC.Parent then
			local v2 = func2(currentNPC)
			if v2 and not v2.Anchored then
				pcall(function()
					v2:SetNetworkOwner(LocalPlayer)
				end)
			end
		end

		if LocalPlayer.Character ~= currentNPC and currentNPC and currentNPC.Parent then
			pcall(function()
				LocalPlayer.Character = currentNPC
			end)
			pcall(function()
				Workspace.CurrentCamera.CameraSubject = func10(currentNPC)
			end)
		end

		local v3 = func2(currentNPC)

		if not v3 then
			return
		end

		if v3.Anchored then
			if not tbl.StunNotified then
				tbl.StunNotified = true
				local str = "stunned"
				local str1 = "npc became stunned/anchored please wait"
				local num = 4

				if resultRef then
					pcall(function()
						resultRef:Notify(
							{
								Title = tostring(str),
								Content = tostring(str1),
								Duration = num or 5,
								Icon = "info"
							}
						)
					end)
				end
			end
		elseif tbl.StunNotified then
			tbl.StunNotified = false
		end

		local RealCharacter = tbl.RealCharacter

		if RealCharacter and RealCharacter.Parent then
			for k in pairs(tbl.SavedCollision) do
				if k and k.Parent then
					pcall(function()
						k.CanCollide = false
					end)
				end
			end

			if tbl.HideChar then
				for _, descendant in ipairs(RealCharacter:GetDescendants()) do
					if descendant:IsA("BasePart") or descendant:IsA("Decal") then
						pcall(function()
							if descendant.Transparency ~= 1 then
								descendant.Transparency = 1
							end
						end)
					end
				end
			else
				for k1, v4 in pairs(tbl.SavedTransparency) do
					if k1 and k1.Parent then
						pcall(function()
							k1.Transparency = v4
						end)
					end
				end
			end

			local v5 = func1(RealCharacter)

			if v5 then
				pcall(function()
					if v5.Health < v5.MaxHealth then
						v5.Health = v5.MaxHealth
					end
				end)
			end

			local HumanoidRootPart = RealCharacter:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPart then
				local v6 = tbl.RespawnEnabled and 9 or tbl.CurrentDepth
				pcall(function()
					HumanoidRootPart.CFrame = CFrame.new(
						v3.Position.X,
						v3.Position.Y - v6,
						v3.Position.Z
					)
					HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero
					HumanoidRootPart.AssemblyAngularVelocity = Vector3.zero
				end)
			end
		end
	end)
	local str = "takeover"
	local v7 = string.format("now on %s", currentNPC.Name)
	local num1 = 3

	if resultRef then
		pcall(function()
			resultRef:Notify(
				{Title = tostring(str), Content = tostring(v7), Duration = num1 or 5, Icon = "info"}
			)
		end)
	end
end

function func58()
	if not tbl.Controlling then
		return
	end

	tbl.Controlling = false

	if tbl.ControlCons then
		tbl.ControlCons:Disconnect()
		tbl.ControlCons = nil
	end

	if tbl.ControlTpcon then
		tbl.ControlTpcon:Disconnect()
		tbl.ControlTpcon = nil
	end

	if tbl.DeathConnection then
		tbl.DeathConnection:Disconnect()
		tbl.DeathConnection = nil
	end

	if tbl1.on then
		tbl1.stop()
	end

	if tbl5.on then
		func53()
	end

	if tbl.SavedVignetteVisible ~= nil then
		local v1 = func26()
		if v1 then
			pcall(function()
				v1.Visible = tbl.SavedVignetteVisible
			end)
		end
	end

	tbl.SavedVignetteVisible = nil
	tbl.OwnershipReclaimThread = nil
	tbl.NpcMissingCount = 0
	tbl.LastOwnershipState = false
	tbl.OwnershipLostNotified = false
	tbl.StunNotified = false
	tbl.LastNonZeroWS = nil

	for _, disabledNPCScript in pairs(tbl.DisabledNPCScripts) do
		pcall(function()
			if disabledNPCScript and disabledNPCScript.Parent then
				disabledNPCScript.Disabled = false
			end
		end)
	end

	tbl.DisabledNPCScripts = {}
	func54()
	local CurrentNPC = tbl.CurrentNPC

	if CurrentNPC and CurrentNPC.Parent then
		local v2 = func1(CurrentNPC)

		if v2 then
			pcall(function()
				v2.PlatformStand = true
				v2.AutoRotate = false
			end)
		end

		for _, v3 in pairs((func3(CurrentNPC))) do
			pcall(function()
				v3.AssemblyLinearVelocity = Vector3.zero
				v3.AssemblyAngularVelocity = Vector3.zero
			end)
		end

		task.delay(
			0.5,
			function()
				if CurrentNPC and CurrentNPC.Parent and v2 then
					pcall(function()
						v2.PlatformStand = false
						v2.AutoRotate = true
						v2:ChangeState(Enum.HumanoidStateType.GettingUp)
					end)
				end
			end
		)
	end

	local RealCharacter = tbl.RealCharacter
	local SavedPosition = tbl.SavedPosition

	if RealCharacter and RealCharacter.Parent then
		local v4 = func1(RealCharacter)
		local v5 = RealCharacter:FindFirstChild("HumanoidRootPart") or func2(RealCharacter)
		func11(RealCharacter)
		func56()

		if SavedPosition and v5 then
			pcall(function()
				v5.CFrame = SavedPosition + Vector3.new(0, 2, 0)
			end)
		end

		func11(RealCharacter)
		pcall(function()
			LocalPlayer.Character = RealCharacter
		end)
		task.defer(function()
			pcall(function()
				if v4 and v4.Parent then
					Workspace.CurrentCamera.CameraSubject = v4
				elseif v5 and v5.Parent then
					Workspace.CurrentCamera.CameraSubject = v5
				end
			end)
		end)
	end

	tbl.RealCharacter = nil
	tbl.SavedPosition = nil
	tbl.CurrentNPC = nil
	tbl.CurrentDepth = 0.1
	tbl.SavedWalkSpeed = 16
	tbl.SavedAutoRotate = true
	tbl.SavedJumpPower = 50
	func4(math.huge)
end

local function func59(arg1)
	if not arg1 or not arg1.Parent then
		local str = "peek"
		local str1 = "no npc to view"
		local num = 3

		if resultRef then
			pcall(function()
				resultRef:Notify(
					{
						Title = tostring(str),
						Content = tostring(str1),
						Duration = num or 5,
						Icon = "info"
					}
				)
			end)
		end

		return
	end

	if tbl.ViewCon then
		tbl.ViewCon:Disconnect()
		tbl.ViewCon = nil
	end

	tbl.ViewActive = true
	local v1 = func10(arg1)

	if v1 then
		pcall(function()
			Workspace.CurrentCamera.CameraSubject = v1
		end)
	end

	tbl.ViewCon = RunService.Heartbeat:Connect(function()
		if not tbl.ViewActive then
			return
		end

		if not arg1 or not arg1.Parent then
			if tbl.ViewCon then
				tbl.ViewCon:Disconnect()
				tbl.ViewCon = nil
			end

			tbl.ViewActive = false
			return
		end

		local v1 = func10(arg1)

		if v1 then
			pcall(function()
				if Workspace.CurrentCamera.CameraSubject ~= v1 then
					Workspace.CurrentCamera.CameraSubject = v1
				end
			end)
		end
	end)
end

local function func60()
	tbl.ViewActive = false

	if tbl.ViewCon then
		tbl.ViewCon:Disconnect()
		tbl.ViewCon = nil
	end

	local v1 = tbl.RealCharacter or func12(LocalPlayer.Name) or LocalPlayer.Character

	if v1 and v1.Parent then
		local v2 = func1(v1)
		local v3 = v1:FindFirstChild("HumanoidRootPart") or func2(v1)

		if v2 then
			Workspace.CurrentCamera.CameraSubject = v2
		elseif v3 then
			Workspace.CurrentCamera.CameraSubject = v3
		end
	end
end

local function func61(arg1)
	if not arg1 then
		return
	end

	if not func20() then
		if resultRef then
			pcall(function() end)
		end
		return
	end

	if not tbl.RespawnEnabled then
		if not func21() then
			local Character = LocalPlayer.Character
			local v1 = Character and Character:FindFirstChildOfClass("Humanoid")

			if v1 then
				pcall(function()
					v1.Health = 0
				end)
			end

			local str = "takeover"
			local str1 = "become a ghost first"
			local num = 6

			if resultRef then
				pcall(function()
					resultRef:Notify(
						{
							Title = tostring(str),
							Content = tostring(str1),
							Duration = num or 5,
							Icon = "info"
						}
					)
				end)
			end

			return
		end
	end

	func57(arg1)
end

local function func62(arg1)
	if not arg1 then
		if resultRef then
			pcall(function() end)
		end
		return
	end

	if not func20() then
		if resultRef then
			pcall(function() end)
		end
		return
	end

	if not tbl.RespawnEnabled and not func21() then
		local str = "kill"
		local str1 = "become a ghost first"
		local num = 5

		if resultRef then
			pcall(function()
				resultRef:Notify(
					{
						Title = tostring(str),
						Content = tostring(str1),
						Duration = num or 5,
						Icon = "info"
					}
				)
			end)
		end

		return
	end

	task.spawn(function()
		local CFrame1
		local v1 = func12(LocalPlayer.Name) or LocalPlayer.Character
		local v2 = v1 and (v1:FindFirstChild("HumanoidRootPart") or func2(v1))

		if v2 then
			CFrame1 = v2.CFrame
		end

		func57(arg1)
		local num = 0

		while not tbl.Controlling and num < 3 do
			task.wait(0.1)
			num = num + 0.1
		end

		if not tbl.Controlling then
			if resultRef then
				pcall(function() end)
			end
			return
		end

		local v3 = func2(arg1)

		if v3 then
			for _ = 1, 30 do
				if tbl.Controlling then
					func6(v3)
					task.wait(0.05)
					local huge = math.huge

					if sethiddenproperty then
						pcall(sethiddenproperty, LocalPlayer, "SimulationRadius", huge)
					else
						pcall(function()
							LocalPlayer.SimulationRadius = huge
						end)
					end

					local num1 = 1
					pcall(function()
						num1 = v3.ReceiveAge
					end)

					if num1 ~= 0 then
						continue
					end
				end
				break
			end
			pcall(function() end)
		end

		func58()
		task.wait(0.2)

		if CFrame1 and v1 and v1.Parent then
			local v4 = v1:FindFirstChild("HumanoidRootPart") or func2(v1)
			if v4 then
				pcall(function()
					v4.CFrame = CFrame1 + Vector3.new(0, 2, 0)
				end)
			end
		end

		local str = "kill"
		local str1 = "npc gone"
		local num2 = 3

		if resultRef then
			pcall(function()
				resultRef:Notify(
					{
						Title = tostring(str),
						Content = tostring(str1),
						Duration = num2 or 5,
						Icon = "info"
					}
				)
			end)
		end
	end)
end

local function func63(arg1)
	if not arg1 then
		if resultRef then
			pcall(function() end)
		end
		return
	end

	if not func20() then
		if resultRef then
			pcall(function() end)
		end
		return
	end

	if not tbl.RespawnEnabled and not func21() then
		if resultRef then
			pcall(function() end)
		end
		return
	end

	if tbl.Controlling then
		local str = "drag"
		local str1 = "release control first"
		local num = 3

		if resultRef then
			pcall(function()
				resultRef:Notify(
					{
						Title = tostring(str),
						Content = tostring(str1),
						Duration = num or 5,
						Icon = "info"
					}
				)
			end)
		end

		return
	end

	task.spawn(function()
		local v1 = func12(LocalPlayer.Name) or LocalPlayer.Character

		if not v1 or not v1.Parent then
			if resultRef then
				pcall(function() end)
			end
			return
		end

		local v2 = v1:FindFirstChild("HumanoidRootPart") or func2(v1)

		if not v2 then
			if resultRef then
				pcall(function() end)
			end
			return
		end

		local CFrame1 = v2.CFrame
		func57(arg1)
		local num = 0

		while not tbl.Controlling and num < 3 do
			task.wait(0.1)
			num = num + 0.1
		end

		if not tbl.Controlling then
			if resultRef then
				pcall(function() end)
			end
			return
		end

		local v3 = func2(arg1)

		if v3 then
			for _ = 1, 40 do
				if not tbl.Controlling then
					break
				end

				func6(v3)
				task.wait(0.05)
				local huge = math.huge

				if sethiddenproperty then
					pcall(sethiddenproperty, LocalPlayer, "SimulationRadius", huge)
				else
					pcall(function()
						LocalPlayer.SimulationRadius = huge
					end)
				end

				pcall(function() end)
			end
		end

		local v4 = v3

		if v3 then
			local num1 = 1
			pcall(function()
				num1 = v3.ReceiveAge
			end)
			v4 = num1 == 0
		end

		if v4 then
			local LookVector = CFrame1.LookVector
			local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)
			local Unit

			if vector3.Magnitude > 0.01 then
				Unit = vector3.Unit
			else
				Unit = Vector3.new(0, 0, -1)
			end

			local v5 = CFrame1.Position + Unit * 5
			local cFrame = CFrame.new(v5, CFrame1.Position)
			pcall(function()
				arg1:PivotTo(cFrame)
			end)
			pcall(function()
				local v1 = func2(arg1)
				if v1 then
					v1.CFrame = cFrame
				end
			end)
			task.wait(0.2)
		end

		func58()
		task.wait(0.2)

		if v1 and v1.Parent then
			local v6 = v1:FindFirstChild("HumanoidRootPart") or func2(v1)
			if v6 then
				pcall(function()
					v6.CFrame = CFrame1 + Vector3.new(0, 2, 0)
				end)
				func11(v1)
			end
		end

		local str = "drag"
		local v7 = string.format("brought %s", arg1.Name)
		local num2 = 3

		if resultRef then
			pcall(function()
				resultRef:Notify(
					{
						Title = tostring(str),
						Content = tostring(v7),
						Duration = num2 or 5,
						Icon = "info"
					}
				)
			end)
		end
	end)
end

local func65

local function func64(wsTarget)
	if tbl.WSEditing then
		func65()
	end

	if not wsTarget or not wsTarget.Parent then
		if resultRef then
			pcall(function() end)
		end
		return
	end

	if not func20() then
		if resultRef then
			pcall(function() end)
		end
		return
	end

	local v1 = func1(wsTarget)

	if not v1 then
		if resultRef then
			pcall(function() end)
		end
		return
	end

	tbl.WSEditing = true
	tbl.WSTarget = wsTarget
	tbl.WSOriginal = v1.WalkSpeed
	local tbl1 = {}
	tbl.WSTag = tbl1
	tbl.WSCon = RunService.Heartbeat:Connect(function()
		if tbl.Unloading then
			return
		end

		if tbl.WSTag ~= tbl1 then
			return
		end

		if not tbl.WSEditing then
			return
		end

		local WSTarget = tbl.WSTarget

		if not WSTarget or not WSTarget.Parent then
			func65()
			return
		end

		local v1 = func2(WSTarget)

		if not v1 or v1.Anchored then
			return
		end

		func4(math.huge)
		pcall(function()
			v1:SetNetworkOwner(LocalPlayer)
		end)
		pcall(function() end)
		pcall(function() end)
		local num = 1
		pcall(function()
			num = v1.ReceiveAge
		end)

		if num ~= 0 then
			func6(v1)
		end

		local v2 = tbl.RealCharacter or func12(LocalPlayer.Name) or LocalPlayer.Character

		if v2 and v2.Parent then
			local v3 = v2:FindFirstChild("HumanoidRootPart") or func2(v2)
			if v3 then
				pcall(function()
					v3.CFrame = CFrame.new(v1.Position + Vector3.new(0, 3, 0))
					v3.AssemblyLinearVelocity = Vector3.zero
					v3.AssemblyAngularVelocity = Vector3.zero
				end)
			end
		end

		pcall(function() end)
	end)
	local str = "tune"
	local v2 = string.format("editing %s", wsTarget.Name)
	local num = 3

	if resultRef then
		pcall(function()
			resultRef:Notify(
				{Title = tostring(str), Content = tostring(v2), Duration = num or 5, Icon = "info"}
			)
		end)
	end
end

function func65()
	if not tbl.WSEditing then
		return
	end

	tbl.WSEditing = false
	tbl.WSTag = nil

	if tbl.WSCon then
		tbl.WSCon:Disconnect()
		tbl.WSCon = nil
	end

	local WSTarget = tbl.WSTarget

	if WSTarget and WSTarget.Parent then
		local v1 = func1(WSTarget)
		if v1 and tbl.WSOriginal ~= nil then
			pcall(function()
				v1.WalkSpeed = tbl.WSOriginal
			end)
		end
	end

	tbl.WSTarget = nil
	tbl.WSOriginal = nil
end

local function func66()
	local CurrentCamera = Workspace.CurrentCamera
	local Mouse = LocalPlayer:GetMouse()
	local v1 = CurrentCamera:ViewportPointToRay(Mouse.X, Mouse.Y)
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	local tbl1 = {}

	if LocalPlayer.Character then
		table.insert(tbl1, LocalPlayer.Character)
	end

	if tbl.RealCharacter and tbl.RealCharacter ~= LocalPlayer.Character then
		table.insert(tbl1, tbl.RealCharacter)
	end

	raycastParams.FilterDescendantsInstances = tbl1
	local v2 = Workspace:Raycast(v1.Origin, v1.Direction * 5000, raycastParams)

	if v2 then
		return v2.Instance
	end

	return nil
end

local function func67(arg1)
	if not arg1 then
		return nil
	end

	local Parent = arg1.Parent

	while Parent and Parent ~= Workspace do
		if Parent:IsA("Model") then
			local flag

			if not Parent or not Parent:IsA("Model") then
				flag = false
			else
				local v1

				if Parent then
					v1 = Parent:FindFirstChildOfClass("Humanoid") ~= nil
				else
					v1 = false
				end

				if not v1 then
					flag = false
				elseif func19(Parent) then
					flag = false
				else
					flag = true
				end
			end

			if flag then
				local v2 = func2(Parent)
				if v2 and not v2.Anchored then
					return Parent
				end
			end
		end
		Parent = Parent.Parent
	end

	return nil
end

local function func68()
	local tbl1 = {}
	local tbl2 = {}
	local tbl3 = {}
	local v1 = tbl.Controlling and tbl.CurrentNPC or nil
	local v2 = v14
	local v3 = v15

	for _, descendant in ipairs(Workspace:GetDescendants()) do
		if descendant:IsA("Model") then
			local flag

			if not descendant or not descendant:IsA("Model") then
				flag = false
			else
				local v4

				if descendant then
					v4 = descendant:FindFirstChildOfClass("Humanoid") ~= nil
				else
					v4 = false
				end

				if not v4 then
					flag = false
				elseif func19(descendant) then
					flag = false
				else
					flag = true
				end
			end

			if flag then
				local v5 = func2(descendant)
				if v5 then
					local v6 = func24(descendant)
					local flag1 = false

					if not v5.Anchored then
						if v6 then
							v6.seenUnanchored = true
						end
						flag1 = true
					elseif v6 and v6.seenUnanchored then
						flag1 = true
					elseif v1 and descendant == v1 then
						flag1 = true
					elseif v2 and descendant == v2 then
						flag1 = true
					elseif v3 and v6 and v6.ogName == v3 then
						flag1 = true
					end

					if flag1 then
						if tbl.NPCDiscoveryReady then
							local _, v7, v8 = func24(descendant)
							if v7 then
								if resultRef then
									pcall(function() end)
								end
							elseif v8 == "upgraded" then
								local str = "npc renamed"
								local Name = descendant.Name
								local num = 3

								if resultRef then
									pcall(function()
										resultRef:Notify(
											{
												Title = tostring(str),
												Content = tostring(Name),
												Duration = num or 5,
												Icon = "info"
											}
										)
									end)
								end
							end
						end

						local v9 = func25(descendant)
						local v10 = v9
						local num1 = 1

						while tbl2[v9] do
							num1 = num1 + 1
							v9 = string.format("%s (%d)", v10, num1)
						end

						tbl2[v9] = true
						tbl3[v9] = descendant
						table.insert(tbl1, v9)
					end
				end
			end
		end
	end

	tbl.NPCMapping = tbl3

	if not tbl.NPCDiscoveryReady then
		tbl.NPCDiscoveryReady = true
	end

	table.sort(tbl1)
	return tbl1
end

local function func69(arg1)
	if not arg1 or arg1 == "" then
		return nil
	end

	if tbl.NPCMapping then
		local v1 = tbl.NPCMapping[arg1]
		if v1 and v1.Parent then
			return v1
		end
	end

	local v2 = func23(arg1)

	if v2:find(" (Stunned)", 1, true) then
		v2 = v2:gsub(" %(Stunned%)", "")
	end

	local v3 = v2:lower()

	for _, descendant in ipairs(Workspace:GetDescendants()) do
		if descendant:IsA("Model") and descendant.Name:lower() == v3 then
			local flag

			if not descendant or not descendant:IsA("Model") then
				flag = false
			else
				local v4

				if descendant then
					v4 = descendant:FindFirstChildOfClass("Humanoid") ~= nil
				else
					v4 = false
				end

				if not v4 then
					flag = false
				elseif func19(descendant) then
					flag = false
				else
					flag = true
				end
			end

			if flag then
				return descendant
			end
		end
	end

	return nil
end

local function func70()
	if tbl.ClickSelectCon then
		tbl.ClickSelectCon:Disconnect()
		tbl.ClickSelectCon = nil
	end

	if not tbl.ClickSelect then
		return
	end

	tbl.ClickSelectCon = UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed then
			return
		end

		if tbl.Unloading then
			return
		end

		if not tbl.ClickSelect then
			return
		end

		if
			input.UserInputType ~= Enum.UserInputType.MouseButton1
				and input.UserInputType ~= Enum.UserInputType.Touch
		then
			return
		end

		local v2 = func66()

		if not v2 then
			return
		end

		local v3 = func67(v2)

		if not v3 then
			return
		end

		func24(v3)
		func68()
		local v4 = func25(v3)

		for k, v5 in pairs(tbl.NPCMapping) do
			if v5 == v3 then
				v4 = k
				break
			end
		end

		local str = "click select"
		local v6 = string.format("selected %s", v4)
		local num = 2

		if resultRef then
			pcall(function()
				resultRef:Notify(
					{
						Title = tostring(str),
						Content = tostring(v6),
						Duration = num or 5,
						Icon = "info"
					}
				)
			end)
		end

		v13 = v4
		v14 = v3
		local v7 = v1[v3]
		v15 = v7 and v7.ogName or v3.Name

		if v8 then
			pcall(function()
				v8:Select(v4)
			end)
		end
	end)
end

local ok, result = pcall(function()
	return
		loadstring(
			game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
		)()
end)

if ok and type(result) == "table" then
	resultRef = result
else
	local ok1, result1 = pcall(function()
		return
			loadstring(
				game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/main.lua")
			)()
	end)
	if ok1 and type(result1) == "table" then
		resultRef = result1
	end
end

if not resultRef then
	return
end

pcall(function()
	resultRef:AddTheme(
		{
			Name = "TIO Purple",
			Accent = Color3.fromHex("#5A1E7A"),
			Background = Color3.fromHex("#3D1A5B"),
			BackgroundTransparency = 0,
			Outline = Color3.fromHex("#FF8A2E"),
			Text = Color3.fromHex("#FF8A2E"),
			Placeholder = Color3.fromHex("#B988D6"),
			Button = Color3.fromHex("#5A1E7A"),
			Icon = Color3.fromHex("#FF8A2E"),
			Hover = Color3.fromHex("#FF8A2E"),
			WindowBackground = Color3.fromHex("#3D1A5B"),
			WindowShadow = Color3.fromHex("#1F0B33"),
			DialogBackground = Color3.fromHex("#3D1A5B"),
			DialogBackgroundTransparency = 0,
			DialogTitle = Color3.fromHex("#FF8A2E"),
			DialogContent = Color3.fromHex("#FF8A2E"),
			DialogIcon = Color3.fromHex("#FF8A2E"),
			WindowTopbarButtonIcon = Color3.fromHex("#FF8A2E"),
			WindowTopbarTitle = Color3.fromHex("#FF8A2E"),
			WindowTopbarAuthor = Color3.fromHex("#FF8A2E"),
			WindowTopbarIcon = Color3.fromHex("#FF8A2E"),
			TabBackground = Color3.fromHex("#5A1E7A"),
			TabTitle = Color3.fromHex("#FF8A2E"),
			TabIcon = Color3.fromHex("#FF8A2E"),
			ElementBackground = Color3.fromHex("#5A1E7A"),
			ElementTitle = Color3.fromHex("#FF8A2E"),
			ElementDesc = Color3.fromHex("#FFB067"),
			ElementIcon = Color3.fromHex("#FF8A2E"),
			PopupBackground = Color3.fromHex("#3D1A5B"),
			PopupBackgroundTransparency = 0,
			PopupTitle = Color3.fromHex("#FF8A2E"),
			PopupContent = Color3.fromHex("#FF8A2E"),
			PopupIcon = Color3.fromHex("#FF8A2E"),
			Toggle = Color3.fromHex("#5A1E7A"),
			ToggleBar = Color3.fromHex("#FF8A2E"),
			Checkbox = Color3.fromHex("#5A1E7A"),
			CheckboxIcon = Color3.fromHex("#FF8A2E"),
			Slider = Color3.fromHex("#5A1E7A"),
			SliderThumb = Color3.fromHex("#FF8A2E")
		}
	)
end)
pcall(function()
	resultRef:SetTheme("TIO Purple")
end)

local tbl6 = {
	Title = "TIO Hub",
	Icon = "lucide:ghost",
	Author = "https://discord.gg/2Qa355yhvM",
	Folder = "fffreakingez",
	Size = UDim2.fromOffset(580, 460),
	MinSize = Vector2.new(540, 360),
	MaxSize = Vector2.new(850, 560),
	Transparent = true,
	Theme = "TIO Purple",
	Resizable = true,
	SideBarWidth = 200,
	HideSearchBar = false,
	ScrollBarEnabled = false
}

local Window = resultRef:CreateWindow(tbl6)
local RightAlt = Enum.KeyCode.RightAlt
pcall(function()
	Window:SetToggleKey(RightAlt)
end)
local v2 = Window:Tab({Title = "Main", Icon = "lucide:play"})
local v3 = Window:Tab({Title = "Edit Npc Values", Icon = "lucide:sliders-horizontal"})
local v4 = Window:Tab({Title = "Fun/misc", Icon = "lucide:sparkles"})
local v5 = Window:Tab({Title = "Esp", Icon = "lucide:eye"})
local v6 = Window:Tab({Title = "Settings", Icon = "lucide:cog"})
pcall(function()
	Window:SelectTab(1)
end)
local tbl7 = {Title = "NPC", Values = func68()}
tbl7.Value = nil
tbl7.Multi = false
tbl7.Flag = "npc_drop"

function tbl7.Callback(arg1)
	local v2

	if type(arg1) == "table" then
		v2 = arg1[1]
	else
		v2 = arg1
	end

	if not v2 or v2 == "" then
		return
	end

	v13 = v2
	v14 = tbl.NPCMapping[v2]

	if v14 then
		local v3 = v1[v14]
		v15 = v3 and v3.ogName or v14.Name
	end
end

local v7 = v2:Dropdown(tbl7)
v8 = v7
local v10
task.spawn(function()
	while true do
		local Unloading = tbl.Unloading
		local v2 = not Unloading

		if not v2 then
			break
		end

		Unloading = task
		v2 = Unloading.wait
		Unloading = 2
		v2(2)
		v2 = func68
		v2 = v2()
		Unloading = nil
		local v5
		local flag = false
		local v3 = v13

		if v3 and v13 ~= "" then
			if v14 and v14.Parent then
				for k, v4 in pairs(tbl.NPCMapping) do
					if v4 == v14 then
						Unloading = k
						v5 = v4
						break
					end
				end
			end

			if not Unloading and v15 then
				local tbl1 = {}

				for k1, v6 in pairs(tbl.NPCMapping) do
					local v8 = v1[v6]
					if (v8 and v8.ogName or v6.Name) == v15 then
						table.insert(tbl1, {k = k1, v = v6})
					end
				end

				if #tbl1 == 1 then
					Unloading = tbl1[1].k
					v5 = tbl1[1].v
				end
			end

			if not Unloading then
				flag = true
			end
		end

		if v7 then
			pcall(function()
				v7:Refresh(v2)
			end)
		end

		if Unloading then
			v13 = Unloading
			v14 = v5
			pcall(function()
				v7:Select(Unloading)
			end)
		elseif flag then
			string.format("%s was removed", v3 or "npc")

			if resultRef then
				pcall(function() end)
			end

			v13 = nil
			v14 = nil
			v15 = nil
			pcall(function()
				v7:Select("")
			end)
		end

		if tbl.Controlling then
			local CurrentNPC = tbl.CurrentNPC
			if not CurrentNPC or not CurrentNPC.Parent then
				func58()

				if v10 then
					pcall(function()
						v10:Set(false)
					end)
				end

				local str = "gone"
				local str1 = "controlled npc disappeared, released"
				local num = 3

				if resultRef then
					pcall(function()
						resultRef:Notify(
							{
								Title = tostring(str),
								Content = tostring(str1),
								Duration = num or 5,
								Icon = "info"
							}
						)
					end)
				end
			end
		end
	end
end)
local v9
v9 = v2:Toggle(
	{
		Title = "View NPC",
		Value = false,
		Flag = "view_npc",
		Callback = function(value)
			if value then
				if not v13 or v13 == "" then
					if resultRef then
						pcall(function() end)
					end

					pcall(function()
						v9:Set(false)
					end)
					return
				end

				local v1 = func69(v13)

				if not v1 then
					local str = "peek"
					local str1 = "npc not found"
					local num = 3

					if resultRef then
						pcall(function()
							resultRef:Notify(
								{
									Title = tostring(str),
									Content = tostring(str1),
									Duration = num or 5,
									Icon = "info"
								}
							)
						end)
					end

					pcall(function()
						v9:Set(false)
					end)
					return
				end

				func59(v1)
			else
				func60()
			end
		end,
	}
)
v2:Toggle(
	{
		Title = "Hide Character While Controlling (Client)",
		Value = true,
		Flag = "hide_char_local",
		Callback = function(value)
			tbl.HideChar = value
			if tbl.Controlling then
				local RealCharacter = tbl.RealCharacter
				if RealCharacter and RealCharacter.Parent then
					if value then
						func17(RealCharacter)
					else
						func18(RealCharacter, tbl.SavedTransparency)
					end
				end
			end
		end,
	}
)
v2:Toggle(
	{
		Title = "Is Respawn Enabled? (For build mode)",
		Desc = "You may lose controlling when another player comes close and you also show up under the npc",
		Value = false,
		Flag = "respawn_enabled",
		Callback = function(value)
			tbl.RespawnEnabled = value
		end,
	}
)
v2:Toggle(
	{
		Title = "Click Select NPC (buggy)",
		Value = false,
		Flag = "click_select_npc",
		Callback = function(value)
			tbl.ClickSelect = value
			func70()
		end,
	}
)
v4:Dropdown(
	{
		Title = "Vision Detection",
		Values = {"Keyword", "Neon"},
		Value = "Neon",
		Multi = false,
		Flag = "vision_detect",
		Callback = function(value)
			local valueRef = value

			if type(value) == "table" then
				valueRef = value[1]
			end

			tbl1.detectMethod = valueRef

			if tbl1.enabled and tbl.Controlling and tbl.CurrentNPC and tbl1.on then
				tbl1.stop()
				tbl1.start()
			end
		end,
	}
)
v4:Toggle(
	{
		Title = "Accurate Monster Vision",
		Desc = "This is in beta report any bugs to the discord (The one below the title)",
		Value = false,
		Flag = "monster_vision",
		Callback = function(value)
			tbl1.enabled = value
			if value then
				if tbl.Controlling and tbl.CurrentNPC then
					tbl1.start()
				end
			else
				tbl1.stop()
			end
		end,
	}
)
v4:Paragraph({Title = "Ty gemini for giving me all the lore behind fucking piggy eye colors"})
v4:Toggle(
	{
		Title = "Bypass doors while controling",
		Value = false,
		Flag = "bypass_doors",
		Callback = function(value)
			tbl.BypassDoors = value
			if value and tbl.Controlling and tbl.CurrentNPC then
				local v1 = func1(tbl.CurrentNPC)
				if v1 and v1.WalkSpeed > 0 then
					tbl.LastNonZeroWS = v1.WalkSpeed
				end
			end
		end,
	}
)
v5:Toggle(
	{
		Title = "NPC ESP",
		Value = false,
		Flag = "esp_npc",
		Callback = function(value)
			tbl.NpcESP = value
			if not value then
				for _, v1 in pairs(tbl.NpcEspHL) do
					if v1 and v1.Parent then
						pcall(function()
							v1:Destroy()
						end)
					end
				end
				tbl.NpcEspHL = {}
			end
		end,
	}
)
v5:Toggle(
	{
		Title = "Player ESP",
		Value = false,
		Flag = "esp_player",
		Callback = function(value)
			tbl.PlayerESP = value
			if not value then
				for _, v1 in pairs(tbl.PlayerEspHL) do
					if v1 and v1.Parent then
						pcall(function()
							v1:Destroy()
						end)
					end
				end
				tbl.PlayerEspHL = {}
			end
		end,
	}
)
v10 = v2:Toggle(
	{
		Title = "Control Selected",
		Value = false,
		Flag = "control_selected",
		Callback = function(value)
			if value then
				if not v13 or v13 == "" then
					if resultRef then
						pcall(function() end)
					end

					pcall(function()
						v10:Set(false)
					end)
					return
				end

				local v1 = func69(v13)

				if not v1 then
					local str = "takeover"
					local str1 = "npc not found"
					local num = 3

					if resultRef then
						pcall(function()
							resultRef:Notify(
								{
									Title = tostring(str),
									Content = tostring(str1),
									Duration = num or 5,
									Icon = "info"
								}
							)
						end)
					end

					pcall(function()
						v10:Set(false)
					end)
					return
				end

				func61(v1)

				if not tbl.Controlling then
					pcall(function()
						v10:Set(false)
					end)
				end
			else
				func58()
			end
		end,
	}
)
v2:Button(
	{
		Title = "Bring NPC",
		Callback = function()
			if not v13 or v13 == "" then
				if resultRef then
					pcall(function() end)
				end
				return
			end

			local v1 = func69(v13)

			if not v1 then
				local str = "drag"
				local str1 = "npc not found"
				local num = 3

				if resultRef then
					pcall(function()
						resultRef:Notify(
							{
								Title = tostring(str),
								Content = tostring(str1),
								Duration = num or 5,
								Icon = "info"
							}
						)
					end)
				end

				return
			end

			func63(v1)
		end,
	}
)
v2:Button(
	{
		Title = "Delete NPC",
		Callback = function()
			if not v13 or v13 == "" then
				if resultRef then
					pcall(function() end)
				end
				return
			end

			local v1 = func69(v13)

			if not v1 then
				if resultRef then
					pcall(function() end)
				end
				return
			end

			if tbl.Controlling then
				local str = "kill"
				local str1 = "release control first"
				local num = 3

				if resultRef then
					pcall(function()
						resultRef:Notify(
							{
								Title = tostring(str),
								Content = tostring(str1),
								Duration = num or 5,
								Icon = "info"
							}
						)
					end)
				end

				return
			end

			func62(v1)
		end,
	}
)
v2:Button(
	{
		Title = "Reset",
		Callback = function()
			local v1 = tbl.RealCharacter or func12(LocalPlayer.Name) or LocalPlayer.Character

			if tbl.Controlling then
				func58()
				if v10 then
					pcall(function()
						v10:Set(false)
					end)
				end
			end

			if v1 then
				pcall(function()
					v1:BreakJoints()
				end)
			end
		end,
	}
)
v3:Slider(
	{
		Title = "Walkspeed",
		Value = {Min = 0, Max = 500, Default = 16},
		Step = 1,
		Flag = "ws_slider",
		Callback = function(value)
			tbl.WSValue = value
		end,
	}
)
local v11
v11 = v3:Toggle(
	{
		Title = "Apply Walkspeed to Selected",
		Value = false,
		Flag = "ws_apply",
		Callback = function(value)
			if value then
				if not v13 or v13 == "" then
					if resultRef then
						pcall(function() end)
					end

					pcall(function()
						v11:Set(false)
					end)
					return
				end

				local v1 = func69(v13)

				if not v1 then
					local str = "tune"
					local str1 = "npc not found"
					local num = 3

					if resultRef then
						pcall(function()
							resultRef:Notify(
								{
									Title = tostring(str),
									Content = tostring(str1),
									Duration = num or 5,
									Icon = "info"
								}
							)
						end)
					end

					pcall(function()
						v11:Set(false)
					end)
					return
				end

				func64(v1)

				if not tbl.WSEditing then
					pcall(function()
						v11:Set(false)
					end)
				end
			else
				func65()
			end
		end,
	}
)
v6:Keybind(
	{
		Title = "UI Toggle Keybind",
		Desc = "Press this key to open or close the window.",
		Value = "RightAlt",
		Flag = "ui_toggle_keybind",
		Callback = function(value)
			local v1 = Enum.KeyCode[value]
			if v1 then
				RightAlt = v1
				pcall(function()
					Window:SetToggleKey(RightAlt)
				end)
			end
		end,
	}
)
tbl.InputBeganConn = UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end

	if tbl.Unloading then
		return
	end

	if input.KeyCode == Enum.KeyCode.LeftShift or input.KeyCode == Enum.KeyCode.RightShift then
		tbl.ShiftHeld = true
	end
end)
tbl.InputEndedConn = UserInputService.InputEnded:Connect(function(input)
	if tbl.Unloading then
		return
	end
	if input.KeyCode == Enum.KeyCode.LeftShift or input.KeyCode == Enum.KeyCode.RightShift then
		tbl.ShiftHeld = false
	end
end)

-- https://leakd.fr

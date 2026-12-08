-- Оrіgіnаl Cоԁе Dеоbfuѕсаtеԁ Вy LеаκD
-- https://leakd.fr

-- [ LeakD ] loader: this script fetches https://github.com/Footagesus/WindUI/releases/latest/download/main.lua at run time
local v1 = (function()
	if getgenv().INDEX_LOCAL then
		return true
	end

	local ok, result = pcall(function()
		if isfile and isfile("Index/local_mode.marker") then
			return tonumber(readfile("Index/local_mode.marker"))
		end
	end)
	return ok and result and os.time() - result < 1800 or false
end)()

if v1 then
	getgenv().INDEX_LOCAL = true
	pcall(function()
		if makefolder and not (isfolder and isfolder("Index")) then
			makefolder("Index")
		end
		if writefile then
			writefile("Index/local_mode.marker", tostring(os.time()))
		end
	end)
end

local v2 =
	v1 and "http://localhost:8080/Unobfuscated/Core.lua"
		or "https://raw.githubusercontent.com/its3rr0rswrld/Index/main/games/Core.lua"
local v3 =
	getgenv
		or function()
			return {}
		end
local v4 =
	loadstring(game:HttpGet(v2))()
		or v3().IndexCore
		or (shared or {}).IndexCore
		or _G.IndexCore
		or {
			shutdownPrevious = function() end,
			setDebug = function() end,
			startAntiAFK = function() end,
			loadIndexHub = function()
				return nil
			end,
			createWindow = function()
				return nil
			end,
			installShutdown = function() end,
			log = function() end,
			logError = function() end,
			post = function() end,
			httpRequest = function() end,
		}

if v4.shutdownPrevious then
	pcall(function()
		v4.shutdownPrevious()
	end)
end

if v4.setDebug then
	pcall(function()
		v4.setDebug(v1)
	end)
end

local v5 = v4.log or function() end
local v6 = v4.logError or function() end
local v7 = v4.post or function() end
local httpRequest = v4.httpRequest
local module = loadstring(
	game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
)()
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local VirtualInputManager = game:GetService("VirtualInputManager")
game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local v8 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HumanoidRootPart = v8:WaitForChild("HumanoidRootPart")

local function func(arg1)
	pcall(function()
		local SeatWeld = arg1:FindFirstChild("SeatWeld")
		if SeatWeld then
			SeatWeld:Destroy()
		end
	end)
	if HumanoidRootPart and HumanoidRootPart.Parent then
		pcall(function()
			for _, child in ipairs(HumanoidRootPart:GetChildren()) do
				if child:IsA("Weld") and child.Name == "SeatWeld" then
					child:Destroy()
				end
			end
		end)
	end
end

local function func1(character)
	local Humanoid = character:WaitForChild("Humanoid")
	Humanoid:GetPropertyChangedSignal("SeatPart")
		:Connect(function()
			local SeatPart = Humanoid.SeatPart
			if SeatPart and not SeatPart:IsA("VehicleSeat") then
				func(SeatPart)
				task.spawn(function()
					VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
					task.wait(0.1)
					VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
				end)
			end
		end)
end

func1(v8)
LocalPlayer.CharacterAdded:Connect(function(character)
	v8 = character
	HumanoidRootPart = character:WaitForChild("HumanoidRootPart")
	func1(character)
	v5("Character respawned, HRP updated")
end)
v4.startAntiAFK()
task.spawn(function()
	local VirtualUser = game:GetService("VirtualUser")
	while true do
		task.wait(120)
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
		pcall(function()
			VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftShift, false, game)
			task.wait(0.1)
			VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftShift, false, game)
		end)
	end
end)
local v9 = v4.loadIndexHub("Driving Empire")
local getExecutorName = v4.getExecutorName
v4.checkRepeatedExecution({gameName = "DrivingEmpire"})
local flag = false
local flag1 = false
local v15
local flag2 = false
local str = ""

local function func2()
	pcall(function()
		if not writefile then
			return
		end

		if not isfolder("Index") then
			makefolder("Index")
		end

		writefile("Index/DrivingEmpire_autohop.json", HttpService:JSONEncode({time = os.time()}))
	end)
end

local function func3()
	local ok, result = pcall(function()
		if isfile and isfile("Index/DrivingEmpire_autohop.json") then
			return HttpService:JSONDecode(readfile("Index/DrivingEmpire_autohop.json"))
		end
	end)

	if ok and type(result) == "table" and result.time then
		return os.time() - result.time < 120
	end

	return false
end

local function func4()
	pcall(function()
		if delfile and isfile and isfile("Index/DrivingEmpire_autohop.json") then
			delfile("Index/DrivingEmpire_autohop.json")
		end
	end)
end

local flag3 = true
local v16
local v17
local v18

local tbl = {
	sessionStart = os.clock(),
	serverHops = 0,
	criminalsFollowed = 0,
	deliveryCycles = 0,
	deliveryEarnings = 0,
	mileage = 0,
	mileageTracked = false
}

local function func5()
	local v1 = os.clock() - tbl.sessionStart
	local v2 = math.floor(v1 / 3600)
	local v3 = math.floor(v1 % 3600 / 60)
	local v4 = math.floor(v1 % 60)

	if v2 > 0 then
		return string.format("%dh %dm %ds", v2, v3, v4)
	end

	if v3 > 0 then
		return string.format("%dm %ds", v3, v4)
	end

	return string.format("%ds", v4)
end

local function func6(arg1)
	local v1 = tonumber(arg1) or 0

	if v1 >= 1000 then
		return string.format("%.1fK mi", v1 / 1000)
	end

	return tostring(math.floor(v1)) .. " mi"
end

local function func7(arg1)
	if not arg1 then
		return nil
	end

	local ok, result = pcall(function()
		return arg1.Value
	end)

	if not ok then
		return nil
	end

	if type(result) == "number" then
		return result
	end

	return tonumber((tostring(result) or ""):gsub("[^%d%.%-]", ""))
end

local function func8()
	local tbl = {}
	local v1 =
		LocalPlayer:FindFirstChild("leaderstats") or LocalPlayer:FindFirstChild("leaderboard")

	if v1 then
		table.insert(tbl, v1)
	end

	local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
	local v2 = PlayerGui and PlayerGui:FindFirstChild(LocalPlayer.Name .. "'s Stats")

	if v2 then
		table.insert(tbl, v2)
	end

	local tbl1 = {
		"mileage",
		"miles driven",
		"miles",
		"distance",
		"distance driven",
		"odometer",
		"travel",
		"driven"
	}

	for _, v3 in ipairs(tbl) do
		for _, descendant in ipairs(v3:GetDescendants()) do
			if descendant:IsA("ValueBase") then
				local v4 = string.lower(descendant.Name or "")
				for _, v5 in ipairs(tbl1) do
					if v4 == v5 or string.find(v4, v5, 1, true) then
						return descendant
					end
				end
			end
		end
	end

	return nil
end

local v19
local v20
local v21

local function func9()
	local v1 = v20 or func8()
	v20 = v1
	local v2 = v1 and func7(v1)

	if v2 then
		v19 = v2
		v21 = os.clock()
		tbl.mileage = 0
		tbl.mileageTracked = true
		flag3 = true
		v5("Mileage baseline set at " .. tostring(math.floor(v2)) .. " mi")
	end
end

local v22

local function func10()
	if v22 then
		v22:Disconnect()
		v22 = nil
	end
	if v20 then
		v22 = v20:GetPropertyChangedSignal("Value")
			:Connect(function()
				if not v19 then
					tbl.mileageTracked = false
					return
				end

				local v1 = func7(v20)

				if v1 then
					local v2 = math.max(0, v1 - v19)
					if v2 ~= tbl.mileage then
						tbl.mileage = v2
						tbl.mileageTracked = true
						v16 = os.clock()
						flag3 = true
					end
				end
			end)
	else
		tbl.mileageTracked = false
	end
end

task.spawn(function()
	while true do
		if not v20 or not v20.Parent then
			v20 = func8()
			func10()
		end
		task.wait(5)
	end
end)
local num = 0
local v23

local function func11()
	return num
end

local CharacterAdded = LocalPlayer.CharacterAdded

local function func12()
	if v23 then
		v23:Disconnect()
		v23 = nil
	end

	local v1 = workspace:FindFirstChild(LocalPlayer.Name)

	if not v1 then
		return
	end

	local Head = v1:WaitForChild("Head", 10)

	if not Head then
		return
	end

	local CharacterBillboard = Head:WaitForChild("CharacterBillboard", 10)

	if not CharacterBillboard then
		return
	end

	local descendantRef

	for _, descendant in ipairs(CharacterBillboard:GetDescendants()) do
		if descendant.Name == "CriminalCharacterTextLabel" and descendant:IsA("TextLabel") then
			descendantRef = descendant
			break
		end
	end

	if not descendantRef then
		return
	end

	local function func()
		local v1 = (descendantRef.Text or ""):match("%$([%d,]+)")
		local v2 = v1 and tonumber((v1:gsub(",", ""))) or 0

		if v2 == 0 and num > 0 then
			local v3 = num
			tbl.totalEarnings = tbl.totalEarnings + v3
			v18 = os.clock()
			flag3 = true
			v5("Earnings tracked: +$" .. v3 .. " (total: $" .. tbl.totalEarnings .. ")")
		end

		num = v2
	end

	v23 = descendantRef:GetPropertyChangedSignal("Text"):Connect(func)
	func()
end

CharacterAdded:Connect(function()
	task.wait(1)
	func12()
end)

if LocalPlayer.Character then
	task.spawn(func12)
end

local function func13()
	return
		{
			serverHops = tbl.serverHops,
			criminalsFollowed = tbl.criminalsFollowed,
			dropOffs = tbl.deliveryCycles,
			deliveryCycles = tbl.deliveryCycles,
			deliveryEarnings = tbl.deliveryEarnings,
			mileage = tbl.mileage,
			totalEarnings = tbl.deliveryEarnings
		}
end

local function func14()
	local tbl = {}

	if flag then
		table.insert(tbl, "Auto Arrest")
	end

	if AutoDeliveryEnabled then
		table.insert(tbl, "Delivery")
	end

	if AutoDriveEnabled then
		table.insert(tbl, "Auto Drive")
	end

	return tbl
end

local function func15(arg1)
	local v1 = string.lower(tostring(arg1 or ""))
	return string.find(v1, "ban", 1, true) ~= nil
end

task.spawn(function()
	v7("/api/execution", {executor = getExecutorName(), placeId = tostring(game.PlaceId)})
end)
task.spawn(function()
	while true do
		task.wait(300)
		v7("/api/heartbeat", {stats = func13(), activeFeatures = func14()})
	end
end)
local GuiService = game:GetService("GuiService")
local CoreGui = game:GetService("CoreGui")
local flag4 = false

local function func16(arg1)
	if flag4 then
		return
	end

	flag4 = true
	local str = tostring(arg1 or "Unknown")
	local v1 = func15(str) and "/api/ban" or "/api/kick"
	pcall(function()
		v7(
			v1,
			{
				reason = str,
				sessionDuration = math.floor(os.clock() - tbl.sessionStart),
				stats = func13()
			}
		)
	end)
end

pcall(function()
	GuiService.ErrorMessageChanged:Connect(function()
		local ErrorMessage = GuiService:GetErrorMessage()
		if ErrorMessage and ErrorMessage ~= "" then
			func16(ErrorMessage)
		end
	end)
end)
pcall(function()
	CoreGui.DescendantAdded:Connect(function(descendant)
		if not descendant:IsA("TextLabel") then
			return
		end

		local Name = descendant.Name

		if Name == "ErrorMessage" or Name == "PromptMessage" or Name == "MessageLabel" then
			task.wait(0.15)
			local Text = descendant.Text

			if Text and Text ~= "" then
				func16(Text)
			end
		end
	end)
end)
pcall(function()
	Players.PlayerRemoving:Connect(function(player)
		if player == LocalPlayer and not kickSent then
			local str = ""
			pcall(function()
				str = GuiService:GetErrorMessage() or ""
			end)

			if str ~= "" then
				func16(str)
			end
		end
	end)
end)

local function func17(arg1)
	return arg1 == "Security" or arg1 ~= nil and arg1:find("%(Security%)") ~= nil
end

local function func18()
	v5("Scanning workspace for CharacterIconBillboard parts...")
	local tbl = {}

	for _, descendant in ipairs(workspace:GetDescendants()) do
		if descendant.Name == "CharacterIconBillboard" and descendant:IsA("BillboardGui") then
			local Parent = descendant.Parent
			if Parent and Parent:IsA("BasePart") then
				for _, descendant1 in ipairs(descendant:GetDescendants()) do
					if
						descendant1.Name == "CriminalCharacterTextLabel"
							and descendant1:IsA("TextLabel")
					then
						local v1 = descendant1.Text and descendant1.Text:match("%$([%d,]+)")
						if v1 then
							local v2 = tonumber((v1:gsub(",", ""))) or 0
							if v2 > 0 then
								local num = 20
								local playerRef

								for _, player in ipairs(Players:GetPlayers()) do
									if player ~= LocalPlayer then
										local v3 = workspace:FindFirstChild(player.Name)
										local v4 = v3 and v3:FindFirstChild("HumanoidRootPart")

										if v4 then
											local Magnitude = (v4.Position - Parent.Position).Magnitude
											if Magnitude < num then
												playerRef = player
												num = Magnitude
											end
										end
									end
								end

								local v6 = playerRef and playerRef.Name or "Unknown"

								if v6 == "PeakDiddle" or v6 == "Its3rr0rsWRLD" then
									v5("  SKIPPED (owner): " .. v6)
									module:Notify(
										{
											Title = "Woah! That's rare!",
											Content = "You found the owner of Index!! We won't be arresting him...",
											Duration = 8
										}
									)
								else
									v5("  CRIMINAL: " .. v6 .. " bounty=$" .. v2)
									table.insert(tbl, {name = v6, part = Parent, bounty = v2})
								end

								break
							end
						end
					end
				end
			end
		end
	end

	table.sort(
		tbl,
		function(a, b)
			return a.bounty > b.bounty
		end
	)
	v5("Found " .. #tbl .. " criminals (sorted by bounty)")
	return tbl
end

local function func19(arg1)
	str = arg1.name .. " ($" .. arg1.bounty .. ")"
	tbl.criminalsFollowed = tbl.criminalsFollowed + 1
	flag3 = true
	v5(">> Following target: " .. str)
	local part = arg1.part

	if not part or not part.Parent then
		v5("Target part gone before we could TP, skipping")
		flag2 = false
		str = ""
		return
	end

	HumanoidRootPart.CFrame = CFrame.new(part.Position + Vector3.new(0, 8, 0))
	task.wait(0.5)
	local RunService = game:GetService("RunService")
	local Position = part.Position
	local v1 = tick()
	local flag1 = false
	local v11
	local num = 0

	while flag and not flag2 do
		if not part or not part.Parent then
			v5("Target billboard part lost, moving on")
		else
			local v2 = RunService.Heartbeat:Wait()
			num = num + v2

			if num >= 0.5 then
				num = 0
				local CharacterIconBillboard = part:FindFirstChild("CharacterIconBillboard")

				if CharacterIconBillboard then
					local flag4 = false

					for _, descendant in ipairs(CharacterIconBillboard:GetDescendants()) do
						if
							descendant.Name == "CriminalCharacterTextLabel"
								and descendant:IsA("TextLabel")
						then
							local v3 = descendant.Text and descendant.Text:match("%$([%d,]+)")
							if v3 and (tonumber((v3:gsub(",", ""))) or 0) > 0 then
								flag4 = true
								break
							end
						end
					end

					if not flag4 then
						v5("Target no longer criminal, moving on")
						break
					end
				end
			end

			local v4 = v8 and v8:FindFirstChildWhichIsA("Humanoid")
			local v6 = Players:FindFirstChild(arg1.name)
			local v7 = v6 and v6.Character or workspace:FindFirstChild(arg1.name)
			local v9 = v7 and v7:FindFirstChildWhichIsA("Humanoid")
			local SeatPart

			if v9 and v9.SeatPart and v9.SeatPart:IsA("VehicleSeat") then
				SeatPart = v9.SeatPart
			end

			if SeatPart then
				local v10 = SeatPart:FindFirstAncestorOfClass("Model") or SeatPart.Parent

				if not flag1 or v11 ~= v10 then
					local descendant1Ref

					if v10 then
						for _, descendant1 in ipairs(v10:GetDescendants()) do
							if
								(descendant1:IsA("Seat") or descendant1:IsA("VehicleSeat"))
									and descendant1 ~= SeatPart
									and descendant1.Occupant == nil
							then
								descendant1Ref = descendant1
								break
							end
						end
					end

					if descendant1Ref and v4 then
						HumanoidRootPart.CFrame = descendant1Ref.CFrame + Vector3.new(0, 2, 0)
						task.wait(0.1)
						pcall(function()
							descendant1Ref:Sit(v4)
						end)
						flag1 = true
						v11 = v10
						v5(">> Target in vehicle — hopped into " .. (descendant1Ref.Name or "seat"))
					else
						HumanoidRootPart.CFrame = CFrame.new(
							SeatPart.Position + Vector3.new(0, 8, 0)
						)
					end
				end

				Position = part.Position
				v1 = tick()
			else
				if flag1 then
					if v4 and v4.Sit then
						v4.Sit = false
					end

					v11 = nil
					flag1 = false
					v5(">> Target exited vehicle, resuming follow")
				elseif v4 and v4.Sit then
					v4.Sit = false
				end

				local v12 = tick()
				local Position1 = part.Position
				local v13 = v12 - v1
				local v14 = (Position1 - Position) / math.max(v13, 0.001)
				Position = Position1
				v1 = v12
				local v15 = math.clamp(v2 * 2, 0.02, 0.1)
				local v16 = Position1 + v14 * v15
				pcall(function()
					HumanoidRootPart.AssemblyLinearVelocity = v14
				end)
				HumanoidRootPart.CFrame = CFrame.new(v16 + Vector3.new(0, 8, 0))
			end

			continue
		end
		break
	end

	flag2 = false
	str = ""
	v5(">> Done following: " .. arg1.name)
end

local num1 = 0
local tbl1 = {}

local function func20()
	while flag do
		local v1 = #tbl1

		if not (v1 < 1) then
			repeat
				local v2 = tbl1[v1]

				if not (v2.part and v2.part.Parent) then
					table.remove(tbl1, v1)
				end

				v1 = v1 + -1
			until v1 < 1
		end

		if #tbl1 == 0 or os.clock() - num1 >= 2 then
			tbl1 = func18()
			num1 = os.clock()
		end

		if #tbl1 == 0 then
			if flag1 then
				v5("No wanted targets found, Auto Hop engaged — server hopping...")
				func2()
				serverHop()
				return
			end

			v5("No wanted targets found, waiting...")
			task.wait(3)
		else
			for _, v3 in ipairs(tbl1) do
				if not flag then
					break
				end

				if v3.part and v3.part.Parent then
					func19(v3)
				end

				task.wait(0.5)
			end
			tbl1 = {}
		end
	end
end

local function func21()
	if v15 then
		return
	end

	task.spawn(v7, "/api/status", {feature = "Autoarrest", action = "Started", stats = func13()})

	if not AutofarmEnabled and not GiveBackEnabled then
		local Team = LocalPlayer.Team
		if not (Team and func17(Team.Name)) then
			v5(">> Not on Security team, requesting Security job")
			local ok, result = pcall(function()
				game:GetService("ReplicatedStorage")
					:WaitForChild("Remotes")
					:WaitForChild("RequestStartJobSession")
					:FireServer(unpack({"Security", "jobPad"}))
			end)

			if not ok then
				v6("game", "RequestStartJobSession failed: " .. tostring(result))
			end
		end
	end

	v15 = task.spawn(function()
		v5("=== Autoarrest STARTED ===")
		func20()
		v5("=== Autoarrest STOPPED ===")
	end)
end

local function func22()
	task.spawn(v7, "/api/status", {feature = "Autoarrest", action = "Stopped", stats = func13()})
	flag = false
	flag2 = true
	str = ""
	func4()

	if v15 then
		task.cancel(v15)
		v15 = nil
	end

	local ok, result = pcall(function()
		local Remotes = game:GetService("ReplicatedStorage"):WaitForChild("Remotes")
		Remotes:WaitForChild("RequestEndJobSession"):FireServer("jobPad")
		Remotes:WaitForChild("RequestDeleteAllProps"):InvokeServer()
	end)

	if not ok then
		v6("game", "RequestEndJobSession/DeleteAllProps failed: " .. tostring(result))
	end

	v5("Autoarrest stopped")
end

local flag5 = false
local v24
local num2 = 4
local str1 = "Safe"
local tbl2 = {}
local tbl3 = {}

local function func23(arg1)
	local connection = arg1:GetPropertyChangedSignal("Sit")
		:Connect(function()
			if arg1.Sit and flag5 then
				local SeatPart = arg1.SeatPart
				if SeatPart and SeatPart:IsA("Seat") then
					arg1.Sit = false
				end
			end
		end)
	table.insert(tbl2, connection)
end

local function func24()
	for _, descendant in ipairs(workspace:GetDescendants()) do
		if descendant:IsA("Seat") and not descendant.Disabled then
			descendant.Disabled = true
			tbl3[descendant] = true
		end
	end

	local connection = workspace.DescendantAdded:Connect(function(descendant)
		if descendant:IsA("Seat") then
			task.wait(0.1)
			if flag5 and not descendant.Disabled then
				descendant.Disabled = true
				tbl3[descendant] = true
			end
		end
	end)
	table.insert(tbl2, connection)
	local v1 = v8 and v8:FindFirstChildWhichIsA("Humanoid")

	if v1 then
		func23(v1)
	end

	local connection1 = LocalPlayer.CharacterAdded:Connect(function(character)
		if flag5 then
			func23(character:WaitForChild("Humanoid"))
		end
	end)
	table.insert(tbl2, connection1)
end

local function func25()
	for _, v1 in ipairs(tbl2) do
		v1:Disconnect()
	end

	tbl2 = {}

	for k in pairs(tbl3) do
		if k and k.Parent then
			k.Disabled = false
		end
	end

	tbl3 = {}
end

local function func26()
	for _, child in ipairs(workspace:GetChildren()) do
		if child.Name == "DeliveryPickupItems_DeliveryLocation" then
			local v1 = child:GetChildren()[1]
			if v1 then
				local BasePart = v1:FindFirstChildWhichIsA("BasePart")
				if BasePart then
					return BasePart.Position
				end
			end
		end
	end
	return nil
end

local function func27()
	local DeliveryTargetAnchor = workspace:FindFirstChild("DeliveryTargetAnchor")
	return DeliveryTargetAnchor and DeliveryTargetAnchor.Position or nil
end

local function func28(arg1)
	local v1 = os.clock() + arg1

	while os.clock() < v1 do
		local v2 = func26()

		if v2 then
			return v2
		end

		task.wait(0.5)
	end

	return nil
end

local function func29()
	local v1 = v8 and v8:FindFirstChildWhichIsA("Humanoid")

	if not v1 or not v1.SeatPart then
		return
	end

	func(v1.SeatPart)
	VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
	task.wait(0.1)
	VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
	task.wait(0.5)
end

local function func30(arg1)
	func29()

	if not HumanoidRootPart or not HumanoidRootPart.Parent then
		return
	end

	HumanoidRootPart.CFrame = CFrame.new(arg1 + Vector3.new(80, 3, 0))
	pcall(function()
		HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero
		HumanoidRootPart.AssemblyAngularVelocity = Vector3.zero
	end)
	task.wait(0.2)

	for i = 12, 0, -1 do
		if HumanoidRootPart and HumanoidRootPart.Parent then
			HumanoidRootPart.CFrame = CFrame.new(arg1 + Vector3.new(80 * i / 12, 3, 0))
		end
		task.wait(0.05)
	end
end

local function func31()
	local Remotes = game:GetService("ReplicatedStorage"):WaitForChild("Remotes")
	local Team = LocalPlayer.Team

	local tbl1 = {
		{TeamName = "Delivery", JobArg = "Delivery"},
		{TeamName = "Offroad Delivery", JobArg = "Offroad Delivery"}
	}

	local v2

	if Team then
		for _, v1 in ipairs(tbl1) do
			if Team.Name == v1.TeamName then
				v2 = v1
				break
			end
		end
	end

	if v2 then
		v5(v2.TeamName .. ": already on team, skipping team switch")
	else
		for _, v3 in ipairs(tbl1) do
			Remotes:WaitForChild("RequestStartJobSession"):FireServer(v3.JobArg, "jobPad", str1)
			task.wait(2)

			if LocalPlayer.Team and LocalPlayer.Team.Name == v3.TeamName then
				v2 = v3
				v5(v3.TeamName .. ": job session started")
				break
			end
		end
		if not v2 then
			v2 = tbl1[1]
			v5("Delivery: failed to auto-join a known mode, falling back to " .. v2.TeamName)
		end
	end

	while flag5 do
		v5("Delivery: waiting for pickup folder...")
		local v4 = func28(30)

		if v4 then
			local v6 = num2
			v5("Delivery: approaching pickup (" .. v6 .. " pkg, " .. v6 * 2 .. "s)")
			func30(v4)
			local num = 0
			local v7 = v6 * 2

			while flag5 and num < v7 do
				task.wait(0.5)
				num = num + 0.5
			end

			if not flag5 then
				break
			end

			v5("Delivery: packages collected")
			v5("Delivery: sky hold (5s)")
			local part = Instance.new("Part")
			part.Size = Vector3.new(20, 1, 20)
			part.CFrame = CFrame.new(0, 500, 0)
			part.Anchored = true
			part.CanCollide = true
			part.Transparency = 1
			part.Parent = workspace

			if HumanoidRootPart and HumanoidRootPart.Parent then
				HumanoidRootPart.CFrame = CFrame.new(0, 502, 0)
				pcall(function()
					HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero
					HumanoidRootPart.AssemblyAngularVelocity = Vector3.zero
				end)
			end

			task.wait(5)
			part:Destroy()

			if not flag5 then
				break
			end

			local v8 = func27()

			if not v8 then
				task.wait(2)
				v8 = func27()
			end

			if v8 then
				v5("Delivery: approaching drop-off")
				local v9 = func27() or v8
				local v10 = v9
				func30(v9)
				local flag = false
				local num1 = 0

				while flag5 and not flag do
					local v11 = func27() or v10
					local num3 = 0
					v10 = v11

					while flag5 and num3 < 3 do
						task.wait(0.5)
						num3 = num3 + 0.5

						if func26() ~= nil then
							flag = true
							break
						end
					end

					if flag5 then
						if flag then
							continue
						else
							num1 = num1 + 1
							if num1 >= 5 then
								v5(
									"Delivery: drop-off stuck after 5 jitters, skipping to next pickup"
								)
							else
								v5(
									"Delivery: drop-off not triggered ("
										.. num1 .. "/5), walking out and back in"
								)
								func29()

								for i = 1, 12 do
									if HumanoidRootPart and HumanoidRootPart.Parent then
										HumanoidRootPart.CFrame = CFrame.new(
											v11 + Vector3.new(80 * i / 12, 3, 0)
										)
									end
									task.wait(0.05)
								end

								task.wait(0.3)

								for i1 = 12, 0, -1 do
									if HumanoidRootPart and HumanoidRootPart.Parent then
										HumanoidRootPart.CFrame = CFrame.new(
											v11 + Vector3.new(80 * i1 / 12, 3, 0)
										)
									end
									task.wait(0.05)
								end

								continue
							end
						end
					end

					break
				end

				if not flag5 then
					break
				end

				tbl.deliveryCycles = tbl.deliveryCycles + 1
				flag3 = true
				v5("Delivery: drop-off complete (total: " .. tbl.deliveryCycles .. ")")
				task.wait(1)
			else
				v5("Delivery: no drop-off anchor, retrying cycle")
			end
		else
			v5("Delivery: pickup folder not found within timeout, retrying session")
			Remotes:WaitForChild("RequestEndJobSession"):FireServer("jobPad")
			Remotes:WaitForChild("RequestDeleteAllProps"):InvokeServer()
			task.wait(2)
			Remotes:WaitForChild("RequestStartJobSession"):FireServer(v2.JobArg, "jobPad", str1)
			task.wait(2)
		end
	end

	v24 = nil
end

local function func32()
	if v24 then
		return
	end

	flag5 = true
	func24()
	task.spawn(v7, "/api/status", {feature = "Delivery", action = "Started", stats = func13()})
	v24 = task.spawn(function()
		v5("=== Delivery STARTED ===")
		func31()
		v5("=== Delivery STOPPED ===")
	end)
end

local function func33()
	flag5 = false
	func25()
	task.spawn(v7, "/api/status", {feature = "Delivery", action = "Stopped", stats = func13()})

	if v24 then
		task.cancel(v24)
		v24 = nil
	end

	v5("Delivery stopped")
end

task.spawn(function()
	local Cash = LocalPlayer:WaitForChild("PlayerGui")
		:WaitForChild(LocalPlayer.Name .. "'s Stats")
		:WaitForChild("Cash")
	local Value = Cash.Value
	Cash:GetPropertyChangedSignal("Value")
		:Connect(function()
			local Value1 = Cash.Value
			local v1 = Value1 - Value

			if v1 > 0 and flag5 then
				tbl.deliveryEarnings = tbl.deliveryEarnings + v1
				v17 = os.clock()
				flag3 = true
				v5("Delivery: earned $" .. v1 .. " (total: $" .. tbl.deliveryEarnings .. ")")
			end

			Value = Value1
		end)
end)
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local function func34(arg1)
	local tbl = {}

	for _, child in ipairs(arg1:GetChildren()) do
		if child:IsA("BoolValue") and child.Value == true then
			table.insert(tbl, child.Name)
		end
	end

	return tbl
end

local function func35()
	local Data

	if
		pcall(function()
			Data = require(ReplicatedStorage.Modules.Shared.Data)
		end)
			and Data
	then
		local v1 = os.clock() + 10

		repeat
			local ok, result = pcall(function()
				return Data.GetLoadedStatsFolder(LocalPlayer)
			end)

			if ok and result then
				local Vehicles = result:FindFirstChild("Vehicles")
				if Vehicles then
					local v2 = func34(Vehicles)
					if #v2 > 0 then
						v5("getOwnedCars: " .. #v2 .. " via Data module")
						return v2
					end
				end
			end

			if os.clock() < v1 then
				task.wait(1)
			end
		until os.clock() >= v1

		v5("getOwnedCars: Data module timed out")
	end

	local v3 =
		LocalPlayer:FindFirstChild("PlayerGui")
			and LocalPlayer.PlayerGui:FindFirstChild(LocalPlayer.Name .. "'s Stats")

	if v3 then
		local Vehicles1 = v3:FindFirstChild("Vehicles")
		if Vehicles1 then
			local v4 = func34(Vehicles1)
			if #v4 > 0 then
				v5("getOwnedCars: " .. #v4 .. " via PlayerGui Stats")
				return v4
			end
		end
	end

	local function func(arg1, arg2)
		if arg2 > 6 then
			return nil
		end
		for _, child in ipairs(arg1:GetChildren()) do
			if child.Name == "Vehicles" and child:IsA("Folder") then
				return child
			end
			if child:IsA("Folder") then
				local v1 = func(child, arg2 + 1)
				if v1 then
					return v1
				end
			end
		end
	end

	local v6 = func(LocalPlayer, 0)

	if v6 then
		local v7 = func34(v6)
		if #v7 > 0 then
			v5("getOwnedCars: " .. #v7 .. " via tree search")
			return v7
		end
	end

	v5("getOwnedCars: no vehicles found across all sources")
	return {}
end

local function func36(arg1)
	local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local v1 = Remotes and Remotes:FindFirstChild("GetVehicleTune")

	if not v1 then
		return 0
	end

	local ok, result = pcall(function()
		return v1:InvokeServer(arg1)
	end)

	if ok and type(result) == "table" then
		return tonumber(result.TopSpeed) or 0
	end

	return 0
end

local function func37()
	local v1 = func35()

	if #v1 == 0 then
		return nil, 0
	end

	local v2 = v1[1]
	local num = 0

	for _, v3 in ipairs(v1) do
		local v4 = func36(v3)
		v5("  " .. v3 .. " → " .. v4 .. " top speed")

		if v4 > num then
			num = v4
			v2 = v3
		end
	end

	if num == 0 then
		v5("Fastest: GetVehicleTune unavailable, defaulting to " .. v2)
	else
		v5("Fastest: " .. v2 .. " (" .. num .. ")")
	end

	return v2, num
end

local function func38(arg1)
	local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local v1 = Remotes and Remotes:FindFirstChild("VehicleEvent")

	if not v1 then
		v6("game", "VehicleEvent remote not found")
		return false
	end

	local v2 = HumanoidRootPart and HumanoidRootPart.CFrame.LookVector or Vector3.new(0, 0, 1)
	local vector3 = Vector3.new(v2.X, 0, v2.Z)

	if vector3.Magnitude > 0 then
		vector3 = vector3.Unit
	end

	local ok, result = pcall(function()
		v1:FireServer("Spawn", arg1, nil, nil, vector3)
	end)

	if not ok then
		v6("game", "spawnCar failed: " .. tostring(result))
		return false
	end

	v5("Spawned car: " .. arg1)
	return true
end

local tbl4 = {}

local function func39()
	local ok, result = pcall(require, ReplicatedStorage.Modules.Client.Vehicles.ClientVehicles)

	if ok and result then
		local ok1, result1 = pcall(function()
			return result.GetVehicleFromOwner(LocalPlayer)
		end)
		if ok1 and result1 then
			local v1 = result1.Model or result1.model
			if v1 and typeof(v1) == "Instance" and v1:IsA("Model") and v1.PrimaryPart then
				return v1
			end
		end
	end

	local v2 = v8 and v8:FindFirstChildWhichIsA("Humanoid")

	if v2 and v2.SeatPart then
		local Model = v2.SeatPart:FindFirstAncestorWhichIsA("Model")
		if Model and Model.PrimaryPart then
			return Model
		end
	end

	local ClientVehicles = workspace:FindFirstChild("ClientVehicles")

	if ClientVehicles then
		for _, child in ipairs(ClientVehicles:GetChildren()) do
			if child:IsA("Model") and child.PrimaryPart then
				local v3 = child:FindFirstChild("Owner") or child:FindFirstChild("OwnerId")
				if v3 and tostring(v3.Value) == tostring(LocalPlayer.UserId) then
					return child
				end
			end
		end
	end

	local Vehicles = workspace:FindFirstChild("Vehicles")

	if Vehicles then
		for _, child1 in ipairs(Vehicles:GetChildren()) do
			if child1:IsA("Model") and child1.PrimaryPart then
				local v4 = child1:FindFirstChild("Owner") or child1:FindFirstChild("OwnerId")
				if v4 and tostring(v4.Value) == tostring(LocalPlayer.UserId) then
					return child1
				end
			end
		end
	end

	return nil
end

local vector3 = Vector3.new(-430.027802, 16.270004, -2685.431885)
local vector31 = Vector3.new(-151.377426, 15.555029, -1847.769653)
local vector32 = Vector3.new(-54.91703, 19.453793, -1277.16687)
local vector33 = Vector3.new(65.043793, 34.410358, -93.328514)
local vector34 = Vector3.new(68.038658, 34.420864, 1385.373291)
local v10 = table.pack(Vector3.new(-676.156006, 13.498877, 4975.567383))
tbl4[1], tbl4[2], tbl4[3], tbl4[4], tbl4[5] = vector3, vector31, vector32, vector33, vector34
local v11 = table.pack(table.unpack(v10, 1, v10.n))
table.move(v11, 1, v11.n, 6, tbl4)

local tbl5 = {
	Default = tbl4,
	SafeGrind = {Vector3.new(-34564, 34, -32842), Vector3.new(-18218, 34, -469)}
}

local flag6 = false
local v25
local v26
local num3 = 250

local function func40()
	VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
	task.wait(0.1)
	VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
	task.wait(0.5)
end

local function func41()
	local v1 = os.clock() + 30

	while os.clock() < v1 do
		local Character = LocalPlayer.Character

		if Character and Character.Parent then
			local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")
			local HumanoidRootPart1 = Character:FindFirstChild("HumanoidRootPart")

			if
				Humanoid
					and HumanoidRootPart1
					and Humanoid.Health > 0
					and Humanoid:GetState() ~= Enum.HumanoidStateType.Dead
			then
				HumanoidRootPart = HumanoidRootPart1
				v8 = Character
				return true
			end
		end

		task.wait(0.2)
	end

	v5("Auto Drive: timed out waiting for character respawn")
	return false
end

local function func42(arg1)
	local v1 = v8 and v8:FindFirstChildWhichIsA("Humanoid")

	if v1 and v1.SeatPart then
		func40()
	end

	local SafeGrind = tbl5.SafeGrind
	local v2 = SafeGrind[#SafeGrind]

	if HumanoidRootPart and HumanoidRootPart.Parent then
		HumanoidRootPart.CFrame = CFrame.new(v2) * CFrame.new(0, 3, 0)
	end

	task.wait(0.5)
	func38(arg1)
	local v3 = os.clock() + 15
	local v4

-- https://leakd.fr
	repeat
		task.wait(0.2)
		v4 = func39()
	until v4 and v4.PrimaryPart or os.clock() >= v3

	if not v4 or not v4.PrimaryPart then
		v5("Vehicle not found after spawn (15s timeout)")
		return nil, nil
	end

	local VehicleSeat = v4:FindFirstChildWhichIsA("VehicleSeat", true)

	if VehicleSeat then
		local v6 = v8 and v8:FindFirstChildWhichIsA("Humanoid")
		if v6 then
			VehicleSeat:Sit(v6)
			task.wait(0.3)
		end
	end

	v26 = v4
	return v4, VehicleSeat
end

local function func43()
	module:Notify({Title = "Auto Drive", Content = "Finding fastest car...", Duration = 3})
	local v1, v2 = func37()

	if not v1 then
		module:Notify(
			{
				Title = "Auto Drive",
				Content = "No owned cars found. Make sure your data has loaded.",
				Duration = 6
			}
		)
		flag6 = false
		return
	end

	if v2 > 0 then
		num3 = v2
	else
		task.wait(2)
		local v3 = func36(v1)

		if v3 > 0 then
			num3 = v3
		end
	end

	pcall(function()
		UIElements.AutoDriveSpeed:Set(num3)
	end)
	module:Notify(
		{
			Title = "Auto Drive",
			Content = string.format("Spawning %s (top speed: %d mph)...", v1, num3),
			Duration = 4
		}
	)
	local v4, v6 = func42(v1)
	local v7 = v4
	local v9 = v6

	if not v7 then
		module:Notify(
			{
				Title = "Auto Drive",
				Content = "Vehicle failed to appear after spawn — stopping.",
				Duration = 5
			}
		)
		flag6 = false
		return
	end

	local v10 = func36(v1)

	if v10 > 0 and v10 ~= num3 then
		pcall(function()
			UIElements.AutoDriveSpeed:Set(num3)
		end)
	end

	local SafeGrind = tbl5.SafeGrind
	local v11 = #SafeGrind
	local v12 = v11
	local num = -1
	local v13 = os.clock()

	local function func(arg1)
		v5("Auto Drive: " .. arg1 .. " — respawning")
		module:Notify({Title = "Auto Drive", Content = arg1 .. " — respawning...", Duration = 3})

		if v7 and v7.PrimaryPart then
			pcall(function()
				v7.PrimaryPart.AssemblyLinearVelocity = Vector3.zero
				v7.PrimaryPart.AssemblyAngularVelocity = Vector3.zero
			end)
		end

		if not func41() then
			flag6 = false
			return false
		end

		func40()
		local num1 = 1
		local flag = false

		while true do
			local v2, v3 = func42(v1)
			v9 = v3
			v7 = v2

			if v7 then
				flag = true
			else
				v5(string.format("Auto Drive: spawn attempt %d/3 failed", num1))

				if num1 < 3 then
					task.wait(2)
				end

				num1 = num1 + 1

				if not (num1 > 3) then
					continue
				end
			end

			break
		end

		if not flag then
			module:Notify(
				{
					Title = "Auto Drive",
					Content = "Failed to spawn after 3 tries — stopping.",
					Duration = 6
				}
			)
			flag6 = false
			return false
		end

		v12 = v11
		num = -1
		v13 = os.clock()
		return true
	end

	while flag6 do
		if not v7 or not v7.PrimaryPart or not v7.Parent then
			if not func("Vehicle despawned") then
				break
			end
			task.wait()
		else
			local v14 = v7
			local FindFirstChildWhichIsA = v7.FindFirstChildWhichIsA
			v26 = v7
			v9 = FindFirstChildWhichIsA(v14, "VehicleSeat", true)

			if v9 then
				local v15 = v8 and v8:FindFirstChildWhichIsA("Humanoid")
				if not v15 or v15.Health <= 0 or v15:GetState() == Enum.HumanoidStateType.Dead then
					v5("Auto Drive: player dead — waiting for respawn")

					if not func41() then
						break
					end

					task.wait(0.5)
				elseif v9.Occupant ~= v15 then
					if not func("Ejected from vehicle") then
						break
					end
					task.wait()
				else
					local v16 = SafeGrind[v12]
					local Position = v7.PrimaryPart.Position
					local X = v16.X
					local new = Vector3.new
					local X1 = Position.X
					local Z = v16.Z
					local Z1 = Position.Z
					local v17 = new(X - X1, 0, Z - Z1)
					local Magnitude = v17.Magnitude

					if Magnitude < 120 then
						v5(string.format(">> Auto Drive: reached waypoint %d/%d", v12, v11))
						v12 = v12 + num

						if v12 < 1 then
							num = 1
							v12 = math.min(2, v11)
							module:Notify(
								{
									Title = "Auto Drive",
									Content = "Reversing — heading back.",
									Duration = 3
								}
							)
						elseif v12 > v11 then
							num = -1
							v12 = math.max(1, v11 - 1)
							module:Notify(
								{
									Title = "Auto Drive",
									Content = "Reversing — heading back.",
									Duration = 3
								}
							)
						end

						v13 = os.clock()
						task.wait()
					else
						local Unit = v17.Unit
						local v18 = num3 * 1.5454545454545454

						if
							(v12 == 1 and num == -1 or v12 == v11 and num == 1) and Magnitude < 500
						then
							v18 = v18 * math.max(0.3, Magnitude / 500)
						end

						local PrimaryPart = v7.PrimaryPart
						local X2 = Unit.X
						local new1 = Vector3.new
						local PrimaryPart1 = v7.PrimaryPart
						PrimaryPart.AssemblyLinearVelocity = new1(
							X2 * v18,
							PrimaryPart1.AssemblyLinearVelocity.Y,
							Unit.Z * v18
						)
						local vector3 = Vector3.new(
							v7.PrimaryPart.CFrame.LookVector.X,
							0,
							v7.PrimaryPart.CFrame.LookVector.Z
						)

						if vector3.Magnitude > 0 then
							local v19 = vector3.Unit:Cross(Unit)
							v7.PrimaryPart.AssemblyAngularVelocity = Vector3.new(0, v19.Y * 6, 0)
						end

						if v7.PrimaryPart.AssemblyLinearVelocity.Magnitude >= 3 then
							v13 = os.clock()
						elseif os.clock() - v13 > 5 then
							if not func("Vehicle stuck") then
								break
							end
						end

						task.wait()
					end
				end
			else
				if not func("No seat found") then
					break
				end
				task.wait()
			end
		end
	end

	if v7 and v7.PrimaryPart then
		v7.PrimaryPart.AssemblyLinearVelocity = Vector3.zero
		v7.PrimaryPart.AssemblyAngularVelocity = Vector3.zero
	end

	v26 = nil
end

local function func44()
	if v25 then
		return
	end

	func9()
	task.spawn(v7, "/api/status", {feature = "Auto Drive", action = "Started", stats = func13()})
	v25 = task.spawn(function()
		v5("=== Auto Drive STARTED ===")
		func43()
		v5("=== Auto Drive STOPPED ===")
		flag6 = false
		v25 = nil
		pcall(function()
			UIElements.AutoDrive:Set(false)
		end)
	end)
end

local installShutdown = v4.installShutdown

local function func45()
	task.spawn(v7, "/api/status", {feature = "Auto Drive", action = "Stopped", stats = func13()})
	flag6 = false

	if v25 then
		task.cancel(v25)
		v25 = nil
	end

	if v26 and v26.PrimaryPart then
		pcall(function()
			v26.PrimaryPart.AssemblyLinearVelocity = Vector3.zero
			v26.PrimaryPart.AssemblyAngularVelocity = Vector3.zero
		end)
	end

	v26 = nil
	v5("Auto Drive stopped")
end

installShutdown(function()
	pcall(function()
		v4.post(
			"/api/session-end",
			{stats = func13(), sessionDuration = math.floor(os.clock() - tbl.sessionStart)}
		)
	end)
	func22()
	func33()
	func45()
end)

local function func46(arg1)
	if not arg1 or arg1 == "" then
		return
	end
	pcall(function()
		if makefolder and not (isfolder and isfolder("Index")) then
			makefolder("Index")
		end
		if writefile then
			writefile("Index/drivingempire_theme.txt", arg1)
		end
	end)
end

local function func47()
	local ok, result = pcall(function()
		if isfile and isfile("Index/drivingempire_theme.txt") then
			return readfile("Index/drivingempire_theme.txt")
		end
	end)

	if ok and result and result ~= "" then
		return result
	end

	return "Dark"
end

pcall(function()
	module:SetTheme(func47())
end)
local Window = module:CreateWindow(
	{
		Title = "[ Index ] v1.4.7",
		Icon = "zap",
		Author = "Driving Empire v1.4.7",
		Folder = "DrivingEmpire",
		ToggleKey = Enum.KeyCode.K
	}
)
local tbl6 = {}
local tbl7 = {Delivery = Window:Tab({Title = "Delivery", Icon = "package"})}
tbl7.Delivery:Section({Title = "Controls"})
tbl6.AutoDelivery = tbl7.Delivery:Toggle(
	{
		Title = "Auto Delivery",
		Desc = "Works on foot only. Do not use while in a car.",
		Value = false,
		Callback = function(value)
			flag5 = value
			if value then
				func32()
			else
				func33()
			end
		end,
	}
)
local tbl8 = {Easy = "Safe", Hard = "HighRisk"}
tbl6.DeliveryDifficulty = tbl7.Delivery:Dropdown(
	{
		Title = "Difficulty",
		Values = {"Easy", "Hard"},
		Value = "Easy",
		Callback = function(value)
			str1 = tbl8[value] or "Safe"
		end,
	}
)
tbl6.DeliveryPackageCount = tbl7.Delivery:Slider(
	{
		Title = "Packages Per Trip",
		Value = {Min = 1, Max = 8, Default = num2},
		Step = 1,
		Flag = "DeliveryPackageCount",
		Callback = function(value)
			num2 = value
		end,
	}
)
tbl7.Arrest = Window:Tab({Title = "Auto Arrest", Icon = "shield-alert"})
tbl7.Arrest:Section({Title = "Controls"})
tbl6.Autoarrest = tbl7.Arrest:Toggle(
	{
		Title = "Auto Arrest",
		Value = false,
		Callback = function(value)
			flag = value
			if value then
				func21()
			else
				func22()
			end
		end,
	}
)
tbl6.AutoHop = tbl7.Arrest:Toggle(
	{
		Title = "Auto Hop",
		Value = false,
		Flag = "AutoHop",
		Callback = function(value)
			if value and v4.isPotassium() then
				flag1 = false
				module:Notify(
					{
						Title = "Auto Hop Unavailable",
						Content = "Potassium doesn't support auto-loading scripts after a server hop. Auto Hop disabled.",
						Duration = 7
					}
				)
				pcall(function()
					tbl6.AutoHop:Set(false)
				end)
				return
			end

			flag1 = value

			if not value then
				func4()
			end
		end,
	}
)
tbl7.Arrest:Button(
	{
		Title = "Next Player",
		Callback = function()
			if flag then
				flag2 = true
			end
		end,
	}
)
local num4 = 0
tbl7.Arrest:Button(
	{
		Title = "Server Hop",
		Callback = function()
			if v4.isPotassium() and os.clock() - num4 > 10 then
				num4 = os.clock()
				module:Notify(
					{
						Title = "Server Hop",
						Content = "Potassium doesn't support auto-loading scripts after a hop. To hop anyway, press the button again.",
						Duration = 7
					}
				)
				return
			end

			num4 = 0
			serverHop()
		end,
	}
)
tbl7.AutoDrive = Window:Tab({Title = "Auto Drive", Icon = "car"})
tbl7.AutoDrive:Section({Title = "Mileage Farmer"})
tbl7.AutoDrive:Paragraph(
	{
		Title = "Auto Drive",
		Desc = "Automatically spawns your fastest owned car and drives it along a fixed route in reverse (waypoint 6→1, looping) to accumulate miles/studs driven."
	}
)
tbl6.AutoDrive = tbl7.AutoDrive:Toggle(
	{
		Title = "Auto Drive",
		Value = false,
		Callback = function(value)
			flag6 = value
			if value then
				func44()
			else
				func45()
			end
		end,
	}
)
tbl6.AutoDriveSpeed = tbl7.AutoDrive:Slider(
	{
		Title = "Drive Speed (mph)",
		Value = {Min = 50, Max = 450, Default = num3},
		Step = 5,
		Flag = "AutoDriveSpeed",
		Callback = function(value)
			num3 = value
		end,
	}
)
tbl7.Stats = Window:Tab({Title = "Stats", Icon = "bar-chart-3"})
tbl7.Stats:Section({Title = "Session Statistics"})
local v12 = tbl7.Stats:Paragraph({Title = "Session Stats", Desc = "Loading..."})

local function func48(arg1)
	if arg1 >= 1000000 then
		return string.format("$%.2fM", arg1 / 1000000)
	end

	if arg1 >= 1000 then
		return string.format("$%.1fK", arg1 / 1000)
	end

	return "$" .. tostring(arg1)
end

local function func49()
	os.clock()
	local str = "—"
	local v1 = (v17 or os.clock()) - tbl.sessionStart

	if v1 > 30 and tbl.deliveryEarnings > 0 then
		local v2 = math.floor(tbl.deliveryEarnings / v1 * 3600)
		str = func48(v2) .. "/hr"
	end

	local v3 =
		tbl.deliveryCycles > 0 and func48(math.floor(tbl.deliveryEarnings / tbl.deliveryCycles))
			or "—"
	local str1 = "Unavailable"

	if not v20 or not v20.Parent then
		v20 = func8()
	end

	if v20 then
		local v4 = func7(v20)
		if v4 then
			str1 = func6(v4)
		end
	end

	local str2 = "—"

	if flag6 and v21 and tbl.mileageTracked then
		local v5 = (v16 or os.clock()) - v21
		if v5 > 10 and tbl.mileage > 0 then
			local v6 = math.floor(tbl.mileage / v5 * 3600)
			str2 = func6(v6) .. "/hr"
		end
	end

	local v7 = func11()
	local v8 = (tbl.totalEarnings or 0) + tbl.deliveryEarnings + v7
	local v9 = math.max(v18 or 0, v17 or 0)

	if v9 == 0 then
		v9 = os.clock()
	end

	local v10 = v9 - tbl.sessionStart

	if v10 > 30 and v8 > 0 then
		local v11 = v8 / v10
		local v13 = math.floor(v11 * 3600)
		func48(v13)
	end

	local tbl1 = {}
	tbl1[1],
	tbl1[2],
	tbl1[3],
	tbl1[4],
	tbl1[5],
	tbl1[6],
	tbl1[7],
	tbl1[8],
	tbl1[9],
	tbl1[10],
	tbl1[11] =
		"Session Time: " .. func5(),
		"Server Hops: " .. tbl.serverHops,
		"Criminals Followed: " .. tbl.criminalsFollowed,
		"Mileage: " .. str1,
		"Mileage / hr: " .. str2,
		"",
		"── Delivery ──",
		"Deliveries Done: " .. tbl.deliveryCycles,
		"Delivery Earnings: " .. func48(tbl.deliveryEarnings),
		"Avg per Drop-off: " .. v3,
		"Delivery $/hr: " .. str
	local v14 = table.concat(tbl1, "\n")

	if v12 then
		local ok, result = pcall(function()
			v12:SetTitle("Session Stats")
			v12:SetDesc(v14)
		end)
		if not ok then
			warn("Failed to update stats paragraph: " .. tostring(result))
		end
	end
end

task.spawn(function()
	while true do
		if flag3 then
			flag3 = false
			func49()
		end
		task.wait(2)
	end
end)
tbl7.Stats:Button(
	{
		Title = "Refresh Stats",
		Callback = function()
			func49()
		end,
	}
)
local flag7 = false
local v27
tbl7.Stats:Toggle(
	{
		Title = "Notify Est. Hourly Earnings",
		Value = false,
		Flag = "NotifyHourly",
		Callback = function(value)
			flag7 = value

			if v27 then
				task.cancel(v27)
				v27 = nil
			end

			if value then
				v27 = task.spawn(function()
					while flag7 do
						task.wait(15)

						if not flag7 then
							break
						end

						local v1 = os.clock()
						local v2 = v1 - tbl.sessionStart
						local v3 = func11()
						local v4 = (tbl.totalEarnings or 0) + tbl.deliveryEarnings + v3
						local v5 = v2 > 30

						if v5 then
							local v6 = v4 / v2
							v5 = math.floor(v6 * 3600)
						end

						v5 = v5 or 0
						local v7

						if v5 >= 1000000 then
							v7 = string.format("$%.2fM/hr", v5 / 1000000)
						elseif v5 >= 1000 then
							v7 = string.format("$%.1fK/hr", v5 / 1000)
						else
							v7 = "$" .. tostring(v5) .. "/hr"
						end

						module:Notify({Title = "Est. Hourly Earnings", Content = v7, Duration = 5})
					end
				end)
			end
		end,
	}
)
tbl7.Stats:Section({Title = "Info"})
tbl7.Stats:Paragraph({Title = "Discord", Desc = "discord.gg/RhdPCbZNUZ"})
tbl7.Stats:Button(
	{
		Title = "Copy Discord Link",
		Callback = function()
			if setclipboard then
				setclipboard("https://discord.gg/RhdPCbZNUZ")
				module:Notify(
					{
						Title = "Copied!",
						Content = "Discord invite link copied to clipboard.",
						Duration = 3
					}
				)
			else
				module:Notify({Title = "Discord", Content = "discord.gg/RhdPCbZNUZ", Duration = 5})
			end
		end,
	}
)

local tbl9 = {
	url = "",
	enabled = false,
	interval = 60,
	spoilerName = false,
	sendServerHops = true,
	sendArrest = false,
	sendSessionTime = true,
	sendServer = true,
	lastSent = 0
}

local v28

local function func50()
	local tbl1 = {}
	os.clock()
	local str = "Unavailable"

	if not v20 or not v20.Parent then
		v20 = func8()
	end

	if v20 then
		local v1 = func7(v20)
		if v1 then
			str = func6(v1)
		end
	end

	local str1 = "—"

	if flag6 and v21 and tbl.mileageTracked then
		local v2 = (v16 or os.clock()) - v21
		if v2 > 10 and tbl.mileage > 0 then
			str1 = func6(math.floor(tbl.mileage / v2 * 3600)) .. "/hr"
		end
	end

	local v3 = LocalPlayer.DisplayName .. " (@" .. LocalPlayer.Name .. ")"

	if tbl9.spoilerName then
		v3 = "||" .. v3 .. "||"
	end

	table.insert(tbl1, {name = "Player", value = v3, inline = true})

	if tbl9.sendSessionTime then
		table.insert(tbl1, {name = "Session Time", value = func5(), inline = true})
	end

	if tbl9.sendServer then
		table.insert(
			tbl1,
			{
				name = "Server",
				value = tostring(#Players:GetPlayers())
					.. "/" .. tostring(Players.MaxPlayers) .. " players",
				inline = true
			}
		)
	end

	table.insert(
		tbl1,
		{name = "Deliveries Done", value = tostring(tbl.deliveryCycles), inline = true}
	)
	table.insert(
		tbl1,
		{name = "Delivery Earnings", value = func48(tbl.deliveryEarnings), inline = true}
	)
	table.insert(
		tbl1,
		{
			name = "Avg per Delivery",
			value = tbl.deliveryCycles > 0
				and func48(math.floor(tbl.deliveryEarnings / tbl.deliveryCycles))
				or "—",
			inline = true
		}
	)
	table.insert(tbl1, {name = "Mileage", value = str, inline = true})
	table.insert(tbl1, {name = "Mileage / hr", value = str1, inline = true})

	if tbl9.sendDropOffs then
		table.insert(tbl1, {name = "Drop-Offs", value = tostring(tbl.dropOffs), inline = true})
	end

	if tbl9.sendEarnings then
		table.insert(
			tbl1,
			{name = "Total Earnings", value = "$" .. tostring(tbl.totalEarnings), inline = true}
		)
	end

	if tbl9.sendBounty then
		table.insert(
			tbl1,
			{name = "Current Bounty", value = "$" .. tostring((func11())), inline = true}
		)
	end

	if tbl9.sendServerHops then
		table.insert(tbl1, {name = "Server Hops", value = tostring(tbl.serverHops), inline = true})
	end

	if tbl9.sendGiveBack then
		table.insert(
			tbl1,
			{name = "Give Back Cycles", value = tostring(tbl.giveBackCycles), inline = true}
		)
		table.insert(
			tbl1,
			{name = "Surrenders", value = tostring(tbl.giveBackSurrenders), inline = true}
		)
	end

	if tbl9.sendArrest then
		table.insert(
			tbl1,
			{name = "Criminals Followed", value = tostring(tbl.criminalsFollowed), inline = true}
		)
	end

	return
		{
			embeds = {
				{
					title = "Index Stats Update",
					color = 5793266,
					fields = tbl1,
					footer = {text = "Index | Driving Empire"},
					timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")
				}
			}
		}
end

local function func51()
	if not tbl9.enabled or tbl9.url == "" or not httpRequest then
		return
	end

	pcall(function()
		httpRequest(
			{
				Url = tbl9.url,
				Method = "POST",
				Headers = {["Content-Type"] = "application/json"},
				Body = HttpService:JSONEncode((func50()))
			}
		)
	end)
	tbl9.lastSent = os.clock()
end

local function func52()
	if v28 then
		pcall(function()
			task.cancel(v28)
		end)
		v28 = nil
	end

	if not tbl9.enabled then
		return
	end

	v28 = task.spawn(function()
		while tbl9.enabled do
			func51()
			task.wait(tbl9.interval)
		end
	end)
end

tbl7.Help = Window:Tab({Title = "Help", Icon = "help-circle"})
tbl7.Help:Section({Title = "Pick a topic"})

local tbl10 = {
	["Getting Started"] = "Open a tab on the left, flip a toggle on, and the script does the work.\nYour choices save automatically — next time you run the script, everything is how you left it.\nOn mobile, a floating OPEN UI button lets you hide and show this menu.",
	["ATM Farm"] = "ATM Autofarm: walks to ATMs, robs them, repeat. Leave it on and go do something else.\nAuto Dropoff: every few ATMs it drives to the drop-off and cashes in your money so you don't lose it when you die.\nAuto Bail: if a Security NPC gets close to you, the script bails out instead of getting caught.\nDrop Off Now: cash in right now, without waiting for the next auto drop-off.",
	["Auto Arrest"] = "Turns you into a cop bot: finds a wanted player, chases them, and cuffs them.\nAuto Hop: if there are no wanted players in the server, hop to a new one and pick up Auto Arrest right where it left off — leave it on overnight and it'll keep finding fresh servers to farm bounties in.\nNext Player: you don't like the current target? Tap this to skip to a different one.",
	["Give Back"] = "Lets another player arrest you so they get the bounty reward. Good for trading bounty with a friend.\nMin Bounty: only trigger if your bounty is at least this high. Set to 0 to always trigger.\nSurrender To: type a username so only that player can collect. Leave empty for anyone.",
	Stats = "A live scoreboard for your current session. Shows session time, criminals followed, server hops, and delivery stats (drop-offs completed, total earned, avg per delivery, $/hr).\nRefresh Stats: force the numbers to update if they look stuck.",
	["Settings — Webhook"] = "Sends your stats to a Discord channel on a timer, so you can watch progress from your phone.\n1) In Discord: Server Settings → Integrations → Webhooks → New Webhook → Copy URL.\n2) Paste the URL into 'Webhook URL' here.\n3) Turn on 'Enable Webhook'. Pick how often it should post under 'Send Interval'.\nSend Now: post an update immediately so you can check it's working.",
	["Settings — Privacy & Data"] = "Spoiler Player Name: hides your username behind Discord's black spoiler bars, so people who see the channel can't read it unless they click.\nData To Include: each toggle is one type of stat. Turn off anything you don't want showing up in Discord.",
	Delivery = "Enable Auto Delivery and the script handles the whole delivery job loop for you — no setup needed.\nIt starts a delivery session, teleports to the package pickup, waits to collect all packages, then teleports to the drop-off and delivers them. Repeats until you turn it off.\nEarnings are tracked in the Stats tab: total earned, per-delivery average, and $/hr.",
	["Auto Drive"] = "Sit in any car, then enable Auto Drive — the script steers it along a fixed 6-point route in reverse to rack up miles/studs driven.\nIf you're not in a car when you enable it, a prompt will ask you to spawn one. The script won't spawn or delete cars itself.\nMiles count because the car is physically driven on the ground by the game engine, not teleported.",
	["Settings — Farming"] = "Use Hold E: the old way of robbing ATMs. It's slower, but works on executors where the fast method fails. Turn it on if ATM Autofarm seems broken."
}

local tbl11 = {
	"Getting Started",
	"Auto Arrest",
	"Delivery",
	"Auto Drive",
	"Stats",
	"Settings — Webhook",
	"Settings — Privacy & Data"
}

local v13 = tbl7.Help:Paragraph(
	{
		Title = "No topic selected",
		Desc = "Click the dropdown above and pick a topic — info will appear here."
	}
)
tbl7.Help:Dropdown(
	{
		Title = "Help Topic",
		Values = tbl11,
		Flag = "HelpTopic",
		Callback = function(value)
			local v1 = type(value) == "table" and value[1] or value

			if not v1 or v1 == "" then
				return
			end

			local v2 = tbl10[v1]

			if v2 and v13 then
				v13:SetTitle(v1)
				v13:SetDesc(v2)
			end
		end,
	}
)
tbl7.Settings = Window:Tab({Title = "Settings", Icon = "settings"})
tbl7.Settings:Section({Title = "Themes"})
tbl7.Settings:Dropdown(
	{
		Title = "Theme",
		Values = {
			"Dark",
			"Light",
			"Rose",
			"Plant",
			"Red",
			"Indigo",
			"Sky",
			"Violet",
			"Amber",
			"Emerald",
			"Midnight",
			"Crimson",
			"Mellowsi"
		},
		Value = func47(),
		Callback = function(value)
			local v1 = type(value) == "table" and value[1] or value
			if v1 and v1 ~= "" then
				pcall(function()
					module:SetTheme(v1)
				end)
				func46(v1)
			end
		end,
	}
)
tbl7.Settings:Section({Title = "Rewards"})
local flag8 = true
local v14
local Settings = tbl7.Settings

local function func53()
	local Remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")

	if not Remotes then
		return
	end

	local PlayRewards = Remotes:FindFirstChild("PlayRewards")

	if not PlayRewards then
		return
	end

	local num = 1
	local num1 = 1

	repeat
		local v1 = num1
		local ok, result = pcall(function()
			PlayRewards:FireServer(v1, false)
		end)

		if not ok then
			local str = tostring(result)
			v6("game", "PlayRewards FireServer[" .. v1 .. "] failed: " .. str)
		end

		num = num + 1
		num1 = num
	until num > 7
end

tbl6.CollectRewards = Settings:Toggle(
	{
		Title = "Collect Rewards (every 5 min)",
		Value = true,
		Flag = "CollectRewards",
		Callback = function(value)
			local valueRef = value
			flag8 = value

			if value then
				valueRef = not v14
			end

			if valueRef then
				v14 = task.spawn(function()
					while flag8 do
						func53()
						local num = 0

						while flag8 and num < 300 do
							task.wait(1)
							num = num + 1
						end
					end
					v14 = nil
				end)
			end
		end,
	}
)
v14 = task.spawn(function()
	while flag8 do
		func53()
		local num = 0

		while flag8 and num < 300 do
			task.wait(1)
			num = num + 1
		end
	end
	v14 = nil
end)
tbl7.Settings:Button(
	{
		Title = "Open Tuning Kits (x8)",
		Callback = function()
			game:GetService("ReplicatedStorage")
				:WaitForChild("Remotes")
				:WaitForChild("OpenGacha")
				:InvokeServer(unpack({"Pack_Parts_Store", {Amount = 8}}))
		end,
	}
)
tbl7.Settings:Button(
	{
		Title = "Buy Tuning Kits (x10)",
		Callback = function()
			local tbl = {}

			tbl[1], tbl[2], tbl[3] =
				"TenTuningKits",
				"Cash",
				{
					Category_0 = "Crates",
					ShopTab = "Cash",
					Source = "Shop",
					DoNotifySuccess = true,
					PurchaseId = "1F47C2D4-ED7E-4C2A-B388-829FA3BF0407",
					Category_1 = "TuningKits"
				}

			game:GetService("ReplicatedStorage")
				:WaitForChild("Remotes")
				:WaitForChild("TryPurchaseProductYield")
				:InvokeServer(unpack(tbl))
		end,
	}
)
tbl7.Webhooks = Window:Tab({Title = "Webhooks", Icon = "webhook"})
tbl7.Webhooks:Section({Title = "Discord Webhook"})
tbl6.WebhookURL = tbl7.Webhooks:Input(
	{
		Title = "Webhook URL",
		Value = "",
		PlaceholderText = "https://discord.com/api/webhooks/...",
		RemoveTextAfterFocusLost = false,
		Flag = "WebhookURL",
		Callback = function(value)
			tbl9.url = value
		end,
	}
)
tbl6.WebhookEnabled = tbl7.Webhooks:Toggle(
	{
		Title = "Enable Webhook (send periodic stats updates)",
		Value = false,
		Flag = "WebhookEnabled",
		Callback = function(value)
			tbl9.enabled = value
			if value then
				func52()
			elseif v28 then
				pcall(function()
					task.cancel(v28)
				end)
				v28 = nil
			end
		end,
	}
)
tbl7.Webhooks:Section({Title = "Timing"})
tbl6.WebhookInterval = tbl7.Webhooks:Dropdown(
	{
		Title = "Send Interval",
		Values = {
			"30 seconds",
			"1 minute",
			"2 minutes",
			"5 minutes",
			"10 minutes",
			"15 minutes",
			"30 minutes"
		},
		Value = "1 minute",
		MultipleOptions = false,
		Flag = "WebhookInterval",
		Callback = function(value)
			tbl9.interval =
				({
					["30 seconds"] = 30,
					["1 minute"] = 60,
					["2 minutes"] = 120,
					["5 minutes"] = 300,
					["10 minutes"] = 600,
					["15 minutes"] = 900,
					["30 minutes"] = 1800
				})[type(value) == "table" and value[1] or value]
					or 60
			if tbl9.enabled then
				func52()
			end
		end,
	}
)
tbl7.Webhooks:Button(
	{
		Title = "Send Now",
		Callback = function()
			if tbl9.url == "" then
				module:Notify(
					{Title = "Webhook", Content = "Enter a webhook URL first.", Duration = 3}
				)
				return
			end

			func51()
			module:Notify({Title = "Webhook", Content = "Stats update sent!", Duration = 3})
		end,
	}
)
tbl7.Webhooks:Section({Title = "Privacy"})
tbl6.WebhookSpoilerName = tbl7.Webhooks:Toggle(
	{
		Title = "Spoiler Player Name (hide behind Discord spoiler tags)",
		Value = false,
		Flag = "WebhookSpoilerName",
		Callback = function(value)
			tbl9.spoilerName = value
		end,
	}
)
tbl7.Webhooks:Section({Title = "Data To Include"})
tbl6.WH_ATMs = tbl7.Webhooks:Toggle(
	{
		Title = "ATM Stats (robbed / failed counts)",
		Value = true,
		Flag = "WH_ATMs",
		Callback = function(value)
			tbl9.sendATMs = value
		end,
	}
)
tbl6.WH_DropOffs = tbl7.Webhooks:Toggle(
	{
		Title = "Drop-Offs",
		Value = true,
		Flag = "WH_DropOffs",
		Callback = function(value)
			tbl9.sendDropOffs = value
		end,
	}
)
tbl6.WH_Earnings = tbl7.Webhooks:Toggle(
	{
		Title = "Total Earnings",
		Value = true,
		Flag = "WH_Earnings",
		Callback = function(value)
			tbl9.sendEarnings = value
		end,
	}
)
tbl6.WH_Bounty = tbl7.Webhooks:Toggle(
	{
		Title = "Current Bounty",
		Value = true,
		Flag = "WH_Bounty",
		Callback = function(value)
			tbl9.sendBounty = value
		end,
	}
)
tbl6.WH_ServerHops = tbl7.Webhooks:Toggle(
	{
		Title = "Server Hops",
		Value = true,
		Flag = "WH_ServerHops",
		Callback = function(value)
			tbl9.sendServerHops = value
		end,
	}
)
tbl6.WH_SessionTime = tbl7.Webhooks:Toggle(
	{
		Title = "Session Time",
		Value = true,
		Flag = "WH_SessionTime",
		Callback = function(value)
			tbl9.sendSessionTime = value
		end,
	}
)
tbl6.WH_Server = tbl7.Webhooks:Toggle(
	{
		Title = "Server Info (player count, max players)",
		Value = true,
		Flag = "WH_Server",
		Callback = function(value)
			tbl9.sendServer = value
		end,
	}
)
tbl6.WH_GiveBack = tbl7.Webhooks:Toggle(
	{
		Title = "Give Back Stats (cycles + surrenders)",
		Value = true,
		Flag = "WH_GiveBack",
		Callback = function(value)
			tbl9.sendGiveBack = value
		end,
	}
)
tbl6.WH_Arrest = tbl7.Webhooks:Toggle(
	{
		Title = "Arrest Stats (criminals followed)",
		Value = true,
		Flag = "WH_Arrest",
		Callback = function(value)
			tbl9.sendArrest = value
		end,
	}
)

if func3() then
	v5(">> Auto Hop marker found, resuming Auto Arrest on this server")
	flag1 = true

	local function func54()
		tbl6.AutoHop:Set(true)
	end

	flag = true
	pcall(func54)
	pcall(function()
		tbl6.Autoarrest:Set(true)
	end)
	task.spawn(function()
		local PlayerGui = LocalPlayer:WaitForChild("PlayerGui", 10)

		if not PlayerGui then
			return
		end

		local tbl = {"play", "spawn", "start", "continue", "enter", "begin", "join"}

		local function func(arg1)
			if not (arg1:IsA("TextButton") or arg1:IsA("ImageButton")) then
				return false
			end

			if not arg1.Visible or arg1.AbsoluteSize.X < 40 or arg1.AbsoluteSize.Y < 20 then
				return false
			end

			local v1 = (arg1.Name or ""):lower()
			local v2 = " " .. (arg1:IsA("TextButton") and arg1.Text or ""):lower()
			local v3 = v1 .. v2

			for _, v4 in ipairs(tbl) do
				if v3:find(v4, 1, true) then
					return true
				end
			end

			return false
		end

		local function func1(arg1)
			local v1 = firesignal or fire_signal

			if v1 then
				for _, v2 in
					ipairs({"Activated", "MouseButton1Click", "MouseButton1Down", "MouseButton1Up"})
				do
					local v3 = arg1[v2]
					if v3 then
						pcall(v1, v3)
					end
				end
			end

			local v4 = arg1.AbsolutePosition + arg1.AbsoluteSize / 2
			local VirtualInputManager = game:GetService("VirtualInputManager")
			pcall(function()
				VirtualInputManager:SendMouseButtonEvent(v4.X, v4.Y, 0, true, game, 0)
				task.wait(0.05)
				VirtualInputManager:SendMouseButtonEvent(v4.X, v4.Y, 0, false, game, 0)
			end)
			local FullName = arg1:GetFullName()
			v5(
				("Dismissed play splash: %s @ (%d, %d)").format(
					"Dismissed play splash: %s @ (%d, %d)",
					FullName,
					v4.X,
					v4.Y
				)
			)
		end

		local function func2()
			for _, descendant in ipairs(PlayerGui:GetDescendants()) do
				local ok, result = pcall(func, descendant)
				if ok and result then
					return descendant
				end
			end
		end

		local v1 = os.clock() + 30

		while os.clock() < v1 do
			local v2 = func2()

			if v2 then
				func1(v2)
				task.wait(0.5)
				local v3 = func2()

				if v3 and v3 ~= v2 then
					task.wait(0.3)
					func1(v3)
				end

				return
			end

			task.wait(0.4)
		end

		v5("No play splash button found within 30s")
	end)
	task.delay(15, func21)
end

if v9 then
	v9.Toggle(
		"autoarrest",
		"Auto Arrest",
		function(arg1)
			flag = arg1

			if arg1 then
				func21()
			else
				func22()
			end

			pcall(function()
				tbl6.Autoarrest:Set(arg1)
			end)
		end
	)
	v9.Toggle(
		"autoDelivery",
		"Auto Delivery",
		function(arg1)
			flag5 = arg1

			if arg1 then
				func32()
			else
				func33()
			end

			pcall(function()
				tbl6.AutoDelivery:Set(arg1)
			end)
		end
	)
	v9.Button(
		"dropOff",
		"Drop Off Now",
		function()
			doDropOff()
		end
	)
	v9.Button(
		"serverHop",
		"Server Hop",
		function()
			serverHop()
		end
	)
	v9.Button(
		"nextPlayer",
		"Next Player",
		function()
			if flag then
				flag2 = true
			end
		end
	)
	v9.Button(
		"refreshStats",
		"Refresh Stats",
		function()
			func49()
		end
	)
	v9.Input(
		"giveBackMinBounty",
		"Min Bounty",
		{default = "0", numeric = true},
		function(arg1)
			local num = tonumber(arg1)
			local pcallRef, func

			pcallRef, giveBackMinBounty, func =
				pcall,
				num or 0,
				function()
					tbl6.GiveBackMinBounty:Set(tostring(giveBackMinBounty))
				end

			pcallRef(func)
		end
	)
	v9.Input(
		"giveBackTarget",
		"Surrender To",
		"",
		function(arg1)
			local v1 = (arg1 or ""):match("^%s*(.-)%s*$") or ""

			if v1 == "" then
				giveBackTarget = nil
			else
				giveBackTarget = v1
			end

			pcall(function()
				tbl6.GiveBackTarget:Set(v1)
			end)
		end
	)
	v9.Status("sessionTime", "Session Time")
	v9.Status("currentTarget", "Current Target")
	task.spawn(function()
		while true do
			pcall(function()
				v9.SetStatus("sessionTime", func5())
				v9.SetStatus("currentTarget", str ~= "" and str or "None")
			end)
			task.wait(2)
		end
	end)
	v9.Start()
	v5("Index Hub controls registered and started")
end

v5(
	"Server hop persistence: queueteleport="
		.. tostring(queueteleport) .. " type=" .. typeof(queueteleport)
)
task.spawn(function()
	local flag = false
	while true do
		if not flag then
			if Players:FindFirstChild("ThatError_404") then
				flag = true
				module:Notify(
					{
						Title = "Developer Joined",
						Content = "The script developer joined your server, say hi!",
						Duration = 10
					}
				)
				v5("Developer ThatError_404 joined the server")
			end
		end
		task.wait(10)
	end
end)

-- https://leakd.fr

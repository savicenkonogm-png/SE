local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("AdminCheatGui") then
	playerGui.AdminCheatGui:Destroy()
end

local antiLaserEnabled = false
local flyEnabled = false
local flySpeed = 60
local menuMinimized = false
local activeTab = "main"

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AdminCheatGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local toggleFloatBtn = Instance.new("TextButton")
toggleFloatBtn.Name = "ToggleMenuBtn"
toggleFloatBtn.Size = UDim2.new(0, 44, 0, 44)
toggleFloatBtn.Position = UDim2.new(0, 15, 0.5, -22)
toggleFloatBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
toggleFloatBtn.Text = "⚡"
toggleFloatBtn.TextColor3 = Color3.fromRGB(0, 210, 255)
toggleFloatBtn.TextSize = 22
toggleFloatBtn.Font = Enum.Font.GothamBold
toggleFloatBtn.AutoButtonColor = true
toggleFloatBtn.Parent = screenGui

local floatCorner = Instance.new("UICorner")
floatCorner.CornerRadius = UDim.new(1, 0)
floatCorner.Parent = toggleFloatBtn

local floatStroke = Instance.new("UIStroke")
floatStroke.Color = Color3.fromRGB(0, 210, 255)
floatStroke.Thickness = 2
floatStroke.Parent = toggleFloatBtn

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 320, 0, 300)
mainFrame.Position = UDim2.new(0.5, -160, 0.5, -150)
mainFrame.BackgroundColor3 = Color3.fromRGB(18, 19, 26)
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 14)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(65, 70, 95)
mainStroke.Thickness = 1.5
mainStroke.Parent = mainFrame

local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 42)
topBar.BackgroundColor3 = Color3.fromRGB(26, 28, 38)
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 14)
topCorner.Parent = topBar

local topFix = Instance.new("Frame")
topFix.Size = UDim2.new(1, 0, 0, 10)
topFix.Position = UDim2.new(0, 0, 1, -10)
topFix.BackgroundColor3 = Color3.fromRGB(26, 28, 38)
topFix.BorderSizePixel = 0
topFix.Parent = topBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -90, 1, 0)
titleLabel.Position = UDim2.new(0, 14, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "⚡ CHEAT MENU"
titleLabel.TextColor3 = Color3.fromRGB(240, 245, 255)
titleLabel.TextSize = 16
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = topBar

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 30, 0, 30)
minimizeBtn.Position = UDim2.new(1, -68, 0.5, -15)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(42, 45, 60)
minimizeBtn.Text = "_"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.TextSize = 16
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Parent = topBar

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 8)
minCorner.Parent = minimizeBtn

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -34, 0.5, -15)
closeBtn.BackgroundColor3 = Color3.fromRGB(220, 55, 70)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 14
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = topBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeBtn.Parent = closeBtn

local tabsBar = Instance.new("Frame")
tabsBar.Name = "TabsBar"
tabsBar.Size = UDim2.new(1, -24, 0, 32)
tabsBar.Position = UDim2.new(0, 12, 0, 48)
tabsBar.BackgroundTransparency = 1
tabsBar.Parent = mainFrame

local mainTabBtn = Instance.new("TextButton")
mainTabBtn.Size = UDim2.new(0.5, -4, 1, 0)
mainTabBtn.Position = UDim2.new(0, 0, 0, 0)
mainTabBtn.BackgroundColor3 = Color3.fromRGB(0, 160, 220)
mainTabBtn.Text = "Головна"
mainTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
mainTabBtn.TextSize = 13
mainTabBtn.Font = Enum.Font.GothamBold
mainTabBtn.Parent = tabsBar

local mainTabCorner = Instance.new("UICorner")
mainTabCorner.CornerRadius = UDim.new(0, 8)
mainTabCorner.Parent = mainTabBtn

local playersTabBtn = Instance.new("TextButton")
playersTabBtn.Size = UDim2.new(0.5, -4, 1, 0)
playersTabBtn.Position = UDim2.new(0.5, 4, 0, 0)
playersTabBtn.BackgroundColor3 = Color3.fromRGB(32, 35, 48)
playersTabBtn.Text = "Гравці"
playersTabBtn.TextColor3 = Color3.fromRGB(190, 200, 220)
playersTabBtn.TextSize = 13
playersTabBtn.Font = Enum.Font.GothamBold
playersTabBtn.Parent = tabsBar

local playersTabCorner = Instance.new("UICorner")
playersTabCorner.CornerRadius = UDim.new(0, 8)
playersTabCorner.Parent = playersTabBtn

local mainPage = Instance.new("Frame")
mainPage.Name = "MainPage"
mainPage.Size = UDim2.new(1, -24, 1, -88)
mainPage.Position = UDim2.new(0, 12, 0, 84)
mainPage.BackgroundTransparency = 1
mainPage.Visible = true
mainPage.Parent = mainFrame

local playersPage = Instance.new("Frame")
playersPage.Name = "PlayersPage"
playersPage.Size = UDim2.new(1, -24, 1, -88)
playersPage.Position = UDim2.new(0, 12, 0, 84)
playersPage.BackgroundTransparency = 1
playersPage.Visible = false
playersPage.Parent = mainFrame

local function switchTab(tabName)
	activeTab = tabName
	if tabName == "main" then
		mainPage.Visible = true
		playersPage.Visible = false
		mainTabBtn.BackgroundColor3 = Color3.fromRGB(0, 160, 220)
		mainTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		playersTabBtn.BackgroundColor3 = Color3.fromRGB(32, 35, 48)
		playersTabBtn.TextColor3 = Color3.fromRGB(190, 200, 220)
	else
		mainPage.Visible = false
		playersPage.Visible = true
		playersTabBtn.BackgroundColor3 = Color3.fromRGB(220, 60, 80)
		playersTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		mainTabBtn.BackgroundColor3 = Color3.fromRGB(32, 35, 48)
		mainTabBtn.TextColor3 = Color3.fromRGB(190, 200, 220)
	end
end

mainTabBtn.MouseButton1Click:Connect(function()
	switchTab("main")
end)

playersTabBtn.MouseButton1Click:Connect(function()
	switchTab("players")
end)

local function createToggleButton(nameText, posY)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 44)
	btn.Position = UDim2.new(0, 0, 0, posY)
	btn.BackgroundColor3 = Color3.fromRGB(30, 32, 44)
	btn.Text = ""
	btn.AutoButtonColor = false
	btn.Parent = mainPage

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = btn

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(50, 54, 72)
	stroke.Thickness = 1
	stroke.Parent = btn

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -75, 1, 0)
	label.Position = UDim2.new(0, 14, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = nameText
	label.TextColor3 = Color3.fromRGB(230, 235, 245)
	label.TextSize = 14
	label.Font = Enum.Font.GothamSemibold
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = btn

	local statusPill = Instance.new("Frame")
	statusPill.Size = UDim2.new(0, 52, 0, 24)
	statusPill.Position = UDim2.new(1, -64, 0.5, -12)
	statusPill.BackgroundColor3 = Color3.fromRGB(60, 64, 80)
	statusPill.Parent = btn

	local pillCorner = Instance.new("UICorner")
	pillCorner.CornerRadius = UDim.new(1, 0)
	pillCorner.Parent = statusPill

	local statusText = Instance.new("TextLabel")
	statusText.Size = UDim2.new(1, 0, 1, 0)
	statusText.BackgroundTransparency = 1
	statusText.Text = "OFF"
	statusText.TextColor3 = Color3.fromRGB(200, 205, 215)
	statusText.TextSize = 11
	statusText.Font = Enum.Font.GothamBold
	statusText.Parent = statusPill

	return btn, statusPill, statusText, stroke
end

local laserBtn, laserPill, laserStatus, laserStroke = createToggleButton("🛡️ Захист від лазерів", 4)
local flyBtn, flyPill, flyStatus, flyStroke = createToggleButton("🕊️ Політ (Fly)", 56)

local speedFrame = Instance.new("Frame")
speedFrame.Size = UDim2.new(1, 0, 0, 42)
speedFrame.Position = UDim2.new(0, 0, 0, 108)
speedFrame.BackgroundColor3 = Color3.fromRGB(26, 28, 38)
speedFrame.Parent = mainPage

local speedCorner = Instance.new("UICorner")
speedCorner.CornerRadius = UDim.new(0, 10)
speedCorner.Parent = speedFrame

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, -95, 1, 0)
speedLabel.Position = UDim2.new(0, 14, 0, 0)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Швидкість польоту: 60"
speedLabel.TextColor3 = Color3.fromRGB(190, 200, 220)
speedLabel.TextSize = 13
speedLabel.Font = Enum.Font.GothamMedium
speedLabel.TextXAlignment = Enum.TextXAlignment.Left
speedLabel.Parent = speedFrame

local minusBtn = Instance.new("TextButton")
minusBtn.Size = UDim2.new(0, 32, 0, 28)
minusBtn.Position = UDim2.new(1, -76, 0.5, -14)
minusBtn.BackgroundColor3 = Color3.fromRGB(45, 48, 65)
minusBtn.Text = "-"
minusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minusBtn.TextSize = 18
minusBtn.Font = Enum.Font.GothamBold
minusBtn.Parent = speedFrame

local minusCorner = Instance.new("UICorner")
minusCorner.CornerRadius = UDim.new(0, 8)
minusCorner.Parent = minusBtn

local plusBtn = Instance.new("TextButton")
plusBtn.Size = UDim2.new(0, 32, 0, 28)
plusBtn.Position = UDim2.new(1, -38, 0.5, -14)
plusBtn.BackgroundColor3 = Color3.fromRGB(45, 48, 65)
plusBtn.Text = "+"
plusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
plusBtn.TextSize = 18
plusBtn.Font = Enum.Font.GothamBold
plusBtn.Parent = speedFrame

local plusCorner = Instance.new("UICorner")
plusCorner.CornerRadius = UDim.new(0, 8)
plusCorner.Parent = plusBtn

local hintLabel = Instance.new("TextLabel")
hintLabel.Size = UDim2.new(1, 0, 0, 20)
hintLabel.Position = UDim2.new(0, 0, 0, 156)
hintLabel.BackgroundTransparency = 1
hintLabel.Text = "[E] Сховати меню | Space / Ctrl - висота"
hintLabel.TextColor3 = Color3.fromRGB(120, 130, 155)
hintLabel.TextSize = 11
hintLabel.Font = Enum.Font.Gotham
hintLabel.Parent = mainPage

local killAllBtn = Instance.new("TextButton")
killAllBtn.Size = UDim2.new(1, 0, 0, 34)
killAllBtn.Position = UDim2.new(0, 0, 0, 0)
killAllBtn.BackgroundColor3 = Color3.fromRGB(185, 35, 55)
killAllBtn.Text = "💀 Вбити всіх гравців"
killAllBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
killAllBtn.TextSize = 13
killAllBtn.Font = Enum.Font.GothamBold
killAllBtn.Parent = playersPage

local killAllCorner = Instance.new("UICorner")
killAllCorner.CornerRadius = UDim.new(0, 8)
killAllCorner.Parent = killAllBtn

local playersScroll = Instance.new("ScrollingFrame")
playersScroll.Size = UDim2.new(1, 0, 1, -40)
playersScroll.Position = UDim2.new(0, 0, 0, 40)
playersScroll.BackgroundColor3 = Color3.fromRGB(24, 26, 36)
playersScroll.BorderSizePixel = 0
playersScroll.ScrollBarThickness = 4
playersScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
playersScroll.Parent = playersPage

local scrollCorner = Instance.new("UICorner")
scrollCorner.CornerRadius = UDim.new(0, 10)
scrollCorner.Parent = playersScroll

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 6)
listLayout.SortOrder = Enum.SortOrder.Name
listLayout.Parent = playersScroll

local listPad = Instance.new("UIPadding")
listPad.PaddingTop = UDim.new(0, 6)
listPad.PaddingBottom = UDim.new(0, 6)
listPad.PaddingLeft = UDim.new(0, 6)
listPad.PaddingRight = UDim.new(0, 6)
listPad.Parent = playersScroll

local function isCharacterHidden(char)
	if not char or not char:IsA("Model") then
		return false
	end
	local marker = char:FindFirstChild("invisible")
	if marker and marker:IsA("BoolValue") then
		return marker.Value
	end
	for _, obj in ipairs(char:GetDescendants()) do
		if obj:IsA("BasePart") and obj.Name ~= "HumanoidRootPart" and obj.Transparency < 0.95 then
			return false
		end
	end
	return true
end

local function killTargetPlayer(targetPlr)
	if not targetPlr or not targetPlr.Character then return end
	local char = targetPlr.Character
	local hum = char:FindFirstChildOfClass("Humanoid")
	local hrp = char:FindFirstChild("HumanoidRootPart")

	if hum then
		hum.Health = 0
		hum:ChangeState(Enum.HumanoidStateType.Dead)
	end

	local myChar = player.Character
	local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
	if myHrp and hrp then
		local prevCFrame = myHrp.CFrame
		myHrp.CFrame = hrp.CFrame * CFrame.new(0, 0, -2)
		task.delay(0.15, function()
			if myHrp and myHrp.Parent then
				myHrp.CFrame = prevCFrame
			end
		end)
	end

	task.delay(0.2, function()
		if hum and hum.Parent and hum.Health > 0 and hrp and hrp.Parent then
			hrp.CFrame = CFrame.new(0, -5000, 0)
		end
	end)
end

killAllBtn.MouseButton1Click:Connect(function()
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player then
			killTargetPlayer(plr)
		end
	end
end)

local function refreshPlayerList()
	for _, child in ipairs(playersScroll:GetChildren()) do
		if child:IsA("Frame") then
			child:Destroy()
		end
	end

	local count = 0
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player then
			count += 1
			local row = Instance.new("Frame")
			row.Size = UDim2.new(1, 0, 0, 36)
			row.BackgroundColor3 = Color3.fromRGB(32, 35, 48)
			row.Parent = playersScroll

			local rowCorner = Instance.new("UICorner")
			rowCorner.CornerRadius = UDim.new(0, 8)
			rowCorner.Parent = row

			local nameLbl = Instance.new("TextLabel")
			nameLbl.Size = UDim2.new(1, -78, 1, 0)
			nameLbl.Position = UDim2.new(0, 10, 0, 0)
			nameLbl.BackgroundTransparency = 1
			local tag = isCharacterHidden(plr.Character) and " [INV]" or ""
			nameLbl.Text = plr.DisplayName .. " (@" .. plr.Name .. ")" .. tag
			nameLbl.TextColor3 = Color3.fromRGB(235, 240, 250)
			nameLbl.TextSize = 12
			nameLbl.Font = Enum.Font.GothamSemibold
			nameLbl.TextXAlignment = Enum.TextXAlignment.Left
			nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
			nameLbl.Parent = row

			local killBtn = Instance.new("TextButton")
			killBtn.Size = UDim2.new(0, 62, 0, 26)
			killBtn.Position = UDim2.new(1, -68, 0.5, -13)
			killBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 70)
			killBtn.Text = "Вбити"
			killBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
			killBtn.TextSize = 11
			killBtn.Font = Enum.Font.GothamBold
			killBtn.Parent = row

			local killCorner = Instance.new("UICorner")
			killCorner.CornerRadius = UDim.new(0, 6)
			killCorner.Parent = killBtn

			killBtn.MouseButton1Click:Connect(function()
				killTargetPlayer(plr)
			end)
		end
	end

	playersScroll.CanvasSize = UDim2.new(0, 0, 0, math.max(0, count * 42 + 12))
end

refreshPlayerList()
Players.PlayerAdded:Connect(refreshPlayerList)
Players.PlayerRemoving:Connect(refreshPlayerList)

local function updateToggleVisual(state, pill, textLabel, stroke)
	if state then
		TweenService:Create(pill, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(0, 200, 120)}):Play()
		TweenService:Create(stroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(0, 200, 120)}):Play()
		textLabel.Text = "ON"
		textLabel.TextColor3 = Color3.fromRGB(15, 25, 20)
	else
		TweenService:Create(pill, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 64, 80)}):Play()
		TweenService:Create(stroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(50, 54, 72)}):Play()
		textLabel.Text = "OFF"
		textLabel.TextColor3 = Color3.fromRGB(200, 205, 215)
	end
end

local hazardKeywords = {"laser", "kill", "lava", "damage", "trap", "spike", "dead", "hurt"}
local disabledParts = {}

local function isHazardPart(part)
	if not part:IsA("BasePart") then return false end
	local lowerName = string.lower(part.Name)
	for _, word in ipairs(hazardKeywords) do
		if string.find(lowerName, word) then
			return true
		end
	end
	if part.Material == Enum.Material.Neon and (part.BrickColor == BrickColor.new("Really red") or part.BrickColor == BrickColor.new("Bright red")) then
		return true
	end
	return false
end

local function applyAntiLaserWorld(enable)
	if enable then
		for _, obj in ipairs(workspace:GetDescendants()) do
			if isHazardPart(obj) and obj.CanTouch then
				disabledParts[obj] = true
				obj.CanTouch = false
			end
		end
	else
		for part, _ in pairs(disabledParts) do
			if part and part.Parent then
				part.CanTouch = true
			end
		end
		table.clear(disabledParts)
	end
end

workspace.DescendantAdded:Connect(function(obj)
	if antiLaserEnabled and isHazardPart(obj) and obj.CanTouch then
		disabledParts[obj] = true
		obj.CanTouch = false
	end
end)

local healthConn = nil
local function setupCharacterProtection(char)
	local hum = char:WaitForChild("Humanoid", 5)
	if not hum then return end

	if healthConn then
		healthConn:Disconnect()
	end

	healthConn = hum.HealthChanged:Connect(function(newHealth)
		if antiLaserEnabled and newHealth < hum.MaxHealth then
			hum.Health = hum.MaxHealth
		end
	end)

	hum:SetStateEnabled(Enum.HumanoidStateType.Dead, not antiLaserEnabled)
end

if player.Character then
	setupCharacterProtection(player.Character)
end
player.CharacterAdded:Connect(setupCharacterProtection)

laserBtn.MouseButton1Click:Connect(function()
	antiLaserEnabled = not antiLaserEnabled
	updateToggleVisual(antiLaserEnabled, laserPill, laserStatus, laserStroke)
	applyAntiLaserWorld(antiLaserEnabled)

	local char = player.Character
	if char then
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum:SetStateEnabled(Enum.HumanoidStateType.Dead, not antiLaserEnabled)
			if antiLaserEnabled then
				hum.Health = hum.MaxHealth
			end
		end
	end
end)

local bodyGyro = nil
local bodyVelocity = nil
local flyConnection = nil

local function stopFly()
	if flyConnection then
		flyConnection:Disconnect()
		flyConnection = nil
	end
	if bodyGyro then
		bodyGyro:Destroy()
		bodyGyro = nil
	end
	if bodyVelocity then
		bodyVelocity:Destroy()
		bodyVelocity = nil
	end
	local char = player.Character
	if char then
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum.PlatformStand = false
		end
	end
end

local function startFly()
	stopFly()
	local char = player.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hrp or not hum then return end

	hum.PlatformStand = true

	bodyGyro = Instance.new("BodyGyro")
	bodyGyro.P = 9e4
	bodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
	bodyGyro.CFrame = hrp.CFrame
	bodyGyro.Parent = hrp

	bodyVelocity = Instance.new("BodyVelocity")
	bodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
	bodyVelocity.Velocity = Vector3.zero
	bodyVelocity.Parent = hrp

	flyConnection = RunService.RenderStepped:Connect(function()
		if not flyEnabled or not char or not char.Parent or not hrp or not hrp.Parent then
			stopFly()
			return
		end

		local cam = workspace.CurrentCamera
		if not cam then return end

		hum.PlatformStand = true
		bodyGyro.CFrame = cam.CFrame

		local moveDir = Vector3.zero
		local humMove = hum.MoveDirection

		if humMove.Magnitude > 0 then
			local camLook = cam.CFrame.LookVector
			local camRight = cam.CFrame.RightVector
			local flatLook = Vector3.new(camLook.X, 0, camLook.Z).Unit
			local flatRight = Vector3.new(camRight.X, 0, camRight.Z).Unit

			local forwardDot = humMove:Dot(flatLook)
			local rightDot = humMove:Dot(flatRight)
			moveDir = (camLook * forwardDot) + (camRight * rightDot)
		end

		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
			moveDir = moveDir + Vector3.new(0, 1, 0)
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
			moveDir = moveDir - Vector3.new(0, 1, 0)
		end

		if moveDir.Magnitude > 0 then
			bodyVelocity.Velocity = moveDir.Unit * flySpeed
		else
			bodyVelocity.Velocity = Vector3.zero
		end
	end)
end

flyBtn.MouseButton1Click:Connect(function()
	flyEnabled = not flyEnabled
	updateToggleVisual(flyEnabled, flyPill, flyStatus, flyStroke)
	if flyEnabled then
		startFly()
	else
		stopFly()
	end
end)

player.CharacterAdded:Connect(function()
	task.wait(0.2)
	if flyEnabled then
		startFly()
	end
end)

minusBtn.MouseButton1Click:Connect(function()
	flySpeed = math.max(10, flySpeed - 15)
	speedLabel.Text = "Швидкість польоту: " .. tostring(flySpeed)
end)

plusBtn.MouseButton1Click:Connect(function()
	flySpeed = math.min(500, flySpeed + 15)
	speedLabel.Text = "Швидкість польоту: " .. tostring(flySpeed)
end)

minimizeBtn.MouseButton1Click:Connect(function()
	menuMinimized = not menuMinimized
	if menuMinimized then
		TweenService:Create(mainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 320, 0, 42)}):Play()
		minimizeBtn.Text = "+"
	else
		TweenService:Create(mainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 320, 0, 300)}):Play()
		minimizeBtn.Text = "_"
	end
end)

closeBtn.MouseButton1Click:Connect(function()
	antiLaserEnabled = false
	flyEnabled = false
	applyAntiLaserWorld(false)
	stopFly()
	screenGui:Destroy()
end)

toggleFloatBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = not mainFrame.Visible
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.E then
		mainFrame.Visible = not mainFrame.Visible
	end
end)

local dragging = false
local dragInput, dragStart, startPos

topBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = mainFrame.Position

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

topBar.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - dragStart
		mainFrame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

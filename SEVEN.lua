local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local godRemote = ReplicatedStorage:WaitForChild("ToggleGodMode", 10)

if playerGui:FindFirstChild("AdminCheatGui") then
	playerGui.AdminCheatGui:Destroy()
end

local antiLaserEnabled = false
local flyEnabled = false
local flySpeed = 60
local menuMinimized = false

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
mainFrame.Size = UDim2.new(0, 310, 0, 250)
mainFrame.Position = UDim2.new(0.5, -155, 0.5, -125)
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
closeCorner.Parent = closeBtn

local contentFrame = Instance.new("Frame")
contentFrame.Name = "Content"
contentFrame.Size = UDim2.new(1, -24, 1, -54)
contentFrame.Position = UDim2.new(0, 12, 0, 48)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainFrame

local function createToggleButton(nameText, posY)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 46)
	btn.Position = UDim2.new(0, 0, 0, posY)
	btn.BackgroundColor3 = Color3.fromRGB(30, 32, 44)
	btn.Text = ""
	btn.AutoButtonColor = false
	btn.Parent = contentFrame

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

local laserBtn, laserPill, laserStatus, laserStroke = createToggleButton("🛡️ Захист від лазерів", 6)
local flyBtn, flyPill, flyStatus, flyStroke = createToggleButton("🕊️ Політ (Fly)", 62)

local speedFrame = Instance.new("Frame")
speedFrame.Size = UDim2.new(1, 0, 0, 44)
speedFrame.Position = UDim2.new(0, 0, 0, 118)
speedFrame.BackgroundColor3 = Color3.fromRGB(26, 28, 38)
speedFrame.Parent = contentFrame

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
minusBtn.Size = UDim2.new(0, 32, 0, 30)
minusBtn.Position = UDim2.new(1, -76, 0.5, -15)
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
plusBtn.Size = UDim2.new(0, 32, 0, 30)
plusBtn.Position = UDim2.new(1, -38, 0.5, -15)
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
hintLabel.Position = UDim2.new(0, 0, 0, 170)
hintLabel.BackgroundTransparency = 1
hintLabel.Text = "[E] Сховати меню | Space / Ctrl - висота"
hintLabel.TextColor3 = Color3.fromRGB(120, 130, 155)
hintLabel.TextSize = 11
hintLabel.Font = Enum.Font.Gotham
hintLabel.Parent = contentFrame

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

	if godRemote then
		godRemote:FireServer(antiLaserEnabled)
	end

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
		TweenService:Create(mainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 310, 0, 42)}):Play()
		minimizeBtn.Text = "+"
	else
		TweenService:Create(mainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 310, 0, 250)}):Play()
		minimizeBtn.Text = "_"
	end
end)

closeBtn.MouseButton1Click:Connect(function()
	antiLaserEnabled = false
	flyEnabled = false
	applyAntiLaserWorld(false)
	if godRemote then
		godRemote:FireServer(false)
	end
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

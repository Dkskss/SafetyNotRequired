local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Player = game:GetService("Players").LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "IndustrialInterface"
ScreenGui.IgnoreGuiInset = true
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local PanelContainer = Instance.new("CanvasGroup")
PanelContainer.Size = UDim2.new(0, 850, 0, 450)
PanelContainer.Position = UDim2.new(0.5, 0, 0.5, 0)
PanelContainer.AnchorPoint = Vector2.new(0.5, 0.5)
PanelContainer.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
PanelContainer.BorderSizePixel = 0
PanelContainer.GroupTransparency = 1
PanelContainer.Visible = false
PanelContainer.Parent = ScreenGui

local PanelStroke = Instance.new("UIStroke")
PanelStroke.Thickness = 1
PanelStroke.Color = Color3.fromRGB(255, 255, 255)
PanelStroke.Transparency = 0.88
PanelStroke.Parent = PanelContainer

local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 180, 1, 0)
Sidebar.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = PanelContainer

local SelectionIndicator = Instance.new("Frame")
SelectionIndicator.Size = UDim2.new(0, 3, 0, 20)
SelectionIndicator.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SelectionIndicator.BorderSizePixel = 0
SelectionIndicator.Visible = false
SelectionIndicator.Parent = Sidebar

local MainContainer = Instance.new("Frame")
MainContainer.Name = "MainContent"
MainContainer.Size = UDim2.new(1, -220, 1, -80)
MainContainer.Position = UDim2.new(0, 200, 0, 70)
MainContainer.BackgroundTransparency = 1
MainContainer.Parent = PanelContainer

local OthersContainer = Instance.new("Frame")
OthersContainer.Name = "OthersContent"
OthersContainer.Size = UDim2.new(1, -220, 1, -80)
OthersContainer.Position = UDim2.new(0, 200, 0, 70)
OthersContainer.BackgroundTransparency = 1
OthersContainer.Visible = false
OthersContainer.Parent = PanelContainer

local DragHeader = Instance.new("Frame")
DragHeader.Size = UDim2.new(1, 0, 0, 50)
DragHeader.BackgroundTransparency = 1
DragHeader.ZIndex = 10
DragHeader.Parent = PanelContainer

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -180, 0, 40)
TitleLabel.Position = UDim2.new(0, 180, 0, 15)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Font = Enum.Font.RobotoMono
TitleLabel.Text = "DOBLOS IS POOPOO"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 16
TitleLabel.Parent = PanelContainer

local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -45, 0, 12)
CloseButton.BackgroundTransparency = 1
CloseButton.Font = Enum.Font.RobotoMono
CloseButton.Text = "×"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 28
CloseButton.ZIndex = 11
CloseButton.Parent = PanelContainer

local ConfirmPopup = Instance.new("CanvasGroup")
ConfirmPopup.Size = UDim2.new(0, 260, 0, 130)
ConfirmPopup.Position = UDim2.new(0.5, 0, 0.5, 0)
ConfirmPopup.AnchorPoint = Vector2.new(0.5, 0.5)
ConfirmPopup.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
ConfirmPopup.BorderSizePixel = 0
ConfirmPopup.GroupTransparency = 1
ConfirmPopup.Visible = false
ConfirmPopup.ZIndex = 100
ConfirmPopup.Parent = PanelContainer

local PopupLabel = Instance.new("TextLabel")
PopupLabel.Size = UDim2.new(1, 0, 0, 40)
PopupLabel.Position = UDim2.new(0, 0, 0, 15)
PopupLabel.BackgroundTransparency = 1
PopupLabel.Font = Enum.Font.RobotoMono
PopupLabel.Text = "ARE YOU SURE?"
PopupLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
PopupLabel.TextSize = 13
PopupLabel.ZIndex = 101
PopupLabel.Parent = ConfirmPopup

local function CreateToggle(name, pos, parent)
	local Container = Instance.new("Frame")
	Container.Size = UDim2.new(1, 0, 0, 40)
	Container.Position = pos
	Container.BackgroundTransparency = 1
	Container.Parent = parent

	local Label = Instance.new("TextLabel")
	Label.Size = UDim2.new(0.7, 0, 1, 0)
	Label.BackgroundTransparency = 1
	Label.Font = Enum.Font.RobotoMono
	Label.Text = name:upper()
	Label.TextColor3 = Color3.fromRGB(200, 200, 200)
	Label.TextSize = 14
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.Parent = Container

	local BG = Instance.new("Frame")
	BG.Size = UDim2.new(0, 45, 0, 22)
	BG.Position = UDim2.new(1, -50, 0.5, -11)
	BG.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	BG.BorderSizePixel = 0
	BG.Parent = Container

	local Tick = Instance.new("Frame")
	Tick.Size = UDim2.new(0, 16, 0, 16)
	Tick.Position = UDim2.new(0, 3, 0.5, -8)
	Tick.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Tick.BorderSizePixel = 0
	Tick.Parent = BG
	Instance.new("UICorner", Tick).CornerRadius = UDim.new(1, 0)
	Instance.new("UICorner", BG).CornerRadius = UDim.new(1, 0)

	local Button = Instance.new("TextButton")
	Button.Size = UDim2.new(1, 0, 1, 0)
	Button.BackgroundTransparency = 1
	Button.Text = ""
	Button.Parent = BG

	local Toggled = false
	return Button, function()
		Toggled = not Toggled
		local targetPos = Toggled and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
		local targetCol = Toggled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(30, 30, 30)
		local targetTickCol = Toggled and Color3.fromRGB(12, 12, 12) or Color3.fromRGB(255, 255, 255)
		TweenService:Create(Tick, TweenInfo.new(0.25), {Position = targetPos, BackgroundColor3 = targetTickCol}):Play()
		TweenService:Create(BG, TweenInfo.new(0.25), {BackgroundColor3 = targetCol}):Play()
		return Toggled
	end
end

local function CreateButton(name, pos, parent)
	local Container = Instance.new("Frame")
	Container.Size = UDim2.new(1, 0, 0, 40)
	Container.Position = pos
	Container.BackgroundTransparency = 1
	Container.Parent = parent

	local Btn = Instance.new("TextButton")
	Btn.Size = UDim2.new(1, 0, 0, 30)
	Btn.Position = UDim2.new(0, 0, 0.5, -15)
	Btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	Btn.Font = Enum.Font.RobotoMono
	Btn.Text = name:upper()
	Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	Btn.TextSize = 13
	Btn.Parent = Container
	Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 4)

	Btn.MouseEnter:Connect(function() TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45, 45, 45)}):Play() end)
	Btn.MouseLeave:Connect(function() TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(30, 30, 30)}):Play() end)

	return Btn
end

local AutofarmBtn, ToggleFunc = CreateToggle("Autofarm Bobux", UDim2.new(0, 0, 0, 0), MainContainer)
local AutofarmEnabled = false

local AdminBtn = CreateButton("Run Nameless Admin", UDim2.new(0, 0, 0, 0), OthersContainer)
local InfJumpBtn, InfJumpToggle = CreateToggle("Infinite Jump", UDim2.new(0, 0, 0, 45), OthersContainer)
local NoclipBtn, NoclipToggle = CreateToggle("Noclip", UDim2.new(0, 0, 0, 90), OthersContainer)

local InfJumpEnabled = false
local NoclipEnabled = false

AdminBtn.MouseButton1Click:Connect(function()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/ltseverydayyou/Nameless-Admin/main/Source.lua"))()
end)

InfJumpBtn.MouseButton1Click:Connect(function()
	InfJumpEnabled = InfJumpToggle()
end)

NoclipBtn.MouseButton1Click:Connect(function()
	NoclipEnabled = NoclipToggle()
end)

UserInputService.JumpRequest:Connect(function()
	if InfJumpEnabled and Player.Character and Player.Character:FindFirstChildOfClass("Humanoid") then
		Player.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
	end
end)

RunService.Stepped:Connect(function()
	if NoclipEnabled and Player.Character then
		for _, v in pairs(Player.Character:GetDescendants()) do
			if v:IsA("BasePart") and v.CanCollide then
				v.CanCollide = false
			end
		end
	end
end)

local function Teleport(pos)
	local char = Player.Character
	if char and char:FindFirstChild("HumanoidRootPart") then
		char.HumanoidRootPart.CFrame = pos
	end
end

local function RunFarmLogic()
	if not AutofarmEnabled then return end
	local map = workspace:FindFirstChild("map")
	if not map then return end
	local entities = map:FindFirstChild("entities")
	if not entities then return end
	local bobux = entities:FindFirstChild("bobux")
	if bobux then
		local target = bobux:IsA("Model") and (bobux.PrimaryPart or bobux:FindFirstChildWhichIsA("BasePart")) or bobux
		if target then
			Teleport(target.CFrame)
			task.wait(0.5)
			local exit = entities:FindFirstChild("exit")
			if exit then
				local exitTarget = exit:IsA("Model") and (exit.PrimaryPart or exit:FindFirstChildWhichIsA("BasePart")) or exit
				if exitTarget then Teleport(exitTarget.CFrame) end
			end
		end
	end
end

task.spawn(function()
	while true do
		local map = workspace:WaitForChild("map")
		local changed = false
		local c1 = map.ChildAdded:Connect(function() changed = true end)
		local c2 = map.ChildRemoved:Connect(function() changed = true end)
		while not changed do
			if AutofarmEnabled then RunFarmLogic() end
			task.wait(1)
		end
		c1:Disconnect()
		c2:Disconnect()
		task.wait(0.1)
	end
end)

AutofarmBtn.MouseButton1Click:Connect(function()
	AutofarmEnabled = ToggleFunc()
end)

local function CreateSidebarBtn(text, pos)
	local Btn = Instance.new("TextButton")
	Btn.Size = UDim2.new(1, -20, 0, 35)
	Btn.Position = pos
	Btn.BackgroundTransparency = 0.95
	Btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Btn.Font = Enum.Font.RobotoMono
	Btn.Text = text
	Btn.TextColor3 = Color3.fromRGB(150, 150, 150)
	Btn.TextSize = 12
	Btn.Parent = Sidebar
	Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 2)
	return Btn
end

local MainCat = CreateSidebarBtn("MAIN", UDim2.new(0, 10, 0, 70))
local OtherCat = CreateSidebarBtn("OTHERS", UDim2.new(0, 10, 0, 110))

local function SelectCategory(btn)
	SelectionIndicator.Visible = true
	TweenService:Create(SelectionIndicator, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {
		Position = UDim2.new(0, 0, 0, btn.Position.Y.Offset + 7.5)
	}):Play()
	MainCat.TextColor3 = Color3.fromRGB(150, 150, 150)
	OtherCat.TextColor3 = Color3.fromRGB(150, 150, 150)
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	MainContainer.Visible = (btn == MainCat)
	OthersContainer.Visible = (btn == OtherCat)
end

MainCat.MouseButton1Click:Connect(function() SelectCategory(MainCat) end)
OtherCat.MouseButton1Click:Connect(function() SelectCategory(OtherCat) end)

local dragging, dragStart, startPos
DragHeader.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true dragStart = input.Position startPos = PanelContainer.Position
		input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		PanelContainer.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

local YesBtn = Instance.new("TextButton")
YesBtn.Size = UDim2.new(0, 100, 0, 35)
YesBtn.Position = UDim2.new(0, 25, 1, -50)
YesBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
YesBtn.Text = "YES"
YesBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
YesBtn.Font = Enum.Font.RobotoMono
YesBtn.ZIndex = 105
YesBtn.Parent = ConfirmPopup
Instance.new("UICorner", YesBtn).CornerRadius = UDim.new(0, 2)

local NoBtn = Instance.new("TextButton")
NoBtn.Size = UDim2.new(0, 100, 0, 35)
NoBtn.Position = UDim2.new(1, -125, 1, -50)
NoBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
NoBtn.Text = "NO"
NoBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
NoBtn.Font = Enum.Font.RobotoMono
NoBtn.ZIndex = 105
NoBtn.Parent = ConfirmPopup
Instance.new("UICorner", NoBtn).CornerRadius = UDim.new(0, 2)

CloseButton.MouseButton1Click:Connect(function()
	ConfirmPopup.Visible = true
	TweenService:Create(ConfirmPopup, TweenInfo.new(0.4), {GroupTransparency = 0}):Play()
end)

NoBtn.MouseButton1Click:Connect(function()
	local t = TweenService:Create(ConfirmPopup, TweenInfo.new(0.3), {GroupTransparency = 1})
	t:Play() t.Completed:Wait() ConfirmPopup.Visible = false
end)

YesBtn.MouseButton1Click:Connect(function()
	local t = TweenService:Create(PanelContainer, TweenInfo.new(0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
		GroupTransparency = 1
	})
	t:Play() 
	t.Completed:Wait() 
	ScreenGui:Destroy()
end)

local function CreateNotification(message)
	local NotifContainer = Instance.new("CanvasGroup")
	NotifContainer.Size = UDim2.new(0, 300, 0, 48)
	NotifContainer.Position = UDim2.new(0, 40, 0, 40)
	NotifContainer.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
	NotifContainer.BorderSizePixel = 0
	NotifContainer.ZIndex = 500
	NotifContainer.GroupTransparency = 1
	NotifContainer.Parent = ScreenGui
	
	local Label = Instance.new("TextLabel")
	Label.Size = UDim2.new(1, -60, 1, 0)
	Label.Position = UDim2.new(0, 20, 0, 0)
	Label.BackgroundTransparency = 1
	Label.Font = Enum.Font.RobotoMono
	Label.Text = message:upper()
	Label.TextColor3 = Color3.fromRGB(255, 255, 255)
	Label.TextSize = 14
	Label.ZIndex = 501
	Label.Parent = NotifContainer

	local Spinner = Instance.new("Frame")
	Spinner.Size = UDim2.new(0, 6, 0, 6)
	Spinner.Position = UDim2.new(1, -25, 0.5, -3)
	Spinner.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Spinner.ZIndex = 501
	Spinner.Parent = NotifContainer
	
	task.spawn(function()
		TweenService:Create(NotifContainer, TweenInfo.new(0.5), {GroupTransparency = 0}):Play()
		TweenService:Create(Spinner, TweenInfo.new(0.8, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut, -1), {Rotation = 180}):Play()
		task.wait(2)
		local t1 = TweenService:Create(NotifContainer, TweenInfo.new(0.5), {GroupTransparency = 1})
		t1:Play()
		t1.Completed:Wait()
		NotifContainer:Destroy()
		PanelContainer.Visible = true
		TweenService:Create(PanelContainer, TweenInfo.new(0.8, Enum.EasingStyle.Quart), {GroupTransparency = 0}):Play()
		SelectCategory(MainCat)
	end)
end

CreateNotification("Loading...")

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- SCREEN GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "WDSinaHub"
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true

------------------------------------------------
-- LIGHTS
------------------------------------------------
local lights = {}

for i = 1, 2 do
	local light = Instance.new("Frame")
	light.Size = UDim2.new(1.5, 0, 1.5, 0)
	light.Position = UDim2.new(i == 1 and -0.25 or 0.25, 0, -0.25, 0)
	light.BackgroundColor3 = i == 1 and Color3.fromRGB(140, 0, 255) or Color3.fromRGB(0, 170, 255)
	light.BorderSizePixel = 0
	light.Rotation = i == 1 and 25 or -25
	light.BackgroundTransparency = 0.4
	light.Parent = ScreenGui

	local gradient = Instance.new("UIGradient")
	gradient.Transparency = NumberSequence.new{
		NumberSequenceKeypoint.new(0,1),
		NumberSequenceKeypoint.new(0.5,0.2),
		NumberSequenceKeypoint.new(1,1)
	}
	gradient.Parent = light

	table.insert(lights, light)

	task.spawn(function()
		while light.Parent do
			local t1 = TweenService:Create(light, TweenInfo.new(2), {
				Position = UDim2.new(light.Position.X.Scale, 0, 0.1, 0)
			})
			local t2 = TweenService:Create(light, TweenInfo.new(2), {
				Position = UDim2.new(light.Position.X.Scale, 0, -0.25, 0)
			})

			t1:Play()
			t1.Completed:Wait()
			t2:Play()
			t2.Completed:Wait()
		end
	end)
end

------------------------------------------------
-- LOADING
------------------------------------------------
local LoadingFrame = Instance.new("Frame")
LoadingFrame.Size = UDim2.new(0, 500, 0, 120)
LoadingFrame.Position = UDim2.new(0.5, -250, 0.5, -60)
LoadingFrame.BackgroundColor3 = Color3.fromRGB(20,20,20)
LoadingFrame.BorderSizePixel = 0
LoadingFrame.Parent = ScreenGui
Instance.new("UICorner", LoadingFrame)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,40)
Title.BackgroundTransparency = 1
Title.Text = "Loading..."
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true
Title.Parent = LoadingFrame

local BarBG = Instance.new("Frame")
BarBG.Size = UDim2.new(0.8,0,0,25)
BarBG.Position = UDim2.new(0.1,0,0.6,0)
BarBG.BackgroundColor3 = Color3.fromRGB(40,40,40)
BarBG.BorderSizePixel = 0
BarBG.Parent = LoadingFrame
Instance.new("UICorner", BarBG)

local Bar = Instance.new("Frame")
Bar.Size = UDim2.new(0,0,1,0)
Bar.BackgroundColor3 = Color3.fromRGB(120,0,255)
Bar.Parent = BarBG
Instance.new("UICorner", Bar)

local Percent = Instance.new("TextLabel")
Percent.Size = UDim2.new(1,0,1,0)
Percent.BackgroundTransparency = 1
Percent.Text = "0%"
Percent.TextColor3 = Color3.new(1,1,1)
Percent.Font = Enum.Font.GothamBold
Percent.TextScaled = true
Percent.Parent = BarBG

task.spawn(function()
	for i = 0, 100 do
		Bar.Size = UDim2.new(i/100,0,1,0)
		Percent.Text = i.."%"
		task.wait(0.04)
	end
end)

task.wait(4)
LoadingFrame:Destroy()

------------------------------------------------
-- CREDITS
------------------------------------------------
local Credits = Instance.new("TextLabel")
Credits.Size = UDim2.new(1,0,1,0)
Credits.BackgroundTransparency = 1
Credits.Text = "CREDITS: WD_Sina"
Credits.TextColor3 = Color3.fromRGB(80, 170, 255)
Credits.Font = Enum.Font.GothamBlack
Credits.TextScaled = true
Credits.Parent = ScreenGui

local strokeC = Instance.new("UIStroke")
strokeC.Color = Color3.fromRGB(170, 0, 255)
strokeC.Thickness = 3
strokeC.Parent = Credits

task.wait(2)
Credits:Destroy()

for _,v in pairs(lights) do
	v:Destroy()
end

------------------------------------------------
-- MAIN UI
------------------------------------------------
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 600, 0, 400)
Main.Position = UDim2.new(0.5, -300, 0.5, -200)
Main.BackgroundColor3 = Color3.fromRGB(25,25,25)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

Instance.new("UICorner", Main)

local Tab = Instance.new("TextLabel")
Tab.Size = UDim2.new(1,0,0,50)
Tab.BackgroundColor3 = Color3.fromRGB(45,45,45)
Tab.Text = "Main"
Tab.TextColor3 = Color3.new(1,1,1)
Tab.Font = Enum.Font.GothamBold
Tab.TextScaled = true
Tab.Parent = Main

------------------------------------------------
-- MINIMIZE SYSTEM
------------------------------------------------
local minimized = false

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 40, 0, 40)
ToggleBtn.Position = UDim2.new(1, -45, 0, 5)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(120, 0, 255)
ToggleBtn.Text = "—"
ToggleBtn.TextColor3 = Color3.new(1,1,1)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextScaled = true
ToggleBtn.Parent = Main
Instance.new("UICorner", ToggleBtn)

local btnStroke = Instance.new("UIStroke")
btnStroke.Color = Color3.fromRGB(0, 170, 255)
btnStroke.Thickness = 2
btnStroke.Parent = ToggleBtn

-- ORB
local Orb = Instance.new("TextButton")
Orb.Size = UDim2.new(0, 60, 0, 60)
Orb.Position = UDim2.new(1, -80, 0, 20)
Orb.BackgroundColor3 = Color3.fromRGB(120, 0, 255)
Orb.Text = ""
Orb.Visible = false
Orb.Parent = ScreenGui

Instance.new("UICorner", Orb).CornerRadius = UDim.new(1,0)

local orbStroke = Instance.new("UIStroke")
orbStroke.Color = Color3.fromRGB(0, 170, 255)
orbStroke.Thickness = 3
orbStroke.Parent = Orb

local function setMinimized(state)
	minimized = state
	Main.Visible = not state
	Orb.Visible = state
end

ToggleBtn.MouseButton1Click:Connect(function()
	setMinimized(true)
end)

Orb.MouseButton1Click:Connect(function()
	setMinimized(false)
end)

------------------------------------------------
-- AUTO BREAK WALLS
------------------------------------------------
local autoBreakWalls = false

local AutoBreakWalls = Instance.new("TextButton")
AutoBreakWalls.Size = UDim2.new(0, 250, 0, 60)
AutoBreakWalls.Position = UDim2.new(0.08,0,0.2,0)
AutoBreakWalls.BackgroundColor3 = Color3.fromRGB(255,0,0)
AutoBreakWalls.Text = "🧱 AUTO BREAK WALLS [OFF]"
AutoBreakWalls.Parent = Main
Instance.new("UICorner", AutoBreakWalls)

AutoBreakWalls.MouseButton1Click:Connect(function()
	autoBreakWalls = not autoBreakWalls

	if autoBreakWalls then
		AutoBreakWalls.BackgroundColor3 = Color3.fromRGB(0,255,0)
		AutoBreakWalls.Text = "🧱 AUTO BREAK WALLS [ON]"

		task.spawn(function()
			while autoBreakWalls do
				task.wait(0.1)
				game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Events"):WaitForChild("DamageWall"):FireServer()
			end
		end)
	else
		AutoBreakWalls.BackgroundColor3 = Color3.fromRGB(255,0,0)
		AutoBreakWalls.Text = "🧱 AUTO BREAK WALLS [OFF]"
	end
end)

------------------------------------------------
-- AUTO STRONG
------------------------------------------------
local autoStrong = false

local AutoStrong = Instance.new("TextButton")
AutoStrong.Size = UDim2.new(0, 250, 0, 60)
AutoStrong.Position = UDim2.new(0.08,0,0.42,0)
AutoStrong.BackgroundColor3 = Color3.fromRGB(255,0,0)
AutoStrong.Text = "💪 AUTO STRONG [OFF]"
AutoStrong.Parent = Main
Instance.new("UICorner", AutoStrong)

AutoStrong.MouseButton1Click:Connect(function()
	autoStrong = not autoStrong

	if autoStrong then
		AutoStrong.BackgroundColor3 = Color3.fromRGB(0,255,0)
		AutoStrong.Text = "💪 AUTO STRONG [ON]"

		task.spawn(function()
			while autoStrong do
				task.wait(0.1)
				game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Events"):WaitForChild("ClickRemote"):FireServer()
			end
		end)
	else
		AutoStrong.BackgroundColor3 = Color3.fromRGB(255,0,0)
		AutoStrong.Text = "💪 AUTO STRONG [OFF]"
	end
end)

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer

local Points = {
	Vector3.new(-351, -7, -101),
	Vector3.new(-351, -7, 6),
	Vector3.new(-353, -7, 110),
	Vector3.new(-471, -7, -101),
	Vector3.new(-470, -7, 5),
	Vector3.new(-469, -7, 110),
	Vector3.new(-468, -7, 220),
	Vector3.new(-351, -7, 218)
}

local Running = false

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "InstantStealGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Parent = ScreenGui
Main.Size = UDim2.new(0, 220, 0, 70)
Main.Position = UDim2.new(0.5, -110, 0.75, 0)
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Main.BorderSizePixel = 0

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 18)
MainCorner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Thickness = 2
Stroke.Color = Color3.fromRGB(255, 255, 255)
Stroke.Parent = Main

local Button = Instance.new("TextButton")
Button.Parent = Main
Button.Size = UDim2.new(1, -20, 1, -20)
Button.Position = UDim2.new(0, 10, 0, 10)
Button.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Button.TextColor3 = Color3.fromRGB(255, 255, 255)
Button.TextScaled = true
Button.Font = Enum.Font.GothamBold
Button.Text = "Instant Steal"
Button.BorderSizePixel = 0

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 14)
ButtonCorner.Parent = Button

local dragging = false
local dragInput
local dragStart
local startPos

Main.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = Main.Position

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

Main.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement
	or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - dragStart

		Main.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

Button.MouseButton1Down:Connect(function()
	TweenService:Create(
		Button,
		TweenInfo.new(0.1),
		{Size = UDim2.new(1, -25, 1, -25)}
	):Play()
end)

Button.MouseButton1Up:Connect(function()
	TweenService:Create(
		Button,
		TweenInfo.new(0.1),
		{Size = UDim2.new(1, -20, 1, -20)}
	):Play()
end)

Button.MouseButton1Click:Connect(function()
	Running = not Running

	if Running then
		Button.Text = "STOP"

		task.spawn(function()
			local Character = Player.Character or Player.CharacterAdded:Wait()
			local Root = Character:WaitForChild("HumanoidRootPart")

			while Running do
				for _, Pos in ipairs(Points) do
					if not Running then
						break
					end

					Root.CFrame = CFrame.new(Pos)
					task.wait(0.1)
				end
			end
		end)

	else
		Button.Text = "Instant Steal"
	end
end)

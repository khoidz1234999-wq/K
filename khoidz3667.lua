-- LỌ HUB | Redz Style UI (Demo)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "LoHub"
gui.ResetOnSpawn = false
pcall(function()
    gui.Parent = game.CoreGui
end)

-- Main
local main = Instance.new("Frame")
main.Parent = gui
main.Size = UDim2.new(0, 500, 0, 300)
main.Position = UDim2.new(0.25, 0, 0.2, 0)
main.BackgroundColor3 = Color3.fromRGB(15,15,15)
main.Active = true
main.Draggable = true

local corner = Instance.new("UICorner", main)
corner.CornerRadius = UDim.new(0,15)

-- Rainbow border
local stroke = Instance.new("UIStroke", main)
stroke.Thickness = 2

task.spawn(function()
	while true do
		for i = 0, 1, 0.01 do
			stroke.Color = Color3.fromHSV(i,1,1)
			task.wait(0.03)
		end
	end
end)

-- Title
local title = Instance.new("TextLabel")
title.Parent = main
title.Size = UDim2.new(1,0,0,50)
title.BackgroundTransparency = 1
title.Text = "🌈 LỌ HUB"
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.TextColor3 = Color3.new(1,1,1)

-- Fake K rainbow logo
local logo = Instance.new("TextLabel")
logo.Parent = main
logo.Position = UDim2.new(0.03,0,0.12,0)
logo.Size = UDim2.new(0,60,0,60)
logo.Text = "K"
logo.Font = Enum.Font.GothamBlack
logo.TextScaled = true
logo.BackgroundColor3 = Color3.fromRGB(25,25,25)

Instance.new("UICorner", logo).CornerRadius = UDim.new(1,0)

task.spawn(function()
	while true do
		for i = 0,1,0.01 do
			logo.TextColor3 = Color3.fromHSV(i,1,1)
			task.wait()
		end
	end
end)

-- Tabs
local tabs = {"Main","Player","Teleport","Visual","Settings"}

for i,v in ipairs(tabs) do
	local btn = Instance.new("TextButton")
	btn.Parent = main
	btn.Size = UDim2.new(0,100,0,35)
	btn.Position = UDim2.new(0.05,0,0.4 + ((i-1)*0.12),0)
	btn.BackgroundColor3 = Color3.fromRGB(30,30,30)
	btn.Text = v
	btn.TextColor3 = Color3.new(1,1,1)
	btn.Font = Enum.Font.GothamBold
	btn.TextScaled = true
	
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0,10)

	btn.MouseButton1Click:Connect(function()
		print("Selected tab:", v)
	end)
end

-- Open animation
main.Size = UDim2.new(0,0,0,0)
TweenService:Create(
	main,
	TweenInfo.new(0.4, Enum.EasingStyle.Back),
	{Size = UDim2.new(0,500,0,300)}
):Play()
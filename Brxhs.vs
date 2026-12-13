local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Limpiar si ya existe una intro previa
if playerGui:FindFirstChild("VestIntroGui") then
	playerGui.VestIntroGui:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "VestIntroGui"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- Fondo oscuro superpuesto
local overlay = Instance.new("Frame")
overlay.Name = "Overlay"
overlay.Size = UDim2.fromScale(1, 1)
overlay.BackgroundColor3 = Color3.fromRGB(10, 12, 16)
overlay.BackgroundTransparency = 0.25
overlay.BorderSizePixel = 0
overlay.Parent = screenGui

-- Contenedor central
local container = Instance.new("Frame")
container.Name = "Container"
container.AnchorPoint = Vector2.new(0.5, 0.5)
container.Position = UDim2.fromScale(0.5, 0.5)
container.Size = UDim2.fromOffset(420, 180)
container.BackgroundTransparency = 1
container.Parent = overlay

-- Línea superior
local topLine = Instance.new("Frame")
topLine.Name = "TopLine"
topLine.AnchorPoint = Vector2.new(0.5, 0.5)
topLine.Position = UDim2.new(0.5, 0, 0.32, 0)
topLine.Size = UDim2.fromOffset(0, 2)
topLine.BackgroundColor3 = Color3.fromRGB(235, 240, 248)
topLine.BorderSizePixel = 0
topLine.Parent = container

-- Línea inferior
local bottomLine = Instance.new("Frame")
bottomLine.Name = "BottomLine"
bottomLine.AnchorPoint = Vector2.new(0.5, 0.5)
bottomLine.Position = UDim2.new(0.5, 0, 0.68, 0)
bottomLine.Size = UDim2.fromOffset(0, 2)
bottomLine.BackgroundColor3 = Color3.fromRGB(235, 240, 248)
bottomLine.BorderSizePixel = 0
bottomLine.Parent = container

-- Texto superior (Discord)
local topDiscord = Instance.new("TextLabel")
topDiscord.Name = "TopDiscord"
topDiscord.AnchorPoint = Vector2.new(0.5, 0.5)
topDiscord.Position = UDim2.new(0.5, 0, 0.16, 0)
topDiscord.Size = UDim2.new(1, 0, 0, 24)
topDiscord.BackgroundTransparency = 1
topDiscord.Font = Enum.Font.GothamMedium
topDiscord.Text = "discord.gg/vestt"
topDiscord.TextColor3 = Color3.fromRGB(195, 200, 210)
topDiscord.TextTransparency = 1
topDiscord.TextSize = 15
topDiscord.Parent = container

-- Título principal: V e s t
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.AnchorPoint = Vector2.new(0.5, 0.5)
titleLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
titleLabel.Size = UDim2.new(1, 0, 0, 64)
titleLabel.BackgroundTransparency = 1
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Text = "V e s t"
titleLabel.TextColor3 = Color3.fromRGB(245, 248, 255)
titleLabel.TextTransparency = 1
titleLabel.TextSize = 46
titleLabel.Parent = container

-- Degradado plateado / metálico
local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(140, 148, 160)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(130, 138, 150))
})
gradient.Rotation = 90
gradient.Parent = titleLabel

-- Texto inferior (Discord)
local bottomDiscord = Instance.new("TextLabel")
bottomDiscord.Name = "BottomDiscord"
bottomDiscord.AnchorPoint = Vector2.new(0.5, 0.5)
bottomDiscord.Position = UDim2.new(0.5, 0, 0.84, 0)
bottomDiscord.Size = UDim2.new(1, 0, 0, 24)
bottomDiscord.BackgroundTransparency = 1
bottomDiscord.Font = Enum.Font.GothamMedium
bottomDiscord.Text = "discord.gg/vestt"
bottomDiscord.TextColor3 = Color3.fromRGB(195, 200, 210)
bottomDiscord.TextTransparency = 1
bottomDiscord.TextSize = 15
bottomDiscord.Parent = container

-- Animaciones
local lineInfo = TweenInfo.new(0.55, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local fadeInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

TweenService:Create(topLine, lineInfo, { Size = UDim2.fromOffset(320, 2) }):Play()
TweenService:Create(bottomLine, lineInfo, { Size = UDim2.fromOffset(320, 2) }):Play()

task.wait(0.2)
TweenService:Create(titleLabel, fadeInfo, { TextTransparency = 0 }):Play()
TweenService:Create(topDiscord, fadeInfo, { TextTransparency = 0 }):Play()
TweenService:Create(bottomDiscord, fadeInfo, { TextTransparency = 0 }):Play()

-- Cierre suave después de unos segundos
task.wait(2.8)
local outInfo = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
TweenService:Create(overlay, outInfo, { BackgroundTransparency = 1 }):Play()
TweenService:Create(titleLabel, outInfo, { TextTransparency = 1 }):Play()
TweenService:Create(topDiscord, outInfo, { TextTransparency = 1 }):Play()
TweenService:Create(bottomDiscord, outInfo, { TextTransparency = 1 }):Play()
TweenService:Create(topLine, outInfo, { BackgroundTransparency = 1 }):Play()
TweenService:Create(bottomLine, outInfo, { BackgroundTransparency = 1 }):Play()

task.wait(0.65)
screenGui:Destroy()


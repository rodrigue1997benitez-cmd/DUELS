local Players = game:GetService("Players")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Remove GUI anterior se existir (permite executar várias vezes)
local existing = PlayerGui:FindFirstChild("RXXXDUELS")
if existing then existing:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "RXXXDUELS"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 10
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = PlayerGui

-- Cores alteradas para azul
local ACCENT = Color3.fromRGB(40, 130, 255)
local ACCENT_BRIGHT = Color3.fromRGB(80, 180, 255)
local ACCENT_DARK = Color3.fromRGB(20, 70, 200)
local ACTIVE_TAB = Color3.fromRGB(180, 210, 255) -- azul claro para aba ativa
local WHITE = Color3.fromRGB(245, 245, 245)
local DIM = Color3.fromRGB(155, 155, 155)

local function corner(parent, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius)
	c.Parent = parent
	return c
end

local function stroke(parent, color, thickness, transparency)
	local s = Instance.new("UIStroke")
	s.Color = color
	s.Thickness = thickness
	s.Transparency = transparency
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = parent
	return s
end

local function label(parent, text, size, position, font, textSize, color, align, zIndex)
	local l = Instance.new("TextLabel")
	l.Parent = parent
	l.Size = size
	l.Position = position
	l.BackgroundTransparency = 1
	l.Text = text
	l.TextColor3 = color
	l.Font = font
	l.TextSize = textSize
	l.TextXAlignment = align or Enum.TextXAlignment.Left
	l.ZIndex = zIndex or 1
	return l
end

local main = Instance.new("Frame")
main.Name = "Main"
main.Parent = gui
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Size = UDim2.new(0, 480, 0, 520)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.ZIndex = 1
corner(main, 30)
stroke(main, ACCENT, 1.2, 0.55)

local panelBg = Instance.new("Frame")
panelBg.Name = "PanelBg"
panelBg.Parent = main
panelBg.Size = UDim2.new(1, 0, 1, 0)
panelBg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
panelBg.BorderSizePixel = 0
panelBg.ZIndex = 1
corner(panelBg, 30)

local sidebar = Instance.new("Frame")
sidebar.Name = "Sidebar"
sidebar.Parent = main
sidebar.Size = UDim2.new(0, 195, 1, 0)
sidebar.BackgroundTransparency = 1
sidebar.BorderSizePixel = 0
sidebar.ClipsDescendants = true
sidebar.ZIndex = 3
corner(sidebar, 30)

local sidebarCanvas = Instance.new("CanvasGroup")
sidebarCanvas.Name = "SidebarCanvas"
sidebarCanvas.Parent = sidebar
sidebarCanvas.Size = UDim2.new(1, 60, 1, 0)
sidebarCanvas.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
sidebarCanvas.BorderSizePixel = 0
sidebarCanvas.ZIndex = 1
corner(sidebarCanvas, 30)

local sidebarArt = Instance.new("ImageLabel")
sidebarArt.Name = "SidebarArt"
sidebarArt.Parent = sidebarCanvas
sidebarArt.Size = UDim2.new(1, 0, 1, 0)
sidebarArt.BackgroundTransparency = 1
-- Altere este ID para a imagem do Goku desejada
sidebarArt.Image = "rbxassetid://82028776918457" -- substitua pelo ID de uma imagem do Goku
sidebarArt.ScaleType = Enum.ScaleType.Crop
sidebarArt.ZIndex = 2

-- Link do Discord acima da imagem
local discordLabel = label(sidebarCanvas, "discord.gg/wXtBb3tc5", UDim2.new(1, -16, 0, 20), UDim2.new(0, 8, 0, 6), Enum.Font.GothamBold, 10, ACCENT_BRIGHT, Enum.TextXAlignment.Left, 5)

local sidebarScrim = Instance.new("Frame")
sidebarScrim.Name = "SidebarScrim"
sidebarScrim.Parent = sidebarCanvas
sidebarScrim.Size = UDim2.new(1, 0, 1, 0)
sidebarScrim.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
sidebarScrim.BackgroundTransparency = 0.92
sidebarScrim.BorderSizePixel = 0
sidebarScrim.ZIndex = 3

local statsBg = Instance.new("Frame")
statsBg.Parent = sidebar
statsBg.Size = UDim2.new(0, 96, 0, 20)
statsBg.Position = UDim2.new(0, 8, 0, 8)
statsBg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
statsBg.BorderSizePixel = 0
statsBg.ZIndex = 4
corner(statsBg, 6)

label(sidebar, "FPS: -- | PING: --", UDim2.new(1, -16, 0, 16), UDim2.new(0, 12, 0, 11), Enum.Font.GothamBold, 10, ACCENT, Enum.TextXAlignment.Left, 5)

local statsLine = Instance.new("Frame")
statsLine.Parent = sidebar
statsLine.Size = UDim2.new(0, 42, 0, 1)
statsLine.Position = UDim2.new(0, 12, 0, 29)
statsLine.BackgroundColor3 = ACCENT
statsLine.BackgroundTransparency = 0.15
statsLine.BorderSizePixel = 0
statsLine.ZIndex = 5

local tabContainer = Instance.new("Frame")
tabContainer.Name = "TabContainer"
tabContainer.Parent = sidebar
tabContainer.Size = UDim2.new(0, 122, 0, 226)
tabContainer.AnchorPoint = Vector2.new(0.5, 0.5)
tabContainer.Position = UDim2.new(0.50, 0, 0.54, 0)
tabContainer.BackgroundTransparency = 1
tabContainer.ZIndex = 4

local tabLayout = Instance.new("UIListLayout")
tabLayout.Parent = tabContainer
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Padding = UDim.new(0, 40)
tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center

local function makeTab(text, active)
	local b = Instance.new("TextButton")
	b.Parent = tabContainer
	b.Size = UDim2.new(1, 0, 0, 43)
	b.BackgroundColor3 = active and ACTIVE_TAB or Color3.fromRGB(18, 18, 18)
	b.BackgroundTransparency = active and 0 or 0.46
	b.BorderSizePixel = 0
	b.Text = text
	b.TextColor3 = active and Color3.fromRGB(0, 0, 0) or WHITE
	b.Font = Enum.Font.GothamBold
	b.TextSize = 12
	b.AutoButtonColor = false
	b.ZIndex = 5
	corner(b, 14)
	local s = stroke(b, active and Color3.fromRGB(225, 225, 225) or Color3.fromRGB(88, 88, 88), 1, active and 0.2 or 0.35)
	s.Parent = b
	return b
end

makeTab("Main", true)
makeTab("Other", false)
makeTab("Config", false)

local brandFrame = Instance.new("Frame")
brandFrame.Parent = sidebar
brandFrame.Size = UDim2.new(1, -24, 0, 54)
brandFrame.Position = UDim2.new(0, 12, 1, -58)
brandFrame.BackgroundTransparency = 1
brandFrame.ZIndex = 5

label(brandFrame, "RXXX DUELS", UDim2.new(1, 0, 0, 16), UDim2.new(0, 0, 0, 0), Enum.Font.GothamBold, 13, Color3.fromRGB(255, 255, 255), Enum.TextXAlignment.Left, 6)
label(brandFrame, "v1.0", UDim2.new(1, 0, 0, 10), UDim2.new(0, 0, 0, 34), Enum.Font.Gotham, 7, DIM, Enum.TextXAlignment.Left, 6)

local brandLine = Instance.new("Frame")
brandLine.Parent = brandFrame
brandLine.Size = UDim2.new(0, 84, 0, 2)
brandLine.Position = UDim2.new(0, 0, 0, 24)
brandLine.BackgroundColor3 = ACCENT
brandLine.BorderSizePixel = 0
brandLine.ZIndex = 6
corner(brandLine, 10)

local closeBtn = Instance.new("TextButton")
closeBtn.Name = "CloseButton"
closeBtn.Parent = main
closeBtn.Size = UDim2.new(0, 24, 0, 24)
closeBtn.Position = UDim2.new(1, -34, 0, 16)
closeBtn.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
closeBtn.BackgroundTransparency = 0.15
closeBtn.BorderSizePixel = 0
closeBtn.Text = "-"
closeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 18
closeBtn.AutoButtonColor = false
closeBtn.ZIndex = 10
corner(closeBtn, 7)
stroke(closeBtn, ACCENT, 1, 0.45)

local contentArea = Instance.new("Frame")
contentArea.Name = "ContentArea"
contentArea.Parent = main
contentArea.Size = UDim2.new(1, -(187), 1, 0)
contentArea.Position = UDim2.new(0, 187, 0, 0)
contentArea.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
contentArea.BorderSizePixel = 0
contentArea.ClipsDescendants = true
contentArea.ZIndex = 2
corner(contentArea, 26)
stroke(contentArea, Color3.fromRGB(70, 70, 70), 1, 0.18)

local pageHolder = Instance.new("Frame")
pageHolder.Name = "PageHolder"
pageHolder.Parent = contentArea
pageHolder.Size = UDim2.new(1, -10, 1, -18)
pageHolder.Position = UDim2.new(0, 5, 0, 9)
pageHolder.BackgroundTransparency = 1
pageHolder.BorderSizePixel = 0
pageHolder.ZIndex = 3

local mainPage = Instance.new("ScrollingFrame")
mainPage.Name = "MainPage"
mainPage.Parent = pageHolder
mainPage.Size = UDim2.new(1, -2, 1, 0)
mainPage.BackgroundTransparency = 1
mainPage.BorderSizePixel = 0
mainPage.ScrollBarThickness = 0
mainPage.CanvasSize = UDim2.new(0, 0, 0, 520)
mainPage.AutomaticCanvasSize = Enum.AutomaticSize.None
mainPage.ZIndex = 4

local pagePadding = Instance.new("UIPadding")
pagePadding.Parent = mainPage
pagePadding.PaddingLeft = UDim.new(0, 8)
pagePadding.PaddingRight = UDim.new(0, 8)
pagePadding.PaddingTop = UDim.new(0, 8)
pagePadding.PaddingBottom = UDim.new(0, 16)

local pageLayout = Instance.new("UIListLayout")
pageLayout.Parent = mainPage
pageLayout.SortOrder = Enum.SortOrder.LayoutOrder
pageLayout.Padding = UDim.new(0, 7)

local order = 0
local function nextOrder()
	order += 1
	return order
end

local function makeSection(text)
	local f = Instance.new("Frame")
	f.Parent = mainPage
	f.Size = UDim2.new(1, 0, 0, 26)
	f.BackgroundTransparency = 1
	f.BorderSizePixel = 0
	f.LayoutOrder = nextOrder()
	f.ZIndex = 6

	local dot = Instance.new("Frame")
	dot.Parent = f
	dot.Size = UDim2.new(0, 3, 0, 22)
	dot.Position = UDim2.new(0, 5, 0.5, -11)
	dot.BackgroundColor3 = ACCENT
	dot.BorderSizePixel = 0
	dot.ZIndex = 8
	corner(dot, 3)

	label(f, string.upper(text), UDim2.new(1, -22, 1, 0), UDim2.new(0, 19, 0, 0), Enum.Font.GothamBold, 11, ACCENT, Enum.TextXAlignment.Left, 9)
end

local function makeRow(text, toggleState, valueText)
	local row = Instance.new("Frame")
	row.Parent = mainPage
	row.Size = UDim2.new(1, -2, 0, 40)
	row.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	row.BorderSizePixel = 0
	row.LayoutOrder = nextOrder()
	row.ZIndex = 6
	corner(row, 10)
	stroke(row, Color3.fromRGB(75, 75, 75), 1, 0.22)

	label(row, text, UDim2.new(0.58, 0, 1, 0), UDim2.new(0, 11, 0, 0), Enum.Font.GothamBold, 11, WHITE, Enum.TextXAlignment.Left, 8)

	if valueText then
		local box = Instance.new("TextBox")
		box.Parent = row
		box.Size = UDim2.new(0, 74, 0, 26)
		box.Position = UDim2.new(1, -82, 0.5, -13)
		box.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
		box.BorderSizePixel = 0
		box.Text = valueText
		box.TextColor3 = ACCENT
		box.Font = Enum.Font.GothamBold
		box.TextSize = 11
		box.ClearTextOnFocus = false
		box.ZIndex = 5
		corner(box, 7)
		stroke(box, Color3.fromRGB(80, 80, 80), 1, 0.28)
	else
		local pill = Instance.new("Frame")
		pill.Parent = row
		pill.Size = UDim2.new(0, 46, 0, 24)
		pill.Position = UDim2.new(1, -56, 0.5, -12)
		pill.BackgroundColor3 = toggleState and ACCENT or Color3.fromRGB(42, 42, 42)
		pill.BorderSizePixel = 0
		pill.ZIndex = 3
		corner(pill, 20)

		local dot = Instance.new("Frame")
		dot.Parent = pill
		dot.Size = UDim2.new(0, 18, 0, 18)
		dot.Position = toggleState and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
		dot.BackgroundColor3 = toggleState and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(130, 130, 130)
		dot.BorderSizePixel = 0
		dot.ZIndex = 4
		corner(dot, 20)
	end
end

makeSection("Speed")
makeRow("Speed Toggle", true)
makeRow("Anti Ragdoll", false)
makeRow("Insta Grab", true)

makeSection("Combat")
makeRow("Auto Bat", true)
makeRow("Bat Counter", false)
makeRow("Auto Swing", true)

makeSection("Steal")
makeRow("Grab Radius", nil, "60")
makeRow("Steal Duration", nil, "1.4")
makeRow("Auto Steal", true)

makeSection("Interface")
makeRow("Custom FOV", false)
makeRow("Sidebar Art", nil, "Anime")
makeRow("Auto Save", true)

local pbFrame = Instance.new("Frame")
pbFrame.Name = "StealBar"
pbFrame.Parent = gui
pbFrame.Size = UDim2.new(0, 380, 0, 38)
pbFrame.Position = UDim2.new(0.5, -190, 1, -58)
pbFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
pbFrame.BorderSizePixel = 0
pbFrame.ClipsDescendants = true
pbFrame.ZIndex = 10
corner(pbFrame, 40)
stroke(pbFrame, ACCENT, 1.2, 0.2)

local fillRegion = Instance.new("Frame")
fillRegion.Parent = pbFrame
fillRegion.Size = UDim2.new(0, 220, 1, -8)
fillRegion.Position = UDim2.new(0, 5, 0, 4)
fillRegion.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
fillRegion.BorderSizePixel = 0
fillRegion.ClipsDescendants = true
fillRegion.ZIndex = 11
corner(fillRegion, 40)
stroke(fillRegion, ACCENT, 1, 0.6)

local fillRegionGradient = Instance.new("UIGradient")
fillRegionGradient.Parent = fillRegion
fillRegionGradient.Color = ColorSequence.new(Color3.fromRGB(30, 30, 30), Color3.fromRGB(14, 14, 14))
fillRegionGradient.Rotation = 90

local progressFill = Instance.new("Frame")
progressFill.Parent = fillRegion
progressFill.Size = UDim2.new(0.42, 0, 1, 0)
progressFill.BackgroundColor3 = ACCENT
progressFill.BorderSizePixel = 0
progressFill.ZIndex = 12
corner(progressFill, 40)

local fillGradient = Instance.new("UIGradient")
fillGradient.Parent = progressFill
fillGradient.Color = ColorSequence.new(ACCENT_BRIGHT, ACCENT_DARK)
fillGradient.Rotation = 90

label(fillRegion, "STEAL", UDim2.new(0, 60, 1, 0), UDim2.new(0, 12, 0, 0), Enum.Font.GothamBlack, 11, Color3.fromRGB(255, 255, 255), Enum.TextXAlignment.Left, 14)
label(fillRegion, "42%", UDim2.new(0, 60, 1, 0), UDim2.new(1, -68, 0, 0), Enum.Font.GothamBold, 10, WHITE, Enum.TextXAlignment.Right, 14)

local pbDiv = Instance.new("Frame")
pbDiv.Parent = pbFrame
pbDiv.Size = UDim2.new(0, 1, 0, 14)
pbDiv.Position = UDim2.new(0, 232, 0.5, -7)
pbDiv.BackgroundColor3 = ACCENT
pbDiv.BackgroundTransparency = 0.7
pbDiv.BorderSizePixel = 0
pbDiv.ZIndex = 12

label(pbFrame, "READY", UDim2.new(0, 140, 1, 0), UDim2.new(0, 236, 0, 0), Enum.Font.GothamBold, 10, Color3.fromRGB(190, 190, 190), Enum.TextXAlignment.Center, 13)

local function makeMobileButton(key, text, position, active)
	local b = Instance.new("TextButton")
	b.Name = "MB_" .. key
	b.Parent = gui
	b.Size = UDim2.new(0, 76, 0, 56)
	b.Position = position
	b.BackgroundColor3 = active and ACCENT or Color3.fromRGB(10, 10, 10)
	b.BorderSizePixel = 0
	b.Text = text
	b.TextColor3 = active and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(225, 225, 225)
	b.Font = Enum.Font.GothamBlack
	b.TextSize = 11
	b.AutoButtonColor = false
	b.ZIndex = 101
	corner(b, 10)
	stroke(b, active and Color3.fromRGB(235, 235, 235) or Color3.fromRGB(70, 70, 70), 1, active and 0 or 0.4)
	return b
end

makeMobileButton("drop", "DROP\nBR", UDim2.new(1, -176, 0.5, -132), false)
makeMobileButton("autoLeft", "AUTO\nLEFT", UDim2.new(1, -88, 0.5, -132), false)
makeMobileButton("autoBat", "BAT\nBOT", UDim2.new(1, -176, 0.5, -64), true)
makeMobileButton("autoRight", "AUTO\nRIGHT", UDim2.new(1, -88, 0.5, -64), false)
makeMobileButton("tp", "TP\nDOWN", UDim2.new(1, -176, 0.5, 4), false)
makeMobileButton("carry", "CARRY\nSPEED", UDim2.new(1, -88, 0.5, 4), false)
makeMobileButton("laggerNormal", "LAGGER\nNORMAL", UDim2.new(1, -176, 0.5, 72), false)
makeMobileButton("laggerCarry", "LAGGER\nCARRY", UDim2.new(1, -88, 0.5, 72), false)

label(gui, "MOBILE BUTTONS", UDim2.new(0, 164, 0, 24), UDim2.new(1, -170, 0.5, -166), Enum.Font.GothamBold, 10, DIM, Enum.TextXAlignment.Center, 101)

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

--==================================================
-- DATOS VISUALES
--==================================================

local stats = {
	Level = "3053",
	Streak = "43095",
	Wins = "6352",
	Rank = "Nemesis"
}

local ranks = {
	"Bronce I",
	"Bronce II",
	"Bronce III",
	"Plata I",
	"Plata II",
	"Plata III",
	"Oro I",
	"Oro II",
	"Oro III",
	"Platino I",
	"Platino II",
	"Platino III",
	"Diamante I",
	"Diamante II",
	"Diamante III",
	"Onyx I",
	"Onyx II",
	"Onyx III",
	"Nemesis"
}

--==================================================
-- GUI DEL EDITOR
--==================================================

local gui = Instance.new("ScreenGui")
gui.Name = "VisualProfileEditor"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(310, 390)
panel.Position = UDim2.fromOffset(25, 100)
panel.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
panel.BorderSizePixel = 0
panel.Active = true
panel.Parent = gui

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 10)
panelCorner.Parent = panel

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 40)
title.Position = UDim2.fromOffset(10, 5)
title.BackgroundTransparency = 1
title.Text = "VISUAL PROFILE EDITOR"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = panel

--==================================================
-- CAMPOS
--==================================================

local function makeBox(name, value, y)

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -30, 0, 20)
	label.Position = UDim2.fromOffset(15, y)
	label.BackgroundTransparency = 1
	label.Text = name
	label.TextColor3 = Color3.fromRGB(180, 180, 190)
	label.TextSize = 14
	label.Font = Enum.Font.Gotham
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = panel

	local box = Instance.new("TextBox")
	box.Size = UDim2.new(1, -30, 0, 35)
	box.Position = UDim2.fromOffset(15, y + 22)
	box.BackgroundColor3 = Color3.fromRGB(40, 40, 47)
	box.BorderSizePixel = 0
	box.Text = value
	box.TextColor3 = Color3.new(1, 1, 1)
	box.TextSize = 16
	box.Font = Enum.Font.Gotham
	box.ClearTextOnFocus = false
	box.Parent = panel

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = box

	return box
end

local levelBox = makeBox("Nivel", stats.Level, 45)
local streakBox = makeBox("Racha", stats.Streak, 110)
local winsBox = makeBox("Victorias", stats.Wins, 175)

levelBox.FocusLost:Connect(function()
	if levelBox.Text ~= "" then
		stats.Level = levelBox.Text
	end
end)

streakBox.FocusLost:Connect(function()
	if streakBox.Text ~= "" then
		stats.Streak = streakBox.Text
	end
end)

winsBox.FocusLost:Connect(function()
	if winsBox.Text ~= "" then
		stats.Wins = winsBox.Text
	end
end)

--==================================================
-- SELECTOR DE RANGO
--==================================================

local rankLabel = Instance.new("TextLabel")
rankLabel.Size = UDim2.new(1, -30, 0, 20)
rankLabel.Position = UDim2.fromOffset(15, 240)
rankLabel.BackgroundTransparency = 1
rankLabel.Text = "Rango"
rankLabel.TextColor3 = Color3.fromRGB(180, 180, 190)
rankLabel.TextSize = 14
rankLabel.Font = Enum.Font.Gotham
rankLabel.TextXAlignment = Enum.TextXAlignment.Left
rankLabel.Parent = panel

local rankButton = Instance.new("TextButton")
rankButton.Size = UDim2.new(1, -30, 0, 35)
rankButton.Position = UDim2.fromOffset(15, 262)
rankButton.BackgroundColor3 = Color3.fromRGB(40, 40, 47)
rankButton.BorderSizePixel = 0
rankButton.Text = stats.Rank .. " ▼"
rankButton.TextColor3 = Color3.new(1, 1, 1)
rankButton.TextSize = 15
rankButton.Font = Enum.Font.Gotham
rankButton.Parent = panel

local rankCorner = Instance.new("UICorner")
rankCorner.CornerRadius = UDim.new(0, 6)
rankCorner.Parent = rankButton

local dropdown = Instance.new("ScrollingFrame")
dropdown.Size = UDim2.fromOffset(280, 180)
dropdown.Position = UDim2.fromOffset(15, 300)
dropdown.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
dropdown.BorderSizePixel = 0
dropdown.ScrollBarThickness = 5
dropdown.Visible = false
dropdown.ZIndex = 50
dropdown.Parent = panel

local dropdownCorner = Instance.new("UICorner")
dropdownCorner.CornerRadius = UDim.new(0, 6)
dropdownCorner.Parent = dropdown

local layout = Instance.new("UIListLayout")
layout.Parent = dropdown

--==================================================
-- FUNCIONES DE TEXTO
--==================================================

local function clean(text)
	text = tostring(text or "")
	text = string.lower(text)
	text = string.gsub(text, "%s+", "")
	text = string.gsub(text, "[^%w]", "")
	return text
end

local function textIsPlayer(text)

	if not text then
		return false
	end

	local value = string.lower(tostring(text))

	local username = string.lower(player.Name)
	local displayName = string.lower(player.DisplayName)

	return
		string.find(value, username, 1, true) ~= nil
		or string.find(value, displayName, 1, true) ~= nil
end

local function textIs(text, ...)
	local value = clean(text)

	for _, target in ipairs({...}) do
		if value == clean(target) then
			return true
		end
	end

	return false
end

local rankDisplay = {
	["Bronce I"] = "Bronze 1",
	["Bronce II"] = "Bronze 2",
	["Bronce III"] = "Bronze 3",
	["Plata I"] = "Silver 1",
	["Plata II"] = "Silver 2",
	["Plata III"] = "Silver 3",
	["Oro I"] = "Gold 1",
	["Oro II"] = "Gold 2",
	["Oro III"] = "Gold 3",
	["Platino I"] = "Platinum 1",
	["Platino II"] = "Platinum 2",
	["Platino III"] = "Platinum 3",
	["Diamante I"] = "Diamond 1",
	["Diamante II"] = "Diamond 2",
	["Diamante III"] = "Diamond 3",
	["Onyx I"] = "Onyx 1",
	["Onyx II"] = "Onyx 2",
	["Onyx III"] = "Onyx 3",
	["Nemesis"] = "Nemesis"
}

local function displayedRank()
	return rankDisplay[stats.Rank] or stats.Rank
end

local function isRank(text)
	local value = clean(text)

	for _, rank in ipairs(ranks) do
		if value == clean(rank) then
			return true
		end

		if rankDisplay[rank] and value == clean(rankDisplay[rank]) then
			return true
		end
	end

	return false
end

local function looksNumeric(text)

	if not text then
		return false
	end

	local value = tostring(text)

	return string.match(value, "^%d+$") ~= nil
end

--==================================================
-- ENCONTRAR EL PERFIL REAL
--==================================================

local function findProfileRoot()

	local best = nil
	local bestScore = -1

	for _, nameObject in ipairs(playerGui:GetDescendants()) do

		if not (
			nameObject:IsA("TextLabel")
			or nameObject:IsA("TextButton")
			or nameObject:IsA("TextBox")
		) then
			continue
		end

		if not textIsPlayer(nameObject.Text) then
			continue
		end

		-- Probamos solamente los ancestros cercanos.
		local ancestor = nameObject.Parent

		for depth = 1, 8 do

			if not ancestor then
				break
			end

			if ancestor:IsA("Frame")
				or ancestor:IsA("ScrollingFrame")
				or ancestor:IsA("CanvasGroup") then

				local score = 0
				local descendants = ancestor:GetDescendants()

				for _, object in ipairs(descendants) do

					if object:IsA("TextLabel")
						or object:IsA("TextButton")
						or object:IsA("TextBox") then

						local text = object.Text

						if textIs(text, "Level", "Lvl", "Nivel") then
							score += 5

						elseif textIs(text, "Streak", "Racha", "Win Streak") then
							score += 5

						elseif textIs(text, "Wins", "Victories", "Victorias") then
							score += 4

						elseif textIs(text, "Rank", "Rango") then
							score += 5

						elseif isRank(text) then
							score += 2
						end
					end
				end

				-- Preferimos el contenedor más pequeño
				-- que tenga varias señales de perfil.
				score -= depth * 0.25

				if score > bestScore then
					bestScore = score
					best = ancestor
				end
			end

			ancestor = ancestor.Parent
		end
	end

	return best, bestScore
end

--==================================================
-- ENCONTRAR VALOR CERCANO A UNA ETIQUETA
--==================================================

local function findValueNearLabel(label, root, kind)

	local parent = label.Parent

	if not parent then
		return nil
	end

	local candidates = {}

	for _, object in ipairs(parent:GetDescendants()) do

		if object:IsA("TextLabel")
			or object:IsA("TextButton")
			or object:IsA("TextBox") then

			if object ~= label then

				local text = object.Text

				if kind == "number" and looksNumeric(text) then
					table.insert(candidates, object)

				elseif kind == "rank" and isRank(text) then
					table.insert(candidates, object)
				end
			end
		end
	end

	-- También revisamos hermanos directos.
	for _, object in ipairs(parent:GetChildren()) do

		if object:IsA("TextLabel")
			or object:IsA("TextButton")
			or object:IsA("TextBox") then

			if object ~= label then

				if kind == "number" and looksNumeric(object.Text) then
					table.insert(candidates, object)

				elseif kind == "rank" and isRank(object.Text) then
					table.insert(candidates, object)
				end
			end
		end
	end

	if #candidates > 0 then
		return candidates[1]
	end

	return nil
end

--==================================================
-- APLICAR NIVEL / RACHA / VICTORIAS / RANGO
--==================================================

local function applyVisualProfile()

	local root, score = findProfileRoot()

	if not root or score < 3 then
		return 0, "No encontré tu perfil"
	end

	local changed = 0
	local labels = {}

	for _, object in ipairs(root:GetDescendants()) do
		if object:IsA("TextLabel")
			or object:IsA("TextButton")
			or object:IsA("TextBox") then
			table.insert(labels, object)
		end
	end

	-- LEVEL
	for _, object in ipairs(labels) do
		if textIs(object.Text, "Level", "Lvl", "Nivel") then
			local valueObject = findValueNearLabel(object, root, "number")
			if valueObject then
				valueObject.Text = stats.Level
				changed += 1
			end
		end
	end

	-- STREAK
	for _, object in ipairs(labels) do
		if textIs(object.Text, "Streak", "Racha", "Win Streak") then
			local valueObject = findValueNearLabel(object, root, "number")
			if valueObject then
				valueObject.Text = stats.Streak
				changed += 1
			end
		end
	end

	-- RANK:
	-- The copy displays values such as "Diamond 2" directly,
	-- without a "Rank" label. Therefore we replace the existing
	-- displayed rank regardless of whether a Rank label exists.
	local wantedRank = displayedRank()

	for _, object in ipairs(labels) do
		if isRank(object.Text) then
			if clean(object.Text) ~= clean(wantedRank) then
				object.Text = wantedRank
				changed += 1
			end
			break
		end
	end

	-- WINS:
	-- Only change an explicit Wins/Victories value inside the profile.
	-- This prevents changing arbitrary numbers in the profile.
	for _, object in ipairs(labels) do
		if textIs(object.Text, "Wins", "Victories", "Victorias") then
			local valueObject = findValueNearLabel(object, root, "number")
			if valueObject then
				valueObject.Text = stats.Wins
				changed += 1
			end
		end
	end

	return changed, "Perfil encontrado"
end

--==================================================
-- VICTORIAS EN LA FILA DEL JUGADOR
--==================================================

local function findOwnLeaderboardRow()

	local best = nil
	local bestSize = math.huge

	for _, nameObject in ipairs(playerGui:GetDescendants()) do

		if not (
			nameObject:IsA("TextLabel")
			or nameObject:IsA("TextButton")
			or nameObject:IsA("TextBox")
		) then
			continue
		end

		if not textIsPlayer(nameObject.Text) then
			continue
		end

		local ancestor = nameObject.Parent

		-- Solamente ascendemos unos pocos niveles.
		-- Esto evita seleccionar el contenedor de toda la tabla.
		for depth = 1, 4 do

			if not ancestor then
				break
			end

			if ancestor:IsA("Frame")
				or ancestor:IsA("CanvasGroup") then

				local numericCount = 0

				for _, object in ipairs(ancestor:GetDescendants()) do
					if (
						object:IsA("TextLabel")
						or object:IsA("TextButton")
						or object:IsA("TextBox")
					) and looksNumeric(object.Text) then
						numericCount += 1
					end
				end

				if numericCount > 0 then
					local size = #ancestor:GetDescendants()

					if size < bestSize then
						best = ancestor
						bestSize = size
					end
				end
			end

			ancestor = ancestor.Parent
		end
	end

	return best
end

local function applyWinsToOwnLeaderboard()

	local row = findOwnLeaderboardRow()

	if not row then
		return 0
	end

	local numbers = {}

	for _, object in ipairs(row:GetDescendants()) do
		if (
			object:IsA("TextLabel")
			or object:IsA("TextButton")
			or object:IsA("TextBox")
		) and looksNumeric(object.Text) then
			table.insert(numbers, object)
		end
	end

	if #numbers == 0 then
		return 0
	end

	-- Seleccionamos el contador numérico más a la derecha
	-- de la fila del propio jugador.
	local selected = numbers[1]

	for _, object in ipairs(numbers) do
		if object.AbsolutePosition.X > selected.AbsolutePosition.X then
			selected = object
		end
	end

	selected.Text = stats.Wins

	return 1
end

--==================================================
-- RANGOS
--==================================================

for index, rank in ipairs(ranks) do

	local button = Instance.new("TextButton")

	button.Size = UDim2.new(1, -8, 0, 30)
	button.BackgroundColor3 = Color3.fromRGB(42, 42, 49)
	button.BorderSizePixel = 0
	button.Text = rank
	button.TextColor3 = Color3.new(1, 1, 1)
	button.TextSize = 14
	button.Font = Enum.Font.Gotham
	button.LayoutOrder = index
	button.ZIndex = 51
	button.Parent = dropdown

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 5)
	corner.Parent = button

	button.MouseButton1Click:Connect(function()

		stats.Rank = rank
		rankButton.Text = rank .. " ▼"

		dropdown.Visible = false

		-- Aplicamos una sola vez.
		local amount = applyVisualProfile()
		amount += applyWinsToOwnLeaderboard()

		if amount > 0 then
			rankButton.Text = rank .. " ✓"
			task.delay(0.8, function()
				rankButton.Text = stats.Rank .. " ▼"
			end)
		end
	end)
end

dropdown.CanvasSize = UDim2.fromOffset(
	0,
	#ranks * 30
)

rankButton.MouseButton1Click:Connect(function()

	dropdown.Visible = not dropdown.Visible

end)

--==================================================
-- BOTÓN APLICAR
--==================================================

local applyButton = Instance.new("TextButton")

applyButton.Size = UDim2.new(1, -30, 0, 35)
applyButton.Position = UDim2.fromOffset(15, 345)
applyButton.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
applyButton.BorderSizePixel = 0
applyButton.Text = "APLICAR AL PERFIL"
applyButton.TextColor3 = Color3.new(1, 1, 1)
applyButton.TextSize = 14
applyButton.Font = Enum.Font.GothamBold
applyButton.Parent = panel

local applyCorner = Instance.new("UICorner")
applyCorner.CornerRadius = UDim.new(0, 6)
applyCorner.Parent = applyButton

applyButton.MouseButton1Click:Connect(function()

	stats.Level = levelBox.Text
	stats.Streak = streakBox.Text
	stats.Wins = winsBox.Text

	local amount, message = applyVisualProfile()

	-- La tabla se procesa aparte y solamente para nuestra fila.
	amount += applyWinsToOwnLeaderboard()

	if amount > 0 then

		applyButton.Text = "✓ APLICADO (" .. amount .. ")"

	else

		applyButton.Text = "NO ENCONTRADO"

	end

	task.delay(1.5, function()

		if applyButton.Parent then
			applyButton.Text = "APLICAR AL PERFIL"
		end

	end)
end)

--==================================================
-- SIN ESCANEO CONTINUO
--==================================================
-- Los cambios se aplican solamente al pulsar el botón
-- o al seleccionar un rango. Esto evita el lag.

--==================================================
-- PANEL MOVIBLE
--==================================================

local dragging = false
local dragStart
local startPosition

title.InputBegan:Connect(function(input)

	if input.UserInputType == Enum.UserInputType.MouseButton1 then

		dragging = true
		dragStart = input.Position
		startPosition = panel.Position

	end
end)

UserInputService.InputChanged:Connect(function(input)

	if not dragging then
		return
	end

	if input.UserInputType ~= Enum.UserInputType.MouseMovement then
		return
	end

	local delta = input.Position - dragStart

	panel.Position = UDim2.new(
		startPosition.X.Scale,
		startPosition.X.Offset + delta.X,

		startPosition.Y.Scale,
		startPosition.Y.Offset + delta.Y
	)
end)

UserInputService.InputEnded:Connect(function(input)

	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

--==================================================
-- INICIO
--==================================================

print("Visual Profile Editor cargado.")

-- Definición de tipos de Brainrots y mutaciones correctas
local Brainrots = {
    "Strawberry Elephant",
    -- Agrega aquí otros Brainrots reales del juego
}

local Mutations = {
    "Normal",
    "Gold",
    "Diamond",
    "Galaxy",
    "Lava",
    "Rainbow"
}

-- Función para generar un Brainrot con mutación
local function generarBrainrot()
    local brainrot = Brainrots[math.random(1, #Brainrots)]
    local mutation = Mutations[math.random(1, #Mutations)]
    return brainrot .. " " .. mutation
end

-- Función para crear la interfaz
local function crearInterfaz()
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "BrainrotSpawnerGUI"
    ScreenGui.ResetOnSpawn = false

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 300, 0, 200)
    frame.Position = UDim2.new(0.5, -150, 0.5, -100)
    frame.Parent = ScreenGui

    local spawnButton = Instance.new("TextButton")
    spawnButton.Size = UDim2.new(0, 200, 0, 50)
    spawnButton.Position = UDim2.new(0.5, -100, 0, 20)
    spawnButton.Text = "Spawn Brainrot"
    spawnButton.Parent = frame

    local minimizeButton = Instance.new("TextButton")
    minimizeButton.Size = UDim2.new(0, 50, 0, 50)
    minimizeButton.Position = UDim2.new(0.5, 50, 0, 20)
    minimizeButton.Text = "Minimize"
    minimizeButton.Parent = frame

    -- Lógica para el botón de spawn
    spawnButton.MouseButton1Click:Connect(function()
        local brainrot = generarBrainrot()
        print("Generando: " .. brainrot)
        -- Aquí iría la lógica para spawnear el Brainrot en el juego
    end)

    -- Lógica para el botón de minimizar
    minimizeButton.MouseButton1Click:Connect(function()
        frame.Visible = not frame.Visible
    end)

    ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
end

-- Inyectar la interfaz al iniciar el juego
crearInterfaz()

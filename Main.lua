--[[
    TEAM MISTERIOSO - V13 PREMIUM EDITION
    - Splash Screen con Imagen Anime
    - Voz de notificación de acciones
    - Modo Dios & Zero Recoil
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

local LP = Players.LocalPlayer
local State = {
    GodMode = true,
    SpeedEnabled = true,
    JumpEnabled = false,
    Speed = 30,
    Jump = 100
}

-- 1. PANTALLA DE CARGA (TEAM MISTERIOSO)
local Screen = Instance.new("ScreenGui", CoreGui)
Screen.Name = "TeamMisterioso_V13"

local LoadingFrame = Instance.new("Frame", Screen)
LoadingFrame.Size = UDim2.new(1, 0, 1, 0)
LoadingFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
LoadingFrame.ZIndex = 10

local AnimeImg = Instance.new("ImageLabel", LoadingFrame)
AnimeImg.Size = UDim2.new(0, 300, 0, 300)
AnimeImg.Position = UDim2.new(0.5, -150, 0.4, -150)
AnimeImg.BackgroundTransparency = 1
-- Imagen Anime Femenina (ID de Roblox)
AnimeImg.Image = "rbxassetid://13197669866" 
Instance.new("UICorner", AnimeImg).CornerRadius = UDim.new(1, 0)

local TeamLabel = Instance.new("TextLabel", LoadingFrame)
TeamLabel.Size = UDim2.new(1, 0, 0, 50)
TeamLabel.Position = UDim2.new(0, 0, 0.7, 0)
TeamLabel.Text = "TEAM MISTERIOSO"
TeamLabel.TextColor3 = Color3.fromRGB(255, 180, 0)
TeamLabel.Font = Enum.Font.GothamBold
TeamLabel.TextSize = 35
TeamLabel.BackgroundTransparency = 1

-- 2. PANEL PRINCIPAL (OCULTO AL INICIO)
local Main = Instance.new("Frame", Screen)
Main.Size = UDim2.new(0, 210, 0, 420)
Main.Position = UDim2.new(0.5, -105, 0.4, 0)
Main.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
Main.Visible = false
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 15)

local UIStroke = Instance.new("UIStroke", Main)
UIStroke.Thickness = 2.5
local Gradient = Instance.new("UIGradient", UIStroke)
Gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 150)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150, 0, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 200, 255))
})

local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 50)
Title.Text = "TEAM MISTERIOSO V13"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.BackgroundTransparency = 1

local Container = Instance.new("ScrollingFrame", Main)
Container.Size = UDim2.new(1, 0, 1, -60)
Container.Position = UDim2.new(0, 0, 0, 55)
Container.BackgroundTransparency = 1
Container.ScrollBarThickness = 0

local Layout = Instance.new("UIListLayout", Container)
Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
Layout.Padding = UDim.new(0, 8)

-- FUNCIONES DE SOPORTE
local function Notificar(nombre, estado)
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "TEAM MISTERIOSO",
        Text = nombre .. " ha sido " .. (estado and "activado" or "desactivado"),
        Duration = 2
    })
    local s = Instance.new("Sound", CoreGui)
    s.SoundId = "rbxassetid://4590662766"
    s:Play()
end

local function CrearBoton(nombre, color, estadoInicial, callback)
    local Btn = Instance.new("TextButton", Container)
    Btn.Size = UDim2.new(0.9, 0, 0, 35)
    Btn.BackgroundColor3 = estadoInicial and color or Color3.fromRGB(30, 30, 30)
    Btn.Text = nombre .. (estadoInicial and " [ON]" or " [OFF]")
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 10
    Instance.new("UICorner", Btn)
    Btn.MouseButton1Click:Connect(function()
        local nuevoEstado = callback()
        Btn.BackgroundColor3 = nuevoEstado and color or Color3.fromRGB(30, 30, 30)
        Btn.Text = nombre .. (nuevoEstado and " [ON]" or " [OFF]")
        Notificar(nombre, nuevoEstado)
    end)
end

local function CrearInput(nombre, valorInicial, callback)
    local Box = Instance.new("TextBox", Container)
    Box.Size = UDim2.new(0.9, 0, 0, 30)
    Box.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    Box.Text = tostring(valorInicial)
    Box.PlaceholderText = "Ajustar " .. nombre
    Box.TextColor3 = Color3.fromRGB(255, 255, 255)
    Box.Font = Enum.Font.Gotham
    Box.TextSize = 12
    Instance.new("UICorner", Box)
    Box.FocusLost:Connect(function()
        local num = tonumber(Box.Text)
        if num then callback(num) end
    end)
end

-- INICIALIZACIÓN
CrearBoton("MODO DIOS", Color3.fromRGB(255, 50, 100), State.GodMode, function() State.GodMode = not State.GodMode return State.GodMode end)
CrearBoton("VELOCIDAD", Color3.fromRGB(50, 255, 150), State.SpeedEnabled, function() State.SpeedEnabled = not State.SpeedEnabled return State.SpeedEnabled end)
CrearInput("VELOCIDAD", State.Speed, function(v) State.Speed = v end)
CrearBoton("MODO SALTO", Color3.fromRGB(50, 150, 255), State.JumpEnabled, function() State.JumpEnabled = not State.JumpEnabled return State.JumpEnabled end)
CrearInput("SALTO", State.Jump, function(v) State.Jump = v end)

-- MOTOR DE FÍSICA
RunService.Heartbeat:Connect(function()
    local Char = LP.Character
    if not Char then return end
    local Root = Char:FindFirstChild("HumanoidRootPart")
    local Hum = Char:FindFirstChildOfClass("Humanoid")

    if Root and Hum then
        if State.GodMode then
            Hum.PlatformStand = false
            for _, v in pairs(Char:GetDescendants()) do
                if v.Name == "Slow" or v.Name == "Stun" or v.Name == "Freeze" then v:Destroy() end
            end
        end
        if State.SpeedEnabled and Hum.MoveDirection.Magnitude > 0 then
            Root.AssemblyLinearVelocity = Vector3.new(Hum.MoveDirection.X * State.Speed, Root.AssemblyLinearVelocity.Y, Hum.MoveDirection.Z * State.Speed)
        elseif State.SpeedEnabled then
            Root.AssemblyLinearVelocity = Vector3.new(0, Root.AssemblyLinearVelocity.Y, 0)
        end
        if State.JumpEnabled then Hum.JumpPower = State.Jump; Hum.UseJumpPower = true end
    end
end)

-- LOGICA DE SALIDA DE CARGA
task.wait(4)
local fade = TweenService:Create(LoadingFrame, TweenInfo.new(1), {BackgroundTransparency = 1})
TweenService:Create(AnimeImg, TweenInfo.new(1), {ImageTransparency = 1}):Play()
TweenService:Create(TeamLabel, TweenInfo.new(1), {TextTransparency = 1}):Play()
fade:Play()
fade.Completed:Connect(function()
    LoadingFrame:Destroy()
    Main.Visible = true
end)

-- Botón Toggle
local TBtn = Instance.new("TextButton", Screen)
TBtn.Size = UDim2.new(0, 45, 0, 45)
TBtn.Position = UDim2.new(0, 10, 0.5, 0)
TBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
TBtn.Text = "TM"
TBtn.TextColor3 = Color3.fromRGB(255, 0, 150)
TBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", TBtn).CornerRadius = UDim.new(1, 0)
TBtn.MouseButton1Click:Connect(function() Main.Visible = not Main.Visible end)
RunService.RenderStepped:Connect(function() Gradient.Rotation = Gradient.Rotation + 2 end)

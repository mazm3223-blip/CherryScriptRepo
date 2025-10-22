-- Cherry Script for Xeno Executor
-- Fly hack with toggle menu and additional features

local Cherry = {}
Cherry.Version = "1.0"
Cherry.Enabled = false

-- Services
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

-- Player and Character
local Player = Players.LocalPlayer
local Mouse = Player:GetMouse()
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")

-- GUI Setup
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CherryGui"
ScreenGui.Parent = Player:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 200, 0, 150)
Frame.Position = UDim2.new(0.5, -100, 0.5, -75)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Title.Text = "Cherry Script v" .. Cherry.Version
Title.TextColor3 = Color3.fromRGB(255, 0, 0)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 18
Title.Parent = Frame

local FlyToggle = Instance.new("TextButton")
FlyToggle.Size = UDim2.new(1, -20, 0, 30)
FlyToggle.Position = UDim2.new(0, 10, 0, 40)
FlyToggle.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
FlyToggle.Text = "Fly: OFF"
FlyToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
FlyToggle.Font = Enum.Font.SourceSans
FlyToggle.TextSize = 16
FlyToggle.Parent = Frame

local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(1, -20, 0, 20)
SpeedLabel.Position = UDim2.new(0, 10, 0, 80)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Text = "Fly Speed: 50"
SpeedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedLabel.Font = Enum.Font.SourceSans
SpeedLabel.TextSize = 14
SpeedLabel.Parent = Frame

local SpeedSlider = Instance.new("TextButton") -- Simple slider simulation
SpeedSlider.Size = UDim2.new(1, -20, 0, 20)
SpeedSlider.Position = UDim2.new(0, 10, 0, 100)
SpeedSlider.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
SpeedSlider.Text = ""
SpeedSlider.Parent = Frame

local SliderKnob = Instance.new("Frame")
SliderKnob.Size = UDim2.new(0, 10, 1, 0)
SliderKnob.Position = UDim2.new(0.5, -5, 0, 0)
SliderKnob.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
SliderKnob.Parent = SpeedSlider

-- Variables
local FlySpeed = 50
local MaxSpeed = 200
local MinSpeed = 10
local FlyBodyVelocity = nil
local FlyBodyGyro = nil
local Keys = {W = false, A = false, S = false, D = false, Space = false, LeftControl = false}

-- Functions
function Cherry:ToggleFly()
    Cherry.Enabled = not Cherry.Enabled
    FlyToggle.Text = "Fly: " .. (Cherry.Enabled and "ON" or "OFF")
    FlyToggle.BackgroundColor3 = Cherry.Enabled and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(70, 70, 70)
    
    if Cherry.Enabled then
        FlyBodyVelocity = Instance.new("BodyVelocity")
        FlyBodyVelocity.Velocity = Vector3.new(0, 0, 0)
        FlyBodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        FlyBodyVelocity.Parent = HumanoidRootPart
        
        FlyBodyGyro = Instance.new("BodyGyro")
        FlyBodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
        FlyBodyGyro.P = 9000
        FlyBodyGyro.Parent = HumanoidRootPart
        
        Humanoid.PlatformStand = true
    else
        if FlyBodyVelocity then FlyBodyVelocity:Destroy() end
        if FlyBodyGyro then FlyBodyGyro:Destroy() end
        Humanoid.PlatformStand = false
    end
end

function Cherry:UpdateFly()
    if not Cherry.Enabled then return end
    
    local Direction = Vector3.new(0, 0, 0)
    if Keys.W then Direction = Direction + workspace.CurrentCamera.CFrame.LookVector end
    if Keys.S then Direction = Direction - workspace.CurrentCamera.CFrame.LookVector end
    if Keys.D then Direction = Direction + workspace.CurrentCamera.CFrame.RightVector end
    if Keys.A then Direction = Direction - workspace.CurrentCamera.CFrame.RightVector end
    if Keys.Space then Direction = Direction + Vector3.new(0, 1, 0) end
    if Keys.LeftControl then Direction = Direction - Vector3.new(0, 1, 0) end
    
    if Direction.Magnitude > 0 then
        Direction = Direction.Unit
    end
    
    FlyBodyVelocity.Velocity = Direction * FlySpeed
    FlyBodyGyro.CFrame = workspace.CurrentCamera.CFrame
end

-- Additional Features
-- Infinite Jump
local InfJumpEnabled = false
local InfJumpToggle = Instance.new("TextButton")
InfJumpToggle.Size = UDim2.new(1, -20, 0, 30)
InfJumpToggle.Position = UDim2.new(0, 10, 0, 130) -- Adjusted position
InfJumpToggle.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
InfJumpToggle.Text = "Infinite Jump: OFF"
InfJumpToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
InfJumpToggle.Font = Enum.Font.SourceSans
InfJumpToggle.TextSize = 16
InfJumpToggle.Parent = Frame

function Cherry:ToggleInfJump()
    InfJumpEnabled = not InfJumpEnabled
    InfJumpToggle.Text = "Infinite Jump: " .. (InfJumpEnabled and "ON" or "OFF")
    InfJumpToggle.BackgroundColor3 = InfJumpEnabled and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(70, 70, 70)
end

UserInputService.JumpRequest:Connect(function()
    if InfJumpEnabled then
        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- Noclip (Additional Feature)
local NoclipEnabled = false
local NoclipToggle = Instance.new("TextButton")
NoclipToggle.Size = UDim2.new(1, -20, 0, 30)
NoclipToggle.Position = UDim2.new(0, 10, 0, 170) -- Adjusted position
NoclipToggle.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
NoclipToggle.Text = "Noclip: OFF"
NoclipToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
NoclipToggle.Font = Enum.Font.SourceSans
NoclipToggle.TextSize = 16
NoclipToggle.Parent = Frame

function Cherry:ToggleNoclip()
    NoclipEnabled = not NoclipEnabled
    NoclipToggle.Text = "Noclip: " .. (NoclipEnabled and "ON" or "OFF")
    NoclipToggle.BackgroundColor3 = NoclipEnabled and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(70, 70, 70)
end

RunService.Stepped:Connect(function()
    if NoclipEnabled and Character then
        for _, part in ipairs(Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

-- Adjust frame size for additional buttons
Frame.Size = UDim2.new(0, 200, 0, 210)

-- Event Listeners
FlyToggle.MouseButton1Click:Connect(Cherry.ToggleFly)
InfJumpToggle.MouseButton1Click:Connect(Cherry.ToggleInfJump)
NoclipToggle.MouseButton1Click:Connect(Cherry.ToggleNoclip)

UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.W then Keys.W = true end
    if input.KeyCode == Enum.KeyCode.A then Keys.A = true end
    if input.KeyCode == Enum.KeyCode.S then Keys.S = true end
    if input.KeyCode == Enum.KeyCode.D then Keys.D = true end
    if input.KeyCode == Enum.KeyCode.Space then Keys.Space = true end
    if input.KeyCode == Enum.KeyCode.LeftControl then Keys.LeftControl = true end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.W then Keys.W = false end
    if input.KeyCode == Enum.KeyCode.A then Keys.A = false end
    if input.KeyCode == Enum.KeyCode.S then Keys.S = false end
    if input.KeyCode == Enum.KeyCode.D then Keys.D = false end
    if input.KeyCode == Enum.KeyCode.Space then Keys.Space = false end
    if input.KeyCode == Enum.KeyCode.LeftControl then Keys.LeftControl = false end
end)

RunService.RenderStepped:Connect(Cherry.UpdateFly)

-- Slider Logic (Simple click to adjust)
SpeedSlider.MouseButton1Down:Connect(function()
    local connection
    connection = UserInputService.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            local x = math.clamp((input.Position.X - SpeedSlider.AbsolutePosition.X) / SpeedSlider.AbsoluteSize.X, 0, 1)
            SliderKnob.Position = UDim2.new(x, -5, 0, 0)
            FlySpeed = MinSpeed + (MaxSpeed - MinSpeed) * x
            SpeedLabel.Text = "Fly Speed: " .. math.floor(FlySpeed)
        end
    end)
    local upConnection = UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            connection:Disconnect()
            upConnection:Disconnect()
        end
    end)
end)

-- Respawn Handling
Player.CharacterAdded:Connect(function(newChar)
    Character = newChar
    Humanoid = Character:WaitForChild("Humanoid")
    HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
    if Cherry.Enabled then
        Cherry:ToggleFly()
        Cherry:ToggleFly() -- Re-enable
    end
end)

print("Cherry Script Loaded! Use the GUI to toggle features.")

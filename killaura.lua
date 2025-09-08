-- // Simple Kill Aura with menu
local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Orion/main/source"))()

local Window = OrionLib:MakeWindow({Name = "Kill Aura Hub", HidePremium = false, SaveConfig = true, ConfigFolder = "Killaura"})

local enabled = false
local range = 50

-- Tab chính
local Tab = Window:MakeTab({
    Name = "Kill Aura",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

-- Toggle bật/tắt
Tab:AddToggle({
    Name = "Kill Aura",
    Default = false,
    Callback = function(v)
        enabled = v
    end
})

-- Slider chỉnh khoảng cách
Tab:AddSlider({
    Name = "Range",
    Min = 10,
    Max = 300,
    Default = 50,
    Color = Color3.fromRGB(255,255,255),
    Increment = 10,
    ValueName = "studs",
    Callback = function(v)
        range = v
    end    
})

-- Hàm tấn công
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ToolDamage = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("ToolDamageObject")
local player = game.Players.LocalPlayer

game:GetService("RunService").RenderStepped:Connect(function()
    if enabled then
        for _, mob in pairs(workspace.Characters:GetChildren()) do
            if mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
                local hrp = mob:FindFirstChild("HumanoidRootPart")
                local tool = player.Character and player.Character:FindFirstChildWhichIsA("Tool")
                if hrp and tool and (hrp.Position - player.Character.HumanoidRootPart.Position).Magnitude <= range then
                    local args = {
                        mob,
                        tool,
                        "1_1810667138",
                        hrp.CFrame
                    }
                    ToolDamage:InvokeServer(unpack(args))
                end
            end
        end
    end
end)

OrionLib:Init()

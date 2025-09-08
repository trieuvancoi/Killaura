--// Services
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local lp = Players.LocalPlayer

--// Remote
local ToolDamage = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("ToolDamageObject")

--// OrionLib UI
local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Orion/main/source"))()

local Window = OrionLib:MakeWindow({Name = "Kill Aura Hub", HidePremium = false, SaveConfig = true, ConfigFolder = "KillAuraHub"})

--// Variables
local KillAura = false
local Range = 50
local TargetMode = "All"

--// Tabs
local Tab = Window:MakeTab({Name = "Main", Icon = "rbxassetid://4483345998", PremiumOnly = false})

--// Kill Aura Toggle
Tab:AddToggle({
    Name = "Kill Aura",
    Default = false,
    Callback = function(v)
        KillAura = v
    end    
})

--// Range Slider
Tab:AddSlider({
    Name = "Kill Aura Range",
    Min = 10,
    Max = 300,
    Default = 50,
    Color = Color3.fromRGB(255,255,255),
    Increment = 10,
    ValueName = "studs",
    Callback = function(v)
        Range = v
    end    
})

--// Target Mode Dropdown
Tab:AddDropdown({
    Name = "Kill Aura Targets",
    Default = "All",
    Options = {"All", "Near"},
    Callback = function(v)
        TargetMode = v
    end    
})

--// Kill Aura Logic
RunService.RenderStepped:Connect(function()
    if not KillAura then return end

    local tool = lp.Character and lp.Character:FindFirstChildOfClass("Tool")
    if not tool then return end

    for _, mob in pairs(workspace.Characters:GetChildren()) do
        if mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 and mob:FindFirstChild("HumanoidRootPart") then
            local dist = (mob.HumanoidRootPart.Position - lp.Character.HumanoidRootPart.Position).Magnitude
            if TargetMode == "All" or dist <= Range then
                local args = {
                    mob,
                    tool,
                    "1_1810667138",
                    mob.HumanoidRootPart.CFrame
                }
                ToolDamage:InvokeServer(unpack(args))
            end
        end
    end
end)

OrionLib:Init()

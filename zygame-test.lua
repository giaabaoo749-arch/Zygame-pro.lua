-- Zygame Hub | Ultimate Final Version
local _ENV = (getgenv or getrenv or getfenv)()

-- 1. Load Rayfield UI
local success, Rayfield = pcall(function()
    return loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
end)
if not success then return end

-- 2. Variables
_G.FastAttack = false
_G.AutoClick = false
_G.AutoRaceV3 = false
_G.AttackSpeed = 0.05
_G.WalkSpeed = 16
_G.JumpPower = 50
_G.LockSpeed = false

-- 3. Logic: Fast Attack (Combat)
task.spawn(function()
    while task.wait(_G.AttackSpeed) do 
        if _G.FastAttack then
            pcall(function()
                local char = game.Players.LocalPlayer.Character
                if char then
                    local tool = char:FindFirstChildOfClass("Tool")
                    if tool then tool:Activate() end
                end
            end)
        end
    end
end)

-- 4. Logic: Auto Click (General)
task.spawn(function()
    while task.wait(0.1) do
        if _G.AutoClick then
            pcall(function()
                local vim = game:GetService("VirtualInputManager")
                vim:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                task.wait(0.01)
                vim:SendMouseButtonEvent(0, 0, 0, false, game, 1)
            end)
        end
    end
end)

-- 5. Logic: Auto Race V3
task.spawn(function()
    while task.wait(1) do 
        if _G.AutoRaceV3 then
            pcall(function()
                local vim = game:GetService("VirtualInputManager")
                vim:SendKeyEvent(true, Enum.KeyCode.T, false, game)
                task.wait(0.1)
                vim:SendKeyEvent(false, Enum.KeyCode.T, false, game)
            end)
        end
    end
end)

-- 6. Logic: Movement Lock (Anti-Reset)
game:GetService("RunService").RenderStepped:Connect(function()
    if _G.LockSpeed then
        pcall(function()
            local hum = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
            if hum then
                hum.WalkSpeed = _G.WalkSpeed
                hum.JumpPower = _G.JumpPower
            end
        end)
    end
end)

-- 7. GUI Creation
local Window = Rayfield:CreateWindow({
    Name = "Zygame Hub | Ultimate",
    LoadingTitle = "Zygame Hub Initializing...",
    KeySystem = true, 
    KeySettings = { Title = "Key System", Note = "Key: zygamevn", Key = {"zygamevn"} }
})

-- Tab: Main
local MainTab = Window:CreateTab("Main", "sword")
MainTab:CreateToggle({Name = "Fast Attack", Callback = function(v) _G.FastAttack = v end})
MainTab:CreateToggle({Name = "Auto Click", Callback = function(v) _G.AutoClick = v end})

-- Tab: Movement
local MoveTab = Window:CreateTab("Movement", "move")
MoveTab:CreateToggle({Name = "Lock Speed & Jump", Callback = function(v) _G.LockSpeed = v end})
MoveTab:CreateSlider({Name = "WalkSpeed", Range = {16, 300}, CurrentValue = 16, Callback = function(v) _G.WalkSpeed = v end})
MoveTab:CreateSlider({Name = "JumpPower", Range = {50, 500}, CurrentValue = 50, Callback = function(v) _G.JumpPower = v end})

-- Tab: Settings
local SettingsTab = Window:CreateTab("Settings", "settings")
SettingsTab:CreateToggle({Name = "Auto Race V3 (Press T)", Callback = function(v) _G.AutoRaceV3 = v end})
SettingsTab:CreateSlider({Name = "Attack Speed (Delay)", Range = {0.01, 0.5}, Increment = 0.01, CurrentValue = 0.05, Callback = function(v) _G.AttackSpeed = v end})
SettingsTab:CreateButton({Name = "Teleport to Spawn", Callback = function() 
    pcall(function() 
        local spawn = workspace:FindFirstChild("SpawnLocation") or workspace:FindFirstChild("Spawns")
        if spawn then game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = spawn.CFrame end 
    end) 
end})
SettingsTab:CreateButton({Name = "Unlock FPS", Callback = function() setfpscap(999) end})

Rayfield:Notify({Title = "Zygame Hub", Content = "Loaded successfully!", Duration = 3})


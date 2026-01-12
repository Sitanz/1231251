local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local lp = Players.LocalPlayer

-- 1. MULTIPLIER TERMINAL UI
local screenGui = Instance.new("ScreenGui", lp.PlayerGui)
screenGui.Name = "MassCatchV50"

local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 320, 0, 180)
main.Position = UDim2.new(0.4, 0, 0.4, 0)
main.BackgroundColor3 = Color3.fromRGB(0, 0, 30) -- Midnight Blue
main.Draggable = true
main.Active = true

local status = Instance.new("TextLabel", main)
status.Size = UDim2.new(1, 0, 0, 80)
status.Text = "SYSTEM: READY\n[TANGKAP 1 IKAN UNTUK MEMICU 1000X]"
status.TextColor3 = Color3.new(0, 1, 1)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Code
status.TextSize = 13

local btnMulti = Instance.new("TextButton", main)
btnMulti.Size = UDim2.new(0, 280, 0, 60)
btnMulti.Position = UDim2.new(0, 20, 0, 90)
btnMulti.Text = "ACTIVATE 1000X MULTIPLIER"
btnMulti.BackgroundColor3 = Color3.fromRGB(0, 0, 150)
btnMulti.TextColor3 = Color3.new(1, 1, 1)
btnMulti.Font = Enum.Font.GothamBold

-- 2. THE MULTIPLIER ENGINE
local multiActive = false

btnMulti.MouseButton1Click:Connect(function()
    multiActive = not multiActive
    btnMulti.Text = multiActive and "MULTIPLIER: ACTIVE" or "ACTIVATE 1000X MULTIPLIER"
    btnMulti.BackgroundColor3 = multiActive and Color3.fromRGB(0, 200, 255) or Color3.fromRGB(0, 0, 150)
end)

-- LOGIKA HACKER: Intercept dan Duplikasi Sinyal Tangkapan
local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    local args = {...}
    
    -- Mencari Remote yang dipicu saat ikan didapat (Catch/Reward/Loot)
    if multiActive and method == "FireServer" and (self.Name:lower():match("catch") or self.Name:lower():match("fish") or self.Name:lower():match("reward")) then
        status.Text = "LOG: MULTIPLYING CATCH 1000X..."
        
        -- Kita tembak 1000 kali secara instan menggunakan coroutine
        task.spawn(function()
            for i = 1, 1000 do
                self:FireServer(unpack(args))
                if i % 100 == 0 then task.wait() end -- Jeda kecil per 100 agar tidak crash
            end
            status.Text = "LOG: 1000 FISH INJECTED! SELL THEM NOW."
        end)
    end
    
    return oldNamecall(self, ...)
end)
-- 🔫 NexoSet Hub 🔫
-- Made by Set & MrBudhathoki
-- Game user: GrowAGarden4Dev
-- YT: @ItzSetx95

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "NexoSetHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(300, 390)
main.Position = UDim2.new(0.5, -150, 0.5, -195)
main.BackgroundColor3 = Color3.fromRGB(18, 18, 27)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local function label(text, y, size)
local obj = Instance.new("TextLabel")
obj.Size = UDim2.new(1, -20, 0, 30)
obj.Position = UDim2.fromOffset(10, y)
obj.BackgroundTransparency = 1
obj.Text = text
obj.TextColor3 = Color3.new(1,1,1)
obj.TextSize = size or 16
obj.Font = Enum.Font.GothamBold
obj.TextXAlignment = Enum.TextXAlignment.Left
obj.Parent = main
return obj
end

local function button(text, y, callback)
local b = Instance.new("TextButton")
b.Size = UDim2.new(1, -20, 0, 32)
b.Position = UDim2.fromOffset(10, y)
b.BackgroundColor3 = Color3.fromRGB(43, 43, 62)
b.TextColor3 = Color3.new(1,1,1)
b.TextSize = 13
b.Font = Enum.Font.GothamBold
b.Text = text
b.Parent = main

local c = Instance.new("UICorner")  
c.CornerRadius = UDim.new(0, 7)  
c.Parent = b  

b.MouseButton1Click:Connect(callback)  
return b

end

local function notify(message)
pcall(function()
StarterGui:SetCore("SendNotification", {
Title = "NexoSet Hub",
Text = message,
Duration = 3
})
end)
end

label("🔫 NexoSet Hub 🔫", 10, 21)
label("AIM SECTION", 48, 14)

local settings = {
SilentAim = false,
AimBot = false,
AutoFire = false
}

local function toggle(name, y)
local b = button(name .. " : Disabled", y, function()
settings[name] = not settings[name]
b.Text = name .. " : " ..
(settings[name] and "Enabled" or "Disabled")
b.BackgroundColor3 = settings[name]
and Color3.fromRGB(75, 55, 150)
or Color3.fromRGB(43, 43, 62)
end)
return b
end

toggle("SilentAim", 78)
toggle("Aim Bot", 116)
toggle("Auto Fire", 154)

label("AIM AT", 192, 14)

local aimAt = "Head"

button("Target: Head / Body", 220, function()
aimAt = aimAt == "Head" and "Body" or "Head"
notify("Selected target: " .. aimAt)
end)

label("REDEEM SECTION", 260, 14)

button("🎁 Redeem All Codes", 288, function()
notify("Open Rivals' official code redemption menu.")
end)

label("FPS SECTION", 328, 14)

local fpsLabel = label("Game FPS: Calculating...", 352, 13)

local frames = 0
local elapsed = 0

RunService.RenderStepped:Connect(function(dt)
frames += 1
elapsed += dt

if elapsed >= 1 then  
    fpsLabel.Text = "Game FPS: " .. frames  
    frames = 0  
    elapsed = 0  
end

end)

label("Made by: Set & MrBudhathoki", 380, 10)

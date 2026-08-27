-- تحميل مكتبة Rayfield المخصصة لـ Night Hub
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- إنشاء النافذة الرئيسية بتصميم مطاطي ونفس الألوان
local Window = Rayfield:CreateWindow({
   Name = "Night Hub | Steal an Egg 🥚",
   LoadingTitle = "BHY HUB Loading...",
   LoadingSubtitle = "بواسطة حسين (BHY)",
   ConfigurationSaving = { Enabled = false },
   Discord = { Enabled = false },
   KeySystem = false
})

-- 🔴 زر اللوجو العائم (BHY) لفتح وإغلاق القائمة
local ScreenGui = Instance.new("ScreenGui")
local LogoButton = Instance.new("TextButton")
local UICorner = Instance.new("UICorner")

ScreenGui.Parent = game:GetService("CoreGui") or game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

LogoButton.Name = "BHY_LogoToggle"
LogoButton.Parent = ScreenGui
LogoButton.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
LogoButton.Position = UDim2.new(0.015, 0, 0.4, 0)
LogoButton.Size = UDim2.new(0, 50, 0, 50)
LogoButton.Font = Enum.Font.SourceSansBold
LogoButton.Text = "BHY"
LogoButton.TextColor3 = Color3.fromRGB(255, 255, 255)
LogoButton.TextSize = 18
LogoButton.Draggable = true
LogoButton.Active = true

UICorner.CornerRadius = UDim.new(1, 0) -- زر دائري نفس الفيديو
UICorner.Parent = LogoButton

LogoButton.MouseButton1Click:Connect(function()
    Rayfield:Toggle()
end)

--------------------------------------------------------------------
-- 📁 التبويبات (Tabs) مثل السكربت الأصلي
--------------------------------------------------------------------
local TabAuto = Window:CreateTab("Auto", 4483362458)
local TabXray = Window:CreateTab("Egg X-ray", 4483362458)
local TabGuard = Window:CreateTab("Guard", 4483362458)
local TabSpeed = Window:CreateTab("Speed", 4483362458)

--------------------------------------------------------------------
-- 1. تبويب Auto
--------------------------------------------------------------------
local AutoFarm = false
TabAuto:CreateToggle({
   Name = "Auto Farm Eggs (تجميع البيض تلقائياً)",
   CurrentValue = false,
   Callback = function(Value)
      AutoFarm = Value
      task.spawn(function()
         while AutoFarm do
            pcall(function()
               for _, obj in pairs(workspace:GetDescendants()) do
                  if AutoFarm and obj.Name:lower():find("egg") and obj:IsA("BasePart") then
                     local char = game.Players.LocalPlayer.Character
                     if char and char:FindFirstChild("HumanoidRootPart") then
                        char.HumanoidRootPart.CFrame = obj.CFrame + Vector3.new(0, 3, 0)
                        task.wait(0.3)
                     end
                  end
               end
            end)
            task.wait(0.5)
         end
      end)
   end,
})

local AntiAFK = true
TabAuto:CreateToggle({
   Name = "Anti AFK (منع الخروج التلقائي)",
   CurrentValue = true,
   Callback = function(Value)
      AntiAFK = Value
   end,
})

game:GetService("Players").LocalPlayer.Idled:Connect(function()
   if AntiAFK then
      local VirtualUser = game:GetService("VirtualUser")
      VirtualUser:CaptureController()
      VirtualUser:ClickButton2(Vector2.new())
   end
end)

--------------------------------------------------------------------
-- 2. تبويب Egg X-ray
--------------------------------------------------------------------
local Xray = false
TabXray:CreateToggle({
   Name = "Egg X-ray ESP (كشف أماكن البيض والندرة)",
   CurrentValue = false,
   Callback = function(Value)
      Xray = Value
      for _, v in pairs(workspace:GetDescendants()) do
         if v.Name:lower():find("egg") and v:IsA("BasePart") then
            if Xray then
               if not v:FindFirstChild("BHY_ESP") then
                  local hl = Instance.new("Highlight")
                  hl.Name = "BHY_ESP"
                  hl.FillColor = Color3.fromRGB(0, 255, 120)
                  hl.Parent = v
               end
            else
               if v:FindFirstChild("BHY_ESP") then
                  v.BHY_ESP:Destroy()
               end
            end
         end
      end
   end,
})

--------------------------------------------------------------------
-- 3. تبويب Guard
--------------------------------------------------------------------
TabGuard:CreateToggle({
   Name = "God Mode (وضع الحماية وعدم الموت)",
   CurrentValue = false,
   Callback = function(Value)
      local hum = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
      if hum then
         if Value then
            hum.MaxHealth = math.huge
            hum.Health = math.huge
         else
            hum.MaxHealth = 100
            hum.Health = 100
         end
      end
   end,
})

--------------------------------------------------------------------
-- 4. تبويب Speed
--------------------------------------------------------------------
TabSpeed:CreateSlider({
   Name = "Speed Boost (السرعة العالية)",
   Range = {16, 250},
   Increment = 1,
   CurrentValue = 80,
   Callback = function(Value)
      local hum = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
      if hum then
         hum.WalkSpeed = Value
      end
   end,
})

-- إشعار النجاح
Rayfield:Notify({
   Title = "BHY HUB",
   Content = "تم تشغيل السكربت بتصميم Night Hub بنجاح!",
   Duration = 5,
})

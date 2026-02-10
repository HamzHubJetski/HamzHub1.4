--// Auto Get CFrame - HamzHub Helper
--// Fish It | Mobile Friendly

local Players = game:GetService("Players")
local LP = Players.LocalPlayer

local function GetCFrame()
    local char = LP.Character or LP.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart")

    local cf = hrp.CFrame
    local text = "CFrame.new(" ..
        math.floor(cf.X*100)/100 .. ", " ..
        math.floor(cf.Y*100)/100 .. ", " ..
        math.floor(cf.Z*100)/100 .. ")"

    print("========== ISLAND CFRAME ==========")
    print(text)
    print("==================================")

    -- copy to clipboard (executor support)
    pcall(function()
        setclipboard(text)
    end)
end

-- UI BUTTON
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "GetCFrameUI"

local btn = Instance.new("TextButton", gui)
btn.Size = UDim2.new(0,180,0,45)
btn.Position = UDim2.new(0.5,-90,0.8,0)
btn.BackgroundColor3 = Color3.fromRGB(255, 220, 80)
btn.Text = "📍 GET CFRAME"
btn.Font = Enum.Font.GothamBold
btn.TextSize = 14
btn.TextColor3 = Color3.new(0,0,0)
btn.BorderSizePixel = 0
btn.Active = true
btn.Draggable = true

btn.MouseButton1Click:Connect(GetCFrame)

print("Auto Get CFrame Loaded ✅")

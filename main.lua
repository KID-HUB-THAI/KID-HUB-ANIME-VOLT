local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
local Window = WindUI:CreateWindow({
    Title = "zoom hub",
    Icon = "door-open", -- lucide icon. optional
    Author = "by .Zoom = gay", -- optional
})
local Tab = Window:Tab({
    Title = "Tab Title",
    Icon = "bird", -- optional
    Locked = false,
})

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

-- โฟลเดอร์เกาะ
local islandFolder = workspace:WaitForChild("Island")

-- สร้างรายชื่อเกาะใส่ Dropdown อัตโนมัติ
local islandNames = {}
for _, island in ipairs(islandFolder:GetChildren()) do
    table.insert(islandNames, island.Name)
end

-- เก็บชื่อเกาะที่เลือกไว้
local selectedIsland = nil

---------------------------------------------------------------------
-- DROPDOWN เลือกเกาะ
---------------------------------------------------------------------
local Dropdown = Tab:Dropdown({
    Title = "เลือกเกาะ",
    Desc = "เลือกเกาะที่ต้องการวาป",
    Values = islandNames,
    Value = islandNames[1],

    Callback = function(option)
        selectedIsland = option
        print("เลือกเกาะ:", option)
    end
})

---------------------------------------------------------------------
-- BUTTON ปุ่มวาป
---------------------------------------------------------------------
local Button = Tab:Button({
    Title = "วาปไปยังเกาะ",
    Desc = "กดเพื่อวาปไปยังเกาะที่เลือกไว้",
    Locked = false,

    Callback = function()
        if not selectedIsland then
            warn("❌ โปรดเลือกเกาะก่อนวาป!")
            return
        end

        -- หาเกาะที่เลือกจาก Workspace
        local targetIsland = islandFolder:FindFirstChild(selectedIsland)
        if not targetIsland then
            warn("❌ ไม่พบเกาะใน workspace:", selectedIsland)
            return
        end

        -- คำนวณ CFrame จุดวาป
        local targetCFrame

        if targetIsland:IsA("BasePart") then
            targetCFrame = targetIsland.CFrame + Vector3.new(0, 5, 0)

        elseif targetIsland:IsA("Model") then
            local primary = targetIsland.PrimaryPart
            if primary then
                targetCFrame = primary.CFrame + Vector3.new(0, 5, 0)
            else
                warn("❌ Model '" .. selectedIsland .. "' ไม่มี PrimaryPart")
                return
            end
        end

        -- วาปผู้เล่น
        hrp.CFrame = targetCFrame
        print("✔ วาปสำเร็จ! ไปที่:", selectedIsland)
    end
})

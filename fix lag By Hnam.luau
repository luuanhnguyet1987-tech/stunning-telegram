-- [[ HAINAM FIXLAG - ULTIMATE PERFORMANCE V3 ]] --

local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local Lighting = game:GetService("Lighting")

-- 1. MỞ KHÓA FPS (1000)
if setfpscap then setfpscap(1000) end

-- 2. HÀM FIX LAG TỐI ƯU (Xóa 60% hiệu ứng, 40% đồ họa, Xóa sương mù/mây)
local function MaxPerformance()
    Lighting.FogEnd = 100000
    Lighting.GlobalShadows = false
    
    for _, v in pairs(game:GetDescendants()) do
        -- Xóa 60% hiệu ứng & Skin
        if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Decal") or v:IsA("Texture") then
            if math.random(1, 10) <= 6 then
                v:Destroy()
            end
        end
        
        -- Giảm 40% đồ họa (Chuyển về Plastic)
        if v:IsA("BasePart") or v:IsA("MeshPart") then
            v.Material = Enum.Material.Plastic
            v.CastShadow = false
        end

        -- Xóa mây/khí quyển
        if v:IsA("Clouds") or v:IsA("Atmosphere") then
            v:Destroy()
        end
    end
end

MaxPerformance()

-- 3. TẠO HIỂN THỊ (Góc trên bên phải)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HainamStatsV3"
ScreenGui.Parent = (gethui and gethui()) or game:GetService("CoreGui")

local InfoLabel = Instance.new("TextLabel")
InfoLabel.Parent = ScreenGui
InfoLabel.BackgroundTransparency = 1
InfoLabel.Position = UDim2.new(1, -350, 0, 15) -- Vị trí góc trên bên phải
InfoLabel.Size = UDim2.new(0, 330, 0, 35)
InfoLabel.Font = Enum.Font.Code
InfoLabel.TextSize = 20
InfoLabel.TextXAlignment = Enum.TextXAlignment.Right
InfoLabel.RichText = true

-- THÊM HIỆU ỨNG LÀM MỜ VIỀN CHỮ (TextStroke) 10%
InfoLabel.TextStrokeTransparency = 0.9 -- Làm mờ 10% (độ đậm là 0.1, độ trong suốt là 0.9)
InfoLabel.TextStrokeColor3 = Color3.new(0, 0, 0) -- Viền đen để dễ nhìn

-- Biến lưu trữ thông số
local displayFPS = 0
local displayPing = 0
local lastUpdate = 0

-- 4. VÒNG LẶP CẬP NHẬT (FPS/Ping mỗi 0.5s | Chữ cầu vồng liên tục)
RunService.RenderStepped:Connect(function()
    -- Cập nhật chỉ số mỗi 0.5 giây
    local currentTime = tick()
    if currentTime - lastUpdate >= 0.5 then
        displayFPS = math.floor(1 / RunService.RenderStepped:Wait())
        displayPing = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
        lastUpdate = currentTime
    end

    -- Hiệu ứng cầu vồng cho toàn bộ dòng chữ
    local hue = tick() % 3 / 3 
    local rainbowHex = Color3.fromHSV(hue, 0.8, 1):ToHex()
    
    InfoLabel.Text = string.format(
        '<font color="#%s">FPS: %d | Ping: %d | hainam fixlag</font>',
        rainbowHex, displayFPS, displayPing
    )
end)

print("Hainam Fixlag V3: 1000 FPS | 0.5s Update | Rainbow Text | Blurred Stroke Enabled")

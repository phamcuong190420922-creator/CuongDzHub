--[[ Max Level & Godhuman & Tyrant Auto Farm ]]
if type(_G.__fa_stop) == "function" then pcall(_G.__fa_stop) end
getgenv()._AutoFarmRunId = (getgenv()._AutoFarmRunId or 0) + 1
local MY_RUN_ID = getgenv()._AutoFarmRunId
_G.Stop = false
local function IsCurrentRun()
    return (not _G.Stop) and (getgenv()._AutoFarmRunId == MY_RUN_ID)
end

local function restoreIdentity()
    pcall(function()
        if setthreadidentity then
            setthreadidentity(8)
        elseif setidentity then
            setidentity(8)
        elseif syn and syn.set_thread_identity then
            syn.set_thread_identity(8)
        end
    end)
end

local safeRequireCache = {}
local safeRequireFailedAt = {}
local function safeRequire(mod)
    if not mod then return nil end
    if safeRequireCache[mod] ~= nil then return safeRequireCache[mod] end
    local lastFail = safeRequireFailedAt[mod]
    if lastFail and (os.time() - lastFail) < 15 then return nil end
    local done, ok, res = false, false, nil
    task.spawn(function()
        ok, res = pcall(require, mod)
        done = true
    end)
    local t0 = tick()
    while not done and (tick() - t0) < 2.5 do
        task.wait()
    end
    restoreIdentity()
    if ok and res ~= nil then
        safeRequireCache[mod] = res
        safeRequireFailedAt[mod] = nil
        return res
    else
        safeRequireFailedAt[mod] = os.time()
        return nil
    end
end

local timeee = os.time()
local gameName = "Blox Fruit"
local LogService = game:GetService("LogService")

while not game:IsLoaded() do
    task.wait(0.1)
end

function CheckKick(prompt)
    pcall(function()
        print(prompt.TitleFrame.ErrorTitle.Text)
        if prompt.Name ~= "ErrorPrompt" then
            return
        end

        if prompt.TitleFrame.ErrorTitle.Text == "Teleport Failed" then
            game:GetService("TeleportService"):TeleportReconnect()
            return
        end

        if string.find(prompt.MessageArea.ErrorFrame.ErrorMessage.Text, "Unable to join game") then
            task.wait(2)
            game:GetService("TeleportService"):TeleportReconnect()
        end
    end)
end

pcall(function()
    game:GetService("CoreGui").RobloxPromptGui.promptOverlay.ChildAdded:Connect(CheckKick)
end)

pcall(function()
    gameName = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
end)

local reportedErrors = {}
function Report(message)
    local msg = tostring(message or "Unknown error")
    if reportedErrors[msg] then
        return
    end
    reportedErrors[msg] = true
    warn("[Script Error] " .. msg)
    pcall(function()
        if SetText then
            SetText("MainTextLabel", '<font color="#F87171">Error: ' .. msg:sub(1, 140) .. "</font>")
        end
    end)
end

Config = {
    Team = "Pirates",
    Configuration = {
        HopWhenIdle = true,
        AutoHop = true,
        AutoHopDelay = 60 * 60,
        TweenSpeed = 220,
        FpsBoost = true,         -- Siêu Fix Lag tích hợp sẵn (xóa hiệu ứng, texture, bóng, sóng nước)
        SuperFixLag = true,      -- Tối ưu sâu (tắt DamageCounter mọi Sea, giảm hiệu ứng chiêu thức)
        blackscreen = false,     -- Bật true hoặc bấm nút "3D: ON/OFF" trên UI để tắt render 3D siêu nhẹ máy
        FPS = nil,               -- Đặt số (vd: 30 hoặc 60) nếu muốn giới hạn FPS cho mát máy
        DebugLog = false         -- Bật true nếu muốn in log remote ra console
    },
    FastAttack = {
        Enabled = true,
        Interval = 0.08,            -- Nhịp đánh lan Net (RegisterAttack/RegisterHit)
        ToolRemoteInterval = 0.2,   -- Best config: interval = 0.2
        Range = 65,                 -- Tầm đánh lan Net
        ToolRemoteRange = 12,       -- Best config: range = 12 (quái thường bay cách ~8.6 studs)
        Move = 1,                   -- Best config: move = 1 (0 = xoay vòng 1..5)
        FaceTarget = true,          -- Xoay mặt thẳng về hướng quái trước khi đánh
        Parts = {"HumanoidRootPart", "UpperTorso", "Head", "ModelHitbox", "Torso"}
    },
    Items = {
        -- Farm Max Level -> Godhuman -> Farm Tyrant of the Skies lấy Fragments
        AutoFullyMelees = true,
        AutoFarmTyrant = true,
        TyrantTargetFragments = 0, -- 0 = farm liên tục; hoặc đặt mục tiêu (vd: 50000)
        AutoRandomFruit = true,    -- Tự động Random Fruit (Blox Fruit Gacha / Cousin) khi hết cooldown
        AutoStoreFruit = true      -- Tự động cất trái ác quỷ vào kho sau khi random/nhặt
    }
}

local function mmb()
    local W = {Instances = {}}
    do
        local rowOrder = {'Task1', 'Task2', "Currencies", 'Melees', 'LiveTime', 'DebugLine'}
        local rowMeta = {
            Task1      = {title = "MAIN TASK", color = Color3.fromRGB(56, 189, 248)},
            Task2      = {title = "SUB TASK",  color = Color3.fromRGB(129, 140, 248)},
            Currencies = {title = "STATS",     color = Color3.fromRGB(74, 222, 128)},
            Melees     = {title = "MELEES",    color = Color3.fromRGB(251, 191, 36)},
            LiveTime   = {title = "UPTIME",    color = Color3.fromRGB(148, 163, 184)},
            DebugLine  = {title = "MODULE",    color = Color3.fromRGB(244, 114, 182)},
        }

        local isVisible = true
        local blurTargets = {}

        pcall(function()
            local reparent = safeRequire(game.ReplicatedStorage:WaitForChild("Reparent", 5))
            if reparent then reparent.Unparent = function() end end
        end)

        local TweenService = game:GetService('TweenService')
        local UserInputService = game:GetService('UserInputService')
        local PlayersService = game:GetService('Players')
        local lpGuiOwner = PlayersService.LocalPlayer
        while not lpGuiOwner do
            task.wait(0.05)
            lpGuiOwner = PlayersService.LocalPlayer
        end
        local uiParent = lpGuiOwner:WaitForChild("PlayerGui", 10)
        if not uiParent then
            pcall(function()
                uiParent = (gethui and gethui()) or game:GetService('CoreGui')
            end)
        end

        -- Dọn UI cũ ở cả PlayerGui, gethui và CoreGui
        pcall(function()
            if uiParent then
                local old1 = uiParent:FindFirstChild("StatusMonitorHUD")
                if old1 then old1:Destroy() end
            end
        end)
        pcall(function()
            if gethui then
                local h = gethui()
                local old2 = h and h:FindFirstChild("StatusMonitorHUD")
                if old2 then old2:Destroy() end
            end
        end)
        pcall(function()
            local cg = game:GetService('CoreGui')
            local old3 = cg and cg:FindFirstChild("StatusMonitorHUD")
            if old3 then old3:Destroy() end
        end)

        local screenGui = Instance.new('ScreenGui')
        screenGui.Name = "StatusMonitorHUD"
        screenGui.Enabled = true
        screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        screenGui.IgnoreGuiInset = true
        screenGui.ResetOnSpawn = false
        screenGui.DisplayOrder = 999999
        screenGui.Parent = uiParent

        -- Nền đen cho chế độ tắt Render 3D (nằm dưới bảng Status Monitor)
        local blackScreenFrame = Instance.new("Frame")
        blackScreenFrame.Name = "BlackScreenOverlay"
        blackScreenFrame.Parent = screenGui
        blackScreenFrame.Size = UDim2.new(1, 0, 1, 0)
        blackScreenFrame.Position = UDim2.new(0, 0, 0, 0)
        blackScreenFrame.BackgroundColor3 = Color3.fromRGB(8, 10, 14)
        blackScreenFrame.BackgroundTransparency = 0
        blackScreenFrame.BorderSizePixel = 0
        blackScreenFrame.Visible = false
        blackScreenFrame.ZIndex = 1

        -- Hệ thống Siêu Fix Lag tích hợp sẵn (không tải script ngoài, giữ nguyên mắt tượng Tyrant)
        if Config.Configuration.FpsBoost or Config.Configuration.SuperFixLag then
            task.spawn(function()
                local LightingSvc = game:GetService("Lighting")
                local TerrainObj = workspace:FindFirstChildOfClass("Terrain")
                local isUltra = Config.Configuration.SuperFixLag ~= false

                local fpsTarget = Config.Configuration.FPS or Config.FPS
                if fpsTarget and setfpscap then
                    pcall(setfpscap, fpsTarget)
                end

                -- 1. Hạ mức đồ họa & ánh sáng xuống thấp nhất
                pcall(function()
                    local renderSettings = settings():FindFirstChild("Rendering") or settings().Rendering
                    if renderSettings then
                        renderSettings.QualityLevel = Enum.QualityLevel.Level01
                        pcall(function()
                            renderSettings.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
                        end)
                    end
                end)

                pcall(function()
                    LightingSvc.GlobalShadows = false
                    LightingSvc.FogEnd = 9e9
                    LightingSvc.FogStart = 9e9
                    LightingSvc.Brightness = 1
                    LightingSvc.EnvironmentDiffuseScale = 0
                    LightingSvc.EnvironmentSpecularScale = 0
                    if sethiddenproperty then
                        pcall(sethiddenproperty, LightingSvc, "Technology", Enum.Technology.Compatibility)
                    end
                end)

                -- Tắt toàn bộ hiệu ứng hậu kỳ trong Lighting
                local function stripLightingEffect(obj)
                    pcall(function()
                        if obj:IsA("PostEffect")
                            or obj:IsA("BlurEffect")
                            or obj:IsA("SunRaysEffect")
                            or obj:IsA("ColorCorrectionEffect")
                            or obj:IsA("BloomEffect")
                            or obj:IsA("DepthOfFieldEffect") then
                            obj.Enabled = false
                        elseif obj:IsA("Atmosphere") then
                            obj.Density = 0
                            obj.Haze = 0
                            obj.Glare = 0
                        elseif obj:IsA("Clouds") then
                            obj.Enabled = false
                        end
                    end)
                end

                for _, child in ipairs(LightingSvc:GetDescendants()) do
                    stripLightingEffect(child)
                end
                local lightingConn
                lightingConn = LightingSvc.DescendantAdded:Connect(function(desc)
                    if not IsCurrentRun() then
                        if lightingConn then lightingConn:Disconnect() end
                        return
                    end
                    stripLightingEffect(desc)
                end)

                -- 2. Tắt sóng nước & cỏ 3D trên Terrain
                if TerrainObj then
                    pcall(function()
                        TerrainObj.WaterWaveSize = 0
                        TerrainObj.WaterWaveSpeed = 0
                        TerrainObj.WaterReflectance = 0
                        TerrainObj.WaterTransparency = 0
                        if sethiddenproperty then
                            pcall(sethiddenproperty, TerrainObj, "Decoration", false)
                        end
                    end)
                end

                -- 3. Bộ lọc tối ưu đối tượng trong Workspace (an toàn cho quái, NPC, nhân vật & mắt tượng Tyrant)
                local function isTyrantEyePart(inst)
                    if not inst then return false end
                    local n = inst.Name:lower()
                    if string.find(n, "eye", 1, true) then return true end
                    local parent = inst.Parent
                    if parent and string.find(parent.Name:lower(), "eye", 1, true) then return true end
                    return false
                end

                local function isCharacterOrMob(inst)
                    local enemiesFolder = workspace:FindFirstChild("Enemies")
                    if enemiesFolder and inst:IsDescendantOf(enemiesFolder) then return true end
                    local npcsFolder = workspace:FindFirstChild("NPCs")
                    if npcsFolder and inst:IsDescendantOf(npcsFolder) then return true end
                    local lpChar = PlayersService.LocalPlayer and PlayersService.LocalPlayer.Character
                    if lpChar and inst:IsDescendantOf(lpChar) then return true end
                    return false
                end

                local function optimizeInstance(obj)
                    if not obj or not obj.Parent then return end
                    if isTyrantEyePart(obj) then return end

                    local cls = obj.ClassName
                    if cls == "ParticleEmitter" or cls == "Trail" then
                        pcall(function()
                            obj.Enabled = false
                            obj.Lifetime = NumberRange.new(0)
                        end)
                        return
                    elseif cls == "Beam" or cls == "Fire" or cls == "Smoke" or cls == "Sparkles" then
                        pcall(function() obj.Enabled = false end)
                        return
                    elseif cls == "Explosion" then
                        pcall(function()
                            obj.Visible = false
                            obj.BlastPressure = 1
                            obj.BlastRadius = 1
                        end)
                        return
                    elseif cls == "PointLight" or cls == "SpotLight" or cls == "SurfaceLight" then
                        pcall(function() obj.Enabled = false end)
                        return
                    end

                    if isCharacterOrMob(obj) then
                        if obj:IsA("BasePart") then
                            pcall(function() obj.CastShadow = false end)
                        end
                        return
                    end

                    if cls == "Decal" or cls == "Texture" then
                        pcall(function() obj.Transparency = 1 end)
                    elseif cls == "SurfaceAppearance" then
                        if isUltra then
                            pcall(function() obj:Destroy() end)
                        end
                    elseif cls == "MeshPart" then
                        pcall(function()
                            obj.Material = Enum.Material.SmoothPlastic
                            obj.Reflectance = 0
                            obj.CastShadow = false
                            if isUltra then
                                obj.TextureID = ""
                            end
                        end)
                    elseif cls == "SpecialMesh" then
                        if isUltra then
                            pcall(function() obj.TextureId = "" end)
                        end
                    elseif obj:IsA("BasePart") then
                        pcall(function()
                            obj.Material = Enum.Material.SmoothPlastic
                            obj.Reflectance = 0
                            obj.CastShadow = false
                        end)
                    end
                end

                -- Quét theo từng lô (250 đối tượng/frame) để không giật đứng máy lúc mới chạy
                local allDesc = workspace:GetDescendants()
                for idx = 1, #allDesc do
                    if not IsCurrentRun() then return end
                    optimizeInstance(allDesc[idx])
                    if idx % 250 == 0 then
                        task.wait()
                    end
                end

                -- Tự động tối ưu mọi đảo & hiệu ứng chiêu thức mới sinh ra về sau
                local wsConn
                wsConn = workspace.DescendantAdded:Connect(function(desc)
                    if not IsCurrentRun() then
                        if wsConn then wsConn:Disconnect() end
                        return
                    end
                    optimizeInstance(desc)
                end)

                -- Dọn rác bộ nhớ định kỳ nhẹ nhàng
                task.spawn(function()
                    while task.wait(30) do
                        if not IsCurrentRun() then break end
                        pcall(function() collectgarbage("step", 200) end)
                    end
                end)
            end)
        end

        local mainCard = Instance.new("Frame")
        mainCard.Name = "MainCard"
        mainCard.Parent = screenGui
        mainCard.AnchorPoint = Vector2.new(0, 0)
        mainCard.Position = UDim2.new(0, 16, 0, 64)
        mainCard.Size = UDim2.new(0.45, 0, 0, 0)
        mainCard.AutomaticSize = Enum.AutomaticSize.Y
        mainCard.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
        mainCard.BackgroundTransparency = 0.12
        mainCard.BorderSizePixel = 0
        mainCard.ZIndex = 2

        local sizeConstraint = Instance.new("UISizeConstraint")
        sizeConstraint.MinSize = Vector2.new(300, 0)
        sizeConstraint.MaxSize = Vector2.new(440, 9999)
        sizeConstraint.Parent = mainCard

        local cardCorner = Instance.new("UICorner")
        cardCorner.CornerRadius = UDim.new(0, 12)
        cardCorner.Parent = mainCard

        local cardStroke = Instance.new("UIStroke")
        cardStroke.Color = Color3.fromRGB(56, 189, 248)
        cardStroke.Transparency = 0.5
        cardStroke.Thickness = 1.5
        cardStroke.Parent = mainCard

        local cardPadding = Instance.new("UIPadding")
        cardPadding.PaddingTop = UDim.new(0, 12)
        cardPadding.PaddingBottom = UDim.new(0, 12)
        cardPadding.PaddingLeft = UDim.new(0, 14)
        cardPadding.PaddingRight = UDim.new(0, 14)
        cardPadding.Parent = mainCard

        local cardLayout = Instance.new("UIListLayout")
        cardLayout.FillDirection = Enum.FillDirection.Vertical
        cardLayout.SortOrder = Enum.SortOrder.LayoutOrder
        cardLayout.Padding = UDim.new(0, 6)
        cardLayout.Parent = mainCard

        local header = Instance.new("Frame")
        header.Name = "Header"
        header.Parent = mainCard
        header.Size = UDim2.new(1, 0, 0, 22)
        header.BackgroundTransparency = 1
        header.LayoutOrder = 1

        local statusDot = Instance.new("Frame")
        statusDot.Name = "StatusDot"
        statusDot.Parent = header
        statusDot.Size = UDim2.new(0, 8, 0, 8)
        statusDot.Position = UDim2.new(0, 0, 0.5, -4)
        statusDot.BackgroundColor3 = Color3.fromRGB(74, 222, 128)
        statusDot.BorderSizePixel = 0
        local dotCorner = Instance.new("UICorner")
        dotCorner.CornerRadius = UDim.new(1, 0)
        dotCorner.Parent = statusDot

        local titleText = Instance.new('TextLabel')
        titleText.Name = 'Title'
        titleText.Parent = header
        titleText.Position = UDim2.new(0, 16, 0, 0)
        titleText.Size = UDim2.new(1, -112, 1, 0)
        titleText.BackgroundTransparency = 1
        titleText.Font = Enum.Font.GothamBold
        titleText.Text = "STATUS MONITOR"
        titleText.TextColor3 = Color3.fromRGB(241, 245, 249)
        titleText.TextSize = 15
        titleText.TextXAlignment = Enum.TextXAlignment.Left

        local dragHint = Instance.new("TextLabel")
        dragHint.Name = "DragHint"
        dragHint.Parent = header
        dragHint.AnchorPoint = Vector2.new(1, 0)
        dragHint.Position = UDim2.new(1, 0, 0, 0)
        dragHint.Size = UDim2.new(0, 96, 1, 0)
        dragHint.BackgroundTransparency = 1
        dragHint.Font = Enum.Font.Gotham
        dragHint.Text = "Kéo để di chuyển"
        dragHint.TextColor3 = Color3.fromRGB(100, 116, 139)
        dragHint.TextSize = 10
        dragHint.TextXAlignment = Enum.TextXAlignment.Right

        MainTextLabel = Instance.new('TextLabel')
        MainTextLabel.Name = "MainTextLabel"
        MainTextLabel.Parent = mainCard
        MainTextLabel.Size = UDim2.new(1, 0, 0, 0)
        MainTextLabel.AutomaticSize = Enum.AutomaticSize.Y
        MainTextLabel.BackgroundTransparency = 1
        MainTextLabel.Font = Enum.Font.GothamMedium
        MainTextLabel.Text = "Ready"
        MainTextLabel.TextColor3 = Color3.fromRGB(148, 163, 184)
        MainTextLabel.TextSize = 12
        MainTextLabel.TextWrapped = true
        MainTextLabel.TextXAlignment = Enum.TextXAlignment.Left
        MainTextLabel.RichText = true
        MainTextLabel.LayoutOrder = 2
        W.Instances.MainTextLabel = MainTextLabel

        local divider = Instance.new("Frame")
        divider.Name = "Divider"
        divider.Parent = mainCard
        divider.Size = UDim2.new(1, 0, 0, 1)
        divider.BackgroundColor3 = Color3.fromRGB(45, 52, 68)
        divider.BorderSizePixel = 0
        divider.LayoutOrder = 3

        local function createInfoRow(key, orderIndex)
            local meta = rowMeta[key] or {title = key, color = Color3.fromRGB(203, 213, 225)}

            local row = Instance.new("Frame")
            row.Name = key .. "Row"
            row.Parent = mainCard
            row.Size = UDim2.new(1, 0, 0, 0)
            row.AutomaticSize = Enum.AutomaticSize.Y
            row.BackgroundColor3 = Color3.fromRGB(24, 28, 38)
            row.BackgroundTransparency = 0.25
            row.BorderSizePixel = 0
            row.LayoutOrder = orderIndex

            local rowCorner = Instance.new("UICorner")
            rowCorner.CornerRadius = UDim.new(0, 8)
            rowCorner.Parent = row

            local rowPad = Instance.new("UIPadding")
            rowPad.PaddingTop = UDim.new(0, 6)
            rowPad.PaddingBottom = UDim.new(0, 6)
            rowPad.PaddingLeft = UDim.new(0, 10)
            rowPad.PaddingRight = UDim.new(0, 10)
            rowPad.Parent = row

            local rowLayout = Instance.new("UIListLayout")
            rowLayout.FillDirection = Enum.FillDirection.Vertical
            rowLayout.SortOrder = Enum.SortOrder.LayoutOrder
            rowLayout.Padding = UDim.new(0, 2)
            rowLayout.Parent = row

            local titleLabel = Instance.new("TextLabel")
            titleLabel.Name = "Label"
            titleLabel.Parent = row
            titleLabel.Size = UDim2.new(1, 0, 0, 14)
            titleLabel.BackgroundTransparency = 1
            titleLabel.Font = Enum.Font.GothamBold
            titleLabel.Text = meta.title
            titleLabel.TextColor3 = meta.color
            titleLabel.TextSize = 11
            titleLabel.TextXAlignment = Enum.TextXAlignment.Left
            titleLabel.LayoutOrder = 1

            local valueLabel = Instance.new("TextLabel")
            valueLabel.Name = "Value"
            valueLabel.Parent = row
            valueLabel.Size = UDim2.new(1, 0, 0, 0)
            valueLabel.AutomaticSize = Enum.AutomaticSize.Y
            valueLabel.BackgroundTransparency = 1
            valueLabel.Font = Enum.Font.GothamMedium
            valueLabel.Text = "..."
            valueLabel.TextColor3 = Color3.fromRGB(241, 245, 249)
            valueLabel.TextSize = 14
            valueLabel.TextWrapped = true
            valueLabel.TextXAlignment = Enum.TextXAlignment.Left
            valueLabel.RichText = true
            valueLabel.LayoutOrder = 2

            return valueLabel
        end

        for idx, key in ipairs(rowOrder) do
            W.Instances[key] = createInfoRow(key, 3 + idx)
        end

        do
            local dragging = false
            local dragStart, startPos
            header.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    dragStart = input.Position
                    startPos = mainCard.Position
                end
            end)
            UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = false
                end
            end)
            UserInputService.InputChanged:Connect(function(input)
                if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    local delta = input.Position - dragStart
                    mainCard.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
                end
            end)
        end

        local toggleContainer = Instance.new("Frame")
        toggleContainer.Name = 'ToggleContainer'
        toggleContainer.Parent = screenGui
        toggleContainer.AnchorPoint = Vector2.new(1, 0)
        toggleContainer.Position = UDim2.new(1, -16, 0, 16)
        toggleContainer.Size = UDim2.new(0, 88, 0, 34)
        toggleContainer.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
        toggleContainer.BackgroundTransparency = 0.12
        toggleContainer.BorderSizePixel = 0
        toggleContainer.ZIndex = 3

        local toggleCorner = Instance.new('UICorner')
        toggleCorner.CornerRadius = UDim.new(0, 10)
        toggleCorner.Parent = toggleContainer

        local toggleStroke = Instance.new("UIStroke")
        toggleStroke.Parent = toggleContainer
        toggleStroke.Color = Color3.fromRGB(56, 189, 248)
        toggleStroke.Thickness = 1.5

        local toggleButton = Instance.new("TextButton")
        toggleButton.Name = 'ToggleButton'
        toggleButton.Parent = toggleContainer
        toggleButton.Size = UDim2.new(1, 0, 1, 0)
        toggleButton.BackgroundTransparency = 1
        toggleButton.BorderSizePixel = 0
        toggleButton.Font = Enum.Font.GothamBold
        toggleButton.Text = "Hide UI"
        toggleButton.TextColor3 = Color3.fromRGB(241, 245, 249)
        toggleButton.TextSize = 13

        -- Nút bật/tắt Render 3D (Black Screen siêu nhẹ máy khi treo AFK)
        local blackToggleContainer = Instance.new("Frame")
        blackToggleContainer.Name = 'BlackScreenToggleContainer'
        blackToggleContainer.Parent = screenGui
        blackToggleContainer.AnchorPoint = Vector2.new(1, 0)
        blackToggleContainer.Position = UDim2.new(1, -112, 0, 16)
        blackToggleContainer.Size = UDim2.new(0, 86, 0, 34)
        blackToggleContainer.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
        blackToggleContainer.BackgroundTransparency = 0.12
        blackToggleContainer.BorderSizePixel = 0
        blackToggleContainer.ZIndex = 3

        local blackToggleCorner = Instance.new('UICorner')
        blackToggleCorner.CornerRadius = UDim.new(0, 10)
        blackToggleCorner.Parent = blackToggleContainer

        local blackToggleStroke = Instance.new("UIStroke")
        blackToggleStroke.Parent = blackToggleContainer
        blackToggleStroke.Color = Color3.fromRGB(74, 222, 128)
        blackToggleStroke.Thickness = 1.5

        local blackToggleButton = Instance.new("TextButton")
        blackToggleButton.Name = 'BlackScreenToggleButton'
        blackToggleButton.Parent = blackToggleContainer
        blackToggleButton.Size = UDim2.new(1, 0, 1, 0)
        blackToggleButton.BackgroundTransparency = 1
        blackToggleButton.BorderSizePixel = 0
        blackToggleButton.Font = Enum.Font.GothamBold
        blackToggleButton.Text = "3D: ON"
        blackToggleButton.TextColor3 = Color3.fromRGB(241, 245, 249)
        blackToggleButton.TextSize = 12
        local BlurManagerClass = {}
        function BlurManagerClass:Create()
            local frame = Instance.new('Frame')
            frame.Name = "BlurFrame"
            frame.Parent = screenGui
            frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            frame.BackgroundTransparency = 1
            frame.BorderSizePixel = 0
            frame.Size = UDim2.new(1, 0, 1, 0)
            frame.ZIndex = 0
            self.blurFrame = frame
            self.blurIntensity = 0
            return self
        end
        function BlurManagerClass:SetIntensity(intensity)
            intensity = math.clamp(intensity, 0, 0.95)
            self.blurIntensity = intensity
            local info = TweenInfo.new(0.25, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
            TweenService:Create(self.blurFrame, info, {BackgroundTransparency = 1 - intensity}):Play()
            if intensity > 0 then
                if not self.blurEffect then
                    self.blurEffect = Instance.new("BlurEffect")
                    self.blurEffect.Name = 'CustomBlur'
                    self.blurEffect.Parent = game.Lighting
                    self.blurEffect.Enabled = true
                end
                TweenService:Create(self.blurEffect, info, {Size = intensity * 30}):Play()
            elseif self.blurEffect then
                TweenService:Create(self.blurEffect, info, {Size = 0}):Play()
            end
            for _, obj in pairs(blurTargets) do
                if obj and obj.Parent then
                    TweenService:Create(obj, info, {BackgroundTransparency = obj._originalTransparency + (intensity * 0.5)}):Play()
                end
            end
        end
        function BlurManagerClass:RegisterUI(obj)
            if obj and obj:IsA('GuiObject') then
                obj._originalTransparency = obj.BackgroundTransparency
                table.insert(blurTargets, obj)
            end
        end
        local blurMgr = BlurManagerClass:Create()

        function SetText(key, text)
            pcall(function()
                local label = W.Instances[key]
                if not label then return end
                local value = tostring(text or "")
                if key == "Task1" then
                    value = value:gsub("^MainTask%s*:%s*", "")
                elseif key == "Task2" then
                    value = value:gsub("^SubTask%s*:%s*", "")
                end
                if label.Text ~= value then
                    label.Text = value
                end
            end)
        end

        function ToggleUI(state)
            pcall(function()
                if state ~= nil then
                    isVisible = state
                else
                    isVisible = not isVisible
                end
                mainCard.Visible = isVisible
                toggleButton.Text = isVisible and "Hide UI" or "Show UI"
                toggleStroke.Color = isVisible and Color3.fromRGB(56, 189, 248) or Color3.fromRGB(100, 116, 139)
                blurMgr:SetIntensity(0)
            end)
        end

        function W.RegisterForBlur(obj)
            pcall(function() blurMgr:RegisterUI(obj) end)
        end

        toggleButton.MouseButton1Click:Connect(function()
            ToggleUI()
        end)

        toggleButton.MouseEnter:Connect(function()
            pcall(function()
                TweenService:Create(toggleContainer, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(30, 36, 48)}):Play()
            end)
        end)

        toggleButton.MouseLeave:Connect(function()
            pcall(function()
                TweenService:Create(toggleContainer, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(16, 18, 24)}):Play()
            end)
        end)

        local isBlackScreen = false
        function SetBlackScreen(enabled)
            isBlackScreen = not not enabled
            Config.Configuration.blackscreen = isBlackScreen
            pcall(function()
                blackScreenFrame.Visible = isBlackScreen
                blackToggleButton.Text = isBlackScreen and "3D: OFF" or "3D: ON"
                blackToggleStroke.Color = isBlackScreen and Color3.fromRGB(251, 191, 36) or Color3.fromRGB(74, 222, 128)
            end)
            pcall(function()
                game:GetService("RunService"):Set3dRenderingEnabled(not isBlackScreen)
            end)
        end

        blackToggleButton.MouseButton1Click:Connect(function()
            SetBlackScreen(not isBlackScreen)
        end)

        function W.ToggleInterface(state)
            pcall(function()
                screenGui.Enabled = not not state
            end)
        end

        ToggleUI(true)
        SetBlackScreen(Config.Configuration.blackscreen == true)
        W.SetText = SetText
        W.ToggleUI = ToggleUI
        W.SetBlackScreen = SetBlackScreen
        W.BlurManager = blurMgr
    end
    local FluentLib = nil
    task.spawn(function()
        pcall(function()
            FluentLib = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
        end)
    end)
    getgenv().alert = function(a, h)
        pcall(function()
            if FluentLib and FluentLib.Notify then
                FluentLib:Notify({Title = a or '', Content = h or '', Duration = 4})
            end
        end)
    end
    local lpInit = game:GetService("Players").LocalPlayer
    if not (lpInit.Character and lpInit.Character:FindFirstChild("HumanoidRootPart")) then
        SetText('MainTextLabel', 'Selecting Team (' .. tostring(Config.Team) .. ')...')
        repeat
            pcall(function()
                local minimalGui = lpInit.PlayerGui:FindFirstChild("Main (minimal)")
                if minimalGui then
                    local activated = minimalGui.ChooseTeam.Container[Config.Team].TextButton.Activated
                    if getconnections then
                        for _, connection in getconnections(activated) do
                            connection.Function()
                        end
                    end
                end
            end)
            pcall(function()
                game.ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam", Config.Team)
            end)
            task.wait(0.1)
        until lpInit.Character and lpInit.Character:FindFirstChild("HumanoidRootPart")
        pcall(function()
            local reparentAfterTeam = safeRequire(game.ReplicatedStorage:FindFirstChild('Reparent'))
            if reparentAfterTeam then reparentAfterTeam.Unparent = function() end end
        end)
    end
    SetText('MainTextLabel', 'Loading Modules...')
    task.spawn(function()
        pcall(function()
            local ps = lpInit:WaitForChild("PlayerScripts", 10)
            if not ps then return end
            local lod1 = ps:FindFirstChild("NewIslandLOD")
            if lod1 then lod1:Destroy() end
            local lod2 = ps:FindFirstChild("IslandLOD")
            if lod2 then lod2:Destroy() end
        end)
    end)
    local J = {'RawConstants', "Utilly", "QuestManager", 'SpawnRegionLoader', 'TweenController', "AttackController", 'CombatController', 'FunctionsHandler', "Hooks", "Debug", "Hop", "Storage"}
    StartTick = tick()
    StartTime = os.time()
    repeat
        task.wait()
    until SetText
    alert('load 2')
    SetText('MainTextLabel', 'Initalizing Script...')
        ScriptStorage = {IsInitalized = false, PlayerData = {}, Melees = {}, CurrentMeleeData = {}, Enemies = {}, Tools = {}, Backpack = {}, IgnoreStoreFruits = {}, Connections = {LocalPlayer = {}}, Task = {}, Tracebacks = {}, TaskController = {}, TracebackUpdater = {}, Interface = W, NPCs = {}, Map = {}}
    Players = game.Players
    LocalPlayer = Players.LocalPlayer
    Character = Players.LocalPlayer.Character
    Humanoid = Character:WaitForChild('Humanoid')
    HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
    PlayerGui = LocalPlayer:WaitForChild('PlayerGui', 10)
    Lighting = game:GetService('Lighting')
    Services = {}
    setmetatable(Services, {__index = function(_, J) return game:GetService(J) end})
    setmetatable(ScriptStorage.Enemies, {__index = function(_, J) return Services.Workspace.Enemies:FindFirstChild(J) or Services.ReplicatedStorage:FindFirstChild(J) end})
    setmetatable(ScriptStorage.Map, {__index = function(_, J) return Services.Workspace.Map:FindFirstChild(J) or Services.Workspace:FindFirstChild(J) end})
    setmetatable(ScriptStorage.Tools, {__index = function(_, J) return LocalPlayer.Character:FindFirstChild(J) or LocalPlayer.Backpack:FindFirstChild(J) end})
    setmetatable(ScriptStorage.NPCs, {__index = function(_, J) if not J then return end; return workspace.NPCs:FindFirstChild(J) or game.ReplicatedStorage.NPCs:FindFirstChild(J) end})
    function CreateTraceback(J, W) table.insert(ScriptStorage.Tracebacks, (GetCurrentDateTime() .. ' ( ' .. DispTime(os.time() - os.time(), true) .. ' ) after execution | ' .. J .. " | " .. W)) end
    function SetTask(J, W)
        local textVal = tostring(W or "...")
        local a = {MainTask = "Task1", SubTask = 'Task2'}
        if a[J] and SetText then
            SetText(a[J], J .. ' : ' .. textVal)
        end
        if ScriptStorage.Task[J] == textVal then return end
        ScriptStorage.Task[J] = textVal
        ScriptStorage.Task[J .. '-d'] = os.time()
    end
    Remotes = {}
    BindedMeleeNPCNames = {BlackLeg = 'Dark Step Teacher', Electro = "Mad Scientist", FishmanKarate = "Water Kung-fu Teacher", DeathStep = "Phoeyu, the Reformed", SharkmanKarate = 'Sharkman Teacher', DragonTalon = "Uzoth", ElectricClaw = 'Previous Hero', Godhuman = "Ancient Monk"}
    local J = {}
    setmetatable(Remotes, {__index = function(_, remoteName)
        if remoteName ~= 'CommF_' then
            if Config.Configuration and Config.Configuration.DebugLog then print('captured unregistered signal', remoteName) end
            return Services.ReplicatedStorage.Remotes[remoteName]
        end
        local W = {InvokeServer = function(a, ...)
            if Config.Configuration and Config.Configuration.DebugLog then print('remote fired', ...) end
            local a, h = ...
            if string.find(a, "Buy") == 1 and not h then
                local h = string.gsub(a, 'Buy', "")
                if BindedMeleeNPCNames then
                    if table.find(J, h) then
                        local a = ScriptStorage.NPCs[BindedMeleeNPCNames[h]]
                        if a then
                            local h = a.WorldPivot
                            if CaculateDistance(h) > 10 then
                                repeat
                                    wait(1)
                                    TweenController.Create(h.Position)
                                until CaculateDistance(h) < 10
                                task.wait(3)
                                Services.ReplicatedStorage.Remotes.CommF_:InvokeServer(...)
                            end
                        end
                    end
                end
            end
            return Services.ReplicatedStorage.Remotes.CommF_:InvokeServer(...)
        end}
        return W
    end})
    Tasks = {}
    function AwaitUntilPlayerLoaded(W, a)
        repeat task.wait() until W.Character
        W.Character:WaitForChild('Humanoid')
        repeat task.wait() until W.Character.Humanoid.Health > 0
    end
    function AddPoint()
        pcall(function()
            local statsFolder = LocalPlayer:FindFirstChild("Data") and LocalPlayer.Data:FindFirstChild("Stats")
            if not statsFolder then return end
            local W = {}
            for _, h in statsFolder:GetChildren() do
                if h and h:FindFirstChild('Level') then W[h.Name] = h.Level.Value end
            end
            local def = W.Defense or 0
            local mel = W.Melee or 0
            local lv = ScriptStorage.PlayerData.Level or 1
            local a
            if def < MaxLevel and (def < (lv / 80) or MaxLevel - mel < 100) then
                a = 'Defense'
            elseif mel < MaxLevel then
                a = "Melee"
            else
                a = 'Sword'
            end
            Remotes.CommF_:InvokeServer("AddPoint", a, 999)
        end)
    end
    local W = {Currencies = {Level = "#4ADE80", Beli = "#FBBF24", Fragments = "#C084FC"}, Races = {}}
    function RefreshPlayerData()
        for _, a in LocalPlayer.Data:GetChildren() do pcall(function() ScriptStorage.PlayerData[a.Name] = a.Value end) end
        local parts = {}
        for _, key in ipairs({"Level", "Beli", "Fragments"}) do
            local val = ScriptStorage.PlayerData[key]
            local color = W.Currencies[key]
            if val ~= nil and color then
                table.insert(parts, '<font color="' .. color .. '"><b>' .. key .. '</b></font>: ' .. tostring(val))
            end
        end
        if ScriptStorage.Interface then SetText('Currencies', table.concat(parts, '   |   ')) end
    end
    function RefreshInventory()
        pcall(function()
            local inv = Remotes.CommF_:InvokeServer('getInventory')
            if type(inv) ~= "table" then return end
            ScriptStorage.Backpack2 = {}
            for _, W in inv do
                if W and W.Name then
                    ScriptStorage.Backpack2[W.Name] = W
                end
            end
            ScriptStorage.Backpack = ScriptStorage.Backpack2
        end)
    end
    function ResearchMoves(W)
        if W and tostring(W) == 'V' then
            if ScriptStorage.Connections.BurstCheck then
                ScriptStorage.Connections.BurstCheck:Disconnect()
                task.wait(1)
            end
            print('[ Debug ] Registering burst', W)
            ScriptStorage.Connections.BurstCheck = W.Cooldown:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                if EnablingBurstDebounce and os.time() - EnablingBurstDebounce < 10 then return end
                local a = W.Cooldown.AbsoluteSize.X
                if a < 3 then
                    EnablingBurstDebounce = os.time()
                    task.wait(5)
                    SendKey('V', 0)
                end
            end)
        end
    end
    function CheckMeleeBurstMove(W)
        if W.Name == "Black Leg" or W.Name == "Death Step" then
            local a = PlayerGui.Main.Skills:WaitForChild(W.Name, 9)
            ResearchMoves(a:WaitForChild("V"))
        end
    end
    local meleesLoaded = false
    function LoadMelees()
        pcall(function()
            local path = ".Melee-" .. game.Players.LocalPlayer.Name
            if not (isfile and readfile and isfile(path)) then return end
            local saved = readfile(path)
            if type(saved) ~= "string" then return end
            ScriptStorage.Melees = {}
            for name, level in string.gmatch(saved, "([%w%s]+): (%d+) ?") do
                ScriptStorage.Melees[name] = tonumber(level)
            end
        end)
    end
    function RefreshMelees(W)
        if not meleesLoaded then
            meleesLoaded = true
            task.spawn(function()
                LoadMelees()
                if ScriptStorage.Interface then
                    SetText('Melees', RefreshMelees(true))
                end
            end)
        end
        local a = ''
        for h, X in pairs(ScriptStorage.Melees) do a = a .. h .. ": " .. X .. " " end
        a = a:gsub(" $", "")
        a = a == '' and '[0]' or a
        local path = ".Melee-" .. game.Players.LocalPlayer.Name
        task.spawn(function()
            if writefile then
                pcall(writefile, path, a)
            end
        end)
        if W then return a end
        if ScriptStorage.Interface then SetText('Melees', a) end
    end
    local StoreFruitFailedAt = {}
    function StoreSingleFruit(tool)
        if not (Config.Items and Config.Items.AutoStoreFruit ~= false) then return false end
        if not (tool and typeof(tool) == "Instance" and tool:IsA("Tool") and tool.Parent) then return false end
        local tName = tostring(tool.Name or "")
        -- Chỉ cất trái vật lý ("... Fruit"), không đụng vào tool kỹ năng trái đang ăn
        if not string.find(tName, " Fruit", 1, true) then return false end
        local origName = tool:GetAttribute("OriginalName")
        if (origName and table.find(ScriptStorage.IgnoreStoreFruits, origName))
            or table.find(ScriptStorage.IgnoreStoreFruits, tName) then
            return false
        end
        local lastFail = StoreFruitFailedAt[tool]
        if lastFail and (os.time() - lastFail) < 60 then
            return false
        end
        local candidates = {}
        if type(origName) == "string" and origName ~= "" then
            table.insert(candidates, origName)
        end
        local derivedId = FruitNameToId(tName)
        if derivedId and derivedId ~= origName then
            table.insert(candidates, derivedId)
        end
        for _, fruitId in ipairs(candidates) do
            if not tool.Parent then return true end
            pcall(function()
                Remotes.CommF_:InvokeServer("StoreFruit", fruitId, tool)
            end)
            task.wait(0.2)
            if not tool.Parent then
                return true
            end
        end
        StoreFruitFailedAt[tool] = os.time()
        return false
    end
    function StoreAllFruits()
        if not (Config.Items and Config.Items.AutoStoreFruit ~= false) then return end
        local bp = LocalPlayer and LocalPlayer:FindFirstChild("Backpack")
        if bp then
            for _, item in ipairs(bp:GetChildren()) do
                if item:IsA("Tool") and string.find(item.Name, " Fruit", 1, true) then
                    StoreSingleFruit(item)
                end
            end
        end
        local char = LocalPlayer and LocalPlayer.Character
        if char then
            for _, item in ipairs(char:GetChildren()) do
                if item:IsA("Tool") and string.find(item.Name, " Fruit", 1, true) then
                    StoreSingleFruit(item)
                end
            end
        end
    end
    function MeleeCheck(W)
        if not (W and typeof(W) == "Instance" and W:IsA("Tool")) then return end
        if W.ToolTip == "Melee" then
            if ScriptStorage.Connections.Melees then
                pcall(function() ScriptStorage.Connections.Melees:Disconnect() end)
            end
            ScriptStorage.CurrentMeleeData.Name = W.Name
            local levelObj = W:FindFirstChild("Level")
            if levelObj then
                ScriptStorage.Connections.Melees = levelObj.Changed:Connect(function(a)
                    ScriptStorage.Melees[W.Name] = a
                    RefreshMelees()
                end)
                ScriptStorage.Melees[W.Name] = levelObj.Value
            else
                ScriptStorage.Melees[W.Name] = ScriptStorage.Melees[W.Name] or 0
            end
            RefreshMelees()
        elseif string.find(tostring(W.Name), " Fruit", 1, true) then
            task.spawn(function()
                task.wait(0.25)
                StoreSingleFruit(W)
            end)
        end
    end
    SetText('MainTextLabel', 'Refreshing Player Data')
    MeleeCheck(LocalPlayer.Character:FindFirstChildOfClass('Tool'))
    RefreshPlayerData()
    function RegisterLocalPlayerEventsConnection()
        task.spawn(function()
            task.wait(6)
            if LocalPlayer.Character:FindFirstChild('HasBuso') then return end
            Remotes.CommF_:InvokeServer("Buso")
        end)
        for _, W in ScriptStorage.Connections.LocalPlayer do pcall(function() W:Disconnect() end) end
        AwaitUntilPlayerLoaded(LocalPlayer)
        LocalPlayer:SetAttribute("IsAvailable", true)
        ScriptStorage.Connections.LocalPlayer["HealthCheck"] = LocalPlayer.Character:WaitForChild("Humanoid"):GetPropertyChangedSignal("Health"):Connect(function()
            local W = LocalPlayer.Character.Humanoid.Health
            LocalPlayer:SetAttribute("IsAvailable", W > 10)
            ScriptStorage.LocalPlayerHealth = W
        end)
        ScriptStorage.Connections.LocalPlayer['Melee'] = LocalPlayer.Character.ChildAdded:Connect(MeleeCheck)
        ScriptStorage.Connections.LocalPlayer['Fruit'] = LocalPlayer.Backpack.ChildAdded:Connect(MeleeCheck)
        table.foreach(LocalPlayer.Backpack:GetChildren(), function(_, W) MeleeCheck(W) end)
        LastIdleCheck = os.time()
        ScriptStorage.Connections.LocalPlayer.PositionChecker = LocalPlayer.Character.HumanoidRootPart:GetPropertyChangedSignal('CFrame'):Connect(function()
            if os.time() == LastIdleCheck then return end
            LastIdleCheck = os.time()
            if oldPos then
                if (LocalPlayer.Character.HumanoidRootPart.CFrame.p - oldPos).magnitude < 2 then return end
            end
            oldPos = (LocalPlayer.Character.HumanoidRootPart.CFrame.p)
            LastIdling = os.time()
        end)
        local W = LocalPlayer.Data:WaitForChild('Points')
        ScriptStorage.Connections.LocalPlayer.PointConnection = W:GetPropertyChangedSignal('Value'):Connect(function()
            local W = LocalPlayer.Data:WaitForChild('Points')
            if OldPointValue == W then return end
            OldPointValue = W
            AddPoint()
        end)
    end
    RegisterLocalPlayerEventsConnection(LocalPlayer)
    game.Players.LocalPlayer.CharacterAdded:Connect(function(W)
        print('[ Debug ] re-registering events')
        RegisterLocalPlayerEventsConnection(LocalPlayer)
    end)
    task.spawn(function()
        task.wait(3)
        if LocalPlayer.Character:FindFirstChild("HasBuso") then return end
        Remotes.CommF_:InvokeServer("Buso")
    end)
    local function HasPhoeyuDoor()
        local map = Services.Workspace:FindFirstChild("Map")
        local ice = map and map:FindFirstChild("IceCastle")
        local hall = ice and ice:FindFirstChild("Hall")
        local door = hall and hall:FindFirstChild("LibraryDoor")
        return door and door:FindFirstChild("PhoeyuDoor") ~= nil
    end
    MeleesTable = {"Black Leg", 'Electro', "Fishman Karate", "Dragon Claw", "Superhuman", 'Death Step', 'Electric Claw', 'Sharkman Karate', 'Dragon Talon', "Godhuman"}
    MeleesId = {'BlackLeg', "Electro", 'FishmanKarate', "DragonClaw", "Superhuman", 'DeathStep', "ElectricClaw", "SharkmanKarate", 'DragonTalon', 'Godhuman'}
    MeleePrices = {
        ["Black Leg"] = {Price = {Beli = 150000}, Id = "BlackLeg", NextLevelRequirement = 400, position = CFrame.new(), Requirements = function() return true end, Buy = function(W) return BuyMelee("BlackLeg", W, 'Dark Step Teacher') end},
        ['Electro'] = {Price = {Beli = 500000}, Id = 'Electro', NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee('Electro', W, "Mad Scientist") end},
        ['Fishman Karate'] = {Price = {Beli = 750000}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee('FishmanKarate', W, 'Water Kung-fu Teacher') end},
        ['Dragon Claw'] = {Price = {Fragments = 1500}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee("DragonClaw", W, "Sabi") end},
        ["Superhuman"] = {Price = {Beli = 3000000}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee("Superhuman", W, "Martial Arts Master") end},
        ["Death Step"] = {Price = {Beli = 2500000, Fragments = 5000}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee("DeathStep", W, "Phoeyu, the Reformed") end},
        ['Sharkman Karate'] = {Price = {Beli = 2500000, Fragments = 5000}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee('SharkmanKarate', W, 'Sharkman Teacher') end},
        ['Electric Claw'] = {Price = {Beli = 2500000, Fragments = 5000}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee("ElectricClaw", W, 'Previous Hero') end},
        ['Dragon Talon'] = {Price = {Beli = 2500000, Fragments = 5000}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee("DragonTalon", W, 'Uzoth') end},
        ["Godhuman"] = {Price = {Beli = 5000000, Fragments = 5000}, NextLevelRequirement = 350, Requirements = function() return true end, Buy = function(W) return BuyMelee("Godhuman", W, 'Ancient Monk') end}
    }
    GodhumanMaterials = {
        ['Fish Tail'] = {20, 3, {"Fishman Raider", "Fishman Captain"}, {'DeepForestIsland3', 1, 1775, 'Turtle Adventure Quest Giver'}},
        ['Dragon Scale'] = {10, 3, {"Dragon Crew Warrior", "Dragon Crew Archer"}, {'DragonCrewQuest', 1, 1575, 'Dragon Crew Quest Giver'}},
        ["Magma Ore"] = {20, 2, {'Magma Ninja'}, {"FireSideQuest", 1, 1100, "Fire Quest Giver"}},
        ["Mystic Droplet"] = {10, 2, {'Sea Soldier', 'Water Fighter'}, {'ForgottenQuest', 2, 1425, 'Forgotten Quest Giver'}}
    }
    SeaIndexes = {"Main", "Dressrosa", "Zou"}
    TasksOrder = {"RaidController", 'Trevor', "UtillyItemsActivitation", 'ColosseumPuzzle', "SecondSeaPuzzle", "ThirdSeaPuzzle", 'BossesTask', "ExpRedeem", "TyrantFarm", "LevelFarm"}
    MaxLevel = 2800
    function HasGodhuman()
        if ScriptStorage.Melees["Godhuman"] ~= nil then return true end
        if ScriptStorage.Tools["Godhuman"] ~= nil then return true end
        if CanPurchase and CanPurchase["Godhuman"] == true then return true end
        return false
    end
    function ShouldFarmTyrant()
        if not Config.Items.AutoFarmTyrant then return false end
        if not HasGodhuman() then return false end
        if (ScriptStorage.PlayerData.Level or 0) < 1500 then return false end
        local targetFrags = Config.Items.TyrantTargetFragments or 0
        if targetFrags > 0 and (ScriptStorage.PlayerData.Fragments or 0) >= targetFrags then
            return false
        end
        return true
    end
    function IsMaxLevelAndGodhumanDone()
        if ShouldFarmTyrant() then return false end
        local lv = ScriptStorage.PlayerData.Level or 0
        local gh = ScriptStorage.Melees["Godhuman"] or 0
        return lv >= MaxLevel and (gh >= 350 or HasGodhuman())
    end
    placeId = game.PlaceId
    if placeId == 85211729168715 or placeId == 2753915549 then
        Sea = 'Main'
        SeaIndex = 1
    elseif placeId == 79091703265657 or placeId == 4442272183 then
        Sea = "Dressrosa"
        SeaIndex = 2
    elseif placeId == 100117331123089 or placeId == 7449423635 then
        Sea = "Zou"
        SeaIndex = 3
    else
        local mapFolder = workspace:FindFirstChild("Map")
        if mapFolder and (mapFolder:FindFirstChild("Turtle") or mapFolder:FindFirstChild("Haunted Castle") or mapFolder:FindFirstChild("CakeLoaf")) then
            Sea = "Zou"
            SeaIndex = 3
        elseif mapFolder and (mapFolder:FindFirstChild("Dressrosa") or mapFolder:FindFirstChild("IceCastle") or mapFolder:FindFirstChild("GreenBit")) then
            Sea = "Dressrosa"
            SeaIndex = 2
        else
            Sea = "Main"
            SeaIndex = 1
        end
    end
    Portals = ({{Vector3.new(-7894.6201171875, 5545.49169921875, -380.246346191406), Vector3.new(-4607.82275390625, 872.5422973632812, -1667.556884765625), Vector3.new(61163.8515625, 11.759522438049316, 1819.7841796875), Vector3.new(3876.280517578125, 35.10614013671875, -1939.3201904296875)}, {Vector3.new(-288.46246337890625, 306.130615234375, 597.9988403320312), Vector3.new(2284.912109375, 15.152046203613281, 905.48291015625), Vector3.new(923.21252441406, 126.9760055542, 32852.83203125), Vector3.new(-6508.5581054688, 89.034996032715, -132.83953857422)}, {}})[SeaIndex]
    BossesOrder = {"Awakened Ice Admiral", "Tide Keeper"}
    BossesOrderLevel = {['Awakened Ice Admiral'] = 700, ['Tide Keeper'] = 700, ['Don Swan'] = 1100}
    BossesOrderWL = {['Don Swan'] = 1100, ["Awakened Ice Admiral"] = 700, ['Tide Keeper'] = 700}
    function GenerateUUID()
        return string.gsub("xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx", '[xy]', function(character)
            local value = character == 'x' and math.random(0, 0xf) or math.random(8, 0xb)
            return string.format('%x', value)
        end)
    end
    function CheckIsPlayerAlive(W) W = W or LocalPlayer; return W and W.Character and W.Character.Humanoid and W.Character.HumanoidRootPart and W.Character.Head and W.Character.Humanoid.Health > 0 end
    function ConvertTo(W, a) return W.new(a.X, a.Y, a.Z) end
    function CaculateDistance(W, a)
        if not W then return math.huge end
        if not a then
            local char = game.Players.LocalPlayer and game.Players.LocalPlayer.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if not root then return math.huge end
            a = root.CFrame
        end
        local h, X = ConvertTo(Vector3, W), ConvertTo(Vector3, a)
        return (h - X).magnitude
    end
    function DispTime(W, a)
        W = tonumber(W)
        if not W then return "[err]" end
        local h = math.floor(W / 86400)
        local X = math.floor(math.fmod(W, 86400) / 3600)
        local w = math.floor(math.fmod(W, 3600) / 60)
        local D = math.floor(math.fmod(W, 60))
        if a then return (h .. "day, " .. X .. "hrs, " .. w .. "min, " .. D .. 'sec.') end
        return (h .. 'day, ' .. X .. "hrs.")
    end
    function GetCurrentDateTime()
        local W = os.date("*t")
        local a = W.hour
        local h = W.min
        local X = W.day
        local w = W.month
        local D = W.year
        local y = W.wday
        local W = string.format('%02d:%02d ', a, h)
        local a = {'Sun', "Mon", 'Tue', "Wed", 'Thu', "Fri", 'Sat'}
        local h = a[y]
        local a = {"Jan", "Feb", "Mar", 'Apr', "May", 'Jun', "Jul", 'Aug', 'Sep', "Oct", 'Nov', "Dec"}
        local y = a[w]
        local a = string.format('%s, %s %d %d', h, y, X, D)
        return W .. a
    end
    function RandomArguments(...) local W = {...}; return W[math.random(0, #W)] end
    function RoundVector3Down(W) return Vector3.new(math.floor(W.X / 10) * 10, math.floor(W.Y / 10) * 10, math.floor(W.Z / 10) * 10) end
    local W = 30
    lastChange = tick()
    CaculateCircreDirection = function(a, radius)
        local r = radius or 12
        if W > 50000 then W = 60 end
        local nowT = tick()
        if (nowT - lastChange) > 0.35 then
            W = W + 75
            lastChange = nowT
        end
        local h = a + Vector3.new(math.cos(math.rad(W)) * r, 0, math.sin(math.rad(W)) * r)
        return CFrame.new(h.Position)
    end
    function GetMonAsSortedRange()
        local W = {}
        table.foreach(Services.Workspace.Enemies:GetChildren(), function(_, a)
            if a and a:FindFirstChild('Humanoid') and a:FindFirstChild("HumanoidRootPart") and a.Humanoid.Health > 0 then
                table.insert(W, a)
            end
        end)
        table.foreach(game.ReplicatedStorage:GetChildren(), function(_, a)
            if a and a:FindFirstChild('Humanoid') and a:FindFirstChild("HumanoidRootPart") and a.Humanoid.Health > 0 then
                table.insert(W, a)
            end
        end)
        table.sort(W, function(a, h) return CaculateDistance(a.HumanoidRootPart.CFrame) < CaculateDistance(h.HumanoidRootPart.CFrame) end)
        return W
    end
    function GetMeleeIdByName(W) for a, h in MeleesTable do if h == W then return MeleesId[a] end end end
    function getpos(W)
        for _, a in game:GetService("ReplicatedStorage").NPCs:GetChildren() do if a.Name == W then return a.HumanoidRootPart.CFrame end end
        for _, a in workspace.NPCs:GetChildren() do if a.Name == W then return a.HumanoidRootPart.CFrame end end
    end
    function BuyMelee(W, a)
        if ScriptStorage.Tools[W] then return true end
        if W == "DragonClaw" and workspace.NPCs:FindFirstChild('Sabi') then
            if a then
                local response = Remotes.CommF_:InvokeServer("BlackbeardReward", 'DragonClaw', '1')
                if type(response) == "number" and response == 1 and not table.find(J, W) then
                    table.insert(J, W)
                end
                return response
            end
            return Remotes.CommF_:InvokeServer('BlackbeardReward', "DragonClaw", '2')
        end
        if a then
            local a = Remotes.CommF_:InvokeServer('Buy' .. W, true)
            print("Response_", a == 1, typeof(a))
            if type(a) == 'number' and not table.find(J, W) then table.insert(J, W) end
            return a == 1
        end
        return Remotes.CommF_:InvokeServer("Buy" .. W)
    end
    function SendKey(J, W)
        (function()
            game:GetService("VirtualInputManager"):SendKeyEvent(true, J, false, game)
            task.wait(W)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, J, false, game)
        end)()
    end
    function FruitIdToName(J)
        local W = string.match(J, "(((%u)%-?)([^-.]+))$")
        return W .. ' Fruit'
    end
    function Split(J, W)
        if W == nil then W = "%s" end
        local a = {}
        for h in string.gmatch(J, '([^' .. W .. ']+)') do table.insert(a, h) end
        return a
    end
    function FruitNameToId(J)
        local W = Split(J)[1]
        return W .. '-' .. W
    end
    local J = {CurrentQuests = {}, BlacklistedQuestIds = {BartiloQuest = 1, CitizenQuest = 1, Trainees = 1, MarineQuest = 1, ImpelQuest = 1}}
    local FallbackQuestsBySea = {
        [1] = {
            {req = 0,   id = "BanditQuest1",     num = 1, mob = "Bandit",             npcName = "Bandit Quest Giver",     npc = CFrame.new(1059, 16, 1550)},
            {req = 10,  id = "JungleQuest",      num = 1, mob = "Monkey",             npcName = "Adventurer",             npc = CFrame.new(-1598, 36, 153)},
            {req = 15,  id = "JungleQuest",      num = 2, mob = "Gorilla",            npcName = "Adventurer",             npc = CFrame.new(-1598, 36, 153)},
            {req = 30,  id = "BuggyQuest1",      num = 1, mob = "Pirate",             npcName = "Pirate Adventurer",      npc = CFrame.new(-1141, 5, 3831)},
            {req = 40,  id = "BuggyQuest1",      num = 2, mob = "Brute",              npcName = "Pirate Adventurer",      npc = CFrame.new(-1141, 5, 3831)},
            {req = 60,  id = "DesertQuest",      num = 1, mob = "Desert Bandit",      npcName = "Desert Adventurer",      npc = CFrame.new(894, 7, 4392)},
            {req = 75,  id = "DesertQuest",      num = 2, mob = "Desert Officer",     npcName = "Desert Adventurer",      npc = CFrame.new(894, 7, 4392)},
            {req = 90,  id = "SnowQuest",        num = 1, mob = "Snow Bandit",        npcName = "Villager",               npc = CFrame.new(1389, 88, -1298)},
            {req = 100, id = "SnowQuest",        num = 2, mob = "Snowman",            npcName = "Villager",               npc = CFrame.new(1389, 88, -1298)},
            {req = 120, id = "MarineQuest2",     num = 1, mob = "Chief Petty Officer",npcName = "Marine",                 npc = CFrame.new(-5039, 28, 4324)},
            {req = 150, id = "SkyQuest",         num = 1, mob = "Sky Bandit",         npcName = "Sky Adventurer",         npc = CFrame.new(-4839, 717, -2619)},
            {req = 175, id = "SkyQuest",         num = 2, mob = "Dark Master",        npcName = "Sky Adventurer",         npc = CFrame.new(-4839, 717, -2619)},
            {req = 190, id = "PrisonerQuest",    num = 1, mob = "Prisoner",           npcName = "Jail Keeper",            npc = CFrame.new(5308, 2, 475)},
            {req = 210, id = "PrisonerQuest",    num = 2, mob = "Dangerous Prisoner", npcName = "Jail Keeper",            npc = CFrame.new(5308, 2, 475)},
            {req = 250, id = "ColosseumQuest",   num = 1, mob = "Toga Warrior",       npcName = "Colosseum Quest Giver",  npc = CFrame.new(-1580, 7, -2986)},
            {req = 275, id = "ColosseumQuest",   num = 2, mob = "Gladiator",          npcName = "Colosseum Quest Giver",  npc = CFrame.new(-1580, 7, -2986)},
            {req = 300, id = "MagmaQuest",       num = 1, mob = "Military Soldier",   npcName = "The Mayor",              npc = CFrame.new(-5313, 12, 8515)},
            {req = 325, id = "MagmaQuest",       num = 2, mob = "Military Spy",       npcName = "The Mayor",              npc = CFrame.new(-5313, 12, 8515)},
            {req = 375, id = "FishmanQuest",     num = 1, mob = "Fishman Warrior",    npcName = "King Neptune",           npc = CFrame.new(61122, 18, 1569)},
            {req = 400, id = "FishmanQuest",     num = 2, mob = "Fishman Commando",   npcName = "King Neptune",           npc = CFrame.new(61122, 18, 1569)},
            {req = 450, id = "SkyExp1Quest",     num = 1, mob = "God's Guard",        npcName = "Mole",                   npc = CFrame.new(-4721, 845, -1949)},
            {req = 475, id = "SkyExp1Quest",     num = 2, mob = "Shanda",             npcName = "Sky Quest Giver 1",      npc = CFrame.new(-7859, 5545, -381)},
            {req = 525, id = "SkyExp2Quest",     num = 1, mob = "Royal Squad",        npcName = "Sky Quest Giver 2",      npc = CFrame.new(-7906, 5635, -1411)},
            {req = 550, id = "SkyExp2Quest",     num = 2, mob = "Royal Soldier",      npcName = "Sky Quest Giver 2",      npc = CFrame.new(-7906, 5635, -1411)},
            {req = 625, id = "FountainQuest",    num = 1, mob = "Galley Pirate",      npcName = "Freezeburg Quest Giver", npc = CFrame.new(5259, 38, 4050)},
            {req = 650, id = "FountainQuest",    num = 2, mob = "Galley Captain",     npcName = "Freezeburg Quest Giver", npc = CFrame.new(5259, 38, 4050)},
        },
        [2] = {
            {req = 700,  id = "Area1Quest",       num = 1, mob = "Raider",            npcName = "Area 1 Quest Giver",     npc = CFrame.new(-429, 73, 1836)},
            {req = 725,  id = "Area1Quest",       num = 2, mob = "Mercenary",         npcName = "Area 1 Quest Giver",     npc = CFrame.new(-429, 73, 1836)},
            {req = 775,  id = "Area2Quest",       num = 1, mob = "Swan Pirate",       npcName = "Area 2 Quest Giver",     npc = CFrame.new(638, 73, 918)},
            {req = 800,  id = "Area2Quest",       num = 2, mob = "Factory Staff",     npcName = "Area 2 Quest Giver",     npc = CFrame.new(638, 73, 918)},
            {req = 875,  id = "MarineQuest3",     num = 1, mob = "Marine Lieutenant", npcName = "Marine",                 npc = CFrame.new(-2440, 73, -3216)},
            {req = 900,  id = "MarineQuest3",     num = 2, mob = "Marine Captain",    npcName = "Marine",                 npc = CFrame.new(-2440, 73, -3216)},
            {req = 950,  id = "ZombieQuest",      num = 1, mob = "Zombie",            npcName = "Graveyard Quest Giver",  npc = CFrame.new(-5497, 48, -795)},
            {req = 975,  id = "ZombieQuest",      num = 2, mob = "Vampire",           npcName = "Graveyard Quest Giver",  npc = CFrame.new(-5497, 48, -795)},
            {req = 1000, id = "SnowMountainQuest",num = 1, mob = "Snow Trooper",      npcName = "Snow Quest Giver",       npc = CFrame.new(609, 401, -5372)},
            {req = 1050, id = "SnowMountainQuest",num = 2, mob = "Winter Warrior",    npcName = "Snow Quest Giver",       npc = CFrame.new(609, 401, -5372)},
            {req = 1100, id = "IceSideQuest",     num = 1, mob = "Lab Subordinate",   npcName = "Ice Quest Giver",        npc = CFrame.new(-6064, 15, -4902)},
            {req = 1125, id = "IceSideQuest",     num = 2, mob = "Horned Warrior",    npcName = "Ice Quest Giver",        npc = CFrame.new(-6064, 15, -4902)},
            {req = 1175, id = "FireSideQuest",    num = 1, mob = "Magma Ninja",       npcName = "Fire Quest Giver",       npc = CFrame.new(-5428, 15, -5299)},
            {req = 1200, id = "FireSideQuest",    num = 2, mob = "Lava Pirate",       npcName = "Fire Quest Giver",       npc = CFrame.new(-5428, 15, -5299)},
            {req = 1250, id = "ShipQuest1",       num = 1, mob = "Ship Deckhand",     npcName = "Rear Admiral",           npc = CFrame.new(1037, 125, 32911)},
            {req = 1275, id = "ShipQuest1",       num = 2, mob = "Ship Engineer",     npcName = "Rear Admiral",           npc = CFrame.new(1037, 125, 32911)},
            {req = 1300, id = "ShipQuest2",       num = 1, mob = "Ship Steward",      npcName = "Rear Admiral",           npc = CFrame.new(968, 125, 33244)},
            {req = 1325, id = "ShipQuest2",       num = 2, mob = "Ship Officer",      npcName = "Rear Admiral",           npc = CFrame.new(968, 125, 33244)},
            {req = 1350, id = "FrostQuest",       num = 1, mob = "Arctic Warrior",    npcName = "Frost Quest Giver",      npc = CFrame.new(5667, 26, -6486)},
            {req = 1375, id = "FrostQuest",       num = 2, mob = "Snow Lurker",       npcName = "Frost Quest Giver",      npc = CFrame.new(5667, 26, -6486)},
            {req = 1425, id = "ForgottenQuest",   num = 1, mob = "Sea Soldier",       npcName = "Forgotten Quest Giver",  npc = CFrame.new(-3054, 235, -10142)},
            {req = 1450, id = "ForgottenQuest",   num = 2, mob = "Water Fighter",     npcName = "Forgotten Quest Giver",  npc = CFrame.new(-3054, 235, -10142)},
        },
        [3] = {
            {req = 1500, id = "PiratePortQuest",     num = 1, mob = "Pirate Millionaire",    npcName = "Pirate Port Quest Giver",       npc = CFrame.new(-450, 108, 5950)},
            {req = 1525, id = "PiratePortQuest",     num = 2, mob = "Pistol Billionaire",    npcName = "Pirate Port Quest Giver",       npc = CFrame.new(-450, 108, 5950)},
            {req = 1575, id = "DragonCrewQuest",     num = 1, mob = "Dragon Crew Warrior",   npcName = "Dragon Crew Quest Giver",       npc = CFrame.new(6736, 127, -712)},
            {req = 1600, id = "DragonCrewQuest",     num = 2, mob = "Dragon Crew Archer",    npcName = "Dragon Crew Quest Giver",       npc = CFrame.new(6736, 127, -712)},
            {req = 1625, id = "VenomCrewQuest",      num = 1, mob = "Hydra Enforcer",        npcName = "Hydra Town Quest Giver",        npc = CFrame.new(5213, 1004, 761)},
            {req = 1650, id = "VenomCrewQuest",      num = 2, mob = "Venomous Assailant",    npcName = "Hydra Town Quest Giver",        npc = CFrame.new(5213, 1004, 761)},
            {req = 1700, id = "MarineTreeIsland",    num = 1, mob = "Marine Commodore",      npcName = "Marine Tree Quest Giver",       npc = CFrame.new(2180, 29, -6737)},
            {req = 1725, id = "MarineTreeIsland",    num = 2, mob = "Marine Rear Admiral",   npcName = "Marine Tree Quest Giver",       npc = CFrame.new(2180, 29, -6737)},
            {req = 1775, id = "DeepForestIsland3",   num = 1, mob = "Fishman Raider",        npcName = "Turtle Adventure Quest Giver",  npc = CFrame.new(-10581, 331, -8761)},
            {req = 1800, id = "DeepForestIsland3",   num = 2, mob = "Fishman Captain",       npcName = "Turtle Adventure Quest Giver",  npc = CFrame.new(-10581, 331, -8761)},
            {req = 1825, id = "DeepForestIsland",    num = 1, mob = "Forest Pirate",         npcName = "Deep Forest Quest Giver",       npc = CFrame.new(-13234, 331, -7625)},
            {req = 1850, id = "DeepForestIsland",    num = 2, mob = "Mythological Pirate",   npcName = "Deep Forest Quest Giver",       npc = CFrame.new(-13234, 331, -7625)},
            {req = 1900, id = "DeepForestIsland2",   num = 1, mob = "Jungle Pirate",         npcName = "Deep Forest Area 2 Quest Giver",npc = CFrame.new(-12680, 389, -9902)},
            {req = 1925, id = "DeepForestIsland2",   num = 2, mob = "Musketeer Pirate",      npcName = "Deep Forest Area 2 Quest Giver",npc = CFrame.new(-12680, 389, -9902)},
            {req = 1975, id = "HauntedQuest1",       num = 1, mob = "Reborn Skeleton",       npcName = "Haunted Castle Quest Giver 1",  npc = CFrame.new(-9479, 141, 5566)},
            {req = 2000, id = "HauntedQuest1",       num = 2, mob = "Living Zombie",         npcName = "Haunted Castle Quest Giver 1",  npc = CFrame.new(-9479, 141, 5566)},
            {req = 2025, id = "HauntedQuest2",       num = 1, mob = "Demonic Soul",          npcName = "Haunted Castle Quest Giver 2",  npc = CFrame.new(-9516, 172, 6078)},
            {req = 2050, id = "HauntedQuest2",       num = 2, mob = "Posessed Mummy",        npcName = "Haunted Castle Quest Giver 2",  npc = CFrame.new(-9516, 172, 6078)},
            {req = 2075, id = "NutsIslandQuest",     num = 1, mob = "Peanut Scout",          npcName = "Peanut Quest Giver",            npc = CFrame.new(-2104, 38, -10194)},
            {req = 2100, id = "NutsIslandQuest",     num = 2, mob = "Peanut President",      npcName = "Peanut Quest Giver",            npc = CFrame.new(-2104, 38, -10194)},
            {req = 2125, id = "IceCreamIslandQuest", num = 1, mob = "Ice Cream Chef",        npcName = "Ice Cream Quest Giver",         npc = CFrame.new(-820, 65, -10965)},
            {req = 2150, id = "IceCreamIslandQuest", num = 2, mob = "Ice Cream Commander",   npcName = "Ice Cream Quest Giver",         npc = CFrame.new(-820, 65, -10965)},
            {req = 2200, id = "CakeQuest1",          num = 1, mob = "Cookie Crafter",        npcName = "Cake Quest Giver 1",            npc = CFrame.new(-2021, 38, -12028)},
            {req = 2225, id = "CakeQuest1",          num = 2, mob = "Cake Guard",            npcName = "Cake Quest Giver 1",            npc = CFrame.new(-2021, 38, -12028)},
            {req = 2250, id = "CakeQuest2",          num = 1, mob = "Baking Staff",          npcName = "Cake Quest Giver 2",            npc = CFrame.new(-1927, 38, -12842)},
            {req = 2275, id = "CakeQuest2",          num = 2, mob = "Head Baker",            npcName = "Cake Quest Giver 2",            npc = CFrame.new(-1927, 38, -12842)},
            {req = 2300, id = "ChocQuest1",          num = 1, mob = "Cocoa Warrior",         npcName = "Chocolate Quest Giver 1",       npc = CFrame.new(233, 25, -12199)},
            {req = 2325, id = "ChocQuest1",          num = 2, mob = "Chocolate Bar Battler", npcName = "Chocolate Quest Giver 1",       npc = CFrame.new(233, 25, -12199)},
            {req = 2350, id = "ChocQuest2",          num = 1, mob = "Sweet Thief",           npcName = "Chocolate Quest Giver 2",       npc = CFrame.new(150, 25, -12774)},
            {req = 2375, id = "ChocQuest2",          num = 2, mob = "Candy Rebel",           npcName = "Chocolate Quest Giver 2",       npc = CFrame.new(150, 25, -12774)},
            {req = 2400, id = "CandyQuest1",         num = 1, mob = "Candy Pirate",          npcName = "Candy Quest Giver",             npc = CFrame.new(-1150, 16, -14446)},
            {req = 2425, id = "CandyQuest1",         num = 2, mob = "Snow Demon",            npcName = "Candy Quest Giver",             npc = CFrame.new(-1150, 16, -14446)},
            {req = 2450, id = "TikiQuest1",          num = 1, mob = "Isle Outlaw",           npcName = "Tiki Quest Giver 1",            npc = CFrame.new(-16549, 56, -173)},
            {req = 2475, id = "TikiQuest1",          num = 2, mob = "Island Boy",            npcName = "Tiki Quest Giver 1",            npc = CFrame.new(-16549, 56, -173)},
            {req = 2500, id = "TikiQuest2",          num = 1, mob = "Sun-kissed Warrior",    npcName = "Tiki Quest Giver 2",            npc = CFrame.new(-16539, 56, 1051)},
            {req = 2525, id = "TikiQuest2",          num = 2, mob = "Isle Champion",         npcName = "Tiki Quest Giver 2",            npc = CFrame.new(-16539, 56, 1051)},
            {req = 2550, id = "TikiQuest3",          num = 1, mob = "Serpent Hunter",        npcName = "Tiki Quest Giver 3",            npc = CFrame.new(-16665, 105, 1580)},
            {req = 2575, id = "TikiQuest3",          num = 2, mob = "Skull Slayer",          npcName = "Tiki Quest Giver 3",            npc = CFrame.new(-16665, 105, 1580)},
            {req = 2600, id = "SubmergedQuest1",     num = 1, mob = "Reef Bandit",           npcName = "Submerged Quest Giver 1",       npc = CFrame.new(10781, -2088, 9260)},
            {req = 2625, id = "SubmergedQuest1",     num = 2, mob = "Coral Pirate",          npcName = "Submerged Quest Giver 1",       npc = CFrame.new(10781, -2088, 9260)},
            {req = 2650, id = "SubmergedQuest2",     num = 1, mob = "Sea Chanter",           npcName = "Submerged Quest Giver 2",       npc = CFrame.new(10884, -2087, 10034)},
            {req = 2675, id = "SubmergedQuest2",     num = 2, mob = "Ocean Prophet",         npcName = "Submerged Quest Giver 2",       npc = CFrame.new(10884, -2087, 10034)},
            {req = 2700, id = "SubmergedQuest3",     num = 1, mob = "High Disciple",         npcName = "Submerged Quest Giver 3",       npc = CFrame.new(9637, -1993, 9616)},
            {req = 2725, id = "SubmergedQuest3",     num = 2, mob = "Grand Devotee",         npcName = "Submerged Quest Giver 3",       npc = CFrame.new(9637, -1993, 9616)},
        }
    }
    do
        local waitStart = tick()
        while (tick() - waitStart) < 5 do
            local lp = game.Players.LocalPlayer
            if lp and (lp:FindFirstChild("Data") or lp:FindFirstChild("DataLoaded")) and ScriptStorage then
                break
            end
            task.wait(0.1)
        end
    end
    J.Quests = {}
    pcall(function()
        local qMod = game.ReplicatedStorage:WaitForChild("Quests", 3)
        if qMod then
            J.Quests = safeRequire(qMod) or {}
        end
    end)
    function J.Set(W, a, h) W[a] = h end
    local function toCFrameSafe(v)
        if typeof(v) == "CFrame" then return v end
        if typeof(v) == "Vector3" then return CFrame.new(v) end
        if typeof(v) == "Instance" then
            if v:IsA("BasePart") then return v.CFrame end
            if v:IsA("Model") then
                local hrp = v:FindFirstChild("HumanoidRootPart")
                if hrp then return hrp.CFrame end
                local okP, cf = pcall(function() return v:GetPivot() end)
                if okP and cf then return cf end
            end
        end
        if type(v) == "table" then
            if typeof(v.CFrame) == "CFrame" then return v.CFrame end
            if typeof(v.Position) == "Vector3" then return CFrame.new(v.Position) end
        end
        return nil
    end
    local function extractNpcCFrame(obj, npcData)
        local cf = toCFrameSafe(obj) or toCFrameSafe(npcData)
        if cf then return cf end
        local npcName = (type(npcData) == "table" and npcData.NPCName) or (type(obj) == "string" and obj)
        if npcName then
            local npcInst = ScriptStorage.NPCs[npcName]
            if npcInst then
                return toCFrameSafe(npcInst)
            end
        end
        return nil
    end
    local function getFallbackEntry(questId, levelReq)
        local seaList = FallbackQuestsBySea[SeaIndex] or {}
        for _, entry in ipairs(seaList) do
            if entry.id == questId and (not levelReq or entry.req == levelReq) then
                return entry
            end
        end
        for _, entry in ipairs(seaList) do
            if entry.id == questId or (levelReq and entry.req == levelReq) then
                return entry
            end
        end
        return nil
    end
    local function getMobRegionCentroid(mobName)
        local regions = mobName and ScriptStorage.MobRegions and ScriptStorage.MobRegions[mobName]
        if not regions or #regions == 0 then return nil end
        local sum = Vector3.zero
        local count = 0
        for _, cf in ipairs(regions) do
            local p = (typeof(cf) == "CFrame" and cf.Position) or (typeof(cf) == "Vector3" and cf)
            if p then
                sum = sum + p
                count = count + 1
            end
        end
        return count > 0 and (sum / count) or nil
    end
    local function isQuestGiverModel(npc)
        if not npc then return false end
        local nLower = tostring(npc.Name):lower()
        if string.find(nLower, "quest", 1, true) or string.find(nLower, "giver", 1, true) then
            return true
        end
        local head = npc:FindFirstChild("Head")
        if head and (head:FindFirstChild("QuestBBG") or head:FindFirstChild("BillboardGui")) then
            return true
        end
        if npc:FindFirstChild("QuestBBG", true) then
            return true
        end
        return false
    end
    -- Trả về danh sách ứng viên CFrame NPC nhận quest xếp theo độ tin cậy (ưu tiên GuideModule & khớp tên gần nhất)
    function J.FindCandidateQuestNpcs(W, fallbackCF, mobName, npcNameOverride)
        local candidates = {}
        local function addCandidate(cf, priority)
            if not cf then return end
            for _, existing in ipairs(candidates) do
                if (existing.cf.Position - cf.Position).Magnitude < 12 then
                    if priority < existing.priority then existing.priority = priority end
                    return
                end
            end
            table.insert(candidates, {cf = cf, priority = priority})
        end

        local npcName = npcNameOverride or W.CurrentNpcName
        local refPos = (fallbackCF and fallbackCF.Position) or getMobRegionCentroid(mobName)
        local mobCenter = getMobRegionCentroid(mobName)
        local containers = {}
        local wsNpcs = workspace:FindFirstChild("NPCs")
        local rsNpcs = game.ReplicatedStorage:FindFirstChild("NPCs")
        if wsNpcs then table.insert(containers, wsNpcs) end
        if rsNpcs then table.insert(containers, rsNpcs) end

        -- Nếu GuideModule đã trả về đúng tọa độ NPC, giữ làm ứng viên #1 (không bao giờ ghi đè bởi NPC trùng tên ở đảo khác)
        if W.NpcFromGuide and W.CurrentNpc and not npcNameOverride then
            addCandidate(W.CurrentNpc, 1)
        end

        -- Khớp đúng tên NPC (nếu có nhiều NPC trùng tên như "Rear Admiral" / "Marine", chọn NPC gần refPos nhất)
        if npcName and npcName ~= "" then
            local bestNamedCF, bestNamedDist = nil, math.huge
            for _, folder in ipairs(containers) do
                for _, npc in ipairs(folder:GetChildren()) do
                    if npc.Name == npcName then
                        local cf = toCFrameSafe(npc)
                        if cf then
                            local d = refPos and (cf.Position - refPos).Magnitude or 0
                            if d < bestNamedDist then
                                bestNamedDist = d
                                bestNamedCF = cf
                            end
                        end
                    end
                end
            end
            if bestNamedCF and (not refPos or bestNamedDist <= 900) then
                addCandidate(bestNamedCF, 2)
            end
        end

        -- Tìm NPC có dấu hiệu Quest Giver gần tọa độ fallback (bán kính 280 studs) hoặc gần cụm quái (bán kính 900 studs)
        local nearList = {}
        for _, folder in ipairs(containers) do
            for _, npc in ipairs(folder:GetChildren()) do
                if isQuestGiverModel(npc) then
                    local cf = toCFrameSafe(npc)
                    if cf then
                        local dRef = refPos and (cf.Position - refPos).Magnitude or math.huge
                        local dMob = mobCenter and (cf.Position - mobCenter).Magnitude or math.huge
                        if dRef <= 280 then
                            table.insert(nearList, {cf = cf, score = 10 + dRef})
                        elseif dMob <= 900 then
                            table.insert(nearList, {cf = cf, score = 400 + dMob})
                        end
                    end
                end
            end
        end
        table.sort(nearList, function(x, y) return x.score < y.score end)
        for i = 1, math.min(#nearList, 3) do
            addCandidate(nearList[i].cf, 2 + i)
        end

        if fallbackCF then
            addCandidate(fallbackCF, 20)
        end

        table.sort(candidates, function(x, y) return x.priority < y.priority end)
        local out = {}
        for _, item in ipairs(candidates) do
            table.insert(out, item.cf)
        end
        return out
    end
    function J.FindLiveQuestNpcCFrame(W, fallbackCF, mobName, npcNameOverride)
        local list = W:FindCandidateQuestNpcs(fallbackCF, mobName, npcNameOverride)
        return list[1] or fallbackCF
    end
    function J.RefreshQuest(W)
        if not J.Quests or next(J.Quests) == nil then
            pcall(function()
                local qMod = game.ReplicatedStorage:FindFirstChild("Quests")
                if qMod then J.Quests = safeRequire(qMod) or {} end
            end)
        end
        local waitLv = 0
        while not ScriptStorage.PlayerData.Level and waitLv < 10 do
            pcall(RefreshPlayerData)
            waitLv = waitLv + 1
            task.wait(0.2)
        end
        local playerLevel = ScriptStorage.PlayerData.Level or 1
        local minSeaLevel = (SeaIndex == 1 and 0) or (SeaIndex == 2 and 700) or 1500
        local maxSeaLevel = (SeaIndex == 1 and 699) or (SeaIndex == 2 and 1499) or math.huge
        local npcList = {}
        pcall(function()
            local gm = game.ReplicatedStorage:FindFirstChild("GuideModule")
            if gm then
                local mod = safeRequire(gm)
                npcList = (mod and mod.Data and mod.Data.NPCList) or {}
            end
        end)

        local bestLevel = -1
        local bestQuests = nil
        local bestQuestId = nil

        for questId, questData in pairs(J.Quests) do
            if not J.BlacklistedQuestIds[questId] and type(questData) == "table" and questData[1] then
                local req = questData[1].LevelReq
                if req and req >= minSeaLevel and req <= maxSeaLevel and req <= playerLevel and req >= bestLevel then
                    bestLevel = req
                    bestQuests = questData
                    bestQuestId = questId
                end
            end
        end

        if not bestQuests then
            for questId, questData in pairs(J.Quests) do
                if not J.BlacklistedQuestIds[questId] and type(questData) == "table" and questData[1] then
                    local req = questData[1].LevelReq
                    if req and req <= playerLevel and req >= bestLevel then
                        local hasNpc = false
                        for _, npcData in pairs(npcList) do
                            if type(npcData) == "table" and npcData.Levels then
                                for _, lv in ipairs(npcData.Levels) do
                                    if lv == req then
                                        hasNpc = true
                                        break
                                    end
                                end
                            end
                            if hasNpc then break end
                        end
                        if hasNpc then
                            bestLevel = req
                            bestQuests = questData
                            bestQuestId = questId
                        end
                    end
                end
            end
        end

        -- Fallback hoàn chỉnh nếu executor chặn require(Quests)
        if not bestQuests then
            local seaList = FallbackQuestsBySea[SeaIndex] or FallbackQuestsBySea[1]
            local chosen = seaList[1]
            for _, entry in ipairs(seaList) do
                if entry.req <= playerLevel then
                    chosen = entry
                end
            end
            if chosen then
                local pairList = {}
                for _, entry in ipairs(seaList) do
                    if entry.id == chosen.id then
                        table.insert(pairList, {
                            LevelReq = entry.req,
                            Name = entry.mob,
                            Task = {[entry.mob] = 8},
                            _origIdx = entry.num,
                        })
                    end
                end
                W.CurrentQuestId = chosen.id
                W.CurrentQuests = pairList
                W.CurrentNpcName = chosen.npcName
                W.NpcFromGuide = false
                W.CurrentNpc = W:FindLiveQuestNpcCFrame(chosen.npc, chosen.mob, chosen.npcName)
                W.LastRefreshLevel = playerLevel
            end
            return
        end

        local filtered = {}
        for origIdx, q in ipairs(bestQuests) do
            local isBoss = false
            for _, count in pairs(q.Task) do
                if count == 1 then
                    isBoss = true
                    break
                end
            end
            if not isBoss then
                table.insert(filtered, {
                    LevelReq = q.LevelReq,
                    Name = q.Name,
                    Task = q.Task,
                    _origIdx = origIdx,
                })
            end
        end
        if #filtered == 0 then
            for origIdx, q in ipairs(bestQuests) do
                table.insert(filtered, {
                    LevelReq = q.LevelReq,
                    Name = q.Name,
                    Task = q.Task,
                    _origIdx = origIdx,
                })
            end
        end

        -- Chọn trước đúng nhiệm vụ cao nhất phù hợp playerLevel để khớp chính xác NPC của nhiệm vụ đó
        local chosenQ = filtered[1]
        local chosenReq = -1
        for _, q in ipairs(filtered) do
            local req = q.LevelReq or 0
            if req <= playerLevel and req >= chosenReq then
                chosenReq = req
                chosenQ = q
            end
        end
        local chosenMobName = nil
        if chosenQ and type(chosenQ.Task) == "table" then
            for mName in pairs(chosenQ.Task) do
                chosenMobName = mName
                break
            end
        end

        W.CurrentQuestId = bestQuestId
        W.CurrentQuests = filtered
        W.CurrentNpc = nil
        W.CurrentNpcName = nil
        W.NpcFromGuide = false
        W.LastRefreshLevel = playerLevel

        local fbEntry = getFallbackEntry(bestQuestId, chosenQ and chosenQ.LevelReq)
        if fbEntry then
            W.CurrentNpcName = fbEntry.npcName
        end

        -- Ưu tiên lấy đúng CFrame từ GuideModule.Data.NPCList khớp chính xác chosenQ.LevelReq
        local targetReq = chosenQ and chosenQ.LevelReq
        for npcObj, npcData in pairs(npcList) do
            if type(npcData) == "table" and npcData.Levels then
                for _, lv in ipairs(npcData.Levels) do
                    if lv == targetReq then
                        if type(npcData.NPCName) == "string" and npcData.NPCName ~= "" then
                            W.CurrentNpcName = npcData.NPCName
                        end
                        local cf = extractNpcCFrame(npcObj, npcData)
                        if cf then
                            W.CurrentNpc = cf
                            W.NpcFromGuide = true
                            break
                        end
                    end
                end
            end
            if W.CurrentNpc then break end
        end

        if not W.CurrentNpc then
            W.CurrentNpc = W:FindLiveQuestNpcCFrame(fbEntry and fbEntry.npc, chosenMobName, W.CurrentNpcName)
        end
    end
    function J.GetCurrentQuest(W)
        if not W.CurrentQuests or #W.CurrentQuests == 0 then return end
        local playerLevel = ScriptStorage.PlayerData.Level or 1
        local selectedIdx = 1
        local bestReq = -1
        for idx, q in ipairs(W.CurrentQuests) do
            local req = q and q.LevelReq or 0
            if req <= playerLevel and req >= bestReq then
                bestReq = req
                selectedIdx = idx
            end
        end
        local chosen = W.CurrentQuests[selectedIdx]
        if not chosen then return end
        local realQuestNum = chosen._origIdx or selectedIdx
        for h in pairs(chosen.Task) do
            return h, W.CurrentNpc, W.CurrentQuestId, realQuestNum, chosen.Name
        end
    end
    function J.AbandonQuest()
        pcall(function() Remotes.CommF_:InvokeServer("AbandonQuest") end)
    end
    function J.GetCurrentClaimQuest(W)
        return GetCurrentClaimQuest()
    end
    function J.StartQuest(W, a)
        return Remotes.CommF_:InvokeServer("StartQuest", W, a)
    end
    ScriptStorage.MobRegions = {}
    pcall(function()
        local fortSpawns = game:GetService("ReplicatedStorage"):FindFirstChild("FortBuilderReplicatedSpawnPositionsFolder")
        if fortSpawns then
            for _, sp in fortSpawns:GetChildren() do
                local mobName = tostring(sp.Name)
                ScriptStorage.MobRegions[mobName] = ScriptStorage.MobRegions[mobName] or {}
                table.insert(ScriptStorage.MobRegions[mobName], sp.CFrame)
            end
        end
    end)
    pcall(function()
        local wo = workspace:FindFirstChild("_WorldOrigin")
        local enemySpawns = wo and wo:FindFirstChild("EnemySpawns")
        if enemySpawns then
            for _, sp in enemySpawns:GetChildren() do
                local cleanName = tostring(sp.Name):gsub("%s*%[Lv%.%s*%d+%]$", ""):gsub("%s+$", "")
                ScriptStorage.MobRegions[cleanName] = ScriptStorage.MobRegions[cleanName] or {}
                table.insert(ScriptStorage.MobRegions[cleanName], sp.CFrame)
            end
        end
    end)
    TweenController = {}
    function TweenController.Update()
        local char = game.Players.LocalPlayer.Character
        local a = char and char:FindFirstChild("HumanoidRootPart")
        if not a then return end
        HumanoidRootPart = a
        if CaculateDistance(a.CFrame) > 250 then
            pcall(function() TweenInstance:Cancel() end)
            TweenDebounce = true
            a.CFrame = HumanoidRootPart.CFrame
            TweenDebounce = false
        end
        HumanoidRootPart.CFrame = a.CFrame + Vector3.new(0, 3, 0)
    end
    function GetPortal(a)
        local h, X = 9e9, nil
        for _, w in Portals do
            local D = CaculateDistance(w, a)
            if D < (CaculateDistance(a) - 300) and D < h then
                h = D
                X = w
            end
        end
        if X then
            Remotes.CommF_:InvokeServer("requestEntrance", X)
            return task.wait()
        end
    end
    function TweenController.Tween2(W, a)
        local speed = (Config.Configuration and Config.Configuration.TweenSpeed) or 220
        TweenInstance2 = Services.TweenService:Create(W, TweenInfo.new(math.max(CaculateDistance(W.CFrame, a) / speed, 0.05), Enum.EasingStyle.Linear), {CFrame = ConvertTo(CFrame, a)})
        TweenInstance2:Play()
    end
    local noclipParts = {}
    local noclipChar = nil
    local function refreshNoclipCache(char)
        noclipParts = {}
        noclipChar = char
        if not char then return end
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                table.insert(noclipParts, part)
            end
        end
        char.DescendantAdded:Connect(function(desc)
            if desc:IsA("BasePart") and noclipChar == char then
                table.insert(noclipParts, desc)
            end
        end)
    end
    refreshNoclipCache(game.Players.LocalPlayer.Character)
    game.Players.LocalPlayer.CharacterAdded:Connect(refreshNoclipCache)

    local noclipEnabled = false
    local steppedConn
    steppedConn = Services.RunService.Stepped:Connect(function()
        if not IsCurrentRun() then
            if steppedConn then steppedConn:Disconnect() end
            return
        end
        if not noclipEnabled then return end
        for _, part in ipairs(noclipParts) do
            if part and part.Parent and part.CanCollide then
                part.CanCollide = false
            end
        end
    end)

    local lastTweenTargetPos = nil
    function TweenController.Stop()
        noclipEnabled = false
        lastTweenTargetPos = nil
        if TweenInstance then
            pcall(function() TweenInstance:Cancel() end)
            TweenInstance = nil
        end
    end
    function TweenController.Create(W, lookAtPos)
        if not W or TweenDebounce or not IsCurrentRun() then return end
        local char = game.Players.LocalPlayer.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        if noclipChar ~= char then
            refreshNoclipCache(char)
        end
        noclipEnabled = true

        local a = typeof(W) ~= 'CFrame' and ConvertTo(CFrame, W) or W
        local targetPos = a.Position
        local dist = (root.Position - targetPos).Magnitude

        local targetFps = (Config.Configuration and Config.Configuration.FPS) or Config.FPS
        if targetFps and setfpscap then pcall(setfpscap, targetFps)
        end

        if not root:FindFirstChild("eltrul") then
            local bv = Instance.new('BodyVelocity')
            bv.Name = "eltrul"
            bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
            bv.Velocity = Vector3.zero
            bv.Parent = root
        end

        if dist > 500 then
            if SeaIndex == 3 and not ScriptStorage.Backpack['Valkyrie Helm'] then
            elseif SeaIndex ~= 3 then
                GetPortal(a)
                dist = (root.Position - targetPos).Magnitude
            end
        end

        if SeaIndex == 3 and (Vector3.new(11256, -2138.0, 9888) - targetPos).Magnitude < (dist - 700) then
            local subPos = CFrame.new(-16269.0, 23, 1371)
            if (root.Position - subPos.Position).Magnitude > 60 then
                return TweenController.Create(subPos)
            end
            pcall(function()
                local net = safeRequire(game.ReplicatedStorage.Modules.Net)
                if net and net.RemoteFunction then
                    net:RemoteFunction('SubmarineWorkerSpeak'):InvokeServer('TravelToSubmergedIsland')
                end
            end)
        end

        local destCF
        if typeof(lookAtPos) == "Vector3" then
            local flatLook = Vector3.new(lookAtPos.X, targetPos.Y, lookAtPos.Z)
            if (flatLook - targetPos).Magnitude > 0.1 then
                destCF = CFrame.lookAt(targetPos, flatLook)
            else
                destCF = CFrame.new(targetPos)
            end
        else
            destCF = CFrame.new(targetPos)
        end

        -- Khi đã ở gần mục tiêu (<= 4 studs), đặt thẳng vị trí & hướng nhìn, không tạo Tween gây giật xoay
        if dist <= 4 then
            if TweenInstance then
                pcall(function() TweenInstance:Cancel() end)
                TweenInstance = nil
            end
            root.CFrame = destCF
            lastTweenTargetPos = targetPos
            return
        end

        -- Tránh hủy & tạo lại Tween liên tục nếu đang bay đúng hướng tới cùng mục tiêu
        if TweenInstance
            and TweenInstance.PlaybackState == Enum.PlaybackState.Playing
            and lastTweenTargetPos
            and (lastTweenTargetPos - targetPos).Magnitude < 4 then
            return
        end

        if TweenInstance then
            pcall(function() TweenInstance:Cancel() end)
        end

        -- Tween bình thường ở tốc độ 220 (đã xóa reset tele)
        local speed = (Config.Configuration and Config.Configuration.TweenSpeed) or 220
        local duration = math.max(dist / speed, 0.05)
        lastTweenTargetPos = targetPos
        TweenInstance = Services.TweenService:Create(root, TweenInfo.new(duration, Enum.EasingStyle.Linear), {CFrame = destCF})
        TweenInstance:Play()
    end
    local W = {}
    local a = game:GetService('Players')
    local h = {}
    local defaultFastAttackParts = {"HumanoidRootPart", "UpperTorso", "Head", "ModelHitbox", "Torso"}
    local function getFastAttackCfg()
        local cfg = Config and Config.FastAttack
        return {
            enabled = (not cfg) or (cfg.Enabled ~= false),
            interval = math.max((cfg and tonumber(cfg.Interval)) or 0.08, 0.03),
            toolInterval = math.max((cfg and tonumber(cfg.ToolRemoteInterval)) or 0.2, 0.03),
            range = (cfg and tonumber(cfg.Range)) or 65,
            toolRange = (cfg and tonumber(cfg.ToolRemoteRange)) or 12,
            move = (cfg and tonumber(cfg.Move)) or 1,
            faceTarget = (not cfg) or (cfg.FaceTarget ~= false),
            parts = (cfg and type(cfg.Parts) == "table" and #cfg.Parts > 0) and cfg.Parts or defaultFastAttackParts,
        }
    end

    local function getTargetPart(model, partsList)
        if not model or not model.Parent then return nil end
        local hum = model:FindFirstChildOfClass("Humanoid")
        if hum and hum.Health <= 0 then return nil end
        for _, partName in ipairs(partsList) do
            local p = model:FindFirstChild(partName)
            if p and p:IsA("BasePart") then
                return p
            end
        end
        return model:FindFirstChildWhichIsA("BasePart")
    end

    local function getEquippedToolRemote()
        local char = a.LocalPlayer and a.LocalPlayer.Character
        if not char then return nil, nil end
        local tool = char:FindFirstChildOfClass("Tool")
        if not tool then return nil, nil end
        for _, child in ipairs(tool:GetChildren()) do
            if child:IsA("RemoteEvent") then
                return tool, child
            end
        end
        return tool, nil
    end

    local function findNearestEnemyPart(root, maxRange, partsList)
        if not root then return nil end
        local enemiesFolder = workspace:FindFirstChild("Enemies")
        if not enemiesFolder then return nil end
        local rootPos = root.Position
        local nearestPart, nearestDist = nil, math.huge
        for _, enemy in ipairs(enemiesFolder:GetChildren()) do
            local part = getTargetPart(enemy, partsList)
            if part then
                local dist = (part.Position - rootPos).Magnitude
                local effectiveRange = string.find(enemy.Name, "Tyrant of the Skies", 1, true) and math.max(maxRange, 30) or maxRange
                if dist <= effectiveRange and dist < nearestDist then
                    nearestPart, nearestDist = part, dist
                end
            end
        end
        return nearestPart
    end

    function GetAllBladeHits(customRange)
        local hits = {}
        local char = a.LocalPlayer and a.LocalPlayer.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return hits end
        local cfg = getFastAttackCfg()
        local maxRange = customRange or cfg.range
        local rootPos = root.Position
        local enemiesFolder = workspace:FindFirstChild("Enemies")
        if not enemiesFolder then return hits end
        for _, enemy in ipairs(enemiesFolder:GetChildren()) do
            local part = getTargetPart(enemy, cfg.parts)
            if part and (part.Position - rootPos).Magnitude <= maxRange then
                table.insert(hits, {model = enemy, part = part})
            end
        end
        return hits
    end

    local registerAttackRE, registerHitRE = nil, nil
    pcall(function()
        local netMod = Services.ReplicatedStorage:WaitForChild("Modules", 5):WaitForChild("Net", 5)
        if netMod then
            local net = safeRequire(netMod)
            if net and net.RemoteEvent then
                registerAttackRE = net:RemoteEvent("RegisterAttack", true)
                registerHitRE = net:RemoteEvent("RegisterHit", true)
            end
            registerAttackRE = registerAttackRE or netMod:FindFirstChild("RE/RegisterAttack")
            registerHitRE = registerHitRE or netMod:FindFirstChild("RE/RegisterHit")
        end
    end)

    local faMoveCycle = 0
    function h:AttackToolRemote(forceNoEnemy)
        local cfg = getFastAttackCfg()
        if not cfg.enabled then return false end
        local char = a.LocalPlayer and a.LocalPlayer.Character
        if not char then return false end
        local root = char:FindFirstChild("HumanoidRootPart")
        local _, toolRemote = getEquippedToolRemote()
        if not root or not toolRemote then return false end

        local targetPart = findNearestEnemyPart(root, cfg.toolRange, cfg.parts)
        if not targetPart and not forceNoEnemy then
            return false
        end
        if targetPart and cfg.faceTarget then
            local lookTarget = Vector3.new(targetPart.Position.X, root.Position.Y, targetPart.Position.Z)
            if (lookTarget - root.Position).Magnitude > 0.1 then
                root.CFrame = CFrame.lookAt(root.Position, lookTarget)
            end
        end
        local moveId
        if cfg.move > 0 then
            moveId = cfg.move
        else
            faMoveCycle = faMoveCycle % 5 + 1
            moveId = faMoveCycle
        end
        local okFire = pcall(toolRemote.FireServer, toolRemote, moveId)
        return okFire
    end

    function h:AttackNet()
        local cfg = getFastAttackCfg()
        if not cfg.enabled then return false end
        local targets = GetAllBladeHits(cfg.range)
        if #targets == 0 then return false end
        if registerAttackRE and registerHitRE then
            local payload = {[1] = nil, [2] = {}, [4] = "078da341"}
            for _, item in ipairs(targets) do
                local enemy = item.model
                local hitPart = item.part
                local head = enemy:FindFirstChild("Head") or hitPart
                if head and hitPart then
                    if not payload[1] then payload[1] = head end
                    table.insert(payload[2], {[1] = enemy, [2] = hitPart})
                end
            end
            if payload[1] then
                registerAttackRE:FireServer(0)
                registerHitRE:FireServer(unpack(payload))
                return true
            end
        end
        return false
    end

    function h:Attack()
        local didNet = h:AttackNet()
        local didTool = h:AttackToolRemote(false)
        if not didNet and not didTool then
            local targets = GetAllBladeHits()
            if #targets > 0 then
                pcall(function()
                    Services.VirtualUser:CaptureController()
                    Services.VirtualUser:ClickButton1(Vector2.new(0, 0))
                end)
            end
        end
    end

    _G.FastAttackUntil = 0
    if type(_G.__fa_stop) == "function" then
        pcall(_G.__fa_stop)
    end
    local faActive = true
    local faHeartbeatConn = nil
    local faNetAcc = 0
    local faToolAcc = 0
    _G.__fa_stop = function()
        faActive = false
        if faHeartbeatConn and faHeartbeatConn.Connected then
            faHeartbeatConn:Disconnect()
        end
        faHeartbeatConn = nil
    end

    faHeartbeatConn = Services.RunService.Heartbeat:Connect(function(dt)
        if not faActive or not IsCurrentRun() then
            if type(_G.__fa_stop) == "function" then pcall(_G.__fa_stop) end
            return
        end
        local cfg = getFastAttackCfg()
        if not cfg.enabled then return end

        local inCombatWindow = tick() <= (_G.FastAttackUntil or 0)
        local clampedDt = math.min(dt, 0.25)

        -- 1. Best config Tool RemoteEvent loop (chạy trực tiếp trên Heartbeat khi có quái trong range=12)
        faToolAcc = faToolAcc + clampedDt
        local toolStep = math.max(cfg.toolInterval, 0.03)
        local toolRan = false
        while faToolAcc >= toolStep do
            faToolAcc = faToolAcc - toolStep
            local okTool, resTool = pcall(function() return h:AttackToolRemote(false) end)
            if okTool and resTool == true then
                toolRan = true
            end
        end

        -- 2. Net RegisterAttack/RegisterHit đa mục tiêu khi đang trong vòng đánh của CombatController
        local netRan = false
        if inCombatWindow then
            faNetAcc = faNetAcc + clampedDt
            local netStep = math.max(cfg.interval, 0.03)
            while faNetAcc >= netStep do
                faNetAcc = faNetAcc - netStep
                local okNet, resNet = pcall(function() return h:AttackNet() end)
                if okNet and resNet == true then
                    netRan = true
                end
            end

            if not netRan and not toolRan and not registerAttackRE then
                local _, toolRem = getEquippedToolRemote()
                if not toolRem and #GetAllBladeHits(cfg.range) > 0 then
                    pcall(function()
                        Services.VirtualUser:CaptureController()
                        Services.VirtualUser:ClickButton1(Vector2.new(0, 0))
                    end)
                end
            end
        else
            faNetAcc = 0
        end
    end)

    function W.Attack(selfOrTarget, maybeTarget)
        _G.FastAttackUntil = tick() + 0.35
        if selfOrTarget == W and maybeTarget == nil then
            pcall(function() h:AttackToolRemote(true) end)
        end
    end
    CombatController = {GRAB = true, GRAB_DISTANCE = SeaIndex == 1 and 280 or 360, MAX_ATTACK_DURATION = 6, MAX_ATTACK_DURATION_2 = 60, LEVITATE_TIME = 0, CurrentIndex = 1}
    LastFound = os.time()
    local LastGrabTick = 0
    function CombatController.Grab(h, anchorPos)
        if h and string.find(tostring(h), "Tyrant of the Skies", 1, true) then return end
        if not CombatController.GRAB or (tick() - LastGrabTick) < 0.25 then return end
        LastGrabTick = tick()
        pcall(sethiddenproperty, game.Players.LocalPlayer, 'SimulationRadius', math.huge)

        local sumPos, count = Vector3.zero, 0
        local refPos = anchorPos
        local grabbed = {}
        for _, enemy in ipairs(Services.Workspace.Enemies:GetChildren()) do
            if enemy.Name == h then
                local hum = enemy:FindFirstChild('Humanoid')
                local hrp = enemy:FindFirstChild("HumanoidRootPart")
                if hum and hrp and hum.Health > 0 then
                    local pos = hrp.Position
                    if pos and enemy.PrimaryPart and (not isnetworkowner or isnetworkowner(enemy.PrimaryPart)) then
                        if not refPos or (pos - refPos).Magnitude < CombatController.GRAB_DISTANCE then
                            count = count + 1
                            enemy:SetAttribute("OldPosition", enemy:GetAttribute('OldPosition') or pos)
                            sumPos = sumPos + pos
                            refPos = refPos or pos
                            table.insert(grabbed, enemy)
                        end
                    end
                end
            end
        end
        if count == 0 then return end
        local clusterPos = anchorPos or (sumPos / count)
        local clusterCF = CFrame.new(clusterPos)
        for _, mob in ipairs(grabbed) do
            if not mob:GetAttribute("IgnoreGrab") and (mob:GetAttribute("FailureCount") or 0) <= 7 then
                local hrp = mob:FindFirstChild("HumanoidRootPart")
                local hum = mob:FindFirstChild("Humanoid")
                if hrp then
                    hrp.CanCollide = false
                    local bv = hrp:FindFirstChild('FarmingVelocity')
                    if not bv then
                        bv = Instance.new('BodyVelocity')
                        bv.Name = 'FarmingVelocity'
                        bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
                        bv.Parent = hrp
                    end
                    bv.Velocity = Vector3.zero
                    local bp = hrp:FindFirstChild("FarmingPosition")
                    if not bp then
                        bp = Instance.new("BodyPosition")
                        bp.Name = 'FarmingPosition'
                        bp.MaxForce = Vector3.new(1e5, 1e5, 1e5)
                        bp.P = 1e4
                        bp.D = 500
                        bp.Parent = hrp
                    end
                    bp.Position = clusterPos
                    if hum then
                        hum.WalkSpeed = 0
                        hum.JumpPower = 0
                    end
                    mob:SetAttribute('IsGrabbed', true)
                    hrp.CFrame = clusterCF
                    mob:SetAttribute("MidPoint", clusterCF)
                end
            end
        end
    end
    function Sort1(h) return h and h:FindFirstChild("HumanoidRootPart") and math.floor(CaculateDistance(h.HumanoidRootPart.CFrame)) end
    function CombatController.Search(h)
        local X = {}
        local w = false
        for _, D in GetMonAsSortedRange() do
            if table.find(h, D.Name) and D:FindFirstChild("Humanoid") and D.Humanoid.Health > 0 then
                if (D:GetAttribute('FailureCount') or 0) < 3 then
                    w = true
                    table.insert(X, D)
                end
            end
        end
        table.sort(X, function(D, y) return Sort1(D) < Sort1(y) end)
        if w then
            return X[1]
        end
        for _, name in ipairs(h) do
            local rep = game.ReplicatedStorage:FindFirstChild(name)
            if rep then return rep end
        end
    end
    function CombatController.Attack(h, X, w, D)
        pcall(sethiddenproperty, game.Players.LocalPlayer, 'SimulationRadius', math.huge)
        h = type(h) == "string" and {h} or (h or {})
        for y, L in ipairs(h) do
            if X then
                local b = GetMonAsSortedRange()[1]
                local C = b and b:FindFirstChild('HumanoidRootPart') and b.HumanoidRootPart.Position
                if C and CaculateDistance(C) < w then MonResult = b end
            else
                MonResult = CombatController.Search(h)
            end
            if MonResult then
                LastFound = os.time()
                local stuckSec = 0
                local totalStuckSec = 0
                local lastTickSec = os.time()
                local lastMobHealth = nil
                local isRaidBoss = string.find(tostring(MonResult.Name), "Tyrant of the Skies", 1, true) ~= nil
                local flyHeight = isRaidBoss and 20 or 7
                local orbitRadius = isRaidBoss and 10 or 5
                FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Melee")

                while task.wait(0.03) do
                    if not IsCurrentRun() then return end
                    local C = MonResult:FindFirstChild('Humanoid')
                    local p = MonResult:FindFirstChild('HumanoidRootPart')
                    if not C or not p or C.Health <= 0 then
                        if MonResult.Name == "Don Swan" then Storage:Set("SwanDefeated", true) end
                        break
                    end
                    if lastMobHealth == nil or C.Health < lastMobHealth then
                        lastMobHealth = C.Health
                        stuckSec = 0
                        totalStuckSec = 0
                    end
                    local mobPos = p.Position
                    TweenController.Create(CaculateCircreDirection(p.CFrame, orbitRadius) + Vector3.new(0, flyHeight, 0), mobPos)
                    local distToMob = CaculateDistance(mobPos)
                    if distToMob < 150 then
                        y = D and D()
                        if not isRaidBoss then
                            CombatController.Grab(MonResult.Name, mobPos)
                        end
                        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Melee")
                        if distToMob <= 65 then
                            W:Attack(MonResult)
                            if not isRaidBoss then
                                if ScriptStorage.PlayerData.Level > 100 and totalStuckSec >= CombatController.MAX_ATTACK_DURATION_2 and C.Health - C.MaxHealth == 0 then
                                    SetTask('SubTask', 'Hop Server - Mob Health Unchanged ( ' .. C.Health .. ' / ' .. C.MaxHealth .. ')')
                                    alert("Stuck", "Mob health unchanged")
                                    _G.Stop = true
                                    game.Players.LocalPlayer:Kick('Rejoining...')
                                end
                                if stuckSec >= CombatController.MAX_ATTACK_DURATION and C.Health - C.MaxHealth == 0 then
                                    stuckSec = 0
                                    local oldPosAttr = MonResult:GetAttribute('OldPosition')
                                    if oldPosAttr then
                                        MonResult:SetPrimaryPartCFrame(CFrame.new(oldPosAttr))
                                        MonResult:SetAttribute('IgnoreGrab', true)
                                        MonResult:SetAttribute('FailureCount', (MonResult:GetAttribute("FailureCount") or 0) + 1)
                                        alert('Failed to attack', "Returning to the old position ( #" .. MonResult:GetAttribute("FailureCount") .. " )")
                                        p.CFrame = (CFrame.new(oldPosAttr))
                                        task.wait()
                                        return
                                    end
                                end
                            end
                            if os.time() ~= lastTickSec then
                                lastTickSec = os.time()
                                stuckSec = stuckSec + 1
                                totalStuckSec = totalStuckSec + 1
                            end
                            if stuckSec > (isRaidBoss and 60 or 30) then
                                alert("Take too long without damage, cancelling")
                                break
                            end
                        end
                    end
                end
            elseif not X then
                if (os.time() - LastFound) > 200 then
                    alert('System', 'Error while farming, rejoin')
                    game.Players.LocalPlayer:Kick('Rejoining...')
                    return
                end
                local regions = ScriptStorage.MobRegions[L]
                if not regions then
                    local found = Services.Workspace.Enemies:FindFirstChild(L) or game.ReplicatedStorage:FindFirstChild(L)
                    regions = found and {found:GetPrimaryPartCFrame().p}
                end
                if not regions then
                    Report('[ Game data error ] Mob with name ' .. tostring(L) .. ' have no spawn region datas')
                    return
                end
                if not regions[CombatController.CurrentIndex] then CombatController.CurrentIndex = 1 end
                local spawnSpot = regions[CombatController.CurrentIndex]
                TweenController.Create(spawnSpot + Vector3.new(0, 22, 10))
                if CaculateDistance(spawnSpot + Vector3.new(0, 22, 10)) < 18 then
                    CombatController.CurrentIndex = CombatController.CurrentIndex + 1
                end
            end
        end
    end
    LevelFarmTTL = 0
    LastTravel = 0
    FunctionsHandler = {Initalized = false}
    setmetatable(FunctionsHandler, {__index = function(handler, key)
        local queryResult = rawget(handler, key)
        if queryResult then
            return queryResult
        end
        return {
            Initalized = false,
            Register = function(enabled)
                if enabled == false then return end
                local result = {CacheListener = {}, RealCache = {}, Methods = {}, Constants = {}, Events = {}, Initalized = true}
                function result:RegisterMethod(name, callback)
                    self.Methods[name] = {
                        Name = name,
                        Callback = callback,
                        Events = {},
                        Call = function(method, ...)
                            return method.Callback(...)
                        end,
                    }
                    return true
                end
                setmetatable(result.Constants, {__newindex = function()
                    assert(false, 'cannot change constant value!')
                end})
                function result:SaveConstant(name, value)
                    if self.Constants[name] then
                        return assert(false, 'constant name was used before!')
                    end
                    rawset(self.Constants, name, value)
                    return value
                end
                function result:Set(name, value)
                    self.CacheListener[name] = value
                    return value
                end
                function result:Get(name)
                    return self.Constants[name] or self.RealCache[name]
                end
                function result:AddVariableChangeListener(name, callback)
                    self.Events[name] = callback
                end
                result.CacheListener.__parent = result
                setmetatable(result.CacheListener, {__newindex = function(cache, name, value)
                    local parent = cache.__parent
                    if parent.Events[name] then
                        parent.Events[name](name, value)
                    end
                    parent.RealCache[name] = value
                end})
                FunctionsHandler[key] = result
                return result
            end,
        }
    end})
    function FunctionsHandler.SynchorizeUntilModuleLoaded(h, X)
        local w = os.time()
        while not h.Initalized do
            task.wait()
            local h = os.time() - w
            assert(not (X and h > X), "timed out")
        end
    end
    function NormalizeMobName(str)
        local s = tostring(str or "")
        s = s:gsub("<[^>]->", "")
        s = s:lower()
        s = s:gsub("mil%.%s*", "military ")
        s = s:gsub("possessed", "posessed")
        s = s:gsub("[%-%._]", " ")
        s = s:gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
        -- Chuẩn hóa số nhiều tiếng Anh trong tên quái Blox Fruits (spies->spy, mummies->mummy, mercenaries->mercenary, thieves->thief)
        s = s:gsub("ies$", "y")
        s = s:gsub("ves$", "f")
        s = s:gsub("([^s])s$", "%1")
        return s
    end
    function IsQuestMatchingMob(claimedName, claimedTitle, mobName, questMobDisplay)
        if not claimedName then return false end
        local cNorm = NormalizeMobName(claimedName)
        local tNorm = NormalizeMobName(claimedTitle)
        local mNorm = NormalizeMobName(mobName)
        local yNorm = NormalizeMobName(questMobDisplay)
        if cNorm ~= "" and (cNorm == mNorm or (yNorm ~= "" and cNorm == yNorm)) then
            return true
        end
        if mNorm ~= "" and (string.find(cNorm, mNorm, 1, true) or string.find(tNorm, mNorm, 1, true)) then
            return true
        end
        if yNorm ~= "" and (string.find(cNorm, yNorm, 1, true) or string.find(tNorm, yNorm, 1, true)) then
            return true
        end
        return false
    end
    function GetCurrentClaimQuest(h)
        local ok, resultName, resultTitle = pcall(function()
            local pg = game.Players.LocalPlayer and game.Players.LocalPlayer:FindFirstChild("PlayerGui")
            local main = pg and pg:FindFirstChild("Main")
            local questGui = main and main:FindFirstChild("Quest")
            if not questGui or not questGui.Visible then
                return false, ""
            end
            local titleObj = nil
            local container = questGui:FindFirstChild("Container")
            local qTitle = container and container:FindFirstChild("QuestTitle")
            if qTitle then
                titleObj = qTitle:FindFirstChild("Title")
            end
            if not (titleObj and titleObj:IsA("TextLabel") and tostring(titleObj.Text or "") ~= "") then
                titleObj = nil
                for _, desc in ipairs(questGui:GetDescendants()) do
                    if desc:IsA("TextLabel") and desc.Visible then
                        local txt = tostring(desc.Text or "")
                        if string.find(txt, "Defeat", 1, true) or string.find(txt, "%(%d+/%d+%)") then
                            titleObj = desc
                            break
                        end
                    end
                end
            end
            if not titleObj then
                return false, ""
            end
            local rawTitle = tostring(titleObj.Text or "")
            local cleanTitle = rawTitle:gsub("<[^>]->", "")
            if cleanTitle == "" then
                return false, ""
            end
            local parsed = cleanTitle:gsub("%s*Defeat%s*(%d*)%s*(.-)%s*%b()", "%2")
            parsed = parsed:gsub("^%s+", ""):gsub("%s+$", "")
            parsed = string.gsub(parsed, "Mil%. ", "Military ")
            return parsed, cleanTitle
        end)
        if not ok then
            return false, ""
        end
        return resultName, resultTitle
    end
    -- Bay sát NPC (giữ noclip, không để tường đẩy văng) rồi gọi StartQuest + xác nhận nhận thành công
    function ClaimQuestAt(questId, questNum, npcCFrame, npcName, mobName, taskLabel)
        if not questId then return false end
        local targetCF = npcCFrame
        if not targetCF and npcName then
            local npcInst = ScriptStorage.NPCs[npcName]
            if npcInst then
                pcall(function()
                    local hrp = npcInst:FindFirstChild("HumanoidRootPart")
                    targetCF = (hrp and hrp.CFrame) or npcInst:GetPivot()
                end)
            end
        end
        if not targetCF then
            targetCF = J:FindLiveQuestNpcCFrame(nil, mobName, npcName)
        end
        if not targetCF then return false end

        if taskLabel then SetTask("MainTask", taskLabel) end

        local travelStart = os.time()
        local lastNpcScan = 0
        while CaculateDistance(targetCF) > 8 and IsCurrentRun() and (os.time() - travelStart) < 60 do
            if not J.NpcFromGuide and (tick() - lastNpcScan) >= 1.5 then
                lastNpcScan = tick()
                local updatedCF = J:FindLiveQuestNpcCFrame(targetCF, mobName, npcName)
                if updatedCF and (updatedCF.Position - targetCF.Position).Magnitude > 4 then
                    targetCF = updatedCF
                end
            end
            TweenController.Create(targetCF + Vector3.new(0, 1.5, 2))
            task.wait(0.1)
        end

        if not IsCurrentRun() then return false end
        if CaculateDistance(targetCF) > 20 then
            return false
        end

        -- Hủy Tween nhưng GIỮ noclip + giữ vị trí ngay trước mặt NPC để không bị tường đẩy văng khi gọi StartQuest
        if TweenInstance then
            pcall(function() TweenInstance:Cancel() end)
            TweenInstance = nil
        end
        local char = LocalPlayer and LocalPlayer.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root then
            local standPos = targetCF.Position + Vector3.new(0, 1.5, 2)
            root.CFrame = CFrame.lookAt(standPos, Vector3.new(targetCF.Position.X, standPos.Y, targetCF.Position.Z))
        end
        task.wait(0.15)

        pcall(function() J.StartQuest(questId, questNum or 1) end)

        local waitStart = tick()
        repeat
            task.wait(0.08)
        until GetCurrentClaimQuest() or (tick() - waitStart) > 1.5

        return GetCurrentClaimQuest() ~= false
    end
    FunctionsHandler.LocalPlayerController.Register()
    FunctionsHandler.ExpRedeem:Register()
    FunctionsHandler.TyrantFarm:Register()
    FunctionsHandler.LevelFarm:Register()
    FunctionsHandler.SecondSeaPuzzle:Register()
    FunctionsHandler.ColosseumPuzzle:Register()
    FunctionsHandler.Trevor:Register()
    FunctionsHandler.ThirdSeaPuzzle:Register()
    FunctionsHandler.RaidController:Register()
    FunctionsHandler.MeleesController:Register()
    FunctionsHandler.BossesTask:Register()
    FunctionsHandler.UtillyItemsActivitation:Register()
    local function HasDoubleExp()
        local mainGui = game.Players.LocalPlayer.PlayerGui:FindFirstChild("Main")
        local levelGui = mainGui and mainGui:FindFirstChild("Level")
        local expLabel = levelGui and levelGui:FindFirstChild("Exp")
        return expLabel and expLabel.Text:lower():find("2x") ~= nil
    end
    FunctionsHandler.ExpRedeem:RegisterMethod("Refresh", function()
        if HasDoubleExp() then return false end
        return (ScriptStorage.PlayerData.Level or 0) < MaxLevel and not Storage.Get(Storage, "IsCodesRanOut")
    end)
    FunctionsHandler.ExpRedeem:RegisterMethod("Start", function()
        local codes = {'BANEXPLOIT', 'NOMOREHACK', "WildDares", 'BossBuild', 'GetPranked', 'EARN_FRUITS', "Sub2UncleKizaru", 'FIGHT4FRUIT', "kittgaming", 'TRIPLEABUSE', "Sub2CaptainMaui", 'Sub2Fer999', "Enyu_is_Pro", "Magicbus", "JCWK", 'Starcodeheo', 'Bluxxy', 'SUB2GAMERROBOT_EXP1', 'Sub2NoobMaster123', 'Sub2Daigrock', "Axiore", "TantaiGaming", 'StrawHatMaine', 'Sub2OfficialNoobie', "TheGreatAce", "SEATROLLING", "24NOADMIN", 'ADMIN_TROLL', 'NEWTROLL', 'SECRET_ADMIN', "staffbattle", "NOEXPLOIT", "NOOB2ADMIN", "CODESLIDE", "fruitconcepts"}
        for _, code in codes do
            if HasDoubleExp() then return end
            SetTask("MainTask", 'Code Redemption | ' .. code .. ' | Redeeming...')
            local okRedeem, res = pcall(function() return Remotes.Redeem:InvokeServer(code) end)
            task.wait(0.1)
            SetTask('MainTask', 'Code Redemption | ' .. code .. " | " .. tostring(okRedeem and res or "Failed"))
            if HasDoubleExp() or (okRedeem and type(res) == "string" and string.find(res, 'SUCC')) then
                SetTask('MainTask', 'Code Redemption | X2 Exp Boost Activated!')
                task.wait(0.5)
                return
            end
        end
        Storage:Set("IsCodesRanOut", 1)
        Storage:Save()
    end)
    FunctionsHandler.LevelFarm:RegisterMethod("Refresh", function()
        if IsMaxLevelAndGodhumanDone() then
            SetTask('MainTask', 'Completed | Max Level & Godhuman')
            SetTask('SubTask', 'Done')
            return
        end
        return 4
    end)
    FunctionsHandler.LevelFarm:RegisterMethod("Start", function(h)
        if IsMaxLevelAndGodhumanDone() then
            SetTask('MainTask', 'Completed | Max Level & Godhuman')
            SetTask('SubTask', 'Done')
            return
        end
        -- Roll Bones ở Sea 3 để lấy Fire Essence (Dragon Talon) + Beli/Fragments/x2 Exp
        if SeaIndex == 3 then
            if (ScriptStorage.Backpack.Bones or {Count = 0}).Count >= 50 then
                if os.time() > (BonesCooldown or 0) then
                    local _, _, state, message = Remotes.CommF_:InvokeServer("Bones", 'Check')
                    print("State", state, "Message", message)
                    if tonumber(state or 1) == 0 then
                        local X = Split(message, ":")
                        local w = ((tonumber(X[1]) * 60) + tonumber(X[2])) * 60
                        BonesCooldown = os.time() + w
                        print('Next', BonesCooldown)
                    else
                        print('Roll')
                        Remotes.CommF_:InvokeServer('Bones', 'Buy', 1, 1)
                    end
                end
            end
        end
        local X = ScriptStorage.PlayerData.Level
        -- Farm nguyên liệu Godhuman khi đã đủ toàn bộ Melee yêu cầu
        if GodHumanFlag then
            local w, D = (function()
                getgenv()["     mphm >< <3"] = {}
                for y, L in GodhumanMaterials do
                    if (ScriptStorage.Backpack[y] or {Count = 0}).Count < L[1] then
                        getgenv()['     mphm >< <3'] = {y, L}
                    end
                end
                return unpack(getgenv()["     mphm >< <3"])
            end)()
            if w then
                if SeaIndex ~= D[2] then
                    alert('Material - ' .. w, "Travelling sea " .. D[2])
                    SetTask("MainTask", 'Sea Travel | Godhuman Materials | Travelling to Sea ' .. D[2])
                    Remotes.CommF_:InvokeServer("Travel" .. SeaIndexes[D[2]])
                    return
                end
                SetTask("MainTask", "Material Farming | Godhuman | " .. w .. " | In Progress")
                if X >= D[4][3] then
                    local claimedMat, titleMat = GetCurrentClaimQuest()
                    if claimedMat then
                        local matchMat = IsQuestMatchingMob(claimedMat, titleMat, D[3][1])
                            or (D[3][2] and IsQuestMatchingMob(claimedMat, titleMat, D[3][2]))
                        if not matchMat then
                            J.AbandonQuest()
                            task.wait(0.2)
                        else
                            CombatController.Attack(D[3])
                            return
                        end
                    else
                        local matNpcCF = J:FindLiveQuestNpcCFrame(nil, D[3][1], D[4][4])
                        if matNpcCF then
                            ClaimQuestAt(D[4][1], D[4][2], matNpcCF, D[4][4], D[3][1], "Material Farming | Godhuman | " .. w .. " | Claiming Quest")
                        else
                            CombatController.Attack(D[3])
                        end
                        return
                    end
                end
                CombatController.Attack(D[3])
                return
            end
            if SeaIndex ~= 3 then
                SetTask("MainTask", "Sea Travel | Godhuman | Travelling to Sea 3")
                Remotes.CommF_:InvokeServer("TravelZou")
                return
            end
            Remotes.CommF_:InvokeServer("BuyGodhuman", true)
            Remotes.CommF_:InvokeServer("BuyGodhuman")
            GodHumanFlag = false
            return true
        end
        -- Tự chuyển Sea theo Level (bỏ giữ chân Sea 2 lấy Dark Fragment)
        if os.time() - LastTravel > 60 then
            LastTravel = os.time()
            if X >= 1500 and SeaIndex == 2 then
                if not HasPhoeyuDoor() then
                    Remotes.CommF_:InvokeServer("TravelZou")
                    SetTask('MainTask', 'Sea Travel | Teleporting to Third Sea')
                end
            elseif X >= 700 and SeaIndex == 1 then
                SetTask('MainTask', 'Sea Travel | Teleporting to Second Sea')
                Remotes.CommF_:InvokeServer("TravelDressrosa")
            end
        end
        -- Farm Bones ở Sea 3 khi cần Fire Essence (Dragon Talon) hoặc Beli/Fragments cho Godhuman
        if SeaIndex == 3
            and X >= 2025
            and not ScriptStorage.Melees.Godhuman
            and (not IsFireEssenceGave or ScriptStorage.PlayerData.Beli < 5000000 or ScriptStorage.PlayerData.Fragments < 5000)
            and (ScriptStorage.Backpack.Bones or {Count = 0}).Count < 500 then
            SetTask('MainTask', "Resource Farming | Bones | Fire Essence / Godhuman")
            local claimedBones, titleBones = GetCurrentClaimQuest()
            if claimedBones then
                if not IsQuestMatchingMob(claimedBones, titleBones, "Demonic Soul") then
                    J.AbandonQuest()
                    task.wait(0.2)
                    return
                else
                    CombatController.Attack({'Reborn Skeleton', "Living Zombie", "Demonic Soul", 'Posessed Mummy'})
                    return
                end
            else
                local hauntedNpcCF = CFrame.new(-9516, 172, 6078)
                local okClaim = ClaimQuestAt('HauntedQuest2', 1, hauntedNpcCF, "Haunted Castle Quest Giver 2", "Demonic Soul", "Resource Farming | Bones | Claiming Quest")
                if not okClaim then
                    CombatController.Attack({'Reborn Skeleton', "Living Zombie", "Demonic Soul", 'Posessed Mummy'})
                end
                return
            end
        end
        -- Farm Level & Melee Mastery
        if h == 1 or h == 2 or h == 4 then
            if not J.CurrentQuests or #J.CurrentQuests == 0 or J.LastRefreshLevel ~= X then
                J:RefreshQuest()
                QuestClaimFailCount = 0
            end
            local claimedName, claimedTitle = GetCurrentClaimQuest()
            if HadActiveQuest and not claimedName then
                HadActiveQuest = false
                QuestClaimFailCount = 0
                J:RefreshQuest()
            end
            local mobName, npcCFrame, questId, questNum, questMobDisplay = J:GetCurrentQuest()
            if not mobName then
                SetTask("MainTask", "Level Farming | Loading Quest Data (Sea " .. tostring(SeaIndex) .. ")...")
                J:RefreshQuest()
                return
            end
            if claimedName then
                HadActiveQuest = true
                QuestClaimFailCount = 0
                if not IsQuestMatchingMob(claimedName, claimedTitle, mobName, questMobDisplay) then
                    HadActiveQuest = false
                    J.AbandonQuest()
                    task.wait(0.25)
                    return
                end
            else
                -- Nếu nhận quest thất bại 3 lần liên tiếp: đánh quái trực tiếp 20s rồi làm mới GuideModule & thử nhận lại
                if (QuestClaimFailCount or 0) >= 3 and (os.time() - (LastQuestDirectFallback or 0)) < 20 then
                    SetTask("MainTask", "Level Farming | " .. mobName .. " | Direct Farm (Retry Quest)")
                    CombatController.Attack(mobName)
                    return
                end
                if (QuestClaimFailCount or 0) >= 3 then
                    QuestClaimFailCount = 0
                    J:RefreshQuest()
                    mobName, npcCFrame, questId, questNum, questMobDisplay = J:GetCurrentQuest()
                    if not mobName then return end
                end

                local candidates = J:FindCandidateQuestNpcs(npcCFrame, mobName)
                local failIdx = (QuestClaimFailCount or 0) + 1
                local chosenNpcCF = candidates[math.min(failIdx, #candidates)] or npcCFrame

                if chosenNpcCF then
                    -- Lần thử 2: xóa quest ẩn (nếu có) trước khi nhận lại
                    if (QuestClaimFailCount or 0) == 1 then
                        J.AbandonQuest()
                        task.wait(0.25)
                    end
                    local okClaim = ClaimQuestAt(
                        questId,
                        questNum,
                        chosenNpcCF,
                        J.CurrentNpcName,
                        mobName,
                        "Level Farming | " .. mobName .. " | Claiming Quest"
                    )
                    if okClaim then
                        LevelFarmTTL = 0
                        HadActiveQuest = true
                        QuestClaimFailCount = 0
                        J.CurrentNpc = chosenNpcCF
                    else
                        QuestClaimFailCount = (QuestClaimFailCount or 0) + 1
                        if QuestClaimFailCount >= 3 then
                            LastQuestDirectFallback = os.time()
                            SetTask("MainTask", "Level Farming | " .. mobName .. " | Quest Rejected -> Direct Farm")
                            CombatController.Attack(mobName)
                        end
                        return
                    end
                else
                    SetTask("MainTask", "Level Farming | " .. mobName .. " | Direct Farm")
                    CombatController.Attack(mobName)
                    return
                end
            end
            SetTask('MainTask', 'Level Farming | ' .. mobName .. " | Defeating Enemies")
            local batchStart = os.time()
            while IsCurrentRun() and GetCurrentClaimQuest() and not ShouldFarmTyrant() and not IsMaxLevelAndGodhumanDone() and (os.time() - batchStart) < 45 do
                CombatController.Attack(mobName)
                task.wait(0.03)
            end
        end
    end)
    FunctionsHandler.LocalPlayerController:RegisterMethod("EquipTool", function(h)
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        local equipped = char:FindFirstChildOfClass("Tool")
        if equipped and (equipped.Name == tostring(h) or equipped.ToolTip == h) then return end
        for _, X in LocalPlayer.Backpack:GetChildren() do
            if X:IsA('Tool') and X.Name ~= "Tool" and (X.Name == tostring(h) or X.ToolTip == h) then
                pcall(function() hum:EquipTool(X) end)
                return
            end
        end
    end)
    FunctionsHandler.LocalPlayerController:RegisterMethod('ToggleAbilities', function(h, X)
        if h == 'Buso' then
            if LocalPlayer:HasTag('Buso') and not X or X then Remotes.CommF_:InvokeServer('Buso') end
        elseif h == "Observation" then
        end
    end)
    FunctionsHandler.LocalPlayerController:RegisterMethod('ConfigurationAbilitiesToggle', function()
        FunctionsHandler.LocalPlayerController.Methods.ToggleAbilities:Call('Buso', SCRIPT_CONFIG.BUSO)
        FunctionsHandler.LocalPlayerController.Methods.ToggleAbilities:Call('Observation', SCRIPT_CONFIG.OBSERVATION)
    end)
    MeleeLastCursor = 1
    FirstCall = true
    CanPurchase = {}
    CanPurchaseCheckedAt = {}
    LastMeleeCtrlCheck = 0
    FunctionsHandler.MeleesController:RegisterMethod('Start', function()
        if not Config.Items.AutoFullyMelees then
            SetTask("SubTask", "Auto Melee Disabled")
            return
        end
        if not FirstCall and (os.time() - LastMeleeCtrlCheck) < 5 then return end
        LastMeleeCtrlCheck = os.time()

        local curMeleeName = ScriptStorage.CurrentMeleeData and ScriptStorage.CurrentMeleeData.Name
        local curMeleeLv = curMeleeName and ScriptStorage.Melees[curMeleeName]
        local subTaskUpdated = false

        for h, X in MeleesTable do
            Data = MeleePrices[X]
            if not Data then break end
            local w = CanPurchase[X]
            if w == nil or (w == false and (os.time() - (CanPurchaseCheckedAt[X] or 0)) > 30) then
                local okBuy, res = pcall(Data.Buy, 1)
                CanPurchase[X] = okBuy and (res == true or res == 1) or false
                CanPurchaseCheckedAt[X] = os.time()
            end
            w = CanPurchase[X]
            if X == "Dragon Talon" then
                IsFireEssenceGave = (function()
                    if IsFireEssenceGave ~= nil then return IsFireEssenceGave end
                    local okD, D = pcall(function() return Remotes.CommF_:InvokeServer('BuyDragonTalon', true) end)
                    return okD and typeof(D) ~= 'string' and true or false
                end)()
                if not IsFireEssenceGave then
                    SetTask("SubTask", "Waiting Fire Essence For Dragon Talon" .. (curMeleeName and (" | Using: " .. curMeleeName .. " (" .. tostring(curMeleeLv or 0) .. ")") or ""))
                    subTaskUpdated = true
                    break
                end
            end
            if X == 'Godhuman' and not GodHumanFlag then
                if (ScriptStorage.Melees['Dragon Talon'] or 0) >= 400
                    and (ScriptStorage.Melees['Electric Claw'] or 0) >= 400
                    and (ScriptStorage.Melees['Sharkman Karate'] or 0) >= 400
                    and (ScriptStorage.Melees['Death Step'] or 0) >= 400
                    and (ScriptStorage.Melees['Superhuman'] or 0) >= 400
                    and (ScriptStorage.PlayerData.Beli or 0) >= 5000000
                    and (ScriptStorage.PlayerData.Fragments or 0) >= 5000 then
                    if not ScriptStorage.Melees.Godhuman then
                        SetTask("SubTask", "Unlocking Godhuman...")
                        subTaskUpdated = true
                        pcall(function()
                            Remotes.CommF_:InvokeServer("BuyGodhuman", true)
                            Remotes.CommF_:InvokeServer('BuyGodhuman')
                        end)
                        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Melee')
                        if not ScriptStorage.Melees.Godhuman then
                            GodHumanFlag = true
                            SetTask("SubTask", "Farming Materials For Godhuman")
                            return
                        end
                    end
                end
            end
            if not ScriptStorage.Melees[X] or (ScriptStorage.Melees[X] or 0) < Data.NextLevelRequirement then
                local D = GetMeleeIdByName(X)
                local y = ScriptStorage.PlayerData
                local L = true
                if not D then return end
                MSet = false
                if not w then
                    for currencyName, cost in Data.Price do
                        if (y[currencyName] or 0) < cost then
                            L = false
                            if not ScriptStorage.Melees[X] then
                                MSet = true
                                SetTask('SubTask', "Need " .. currencyName .. " (" .. tostring(y[currencyName] or 0) .. " / " .. tostring(cost) .. ") For " .. X)
                                subTaskUpdated = true
                            end
                            if not FirstCall then return end
                        end
                    end
                end
                if not MSet and ScriptStorage.Melees[X] and ScriptStorage.Melees[X] < Data.NextLevelRequirement then
                    SetTask('SubTask', "Mastery " .. X .. ' (' .. tostring(ScriptStorage.Melees[X]) .. ' / ' .. tostring(Data.NextLevelRequirement) .. ")")
                    subTaskUpdated = true
                    if not ScriptStorage.Tools[X] then
                        pcall(Data.Buy)
                    end
                    return
                end
                if not FirstCall then
                    if L and Data.Requirements() and not ScriptStorage.Tools[X] then
                        if X == "Dragon Talon" and not IsFireEssenceGave then
                            return SetTask("SubTask", 'Waiting Fire Essence For Dragon Talon')
                        end
                        SetTask("SubTask", "Switching / Buying Melee: " .. X)
                        subTaskUpdated = true
                        pcall(Data.Buy)
                        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Melee')
                        if not ScriptStorage.Tools[X] then
                            task.wait(0.2)
                            if not ScriptStorage.Tools[X] then
                                if (X == 'Death Step' or X == "Sharkman Karate") and SeaIndex ~= 2 then
                                    alert("Go Back To Second Sea", "Water Key / Library Key")
                                    Remotes.CommF_:InvokeServer("TravelDressrosa")
                                end
                            else
                                MeleeLastCursor = h + 1
                                return
                            end
                        else
                            MeleeLastCursor = h + 1
                            return
                        end
                    end
                end
            end
        end
        if FirstCall then
            FirstCall = false
        end
        if HasGodhuman() then
            if not ScriptStorage.Tools["Godhuman"] then
                pcall(function()
                    Remotes.CommF_:InvokeServer("BuyGodhuman")
                end)
            end
            if ShouldFarmTyrant() then
                SetTask("SubTask", "Godhuman Ready | Farming Tyrant (Frags: " .. tostring(ScriptStorage.PlayerData.Fragments or 0) .. ")")
            elseif (ScriptStorage.Melees.Godhuman or 0) >= 350 then
                SetTask("SubTask", "Godhuman Completed (" .. tostring(ScriptStorage.Melees.Godhuman) .. " Mastery)")
            else
                SetTask("SubTask", "Godhuman Mastery (" .. tostring(ScriptStorage.Melees.Godhuman or 0) .. " / 350)")
            end
            subTaskUpdated = true
        end
        if not subTaskUpdated then
            if curMeleeName then
                SetTask("SubTask", "Equipped: " .. tostring(curMeleeName) .. " (Mastery " .. tostring(curMeleeLv or 0) .. ")")
            else
                SetTask("SubTask", "Checking Melees Progress...")
            end
        end
    end)
    FunctionsHandler.SecondSeaPuzzle:RegisterMethod('Refresh', function()
        if (ScriptStorage.PlayerData.Level or 0) < 700 or SeaIndex ~= 1 then return end
        if FunctionsHandler.SecondSeaPuzzle:Get('IsCompleted') then return end
        local lastCheck = FunctionsHandler.SecondSeaPuzzle:Get('LastestRefreshSenque') or 0
        if os.time() - lastCheck < 5 then return FunctionsHandler.SecondSeaPuzzle:Get("CurrentProgressLevel") end
        local okQ, k = pcall(function() return Remotes.CommF_:InvokeServer('DressrosaQuestProgress') end)
        if not okQ or type(k) ~= "table" then return end
        local Result = nil
        if not k.TalkedDetective then Result = 1
        elseif not k.KilledIceBoss then
            Result = 2
        else
            FunctionsHandler.SecondSeaPuzzle:Set("IsCompleted", true)
        end
        FunctionsHandler.SecondSeaPuzzle:Set("CurrentProgressLevel", Result)
        FunctionsHandler.SecondSeaPuzzle:Set('LastestRefreshSenque', os.time())
        return Result
    end)
    FunctionsHandler.SecondSeaPuzzle:RegisterMethod("Start", function()
        local k, h = FunctionsHandler.SecondSeaPuzzle:Get('CurrentProgressLevel'), FunctionsHandler.SecondSeaPuzzle:Get('LastestRefreshSenque')
        FunctionsHandler.SecondSeaPuzzle:Set('CurrentProgressLevel', nil)
        if not k then
            FunctionsHandler.SecondSeaPuzzle.Methods.Refresh:Call()
            return FunctionsHandler.SecondSeaPuzzle.Methods.Start:Call()
        elseif k == 1 then
            SetTask('MainTask', "Auto Second Sea - Talk To Detective")
            Remotes.CommF_:InvokeServer('DressrosaQuestProgress', 'Detective')
            Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
            task.wait(1)
            Remotes.CommF_:InvokeServer('DressrosaQuestProgress', 'UseKey')
        elseif k == 2 then
            Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
            Remotes.CommF_:InvokeServer('DressrosaQuestProgress', 'Detective')
            task.wait(1)
            Remotes.CommF_:InvokeServer('DressrosaQuestProgress', 'UseKey')
            SetTask("MainTask", "Auto Second Sea - Defeating Ice Admiral")
            CombatController.Attack("Ice Admiral")
            Remotes.CommF_:InvokeServer('TravelDressrosa')
        end
    end)
    FunctionsHandler.ColosseumPuzzle:RegisterMethod("Refresh", function()
        if SeaIndex ~= 2 then return end
        if (ScriptStorage.PlayerData.Level or 0) < 850 or ScriptStorage.Backpack['Warrior Helmet'] then return end
        local lastCheck = FunctionsHandler.ColosseumPuzzle:Get("LastestRefreshSenque") or 0
        if os.time() - lastCheck < 5 then return FunctionsHandler.ColosseumPuzzle:Get("CurrentProgressLevel") end
        local okQ, k = pcall(function() return Remotes.CommF_:InvokeServer("BartiloQuestProgress") end)
        if not okQ or type(k) ~= "table" then return end
        local Result = nil
        if not k.KilledBandits then Result = 1
        elseif not k.KilledSpring then
            if ScriptStorage.Enemies.Jeremy then Result = 2 end
        elseif not k.DidPlates then Result = 3 end
        FunctionsHandler.ColosseumPuzzle:Set("CurrentProgressLevel", Result)
        FunctionsHandler.ColosseumPuzzle:Set("LastestRefreshSenque", os.time())
        return Result
    end)
    FunctionsHandler.ColosseumPuzzle:RegisterMethod('Start', function()
        local k, h = FunctionsHandler.ColosseumPuzzle:Get("CurrentProgressLevel"), FunctionsHandler.ColosseumPuzzle:Get("LastestRefreshSenque")
        FunctionsHandler.ColosseumPuzzle:Set("CurrentProgressLevel", nil)
        print("Progress", k)
        if not k then
            FunctionsHandler.ColosseumPuzzle.Methods.Refresh:Call()
            return FunctionsHandler.ColosseumPuzzle.Methods.Start:Call()
        elseif k == 1 then
            SetTask("MainTask", 'Auto Bartilo Quest - Defeating 50x Swan Pirate')
            local h, X = J:GetCurrentClaimQuest()
            if h then
                if not string.find(tostring(X or ""), '50', 1, true) then
                    J.AbandonQuest()
                    task.wait(0.2)
                else
                    CombatController.Attack("Swan Pirate")
                end
            else
                ClaimQuestAt('BartiloQuest', 1, CFrame.new(-456, 73, 299), "Bartilo", "Swan Pirate", "Auto Bartilo Quest - Claiming Quest")
            end
        elseif k == 2 then
            SetTask('MainTask', "Auto Bartilo Quest - Defeating Jeremy")
            CombatController.Attack("Jeremy")
        elseif k == 3 then
            SetTask("MainTask", 'Auto Bartilo Quest - Doing Puzzle')
            if CaculateDistance(CFrame.new(-1837.46155, 44.2921753, 1656.1987, 0.999881566, -1.03885048e-22, -0.0153914848, 1.07805858e-22, 1, 2.53909284e-22, 0.0153914848, -2.55538502e-22, 0.999881566)) > 10 then
                alert("tween to")
                TweenController.Create(CFrame.new(-1837.46155, 44.2921753, 1656.1987, 0.999881566, -1.03885048e-22, -0.0153914848, 1.07805858e-22, 1, 2.53909284e-22, 0.0153914848, -2.55538502e-22, 0.999881566))
            else
                LocalPlayer = game.Players.LocalPlayer
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1836.0, 11, 1714)
                alert("1")
                task.wait(.5)
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1850.49329, 13.1789551, 1750.89685)
                alert('2')
                task.wait(1)
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1858.87305, 19.3777466, 1712.01807)
                alert("3")
                task.wait(1)
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1803.94324, 16.5789185, 1750.89685)
                task.wait(1)
                alert("4")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1858.55835, 16.8604317, 1724.79541)
                task.wait(1)
                alert('5')
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1869.54224, 15.987854, 1681.00659)
                task.wait(1)
                alert("6")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1800.0979, 16.4978027, 1684.52368)
                task.wait(1)
                alert("7")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1819.26343, 14.795166, 1717.90625)
                task.wait(1)
                alert("8")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1813.51843, 14.8604736, 1724.79541)
            end
        end
    end)
    FunctionsHandler.BossesTask:RegisterMethod("Refresh", function()
        if IsMaxLevelAndGodhumanDone() or HasGodhuman() then return end
        if ScriptStorage.Tools["Special Microchip"]
            or ScriptStorage.Tools["Fire Essence"] then
            return
        end
        local k
        for _, h in BossesOrder do
            local X = BossesOrderLevel[h]
            if X and ScriptStorage.PlayerData.Level >= X then
                local enemy = ScriptStorage.Enemies[h]
                if enemy and enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then k = enemy end
            end
        end
        if k and (CaculateDistance(k.HumanoidRootPart.CFrame) < (SeaIndex == 2 and 3000 or 5000) or BossesOrderWL[tostring(k)] or ScriptStorage.PlayerData.Level >= MaxLevel) then
            return k
        end
    end)
    FunctionsHandler.BossesTask:RegisterMethod('Start', function(k)
        if k then
            SetTask("MainTask", "Auto Farm Boss - Defeating " .. k.Name)
            CombatController.Attack(tostring(k), nil, nil, function() SpecialItems = nil end)
            SpecialItems = nil
        end
    end)
    FunctionsHandler.RaidController:RegisterMethod('RefreshRaidType', function()
        local raidsMod = safeRequire(game.ReplicatedStorage:FindFirstChild('Raids')); for _, k in (raidsMod and raidsMod.raids or {}) do
            if string.find(ScriptStorage.PlayerData.DevilFruit, k) then
                FunctionsHandler.RaidController:Set('CurrentChip', k)
                return
            end
        end
        FunctionsHandler.RaidController:Set('CurrentChip', 'Flame')
    end)
    FunctionsHandler.RaidController:RegisterMethod('GetRaidableFruit', function()
        for _, k in ScriptStorage.Backpack do
            if string.find(FruitIdToName(k.Name), " Fruit") then
                if k.Value and k.Value < 1000000 then return k end
            end
        end
    end)
    FunctionsHandler.RaidController:RegisterMethod("GetCurrentRaidIsland", function()
        PlayerPosition = LocalPlayer.Character.HumanoidRootPart.CFrame
        IslandsList = {{}, {}, {}, {}, {}}
        for _, k in workspace['_WorldOrigin'].Locations:GetChildren() do
            if string.find(k.Name, 'Island ') and CaculateDistance(k.Position, Vector3.new(0, 0, 0)) > 7000 then
                (function()
                    local h = string.gsub(k.Name, "Island ", "")
                    local X = tonumber(h)
                    table.insert(IslandsList[X], k)
                end)()
            end
        end
        do
            for k = 5, 1, -1.0 do
                for _, h in IslandsList[k] do if CaculateDistance(h.Position) < 2000 then return h end end
            end
        end
    end)
    function CheckSpecialMicrochip()
        for _, children in {LocalPlayer.Character:GetChildren(), LocalPlayer.Backpack:GetChildren()} do
            for _, item in children do
                if item.Name == "Special Microchip" then
                    return item
                end
            end
        end
    end
    FunctionsHandler.RaidController:RegisterMethod("Refresh", function()
        if IsMaxLevelAndGodhumanDone() or HasGodhuman() then return end
        local k = ScriptStorage.PlayerData.Level
        local h = ScriptStorage.PlayerData.Fragments
        if k < 1300 or SeaIndex == 1 then return end
        if k < 1500 and h >= 2000 then return end
        if h >= 5000 then return end
        local fruit = FunctionsHandler.RaidController.Methods.GetRaidableFruit:Call()
        if fruit then FunctionsHandler.RaidController:Set("CurrentProgressLevel", fruit) end
        return fruit or FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call() or CheckSpecialMicrochip()
    end)
    FunctionsHandler.RaidController:RegisterMethod("Start", function()
        if not FunctionsHandler.RaidController:Get('CurrentChip') then FunctionsHandler.RaidController.Methods.RefreshRaidType:Call() end
        local k = FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call()
        RefreshInventory()
        FunctionsHandler.RaidController:Set("CurrentProgressLevel", nil)
        if not k then
            SetTask('MainTask', 'Auto Raid - Buying Chip - ' .. FunctionsHandler.RaidController:Get("CurrentChip"))
            if not ScriptStorage.Tools['Special Microchip'] then
                local h = FunctionsHandler.RaidController.Methods.GetRaidableFruit:Call()
                table.insert(ScriptStorage.IgnoreStoreFruits, h.Name)
                alert('Load Fruit', h.Name)
                Remotes.CommF_:InvokeServer('LoadFruit', h.Name)
                Remotes.CommF_:InvokeServer("RaidsNpc", 'Select', FunctionsHandler.RaidController:Get('CurrentChip'))
                task.wait(2)
            end
            local h = ({nil, 'CircleIsland', "Boat Castle"})[SeaIndex]
            if not ScriptStorage.Map[h] then
                task.wait(1)
                game.Players.LocalPlayer:Kick("Rejoining...")
            end
            if not ScriptStorage.Map[h]:FindFirstChild('RaidSummon2') then
                task.wait(1)
                TweenController.Create(ScriptStorage.Map[h]:GetModelCFrame())
            end
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Special Microchip')
            fireclickdetector((ScriptStorage.Map[h] or workspace.Map:FindFirstChild(h) or workspace:FindFirstChild(h)).RaidSummon2.Button.Main.ClickDetector)
            local h = os.time()
            SetTask("MainTask", "Auto Raid - Waiting Until Raid Is Started")
            repeat task.wait() until os.time() - (LastRaidAlert2 or 0) < 20 or os.time() - h > 30
            TweenController.Create(LocalPlayer.Character.HumanoidRootPart.CFrame)
            repeat task.wait() until os.time() - (LastRaidAlert or 0) < 20 or os.time() - h > 30
            alert('cac', "Tween Paused")
            task.wait(.5)
            if os.time() - h > 30 then
                game.Players.LocalPlayer:Kick("Rejoining...")
                SetTask('MainTask', "Auto Raid - Raid Is Not Stared?")
                Report('[ Raid Error ] Time Limit Reached')
            end
            LastRaidAlert = 0
        else
            SetTask('MainTask', "Auto Raid - " .. k.Name .. " / 5")
            local h = false
            for _, X in GetMonAsSortedRange() do
                local w = os.time()
                while X and X:FindFirstChild("HumanoidRootPart") and X.Humanoid.Health > 0 and CaculateDistance(X.HumanoidRootPart.Position) < 1000 and os.time() - w < 60 and task.wait(.05) do
                    h = true
                    if string.find(X.Name, "Master") then
                        CombatController.Attack(X.Name)
                    else
                        pcall(sethiddenproperty, LocalPlayer, 'SimulationRadius', math.huge)
                        pcall(function()
                            X.HumanoidRootPart.CanCollide = false
                            X.Humanoid.Health = 0
                            X:BreakJoints()
                        end)
                    end
                end
            end
            if not h then TweenController.Create(k.Position + Vector3.new(0, 100, 0)) end
        end
    end)
    FunctionsHandler.UtillyItemsActivitation:RegisterMethod('Refresh', function()
        if IsMaxLevelAndGodhumanDone() or HasGodhuman() then return end
        if os.time() - timeee < 20 then return end
        if not SpecialItems then
            SpecialItems = {}
            local removeBosses = {}
            -- Library Key (Awakened Ice Admiral -> Death Step)
            if SeaIndex == 2 and HasPhoeyuDoor() then
                table.insert(SpecialItems, 'Library Key')
            else
                table.insert(removeBosses, 'Awakened Ice Admiral')
            end
            -- Water Key (Tide Keeper -> Sharkman Karate)
            local sharkRes = not ScriptStorage.Melees['Sharkman Karate'] and Remotes.CommF_:InvokeServer("BuySharkmanKarate", true)
            SharkmanPassed = typeof(sharkRes) == 'string'
            if typeof(sharkRes) == "string" then
                table.insert(SpecialItems, 'Water Key')
            else
                TidePassed = true
                table.insert(removeBosses, 'Tide Keeper')
            end
            -- Lọc lại danh sách Boss chỉ giữ boss còn cần cho Godhuman / Sea 3
            local nextBosses = {}
            for _, bossName in ipairs({"Awakened Ice Admiral", "Tide Keeper"}) do
                if not table.find(removeBosses, bossName) then
                    table.insert(nextBosses, bossName)
                end
            end
            BossesOrder = nextBosses
            -- Don Swan (cần thiết để mở Sea 3)
            if FunctionsHandler.Trevor:Get("IsCompleted") and not Storage:Get('SwanDefeated') then
                BossesOrderLevel["Don Swan"] = 1100
                table.insert(BossesOrder, 'Don Swan')
                if SeaIndex == 2 and ScriptStorage.PlayerData.Level >= 1500 and not ScriptStorage.Enemies['Don Swan'] then
                    alert("Don Swan", 'Hopping for don swan')
                    Hop()
                end
            end
        end
        for _, k in SpecialItems do
            if ScriptStorage.Tools[k] then
                FunctionsHandler.UtillyItemsActivitation:Set('CurrentProgressLevel', k)
                return k
            end
        end
        -- Quest Electric Claw ở Sea 3
        if SeaIndex == 3
            and (ScriptStorage.Melees["Death Step"] or 0) >= 400
            and (ScriptStorage.Melees["Sharkman Karate"] or 0) >= 400
            and (ScriptStorage.Melees.Superhuman or 0) >= 400
            and ScriptStorage.PlayerData.Beli >= 3000000
            and ScriptStorage.PlayerData.Fragments >= 5000
            and not ScriptStorage.Melees['Electric Claw'] then
            FunctionsHandler.UtillyItemsActivitation:Set('CurrentProgressLevel', "Previous Hero")
            return 'Previous Hero'
        end
        -- Fire Essence -> Uzoth (Dragon Talon)
        if ScriptStorage.Tools['Fire Essence'] then
            FunctionsHandler.UtillyItemsActivitation:Set('CurrentProgressLevel', "Uzoth")
            return 'Uzoth'
        end
    end)
    FunctionsHandler.UtillyItemsActivitation:RegisterMethod('Start', function()
        local k = FunctionsHandler.UtillyItemsActivitation:Get("CurrentProgressLevel")
        FunctionsHandler.UtillyItemsActivitation:Set("CurrentProgressLevel", nil)
        if k == 'Water Key' then
            SetTask("MainTask", "Utility | Using Water Key (Sharkman Karate)")
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Water Key")
            Remotes.CommF_:InvokeServer("BuySharkmanKarate", true)
            Remotes.CommF_:InvokeServer("BuySharkmanKarate")
            SpecialItems = nil
        elseif k == "Library Key" then
            SetTask("MainTask", "Utility | Opening Library Door (Death Step)")
            Remotes.CommF_:InvokeServer("OpenLibrary")
            local map = Services.Workspace:FindFirstChild("Map")
            local ice = map and map:FindFirstChild("IceCastle")
            local hall = ice and ice:FindFirstChild("Hall")
            local lib = hall and hall:FindFirstChild("LibraryDoor")
            local door = lib and lib:FindFirstChild("PhoeyuDoor")
            if door then door:Destroy() end
            SpecialItems = nil
        elseif k == 'Previous Hero' then
            SetTask("MainTask", "Electric Claw Quest | Racing To Mansion")
            Remotes.CommF_:InvokeServer('BuyElectricClaw', "Start")
            task.wait(3)
            local startEC = os.time()
            repeat
                task.wait(0.1)
                TweenController.Create(CFrame.new(-12548.0, 332.378 + math.random(-2.0, 2), -7617.0))
            until CaculateDistance(CFrame.new(-12548.0, 332.378, -7617.0)) < 30 or not IsCurrentRun() or (os.time() - startEC) > 40
            Data = MeleePrices["Electric Claw"]
            Data.Buy(1)
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Melee')
        elseif k == "Uzoth" then
            SetTask("MainTask", "Utility | Submitting Fire Essence (Dragon Talon)")
            Remotes.CommF_:InvokeServer("BuyDragonTalon", true)
            Remotes.CommF_:InvokeServer('BuyDragonTalon')
            IsFireEssenceGave = true
            Report("Fire Essence Used")
        end
    end)
    FunctionsHandler.Trevor:RegisterMethod('GetFruit', function()
        for _, k in ScriptStorage.Backpack do
            if string.find(FruitIdToName(k.Name), " Fruit") then
                if k.Value and k.Value > 1000000 and k.Value < 2500000 then return k end
            end
        end
    end)
    FunctionsHandler.Trevor:RegisterMethod('Refresh', function()
        if FunctionsHandler.Trevor:Get('IsCompleted') or os.time() - timeee < 1 then return end
        if (ScriptStorage.PlayerData.Level or 0) < 1100 or SeaIndex ~= 2 then return end
        if TrevorDebounce and os.time() - TrevorDebounce < 10 then return end
        TrevorDebounce = os.time()
        local k = FunctionsHandler.Trevor.Methods.GetFruit:Call()
        if k then FunctionsHandler.Trevor:Set('Fruit', k) end
        if not FunctionsHandler.Trevor:Get('IsCompleted') then
            local okT, resT = pcall(function() return Remotes.CommF_:InvokeServer("TalkTrevor", "1") end)
            if okT then
                FunctionsHandler.Trevor:Set('IsCompleted', resT == 0)
            end
        end
        return not FunctionsHandler.Trevor:Get("IsCompleted") and k
    end)
    FunctionsHandler.Trevor:RegisterMethod("Start", function()
        SetTask("MainTask", "Trevor Quest | Giving Fruit For Swan Access")
        local k = FunctionsHandler.Trevor:Get("Fruit")
        FunctionsHandler.Trevor:Set('Fruit', nil)
        if not k then return end
        table.insert(ScriptStorage.IgnoreStoreFruits, k.Name)
        Remotes.CommF_:InvokeServer('LoadFruit', k.Name)
        task.wait()
        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(FruitIdToName(k.Name))
        Remotes.CommF_:InvokeServer('TalkTrevor', '1')
        Remotes.CommF_:InvokeServer('TalkTrevor', "2")
        Remotes.CommF_:InvokeServer("TalkTrevor", "3")
        task.wait(1)
        FunctionsHandler.Trevor:Set('IsCompleted', true)
    end)
    FunctionsHandler.ThirdSeaPuzzle:RegisterMethod("Refresh", function()
        if ScriptStorage.PlayerData.Level < 1500 or SeaIndex ~= 2 then return end
        if nil == FunctionsHandler.ThirdSeaPuzzle:Get('State') then
            ZQuestProgress = Remotes.CommF_:InvokeServer("ZQuestProgress", 'Check')
            print('ZQuestProgress', ZQuestProgress)
            FunctionsHandler.ThirdSeaPuzzle:Set("State", ZQuestProgress == 0)
        end
        return FunctionsHandler.ThirdSeaPuzzle:Get('State')
    end)
    FunctionsHandler.ThirdSeaPuzzle:RegisterMethod('Start', function()
        local k = FunctionsHandler.ThirdSeaPuzzle:Get("State")
        FunctionsHandler.ThirdSeaPuzzle:Set("CurrentProgressLevel", nil)
        if k then
            SetTask("MainTask", "Third Sea Puzzle | Starting rip_indra Fight")
            local beginT = os.time()
            repeat
                task.wait(1)
                pcall(function() Remotes.CommF_:InvokeServer("ZQuestProgress", "Begin") end)
            until CaculateDistance(Vector3.new(0, 0, 0)) > 20000 or not IsCurrentRun() or (os.time() - beginT) > 15
            if CaculateDistance(Vector3.new(0, 0, 0)) <= 20000 then
                FunctionsHandler.ThirdSeaPuzzle:Set("State", false)
                return
            end
            SetTask("MainTask", "Third Sea Puzzle | Defeating rip_indra")
            task.spawn(function()
                task.wait(30)
                if IsCurrentRun() then LocalPlayer:Kick() end
            end)
            while task.wait(0.1) and IsCurrentRun() do
                CombatController.Attack("rip_indra")
            end
        end
    end)
    do
        local TyrantTikiMobs = {
            "Skull Slayer",
            "Serpent Hunter",
            "Isle Champion",
            "Sun-kissed Warrior",
            "Sun-Kissed Warrior",
            "Island Boy",
            "Isle Outlaw",
        }
        local TikiMobLookup = {}
        for _, n in ipairs(TyrantTikiMobs) do TikiMobLookup[n] = true end
        local TikiOutpostFallbackCF = CFrame.new(-16218, 9, 445)
        local TikiMobRegionCursor = 1
        local LastPotBreakAttempt = 0
        local CachedLitEyes = 0
        local CachedShrineCF = nil
        local LastEyeScanTick = 0
        local CachedTikiPoints = nil

        local function FindTyrantBoss()
            for _, container in ipairs({Services.Workspace.Enemies, game.ReplicatedStorage}) do
                for _, obj in ipairs(container:GetChildren()) do
                    if string.find(obj.Name, "Tyrant of the Skies", 1, true) then
                        local hum = obj:FindFirstChild("Humanoid")
                        local hrp = obj:FindFirstChild("HumanoidRootPart")
                        if hrp and (not hum or hum.Health > 0) then
                            return obj
                        end
                    end
                end
            end
            return nil
        end

        local function GetTikiOutpostModel()
            local mapFolder = Services.Workspace:FindFirstChild("Map")
            if not mapFolder then return nil end
            return mapFolder:FindFirstChild("TikiOutpost") or mapFolder:FindFirstChild("Tiki Outpost")
        end

        local function CountLitTyrantEyes(forceScan)
            if not forceScan and (tick() - LastEyeScanTick) < 2.5 then
                return CachedLitEyes, CachedShrineCF
            end
            LastEyeScanTick = tick()
            local tiki = GetTikiOutpostModel()
            if not tiki then
                CachedLitEyes = 0
                return 0, CachedShrineCF
            end
            local lit = 0
            local shrineCF = CachedShrineCF
            pcall(function()
                for _, desc in ipairs(tiki:GetDescendants()) do
                    if desc:IsA("BasePart") then
                        local n = desc.Name:lower()
                        if string.find(n, "eye", 1, true) then
                            shrineCF = shrineCF or desc.CFrame
                            local isRedGlow = (desc.Material == Enum.Material.Neon)
                                or (desc.Color.R > 0.65 and desc.Color.G < 0.35 and desc.Color.B < 0.35)
                            local hasLight = false
                            for _, child in ipairs(desc:GetChildren()) do
                                if (child:IsA("PointLight") or child:IsA("SurfaceLight") or child:IsA("ParticleEmitter")) and child.Enabled then
                                    hasLight = true
                                    break
                                end
                            end
                            if desc.Transparency < 0.8 and (isRedGlow or hasLight) then
                                lit = lit + 1
                            end
                        end
                    end
                end
            end)
            CachedLitEyes = math.min(lit, 4)
            CachedShrineCF = shrineCF
            return CachedLitEyes, CachedShrineCF
        end

        local function FindBreakableTyrantPots()
            local tiki = GetTikiOutpostModel()
            local pots = {}
            if not tiki then return pots end
            pcall(function()
                for _, desc in ipairs(tiki:GetDescendants()) do
                    local n = desc.Name:lower()
                    if string.find(n, "pot", 1, true) or string.find(n, "vase", 1, true) or string.find(n, "jar", 1, true) then
                        if desc:IsA("Model") then
                            local part = desc.PrimaryPart or desc:FindFirstChildWhichIsA("BasePart")
                            if part and part.Transparency < 0.9 then
                                table.insert(pots, {obj = desc, cf = part.CFrame})
                            end
                        elseif desc:IsA("BasePart") and desc.Transparency < 0.9 then
                            local parentName = desc.Parent and desc.Parent.Name:lower() or ""
                            if not (string.find(parentName, "pot", 1, true) or string.find(parentName, "vase", 1, true)) then
                                table.insert(pots, {obj = desc, cf = desc.CFrame})
                            end
                        end
                    end
                end
            end)
            return pots
        end

        local function BreakTyrantPots(shrineCF)
            local pots = FindBreakableTyrantPots()
            if #pots == 0 then
                if shrineCF then
                    local startT = os.time()
                    while CaculateDistance(shrineCF) > 18 and not _G.Stop and (os.time() - startT) < 12 do
                        TweenController.Create(shrineCF + Vector3.new(0, 6, 0))
                        task.wait(0.08)
                    end
                    FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Melee")
                    for _, key in ipairs({"Z", "X"}) do
                        pcall(SendKey, key, 0.2)
                        task.wait(0.2)
                    end
                end
                return
            end
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Melee")
            for _, potData in ipairs(pots) do
                if _G.Stop or FindTyrantBoss() then return end
                if potData.obj and potData.obj.Parent then
                    local travelStart = os.time()
                    while CaculateDistance(potData.cf) > 12 and not _G.Stop and (os.time() - travelStart) < 8 do
                        TweenController.Create(potData.cf + Vector3.new(0, 4, 0))
                        task.wait(0.08)
                    end
                    pcall(function()
                        local cd = potData.obj:FindFirstChildWhichIsA("ClickDetector", true)
                        if cd and fireclickdetector then fireclickdetector(cd) end
                        local pp = potData.obj:FindFirstChildWhichIsA("ProximityPrompt", true)
                        if pp and fireproximityprompt then fireproximityprompt(pp) end
                    end)
                    W:Attack()
                    pcall(function()
                        Services.VirtualUser:CaptureController()
                        Services.VirtualUser:ClickButton1(Vector2.new(0, 0))
                    end)
                    task.wait(0.15)
                end
            end
        end

        local function GetTikiPoints()
            if CachedTikiPoints and #CachedTikiPoints > 0 then
                return CachedTikiPoints
            end
            local pts = {}
            for _, mobName in ipairs(TyrantTikiMobs) do
                local regions = ScriptStorage.MobRegions[mobName]
                if regions then
                    for _, cf in ipairs(regions) do
                        table.insert(pts, cf)
                    end
                end
            end
            if #pts == 0 then
                local tiki = GetTikiOutpostModel()
                if tiki then
                    local okP, cf = pcall(function() return tiki:GetPivot() end)
                    if okP and cf then table.insert(pts, cf) end
                end
                if #pts == 0 then table.insert(pts, TikiOutpostFallbackCF) end
            end
            CachedTikiPoints = pts
            return pts
        end

        FunctionsHandler.TyrantFarm:RegisterMethod("Refresh", function()
            return ShouldFarmTyrant()
        end)

        FunctionsHandler.TyrantFarm:RegisterMethod("Start", function()
            if not ShouldFarmTyrant() then return end
            local frags = ScriptStorage.PlayerData.Fragments or 0
            SetTask("SubTask", "Godhuman Ready | Farming Tyrant (Frags: " .. tostring(frags) .. ")")

            if SeaIndex ~= 3 then
                SetTask("MainTask", "Sea Travel | Tyrant Farm | Travelling to Sea 3")
                Remotes.CommF_:InvokeServer("TravelZou")
                task.wait(3)
                return
            end

            local boss = FindTyrantBoss()
            if boss then
                SetTask("MainTask", "Tyrant Farm | Defeating " .. boss.Name .. " (+1500 Frags)")
                CombatController.Attack(boss.Name)
                return
            end

            local litEyes, shrineCF = CountLitTyrantEyes(false)
            if litEyes >= 4 and (os.time() - LastPotBreakAttempt) >= 8 then
                LastPotBreakAttempt = os.time()
                SetTask("MainTask", "Tyrant Farm | 4/4 Eyes Lit | Breaking Pots to Summon")
                BreakTyrantPots(shrineCF)
                return
            end

            local bestMob = nil
            local bestDist = math.huge
            for _, enemy in ipairs(Services.Workspace.Enemies:GetChildren()) do
                if TikiMobLookup[enemy.Name] then
                    local hum = enemy:FindFirstChild("Humanoid")
                    local hrp = enemy:FindFirstChild("HumanoidRootPart")
                    if hum and hrp and hum.Health > 0 and (enemy:GetAttribute("FailureCount") or 0) < 3 then
                        local d = CaculateDistance(hrp.CFrame)
                        if d < bestDist then
                            bestDist = d
                            bestMob = enemy
                        end
                    end
                end
            end

            if bestMob then
                SetTask("MainTask", "Tyrant Farm | " .. bestMob.Name .. " (Eyes: " .. tostring(litEyes) .. "/4)")
                CombatController.Attack(bestMob.Name)
                return
            end

            local tikiPoints = GetTikiPoints()
            if TikiMobRegionCursor > #tikiPoints then TikiMobRegionCursor = 1 end
            local targetCF = tikiPoints[TikiMobRegionCursor]
            if CaculateDistance(targetCF + Vector3.new(0, 22, 0)) < 25 then
                TikiMobRegionCursor = TikiMobRegionCursor + 1
            end

            SetTask("MainTask", "Tyrant Farm | Moving to Tiki Outpost (Eyes: " .. tostring(litEyes) .. "/4)")
            TweenController.Create(targetCF + Vector3.new(0, 22, 0))
        end)
    end
    local k = {Listeners = {}}
    getgenv().NotificationCallBack = (function(W)
        for h, X in k.Listeners do
            if string.find(string.lower(W), string.lower(h)) then X(W) end
        end
    end)
    function k:RegisterNotifyListener(W, h) k.Listeners[W] = h end
    k:RegisterNotifyListener('go!', function() LastRaidAlert = os.time() end)
    k:RegisterNotifyListener('oadi', function() LastRaidAlert2 = os.time() end)
    k:RegisterNotifyListener("level", function() AddPoint() end)
    k:RegisterNotifyListener('quest completed', function()
        J:RefreshQuest()
    end)
    k:RegisterNotifyListener("wings of wrath", function()
        alert("Tyrant", "Tyrant of the Skies has spawned!")
    end)
    function IfTableHaveIndex(k) for W in k do return true end end
    function GetServers()
        if LastServersDataPulled then
            if os.time() - LastServersDataPulled < 60 then return CachedServers end
        end
        for k = 1, 100, 1 do
            local W = game:GetService("ReplicatedStorage"):WaitForChild("__ServerBrowser"):InvokeServer(k)
            if IfTableHaveIndex(W) then
                LastServersDataPulled = os.time()
                CachedServers = W
                return W
            end
        end
    end
    task.spawn(function()
        task.wait(20)
        pcall(GetServers)
        while task.wait(180) do pcall(GetServers) end
    end)
    function Hop(k, W)
        local h = GetServers()
        local X = {}
        for w, D in h do
            table.insert(X, {JobId = w, Players = D.Count, LastUpdate = D.__LastUpdate, Region = D.Region})
        end
        print(#X, "servers received")
        for h = 1, #X do
            while task.wait() do
                local h = math.random(1, #X)
                ServerData = X[h]
                if ServerData then
                    if not k or ServerData.Players < k then
                        if not W or ServerData.Regoin == W then
                            print("Found Server:", ServerData.JobId, "Player Count:", ServerData.Players, 'Region:', ServerData.Region)
                            break
                        end
                    end
                end
            end
        end
        print('Teleporting to', ServerData.JobId)
        game:GetService("ReplicatedStorage"):WaitForChild('__ServerBrowser'):InvokeServer("teleport", ServerData.JobId)
    end
    LowHop = function(_, k)
        local k = {}
        local W = game:HttpGet('https://games.roblox.com/v1/games/' .. game.PlaceId .. '/servers/Public?sortOrder=Asc&limit=100&excludeFullGames=true')
        local h = game:GetService("HttpService"):JSONDecode(W)
        if h and h.data then
            for _, W in next, h.data do
                if type(W) == "table" and tonumber(W.playing) and tonumber(W.maxPlayers) and W.playing < 5 and W.id ~= game.JobId then
                    table.insert(k, 1, W.id)
                end
            end
        end
        if #k > 0 then
            game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, k[math.random(1, #k)], game.Players.LocalPlayer)
        else
            return alert('Serverhop', "Couldn't find a server.")
        end
    end
    Storage = {WRITE_DELAY = 2, Data = {}, Dirty = false}
    Services = {}
    setmetatable(Services, {__index = function(_, k) return game:GetService(k) end})
    LocalPlayer = game.Players.LocalPlayer
    local k = ".storage_u_" .. tostring(LocalPlayer)
    function Decode(W) return Services.HttpService:JSONDecode(W) end
    function Encode(W) return Services.HttpService:JSONEncode(W) end
    function Storage.Set(W, h, X)
        if W.Data[h] ~= X then
            W.Data[h] = X
            W.Dirty = true
        end
    end
    function Storage.Get(W, h) return W.Data[h] end
    function Storage.Save(W)
        if not W.Dirty then return end
        W.Dirty = false
        pcall(writefile, k, Encode(W.Data))
    end
    Storage.Data = {}
    pcall(function()
        if isfile and isfile(k) then
            Storage.Data = Decode(readfile(k) or '{}')
        elseif writefile then
            writefile(k, "{}")
        end
    end)
    task.spawn(function()
        while task.wait(Storage.WRITE_DELAY) do
            Storage:Save()
        end
    end)
    CreateTraceback('Initalize', "Initalizing script...")
    local k = {}
    SetTask("MainTask", 'Initializing...')
    SetTask("SubTask", 'Checking Melees...')
    function RefreshTasksData()
        if not IsCurrentRun() then return end
        local ranAny = false
        for _, W in TasksOrder do
            local h = FunctionsHandler[W]
            if not h.Initalized then
                if not k[W] then
                    print("[ Debug ] Task", W, "is not registered yet")
                    k[W] = true
                end
            else
                local refreshFn = h.Methods.Refresh
                local startFn = h.Methods.Start
                if refreshFn and startFn then
                    local okRef, res = pcall(function() return refreshFn:Call() end)
                    if not okRef then
                        warn("[Task Refresh Error]", W, res)
                    elseif res then
                        ranAny = true
                        CurrentTask = W
                        if ScriptStorage.Interface and ScriptStorage.Interface.SetText then
                            ScriptStorage.Interface.SetText('DebugLine', W)
                        end
                        local okStart, errStart = pcall(function() startFn:Call(res) end)
                        if not okStart then
                            SetTask("MainTask", "Error (" .. tostring(W) .. "): " .. tostring(errStart):sub(1, 80))
                            Report("[" .. tostring(W) .. "] " .. tostring(errStart))
                        end
                        return
                    end
                end
            end
        end
        if not ranAny then
            SetTask("MainTask", "Idle | Sea " .. tostring(SeaIndex) .. " (Lv " .. tostring(ScriptStorage.PlayerData.Level or 0) .. ")")
        end
    end
    SetText('MainTextLabel', "Starting Fast Init...")
    J:RefreshQuest()
    task.spawn(function()
        AddPoint()
        RefreshInventory()
    end)
    pcall(function()
        Remotes.CommE.OnClientEvent:Connect(function(...)
            local args = {...}
            if args[1] and string.find(tostring(args[1]), 'Item') then
                task.spawn(RefreshInventory)
            end
        end)
    end)
    pcall(function()
        a.LocalPlayer.Idled:Connect(function()
            Services.VirtualUser:CaptureController()
            Services.VirtualUser:ClickButton2(Vector2.new())
        end)
    end)
    SetText("MainTextLabel", 'Running | Sea ' .. tostring(SeaIndex) .. ' (' .. math.floor((tick() - StartTick) * 1000) .. 'ms)')
    QueueList = {}
    task.spawn(function()
        local nextRandomFruitAt = 0
        local lastStoreFruitCheck = 0
        local lastBusoCheck = 0

        local function parseGachaCooldown(msg)
            if type(msg) ~= "string" then return 300 end
            local lower = msg:lower()
            local h = tonumber(string.match(lower, "(%d+)%s*h")) or 0
            local m = tonumber(string.match(lower, "(%d+)%s*m")) or 0
            local s = tonumber(string.match(lower, "(%d+)%s*s")) or 0
            local total = h * 3600 + m * 60 + s
            if total == 0 then
                local ch, cm = string.match(lower, "(%d+):(%d+)")
                if ch and cm then
                    total = tonumber(ch) * 3600 + tonumber(cm) * 60
                end
            end
            if total > 0 then
                return math.clamp(total + 5, 60, 7200)
            end
            return 300
        end

        while task.wait(0.5) do if not IsCurrentRun() then break end
            if not _G.Stop then
                pcall(function()
                    if (SeaIndex == 1 or Config.Configuration.FpsBoost or Config.Configuration.SuperFixLag)
                        and LocalPlayer.PlayerGui:FindFirstChild("Main")
                        and LocalPlayer.PlayerGui.Main:FindFirstChild("DamageCounter") then
                        LocalPlayer.PlayerGui.Main.DamageCounter.Enabled = false
                    end
                    if LocalPlayer.PlayerGui:FindFirstChild("Notifications") then
                        LocalPlayer.PlayerGui.Notifications.Enabled = false
                    end
                end)
                if os.time() - lastBusoCheck >= 5 then
                    lastBusoCheck = os.time()
                    pcall(function()
                        if LocalPlayer.Character and not LocalPlayer.Character:FindFirstChild("HasBuso") then
                            Remotes.CommF_:InvokeServer("Buso")
                        end
                    end)
                end
                -- Auto Random Fruit (Blox Fruit Gacha / Cousin) có kiểm tra cooldown + tự cất vào kho
                if Config.Items and Config.Items.AutoRandomFruit and os.time() >= nextRandomFruitAt then
                    local lvNow = ScriptStorage.PlayerData.Level or 0
                    local beliNow = ScriptStorage.PlayerData.Beli or 0
                    if lvNow >= 50 then
                        local okChk, chkRes = pcall(function()
                            return Remotes.CommF_:InvokeServer("Cousin", "Check")
                        end)
                        if okChk and type(chkRes) == "number" then
                            if beliNow >= chkRes then
                                local okBuy, buyRes = pcall(function()
                                    return Remotes.CommF_:InvokeServer("Cousin", "Buy")
                                end)
                                nextRandomFruitAt = os.time() + 180
                                if okBuy then
                                    task.spawn(function()
                                        task.wait(0.6)
                                        StoreAllFruits()
                                        RefreshInventory()
                                    end)
                                    alert("Random Fruit", "Đã random trái! Đang tự động cất vào kho...")
                                end
                            else
                                nextRandomFruitAt = os.time() + 180
                            end
                        elseif okChk and type(chkRes) == "string" then
                            nextRandomFruitAt = os.time() + parseGachaCooldown(chkRes)
                        else
                            nextRandomFruitAt = os.time() + 300
                        end
                    else
                        nextRandomFruitAt = os.time() + 120
                    end
                end
                -- Quét và tự cất trái ác quỷ vật lý trong túi định kỳ mỗi 10s
                if Config.Items and Config.Items.AutoStoreFruit ~= false and (os.time() - lastStoreFruitCheck) >= 10 then
                    lastStoreFruitCheck = os.time()
                    task.spawn(function()
                        pcall(StoreAllFruits)
                    end)
                end
                if NearbyHopHandler then
                    pcall(NearbyHopHandler)
                end
                pcall(function()
                    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild('Humanoid') and LocalPlayer.Character.Humanoid.Sit then
                        LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                    end
                end)
                do
                    pcall(RefreshPlayerData)
                    local elapsed = os.time() - (StartTime or timeee)
                    if ScriptStorage.Interface then
                        SetText('LiveTime', DispTime(elapsed, true))
                    end
                    RefreshDebounce = os.time()
                end
            end
        end
    end)
    task.spawn(function()
        pcall(function() game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyHaki", "Geppo") end)
        pcall(function() game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyHaki", "Buso") end)
        pcall(function() game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyHaki", "Soru") end)
        pcall(function() game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk", "Buy") end)
    end)
    -- Chạy MeleesController trên luồng riêng để không làm khựng vòng farm chính
    task.spawn(function()
        while task.wait(1) do
            if not IsCurrentRun() then break end
            pcall(function()
                FunctionsHandler.MeleesController.Methods.Start:Call()
            end)
        end
    end)
    task.spawn(function()
        if not Config.Configuration.AutoHop then return end
        task.wait(Config.Configuration.AutoHopDelay)
        if IsCurrentRun() then
            Hop('Autohop')
        end
    end)
    while task.wait(0.05) do
        if not IsCurrentRun() then
            TweenController.Stop()
            if type(_G.__fa_stop) == "function" then pcall(_G.__fa_stop) end
            pcall(function() game:GetService("RunService"):Set3dRenderingEnabled(true) end)
            break
        end
        if Config.Configuration.HopWhenIdle and LastIdling and os.time() - LastIdling > 300.0 then
            SetTask('MainTask', "Rejoining due to idle!")
            task.wait(1)
            while task.wait(2) do
                pcall(function() game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, game.JobId) end)
            end
        end
        local okTask, errTask = xpcall(RefreshTasksData, debug.traceback)
        if not okTask then Report(errTask) end
    end
end

local ok, failure = xpcall(mmb, debug.traceback)
if not ok then
    Report(failure)
end

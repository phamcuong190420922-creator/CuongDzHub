--[[ Max Level & Godhuman & Tyrant Auto Farm ]]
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

local function safeRequire(mod)
    if not mod then return nil end
    local done, ok, res = false, false, nil
    task.spawn(function()
        ok, res = pcall(require, mod)
        done = true
    end)
    local t0 = tick()
    while not done and (tick() - t0) < 3 do
        task.wait()
    end
    restoreIdentity()
    return ok and res or nil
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
        FpsBoost = false,
        blackscreen = false
    },
    Items = {
        -- Farm Max Level -> Godhuman -> Farm Tyrant of the Skies lấy Fragments
        AutoFullyMelees = true,
        AutoFarmTyrant = true,
        TyrantTargetFragments = 0 -- 0 = farm liên tục; hoặc đặt mục tiêu (vd: 50000)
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

        if Config.Configuration.FpsBoost then
            spawn(function()
                pcall(loadstring(game:HttpGet("https://raw.githubusercontent.com/hhl29042008-ops/a/refs/heads/main/fps")))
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
        toggleContainer.Size = UDim2.new(0, 92, 0, 34)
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

        function W.ToggleInterface(state)
            pcall(function()
                screenGui.Enabled = not not state
            end)
        end

        ToggleUI(true)
        W.SetText = SetText
        W.ToggleUI = ToggleUI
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
        if ScriptStorage.Task[J] == W then return end
        local a = {MainTask = "Task1", SubTask = 'Task2'}
        if a[J] then if SetText then SetText(a[J], J .. ' : ' .. W) end end
        ScriptStorage.Task[J] = W
        ScriptStorage.Task[J .. '-d'] = os.time()
    end
    Remotes = {}
    BindedMeleeNPCNames = {BlackLeg = 'Dark Step Teacher', Electro = "Mad Scientist", FishmanKarate = "Water Kung-fu Teacher", DeathStep = "Phoeyu, the Reformed", SharkmanKarate = 'Sharkman Teacher', DragonTalon = "Uzoth", ElectricClaw = 'Previous Hero', Godhuman = "Ancient Monk"}
    local J = {}
    setmetatable(Remotes, {__index = function(_, remoteName)
        if remoteName ~= 'CommF_' then
            print('captured unregistered signal', remoteName)
            return Services.ReplicatedStorage.Remotes[remoteName]
        end
        local W = {InvokeServer = function(a, ...)
            print('remote fired', ...)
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
        elseif string.find(tostring(W.Name), "Fruit") then
            task.spawn(function()
                if table.find(ScriptStorage.IgnoreStoreFruits, W:GetAttribute('OriginalName')) then return end
                pcall(function()
                    Remotes.CommF_:InvokeServer("StoreFruit", W:GetAttribute("OriginalName"), W)
                end)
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
    local J = {CurrentLevel = 2, DoubleQuest = true, CurrentQuests = {}, BlacklistedQuestIds = {BartiloQuest = 1, CitizenQuest = 1, Trainees = 1, MarineQuest = 1, ImpelQuest = 1}}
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
        local qMod = game.ReplicatedStorage:WaitForChild("Quests", 5)
        if qMod then
            J.Quests = safeRequire(qMod) or {}
        end
    end)
    function J.Set(W, a, h) W[a] = h end
    local function extractNpcCFrame(obj, npcData)
        local function toCF(v)
            if typeof(v) == "CFrame" then return v end
            if typeof(v) == "Vector3" then return CFrame.new(v) end
            if typeof(v) == "Instance" then
                if v:IsA("BasePart") then return v.CFrame end
                if v:IsA("Model") then return v:GetPivot() end
            end
            if type(v) == "table" then
                if typeof(v.CFrame) == "CFrame" then return v.CFrame end
                if typeof(v.Position) == "Vector3" then return CFrame.new(v.Position) end
            end
            return nil
        end
        local cf = toCF(obj) or toCF(npcData)
        if cf then return cf end
        local npcName = (type(npcData) == "table" and npcData.NPCName) or (type(obj) == "string" and obj)
        if npcName then
            local npcInst = ScriptStorage.NPCs[npcName]
            if npcInst then
                return toCF(npcInst)
            end
        end
        return nil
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

        if not bestQuests then return end

        local filtered = {}
        for _, q in ipairs(bestQuests) do
            local isBoss = false
            for _, count in pairs(q.Task) do
                if count == 1 then
                    isBoss = true
                    break
                end
            end
            if not isBoss then
                table.insert(filtered, q)
            end
        end
        if #filtered == 0 then
            for _, q in ipairs(bestQuests) do
                table.insert(filtered, q)
            end
        end

        W.CurrentQuestId = bestQuestId
        W.CurrentQuests = filtered
        W.CurrentNpc = nil
        W.LastRefreshLevel = playerLevel

        for npcObj, npcData in pairs(npcList) do
            if type(npcData) == "table" and npcData.Levels then
                for _, lv in ipairs(npcData.Levels) do
                    if lv == filtered[#filtered].LevelReq or lv == filtered[1].LevelReq then
                        local cf = extractNpcCFrame(npcObj, npcData)
                        if cf then
                            W.CurrentNpc = cf
                            break
                        end
                    end
                end
            end
            if W.CurrentNpc then break end
        end
    end
    function J.GetCurrentQuest(W)
        if not W.CurrentQuests or #W.CurrentQuests == 0 then return end
        local a = W.CurrentQuests[W.CurrentLevel] and W.CurrentQuests[W.CurrentLevel].LevelReq <= ScriptStorage.PlayerData.Level and W.CurrentLevel or 1
        if not W.CurrentQuests[a] then return end
        for h in W.CurrentQuests[a].Task do return h, W.CurrentNpc, W.CurrentQuestId, a, W.CurrentQuests[a].Name end
    end
    function J.MarkAsCompleted(W) W.CurrentLevel = W.CurrentLevel == 2 and 1 or 2 end
    function J.AbandonQuest()
        print('Abandon quest')
        Remotes.CommF_:InvokeServer("AbandonQuest")
    end
    function J.GetCurrentClaimQuest(W)
        local W = game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible and game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text:gsub("%s*Defeat%s*(%d*)%s*(.-)%s*%b()", '%2')
        return (type(W) == "string" and string.gsub(W, "Military ", "Mil. ") or W), game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
    end
    function J.StartQuest(W, a)
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer('ColorsDealer', "2")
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
    function TweenController.Create(W)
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

        if Config.FPS and setfpscap then
            pcall(setfpscap, Config.FPS)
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

        -- Tránh hủy & tạo lại Tween liên tục nếu đang bay đúng hướng tới cùng mục tiêu
        if TweenInstance
            and TweenInstance.PlaybackState == Enum.PlaybackState.Playing
            and lastTweenTargetPos
            and (lastTweenTargetPos - targetPos).Magnitude < 6 then
            return
        end

        if TweenInstance then
            pcall(function() TweenInstance:Cancel() end)
        end

        local destCF = CFrame.new(targetPos)
        if dist <= 4 then
            root.CFrame = destCF
            lastTweenTargetPos = targetPos
            TweenInstance = nil
            return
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
    function GetAllBladeHits()
        local hits = {}
        local char = game.Players.LocalPlayer.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return hits end
        local rootPos = root.Position
        for _, enemy in ipairs(workspace.Enemies:GetChildren()) do
            local hum = enemy:FindFirstChild('Humanoid')
            local hrp = enemy:FindFirstChild('HumanoidRootPart')
            if hum and hrp and hum.Health > 0 and (hrp.Position - rootPos).Magnitude <= 65 then
                table.insert(hits, enemy)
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
    function h:Attack()
        local targets = GetAllBladeHits()
        if #targets == 0 then return end
        if registerAttackRE and registerHitRE then
            local payload = {[1] = nil, [2] = {}, [4] = "078da341"}
            for _, enemy in ipairs(targets) do
                local head = enemy:FindFirstChild("Head") or enemy:FindFirstChild("HumanoidRootPart")
                local hrp = enemy:FindFirstChild("HumanoidRootPart")
                if head and hrp then
                    if not payload[1] then payload[1] = head end
                    table.insert(payload[2], {[1] = enemy, [2] = hrp})
                end
            end
            if payload[1] then
                registerAttackRE:FireServer(0)
                registerHitRE:FireServer(unpack(payload))
            end
        else
            pcall(function()
                Services.VirtualUser:CaptureController()
                Services.VirtualUser:ClickButton1(Vector2.new(0, 0))
            end)
        end
    end
    _G.FastAttackUntil = 0
    task.spawn(function()
        while task.wait(0.03) do
            if not IsCurrentRun() then break end
            if tick() <= (_G.FastAttackUntil or 0) then
                pcall(function() h:Attack() end)
            end
        end
    end)
    function W.Attack(target)
        _G.FastAttackUntil = tick() + 0.35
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
                local flyHeight = isRaidBoss and 26 or 20
                local orbitRadius = isRaidBoss and 15 or 12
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
                    TweenController.Create(CaculateCircreDirection(p.CFrame, orbitRadius) + Vector3.new(0, flyHeight, 0))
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
    LastTravel = os.time()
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
    function GetCurrentClaimQuest(h)
        local ok, main = pcall(function() return game.Players.LocalPlayer.PlayerGui.Main end)
        if not ok or not main or not main:FindFirstChild("Quest") or not main.Quest.Visible then
            return false, ""
        end
        local titleText = main.Quest.Container.QuestTitle.Title.Text
        local parsed = titleText:gsub("%s*Defeat%s*(%d*)%s*(.-)%s*%b()", "%2")
        return (type(parsed) == "string" and string.gsub(parsed, "Military ", "Mil. ") or parsed), titleText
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
                    local w, y = GetCurrentClaimQuest()
                    if w then
                        if not string.find(y, D[3][1]) and (not D[3][2] or not string.find(y, D[3][2])) then J.AbandonQuest()
                        else CombatController.Attack(D[3]); return end
                    else
                        local w = ScriptStorage.NPCs[D[4][4]]
                        w = w and w:GetModelCFrame()
                        if w then
                            TweenController.Create(w + Vector3.new(0, 5, 3))
                            if CaculateDistance(w) < 10 then task.wait(1)
                            else return end
                        else
                            Report("NPC " .. tostring(D[4][4]) .. " not found")
                        end
                        J.StartQuest(D[4][1], D[4][2])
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
            CurrentClaimQuest3 = GetCurrentClaimQuest(true)
            if CurrentClaimQuest3 then
                if not string.find(CurrentClaimQuest3, 'Demonic') then J.AbandonQuest(); return
                else CombatController.Attack({'Reborn Skeleton', "Living Zombie", "Demonic Soul", 'Posessed Mummy'}); return end
            else
                print("StartQuest", CurrentClaimQuest3)
                local X = ScriptStorage.NPCs["Haunted Castle Quest Giver 2"]
                X = X and X:GetModelCFrame()
                if X then
                    TweenController.Create(X + Vector3.new(0, 5, 3))
                    if CaculateDistance(X) < 20 then task.wait(1)
                    else return end
                else
                    Report("NPC HauntedQuest2 not found")
                end
                J.StartQuest('HauntedQuest2', 1)
                return
            end
        end
        -- Farm Level & Melee Mastery
        if h == 1 or h == 2 or h == 4 then
            if not J.CurrentQuests or #J.CurrentQuests == 0 or J.LastRefreshLevel ~= X then
                J:RefreshQuest()
            end
            local claimedName, claimedTitle = GetCurrentClaimQuest()
            if HadActiveQuest and not claimedName then
                HadActiveQuest = false
                if J.DoubleQuest then
                    J:MarkAsCompleted()
                end
                J:RefreshQuest()
            end
            local mobName, npcCFrame, questId, questNum, questMobDisplay = J:GetCurrentQuest()
            if not mobName then
                J:RefreshQuest()
                return
            end
            if claimedName then
                HadActiveQuest = true
                local cNorm = tostring(claimedName):lower():gsub("s$", ""):gsub("^%s+", ""):gsub("%s+$", "")
                local yNorm = tostring(questMobDisplay or ""):lower():gsub("s$", ""):gsub("^%s+", ""):gsub("%s+$", "")
                local mNorm = tostring(mobName or ""):lower():gsub("s$", ""):gsub("^%s+", ""):gsub("%s+$", "")
                local tNorm = tostring(claimedTitle or ""):lower()
                local isMatch = (cNorm == yNorm) or (cNorm == mNorm) or string.find(tNorm, mNorm, 1, true) or string.find(tNorm, yNorm, 1, true)
                if not isMatch then
                    HadActiveQuest = false
                    return J.AbandonQuest()
                end
            else
                if npcCFrame then
                    SetTask("MainTask", "Level Farming | " .. mobName .. " | Claiming Quest")
                    local travelStart = os.time()
                    while CaculateDistance(npcCFrame) > 15 and IsCurrentRun() and (os.time() - travelStart) < 60 do
                        TweenController.Create(npcCFrame + Vector3.new(0, 5, 3))
                        task.wait(0.1)
                    end
                    if CaculateDistance(npcCFrame) <= 20 then
                        LevelFarmTTL = 0
                        J.StartQuest(questId, questNum)
                        local waitStart = tick()
                        repeat
                            task.wait(0.08)
                        until GetCurrentClaimQuest() or (tick() - waitStart) > 1.2
                        if GetCurrentClaimQuest() then
                            HadActiveQuest = true
                        end
                    else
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
        if not Config.Items.AutoFullyMelees then return end
        if not FirstCall and (os.time() - LastMeleeCtrlCheck) < 5 then return end
        LastMeleeCtrlCheck = os.time()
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
                        pcall(function()
                            Remotes.CommF_:InvokeServer("BuyGodhuman", true)
                            Remotes.CommF_:InvokeServer('BuyGodhuman')
                        end)
                        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Melee')
                        if not ScriptStorage.Melees.Godhuman then
                            GodHumanFlag = true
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
                        if (y[currencyName] or 0) < cost and not FirstCall then
                            L = false
                            if not ScriptStorage.Melees[X] then
                                MSet = true
                                SetTask('SubTask', "Farming Until Enough " .. currencyName .. " ( " .. cost .. ' ) For ' .. X)
                            end
                            return
                        end
                    end
                end
                if not MSet and ScriptStorage.Melees[X] and ScriptStorage.Melees[X] < Data.NextLevelRequirement then
                    SetTask('SubTask', "Farming Mastery For " .. X .. ' ( ' .. ScriptStorage.Melees[X] .. ' / ' .. Data.NextLevelRequirement .. " )")
                    if not ScriptStorage.Tools[X] then
                        pcall(Data.Buy)
                    end
                    return
                end
                if not FirstCall then
                    if L and Data.Requirements() and not ScriptStorage.Tools[X] then
                        if X == "Dragon Talon" and not IsFireEssenceGave then
                            return SetTask("SubTask", 'Waiting until have fire essence for dragon talon.')
                        end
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
            return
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
                if not string.find(X, '50') then J.AbandonQuest()
                else CombatController.Attack("Swan Pirate") end
            else
                J.StartQuest('BartiloQuest', 1)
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
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Water Key")
            Remotes.CommF_:InvokeServer("BuySharkmanKarate", true)
            Remotes.CommF_:InvokeServer("BuySharkmanKarate")
            SpecialItems = nil
        elseif k == "Library Key" then
            Remotes.CommF_:InvokeServer("OpenLibrary")
            local map = Services.Workspace:FindFirstChild("Map")
            local ice = map and map:FindFirstChild("IceCastle")
            local hall = ice and ice:FindFirstChild("Hall")
            local lib = hall and hall:FindFirstChild("LibraryDoor")
            local door = lib and lib:FindFirstChild("PhoeyuDoor")
            if door then door:Destroy() end
            SpecialItems = nil
        elseif k == 'Previous Hero' then
            Remotes.CommF_:InvokeServer('BuyElectricClaw', "Start")
            task.wait(3)
            repeat
                task.wait()
                TweenController.Create(CFrame.new(-12548.0, 332.378 + math.random(-2.0, 2), -7617.0))
            until CaculateDistance(CFrame.new(-12548.0, 332.378, -7617.0)) < 30
            Data = MeleePrices["Electric Claw"]
            Data.Buy(1)
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Melee')
        elseif k == "Uzoth" then
            print('Use Fire Essence')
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
        alert('[ cac ]', "Pulling fruit for trevor...")
        local k = FunctionsHandler.Trevor:Get("Fruit")
        FunctionsHandler.Trevor:Set('Fruit', nil)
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
        alert('1093', "start")
        if k then
            alert('1095', "case test")
            repeat
                task.wait(1)
                alert('1096', 'fire')
                print('StartResponse', Remotes.CommF_:InvokeServer("ZQuestProgress", "Begin"))
            until CaculateDistance(Vector3.new(0, 0, 0)) > 20000
            task.spawn(function()
                alert("1102", "rejoin")
                task.wait(30)
                LocalPlayer:Kick()
            end)
            alert("attack")
            while task.wait() do CombatController.Attack("rip_indra") end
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
        task.wait()
        if not J:GetCurrentClaimQuest() then J:MarkAsCompleted() end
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
    SetTask("MainTask", 'n/a')
    SetTask("SubTask", 'n/a')
    function RefreshTasksData()
        if not IsCurrentRun() then return end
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
                        CurrentTask = W
                        if ScriptStorage.Interface and ScriptStorage.Interface.SetText then
                            ScriptStorage.Interface.SetText('DebugLine', W)
                        end
                        startFn:Call(res)
                        return
                    end
                end
            end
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
        local lastCousinBuy = 0
        local lastBusoCheck = 0
        while task.wait(0.5) do if not IsCurrentRun() then break end
            if not _G.Stop then
                pcall(function()
                    if SeaIndex == 1 and LocalPlayer.PlayerGui:FindFirstChild("Main") and LocalPlayer.PlayerGui.Main:FindFirstChild("DamageCounter") then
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
                if os.time() - lastCousinBuy >= 60 then
                    lastCousinBuy = os.time()
                    pcall(function()
                        Remotes.CommF_:InvokeServer("Cousin", "Buy")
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

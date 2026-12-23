-- Sakura Hop v2 | self-contained UTF-8 script
-- The embedded source allows optional queue_on_teleport resumption.
local source = [====[
-- Sakura Hop | Luau | UTF-8
-- Paste the entire file into an executor with an HTTP request function.
-- Optional self-resume uses the executor's queue_on_teleport function.
-- Only plain jobid/job_id values are used; originalJobid is not processed.

local OWN_SOURCE, restoredSettings = ...

local CONFIG = {
    URLs = {
        "http://163.61.183.164:8080/all?k=tuan2k11",
        "https://raw.banana-hub.xyz/api/data/recent",
    },
    RefreshSeconds = 12,
    RequestTimeout = 10,
    RetrySeconds = 5,
    TeleportTimeout = 25,
    PinnedRetrySeconds = 30,
    AttackInterval = 0.35, -- Idle gap after an attempt; not a server weapon cooldown.
    InputHoldSeconds = 0.04,
    NoHealthDecreaseSeconds = 6,
}

-- CORE_BEGIN: pure Lua parsing/filtering, also exercised by offline tests.
local Core = {}

function Core.trim(value)
    return type(value) == "string" and value:match("^%s*(.-)%s*$") or ""
end

function Core.key(value)
    return Core.trim(value):lower()
end

function Core.guid(value)
    if type(value) ~= "string" then return false end
    local a, b, c, d, e = value:match("^(%x+)%-(%x+)%-(%x+)%-(%x+)%-(%x+)$")
    return a ~= nil and #a == 8 and #b == 4 and #c == 4 and #d == 4 and #e == 12
end

local wrappers = {
    pool = true, data = true, servers = true, server = true, results = true,
    result = true, items = true, list = true, payload = true, response = true,
    bosses = true, events = true, groups = true, categories = true,
    metadata = true, meta = true, cache = true, boss = true, event = true,
}

function Core.merge(documents, currentPlace, currentCapacity)
    local byId, names = {}, {}
    local visitedNodes = 0

    local function remember(label)
        label = Core.trim(label)
        if label ~= "" then names[Core.key(label)] = label end
        return label
    end

    local function walk(node, inheritedName, inheritedExpiry, fetchedAt, depth)
        if type(node) ~= "table" or depth > 10 or visitedNodes > 100000 then return end
        visitedNodes = visitedNodes + 1
        local explicit = node.name or node.Name or node.boss_name or node.event_name
        if type(explicit) ~= "string" then
            explicit = type(node.boss) == "string" and node.boss
                or (type(node.event) == "string" and node.event or nil)
        end
        local label = type(explicit) == "string" and remember(explicit) or inheritedName
        local expiry = inheritedExpiry
        local ttl = tonumber(node.ends_in)
        if ttl then expiry = fetchedAt + math.max(0, ttl) end

        local job = node.jobid or node.job_id or node.jobId or node.JobId
        local place = tonumber(node.placeid or node.place or node.placeId or node.PlaceId)
        if Core.guid(job) and place and place > 0 and place == math.floor(place) then
            job = job:lower()
            local key = tostring(place) .. ":" .. job
            local record = byId[key]
            if not record then
                record = {key = key, job = job, place = place, targets = {}, priority = 0}
                byId[key] = record
            end
            if not label or label == "" then
                record.poolExpires = math.max(record.poolExpires or 0, expiry or math.huge)
            end
            local playing = tonumber(node.Players or node.playing or node.players)
            local capacity = tonumber(node.maxPlayers or node.max_players)
            if type(node.players) == "string" then
                local p, m = node.players:match("^%s*(%d+)%s*/%s*(%d+)%s*$")
                if p then playing, capacity = tonumber(p), tonumber(m) end
            end
            local priority = capacity and 2 or 1
            if playing and playing >= 0 and priority >= record.priority then
                record.playing, record.capacity, record.priority = playing, capacity, priority
            end
            if not record.capacity and place == currentPlace then
                record.fallbackCapacity = currentCapacity
            end
            if label and label ~= "" then
                label = remember(label)
                local nameKey = Core.key(label)
                local previous = record.targets[nameKey]
                -- A category TTL takes precedence over a duplicate without a TTL.
                local deadline = expiry or math.huge
                if previous and previous.expires ~= math.huge then
                    if deadline == math.huge then deadline = previous.expires
                    else deadline = math.max(deadline, previous.expires) end
                end
                record.targets[nameKey] = {label = label, expires = deadline}
            end
            return
        end

        for key, child in pairs(node) do
            if type(child) == "table" then
                local childLabel = label
                if type(key) == "string" and not wrappers[Core.key(key)]
                    and not tonumber(key) and not Core.guid(key)
                then
                    childLabel = remember(key)
                end
                walk(child, childLabel, expiry, fetchedAt, depth + 1)
            end
        end
    end

    for _, document in ipairs(documents) do
        if type(document.json) == "table" and document.json.success ~= false then
            walk(document.json, nil, nil, document.at, 0)
        end
    end
    local records = {}
    for _, record in pairs(byId) do records[#records + 1] = record end
    return records, names
end

function Core.reportAlive(record, now)
    if record.poolExpires and record.poolExpires > now then return true end
    for _, target in pairs(record.targets) do
        if target.expires > now then return true end
    end
    return false
end

function Core.eligible(record, now, options)
    if record.job == options.currentJob:lower() then return false end
    if options.sameSea and record.place ~= options.currentPlace then return false end
    if options.attempted[record.key] then return false end
    local capacity = record.capacity or record.fallbackCapacity
    if record.playing and capacity and record.playing >= capacity then return false end
    if options.serverKey then
        return record.key == options.serverKey and Core.reportAlive(record, now), "Server đã chọn"
    end
    for key, target in pairs(record.targets) do
        if options.selected[key] and target.expires > now then
            return true, target.label
        end
    end
    return false
end

function Core.choose(records, now, options)
    local best, bestLabel
    for _, record in ipairs(records) do
        local eligible, label = Core.eligible(record, now, options)
        if eligible then
            local players = record.playing or math.huge
            local bestPlayers = best and (best.playing or math.huge) or math.huge
            if not best or players < bestPlayers
                or (players == bestPlayers and record.key < best.key)
            then
                best, bestLabel = record, label
            end
        end
    end
    return best, bestLabel
end

function Core.combatName(name)
    return Core.key(name):gsub("%b[]", ""):gsub("[^%w]", "")
end

function Core.combatMatch(name, chosen, hopTargets, followHop)
    if chosen[Core.key(name)] then return true end
    if followHop then
        local normalized = Core.combatName(name)
        for label, selected in pairs(hopTargets) do
            local needle = Core.combatName(label)
            local suffix = normalized:sub(#needle + 1)
            if selected and #needle >= 4 and (normalized == needle
                or (normalized:sub(1, #needle) == needle and (suffix == "trueform" or suffix == "awakened")))
            then return true end
        end
    end
    return false
end

function Core.combatReady(flags, distance, radius)
    return flags.alive and flags.enabled and not flags.teleporting and not flags.menuOpen
        and not flags.typing and flags.health > 0 and distance <= radius
end

function Core.observeHealth(watch, identity, weapon, health, now, timeout)
    if not watch or watch.identity ~= identity or watch.weapon ~= weapon then
        watch = {identity = identity, weapon = weapon, health = health, lastDecreaseAt = now}
    else
        if health < watch.health then watch.lastDecreaseAt = now end
        watch.health = health
    end
    return watch, now - watch.lastDecreaseAt >= timeout
end
-- CORE_END

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local VirtualInputManager
pcall(function() VirtualInputManager = game:GetService("VirtualInputManager") end)
local player = Players.LocalPlayer
assert(player, "Hãy chạy sau khi đã vào game.")

local env = type(getgenv) == "function" and getgenv() or _G
if type(restoredSettings) == "table" then env.__SakuraHopQueuedV2 = nil end
local registryKey = "__SakuraHopCleanup_v1"
local resumeKey = "SakuraHopResume_v2"
if type(env[registryKey]) == "function" then pcall(env[registryKey]) end

local sendRequest = request or http_request
    or (type(syn) == "table" and syn.request)
    or (type(http) == "table" and http.request)

local state = {
    alive = true, auto = false, once = false, sameSea = true,
    refreshing = false, refreshRequested = true, nextRefresh = 0,
    selected = {}, known = {}, records = {}, attempted = {},
    inFlight = nil, retryAt = 0, readyAt = nil,
    tab = "targets", hopMode = "target", pinnedKey = nil, serverPage = 1,
    attackEnabled = false, combatSelected = {}, followHop = true,
    radius = 12, resume = true, knownNPCs = {}, combatTarget = nil,
}
if type(restoredSettings) == "table" then
    for _, key in ipairs({"selected", "known", "combatSelected"}) do
        if type(restoredSettings[key]) == "table" then state[key] = restoredSettings[key] end
    end
    state.sameSea = restoredSettings.sameSea ~= false
    state.followHop = restoredSettings.followHop ~= false
    state.attackEnabled = restoredSettings.attackEnabled == true
    state.radius = math.clamp(tonumber(restoredSettings.radius) or 12, 5, 25)
    state.pinnedKey = type(restoredSettings.pinnedKey) == "string" and restoredSettings.pinnedKey or nil
    state.hopMode = restoredSettings.hopMode == "server" and "server" or "target"
end
local connections = {}
local function connect(signal, callback)
    local connection = signal:Connect(callback)
    connections[#connections + 1] = connection
    return connection
end

local C = {
    bg = Color3.fromRGB(30, 18, 37), card = Color3.fromRGB(49, 29, 53),
    soft = Color3.fromRGB(72, 39, 66), pink = Color3.fromRGB(255, 142, 192),
    accent = Color3.fromRGB(239, 99, 164), text = Color3.fromRGB(255, 239, 249),
    muted = Color3.fromRGB(196, 160, 186), green = Color3.fromRGB(156, 238, 197),
}
local function make(className, props, parent)
    local instance = Instance.new(className)
    for key, value in pairs(props) do instance[key] = value end
    instance.Parent = parent
    return instance
end
local function round(object, radius)
    make("UICorner", {CornerRadius = UDim.new(0, radius or 12)}, object)
end
local function text(parent, value, x, y, width, height, size, color)
    return make("TextLabel", {
        BackgroundTransparency = 1, BorderSizePixel = 0,
        Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(width, height),
        Text = value, TextSize = size or 14, TextColor3 = color or C.text,
        Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Left,
    }, parent)
end
local function button(parent, value, x, y, width, height, background)
    local object = make("TextButton", {
        Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(width, height),
        BackgroundColor3 = background or C.soft, BorderSizePixel = 0,
        Text = value, TextSize = 14, TextColor3 = C.text,
        Font = Enum.Font.GothamMedium, AutoButtonColor = true,
    }, parent)
    round(object, 10)
    return object
end

local gui = make("ScreenGui", {
    Name = "SakuraHop", ResetOnSpawn = false, IgnoreGuiInset = false,
    DisplayOrder = 60, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, player:WaitForChild("PlayerGui"))

local releaseAttackInput = function() end
local function cleanup()
    if not state.alive then return end
    state.alive, state.auto, state.once, state.attackEnabled = false, false, false, false
    pcall(releaseAttackInput)
    pcall(function() TeleportService:SetTeleportSetting(resumeKey, "") end)
    for _, connection in ipairs(connections) do connection:Disconnect() end
    gui:Destroy()
    if env[registryKey] == cleanup then env[registryKey] = nil end
end
env[registryKey] = cleanup

local launcher = button(gui, "✿ Mở / Ẩn", 14, 92, 116, 42, C.accent)
local window = make("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(500, 646), BackgroundColor3 = C.bg,
    BorderSizePixel = 0, ClipsDescendants = true,
}, gui)
round(window, 20)
make("UIStroke", {Color = C.pink, Thickness = 1, Transparency = 0.4}, window)
local uiScale = make("UIScale", {Scale = 1}, window)

local header = make("Frame", {
    BackgroundColor3 = C.card, BorderSizePixel = 0,
    Size = UDim2.new(1, 0, 0, 108), Active = true,
}, window)
make("UIGradient", {
    Color = ColorSequence.new(C.soft, C.card), Rotation = 20,
}, header)

-- Self-contained chibi girl portrait, drawn with GUI primitives.
local portrait = make("Frame", {
    Position = UDim2.fromOffset(16, 16), Size = UDim2.fromOffset(76, 76),
    BackgroundColor3 = Color3.fromRGB(106, 54, 92), BorderSizePixel = 0,
    ClipsDescendants = true,
}, header)
round(portrait, 22)
local function blob(x, y, w, h, color, radius, rotation)
    local item = make("Frame", {
        Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h),
        BackgroundColor3 = color, BorderSizePixel = 0, Rotation = rotation or 0,
    }, portrait)
    round(item, radius or 20)
    return item
end
local hair = Color3.fromRGB(255, 160, 201)
blob(10, 20, 18, 56, hair, 12, 12)
blob(49, 20, 18, 56, hair, 12, -12)
blob(17, 10, 43, 55, hair, 22)
blob(25, 59, 28, 25, Color3.fromRGB(240, 88, 155), 10)
blob(23, 22, 31, 37, Color3.fromRGB(255, 227, 221), 16)
blob(21, 14, 23, 20, hair, 10, -20)
blob(40, 15, 16, 20, hair, 8, 20)
blob(28, 37, 6, 10, Color3.fromRGB(108, 45, 106), 4)
blob(44, 37, 6, 10, Color3.fromRGB(108, 45, 106), 4)
blob(29, 38, 2, 3, Color3.new(1, 1, 1), 2)
blob(45, 38, 2, 3, Color3.new(1, 1, 1), 2)
blob(25, 47, 8, 4, Color3.fromRGB(255, 166, 185), 3)
blob(46, 47, 8, 4, Color3.fromRGB(255, 166, 185), 3)
blob(36, 51, 6, 2, Color3.fromRGB(189, 83, 116), 2)
blob(13, 14, 12, 9, C.accent, 3, -24)
blob(13, 22, 12, 9, C.accent, 3, 24)
text(portrait, "✦", 57, 4, 16, 20, 17, C.text)

local title = text(header, "SAKURA HOP", 106, 21, 270, 26, 23)
title.Font = Enum.Font.GothamBold
text(header, "Boss & sự kiện  •  Blox Fruits", 107, 52, 280, 22, 13, C.pink)
text(header, "Chọn mục tiêu, để Sakura tìm server ♡", 107, 76, 328, 18, 11, C.muted)
local hideButton = button(header, "−", 412, 15, 32, 30)
local closeButton = button(header, "×", 452, 15, 32, 30)
local targetsTab = button(window, "Boss / sự kiện", 16, 117, 148, 32, C.accent)
local serversTab = button(window, "Chọn server", 176, 117, 148, 32)
local combatTab = button(window, "Killaura Melee", 336, 117, 148, 32)

local search = make("TextBox", {
    Position = UDim2.fromOffset(16, 166), Size = UDim2.fromOffset(346, 38),
    BackgroundColor3 = C.card, BorderSizePixel = 0,
    Text = "", PlaceholderText = "Tìm hoặc nhập đúng tên boss / sự kiện…",
    TextSize = 12, TextColor3 = C.text, PlaceholderColor3 = C.muted,
    Font = Enum.Font.Gotham, ClearTextOnFocus = false,
}, window)
round(search, 10)
local addButton = button(window, "+ Theo dõi", 372, 166, 112, 38)
local summary = text(window, "Đang tải danh sách…", 18, 216, 370, 22, 12, C.muted)
local clearButton = button(window, "Bỏ chọn", 392, 213, 92, 28)

local list = make("ScrollingFrame", {
    Position = UDim2.fromOffset(16, 249), Size = UDim2.fromOffset(468, 218),
    BackgroundColor3 = C.card, BorderSizePixel = 0,
    ScrollBarThickness = 4, ScrollBarImageColor3 = C.pink,
    CanvasSize = UDim2.fromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
}, window)
round(list, 12)
make("UIPadding", {
    PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7),
    PaddingTop = UDim.new(0, 7), PaddingBottom = UDim.new(0, 7),
}, list)
make("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, list)

local seaButton = button(window, "Cùng Sea: BẬT", 16, 479, 222, 34)
local refreshButton = button(window, "Làm mới", 248, 479, 236, 34)
local autoButton = button(window, "BẬT TỰ ĐỘNG", 16, 523, 282, 42, C.accent)
local onceButton = button(window, "Hop một lần", 308, 523, 176, 42)
local status = text(window, "Sẵn sàng.", 18, 575, 464, 36, 12, C.pink)
status.TextWrapped = true
status.TextYAlignment = Enum.TextYAlignment.Top
text(window, "Ẩn UI để tự đánh  •  × đóng và dừng mọi tác vụ", 18, 619, 464, 16, 10, C.muted)

local combatPanel = make("Frame", {
    Position = UDim2.fromOffset(16, 166), Size = UDim2.fromOffset(468, 400),
    BackgroundTransparency = 1, Visible = false,
}, window)
text(combatPanel, "Tự đánh bằng võ Melee đang sở hữu", 0, 0, 460, 24, 16, C.pink)
local attackButton = button(combatPanel, "BẬT KILLAURA & ẨN MENU", 0, 34, 468, 40, C.accent)
local followButton = button(combatPanel, "Theo boss đã chọn để hop: BẬT", 0, 84, 468, 32)
local radiusButton = button(combatPanel, "Bán kính tìm: 12 studs", 0, 126, 224, 32)
local resumeButton = button(combatPanel, "Giữ sau hop: BẬT", 234, 126, 234, 32)
text(combatPanel, "Hoặc chọn boss / NPC cụ thể đang tải trong server:", 0, 168, 460, 22, 12, C.muted)
local npcList = make("ScrollingFrame", {
    Position = UDim2.fromOffset(0, 196), Size = UDim2.fromOffset(468, 130),
    BackgroundColor3 = C.card, BorderSizePixel = 0, ScrollBarThickness = 4,
    ScrollBarImageColor3 = C.pink, CanvasSize = UDim2.fromOffset(0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, combatPanel)
round(npcList, 10)
make("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, npcList)
local combatStatus = text(combatPanel, "Chọn boss rồi bật. Đưa nhân vật đến gần boss để đánh.", 0, 338, 468, 58, 12, C.muted)
combatStatus.TextWrapped = true
combatStatus.TextYAlignment = Enum.TextYAlignment.Top

local function setStatus(message)
    if state.alive then status.Text = message end
end
local function selectedCount()
    local count = 0
    for _, selected in pairs(state.selected) do if selected then count = count + 1 end end
    return count
end
local function options()
    return {
        currentJob = game.JobId, currentPlace = game.PlaceId,
        sameSea = state.sameSea, selected = state.selected, attempted = state.attempted,
        serverKey = state.hopMode == "server" and state.pinnedKey or nil,
    }
end
local function updateButtons()
    autoButton.Text = state.auto and "DỪNG TỰ ĐỘNG"
        or (state.hopMode == "server" and "TỰ HOP SERVER ĐÃ CHỌN" or "TỰ HOP BOSS / SỰ KIỆN")
    autoButton.BackgroundColor3 = state.auto and C.soft or C.accent
    seaButton.Text = state.sameSea and "Cùng Sea: BẬT" or "Cùng Sea: TẮT"
    attackButton.Text = state.attackEnabled and "TẮT KILLAURA" or "BẬT KILLAURA & ẨN MENU"
    followButton.Text = "Theo boss đã chọn để hop: " .. (state.followHop and "BẬT" or "TẮT")
    radiusButton.Text = "Bán kính tìm: " .. state.radius .. " studs"
    resumeButton.Text = "Giữ sau hop: " .. (state.resume and "BẬT" or "TẮT")
end

local function hasHopSelection()
    if state.hopMode == "server" then return state.pinnedKey ~= nil end
    return selectedCount() > 0
end

local rows = {}
local renderList
renderList = function()
    if not state.alive then return end
    for _, row in ipairs(rows) do row:Destroy() end
    rows = {}
    if state.tab == "combat" then return end
    local counts, now = {}, os.clock()
    if state.tab == "servers" then
        local matches = {}
        local query = Core.key(search.Text)
        for _, record in ipairs(state.records) do
            local labels = {}
            for _, target in pairs(record.targets) do
                if target.expires > now then labels[#labels + 1] = target.label end
            end
            table.sort(labels)
            local caption = #labels > 0 and table.concat(labels, " / ") or "Server công khai"
            if (not state.sameSea or record.place == game.PlaceId)
                and record.job ~= game.JobId:lower() and Core.reportAlive(record, now)
                and (query == "" or (record.job .. " " .. caption:lower() .. " " .. record.place):find(query, 1, true))
            then matches[#matches + 1] = {record = record, caption = caption} end
        end
        table.sort(matches, function(a, b)
            local ap, bp = a.record.key == state.pinnedKey, b.record.key == state.pinnedKey
            if ap ~= bp then return ap end
            local ac, bc = a.record.playing or math.huge, b.record.playing or math.huge
            if ac ~= bc then return ac < bc end
            return a.record.key < b.record.key
        end)
        local pageCount = math.max(1, math.ceil(#matches / 30))
        state.serverPage = math.clamp(state.serverPage, 1, pageCount)
        for index = (state.serverPage - 1) * 30 + 1, math.min(#matches, state.serverPage * 30) do
            local item = matches[index]
            local record = item.record
            local pinned = record.key == state.pinnedKey
            local row = button(list, "", 0, 0, 440, 52, pinned and C.soft or C.card)
            row.Size = UDim2.new(1, -2, 0, 52)
            row.LayoutOrder = index
            local label = text(row, (pinned and "✓  " or "○  ") .. item.caption, 8, 2, 345, 24, 12,
                pinned and C.pink or C.text)
            label.TextTruncate = Enum.TextTruncate.AtEnd
            local capacity = record.capacity or record.fallbackCapacity
            local population = tostring(record.playing or "?") .. "/" .. tostring(capacity or "?")
            text(row, population, 366, 2, 64, 24, 12, C.muted)
            text(row, record.job .. " • P" .. record.place, 8, 27, 430, 20, 9, C.muted)
            row.Activated:Connect(function()
                if not state.alive then return end
                state.pinnedKey = record.key
                state.hopMode, state.auto, state.once = "server", false, false
                state.attempted[record.key] = nil
                updateButtons()
                renderList()
                setStatus("Đã chọn Job ID: " .. record.job)
            end)
            rows[#rows + 1] = row
        end
        summary.Text = ("%d server • Trang %d/%d%s"):format(#matches, state.serverPage, pageCount,
            state.pinnedKey and " • đã chọn 1" or " • chưa chọn")
        if #matches == 0 then
            local empty = text(list, "Không có server phù hợp. Đổi bộ lọc hoặc làm mới.", 0, 0, 438, 46, 12, C.muted)
            empty.TextWrapped = true
            rows[#rows + 1] = empty
        end
        return
    end
    for _, record in ipairs(state.records) do
        local capacity = record.capacity or record.fallbackCapacity
        if (not state.sameSea or record.place == game.PlaceId)
            and record.job ~= game.JobId:lower() and not state.attempted[record.key]
            and (not record.playing or not capacity or record.playing < capacity)
        then
            for key, target in pairs(record.targets) do
                if target.expires > now then counts[key] = (counts[key] or 0) + 1 end
            end
        end
    end
    local keys = {}
    for key in pairs(state.known) do keys[#keys + 1] = key end
    table.sort(keys, function(a, b)
        if not not state.selected[a] ~= not not state.selected[b] then return not not state.selected[a] end
        return a < b
    end)
    local query = Core.key(search.Text)
    local shown = 0
    for _, key in ipairs(keys) do
        if query == "" or key:find(query, 1, true) then
            shown = shown + 1
            local selected = state.selected[key]
            local row = button(list, "", 0, 0, 440, 34, selected and C.soft or C.card)
            row.Size = UDim2.new(1, -2, 0, 34)
            row.LayoutOrder = shown
            local caption = text(row, (selected and "✓  " or "○  ") .. state.known[key], 9, 0, 351, 34, 13,
                selected and C.pink or C.text)
            caption.TextTruncate = Enum.TextTruncate.AtEnd
            local count = text(row, tostring(counts[key] or 0), 365, 0, 57, 34, 12, C.muted)
            count.TextXAlignment = Enum.TextXAlignment.Right
            row.Activated:Connect(function()
                if not state.alive then return end
                state.selected[key] = not state.selected[key] or nil
                renderList()
            end)
            rows[#rows + 1] = row
        end
    end
    summary.Text = ("Đã chọn %d  •  %d mục  •  số server còn chỗ"):format(selectedCount(), shown)
    if shown == 0 then
        local empty = text(list, "Chưa có mục phù hợp. Có thể nhập tên và nhấn + Theo dõi.", 0, 0, 438, 46, 12, C.muted)
        empty.TextWrapped = true
        rows[#rows + 1] = empty
    end
end

connect(launcher.Activated, function() window.Visible = not window.Visible end)
connect(hideButton.Activated, function() window.Visible = false end)
connect(closeButton.Activated, cleanup)
connect(search:GetPropertyChangedSignal("Text"), renderList)
connect(addButton.Activated, function()
    if state.tab == "servers" then state.serverPage = state.serverPage + 1; renderList(); return end
    local label = Core.trim(search.Text)
    if label == "" then setStatus("Nhập đúng tên mục tiêu trước khi thêm."); return end
    if #label > 100 then setStatus("Tên mục tiêu quá dài."); return end
    local key = Core.key(label)
    state.known[key], state.selected[key] = label, true
    search.Text = ""
    renderList()
    setStatus("Đã theo dõi: " .. label)
end)
connect(clearButton.Activated, function()
    if state.tab == "servers" then state.serverPage = state.serverPage - 1; renderList(); return end
    state.selected = {}
    renderList()
end)
connect(seaButton.Activated, function()
    state.sameSea = not state.sameSea
    updateButtons()
    renderList()
end)
connect(refreshButton.Activated, function()
    if not state.refreshing then state.refreshRequested = true end
end)
connect(autoButton.Activated, function()
    if state.auto then
        state.auto, state.once = false, false
        setStatus(state.inFlight and "Đã dừng tìm; yêu cầu chuyển đã gửi không thể thu hồi." or "Đã dừng tìm tự động.")
    elseif state.inFlight then
        setStatus("Đang có yêu cầu chuyển server; hãy chờ kết quả.")
    elseif not hasHopSelection() then
        setStatus(state.hopMode == "server" and "Hãy chọn một server trong menu." or "Hãy chọn ít nhất một boss hoặc sự kiện.")
    else
        state.auto, state.once, state.refreshRequested = true, false, true
        setStatus("Đang tìm server cho mục tiêu đã chọn…")
    end
    updateButtons()
end)
connect(onceButton.Activated, function()
    if state.inFlight then setStatus("Đang chuyển server; hãy chờ kết quả."); return end
    if not hasHopSelection() then setStatus("Hãy chọn mục tiêu hoặc một server trong menu."); return end
    state.auto, state.once, state.refreshRequested = false, true, true
    updateButtons()
end)

local function switchTab(tab)
    state.tab = tab
    if tab ~= "combat" then
        local mode = tab == "servers" and "server" or "target"
        if mode ~= state.hopMode then state.auto, state.once = false, false end
        state.hopMode = mode
    end
    for _, object in ipairs({search, addButton, summary, clearButton, list, seaButton, refreshButton, autoButton, onceButton}) do
        object.Visible = tab ~= "combat"
    end
    combatPanel.Visible = tab == "combat"
    targetsTab.BackgroundColor3 = tab == "targets" and C.accent or C.soft
    serversTab.BackgroundColor3 = tab == "servers" and C.accent or C.soft
    combatTab.BackgroundColor3 = tab == "combat" and C.accent or C.soft
    search.PlaceholderText = tab == "servers" and "Tìm Job ID, tên mục tiêu hoặc Place ID…" or "Tìm hoặc nhập đúng tên boss / sự kiện…"
    addButton.Text = tab == "servers" and "Trang sau →" or "+ Theo dõi"
    clearButton.Text = tab == "servers" and "← Trước" or "Bỏ chọn"
    updateButtons()
    renderList()
end
connect(targetsTab.Activated, function() switchTab("targets") end)
connect(serversTab.Activated, function() switchTab("servers") end)
connect(combatTab.Activated, function() switchTab("combat") end)
connect(attackButton.Activated, function()
    if not state.attackEnabled and not next(state.combatSelected)
        and (not state.followHop or selectedCount() == 0)
    then combatStatus.Text = "Chọn boss bên dưới hoặc chọn boss để hop trước."; return end
    state.attackEnabled = not state.attackEnabled
    if state.attackEnabled then window.Visible = false end
    state.combatTarget = nil
    updateButtons()
end)
connect(followButton.Activated, function() state.followHop = not state.followHop; updateButtons() end)
connect(radiusButton.Activated, function()
    local choices = {8, 12, 18, 25}
    local nextRadius = choices[1]
    for _, radius in ipairs(choices) do if radius > state.radius then nextRadius = radius; break end end
    state.radius = nextRadius
    updateButtons()
end)
connect(resumeButton.Activated, function()
    state.resume = not state.resume
    if not state.resume then pcall(function() TeleportService:SetTeleportSetting(resumeKey, "") end) end
    updateButtons()
end)

-- Drag by the header; UI scales down for small viewports.
local drag
connect(header.InputBegan, function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch
    then
        drag = {input = input, start = input.Position, position = window.Position}
    end
end)
connect(UserInputService.InputChanged, function(input)
    if drag and (input == drag.input or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - drag.start
        local x, y = drag.position.X.Offset + delta.X, drag.position.Y.Offset + delta.Y
        local camera = Workspace.CurrentCamera
        if camera then
            local viewport = camera.ViewportSize
            local limitX = math.max(0, (viewport.X - window.AbsoluteSize.X) / 2 - 12)
            local limitY = math.max(0, (viewport.Y - window.AbsoluteSize.Y) / 2 - 40)
            x, y = math.clamp(x, -limitX, limitX), math.clamp(y, -limitY, limitY)
        end
        window.Position = UDim2.new(0.5, x, 0.5, y)
    end
end)
connect(UserInputService.InputEnded, function(input)
    if drag and input == drag.input then drag = nil end
end)
local cameraConnection
local function resize()
    local camera = Workspace.CurrentCamera
    if camera then
        local viewport = camera.ViewportSize
        uiScale.Scale = math.min(1, math.max(0.25, math.min((viewport.X - 24) / 500, (viewport.Y - 80) / 646)))
        window.Position = UDim2.fromScale(0.5, 0.5)
    end
end
local function bindCamera()
    if cameraConnection then cameraConnection:Disconnect() end
    if Workspace.CurrentCamera then
        cameraConnection = connect(Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), resize)
    end
    resize()
end
connect(Workspace:GetPropertyChangedSignal("CurrentCamera"), bindCamera)
bindCamera()

-- Combat only supplies normal melee input; the game decides hits and damage.
local enemies, npcRows, npcSignature = {}, {}, ""
local function refreshEnemies()
    enemies = {}
    local folder = Workspace:FindFirstChild("Enemies")
    local aliveNames = {}
    if folder then
        for _, model in ipairs(folder:GetChildren()) do
            if model:IsA("Model") and not Players:GetPlayerFromCharacter(model) then
                local humanoid = model:FindFirstChildOfClass("Humanoid")
                local root = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
                if humanoid and root and root:IsA("BasePart") and humanoid.Health > 0 then
                    local key = Core.key(model.Name)
                    state.knownNPCs[key] = model.Name
                    aliveNames[key] = (aliveNames[key] or 0) + 1
                    enemies[#enemies + 1] = {model = model, humanoid = humanoid, root = root, name = model.Name}
                end
            end
        end
    end
    if state.tab ~= "combat" or not window.Visible then return end
    local keys, signature = {}, {}
    for key in pairs(state.knownNPCs) do keys[#keys + 1] = key end
    table.sort(keys)
    for _, key in ipairs(keys) do signature[#signature + 1] = key .. ":" .. (aliveNames[key] or 0) .. ":" .. tostring(state.combatSelected[key]) end
    local nextSignature = table.concat(signature, "|")
    if nextSignature == npcSignature and #npcRows > 0 then return end
    npcSignature = nextSignature
    for _, row in ipairs(npcRows) do row:Destroy() end
    npcRows = {}
    for index, key in ipairs(keys) do
        local selected = state.combatSelected[key]
        local caption = (selected and "✓  " or "○  ") .. state.knownNPCs[key] .. "  (" .. (aliveNames[key] or 0) .. ")"
        local row = button(npcList, caption, 0, 0, 448, 32, selected and C.soft or C.card)
        row.Size = UDim2.new(1, -6, 0, 32)
        row.TextSize = 11
        row.LayoutOrder = index
        row.Activated:Connect(function()
            if not state.alive then return end
            state.combatSelected[key] = not state.combatSelected[key] or nil
            npcSignature = ""
            refreshEnemies()
        end)
        npcRows[#npcRows + 1] = row
    end
    if #keys == 0 then
        local empty = text(npcList, "Chưa thấy NPC; đến gần khu vực boss để tải danh sách.", 0, 0, 444, 50, 11, C.muted)
        empty.TextWrapped = true
        npcRows[#npcRows + 1] = empty
    end
end

-- INPUT_BEGIN
local heldInput, lastTool, inputUnavailable
releaseAttackInput = function()
    local released = true
    if heldInput and VirtualInputManager then
        local position = heldInput
        local ok = pcall(function() VirtualInputManager:SendMouseButtonEvent(position.X, position.Y, 0, false, game, 0) end)
        if ok then heldInput = nil else released = false end
    end
    if lastTool then
        local tool = lastTool
        local ok = not tool.Parent or pcall(function() tool:Deactivate() end)
        if ok then lastTool = nil else released = false end
    end
    return released
end

local function findMelee(character)
    for _, container in ipairs({character, player:FindFirstChildOfClass("Backpack") or character}) do
        for _, tool in ipairs(container:GetChildren()) do
            if tool:IsA("Tool") and Core.key(tool.ToolTip) == "melee" then return tool end
        end
    end
    return nil
end

local function normalMeleeInput(tool, target)
    local camera = Workspace.CurrentCamera
    if not inputUnavailable and VirtualInputManager and camera then
        local point, visible = camera:WorldToScreenPoint(target.root.Position)
        local x, y = point.X, point.Y
        if not visible or (x < 144 and y < 155) then
            x, y = camera.ViewportSize.X * 0.72, camera.ViewportSize.Y * 0.6
        end
        local position = Vector2.new(math.max(1, x), math.max(1, y))
        local ok = pcall(function()
            VirtualInputManager:SendMouseButtonEvent(position.X, position.Y, 0, true, game, 0)
        end)
        if ok then
            heldInput = position
            task.wait(CONFIG.InputHoldSeconds)
            assert(releaseAttackInput(), "Không nhả được đầu vào đánh; đã dừng tự đánh.")
            return "click Melee"
        end
        inputUnavailable = true
    end
    lastTool = tool
    tool:Activate()
    task.wait(CONFIG.InputHoldSeconds)
    assert(releaseAttackInput(), "Không kết thúc được lần kích hoạt Tool; đã dừng tự đánh.")
    return "Tool.Activate"
end
-- INPUT_END

local healthWatch
local function combatTick()
    state.combatTarget = nil
    if not state.attackEnabled then combatStatus.Text = "Tự đánh đang tắt. Chọn boss và bật khi sẵn sàng."; return end
    if state.inFlight then combatStatus.Text = "Tạm dừng đánh trong lúc chuyển server."; return end
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root or humanoid.Health <= 0 then
        combatStatus.Text = "Đang chờ nhân vật hồi sinh…"; return
    end
    local best, distance
    for _, enemy in ipairs(enemies) do
        if enemy.model.Parent and enemy.root.Parent and enemy.humanoid.Health > 0
            and Core.combatMatch(enemy.name, state.combatSelected, state.selected, state.followHop)
        then
            local currentDistance = (root.Position - enemy.root.Position).Magnitude
            if currentDistance <= state.radius and (not distance or currentDistance < distance) then
                best, distance = enemy, currentDistance
            end
        end
    end
    if not best then combatStatus.Text = "Đang chờ boss đã chọn trong bán kính " .. state.radius .. " studs."; return end
    state.combatTarget = best.model
    if not Core.combatReady({alive = state.alive, enabled = state.attackEnabled,
        teleporting = state.inFlight ~= nil, menuOpen = window.Visible,
        typing = UserInputService:GetFocusedTextBox() ~= nil, health = humanoid.Health}, distance, state.radius)
    then
        combatStatus.Text = "Tạm dừng: ẩn menu / đóng ô nhập để tiếp tục. " .. (state.lastCombatMessage or ("Đã thấy " .. best.name))
        return
    end
    local tool = findMelee(character)
    if not tool then combatStatus.Text = "Không tìm thấy võ có ToolTip = Melee. Hãy trang bị võ trong game."; return end
    if tool.Parent ~= character then humanoid:EquipTool(tool); return end
    if not tool.Enabled then combatStatus.Text = "Võ đang hồi hoặc chưa sẵn sàng."; return "cooldown" end
    local targetPosition = Vector3.new(best.root.Position.X, root.Position.Y, best.root.Position.Z)
    if (targetPosition - root.Position).Magnitude > 0.1 then root.CFrame = CFrame.lookAt(root.Position, targetPosition) end
    local noDecrease
    healthWatch, noDecrease = Core.observeHealth(healthWatch, best.humanoid, tool,
        best.humanoid.Health, os.clock(), CONFIG.NoHealthDecreaseSeconds)
    local method = normalMeleeInput(tool, best)
    if not state.alive then return end
    local health = best.humanoid.Health
    local feedback = noDecrease and " • Chưa thấy HP giảm; chưa xác định nguyên nhân." or ""
    state.lastCombatMessage = ("%s • HP %.0f • %.1f studs • đã gửi %s%s"):format(best.name, health, distance, method, feedback)
    combatStatus.Text = state.lastCombatMessage
    return true
end

task.spawn(function()
    local nextEnemyScan = 0
    while state.alive do
        local ok, err = pcall(function()
            if os.clock() >= nextEnemyScan then refreshEnemies(); nextEnemyScan = os.clock() + 1 end
            local outcome = combatTick()
            if not outcome then healthWatch = nil end
        end)
        if not ok and state.alive then
            releaseAttackInput()
            healthWatch = nil
            state.attackEnabled, state.combatTarget = false, nil
            combatStatus.Text = "Tự đánh gặp lỗi và đã tắt. Xem console để biết chi tiết."
            warn("Sakura melee:", err)
            updateButtons()
        end
        task.wait(CONFIG.AttackInterval)
    end
    releaseAttackInput()
end)

local function prepareResume()
    pcall(function() TeleportService:SetTeleportSetting(resumeKey, "") end)
    if not state.resume then return false end
    local queue = queue_on_teleport or queueonteleport
        or (type(syn) == "table" and syn.queue_on_teleport)
    if type(queue) ~= "function" or type(OWN_SOURCE) ~= "string" then
        warn("Sakura: executor không hỗ trợ giữ script sau hop; cần chạy lại ở server mới.")
        return false
    end
    local ok = pcall(function()
        TeleportService:SetTeleportSetting(resumeKey, HttpService:JSONEncode({source = OWN_SOURCE, settings = {
            selected = state.selected, known = state.known, combatSelected = state.combatSelected,
            sameSea = state.sameSea, followHop = state.followHop, attackEnabled = state.attackEnabled,
            radius = state.radius, pinnedKey = state.pinnedKey, hopMode = state.hopMode,
        }}))
        if not env.__SakuraHopQueuedV2 then
            queue([=[
                if not game:IsLoaded() then game.Loaded:Wait() end
                local players = game:GetService("Players")
                while not players.LocalPlayer do task.wait(0.2) end
                local ts = game:GetService("TeleportService")
                local raw = ts:GetTeleportSetting("SakuraHopResume_v2")
                ts:SetTeleportSetting("SakuraHopResume_v2", "")
                if type(raw) == "string" and raw ~= "" then
                    local payload = game:GetService("HttpService"):JSONDecode(raw)
                    if type(payload) == "table" and type(payload.source) == "string" then
                        local run, err = loadstring(payload.source, "SakuraHopResume")
                        if run then run(payload.source, payload.settings) else warn(err) end
                    end
                end
            ]=])
            env.__SakuraHopQueuedV2 = true
        end
    end)
    if not ok then
        pcall(function() TeleportService:SetTeleportSetting(resumeKey, "") end)
        warn("Sakura: không lưu được chế độ giữ sau hop; cần chạy lại ở đích.")
    end
    return ok
end

local pendingRequests = {}
local function fetchDocuments()
    local documents, done, messages = {}, 0, {}
    local accepting = true
    for index, url in ipairs(CONFIG.URLs) do
        if pendingRequests[index] then
            done = done + 1
            messages[#messages + 1] = "API " .. index .. " vẫn đang chờ"
        else
          pendingRequests[index] = true
          task.spawn(function()
            local ok, result = pcall(function()
                assert(type(sendRequest) == "function", "Executor thiếu hàm HTTP request")
                local response = sendRequest({
                    Url = url, Method = "GET", Timeout = CONFIG.RequestTimeout,
                    Headers = {Accept = "application/json"},
                })
                assert(type(response) == "table", "Phản hồi HTTP không hợp lệ")
                local code = tonumber(response.StatusCode or response.Status)
                assert(code and code >= 200 and code < 300, "HTTP " .. tostring(code))
                assert(type(response.Body) == "string", "Phản hồi thiếu Body")
                local body = response.Body:gsub("^\239\187\191", "")
                local decoded = HttpService:JSONDecode(body)
                assert(type(decoded) == "table", "JSON không phải bảng")
                assert(decoded.success ~= false, "API trả success=false")
                return {json = decoded, at = os.clock()}
            end)
            pendingRequests[index] = nil
            if not accepting or not state.alive then return end
            done = done + 1
            if ok then documents[#documents + 1] = result
            else messages[#messages + 1] = "API " .. index .. " lỗi" end
          end)
        end
    end
    local deadline = os.clock() + CONFIG.RequestTimeout
    while state.alive and done < #CONFIG.URLs and os.clock() < deadline do task.wait(0.1) end
    accepting = false
    if done < #CONFIG.URLs then messages[#messages + 1] = "Có API quá thời gian chờ" end
    return documents, messages
end

local function failAttempt(attempt, message)
    if not state.alive or state.inFlight ~= attempt then return end
    state.inFlight = nil
    pcall(function() TeleportService:SetTeleportSetting(resumeKey, "") end)
    local pinned = state.hopMode == "server" and state.pinnedKey == attempt.record.key
    state.retryAt = os.clock() + (pinned and CONFIG.PinnedRetrySeconds or CONFIG.RetrySeconds)
    if pinned then state.attempted[attempt.record.key] = nil end
    setStatus(message .. (state.auto and (pinned and " • thử lại server đã chọn sau 30 giây." or " • sẽ thử server khác.") or ""))
    renderList()
end
connect(TeleportService.TeleportInitFailed, function(failedPlayer, result, _, placeId, teleportOptions)
    local attempt = state.inFlight
    if failedPlayer ~= player or not attempt or tonumber(placeId) ~= attempt.record.place then return end
    local targetId
    if teleportOptions then pcall(function() targetId = teleportOptions.ServerInstanceId end) end
    if targetId and targetId ~= "" and targetId:lower() ~= attempt.record.job then return end
    failAttempt(attempt, "Chuyển thất bại: " .. result.Name)
end)

local function teleport(record, label)
    if not state.alive or state.inFlight then return end
    local attempt = {record = record, started = os.clock()}
    state.inFlight, state.once = attempt, false
    state.attempted[record.key] = true
    setStatus("Đang chuyển: " .. label .. " • " .. record.job:sub(1, 8) .. "…")
    renderList()
    task.spawn(function()
        if not state.alive or state.inFlight ~= attempt then return end
        prepareResume()
        local ok = pcall(function()
            -- Client-side instance teleport. No server remotes or bypass code.
            TeleportService:TeleportToPlaceInstance(record.place, record.job, player)
        end)
        if not ok then failAttempt(attempt, "Roblox từ chối yêu cầu chuyển server") end
    end)
end

switchTab(state.hopMode == "server" and "servers" or "targets")
if type(restoredSettings) == "table" then
    state.auto, state.once = false, false
    window.Visible = not state.attackEnabled
    setStatus("Đã đến server mới. Đã khôi phục lựa chọn; tự hop dừng tại đích.")
end
task.spawn(function()
    while state.alive do
        local now = os.clock()
        if state.inFlight and now - state.inFlight.started >= CONFIG.TeleportTimeout then
            -- Unknown result: stop instead of sending overlapping teleports.
            state.inFlight, state.auto, state.once = nil, false, false
            pcall(function() TeleportService:SetTeleportSetting(resumeKey, "") end)
            state.retryAt = now + CONFIG.RetrySeconds
            updateButtons()
            setStatus("Chưa nhận kết quả chuyển server. Đã dừng tự động; kiểm tra trước khi thử lại.")
        end

        if not state.inFlight and (state.refreshRequested or (state.auto and now >= state.nextRefresh)) then
            state.refreshRequested, state.refreshing = false, true
            refreshButton.Text = "Đang tải…"
            local documents, messages = fetchDocuments()
            if not state.alive then break end
            -- Rebuild each snapshot; failed feeds do not keep old records alive.
            state.records, state.latestNames = Core.merge(documents, game.PlaceId, Players.MaxPlayers)
            for key, label in pairs(state.latestNames) do state.known[key] = label end
            state.readyAt = os.clock()
            state.nextRefresh = state.readyAt + CONFIG.RefreshSeconds
            state.refreshing = false
            refreshButton.Text = "Làm mới"
            renderList()
            if #documents == 0 then
                setStatus("Không đọc được API. Kiểm tra mạng / hàm request của executor.")
            else
                setStatus(("Đã tải %d server từ %d/2 nguồn%s"):format(#state.records, #documents,
                    #messages > 0 and " • một nguồn đang lỗi hoặc chậm." or "."))
            end
        end

        now = os.clock()
        if not state.inFlight and (state.auto or state.once) and now >= state.retryAt
            and not (state.attackEnabled and state.combatTarget)
            and state.readyAt and now - state.readyAt <= CONFIG.RefreshSeconds
        then
            local record, label = Core.choose(state.records, now, options())
            if record then teleport(record, label)
            else
                state.once = false
                if not hasHopSelection() then
                    state.auto = false
                    updateButtons()
                    setStatus("Chưa chọn mục tiêu hoặc server. Đã dừng tự động.")
                elseif #state.records > 0 then
                    setStatus(state.auto and "Chưa có server phù hợp; đang chờ lượt cập nhật tiếp theo…"
                        or "Chưa có server phù hợp với mục tiêu và bộ lọc đã chọn.")
                end
            end
        elseif state.once and not state.inFlight and not state.refreshing then
            state.refreshRequested = true
        end
        task.wait(0.25)
    end
end)
]====]
assert(type(loadstring) == "function", "Executor cần hỗ trợ loadstring để chạy Sakura Hop.")
local run, compileError = loadstring(source, "SakuraHop")
assert(run, compileError)
return run(source)

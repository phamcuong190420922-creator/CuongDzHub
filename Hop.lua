-- =========================
-- CẤU HÌNH NHANH Ở ĐẦU FILE
-- =========================
local DEFAULT_API_URL = "http://163.61.183.164:8080/all?k=tuan2k11"
local SECOND_API_URL = "https://raw.banana-hub.xyz/api/data/recent"

local CONFIG_FILE = "BFJobIdJoiner_config.json"

-- =========================
-- SERVICES & THIẾT LẬP GUI
-- =========================
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Chọn nơi gắn GUI tương thích nhiều loại executor
local parentGui
if type(gethui) == "function" then
    parentGui = gethui()
else
    local ok, coreGui = pcall(function()
        return game:GetService("CoreGui")
    end)
    parentGui = (ok and coreGui) or LocalPlayer:WaitForChild("PlayerGui")
end

-- Xóa bản cũ nếu chạy lại script
local oldGui = parentGui:FindFirstChild("BFJobIdJoiner")
if oldGui then
    oldGui:Destroy()
end

local PRESET_EVENTS = {
    "Tất cả",
    "Full Moon",
    "Mirage",
    "Rip Indra",
    "Dough King",
    "Cake Prince",
    "Leviathan",
    "Darkbeard",
    "Soul Reaper",
    "Cursed Captain",
}

local EVENT_ALIASES = {
    fullmoon = { "fullmoon", "trangtron" },
    mirage = { "mirage", "mirageisland", "daobian" },
    ripindra = { "ripindra", "indra" },
    doughking = { "doughking" },
    cakeprince = { "cakeprince" },
    leviathan = { "leviathan" },
    darkbeard = { "darkbeard", "rauden" },
    soulreaper = { "soulreaper" },
    cursedcaptain = { "cursedcaptain" },
    factory = { "factory", "nhamay" },
    castle = { "castle", "raidcastle", "pirateraid" },
}

local WRAPPER_KEYS = {
    pool = true,
    data = true,
    servers = true,
    items = true,
    results = true,
    list = true,
}

local META_KEYS = {
    meta = true,
    stats = true,
    status = true,
    message = true,
    error = true,
    count = true,
    total = true,
    updatedat = true,
    timestamp = true,
    ok = true,
    success = true,
}

-- =========================
-- HÀM TIỆN ÍCH & ĐỌC API JSON UTF-8
-- =========================
local function trim(str)
    if type(str) ~= "string" then
        return ""
    end
    return str:match("^%s*(.-)%s*$") or ""
end

local function stripUtf8Bom(str)
    if type(str) ~= "string" then
        return ""
    end
    return (str:gsub("^\239\187\191", ""))
end

local function normalizeText(str)
    if type(str) ~= "string" then
        return ""
    end
    local s = str:lower()
    local map = {
        ["À"]="a",["Á"]="a",["Ả"]="a",["Ã"]="a",["Ạ"]="a",
        ["Ă"]="a",["Ằ"]="a",["Ắ"]="a",["Ẳ"]="a",["Ẵ"]="a",["Ặ"]="a",
        ["Â"]="a",["Ầ"]="a",["Ấ"]="a",["Ẩ"]="a",["Ẫ"]="a",["Ậ"]="a",
        ["È"]="e",["É"]="e",["Ẻ"]="e",["Ẽ"]="e",["Ẹ"]="e",
        ["Ê"]="e",["Ề"]="e",["Ế"]="e",["Ể"]="e",["Ễ"]="e",["Ệ"]="e",
        ["Ì"]="i",["Í"]="i",["Ỉ"]="i",["Ĩ"]="i",["Ị"]="i",
        ["Ò"]="o",["Ó"]="o",["Ỏ"]="o",["Õ"]="o",["Ọ"]="o",
        ["Ô"]="o",["Ồ"]="o",["Ố"]="o",["Ổ"]="o",["Ỗ"]="o",["Ộ"]="o",
        ["Ơ"]="o",["Ờ"]="o",["Ớ"]="o",["Ở"]="o",["Ỡ"]="o",["Ợ"]="o",
        ["Ù"]="u",["Ú"]="u",["Ủ"]="u",["Ũ"]="u",["Ụ"]="u",
        ["Ư"]="u",["Ừ"]="u",["Ứ"]="u",["Ử"]="u",["Ữ"]="u",["Ự"]="u",
        ["Ỳ"]="y",["Ý"]="y",["Ỷ"]="y",["Ỹ"]="y",["Ỵ"]="y",
        ["Đ"]="d",
        ["à"]="a",["á"]="a",["ả"]="a",["ã"]="a",["ạ"]="a",
        ["ă"]="a",["ằ"]="a",["ắ"]="a",["ẳ"]="a",["ẵ"]="a",["ặ"]="a",
        ["â"]="a",["ầ"]="a",["ấ"]="a",["ẩ"]="a",["ẫ"]="a",["ậ"]="a",
        ["è"]="e",["é"]="e",["ẻ"]="e",["ẽ"]="e",["ẹ"]="e",
        ["ê"]="e",["ề"]="e",["ế"]="e",["ể"]="e",["ễ"]="e",["ệ"]="e",
        ["ì"]="i",["í"]="i",["ỉ"]="i",["ĩ"]="i",["ị"]="i",
        ["ò"]="o",["ó"]="o",["ỏ"]="o",["õ"]="o",["ọ"]="o",
        ["ô"]="o",["ồ"]="o",["ố"]="o",["ổ"]="o",["ỗ"]="o",["ộ"]="o",
        ["ơ"]="o",["ờ"]="o",["ớ"]="o",["ở"]="o",["ỡ"]="o",["ợ"]="o",
        ["ù"]="u",["ú"]="u",["ủ"]="u",["ũ"]="u",["ụ"]="u",
        ["ư"]="u",["ừ"]="u",["ứ"]="u",["ử"]="u",["ữ"]="u",["ự"]="u",
        ["ỳ"]="y",["ý"]="y",["ỷ"]="y",["ỹ"]="y",["ỵ"]="y",
        ["đ"]="d",
    }
    for k, v in pairs(map) do
        s = s:gsub(k, v)
    end
    return (s:gsub("[^%w]", ""))
end

local function formatRemaining(sec)
    sec = math.max(0, math.floor(sec))
    local h = math.floor(sec / 3600)
    local m = math.floor((sec % 3600) / 60)
    local s = sec % 60
    if h > 0 then
        return string.format("%dh%02dm", h, m)
    elseif m > 0 then
        return string.format("%dm%02ds", m, s)
    end
    return string.format("%ds", s)
end

local function httpGetUtf8(url)
    local req = (type(request) == "function" and request)
        or (type(http_request) == "function" and http_request)
        or (syn and type(syn.request) == "function" and syn.request)
        or (http and type(http.request) == "function" and http.request)

    if req then
        local ok, res = pcall(req, {
            Url = url,
            Method = "GET",
            Headers = {
                ["Accept"] = "application/json; charset=utf-8",
            },
        })
        if ok and type(res) == "table" then
            local status = tonumber(res.StatusCode)
            if status and (status < 200 or status >= 300) then
                return false, "HTTP " .. tostring(status)
            end
            if type(res.Body) == "string" then
                return true, stripUtf8Bom(res.Body)
            end
        end
    end

    local ok, body = pcall(function()
        return game:HttpGet(url)
    end)
    if ok and type(body) == "string" then
        return true, stripUtf8Bom(body)
    end
    return false, tostring(body)
end

local function pickFirst(tbl, keys)
    for _, key in ipairs(keys) do
        local v = tbl[key]
        if v ~= nil and v ~= "" then
            return v
        end
    end
    return nil
end

local function isArray(tbl)
    if type(tbl) ~= "table" then
        return false
    end
    local count = 0
    for k in pairs(tbl) do
        if type(k) ~= "number" or k < 1 or math.floor(k) ~= k then
            return false
        end
        count = count + 1
    end
    return count > 0 and count == #tbl
end

local function parsePlayerCount(rawPlaying, rawMax)
    local playing = tonumber(rawPlaying)
    local maxPlayers = tonumber(rawMax)

    if not playing and type(rawPlaying) == "string" then
        local p, m = rawPlaying:match("(%d+)%s*/%s*(%d+)")
        if p then
            playing = tonumber(p)
            maxPlayers = maxPlayers or tonumber(m)
        else
            playing = tonumber(rawPlaying:match("(%d+)"))
        end
    end
    return playing, maxPlayers
end

local function parseEndTime(entry)
    local rawTs = pickFirst(entry, {
        "endTime", "end_time", "endtime", "expiresAt", "expires_at",
        "expireAt", "expire_at", "endAt", "end_at",
    })
    local now = os.time()

    if rawTs ~= nil then
        local num = tonumber(rawTs)
        if num then
            if num > 1e12 then
                return math.floor(num / 1000) -- Unix mili-giây
            elseif num > 1e9 then
                return math.floor(num) -- Unix giây
            elseif num > 0 then
                return now + math.floor(num)
            end
        elseif type(rawTs) == "string" then
            local iso = trim(rawTs)
            if iso:match("^%d%d%d%d%-%d%d%-%d%d") then
                local ok, dt = pcall(function()
                    return DateTime.fromIsoDate(iso)
                end)
                if ok and dt then
                    return dt.UnixTimestamp
                end
            end
            local h, m, s = iso:match("^(%d+):(%d+):(%d+)$")
            if h then
                return now + tonumber(h) * 3600 + tonumber(m) * 60 + tonumber(s)
            end
            local mm, ss = iso:match("^(%d+):(%d+)$")
            if mm then
                return now + tonumber(mm) * 60 + tonumber(ss)
            end
            local dm = iso:lower():match("(%d+)%s*m")
            local ds = iso:lower():match("(%d+)%s*s")
            local dh = iso:lower():match("(%d+)%s*h")
            if dh or dm or ds then
                return now + (tonumber(dh) or 0) * 3600 + (tonumber(dm) or 0) * 60 + (tonumber(ds) or 0)
            end
        end
    end

    local rawLeft = pickFirst(entry, {
        "timeLeft", "time_left", "remaining", "remainingSeconds", "ttl", "secondsLeft",
    })
    if rawLeft ~= nil then
        local leftNum = tonumber(rawLeft)
        if leftNum and leftNum >= 0 then
            return now + math.floor(leftNum)
        elseif type(rawLeft) == "string" then
            local low = rawLeft:lower()
            local dh = low:match("(%d+)%s*h")
            local dm = low:match("(%d+)%s*m")
            local ds = low:match("(%d+)%s*s")
            if dh or dm or ds then
                return now + (tonumber(dh) or 0) * 3600 + (tonumber(dm) or 0) * 60 + (tonumber(ds) or 0)
            end
        end
    end

    return nil
end

local function toCandidate(entry, fallbackPlaceId, inheritedName)
    if type(entry) == "string" then
        local id = entry:gsub("%s+", "")
        if id ~= "" then
            return {
                jobId = id,
                name = inheritedName or "",
                placeId = fallbackPlaceId,
            }
        end
        return nil
    end

    if type(entry) ~= "table" then
        return nil
    end

    local rawId = pickFirst(entry, {
        "jobId", "JobId", "job_id", "jobid", "id", "serverId", "ServerId", "server_id",
    })
    if type(rawId) ~= "string" then
        return nil
    end

    local id = rawId:gsub("%s+", "")
    if id == "" then
        return nil
    end

    local rawName = pickFirst(entry, {
        "name", "Name", "serverName", "server_name",
        "event", "Event", "eventName", "event_name", "title", "Title", "type",
    })
    local nameStr = (type(rawName) == "string" and trim(rawName)) or (inheritedName or "")

    local rawPlaying = pickFirst(entry, {
        "playing", "players", "Players", "playerCount", "player_count", "player", "count",
    })
    local rawMax = pickFirst(entry, {
        "maxPlayers", "max_players", "maxPlayer", "capacity",
    })
    local playing, maxPlayers = parsePlayerCount(rawPlaying, rawMax)

    return {
        jobId = id,
        name = nameStr,
        placeId = tonumber(pickFirst(entry, { "placeId", "PlaceId", "place_id", "placeid", "place" })),
        playing = playing,
        maxPlayers = maxPlayers,
        ping = tonumber(pickFirst(entry, { "ping", "latency" })),
        endTime = parseEndTime(entry),
    }
end

local function extractCandidates(decoded, fallbackPlaceId)
    local candidates = {}

    local function pushList(list, inheritedName)
        for _, item in ipairs(list) do
            local c = toCandidate(item, fallbackPlaceId, inheritedName)
            if c then
                table.insert(candidates, c)
            end
        end
    end

    if isArray(decoded) then
        pushList(decoded, nil)
    elseif type(decoded) == "table" then
        local direct = toCandidate(decoded, fallbackPlaceId, nil)
        if direct then
            table.insert(candidates, direct)
        end

        for _, listKey in ipairs({ "pool", "data", "servers", "items", "results", "list" }) do
            local nested = decoded[listKey]
            if isArray(nested) then
                pushList(nested, nil)
            elseif type(nested) == "table" then
                local single = toCandidate(nested, fallbackPlaceId, nil)
                if single then
                    table.insert(candidates, single)
                end
            end
        end

        -- Hỗ trợ API nhóm theo key tên sự kiện (ví dụ: { "FullMoon": [ ... ] })
        for k, v in pairs(decoded) do
            local keyLower = type(k) == "string" and k:lower() or ""
            if type(k) == "string" and not WRAPPER_KEYS[keyLower] and not META_KEYS[keyLower] then
                if isArray(v) then
                    pushList(v, trim(k))
                elseif type(v) == "table" then
                    local single = toCandidate(v, fallbackPlaceId, trim(k))
                    if single then
                        table.insert(candidates, single)
                    end
                end
            end
        end
    end

    return candidates
end

local function matchesEventFilter(candidate, targetEvent)
    if targetEvent == "Tất cả" or trim(targetEvent) == "" then
        return true
    end
    local targetNorm = normalizeText(targetEvent)
    local candNorm = normalizeText(candidate.name or "")
    if candNorm == "" then
        return false
    end
    if candNorm == targetNorm then
        return true
    end
    if #targetNorm >= 3 and string.find(candNorm, targetNorm, 1, true) then
        return true
    end
    local aliases = EVENT_ALIASES[targetNorm]
    if aliases then
        for _, alias in ipairs(aliases) do
            if string.find(candNorm, alias, 1, true) then
                return true
            end
        end
    end
    return false
end

local function isExpired(c, now)
    if c.endTime == nil then
        return false
    end
    return c.endTime <= now
end

local function filterAndOrderServers(candidates, mode, currentJobId, triedIds, targetEvent)
    local list = {}
    local seen = {}
    local now = os.time()

    for _, c in ipairs(candidates) do
        local isCurrent = (currentJobId ~= "" and c.jobId == currentJobId)
        local isFull = (c.playing ~= nil and c.maxPlayers ~= nil and c.playing >= c.maxPlayers)
        local eventOk = matchesEventFilter(c, targetEvent)
        if not isCurrent and not isFull and not isExpired(c, now) and eventOk and not triedIds[c.jobId] and not seen[c.jobId] then
            seen[c.jobId] = true
            table.insert(list, c)
        end
    end

    if mode == "least" then
        table.sort(list, function(a, b)
            local ap = a.playing or math.huge
            local bp = b.playing or math.huge
            if ap ~= bp then
                return ap < bp
            end
            return (a.ping or math.huge) < (b.ping or math.huge)
        end)
    elseif mode == "ping" then
        table.sort(list, function(a, b)
            local al = a.ping or math.huge
            local bl = b.ping or math.huge
            if al ~= bl then
                return al < bl
            end
            return (a.playing or math.huge) < (b.playing or math.huge)
        end)
    elseif mode == "random" then
        for i = #list, 2, -1 do
            local j = math.random(1, i)
            list[i], list[j] = list[j], list[i]
        end
    end

    return list
end

local function formatCandidateMeta(c, now)
    local parts = {}
    if c.playing and c.maxPlayers then
        table.insert(parts, tostring(c.playing) .. "/" .. tostring(c.maxPlayers) .. " người")
    elseif c.playing then
        table.insert(parts, tostring(c.playing) .. " người")
    end
    if c.ping then
        table.insert(parts, tostring(c.ping) .. "ms")
    end
    if c.endTime then
        local left = c.endTime - now
        if left > 0 then
            table.insert(parts, "còn " .. formatRemaining(left))
        else
            table.insert(parts, "đã hết hạn")
        end
    end
    if #parts > 0 then
        return table.concat(parts, " | ")
    end
    return ""
end

-- =========================
-- KIỂM TRA SỰ KIỆN CÒN TỒN TẠI Ở SERVER HIỆN TẠI
-- =========================
local function getFileFuncs()
    local wf = type(writefile) == "function" and writefile or nil
    local rf = type(readfile) == "function" and readfile or nil
    local isf = type(isfile) == "function" and isfile or nil
    return wf, rf, isf
end

-- =========================
-- TRẠNG THÁI CHUNG
-- =========================
local places = {
    { Name = "Hiện tại", Id = game.PlaceId },
    { Name = "Sea 1", Id = 2753915549 },
    { Name = "Sea 2", Id = 4442272183 },
    { Name = "Sea 3", Id = 7449423635 },
}

local selectModes = {
    { Key = "least", Label = "Ít người" },
    { Key = "ping", Label = "Ping thấp" },
    { Key = "random", Label = "Ngẫu nhiên" },
    { Key = "first", Label = "Đầu tiên" },
}

local selectedPlaceIndex = 1
local selectedPlaceId = places[1].Id
local selectedEvent = "Tất cả"
local modeIndex = 1

local lastCandidates = {}
local availableEvents = {}
local selectedJobId = ""
local rowMetaRefs = {}

-- =========================
-- GIAO DIỆN (GUI)
-- =========================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "BFJobIdJoiner"
screenGui.ResetOnSpawn = false
screenGui.Parent = parentGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 360, 0, 472)
frame.Position = UDim2.new(0.5, -180, 0.5, -236)
frame.BackgroundColor3 = Color3.fromRGB(248, 249, 252)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 8)
frameCorner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -44, 0, 26)
title.Position = UDim2.new(0, 46, 0, 4)
title.BackgroundTransparency = 1
title.Text = "GIN   /   Danh sách server"
title.TextColor3 = Color3.fromRGB(36, 44, 60)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = frame

-- Chân dung tóc bạc, mắt xanh và cổ áo cao.
local portrait = {
    "......ii.i....", "....iissisi...", "...isswwssi...",
    "..iswwwwwssi..", ".iswwwswssssi.", "..iswsiwsissi.",
    "..isiifssffsi.", "...iifbifbifi.", "....ifffeffi..",
    ".....iffefi...", "....iikffkii..", "...ikkkiikkki.",
    "..ikkkskkkskki",
}
local ink = {i="273043", s="BCC9DA", w="FFFFFF", f="F2D6C8", b="487799", e="CCADA6", k="424F67"}
for y, line in ipairs(portrait) do
    for x = 1, #line do
        local shade = ink[line:sub(x,x)]
        if shade then
            local pixel = Instance.new("Frame")
            pixel.BorderSizePixel = 0
            pixel.BackgroundColor3 = Color3.fromHex(shade)
            pixel.Size = UDim2.fromOffset(2,2)
            pixel.Position = UDim2.fromOffset(8+x*2, 2+y*2)
            pixel.Parent = frame
        end
    end
end

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 24, 0, 24)
closeBtn.Position = UDim2.new(1, -30, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(180, 60, 60)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.Parent = frame
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

-- Ô Job ID thủ công
local inputBox = Instance.new("TextBox")
inputBox.Size = UDim2.new(1, -20, 0, 52)
inputBox.Position = UDim2.new(0, 10, 0, 34)
inputBox.BackgroundColor3 = Color3.fromRGB(45, 48, 56)
inputBox.Text = ""
inputBox.PlaceholderText = "Job ID (tự điền khi chọn từ danh sách hoặc dán tay)..."
inputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
inputBox.PlaceholderColor3 = Color3.fromRGB(155, 160, 172)
inputBox.ClearTextOnFocus = false
inputBox.Font = Enum.Font.Gotham
inputBox.TextSize = 12
inputBox.TextTruncate = Enum.TextTruncate.AtEnd
inputBox.Parent = frame
Instance.new("UICorner", inputBox).CornerRadius = UDim.new(0, 6)

-- Hàng chọn Sea
local seaButtons = {}
local seaBtnWidth = (340 - 15) / 4
for i, info in ipairs(places) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, seaBtnWidth, 0, 24)
    btn.Position = UDim2.new(0, 10 + (i - 1) * (seaBtnWidth + 5), 0, 67)
    btn.BackgroundColor3 = (i == 1) and Color3.fromRGB(58, 130, 246) or Color3.fromRGB(50, 54, 64)
    btn.Text = info.Name
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 11
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    seaButtons[i] = btn
end

-- Hàng nhập link API + nút Tải API
local apiUrlBox = Instance.new("TextBox")
apiUrlBox.Size = UDim2.new(0, 258, 0, 28)
apiUrlBox.Position = UDim2.new(0, 10, 0, 96)
apiUrlBox.BackgroundColor3 = Color3.fromRGB(45, 48, 56)
apiUrlBox.Text = DEFAULT_API_URL
apiUrlBox.PlaceholderText = "Dán link API JSON UTF-8 vào đây..."
apiUrlBox.TextColor3 = Color3.fromRGB(255, 255, 255)
apiUrlBox.PlaceholderColor3 = Color3.fromRGB(155, 160, 172)
apiUrlBox.ClearTextOnFocus = false
apiUrlBox.Font = Enum.Font.Gotham
apiUrlBox.TextSize = 12
apiUrlBox.TextTruncate = Enum.TextTruncate.AtEnd
apiUrlBox.Parent = frame
Instance.new("UICorner", apiUrlBox).CornerRadius = UDim.new(0, 6)

local refreshBtn = Instance.new("TextButton")
refreshBtn.Size = UDim2.new(0, 76, 0, 28)
refreshBtn.Position = UDim2.new(0, 274, 0, 96)
refreshBtn.BackgroundColor3 = Color3.fromRGB(70, 82, 105)
refreshBtn.Text = "Tải API"
refreshBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
refreshBtn.Font = Enum.Font.GothamBold
refreshBtn.TextSize = 12
refreshBtn.Parent = frame
Instance.new("UICorner", refreshBtn).CornerRadius = UDim.new(0, 6)

-- Hàng chọn Sự kiện + Chế độ chọn
local eventDropBtn = Instance.new("TextButton")
eventDropBtn.Size = UDim2.new(0, 212, 0, 26)
eventDropBtn.Position = UDim2.new(0, 10, 0, 129)
eventDropBtn.BackgroundColor3 = Color3.fromRGB(54, 60, 74)
eventDropBtn.Text = "Sự kiện: Tất cả  ▼"
eventDropBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
eventDropBtn.Font = Enum.Font.GothamMedium
eventDropBtn.TextSize = 11
eventDropBtn.TextTruncate = Enum.TextTruncate.AtEnd
eventDropBtn.Parent = frame
Instance.new("UICorner", eventDropBtn).CornerRadius = UDim.new(0, 6)

local modeBtn = Instance.new("TextButton")
modeBtn.Size = UDim2.new(0, 122, 0, 26)
modeBtn.Position = UDim2.new(0, 228, 0, 129)
modeBtn.BackgroundColor3 = Color3.fromRGB(70, 76, 92)
modeBtn.Text = "Lọc: " .. selectModes[modeIndex].Label
modeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
modeBtn.Font = Enum.Font.GothamMedium
modeBtn.TextSize = 11
modeBtn.Parent = frame
Instance.new("UICorner", modeBtn).CornerRadius = UDim.new(0, 6)

local joinBtn = Instance.new("TextButton")
joinBtn.Size = UDim2.new(1, -20, 0, 52)
joinBtn.Position = UDim2.new(0, 10, 0, 163)
joinBtn.BackgroundColor3 = Color3.fromRGB(52, 65, 88)
joinBtn.Text = "Join theo Job ID"
joinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
joinBtn.Font = Enum.Font.GothamBold
joinBtn.TextSize = 12
joinBtn.Parent = frame
Instance.new("UICorner", joinBtn).CornerRadius = UDim.new(0, 6)

-- Tiêu đề danh sách server
local listHeaderLabel = Instance.new("TextLabel")
listHeaderLabel.Size = UDim2.new(0, 260, 0, 16)
listHeaderLabel.Position = UDim2.new(0, 10, 0, 224)
listHeaderLabel.BackgroundTransparency = 1
listHeaderLabel.Text = "Danh sách server từ API:"
listHeaderLabel.TextColor3 = Color3.fromRGB(49, 59, 75)
listHeaderLabel.Font = Enum.Font.GothamMedium
listHeaderLabel.TextSize = 11
listHeaderLabel.TextXAlignment = Enum.TextXAlignment.Left
listHeaderLabel.Parent = frame

local listCountLabel = Instance.new("TextLabel")
listCountLabel.Size = UDim2.new(0, 80, 0, 16)
listCountLabel.Position = UDim2.new(1, -90, 0, 224)
listCountLabel.BackgroundTransparency = 1
listCountLabel.Text = "0 server"
listCountLabel.TextColor3 = Color3.fromRGB(75, 86, 104)
listCountLabel.Font = Enum.Font.Gotham
listCountLabel.TextSize = 11
listCountLabel.TextXAlignment = Enum.TextXAlignment.Right
listCountLabel.Parent = frame

-- Khung cuộn hiển thị danh sách server (Name + Job ID)
local serverListFrame = Instance.new("ScrollingFrame")
serverListFrame.Size = UDim2.new(1, -20, 0, 180)
serverListFrame.Position = UDim2.new(0, 10, 0, 242)
serverListFrame.BackgroundColor3 = Color3.fromRGB(22, 24, 30)
serverListFrame.BorderSizePixel = 0
serverListFrame.ScrollBarThickness = 5
serverListFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
serverListFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
serverListFrame.Parent = frame
Instance.new("UICorner", serverListFrame).CornerRadius = UDim.new(0, 6)

local listPad = Instance.new("UIPadding", serverListFrame)
listPad.PaddingTop = UDim.new(0, 4)
listPad.PaddingBottom = UDim.new(0, 4)
listPad.PaddingLeft = UDim.new(0, 4)
listPad.PaddingRight = UDim.new(0, 6)

local listLayout = Instance.new("UIListLayout", serverListFrame)
listLayout.Padding = UDim.new(0, 4)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- Nhãn trạng thái
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -20, 0, 38)
statusLabel.Position = UDim2.new(0, 10, 0, 428)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Sẵn sàng"
statusLabel.TextColor3 = Color3.fromRGB(57,65,82)
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 11
statusLabel.TextWrapped = true
statusLabel.TextYAlignment = Enum.TextYAlignment.Top
statusLabel.Parent = frame

-- Dropdown chọn sự kiện (hiển thị đè lên phía trên khi bấm eventDropBtn)
local eventDropdown = Instance.new("ScrollingFrame")
eventDropdown.Size = UDim2.new(0, 212, 0, 160)
eventDropdown.Position = UDim2.new(0, 10, 0, 157)
eventDropdown.BackgroundColor3 = Color3.fromRGB(36, 40, 50)
eventDropdown.BorderSizePixel = 0
eventDropdown.ScrollBarThickness = 4
eventDropdown.CanvasSize = UDim2.new(0, 0, 0, 0)
eventDropdown.AutomaticCanvasSize = Enum.AutomaticSize.Y
eventDropdown.Visible = false
eventDropdown.ZIndex = 20
eventDropdown.Active = true
eventDropdown.Parent = frame
Instance.new("UICorner", eventDropdown).CornerRadius = UDim.new(0, 6)

local dropStroke = Instance.new("UIStroke", eventDropdown)
dropStroke.Color = Color3.fromRGB(88, 102, 130)
dropStroke.Thickness = 1

local dropPad = Instance.new("UIPadding", eventDropdown)
dropPad.PaddingTop = UDim.new(0, 4)
dropPad.PaddingBottom = UDim.new(0, 4)
dropPad.PaddingLeft = UDim.new(0, 4)
dropPad.PaddingRight = UDim.new(0, 6)

local dropLayout = Instance.new("UIListLayout", eventDropdown)
dropLayout.Padding = UDim.new(0, 3)
dropLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- =========================
-- HÀM CẬP NHẬT GIAO DIỆN & LOGIC CHÍNH
-- =========================
local function setStatus(msg, color)
    if statusLabel.Parent then
        statusLabel.Text = msg
        statusLabel.TextColor3 = color and color:Lerp(Color3.new(0,0,0), 0.55) or Color3.fromRGB(57,65,82)
    end
end

local function updateSeaButtons()
    for i, b in ipairs(seaButtons) do
        b.BackgroundColor3 = (i == selectedPlaceIndex)
            and Color3.fromRGB(58, 130, 246)
            or Color3.fromRGB(50, 54, 64)
    end
end

local function updateEventButtonText()
    local arrow = eventDropdown.Visible and "  ▲" or "  ▼"
    eventDropBtn.Text = "Sự kiện: " .. selectedEvent .. arrow
end

local function saveConfig()
    local wf = getFileFuncs()
    if not wf then
        return
    end
    local payload = {
        apiUrl = trim(apiUrlBox.Text),
        selectedEvent = selectedEvent,
        modeIndex = modeIndex,
        selectedPlaceIndex = selectedPlaceIndex,
    }
    pcall(function()
        wf(CONFIG_FILE, HttpService:JSONEncode(payload))
    end)
end

local function loadConfig()
    local _, rf, isf = getFileFuncs()
    if not rf or (isf and not isf(CONFIG_FILE)) then
        return nil
    end
    local ok, raw = pcall(rf, CONFIG_FILE)
    if not ok or type(raw) ~= "string" then
        return nil
    end
    local decOk, data = pcall(function()
        return HttpService:JSONDecode(raw)
    end)
    if decOk and type(data) == "table" then
        return data
    end
    return nil
end

local function safeTeleport(placeId, jobId)
    local targetPlaceId = tonumber(placeId)
    local targetJobId = trim(jobId)
    if not targetPlaceId or targetPlaceId <= 0 then
        return false, "Place ID không hợp lệ."
    end
    if targetJobId == "" then
        return false, "Job ID đang trống."
    end
    if game.JobId ~= "" and targetJobId == game.JobId then
        return false, "Bạn đang ở server này."
    end
    saveConfig()
    return pcall(function()
        TeleportService:TeleportToPlaceInstance(targetPlaceId, targetJobId, LocalPlayer)
    end)
end

local function collectAvailableEvents(candidates)
    local list = {}
    local seen = {}

    local function addEvent(evName)
        local clean = trim(evName)
        if clean == "" then
            return
        end
        local norm = normalizeText(clean)
        if norm == "" then
            norm = clean:lower()
        end
        if not seen[norm] then
            seen[norm] = true
            table.insert(list, clean)
        end
    end

    for _, preset in ipairs(PRESET_EVENTS) do
        addEvent(preset)
    end
    for _, c in ipairs(candidates) do
        if c.name and c.name ~= "" then
            addEvent(c.name)
        end
    end
    availableEvents = list
end

local renderServerList -- khai báo trước

local function rebuildEventDropdown()
    for _, child in ipairs(eventDropdown:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end

    for i, evName in ipairs(availableEvents) do
        local isSelected = (normalizeText(evName) == normalizeText(selectedEvent))
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, 0, 0, 24)
        btn.BackgroundColor3 = isSelected and Color3.fromRGB(58, 130, 246) or Color3.fromRGB(48, 53, 66)
        btn.Text = "  " .. evName
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Font = isSelected and Enum.Font.GothamBold or Enum.Font.Gotham
        btn.TextSize = 11
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.TextTruncate = Enum.TextTruncate.AtEnd
        btn.LayoutOrder = i
        btn.ZIndex = 21
        btn.Parent = eventDropdown
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

        btn.MouseButton1Click:Connect(function()
            selectedEvent = evName
            eventDropdown.Visible = false
            updateEventButtonText()
            saveConfig()
            renderServerList()
            setStatus("Đã chọn sự kiện: " .. selectedEvent, Color3.fromRGB(160, 210, 255))
        end)
    end
end

renderServerList = function()
    for _, child in ipairs(serverListFrame:GetChildren()) do
        if child:IsA("Frame") or child:IsA("TextLabel") then
            child:Destroy()
        end
    end
    rowMetaRefs = {}

    local filtered = filterAndOrderServers(lastCandidates, selectModes[modeIndex].Key, game.JobId, {}, selectedEvent)

    listCountLabel.Text = tostring(#filtered) .. " server"

    if #filtered == 0 then
        local empty = Instance.new("TextLabel")
        empty.Size = UDim2.new(1, -4, 0, 40)
        empty.BackgroundTransparency = 1
        empty.Text = (#lastCandidates == 0)
            and "Chưa có dữ liệu. Nhập link API rồi bấm Tải API."
            or ("Không có server nào khớp sự kiện: " .. selectedEvent)
        empty.TextColor3 = Color3.fromRGB(145, 152, 168)
        empty.Font = Enum.Font.Gotham
        empty.TextSize = 11
        empty.TextWrapped = true
        empty.Parent = serverListFrame
        return
    end

    local now = os.time()
    for i, c in ipairs(filtered) do
        local isCurrent = (game.JobId ~= "" and c.jobId == game.JobId)
        local isSelected = (selectedJobId ~= "" and c.jobId == selectedJobId)
        local expired = isExpired(c, now)

        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, 0, 0, 46)
        row.BackgroundColor3 = isSelected and Color3.fromRGB(45, 62, 92) or Color3.fromRGB(34, 38, 48)
        row.BorderSizePixel = 0
        row.LayoutOrder = i
        row.Parent = serverListFrame
        Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)

        if isSelected or isCurrent then
            local stroke = Instance.new("UIStroke", row)
            stroke.Color = isCurrent and Color3.fromRGB(46, 190, 100) or Color3.fromRGB(78, 150, 255)
            stroke.Thickness = 1
        end

        local selectHit = Instance.new("TextButton")
        selectHit.Size = UDim2.new(1, -56, 1, 0)
        selectHit.Position = UDim2.new(0, 0, 0, 0)
        selectHit.BackgroundTransparency = 1
        selectHit.Text = ""
        selectHit.Parent = row

        local displayName = (c.name ~= "" and c.name) or "Server (không tên)"
        if isCurrent then
            displayName = displayName .. " [Đang ở đây]"
        end

        local nameLabel = Instance.new("TextLabel")
        nameLabel.Size = UDim2.new(1, -8, 0, 16)
        nameLabel.Position = UDim2.new(0, 6, 0, 3)
        nameLabel.BackgroundTransparency = 1
        nameLabel.Text = displayName
        nameLabel.TextColor3 = expired and Color3.fromRGB(165, 130, 130) or Color3.fromRGB(245, 247, 252)
        nameLabel.Font = Enum.Font.GothamBold
        nameLabel.TextSize = 11
        nameLabel.TextXAlignment = Enum.TextXAlignment.Left
        nameLabel.TextTruncate = Enum.TextTruncate.AtEnd
        nameLabel.Parent = selectHit

        local metaText = formatCandidateMeta(c, now)
        local metaLabel = Instance.new("TextLabel")
        metaLabel.Size = UDim2.new(1, -8, 0, 13)
        metaLabel.Position = UDim2.new(0, 6, 0, 18)
        metaLabel.BackgroundTransparency = 1
        metaLabel.Text = (metaText ~= "" and metaText) or "Không có thông tin thêm"
        metaLabel.TextColor3 = expired and Color3.fromRGB(235, 115, 115) or Color3.fromRGB(145, 200, 165)
        metaLabel.Font = Enum.Font.Gotham
        metaLabel.TextSize = 10
        metaLabel.TextXAlignment = Enum.TextXAlignment.Left
        metaLabel.TextTruncate = Enum.TextTruncate.AtEnd
        metaLabel.Parent = selectHit

        local idLabel = Instance.new("TextLabel")
        idLabel.Size = UDim2.new(1, -8, 0, 12)
        idLabel.Position = UDim2.new(0, 6, 0, 31)
        idLabel.BackgroundTransparency = 1
        idLabel.Text = c.jobId
        idLabel.TextColor3 = Color3.fromRGB(160, 168, 184)
        idLabel.Font = Enum.Font.Code
        idLabel.TextSize = 10
        idLabel.TextXAlignment = Enum.TextXAlignment.Left
        idLabel.TextTruncate = Enum.TextTruncate.AtEnd
        idLabel.Parent = selectHit

        if c.endTime then
            table.insert(rowMetaRefs, { label = metaLabel, candidate = c })
        end

        local rowJoinBtn = Instance.new("TextButton")
        rowJoinBtn.Size = UDim2.new(0, 48, 0, 30)
        rowJoinBtn.Position = UDim2.new(1, -52, 0.5, -15)
        rowJoinBtn.BackgroundColor3 = expired and Color3.fromRGB(90, 90, 100) or Color3.fromRGB(52, 65, 88)
        rowJoinBtn.Text = "Join"
        rowJoinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        rowJoinBtn.Font = Enum.Font.GothamBold
        rowJoinBtn.TextSize = 11
        rowJoinBtn.Parent = row
        Instance.new("UICorner", rowJoinBtn).CornerRadius = UDim.new(0, 5)

        selectHit.MouseButton1Click:Connect(function()
            selectedJobId = c.jobId
            inputBox.Text = c.jobId
            renderServerList()
            setStatus("Đã chọn: " .. ((c.name ~= "" and c.name) or "Server") .. " — bấm Join để vào.", Color3.fromRGB(160, 210, 255))
        end)

        rowJoinBtn.MouseButton1Click:Connect(function()
            selectedJobId = c.jobId
            inputBox.Text = c.jobId
            local targetPlace = c.placeId
            setStatus("Đang join " .. ((c.name ~= "" and c.name) or c.jobId) .. "...", Color3.fromRGB(120, 200, 255))
            local ok, err = safeTeleport(targetPlace, c.jobId)
            if not ok then
                setStatus("Lỗi join: " .. tostring(err), Color3.fromRGB(255, 110, 110))
            end
        end)
    end
end

local function readApi(apiUrl)
    local ok, bodyOrErr = httpGetUtf8(apiUrl)
    if not ok then
        return false, "Lỗi tải API: " .. tostring(bodyOrErr)
    end

    local decodeOk, decoded = pcall(function()
        return HttpService:JSONDecode(bodyOrErr)
    end)
    if not decodeOk then
        return false, "JSON không hợp lệ: " .. tostring(decoded)
    end

    return true, extractCandidates(decoded, nil)
end

local function fetchApiData()
    local sources = {trim(apiUrlBox.Text), SECOND_API_URL}
    local candidates, seen, errors = {}, {}, {}
    for index, url in ipairs(sources) do
        local ran, ok, rows = pcall(readApi, url)
        if ran and ok then
            for _, row in ipairs(rows) do
                local existing = seen[row.jobId]
                if not existing then
                    seen[row.jobId] = row
                    table.insert(candidates, row)
                elseif row.placeId and not existing.placeConflict then
                    if existing.placeId and existing.placeId ~= row.placeId then
                        existing.placeConflict = true
                        existing.placeId = nil
                    else
                        existing.placeId = row.placeId
                    end
                end
            end
        else
            table.insert(errors, "API " .. index .. " lỗi")
        end
    end
    if not screenGui.Parent then
        return false, "Đã đóng giao diện."
    end
    lastCandidates = candidates
    collectAvailableEvents(candidates)
    rebuildEventDropdown()
    renderServerList()

    if #candidates == 0 then
        return false, #errors > 0 and table.concat(errors, ", ") or "Không có Job ID hợp lệ."
    end
    return true, candidates, table.concat(errors, ", ")
end

-- KẾT NỐI SỰ KIỆN NÚT BẤM
-- =========================
for i, btn in ipairs(seaButtons) do
    btn.MouseButton1Click:Connect(function()
        selectedPlaceIndex = i
        selectedPlaceId = places[i].Id
        updateSeaButtons()
        saveConfig()
    end)
end

apiUrlBox.FocusLost:Connect(function()
    saveConfig()
end)

eventDropBtn.MouseButton1Click:Connect(function()
    eventDropdown.Visible = not eventDropdown.Visible
    updateEventButtonText()
end)

modeBtn.MouseButton1Click:Connect(function()
    modeIndex = (modeIndex % #selectModes) + 1
    modeBtn.Text = "Lọc: " .. selectModes[modeIndex].Label
    renderServerList()
    saveConfig()
end)

refreshBtn.MouseButton1Click:Connect(function()
    if trim(apiUrlBox.Text) == "" then
        setStatus("Vui lòng nhập link API JSON UTF-8!", Color3.fromRGB(255, 190, 80))
        return
    end
    setStatus("Đang tải danh sách server từ API...", Color3.fromRGB(120, 200, 255))
    task.spawn(function()
        local ok, res, warning = fetchApiData()
        if not screenGui.Parent then
            return
        end
        if ok then
            setStatus("Đã tải " .. #res .. " server." .. (warning ~= "" and (" " .. warning) or ""), Color3.fromRGB(95, 225, 145))
        else
            setStatus(tostring(res), Color3.fromRGB(255, 120, 110))
        end
    end)
end)

joinBtn.MouseButton1Click:Connect(function()
    local jobId = inputBox.Text:gsub("%s+", "")
    if jobId == "" then
        setStatus("Vui lòng nhập hoặc chọn Job ID từ danh sách!", Color3.fromRGB(255, 190, 80))
        return
    end
    setStatus("Đang chuyển server...", Color3.fromRGB(120, 200, 255))
    local targetPlace = selectedPlaceId
    for _, row in ipairs(lastCandidates) do
        if row.jobId == jobId then
            targetPlace = row.placeId
            break
        end
    end
    local ok, err = safeTeleport(targetPlace, jobId)
    if not ok then
        setStatus("Lỗi: " .. tostring(err), Color3.fromRGB(255, 110, 110))
    end
end)

local failConn = TeleportService.TeleportInitFailed:Connect(function(plr, result, errorMsg)
    if plr ~= LocalPlayer or not statusLabel.Parent then
        return
    end
    local reason = tostring(errorMsg ~= "" and errorMsg or result.Name)
        setStatus("Lỗi: " .. reason, Color3.fromRGB(255, 110, 110))
end)

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

screenGui.Destroying:Connect(function()
    if failConn then
        failConn:Disconnect()
    end
end)

-- Cập nhật đồng hồ đếm ngược cho từng dòng trong danh sách
task.spawn(function()
    while screenGui.Parent do
        task.wait(1)
        local now = os.time()
        for _, ref in ipairs(rowMetaRefs) do
            if ref.label and ref.label.Parent then
                ref.label.Text = formatCandidateMeta(ref.candidate, now)
                if ref.candidate.endTime and ref.candidate.endTime <= now then
                    ref.label.TextColor3 = Color3.fromRGB(235, 115, 115)
                end
            end
        end
    end
end)

-- =========================
-- KHỞI TẠO KHI CHẠY SCRIPT
-- =========================
local saved = loadConfig()
if saved then
    if type(saved.apiUrl) == "string" and saved.apiUrl ~= "" and trim(apiUrlBox.Text) == "" then
        apiUrlBox.Text = saved.apiUrl
    end
    if type(saved.selectedEvent) == "string" and saved.selectedEvent ~= "" then
        selectedEvent = saved.selectedEvent
    end
    if tonumber(saved.modeIndex) and selectModes[tonumber(saved.modeIndex)] then
        modeIndex = tonumber(saved.modeIndex)
    end
    if tonumber(saved.selectedPlaceIndex) and places[tonumber(saved.selectedPlaceIndex)] then
        selectedPlaceIndex = tonumber(saved.selectedPlaceIndex)
        selectedPlaceId = places[selectedPlaceIndex].Id
    end
end

updateSeaButtons()
modeBtn.Text = "Lọc: " .. selectModes[modeIndex].Label
updateEventButtonText()

collectAvailableEvents(lastCandidates)
rebuildEventDropdown()
renderServerList()

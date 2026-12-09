-- [ CuongDzHub | Auto Farm Blox Fruits (Sea 3) | White Asuna Anime UI ]
local env = type(getgenv) == "function" and getgenv() or _G
env.CuongConfig = type(env.CuongConfig) == "table" and env.CuongConfig or {}
local Cfg = env.CuongConfig
local function def(k, v)
  if Cfg[k] == nil then Cfg[k] = v end
end
if Cfg._MasteryModeV2 ~= true then
  if Cfg.BuddyMastery == 600 then Cfg.BuddyMastery = nil end
  if Cfg.BowMastery == 600 then Cfg.BowMastery = nil end
  Cfg._MasteryModeV2 = true
end
if Cfg._SafeFlightV3 ~= true then
  if type(Cfg.TweenSpeed) == "number" and Cfg.TweenSpeed > 230 then
    Cfg.TweenSpeed = 220
  end
  if Cfg.BossWaitSeconds == 7 then
    Cfg.BossWaitSeconds = 4
  end
  Cfg._SafeFlightV3 = true
end
if Cfg._BowSkillsV1 ~= true then
  Cfg.BowUseSkills = true
  Cfg._BowSkillsV1 = true
end
def("SelectTeam", "Pirates")
def("AutoHaki", true)
def("AutoTravelSea3", true)
def("AutoSetSpawn", true)
def("TweenSpeed", 220)
def("AllSkillsOnly", true)
def("BuddyMastery", 300)
def("BowMastery", 250)
def("BossUseSkills", false)
def("BossSkillKeys", {"Z", "X", "C"})
def("BuddyUseSkills", false)
def("BuddySkillKeys", {"Z"})
def("BowUseSkills", true)
def("BowSkillKeys", {"Z", "X"})
def("BowSkillHoldTime", 0.14)
def("BowSkillFinishHpPct", 0.40)
def("AutoStats", true)
def("StatMaxCap", 2800)
def("AutoRefundStats", true)
def("AutoStoreFruit", true)
def("AutoHopBoss", true)
def("BossWaitSeconds", 4)
def("HopRegion", "")
def("HopMinPlayers", 3)
def("HopCombatWait", 8)
def("ScriptFile", nil)
def("HoverMelee", 13.5)
def("HorizMelee", 1.5)
def("HoverMeleeSafeMin", 9.0)
def("FarNoDamageTimeout", 2.5)
def("HoverBoss", 16.5)
def("HorizBoss", 2.0)
def("HoverBow", 24)
def("HorizBow", 10)
def("MobHitboxSize", 36)
def("LowHpEscapePct", 0.35)
def("SafeHpResumePct", 0.75)
def("KillAuraRange", 60)
def("MasterySwordKillAura", true)
def("SwordKillAuraRange", 65)
def("SwordKillAuraDelay", 0.075)
def("SwordKillAuraMaxTargets", 10)
def("MasterySwordWeakenForBow", true)
def("MasteryBowFinishHpPct", 0.25)
def("MasterySwordName", "Buddy Sword")
def("AutoBringMob", true)
def("BringMobRadius", 260)
def("BringMaxMobs", 5)
def("BringRequireOwner", true)
def("BringPairRadius", 240)
def("TikiSearchRadius", 1600)
def("CameraAim", true)
def("MeleeAim", false)
def("FixLag", true)
def("FixLagStripTextures", true)
def("AnimeImage", nil)
def("ScriptURL", nil)
repeat task.wait() until game:IsLoaded()
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RS = game:GetService("ReplicatedStorage")
local TS = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local UIS = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local CollectionService = game:GetService("CollectionService")
local VIM = pcall(game.GetService, game, "VirtualInputManager") and game:GetService("VirtualInputManager") or nil
local VU = pcall(game.GetService, game, "VirtualUser") and game:GetService("VirtualUser") or nil
local lp = Players.LocalPlayer
repeat task.wait() until lp and lp:FindFirstChild("PlayerGui")
if type(env.CuongDzHub) == "table" and type(env.CuongDzHub.Destroy) == "function" then
  pcall(env.CuongDzHub.Destroy)
end
if type(_G.CuongDzHubInstance) == "table" and type(_G.CuongDzHubInstance.Destroy) == "function" then
  pcall(_G.CuongDzHubInstance.Destroy)
end
local Remotes = RS:WaitForChild("Remotes", 15)
local CommF = Remotes and Remotes:WaitForChild("CommF_", 15)
assert(CommF, "CuongDzHub: Không tìm thấy Remotes.CommF_")
local SEA3_PLACES = { [7449423635] = true, [100117331123089] = true }
local TIKI_CENTER = Vector3.new(-16480, 110, 380)
local TIKI_FALLBACK_PATROL = {
  CFrame.new(-16218, 35, 145),
  CFrame.new(-16465, 58, 285),
  CFrame.new(-16740, 58, 220),
  CFrame.new(-16625, 115, 540),
  CFrame.new(-16310, 115, 590),
}
local TIKI_MOBS = {
  "Isle Outlaw", "Island Boy", "Sun-kissed Warrior", "Isle Champion",
  "Serpent Hunter", "Skull Slayer",
}
local GODHUMAN_NPC_CF = CFrame.new(5379, 1105, -6150)
local PLOKSTER_CASTLE_CF = CFrame.new(-5084, 316, -3156)
local CAKE_QUEEN_FALLBACKS = {
  CFrame.new(-710, 382, -11150),
  CFrame.new(-918, 65, -10859),
}
local HYDRA_FALLBACKS = {
  CFrame.new(5021, 178, -2011),
  CFrame.new(5730, 605, 200),
  CFrame.new(5289, 1012, 392),
}
local S = {
  Destroyed = false,
  Running = true,
  Hopping = false,
  Stage = "Khởi động",
  Status = "Đang chuẩn bị...",
  Buddy = "0",
  Bow = "0",
  BuddyTarget = 300,
  BowTarget = 250,
  StatsText = "Melee: ? | Defense: ? | Sword: ? | Gun: ?",
  FruitText = "✦ Tự cất trái: sẵn sàng (đã cất 0)",
  FruitStored = 0,
  RefundTried = false,
  Rebalancing = false,
  HoldCFrame = nil,
  IsFlying = false,
  FlightGoalPos = nil,
  FlightLookCF = nil,
  FlightSpeed = 220,
  SpawnConfirmedZone = nil,
  ConfirmedSpawnValues = {},
  AimTarget = nil,
  AimActive = false,
}
local conns = {}
local function connect(sig, fn)
  local c = sig:Connect(fn)
  conns[#conns + 1] = c
  return c
end
local function say(stage, status)
  if stage then S.Stage = stage end
  if status then S.Status = status end
end
local activeTween = nil
local heldKey = nil
local function char() return lp.Character end
local function root()
  local c = char()
  return c and c:FindFirstChild("HumanoidRootPart")
end
local function humanoid()
  local c = char()
  return c and c:FindFirstChildOfClass("Humanoid")
end
local function alive()
  local c = char()
  local h = c and c:FindFirstChildOfClass("Humanoid")
  local r = c and c:FindFirstChild("HumanoidRootPart")
  return c ~= nil and c.Parent ~= nil and h ~= nil and h.Health > 0 and r ~= nil
end
local function releaseHeldInput()
  if heldKey and VIM then
    pcall(function() VIM:SendKeyEvent(false, heldKey, false, game) end)
  end
  heldKey = nil
end
local function cancelTween()
  if activeTween then
    pcall(function() activeTween:Cancel() end)
    activeTween = nil
  end
  S.IsFlying = false
end
local function clearHoldPosition()
  S.HoldCFrame = nil
  if not S.IsFlying then
    S.FlightGoalPos = nil
    S.FlightLookCF = nil
  end
end
local moverRoot, moverHum, moverAtt, moverAlign, moverOrient = nil, nil, nil, nil, nil
local savedStand, savedAutoRotate = false, true
local function releaseFlightMover()
  if moverAlign then pcall(function() moverAlign:Destroy() end); moverAlign = nil end
  if moverOrient then pcall(function() moverOrient:Destroy() end); moverOrient = nil end
  if moverAtt then pcall(function() moverAtt:Destroy() end); moverAtt = nil end
  if moverHum and moverHum.Parent then
    pcall(function()
      moverHum.PlatformStand = savedStand
      moverHum.AutoRotate = savedAutoRotate
      moverHum:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
      moverHum:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
      moverHum:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
      moverHum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
      moverHum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
    end)
  end
  if moverRoot and moverRoot.Parent then
    local oldBv = moverRoot:FindFirstChild("CuongDzStabilizer")
    if oldBv then oldBv:Destroy() end
    moverRoot.AssemblyLinearVelocity = Vector3.zero
    moverRoot.AssemblyAngularVelocity = Vector3.zero
  end
  moverRoot, moverHum = nil, nil
end
local function ensureFlightMover()
  local r, h = root(), humanoid()
  if not (r and h and alive()) then return false end
  if moverRoot ~= r or moverHum ~= h or not moverAlign or moverAlign.Parent ~= r
    or not moverOrient or moverOrient.Parent ~= r or not moverAtt or moverAtt.Parent ~= r then
    releaseFlightMover()
    moverRoot, moverHum = r, h
    savedStand, savedAutoRotate = h.PlatformStand, h.AutoRotate
    pcall(function()
      h:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
      h:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
      h:SetStateEnabled(Enum.HumanoidStateType.Climbing, false)
      h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
      h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
      if h.Sit then h.Sit = false end
      h.PlatformStand = true
      h.AutoRotate = false
    end)
    moverAtt = Instance.new("Attachment")
    moverAtt.Name = "CuongDzFlightAtt"
    moverAtt.Parent = r
    moverAlign = Instance.new("AlignPosition")
    moverAlign.Name = "CuongDzAlignPos"
    moverAlign.Mode = Enum.PositionAlignmentMode.OneAttachment
    moverAlign.Attachment0 = moverAtt
    moverAlign.MaxForce = 1e9
    moverAlign.Responsiveness = 200
    moverAlign.ApplyAtCenterOfMass = true
    moverAlign.Position = r.Position
    moverAlign.MaxVelocity = S.FlightSpeed or 275
    moverAlign.Parent = r
    moverOrient = Instance.new("AlignOrientation")
    moverOrient.Name = "CuongDzAlignRot"
    moverOrient.Mode = Enum.OrientationAlignmentMode.OneAttachment
    moverOrient.Attachment0 = moverAtt
    moverOrient.MaxTorque = 1e9
    moverOrient.Responsiveness = 200
    moverOrient.CFrame = r.CFrame.Rotation
    moverOrient.Parent = r
  end
  if h.Sit then h.Sit = false end
  h.PlatformStand = true
  h.AutoRotate = false
  if S.IsFlying then
    local animator = h:FindFirstChildOfClass("Animator")
    if animator then
      for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
        if tr.IsPlaying and (tr.Priority == Enum.AnimationPriority.Movement or tr.Priority == Enum.AnimationPriority.Core) then
          pcall(function() tr:Stop(0.1) end)
        end
      end
    end
  end
  return true
end
local function setStabilizer(enable)
  if not (enable and S.Running and not S.Destroyed and alive()) then
    releaseFlightMover()
  else
    ensureFlightMover()
  end
end
local savedCollide = setmetatable({}, { __mode = "k" })
local function restoreCollisions()
  for part, orig in pairs(savedCollide) do
    if part and part.Parent then
      pcall(function() part.CanCollide = orig end)
    end
  end
  table.clear(savedCollide)
end
local lodAnchorPart = nil
local function setLodAnchor(pos)
  if typeof(pos) ~= "Vector3" then return end
  if lodAnchorPart and lodAnchorPart.Parent then
    lodAnchorPart.Position = pos
    return
  end
  local p = Instance.new("Part")
  p.Name = "CuongDzStreamLOD"
  p.Anchored = true
  p.Transparency = 1
  p.CanCollide, p.CanTouch, p.CanQuery = false, false, false
  p.Size = Vector3.new(1, 1, 1)
  p.Position = pos
  p.Parent = Workspace.CurrentCamera or Workspace
  pcall(function() CollectionService:AddTag(p, "LoDPosition") end)
  lodAnchorPart = p
end
local function clearLodAnchor()
  if lodAnchorPart then
    pcall(function() lodAnchorPart:Destroy() end)
    lodAnchorPart = nil
  end
end
connect(RunService.PreSimulation, function()
  if S.Destroyed or not S.Running then return end
  local c = char()
  if not c or not alive() then return end
  for _, p in ipairs(c:GetDescendants()) do
    if p:IsA("BasePart") then
      if savedCollide[p] == nil then savedCollide[p] = p.CanCollide end
      if p.CanCollide then p.CanCollide = false end
    end
  end
  local goalPos = S.FlightGoalPos or (S.HoldCFrame and S.HoldCFrame.Position)
  local lookCF = S.FlightLookCF or (S.HoldCFrame and S.HoldCFrame.Rotation)
  if goalPos and ensureFlightMover() then
    local r = moverRoot
    local dist = r and (r.Position - goalPos).Magnitude or 0
    moverAlign.Enabled = true
    if S.IsFlying or S.Hopping or dist > 18 then
      moverAlign.MaxVelocity = math.min(230, S.FlightSpeed or 220)
    else
      moverAlign.MaxVelocity = 300
    end
    moverAlign.Position = goalPos
    if lookCF then
      moverOrient.Enabled = true
      moverOrient.CFrame = lookCF
    end
  elseif moverAlign then
    local r = moverRoot
    if r then
      moverAlign.MaxVelocity = 220
      moverAlign.Position = r.Position
    end
  end
end)
local nextSimAt = 0
local function refreshSimRadius()
  if os.clock() < nextSimAt then return end
  nextSimAt = os.clock() + 1.5
  pcall(function()
    if type(sethiddenproperty) == "function" then
      sethiddenproperty(lp, "SimulationRadius", math.huge)
      sethiddenproperty(lp, "MaxSimulationRadius", math.huge)
    end
  end)
end
local function isMobNetworkOwned(part)
  if Cfg.BringRequireOwner == false then return true end
  local fn = env.isnetworkowner or isnetworkowner
  if type(fn) ~= "function" then return true end
  local ok, owned = pcall(fn, part)
  return ok and owned == true
end
local function safeLookCFrame(standPos, lookPos)
  local delta = lookPos - standPos
  if math.abs(delta.X) < 0.05 and math.abs(delta.Z) < 0.05 then
    standPos = standPos + Vector3.new(0, 0, 2.5)
  end
  return CFrame.lookAt(standPos, lookPos)
end
local travel
local function positionNearTarget(targetPos, height, horizOffset, pitchToTarget)
  local r = root()
  if not r then return end
  local myPos = r.Position
  local flat = Vector3.new(myPos.X - targetPos.X, 0, myPos.Z - targetPos.Z)
  local dir = flat.Magnitude > 0.2 and flat.Unit or Vector3.new(0, 0, 1)
  local standPos = targetPos + Vector3.new(0, height, 0) + dir * math.max(1.2, horizOffset)
  if (myPos - standPos).Magnitude > 45 then
    travel(CFrame.new(standPos))
    r = root()
    if not r then return end
  end
  S.IsFlying = false
  local lookPos = pitchToTarget and targetPos or Vector3.new(targetPos.X, standPos.Y, targetPos.Z)
  local cf = safeLookCFrame(standPos, lookPos)
  S.HoldCFrame = cf
  S.FlightGoalPos = cf.Position
  S.FlightLookCF = cf.Rotation
  if ensureFlightMover() then
    moverAlign.Position = cf.Position
    moverOrient.CFrame = cf.Rotation
  end
end
local function checkLowHpRetreat(stageTitle, refPos)
  local h = humanoid()
  local r = root()
  if not (h and r and alive()) then return false end
  local maxHp = math.max(1, h.MaxHealth)
  local lowPct = tonumber(Cfg.LowHpEscapePct) or 0.35
  if (h.Health / maxHp) >= lowPct then return false end
  cancelTween()
  AimEngine:Clear()
  local safeOrigin = refPos or r.Position
  local skyPos = Vector3.new(safeOrigin.X, math.max(safeOrigin.Y, r.Position.Y) + 90, safeOrigin.Z)
  local skyCF = safeLookCFrame(skyPos, skyPos + Vector3.new(0, 0, -5))
  S.IsFlying = false
  S.HoldCFrame = skyCF
  S.FlightGoalPos = skyCF.Position
  S.FlightLookCF = skyCF.Rotation
  local resumePct = tonumber(Cfg.SafeHpResumePct) or 0.75
  while S.Running and not S.Destroyed and not S.Hopping and alive() do
    h = humanoid()
    r = root()
    if not (h and r) then break end
    local pct = h.Health / math.max(1, h.MaxHealth)
    if pct >= resumePct then break end
    S.HoldCFrame = skyCF
    S.FlightGoalPos = skyCF.Position
    S.FlightLookCF = skyCF.Rotation
    say(stageTitle, string.format("Máu thấp (%d%%) -> Đang bay lên cao hồi máu (%d%%)...",
      math.floor(pct * 100), math.floor(resumePct * 100)))
    task.wait(0.25)
  end
  return true
end
travel = function(targetCF)
  local r = root()
  if not (r and alive() and S.Running and not S.Hopping) then return false end
  cancelTween()
  local dest = targetCF.Position
  local startDist = (r.Position - dest).Magnitude
  if startDist <= 10 then
    local arriveCF = safeLookCFrame(dest, dest + Vector3.new(0, 0, -5))
    S.IsFlying = false
    S.HoldCFrame = arriveCF
    S.FlightGoalPos = dest
    S.FlightLookCF = arriveCF.Rotation
    return true
  end
  local cfgSpeed = math.clamp(tonumber(Cfg.TweenSpeed) or 220, 90, 300)
  local speed = startDist > 800 and math.min(cfgSpeed, 225) or math.min(cfgSpeed, 250)
  S.FlightSpeed = speed
  S.HoldCFrame = nil
  S.IsFlying = true
  setLodAnchor(dest)
  ensureFlightMover()
  local prevPos = r.Position
  while S.Running and not S.Destroyed and not S.Hopping and alive() do
    r = root()
    if not r then break end
    local cur = r.Position
    if (cur - prevPos).Magnitude > 400 and (cur - dest).Magnitude > (prevPos - dest).Magnitude + 250 then
      S.FlightGoalPos = cur
      if moverAlign then moverAlign.Position = cur end
      r.AssemblyLinearVelocity = Vector3.zero
      task.wait(0.5)
      r = root()
      if not (r and S.Running and not S.Hopping and alive()) then break end
      cur = r.Position
      S.FlightSpeed = 210
    end
    prevPos = cur
    local delta = dest - cur
    local dist = delta.Magnitude
    if dist <= 10 then
      break
    end
    local flat = Vector3.new(delta.X, 0, delta.Z)
    local flatDist = flat.Magnitude
    local lookDir = flatDist > 0.5 and flat.Unit or Vector3.new(0, 0, -1)
    S.FlightLookCF = CFrame.lookAt(Vector3.zero, lookDir)
    if flatDist > 140 and cur.Y < 165 and dest.Y < 165 then
      S.FlightGoalPos = Vector3.new(dest.X, 175, dest.Z)
    else
      S.FlightGoalPos = dest
    end
    task.wait(0.05)
  end
  S.IsFlying = false
  if alive() and S.Running and not S.Hopping then
    local finalCF = safeLookCFrame(dest, dest + Vector3.new(0, 0, -5))
    S.HoldCFrame = finalCF
    S.FlightGoalPos = dest
    S.FlightLookCF = finalCF.Rotation
    return true
  end
  return false
end
local nextTeamTry = 0
local nextBusoAt, nextV3At = 0, 0
local busoBusy = false
local function hasBusoActive(c)
  return c ~= nil and (c:FindFirstChild("HasBuso") ~= nil or c:GetAttribute("HasBuso") == true)
end
local function ensureBusoHaki()
  if Cfg.AutoHaki == false or S.Destroyed or not lp.Team then return end
  local c = char()
  if not (c and alive()) or hasBusoActive(c) then return end
  local now = os.clock()
  if busoBusy or now < nextBusoAt then return end
  busoBusy = true
  nextBusoAt = now + 2.2
  task.spawn(function()
    pcall(function()
      if alive() and not hasBusoActive(char()) then
        CommF:InvokeServer("Buso")
      end
    end)
    busoBusy = false
  end)
end
local function maintainBuffs(inFight)
  local c = char()
  if not (c and alive()) then return end
  ensureBusoHaki()
  local now = os.clock()
  if inFight and now >= nextV3At then
    nextV3At = now + 5
    local commE = Remotes and Remotes:FindFirstChild("CommE")
    if commE and commE:IsA("RemoteEvent") then
      pcall(function() commE:FireServer("ActivateAbility") end)
    end
  end
end
task.spawn(function()
  for _ = 1, 4 do
    if S.Destroyed then return end
    if lp.Team and alive() then
      ensureBusoHaki()
      if hasBusoActive(char()) then return end
    end
    task.wait(0.8)
  end
end)
connect(lp.CharacterAdded, function(newChar)
  task.spawn(function()
    local hrp = newChar:WaitForChild("HumanoidRootPart", 8)
    local hum = newChar:WaitForChild("Humanoid", 8)
    if not (hrp and hum) or S.Destroyed then return end
    task.wait(0.45)
    nextBusoAt = 0
    for _ = 1, 3 do
      if S.Destroyed or newChar.Parent == nil or hasBusoActive(newChar) then break end
      if S.Running then ensureBusoHaki() end
      task.wait(1.2)
    end
  end)
end)
local function ensureTeamAndReady()
  local wanted = Cfg.SelectTeam == "Marines" and "Marines" or "Pirates"
  while S.Running and not S.Destroyed do
    if lp.Team and (lp.Team.Name == "Pirates" or lp.Team.Name == "Marines") then
      if alive() and lp:GetAttribute("LoadComplete") ~= false and lp:FindFirstChild("Data") then
        ensureBusoHaki()
        return true
      end
      say(nil, "Đang chờ nhân vật hồi sinh / tải dữ liệu...")
    else
      say("Chọn phe", "Đang vào phe " .. wanted .. "...")
      if os.clock() >= nextTeamTry then
        nextTeamTry = os.clock() + 1.2
        pcall(function() CommF:InvokeServer("SetTeam", wanted) end)
      end
    end
    task.wait(0.4)
  end
  return false
end
local STAT_ORDER = { "Defense", "Melee", "Sword", "Gun" }
local TARGET_STAT_SET = { Defense = true, Melee = true, Sword = true, Gun = true }
local cappedStats = {}
local lastLevelSeen = 0
local function readStatLevels()
  local data = lp:FindFirstChild("Data")
  local statsFolder = data and data:FindFirstChild("Stats")
  local ptsObj = data and data:FindFirstChild("Points")
  local lvObj = data and data:FindFirstChild("Level")
  local pts = ptsObj and tonumber(ptsObj.Value) or 0
  local playerLv = lvObj and tonumber(lvObj.Value) or 0
  if playerLv ~= lastLevelSeen then
    lastLevelSeen = playerLv
    table.clear(cappedStats)
  end
  local levels = {}
  local allFound = statsFolder ~= nil
  for _, name in ipairs(STAT_ORDER) do
    local node = statsFolder and statsFolder:FindFirstChild(name)
    local lv = node and node:FindFirstChild("Level")
    if lv and tonumber(lv.Value) then
      levels[name] = tonumber(lv.Value)
    else
      allFound = false
      levels[name] = 1
    end
  end
  local extraFruitPts = 0
  if statsFolder then
    for _, child in ipairs(statsFolder:GetChildren()) do
      if not TARGET_STAT_SET[child.Name] then
        local lv = child:FindFirstChild("Level")
        local val = lv and tonumber(lv.Value) or 1
        if val > 1 then
          extraFruitPts += (val - 1)
        end
      end
    end
  end
  if extraFruitPts > 0 then
    S.StatsText = string.format(
      "Melee %d | Def %d | Sword %d | Gun %d | Fruit %d (dư %d)",
      levels.Melee or 0, levels.Defense or 0, levels.Sword or 0, levels.Gun or 0, extraFruitPts + 1, pts
    )
  else
    S.StatsText = string.format(
      "Melee %d | Defense %d | Sword %d | Gun %d (dư %d)",
      levels.Melee or 0, levels.Defense or 0, levels.Sword or 0, levels.Gun or 0, pts
    )
  end
  return pts, levels, allFound, extraFruitPts
end
local function distributeStatsEvenly(allowDuringRebalance)
  if S.Rebalancing and not allowDuringRebalance then return end
  local pts, levels, allFound = readStatLevels()
  if not Cfg.AutoStats or pts <= 0 or not allFound then return end
  local cap = tonumber(Cfg.StatMaxCap) or 2800
  local active = {}
  for _, name in ipairs(STAT_ORDER) do
    if not cappedStats[name] and levels[name] < cap then
      active[#active + 1] = { Name = name, Val = levels[name], Add = 0 }
    end
  end
  if #active == 0 then return end
  table.sort(active, function(a, b) return a.Val < b.Val end)
  local rem = pts
  for i = 1, #active - 1 do
    local gap = math.min(cap, active[i + 1].Val) - active[i].Val
    if gap > 0 then
      local cost = gap * i
      if rem >= cost then
        for j = 1, i do
          active[j].Val += gap
          active[j].Add += gap
        end
        rem -= cost
      else
        local each = math.floor(rem / i)
        local extra = rem % i
        for j = 1, i do
          local gain = each + (j <= extra and 1 or 0)
          active[j].Val += gain
          active[j].Add += gain
        end
        rem = 0
        break
      end
    end
  end
  if rem > 0 then
    local n = #active
    local each = math.floor(rem / n)
    local extra = rem % n
    for j = 1, n do
      local room = math.max(0, cap - active[j].Val)
      local gain = math.min(room, each + (j <= extra and 1 or 0))
      active[j].Val += gain
      active[j].Add += gain
    end
  end
  for _, item in ipairs(active) do
    if item.Add > 0 and S.Running and not S.Destroyed then
      local before = levels[item.Name]
      pcall(function() CommF:InvokeServer("AddPoint", item.Name, item.Add) end)
      task.wait(0.08)
      local _, afterLevels = readStatLevels()
      if (afterLevels[item.Name] or before) <= before then
        cappedStats[item.Name] = true
      end
    end
  end
  readStatLevels()
end
local invCache, invMastery, invAt = {}, {}, 0
local function findTool(name)
  local c = char()
  if c then
    local t = c:FindFirstChild(name)
    if t and t:IsA("Tool") then return t end
  end
  local bp = lp:FindFirstChildOfClass("Backpack")
  if bp then
    local t = bp:FindFirstChild(name)
    if t and t:IsA("Tool") then return t end
  end
  return nil
end
local function findToolByTip(tipName)
  for _, container in ipairs({ char(), lp:FindFirstChildOfClass("Backpack") }) do
    if container then
      for _, t in ipairs(container:GetChildren()) do
        if t:IsA("Tool") and (t.ToolTip == tipName or t:GetAttribute("WeaponType") == tipName) then
          return t
        end
      end
    end
  end
  return nil
end
local function refreshInventory(force)
  if not force and os.clock() - invAt < 3.5 then return end
  local ok, list = pcall(function() return CommF:InvokeServer("getInventory") end)
  if ok and type(list) == "table" then
    invAt = os.clock()
    table.clear(invCache)
    table.clear(invMastery)
    for _, it in pairs(list) do
      if type(it) == "table" and type(it.Name) == "string" then
        invCache[it.Name] = true
        if tonumber(it.Mastery) then invMastery[it.Name] = tonumber(it.Mastery) end
      end
    end
  end
end
local function hasItem(name, forceRefresh)
  if findTool(name) then return true end
  refreshInventory(forceRefresh)
  return invCache[name] == true
end
local function getMastery(name)
  local t = findTool(name)
  if t then
    local lv = t:FindFirstChild("Level")
    local val = (lv and tonumber(lv.Value)) or tonumber(t:GetAttribute("Level"))
    if val then return val end
  end
  refreshInventory(false)
  return invMastery[name] or 0
end
local function updateMasteryDisplay()
  S.Buddy = tostring(getMastery("Buddy Sword"))
  local bowName = hasItem("Venom Bow", false) and "Venom Bow" or (hasItem("Serpent Bow", false) and "Serpent Bow" or "Venom Bow")
  S.Bow = tostring(getMastery(bowName))
end
local lastLoadAt = {}
local function ensureEquipped(name)
  local c, h = char(), humanoid()
  if not (c and h and h.Health > 0) then return nil end
  local inHand = c:FindFirstChild(name)
  if inHand and inHand:IsA("Tool") then return inHand end
  local inBag = lp:FindFirstChildOfClass("Backpack") and lp.Backpack:FindFirstChild(name)
  if not inBag and hasItem(name, false) and os.clock() - (lastLoadAt[name] or 0) > 2.5 then
    lastLoadAt[name] = os.clock()
    pcall(function() CommF:InvokeServer("LoadItem", name) end)
    local waitUntil = os.clock() + 1.2
    repeat
      task.wait(0.08)
      inBag = lp:FindFirstChildOfClass("Backpack") and lp.Backpack:FindFirstChild(name)
    until inBag or os.clock() >= waitUntil
  end
  if inBag and inBag:IsA("Tool") then
    pcall(function() h:EquipTool(inBag) end)
    local deadline = os.clock() + 0.5
    repeat
      task.wait(0.04)
      inHand = c:FindFirstChild(name)
    until inHand or os.clock() >= deadline
    return inHand
  end
  return c:FindFirstChild(name)
end
local function isMeleeTool(tool)
  if not (tool and tool:IsA("Tool")) then return false end
  local tip = tostring(tool.ToolTip or "")
  local wt = tostring(tool:GetAttribute("WeaponType") or "")
  return tip == "Melee" or tip == "Combat" or wt == "Melee"
end
local function isSwordTool(tool)
  if not (tool and tool:IsA("Tool")) then return false end
  local tip = tostring(tool.ToolTip or "")
  local wt = tostring(tool:GetAttribute("WeaponType") or "")
  return tip == "Sword" or wt == "Sword"
end
local function equipBestMasterySword(preferredName)
  local tryList = {}
  if type(preferredName) == "string" and preferredName ~= "" then
    tryList[#tryList + 1] = preferredName
  end
  if type(Cfg.MasterySwordName) == "string" and Cfg.MasterySwordName ~= "" and Cfg.MasterySwordName ~= preferredName then
    tryList[#tryList + 1] = Cfg.MasterySwordName
  end
  for _, name in ipairs(tryList) do
    if hasItem(name, false) then
      local eq = ensureEquipped(name)
      if eq then return eq end
    end
  end
  local anySword = findToolByTip("Sword")
  if anySword then
    return ensureEquipped(anySword.Name)
  end
  return nil
end
local AimEngine = { InstalledMouse = false, InstalledShoot = false }
local function getAimPart()
  local c = lp.Character
  local held = c and c:FindFirstChildOfClass("Tool")
  if held and isMeleeTool(held) and Cfg.MeleeAim ~= true then
    return nil
  end
  local p = S.AimTarget
  if S.AimActive and typeof(p) == "Instance" and p:IsA("BasePart") and p.Parent then
    local m = p.Parent
    local h = m:FindFirstChildOfClass("Humanoid")
    if h and h.Health > 0 then return p end
  end
  return nil
end
function AimEngine:Install()
  if not self.InstalledMouse and type(getrawmetatable) == "function" then
    task.spawn(function()
      local mouseMod = RS:FindFirstChild("Mouse") or RS:WaitForChild("Mouse", 12)
      local okMouse, realMouse = pcall(function() return lp:GetMouse() end)
      if not (mouseMod and okMouse and realMouse) then return end
      local okReq, mouseTbl = pcall(require, mouseMod)
      if not okReq or type(mouseTbl) ~= "table" then return end
      local mt = getrawmetatable(mouseTbl)
      if type(mt) ~= "table" then return end
      local locked = type(isreadonly) == "function" and isreadonly(mt)
      if locked and type(setreadonly) ~= "function" then return end
      local oldIdx = mt.__index
      local saved = {
        Hit = rawget(mouseTbl, "Hit"),
        Target = rawget(mouseTbl, "Target"),
        X = rawget(mouseTbl, "X"),
        Y = rawget(mouseTbl, "Y"),
      }
      local function newIdx(tbl, key)
        if not S.Destroyed and S.Running and tbl == mouseTbl
          and (key == "Hit" or key == "Target" or key == "X" or key == "Y") then
          local part = getAimPart()
          if part then
            if key == "Target" then return part end
            local cam = Workspace.CurrentCamera
            local pt = part.Position + Vector3.new(0, 0.15, 0)
            if key == "Hit" then
              return cam and CFrame.new(pt, cam.CFrame.Position) * CFrame.Angles(0, math.pi, 0) or CFrame.new(pt)
            end
            if cam then
              local v = cam:WorldToViewportPoint(pt)
              return key == "X" and v.X or v.Y
            end
          end
          if saved[key] ~= nil then return saved[key] end
          return realMouse[key]
        end
        if type(oldIdx) == "function" then return oldIdx(tbl, key) end
        if type(oldIdx) == "table" then return oldIdx[key] end
      end
      if locked then setreadonly(mt, false) end
      local okSet = pcall(function()
        mt.__index = newIdx
        rawset(mouseTbl, "Hit", nil)
        rawset(mouseTbl, "Target", nil)
        rawset(mouseTbl, "X", nil)
        rawset(mouseTbl, "Y", nil)
      end)
      if locked then setreadonly(mt, true) end
      if okSet then
        self.InstalledMouse = true
        self.CleanupMouse = function()
          if locked then setreadonly(mt, false) end
          pcall(function()
            if mt.__index == newIdx then mt.__index = oldIdx end
            for k, v in pairs(saved) do rawset(mouseTbl, k, v) end
          end)
          if locked then setreadonly(mt, true) end
        end
      end
    end)
  end
  local hookFn = env.hookfunction or hookfunction or env.replaceclosure or replaceclosure
  if not self.InstalledShoot and type(hookFn) == "function" then
    self.InstalledShoot = true
    task.spawn(function()
      local mods = RS:FindFirstChild("Modules") or RS:WaitForChild("Modules", 12)
      local cu = mods and (mods:FindFirstChild("CombatUtil") or mods:WaitForChild("CombatUtil", 12))
      local st = cu and (cu:FindFirstChild("ShootTypes") or cu:WaitForChild("ShootTypes", 12))
      if not st then return end
      for _, shootName in ipairs({ "HitscanSingleShot", "Custom" }) do
        local sm = st:FindFirstChild(shootName) or st:WaitForChild(shootName, 5)
        local okReq, handler = pcall(function() return sm and require(sm) end)
        if okReq and type(handler) == "function" then
          local regKey = "_CuongDzShootHook_" .. shootName
          local entry = env[regKey]
          if not (type(entry) == "table" and entry.Source == handler and type(entry.Original) == "function") then
            entry = { Source = handler, Active = nil, Original = nil }
            local okH, orig = pcall(hookFn, handler, function(payload, weaponData, ...)
              local act = entry.Active
              local part = act and act()
              if part and type(payload) == "table" and not payload.AttackerIsMob then
                local myChar = lp.Character
                if not payload.AttackerCharacter or payload.AttackerCharacter == myChar then
                  payload.TargetPosition = part.Position
                  payload.Angles = nil
                end
              end
              return entry.Original(payload, weaponData, ...)
            end)
            if okH and type(orig) == "function" then
              entry.Original = orig
              env[regKey] = entry
            end
          end
          if entry and entry.Original then
            entry.Active = function()
              if not S.Destroyed and S.Running then return getAimPart() end
            end
          end
        end
      end
    end)
  end
end
function AimEngine:Lock(part)
  local c = lp.Character
  local held = c and c:FindFirstChildOfClass("Tool")
  if held and isMeleeTool(held) and Cfg.MeleeAim ~= true then
    self:Clear()
    return
  end
  S.AimTarget = part
  S.AimActive = part ~= nil
  if part and Cfg.CameraAim then
    local cam = Workspace.CurrentCamera
    if cam and (part.Position - cam.CFrame.Position).Magnitude > 0.5 then
      cam.CFrame = CFrame.lookAt(cam.CFrame.Position, part.Position)
    end
  end
end
function AimEngine:Clear()
  S.AimTarget = nil
  S.AimActive = false
end
function AimEngine:Destroy()
  self:Clear()
  if self.CleanupMouse then pcall(self.CleanupMouse) end
  for _, shootName in ipairs({ "HitscanSingleShot", "Custom" }) do
    local entry = env["_CuongDzShootHook_" .. shootName]
    if type(entry) == "table" then entry.Active = nil end
  end
end
AimEngine:Install()
local CombatController = nil
local nextControllerCheck = 0
local RegAttack, RegHit = nil, nil
local nextNetCheck = 0
local function getCombatController()
  if CombatController then return CombatController end
  if os.clock() < nextControllerCheck then return nil end
  nextControllerCheck = os.clock() + 2
  local folder = RS:FindFirstChild("Controllers")
  local mod = folder and folder:FindFirstChild("CombatController")
  if mod and mod:IsA("ModuleScript") then
    local ok, val = pcall(require, mod)
    if ok and type(val) == "table" and type(val.Attack) == "function" then
      CombatController = val
    end
  end
  return CombatController
end
local function resolveNetRemotes()
  if RegAttack and RegHit then return RegAttack, RegHit end
  if os.clock() < nextNetCheck then return RegAttack, RegHit end
  nextNetCheck = os.clock() + 3
  local mods = RS:FindFirstChild("Modules")
  local netContainer = mods and mods:FindFirstChild("Net")
  if netContainer then
    RegAttack = RegAttack or netContainer:FindFirstChild("RE/RegisterAttack") or netContainer:FindFirstChild("RegisterAttack")
    RegHit = RegHit or netContainer:FindFirstChild("RE/RegisterHit") or netContainer:FindFirstChild("RegisterHit")
    if (not RegAttack or not RegHit) and netContainer:IsA("ModuleScript") then
      pcall(function()
        local netMod = require(netContainer)
        if type(netMod) == "table" and type(netMod.RemoteEvent) == "function" then
          RegAttack = RegAttack or netMod:RemoteEvent("RegisterAttack")
          RegHit = RegHit or netMod:RemoteEvent("RegisterHit")
        end
      end)
    end
  end
  return RegAttack, RegHit
end
local function callNativeAttack(tool)
  local ctrl = getCombatController()
  if not (ctrl and tool and tool.Parent == char()) then return false end
  local getId = getthreadidentity or getidentity
  local setId = setthreadidentity or setidentity
  local prev, changed = nil, false
  if type(getId) == "function" and type(setId) == "function" then
    local ok, cur = pcall(getId)
    if ok and type(cur) == "number" and cur ~= 2 then
      if pcall(setId, 2) then
        prev = cur
        changed = true
      end
    end
  end
  local ok, res = pcall(ctrl.Attack, ctrl, tool, { UserInputType = Enum.UserInputType.MouseButton1 })
  if changed then pcall(setId, prev) end
  return ok and res ~= false
end
local function isValidMob(m)
  if not (m and m.Parent) then return false end
  local h = m:FindFirstChildOfClass("Humanoid")
  local r = m:FindFirstChild("HumanoidRootPart")
  return h ~= nil and h.Health > 0 and r ~= nil
end
local function getMobGroundPos(m)
  local mr = m and m:FindFirstChild("HumanoidRootPart")
  return mr and mr.Position or Vector3.zero
end
local function getMobHitPart(m)
  if not m then return nil end
  return m:FindFirstChild("Head") or m:FindFirstChild("HumanoidRootPart")
end
local function expandMobHitbox(m, isBoss)
  -- Không phóng to Hitbox / không set PlatformStand để giữ đồng bộ vị trí Client-Server
  if not isValidMob(m) then return end
  local mr = m:FindFirstChild("HumanoidRootPart")
  if mr and mr.CanCollide then
    pcall(function() mr.CanCollide = false end)
  end
end
local lastAuraSwing = 0
local function performMeleeKillAura(tool, priorityMobs, isBossFight)
  local r = root()
  if not (r and tool and tool.Parent == char()) then return end
  local range = tonumber(Cfg.KillAuraRange) or 60
  local seen, candidates = {}, {}
  local function addMob(m, prio)
    if m and not seen[m] and isValidMob(m) then
      local mr = m.HumanoidRootPart
      local d = (mr.Position - r.Position).Magnitude
      if d <= range then
        seen[m] = true
        expandMobHitbox(m, isBossFight or m.Name:find("Boss", 1, true) ~= nil)
        local hitPart = getMobHitPart(m)
        if hitPart then
          candidates[#candidates + 1] = { Mob = m, Part = hitPart, Dist = d, Prio = prio and 0 or 1 }
        end
      end
    end
  end
  if type(priorityMobs) == "table" then
    for _, m in ipairs(priorityMobs) do addMob(m, true) end
  end
  local enemies = Workspace:FindFirstChild("Enemies")
  if enemies then
    for _, m in ipairs(enemies:GetChildren()) do addMob(m, false) end
  end
  if #candidates == 0 then return end
  table.sort(candidates, function(a, b)
    if a.Prio ~= b.Prio then return a.Prio < b.Prio end
    return a.Dist < b.Dist
  end)
  local hitList = {}
  local maxT = math.max(1, tonumber(Cfg.SwordKillAuraMaxTargets) or 10)
  for i = 1, math.min(#candidates, maxT) do
    hitList[#hitList + 1] = { candidates[i].Mob, candidates[i].Part }
  end
  AimEngine:Clear()
  local now = os.clock()
  local nativeOk = false
  if now - lastAuraSwing >= 0.11 then
    lastAuraSwing = now
    nativeOk = callNativeAttack(tool)
  end
  local regAtk, regHit = resolveNetRemotes()
  if regAtk and regHit then
    pcall(function()
      regAtk:FireServer(0)
      regHit:FireServer(hitList[1][2], hitList)
    end)
  end
  pcall(function()
    local ps = lp:FindFirstChild("PlayerScripts")
    local cfScript = ps and ps:FindFirstChild("CombatFramework")
    if cfScript and type(getsenv) == "function" then
      local senv = getsenv(cfScript)
      if senv and senv._G and type(senv._G.SendHitsToServer) == "function" then
        local parts = {}
        for _, item in ipairs(hitList) do parts[#parts + 1] = item[2] end
        senv._G.SendHitsToServer(parts[1], parts)
      end
    end
  end)
  pcall(function() tool:Activate() end)
  if not nativeOk and VU then
    local cam = Workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    pcall(function() VU:ClickButton1(Vector2.new(vp.X * 0.5, vp.Y * 0.85)) end)
  end
end
local lastSwordAuraAt = 0
local lastSwordSwing = 0
local function performSwordKillAura(swordTool, priorityMobs, opts)
  opts = type(opts) == "table" and opts or {}
  local r = root()
  if not (r and swordTool and swordTool.Parent == char()) then return 0 end
  local now = os.clock()
  local delay = math.max(0.05, tonumber(Cfg.SwordKillAuraDelay) or 0.075)
  if now - lastSwordAuraAt < delay then return -1 end
  lastSwordAuraAt = now
  ensureBusoHaki()
  local range = tonumber(Cfg.SwordKillAuraRange) or tonumber(Cfg.KillAuraRange) or 65
  local maxTargets = math.max(1, tonumber(Cfg.SwordKillAuraMaxTargets) or 10)
  local isBossFight = opts.IsBoss == true
  local minHpPct = tonumber(opts.MinHpPct) or 0
  local blacklist = opts.Blacklist
  local seen, candidates = {}, {}
  local function addMob(m, prio)
    if not (m and not seen[m] and isValidMob(m)) then return end
    if blacklist and blacklist[m] and now < blacklist[m] then return end
    if not isBossFight and m.Name:find("Boss", 1, true) ~= nil then return end
    local mr = m.HumanoidRootPart
    local mh = m:FindFirstChildOfClass("Humanoid")
    if not (mr and mh) then return end
    local dist = (mr.Position - r.Position).Magnitude
    if dist > range then return end
    if minHpPct > 0 then
      local hpPct = mh.Health / math.max(1, mh.MaxHealth)
      if hpPct <= minHpPct then return end
    end
    seen[m] = true
    expandMobHitbox(m, isBossFight)
    local hitPart = getMobHitPart(m)
    if hitPart then
      candidates[#candidates + 1] = { Mob = m, Part = hitPart, Dist = dist, Prio = prio and 0 or 1 }
    end
  end
  if type(priorityMobs) == "table" then
    for _, m in ipairs(priorityMobs) do addMob(m, true) end
  end
  local enemies = Workspace:FindFirstChild("Enemies")
  if enemies then
    for _, m in ipairs(enemies:GetChildren()) do addMob(m, false) end
  end
  if #candidates == 0 then return 0 end
  table.sort(candidates, function(a, b)
    if a.Prio ~= b.Prio then return a.Prio < b.Prio end
    return a.Dist < b.Dist
  end)
  local hitList = {}
  for i = 1, math.min(#candidates, maxTargets) do
    hitList[#hitList + 1] = { candidates[i].Mob, candidates[i].Part }
  end
  AimEngine:Clear()
  local nativeOk = false
  if now - lastSwordSwing >= 0.10 then
    lastSwordSwing = now
    nativeOk = callNativeAttack(swordTool)
  end
  local regAtk, regHit = resolveNetRemotes()
  if regAtk and regHit then
    pcall(function()
      -- Truyền đầy đủ toàn bộ hitList (bao gồm cả mục tiêu #1) để mọi quái trong cụm đều nhận dame
      regAtk:FireServer(0)
      regHit:FireServer(hitList[1][2], hitList)
    end)
  end
  pcall(function()
    local ps = lp:FindFirstChild("PlayerScripts")
    local cfScript = ps and ps:FindFirstChild("CombatFramework")
    if cfScript and type(getsenv) == "function" then
      local senv = getsenv(cfScript)
      if senv and senv._G and type(senv._G.SendHitsToServer) == "function" then
        local parts = {}
        for _, item in ipairs(hitList) do parts[#parts + 1] = item[2] end
        senv._G.SendHitsToServer(parts[1], parts)
      end
    end
  end)
  pcall(function() swordTool:Activate() end)
  if not nativeOk and VU then
    local cam = Workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    pcall(function() VU:ClickButton1(Vector2.new(vp.X * 0.5, vp.Y * 0.85)) end)
  end
  return #hitList
end
local lastBowShot = 0
local function performBowNormalAttack(tool, mob)
  if not (tool and tool.Parent == char() and isValidMob(mob)) then return end
  local targetPart = mob:FindFirstChild("HumanoidRootPart") or mob:FindFirstChild("Head")
  if not targetPart then return end
  AimEngine:Lock(targetPart)
  if tool:GetAttribute("IsReloading_Client") == true then return end
  local now = os.clock()
  if now - lastBowShot < 0.14 then return end
  lastBowShot = now
  local beforeShots = tonumber(tool:GetAttribute("LocalTotalShots"))
  local fired = callNativeAttack(tool)
  local afterShots = tonumber(tool:GetAttribute("LocalTotalShots"))
  if fired and beforeShots and afterShots and afterShots > beforeShots then
    return
  end
  pcall(function() tool:Activate() end)
  local lcr = tool:FindFirstChild("LeftClickRemote")
  local myR = root()
  if lcr and lcr:IsA("RemoteEvent") and myR then
    local dir = (targetPart.Position - myR.Position).Unit
    pcall(function() lcr:FireServer(dir, 1) end)
  else
    local re = tool:FindFirstChild("RemoteEvent")
    if re and re:IsA("RemoteEvent") then
      pcall(function() re:FireServer(targetPart.Position) end)
    end
  end
  if not fired and VU then
    local cam = Workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    pcall(function() VU:ClickButton1(Vector2.new(vp.X * 0.5, vp.Y * 0.85)) end)
  end
end
local skillNextTry = {}
local cachedSkillReqs = {}
local FALLBACK_SKILL_REQS = {
  ["Venom Bow"]   = { Z = 125, X = 250 },
  ["Serpent Bow"] = { Z = 125, X = 250 },
  ["Buddy Sword"] = { Z = 150, X = 300 },
}
local function getSkillUnlockReq(toolName, key)
  local map = cachedSkillReqs[toolName]
  if map == nil then
    map = {}
    local pg = lp:FindFirstChildOfClass("PlayerGui")
    local movesets = pg and pg:FindFirstChild("MovesetModules")
    local folder = movesets and movesets:FindFirstChild(toolName)
    local agg = folder and folder:FindFirstChild("LegacyDataAggregate")
    if agg and agg:IsA("ModuleScript") then
      local ok, data = pcall(require, agg)
      if ok and type(data) == "table" and type(data.Lvl) == "table" then
        for k, v in pairs(data.Lvl) do
          if tonumber(v) then map[tostring(k)] = tonumber(v) end
        end
      end
    end
    cachedSkillReqs[toolName] = map
  end
  if map[key] ~= nil then return map[key] end
  local fb = FALLBACK_SKILL_REQS[toolName]
  return fb and fb[key] or 0
end
local function isSkillUnlocked(toolName, key)
  local req = getSkillUnlockReq(toolName, key)
  if req <= 0 then return true end
  return getMastery(toolName) >= req
end
local function isSkillReadyOnHUD(toolOrName, key)
  local tName = type(toolOrName) == "string" and toolOrName or (toolOrName and toolOrName.Name)
  if not tName or not isSkillUnlocked(tName, key) then return false end
  local pg = lp:FindFirstChildOfClass("PlayerGui")
  local main = pg and pg:FindFirstChild("Main")
  local skills = main and main:FindFirstChild("Skills")
  local frame = skills and skills:FindFirstChild(tName)
  if not frame then return true end
  local slot = frame:FindFirstChild(key)
  if not slot then return false end
  if slot:IsA("GuiObject") and not slot.Visible then return false end
  local lockObj = slot:FindFirstChild("Lock") or slot:FindFirstChild("Locked")
  if lockObj and lockObj:IsA("GuiObject") and lockObj.Visible then return false end
  local cd = slot:FindFirstChild("Cooldown")
  if cd and cd:IsA("GuiObject") and cd.Visible ~= false and cd.Size.X.Scale > 0.05 then
    return false
  end
  return true
end
local function hasAnyReadySkill(toolName, keys)
  if type(keys) ~= "table" or not toolName then return false end
  local now = os.clock()
  for _, k in ipairs(keys) do
    local id = toolName .. "_" .. k
    if now >= (skillNextTry[id] or 0) and isSkillReadyOnHUD(toolName, k) then
      return true
    end
  end
  return false
end
local function tryCastAimedSkills(tool, targetPart, keys, holdSec)
  if not (VIM and tool and tool.Parent == char() and targetPart and type(keys) == "table") then return nil end
  local c = char()
  if c and (c:GetAttribute("Busy") == true or c:GetAttribute("Stun") == true) then return nil end
  local holdDur = math.clamp(tonumber(holdSec) or 0.06, 0.04, 0.45)
  local useAim = (not isMeleeTool(tool)) or (Cfg.MeleeAim == true)
  for _, k in ipairs(keys) do
    local keyCode = Enum.KeyCode[k]
    local id = tool.Name .. "_" .. k
    if keyCode and os.clock() >= (skillNextTry[id] or 0) and isSkillReadyOnHUD(tool, k) then
      skillNextTry[id] = os.clock() + 1.25
      if useAim then
        AimEngine:Lock(targetPart)
      else
        AimEngine:Clear()
      end
      heldKey = keyCode
      pcall(function() VIM:SendKeyEvent(true, heldKey, false, game) end)
      local releaseAt = os.clock() + holdDur
      while os.clock() < releaseAt and S.Running and not S.Destroyed do
        if useAim and targetPart and targetPart.Parent then
          AimEngine:Lock(targetPart)
        end
        task.wait(0.03)
      end
      releaseHeldInput()
      if useAim and targetPart and targetPart.Parent then
        AimEngine:Lock(targetPart)
        task.wait(0.06)
      end
      return k
    end
  end
  return nil
end
local mobBlacklist = setmetatable({}, { __mode = "k" })
local function isMobBlacklisted(m)
  local exp = mobBlacklist[m]
  if not exp then return false end
  if os.clock() >= exp then
    mobBlacklist[m] = nil
    return false
  end
  return true
end
local function matchesNameList(name, list)
  for _, pat in ipairs(list) do
    if name == pat or name:find(pat, 1, true) then return true end
  end
  return false
end
local cachedTikiPatrol = nil
local function getTikiPatrolPoints()
  if cachedTikiPatrol and #cachedTikiPatrol > 0 then return cachedTikiPatrol end
  local points = {}
  local origin = Workspace:FindFirstChild("_WorldOrigin")
  local spawns = origin and origin:FindFirstChild("EnemySpawns")
  if spawns then
    for _, sp in ipairs(spawns:GetChildren()) do
      if sp:IsA("BasePart") then
        if matchesNameList(sp.Name, TIKI_MOBS) or (sp.Position - TIKI_CENTER).Magnitude <= Cfg.TikiSearchRadius then
          local tooClose = false
          for _, existing in ipairs(points) do
            if (existing.Position - sp.Position).Magnitude < 55 then
              tooClose = true
              break
            end
          end
          if not tooClose then
            points[#points + 1] = CFrame.new(sp.Position + Vector3.new(0, 25, 0))
          end
        end
      end
    end
  end
  if #points > 0 then
    cachedTikiPatrol = points
    return points
  end
  return TIKI_FALLBACK_PATROL
end
local function getAliveTikiMobs()
  local list = {}
  local r = root()
  local enemies = Workspace:FindFirstChild("Enemies")
  if not (r and enemies) then return list end
  for _, m in ipairs(enemies:GetChildren()) do
    if isValidMob(m) and not isMobBlacklisted(m) and not m.Name:find("Boss", 1, true) then
      local pos = m.HumanoidRootPart.Position
      if matchesNameList(m.Name, TIKI_MOBS) or (pos - TIKI_CENTER).Magnitude <= Cfg.TikiSearchRadius then
        list[#list + 1] = m
      end
    end
  end
  table.sort(list, function(a, b)
    return (a.HumanoidRootPart.Position - r.Position).Magnitude < (b.HumanoidRootPart.Position - r.Position).Magnitude
  end)
  return list
end
local function releaseMobControl(mobList)
  if type(mobList) ~= "table" then return end
  for _, m in ipairs(mobList) do
    if isValidMob(m) then
      local mh = m:FindFirstChildOfClass("Humanoid")
      if mh then
        pcall(function()
          if mh.WalkSpeed == 0 then mh.WalkSpeed = 16 end
          mh.AutoRotate = true
          if mh.PlatformStand then mh.PlatformStand = false end
        end)
      end
    end
  end
end
local function collectBringCluster(primaryMob, maxMobs)
  local cluster = {}
  if not isValidMob(primaryMob) then return cluster end
  cluster[1] = primaryMob
  if Cfg.AutoBringMob == false then return cluster end
  local limit = math.max(1, tonumber(maxMobs) or tonumber(Cfg.BringMaxMobs) or 5)
  if limit <= 1 then return cluster end
  local radius = tonumber(Cfg.BringMobRadius) or tonumber(Cfg.BringPairRadius) or 260
  local pPos = primaryMob.HumanoidRootPart.Position
  local extras = {}
  for _, m in ipairs(getAliveTikiMobs()) do
    if m ~= primaryMob and isValidMob(m) and not isMobBlacklisted(m) then
      local d = (m.HumanoidRootPart.Position - pPos).Magnitude
      if d <= radius then
        extras[#extras + 1] = { Mob = m, Dist = d }
      end
    end
  end
  table.sort(extras, function(x, y) return x.Dist < y.Dist end)
  for i = 1, math.min(#extras, limit - 1) do
    cluster[#cluster + 1] = extras[i].Mob
  end
  return cluster
end
local function bringMobCluster(primaryMob, cluster, anchorPos)
  if Cfg.AutoBringMob == false or not isValidMob(primaryMob) then return 1 end
  refreshSimRadius()
  local radius = tonumber(Cfg.BringMobRadius) or tonumber(Cfg.BringPairRadius) or 260
  local broughtCount = 1
  local primaryRoot = primaryMob.HumanoidRootPart
  -- Không dịch chuyển primaryMob khỏi vị trí server thật; chỉ tắt va chạm để không đẩy nhân vật
  pcall(function()
    primaryRoot.CanCollide = false
    if isMobNetworkOwned(primaryRoot) then
      primaryRoot.AssemblyLinearVelocity = Vector3.zero
      primaryRoot.AssemblyAngularVelocity = Vector3.zero
    end
  end)
  local extraIdx = 0
  for _, m in ipairs(cluster) do
    if m ~= primaryMob and isValidMob(m) then
      local mr = m.HumanoidRootPart
      local mh = m:FindFirstChildOfClass("Humanoid")
      if (mr.Position - anchorPos).Magnitude <= radius and isMobNetworkOwned(mr) then
        extraIdx += 1
        broughtCount += 1
        local angle = (extraIdx - 1) * (math.pi * 2 / math.max(1, #cluster - 1))
        local offset = Vector3.new(math.cos(angle) * 1.4, 0, math.sin(angle) * 1.4)
        local dest = anchorPos + offset
        pcall(function()
          mr.CanCollide = false
          mr.AssemblyLinearVelocity = Vector3.zero
          mr.AssemblyAngularVelocity = Vector3.zero
          mr.CFrame = CFrame.new(dest)
          if mh then
            mh.WalkSpeed = 0
            mh.JumpPower = 0
            mh.AutoRotate = false
            if mh.Sit then mh.Sit = false end
          end
        end)
      end
    end
  end
  return broughtCount
end
local hopServer = (function()
local hopScope = tostring(lp.UserId) .. "_" .. tostring(game.PlaceId)
local hopFile = "CuongDzHub_HopHistory_" .. hopScope .. ".json"
local visitedJobs = {}
local hopAttempt = nil
local function validJobId(id)
  return type(id) == "string" and #id > 20 and #id <= 128 and not id:find("[^%w%-]")
end
local function pruneVisited()
  local now = os.time()
  for id, exp in pairs(visitedJobs) do
    if not validJobId(id) or type(exp) ~= "number" or exp ~= exp or exp <= now or exp > now + 86400 then
      visitedJobs[id] = nil
    end
  end
end
if type(readfile) == "function" then
  pcall(function()
    local raw = readfile(hopFile)
    if type(raw) == "string" and #raw > 2 and #raw < 400000 then
      local data = HttpService:JSONDecode(raw)
      if type(data) == "table" then visitedJobs = data end
    end
  end)
end
local function rememberServer(jobId, ttl)
  if not validJobId(jobId) then return end
  visitedJobs[jobId] = os.time() + (ttl or 900)
  pruneVisited()
  if type(writefile) == "function" then
    pcall(function() writefile(hopFile, HttpService:JSONEncode(visitedJobs)) end)
  end
end
rememberServer(game.JobId, 3600)
local function isVisited(id)
  local exp = visitedJobs[id]
  return exp ~= nil and exp > os.time()
end
local function shuffleList(list)
  for i = #list, 2, -1 do
    local j = math.random(1, i)
    list[i], list[j] = list[j], list[i]
  end
end
local function readCombatStatus()
  local pg = lp:FindFirstChildOfClass("PlayerGui")
  local main = pg and pg:FindFirstChild("Main")
  local bottom = main and main:FindFirstChild("BottomHUDList")
  local widget = bottom and bottom:FindFirstChild("InCombat")
  if not (widget and widget:IsA("GuiObject")) then return "NONE" end
  if not widget.Visible then return "SAFE" end
  for _, d in ipairs(widget:GetDescendants()) do
    if d:IsA("TextLabel") and d.Visible and tostring(d.Text):lower():find("at risk", 1, true) then
      return "RISK"
    end
  end
  return "COMBAT"
end
local RESUME_MARKER = "CuongDzHub | Auto Farm"
local function readScriptIfOurs(path)
  local ok, src = pcall(readfile, path)
  if ok and type(src) == "string" and #src > 1000 and src:find(RESUME_MARKER, 1, true) then
    return path
  end
end
local function findOwnScriptFile()
  if type(readfile) ~= "function" then return nil end
  if type(Cfg.ScriptFile) == "string" and Cfg.ScriptFile ~= "" then
    local p = readScriptIfOurs(Cfg.ScriptFile)
    if p then return p end
  end
  if type(env.CuongScriptFile) == "string" then
    local p = readScriptIfOurs(env.CuongScriptFile)
    if p then return p end
  end
  for _, fname in ipairs({ "CuongDzHub_Farm.lua", "CuongDzHub.lua", "CuongDzHub_Farm.txt", "CuongDzHub.txt" }) do
    local p = readScriptIfOurs(fname)
    if p then env.CuongScriptFile = p return p end
  end
  if type(listfiles) == "function" then
    local okList, files = pcall(listfiles, "")
    if okList and type(files) == "table" then
      local checked = 0
      for _, path in ipairs(files) do
        if type(path) == "string" and (path:lower():match("%.lua$") or path:lower():match("%.txt$")) then
          checked += 1
          if checked > 120 then break end
          local p = readScriptIfOurs(path)
          if p then env.CuongScriptFile = p return p end
        end
      end
    end
  end
  return nil
end
local function queueAutoResume()
  local qFn = (type(queue_on_teleport) == "function" and queue_on_teleport)
    or (type(queueonteleport) == "function" and queueonteleport)
    or (type(syn) == "table" and type(syn.queue_on_teleport) == "function" and syn.queue_on_teleport)
    or (type(fluxus) == "table" and type(fluxus.queue_on_teleport) == "function" and fluxus.queue_on_teleport)
    or (type(env.queue_on_teleport) == "function" and env.queue_on_teleport)
  if not qFn then
    S.ResumeInfo = "Resume: executor không hỗ trợ queue_on_teleport"
    return false
  end
  local function toHex(str)
    return (tostring(str):gsub(".", function(c)
      return string.format("%02x", string.byte(c))
    end))
  end
  local okJson, cfgJson = pcall(function() return HttpService:JSONEncode(Cfg) end)
  if not okJson then cfgJson = "{}" end
  local cfgHex = toHex(cfgJson)
  local decHelper = "local function d(h)return(h:gsub('..',function(x)return string.char(tonumber(x,16))end))end;"
  local guard = "local e=getgenv();if e.CuongResumedJob==game.JobId then return end;e.CuongResumedJob=game.JobId;"
  local head = "repeat task.wait() until game:IsLoaded();task.wait(2);"
  local code
  if type(Cfg.ScriptURL) == "string" and Cfg.ScriptURL:match("^https?://") then
    local urlHex = toHex(Cfg.ScriptURL)
    code = head .. guard .. decHelper
      .. "getgenv().CuongConfig=game:GetService('HttpService'):JSONDecode(d('" .. cfgHex .. "'));"
      .. "local fn,err=loadstring(game:HttpGet(d('" .. urlHex .. "')));"
      .. "if fn then fn() else warn('[CuongDzHub Resume]',err) end"
  else
    local file = findOwnScriptFile()
    if file then
      local cleanPath = file:gsub("\\", "/")
      local fileHex = toHex(cleanPath)
      code = head .. guard .. decHelper
        .. "getgenv().CuongConfig=game:GetService('HttpService'):JSONDecode(d('" .. cfgHex .. "'));"
        .. "local okR,s=pcall(readfile,d('" .. fileHex .. "'));"
        .. "if okR and type(s)=='string' and s~='' then local fn,err=loadstring(s);if fn then fn() else warn('[CuongDzHub Resume]',err) end end"
    end
  end
  if not code then
    S.ResumeInfo = "Resume: KHÔNG tìm thấy file script (đặt CuongDzHub_Farm.lua vào workspace hoặc set ScriptURL)"
    return false
  end
  local ok = pcall(qFn, code)
  S.ResumeInfo = ok and "Resume: đã đăng ký chạy lại sau hop" or "Resume: queue_on_teleport lỗi"
  return ok
end
connect(TeleportService.TeleportInitFailed, function(who, result, message)
  local a = hopAttempt
  if who ~= lp or not a or not a.Sent then return end
  a.Failed, a.Error = true, tostring(message or result)
end)
connect(lp.OnTeleport, function(tpState)
  local a = hopAttempt
  if not a or not a.Sent then return end
  if tpState == Enum.TeleportState.Failed then
    a.Failed, a.Error = true, "TeleportState.Failed"
  elseif tpState == Enum.TeleportState.Started or tpState == Enum.TeleportState.WaitingForServer
    or tpState == Enum.TeleportState.InProgress then
    a.StartedAt = a.StartedAt or os.clock()
  end
end)
local function hopFilter()
  return (tostring(Cfg.HopRegion or ""):lower():gsub("[%s_%-]+", ""))
end
local function scanServerBrowser(browser)
  local pool, seen = {}, {}
  local filter = hopFilter()
  local minPlayers = tonumber(Cfg.HopMinPlayers) or 3
  local pages = {}
  for p = 1, 100 do pages[p] = p end
  shuffleList(pages)
  local launched, inFlight = 0, 0
  local deadline = os.clock() + 11
  local function worker(page)
    local ok, res = pcall(function() return browser:InvokeServer(page) end)
    inFlight -= 1
    if ok and type(res) == "table" then
      for id, info in pairs(res) do
        if validJobId(id) and not seen[id] and type(info) == "table" then
          seen[id] = true
          local cnt = tonumber(info.Count) or 0
          local maxP = tonumber(info.MaxPlayers) or 12
          local reg = tostring(info.Region or ""):lower():gsub("[%s_%-]+", "")
          if id ~= game.JobId and not isVisited(id) and cnt >= minPlayers and cnt < maxP - 1
            and (filter == "" or reg:find(filter, 1, true)) then
            pool[#pool + 1] = { Id = id, Via = "Browser" }
          end
        end
      end
    end
  end
  while S.Running and not S.Destroyed and os.clock() < deadline do
    while inFlight < 4 and launched < 20 do
      launched += 1
      inFlight += 1
      task.spawn(worker, pages[launched])
    end
    if #pool >= 6 or (launched >= 16 and inFlight <= 0) then break end
    task.wait(0.1)
  end
  shuffleList(pool)
  return pool
end
local function scanPublicApi()
  local pool = {}
  local minPlayers = tonumber(Cfg.HopMinPlayers) or 3
  pcall(function()
    local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
    local res = HttpService:JSONDecode(game:HttpGet(url))
    for _, sv in ipairs(res and res.data or {}) do
      local id = sv.id
      local playing = tonumber(sv.playing) or 0
      local maxP = tonumber(sv.maxPlayers) or 12
      if validJobId(id) and id ~= game.JobId and not isVisited(id) and playing >= minPlayers and playing < maxP - 1 then
        pool[#pool + 1] = { Id = id, Via = "Teleport" }
      end
    end
  end)
  shuffleList(pool)
  return pool
end
local function attemptJoin(pick, browser, reason)
  local a = { Id = pick.Id, At = os.clock(), Sent = true }
  hopAttempt = a
  if pick.Id then rememberServer(pick.Id, 600) end
  a.Thread = task.spawn(function()
    local ok, res = pcall(function()
      if pick.Via == "Browser" and browser and pick.Id then
        return browser:InvokeServer("teleport", pick.Id)
      elseif pick.Id then
        return TeleportService:TeleportToPlaceInstance(game.PlaceId, pick.Id, lp)
      else
        return TeleportService:Teleport(game.PlaceId, lp)
      end
    end)
    a.Done = true
    if ok then
      if type(res) == "string" then a.Result = res end
    else
      a.Failed, a.Error = true, tostring(res)
    end
  end)
  while S.Running and not S.Destroyed and not a.Failed do
    local now = os.clock()
    local label = pick.Id and pick.Id:sub(1, 8) or "ngẫu nhiên"
    if a.StartedAt then
      if now - a.StartedAt >= 30 then a.Failed, a.Error = true, "HANDOFF TIMEOUT" end
      say("Hop Server", string.format("Đang dịch chuyển sang %s (%ds)...", label, math.floor(now - a.StartedAt)))
    else
      if now - a.At >= 18 then a.Failed, a.Error = true, "KHÔNG NHẬN ĐƯỢC PHẢN HỒI TELEPORT" end
      say("Hop Server", string.format("Chờ server %s phản hồi (%ds)%s", label, math.floor(now - a.At),
        a.Result and (" | " .. a.Result:sub(1, 40)) or ""))
    end
    task.wait(0.2)
  end
  if a.Thread then pcall(task.cancel, a.Thread) end
  hopAttempt = nil
  if a.Failed then
    say("Hop Server", "Thất bại: " .. tostring(a.Error or "?"):sub(1, 60) .. " -> thử server khác")
    task.wait(1.5)
    return true
  end
  return false
end
local function hopServer(reason)
  if S.Hopping or S.Destroyed then return end
  S.Hopping = true
  reason = reason or "Đổi server"
  clearLodAnchor()
  cancelTween()
  releaseHeldInput()
  AimEngine:Clear()
  local r = root()
  local curStatus = readCombatStatus()
  if r and alive() then
    if curStatus == "COMBAT" or curStatus == "RISK" then
      S.FlightSpeed = 215
      S.FlightGoalPos = r.Position + Vector3.new(0, 110, 0)
    else
      S.HoldCFrame = r.CFrame
      S.FlightGoalPos = r.Position
      S.FlightLookCF = r.CFrame.Rotation
    end
  end
  if curStatus == "COMBAT" or curStatus == "RISK" then
    local combatDeadline = os.clock() + (tonumber(Cfg.HopCombatWait) or 8)
    while S.Running and not S.Destroyed and os.clock() < combatDeadline do
      local st = readCombatStatus()
      if st == "SAFE" or st == "NONE" then break end
      say("Hop Server", reason .. " (chờ hết combat: " .. st .. ")")
      task.wait(0.35)
    end
  end
  local browser = RS:FindFirstChild("__ServerBrowser")
  local queued = false
  local failStreak, emptyStreak = 0, 0
  while S.Running and not S.Destroyed do
    if not alive() then
      say("Hop Server", reason .. " (chờ hồi sinh...)")
      task.wait(1)
    else
      if not queued then queued = queueAutoResume() end
      say("Hop Server", reason .. " - đang quét server... " .. (S.ResumeInfo or ""))
      local pool = {}
      if browser and browser:IsA("RemoteFunction") then
        pool = scanServerBrowser(browser)
      end
      if #pool == 0 and S.Running then pool = scanPublicApi() end
      if #pool > 0 then
        emptyStreak = 0
        local pick = pool[math.random(1, #pool)]
        if failStreak >= 2 and pick.Via == "Browser" then pick.Via = "Teleport" end
        local failed = attemptJoin(pick, browser, reason)
        if failed then
          failStreak += 1
          queued = false
        else
          failStreak = 0
        end
      else
        emptyStreak += 1
        say("Hop Server", string.format("Không có server phù hợp (%d), thử lại... %s", emptyStreak, S.ResumeInfo or ""))
        if emptyStreak >= 3 then
          local failed = attemptJoin({ Via = "Teleport" }, browser, reason)
          emptyStreak = failed and 0 or emptyStreak
          queued = false
        else
          task.wait(2.5)
        end
      end
    end
  end
  S.Hopping = false
end
return hopServer
end)()
local function ensureSea3()
  if SEA3_PLACES[game.PlaceId] then return true end
  if Cfg.AutoTravelSea3 then
    say("Chuyển Sea 3", "Đang gọi lệnh chuyển sang Sea 3...")
    pcall(function() CommF:InvokeServer("TravelZou") end)
    task.wait(8)
  else
    say("Sai Sea", "Script này dành cho Sea 3! Hãy qua Sea 3.")
    while S.Running and not SEA3_PLACES[game.PlaceId] do task.wait(2) end
  end
  return SEA3_PLACES[game.PlaceId] == true
end
local function stageGodhuman()
  say("1/6 Đổi Godhuman", "Đang kiểm tra Godhuman...")
  ensureTeamAndReady()
  distributeStatsEvenly()
  if findTool("Godhuman") then
    say("1/6 Đổi Godhuman", "Đã có Godhuman trên người!")
    return
  end
  for attempt = 1, 2 do
    if not S.Running then return end
    say("1/6 Đổi Godhuman", "Đang đổi sang Godhuman (lần " .. attempt .. ")...")
    pcall(function() CommF:InvokeServer("BuyGodhuman", true) end)
    pcall(function() CommF:InvokeServer("BuyGodhuman") end)
    task.wait(1.2)
    if findTool("Godhuman") then
      say("1/6 Đổi Godhuman", "Đã đổi sang Godhuman thành công!")
      return
    end
  end
  say("1/6 Đổi Godhuman", "Bay tới NPC Ancient Monk để nhận Godhuman...")
  if travel(GODHUMAN_NPC_CF) then
    for _ = 1, 3 do
      if not S.Running then return end
      pcall(function() CommF:InvokeServer("BuyGodhuman", true) end)
      pcall(function() CommF:InvokeServer("BuyGodhuman") end)
      task.wait(1.2)
      if findTool("Godhuman") then
        say("1/6 Đổi Godhuman", "Đã đổi sang Godhuman thành công!")
        return
      end
    end
  end
  say("1/6 Đổi Godhuman", "Chưa đủ điều kiện mở Godhuman, dùng tạm Melee hiện có!")
  task.wait(1.5)
end
local function findLiveBossInWorkspace(bossNames)
  local enemies = Workspace:FindFirstChild("Enemies")
  if enemies then
    for _, m in ipairs(enemies:GetChildren()) do
      if matchesNameList(m.Name, bossNames) and isValidMob(m) then
        return m
      end
    end
  end
  return nil
end
local function locateBossSingleSpot(bossNames, fallbackCFs)
  local live = findLiveBossInWorkspace(bossNames)
  if live then
    return live, nil, true
  end
  for _, obj in ipairs(RS:GetChildren()) do
    if obj:IsA("Model") and matchesNameList(obj.Name, bossNames) then
      local h = obj:FindFirstChildOfClass("Humanoid")
      local r = obj:FindFirstChild("HumanoidRootPart")
      if r and h and h.Health > 0 then
        return nil, CFrame.new(r.Position + Vector3.new(0, 18, 0)), true
      end
    end
  end
  local origin = Workspace:FindFirstChild("_WorldOrigin")
  local es = origin and origin:FindFirstChild("EnemySpawns")
  if es then
    for _, sp in ipairs(es:GetChildren()) do
      if sp:IsA("BasePart") and matchesNameList(sp.Name, bossNames) then
        return nil, CFrame.new(sp.Position + Vector3.new(0, 18, 0)), false
      end
    end
  end
  return nil, fallbackCFs[1], false
end
local function equipBestBossWeapon()
  local gh = ensureEquipped("Godhuman")
  if gh then return gh end
  local melee = findToolByTip("Melee") or findToolByTip("Combat")
  if melee then return ensureEquipped(melee.Name) end
  local sword = findToolByTip("Sword")
  if sword then return ensureEquipped(sword.Name) end
  return nil
end
local ensureIslandSpawnPoint = (function()
local SPAWN_ZONES = {
  IceCream = {
    Label    = "Đảo Kem (Ice Cream)",
    DockPos  = Vector3.new(-918, 65, -10859),
    Center   = Vector3.new(-820, 180, -10980),
    Radius   = 1800,
    Keywords = { "icecream", "ice cream", "cake", "loafer", "sweet" },
  },
  Hydra = {
    Label    = "Đảo Hydra",
    DockPos  = Vector3.new(5289, 1012, 392),
    Center   = Vector3.new(5400, 600, 200),
    Radius   = 2600,
    Keywords = { "hydra", "amazon", "waterfall", "women" },
  },
  Tiki = {
    Label    = "Đảo Tiki",
    DockPos  = Vector3.new(-16218, 25, 436),
    Center   = Vector3.new(-16480, 110, 380),
    Radius   = 2000,
    Keywords = { "tiki", "outpost" },
  },
}
local nextSpawnAttemptAt = {}
local function readSavedSpawnString()
  local d = lp:FindFirstChild("Data")
  local sp = d and d:FindFirstChild("SpawnPoint")
  return sp and tostring(sp.Value or ""):lower() or ""
end
local function isSpawnAlreadyAtZone(zoneKey, zone)
  local cur = readSavedSpawnString()
  if cur ~= "" then
    if S.ConfirmedSpawnValues[zoneKey] and cur == S.ConfirmedSpawnValues[zoneKey] then
      S.SpawnConfirmedZone = zoneKey
      return true
    end
    for _, kw in ipairs(zone.Keywords) do
      if cur:find(kw, 1, true) then
        S.SpawnConfirmedZone = zoneKey
        S.ConfirmedSpawnValues[zoneKey] = cur
        return true
      end
    end
  end
  return S.SpawnConfirmedZone == zoneKey and cur == ""
end
local function findActualHomePointNPC(zone)
  local bestPos, bestDist = nil, zone.Radius or 2000
  for _, container in ipairs({ Workspace:FindFirstChild("NPCs"), RS:FindFirstChild("NPCs") }) do
    if container then
      for _, npc in ipairs(container:GetChildren()) do
        if npc:IsA("Model") then
          local low = npc.Name:lower()
          if low == "set home point" or low:find("home point", 1, true) then
            local part = npc:FindFirstChild("HumanoidRootPart") or npc.PrimaryPart or npc:FindFirstChildWhichIsA("BasePart", true)
            local pos = part and part.Position
            if not pos then
              local ok, piv = pcall(function() return npc:GetPivot() end)
              if ok and typeof(piv) == "CFrame" then pos = piv.Position end
            end
            if pos then
              local d = (pos - zone.Center).Magnitude
              if d <= bestDist then
                bestPos, bestDist = pos, d
              end
            end
          end
        end
      end
    end
  end
  return bestPos
end
local function ensureIslandSpawnPoint(zoneKey, stageTitle)
  if Cfg.AutoSetSpawn == false or not zoneKey then return end
  local zone = SPAWN_ZONES[zoneKey]
  if not zone then return end
  if isSpawnAlreadyAtZone(zoneKey, zone) then return end
  local now = os.clock()
  if now < (nextSpawnAttemptAt[zoneKey] or 0) then return end
  nextSpawnAttemptAt[zoneKey] = now + 25
  if not alive() or not S.Running or S.Hopping then return end
  local beforeSpawn = readSavedSpawnString()
  setLodAnchor(zone.DockPos)
  local homePos = findActualHomePointNPC(zone)
  if not homePos then
    say(stageTitle, "Bay tới " .. zone.Label .. " để stream NPC lưu hồi sinh...")
    if not travel(CFrame.new(zone.DockPos + Vector3.new(0, 8, 0))) then return end
    local streamDeadline = os.clock() + 3.5
    while S.Running and not S.Hopping and os.clock() < streamDeadline do
      homePos = findActualHomePointNPC(zone)
      if homePos then break end
      task.wait(0.25)
    end
  end
  if not homePos or not S.Running or S.Hopping then
    return
  end
  say(stageTitle, "Đang đứng cạnh NPC lưu hồi sinh tại " .. zone.Label .. "...")
  if travel(CFrame.new(homePos + Vector3.new(0, 3, 2))) then
    task.wait(0.4)
    local confirmed = false
    for _ = 1, 3 do
      if not S.Running or S.Hopping then break end
      local ok, res = false, nil
      pcall(function()
        ok, res = true, CommF:InvokeServer("SetSpawnPoint")
      end)
      task.wait(0.4)
      local afterSpawn = readSavedSpawnString()
      if (afterSpawn ~= "" and afterSpawn ~= beforeSpawn) or res == true or isSpawnAlreadyAtZone(zoneKey, zone) then
        confirmed = true
        S.SpawnConfirmedZone = zoneKey
        if afterSpawn ~= "" then S.ConfirmedSpawnValues[zoneKey] = afterSpawn end
        break
      end
    end
    if confirmed then
      say(stageTitle, "Đã lưu điểm hồi sinh tại " .. zone.Label .. "!")
      nextSpawnAttemptAt[zoneKey] = os.clock() + 300
    end
  end
end
return ensureIslandSpawnPoint
end)()
local function stageBossHunt(stageTitle, bossNames, fallbackCFs, dropNames, spawnZoneKey)
  local primaryDrop = dropNames[1]
  local function ownsAnyDrop(force)
    for _, dName in ipairs(dropNames) do
      if hasItem(dName, force) then return dName end
    end
    return nil
  end
  say(stageTitle, "Kiểm tra " .. primaryDrop .. " trong kho...")
  if ownsAnyDrop(true) then
    updateMasteryDisplay()
    return
  end
  while S.Running and not S.Destroyed do
    ensureTeamAndReady()
    distributeStatsEvenly()
    if ownsAnyDrop(false) then
      updateMasteryDisplay()
      return
    end
    ensureIslandSpawnPoint(spawnZoneKey, stageTitle)
    if not S.Running or S.Hopping then break end
    local boss, singleSpotCF, seenInRS = locateBossSingleSpot(bossNames, fallbackCFs)
    if not boss and singleSpotCF and S.Running and not S.Hopping then
      setLodAnchor(singleSpotCF.Position)
      say(stageTitle, string.format("Bay tới kiểm tra %s%s...", bossNames[1], seenInRS and " (đã phát hiện trong server)" or ""))
      if travel(singleSpotCF) then
        local waitSec = seenInRS and 6 or (tonumber(Cfg.BossWaitSeconds) or 4)
        local waitEnd = os.clock() + waitSec
        while S.Running and not S.Hopping and os.clock() < waitEnd do
          boss = findLiveBossInWorkspace(bossNames)
          if boss then break end
          say(stageTitle, string.format("Đang quét %s (%.1fs)...", bossNames[1], math.max(0, waitEnd - os.clock())))
          task.wait(0.3)
        end
      end
    end
    clearLodAnchor()
    if boss and isValidMob(boss) then
      local killedOrGone = false
      while S.Running and not S.Hopping and alive() and isValidMob(boss) do
        maintainBuffs(true)
        local bHum = boss:FindFirstChildOfClass("Humanoid")
        local bRoot = boss.HumanoidRootPart
        if checkLowHpRetreat(stageTitle, bRoot.Position) then
          continue
        end
        local weapon = equipBestBossWeapon()
        say(stageTitle, string.format("Đang đánh %s (HP: %d / %d)", boss.Name, math.floor(bHum.Health), math.floor(bHum.MaxHealth)))
        positionNearTarget(bRoot.Position, Cfg.HoverBoss, Cfg.HorizBoss)
        if weapon then
          performMeleeKillAura(weapon, { boss }, true)
          if Cfg.BossUseSkills == true then
            tryCastAimedSkills(weapon, bRoot, Cfg.BossSkillKeys)
          end
        end
        task.wait(0.1)
        if not isValidMob(boss) then
          killedOrGone = true
        end
      end
      clearHoldPosition()
      AimEngine:Clear()
      if killedOrGone and S.Running then
        say(stageTitle, "Đã hạ " .. bossNames[1] .. "! Đang kiểm tra rớt " .. primaryDrop .. "...")
        for _ = 1, 4 do
          task.wait(1)
          if ownsAnyDrop(true) then
            updateMasteryDisplay()
            say(stageTitle, "Đã nhận được " .. primaryDrop .. "!")
            return
          end
        end
        if Cfg.AutoHopBoss then
          hopServer("Đánh " .. bossNames[1] .. " không rớt " .. primaryDrop)
          return
        else
          say(stageTitle, "Không rớt " .. primaryDrop .. " (AutoHopBoss tắt, chờ hồi sinh...)")
          task.wait(5)
        end
      end
    else
      if ownsAnyDrop(true) then
        updateMasteryDisplay()
        return
      end
      if Cfg.AutoHopBoss then
        hopServer(bossNames[1] .. " chưa ra ở server này")
        return
      else
        say(stageTitle, bossNames[1] .. " chưa spawn, đang chờ...")
        task.wait(4)
      end
    end
    task.wait(0.3)
  end
end
local detectedSkillCap = {}
local function getAllSkillsMasteryCap(toolName, fallbackCap)
  if Cfg.AllSkillsOnly == false then
    return fallbackCap
  end
  if detectedSkillCap[toolName] then
    return detectedSkillCap[toolName]
  end
  local pg = lp:FindFirstChildOfClass("PlayerGui")
  local movesets = pg and pg:FindFirstChild("MovesetModules")
  local folder = movesets and movesets:FindFirstChild(toolName)
  local agg = folder and folder:FindFirstChild("LegacyDataAggregate")
  if agg and agg:IsA("ModuleScript") then
    local ok, data = pcall(require, agg)
    if ok and type(data) == "table" and type(data.Lvl) == "table" then
      local maxReq = 0
      for _, k in ipairs({ "Z", "X", "C", "V", "F" }) do
        local req = tonumber(data.Lvl[k])
        if req and req > maxReq and req <= 600 then
          maxReq = req
        end
      end
      if maxReq > 0 then
        detectedSkillCap[toolName] = maxReq
        return maxReq
      end
    end
  end
  local mainGui = pg and pg:FindFirstChild("Main")
  local skillsGui = mainGui and mainGui:FindFirstChild("Skills")
  local frame = skillsGui and skillsGui:FindFirstChild(toolName)
  if frame then
    local maxUiReq = 0
    for _, slot in ipairs(frame:GetChildren()) do
      if slot:IsA("GuiObject") and #slot.Name == 1 then
        for _, d in ipairs(slot:GetDescendants()) do
          if d:IsA("TextLabel") then
            local num = tonumber(tostring(d.Text):match("(%d+)"))
            if num and num >= 50 and num <= 600 and num > maxUiReq then
              maxUiReq = num
            end
          end
        end
      end
    end
    if maxUiReq > 0 then
      detectedSkillCap[toolName] = math.max(fallbackCap, maxUiReq)
      return detectedSkillCap[toolName]
    end
  end
  return fallbackCap
end
local function stageFarmMastery(stageTitle, toolCandidates, fallbackMastery, mode)
  local toolName = nil
  for _, cand in ipairs(toolCandidates) do
    if hasItem(cand, true) then
      toolName = cand
      break
    end
  end
  toolName = toolName or toolCandidates[1]
  local isSwordMode = (mode == "sword" or mode == "melee")

  local function currentTargetCap()
    local cap = getAllSkillsMasteryCap(toolName, fallbackMastery)
    if isSwordMode then S.BuddyTarget = cap else S.BowTarget = cap end
    return cap
  end

  updateMasteryDisplay()
  local targetMastery = currentTargetCap()
  if getMastery(toolName) >= targetMastery then
    say(stageTitle, string.format("%s đã đủ Mastery mở full chiêu (%d/%d)!", toolName, getMastery(toolName), targetMastery))
    return
  end

  local patrolIdx = 1
  while S.Running and not S.Destroyed and getMastery(toolName) < currentTargetCap() do
    ensureTeamAndReady()
    distributeStatsEvenly()
    ensureIslandSpawnPoint("Tiki", stageTitle)
    maintainBuffs(true)

    if not hasItem(toolName, false) then
      say(stageTitle, "Không tìm thấy " .. toolName .. " trong kho!")
      task.wait(2)
      continue
    end

    if isSwordMode or Cfg.MasterySwordWeakenForBow == false then
      local initTool = ensureEquipped(toolName)
      if not initTool then
        say(stageTitle, "Đang lấy " .. toolName .. " từ kho ra tay...")
        task.wait(0.8)
        continue
      end
    end

    local mobs = getAliveTikiMobs()
    local target = mobs[1]
    if not target then
      clearHoldPosition()
      AimEngine:Clear()
      local patrol = getTikiPatrolPoints()
      if patrolIdx > #patrol then patrolIdx = 1 end
      say(stageTitle, string.format("Tuần tra bãi quái đảo Tiki (%d/%d)...", patrolIdx, #patrol))
      travel(patrol[patrolIdx])
      patrolIdx = (patrolIdx % #patrol) + 1
      task.wait(0.35)
    else
      local r = root()
      local startPos = target.HumanoidRootPart.Position
      if r and (r.Position - startPos).Magnitude > 55 then
        say(stageTitle, "Đang bay tới " .. target.Name .. "...")
        travel(CFrame.new(startPos + Vector3.new(0, 18, 0)))
      end

      local lastTargetHp = target.Humanoid.Health
      local targetLastDmgAt = os.clock()
      local clusterLastDmgAt = os.clock()
      local mobHpCache = setmetatable({}, { __mode = "k" })
      local useSafeLower = false
      local bringPaused = false
      local activeCluster = { target }

      while S.Running and not S.Destroyed and alive() and isValidMob(target) and getMastery(toolName) < currentTargetCap() do
        local livePos = target.HumanoidRootPart.Position
        if checkLowHpRetreat(stageTitle, livePos) then
          targetLastDmgAt = os.clock()
          clusterLastDmgAt = os.clock()
          continue
        end

        maintainBuffs(true)
        activeCluster = collectBringCluster(target, Cfg.BringMaxMobs)
        local broughtNow = 1
        if not bringPaused then
          broughtNow = bringMobCluster(target, activeCluster, livePos)
        end

        local now = os.clock()
        local curHp = target.Humanoid.Health
        if curHp < lastTargetHp - 0.5 then
          lastTargetHp = curHp
          targetLastDmgAt = now
          clusterLastDmgAt = now
          if bringPaused then bringPaused = false end
        end

        for _, m in ipairs(activeCluster) do
          if isValidMob(m) then
            local mhp = m.Humanoid.Health
            local prev = mobHpCache[m]
            if prev and mhp < prev - 0.5 then
              clusterLastDmgAt = now
            end
            mobHpCache[m] = mhp
          end
        end

        local noDmgTimeout = tonumber(Cfg.FarNoDamageTimeout) or 2.5
        if (now - targetLastDmgAt) > noDmgTimeout then
          useSafeLower = true
          if not bringPaused then
            bringPaused = true
            releaseMobControl(activeCluster)
          end
        end
        if (now - targetLastDmgAt) > 7.0 and (now - clusterLastDmgAt) > 4.5 then
          releaseMobControl(activeCluster)
          mobBlacklist[target] = now + 18
          say(stageTitle, "Bỏ qua quái không nhận sát thương, đổi mục tiêu...")
          break
        end

        if isSwordMode then
          local swordTool = ensureEquipped(toolName)
          local standH = useSafeLower
            and math.max(8.5, tonumber(Cfg.HoverMeleeSafeMin) or 9.0)
            or math.max(11.0, tonumber(Cfg.HoverMelee) or 13.5)
          local standHz = tonumber(Cfg.HorizMelee) or 1.5

          positionNearTarget(livePos, standH, standHz)
          if swordTool then
            if Cfg.MasterySwordKillAura ~= false then
              local hitN = performSwordKillAura(swordTool, activeCluster, {
                IsBoss = false,
                MinHpPct = 0,
                Blacklist = mobBlacklist,
              })
              local shownHits = hitN >= 0 and hitN or broughtNow
              say(stageTitle, string.format("Gom [%d] | Kill Aura Kiếm [%d mục tiêu] %.1fm %s (%d HP)",
                broughtNow, shownHits, standH, target.Name, math.floor(curHp)))
            else
              say(stageTitle, string.format("Đánh Kiếm %.1fm %s (%d HP)", standH, target.Name, math.floor(curHp)))
              performMeleeKillAura(swordTool, activeCluster, false)
            end
            if Cfg.BuddyUseSkills == true then
              tryCastAimedSkills(swordTool, target.HumanoidRootPart, Cfg.BuddySkillKeys)
            end
          end
          task.wait(0.08)
        else
          local baseFinishPct = math.clamp(tonumber(Cfg.MasteryBowFinishHpPct) or 0.25, 0.05, 0.8)
          local bowSkillReady = (Cfg.BowUseSkills ~= false) and hasAnyReadySkill(toolName, Cfg.BowSkillKeys)
          local skillFinishPct = math.clamp(tonumber(Cfg.BowSkillFinishHpPct) or 0.40, baseFinishPct, 0.85)
          local finishPct = bowSkillReady and skillFinishPct or baseFinishPct
          local lowHpMob = nil
          local lowHpPct = 1
          for _, m in ipairs(activeCluster) do
            if isValidMob(m) then
              local pct = m.Humanoid.Health / math.max(1, m.Humanoid.MaxHealth)
              if pct <= finishPct and pct < lowHpPct then
                lowHpMob = m
                lowHpPct = pct
              end
            end
          end

          local useSwordWeaken = (Cfg.MasterySwordKillAura ~= false)
            and (Cfg.MasterySwordWeakenForBow ~= false)
            and (lowHpMob == nil)
          local auraSword = useSwordWeaken and equipBestMasterySword(Cfg.MasterySwordName) or nil

          if auraSword then
            local standH = useSafeLower
              and math.max(8.5, tonumber(Cfg.HoverMeleeSafeMin) or 9.0)
              or math.max(11.0, tonumber(Cfg.HoverMelee) or 13.5)
            local standHz = tonumber(Cfg.HorizMelee) or 1.5

            positionNearTarget(livePos, standH, standHz)
            local hitN = performSwordKillAura(auraSword, activeCluster, {
              IsBoss = false,
              MinHpPct = finishPct,
              Blacklist = mobBlacklist,
            })
            local shownHits = hitN >= 0 and hitN or broughtNow
            local hpPctT = math.floor((curHp / math.max(1, target.Humanoid.MaxHealth)) * 100)
            say(stageTitle, string.format("Gom [%d] | Kiếm rút máu [%d mục tiêu] (%d%% -> %d%%) %s",
              broughtNow, shownHits, hpPctT, math.floor(finishPct * 100), target.Name))
            task.wait(0.08)
          else
            local bowTool = ensureEquipped(toolName)
            local finishMob = lowHpMob or target
            local finishPos = finishMob.HumanoidRootPart.Position
            local bowH = math.max(16, tonumber(Cfg.HoverBow) or 22)
            local bowHz = tonumber(Cfg.HorizBow) or 10
            local fPct = math.floor((finishMob.Humanoid.Health / math.max(1, finishMob.Humanoid.MaxHealth)) * 100)

            positionNearTarget(finishPos, bowH, bowHz, true)
            if bowTool then
              local castKey = nil
              if Cfg.BowUseSkills ~= false then
                castKey = tryCastAimedSkills(
                  bowTool,
                  finishMob.HumanoidRootPart,
                  Cfg.BowSkillKeys,
                  tonumber(Cfg.BowSkillHoldTime) or 0.14
                )
              end
              if castKey then
                say(stageTitle, string.format("Chiêu %s [%s] (%d%% HP) [cụm %d] %s",
                  toolName, castKey, fPct, broughtNow, finishMob.Name))
                task.wait(0.14)
              else
                say(stageTitle, string.format("Kết liễu Cung M1 (%d%% HP) [cụm %d] %s", fPct, broughtNow, finishMob.Name))
                performBowNormalAttack(bowTool, finishMob)
                task.wait(0.11)
              end
            else
              task.wait(0.11)
            end
          end
        end

        updateMasteryDisplay()
      end

      releaseMobControl(activeCluster)
      clearHoldPosition()
      AimEngine:Clear()
    end
    updateMasteryDisplay()
  end
end
local stageRebalanceStats = (function()
local FREE_RESET_CODES = {
  "KITT_RESET",
  "Sub2UncleKizaru",
  "SUB2GAMERROBOT_RESET1",
  "SUB2GAMERROBOT_RESET",
}
local function readFragments()
  local d = lp:FindFirstChild("Data")
  local f = d and d:FindFirstChild("Fragments")
  return f and tonumber(f.Value) or 0
end
local function findPloksterCF()
  for _, container in ipairs({ Workspace:FindFirstChild("NPCs"), RS:FindFirstChild("NPCs"), Workspace }) do
    if container then
      local npc = container:FindFirstChild("Plokster")
      if npc and npc:IsA("Model") then
        local nr = npc:FindFirstChild("HumanoidRootPart") or npc.PrimaryPart
        if nr then return nr.CFrame end
        local ok, piv = pcall(function() return npc:GetPivot() end)
        if ok and typeof(piv) == "CFrame" then return piv end
      end
    end
  end
  return nil
end
local function checkNeedsStatRefund()
  local waitUntil = os.clock() + 6
  local pts, levels, allFound, extraFruitPts = readStatLevels()
  while not allFound and S.Running and not S.Destroyed and os.clock() < waitUntil do
    task.wait(0.4)
    pts, levels, allFound, extraFruitPts = readStatLevels()
  end
  if not allFound then return false, "Chưa tải được bảng Stats" end
  if extraFruitPts > 5 then
    return true, string.format("Có %d điểm đang nằm ở Trái Ác Quỷ", extraFruitPts)
  end
  local cap = tonumber(Cfg.StatMaxCap) or 2800
  local total = pts + extraFruitPts
  local maxV = 0
  for _, name in ipairs(STAT_ORDER) do
    total += levels[name]
    if levels[name] > maxV then maxV = levels[name] end
  end
  local idealShare = math.min(cap, math.floor(total / 4))
  local tolerance = math.max(20, math.floor(total * 0.02))
  for _, name in ipairs(STAT_ORDER) do
    if levels[name] > idealShare + tolerance then
      return true, string.format("%s (%d) vượt mức chia đều (%d)", name, levels[name], idealShare)
    end
  end
  return false, "Không cần reset, có thể chia đều trực tiếp"
end
local function refundStatPoints(stageTitle)
  local beforePts, beforeLevels, _, beforeFruit = readStatLevels()
  local beforeMax = 0
  for _, name in ipairs(STAT_ORDER) do
    if (beforeLevels[name] or 0) > beforeMax then beforeMax = beforeLevels[name] end
  end
  local function isResetDone()
    local nowPts, nowLevels, _, nowFruit = readStatLevels()
    local nowMax = 0
    for _, name in ipairs(STAT_ORDER) do
      if (nowLevels[name] or 0) > nowMax then nowMax = nowLevels[name] end
    end
    if nowPts > beforePts + 10 or nowMax < beforeMax - 10 or (beforeFruit > 5 and nowFruit <= 1) then
      table.clear(cappedStats)
      return true
    end
    return false
  end
  local function invokePloksterRemote()
    pcall(function() CommF:InvokeServer("BlackbeardReward", "Refund", "1") end)
    task.wait(0.45)
    pcall(function() CommF:InvokeServer("BlackbeardReward", "Refund", "2") end)
    task.wait(1.1)
    if isResetDone() then return true end
    pcall(function() CommF:InvokeServer("BlackbeardReward", "Refund", 1) end)
    task.wait(0.35)
    pcall(function() CommF:InvokeServer("BlackbeardReward", "Refund", 2) end)
    task.wait(0.9)
    return isResetDone()
  end
  local frags = readFragments()
  if frags >= 2500 then
    say(stageTitle, "Đang gọi Reset chỉ số từ xa (2500 Fragments)...")
    if invokePloksterRemote() then
      return true, "Đã Reset chỉ số từ xa thành công!"
    end
    clearHoldPosition()
    local npcCF = findPloksterCF()
    if not npcCF then
      say(stageTitle, "Bay tới Castle on the Sea tìm NPC Plokster để Reset chỉ số...")
      travel(PLOKSTER_CASTLE_CF)
      task.wait(1.2)
      npcCF = findPloksterCF()
    end
    if npcCF then
      say(stageTitle, "Đang đứng trước NPC Plokster để Reset chỉ số...")
      travel(CFrame.new(npcCF.Position + Vector3.new(0, 3, -3.5)))
    end
    for attempt = 1, 2 do
      if not S.Running then break end
      say(stageTitle, "Đang xác nhận Reset chỉ số với Plokster (lần " .. attempt .. ")...")
      if invokePloksterRemote() then
        return true, "Đã Reset chỉ số tại NPC Plokster thành công!"
      end
    end
  end
  local redeemRemote = Remotes and Remotes:FindFirstChild("Redeem")
  if redeemRemote then
    say(stageTitle, "Thử nhập Code Reset chỉ số miễn phí...")
    for _, code in ipairs(FREE_RESET_CODES) do
      if not S.Running then break end
      pcall(function()
        if redeemRemote:IsA("RemoteFunction") then
          redeemRemote:InvokeServer(code)
        elseif redeemRemote:IsA("RemoteEvent") then
          redeemRemote:FireServer(code)
        end
      end)
      task.wait(0.6)
      if isResetDone() then
        return true, "Đã Reset chỉ số bằng Code (" .. code .. ")!"
      end
    end
  end
  if frags < 2500 then
    return false, string.format("Thiếu Fragments để Reset (%d / 2500 Frag)", frags)
  end
  return false, "Server chưa chấp nhận Reset chỉ số"
end
local function stageRebalanceStats(stageTitle)
  stageTitle = stageTitle or "4/6 Chia đều chỉ số"
  say(stageTitle, "Kiểm tra phân bổ Melee / Defense / Sword / Gun...")
  if Cfg.AutoStats == false then return end
  S.Rebalancing = true
  local ok, err = pcall(function()
    local needRefund, why = checkNeedsStatRefund()
    if needRefund and Cfg.AutoRefundStats ~= false and not S.RefundTried then
      S.RefundTried = true
      say(stageTitle, why .. " -> Tiến hành Reset chỉ số...")
      local resetOk, msg = refundStatPoints(stageTitle)
      say(stageTitle, msg)
      if not resetOk then
        if readFragments() < 2500 then S.RefundTried = false end
      end
      task.wait(0.8)
    end
    say(stageTitle, "Đang chia đều điểm vào Melee / Defense / Sword / Gun...")
    for _ = 1, 6 do
      if not S.Running or S.Destroyed then break end
      distributeStatsEvenly(true)
      local remPts = readStatLevels()
      if remPts <= 0 then break end
      task.wait(0.35)
    end
  end)
  S.Rebalancing = false
  if not ok then
    say(stageTitle, "Lỗi cân bằng chỉ số: " .. tostring(err):sub(1, 60))
  else
    say(stageTitle, "Hoàn tất: " .. S.StatsText)
  end
end
return stageRebalanceStats
end)()
local FruitAuto = (function()
local FRUIT_ALIASES = {
  buddha     = { "Human-Human: Buddha", "Buddha-Buddha" },
  humanbuddha= { "Human-Human: Buddha", "Buddha-Buddha" },
  phoenix    = { "Bird-Bird: Phoenix", "Phoenix-Phoenix" },
  birdphoenix= { "Bird-Bird: Phoenix", "Phoenix-Phoenix" },
  falcon     = { "Bird-Bird: Falcon", "Falcon-Falcon", "Eagle-Eagle" },
  birdfalcon = { "Bird-Bird: Falcon", "Falcon-Falcon" },
  eagle      = { "Eagle-Eagle", "Falcon-Falcon", "Bird-Bird: Falcon" },
  blade      = { "Blade-Blade", "Chop-Chop" },
  chop       = { "Blade-Blade", "Chop-Chop" },
  portal     = { "Portal-Portal", "Door-Door" },
  door       = { "Portal-Portal", "Door-Door" },
  pain       = { "Pain-Pain", "Paw-Paw" },
  paw        = { "Pain-Pain", "Paw-Paw" },
  spider     = { "Spider-Spider", "String-String" },
  string     = { "Spider-Spider", "String-String" },
  ghost      = { "Ghost-Ghost", "Revive-Revive" },
  revive     = { "Ghost-Ghost", "Revive-Revive" },
  spirit     = { "Spirit-Spirit", "Soul-Soul" },
  soul       = { "Spirit-Spirit", "Soul-Soul" },
  rocket     = { "Rocket-Rocket", "Kilo-Kilo" },
  kilo       = { "Rocket-Rocket", "Kilo-Kilo" },
  trex       = { "T-Rex-T-Rex" },
  dragon     = { "Dragon-Dragon", "Dragon (West)-Dragon (West)", "Dragon (East)-Dragon (East)" },
  dragonwest = { "Dragon (West)-Dragon (West)", "Dragon-Dragon" },
  dragoneast = { "Dragon (East)-Dragon (East)", "Dragon-Dragon" },
}
local failedStoreUntil = setmetatable({}, { __mode = "k" })
local nextStoreAt = 0
local watchedBag, watchedChar, bagFruitConn, charFruitConn = nil, nil, nil, nil
local function invokeCommTimeout(timeoutSec, ...)
  local done, packed = false, nil
  local args = table.pack(...)
  local th = task.spawn(function()
    packed = table.pack(pcall(function()
      return CommF:InvokeServer(table.unpack(args, 1, args.n))
    end))
    done = true
  end)
  local deadline = os.clock() + (timeoutSec or 4.0)
  while not done and not S.Destroyed and os.clock() < deadline do
    task.wait(0.05)
  end
  if not done then
    pcall(task.cancel, th)
    return false, "TIMEOUT"
  end
  return table.unpack(packed, 1, packed.n)
end
local function isPhysicalFruit(tool)
  if not (tool and tool:IsA("Tool")) then return false end
  if tool:FindFirstChild("EatRemote") ~= nil then return true end
  if tool:GetAttribute("OriginalName") ~= nil then return true end
  if tostring(tool.ToolTip or "") == "Blox Fruit" then return false end
  if tool.Name:find("Fruit", 1, true) and tool:FindFirstChild("Fruit") ~= nil then return true end
  return tool.Name:match("%s+[Ff]ruit$") ~= nil
end
local function buildFruitStoreCodes(item)
  local codes, seen = {}, {}
  local function push(c)
    if type(c) == "string" and c ~= "" and not seen[c] then
      seen[c] = true
      codes[#codes + 1] = c
    end
  end
  local orig = item:GetAttribute("OriginalName")
  if type(orig) == "string" and orig ~= "" then
    push(orig)
    if not orig:find("-", 1, true) then push(orig .. "-" .. orig) end
  end
  local base = item.Name:gsub("%s+[Ff]ruit$", ""):gsub("^[Tt]rái%s+", ""):match("^%s*(.-)%s*$") or ""
  if base ~= "" then
    if base:find("-", 1, true) then
      push(base)
    else
      push(base .. "-" .. base)
    end
    local key = base:lower():gsub("[^a-z0-9]", "")
    local aliases = FRUIT_ALIASES[key]
    if aliases then
      for _, al in ipairs(aliases) do push(al) end
    end
  end
  push(item.Name)
  return codes
end
local function hasUnstoredPhysicalFruit()
  local now = os.clock()
  for _, container in ipairs({ char(), lp:FindFirstChildOfClass("Backpack") }) do
    if container then
      for _, item in ipairs(container:GetChildren()) do
        if isPhysicalFruit(item) and (not failedStoreUntil[item] or now >= failedStoreUntil[item]) then
          return true
        end
      end
    end
  end
  return false
end
local function refreshFruitDisplay(extraNote)
  local note = extraNote and (" (" .. extraNote .. ")") or ""
  S.FruitText = string.format("✦ Tự cất trái: đã cất %d%s", S.FruitStored, note)
end
local function bindFruitWatchers()
  local bp = lp:FindFirstChildOfClass("Backpack")
  if bp ~= watchedBag then
    if bagFruitConn then pcall(function() bagFruitConn:Disconnect() end); bagFruitConn = nil end
    watchedBag = bp
    if bp then
      bagFruitConn = bp.ChildAdded:Connect(function(ch)
        if not S.Destroyed and isPhysicalFruit(ch) then nextStoreAt = 0 end
      end)
    end
  end
  local c = char()
  if c ~= watchedChar then
    if charFruitConn then pcall(function() charFruitConn:Disconnect() end); charFruitConn = nil end
    watchedChar = c
    if c then
      charFruitConn = c.ChildAdded:Connect(function(ch)
        if not S.Destroyed and isPhysicalFruit(ch) then nextStoreAt = 0 end
      end)
    end
  end
end
local function storeAllFruits()
  if Cfg.AutoStoreFruit == false then return false end
  local storedAny = false
  local fullName = nil
  local now = os.clock()
  for _, container in ipairs({ char(), lp:FindFirstChildOfClass("Backpack") }) do
    if container then
      for _, item in ipairs(container:GetChildren()) do
        if not (S.Running and not S.Destroyed) then break end
        if isPhysicalFruit(item) and item.Parent then
          local skipUntil = failedStoreUntil[item]
          if not skipUntil or now >= skipUntil then
            local codes = buildFruitStoreCodes(item)
            local stored = false
            for _, code in ipairs(codes) do
              local ok, res = invokeCommTimeout(3.5, "StoreFruit", code, item)
              local stillInPlayer = item.Parent ~= nil
                and (item.Parent == char() or item.Parent == lp:FindFirstChildOfClass("Backpack"))
              if ok and (res == true or not stillInPlayer) then
                stored = true
                storedAny = true
                S.FruitStored += 1
                break
              end
              local msg = tostring(res or ""):lower()
              if msg:find("full", 1, true) or msg:find("already", 1, true) or msg:find("max", 1, true) then
                break
              end
            end
            if not stored and item.Parent then
              failedStoreUntil[item] = os.clock() + 45
              fullName = item.Name:gsub("%s+[Ff]ruit$", "")
            end
          end
        end
      end
    end
  end
  refreshFruitDisplay(fullName and ("trùng " .. fullName) or nil)
  return storedAny
end
local fruitWorker = task.spawn(function()
  while not S.Destroyed do
    if S.Running and lp.Team then
      pcall(bindFruitWatchers)
      local now = os.clock()
      if Cfg.AutoStoreFruit ~= false and (now >= nextStoreAt or hasUnstoredPhysicalFruit()) then
        pcall(storeAllFruits)
        nextStoreAt = os.clock() + 1.8
      end
    end
    task.wait(0.8)
  end
end)
return {
  Stop = function()
    if fruitWorker then pcall(task.cancel, fruitWorker); fruitWorker = nil end
    if bagFruitConn then pcall(function() bagFruitConn:Disconnect() end); bagFruitConn = nil end
    if charFruitConn then pcall(function() charFruitConn:Disconnect() end); charFruitConn = nil end
  end,
}
end)()
local function runPipeline()
  if not ensureTeamAndReady() then return end
  if not ensureSea3() then return end
  stageGodhuman()
  if not S.Running then return end
  stageBossHunt("2/6 Săn Cake Queen", { "Cake Queen" }, CAKE_QUEEN_FALLBACKS, { "Buddy Sword" }, "IceCream")
  if not S.Running or S.Hopping then return end
  stageBossHunt("3/6 Săn Boss Hydra", { "Hydra Leader", "Island Empress" }, HYDRA_FALLBACKS, { "Venom Bow", "Serpent Bow" }, "Hydra")
  if not S.Running or S.Hopping then return end
  stageRebalanceStats("4/6 Reset & Chia chỉ số")
  if not S.Running or S.Hopping then return end
  S.BuddyTarget = tonumber(Cfg.BuddyMastery) or 300
  S.BowTarget = tonumber(Cfg.BowMastery) or 250
  stageFarmMastery("5/6 Mastery Buddy Sword", { "Buddy Sword" }, S.BuddyTarget, "sword")
  if not S.Running or S.Hopping then return end
  stageFarmMastery("6/6 Mastery Venom Bow", { "Venom Bow", "Serpent Bow" }, S.BowTarget, "bow")
  if S.Running and not S.Hopping then
    clearHoldPosition()
    AimEngine:Clear()
    cancelTween()
    stageRebalanceStats("Hoàn tất cân bằng chỉ số")
    say("Hoàn thành!", "Đã mở đủ all chiêu Buddy Sword & Venom Bow + chia đều 4 chỉ số!")
    while S.Running and not S.Destroyed and not S.Hopping do
      task.wait(8)
    end
  end
end
local statsWorker = task.spawn(function()
  while not S.Destroyed do
    if S.Running and alive() then
      pcall(ensureBusoHaki)
      pcall(distributeStatsEvenly)
      pcall(updateMasteryDisplay)
    end
    task.wait(2.5)
  end
end)
local FixLag = (function()
local VFX_DISABLE_CLASSES = {
  ParticleEmitter = true,
  Trail = true,
  Beam = true,
  Fire = true,
  Smoke = true,
  Sparkles = true,
  PointLight = true,
  SpotLight = true,
  SurfaceLight = true,
}
local POST_DISABLE_CLASSES = {
  BlurEffect = true,
  BloomEffect = true,
  SunRaysEffect = true,
  DepthOfFieldEffect = true,
}
local lagQueue = {}
local lagScanThread, lagQueueThread = nil, nil
local lagWsConn, lagLightConn = nil, nil
local function isOwnCharacterDescendant(obj)
  local c = lp.Character
  return c ~= nil and obj:IsDescendantOf(c)
end
local function optimizeLightingObject(obj)
  if not (obj and obj.Parent) then return end
  local cls = obj.ClassName
  if POST_DISABLE_CLASSES[cls] then
    pcall(function() obj.Enabled = false end)
  elseif cls == "ColorCorrectionEffect" and obj.Name == "PortalZColorInvert" then
    pcall(function() obj.Enabled = false end)
  elseif cls == "Atmosphere" then
    pcall(function()
      obj.Density = 0
      obj.Glare = 0
      obj.Haze = 0
    end)
  elseif cls == "Clouds" then
    pcall(function() obj.Enabled = false end)
  end
end
local function optimizeWorldObject(obj)
  if not (obj and obj.Parent) then return end
  local cls = obj.ClassName
  if VFX_DISABLE_CLASSES[cls] then
    pcall(function() obj.Enabled = false end)
    return
  elseif cls == "Explosion" then
    pcall(function()
      obj.Visible = false
      obj.BlastPressure = 0
    end)
    return
  elseif cls == "Clouds" then
    pcall(function() obj.Enabled = false end)
    return
  end
  if isOwnCharacterDescendant(obj) then return end
  if obj:IsA("BasePart") then
    pcall(function()
      obj.Material = Enum.Material.SmoothPlastic
      obj.Reflectance = 0
      obj.CastShadow = false
    end)
    if cls == "MeshPart" and Cfg.FixLagStripTextures ~= false then
      pcall(function() obj.TextureID = "" end)
    end
  elseif cls == "SpecialMesh" and Cfg.FixLagStripTextures ~= false then
    pcall(function() obj.TextureId = "" end)
  elseif (cls == "Decal" or cls == "Texture") and Cfg.FixLagStripTextures ~= false then
    pcall(function() obj.Transparency = 1 end)
  elseif cls == "SurfaceAppearance" and Cfg.FixLagStripTextures ~= false then
    pcall(function() obj:Destroy() end)
  end
end
local function applyGlobalFixLagSettings()
  pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
  pcall(function() settings().Rendering.EditQualityLevel = Enum.QualityLevel.Level01 end)
  pcall(function() settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01 end)
  pcall(function()
    Lighting.GlobalShadows = false
    Lighting.ShadowSoftness = 0
    Lighting.FogEnd = 9e9
    Lighting.EnvironmentDiffuseScale = 0
    Lighting.EnvironmentSpecularScale = 0
    if Lighting.Brightness < 1 then Lighting.Brightness = 2 end
  end)
  pcall(function() Workspace.GlobalWind = Vector3.zero end)
  local terrain = Workspace:FindFirstChildOfClass("Terrain")
  if terrain then
    pcall(function()
      terrain.WaterWaveSize = 0
      terrain.WaterWaveSpeed = 0
      terrain.WaterReflectance = 0
      terrain.WaterTransparency = 0
    end)
    pcall(function()
      if type(sethiddenproperty) == "function" then
        sethiddenproperty(terrain, "Decoration", false)
      end
    end)
  end
  for _, obj in ipairs(Lighting:GetDescendants()) do
    optimizeLightingObject(obj)
  end
end
local function stopFixLag()
  if lagWsConn then pcall(function() lagWsConn:Disconnect() end); lagWsConn = nil end
  if lagLightConn then pcall(function() lagLightConn:Disconnect() end); lagLightConn = nil end
  if lagScanThread then pcall(task.cancel, lagScanThread); lagScanThread = nil end
  if lagQueueThread then pcall(task.cancel, lagQueueThread); lagQueueThread = nil end
  table.clear(lagQueue)
end
local function startFixLag()
  stopFixLag()
  if Cfg.FixLag == false or S.Destroyed then return end
  applyGlobalFixLagSettings()
  lagWsConn = Workspace.DescendantAdded:Connect(function(obj)
    if not S.Destroyed and Cfg.FixLag ~= false and #lagQueue < 1000 then
      lagQueue[#lagQueue + 1] = obj
    end
  end)
  lagLightConn = Lighting.DescendantAdded:Connect(function(obj)
    if not S.Destroyed and Cfg.FixLag ~= false then
      task.defer(optimizeLightingObject, obj)
    end
  end)
  lagQueueThread = task.spawn(function()
    while not S.Destroyed and Cfg.FixLag ~= false do
      local n = #lagQueue
      if n > 0 then
        local batch = math.min(n, 260)
        for i = n, n - batch + 1, -1 do
          local item = lagQueue[i]
          lagQueue[i] = nil
          optimizeWorldObject(item)
        end
      end
      task.wait(0.15)
    end
  end)
  lagScanThread = task.spawn(function()
    local ok, list = pcall(Workspace.GetDescendants, Workspace)
    if not ok or type(list) ~= "table" then return end
    for idx, obj in ipairs(list) do
      if S.Destroyed or Cfg.FixLag == false then return end
      optimizeWorldObject(obj)
      if idx % 350 == 0 then
        task.wait(0.03)
      end
    end
  end)
end
if Cfg.FixLag ~= false then
  startFixLag()
end
return {
  Start = startFixLag,
  Stop = stopFixLag,
}
end)()
return (function()
local uiParent = nil
if type(gethui) == "function" then
  local ok, res = pcall(gethui)
  if ok and res then uiParent = res end
end
uiParent = uiParent or lp:FindFirstChildOfClass("PlayerGui")
for _, oldName in ipairs({ "CuongDzHubUI" }) do
  local oldGui = uiParent and uiParent:FindFirstChild(oldName)
  if oldGui then oldGui:Destroy() end
end
local function make(class, props, par)
  local o = Instance.new(class)
  if class == "TextLabel" or class == "TextButton" or class == "ScreenGui" then
    o.AutoLocalize = false
  end
  for k, v in pairs(props) do o[k] = v end
  o.Parent = par
  return o
end
local function corner(par, r) make("UICorner", { CornerRadius = UDim.new(0, r) }, par) end
local function stroke(par, col, th, tr)
  return make("UIStroke", { Color = col, Thickness = th or 1.5, Transparency = tr or 0 }, par)
end
local C = {
  BgPure   = Color3.fromRGB(255, 255, 255),
  BgSoft   = Color3.fromRGB(244, 247, 253),
  BgSilver = Color3.fromRGB(229, 236, 248),
  Card     = Color3.fromRGB(238, 243, 251),
  Border   = Color3.fromRGB(203, 213, 228),
  Ink      = Color3.fromRGB(15, 23, 42),
  SubText  = Color3.fromRGB(71, 85, 105),
  Ice      = Color3.fromRGB(14, 165, 233),
  Blue     = Color3.fromRGB(37, 99, 235),
  Obsidian = Color3.fromRGB(15, 23, 42),
  BtnOff   = Color3.fromRGB(100, 116, 139),
  BtnText  = Color3.fromRGB(255, 255, 255),
}
local gui = make("ScreenGui", {
  Name = "CuongDzHubUI",
  ResetOnSpawn = false,
  DisplayOrder = 100,
  ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, uiParent)
local hud = make("CanvasGroup", {
  Name = "HUD",
  Size = UDim2.fromOffset(660, 264),
  AnchorPoint = Vector2.new(0.5, 0),
  Position = UDim2.new(0.5, 0, 0, 16),
  BackgroundColor3 = C.BgPure,
  BackgroundTransparency = 0.03,
  BorderSizePixel = 0,
  Active = true,
}, gui)
corner(hud, 16)
local uiScale = make("UIScale", { Scale = 1.15 }, hud)
local function updateViewportScale()
  local cam = Workspace.CurrentCamera
  local vp = (gui.AbsoluteSize.X > 0 and gui.AbsoluteSize) or (cam and cam.ViewportSize)
  if vp then
    uiScale.Scale = math.min(math.clamp(vp.Y / 900, 0.85, 1.3), math.max(0.45, (vp.X - 32) / 660))
  end
end
updateViewportScale()
connect(gui:GetPropertyChangedSignal("AbsoluteSize"), updateViewportScale)
local bgGrad = make("UIGradient", {
  Rotation = 20,
  Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, C.BgPure),
    ColorSequenceKeypoint.new(0.55, C.BgSoft),
    ColorSequenceKeypoint.new(1, C.BgSilver),
  }),
}, hud)
local hudStroke = stroke(hud, Color3.new(1, 1, 1), 2.8, 0)
local strokeGrad = make("UIGradient", {
  Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, C.Obsidian),
    ColorSequenceKeypoint.new(0.35, C.Ice),
    ColorSequenceKeypoint.new(0.7, C.BgPure),
    ColorSequenceKeypoint.new(1, C.Blue),
  }),
}, hudStroke)
local artFrame = make("ImageLabel", {
  Name = "AnimeHero",
  Size = UDim2.fromOffset(166, 240),
  Position = UDim2.fromOffset(12, 12),
  BackgroundColor3 = C.Obsidian,
  BackgroundTransparency = 0.08,
  BorderSizePixel = 0,
  Image = "",
  ImageColor3 = Color3.new(1, 1, 1),
  ScaleType = Enum.ScaleType.Crop,
  ClipsDescendants = true,
}, hud)
corner(artFrame, 12)
stroke(artFrame, C.Ice, 2, 0.15)
local artFallback = make("TextLabel", {
  Text = "⚔\nASUNA\n[ Đang tải ảnh... ]",
  Font = Enum.Font.GothamBlack,
  TextSize = 15,
  TextColor3 = C.BtnText,
  Size = UDim2.fromScale(1, 1),
  BackgroundTransparency = 1,
}, artFrame)
local artBadge = make("Frame", {
  Name = "AsunaBadge",
  Size = UDim2.new(1, 0, 0, 28),
  Position = UDim2.new(0, 0, 1, -28),
  BackgroundColor3 = C.Obsidian,
  BackgroundTransparency = 0.3,
  BorderSizePixel = 0,
  Visible = false,
  ZIndex = 3,
}, artFrame)
make("TextLabel", {
  Text = "⚔ ASUNA YUUKI",
  Font = Enum.Font.GothamBlack,
  TextSize = 12,
  TextColor3 = C.BtnText,
  Size = UDim2.fromScale(1, 1),
  BackgroundTransparency = 1,
  ZIndex = 4,
}, artBadge)
task.spawn(function()
  local function showLoadedAsset(assetId)
    if type(assetId) == "string" and assetId ~= "" then
      artFrame.Image = assetId
      artFallback.Visible = false
      artBadge.Visible = true
      return true
    end
    return false
  end
  local custom = Cfg.AnimeImage
  if type(custom) == "string" and custom:find("^rbxasset") then
    showLoadedAsset(custom)
    return
  end
  local getAssetFn = (type(getcustomasset) == "function" and getcustomasset)
    or (type(env.getcustomasset) == "function" and env.getcustomasset)
    or (type(getsynasset) == "function" and getsynasset)
    or (type(env.getsynasset) == "function" and env.getsynasset)
    or nil
  local writeFn = (type(writefile) == "function" and writefile) or (type(env.writefile) == "function" and env.writefile) or nil
  local readFn = (type(readfile) == "function" and readfile) or (type(env.readfile) == "function" and env.readfile) or nil
  local isFileFn = (type(isfile) == "function" and isfile) or (type(env.isfile) == "function" and env.isfile) or nil
  if not (getAssetFn and writeFn) then
    artFallback.Text = "⚔\nASUNA\n[ CUONGDZHUB ]"
    return
  end
  local function detectImageExt(bytes)
    if type(bytes) ~= "string" or #bytes < 512 then return nil end
    if bytes:sub(1, 4) == "\137PNG" then return "png" end
    if bytes:sub(1, 3) == "\255\216\255" then return "jpg" end
    return nil
  end
  local function tryUseLocalFile(path)
    if not (isFileFn and readFn and type(path) == "string" and path ~= "") then return false end
    local okEx, exists = pcall(isFileFn, path)
    if not (okEx and exists) then return false end
    local okRd, bytes = pcall(readFn, path)
    if not (okRd and detectImageExt(bytes)) then return false end
    local okAs, assetId = pcall(getAssetFn, path)
    if okAs and showLoadedAsset(assetId) then return true end
    return false
  end
  -- 1. Kiểm tra file Asuna đã lưu sẵn trong workspace (hoặc file người dùng chỉ định)
  if type(custom) == "string" and not custom:find("^https?://") then
    if tryUseLocalFile(custom) then return end
  end
  for _, cached in ipairs({ "CuongDzHub_asuna.jpg", "CuongDzHub_asuna.png", "asuna.jpg", "asuna.png" }) do
    if tryUseLocalFile(cached) then return end
  end
  local reqFn = (type(request) == "function" and request)
    or (type(http_request) == "function" and http_request)
    or (type(env.request) == "function" and env.request)
    or (type(env.http_request) == "function" and env.http_request)
    or (type(http) == "table" and type(http.request) == "function" and http.request)
    or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
    or (type(fluxus) == "table" and type(fluxus.request) == "function" and fluxus.request)
    or nil
  local function httpFetch(url, method, body, extraHeaders)
    method = method or "GET"
    if reqFn then
      local headers = {
        ["User-Agent"] = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36",
        ["Accept"] = "*/*",
      }
      if type(extraHeaders) == "table" then
        for k, v in pairs(extraHeaders) do headers[k] = v end
      end
      local payload = { Url = url, Method = method, Headers = headers }
      if body ~= nil then payload.Body = body end
      local ok, res = pcall(reqFn, payload)
      if ok and type(res) == "table" and type(res.Body) == "string" and #res.Body > 0 then
        local code = tonumber(res.StatusCode) or 200
        if code >= 200 and code < 400 then
          return res.Body
        end
      end
    end
    if method == "GET" then
      local ok, res = pcall(function() return game:HttpGet(url) end)
      if ok and type(res) == "string" and #res > 0 then
        return res
      end
    end
    return nil
  end
  local function tryDownloadAsuna(url)
    if type(url) ~= "string" or not url:find("^https?://") then return false end
    local bytes = httpFetch(url, "GET")
    local ext = detectImageExt(bytes)
    if not ext then return false end
    local outFile = "CuongDzHub_asuna." .. ext
    local okW = pcall(writeFn, outFile, bytes)
    if not okW then return false end
    local okAs, assetId = pcall(getAssetFn, outFile)
    if okAs and showLoadedAsset(assetId) then
      return true
    end
    return false
  end
  local candidateUrls = {}
  local seenUrl = {}
  local function pushUrl(u)
    if type(u) == "string" and u:find("^https?://") and not seenUrl[u] then
      seenUrl[u] = true
      candidateUrls[#candidateUrls + 1] = u
    end
  end
  if type(custom) == "string" and custom:find("^https?://") then
    pushUrl(custom)
  end
  -- 2. Nguồn AniList GraphQL (nhanh, ổn định, ảnh Asuna Yuuki chất lượng cao)
  pcall(function()
    local gqlBody = HttpService:JSONEncode({
      query = 'query { Character(search: "Asuna Yuuki") { image { large medium } } }',
    })
    local rawAni = httpFetch("https://graphql.anilist.co", "POST", gqlBody, {
      ["Content-Type"] = "application/json",
      ["Accept"] = "application/json",
    })
    if rawAni then
      local okJ, parsed = pcall(HttpService.JSONDecode, HttpService, rawAni)
      local img = okJ and parsed and parsed.data and parsed.data.Character and parsed.data.Character.image
      if type(img) == "table" then
        pushUrl(img.large)
        pushUrl(img.medium)
      end
    end
  end)
  for _, u in ipairs(candidateUrls) do
    if tryDownloadAsuna(u) then return end
  end
  -- 3. Nguồn MyAnimeList / Jikan v4 (Asuna Yuuki ID: 36828)
  pcall(function()
    local rawCh = httpFetch("https://api.jikan.moe/v4/characters/36828", "GET")
    if rawCh then
      local okJ, parsed = pcall(HttpService.JSONDecode, HttpService, rawCh)
      local jpg = okJ and parsed and parsed.data and parsed.data.images and parsed.data.images.jpg and parsed.data.images.jpg.image_url
      pushUrl(jpg)
    end
  end)
  for _, u in ipairs(candidateUrls) do
    if tryDownloadAsuna(u) then return end
  end
  pcall(function()
    local rawPic = httpFetch("https://api.jikan.moe/v4/characters/36828/pictures", "GET")
    if rawPic then
      local okJ, parsed = pcall(HttpService.JSONDecode, HttpService, rawPic)
      if okJ and type(parsed) == "table" and type(parsed.data) == "table" then
        for _, item in ipairs(parsed.data) do
          local jpg = item and item.jpg and item.jpg.image_url
          if jpg and tryDownloadAsuna(jpg) then return end
        end
      end
    end
  end)
  if artFrame.Image ~= "" then return end
  -- 4. Nguồn Kitsu API dự phòng cho Asuna Yuuki
  pcall(function()
    local rawKit = httpFetch("https://kitsu.io/api/edge/characters?filter[name]=Asuna%20Yuuki", "GET")
    if rawKit then
      local okJ, parsed = pcall(HttpService.JSONDecode, HttpService, rawKit)
      local first = okJ and parsed and parsed.data and parsed.data[1]
      local orig = first and first.attributes and first.attributes.image and first.attributes.image.original
      if orig then tryDownloadAsuna(orig) end
    end
  end)
  if artFrame.Image == "" then
    artFallback.Text = "⚔\nASUNA\n[ CUONGDZHUB ]"
  end
end)
local infoX = 192
local infoW = -204
local titleLbl = make("TextLabel", {
  Text = "⚡ CUONGDZHUB",
  Font = Enum.Font.GothamBlack,
  TextSize = 21,
  TextColor3 = Color3.new(1, 1, 1),
  TextXAlignment = Enum.TextXAlignment.Left,
  Position = UDim2.fromOffset(infoX, 10),
  Size = UDim2.fromOffset(182, 30),
  BackgroundTransparency = 1,
}, hud)
make("UIGradient", {
  Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, C.Obsidian),
    ColorSequenceKeypoint.new(0.65, C.Blue),
    ColorSequenceKeypoint.new(1, C.Ice),
  }),
}, titleLbl)
local lagBtn = make("TextButton", {
  Name = "FixLagBtn",
  Text = Cfg.FixLag ~= false and "FIX LAG: ON" or "FIX LAG: OFF",
  Font = Enum.Font.GothamBold,
  TextSize = 12,
  TextColor3 = C.BtnText,
  Size = UDim2.fromOffset(92, 28),
  Position = UDim2.new(1, -284, 0, 12),
  BackgroundColor3 = Cfg.FixLag ~= false and C.Blue or C.BtnOff,
  BorderSizePixel = 0,
}, hud)
corner(lagBtn, 10)
stroke(lagBtn, C.Ice, 1.3, 0.35)
local hopBtn = make("TextButton", {
  Name = "HopBtn",
  Text = "HOP SERVER",
  Font = Enum.Font.GothamBold,
  TextSize = 12,
  TextColor3 = C.BtnText,
  Size = UDim2.fromOffset(94, 28),
  Position = UDim2.new(1, -186, 0, 12),
  BackgroundColor3 = C.Obsidian,
  BorderSizePixel = 0,
}, hud)
corner(hopBtn, 10)
stroke(hopBtn, C.Border, 1.3, 0.2)
local runBtn = make("TextButton", {
  Name = "RunBtn",
  Text = "DỪNG",
  Font = Enum.Font.GothamBold,
  TextSize = 13,
  TextColor3 = C.BtnText,
  Size = UDim2.fromOffset(78, 28),
  Position = UDim2.new(1, -86, 0, 12),
  BackgroundColor3 = C.Obsidian,
  BorderSizePixel = 0,
}, hud)
corner(runBtn, 10)
stroke(runBtn, C.Ice, 1.4, 0.15)
local function formatPlayerTitle()
  local uname = tostring(lp.Name or "?")
  local dname = tostring(lp.DisplayName or uname)
  local namePart = (dname ~= "" and dname ~= uname) and (dname .. " (@" .. uname .. ")") or uname
  local d = lp:FindFirstChild("Data")
  local lv = d and d:FindFirstChild("Level")
  local lvStr = (lv and tonumber(lv.Value)) and ("  •  Lv. " .. tostring(lv.Value)) or ""
  return "⚔ PLAYER: " .. namePart .. lvStr
end
local playerCard = make("Frame", {
  Name = "PlayerCard",
  Position = UDim2.fromOffset(infoX, 44),
  Size = UDim2.new(1, infoW, 0, 28),
  BackgroundColor3 = C.Card,
  BackgroundTransparency = 0.06,
  BorderSizePixel = 0,
}, hud)
corner(playerCard, 8)
stroke(playerCard, C.Border, 1.2, 0.15)
local lPlayer = make("TextLabel", {
  Name = "PlayerNameLabel",
  Text = formatPlayerTitle(),
  Font = Enum.Font.GothamBold,
  TextSize = 13,
  TextColor3 = C.Ink,
  TextXAlignment = Enum.TextXAlignment.Left,
  TextTruncate = Enum.TextTruncate.AtEnd,
  Position = UDim2.fromOffset(12, 0),
  Size = UDim2.new(1, -24, 1, 0),
  BackgroundTransparency = 1,
}, playerCard)
local statusCard = make("Frame", {
  Position = UDim2.fromOffset(infoX, 78),
  Size = UDim2.new(1, infoW, 0, 62),
  BackgroundColor3 = C.Card,
  BackgroundTransparency = 0.06,
  BorderSizePixel = 0,
}, hud)
corner(statusCard, 10)
stroke(statusCard, C.Border, 1.2, 0.15)
local lStage = make("TextLabel", {
  Text = "▶ Khởi động",
  Font = Enum.Font.GothamBold,
  TextSize = 16,
  TextColor3 = C.Ink,
  TextXAlignment = Enum.TextXAlignment.Left,
  TextTruncate = Enum.TextTruncate.AtEnd,
  Position = UDim2.fromOffset(12, 6),
  Size = UDim2.new(1, -24, 0, 24),
  BackgroundTransparency = 1,
}, statusCard)
local lStatus = make("TextLabel", {
  Text = "...",
  Font = Enum.Font.GothamMedium,
  TextSize = 13,
  TextColor3 = C.SubText,
  TextXAlignment = Enum.TextXAlignment.Left,
  TextTruncate = Enum.TextTruncate.AtEnd,
  Position = UDim2.fromOffset(12, 32),
  Size = UDim2.new(1, -24, 0, 22),
  BackgroundTransparency = 1,
}, statusCard)
local function makeMasteryCard(title, _, offsetLeft)
  local card = make("Frame", {
    Position = UDim2.new(0, infoX + offsetLeft, 0, 148),
    Size = UDim2.fromOffset(222, 54),
    BackgroundColor3 = C.Card,
    BackgroundTransparency = 0.06,
    BorderSizePixel = 0,
  }, hud)
  corner(card, 10)
  stroke(card, C.Border, 1.2, 0.15)
  make("TextLabel", {
    Text = title,
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    TextColor3 = C.SubText,
    TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(12, 6),
    Size = UDim2.new(1, -24, 0, 15),
    BackgroundTransparency = 1,
  }, card)
  return make("TextLabel", {
    Text = "0 / 300",
    Font = Enum.Font.GothamBlack,
    TextSize = 18,
    TextColor3 = C.Blue,
    TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(12, 24),
    Size = UDim2.new(1, -24, 0, 24),
    BackgroundTransparency = 1,
  }, card)
end
local lBuddy = makeMasteryCard("⚔ BUDDY SWORD MASTERY", 0, 0)
local lBow   = makeMasteryCard("✦ VENOM BOW MASTERY", 0, 234)
local statCard = make("Frame", {
  Position = UDim2.fromOffset(infoX, 210),
  Size = UDim2.new(1, infoW, 0, 42),
  BackgroundColor3 = C.Card,
  BackgroundTransparency = 0.06,
  BorderSizePixel = 0,
}, hud)
corner(statCard, 8)
stroke(statCard, C.Border, 1.1, 0.2)
local lStats = make("TextLabel", {
  Text = S.StatsText .. "\n" .. S.FruitText,
  Font = Enum.Font.GothamBold,
  TextSize = 12,
  TextColor3 = C.Ink,
  Size = UDim2.new(1, -16, 1, 0),
  Position = UDim2.fromOffset(8, 0),
  TextXAlignment = Enum.TextXAlignment.Center,
  TextWrapped = true,
  BackgroundTransparency = 1,
}, statCard)
local auraGlyphs = { "✦", "⚡", "◈", "❖" }
local petals = {}
local petalLayer = make("Frame", {
  Name = "AnimeAura",
  Size = UDim2.fromScale(1, 1),
  BackgroundTransparency = 1,
  ZIndex = 6,
  Active = false,
}, hud)
for i = 1, 14 do
  petals[i] = {
    o = make("TextLabel", {
      Text = auraGlyphs[(i % #auraGlyphs) + 1],
      TextSize = 10 + (i % 3) * 3,
      TextColor3 = (i % 2 == 0) and C.Ice or C.Blue,
      TextTransparency = 0.55,
      BackgroundTransparency = 1,
      Size = UDim2.fromOffset(20, 20),
      ZIndex = 6,
    }, petalLayer),
    x = math.random() * 650,
    y = math.random() * 260,
    v = 14 + math.random() * 20,
    ph = math.random() * 6.28,
  }
end
local toggleBtn = make("TextButton", {
  Name = "UIToggle",
  Text = "⚡",
  Font = Enum.Font.GothamBlack,
  TextSize = 26,
  TextColor3 = C.Ink,
  Size = UDim2.fromOffset(56, 56),
  AnchorPoint = Vector2.new(0, 0.5),
  Position = UDim2.new(0, 16, 0.5, 0),
  BackgroundColor3 = C.BgPure,
  BorderSizePixel = 0,
}, gui)
corner(toggleBtn, 28)
local toggleStroke = stroke(toggleBtn, Color3.new(1, 1, 1), 2.8, 0)
make("UIGradient", {
  Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, C.Obsidian),
    ColorSequenceKeypoint.new(0.5, C.Ice),
    ColorSequenceKeypoint.new(1, C.Blue),
  }),
}, toggleStroke)
local function makeDraggable(handle, target)
  local dragging, dragInput, startMouse, startPos = false, nil, nil, nil
  local moved = false
  connect(handle.InputBegan, function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
      dragging, dragInput, startMouse, startPos, moved = true, inp, inp.Position, target.Position, false
    end
  end)
  connect(UIS.InputChanged, function(inp)
    if not dragging then return end
    if inp == dragInput or inp.UserInputType == Enum.UserInputType.MouseMovement then
      local delta = inp.Position - startMouse
      if delta.Magnitude > 4 then moved = true end
      target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
  end)
  connect(UIS.InputEnded, function(inp)
    if inp == dragInput then dragging, dragInput = false, nil end
  end)
  return function() return moved end
end
makeDraggable(hud, hud)
local toggleWasDragged = makeDraggable(toggleBtn, toggleBtn)
local uiVisible = true
local function setUIVisible(v)
  uiVisible = v
  hud.Visible = v
  toggleBtn.Text = v and "⚡" or "⚔"
end
connect(toggleBtn.Activated, function()
  if not toggleWasDragged() then setUIVisible(not uiVisible) end
end)
connect(UIS.InputBegan, function(e, gp)
  if not gp and e.KeyCode == Enum.KeyCode.RightShift then
    setUIVisible(not uiVisible)
  end
end)
local farmThread = nil
local function stopRuntimeState()
  clearLodAnchor()
  clearHoldPosition()
  cancelTween()
  releaseHeldInput()
  AimEngine:Clear()
  setStabilizer(false)
  restoreCollisions()
end
local function startFarm()
  if farmThread then pcall(task.cancel, farmThread) end
  S.Running = true
  S.Hopping = false
  runBtn.Text = "DỪNG"
  runBtn.BackgroundColor3 = C.Obsidian
  farmThread = task.spawn(function()
    while S.Running and not S.Destroyed do
      local ok, err = pcall(runPipeline)
      if not ok and S.Running and not S.Destroyed then
        stopRuntimeState()
        say("Lỗi tự phục hồi", tostring(err):sub(1, 90))
        task.wait(2.5)
      else
        break
      end
    end
  end)
end
connect(runBtn.Activated, function()
  if S.Running then
    S.Running = false
    S.Hopping = false
    if farmThread then pcall(task.cancel, farmThread); farmThread = nil end
    stopRuntimeState()
    runBtn.Text = "CHẠY"
    runBtn.BackgroundColor3 = C.Blue
    say(nil, "Đã tạm dừng bởi người dùng")
  else
    startFarm()
  end
end)
connect(lagBtn.Activated, function()
  Cfg.FixLag = not (Cfg.FixLag ~= false)
  if Cfg.FixLag then
    lagBtn.Text = "FIX LAG: ON"
    lagBtn.BackgroundColor3 = C.Blue
    FixLag.Start()
  else
    lagBtn.Text = "FIX LAG: OFF"
    lagBtn.BackgroundColor3 = C.BtnOff
    FixLag.Stop()
  end
end)
connect(hopBtn.Activated, function()
  if S.Hopping then return end
  if farmThread then pcall(task.cancel, farmThread); farmThread = nil end
  stopRuntimeState()
  S.Running = true
  runBtn.Text = "DỪNG"
  runBtn.BackgroundColor3 = C.Obsidian
  task.spawn(function()
    hopServer("Hop Server thủ công")
  end)
end)
local animT = 0
connect(RunService.RenderStepped, function(dt)
  animT += dt
  if hud.Visible then
    bgGrad.Rotation = 20 + animT * 24
    strokeGrad.Rotation = animT * 85
    artFrame.Position = UDim2.fromOffset(12, 12 + math.sin(animT * 2.1) * 3)
    for _, p in ipairs(petals) do
      p.y += p.v * dt
      if p.y > 270 then
        p.y = -18
        p.x = math.random() * 650
      end
      p.o.Position = UDim2.fromOffset(p.x + math.sin(animT * 1.6 + p.ph) * 14, p.y)
      p.o.Rotation = math.sin(animT + p.ph) * 42
    end
    lPlayer.Text = formatPlayerTitle()
    lStage.Text = "▶ " .. S.Stage
    lStatus.Text = S.Status
    lBuddy.Text = S.Buddy .. " / " .. tostring(S.BuddyTarget or Cfg.BuddyMastery)
    lBow.Text   = S.Bow   .. " / " .. tostring(S.BowTarget or Cfg.BowMastery)
    lStats.Text = S.StatsText .. "\n" .. S.FruitText
  end
  local pulse = math.sin(animT * 3.2) * 2.5
  toggleBtn.Size = UDim2.fromOffset(56 + pulse, 56 + pulse)
end)
local API = {}
function API.Destroy()
  if S.Destroyed then return end
  S.Destroyed = true
  S.Running = false
  S.Hopping = false
  if farmThread then pcall(task.cancel, farmThread); farmThread = nil end
  if statsWorker then pcall(task.cancel, statsWorker); statsWorker = nil end
  FruitAuto.Stop()
  FixLag.Stop()
  stopRuntimeState()
  AimEngine:Destroy()
  for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
  table.clear(conns)
  if gui and gui.Parent then gui:Destroy() end
  if env.CuongDzHub == API then env.CuongDzHub = nil end
  if _G.CuongDzHubInstance == API then _G.CuongDzHubInstance = nil end
end
env.CuongDzHub = API
_G.CuongDzHubInstance = API
startFarm()
return API
end)()

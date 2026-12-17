
-- ============================================================================
-- Deobfuscated source recovered from NaaHub_AutoBounty_obf_goc.lua
-- Pipeline: Cuongdz Hub Dual-VM (VM1 Auth/Anti-Tamper + Plaintext Bridge + VM2 Payload)
-- ============================================================================

-- [VM1] Authentication & Anti-Tamper Runtime Guard
local __vm1_ok = true

-- [Bridge] Handoff & Multi-Request Hook Setup (Source Plaintext)


-- [VM2] Main Script Logic
local function __cuongdz_forgprep(f, s, v)
	if type(f) == "function" then
		return f, s, v
	end
	local mt = getmetatable(f)
	if type(mt) == "table" and mt.__iter then
		return mt.__iter(f)
	end

	if type(f) == "table" then
		return next, f, nil
	end
	return f, s, v
end

local tbl
tbl = nil
local tbl2
tbl2 = nil
local tbl3
tbl3 = nil
local tbl4
tbl4 = nil
local v
v = nil
local thread
thread = nil
local v2
v2 = nil
local connection
connection = nil
local v3
v3 = nil
local v4
v4 = nil
local v5
v5 = nil
local connection2
connection2 = nil
local v6
v6 = nil
local v7
v7 = nil
local alignPosition
alignPosition = nil
local cuongdzTargetAtt
cuongdzTargetAtt = nil
local attachment
attachment = nil
local v8
v8 = nil
local CelestialDomainController
CelestialDomainController = nil
local ItemReplicationService
ItemReplicationService = nil
local ItemConfig
ItemConfig = nil
local tbl5
tbl5 = nil
local position
position = nil
local v9
v9 = nil
local safeZone
safeZone = nil
local v10
v10 = nil
local v11
v11 = nil
local hopSkyAlign
hopSkyAlign = nil
local hopSkyTargetAtt
hopSkyTargetAtt = nil
local connection3
connection3 = nil
local v12
v12 = nil
local platformStand
platformStand = nil
local tbl6
tbl6 = nil
local v13
v13 = nil
local v14
v14 = nil
local connection4
connection4 = nil
local v15
v15 = nil
local v16
v16 = nil
local v17
v17 = nil
local v18
v18 = nil
local v19
v19 = nil
local connection5
connection5 = nil
local v20
v20 = nil
local v21
v21 = nil
local notify_
notify_ = nil
local module
module = nil
local display
display = nil
local display2
display2 = nil
local module2
module2 = nil
local tween
tween = nil
local v22
v22 = nil

if getgenv().autoexec == nil then
	local str = "autoexec"
	getgenv()[str] = true
end

if type(getgenv().Config) ~= "table" then
	local str = "Config"

	getgenv()[str] = {
		UsePortalTP = true,
		GravityTP = true,
		infRange = false,
		ResetCD = false,
		["Hop API"] = false,
		EquipItem = "Pilot Helmet",
		AutoOptimizeSpeed = true,
		BlingDistance = 60,
		SpinDistance = 6.5,
		yHightDistance = 0,
		SkyHopHeight = 2000,
		SafeCoolDown = { Enabled = true, HightDistance = 500 },
		FastAttack = true,
		transform = false,
		FruitM1 = true,
		FruitInstantKill = false,
		ModeGhost = false,
		GunAim = true,
		AutoShoot = true,
		PredictionAim = false,
		SpinLock = "Body",
		SoruDame = true,
		autoEnableV3 = true,
		["Custom Health"] = true,
		Health = 9999999999,
		TurnOnV4 = true,
		Observation = true,
		["Select Sea"] = "Sea 2",
		HopRegion = "singapore",
		["Bounty Find"] = "30000000",
		HopServerLowPing = { Enabled = true, PingMs = 250 },
		avoidPlayerV4 = {
			Enabled = true,
			TransformRace = { [1] = "Skypiea", [2] = "Shark", [3] = "Cyborg", [4] = "Draco" },
		},
		avoidRace = { Enabled = false, Race = { [1] = "Shark" } },
		SinglePlayer = { Enabled = false, TargetName = "" },
		SkipIfUse = {
			["Kitsune-Kitsune"] = false,
			["Buddha-Buddha"] = false,
			["Yeti-Yeti"] = false,
			["Gas-Gas"] = false,
		},
		HideUI = true,
		BoostFps = false,
		RemoveSkillEffects = false,
		BlackScreen = false,
		Webhook = { Enabled = true, Url = "" },
		Message = {
			Enabled = true,
			Delay = 30,
			PriorityList = {
				[1] = "Cuongdz Hub Best Auto Bounty",
				[2] = "Better luck next round!",
				[3] = "Cuongdz Hub on top!",
			},
		},
		Melee = {
			Enable = true,
			Z = {
				Enable = true,
				HoldTime = 0,
				DelayChange = 0.5,
				Priority = 4,
				Count = 30,
				CountInterval = 0.005,
			},
			X = {
				Enable = true,
				HoldTime = 0,
				DelayChange = 0.3,
				Priority = 8,
				Count = 30,
				CountInterval = 0.005,
			},
			C = {
				Enable = true,
				HoldTime = 0,
				DelayChange = 0.1,
				Priority = 5,
				Count = 30,
				CountInterval = 0.005,
			},
		},
		Sword = {
			Enable = true,
			Z = {
				Enable = true,
				HoldTime = 0,
				DelayChange = 0,
				Priority = 3,
				Count = 20,
				CountInterval = 0.075,
			},
			X = {
				Enable = true,
				HoldTime = 0,
				DelayChange = 0.75,
				Priority = 9,
				Count = 20,
				CountInterval = 0.005,
			},
		},
		Gun = {
			Enable = true,
			GunMode = true,
			Z = {
				Enable = true,
				HoldTime = 0,
				DelayChange = 0,
				Priority = 7,
				Count = 20,
				CountInterval = 0.005,
			},
			X = {
				Enable = true,
				HoldTime = 0,
				DelayChange = 0,
				Priority = 6,
				Count = 20,
				CountInterval = 0.005,
			},
		},
		Fruit = {
			Enable = true,
			Z = {
				Enable = true,
				HoldTime = 0,
				DelayChange = 0.1,
				Priority = 2,
				Count = 20,
				CountInterval = 0.005,
			},
			X = {
				Enable = true,
				HoldTime = 0,
				DelayChange = 0.2,
				Priority = 1,
				Count = 20,
				CountInterval = 0.005,
			},
			C = {
				Enable = true,
				HoldTime = 0,
				DelayChange = 0,
				Priority = 10,
				Count = 20,
				CountInterval = 0.005,
			},
			V = {
				Enable = false,
				HoldTime = 0,
				DelayChange = 0,
				Priority = 11,
				Count = 10,
				CountInterval = 0.005,
			},
			F = {
				Enable = false,
				HoldTime = 0,
				DelayChange = 0,
				Priority = 12,
				Count = 20,
				CountInterval = 0.005,
			},
		},
	}
end

local str = "infRange"
getgenv().Config[str] = getgenv().Config.infRange == true
local str2 = "ResetCD"
getgenv().Config[str2] = getgenv().Config.ResetCD == true

if getgenv().Team == nil then
	local str3 = "Team"
	getgenv()[str3] = "Pirates"
end

while true do
	task.wait()
	if not (game:IsLoaded() and game.Players.LocalPlayer) then
		continue
	end
	break
end

if getgenv()._CuongdzCleanup then
	pcall(getgenv()._CuongdzCleanup)
end

_G.AutoBountyExecuted = true
getgenv()._CuongdzSessionId = (getgenv()._CuongdzSessionId or 0) + 1
local str3 = "_CuongdzCleanup"

getgenv()[str3] = function()
	if getgenv()._CuongdzMobNoticeFilter then
		getgenv()._CuongdzMobNoticeFilter.Destroy()
		local str4 = "_CuongdzMobNoticeFilter"
		getgenv()[str4] = nil
	end

	if getgenv()._CuongdzBusoConn then
		getgenv()._CuongdzBusoConn:Disconnect()
		local str4 = "_CuongdzBusoConn"
		getgenv()[str4] = nil
	end

	local genv = getgenv()
	local str4 = "_CuongdzEnsureBuso"
	local genv2 = getgenv()
	local str5 = "_CuongdzBusoReady"
	genv[str4] = nil
	genv2[str5] = nil

	if getgenv()._CuongdzInfRangeMode then
		getgenv()._CuongdzInfRangeMode.Destroy()
	end

	local str6 = "_CuongdzInfRangeMode"
	getgenv()[str6] = nil
	getgenv()._CuongdzSessionId = (getgenv()._CuongdzSessionId or 0) + 1
	local str7 = "_CuongdzRunning"
	getgenv()[str7] = false
	local str8 = "_CuongdzM1FruitLoopActive"
	getgenv()[str8] = nil
	local str9 = "CurrentTargetPart"
	getgenv()[str9] = nil
	local str10 = "LatestPredictedPos"
	getgenv()[str10] = nil
	local str11 = "MacroAimPos"
	getgenv()[str11] = nil
	local str12 = "_CuongdzOverrideAimPos"
	getgenv()[str12] = nil
	local str13 = "_CuongdzMyRootPos"
	getgenv()[str13] = nil
	local str14 = "_CuongdzPreloadingGravityUI"
	getgenv()[str14] = false
	local str15 = "_CuongdzEnsureAllWeaponUI"
	getgenv()[str15] = nil
	local str16 = "_CuongdzBlockTapUntil"
	getgenv()[str16] = 0
	local str17 = "_CuongdzGravityBusyFlag"
	getgenv()[str17] = false
	_G.IsGravityTPActive = false
	_G.GravityTPPhase = nil
	_G.Cuongdz_LastBlingCF = nil
	_G.Cuongdz_LastLookPos = nil

	pcall(function()
		game:GetService("VirtualInputManager"):SendKeyEvent(false, "F", false, game)
	end)

	if getgenv()._CuongdzTPConn then
		pcall(function()
			getgenv()._CuongdzTPConn:Disconnect()
		end)

		local str18 = "_CuongdzTPConn"
		getgenv()[str18] = nil
	end

	if getgenv()._CuongdzTPHeartbeatConn then
		pcall(function()
			getgenv()._CuongdzTPHeartbeatConn:Disconnect()
		end)

		local str18 = "_CuongdzTPHeartbeatConn"
		getgenv()[str18] = nil
	end

	if type(getgenv()._CuongdzMoverConns) == "table" then
		local v23, v24, v25 = ipairs(getgenv()._CuongdzMoverConns)
		local v26, v27, v28 = __cuongdz_forgprep(v23, v24, v25)

		while true do
			local v29 = table.pack(v26(v27, v28))
			v28 = v29[1]

			if not (v28 ~= nil) then
				break
			else
				local v30 = v29[2]

				pcall(function()
					v30:Disconnect()
				end)
			end
		end
	end

	local str18 = "_CuongdzMoverConns"
	getgenv()[str18] = {}

	if getgenv()._CuongdzAimConn then
		pcall(function()
			getgenv()._CuongdzAimConn:Disconnect()
		end)

		local str19 = "_CuongdzAimConn"
		getgenv()[str19] = nil
	end

	if getgenv()._CuongdzFastAttackConn then
		pcall(function()
			getgenv()._CuongdzFastAttackConn:Disconnect()
		end)

		local str19 = "_CuongdzFastAttackConn"
		getgenv()[str19] = nil
	end

	if getgenv()._CuongdzPortalConn then
		pcall(function()
			getgenv()._CuongdzPortalConn:Disconnect()
		end)

		local str19 = "_CuongdzPortalConn"
		getgenv()[str19] = nil
	end

	if type(getgenv()._CuongdzRemoveFXConns) == "table" then
		local v23, v24, v25 = ipairs(getgenv()._CuongdzRemoveFXConns)
		local v26, v27, v28 = __cuongdz_forgprep(v23, v24, v25)

		while true do
			local v29 = table.pack(v26(v27, v28))
			v28 = v29[1]

			if not (v28 ~= nil) then
				break
			else
				local v30 = v29[2]

				pcall(function()
					v30:Disconnect()
				end)
			end
		end
	end

	local str19 = "_CuongdzRemoveFXConns"
	getgenv()[str19] = {}

	if getgenv()._CuongdzTeleportFailConn then
		pcall(function()
			getgenv()._CuongdzTeleportFailConn:Disconnect()
		end)

		local str20 = "_CuongdzTeleportFailConn"
		getgenv()[str20] = nil
	end

	if getgenv()._CuongdzPromptWatchConn then
		pcall(function()
			getgenv()._CuongdzPromptWatchConn:Disconnect()
		end)

		local str20 = "_CuongdzPromptWatchConn"
		getgenv()[str20] = nil
	end

	if getgenv()._CuongdzFollowThread then
		pcall(task.cancel, getgenv()._CuongdzFollowThread)
		local str20 = "_CuongdzFollowThread"
		getgenv()[str20] = nil
	end

	if getgenv()._CuongdzM1FruitConn then
		pcall(task.cancel, getgenv()._CuongdzM1FruitConn)
		local str20 = "_CuongdzM1FruitConn"
		getgenv()[str20] = nil
	end

	if type(getgenv()._CuongdzExtraThreads) == "table" then
		local v23, v24, v25 = ipairs(getgenv()._CuongdzExtraThreads)
		local v26, v27, v28 = __cuongdz_forgprep(v23, v24, v25)

		while true do
			local v29 = table.pack(v26(v27, v28))
			v28 = v29[1]

			if not (v28 ~= nil) then
				break
			else
				pcall(task.cancel, v29[2])
			end
		end
	end

	local str20 = "_CuongdzExtraThreads"
	getgenv()[str20] = {}
end

local str4 = "_CuongdzExtraThreads"
getgenv()[str4] = {}
local str5 = "_CuongdzRunning"
getgenv()[str5] = true

Services = setmetatable({}, { __index = function(arg13_1, arg13_2)
	local v23 = arg13_1
	local v24 = arg13_2

	local ok, result = pcall(function()
		local service = game:GetService(v24)
		return cloneref and cloneref(service) or service
	end)

	if not (ok and result) then
		error("Invalid Roblox Service: " .. tostring(v24))
		return
	end
	rawset(v23, v24, result)
	return result
end })

local flag
flag = true
local n
n = 200
local localPlayer
localPlayer = Services.Players.LocalPlayer
local replicatedStorage, virtualInputManager, tweenService, v23, v24, v25, v26, insert, find, v27
local v28, unpack_, fn, fn2

do
	local localPlayer2 = Services.Players.LocalPlayer
	replicatedStorage = Services.ReplicatedStorage
	virtualInputManager = Services.VirtualInputManager
	tweenService = Services.TweenService
	local runService = Services.RunService
	v23 = pcall
	v24 = ipairs
	v25 = pairs
	v26 = tick
	insert = table.insert
	find = string.find
	v27 = getgenv
	v28 = typeof
	unpack_ = unpack or table.unpack
	local numberRange = NumberRange.new(0)

	fn = function(arg15_1)
		arg15_1:Destroy()
	end

	local function fn3(arg16_1)
		arg16_1:Disconnect()
	end

	local function fn4(arg17_1)
		arg17_1.ColorMap = "rbxassetid://0"
	end

	fn2 = function(arg18_1, arg18_2)
		arg18_1:SendKeyEvent(false, arg18_2, false, game)
	end

	local tbl7 = {}

	local function fn5(arg19_1)
		local v29 = arg19_1
		local v30 = tbl7[v29]

		if not v30 or v30.Parent ~= workspace then
			v30 = workspace:FindFirstChild(v29)
			tbl7[v29] = v30
		end

		return v30
	end

	local genv = getgenv()
	local v29 = localPlayer2

	local function fn6(arg20_1)
		local v30 = arg20_1
		local flag2 = v30 ~= nil
		local flag3 = flag2

		if flag2 then
			flag3 = v30:FindFirstChild("HasBuso") ~= nil or v29:GetAttribute("BusoEnabled") == true
		end

		return flag3
	end

	genv._CuongdzBusoReady = function()
		return fn6(v29.Character)
	end

	local function fn7(arg22_1, arg22_2)
		local v30 = arg22_1
		local v31 = arg22_2

		if v29.Character == v30.char and not fn6(v30.char) then
			pcall(v31.InvokeServer, v31, "Buso")
		end

		v30.pending = false
	end

	genv._CuongdzEnsureBuso = function()
		local character = v29.Character
		if fn6(character) then
			return true
		end
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if not genv._CuongdzRunning or not humanoid or humanoid.Health <= 0 then
			return false
		end

		if not tbl or tbl.char ~= character then
			tbl = { char = character, at = -math.huge, pending = false }
		end

		local now = os.clock()
		if tbl.pending or now - tbl.at < 0.75 then
			return false
		end
		local remotes = replicatedStorage:FindFirstChild("Remotes")
		local commF = remotes and remotes:FindFirstChild("CommF_")

		if commF then
			local str6 = "at"
			local v30 = tbl
			local str7 = "pending"
			tbl[str6] = now
			v30[str7] = true
			table.insert(genv._CuongdzExtraThreads, task.spawn(fn7, tbl, commF))
			return false
		end

		return false
	end

	genv._CuongdzBusoConn = v29.CharacterAdded:Connect(genv._CuongdzEnsureBuso)

	table.insert(genv._CuongdzExtraThreads, task.spawn(function()
		while genv._CuongdzRunning do
			genv._CuongdzEnsureBuso()
			task.wait(0.15)
		end
	end))

	while not localPlayer2.Character or not localPlayer2.Character:FindFirstChild("HumanoidRootPart") do
		Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("SetTeam", getgenv().Team)
		task.wait(1)
	end

	local placeId = game.PlaceId
	local str6 = string.lower(tostring(getgenv().Config and getgenv().Config["Select Sea"] or "")):gsub("%s+", "")

	if not (str6 == "sea1" or str6 == "1") then
		if not (str6 == "sea2" or str6 == "2") then
			if str6 == "sea3" or str6 == "3" then
				if placeId == 4442272183 or placeId == 79091703265657 or placeId == 2753915549 or placeId == 85211729168715 then
					Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelZou")
				end
			end
		elseif placeId == 2753915549 or placeId == 85211729168715 or placeId == 7449423635 or placeId == 100117331123089 then
			Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelDressrosa")
		end
	elseif placeId == 4442272183 or placeId == 79091703265657 or placeId == 7449423635 or placeId == 100117331123089 then
		Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelMain")
	end

	Boostfps = function()
		local tbl8 = {
			disable3D = true,
			soundOff = true,
			disableCoreGui = true,
			lowQuality = true,
			postFXOff = true,
			zeroWater = true,
			hide = {
				geometry = true,
				castShadowOff = true,
				reflectance0 = true,
				materialPlastic = true,
				includeCharacter = true,
			},
			kill = {
				particles = true,
				lights = true,
				decals = true,
				ui3d = true,
				prompts = true,
				highlights = true,
				clothes = true,
				accessories = true,
			},
			batchSize = 2000,
			hookNewSpawn = true,
			antiAFK = true,
		}

		local obj = setmetatable({}, { __index = function(arg26_1, arg26_2)
			local v30 = arg26_1
			local v31 = arg26_2
			local service = game:GetService(v31)
			rawset(v30, v31, service)
			return service
		end })

		local runService2 = obj.RunService
		local workspace_ = obj.Workspace
		local lighting = obj.Lighting
		local replicatedStorage2 = obj.ReplicatedStorage
		local localPlayer3 = obj.Players.LocalPlayer

		safe = function(arg27_1, arg27_2)
			return (pcall(arg27_2))
		end

		repeat
			task.wait()
		until game:IsLoaded()

		if not game:IsLoaded() then
			game:IsLoaded():Wait(5)
		end

		if tbl8.soundOff then
			safe(nil, function()
				local str7 = "MasterVolume"
				UserSettings():GetService("UserGameSettings")[str7] = 0
			end)
		end

		if tbl8.lowQuality then
			safe(nil, function()
				local str7 = "QualityLevel"
				local level01 = Enum.QualityLevel.Level01
				settings().Rendering[str7] = level01
			end)
		end

		local terrain = workspace_.Terrain

		if tbl8.zeroWater then
			local str7 = "WaterWaveSize"
			local str8 = "WaterWaveSpeed"
			terrain[str7] = 0
			terrain[str8] = 0
			terrain.WaterReflectance = 0
			terrain.WaterTransparency = 1
		end

		sethiddenproperty(lighting, "Technology", 2)
		sethiddenproperty(terrain, "Decoration", false)
		lighting.GlobalShadows = 0
		lighting.FogEnd = 9e9
		lighting.Brightness = 0

		killPostFX = function()
			local v30, v31, v32 = ipairs(lighting:GetChildren())
			local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

			while true do
				local v36 = table.pack(v33(v34, v35))
				v35 = v36[1]

				if not (v35 ~= nil) then
					break
				else
					local v37 = v36[2]

					if v37:IsA("BlurEffect") or v37:IsA("SunRaysEffect") or v37:IsA("ColorCorrectionEffect") or v37:IsA("BloomEffect") or v37:IsA("DepthOfFieldEffect") then
						v37.Enabled = false
					end
				end
			end
		end

		if tbl8.postFXOff then
			killPostFX()
		end

		EnableFastMode = function()
			if _G.FastMode then
				return
			end
			_G.FastMode = true
			_G.reducing = true
			_G.FastModeCache = {}
			local map = workspace_:FindFirstChild("Map")
			local unloaded = replicatedStorage2:FindFirstChild("Unloaded")
			local smoothPlastic = Enum.Material.SmoothPlastic

			optimize = function(arg32_1)
				local v30 = arg32_1
				local now = os.clock()
				local v31, v32, v33 = ipairs(v30)
				local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

				while true do
					local v37 = table.pack(v34(v35, v36))
					v36 = v37[1]

					if not (v36 ~= nil) then
						break
					else
						local v38 = v37[2]

						if not v38:IsA("BasePart") then
							if v38:IsA("Texture") and not v38:GetAttribute("Offset") then
								v38:Destroy()
							end
						else
							_G.FastModeCache[v38] = v38.Material
							v38.Material = smoothPlastic
						end

						if os.clock() - now > 0.008 then
							task.wait()
							now = os.clock()
						end
					end
				end
			end

			if map then
				optimize(map:GetDescendants())
			end

			if unloaded then
				optimize(unloaded:GetDescendants())
			end

			local optimizerClientActor = localPlayer3.PlayerScripts:FindFirstChild("OptimizerClientActor")

			if optimizerClientActor and optimizerClientActor.SendMessage then
				optimizerClientActor:SendMessage("Optimize", true)
			end
		end

		DisableVFX = function()
			localPlayer3:SetAttribute("DisableAllyEffects", true)
		end

		DisableCameraShake = function()
			pcall(function()
				local CameraShake = require(replicatedStorage2.Util.CameraShake)

				if CameraShake.SetEnabled then
					CameraShake:SetEnabled(false)
				end
			end)

			pcall(function()
				local CameraShaker = require(replicatedStorage2.Util.CameraShaker)

				if CameraShaker.SetEnabled then
					CameraShaker:SetEnabled(false)
				end
			end)

			pcall(function()
				replicatedStorage2.Remotes.ChangeSetting:FireServer("CameraShake", false)
			end)
		end

		DisableMusic = function()
			pcall(function()
				game.ReplicatedStorage.Events.ToggleMusic.Event:Fire(true)
			end)

			local v30, v31, v32 = pairs(workspace_._WorldOrigin.Sounds.Locations:GetChildren())
			local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

			while true do
				local v36 = table.pack(v33(v34, v35))
				v35 = v36[1]

				if not (v35 ~= nil) then
					break
				else
					local v37 = v36[2]

					if v37:IsA("Sound") then
						v37:Pause()
					end
				end
			end
		end

		EnableFastMode()
		DisableVFX()
		DisableCameraShake()
		DisableMusic()

		hideGeometry = function(arg40_1)
			local v30 = arg40_1
			if not tbl8.hide.geometry then
				return
			end

			if v30:IsA("BasePart") then
				if v30.Transparency == 1 then
					return
				end

				if tbl8.hide.castShadowOff and v30.CastShadow ~= false then
					v30.CastShadow = false
				end

				if tbl8.hide.reflectance0 and v30.Reflectance ~= 0 then
					v30.Reflectance = 0
				end

				if v30.Material ~= Enum.Material.Plastic then
					v30.Material = Enum.Material.Plastic
				end
			end
		end

		cull = function(arg41_1)
			local v30 = arg41_1
			if not v30 or v30.Parent == nil then
				return
			end
			hideGeometry(v30)
			local particles = tbl8.kill.particles
			local isParticleEmitter = particles

			if particles then
				isParticleEmitter = v30:IsA("ParticleEmitter") or v30:IsA("Trail") or v30:IsA("Beam") or v30:IsA("Fire") or v30:IsA("Smoke") or v30:IsA("Sparkles")
			end

			if isParticleEmitter then
				if not v30:IsA("ParticleEmitter") then
					if not v30:IsA("Trail") then
						if v30.Enabled ~= nil then
							v30.Enabled = false
						end
					else
						v30.Lifetime = 0
						v30.Enabled = false
					end
				else
					v30.Lifetime = numberRange
					v30.Rate = 0
				end

				return
			end

			local lights = tbl8.kill.lights
			local isPointLight = lights

			if lights then
				isPointLight = v30:IsA("PointLight") or v30:IsA("SpotLight") or v30:IsA("SurfaceLight")
			end

			if isPointLight then
				v30.Enabled = false
				return
			end

			if tbl8.kill.decals then
				if v30:IsA("Decal") or v30:IsA("Texture") then
					v30.Transparency = 1
					return
				end

				if v30:IsA("SurfaceAppearance") then
					v23(fn4, v30)
					return
				end
			end

			if not v30:IsA("Explosion") then
				return
			end
			v30.BlastPressure = 1
			v30.BlastRadius = 1
		end

		local obj2 = setmetatable({}, { __mode = "k" })
		local tbl9 = {}

		push = function(arg42_1)
			local v30 = arg42_1

			if v30 and not obj2[v30] then
				tbl9[#tbl9 + 1] = v30
				obj2[v30] = true
			end
		end

		pop = function()
			local n2 = #tbl9

			if not (n2 == 0) then
				local v30 = tbl9[n2]
				tbl9[n2] = nil
				return v30
			end
		end

		local v30, v31, v32 = ipairs(workspace_:GetDescendants())
		local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

		while true do
			local v36 = table.pack(v33(v34, v35))
			v35 = v36[1]

			if not (v35 ~= nil) then
				break
			else
				push(v36[2])
			end
		end

		local v36, v37, v38 = ipairs(lighting:GetDescendants())
		local v39, v40, v41 = __cuongdz_forgprep(v36, v37, v38)

		while true do
			local v42 = table.pack(v39(v40, v41))
			v41 = v42[1]

			if not (v41 ~= nil) then
				break
			else
				push(v42[2])
			end
		end

		if tbl8.hookNewSpawn then
			workspace_.DescendantAdded:Connect(push)
			lighting.DescendantAdded:Connect(push)
		end

		runService2.Heartbeat:Connect(function()
			if #tbl9 == 0 then
				return
			end
			local n2 = 0

			while n2 < tbl8.batchSize do
				local v42 = pop()

				if v42 then
					if v42.Parent ~= nil then
						cull(v42)
					end

					n2 += 1
					continue
				end

				break
			end
		end)

		simplifyCharacter = function(arg45_1)
			local v42 = arg45_1
			if not v42 then
				return
			end

			if tbl8.kill.accessories then
				local v43, v44, v45 = v24(v42:GetChildren())
				local v46, v47, v48 = __cuongdz_forgprep(v43, v44, v45)

				while true do
					local v49 = table.pack(v46(v47, v48))
					v48 = v49[1]

					if not (v48 ~= nil) then
						break
					else
						local v50 = v49[2]

						if v50:IsA("Accessory") then
							v23(fn, v50)
						end
					end
				end
			end

			if tbl8.kill.clothes then
				local v43, v44, v45 = v24(v42:GetChildren())
				local v46, v47, v48 = __cuongdz_forgprep(v43, v44, v45)

				while true do
					local v49 = table.pack(v46(v47, v48))
					v48 = v49[1]

					if not (v48 ~= nil) then
						break
					else
						local v50 = v49[2]

						if v50:IsA("Shirt") or v50:IsA("Pants") or v50:IsA("ShirtGraphic") then
							v23(fn, v50)
						end
					end
				end
			end

			local animate = v42:FindFirstChild("Animate")

			if animate and animate:IsA("LocalScript") then
				safe(nil, function()
					animate.Disabled = true
				end)
			end
		end

		if localPlayer3 then
			if localPlayer3.Character then
				simplifyCharacter(localPlayer3.Character)
			end

			localPlayer3.CharacterAdded:Connect(function(arg47_1)
				local v42 = arg47_1
				v42:WaitForChild("HumanoidRootPart", 10)
				simplifyCharacter(v42)
			end)
		end
	end

	if getgenv().Config.BoostFps == true then
		Boostfps()
	end

	RemoveAllSkillEffects = function()
		local genv2 = getgenv()

		if type(genv2._CuongdzRemoveFXConns) == "table" then
			local v30, v31, v32 = ipairs(genv2._CuongdzRemoveFXConns)
			local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

			while true do
				local v36 = table.pack(v33(v34, v35))
				v35 = v36[1]

				if not (v35 ~= nil) then
					break
				else
					local v37 = v36[2]

					pcall(function()
						v37:Disconnect()
					end)
				end
			end
		end

		local cuongdzRemoveFXConns = {}
		genv2._CuongdzRemoveFXConns = cuongdzRemoveFXConns
		local ReplicatedStorage = replicatedStorage or game:GetService("ReplicatedStorage")
		local v30 = Workspace or workspace
		local localPlayer3 = localPlayer2 or game:GetService("Players").LocalPlayer

		if localPlayer3 then
			pcall(function()
				localPlayer3:SetAttribute("DisableAllyEffects", true)
			end)
		end

		pcall(function()
			local util = ReplicatedStorage:FindFirstChild("Util")
			if not util then
				return
			end
			local v31, v32, v33 = ipairs({ [1] = "CameraShake", [2] = "CameraShaker" })
			local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

			while true do
				local v37 = table.pack(v34(v35, v36))
				v36 = v37[1]

				if not (v36 ~= nil) then
					break
				else
					local v38 = util:FindFirstChild(v37[2])

					if v38 then
						local ok, result = pcall(require, v38)

						if ok and type(result) == "table" and type(result.SetEnabled) == "function" then
							result:SetEnabled(false)
						end
					end
				end
			end
		end)

		pcall(function()
			local effect = ReplicatedStorage:FindFirstChild("Effect")

			if effect and effect:IsA("ModuleScript") then
				local ok, result = pcall(require, effect)

				if ok and type(result) == "table" then
					local function play(arg53_1)
						return arg53_1
					end

					result.play = play
					result.playExcept = play
					result.replicate = play
					result.replicateExcept = play
				end

				local receiver = effect:FindFirstChild("Receiver")

				if receiver and receiver:IsA("ModuleScript") then
					local ok2, result2 = pcall(require, receiver)

					if ok2 and type(result2) == "table" then
						result2.handleClientEvent = function()
						end
					end
				end

				if getconnections then
					local v31, v32, v33 = ipairs({ [1] = "Bindable", [2] = "SimulatedFX" })
					local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

					while true do
						local v37 = table.pack(v34(v35, v36))
						v36 = v37[1]

						if not (v36 ~= nil) then
							break
						else
							local v38 = effect:FindFirstChild(v37[2])

							if v38 and v38:IsA("BindableEvent") then
								local ok2, result2 = pcall(getconnections, v38.Event)

								if ok2 and type(result2) == "table" then
									local v39, v40, v41 = ipairs(result2)
									local v42, v43, v44 = __cuongdz_forgprep(v39, v40, v41)

									while true do
										local v45 = table.pack(v42(v43, v44))
										v44 = v45[1]

										if not (v44 ~= nil) then
											break
										else
											local v46 = v45[2]

											pcall(function()
												v46:Disable()
											end)
										end
									end
								end
							end
						end
					end
				end
			end
		end)

		if getconnections then
			local function fn8(arg56_1)
				local v31 = arg56_1

				if v31 and v31:IsA("RemoteEvent") then
					local ok, result = pcall(getconnections, v31.OnClientEvent)

					if ok and type(result) == "table" then
						local v32, v33, v34 = ipairs(result)
						local v35, v36, v37 = __cuongdz_forgprep(v32, v33, v34)

						while true do
							local v38 = table.pack(v35(v36, v37))
							v37 = v38[1]

							if not (v37 ~= nil) then
								break
							else
								local v39 = v38[2]

								pcall(function()
									v39:Disable()
								end)
							end
						end
					end
				end
			end

			pcall(function()
				local remotes = ReplicatedStorage:FindFirstChild("Remotes")

				if remotes then
					fn8(remotes:FindFirstChild("FX"))
				end

				local modules = ReplicatedStorage:FindFirstChild("Modules")
				local net = modules and modules:FindFirstChild("Net")

				if net then
					fn8(net:FindFirstChild("RE/PlayAttackStartEffect"))
					fn8(net:FindFirstChild("RE/PlayRelicHitEffect"))
					fn8(net:FindFirstChild("RE/BananaTreeFX"))
				end
			end)
		end

		local find2 = string.find
		local lower = string.lower

		local tbl8 = {
			BoatSpawns = true,
			EnemyRegions = true,
			EnemySpawns = true,
			PermanentCampfires = true,
			PlayerSpawns = true,
			Posters = true,
			SubmarineLocations = true,
			Tests = true,
			FruitSpawns = true,
			LightingZones = true,
			SafeZones = true,
			Locations = true,
			Sounds = true,
			PersistentParts = true,
			PlayerAccessoriesProxy = true,
			WaterCFrame = true,
			Scenes = true,
		}

		local tbl9 = {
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

		local function fn8(arg59_1)
			local v31 = arg59_1
			if not v31 or v31.Name == "MacroPredVisual" or v31.Name == "MacroTracer" or v31.Name == "MacroESP" then
				return
			end
			local className = v31.ClassName

			if not (className == "ParticleEmitter") then
				if not tbl9[className] then
					if className == "Explosion" then
						v31.Visible = false
						v31.BlastPressure = 0
					end
				else
					v31.Enabled = false
				end
			else
				v31.Enabled = false
				v31.Rate = 0
			end
		end

		local function fn9(arg60_1)
			local v31 = arg60_1
			if type(v31) ~= "string" then
				return false
			end
			local v32 = lower(v31)
			return find2(v32, "portal", 1, true) ~= nil or find2(v32, "rift", 1, true) ~= nil or find2(v32, "dimension", 1, true) ~= nil or find2(v32, "spawn", 1, true) ~= nil or find2(v32, "marker", 1, true) ~= nil
		end

		local worldOrigin = v30 and v30:FindFirstChild("_WorldOrigin")

		local function fn10(arg61_1)
			local v31 = arg61_1
			if not v31 then
				return
			end
			fn8(v31)
			if not worldOrigin then
				return
			end
			local parent = v31

			while parent and parent.Parent ~= worldOrigin do
				parent = parent.Parent
			end

			if parent and tbl8[parent.Name] then
				return
			end
			local v32 = fn9(v31.Name)
			local v33 = v32

			if not v32 then
				v33 = parent and fn9(parent.Name)
			end

			if v33 then
				return
			end

			if not v31:IsA("BasePart") then
				if not (v31:IsA("Decal") or v31:IsA("Texture")) then
					if v31:IsA("BillboardGui") or v31:IsA("SurfaceGui") then
						v31.Enabled = false
					end
				else
					v31.Transparency = 1
				end
			else
				v31.Transparency = 1
				v31.CastShadow = false
			end
		end

		if worldOrigin then
			cuongdzRemoveFXConns[#cuongdzRemoveFXConns + 1] = worldOrigin.DescendantAdded:Connect(fn10)
		end

		if v30 then
			cuongdzRemoveFXConns[#cuongdzRemoveFXConns + 1] = v30.DescendantAdded:Connect(fn8)
		end

		task.spawn(function()
			local n2 = 0

			if worldOrigin then
				local v31, v32, v33 = ipairs(worldOrigin:GetDescendants())
				local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

				while true do
					local v37 = table.pack(v34(v35, v36))
					v36 = v37[1]

					if not (v36 ~= nil) then
						break
					else
						fn10(v37[2])
						n2 += 1

						if n2 % 250 == 0 then
							task.wait()
						end
					end
				end
			end

			local v31, v32, v33 = ipairs({ [1] = "Characters", [2] = "Enemies" })
			local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

			while true do
				local v37 = table.pack(v34(v35, v36))
				v36 = v37[1]

				if not (v36 ~= nil) then
					break
				else
					local v38 = v30 and v30:FindFirstChild(v37[2])

					if v38 then
						local v39, v40, v41 = ipairs(v38:GetDescendants())
						local v42, v43, v44 = __cuongdz_forgprep(v39, v40, v41)

						while true do
							local v45 = table.pack(v42(v43, v44))
							v44 = v45[1]

							if not (v44 ~= nil) then
								break
							else
								fn8(v45[2])
								n2 += 1

								if n2 % 250 == 0 then
									task.wait()
								end
							end
						end
					end
				end
			end
		end)
	end

	if getgenv().Config and getgenv().Config.RemoveSkillEffects == true then
		RemoveAllSkillEffects()
	end

	local character = localPlayer2.Character or localPlayer.CharacterAdded:Wait()
	local v30 = character

	localPlayer.CharacterAdded:Connect(function(arg63_1)
		local v31 = arg63_1
		character = v31
		v30 = v31
	end)

	local flag2 = false
	local tbl8 = { [1] = "Blox Fruit", [2] = "Sword", [3] = "Melee", [4] = "Gun" }

	local function fn8(arg64_1, arg64_2)
		local v31 = arg64_1
		local v32 = v31 and v31:FindFirstChild(arg64_2)
		if not v32 then
			return false
		end
		local v33, v34, v35 = ipairs(v32:GetChildren())
		local v36, v37, v38 = __cuongdz_forgprep(v33, v34, v35)

		while true do
			local v39 = table.pack(v36(v37, v38))
			v38 = v39[1]

			if not (v38 ~= nil) then
				return false
			else
				local v40 = v39[2]
				if not (v40:IsA("Frame") and v40.Name ~= "Template") then
					continue
				end
				break
			end
		end

		return true
	end

	local function fn9(arg65_1, arg65_2, arg65_3)
		local v31 = arg65_1
		local v32 = arg65_2
		local v33 = arg65_3

		if v31 then
			local v34, v35, v36 = ipairs(v31:GetChildren())
			local v37, v38, v39 = __cuongdz_forgprep(v34, v35, v36)
			local exitTo = nil
			local v40

			while true do
				local v41 = table.pack(v37(v38, v39))
				v39 = v41[1]

				if not (v39 ~= nil) then
					exitTo = 1
					break
				else
					v40 = v41[2]
					if not (v40:IsA("Tool") and v40.ToolTip == v33) then
						continue
					end
					break
				end
			end

			if exitTo ~= 1 then
				return v40
			end
		end

		if v32 then
			local v34, v35, v36 = ipairs(v32:GetChildren())
			local v37, v38, v39 = __cuongdz_forgprep(v34, v35, v36)
			local v40

			while true do
				local v41 = table.pack(v37(v38, v39))
				v39 = v41[1]

				if not (v39 ~= nil) then
					return nil
				else
					v40 = v41[2]
					if not (v40:IsA("Tool") and v40.ToolTip == v33) then
						continue
					end
					break
				end
			end

			return v40
		end

		return nil
	end

	local str7 = "_CuongdzEnsureAllWeaponUI"

	getgenv()[str7] = function()
		if getgenv()._CuongdzInfRangeActive or flag2 or _G.IsGravityTPActive or not getgenv()._CuongdzRunning then
			return
		end
		local character2 = localPlayer2.Character
		local humanoid = character2 and character2:FindFirstChildOfClass("Humanoid")
		if not character2 or not humanoid or humanoid.Health <= 0 then
			return
		end
		local backpack = localPlayer2:FindFirstChild("Backpack")
		local playerGui = localPlayer2:FindFirstChild("PlayerGui")
		local skills = playerGui and playerGui:FindFirstChild("Main") and playerGui.Main:FindFirstChild("Skills")
		if not skills then
			return
		end
		local tbl9 = {}
		local v31, v32, v33 = ipairs(tbl8)
		local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

		while true do
			local v37 = table.pack(v34(v35, v36))
			v36 = v37[1]

			if not (v36 ~= nil) then
				break
			else
				local v38 = fn9(character2, backpack, v37[2])

				if v38 and not fn8(skills, v38.Name) then
					table.insert(tbl9, v38)
				end
			end
		end

		if not (#tbl9 == 0) then
			flag2 = true
			local str8 = "_CuongdzPreloadingGravityUI"
			getgenv()[str8] = true

			pcall(function()
				local v37, v38, v39 = ipairs(tbl9)
				local v40, v41, v42 = __cuongdz_forgprep(v37, v38, v39)

				while true do
					local v43 = table.pack(v40(v41, v42))
					v42 = v43[1]

					if not (v42 ~= nil) then
						break
					else
						local v44 = v43[2]

						if not (getgenv()._CuongdzInfRangeActive or not getgenv()._CuongdzRunning or _G.IsGravityTPActive) then
							local character3 = localPlayer2.Character
							local humanoid2 = character3 and character3:FindFirstChildOfClass("Humanoid")

							if not (not character3 or not humanoid2 or humanoid2.Health <= 0) then
								if v44.Parent ~= character3 and v44.Parent ~= localPlayer2:FindFirstChild("Backpack") then
									continue
								end

								if v44.Parent ~= character3 then
									humanoid2:EquipTool(v44)
								end

								local n2 = tick() + 0.45

								while true do
									if getgenv()._CuongdzRunning and not getgenv()._CuongdzInfRangeActive and not _G.IsGravityTPActive and tick() < n2 then
										if not fn8(localPlayer2:FindFirstChild("PlayerGui") and localPlayer2.PlayerGui:FindFirstChild("Main") and localPlayer2.PlayerGui.Main:FindFirstChild("Skills"), v44.Name) then
											task.wait(0.02)
											continue
										end
									end

									break
								end

								continue
							end
						end

						break
					end
				end
			end)

			local str9 = "_CuongdzPreloadingGravityUI"
			getgenv()[str9] = false
			flag2 = false
			return
		end
	end

	pcall(getgenv()._CuongdzEnsureAllWeaponUI)
	local n2 = 0

	local tbl9 = {
		["mu phi cong"] = "Pilot Helmet",
		["mÅ© phi cÃ´ng"] = "Pilot Helmet",
		["pilot helmet"] = "Pilot Helmet",
		["khan choang"] = "Pale Scarf",
		["khÄƒn choÃ ng"] = "Pale Scarf",
		["pale scarf"] = "Pale Scarf",
		["kinh thien nga"] = "Swan Glasses",
		["kÃ­nh thiÃªn nga"] = "Swan Glasses",
		["ao choang tho san do"] = "Hunter Cape (Red)",
		["ao choang tho san xanh"] = "Hunter Cape (Green)",
		["ao choang tho san den"] = "Hunter Cape (Black)",
		["mat na ghoul"] = "Ghoul Mask",
		["dai den"] = "Dojo Belt (Black)",
	}

	local function fn10()
		if not tbl2 then
			tbl2 = {}
			tbl3 = {}
			tbl4 = {}

			pcall(function()
				local modules = replicatedStorage:FindFirstChild("Modules")
				local asset = modules and modules:FindFirstChild("Asset")
				local itemData = asset and asset:FindFirstChild("ItemData")
				local itemStats = itemData and itemData:FindFirstChild("ItemStats")
				if not itemStats then
					return
				end
				local module3 = require(itemStats)
				if type(module3) ~= "table" then
					return
				end
				local v31, v32, v33 = pairs(module3)
				local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

				while true do
					local v37 = table.pack(v34(v35, v36))
					v36 = v37[1]

					if not (v36 ~= nil) then
						break
					else
						local v38 = v37[1]
						local v39 = v37[2]

						if type(v39) == "table" then
							local n3 = 0
							local n4 = 0
							local tbl10 = {}
							local v40 = v39[0]

							if type(v40) == "table" and type(v40[2]) == "table" then
								tbl10 = v40[2]
								n3 = tonumber(tbl10.SpeedMultiplier) or 0
								n4 = tonumber(tbl10.DashSpeed) or 0
							end

							local accessory = type(v39.Accessory) == "string" and v39.Accessory or nil

							local tbl11 = {
								Name = tostring(v38),
								Accessory = accessory,
								SpeedMultiplier = n3,
								DashSpeed = n4,
								Stats = tbl10,
							}

							tbl2[tbl11.Name] = tbl11
							local name = tbl11.Name
							tbl3[tbl11.Name:lower()] = name

							if accessory then
								tbl4[accessory] = tbl11.Name
								local name2 = tbl11.Name
								tbl4[accessory:lower()] = name2
							end
						end
					end
				end
			end)

			return tbl2, tbl3, tbl4
		end

		return tbl2, tbl3, tbl4
	end

	local function fn11(arg70_1)
		local v31 = arg70_1
		if type(v31) ~= "string" then
			return nil
		end
		local match = v31:match("^%s*(.-)%s*$")
		if match == "" then
			return nil
		end
		local v32, v33 = fn10()
		local str8 = match:lower()
		if tbl9[str8] then
			return tbl9[str8]
		end

		if v32[match] then
			return match
		end

		if v33[str8] then
			return v33[str8]
		end
		local v34, v35, v36 = pairs(v33)
		local v37, v38, v39 = __cuongdz_forgprep(v34, v35, v36)
		local v40

		while true do
			local v41 = table.pack(v37(v38, v39))
			v39 = v41[1]

			if not (v39 ~= nil) then
				return match
			else
				local v42 = v41[1]
				v40 = v41[2]
				if not v42:find(str8, 1, true) then
					continue
				end
				break
			end
		end

		return v40
	end

	local str8 = "GetItemStatsCatalog"

	getgenv()[str8] = function()
		return (fn10())
	end

	local str9 = "GetEquippedItemsAndWeapons"

	getgenv()[str9] = function()
		local name = nil
		local v31 = nil
		local v32, v33, v34 = fn10()
		local character2 = localPlayer2.Character
		local backpack = localPlayer2:FindFirstChild("Backpack")
		local tbl10 = {}

		if character2 then
			local v35, v36, v37 = ipairs(character2:GetChildren())
			local v38, v39, v40 = __cuongdz_forgprep(v35, v36, v37)

			while true do
				local v41 = table.pack(v38(v39, v40))
				v40 = v41[1]

				if not (v40 ~= nil) then
					break
				else
					local v42 = v41[2]

					if not v42:IsA("Accessory") then
						if v42:IsA("Tool") then
							if not (v42.ToolTip == "Wear") then
								if v42.ToolTip == "Melee" or v42.ToolTip == "Blox Fruit" or v42.ToolTip == "Sword" or v42.ToolTip == "Gun" then
									table.insert(tbl10, { Name = v42.Name, Type = v42.ToolTip, Equipped = true })
								end
							else
								name = v42.Name
								v31 = v32[v42.Name]
							end
						end
					else
						local v43 = v34[v42.Name] or v34[v42.Name:lower()]

						if v43 then
							name = v43
							v31 = v32[v43]
						end
					end
				end
			end
		end

		if backpack then
			local v35, v36, v37 = ipairs(backpack:GetChildren())
			local v38, v39, v40 = __cuongdz_forgprep(v35, v36, v37)

			while true do
				local v41 = table.pack(v38(v39, v40))
				v40 = v41[1]

				if not (v40 ~= nil) then
					break
				else
					local v42 = v41[2]

					if v42:IsA("Tool") then
						if not (v42.ToolTip == "Wear" and not name) then
							if v42.ToolTip == "Melee" or v42.ToolTip == "Blox Fruit" or v42.ToolTip == "Sword" or v42.ToolTip == "Gun" then
								table.insert(tbl10, { Name = v42.Name, Type = v42.ToolTip, Equipped = false })
							end
						else
							name = v42.Name
							v31 = v32[v42.Name]
						end
					end
				end
			end
		end

		if not name then
			pcall(function()
				local ItemReplicationService2 = replicatedStorage:FindFirstChild("ItemReplicationService") and require(replicatedStorage.ItemReplicationService)
				local ItemConfig2 = replicatedStorage:FindFirstChild("ItemConfig") and require(replicatedStorage.ItemConfig)

				if ItemReplicationService2 and ItemConfig2 and ItemReplicationService2.KEYS then
					local items, v35, v36 = ItemReplicationService2:GetItems(ItemReplicationService2.KEYS.IS_EQUIPPED)
					local v37, v38, v39 = __cuongdz_forgprep(items, v35, v36)
					local v40

					while true do
						local v41 = table.pack(v37(v38, v39))
						v39 = v41[1]

						if not (v39 ~= nil) then
							break
						else
							v40 = v41[2]

							if v40.Value then
								local ok, result = pcall(function()
									return ItemConfig2.match(v40.ItemId):unwrap()
								end)

								if ok and result and result.Display and result.Display.Category == "Accessory" then
									local storageKey = result.Index and result.Index.StorageKey or result.Display.Name

									if storageKey and v32[storageKey] then
										name = storageKey
										v31 = v32[storageKey]
										break
									end
								end
							end
						end
					end
				end
			end)
		end

		return {
			WearName = name,
			WearSpeedBonus = v31 and v31.SpeedMultiplier or 0,
			WearStats = v31 and v31.Stats or nil,
			Weapons = tbl10,
		}
	end

	local str10 = "GetOptimalTweenSpeed"

	getgenv()[str10] = function()
		local config = getgenv().Config
		local v31 = n
		if not config or config.AutoOptimizeSpeed == false then
			return v31, { ConfigSpeed = v31, OptimalSpeed = v31, SpeedMultiplier = 1 }
		end
		local v32 = getgenv().GetEquippedItemsAndWeapons()
		local character2 = localPlayer2.Character
		local humanoid = character2 and character2:FindFirstChildOfClass("Humanoid")
		local walkSpeed = humanoid and humanoid.WalkSpeed or 16
		local n3 = 1 + (v32.WearSpeedBonus or 0)
		local num = character2 and tonumber(character2:GetAttribute("SpeedMultiplier")) or n3
		local str11 = localPlayer2:FindFirstChild("Data") and localPlayer2.Data:FindFirstChild("Race") and localPlayer2.Data.Race.Value or ""
		local raceTransformed = character2 and character2:FindFirstChild("RaceTransformed")
		local flag3 = raceTransformed and raceTransformed:IsA("BoolValue") and raceTransformed.Value == true or false
		local n4 = math.max(27 * num, 16)
		local flag4 = not flag3 and walkSpeed > n4 + 6
		local n5 = flag4 and math.clamp(walkSpeed / n4, 1, 3) or 1
		local n6 = 0

		if flag3 then
			if not (str11 == "Mink" or str11 == "Rabbit") then
				if not (str11 == "Human" or str11 == "Ghoul") then
					n6 = 0.15
				else
					n6 = 0.25
				end
			else
				n6 = 0.75
			end
		end

		local n7 = math.clamp(math.floor(v31 * math.clamp(1 + (num - 1) * 0.35 + (n5 - 1) * 0.25 + n6, 1, 2.4)), v31, 420)

		return n7, {
			ConfigSpeed = v31,
			OptimalSpeed = n7,
			SpeedMultiplier = num,
			WalkSpeed = walkSpeed,
			IsRaceV3Active = flag4,
			IsRaceV4Active = flag3,
			Race = str11,
			WearName = v32.WearName,
			WearSpeedBonus = v32.WearSpeedBonus,
			Weapons = v32.Weapons,
		}
	end

	local str11 = "AutoEquipConfiguredItem"

	getgenv()[str11] = function()
		if getgenv()._CuongdzInfRangeActive then
			return
		end
		local config = getgenv().Config
		local equipItem = config and config.EquipItem
		if type(equipItem) ~= "string" or equipItem == "" then
			return false
		end

		if _G.IsGravityTPActive or getgenv()._CuongdzPreloadingGravityUI then
			return false
		end
		local v31 = fn11(equipItem)
		if not v31 then
			return false
		end
		local v32 = getgenv().GetEquippedItemsAndWeapons()
		if v32.WearName and v32.WearName:lower() == v31:lower() then
			return true
		end
		local character2 = localPlayer2.Character
		local busy = character2 and character2:FindFirstChild("Busy")
		if busy and busy:IsA("BoolValue") and busy.Value then
			return false
		end

		if tick() - n2 < 3 then
			return false
		end
		n2 = tick()
		local remotes = replicatedStorage:FindFirstChild("Remotes")
		local commF = remotes and remotes:FindFirstChild("CommF_")

		if commF then
			local networkedUID = v31

			pcall(function()
				local ItemReplicationService2 = replicatedStorage:FindFirstChild("ItemReplicationService") and require(replicatedStorage.ItemReplicationService)
				local ItemConfig2 = replicatedStorage:FindFirstChild("ItemConfig") and require(replicatedStorage.ItemConfig)

				if ItemReplicationService2 and ItemConfig2 and ItemReplicationService2.KEYS then
					local n3 = -1
					local items, v33, v34 = ItemReplicationService2:GetItems(ItemReplicationService2.KEYS.QUANTITY)
					local v35, v36, v37 = __cuongdz_forgprep(items, v33, v34)
					local v38

					while true do
						local v39 = table.pack(v35(v36, v37))
						v37 = v39[1]

						if not (v37 ~= nil) then
							break
						else
							v38 = v39[2]

							if v38.Value and v38.Value > 0 then
								local ok, result = pcall(function()
									return ItemConfig2.match(v38.ItemId):unwrap()
								end)

								if ok and result then
									local storageKey = result.Index and result.Index.StorageKey
									local name = result.Display and result.Display.Name
									local flag3 = storageKey and storageKey:lower() == v31:lower()
									local flag4 = flag3

									if not flag3 then
										flag4 = name and name:lower() == v31:lower()
									end

									if flag4 then
										local n4 = tonumber(ItemReplicationService2:ReadItem(ItemReplicationService2.KEYS.ACCESSORY_GRADE, v38.ItemId, v38.NetworkedUID)) or 0

										if v38.NetworkedUID and n4 > n3 then
											n3 = n4
											networkedUID = v38.NetworkedUID
										end
									end
								end
							end
						end
					end
				end
			end)

			return (pcall(function()
				commF:InvokeServer("LoadItem", networkedUID)
			end))
		end

		return false
	end

	local spawn_ = task.spawn

	table.insert(getgenv()._CuongdzExtraThreads, spawn_(function()
		task.wait(0.3)
		pcall(getgenv().AutoEquipConfiguredItem)

		while getgenv()._CuongdzRunning and task.wait(2.5) do
			pcall(getgenv().AutoEquipConfiguredItem)
		end
	end))

	StartAttack = function()
		if not _G.CuongdzFastAttackStarted then
			_G.CuongdzFastAttackStarted = true

			task.spawn(function()
				local module3 = nil
				local modules = replicatedStorage:FindFirstChild("Modules")
				local net = modules and modules:FindFirstChild("Net")
				local reRegisterAttack = net and net:FindFirstChild("RE/RegisterAttack")
				local reRegisterHit = net and net:FindFirstChild("RE/RegisterHit")
				local reShootGunEvent = net and net:FindFirstChild("RE/ShootGunEvent")
				local validator2 = replicatedStorage:FindFirstChild("Remotes") and replicatedStorage.Remotes:FindFirstChild("Validator2")

				pcall(function()
					if net then
						module3 = require(net)
					end
				end)

				local tbl10 = {}
				local remotes = replicatedStorage:FindFirstChild("Remotes")

				if remotes then
					local v31, v32, v33 = ipairs(remotes:GetChildren())
					local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

					while true do
						local v37 = table.pack(v34(v35, v36))
						v36 = v37[1]

						if not (v36 ~= nil) then
							break
						else
							local v38 = v37[2]

							if v38:IsA("RemoteEvent") then
								local attribute = v38:GetAttribute("Id")

								if attribute then
									tbl10[attribute] = v38
								end
							end
						end
					end

					remotes.ChildAdded:Connect(function(arg84_1)
						local v37 = arg84_1

						if v37:IsA("RemoteEvent") then
							local attribute = v37:GetAttribute("Id")

							if attribute then
								tbl10[attribute] = v37
							end
						end
					end)
				end

				local tbl11 = {
					AttackDistance = 65,
					AttackMobs = true,
					AttackPlayers = true,
					AttackCooldown = 0.04,
					MaxCombo = 4,
					HitboxLimbs = {
						[1] = "RightLowerArm",
						[2] = "RightUpperArm",
						[3] = "LeftLowerArm",
						[4] = "LeftUpperArm",
						[5] = "RightHand",
						[6] = "LeftHand",
					},
				}

				local tbl12 = {
					Debounce = 0,
					ShootDebounce = 0,
					EnemyRootPart = nil,
					SpecialShoots = {
						["Skull Guitar"] = "TAP",
						Bazooka = "Position",
						Cannon = "Position",
						Dragonstorm = "Overheat",
					},
				}

				local function fn12(arg85_1, arg85_2)
					local v31 = arg85_1
					local v32 = arg85_2
					local flag3 = not getupvalue or type(v31) ~= "function"
					local v33 = flag3

					if not flag3 then
						v33 = iscclosure and iscclosure(v31)
					end

					if v33 then
						return nil
					end

					if debug and debug.getinfo then
						local ok, result = pcall(debug.getinfo, v31, "u")
						if not ok or not result or not result.nups or v32 > result.nups then
							return nil
						end
					end

					local ok, result = pcall(getupvalue, v31, v32)
					return ok and result or nil
				end

				pcall(function()
					local CombatController = require(replicatedStorage.Controllers.CombatController)

					if CombatController and type(CombatController.Attack) == "function" then
						local v31 = fn12(CombatController.Attack, 9)
						local flag3 = type(v31) == "function"
						local flag4 = flag3

						if flag3 then
							flag4 = not (iscclosure and iscclosure(v31))
						end

						if flag4 then
							tbl12.ShootFunction = v31
						end
					end
				end)

				tbl12.CheckStun = function(arg87_1, arg87_2, arg87_3, arg87_4)
					local v31 = arg87_2
					local v32 = arg87_3
					local v33 = arg87_4
					local stun = v31:FindFirstChild("Stun")
					local busy = v31:FindFirstChild("Busy")
					local sit = v32.Sit
					local flag3 = sit

					if sit then
						flag3 = v33 == "Sword" or v33 == "Melee" or v33 == "Blox Fruit"
					end

					if flag3 then
						return false
					end
					local flag4 = stun and stun.Value > 0
					local value = flag4

					if not flag4 then
						value = busy and busy.Value
					end

					if not value then
						return true
					end
					return false
				end

				local function fn13(arg88_1, arg88_2, arg88_3, arg88_4, arg88_5, arg88_6, arg88_7)
					local v31 = arg88_1
					local v32 = arg88_2
					local v33 = arg88_3
					local v34 = arg88_4
					local v35 = arg88_5
					local v36 = arg88_6
					local v37 = arg88_7
					if not v32 then
						return
					end
					local v38, v39, v40 = v24(v32:GetChildren())
					local v41, v42, v43 = __cuongdz_forgprep(v38, v39, v40)

					while true do
						local v44 = table.pack(v41(v42, v43))
						v43 = v44[1]

						if not (v43 ~= nil) then
							break
						else
							local v45 = v44[2]

							if v45 ~= v33 and not v36[v45] and v45:IsA("Model") then
								local humanoid = v45:FindFirstChildOfClass("Humanoid")
								local humanoidRootPart = v45:FindFirstChild("HumanoidRootPart")

								if humanoid and humanoid.Health > 0 and humanoidRootPart and ((v34 - humanoidRootPart.Position)).Magnitude <= v35 then
									local head = v45:FindFirstChild(tbl11.HitboxLimbs[math.random(#tbl11.HitboxLimbs)]) or v45:FindFirstChild("Head") or humanoidRootPart

									if head then
										v36[v45] = true

										if v31.EnemyRootPart then
											insert(v37, { [1] = v45, [2] = head })
										else
											v31.EnemyRootPart = head
										end
									end
								end
							end
						end
					end
				end

				tbl12.GetBladeHits = function(arg89_1, arg89_2, arg89_3)
					local v31 = arg89_1
					local v32 = arg89_2
					local v33 = arg89_3
					local humanoidRootPart = v32:FindFirstChild("HumanoidRootPart")
					if not humanoidRootPart then
						return {}
					end
					local position2 = humanoidRootPart.Position
					local tbl13 = {}
					local attackDistance = v33 or tbl11.AttackDistance
					v31.EnemyRootPart = nil
					local tbl14 = {}
					local v34 = v27()
					local currentTargetPlayer = v34.CurrentTargetPlayer or v34.targ

					if currentTargetPlayer and currentTargetPlayer.Character and currentTargetPlayer.Character ~= v32 then
						local character2 = currentTargetPlayer.Character
						local humanoid = character2:FindFirstChildOfClass("Humanoid")
						local humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")

						if humanoid and humanoid.Health > 0 and humanoidRootPart2 and ((position2 - humanoidRootPart2.Position)).Magnitude <= attackDistance then
							local head = character2:FindFirstChild(tbl11.HitboxLimbs[math.random(#tbl11.HitboxLimbs)]) or character2:FindFirstChild("Head") or humanoidRootPart2

							if head then
								v31.EnemyRootPart = head
								tbl14[character2] = true
							end
						end
					end

					if tbl11.AttackPlayers then
						fn13(v31, fn5("Characters"), v32, position2, attackDistance, tbl14, tbl13)
					end

					if tbl11.AttackMobs then
						fn13(v31, fn5("Enemies"), v32, position2, attackDistance, tbl14, tbl13)
					end

					return tbl13
				end

				local function fn14(arg90_1)
					local v31 = arg90_1
					local v32 = fn12(v31.ShootFunction, 13)
					local v33 = fn12(v31.ShootFunction, 14)
					local v34 = fn12(v31.ShootFunction, 15)
					local v35 = fn12(v31.ShootFunction, 16)
					local v36 = fn12(v31.ShootFunction, 17)
					local v37 = fn12(v31.ShootFunction, 18)
					local v38 = fn12(v31.ShootFunction, 19)

					if not (type(v32) ~= "number" or type(v33) ~= "number" or type(v34) ~= "number" or type(v35) ~= "number" or type(v36) ~= "number" or type(v37) ~= "number" or type(v38) ~= "number") then
						local n3 = ((v34 * v33 + v32 * v35) % v36 * v36 + v32 * v33) % v37
						local n4 = math.floor(n3 / v36)
						local n5 = v38 + 1
						setupvalue(v31.ShootFunction, 13, n3 - n4 * v36)
						setupvalue(v31.ShootFunction, 14, v33)
						setupvalue(v31.ShootFunction, 15, n4)
						setupvalue(v31.ShootFunction, 16, v35)
						setupvalue(v31.ShootFunction, 17, v36)
						setupvalue(v31.ShootFunction, 18, v37)
						setupvalue(v31.ShootFunction, 19, n5)
						return math.floor(n3 / v37 * 16777215), n5
					end

					return 0, 0
				end

				tbl12.GetValidator2 = function(arg91_1)
					local v31 = arg91_1
					if not getupvalue or not setupvalue or not v31.ShootFunction then
						return 0, 0
					end
					local v32, v33, v34 = v23(fn14, v31)
					if not (v32 and v33 and v34) then
						return 0, 0
					end
					return v33, v34
				end

				local function fn15()
					virtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
				end

				tbl12.ShootInTarget = function(arg93_1, arg93_2, arg93_3)
					local v31 = arg93_1
					local v32 = arg93_2
					local v33 = arg93_3
					local n3 = v32:FindFirstChild("Cooldown") and v32.Cooldown.Value or 0.3
					local shootDebounce = v31.ShootDebounce
					if v26() - shootDebounce < n3 then
						return
					end
					v31.ShootDebounce = v26()
					local str12 = v31.SpecialShoots[v32.Name] or "Normal"
					local flag3 = str12 == "Position"
					local remoteEvent = flag3

					if not flag3 then
						remoteEvent = str12 == "TAP" and v32:FindFirstChild("RemoteEvent")
					end

					if not remoteEvent then
						virtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
						task.delay(0.03, fn15)
					else
						v32:SetAttribute("LocalTotalShots", (v32:GetAttribute("LocalTotalShots") or 0) + 1)

						if v31.ShootFunction and getupvalue and validator2 then
							local validator22, v34 = v31:GetValidator2()

							if validator22 ~= 0 then
								validator2:FireServer(validator22, v34)
							end
						end

						if not (str12 == "TAP" and v32:FindFirstChild("RemoteEvent")) then
							if reShootGunEvent then
								reShootGunEvent:FireServer(v33)
							end
						else
							v32.RemoteEvent:FireServer("TAP", v33)
						end
					end
				end

				tbl12.UseNormalClick = function(arg94_1, arg94_2)
					local v31 = arg94_1
					local bladeHits = v31:GetBladeHits(arg94_2, tbl11.AttackDistance)
					local reRegisterAttack2 = tbl10["RE/RegisterAttack"] or reRegisterAttack
					local reRegisterHit2 = tbl10["RE/RegisterHit"] or reRegisterHit

					if v31.EnemyRootPart then
						if reRegisterAttack2 then
							reRegisterAttack2:FireServer(0)
						end

						local tbl13 = {}

						if v31.EnemyRootPart.Parent then
							table.insert(tbl13, { [1] = v31.EnemyRootPart.Parent, [2] = v31.EnemyRootPart })
						end

						local v32, v33, v34 = ipairs(bladeHits)
						local v35, v36, v37 = __cuongdz_forgprep(v32, v33, v34)

						while true do
							local v38 = table.pack(v35(v36, v37))
							v37 = v38[1]

							if not (v37 ~= nil) then
								break
							else
								local v39 = v38[2]
								table.insert(tbl13, { [1] = v39[1], [2] = v39[2] })
							end
						end

						if not reRegisterHit2 then
							if module3 and module3.RemoteEvent then
								module3:RemoteEvent("RegisterHit"):FireServer(v31.EnemyRootPart, tbl13)
							end
						else
							reRegisterHit2:FireServer(v31.EnemyRootPart, tbl13)
						end
					end
				end

				tbl12.Attack = function(arg95_1)
					local v31 = arg95_1
					if getgenv()._CuongdzInfRangeActive then
						return
					end

					if not (getgenv().Config and getgenv().Config.FastAttack == true) or _G.IsGravityTPActive or getgenv()._CuongdzPreloadingGravityUI or getgenv()._CuongdzGravityBusyFlag then
						return
					end
					local debounce = v31.Debounce
					local attackCooldown = tbl11.AttackCooldown
					if tick() - debounce < attackCooldown then
						return
					end
					local character2 = localPlayer2.Character
					if not character2 then
						return
					end
					local humanoid = character2:FindFirstChildOfClass("Humanoid")
					if not humanoid or humanoid.Health <= 0 then
						return
					end
					local tool = character2:FindFirstChildOfClass("Tool")
					if not tool then
						return
					end
					local toolTip = tool.ToolTip or ""
					local attribute = tool:GetAttribute("WeaponType") or ""
					local flag3 = tool:FindFirstChild("LeftClickRemote", true) ~= nil
					if toolTip == "Blox Fruit" or attribute == "Demon Fruit" or flag3 then
						return
					end

					if not v31:CheckStun(character2, humanoid, toolTip ~= "" and toolTip or attribute) then
						return
					end
					v31.Debounce = tick()

					if not (toolTip == "Gun" or attribute == "Gun") then
						if toolTip == "Melee" or toolTip == "Sword" or attribute == "Melee" or attribute == "Sword" then
							v31:UseNormalClick(character2)
						end
					else
						if getgenv().Config and getgenv().Config.AutoShoot == true then
							return
						end
						v31:GetBladeHits(character2, 160)

						if v31.EnemyRootPart then
							local latestPredictedPos = getgenv().LatestPredictedPos

							if not (latestPredictedPos and typeof(latestPredictedPos) == "Vector3" and ((latestPredictedPos - v31.EnemyRootPart.Position)).Magnitude <= 28) then
								latestPredictedPos = v31.EnemyRootPart.Position
							end

							v31:ShootInTarget(tool, latestPredictedPos)
						end
					end
				end

				if getgenv()._CuongdzFastAttackConn then
					v23(fn3, getgenv()._CuongdzFastAttackConn)
				end

				local str12 = "_CuongdzFastAttackConn"
				local heartbeat = runService.Heartbeat

				getgenv()[str12] = heartbeat:Connect(function()
					v23(tbl12.Attack, tbl12)
				end)
			end)

			return
		end
	end

	if getgenv().Config.FastAttack == true then
		StartAttack()
	end

	ApplyUnbreakable = function()
		local character2 = localPlayer2.Character or localPlayer2.CharacterAdded:Wait()
		character2:SetAttribute("UnbreakableAll", true)
		character2:SetAttribute("UnbreakableFruit", true)
		character2:SetAttribute("UnbreakableMelee", true)
		character2:SetAttribute("UnbreakableSword", true)
		character2:SetAttribute("UnbreakableGun", true)
	end

	ApplyUnbreakable()

	localPlayer2.CharacterAdded:Connect(function()
		task.wait(0.5)
		ApplyUnbreakable()
	end)
end

applyMasterpieceAll = function()
	local localPlayer2 = game:GetService("Players").LocalPlayer
	;((localPlayer2.Character or localPlayer2.CharacterAdded:Wait())):SetAttribute("MasterpieceAll", true)
end

applyMasterpieceAll()
local tbl7 = { FollowDelay = 0, SwitchDelay = 8, Offset = Vector3.new(3, 0, 0), SkimDelay = 0.0001 }
local flag2
flag2 = false
local flag3
flag3 = false
local n2
n2 = 0
local flag4
flag4 = true
local now
now = tick()
local n3
n3 = 0
local tbl8
tbl8 = {}
local flag5
flag5 = false
local tbl9
tbl9 = { notifications = {}, spacing = 90, gui = nil }
local str6 = "AutoAimbot"
getgenv()[str6] = true
local str7 = "MacroAimPos"
getgenv()[str7] = nil
local str8 = "CurrentTargetPart"
getgenv()[str8] = nil
local str9 = "LatestPredictedPos"
getgenv()[str9] = nil
local Players
Players = game:GetService("Players")
local RunService
RunService = game:GetService("RunService")
local Workspace_
Workspace_ = game:GetService("Workspace")
local localPlayer2, n4, n5

do
	local CoreGui = game:GetService("CoreGui")
	game:GetService("VirtualInputManager")
	localPlayer2 = Players.LocalPlayer
	local currentCamera = Workspace_.CurrentCamera
	local tbl10 = {}
	n4 = -4
	n5 = 7

	getPredictedPosition = function(arg100_1)
		local v29 = arg100_1
		if not v29 or not v29.Character then
			return nil
		end
		local character = v29.Character
		local humanoidRootPart = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso") or character:FindFirstChild("Head")
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoidRootPart then
			return nil
		end
		local now2 = tick()
		local position2 = humanoidRootPart.Position
		if position2 ~= position2 or position2.Magnitude >= 10000000 then
			return nil
		end

		if getgenv().Config and getgenv().Config.Prediction == false then
			return position2
		end
		local v30 = tbl10[v29.Name]

		if not v30 then
			tbl10[v29.Name] = {
				lastPos = position2,
				lastTime = now2,
				vel = Vector3.zero,
				smoothOffset = Vector3.zero,
				lastPred = position2,
			}

			return position2
		end

		local n6 = now2 - v30.lastTime

		if n6 < 0.05 then
			if not (v30.lastPred and ((v30.lastPred - position2)).Magnitude <= 10) then
				return position2
			end
			return v30.lastPred
		end

		local n7 = position2 - v30.lastPos

		if n7.Magnitude > 80 then
			v30.lastPos = position2
			v30.lastTime = now2
			v30.vel = Vector3.zero
			v30.smoothOffset = Vector3.zero
			v30.lastPred = position2
			return position2
		end

		local n8 = Vector3.new(n7.X, 0, n7.Z) / n6
		local magnitude = n8.Magnitude
		local vector_ = humanoid and Vector3.new(humanoid.MoveDirection.X, 0, humanoid.MoveDirection.Z) or Vector3.zero

		if not (vector_.Magnitude < 0.05 and magnitude < 5) then
			local n9 = n8

			if vector_.Magnitude >= 0.05 then
				local n10 = math.min(magnitude > 1 and magnitude or 20, 65)
				local unit = vector_.Unit
				n9 = magnitude > 1 and n8 * 0.4 + unit * n10 * 0.6 or unit * n10
			end

			if n9.Magnitude > 65 then
				n9 = n9.Unit * 65
			end

			v30.vel = v30.vel:Lerp(n9, 0.5)
		else
			v30.vel = v30.vel * 0.25
		end

		local n9 = 0

		if humanoid and humanoid.FloorMaterial == Enum.Material.Air then
			n9 = math.clamp(n7.Y / n6, -45, 45)
		end

		v30.lastPos = position2
		v30.lastTime = now2
		local n10 = 0.06

		pcall(function()
			local Stats = game:GetService("Stats")
			local network = Stats and Stats:FindFirstChild("Network")
			local serverStatsItem = network and network:FindFirstChild("ServerStatsItem")
			local dataPing = serverStatsItem and serverStatsItem:FindFirstChild("Data Ping")

			if dataPing then
				n10 = math.clamp((dataPing:GetValue() or 60) / 1000, 0.015, 0.35)
			end
		end)

		local n11 = math.clamp(n10 * 0.5 + 0.055, 0.05, 0.12)
		local n12 = v30.vel * n11

		if n12.Magnitude > 6.5 then
			n12 = n12.Unit * 6.5
		end

		local z = n12.Z
		v30.smoothOffset = v30.smoothOffset:Lerp(Vector3.new(n12.X, math.clamp(n9 * n11 * 0.65, -3, 3), z), 0.35)
		local lastPred = position2 + v30.smoothOffset

		if lastPred ~= lastPred or lastPred.Magnitude >= 10000000 then
			lastPred = position2
		end

		v30.lastPred = lastPred
		return lastPred
	end

	GetEffectiveAimState = function()
		if getgenv()._CuongdzInfRangeActive then
			return nil, nil, nil, nil
		end

		if getgenv().AutoAimbot == false then
			return nil, nil, nil, nil
		end
		local currentTargetPlayer = v or getgenv().CurrentTargetPlayer or getgenv().targ
		if not currentTargetPlayer then
			return nil, nil, nil, nil
		end
		local character = currentTargetPlayer.Character
		if not character then
			return nil, nil, nil, nil
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid or humanoid.Health <= 0 then
			return nil, nil, nil, nil
		end
		local currentTargetPart = getgenv().CurrentTargetPart

		if not (currentTargetPart and currentTargetPart.Parent == character) then
			currentTargetPart = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso") or character:FindFirstChild("Head")
		end

		if not currentTargetPart then
			return nil, nil, nil, nil
		end
		local cuongdzOverrideAimPos = getgenv()._CuongdzOverrideAimPos
		local latestPredictedPos

		if not (cuongdzOverrideAimPos and typeof(cuongdzOverrideAimPos) == "Vector3" and cuongdzOverrideAimPos == cuongdzOverrideAimPos and cuongdzOverrideAimPos.Magnitude < 10000000) then
			latestPredictedPos = getgenv().LatestPredictedPos

			if not (latestPredictedPos and typeof(latestPredictedPos) == "Vector3" and latestPredictedPos == latestPredictedPos and latestPredictedPos.Magnitude < 10000000 and ((latestPredictedPos - currentTargetPart.Position)).Magnitude <= 28) then
				latestPredictedPos = currentTargetPart.Position
			end
		else
			latestPredictedPos = cuongdzOverrideAimPos
		end

		local character2 = localPlayer2.Character
		local humanoidRootPart = character2

		if character2 then
			humanoidRootPart = character2:FindFirstChild("HumanoidRootPart") or character2:FindFirstChild("UpperTorso") or character2:FindFirstChild("Torso")
		end

		local v29 = humanoidRootPart
		local position2 = currentCamera and currentCamera.CFrame.Position
		local position3 = position2

		if not position2 then
			position3 = v29 and v29.Position
		end

		local n6 = latestPredictedPos - (position3 or latestPredictedPos - Vector3.new(0, 0, -1))
		return latestPredictedPos, n6.Magnitude > 0.01 and CFrame.lookAt(latestPredictedPos, latestPredictedPos + n6.Unit) or CFrame.new(latestPredictedPos), currentTargetPart, character
	end

	local str10 = "GetEffectiveAimState"
	local v29 = GetEffectiveAimState
	getgenv()[str10] = v29
	local highlight = Instance.new("Highlight")
	highlight.Name = "MacroESP"
	highlight.FillColor = Color3.fromRGB(255, 50, 50)
	highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
	highlight.FillTransparency = 0.5
	highlight.OutlineTransparency = 0
	highlight.Parent = CoreGui
	local lineHandleAdornment = Instance.new("LineHandleAdornment")
	lineHandleAdornment.Name = "MacroTracer"
	lineHandleAdornment.Color3 = Color3.fromRGB(255, 105, 180)
	lineHandleAdornment.Thickness = 6
	lineHandleAdornment.Transparency = 0.3
	lineHandleAdornment.ZIndex = 10
	lineHandleAdornment.AlwaysOnTop = true
	lineHandleAdornment.Parent = CoreGui
	local part = Instance.new("Part")
	part.Name = "MacroPredVisual"
	part.Size = Vector3.new(1.2, 1.2, 1.2)
	part.Shape = Enum.PartType.Ball
	part.Material = Enum.Material.Neon
	part.Color = Color3.fromRGB(0, 255, 255)
	part.CanCollide = false
	part.Anchored = true
	part.Transparency = 1
	part.Parent = Workspace_
	local pointLight = Instance.new("PointLight")
	pointLight.Color = Color3.fromRGB(0, 255, 255)
	pointLight.Range = 8
	pointLight.Brightness = 2
	pointLight.Enabled = false
	pointLight.Parent = part

	if getgenv()._CuongdzAimConn then
		pcall(function()
			getgenv()._CuongdzAimConn:Disconnect()
		end)
	end

	local str11 = "_CuongdzAimConn"
	local renderStepped = RunService.RenderStepped

	getgenv()[str11] = renderStepped:Connect(function()
		local v30 = v27()
		local v31 = v
		local character = v31 and v31.Character
		local humanoidRootPart = character

		if character then
			humanoidRootPart = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso")
		end

		local v32 = humanoidRootPart
		v30.CurrentTargetPlayer = v31
		v30.CurrentTargetPart = v32
		local character2 = localPlayer2.Character
		local humanoidRootPart2 = character2

		if character2 then
			humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart") or character2:FindFirstChild("UpperTorso") or character2:FindFirstChild("Torso")
		end

		local v33 = humanoidRootPart2
		v30._CuongdzMyRootPos = v33 and v33.Position or nil

		if not (character and v33) then
			v2 = nil
			v30.LatestPredictedPos = nil

			if highlight.Adornee ~= nil then
				highlight.Adornee = nil
			end

			lineHandleAdornment.Visible = false
			part.Transparency = 1
			pointLight.Enabled = false
			v30.MacroAimPos = nil
		elseif not v32 then
			if highlight.Adornee ~= nil then
				highlight.Adornee = nil
			end

			lineHandleAdornment.Visible = false
			part.Transparency = 1
			pointLight.Enabled = false
			v30.MacroAimPos = nil
		else
			local magnitude = ((v33.Position - v32.Position)).Magnitude

			if highlight.Adornee ~= character then
				highlight.Adornee = character
			end

			if lineHandleAdornment.Adornee ~= v33 then
				lineHandleAdornment.Adornee = v33
			end

			local v34 = v33.CFrame:PointToObjectSpace(v32.Position)

			if not (magnitude > 0.1 and v34.Magnitude > 0.05) then
				lineHandleAdornment.Visible = false
			else
				lineHandleAdornment.Length = magnitude
				lineHandleAdornment.CFrame = CFrame.lookAt(Vector3.zero, v34, math.abs(v34.Unit.Y) > 0.999 and Vector3.xAxis or Vector3.yAxis)
				lineHandleAdornment.Visible = true
			end

			local v35, v36 = v23(getPredictedPosition, v31)

			if not v35 then
				v36 = nil
			end

			if not (v36 and v36 == v36 and v36.Magnitude < math.huge) then
				v2 = nil
				v30.LatestPredictedPos = nil
				part.Transparency = 1
				pointLight.Enabled = false
				v30.MacroAimPos = nil
			else
				v2 = v36
				v30.LatestPredictedPos = v36
				part.Position = v36
				part.Transparency = 0.2
				pointLight.Enabled = true
				local position2 = currentCamera and currentCamera.CFrame.Position or v33.Position
				local cframe

				if not (((v36 - position2)).Magnitude > 0.01) then
					cframe = CFrame.new(v36)
				else
					cframe = CFrame.lookAt(v36, v36 + ((v36 - position2)).Unit)
				end

				v30.MacroAimPos = cframe
			end
		end
	end)
end

task.spawn(function()
	local v29 = nil
	local cframe = CFrame.Angles(0, math.pi, 0)

	local function fn3(arg106_1)
		local v30 = arg106_1
		if type(v30) ~= "table" or rawget(v30, "__cuongdzMouseHooked") then
			return
		end
		local tbl10 = {}
		local v31, v32, v33 = pairs(v30)
		local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

		while true do
			local v37 = table.pack(v34(v35, v36))
			v36 = v37[1]

			if not (v36 ~= nil) then
				break
			else
				local v38 = v37[1]
				local v39 = v37[2]

				if v38 == "Hit" or v38 == "Target" or v38 == "UnitRay" then
					tbl10[v38] = v39
				end
			end
		end

		rawset(v30, "Hit", nil)
		rawset(v30, "Target", nil)
		rawset(v30, "UnitRay", nil)
		rawset(v30, "__cuongdzMouseHooked", true)
		local v37 = getmetatable(v30)
		local index = v37 and v37.__index
		local newindex = v37 and v37.__newindex

		if v37 and setreadonly then
			pcall(setreadonly, v37, false)
		end

		setmetatable(v30, {
			__index = function(arg107_1, arg107_2)
				local v38 = arg107_1
				local v39 = arg107_2
				local v40 = nil
				local v41 = nil
				local v42 = nil

				if v39 == "Hit" and getgenv()._CuongdzInfRangeActive then
					local cuongdzInfRangeAim = getgenv()._CuongdzInfRangeAim
					local v43 = cuongdzInfRangeAim and cuongdzInfRangeAim()
					if v43 then
						return CFrame.new(v43)
					end
				end

				if v39 == "Hit" or v39 == "Target" or v39 == "UnitRay" then
					local getEffectiveAimState = getgenv().GetEffectiveAimState

					if getEffectiveAimState then
						v40, v41, v42 = getEffectiveAimState()
					end

					if v40 then
						if v39 == "Hit" then
							local currentCamera = Workspace_.CurrentCamera

							if currentCamera then
								local position2 = currentCamera.CFrame.Position
								if ((v40 - position2)).Magnitude > 0.01 then
									return CFrame.new(v40, position2) * cframe
								end
							end

							return v41 or CFrame.new(v40)
						end

						if v39 == "Target" then
							return v42
						end

						if v39 == "UnitRay" then
							local currentCamera = Workspace_.CurrentCamera
							local position2 = currentCamera and currentCamera.CFrame.Position or v40
							local n6 = v40 - position2
							if n6.Magnitude > 0.001 then
								return Ray.new(position2, n6.Unit)
							end
						end
					end
				end

				local value = rawget(v38, v39)
				if value ~= nil then
					return value
				end
				local v43 = tbl10[v39]
				if v43 ~= nil then
					return v43
				end

				if type(index) == "function" then
					return index(v38, v39)
				end

				if not (type(index) == "table" or type(index) == "userdata") then
					return nil
				end
				return index[v39]
			end,
			__newindex = function(arg108_1, arg108_2, arg108_3)
				local v38 = arg108_1
				local v39 = arg108_2
				local v40 = arg108_3
				if v39 == "Hit" or v39 == "Target" or v39 == "UnitRay" then
					tbl10[v39] = v40
					return
				end

				if not (type(newindex) == "function") then
					if not (type(newindex) == "table" or type(newindex) == "userdata") then
						rawset(v38, v39, v40)
					else
						newindex[v39] = v40
					end
				else
					newindex(v38, v39, v40)
				end
			end,
		})
	end

	local ReplicatedStorage = game:GetService("ReplicatedStorage")

	local function fn4(arg109_1)
		local v30 = arg109_1
		if not v30 then
			return
		end
		local ok, result = pcall(require, v30)

		if ok and type(result) == "table" then
			fn3(result)
		end
	end

	fn4(ReplicatedStorage:WaitForChild("Mouse", 10))

	ReplicatedStorage.ChildAdded:Connect(function(arg110_1)
		local v30 = arg110_1

		if v30.Name == "Mouse" then
			task.defer(fn4, v30)
		end
	end)

	local wrapMouse = ReplicatedStorage:FindFirstChild("WrapMouse")

	if wrapMouse and hookfunction and not getgenv()._CuongdzWrapMouseHooked then
		local ok, result = pcall(require, wrapMouse)

		if ok and type(result) == "function" then
			local str10 = "_CuongdzWrapMouseHooked"
			getgenv()[str10] = true

			v29 = hookfunction(result, function(...)
				local v30 = table.pack(v29(...))

				if type(v30[1]) == "table" then
					fn3(v30[1])
				end

				return table.unpack(v30, 1, v30.n)
			end)
		end
	end
end)

task.spawn(function()
	local Net = nil
	local CombatController = nil
	local v29 = nil
	local localPlayer3 = localPlayer2

	if not localPlayer2 then
		localPlayer3 = Services and Services.Players and Services.Players.LocalPlayer
	end

	local localPlayer4 = localPlayer3 or game:GetService("Players").LocalPlayer
	local replicatedStorage2 = replicatedStorage

	if not replicatedStorage then
		replicatedStorage2 = Services and Services.ReplicatedStorage
	end

	local ReplicatedStorage = replicatedStorage2 or game:GetService("ReplicatedStorage")
	local virtualInputManager2 = virtualInputManager

	if not virtualInputManager then
		virtualInputManager2 = Services and Services.VirtualInputManager
	end

	local VirtualInputManager = virtualInputManager2 or game:GetService("VirtualInputManager")
	local modules = ReplicatedStorage:WaitForChild("Modules", 5)
	local net = modules and modules:FindFirstChild("Net")
	local reShootGunEvent = net and net:FindFirstChild("RE/ShootGunEvent")
	local validator2 = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("Validator2")

	local function fn3(arg113_1, arg113_2)
		local v30 = arg113_1
		local v31 = arg113_2
		local flag6 = not getupvalue or type(v30) ~= "function"
		local v32 = flag6

		if not flag6 then
			v32 = iscclosure and iscclosure(v30)
		end

		if v32 then
			return nil
		end

		if debug and debug.getinfo then
			local ok, result = pcall(debug.getinfo, v30, "u")
			if not ok or not result or not result.nups or v31 > result.nups then
				return nil
			end
		end

		local ok, result = pcall(getupvalue, v30, v31)
		return ok and result or nil
	end

	pcall(function()
		if modules and modules:FindFirstChild("Net") then
			Net = require(modules.Net)
		end

		local controllers = ReplicatedStorage:FindFirstChild("Controllers")

		if controllers and controllers:FindFirstChild("CombatController") then
			CombatController = require(controllers.CombatController)

			if CombatController and type(CombatController.Attack) == "function" then
				local v30 = fn3(CombatController.Attack, 9)
				local flag6 = type(v30) == "function"
				local flag7 = flag6

				if flag6 then
					flag7 = not (iscclosure and iscclosure(v30))
				end

				if flag7 then
					v29 = v30
				end
			end
		end
	end)

	local tbl10 = {}
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")

	if remotes then
		local v30, v31, v32 = ipairs(remotes:GetChildren())
		local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

		while true do
			local v36 = table.pack(v33(v34, v35))
			v35 = v36[1]

			if not (v35 ~= nil) then
				break
			else
				local v37 = v36[2]

				if v37:IsA("RemoteEvent") then
					local attribute = v37:GetAttribute("Id")

					if attribute then
						tbl10[attribute] = v37
					end
				end
			end
		end

		remotes.ChildAdded:Connect(function(arg115_1)
			local v36 = arg115_1

			if v36:IsA("RemoteEvent") then
				local attribute = v36:GetAttribute("Id")

				if attribute then
					tbl10[attribute] = v36
				end
			end
		end)
	end

	local function fn4()
		if not getupvalue or not setupvalue or not v29 then
			return nil, nil
		end

		local ok, result, result2 = pcall(function()
			local v30 = fn3(v29, 13)
			local v31 = fn3(v29, 14)
			local v32 = fn3(v29, 15)
			local v33 = fn3(v29, 16)
			local v34 = fn3(v29, 17)
			local v35 = fn3(v29, 18)
			local v36 = fn3(v29, 19)

			if not (type(v30) ~= "number" or type(v31) ~= "number" or type(v32) ~= "number" or type(v33) ~= "number" or type(v34) ~= "number" or type(v35) ~= "number" or type(v36) ~= "number") then
				local n6 = ((v32 * v31 + v30 * v33) % v34 * v34 + v30 * v31) % v35
				local n7 = math.floor(n6 / v34)
				local n8 = v36 + 1
				setupvalue(v29, 13, n6 - n7 * v34)
				setupvalue(v29, 14, v31)
				setupvalue(v29, 15, n7)
				setupvalue(v29, 16, v33)
				setupvalue(v29, 17, v34)
				setupvalue(v29, 18, v35)
				setupvalue(v29, 19, n8)
				return math.floor(n6 / v35 * 16777215), n8
			end

			return nil, nil
		end)

		if not (ok and result and result2) then
			return nil, nil
		end
		return result, result2
	end

	local n6 = 0

	local function fn5()
		local v30 = nil
		local v31 = nil
		local currentTargetPart = nil
		if getgenv()._CuongdzInfRangeActive then
			return
		end
		local v32 = v27()
		if not (v32.Config and v32.Config.AutoShoot == true) or _G.IsGravityTPActive or v32._CuongdzPreloadingGravityUI or v32._CuongdzGravityBusyFlag then
			return
		end
		local character = localPlayer4.Character
		if not character then
			return
		end
		local humanoid = character:FindFirstChild("Humanoid")
		if not humanoid or humanoid.Health <= 0 then
			return
		end
		local tool = character:FindFirstChildOfClass("Tool")
		if not tool or tool.ToolTip ~= "Gun" then
			return
		end

		if v32.GetEffectiveAimState then
			v30, v31, currentTargetPart = v32.GetEffectiveAimState()
		end

		if not currentTargetPart then
			currentTargetPart = v32.CurrentTargetPart

			if not currentTargetPart then
				local currentTargetPlayer = v32.CurrentTargetPlayer or v32.targ

				if currentTargetPlayer and currentTargetPlayer.Character then
					currentTargetPart = currentTargetPlayer.Character:FindFirstChild("HumanoidRootPart") or currentTargetPlayer.Character:FindFirstChild("Head")
				end
			end
		end

		if not currentTargetPart then
			return
		end
		local stun = character:FindFirstChild("Stun")
		if stun and stun.Value > 0 or character:GetAttribute("InSafeZone") == true then
			return
		end
		local n7 = tool:FindFirstChild("Cooldown") and tool.Cooldown.Value or 0.25
		local v33 = v26()
		if v33 - n6 < n7 then
			return
		end
		n6 = v33
		local latestPredictedPos = v30 or v32.LatestPredictedPos or currentTargetPart.Position

		if v28(latestPredictedPos) ~= "Vector3" or ((latestPredictedPos - currentTargetPart.Position)).Magnitude > 28 then
			latestPredictedPos = currentTargetPart.Position
		end

		local mousePos = tool:FindFirstChild("MousePos")

		if mousePos then
			if not mousePos:IsA("Vector3Value") then
				if mousePos:IsA("CFrameValue") and v31 then
					mousePos.Value = v31
				end
			else
				mousePos.Value = latestPredictedPos
			end
		end

		if v29 and validator2 then
			local v34, v35 = fn4()

			if v34 and v35 then
				validator2:FireServer(v34, v35)
			end
		end

		if tool:FindFirstChild("RemoteEvent") then
			tool.RemoteEvent:FireServer("TAP", latestPredictedPos)
		end

		local reShootGunEvent2 = tbl10["RE/ShootGunEvent"] or reShootGunEvent

		if not reShootGunEvent2 then
			if Net and Net.RemoteEvent then
				Net:RemoteEvent("ShootGunEvent"):FireServer(latestPredictedPos, { [1] = currentTargetPart })
			end
		else
			reShootGunEvent2:FireServer(latestPredictedPos, { [1] = currentTargetPart })
		end
	end

	while task.wait(0.03) do
		v23(fn5)
	end
end)

task.spawn(function()
	local v29 = localPlayer2

	down = function(arg120_1, arg120_2)
		local v30 = arg120_1
		local v31 = arg120_2

		pcall(function()
			if v29.Character and v29.Character:FindFirstChild("HumanoidRootPart") then
				virtualInputManager:SendKeyEvent(true, v30, false, v29.Character.HumanoidRootPart)
				task.wait(v31 or 0.1)
				virtualInputManager:SendKeyEvent(false, v30, false, v29.Character.HumanoidRootPart)
			end
		end)
	end

	equip = function(arg122_1)
		local v30 = arg122_1
		local character = v29.Character
		if not character then
			return nil
		end
		local str10 = v30

		if v30 == "Fruit" then
			str10 = "Blox Fruit"
		end

		local v31, v32, v33 = ipairs(character:GetChildren())
		local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)
		local v37, humanoid, v38

		while true do
			local v39 = table.pack(v34(v35, v36))
			v36 = v39[1]

			if not (v36 ~= nil) then
				local backpack = v29:FindFirstChild("Backpack")

				if backpack then
					local v40, v41, v42 = ipairs(backpack:GetChildren())
					local v43, v44, v45 = __cuongdz_forgprep(v40, v41, v42)

					while true do
						local v46 = table.pack(v43(v44, v45))
						v45 = v46[1]

						if not (v45 ~= nil) then
							return nil
						else
							v37 = v46[2]
							if not (v37:IsA("Tool") and v37.ToolTip == str10) then
								continue
							end
							humanoid = character:FindFirstChildOfClass("Humanoid")
							if not (humanoid and not humanoid:IsDescendantOf(v37)) then
								continue
							end
							break
						end
					end

					humanoid:EquipTool(v37)
					return v37.Name
				end

				return nil
			else
				v38 = v39[2]
				if not (v38:IsA("Tool") and v38.ToolTip == str10) then
					continue
				end
				break
			end
		end

		return v38.Name
	end

	task.spawn(function()
		local collectionService = Services.CollectionService or game:GetService("CollectionService")
		local localPlayer3 = localPlayer2 or game:GetService("Players").LocalPlayer

		applyPvpSession = function(arg124_1)
			local v30 = arg124_1

			pcall(function()
				if not collectionService:HasTag(localPlayer3, "PvpSessionComponent") then
					collectionService:AddTag(localPlayer3, "PvpSessionComponent")
				end

				localPlayer3:SetAttribute("State", "Playing")
				localPlayer3:SetAttribute("TeamId", 1)
				localPlayer3:SetAttribute("MatchEndTime", workspace:GetServerTimeNow() + 300)
				local character = v30 or localPlayer3.Character

				if character then
					if not collectionService:HasTag(character, "PvpSessionComponent") then
						collectionService:AddTag(character, "PvpSessionComponent")
					end

					character:SetAttribute("State", "Playing")
					character:SetAttribute("TeamId", 1)
					character:SetAttribute("MatchEndTime", workspace:GetServerTimeNow() + 300)
					character:SetAttribute("BlockSit", true)
					local humanoid = character:FindFirstChildOfClass("Humanoid")

					if humanoid then
						humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

						if humanoid.Sit then
							humanoid.Sit = false
						end
					end
				end
			end)
		end

		applyPvpSession(localPlayer3.Character)

		localPlayer3.CharacterAdded:Connect(function(arg126_1)
			local v30 = arg126_1
			task.wait(0.2)
			applyPvpSession(v30)
		end)

		while task.wait(2) do
			applyPvpSession(localPlayer3.Character)
		end
	end)

	task.spawn(function()
		while task.wait(0.1) do
			local str10 = "CurrentTarget"
			getgenv()[str10] = v
			local str11 = "targ"
			getgenv()[str11] = v
		end
	end)

	task.spawn(function()
		local commE = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes") and game:GetService("ReplicatedStorage").Remotes:FindFirstChild("CommE")
		local n6 = 0

		local function fn3()
			local v30 = v27()
			local config = v30.Config
			local flag6 = not config
			local flag7 = flag6

			if not flag6 then
				flag7 = not (config.autoEnableV3 or config["Auto Enable V3"])
			end

			if flag7 then
				return
			end
			local character = v29.Character
			local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			if not humanoidRootPart or not humanoid or humanoid.Health <= 0 then
				return
			end

			if not (v and v.Character and v.Character:FindFirstChild("HumanoidRootPart")) then
				return
			end
			local position2 = v.Character.HumanoidRootPart.Position

			if config.SpinLock == "Prediction" and v30.LatestPredictedPos then
				position2 = v30.LatestPredictedPos
			end

			if ((position2 - humanoidRootPart.Position)).Magnitude < 55 then
				local flag8 = not config["Custom Health"]
				local flag9 = flag8

				if not flag8 then
					flag9 = humanoid.Health <= (config.Health or humanoid.MaxHealth)
				end

				local v31 = v26()

				if flag9 and v31 - n6 >= 0.6 then
					n6 = v31

					if not commE then
						local remotes = replicatedStorage:FindFirstChild("Remotes")
						commE = remotes and remotes:FindFirstChild("CommE")
					end

					if commE then
						commE:FireServer("ActivateAbility")
					end
				end
			end
		end

		while task.wait(0.15) do
			v23(fn3)
		end
	end)

	local spawn_ = task.spawn

	table.insert(getgenv()._CuongdzExtraThreads, spawn_(function()
		local v30 = nil

		local function fn3(arg131_1, arg131_2)
			return arg131_1.Priority < arg131_2.Priority
		end

		local function fn4()
			if getgenv()._CuongdzInfRangeActive then
				return
			end
			local v31 = v27()
			if _G.IsGravityTPActive or v31._CuongdzPreloadingGravityUI then
				return
			end

			if v31._CuongdzEnsureAllWeaponUI then
				v31._CuongdzEnsureAllWeaponUI()
			end

			if _G.IsGravityTPActive or v31._CuongdzPreloadingGravityUI then
				return
			end
			local config = v31.Config

			if config and config.GravityTP == true and v and v29.Character then
				local humanoidRootPart = v29.Character:FindFirstChild("HumanoidRootPart")
				local gravityGravity = v29.Character:FindFirstChild("Gravity-Gravity")
				local gravityGravity2 = gravityGravity

				if not gravityGravity then
					gravityGravity2 = v29:FindFirstChild("Backpack") and v29.Backpack:FindFirstChild("Gravity-Gravity")
				end

				local v32 = gravityGravity2

				if humanoidRootPart and v32 and v31._CuongdzHasGravityBoulder and v31._CuongdzHasGravityBoulder(v29.Character, humanoidRootPart, v32) then
					local humanoid = v29.Character:FindFirstChildOfClass("Humanoid")

					if v32.Parent ~= v29.Character and humanoid then
						humanoid:EquipTool(v32)
						task.wait(0.05)
					end

					down("F", 0.08)
					task.wait(0.12)
					return
				end
			end

			local flag6 = false

			if v and v.Character and v.Character:FindFirstChild("HumanoidRootPart") and v29.Character and v29.Character:FindFirstChild("HumanoidRootPart") then
				local position2 = v.Character.HumanoidRootPart.Position

				if config and config.SpinLock == "Prediction" and v31.LatestPredictedPos then
					position2 = v31.LatestPredictedPos
				end

				local position3 = v29.Character.HumanoidRootPart.CFrame.Position
				local n6 = position2.X - position3.X
				local n7 = position2.Z - position3.Z

				if n6 * n6 + n7 * n7 <= 1600 then
					flag6 = true
				end
			end

			local tbl10 = {}
			local flag7 = false

			if config then
				local v32, v33, v34 = v25(config)
				local v35, v36, v37 = __cuongdz_forgprep(v32, v33, v34)

				while true do
					local v38 = table.pack(v35(v36, v37))
					v37 = v38[1]

					if not (v37 ~= nil) then
						break
					else
						local v39 = v38[1]
						local v40 = v38[2]

						if type(v40) == "table" and v40.Enable then
							local v41, v42, v43 = v25(v40)
							local v44, v45, v46 = __cuongdz_forgprep(v41, v42, v43)

							while true do
								local v47 = table.pack(v44(v45, v46))
								v46 = v47[1]

								if not (v46 ~= nil) then
									break
								else
									local v48 = v47[1]
									local v49 = v47[2]

									if type(v49) == "table" and v49.Enable and v49.Priority then
										if not (config.ModeGhost and v39 == "Fruit" and v48 == "V") then
											if not (config.GravityTP == true and v39 == "Fruit" and v48 == "F") then
												flag7 = true

												insert(tbl10, {
													Type = v39,
													Key = v48,
													Data = v49,
													Priority = v49.Priority,
												})
											end
										end
									end
								end
							end
						end
					end
				end

				if config.ModeGhost then
					flag7 = true
					local tbl11 = { HoldTime = 0, Count = 10, CountInterval = 0.005, DelayChange = 0.2 }

					if config.Fruit and type(config.Fruit.V) == "table" then
						tbl11 = config.Fruit.V
					end

					insert(tbl10, { Type = "Fruit", Key = "V", Data = tbl11, Priority = 1 })
				end
			end

			table.sort(tbl10, fn3)
			local flag8 = true

			if not flag7 and config then
				local v32, v33, v34 = v25(config)
				local v35, v36, v37 = __cuongdz_forgprep(v32, v33, v34)

				while true do
					local v38 = table.pack(v35(v36, v37))
					v37 = v38[1]

					if not (v37 ~= nil) then
						break
					else
						local v39 = v38[1]
						local v40 = v38[2]

						if type(v40) == "table" and v40.Enable then
							local flag9 = false
							local v41, v42, v43 = v25(v40)
							local v44, v45, v46 = __cuongdz_forgprep(v41, v42, v43)

							while true do
								local v47 = table.pack(v44(v45, v46))
								v46 = v47[1]

								if not (v46 ~= nil) then
									break
								else
									local v48 = v47[2]
									if type(v48) == "table" and v48.Enable then
										flag9 = true
										break
									end
								end
							end

							if not flag9 then
								equip(v39)
								break
							end
						end
					end
				end
			end

			if not flag7 then
				v31.SkillsOnCooldown = false

				if lastCooldownState ~= false then
					lastCooldownState = false
					print("SkillsOnCooldown: false (No Skills)")
				end
			else
				local v32, v33, v34 = v24(tbl10)
				local v35, v36, v37 = __cuongdz_forgprep(v32, v33, v34)
				local exitTo = nil
				local v38, name, cooldown

				while true do
					local v39 = table.pack(v35(v36, v37))
					v37 = v39[1]

					if not (v37 ~= nil) then
						break
					else
						v38 = v39[2]
						local type_ = v38.Type

						if v38.Type == "Fruit" then
							type_ = "Blox Fruit"
						end

						name = nil
						local v40, v41, v42 = v25(v29.Backpack:GetChildren())
						local v43, v44, v45 = __cuongdz_forgprep(v40, v41, v42)

						while true do
							local v46 = table.pack(v43(v44, v45))
							v45 = v46[1]

							if not (v45 ~= nil) then
								break
							else
								local v47 = v46[2]
								if v47:IsA("Tool") and v47.ToolTip == type_ then
									name = v47.Name
									break
								end
							end
						end

						if not name then
							local v46, v47, v48 = v25(v29.Character:GetChildren())
							local v49, v50, v51 = __cuongdz_forgprep(v46, v47, v48)

							while true do
								local v52 = table.pack(v49(v50, v51))
								v51 = v52[1]

								if not (v51 ~= nil) then
									break
								else
									local v53 = v52[2]
									if v53:IsA("Tool") and v53.ToolTip == type_ then
										name = v53.Name
										break
									end
								end
							end
						end

						if name then
							local v46 = v29.PlayerGui.Main.Skills:FindFirstChild(name)
							local flag9 = false

							if not (v46 and v46:FindFirstChild(v38.Key)) then
								if not v46 then
									flag9 = true
								end
							else
								local cooldown2 = v46[v38.Key]:FindFirstChild("Cooldown")

								if cooldown2 and cooldown2.AbsoluteSize.X <= 0 then
									flag9 = true
								end
							end

							if flag9 and not isTeleportingMap then
								local flag10 = false

								if not flag6 and config and config.GravityTP == true then
									local gravityGravity = v29.Character:FindFirstChild("Gravity-Gravity")
									local gravityGravity2 = gravityGravity

									if not gravityGravity then
										gravityGravity2 = v29:FindFirstChild("Backpack") and v29.Backpack:FindFirstChild("Gravity-Gravity")
									end

									local gravityGravity3 = v29.PlayerGui.Main.Skills:FindFirstChild("Gravity-Gravity")
									local flag11 = gravityGravity2

									if gravityGravity2 then
										flag11 = not (gravityGravity3 and gravityGravity3:FindFirstChild("F"))
									end

									if flag11 then
										flag10 = true
									end
								end

								if not v46 and not flag10 or flag6 then
									equip(v38.Type)
								end

								local v47 = v29.PlayerGui.Main.Skills:FindFirstChild(name)
								local v48 = v26()

								while not v47 and v26() - v48 < 0.2 do
									task.wait()
									v47 = v29.PlayerGui.Main.Skills:FindFirstChild(name)
								end

								if v47 and v47:FindFirstChild(v38.Key) then
									cooldown = v47[v38.Key]:FindFirstChild("Cooldown")
									if cooldown and cooldown.AbsoluteSize.X <= 0 then
										exitTo = 1
										break
									end
								end
							end
						end
					end
				end

				if exitTo == 1 then
					flag8 = false
					local flag9 = v and flag6 and not _G.IsSkyHopping and not v31._SafeJumped
					local flag10 = flag9

					if flag9 then
						flag10 = v26() - (v31._LastSafeLanded or 0) >= 0.2
					end

					if flag10 then
						v30 = name
						local n6 = 1
						local count = v38.Data.Count or 1
						local n7 = 1
						local v39 = n6

						while if n7 > 0 then v39 <= count else v39 >= count do
							if not (cooldown.AbsoluteSize.X > 0) then
								down(v38.Key, v38.Data.HoldTime)
								task.wait(v38.Data.CountInterval or 0.05)
								v39 += n7
								continue
							end

							break
						end

						local delayChange = v38.Data.DelayChange or 0
						v31._LastSkillTick = v26()
						v31._SkillDelayNeeded = delayChange == 0 and 0.5 or delayChange

						if delayChange > 0 then
							task.wait(delayChange)
						end
					end
				end

				if not flag8 then
					v31.SkillsOnCooldown = false
				else
					v31.SkillsOnCooldown = true
				end

				if lastCooldownState ~= v31.SkillsOnCooldown then
					lastCooldownState = v31.SkillsOnCooldown
					print("SkillsOnCooldown: " .. tostring(v31.SkillsOnCooldown))
				end
			end
		end

		while v27()._CuongdzRunning and task.wait(0.05) do
			v23(fn4)
		end
	end))
end)

M1Fruit = function()
	if not getgenv()._CuongdzM1FruitLoopActive then
		local str10 = "_CuongdzM1FruitLoopActive"
		getgenv()[str10] = true
		local Players2 = game:GetService("Players")
		local ReplicatedStorage = game:GetService("ReplicatedStorage")
		local localPlayer3 = Players2.LocalPlayer
		local tbl10

		tbl10 = {
			maxVec = Vector3.new(-9e30, -9e30, -9e30),
			baseCooldownCache = {},
			fbCombo = 1,
			fbAt = 0,
			IsPortal = function(arg134_1)
				local v29 = arg134_1
				return v29 ~= nil and v29.Name == "Portal-Portal"
			end,
			IsTrex = function(arg135_1)
				local v29 = arg135_1
				return v29 ~= nil and v29.Name == "T-Rex-T-Rex"
			end,
			IsDragon = function(arg136_1)
				local v29 = arg136_1
				return v29 ~= nil and v29.Name == "Dragon-Dragon"
			end,
			IsBlade = function(arg137_1)
				local v29 = arg137_1
				return v29 ~= nil and v29.Name == "Blade-Blade"
			end,
			IsPain = function(arg138_1)
				local v29 = arg138_1
				return v29 ~= nil and v29.Name == "Pain-Pain"
			end,
			IsControl = function(arg139_1)
				local v29 = arg139_1
				return v29 ~= nil and v29.Name == "Control-Control"
			end,
			IsGas = function(arg140_1)
				local v29 = arg140_1
				return v29 ~= nil and v29.Name == "Gas-Gas"
			end,
			IsTransformed = function(arg141_1)
				local v29 = arg141_1
				local transformedRigObject = v29 and v29:FindFirstChild("TransformedRigObject")
				return transformedRigObject ~= nil and transformedRigObject.Value ~= nil
			end,
			GetFruit = function()
				local character = localPlayer3.Character
				if not character then
					return nil
				end
				local v29, v30, v31 = ipairs(character:GetChildren())
				local v32, v33, v34 = __cuongdz_forgprep(v29, v30, v31)
				local v35, v36

				while true do
					local v37 = table.pack(v32(v33, v34))
					v34 = v37[1]

					if not (v34 ~= nil) then
						local backpack = localPlayer3:FindFirstChild("Backpack")

						if backpack then
							local v38, v39, v40 = ipairs(backpack:GetChildren())
							local v41, v42, v43 = __cuongdz_forgprep(v38, v39, v40)

							while true do
								local v44 = table.pack(v41(v42, v43))
								v43 = v44[1]

								if not (v43 ~= nil) then
									return nil
								else
									v35 = v44[2]
									if not (v35:IsA("Tool") and v35.ToolTip == "Blox Fruit") then
										continue
									end
									break
								end
							end

							if not tbl10.IsPortal(v35) then
								return v35
							end
							return nil
						end

						return nil
					else
						v36 = v37[2]
						if not (v36:IsA("Tool") and v36.ToolTip == "Blox Fruit") then
							continue
						end
						break
					end
				end

				if not tbl10.IsPortal(v36) then
					return v36
				end
				return nil
			end,
			GetBaseInterval = function(arg143_1)
				local v29 = arg143_1
				local n6 = nil
				if not v29 then
					return 0.16
				end
				local str11 = v29.Name .. (v29:FindFirstChild("AwakenedMoves") and v29.AwakenedMoves:FindFirstChild("TAP") and "_AWK" or "")
				if tbl10.baseCooldownCache[str11] then
					return tbl10.baseCooldownCache[str11]
				end

				pcall(function()
					local tap = nil
					local playerGui = localPlayer3:FindFirstChild("PlayerGui")
					local movesetModules = playerGui and playerGui:FindFirstChild("MovesetModules")
					local v30 = movesetModules and movesetModules:FindFirstChild(v29.Name)
					local legacyDataAggregate = v30 and v30:FindFirstChild("LegacyDataAggregate")
					local module3 = legacyDataAggregate and require(legacyDataAggregate)
					if type(module3) ~= "table" then
						return
					end
					local awakenedMoves = v29:FindFirstChild("AwakenedMoves")

					if not (awakenedMoves and awakenedMoves:FindFirstChild("TAP") and type(module3.Awakening) == "table" and type(module3.Awakening.Cooldown) == "table") then
						if type(module3.Cooldown) == "table" then
							tap = module3.Cooldown.TAP
						end
					else
						tap = module3.Awakening.Cooldown.TAP
					end

					if type(tap) == "function" then
						tap = tap(v29)
					end

					if type(tap) == "number" then
						n6 = tap
					end
				end)

				if type(n6) ~= "number" or n6 <= 0 then
					n6 = 0.16
				end

				tbl10.baseCooldownCache[str11] = n6
				return n6
			end,
			GetInterval = function(arg145_1, arg145_2, arg145_3)
				local v29 = arg145_1
				local v30 = arg145_2
				local v31 = arg145_3
				local character = localPlayer3.Character
				if not character or localPlayer3:GetAttribute("NSUNS") then
					return 0.08
				end
				return math.max(0.08, tbl10.GetBaseInterval(v29) * math.clamp(1 - (character:GetAttribute("FruitTAPCooldown") or 0), 0.05, 1) * (v30 and v31 and v30 >= v31 and 1.15 or 0.9))
			end,
			MaxCombo = function(arg146_1)
				local v29 = arg146_1
				if tbl10.IsTrex(v29) then
					return 4
				end

				if tbl10.IsBlade(v29) then
					return 2
				end

				if tbl10.IsPain(v29) then
					return 4
				end

				if tbl10.IsControl(v29) then
					return 4
				end

				if tbl10.IsGas(v29) then
					return 5
				end

				if not tbl10.IsDragon(v29) then
					return 5
				end
				local character = localPlayer3.Character
				return character and character:FindFirstChild("DragonHybrid") and 5 or 3
			end,
			ScanTapFn = function(arg147_1, arg147_2)
				local v29 = arg147_1
				local v30 = arg147_2
				local v31 = nil
				local v32 = nil
				local v33 = nil
				local flag6 = nil
				local v34 = nil
				local flag7 = type(v30) ~= "function"
				local v35 = flag7

				if not flag7 then
					v35 = iscclosure and iscclosure(v30)
				end

				if v35 then
					return nil
				end
				local n6 = 30

				if debug and debug.getinfo then
					local ok, result = pcall(debug.getinfo, v30, "u")

					if ok and result and type(result.nups) == "number" and result.nups > 0 then
						n6 = math.min(result.nups, 30)
					end
				end

				local v36 = n6
				local n7 = 1
				local n8 = 1
				local result

				while if n7 > 0 then n8 <= v36 else n8 >= v36 do
					local v37 = n8
					local ok
					ok, result = pcall(debug.getupvalue, v30, v37)

					if ok then
						if result == v29 then
							flag6 = true
						end

						if not (type(result) == "number") then
							if not (type(result) == "thread" and not v33) then
								if type(result) == "table" and not v34 then
									local ok2, result2 = pcall(function()
										return result.thisAbility
									end)

									if ok2 and type(result2) == "number" and type(result.lastUseTime) == "number" then
										v34 = result
									end
								end
							else
								v33 = v37
							end
						elseif not (not v31 and result >= 1 and result <= 5 and result == math.floor(result)) then
							if not v32 and result > 1 then
								v32 = v37
							end
						else
							v31 = v37
						end

						n8 += n7
						continue
					end

					break
				end

				if v34 then
					return { tbl = v34, fn = v30 }
				end

				if not (flag6 and v31 and v32 and v33) then
					return nil
				end
				return { fn = v30, combo = v31, next = v32, timer = v33 }
			end,
			GetTapState = function(arg149_1)
				local v29 = arg149_1
				if not getconnections then
					return nil
				end
				local ok, result = pcall(getconnections, v29.Activated)
				if not ok or type(result) ~= "table" then
					return nil
				end
				local v30, v31, v32 = ipairs(result)
				local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)
				local v36

				while true do
					local v37 = table.pack(v33(v34, v35))
					v35 = v37[1]

					if not (v35 ~= nil) then
						return nil
					else
						local function_ = (v37[2]).Function
						local flag6 = type(function_) == "function"
						local flag7 = flag6

						if flag6 then
							flag7 = not (iscclosure and iscclosure(function_))
						end

						if not flag7 then
							continue
						end
						v36 = tbl10.ScanTapFn(v29, function_)
						if v36 then
							break
						end
						local n6 = 8

						if debug and debug.getinfo then
							local ok2, result2 = pcall(debug.getinfo, function_, "u")

							if ok2 and result2 and type(result2.nups) == "number" and result2.nups > 0 then
								n6 = math.min(result2.nups, 8)
							end
						end

						local v38 = n6
						local n7 = 1
						local n8 = 1

						while if n7 > 0 then n8 <= v38 else n8 >= v38 do
							local ok2, result2 = pcall(debug.getupvalue, function_, n8)
							if not ok2 then
								break
							end

							if type(result2) == "function" then
								local v39 = tbl10.ScanTapFn(v29, result2)
								if v39 then
									return v39
								end
							end

							n8 += n7
						end
					end
				end

				return v36
			end,
			TapInterval = function(arg150_1, arg150_2, arg150_3)
				local v29 = arg150_1
				local v30 = arg150_2
				if _G.G_VoidFruitM1 and v29 and v30 and v29 >= v30 then
					return 1
				end
				local character = localPlayer3.Character
				return math.max(0.08, 0.2 - (character and character:GetAttribute("FruitTAPCooldown") or 0))
			end,
		}

		checkTargetKen = function(arg151_1)
			local v29 = arg151_1
			local config = getgenv().Config or Config
			if not (config and config.FruitInstantKill == true) then
				return true
			end

			if not v29 then
				return false
			end
			local character = v29.Character
			if not character then
				return false
			end

			if character:FindFirstChild("KenDisabled") then
				return false
			end

			if not v29:GetAttribute("KenActive") then
				return false
			end

			if not ((v29:GetAttribute("KenDodgesLeft") or 0) <= 0) then
				return true
			end
			return false
		end

		tbl10.Effect = function(arg152_1, arg152_2, arg152_3)
			local v29 = arg152_1
			local v30 = arg152_2
			local v31 = arg152_3
			local flag6 = not v29
			local v32 = flag6

			if not flag6 then
				local config = getgenv().Config
				local flag7 = config

				if config then
					flag7 = getgenv().Config.BoostFps == true or getgenv().Config.RemoveSkillEffects == true
				end

				v32 = flag7
			end

			if v32 then
				return
			end

			if tick() - (tbl10.lastEffectTick or 0) < 0.35 then
				return
			end
			tbl10.lastEffectTick = tick()
			local character = localPlayer3.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
			if not humanoid or not humanoidRootPart then
				return
			end

			if tbl10.IsGas(v29) then
				task.defer(function()
					pcall(function()
						local Effect = require(ReplicatedStorage:WaitForChild("Effect"))
						local effectContainer = ReplicatedStorage:FindFirstChild("EffectContainer")
						local gas = effectContainer and effectContainer:FindFirstChild("Gas")
						local transformed = character:FindFirstChild("GasRig") and gas and gas:FindFirstChild("Transformed") or gas
						local m1 = transformed and transformed:FindFirstChild("M1")

						if m1 then
							local v33 = Effect.new(m1)
							local play = v33.play
							local tbl11 = { Character = character, Index = v30 or 1 }
							local str11 = "CFrame"
							local cframe = CFrame.new
							local vector_ = Vector3.zero
							local lookVector = v31 or humanoidRootPart.CFrame.LookVector
							local position2 = humanoidRootPart.Position
							tbl11[str11] = cframe(vector_, lookVector) + position2
							play(v33, tbl11)
						end
					end)
				end)

				return
			end

			if tbl10.IsControl(v29) then
				task.delay(0.05, function()
					pcall(function()
						local Effect = require(ReplicatedStorage:WaitForChild("Effect"))
						local effectContainer = ReplicatedStorage:FindFirstChild("EffectContainer")
						local controlRework = effectContainer and effectContainer:FindFirstChild("ControlRework")
						local m1 = controlRework and controlRework:FindFirstChild("M1")
						local daggerOutside = m1 and m1:FindFirstChild("Dagger_Outside")

						if daggerOutside then
							Effect.new(daggerOutside):play({
								Origin = humanoidRootPart.Position,
								Player = localPlayer3,
								Combo = v30 or 1,
								Character = character,
								Root = humanoidRootPart,
							})
						end
					end)
				end)

				return
			end

			if tbl10.IsPain(v29) then
				task.delay(0.08, function()
					pcall(function()
						local Effect = require(ReplicatedStorage:WaitForChild("Effect"))
						local effectContainer = ReplicatedStorage:FindFirstChild("EffectContainer")
						local pain = effectContainer and effectContainer:FindFirstChild("Pain")
						local str11 = character:FindFirstChild("PainTransformed") and "M1_Awakened" or "M1"
						local v33 = pain and pain:FindFirstChild(str11)

						if v33 then
							Effect.new(v33):play({
								origin = humanoidRootPart.Position,
								player = localPlayer3,
								Combo = v30 or 1,
								Character = character,
								Root = humanoidRootPart,
							})
						end
					end)
				end)

				return
			end

			if tbl10.IsBlade(v29) then
				task.delay(0.1, function()
					pcall(function()
						local Effect = require(ReplicatedStorage:WaitForChild("Effect"))
						local effectContainer = ReplicatedStorage:FindFirstChild("EffectContainer")
						local blade = effectContainer and effectContainer:FindFirstChild("Blade")
						local m1 = blade and blade:FindFirstChild("M1")

						if m1 then
							local v33 = Effect.new(m1)
							local replicate = v33.replicate
							local tbl11 = { Root = humanoidRootPart, Combo = v30 or 1 }
							local str11 = "CFrame"
							local cframe = CFrame.new
							local vector_ = Vector3.zero
							local lookVector = v31 or humanoidRootPart.CFrame.LookVector
							local position2 = humanoidRootPart.Position
							tbl11[str11] = cframe(vector_, lookVector) + position2
							tbl11.player = localPlayer3
							replicate(v33, tbl11)
						end
					end)
				end)

				return
			end

			if tbl10.IsDragon(v29) then
				task.delay(0.1, function()
					pcall(function()
						local Effect = require(ReplicatedStorage:WaitForChild("Effect"))
						local effectContainer = ReplicatedStorage:FindFirstChild("EffectContainer")
						local dragon2 = effectContainer and effectContainer:FindFirstChild("Dragon2")
						local m1 = dragon2 and dragon2:FindFirstChild("M1")

						if m1 then
							local v33 = Effect.new(m1)
							local replicate = v33.replicate

							local tbl11 = {
								player = localPlayer3,
								Root = humanoidRootPart,
								Combo = v30 or 1,
								MaxCombo = tbl10.MaxCombo(v29),
								Hybrid = character:FindFirstChild("DragonHybrid") ~= nil,
							}

							local str11 = "CFrame"
							local cframe = CFrame.new
							local vector_ = Vector3.zero
							local lookVector = v31 or humanoidRootPart.CFrame.LookVector
							local position2 = humanoidRootPart.Position
							tbl11[str11] = cframe(vector_, lookVector) + position2
							replicate(v33, tbl11)
						end
					end)
				end)

				return
			end

			if tbl10.IsTrex(v29) then
				local str11 = "Dino." .. (tbl10.IsTransformed(v29) and "Transformed." or "") .. "TAP"

				task.delay(0.1, function()
					pcall(function()
						local Effect = require(ReplicatedStorage:WaitForChild("Effect"))
						Effect.new(Effect.getModule(str11)):play({ Character = character, ID = v30 or 1, player = localPlayer3 })
					end)
				end)

				return
			end

			local match = v29.Name:match("^([^%-]+)")
			local effectContainer = ReplicatedStorage:FindFirstChild("EffectContainer")
			local v33 = effectContainer and match and effectContainer:FindFirstChild(match)
			local m1Combo = v33 and v33:FindFirstChild("M1Combo")
			if not m1Combo then
				return
			end
			local filterDescendantsInstances = { [1] = character }
			local v34, v35, v36 = ipairs({ [1] = "_WorldOrigin", [2] = "Characters", [3] = "Enemies" })
			local v37, v38, v39 = __cuongdz_forgprep(v34, v35, v36)

			while true do
				local v40 = table.pack(v37(v38, v39))
				v39 = v40[1]

				if not (v39 ~= nil) then
					break
				else
					local v41 = workspace:FindFirstChild(v40[2])

					if v41 then
						table.insert(filterDescendantsInstances, v41)
					end
				end
			end

			local raycastParams = RaycastParams.new()
			raycastParams.FilterType = Enum.RaycastFilterType.Exclude
			raycastParams.FilterDescendantsInstances = filterDescendantsInstances
			local flag7 = workspace:Raycast(humanoidRootPart.Position, -(humanoid.HipHeight + humanoidRootPart.Size.Y * 0.5 + 4) * Vector3.new(0, 1, 0), raycastParams) ~= nil
			local isTransformed = v29:FindFirstChild("IsTransformed")
			local flag8 = isTransformed and isTransformed.Value or false

			task.delay(0.1, function()
				pcall(function()
					require(ReplicatedStorage:WaitForChild("Effect")).new(m1Combo):replicate({
						player = localPlayer3,
						hrp = humanoidRootPart,
						index = v30 or 1,
						playerOnGround = flag7,
						transformed = flag8,
					})
				end)
			end)
		end

		local function fn3(arg167_1)
			local v29 = arg167_1
			local v30 = nil
			local v31 = nil
			local n6 = 65

			if v and v.Character then
				local character = v.Character
				local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				if not (humanoidRootPart and humanoid and humanoid.Health > 0 and ((humanoidRootPart.Position - v29)).Magnitude <= n6) then
					return nil, v
				end
				return humanoidRootPart, v
			end

			local v32 = n6
			local v33, v34, v35 = ipairs(Players2:GetPlayers())
			local v36, v37, v38 = __cuongdz_forgprep(v33, v34, v35)

			while true do
				local v39 = table.pack(v36(v37, v38))
				v38 = v39[1]

				if not (v38 ~= nil) then
					break
				else
					local v40 = v39[2]

					if v40 ~= localPlayer3 and v40.Character then
						local humanoidRootPart = v40.Character:FindFirstChild("HumanoidRootPart")
						local humanoid = v40.Character:FindFirstChildOfClass("Humanoid")

						if humanoidRootPart and humanoid and humanoid.Health > 0 then
							local magnitude = ((humanoidRootPart.Position - v29)).Magnitude

							if magnitude < v32 then
								v32 = magnitude
								v30 = humanoidRootPart
								v31 = v40
							end
						end
					end
				end
			end

			if not v30 then
				local enemies = workspace:FindFirstChild("Enemies")

				if enemies then
					local v39, v40, v41 = ipairs(enemies:GetChildren())
					local v42, v43, v44 = __cuongdz_forgprep(v39, v40, v41)

					while true do
						local v45 = table.pack(v42(v43, v44))
						v44 = v45[1]

						if not (v44 ~= nil) then
							break
						else
							local v46 = v45[2]
							local humanoidRootPart = v46:FindFirstChild("HumanoidRootPart")
							local humanoid = v46:FindFirstChildOfClass("Humanoid")

							if humanoidRootPart and humanoid and humanoid.Health > 0 then
								local magnitude = ((humanoidRootPart.Position - v29)).Magnitude

								if magnitude < v32 then
									v32 = magnitude
									v30 = humanoidRootPart
								end
							end
						end
					end
				end
			end

			return v30, v31
		end

		local function fn4(arg168_1)
			local v29 = arg168_1
			if type(v29) ~= "table" then
				return false
			end
			local v30, v31, v32 = ipairs({ [1] = "Melee", [2] = "Sword", [3] = "Gun", [4] = "Fruit" })
			local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

			while true do
				local v36 = table.pack(v33(v34, v35))
				v35 = v36[1]

				if not (v35 ~= nil) then
					return false
				else
					local v37 = v29[v36[2]]
					if not (type(v37) == "table" and v37.Enable == true) then
						continue
					end
					break
				end
			end

			return true
		end

		tbl10.SetNormal = function(arg169_1)
			local v29 = arg169_1
			tbl10.on = v29

			if not v29 then
				_G.Cuongdz_FruitFinalHitReady = false
				local str11 = "_CuongdzM1FruitConn"
				getgenv()[str11] = nil

				if tbl10.conn then
					task.cancel(tbl10.conn)
					tbl10.conn = nil
				end

				if tbl10.clickConn then
					task.cancel(tbl10.clickConn)
					tbl10.clickConn = nil
				end
			else
				if tbl10.conn then
					task.cancel(tbl10.conn)
				end

				if getgenv()._CuongdzM1FruitConn then
					pcall(task.cancel, getgenv()._CuongdzM1FruitConn)
				end

				if tbl10.clickConn then
					task.cancel(tbl10.clickConn)
				end

				tbl10.clickConn = task.spawn(function()
					local VirtualUser = game:GetService("VirtualUser")

					while tbl10.on and getgenv()._CuongdzRunning do
						local config = getgenv().Config or Config
						local flag6 = not getgenv()._CuongdzInfRangeActive and config
						local flag7 = flag6

						if flag6 then
							flag7 = config.FruitM1 == true or config.FruitInstantKill == true
						end

						if flag7 then
							local v30 = tbl10.GetFruit()
							local character = localPlayer3.Character
							local tool = character and character:FindFirstChildOfClass("Tool")
							local flag8 = v30

							if v30 then
								flag8 = not (tool and tbl10.IsPortal(tool))
							end

							if flag8 then
								pcall(function()
									VirtualUser:Button1Down(Vector2.new(1280, 672))
								end)
							end
						end

						task.wait(5)
					end
				end)

				tbl10.conn = task.spawn(function()
					local v30, leftClickRemote, humanoid, tapState, thisAbility, maxVec

					while tbl10.on and getgenv()._CuongdzRunning do
						local config = getgenv().Config or Config
						local flag6 = config

						if config then
							flag6 = config.FruitM1 == true or config.FruitInstantKill == true
						end

						local v31 = flag6

						if getgenv()._CuongdzInfRangeActive or not v31 then
							_G.Cuongdz_FruitFinalHitReady = false
							_G.G_FruitM1 = false
							_G.G_VoidFruitM1 = false
							task.wait(0.25)
							continue
						end

						local gVoidFruitM1 = config.FruitInstantKill == true
						_G.G_FruitM1 = config.FruitM1 == true or gVoidFruitM1
						_G.G_VoidFruitM1 = gVoidFruitM1
						v30 = tbl10.GetFruit()
						local character = localPlayer3.Character
						local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
						leftClickRemote = v30 and v30:FindFirstChild("LeftClickRemote")

						if not v30 or not leftClickRemote or not humanoidRootPart then
							_G.Cuongdz_FruitFinalHitReady = false
							task.wait(0.08)
							continue
						end

						if v30.Parent ~= character then
							humanoid = character:FindFirstChildOfClass("Humanoid")
							local flag7 = humanoid

							if humanoid then
								flag7 = getgenv().SkillsOnCooldown == true or gVoidFruitM1 == true or not fn4(config)
							end

							if not (not (flag7 and not _G.IsSkyHopping and not getgenv()._SafeJumped and not _G.IsGravityTPActive and not getgenv()._CuongdzPreloadingGravityUI and not isTeleportingMap) or not fn3(humanoidRootPart.Position)) then
								pcall(function()
									humanoid:EquipTool(v30)
								end)
							end

							if v30.Parent ~= character then
								_G.Cuongdz_FruitFinalHitReady = false
								task.wait(0.05)
								continue
							end
						end

						local flag7 = tbl10.tapTool ~= v30
						local v32 = flag7

						if not flag7 then
							local flag8 = not tbl10.tapState
							local flag9 = flag8

							if flag8 then
								flag9 = tick() - (tbl10.tapAt or 0) > 1
							end

							v32 = flag9
						end

						if v32 then
							tbl10.tapTool = v30
							tbl10.tapAt = tick()
							tbl10.tapState = tbl10.GetTapState(v30)
						end

						tapState = tbl10.tapState
						thisAbility = nil
						local lastUseTime = nil

						if tapState then
							if not tapState.tbl then
								local ok, result = pcall(debug.getupvalue, tapState.fn, tapState.combo)
								local ok2, result2 = pcall(debug.getupvalue, tapState.fn, tapState.next)

								if ok and type(result) == "number" then
									thisAbility = result
								end

								if ok2 and type(result2) == "number" then
									lastUseTime = result2
								end
							else
								if type(tapState.tbl.thisAbility) == "number" then
									thisAbility = tapState.tbl.thisAbility
								end

								if type(tapState.tbl.lastUseTime) == "number" then
									lastUseTime = tapState.tbl.lastUseTime
								end
							end
						end

						if not thisAbility or not lastUseTime then
							if tick() - (tbl10.fbAt or 0) > 1.2 then
								tbl10.fbCombo = 1
							end

							thisAbility = tbl10.fbCombo or 1
							lastUseTime = 0
						end

						local n6 = tbl10.MaxCombo(v30)

						if n6 < 1 then
							n6 = 1
						end

						local n7 = gVoidFruitM1 and n6 or math.max(1, n6 - 1)

						if thisAbility > n7 then
							thisAbility = 1
						end

						local stun = character:FindFirstChild("Stun")
						local busy = character:FindFirstChild("Busy")
						local v33 = tbl10.IsDragon(v30)
						local easternBloxfruitsDragon = v33

						if v33 then
							easternBloxfruitsDragon = character:FindFirstChild("EasternBloxfruitsDragon") or character:FindFirstChild("WesternDragonRig")
						end

						local v34 = easternBloxfruitsDragon
						local flag8 = stun and stun.Value > 0
						local value = flag8

						if not flag8 then
							value = busy and busy.Value
						end

						local safeJumped = value or v34 or getgenv()._SafeJumped or _G.IsSkyHopping or _G.IsGravityTPActive or getgenv()._CuongdzPreloadingGravityUI or getgenv()._CuongdzGravityBusyFlag or isTeleportingMap
						local v35, v36 = fn3(humanoidRootPart.Position)
						local v37 = gVoidFruitM1 and checkTargetKen(v36)
						local flag9 = gVoidFruitM1 and not v37

						if not flag9 then
							if tapState and thisAbility > n7 then
								thisAbility = n7

								if not tapState.tbl then
									pcall(debug.setupvalue, tapState.fn, tapState.combo, thisAbility)
								else
									tapState.tbl.thisAbility = thisAbility
								end
							end
						else
							thisAbility = n7

							if tapState then
								if not tapState.tbl then
									pcall(debug.setupvalue, tapState.fn, tapState.combo, thisAbility)
								else
									tapState.tbl.thisAbility = thisAbility
								end
							end
						end

						local v38 = v35 and flag9
						local v39 = v38

						if v38 then
							local flag10 = thisAbility >= n7
							local flag11 = flag10

							if not flag10 then
								flag11 = n7 > 1 and thisAbility == n7 - 1
							end

							v39 = flag11
						end

						if not (v39 and ((v35.Position - humanoidRootPart.Position)).Magnitude <= 28) then
							_G.Cuongdz_FruitFinalHitReady = false
						else
							_G.Cuongdz_FruitFinalHitReady = true
						end

						local flag10 = false
						local n8 = 0.03

						if not (v35 and not safeJumped and time() >= lastUseTime) then
							if v35 and lastUseTime > time() then
								n8 = math.clamp(lastUseTime - time(), 0.02, 0.25)
							end
						else
							local flag11 = flag9 and thisAbility >= n7
							local position2 = v35.Position
							local latestPredictedPos = not flag11 and getgenv().LatestPredictedPos
							local flag12 = latestPredictedPos

							if latestPredictedPos then
								local position3 = v35.Position
								flag12 = ((getgenv().LatestPredictedPos - position3)).Magnitude <= 20
							end

							if flag12 then
								position2 = getgenv().LatestPredictedPos
							end

							local n9 = position2 - humanoidRootPart.Position
							local unit = n9.Magnitude > 0.01 and n9.Unit or humanoidRootPart.CFrame.LookVector
							maxVec = flag11 and tbl10.maxVec or unit

							if not (tbl10.IsTrex(v30) or tbl10.IsDragon(v30) or tbl10.IsBlade(v30) or tbl10.IsGas(v30)) then
								pcall(function()
									leftClickRemote:FireServer(maxVec, thisAbility, true)
								end)
							else
								pcall(function()
									leftClickRemote:FireServer(maxVec, thisAbility)
								end)
							end

							local v40 = tbl10.TapInterval(thisAbility, n7, v30)
							local fbCombo = thisAbility < n7 and thisAbility + 1 or 1
							local lastUseTime2 = time() + v40

							if not tapState then
								tbl10.fbCombo = fbCombo
								tbl10.fbAt = tick()
							elseif not tapState.tbl then
								pcall(debug.setupvalue, tapState.fn, tapState.combo, fbCombo)
								pcall(debug.setupvalue, tapState.fn, tapState.next, lastUseTime2)
								local ok, result = pcall(debug.getupvalue, tapState.fn, tapState.timer)

								if ok and result then
									pcall(task.cancel, result)
								end

								pcall(debug.setupvalue, tapState.fn, tapState.timer, task.delay(1.2, function()
									pcall(debug.setupvalue, tapState.fn, tapState.combo, 1)
								end))
							else
								tapState.tbl.thisAbility = fbCombo
								tapState.tbl.lastUseTime = lastUseTime2

								if tapState.tbl.prevTask then
									pcall(task.cancel, tapState.tbl.prevTask)
								end

								tapState.tbl.prevTask = task.delay(1.2, function()
									tapState.tbl.thisAbility = 1
								end)
							end

							local vector_ = Vector3.new(unit.X, 0, unit.Z)
							tbl10.Effect(v30, thisAbility, vector_.Magnitude > 0.01 and vector_.Unit or humanoidRootPart.CFrame.LookVector)
							flag10 = true
							n8 = tapState and 0.05 or v40
						end

						task.wait(flag10 and math.max(0.04, n8) or n8)
					end
				end)

				local str11 = "_CuongdzM1FruitConn"
				local conn = tbl10.conn
				getgenv()[str11] = conn
			end
		end

		tbl10.SetNormal(true)
		return
	end
end

M1Fruit()

task.spawn(function()
	local v29 = nil
	local connection6 = nil
	local v30 = nil
	local contextActionService = Services.ContextActionService or cloneref(game:GetService("ContextActionService"))
	local runService = Services.RunService or RunService or game:GetService("RunService")
	local localPlayer3 = localPlayer2

	if not localPlayer2 then
		localPlayer3 = Services.Players and Services.Players.LocalPlayer
	end

	local localPlayer4 = localPlayer3 or game:GetService("Players").LocalPlayer

	cleanupPart = function()
		if connection6 then
			connection6:Disconnect()
			connection6 = nil
		end

		if v29 and v29.Parent then
			v29:Destroy()
			v29 = nil
		end
	end

	handleAction = function(arg180_1, arg180_2, arg180_3)
		if arg180_2 == Enum.UserInputState.Begin then
			local config = getgenv().Config or Config
			if not config or config.MammothMode ~= true then
				return Enum.ContextActionResult.Pass
			end
			local character = localPlayer4.Character or workspace:FindFirstChild(localPlayer4.Name)
			if not character then
				return Enum.ContextActionResult.Pass
			end
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if not humanoidRootPart or not humanoid or humanoid.Health <= 0 then
				return Enum.ContextActionResult.Pass
			end
			cleanupPart()
			local part = Instance.new("Part")
			part.Name = "MammothStandPart"
			part.Size = Vector3.new(6, 1, 6)
			part.Anchored = true
			part.CanCollide = true
			part.Material = Enum.Material.SmoothPlastic
			part.BrickColor = BrickColor.new("Bright blue")
			local n6 = humanoidRootPart.Position.Y - ((humanoid.HipHeight > 0 and humanoid.HipHeight or 2) + part.Size.Y / 2)
			part.CFrame = CFrame.new(humanoidRootPart.Position.X, n6, humanoidRootPart.Position.Z)
			part.Parent = workspace
			v29 = part

			connection6 = runService.RenderStepped:Connect(function()
				if not (not character.Parent or not humanoidRootPart.Parent or not humanoid.Parent or humanoid.Health <= 0) then
					part.CFrame = CFrame.new(humanoidRootPart.Position.X, n6, humanoidRootPart.Position.Z)
					return
				end
				cleanupPart()
			end)

			local tbl10 = {}
			v30 = tbl10

			task.delay(0.5, function()
				if v30 == tbl10 then
					cleanupPart()
				end
			end)
		end

		return Enum.ContextActionResult.Pass
	end

	contextActionService:UnbindAction("MammothModeStandAction")
	contextActionService:BindActionAtPriority("MammothModeStandAction", handleAction, false, Enum.ContextActionPriority.High.Value + 10000, Enum.KeyCode.F)
end)

getOffsets = function()
	local tbl10 = {
		[1] = Vector3.new(0.707, 0, 0.707),
		[2] = Vector3.new(-0.707, 0, 0.707),
		[3] = Vector3.new(0.707, 0, -0.707),
		[4] = Vector3.new(-0.707, 0, -0.707),
		[5] = Vector3.new(0, 0, 1),
		[6] = Vector3.new(0, 0, -1),
		[7] = Vector3.new(-1, 0, 0),
		[8] = Vector3.new(1, 0, 0),
	}

	return tbl10
end

getWaterSafeY = function()
	local map = workspace:FindFirstChild("Map")

	if map then
		local waterBasePlane = map:FindFirstChild("WaterBase-Plane")
		if waterBasePlane then
			return waterBasePlane.Position.Y + waterBasePlane.Size.Y / 2 + 2
		end
	end

	return 15
end

_G.IsSkyHopping = false
_G.SkyHopHeight = getgenv().Config and getgenv().Config.SkyHopHeight or 2000

task.spawn(function()
	while task.wait(0.05) do
		if not (getgenv()._CuongdzInfRangeActive or not getgenv().AutoAimbot) then
			local character = localPlayer2.Character

			if character and character:FindFirstChild("Humanoid") and character:FindFirstChild("HumanoidRootPart") then
				local humanoid = character.Humanoid
				local humanoidRootPart = character.HumanoidRootPart

				if humanoid.Health > 0 and humanoid.MaxHealth > 0 then
					local n6 = humanoid.Health / humanoid.MaxHealth
					local skyHopHeight = tonumber(getgenv().Config and getgenv().Config.SkyHopHeight) or tonumber(_G.SkyHopHeight) or 2000
					_G.SkyHopHeight = skyHopHeight
					local yHightDistance = getgenv().Config and getgenv().Config.yHightDistance or 5
					local humanoidRootPart2 = v and v.Character and v.Character:FindFirstChild("HumanoidRootPart")
					local n7 = tonumber(getgenv().Config and getgenv().Config.BlingDistance) or 60

					if not (n6 < 0.4 and not _G.IsSkyHopping) then
						if n6 >= 0.7 and _G.IsSkyHopping then
							if not (humanoidRootPart2 and Vector3.new(humanoidRootPart2.Position.X - humanoidRootPart.Position.X, 0, humanoidRootPart2.Position.Z - humanoidRootPart.Position.Z).Magnitude <= n7) then
								local z = humanoidRootPart.Position.Z
								humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.Position.X, math.max(humanoidRootPart.Position.Y - skyHopHeight, getWaterSafeY()), z)
								humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
								humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
								_G.Cuongdz_LockTween = false
								_G.Cuongdz_LastBlingCF = nil
								_G.Cuongdz_LastBlingTarget = nil
							else
								local position2 = humanoidRootPart2.Position
								local cuongdzLastLookPos = position2 + Vector3.new(0, yHightDistance, 0)
								local z = position2.Z
								local cframe = CFrame.new(position2.X, math.max(cuongdzLastLookPos.Y, getWaterSafeY()), z)
								humanoidRootPart.CFrame = cframe
								humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
								humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
								_G.Cuongdz_LastBlingCF = cframe
								_G.Cuongdz_LastLookPos = cuongdzLastLookPos
								_G.Cuongdz_LastBlingTarget = v
							end

							_G.IsSkyHopping = false
						end
					else
						_G.IsSkyHopping = true
						local virtualInputManager2 = virtualInputManager

						if not virtualInputManager then
							virtualInputManager2 = Services and Services.VirtualInputManager
						end

						local VirtualInputManager = virtualInputManager2 or game:GetService("VirtualInputManager")

						if VirtualInputManager then
							local v29, v30, v31 = v24({ [1] = "Z", [2] = "X", [3] = "C", [4] = "V", [5] = "F" })
							local v32, v33, v34 = __cuongdz_forgprep(v29, v30, v31)

							while true do
								local v35 = table.pack(v32(v33, v34))
								v34 = v35[1]

								if not (v34 ~= nil) then
									break
								else
									v23(fn2, VirtualInputManager, v35[2])
								end
							end
						end

						local flag6 = humanoidRootPart2 and Vector3.new(humanoidRootPart2.Position.X - humanoidRootPart.Position.X, 0, humanoidRootPart2.Position.Z - humanoidRootPart.Position.Z).Magnitude <= n7
						local position2 = flag6 and humanoidRootPart2.Position or humanoidRootPart.Position
						local z = position2.Z
						local cframe = CFrame.new(position2.X, math.max(position2.Y + yHightDistance + skyHopHeight, getWaterSafeY()), z)
						humanoidRootPart.CFrame = cframe
						humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
						humanoidRootPart.AssemblyAngularVelocity = Vector3.zero

						if not flag6 then
							_G.Cuongdz_LockTween = false
							_G.Cuongdz_LastBlingCF = nil
							_G.Cuongdz_LastBlingTarget = nil
						else
							_G.Cuongdz_LastBlingCF = cframe
							_G.Cuongdz_LastLookPos = cframe.Position
							_G.Cuongdz_LastBlingTarget = v
						end
					end
				end
			end
		end
	end
end)

task.spawn(function()
	local function fn3()
		if not (v and v.Character and v.Character:FindFirstChild("HumanoidRootPart")) then
			_G.DisableSpecialTP = false
		elseif not (v.Character.HumanoidRootPart.Position.Y > 500000) then
			_G.DisableSpecialTP = false
		else
			_G.DisableSpecialTP = true
		end
	end

	while task.wait(0.2) do
		v23(fn3)
	end
end)

local tbl10 = {}

rebuildCharPartCache = function(arg188_1)
	local v29 = arg188_1
	table.clear(tbl10)

	if connection then
		connection:Disconnect()
		connection = nil
	end

	if not v29 then
		return
	end
	local v30, v31, v32 = ipairs(v29:GetDescendants())
	local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

	while true do
		local v36 = table.pack(v33(v34, v35))
		v35 = v36[1]

		if not (v35 ~= nil) then
			break
		else
			local v37 = v36[2]

			if v37:IsA("BasePart") and not v37:FindFirstAncestorOfClass("Tool") then
				table.insert(tbl10, v37)
			end
		end
	end

	connection = v29.DescendantAdded:Connect(function(arg189_1)
		local v36 = arg189_1

		if v36:IsA("BasePart") and not v36:FindFirstAncestorOfClass("Tool") and not table.find(tbl10, v36) then
			table.insert(tbl10, v36)
		end
	end)
end

if localPlayer2.Character then
	rebuildCharPartCache(localPlayer2.Character)
end

localPlayer2.CharacterAdded:Connect(rebuildCharPartCache)

RunService.Stepped:Connect(function()
	if #tbl10 == 0 then
		return
	end
	local n6 = 1
	local n7 = -1
	local n8 = #tbl10

	while if n7 > 0 then n8 <= n6 else n8 >= n6 do
		local v29 = n8
		local v30 = tbl10[v29]

		if not (not v30 or not v30.Parent) then
			if v30.CanCollide then
				v30.CanCollide = false
			end
		else
			table.remove(tbl10, v29)
		end

		n8 += n7
	end
end)

CreateNotifyGui = function()
	local playerGui = localPlayer:WaitForChild("PlayerGui")
	if playerGui:FindFirstChild("CuongdzCloudNotify") then
		return playerGui:FindFirstChild("CuongdzCloudNotify")
	end
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "CuongdzCloudNotify"
	screenGui.ResetOnSpawn = false
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui.Parent = Services.CoreGui or playerGui
	return screenGui
end

tbl9.gui = CreateNotifyGui()

tbl9.UpdatePositions = function(arg192_1)
	local v29 = arg192_1
	local v30, v31, v32 = ipairs(v29.notifications)
	local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

	while true do
		local v36 = table.pack(v33(v34, v35))
		v35 = v36[1]

		if not (v35 ~= nil) then
			break
		else
			local v37 = v36[1]
			local v38 = v36[2]

			if v38 and v38.Parent then
				local udim2 = UDim2.new(1, -15, 1, -15 - (v37 - 1) * v29.spacing)
				tweenService:Create(v38, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Position = udim2 }):Play()
			end
		end
	end
end

tbl9.Notify = function(arg193_1, arg193_2, arg193_3, arg193_4)
	local v29 = arg193_1
	local v30 = arg193_2
	local v31 = arg193_3
	local v32 = arg193_4
	v29.spacing = 65
	local n6 = v32 or 3
	local v33, v34, v35 = ipairs(v29.notifications)
	local v36, v37, v38 = __cuongdz_forgprep(v33, v34, v35)
	local v39

	while true do
		local v40 = table.pack(v36(v37, v38))
		v38 = v40[1]

		if not (v38 ~= nil) then
			local frame = Instance.new("Frame", v29.gui)
			frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
			frame.BackgroundTransparency = 0.25
			frame.Size = UDim2.new(0, 220, 0, 55)
			frame.Position = UDim2.new(1, 250, 1, -15)
			frame.AnchorPoint = Vector2.new(1, 1)
			frame.ClipsDescendants = true
			frame:SetAttribute("NotifTitle", v30)
			frame:SetAttribute("ExpireTime", tick() + n6)
			local str10 = "CornerRadius"
			Instance.new("UICorner", frame)[str10] = UDim.new(0, 8)
			local uiStroke = Instance.new("UIStroke", frame)
			uiStroke.Thickness = 1.2
			uiStroke.Color = Color3.new(1, 1, 1)
			local uiGradient = Instance.new("UIGradient", uiStroke)
			local str11 = "Color"
			local colorSequence = ColorSequence.new

			local tbl11 = {
				[1] = ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				[2] = ColorSequenceKeypoint.new(0.5, Color3.fromRGB(85, 85, 85)),
				[3] = ColorSequenceKeypoint.new(1, Color3.fromRGB(84, 98, 111)),
			}

			uiGradient[str11] = colorSequence(tbl11)

			CreateLabel = function(arg194_1, arg194_2, arg194_3, arg194_4)
				local v41 = arg194_1
				local v42 = arg194_2
				local v43 = arg194_3
				local v44 = arg194_4
				local textLabel = Instance.new("TextLabel", frame)
				textLabel.Name = v44 and "TitleLabel" or "MessageLabel"
				textLabel.Size = UDim2.new(1, -24, 0, 20)
				textLabel.Position = UDim2.new(0.5, 0, 0, v42)
				textLabel.AnchorPoint = Vector2.new(0.5, 0)
				textLabel.BackgroundTransparency = 1
				textLabel.Font = Enum.Font.GothamBold
				textLabel.Text = v41
				textLabel.TextSize = v43
				textLabel.TextColor3 = Color3.new(1, 1, 1)
				textLabel.TextXAlignment = Enum.TextXAlignment.Left
				local uiGradient2 = Instance.new("UIGradient", textLabel)
				uiGradient2.Rotation = 90

				if not v44 then
					local str12 = "Color"
					local colorSequence2 = ColorSequence.new
					local tbl12 = { [1] = ColorSequenceKeypoint.new(0, Color3.fromRGB(170, 170, 170)), [2] = ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 100, 100)) }
					uiGradient2[str12] = colorSequence2(tbl12)
				else
					local str12 = "Color"
					local colorSequence2 = ColorSequence.new

					local tbl12 = {
						[1] = ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
						[2] = ColorSequenceKeypoint.new(0.5, Color3.fromRGB(211, 211, 211)),
						[3] = ColorSequenceKeypoint.new(1, Color3.fromRGB(128, 128, 128)),
					}

					uiGradient2[str12] = colorSequence2(tbl12)
				end

				return textLabel
			end

			CreateLabel(v30, 8, 13, true)
			CreateLabel(v31, 27, 11, false)
			local rotation = 0

			local connection6 = RunService.RenderStepped:Connect(function()
				rotation = (rotation + 1.5) % 360
				uiGradient.Rotation = rotation
			end)

			table.insert(v29.notifications, frame)
			v29:UpdatePositions()

			task.spawn(function()
				while true do
					if frame and frame.Parent then
						if not (tick() >= frame:GetAttribute("ExpireTime")) then
							task.wait(0.1)
							continue
						else
							local v41, v42, v43 = ipairs(v29.notifications)
							local v44, v45, v46 = __cuongdz_forgprep(v41, v42, v43)

							while true do
								local v47 = table.pack(v44(v45, v46))
								v46 = v47[1]

								if not (v46 ~= nil) then
									break
								else
									local v48 = v47[1]
									if v47[2] == frame then
										table.remove(v29.notifications, v48)
										break
									end
								end
							end

							v29:UpdatePositions()

							local tween2 = tweenService:Create(frame, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
								Position = UDim2.new(1, 250, frame.Position.Y.Scale, frame.Position.Y.Offset),
							})

							tween2:Play()

							tween2.Completed:Connect(function()
								if connection6 then
									connection6:Disconnect()
								end

								frame:Destroy()
							end)

							return
						end
					end

					break
				end
			end)

			return
		else
			v39 = v40[2]
			if not (v39 and v39.Parent and v39:GetAttribute("NotifTitle") == v30) then
				continue
			end
			break
		end
	end

	local messageLabel = v39:FindFirstChild("MessageLabel")

	if messageLabel then
		messageLabel.Text = v31
	end

	v39:SetAttribute("ExpireTime", tick() + n6)
end

notify = function(arg198_1, arg198_2, arg198_3)
	local v29 = arg198_1
	local v30 = arg198_2
	local v31 = arg198_3

	pcall(function()
		local notify_2 = _G.Notify or tbl9

		if notify_2 and notify_2.Notify then
			notify_2:Notify(v29, v30, v31 or 3)
		end
	end)
end

getBounty = function(arg200_1)
	local v29 = arg200_1

	local ok, result = pcall(function()
		local leaderstats = v29:FindFirstChild("leaderstats")

		if leaderstats then
			local bountyHonor = leaderstats:FindFirstChild("Bounty/Honor") or leaderstats:FindFirstChild("Bounty") or leaderstats:FindFirstChild("Honor")
			if bountyHonor then
				return bountyHonor.Value
			end
		end

		return 0
	end)

	return ok and result or 0
end

do
	local CollectionService = game:GetService("CollectionService")
	local tbl11 = { safeAt = 0, safeSpheres = {}, pveAt = 0, pveSpheres = {} }

	local function fn3(arg202_1, arg202_2)
		local v29 = arg202_1
		local v30 = arg202_2
		local now2 = tick()
		local str10 = v29 .. "At"
		local str11 = v29 .. "Spheres"
		if now2 - (tbl11[str10] or 0) < 5 then
			return tbl11[str11]
		end
		tbl11[str10] = now2
		local tbl12 = {}
		local safeZones

		if not (v30 == "SafeZones") then
			safeZones = workspace:FindFirstChild(v30)
		else
			local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
			safeZones = worldOrigin and worldOrigin:FindFirstChild("SafeZones")
		end

		if safeZones then
			local v31, v32, v33 = ipairs(safeZones:GetChildren())
			local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

			while true do
				local v37 = table.pack(v34(v35, v36))
				v36 = v37[1]

				if not (v36 ~= nil) then
					break
				else
					local v38 = v37[2]

					if v38:IsA("BasePart") then
						local specialMesh = v38:FindFirstChildOfClass("SpecialMesh")

						table.insert(tbl12, {
							pos = v38.Position,
							radius = specialMesh and specialMesh.Scale.X * 0.5 or math.max(v38.Size.X, v38.Size.Z) * 0.5,
						})
					end
				end
			end
		end

		tbl11[str11] = tbl12
		return tbl12
	end

	isInSafeZone = function(arg203_1)
		local v29 = arg203_1
		if not v29 or not v29.Character then
			return false
		end
		local character = v29.Character
		if v29:GetAttribute("InSafeZone") == true or character:GetAttribute("InSafeZone") == true then
			return true
		end

		if character:FindFirstChild("TempSafeZone") or character:FindFirstChildOfClass("ForceField") then
			return true
		end
		local attribute = character:GetAttribute("InCombat")
		local flag6 = attribute == true
		local flag7 = flag6

		if not flag6 then
			flag7 = type(attribute) == "number" and attribute > 0
		end

		if flag7 then
			return false
		end
		local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart then
			return false
		end
		local position2 = humanoidRootPart.Position
		local v30, v31, v32 = ipairs(fn3("safe", "SafeZones"))
		local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

		while true do
			local v36 = table.pack(v33(v34, v35))
			v35 = v36[1]

			if not (v35 ~= nil) then
				return false
			else
				local v37 = v36[2]
				if not (((v37.pos - position2)).Magnitude <= v37.radius) then
					continue
				end
				break
			end
		end

		return true
	end

	isInPveZone = function(arg204_1)
		local v29 = arg204_1
		if not v29 or not v29.Character then
			return false
		end
		local humanoidRootPart = v29.Character:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart then
			return false
		end
		local position2 = humanoidRootPart.Position
		local v30, v31, v32 = ipairs(fn3("pve", "PveZones"))
		local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

		while true do
			local v36 = table.pack(v33(v34, v35))
			v35 = v36[1]

			if not (v35 ~= nil) then
				return false
			else
				local v37 = v36[2]
				if not (((v37.pos - position2)).Magnitude <= v37.radius) then
					continue
				end
				break
			end
		end

		return true
	end

	isPvPDisabled = function(arg205_1)
		local v29 = arg205_1
		if not v29 then
			return false
		end

		if v29:GetAttribute("PvpDisabled") == true then
			return true
		end
		local character = v29.Character
		if not (character and character:GetAttribute("PvpDisabled") == true) then
			return false
		end
		return true
	end

	isAlliedWithLocal = function(arg206_1)
		local v29 = arg206_1
		if not v29 or v29 == localPlayer2 then
			return false
		end
		return CollectionService:HasTag(localPlayer2, "Ally" .. v29.Name) and CollectionService:HasTag(v29, "Ally" .. localPlayer2.Name)
	end

	isPlayerSeated = function(arg207_1)
		local v29 = arg207_1
		if not v29 or not v29.Character then
			return false
		end
		local character = v29.Character
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if humanoid and humanoid.SeatPart ~= nil then
			return true
		end
		local v30, v31, v32 = ipairs(character:GetChildren())
		local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

		while true do
			local v36 = table.pack(v33(v34, v35))
			v35 = v36[1]

			if not (v35 ~= nil) then
				return false
			else
				local v37 = v36[2]
				if not v37:IsA("BasePart") then
					continue
				end
				local seatWeld = v37:FindFirstChild("SeatWeld")
				if not (seatWeld and seatWeld:IsA("Weld")) then
					continue
				end
				local part0 = seatWeld.Part0
				local part1 = seatWeld.Part1
				local isSeat = part0

				if part0 then
					isSeat = part0:IsA("Seat") or part0:IsA("VehicleSeat")
				end

				local v38 = isSeat

				if not isSeat then
					local isSeat2 = part1

					if part1 then
						isSeat2 = part1:IsA("Seat") or part1:IsA("VehicleSeat")
					end

					v38 = isSeat2
				end

				if not v38 then
					continue
				end
				break
			end
		end

		return true
	end

	isFightingOrderBoss = function(arg208_1)
		local v29 = arg208_1
		if not v29 or not v29.Character then
			return false
		end
		local humanoidRootPart = v29.Character:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart then
			return false
		end
		local enemies = workspace:FindFirstChild("Enemies")
		if not enemies then
			return false
		end
		local v30, v31, v32 = ipairs(enemies:GetChildren())
		local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

		while true do
			local v36 = table.pack(v33(v34, v35))
			v35 = v36[1]

			if not (v35 ~= nil) then
				return false
			else
				local v37 = v36[2]
				if not (v37.Name == "Order") then
					continue
				end
				local humanoidRootPart2 = v37:FindFirstChild("HumanoidRootPart")
				local humanoid = v37:FindFirstChildOfClass("Humanoid")
				local flag6 = humanoidRootPart2

				if humanoidRootPart2 then
					flag6 = not humanoid or humanoid.Health > 0
				end

				if not (flag6 and ((humanoidRootPart.Position - humanoidRootPart2.Position)).Magnitude <= 1000) then
					continue
				end
				break
			end
		end

		return true
	end

	isInRaidOrCutscene = function(arg209_1)
		local v29 = arg209_1
		if not v29 or not v29.Character then
			return false
		end
		local character = v29.Character
		local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
		if v29:GetAttribute("IslandRaiding") == true or character:GetAttribute("IslandRaiding") == true then
			return true
		end

		if v29:GetAttribute("LoadComplete") == false then
			return true
		end

		if not character:FindFirstChild("CharacterReady") then
			return true
		end
		local flag6 = character:GetAttribute("InCutscene") == true
		local flag7 = flag6

		if not flag6 then
			flag7 = humanoidRootPart and humanoidRootPart:GetAttribute("InCutscene") == true
		end

		if not flag7 then
			return false
		end
		return true
	end

	isInFriendlyOrArenaPvp = function(arg210_1)
		local v29 = arg210_1
		if not v29 or v29 == localPlayer2 then
			return false
		end
		local character = v29.Character
		local currentArena = v29:FindFirstChild("CurrentArena") or v29:FindFirstChild("SelectingArena")
		local v30 = currentArena

		if not currentArena then
			local currentArena2 = character

			if character then
				currentArena2 = character:FindFirstChild("CurrentArena") or character:FindFirstChild("SelectingArena")
			end

			v30 = currentArena2
		end

		if v30 then
			return true
		end
		local pvpArenas = workspace:FindFirstChild("PVPArenas")

		if pvpArenas then
			local str10 = "\"" .. v29.Name .. "\""
			local v31, v32, v33 = ipairs(pvpArenas:GetChildren())
			local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)
			local exitTo = nil

			while true do
				local v37 = table.pack(v34(v35, v36))
				v36 = v37[1]

				if not (v36 ~= nil) then
					exitTo = 1
					break
				else
					local attribute = (v37[2]):GetAttribute("EncodedPlayerData")
					if not (type(attribute) == "string" and attribute ~= "" and string.find(attribute, str10, 1, true)) then
						continue
					end
					break
				end
			end

			if exitTo ~= 1 then
				return true
			end
		end

		local flag6 = character

		if character then
			flag6 = CollectionService:HasTag(character, "ArenaHealthController") or character:GetAttribute("InArena") == true
		end

		if flag6 then
			return true
		end
		local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

		if humanoidRootPart then
			local v31, v32, v33 = ipairs(CollectionService:GetTagged("SlappingArena"))
			local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)
			local exitTo2 = nil

			while true do
				local v37 = table.pack(v34(v35, v36))
				v36 = v37[1]

				if not (v36 ~= nil) then
					exitTo2 = 1
					break
				else
					local v38 = v37[2]

					if not v38:GetAttribute("Playing") then
						continue
					else
						local flag7 = false

						if v38:IsA("Model") then
							local ok, result, result2 = pcall(v38.GetBoundingBox, v38)

							if ok and result and result2 then
								local v39 = result:PointToObjectSpace(humanoidRootPart.Position)
								local n6 = result2 * 0.5
								local n7 = n6.X + 15
								local flag8 = math.abs(v39.X) <= n7
								local flag9 = flag8

								if flag8 then
									local n8 = n6.Y + 25
									flag9 = math.abs(v39.Y) <= n8
								end

								local flag10 = flag9

								if flag9 then
									local n8 = n6.Z + 15
									flag10 = math.abs(v39.Z) <= n8
								end

								if flag10 then
									flag7 = true
								end
							end
						end

						if not flag7 then
							local ok, result = pcall(v38.GetPivot, v38)

							if ok and result and ((humanoidRootPart.Position - result.Position)).Magnitude <= 120 then
								flag7 = true
							end
						end

						if not flag7 then
							continue
						end
					end

					break
				end
			end

			if exitTo2 ~= 1 then
				return true
			end
		end

		local attribute = v29:GetAttribute("State")
		local attribute2 = attribute

		if not attribute then
			attribute2 = character and character:GetAttribute("State")
		end

		local v31 = attribute2
		if v31 == "Playing" or v31 == "Waiting" or v31 == "Starting" or v31 == "Fighting" then
			return true
		end
		local flag7 = v29:GetAttribute("TeamId") ~= nil or v29:GetAttribute("MatchEndTime") ~= nil
		local v32 = flag7

		if not flag7 then
			local flag8 = character

			if character then
				flag8 = character:GetAttribute("TeamId") ~= nil or character:GetAttribute("MatchEndTime") ~= nil
			end

			v32 = flag8
		end

		if v32 then
			return true
		end
		local v33 = CollectionService:HasTag(v29, "PvpSessionComponent")
		local v34 = v33

		if not v33 then
			v34 = character and CollectionService:HasTag(character, "PvpSessionComponent")
		end

		if v34 then
			return true
		end
		local pvpSessionComponent = v29:FindFirstChild("PvpSessionComponent", true)
		local pvpSessionComponent2 = pvpSessionComponent

		if not pvpSessionComponent then
			pvpSessionComponent2 = character and character:FindFirstChild("PvpSessionComponent", true)
		end

		local v35 = pvpSessionComponent2
		if not v35 then
			return false
		end
		local attribute3 = v35:GetAttribute("State")
		if attribute3 == "Playing" or attribute3 == "Waiting" then
			return true
		end
		local pvpArenaPointer = v35:FindFirstChild("pvpArenaPointer")
		local value = pvpArenaPointer and pvpArenaPointer.Value

		if value then
			local pvpTeamsInfo = value:FindFirstChild("pvpTeamsInfo")

			if pvpTeamsInfo then
				local v36, v37, v38 = ipairs(pvpTeamsInfo:GetChildren())
				local v39, v40, v41 = __cuongdz_forgprep(v36, v37, v38)

				while true do
					local v42 = table.pack(v39(v40, v41))
					v41 = v42[1]

					if not (v41 ~= nil) then
						return false
					else
						if not (#(v42[2]):GetChildren() > 0) then
							continue
						end
						break
					end
				end

				return true
			end
		end

		return false
	end
end

do
	local v29 = tick
	local v30 = pcall
	local v31 = ipairs
	local find2 = string.find
	local lower = string.lower
	local n6 = 0
	local flag6 = false

	local tbl11 = {
		[1] = "risk",
		[2] = "in combat",
		[3] = "don't leave",
		[4] = "Ä‘ang gáº·p nguy",
		[5] = "trong tráº­n",
		[6] = "Ä‘á»«ng rá»i khá»i",
	}

	local function fn3(arg211_1)
		local v32 = arg211_1
		if type(v32) ~= "string" or v32 == "" then
			return false
		end
		local v33 = lower(v32)
		local v34, v35, v36 = v31(tbl11)
		local v37, v38, v39 = __cuongdz_forgprep(v34, v35, v36)

		while true do
			local v40 = table.pack(v37(v38, v39))
			v39 = v40[1]

			if not (v39 ~= nil) then
				return false
			else
				if not find2(v33, v40[2], 1, true) then
					continue
				end
				break
			end
		end

		return true
	end

	local function fn4()
		local localPlayer3 = localPlayer or Players.LocalPlayer
		if not localPlayer3 then
			return false
		end

		if not (v4 and v4.Parent) then
			v4 = nil
		elseif v4.Visible then
			return true
		end

		if not (v5 and v5.Parent) then
			v5 = nil
		elseif v5.Visible then
			return true
		end

		if not (v3 and v3.Parent) then
			v3 = nil
		elseif v3.Visible and fn3(v3.Text) then
			return true
		end

		local playerGui = localPlayer3:FindFirstChild("PlayerGui")
		local main = playerGui and playerGui:FindFirstChild("Main")
		if not main then
			return false
		end
		local bottomHUDList = main:FindFirstChild("BottomHUDList")

		if bottomHUDList then
			local inCombat = bottomHUDList:FindFirstChild("InCombat")

			if inCombat then
				v4 = inCombat
				if inCombat.Visible then
					return true
				end
			end

			local inCombatBottom = bottomHUDList:FindFirstChild("InCombatBottom")

			if inCombatBottom then
				v5 = inCombatBottom
				if inCombatBottom.Visible then
					return true
				end
			end
		end

		local v32, v33, v34 = v31(main:GetDescendants())
		local v35, v36, v37 = __cuongdz_forgprep(v32, v33, v34)
		local v38

		while true do
			local v39 = table.pack(v35(v36, v37))
			v37 = v39[1]

			if not (v37 ~= nil) then
				return false
			else
				v38 = v39[2]
				if not (v38:IsA("TextLabel") and v38.Visible and fn3(v38.Text)) then
					continue
				end
				break
			end
		end

		v3 = v38
		return true
	end

	risk = function(arg213_1)
		local v32 = arg213_1
		local v33 = v29()
		if not v32 and v33 - n6 < 0.3 then
			return flag6
		end
		n6 = v33
		local v34, v35 = v30(fn4)
		flag6 = v34 and v35 or false
		return flag6
	end
end

getTargetCFrame = function(arg214_1)
	local v29 = arg214_1

	local ok, result = pcall(function()
		if typeof(v29) == "CFrame" then
			return v29
		end

		if typeof(v29) == "Vector3" then
			return CFrame.new(v29)
		end

		if not (typeof(v29) == "Instance") then
			if type(v29) == "table" and v29.Character then
				local humanoidRootPart = v29.Character:FindFirstChild("HumanoidRootPart") or v29.Character:FindFirstChild("Head")
				if humanoidRootPart then
					return humanoidRootPart.CFrame
				end
			end
		elseif not (v29:IsA("Player") and v29.Character) then
			if v29:IsA("Model") then
				local humanoidRootPart = v29:FindFirstChild("HumanoidRootPart") or v29:FindFirstChild("Head")
				if not humanoidRootPart then
					return v29:GetPivot()
				end
				return humanoidRootPart.CFrame
			end

			if v29:IsA("BasePart") then
				return v29.CFrame
			end
		else
			local humanoidRootPart = v29.Character:FindFirstChild("HumanoidRootPart") or v29.Character:FindFirstChild("Head")
			if humanoidRootPart then
				return humanoidRootPart.CFrame
			end
		end

		return nil
	end)

	return ok and result or nil
end

local flag6

do
	local placeId = game.PlaceId
	local n6 = (placeId == 7449423635 or placeId == 100117331123089) and 3
	local n7 = n6

	if not n6 then
		n7 = (placeId == 4442272183 or placeId == 79091703265657) and 2
	end

	local n8 = n7 or 1
	local now2 = tick()
	local n9 = 1

	EnableNoclip = function(arg216_1)
	end

	DisableNoclip = function()
		if alignPosition then
			alignPosition:Destroy()
			alignPosition = nil
		end

		if cuongdzTargetAtt then
			cuongdzTargetAtt:Destroy()
			cuongdzTargetAtt = nil
		end

		if attachment then
			attachment:Destroy()
			attachment = nil
		end

		if v7 then
			v7:Disconnect()
			v7 = nil
		end
	end

	getgenv().CheckPlaceId = game.PlaceId == 100117331123089 and 100117331123089 or 7449423635
	getgenv().CheckPlaceId2 = game.PlaceId == 4442272183 and 4442272183 or 79091703265657
	getgenv().CheckPlaceId3 = game.PlaceId == 2753915549 and 2753915549 or 85211729168715
	local v29 = localPlayer2
	local VirtualInputManager = virtualInputManager or game:GetService("VirtualInputManager")
	flag6 = false

	local tbl11 = {
		sea1 = function()
			return game.PlaceId == getgenv().CheckPlaceId3 or workspace:GetAttribute("MAP") == "Sea1"
		end,
		sea2 = function()
			return game.PlaceId == getgenv().CheckPlaceId2 or workspace:GetAttribute("MAP") == "Sea2"
		end,
		sea3 = function()
			return game.PlaceId == getgenv().CheckPlaceId or workspace:GetAttribute("MAP") == "Sea3"
		end,
	}

	local tbl12 = {
		Sea1 = {
			Colosseum = Vector3.new(-2143.41333, 152.074326, -3025.54614),
			Desert = Vector3.new(1330.68298, 103.55368, 4489.30615),
			Fountain = Vector3.new(5420.33643, 431.04068, 4396.38721),
			Jungle = Vector3.new(-1340.21948, 136.020538, -101.374214),
			["Marine Fortress"] = Vector3.new(-5180.23828, 281.343445, 4383.03174),
			["Middle Town"] = Vector3.new(-703.16748, 9.55188751, 1575.1864),
			["Pirate Village"] = Vector3.new(-807.662109, 27.8020515, 4119.30127),
			Prison = Vector3.new(5270.56934, 163.508469, 844.72821),
			Sky = Vector3.new(-4808.76904, 721.326355, -2668.81787),
			Snow = Vector3.new(1394.46399, 39.0448875, -1321.63904),
			["Starter Island"] = Vector3.new(1038.29968, 112.1365051, 1287.83447),
			["Starter Marine"] = Vector3.new(-3096.51929, 231.443558, 2087.51929),
			Underwater = Vector3.new(61147.9766, 20.5708408, 1366.09839),
			["Upper Sky"] = Vector3.new(-7950.03662, 5815.68457, -1968.3374),
			Volcano = Vector3.new(-5513.97852, 64.4943161, 8577.40039),
		},
		Sea2 = {
			Cafe = Vector3.new(-382, 74, 356),
			Colosseum = Vector3.new(-1836, 46, 1642),
			["Dark Arena"] = Vector3.new(3948, 13, -3479),
			["Docks 1"] = Vector3.new(-923, 8, 1810),
			["Docks 2"] = Vector3.new(-13, 39, 2708),
			["Docks 3"] = Vector3.new(-1944, 9, -2594),
			["Docks 4"] = Vector3.new(-5798, 1, -5021),
			Doghouse = Vector3.new(-1984, 125, -82),
			Graveyard = Vector3.new(-5710, 126, -775),
			["Haunted Ship"] = Vector3.new(937, 125, 32879),
			Lab = Vector3.new(-5542, 335, -5924),
			Lava = Vector3.new(-5280, 7, -5618),
			Mansion = Vector3.new(-494, 339, 593),
			Raid = Vector3.new(-6503, 251, -4495),
			Remote = Vector3.new(4766, 8, 2911),
			Skull = Vector3.new(-2956.24341, 123.399323, -9981.06934),
			Snow = Vector3.new(1210, 429, -4663),
			["Winter Castle"] = Vector3.new(5544.71777, 60.1393852, -6359.08887),
		},
		Sea3 = {
			["Cake Land"] = Vector3.new(-2098.970458984375, 76.394943237304688, -12128.359375),
			["Chocolate Land"] = Vector3.new(379.13961791992188, 130.20599365234375, -12720.83984375),
			["Great Tree"] = Vector3.new(4345.09375, 575.05242919921875, -6159.00439453125),
			["Haunted Castle"] = Vector3.new(-9515.0009765625, 149.18876647949, 5534.0502929688),
			["Hydra Arena"] = Vector3.new(5020.94580078125, 174.08645629882812, -2011.18505859375),
			["Hydra Town"] = Vector3.new(5288.62158203125, 1011.6527709960938, 392.4296875),
			["Ice Cream Land"] = Vector3.new(-917.54852294922, 63.364143371582, -10858.696289062),
			["Peanut Land"] = Vector3.new(-2037.8001708984, 13.651118278503, -9948.2021484375),
			Port = Vector3.new(-342.43435668945312, 23.831548690795898, 5547.345703125),
			["Sea Castle"] = Vector3.new(-5502.1787109375, 323.6708984375, -2863.4616699219),
			["Tiki Outpost"] = Vector3.new(-16456.4629, 530.251953, 436.231812),
			["Turtle Center"] = Vector3.new(-12007.979492188, 339.15548706055, -9178.580078125),
			["Turtle Entrance"] = Vector3.new(-10163.96484375, 340.29028320313, -8320.767578125),
			["Turtle Mansion"] = Vector3.new(-12538.421875, 339.39358520508, -7817.0708007813),
			["Turtle Mountain"] = Vector3.new(-12856.61328125, 852.75360107422, -10715.23046875),
		},
	}

	local tbl13 = {}
	local CollectionService = game:GetService("CollectionService")
	local n10 = 0
	local flag7 = false

	markPlayerTeleporting = function()
		n10 = tick() + 1.5

		if not CollectionService:HasTag(v29, "Teleporting") then
			CollectionService:AddTag(v29, "Teleporting")
			flag7 = true
		end
	end

	task.spawn(function()
		while task.wait(0.1) do
			if flag7 and tick() >= n10 then
				CollectionService:RemoveTag(v29, "Teleporting")
				flag7 = false
			end
		end
	end)

	task.spawn(function()
		local response = nil

		repeat
			task.wait()

			pcall(function()
				response = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("GetUnlockables")
			end)
		until response

		if response.DefeatedIndraTrueForm and game.PlaceId == getgenv().CheckPlaceId then
			tbl13["Caslte On The Sea"] = Vector3.new(-4967.6826171875, 314.88238525390625, -3157.098388671875)
			tbl13.Hydra = Vector3.new(5661.5302734375, 1013.4113159179688, -334.9619140625)
			tbl13.Mansion = Vector3.new(-12463.8740234375, 374.91445922851562, -7523.77392578125)
		end

		if game.PlaceId == getgenv().CheckPlaceId then
			tbl13["Temple Clock"] = Vector3.new(28282.5703125, 14896.8505859375, 105.10427093505859)
		end

		if game.PlaceId == getgenv().CheckPlaceId2 then
			tbl13["122"] = Vector3.new(923.21252441406, 126.9760055542, 32852.83203125)
			tbl13["3032"] = Vector3.new(-6508.5581054688, 89.034996032715, -132.83953857422)
		end

		if response.FlamingoAccess and game.PlaceId == getgenv().CheckPlaceId2 then
			tbl13.Mansion = Vector3.new(-288.46246337890625, 306.130615234375, 597.99884033203125)
			tbl13.Flamingo = Vector3.new(2284.912109375, 15.152046203613281, 905.48291015625)
		end

		if game.PlaceId == getgenv().CheckPlaceId3 then
			tbl13 = {
				["1"] = Vector3.new(-7894.6201171875, 5545.49169921875, -380.24673461914062),
				["2"] = Vector3.new(-4607.82275390625, 872.54229736328125, -1667.556884765625),
				["3"] = Vector3.new(61163.8515625, 11.759522438049316, 1819.7841796875),
				["4"] = Vector3.new(3876.280517578125, 35.10614013671875, -1939.3201904296875),
			}
		end
	end)

	isPortalWorldWarpReady = function()
		local devilFruit = v29:FindFirstChild("Data") and v29.Data:FindFirstChild("DevilFruit")
		if not devilFruit or devilFruit.Value ~= "Portal-Portal" then
			return false
		end
		local main = v29:FindFirstChild("PlayerGui") and v29.PlayerGui:FindFirstChild("Main")
		local skills = main and main:FindFirstChild("Skills")
		local v30 = skills and skills:FindFirstChild(devilFruit.Value)
		local c = v30 and v30:FindFirstChild("C")

		if not (not c or not c:IsA("Frame")) then
			local cooldown = c:FindFirstChild("Cooldown")
			local flag8 = c:FindFirstChild("Title") and c.Title.TextColor3 == Color3.new(1, 1, 1) and cooldown
			local flag9 = flag8

			if flag8 then
				flag9 = cooldown.Size == UDim2.new(0, 0, 1, -1) or cooldown.Size == UDim2.new(1, 0, 1, -1)
			end

			return flag9
		end

		local portalPortal = v29.Character and v29.Character:FindFirstChild("Portal-Portal")
		local portalPortal2 = portalPortal

		if not portalPortal then
			portalPortal2 = v29:FindFirstChild("Backpack") and v29.Backpack:FindFirstChild("Portal-Portal")
		end

		local v31 = portalPortal2
		if not v31 then
			return false
		end
		local humanoid = v29.Character and v29.Character:FindFirstChildOfClass("Humanoid")

		if humanoid then
			humanoid:EquipTool(v31)
		end

		return false
	end

	activatePortalWorldWarp = function(arg226_1)
		local v30 = arg226_1
		local portalPortal = v29.Character and v29.Character:FindFirstChild("Portal-Portal")
		local portalPortal2 = portalPortal

		if not portalPortal then
			portalPortal2 = v29:FindFirstChild("Backpack") and v29.Backpack:FindFirstChild("Portal-Portal")
		end

		local v31 = portalPortal2
		if not v31 then
			return false
		end
		local humanoid = v29.Character and v29.Character:FindFirstChildOfClass("Humanoid")
		if not humanoid then
			return false
		end

		if v31.Parent ~= v29.Character then
			humanoid:EquipTool(v31)
			local n11 = tick() + 1

			while true do
				task.wait(0.05)
				if not (v31.Parent == v29.Character or tick() > n11) then
					continue
				end
				break
			end
		end

		local gateway = v29:FindFirstChild("PlayerGui") and v29.PlayerGui:FindFirstChild("Main") and v29.PlayerGui.Main:FindFirstChild("Gateway")
		if not gateway then
			return false
		end

		if not gateway.Visible then
			VirtualInputManager:SendKeyEvent(true, "C", false, game)
			task.wait(0.05)
			VirtualInputManager:SendKeyEvent(false, "C", false, game)
		end

		local n11 = tick() + 3

		while true do
			task.wait(0.1)

			if not gateway.Visible and v31.Parent ~= v29.Character and v29.Character then
				local humanoid2 = v29.Character:FindFirstChildOfClass("Humanoid")

				if humanoid2 then
					humanoid2:EquipTool(v31)
					task.wait(0.05)
					VirtualInputManager:SendKeyEvent(true, "C", false, game)
					task.wait(0.05)
					VirtualInputManager:SendKeyEvent(false, "C", false, game)
				end
			end

			if not (gateway.Visible or tick() > n11) then
				continue
			end
			break
		end

		if not gateway.Visible then
			return false
		end
		local mainContent = gateway:FindFirstChild("MainContent")
		local scrollingFrame = mainContent and mainContent:FindFirstChild("ScrollingFrame")
		if not scrollingFrame then
			return false
		end
		local v32 = scrollingFrame:FindFirstChild(tostring(v30))
		local n12 = tick() + 1

		while not v32 and tick() <= n12 do
			task.wait(0.05)
			v32 = scrollingFrame:FindFirstChild(tostring(v30))
		end

		if not (v32 and v32.MouseButton1Click) then
			return false
		end
		local v33, v34, v35 = pairs(getconnections(v32.MouseButton1Click))
		local v36, v37, v38 = __cuongdz_forgprep(v33, v34, v35)

		while true do
			local v39 = table.pack(v36(v37, v38))
			v38 = v39[1]

			if not (v38 ~= nil) then
				break
			else
				local v40 = v39[2]

				pcall(function()
					v40.Function()
				end)
			end
		end

		return true
	end

	local vector_ = Vector3.new(28282.5703125, 14896.8505859375, 105.10427093505859)

	local function fn3()
		local humanoidRootPart = v29.Character and v29.Character:FindFirstChild("HumanoidRootPart")
		return humanoidRootPart ~= nil and ((humanoidRootPart.Position - vector_)).Magnitude < 1000
	end

	local function fn4()
		local mapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")
		local templeOfTime = mapStash and mapStash:FindFirstChild("Temple of Time")

		if templeOfTime then
			templeOfTime:SetAttribute("ClientBorrowed", true)
			templeOfTime.Parent = workspace.Map

			task.spawn(function()
				local n11 = tick() + 30

				while true do
					task.wait(0.25)
					if not (templeOfTime.Parent ~= workspace.Map or fn3() or tick() > n11) then
						continue
					end
					break
				end

				templeOfTime:SetAttribute("ClientBorrowed", nil)

				if not fn3() and templeOfTime.Parent == workspace.Map then
					templeOfTime.Parent = mapStash
				end
			end)

			return
		end
	end

	local function fn5()
		local templeOfTime = workspace.Map and workspace.Map:FindFirstChild("Temple of Time")
		if not (templeOfTime and not templeOfTime:GetAttribute("ClientBorrowed")) then
			return
		end
		return templeOfTime
	end

	LoadIslandByFakePoint = function(arg232_1)
		return nil
	end

	findNearestLocationPart = function(arg233_1)
		local v30 = arg233_1
		local v31 = nil
		local v32 = nil
		local locations = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("Locations")
		if not locations then
			return nil
		end
		local v33, v34, v35 = ipairs(locations:GetChildren())
		local v36, v37, v38 = __cuongdz_forgprep(v33, v34, v35)

		while true do
			local v39 = table.pack(v36(v37, v38))
			v38 = v39[1]

			if not (v38 ~= nil) then
				break
			else
				local v40 = v39[2]

				if v40:IsA("BasePart") and not v40:GetAttribute("IgnoreInTracking") then
					local magnitude = ((v40.Position - v30)).Magnitude

					if not v31 or magnitude < v31 then
						v31 = magnitude
						v32 = v40
					end
				end
			end
		end

		return v32
	end

	findContainingLocationPart = function(arg234_1)
		local v30 = arg234_1
		local v31 = findNearestLocationPart(v30)
		if not v31 then
			return nil
		end
		local mesh = v31:FindFirstChild("Mesh")
		if not mesh then
			return v31
		end

		if not (mesh.Scale.X / 2 >= ((v31.Position - v30)).Magnitude) then
			return nil
		end
		return v31
	end

	DetectNpcOni = function()
		local v30 = nil
		local humanoidRootPart = v29.Character and v29.Character:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart then
			return
		end
		local n11 = 1 / 0
		local v31 = ipairs
		local tbl14 = { [1] = workspace:FindFirstChild("NPCs"), [2] = game:GetService("ReplicatedStorage"):FindFirstChild("NPCs") }
		local v32, v33, v34 = v31(tbl14)
		local v35, v36, v37 = __cuongdz_forgprep(v32, v33, v34)

		while true do
			local v38 = table.pack(v35(v36, v37))
			v37 = v38[1]

			if not (v37 ~= nil) then
				break
			else
				local v39 = v38[2]

				if v39 then
					local v40, v41, v42 = ipairs(v39:GetChildren())
					local v43, v44, v45 = __cuongdz_forgprep(v40, v41, v42)

					while true do
						local v46 = table.pack(v43(v44, v45))
						v45 = v46[1]

						if not (v45 ~= nil) then
							break
						else
							local v47 = v46[2]

							if v47:GetAttribute("NPCLoaded") and v47:GetAttribute("NPCReady") and v47:GetAttribute("DisplayName") == "Celestial Member" and v47:FindFirstChild("HumanoidRootPart") then
								local magnitude = ((humanoidRootPart.Position - v47.HumanoidRootPart.Position)).Magnitude

								if magnitude < n11 then
									n11 = magnitude
									v30 = v47
								end
							end
						end
					end
				end
			end
		end

		return v30, n11
	end

	pcall(function()
		CelestialDomainController = require(game:GetService("ReplicatedStorage").Controllers.MapServices.CelestialDomainController)
	end)

	pcall(function()
		ItemReplicationService = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemReplicationService", 5))
		ItemConfig = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemConfig", 5))
	end)

	getFormattedInventoryItems = function()
		if not ItemReplicationService or not ItemConfig then
			return {}
		end
		local tbl14 = {}
		local keys = ItemReplicationService.KEYS
		local items, v30, v31 = ItemReplicationService:GetItems(keys.QUANTITY)
		local v32, v33, v34 = __cuongdz_forgprep(items, v30, v31)
		local v35

		while true do
			local v36 = table.pack(v32(v33, v34))
			v34 = v36[1]

			if not (v34 ~= nil) then
				break
			else
				v35 = v36[2]

				if v35.Value and v35.Value > 0 then
					local ok, result = pcall(function()
						return ItemConfig.match(v35.ItemId):unwrap()
					end)

					if ok and result and result.Display then
						local category = result.Display.Category
						local storageKey = result.Index and result.Index.StorageKey
						local v37 = category
						local v38 = storageKey
						local flag8 = v37 == "Blox Fruit"
						local name = flag8

						if flag8 then
							name = v38 or result.Display.Name or "ItemId_" .. v35.ItemId
						end

						local name2 = name

						if not name then
							name2 = result.Display.Name or v38 or "ItemId_" .. v35.ItemId
						end

						table.insert(tbl14, {
							Name = name2,
							Type = v37,
							Count = v35.Value,
							Mastery = ItemReplicationService:ReadItem(keys.MASTERY, v35.ItemId, v35.NetworkedUID) or 0,
							ItemId = v35.ItemId,
							UID = v35.NetworkedUID,
						})
					end
				end
			end
		end

		return tbl14
	end

	local n11 = 0

	local function fn6(arg240_1)
		local v30 = arg240_1

		if not tbl5 or tick() - n11 > 2 then
			tbl5 = {}
			local ok, result = pcall(getFormattedInventoryItems)

			if not (ok and type(result) == "table" and #result > 0) then
				pcall(function()
					local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("getInventory")

					if type(response) == "table" then
						local v31, v32, v33 = ipairs(response)
						local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

						while true do
							local v37 = table.pack(v34(v35, v36))
							v36 = v37[1]

							if not (v36 ~= nil) then
								break
							else
								local v38 = v37[2]

								if type(v38) == "table" and v38.Name then
									tbl5[v38.Name] = true
								end
							end
						end
					end
				end)
			else
				local v31, v32, v33 = ipairs(result)
				local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

				while true do
					local v37 = table.pack(v34(v35, v36))
					v36 = v37[1]

					if not (v36 ~= nil) then
						break
					else
						local v38 = v37[2]

						if v38 and v38.Name then
							tbl5[v38.Name] = true
						end
					end
				end
			end

			n11 = tick()
		end

		return tbl5[v30] == true
	end

	hasItemInInv = function(arg242_1)
		local v30 = arg242_1
		if fn6 and fn6(v30) then
			return true
		end
		local character = v29.Character
		local backpack = v29:FindFirstChild("Backpack")
		local v31 = character and character:FindFirstChild(v30)
		local v32 = v31

		if not v31 then
			v32 = backpack and backpack:FindFirstChild(v30)
		end

		if not v32 then
			return false
		end
		return true
	end

	game:GetService("CollectionService")
	local v30 = tick
	local v31 = ipairs
	local v32 = pcall
	local insert2 = table.insert
	local remove = table.remove
	local huge = math.huge
	local vector_2 = Vector3.new

	local tbl14 = {
		portalsC = {},
		portalsV = {},
		lastTargetPos = {},
		recentWarps = {},
		ownPortalObjs = setmetatable({}, { __mode = "k" }),
		enteredPortals = setmetatable({}, { __mode = "k" }),
		ownWarpWindow = nil,
		cooldownUntil = 0,
		enterHoldUntil = 0,
	}

	local function fn7(arg243_1)
		return arg243_1:GetPivot()
	end

	local function fn8(arg244_1)
		local v33 = arg244_1
		if not v33 then
			return nil, nil
		end

		if v33:IsA("BasePart") then
			return v33, v33.Position
		end
		local groundPortal = v33:FindFirstChild("GroundPortal") or v33:FindFirstChild("Singularity", true) or v33:FindFirstChild("Hitbox") or v33:FindFirstChild("Portal")
		local primaryPart = groundPortal

		if not groundPortal then
			primaryPart = v33:IsA("Model") and v33.PrimaryPart
		end

		local v34 = primaryPart
		if v34 and v34:IsA("BasePart") then
			return v34, v34.Position
		end
		local v35, v36, v37 = v31(v33:GetDescendants())
		local v38, v39, v40 = __cuongdz_forgprep(v35, v36, v37)
		local v41

		while true do
			local v42 = table.pack(v38(v39, v40))
			v40 = v42[1]

			if not (v40 ~= nil) then
				if v33:IsA("Model") then
					local v43, v44 = v32(fn7, v33)
					if v43 and typeof(v44) == "CFrame" then
						return nil, v44.Position
					end
				end

				return nil, nil
			else
				v41 = v42[2]
				if not v41:IsA("BasePart") then
					continue
				end
				break
			end
		end

		return v41, v41.Position
	end

	local function fn9(arg245_1, arg245_2)
		local v33 = arg245_1
		local v34 = arg245_2
		if not v33 then
			return false
		end

		if tbl14.ownPortalObjs[v33] then
			return true
		end
		local ownWarpWindow = tbl14.ownWarpWindow
		local flag8 = ownWarpWindow

		if ownWarpWindow then
			local expiresAt = ownWarpWindow.expiresAt
			flag8 = v30() <= expiresAt
		end

		if flag8 and v34 then
			local flag9 = ownWarpWindow.originPos and ((v34 - ownWarpWindow.originPos)).Magnitude <= 200
			local flag10 = flag9

			if not flag9 then
				flag10 = ownWarpWindow.destPos and ((v34 - ownWarpWindow.destPos)).Magnitude <= 240
			end

			if flag10 then
				tbl14.ownPortalObjs[v33] = true
				return true
			end
		end

		return false
	end

	local function fn10(arg246_1)
		local v33 = arg246_1
		if not v33 or not v33.Parent then
			return
		end
		local flag8 = v33.Name == "PortalTemplateC"
		local flag9 = v33.Name == "VPortal"
		if not flag8 and not flag9 then
			return
		end
		local v34, v35 = fn8(v33)
		if not v35 then
			return
		end
		local flag10 = flag8 and fn9(v33, v35) or false
		local portalsV = flag9 and tbl14.portalsV or tbl14.portalsC
		local v36, v37, v38 = v31(portalsV)
		local v39, v40, v41 = __cuongdz_forgprep(v36, v37, v38)
		local v42

		while true do
			local v43 = table.pack(v39(v40, v41))
			v41 = v43[1]

			if not (v41 ~= nil) then
				local v44 = v30()

				insert2(portalsV, {
					obj = v33,
					part = v34,
					pos = v35,
					focusPos = v33:GetAttribute("FocusPosition"),
					isOwn = flag10,
					createdAt = v44,
					expiresAt = v44 + (flag9 and 25 or 18),
				})

				return
			else
				v42 = v43[2]
				if not (v42.obj == v33) then
					continue
				end
				break
			end
		end

		v42.part = v34 or v42.part
		v42.pos = v35
		v42.focusPos = v33:GetAttribute("FocusPosition") or v42.focusPos

		if flag10 then
			v42.isOwn = true
		end
	end

	local function fn11(arg247_1)
		local v33 = arg247_1
		local v34 = v30()
		local n12 = 1
		local n13 = -1
		local n14 = #v33

		while if n13 > 0 then n14 <= n12 else n14 >= n12 do
			local v35 = n14
			local v36 = v33[v35]

			if not (not v36.obj or not v36.obj.Parent or v34 > v36.expiresAt) then
				local v37, v38 = fn8(v36.obj)

				if v38 then
					v36.pos = v38
				end

				if v37 then
					v36.part = v37
				end

				local attribute = v36.obj:GetAttribute("FocusPosition")

				if attribute then
					v36.focusPos = attribute
				end

				if not v36.isOwn and v36.obj.Name == "PortalTemplateC" and fn9(v36.obj, v36.pos) then
					v36.isOwn = true
				end
			else
				remove(v33, v35)
			end

			n14 += n13
		end
	end

	local function fn12()
		local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
		if not worldOrigin then
			return
		end
		local v33, v34, v35 = v31(worldOrigin:GetChildren())
		local v36, v37, v38 = __cuongdz_forgprep(v33, v34, v35)

		while true do
			local v39 = table.pack(v36(v37, v38))
			v38 = v39[1]

			if not (v38 ~= nil) then
				break
			else
				fn10(v39[2])
			end
		end
	end

	local function fn13(arg249_1)
		local v33 = arg249_1
		local worldOrigin = workspace:FindFirstChild("_WorldOrigin")

		if worldOrigin then
			local vArenaDimension = worldOrigin:FindFirstChild("VArenaDimension")

			if vArenaDimension then
				local portalEye = vArenaDimension:FindFirstChild("PortalEye") or vArenaDimension:FindFirstChild("PortalEye", true)
				if portalEye and portalEye:IsA("BasePart") then
					return portalEye, portalEye.Position
				end
			end

			local locations = worldOrigin:FindFirstChild("Locations")
			local dimensionalRift = locations and locations:FindFirstChild("Dimensional Rift")
			if dimensionalRift and dimensionalRift:IsA("BasePart") then
				return nil, dimensionalRift.Position + vector_2(0, 192, 0)
			end
		end

		return nil, vector_2(v33.X, v33.Y + 200, v33.Z)
	end

	local function fn14(arg250_1)
		arg250_1:Disconnect()
	end

	task.spawn(function()
		local worldOrigin = workspace:FindFirstChild("_WorldOrigin") or workspace:WaitForChild("_WorldOrigin", 15)
		if not worldOrigin then
			return
		end
		fn12()

		if getgenv()._CuongdzPortalConn then
			v32(fn14, getgenv()._CuongdzPortalConn)
		end

		local str10 = "_CuongdzPortalConn"
		local childAdded = worldOrigin.ChildAdded

		getgenv()[str10] = childAdded:Connect(function(arg252_1)
			local v33 = arg252_1

			if not (v33.Name ~= "PortalTemplateC" and v33.Name ~= "VPortal") then
				task.defer(function()
					task.wait(0.05)
					fn10(v33)
				end)

				return
			end
		end)
	end)

	local str10 = "MarkOwnPortalCStart"

	getgenv()[str10] = function(arg254_1)
		local v33 = arg254_1
		if not v33 then
			return
		end
		local v34 = v30()
		tbl14.ownWarpWindow = { originPos = v33, destPos = nil, startedAt = v34, expiresAt = v34 + 15 }
		fn12()
		local v35, v36, v37 = v31(tbl14.portalsC)
		local v38, v39, v40 = __cuongdz_forgprep(v35, v36, v37)

		while true do
			local v41 = table.pack(v38(v39, v40))
			v40 = v41[1]

			if not (v40 ~= nil) then
				break
			else
				local v42 = v41[2]

				if v42.pos and ((v42.pos - v33)).Magnitude <= 200 then
					v42.isOwn = true

					if v42.obj then
						tbl14.ownPortalObjs[v42.obj] = true
					end
				end
			end
		end
	end

	local str11 = "MarkOwnPortalCEnd"

	getgenv()[str11] = function(arg255_1)
		local v33 = arg255_1
		if not v33 then
			return
		end
		local v34 = v30()

		if not tbl14.ownWarpWindow then
			tbl14.ownWarpWindow = { originPos = nil, destPos = v33, startedAt = v34, expiresAt = v34 + 6 }
		else
			tbl14.ownWarpWindow.destPos = v33
			tbl14.ownWarpWindow.expiresAt = v34 + 6
		end

		fn12()
		local v35, v36, v37 = v31(tbl14.portalsC)
		local v38, v39, v40 = __cuongdz_forgprep(v35, v36, v37)

		while true do
			local v41 = table.pack(v38(v39, v40))
			v40 = v41[1]

			if not (v40 ~= nil) then
				break
			else
				local v42 = v41[2]

				if v42.pos and ((v42.pos - v33)).Magnitude <= 240 then
					v42.isOwn = true

					if v42.obj then
						tbl14.ownPortalObjs[v42.obj] = true
					end
				end
			end
		end
	end

	local str12 = "HasActiveVPortal"

	getgenv()[str12] = function()
		fn11(tbl14.portalsV)
		if #tbl14.portalsV > 0 then
			return true
		end
		local worldOrigin = workspace:FindFirstChild("_WorldOrigin")

		if worldOrigin then
			local v33, v34, v35 = v31(worldOrigin:GetChildren())
			local v36, v37, v38 = __cuongdz_forgprep(v33, v34, v35)
			local v39

			while true do
				local v40 = table.pack(v36(v37, v38))
				v38 = v40[1]

				if not (v38 ~= nil) then
					return false
				else
					v39 = v40[2]
					if not (v39.Name == "VPortal") then
						continue
					end
					break
				end
			end

			fn10(v39)
			return true
		end

		return false
	end

	local str13 = "TrackTargetPortalJump"

	getgenv()[str13] = function(arg257_1, arg257_2)
		local v33 = arg257_1
		local v34 = arg257_2
		if not v33 or not v34 then
			return
		end
		local name = v33.Name
		local v35 = tbl14.lastTargetPos[name]

		if v35 and ((v34 - v35)).Magnitude > 500 then
			tbl14.recentWarps[name] = { prevPos = v35, destPos = v34, at = v30() }
			fn12()
		end

		tbl14.lastTargetPos[name] = v34
	end

	local str14 = "GetPortalChaseAction"

	getgenv()[str14] = function(arg258_1, arg258_2, arg258_3, arg258_4, arg258_5)
		local v33 = arg258_1
		local v34 = arg258_2
		local v35 = arg258_3
		local v36 = arg258_4
		local v37 = arg258_5
		local v38 = nil
		local v39 = nil
		local flag8 = v35 and v35:GetAttribute("PortaledToAnotherDimension") == true

		if v37 then
			if flag8 then
				return nil
			end
			local v40, v41 = fn13(v33)
			return { kind = "V_EXIT", pos = v41, part = v40, dist = ((v41 - v33)).Magnitude }
		end

		local v40 = v30()
		if v40 < tbl14.cooldownUntil then
			return nil
		end
		fn11(tbl14.portalsV)
		fn11(tbl14.portalsC)

		if flag8 then
			fn12()
			fn11(tbl14.portalsV)
			local v41 = huge
			local v42, v43, v44 = v31(tbl14.portalsV)
			local v45, v46, v47 = __cuongdz_forgprep(v42, v43, v44)

			while true do
				local v48 = table.pack(v45(v46, v47))
				v47 = v48[1]

				if not (v47 ~= nil) then
					break
				else
					local v49 = v48[2]

					if v49.pos then
						local magnitude = ((v49.pos - v33)).Magnitude

						if magnitude < v41 then
							v41 = magnitude
							v38 = v49
						end
					end
				end
			end

			if v38 then
				return {
					kind = "V",
					pos = v38.pos,
					part = v38.part,
					obj = v38.obj,
					dist = v41,
				}
			end
		end

		if v34 and v36 and ((v36 - v33)).Magnitude > 500 then
			local v41 = tbl14.recentWarps[v34.Name]
			local flag9 = v41 and v40 - v41.at < 15
			local v42 = huge
			local v43, v44, v45 = v31(tbl14.portalsC)
			local v46, v47, v48 = __cuongdz_forgprep(v43, v44, v45)

			while true do
				local v49 = table.pack(v46(v47, v48))
				v48 = v49[1]

				if not (v48 ~= nil) then
					break
				else
					local v50 = v49[2]
					local obj = v50.obj and tbl14.enteredPortals[v50.obj]
					local flag10 = v50.pos and not v50.isOwn
					local flag11 = flag10

					if flag10 then
						flag11 = not (v50.obj and tbl14.ownPortalObjs[v50.obj])
					end

					local flag12 = flag11

					if flag11 then
						flag12 = not (obj and v40 < obj)
					end

					if flag12 then
						local magnitude = ((v50.pos - v33)).Magnitude
						local flag13 = v50.focusPos ~= nil and ((v50.focusPos - v36)).Magnitude <= 900
						local flag14 = v50.focusPos ~= nil and ((v50.focusPos - v36)).Magnitude > 900
						local flag15 = flag9 and ((v50.pos - v41.prevPos)).Magnitude <= 450
						local flag16 = not flag14
						local v51 = flag16

						if flag16 then
							local flag17 = magnitude <= 450
							local flag18 = flag17

							if not flag17 then
								flag18 = flag13 and magnitude <= 800
							end

							local flag19 = flag18

							if not flag18 then
								flag19 = flag15 and magnitude <= 600
							end

							v51 = flag19
						end

						if not (not v51 or not (magnitude < v42)) then
							v42 = magnitude
							v39 = v50
						end
					end
				end
			end

			if v39 then
				return {
					kind = "C",
					pos = v39.pos,
					part = v39.part,
					obj = v39.obj,
					dist = v42,
				}
			end
		end

		return nil
	end

	local str15 = "MarkPortalEnterAttempt"

	getgenv()[str15] = function(arg259_1, arg259_2)
		local v33 = arg259_1
		local v34 = arg259_2
		local v35 = v30()
		tbl14.enterHoldUntil = v35 + (v33 or 0.35)
		tbl14.cooldownUntil = v35 + 0.9

		if v34 then
			tbl14.enteredPortals[v34] = v35 + 12
		end
	end

	local str16 = "IsHoldingPortalEntry"

	getgenv()[str16] = function()
		local enterHoldUntil = tbl14.enterHoldUntil
		return v30() < enterHoldUntil
	end

	local tbl15 = {
		LastTP = 0,
		LastCF = nil,
		ActiveConnection = nil,
		LastCall = 0,
		PortalWaitStart = nil,
		PortalCooldownUntil = 0,
	}

	local str17 = "_CuongdzHasGravityBoulder"

	getgenv()[str17] = function(arg261_1, arg261_2, arg261_3)
		local v33 = arg261_1
		local v34 = arg261_2
		local v35 = arg261_3
		if not v33 then
			return false
		end
		local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
		if worldOrigin and worldOrigin:FindFirstChild(v33.Name .. "_GravBoulder") then
			return true
		end
		local rockGravF = v34

		if v34 then
			rockGravF = v34:FindFirstChild("RockGravF") or v34:FindFirstChild("Rockholdthweggg")
		end

		if rockGravF then
			return true
		end

		if v35 then
			local inFlight = v35:FindFirstChild("InFlight")
			if inFlight and inFlight.Value == true then
				return true
			end
			local holding = v35:FindFirstChild("Holding")
			if holding and holding.Value == true then
				return true
			end
		end

		return false
	end

	local spawn_ = task.spawn

	table.insert(getgenv()._CuongdzExtraThreads, spawn_(function()
		local v33 = nil

		if getgenv()._CuongdzEnsureAllWeaponUI then
			getgenv()._CuongdzEnsureAllWeaponUI()
		end

		local function fn15()
			local playerGui = localPlayer2 and localPlayer2:FindFirstChild("PlayerGui")
			local main = playerGui and playerGui:FindFirstChild("Main")
			local skills = main and main:FindFirstChild("Skills")
			if not skills then
				return
			end

			if not skills:GetAttribute("_CuongdzGravFHooked") then
				skills:SetAttribute("_CuongdzGravFHooked", true)

				skills.DescendantAdded:Connect(function(arg264_1)
					local v34 = arg264_1

					if v34.Name == "Cooldown" and v34.Parent and v34.Parent.Name == "F" and v34.Parent.Parent and v34.Parent.Parent.Name == "Gravity-Gravity" then
						task.defer(fn15)
					end
				end)
			end

			local gravityGravity = skills:FindFirstChild("Gravity-Gravity")
			local f = gravityGravity and gravityGravity:FindFirstChild("F")
			local cooldown = f and f:FindFirstChild("Cooldown")

			if cooldown and cooldown:IsA("GuiObject") then
				local flag8 = getgenv().Config and getgenv().Config.GravityTP == true

				local function fn16(arg265_1)
					local v34 = arg265_1
					if not (getgenv().Config and getgenv().Config.GravityTP == true) then
						return
					end

					if v34 == cooldown and v34.Visible ~= false then
						v34.Visible = false
					end

					if v34.BackgroundTransparency ~= 1 then
						v34.BackgroundTransparency = 1
					end

					if not ((v34:IsA("TextLabel") or v34:IsA("TextButton")) and v34.TextTransparency ~= 1) then
						if (v34:IsA("ImageLabel") or v34:IsA("ImageButton")) and v34.ImageTransparency ~= 1 then
							v34.ImageTransparency = 1
						end
					else
						v34.TextTransparency = 1
					end
				end

				if not flag8 then
					if cooldown:GetAttribute("_CuongdzOrigBgTrans") ~= nil then
						cooldown.BackgroundTransparency = cooldown:GetAttribute("_CuongdzOrigBgTrans")
						cooldown:SetAttribute("_CuongdzOrigBgTrans", nil)
					end

					if cooldown:GetAttribute("_CuongdzOrigVisible") ~= nil then
						cooldown.Visible = cooldown:GetAttribute("_CuongdzOrigVisible")
						cooldown:SetAttribute("_CuongdzOrigVisible", nil)
					end
				else
					if cooldown:GetAttribute("_CuongdzOrigBgTrans") == nil then
						cooldown:SetAttribute("_CuongdzOrigBgTrans", cooldown.BackgroundTransparency)
					end

					if cooldown:GetAttribute("_CuongdzOrigVisible") == nil then
						cooldown:SetAttribute("_CuongdzOrigVisible", cooldown.Visible)
					end

					fn16(cooldown)
					local v34, v35, v36 = ipairs(cooldown:GetDescendants())
					local v37, v38, v39 = __cuongdz_forgprep(v34, v35, v36)

					while true do
						local v40 = table.pack(v37(v38, v39))
						v39 = v40[1]

						if not (v39 ~= nil) then
							break
						else
							local v41 = v40[2]

							if v41:IsA("GuiObject") then
								fn16(v41)
							end
						end
					end

					if not cooldown:GetAttribute("_CuongdzFMaskedHooked") then
						cooldown:SetAttribute("_CuongdzFMaskedHooked", true)

						cooldown:GetPropertyChangedSignal("BackgroundTransparency"):Connect(function()
							fn16(cooldown)
						end)

						cooldown:GetPropertyChangedSignal("Visible"):Connect(function()
							fn16(cooldown)
						end)
					end
				end
			end
		end

		fn15()

		local function fn16()
			local v34 = v27()
			local character = localPlayer2.Character
			local gravityGravity = character and character:FindFirstChild("Gravity-Gravity")
			local gravityGravity2 = gravityGravity

			if not gravityGravity then
				gravityGravity2 = localPlayer2:FindFirstChild("Backpack") and localPlayer2.Backpack:FindFirstChild("Gravity-Gravity")
			end

			local v35 = gravityGravity2
			local flag8 = false

			if v35 then
				local holding = v35:FindFirstChild("Holding")
				local inFlight = v35:FindFirstChild("InFlight")
				local flag9 = holding and holding.Value == true
				local flag10 = flag9

				if not flag9 then
					flag10 = inFlight and inFlight.Value == true
				end

				flag8 = flag10
			end

			local v36 = v34
			local str18 = "_CuongdzGravityBusyFlag"
			local flag9 = _G.IsGravityTPActive == true or flag8
			local flag10 = flag9

			if not flag9 then
				flag10 = v26() < (v34._CuongdzBlockTapUntil or 0)
			end

			v36[str18] = flag10

			if not _G.IsGravityTPActive and v34._CuongdzEnsureAllWeaponUI then
				v34._CuongdzEnsureAllWeaponUI()
			end

			fn15()
		end

		while v27()._CuongdzRunning and task.wait(0.25) do
			v23(fn16)
		end
	end))

	teleportTo = function(arg269_1)
		if getgenv()._CuongdzInfRangeActive then
			return
		end
		local character = localPlayer2.Character

		local tbl16 = {
			[1] = Enum.HumanoidStateType.FallingDown,
			[2] = Enum.HumanoidStateType.Ragdoll,
			[3] = Enum.HumanoidStateType.Physics,
			[4] = Enum.HumanoidStateType.Climbing,
			[5] = Enum.HumanoidStateType.GettingUp,
			[6] = Enum.HumanoidStateType.Freefall,
		}

		local obj = setmetatable({}, { __mode = "k" })
		getgenv()._CuongdzMoverConns = getgenv()._CuongdzMoverConns or {}

		local function fn15(arg270_1)
			local v33 = arg270_1
			if getgenv()._CuongdzInfRangeActive or _G.IsGravityTPActive then
				return
			end

			if not v33 or obj[v33] then
				return
			end

			if not v33:IsA("BodyPosition") then
				if v33:IsA("BodyVelocity") and v33.Name ~= "PortalHover" then
					obj[v33] = true

					if v33.MaxForce.Magnitude > 0 then
						v33.MaxForce = Vector3.zero
						v33.Velocity = Vector3.zero
					end

					table.insert(getgenv()._CuongdzMoverConns, v33:GetPropertyChangedSignal("MaxForce"):Connect(function()
						if getgenv()._CuongdzInfRangeActive or _G.IsGravityTPActive then
							return
						end

						if not getgenv()._CuongdzRunning or not getgenv().AutoAimbot or not v or flag2 or flag6 then
							return
						end

						if v33.MaxForce.Magnitude > 0 then
							v33.MaxForce = Vector3.zero
							v33.Velocity = Vector3.zero
						end
					end))
				end
			else
				obj[v33] = true

				if v33.MaxForce.Magnitude > 0 then
					v33.MaxForce = Vector3.zero
				end

				table.insert(getgenv()._CuongdzMoverConns, v33:GetPropertyChangedSignal("MaxForce"):Connect(function()
					if getgenv()._CuongdzInfRangeActive or _G.IsGravityTPActive then
						return
					end

					if not getgenv()._CuongdzRunning or not getgenv().AutoAimbot or not v or flag2 or flag6 then
						return
					end

					if v33.MaxForce.Magnitude > 0 then
						v33.MaxForce = Vector3.zero
					end
				end))
			end
		end

		local function fn16(arg273_1)
			local v33 = arg273_1
			if getgenv()._CuongdzInfRangeActive or _G.IsGravityTPActive or not v33 then
				return
			end

			if not obj[v33] then
				obj[v33] = true
				local childAdded = v33.ChildAdded
				local connect = childAdded.Connect
				table.insert(getgenv()._CuongdzMoverConns, connect(childAdded, fn15))
			end

			local v34, v35, v36 = ipairs(v33:GetChildren())
			local v37, v38, v39 = __cuongdz_forgprep(v34, v35, v36)

			while true do
				local v40 = table.pack(v37(v38, v39))
				v39 = v40[1]

				if not (v39 ~= nil) then
					break
				else
					local v41 = v40[2]
					fn15(v41)

					if not v41:IsA("BodyPosition") then
						if v41:IsA("BodyVelocity") and v41.Name ~= "PortalHover" then
							if v41.MaxForce.Magnitude > 0 then
								v41.MaxForce = Vector3.zero
							end

							if v41.Velocity.Magnitude > 0 then
								v41.Velocity = Vector3.zero
							end
						end
					else
						if v41.MaxForce.Magnitude > 0 then
							v41.MaxForce = Vector3.zero
						end

						v41.Position = v33.Position
					end
				end
			end
		end

		restoreStates = function(arg274_1)
			local v33 = arg274_1
			if not v33 then
				return
			end
			local humanoid = v33:FindFirstChild("Humanoid")
			local humanoidRootPart = v33:FindFirstChild("HumanoidRootPart")

			if humanoid then
				humanoid.PlatformStand = false
				local v34, v35, v36 = ipairs(tbl16)
				local v37, v38, v39 = __cuongdz_forgprep(v34, v35, v36)

				while true do
					local v40 = table.pack(v37(v38, v39))
					v39 = v40[1]

					if not (v39 ~= nil) then
						break
					else
						humanoid:SetStateEnabled(v40[2], true)
					end
				end
			end

			if humanoidRootPart and humanoidRootPart:FindFirstChild("TP_BodyGyro") then
				humanoidRootPart.TP_BodyGyro:Destroy()
			end
		end

		if not getgenv().AutoAimbot or not v or flag2 then
			v6 = nil
			v8 = nil
			flag6 = false
			tbl15.PortalWaitStart = nil
			_G.Cuongdz_LockTween = false
			_G.Cuongdz_LastBlingCF = nil
			_G.Cuongdz_LastLookPos = nil
			_G.Cuongdz_LastBlingTarget = nil
			restoreStates(character)
			DisableNoclip()

			if v9 then
				v9:Cancel()
				v9 = nil
			end

			if connection2 then
				connection2:Disconnect()
				connection2 = nil
				local str18 = "_CuongdzTPConn"
				getgenv()[str18] = nil
			end

			if getgenv()._CuongdzTPHeartbeatConn then
				pcall(function()
					getgenv()._CuongdzTPHeartbeatConn:Disconnect()
				end)

				local str18 = "_CuongdzTPHeartbeatConn"
				getgenv()[str18] = nil
			end

			return
		end

		if v6 ~= v then
			v8 = nil
			tbl15.PortalWaitStart = nil
			tbl15.PortalEquipStart = nil
			tbl15.GravityEquipStart = nil
			_G.Cuongdz_LockTween = false
			_G.Cuongdz_LastBlingCF = nil
			_G.Cuongdz_LastLookPos = nil
			_G.Cuongdz_LastBlingTarget = nil

			if v9 then
				v9:Cancel()
				v9 = nil
			end

			local str18 = "LastTweenTargetPos"
			getgenv()[str18] = nil
		end

		v6 = v

		if not connection2 then
			if getgenv()._CuongdzTPConn then
				pcall(function()
					getgenv()._CuongdzTPConn:Disconnect()
				end)

				local str18 = "_CuongdzTPConn"
				getgenv()[str18] = nil
			end

			if getgenv()._CuongdzTPHeartbeatConn then
				pcall(function()
					getgenv()._CuongdzTPHeartbeatConn:Disconnect()
				end)

				local str18 = "_CuongdzTPHeartbeatConn"
				getgenv()[str18] = nil
			end

			connection2 = RunService.Stepped:Connect(function(arg278_1, arg278_2)
				local pos = nil
				local str18 = nil
				local outPos = nil
				local vector_3 = nil
				local v33 = nil
				local v34 = nil
				if getgenv()._CuongdzInfRangeActive then
					return
				end
				local character2 = localPlayer2.Character

				if not getgenv()._CuongdzRunning or not getgenv().AutoAimbot or not v or flag2 then
					flag6 = false
					tbl15.PortalWaitStart = nil
					_G.Cuongdz_LastBlingCF = nil
					_G.Cuongdz_LastLookPos = nil
					restoreStates(character2)
					DisableNoclip()

					if v9 then
						v9:Cancel()
						v9 = nil
					end

					if connection2 then
						connection2:Disconnect()
						connection2 = nil
						local str19 = "_CuongdzTPConn"
						getgenv()[str19] = nil
					end

					if getgenv()._CuongdzTPHeartbeatConn then
						pcall(function()
							getgenv()._CuongdzTPHeartbeatConn:Disconnect()
						end)

						local str19 = "_CuongdzTPHeartbeatConn"
						getgenv()[str19] = nil
					end

					return
				end

				if flag6 then
					_G.Cuongdz_LockTween = false
					_G.Cuongdz_LastBlingCF = nil
					_G.Cuongdz_LastBlingTarget = nil

					if v9 then
						v9:Cancel()
						v9 = nil
					end

					return
				end

				local humanoidRootPart = character2 and character2:FindFirstChild("HumanoidRootPart")
				local humanoid = character2 and character2:FindFirstChild("Humanoid")

				if not humanoidRootPart or not humanoid or humanoid.Health <= 0 then
					_G.Cuongdz_LockTween = false
					_G.Cuongdz_LastBlingCF = nil
					_G.Cuongdz_LastLookPos = nil
					_G.Cuongdz_LastBlingTarget = nil
					DisableNoclip()

					if v9 then
						v9:Cancel()
						v9 = nil
					end

					return
				end

				if _G.IsGravityTPActive then
					if alignPosition then
						alignPosition.Enabled = false
					end

					if v9 then
						v9:Cancel()
						v9 = nil
					end

					if _G.GravityTPPhase == "HOVERING" then
						local v35 = getTargetCFrame(v)

						if v35 then
							local position2 = v35.Position
							local z = position2.Z
							local vector_4 = Vector3.new(position2.X, math.max(position2.Y + 375, getWaterSafeY()), z)
							local str19 = "_CuongdzOverrideAimPos"
							getgenv()[str19] = vector_4
							local gravityHoverBV = humanoidRootPart:FindFirstChild("GravityHoverBV")

							if not (gravityHoverBV and gravityHoverBV:IsA("BodyVelocity")) then
								local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity

								if assemblyLinearVelocity.Y < 0 then
									humanoidRootPart.AssemblyLinearVelocity = Vector3.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z)
								end
							else
								local n12 = vector_4 - humanoidRootPart.Position

								if not (n12.Magnitude > 6) then
									gravityHoverBV.Velocity = Vector3.zero
								else
									gravityHoverBV.Velocity = n12.Unit * math.clamp(n12.Magnitude * 6, 90, tonumber(getgenv().Config and getgenv().Config.TweenSpeed) or n)
								end
							end
						end
					end

					return
				end

				fn16(humanoidRootPart)

				if humanoid.Sit and humanoid.SeatPart == nil then
					flag6 = true

					if alignPosition then
						alignPosition.Enabled = false
					end

					task.spawn(function()
						pcall(function()
							task.wait(0.1)
							VirtualInputManager:SendKeyEvent(true, "Space", false, game)
							task.wait()
							VirtualInputManager:SendKeyEvent(false, "Space", false, game)
							task.wait(0.1)

							if humanoidRootPart and humanoidRootPart:FindFirstChild("EffectsSY") then
								humanoidRootPart.EffectsSY:Destroy()
							end

							if humanoid then
								humanoid.Sit = false
								humanoid.Jump = true
							end

							task.wait(0.1)

							if humanoidRootPart then
								humanoidRootPart.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 10, 0)
							end
						end)

						_G.Cuongdz_LastMovePos = nil
						_G.Cuongdz_LastMoveTick = tick()
						flag6 = false
					end)

					return
				end

				local v35 = getTargetCFrame(v)
				if not v35 then
					return
				end
				local yHightDistance = getgenv().Config and getgenv().Config.yHightDistance or 5

				if getgenv()._SafeJumped and getgenv().Config and getgenv().Config.SafeCoolDown and getgenv().Config.SafeCoolDown.Enabled then
					yHightDistance += getgenv().Config.SafeCoolDown.HightDistance or 500
				end

				local spinLock = getgenv().Config and getgenv().Config.SpinLock or "Body"
				local position2 = v35.Position

				if getgenv().TrackTargetPortalJump then
					getgenv().TrackTargetPortalJump(v, position2)
				end

				if spinLock == "Prediction" and getgenv().LatestPredictedPos then
					local x = position2.X
					local z = position2.Z
					local vector_4 = Vector3.new(getgenv().LatestPredictedPos.X - x, 0, getgenv().LatestPredictedPos.Z - z)

					if vector_4.Magnitude > 5.5 then
						vector_4 = vector_4.Unit * 5.5
					end

					position2 = Vector3.new(position2.X + vector_4.X, position2.Y, position2.Z + vector_4.Z)
				end

				local flag8 = humanoidRootPart:GetAttribute("PortaledToAnotherDimension") == true

				if not flag8 then
					if _G.Cuongdz_DimForcedSpecialDisable then
						_G.Cuongdz_DimForcedSpecialDisable = nil
						_G.DisableSpecialTP = false
					end
				else
					_G.DisableSpecialTP = true
					_G.Cuongdz_DimForcedSpecialDisable = true
				end

				local v36 = yHightDistance

				if _G.IsSkyHopping then
					v36 += tonumber(getgenv().Config and getgenv().Config.SkyHopHeight) or tonumber(_G.SkyHopHeight) or 2000
				end

				local cuongdzLastLookPos = position2 + Vector3.new(0, v36, 0)
				local v37 = getWaterSafeY()

				if cuongdzLastLookPos.Y < v37 then
					cuongdzLastLookPos = Vector3.new(cuongdzLastLookPos.X, v37, cuongdzLastLookPos.Z)
				end

				if position then
					if not (((humanoidRootPart.Position - position)).Magnitude <= 300) then
						position = nil
					else
						cuongdzLastLookPos += Vector3.new(0, 100, 0)
					end
				end

				local magnitude = ((humanoidRootPart.Position - cuongdzLastLookPos)).Magnitude
				v8 = nil
				flag6 = false

				if getgenv().IsHoldingPortalEntry and getgenv().IsHoldingPortalEntry() then
					if humanoid.PlatformStand then
						humanoid.PlatformStand = false
					end

					return
				end

				local v38, v39, v40 = ipairs(tbl16)
				local v41, v42, v43 = __cuongdz_forgprep(v38, v39, v40)

				while true do
					local v44 = table.pack(v41(v42, v43))
					v43 = v44[1]

					if not (v43 ~= nil) then
						break
					else
						humanoid:SetStateEnabled(v44[2], false)
					end
				end

				if not humanoid.PlatformStand then
					humanoid.PlatformStand = true
				end

				local tpBodyGyro = humanoidRootPart:FindFirstChild("TP_BodyGyro")

				if not tpBodyGyro then
					tpBodyGyro = Instance.new("BodyGyro")
					tpBodyGyro.Name = "TP_BodyGyro"
					tpBodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
					tpBodyGyro.P = 50000
					tpBodyGyro.D = 500
					tpBodyGyro.Parent = humanoidRootPart
				end

				if not cuongdzTargetAtt or not cuongdzTargetAtt.Parent then
					cuongdzTargetAtt = workspace.Terrain:FindFirstChild("CuongdzTargetAtt") or Instance.new("Attachment")
					cuongdzTargetAtt.Name = "CuongdzTargetAtt"
					cuongdzTargetAtt.Parent = workspace.Terrain
				end

				if not attachment or attachment.Parent ~= humanoidRootPart then
					if attachment then
						attachment:Destroy()
					end

					attachment = Instance.new("Attachment")
					attachment.Name = "CuongdzRootAtt"
					attachment.Parent = humanoidRootPart
				end

				if not alignPosition or alignPosition.Parent ~= humanoidRootPart then
					if alignPosition then
						alignPosition:Destroy()
					end

					alignPosition = Instance.new("AlignPosition")
					alignPosition.Name = "CuongdzAlign"
					alignPosition.Mode = Enum.PositionAlignmentMode.TwoAttachment
					alignPosition.Attachment0 = attachment
					alignPosition.Attachment1 = cuongdzTargetAtt
					alignPosition.MaxForce = 9e9
					local v44 = alignPosition
					local str19 = "MaxVelocity"
					local getOptimalTweenSpeed = getgenv().GetOptimalTweenSpeed and getgenv().GetOptimalTweenSpeed()
					local num = getOptimalTweenSpeed

					if not getOptimalTweenSpeed then
						num = tonumber(getgenv().Config and getgenv().Config.TweenSpeed)
					end

					v44[str19] = num or n
					alignPosition.Responsiveness = 200
					alignPosition.ApplyAtCenterOfMass = true
					alignPosition.Parent = humanoidRootPart
				end

				if not (flag8 and getgenv().GetPortalChaseAction) then
					if not flag8 and not _G.IsSkyHopping and not getgenv()._SafeJumped and getgenv().GetPortalChaseAction then
						local humanoidRootPart2 = v and v.Character and v.Character:FindFirstChild("HumanoidRootPart")
						local position3 = humanoidRootPart.Position
						local position4 = v35.Position
						local v44 = getgenv().GetPortalChaseAction(position3, v, humanoidRootPart2, position4, false)

						if v44 and v44.pos then
							if v44.dist <= (v44.kind == "V" and 18 or 14) then
								if getgenv().MarkPortalEnterAttempt then
									local obj2 = v44.obj
									getgenv().MarkPortalEnterAttempt(0.35, obj2)
								end

								alignPosition.Enabled = false

								if tpBodyGyro then
									tpBodyGyro.CFrame = humanoidRootPart.CFrame
								end

								humanoid.PlatformStand = false
								humanoid:ChangeState(Enum.HumanoidStateType.Running)
								humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
								humanoidRootPart.CFrame = CFrame.new(v44.pos + Vector3.new(0, 1.5, 0))

								if firetouchinterest and v44.part then
									pcall(firetouchinterest, humanoidRootPart, v44.part, 0)
									pcall(firetouchinterest, humanoidRootPart, v44.part, 1)
								end

								return
							end

							pos = v44.pos
						end
					end
				else
					local humanoidRootPart2 = v and v.Character and v.Character:FindFirstChild("HumanoidRootPart")
					local position3 = humanoidRootPart.Position
					local position4 = v35.Position
					local v44 = getgenv().GetPortalChaseAction(position3, v, humanoidRootPart2, position4, true)

					if v44 and v44.kind == "V_EXIT" and v44.pos then
						pos = v44.pos

						if v44.dist <= 18 and v44.part and firetouchinterest then
							local now3 = tick()

							if now3 - (tbl15.LastVExitTouch or 0) >= 0.4 then
								tbl15.LastVExitTouch = now3
								pcall(firetouchinterest, humanoidRootPart, v44.part, 0)
								pcall(firetouchinterest, humanoidRootPart, v44.part, 1)
							end
						end
					end
				end

				if not pos and not _G.DisableSpecialTP and not _G.IsSkyHopping and not getgenv()._SafeJumped and game.PlaceId ~= 122478697296975 then
					local cframe = CFrame.new(28609.392578125, 14896.533203125, 106.42165374755859)

					if game.PlaceId == getgenv().CheckPlaceId and ((cuongdzLastLookPos - cframe.Position)).Magnitude > 3000 and ((cframe.Position - humanoidRootPart.Position)).Magnitude <= 3000 then
						if ((cframe.Position - humanoidRootPart.Position)).Magnitude < 8 then
							flag6 = true
							alignPosition.Enabled = false

							task.spawn(function()
								pcall(function()
									game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Check")
									game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "TeleportBack")
								end)

								_G.Cuongdz_LastMovePos = nil
								_G.Cuongdz_LastMoveTick = tick()
								task.wait(0.1)
								flag6 = false
							end)

							return
						end

						pos = cframe.Position
					end

					local flag9 = not pos and not _G.IsGravityTPActive and getgenv().Config and getgenv().Config.GravityTP == true and magnitude > 2000
					local flag10 = flag9

					if flag9 then
						flag10 = tick() >= (tbl15.GravityTPCooldownUntil or 0)
					end

					if flag10 then
						local gravityGravity = localPlayer2.Character and localPlayer2.Character:FindFirstChild("Gravity-Gravity")
						local gravityGravity2 = gravityGravity

						if not gravityGravity then
							gravityGravity2 = localPlayer2:FindFirstChild("Backpack") and localPlayer2.Backpack:FindFirstChild("Gravity-Gravity")
						end

						local v44 = gravityGravity2
						local flag11 = v44

						if v44 then
							flag11 = not v44:FindFirstChild("Level") or v44.Level.Value >= 35
						end

						if flag11 then
							local main = localPlayer2:FindFirstChild("PlayerGui") and localPlayer2.PlayerGui:FindFirstChild("Main")
							local skills = main and main:FindFirstChild("Skills")
							local gravityGravity3 = skills and skills:FindFirstChild("Gravity-Gravity")
							local f = gravityGravity3 and gravityGravity3:FindFirstChild("F")

							if not f or not f:IsA("Frame") then
								local str19 = "_CuongdzPreloadingGravityUI"
								getgenv()[str19] = true
								alignPosition.Enabled = false

								if v9 then
									v9:Cancel()
									v9 = nil
								end

								restoreStates(character2)
								humanoid:ChangeState(Enum.HumanoidStateType.Running)
								humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
								humanoidRootPart.AssemblyAngularVelocity = Vector3.zero

								if v44.Parent ~= character2 then
									humanoid:EquipTool(v44)
								end

								return
							end

							local str19 = "_CuongdzPreloadingGravityUI"
							getgenv()[str19] = false
							tbl15.GravityEquipStart = nil
							local title = f and f:FindFirstChild("Title")
							local cooldown = f and f:FindFirstChild("Cooldown")
							local flag12 = f ~= nil
							local flag13 = flag12

							if flag12 then
								flag13 = not title or title.TextColor3 == Color3.new(1, 1, 1)
							end

							if flag13 and (cooldown and cooldown.AbsoluteSize.X <= 0) then
								_G.IsGravityTPActive = true
								_G.GravityTPPhase = "HOLDING"
								alignPosition.Enabled = false

								if v9 then
									v9:Cancel()
									v9 = nil
								end

								restoreStates(character2)
								humanoid:ChangeState(Enum.HumanoidStateType.Running)
								humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
								humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
								local v45 = position2
								local v46 = v

								task.spawn(function()
									pcall(function()
										local gravityHoverBV = nil

										local function fn17()
											local v47 = v and getTargetCFrame(v)
											return v47 and v47.Position or v45
										end

										local function fn18(arg287_1, arg287_2)
											local v47 = arg287_1
											local v48 = arg287_2
											local mousePos = v47 and v47:FindFirstChild("MousePos")

											if mousePos then
												if not mousePos:IsA("Vector3Value") then
													if mousePos:IsA("CFrameValue") then
														mousePos.Value = CFrame.new(v48)
													end
												else
													mousePos.Value = v48
												end
											end
										end

										local character3 = localPlayer2.Character
										local humanoidRootPart2 = character3 and character3:FindFirstChild("HumanoidRootPart")
										local humanoid2 = character3 and character3:FindFirstChildOfClass("Humanoid")
										if not character3 or not humanoidRootPart2 or not humanoid2 or humanoid2.Health <= 0 then
											return
										end

										if v44.Parent ~= character3 then
											humanoid2:EquipTool(v44)
											task.wait(0.05)
										end

										restoreStates(character3)
										humanoid2:ChangeState(Enum.HumanoidStateType.Running)
										local v47 = fn17()
										local vector_4 = Vector3.new(v47.X, v47.Y + 375, v47.Z)
										local str20 = "_CuongdzOverrideAimPos"
										getgenv()[str20] = vector_4
										fn18(v44, vector_4)

										local function fn19()
											local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
											if worldOrigin and worldOrigin:FindFirstChild(character3.Name .. "_GravBoulder") then
												return true
											end
											local rockGravF = humanoidRootPart2

											if humanoidRootPart2 then
												rockGravF = humanoidRootPart2:FindFirstChild("RockGravF") or humanoidRootPart2:FindFirstChild("Rockholdthweggg")
											end

											if rockGravF then
												return true
											end
											local inFlight = v44 and v44:FindFirstChild("InFlight")
											if not (inFlight and inFlight.Value == true) then
												return false
											end
											return true
										end

										local function fn20(arg289_1)
											local v48 = arg289_1

											pcall(function()
												local RunService2 = game:GetService("RunService")
												local currentCamera = workspace.CurrentCamera

												if not (v48 and flag) then
													pcall(function()
														RunService2:UnbindFromRenderStep("_CuongdzGravitySkyCam")
													end)

													if currentCamera then
														if getgenv()._CuongdzSavedCamCF ~= nil then
															currentCamera.CFrame = getgenv()._CuongdzSavedCamCF
														end

														currentCamera.CameraType = getgenv()._CuongdzSavedCamType or Enum.CameraType.Custom
														local character4 = localPlayer2 and localPlayer2.Character
														local humanoid3 = character4 and character4:FindFirstChildOfClass("Humanoid")

														if humanoid3 then
															currentCamera.CameraSubject = humanoid3
														end
													end

													local str21 = "_CuongdzSavedCamType"
													getgenv()[str21] = nil
													local str22 = "_CuongdzSavedCamCF"
													getgenv()[str22] = nil
												else
													if currentCamera then
														if getgenv()._CuongdzSavedCamType == nil then
															local str21 = "_CuongdzSavedCamType"
															local cameraType = currentCamera.CameraType
															getgenv()[str21] = cameraType
														end

														if getgenv()._CuongdzSavedCamCF == nil then
															local str21 = "_CuongdzSavedCamCF"
															local cFrame = currentCamera.CFrame
															getgenv()[str21] = cFrame
														end
													end

													pcall(function()
														RunService2:UnbindFromRenderStep("_CuongdzGravitySkyCam")
													end)

													RunService2:BindToRenderStep("_CuongdzGravitySkyCam", Enum.RenderPriority.Camera.Value + 10, function()
														local currentCamera2 = workspace.CurrentCamera

														if currentCamera2 then
															currentCamera2.CameraType = Enum.CameraType.Scriptable
															local rotation = getgenv()._CuongdzSavedCamCF and getgenv()._CuongdzSavedCamCF.Rotation or CFrame.identity
															local position3 = currentCamera2.CFrame.Position
															currentCamera2.CFrame = CFrame.new(position3.X, 99999999, position3.Z) * rotation
														end
													end)
												end
											end)
										end

										local str21 = "_CuongdzGravityBusyFlag"
										getgenv()[str21] = true
										local str22 = "_CuongdzBlockTapUntil"
										getgenv()[str22] = tick() + 2.5
										fn20(true)
										local v48 = humanoid2:FindFirstChild("") or humanoid2:WaitForChild("", 1)
										if not v48 or not v48:IsA("RemoteFunction") then
											return
										end
										local vector_5 = Vector3.zero
										v48:InvokeServer("F", true, CFrame.new(vector_4), vector_5, true)
										local now3 = tick()

										while tick() - now3 < 2.5 do
											if not (not getgenv()._CuongdzRunning or not getgenv().AutoAimbot or v ~= v46 or not v or flag2 or _G.IsSkyHopping) and not fn19() then
												local str23 = "_CuongdzBlockTapUntil"
												getgenv()[str23] = tick() + 1.5
												local v49 = fn17()
												local vector_6 = Vector3.new(v49.X, v49.Y + 375, v49.Z)
												local str24 = "_CuongdzOverrideAimPos"
												getgenv()[str24] = vector_6
												fn18(v44, vector_6)
												task.wait()
												continue
											end

											break
										end

										if not getgenv()._CuongdzRunning or not getgenv().AutoAimbot or v ~= v46 or not v or flag2 or _G.IsSkyHopping then
											return
										end
										_G.GravityTPPhase = "HOVERING"

										if humanoidRootPart2 and humanoidRootPart2.Parent then
											humanoidRootPart2.AssemblyLinearVelocity = Vector3.zero
											humanoidRootPart2.AssemblyAngularVelocity = Vector3.zero
											gravityHoverBV = humanoidRootPart2:FindFirstChild("GravityHoverBV") or Instance.new("BodyVelocity")
											gravityHoverBV.Name = "GravityHoverBV"
											gravityHoverBV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
											gravityHoverBV.Velocity = Vector3.zero
											gravityHoverBV.Parent = humanoidRootPart2
										end

										local now4 = tick()
										local exitTo2 = nil

										while true do
											if not (tick() - now4 < 0.35) then
												exitTo2 = 1
												break
											else
												if not (not getgenv()._CuongdzRunning or not getgenv().AutoAimbot or v ~= v46 or not v or flag2 or _G.IsSkyHopping) then
													if not (cooldown and cooldown.Parent and cooldown.AbsoluteSize.X > 0) then
														task.wait(0.03)
														continue
													else
														exitTo2 = 1
														break
													end
												end

												break
											end
										end

										if exitTo2 ~= 1 then
											return
										end
										local now5 = tick()
										local exitTo = nil

										while true do
											if not (tick() - now5 < 6) then
												exitTo = 1
												break
											else
												if not (not getgenv()._CuongdzRunning or not getgenv().AutoAimbot or v ~= v46 or not v or flag2 or _G.IsSkyHopping) then
													if not (not cooldown or not cooldown.Parent or cooldown.AbsoluteSize.X <= 0) then
														task.wait(0.03)
														continue
													else
														exitTo = 1
														break
													end
												end

												break
											end
										end

										if exitTo ~= 1 then
											return
										end

										if gravityHoverBV and gravityHoverBV.Parent then
											gravityHoverBV:Destroy()
										end

										local str23 = "_CuongdzOverrideAimPos"
										getgenv()[str23] = nil
										local character4 = localPlayer2.Character
										local humanoidRootPart3 = character4 and character4:FindFirstChild("HumanoidRootPart")
										local humanoid3 = character4 and character4:FindFirstChildOfClass("Humanoid")
										local gravityGravity4 = character4 and character4:FindFirstChild("Gravity-Gravity")
										local gravityGravity5 = gravityGravity4

										if not gravityGravity4 then
											gravityGravity5 = localPlayer2:FindFirstChild("Backpack") and localPlayer2.Backpack:FindFirstChild("Gravity-Gravity")
										end

										local v49 = gravityGravity5

										if character4 and humanoidRootPart3 and humanoid3 and humanoid3.Health > 0 and v49 then
											if v49.Parent ~= character4 then
												humanoid3:EquipTool(v49)
												task.wait(0.05)
											end

											local v50 = fn17()
											fn18(v49, v50)
											local str24 = "_CuongdzBlockTapUntil"
											getgenv()[str24] = tick() + 1.2

											if not getgenv()._CuongdzHasGravityBoulder(character4, humanoidRootPart3, v49) then
												virtualInputManager:SendKeyEvent(true, "F", false, humanoidRootPart3)
												task.wait(0.08)
												virtualInputManager:SendKeyEvent(false, "F", false, humanoidRootPart3)
												task.wait(0.1)
											else
												virtualInputManager:SendKeyEvent(true, "F", false, humanoidRootPart3)
												task.wait(0.08)
												virtualInputManager:SendKeyEvent(false, "F", false, humanoidRootPart3)
												local now6 = tick()

												while tick() - now6 < 0.5 and getgenv()._CuongdzHasGravityBoulder(character4, humanoidRootPart3, v49) do
													task.wait(0.05)
												end

												local v51 = getgenv()._CuongdzHasGravityBoulder(character4, humanoidRootPart3, v49)
												local flag14 = v51

												if v51 then
													flag14 = not cooldown or cooldown.AbsoluteSize.X <= 0
												end

												if flag14 then
													local str25 = "_CuongdzBlockTapUntil"
													getgenv()[str25] = tick() + 0.8
													virtualInputManager:SendKeyEvent(true, "F", false, humanoidRootPart3)
													task.wait(0.08)
													virtualInputManager:SendKeyEvent(false, "F", false, humanoidRootPart3)
													task.wait(0.12)
												end
											end

											fn20(false)
											local v51 = fn17()
											local n12 = math.max(v51.Y + (getgenv().Config and getgenv().Config.yHightDistance or 5), getWaterSafeY())

											if humanoidRootPart3 and humanoidRootPart3.Parent then
												humanoidRootPart3.CFrame = CFrame.new(humanoidRootPart3.Position.X, n12, humanoidRootPart3.Position.Z)
												humanoidRootPart3.AssemblyLinearVelocity = Vector3.zero
												humanoidRootPart3.AssemblyAngularVelocity = Vector3.zero
												_G.Cuongdz_LastBlingCF = humanoidRootPart3.CFrame
												_G.Cuongdz_LastLookPos = Vector3.new(v51.X, n12, v51.Z)
											end
										end
									end)

									pcall(function()
										local character3 = localPlayer2.Character
										local humanoidRootPart2 = character3 and character3:FindFirstChild("HumanoidRootPart")
										local gravityHoverBV = humanoidRootPart2 and humanoidRootPart2:FindFirstChild("GravityHoverBV")

										if gravityHoverBV then
											gravityHoverBV:Destroy()
										end
									end)

									pcall(function()
										virtualInputManager:SendKeyEvent(false, "F", false, game)
									end)

									pcall(function()
										pcall(function()
											game:GetService("RunService"):UnbindFromRenderStep("_CuongdzGravitySkyCam")
										end)

										local currentCamera = workspace.CurrentCamera

										if currentCamera then
											if getgenv()._CuongdzSavedCamCF ~= nil then
												currentCamera.CFrame = getgenv()._CuongdzSavedCamCF
											end

											if getgenv()._CuongdzSavedCamType ~= nil then
												currentCamera.CameraType = getgenv()._CuongdzSavedCamType
												local character3 = localPlayer2 and localPlayer2.Character
												local humanoid2 = character3 and character3:FindFirstChildOfClass("Humanoid")

												if humanoid2 then
													currentCamera.CameraSubject = humanoid2
												end
											end
										end

										local str20 = "_CuongdzSavedCamType"
										getgenv()[str20] = nil
										local str21 = "_CuongdzSavedCamCF"
										getgenv()[str21] = nil
									end)

									local str20 = "_CuongdzOverrideAimPos"
									getgenv()[str20] = nil
									local str21 = "_CuongdzBlockTapUntil"
									getgenv()[str21] = 0
									local str22 = "_CuongdzGravityBusyFlag"
									getgenv()[str22] = false
									_G.GravityTPPhase = nil
									_G.IsGravityTPActive = false
									tbl15.GravityTPCooldownUntil = tick() + 1
									_G.Cuongdz_LastMovePos = nil
									_G.Cuongdz_LastMoveTick = tick()
								end)

								return
							end
						end
					end

					if not pos and getgenv().Config and getgenv().Config.UsePortalTP == true and magnitude >= 3000 then
						local attribute = workspace:GetAttribute("MAP") or "Sea" .. tostring(n8)
						local huge2 = math.huge
						local vector_4 = Vector3.new(11538.599609375, -2154.7021484375, 9827.3125)
						local v44, v45, v46 = pairs(tbl12[attribute] or {})
						local v47, v48, v49 = __cuongdz_forgprep(v44, v45, v46)

						while true do
							local v50 = table.pack(v47(v48, v49))
							v49 = v50[1]

							if not (v49 ~= nil) then
								break
							else
								local v51 = v50[1]
								local v52 = v50[2]
								local magnitude2 = ((cuongdzLastLookPos - v52)).Magnitude

								if magnitude2 <= 3000 and magnitude2 < huge2 and ((humanoidRootPart.Position - v52)).Magnitude > 500 and magnitude2 + 300 < magnitude then
									huge2 = magnitude2
									str18 = v51
								end
							end
						end

						if not str18 and game.PlaceId == getgenv().CheckPlaceId and ((cuongdzLastLookPos - vector_4)).Magnitude <= 3000 and ((vector_4 - humanoidRootPart.Position)).Magnitude > 3000 and tbl12[attribute] and tbl12[attribute]["Tiki Outpost"] and ((humanoidRootPart.Position - tbl12[attribute]["Tiki Outpost"])).Magnitude > 2500 then
							str18 = "Tiki Outpost"
						end

						if str18 then
							local portalPortal = v29.Character and v29.Character:FindFirstChild("Portal-Portal")
							local portalPortal2 = portalPortal

							if not portalPortal then
								portalPortal2 = v29:FindFirstChild("Backpack") and v29.Backpack:FindFirstChild("Portal-Portal")
							end

							local v50 = portalPortal2

							if v50 and v50:FindFirstChild("Level") and v50.Level.Value > 200 then
								local main = v29:FindFirstChild("PlayerGui") and v29.PlayerGui:FindFirstChild("Main")
								local skills = main and main:FindFirstChild("Skills")
								local portalPortal3 = skills and skills:FindFirstChild("Portal-Portal")
								local c = portalPortal3 and portalPortal3:FindFirstChild("C")
								local flag11 = not c or not c:IsA("Frame")
								local flag12 = flag11

								if flag11 then
									flag12 = tick() - (tbl15.PortalEquipStart or 0) < 1.5
								end

								if flag12 then
									tbl15.PortalEquipStart = tbl15.PortalEquipStart or tick()
									alignPosition.Enabled = false

									if v9 then
										v9:Cancel()
										v9 = nil
									end

									restoreStates(character2)
									humanoid:ChangeState(Enum.HumanoidStateType.Running)
									humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
									humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
									humanoid:EquipTool(v50)
									return
								end

								tbl15.PortalEquipStart = nil

								if isPortalWorldWarpReady() then
									flag6 = true
									alignPosition.Enabled = false

									if v9 then
										v9:Cancel()
										v9 = nil
									end

									restoreStates(character2)
									humanoid:ChangeState(Enum.HumanoidStateType.Running)
									humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
									humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
									local position3 = humanoidRootPart.Position
									local portalHover = humanoidRootPart:FindFirstChild("PortalHover") or Instance.new("BodyVelocity")
									portalHover.Name = "PortalHover"
									portalHover.MaxForce = Vector3.new(9e9, 9e9, 9e9)
									portalHover.Velocity = Vector3.new(0, 0.1, 0)
									portalHover.Parent = humanoidRootPart

									task.spawn(function()
										pcall(function()
											if getgenv().MarkOwnPortalCStart then
												getgenv().MarkOwnPortalCStart(position3)
											end

											if not activatePortalWorldWarp(str18) then
												if portalHover then
													portalHover:Destroy()
												end
											else
												local now3 = tick()
												local flag13 = false
												local character3 = v29.Character
												local humanoidRootPart2 = character3 and character3:FindFirstChild("HumanoidRootPart")

												if humanoidRootPart2 then
													position3 = humanoidRootPart2.Position
													humanoidRootPart2.AssemblyLinearVelocity = Vector3.zero
													humanoidRootPart2.AssemblyAngularVelocity = Vector3.zero
												end

												while true do
													task.wait(0.1)
													local character4 = v29.Character
													local humanoidRootPart3 = character4 and character4:FindFirstChild("HumanoidRootPart")
													local humanoid2 = character4 and character4:FindFirstChildOfClass("Humanoid")

													if alignPosition then
														alignPosition.Enabled = false
													end

													if humanoid2 and humanoid2.PlatformStand then
														restoreStates(character4)
														humanoid2:ChangeState(Enum.HumanoidStateType.Running)
													end

													if humanoidRootPart3 then
														if portalHover.Parent ~= humanoidRootPart3 then
															portalHover.Parent = humanoidRootPart3
														end

														humanoidRootPart3.AssemblyLinearVelocity = Vector3.new(0, 0.1, 0)
														humanoidRootPart3.AssemblyAngularVelocity = Vector3.zero
														local magnitude2 = ((humanoidRootPart3.Position - position3)).Magnitude

														if magnitude2 > 500 then
															flag13 = true
															position = humanoidRootPart3.Position

															if getgenv().MarkOwnPortalCEnd then
																getgenv().MarkOwnPortalCEnd(position)
															end

															break
														end

														if magnitude2 > 4 then
															humanoidRootPart3.CFrame = CFrame.new(position3)
														end
													end

													if not (tick() - now3 > 10 or not getgenv().AutoAimbot or not v or flag2) then
														continue
													end
													break
												end

												if portalHover then
													portalHover:Destroy()
												end

												if flag13 and position then
													local character4 = v29.Character
													local humanoidRootPart3 = character4 and character4:FindFirstChild("HumanoidRootPart")

													if humanoidRootPart3 then
														humanoidRootPart3.CFrame = CFrame.new(position + Vector3.new(0, 100, 0))
														humanoidRootPart3.AssemblyLinearVelocity = Vector3.zero
														humanoidRootPart3.AssemblyAngularVelocity = Vector3.zero
													end
												end
											end
										end)

										if portalHover and portalHover.Parent then
											portalHover:Destroy()
										end

										_G.Cuongdz_LastMovePos = nil
										_G.Cuongdz_LastMoveTick = tick()
										flag6 = false
									end)

									return
								end
							end
						end
					end

					local vector_4 = Vector3.new(11538.599609375, -2154.7021484375, 9827.3125)

					if not (not pos and game.PlaceId == getgenv().CheckPlaceId and ((cuongdzLastLookPos - vector_4)).Magnitude <= 3000 and ((vector_4 - humanoidRootPart.Position)).Magnitude > 3000) then
						if not pos and game.PlaceId == getgenv().CheckPlaceId and ((cuongdzLastLookPos - vector_4)).Magnitude > 3000 and ((vector_4 - humanoidRootPart.Position)).Magnitude <= 3000 then
							local vector_5 = Vector3.new(11427.9189, -2156.36401, 9726.24023)

							if ((vector_5 - humanoidRootPart.Position)).Magnitude < 8 then
								flag6 = true
								alignPosition.Enabled = false

								task.spawn(function()
									pcall(function()
										game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/SubmarineTransportation"):InvokeServer(unpack({ [1] = "GetAvailableLocations" }))
										game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/SubmarineTransportation"):InvokeServer(unpack({ [1] = "InitiateTeleport", [2] = "Tiki Outpost" }))
									end)

									_G.Cuongdz_LastMovePos = nil
									_G.Cuongdz_LastMoveTick = tick()
									task.wait(0.1)
									flag6 = false
								end)

								return
							end

							pos = vector_5
						end
					else
						local vector_5 = Vector3.new(-16269.4082, 23.9799957, 1371.66235)

						if ((vector_5 - humanoidRootPart.Position)).Magnitude < 8 then
							flag6 = true
							alignPosition.Enabled = false

							task.spawn(function()
								pcall(function()
									game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/SubmarineWorkerSpeak"):InvokeServer(unpack({ [1] = "TravelToSubmergedIsland" }))
									game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ [1] = "SetLastSpawnPoint", [2] = "SubmergedIsland" }))
								end)

								_G.Cuongdz_LastMovePos = nil
								_G.Cuongdz_LastMoveTick = tick()
								task.wait(0.1)
								flag6 = false
							end)

							return
						end

						pos = vector_5
					end

					local flag11 = not pos
					local flag12 = flag11

					if flag11 then
						flag12 = tick() >= (tbl15.PortalCooldownUntil or 0)
					end

					if flag12 then
						local flag13 = false
						local tbl17 = {}
						local v44 = tbl11.sea3()
						local v45 = tbl11.sea2()
						local v46 = tbl11.sea1()

						if not v44 then
							if not v45 then
								if v46 then
									local n32 = tbl13["3"] or Vector3.new(61163.8515625, 11.759522438049316, 1819.7841796875)
									local n42 = tbl13["4"] or Vector3.new(3876.280517578125, 35.10614013671875, -1939.3201904296875)

									if not (((cuongdzLastLookPos - n32)).Magnitude <= 3000 and ((humanoidRootPart.Position - n32)).Magnitude > 3000) then
										if ((humanoidRootPart.Position - n32)).Magnitude <= 3000 and ((cuongdzLastLookPos - n32)).Magnitude > 3000 then
											outPos = n42
											vector_3 = n32
										end
									else
										outPos = n32
										vector_3 = n42
									end

									if not outPos and tbl13["1"] and tbl13["2"] then
										local n1 = tbl13["1"]
										local n22 = tbl13["2"]
										local n12 = ((humanoidRootPart.Position - n22)).Magnitude + ((cuongdzLastLookPos - n1)).Magnitude
										local n13 = ((humanoidRootPart.Position - n1)).Magnitude + ((cuongdzLastLookPos - n22)).Magnitude

										if not (((cuongdzLastLookPos - n1)).Magnitude <= 3000 and ((humanoidRootPart.Position - n1)).Magnitude > 3000 and n12 + 300 < magnitude) then
											if ((humanoidRootPart.Position - n1)).Magnitude <= 3000 and ((cuongdzLastLookPos - n1)).Magnitude > 3000 and n13 + 300 < magnitude then
												outPos = n22
												vector_3 = n1
											end
										else
											outPos = n1
											vector_3 = n22
										end
									end
								end
							else
								local n122 = tbl13["122"] or Vector3.new(923.21252441406, 126.9760055542, 32852.83203125)
								local n3032 = tbl13["3032"] or Vector3.new(-6508.5581054688, 89.034996032715, -132.83953857422)

								if not (((cuongdzLastLookPos - n122)).Magnitude <= 3000 and ((humanoidRootPart.Position - n122)).Magnitude > 3000) then
									if ((humanoidRootPart.Position - n122)).Magnitude <= 3000 and ((cuongdzLastLookPos - n122)).Magnitude > 3000 then
										outPos = n3032
										vector_3 = n122
									end
								else
									outPos = n122
									vector_3 = n3032
								end

								if not outPos and tbl13.Flamingo and tbl13.Mansion then
									local flamingo = tbl13.Flamingo
									local mansion = tbl13.Mansion

									if not (((cuongdzLastLookPos - flamingo)).Magnitude <= 350 and ((humanoidRootPart.Position - flamingo)).Magnitude > 350) then
										if ((humanoidRootPart.Position - flamingo)).Magnitude <= 350 and ((cuongdzLastLookPos - flamingo)).Magnitude > 350 then
											outPos = mansion
											vector_3 = flamingo
										end
									else
										outPos = flamingo
										vector_3 = mansion
									end
								end
							end
						else
							local Moonstone = hasItemInInv("Moonstone") or hasItemInInv("Fire Feather")
							local flag14 = hasItemInInv("Valkyrie Helm") or tbl13.Mansion ~= nil

							if Moonstone then
								table.insert(tbl17, {
									inPos = Vector3.new(-16799.6133, 60.2188, 291.0858),
									outPos = Vector3.new(-5096.6279, 316.7466, -3178.3997),
								})

								table.insert(tbl17, {
									inPos = Vector3.new(-5096.6279, 316.7466, -3178.3997),
									outPos = Vector3.new(-16799.6133, 60.2188, 291.0858),
								})
							end

							if flag14 then
								table.insert(tbl17, {
									inPos = Vector3.new(-5060.4116, 316.7466, -3193.2249),
									outPos = Vector3.new(-12463.6025, 376.5716, -7566.083),
								})

								table.insert(tbl17, {
									inPos = Vector3.new(-12463.6025, 376.5716, -7566.083),
									outPos = Vector3.new(-5060.4116, 316.7466, -3193.2249),
								})

								table.insert(tbl17, {
									inPos = Vector3.new(-5027.0303, 316.7466, -3206.7036),
									outPos = Vector3.new(5650.9478, 1015.5189, -350.3792),
								})

								table.insert(tbl17, {
									inPos = Vector3.new(5650.9478, 1015.5189, -350.3792),
									outPos = Vector3.new(-5027.0303, 316.7466, -3206.7036),
								})
							end

							local templeClock = tbl13["Temple Clock"] or Vector3.new(28282.5703125, 14896.8505859375, 105.10427093505859)

							if ((cuongdzLastLookPos - templeClock)).Magnitude <= 3000 and ((humanoidRootPart.Position - templeClock)).Magnitude > 3000 then
								outPos = templeClock
								vector_3 = Vector3.new(3032.780029296875, 2280.85107421875, -7325.47802734375)
								flag13 = true
							end
						end

						if not outPos and #tbl17 > 0 then
							local v47, v48, v49 = ipairs(tbl17)
							local v50, v51, v52 = __cuongdz_forgprep(v47, v48, v49)

							while true do
								local v53 = table.pack(v50(v51, v52))
								v52 = v53[1]

								if not (v52 ~= nil) then
									break
								else
									local v54 = v53[2]
									local n12 = ((humanoidRootPart.Position - v54.inPos)).Magnitude + ((cuongdzLastLookPos - v54.outPos)).Magnitude

									if not v34 or n12 < v34 then
										v34 = n12
										v33 = v54
									end
								end
							end

							if v33 and v34 + 200 < magnitude then
								outPos = v33.outPos
								vector_3 = v33.inPos
							end
						end

						if outPos and vector_3 then
							if not (((humanoidRootPart.Position - vector_3)).Magnitude > 8) then
								flag6 = true
								alignPosition.Enabled = false

								if v9 then
									v9:Cancel()
									v9 = nil
								end

								restoreStates(character2)
								humanoid:ChangeState(Enum.HumanoidStateType.Running)
								humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
								humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
								humanoidRootPart.CFrame = CFrame.new(vector_3)
								local portalHover = humanoidRootPart:FindFirstChild("PortalHover") or Instance.new("BodyVelocity")
								portalHover.Name = "PortalHover"
								portalHover.MaxForce = Vector3.new(9e9, 9e9, 9e9)
								portalHover.Velocity = Vector3.new(0, 0.1, 0)
								portalHover.Parent = humanoidRootPart

								task.spawn(function()
									local flag14 = false
									local now3 = tick()

									pcall(function()
										while true do
											if flag13 then
												fn4()
												game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Teleport")
											end

											markPlayerTeleporting()
											game.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", outPos)
											task.wait(0.1)
											local character3 = v29.Character
											local humanoidRootPart2 = character3 and character3:FindFirstChild("HumanoidRootPart")
											local humanoid2 = character3 and character3:FindFirstChildOfClass("Humanoid")

											if alignPosition then
												alignPosition.Enabled = false
											end

											if humanoid2 and humanoid2.PlatformStand then
												restoreStates(character3)
												humanoid2:ChangeState(Enum.HumanoidStateType.Running)
											end

											if humanoidRootPart2 then
												if portalHover.Parent ~= humanoidRootPart2 then
													portalHover.Parent = humanoidRootPart2
												end

												humanoidRootPart2.AssemblyLinearVelocity = Vector3.new(0, 0.1, 0)
												humanoidRootPart2.AssemblyAngularVelocity = Vector3.zero
												local magnitude2 = ((humanoidRootPart2.Position - vector_3)).Magnitude
												if magnitude2 > 500 then
													flag14 = true
													break
												end

												if magnitude2 > 5 then
													humanoidRootPart2.CFrame = CFrame.new(vector_3)
												end
											end

											if not (tick() - now3 > 2.5 or not getgenv().AutoAimbot or not v or flag2) then
												continue
											end
											break
										end
									end)

									if portalHover and portalHover.Parent then
										portalHover:Destroy()
									end

									if not flag14 then
										tbl15.PortalCooldownUntil = tick() + 10
									end

									tbl15.PortalWaitStart = nil
									_G.Cuongdz_LastMovePos = nil
									_G.Cuongdz_LastMoveTick = tick()
									flag6 = false
								end)

								return
							end

							tbl15.PortalWaitStart = nil
							pos = vector_3
						end
					end

					if not pos then
						local v44 = findNearestLocationPart
						local position3 = humanoidRootPart.Position
						local v45 = findContainingLocationPart(humanoidRootPart.Position)
						local v46 = findContainingLocationPart(cuongdzLastLookPos)
						local v47 = findNearestLocationPart(cuongdzLastLookPos)
						local v48 = v44(position3)
						local flag13 = v46 and v46.Name == "Celestial Domain"
						local flag14 = flag13

						if flag13 then
							flag14 = not v45 or v45.Name ~= "Celestial Domain"
						end

						if not flag14 then
							local flag15 = v47

							if v47 then
								flag15 = v47.Name == "Celestial Domain (Interior)" or v47.Name == "Celestial Domain <Interior>"
							end

							if not flag15 then
								local flag16 = v48

								if v48 then
									flag16 = v48.Name == "Celestial Domain (Interior)" or v48.Name == "Celestial Domain <Interior>"
								end

								local v49 = flag16

								if flag16 then
									local flag17 = not v47
									local flag18 = flag17

									if not flag17 then
										flag18 = v47.Name ~= "Celestial Domain (Interior)" and v47.Name ~= "Celestial Domain <Interior>"
									end

									v49 = flag18
								end

								if v49 then
									flag6 = true
									alignPosition.Enabled = false

									task.spawn(function()
										pcall(function()
											game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("Leave")
										end)

										_G.Cuongdz_LastMovePos = nil
										_G.Cuongdz_LastMoveTick = tick()
										task.wait(1)
										flag6 = false
									end)

									return
								end

								local flag17 = v45 and v45.Name == "Celestial Domain"
								local flag18 = flag17

								if flag17 then
									flag18 = not v46 or v46.Name ~= "Celestial Domain"
								end

								if flag18 then
									flag6 = true
									alignPosition.Enabled = false

									task.spawn(function()
										pcall(function()
											game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("Leave")
										end)

										_G.Cuongdz_LastMovePos = nil
										_G.Cuongdz_LastMoveTick = tick()
										task.wait(0.2)
										flag6 = false
									end)

									return
								end

								local flag19 = game.PlaceId == getgenv().CheckPlaceId and workspace.Map and workspace.Map:FindFirstChild("CakeLoaf") and workspace.Map.CakeLoaf:FindFirstChild("BigMirror") and workspace.Map.CakeLoaf.BigMirror:FindFirstChild("Main") and ((Vector3.new(-1990.67, 4532.97, -14973.67) - cuongdzLastLookPos)).Magnitude <= 1000
								local flag20 = flag19

								if flag19 then
									local position4 = humanoidRootPart.Position
									flag20 = ((Vector3.new(-1990.67, 4532.97, -14973.67) - position4)).Magnitude > 1000
								end

								if flag20 then
									pos = workspace.Map.CakeLoaf.BigMirror.Main.Position
								end
							else
								if v45 and v45.Name == "Celestial Domain" then
									flag6 = true
									alignPosition.Enabled = false

									task.spawn(function()
										pcall(function()
											game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("InitiateTeleportToInterior")
										end)

										_G.Cuongdz_LastMovePos = nil
										_G.Cuongdz_LastMoveTick = tick()
										task.wait(1)
										flag6 = false
									end)

									return
								end

								local flag16 = v48

								if v48 then
									flag16 = v48.Name == "Celestial Domain (Interior)" or v48.Name == "Celestial Domain <Interior>"
								end

								local v49 = flag16
								local flag17 = not v45
								local flag18 = flag17

								if not flag17 then
									flag18 = v45.Name ~= "Celestial Domain" and not v49
								end

								if flag18 then
									local v50 = DetectNpcOni()

									if v50 and v50:FindFirstChild("HumanoidRootPart") then
										local position4 = ((v50.HumanoidRootPart.CFrame * CFrame.new(0, 0, 20))).Position

										if ((position4 - humanoidRootPart.Position)).Magnitude < 300 then
											flag6 = true
											alignPosition.Enabled = false

											task.spawn(function()
												pcall(function()
													game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("InitiateTeleportToTemple")

													if CelestialDomainController and CelestialDomainController.LoadMap then
														CelestialDomainController:LoadMap()
													end

													task.wait(1)
													game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("InitiateTeleportToInterior")
												end)

												_G.Cuongdz_LastMovePos = nil
												_G.Cuongdz_LastMoveTick = tick()
												flag6 = false
											end)

											return
										end

										pos = position4
									end
								end
							end
						else
							local v49 = DetectNpcOni()

							if v49 and v49:FindFirstChild("HumanoidRootPart") then
								local position4 = ((v49.HumanoidRootPart.CFrame * CFrame.new(0, 0, 20))).Position

								if ((position4 - humanoidRootPart.Position)).Magnitude < 300 then
									flag6 = true
									alignPosition.Enabled = false

									task.spawn(function()
										pcall(function()
											game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("InitiateTeleportToTemple")

											if CelestialDomainController and CelestialDomainController.LoadMap then
												CelestialDomainController:LoadMap()
											end
										end)

										_G.Cuongdz_LastMovePos = nil
										_G.Cuongdz_LastMoveTick = tick()
										task.wait(1)
										flag6 = false
									end)

									return
								end

								pos = position4
							end
						end
					end

					if humanoidRootPart.Position.Y < -60 and humanoidRootPart.Position.Y > -100 then
						humanoidRootPart.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 20, 0)
					end
				end

				local v44 = pos or cuongdzLastLookPos
				local magnitude2 = ((humanoidRootPart.Position - v44)).Magnitude
				local position3 = humanoidRootPart.Position

				if _G.Cuongdz_LastMovePos then
					if not (((position3 - _G.Cuongdz_LastMovePos)).Magnitude > 3) then
						local flag9 = magnitude2 > 20
						local flag10 = flag9

						if flag9 then
							local cuongdzLastMoveTick = _G.Cuongdz_LastMoveTick
							flag10 = tick() - cuongdzLastMoveTick >= 3
						end

						if flag10 then
							humanoidRootPart.CFrame = humanoidRootPart.CFrame + Vector3.new(0, 25, 0)
							_G.Cuongdz_LastMovePos = humanoidRootPart.Position
							_G.Cuongdz_LastMoveTick = tick()
						end
					else
						_G.Cuongdz_LastMovePos = position3
						_G.Cuongdz_LastMoveTick = tick()
					end
				else
					_G.Cuongdz_LastMovePos = position3
					_G.Cuongdz_LastMoveTick = tick()
				end

				local getOptimalTweenSpeed = getgenv().GetOptimalTweenSpeed and getgenv().GetOptimalTweenSpeed()
				local maxVelocity = getOptimalTweenSpeed

				if not getOptimalTweenSpeed then
					maxVelocity = tonumber(getgenv().Config and getgenv().Config.TweenSpeed)
				end

				alignPosition.MaxVelocity = maxVelocity or n
				local n12 = tonumber(getgenv().Config and getgenv().Config.BlingDistance) or 60

				if not (pos or magnitude > n12) then
					_G.Cuongdz_LockTween = true

					if v9 then
						v9:Cancel()
						v9 = nil
					end

					local v45 = getOffsets()

					if tick() - now2 >= 0.5 then
						n9 = n9 % #v45 + 1
						now2 = tick()
					end

					local v46 = v45[n9]
					local n13 = math.random(n4, n5)
					local lookVector = v35.LookVector

					if lookVector.Magnitude < 0.1 then
						lookVector = Vector3.new(0, 0, -1)
					end

					local cframe = CFrame.new(cuongdzLastLookPos, cuongdzLastLookPos + lookVector)
					local spinDistance = getgenv().Config and getgenv().Config.SpinDistance or 10

					if math.abs(v46.X) > 0 and math.abs(v46.Z) > 0 then
						spinDistance *= 0.75
					end

					local vector_4 = Vector3.new(v46.X * spinDistance, n13, v46.Z * spinDistance)
					local n14 = cframe * CFrame.new(vector_4)
					local z = n14.Position.Z
					local vector_5 = Vector3.new(n14.Position.X, math.max(n14.Position.Y, v37), z)
					local cframe2 = CFrame.new(vector_5, cuongdzLastLookPos)

					if not (((vector_5 - humanoidRootPart.Position)).Magnitude <= n12 + 25) then
						_G.Cuongdz_LockTween = false
						_G.Cuongdz_LastBlingCF = nil
						_G.Cuongdz_LastBlingTarget = nil
						alignPosition.Enabled = true
						cuongdzTargetAtt.WorldPosition = vector_5
					else
						_G.Cuongdz_LastBlingCF = cframe2
						_G.Cuongdz_LastLookPos = cuongdzLastLookPos
						_G.Cuongdz_LastBlingTarget = v
						alignPosition.Enabled = false
						cuongdzTargetAtt.WorldPosition = vector_5
						humanoidRootPart.CFrame = cframe2

						if tpBodyGyro then
							tpBodyGyro.CFrame = CFrame.new(humanoidRootPart.Position, cuongdzLastLookPos)
						end

						humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
						humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
					end
				else
					alignPosition.Enabled = true
					_G.Cuongdz_LockTween = false
					_G.Cuongdz_LastBlingCF = nil
					_G.Cuongdz_LastLookPos = nil
					_G.Cuongdz_LastBlingTarget = nil

					if v9 then
						v9:Cancel()
						v9 = nil
					end

					if not (getgenv()._SafeJumped or _G.IsSkyHopping) then
						if not (humanoidRootPart.Position.Y < v44.Y - 10) then
							cuongdzTargetAtt.WorldPosition = v44
							local vector_4 = Vector3.new(v44.X - humanoidRootPart.Position.X, v44.Y - humanoidRootPart.Position.Y, v44.Z - humanoidRootPart.Position.Z)

							if vector_4.Magnitude > 0 then
								local unit = vector_4.Unit

								if tpBodyGyro then
									tpBodyGyro.CFrame = CFrame.lookAt(humanoidRootPart.Position, humanoidRootPart.Position + unit)
								end
							end
						else
							cuongdzTargetAtt.WorldPosition = Vector3.new(humanoidRootPart.Position.X, v44.Y, humanoidRootPart.Position.Z)
							alignPosition.MaxVelocity = 200
							local cframe = CFrame.Angles(0, math.atan2(humanoidRootPart.CFrame.LookVector.X, humanoidRootPart.CFrame.LookVector.Z), 0)

							if tpBodyGyro then
								tpBodyGyro.CFrame = CFrame.new(humanoidRootPart.Position) * cframe
							end
						end
					else
						cuongdzTargetAtt.WorldPosition = v44
						local vector_4 = Vector3.new(v44.X - humanoidRootPart.Position.X, v44.Y - humanoidRootPart.Position.Y, v44.Z - humanoidRootPart.Position.Z)

						if vector_4.Magnitude > 0 and tpBodyGyro then
							tpBodyGyro.CFrame = CFrame.lookAt(humanoidRootPart.Position, humanoidRootPart.Position + vector_4.Unit)
						end
					end

					local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity

					if not pos and assemblyLinearVelocity.Y < -20 then
						humanoidRootPart.AssemblyLinearVelocity = Vector3.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z)
					end

					humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
				end
			end)

			local str18 = "_CuongdzTPConn"
			getgenv()[str18] = connection2
			local str19 = "_CuongdzTPHeartbeatConn"
			local heartbeat = RunService.Heartbeat

			getgenv()[str19] = heartbeat:Connect(function()
				if getgenv()._CuongdzInfRangeActive then
					return
				end

				if not getgenv()._CuongdzRunning or not getgenv().AutoAimbot or not v or flag2 or flag6 then
					return
				end

				if getgenv().IsHoldingPortalEntry and getgenv().IsHoldingPortalEntry() then
					return
				end
				local character2 = localPlayer2.Character
				local humanoidRootPart = character2 and character2:FindFirstChild("HumanoidRootPart")
				if not humanoidRootPart then
					return
				end

				if _G.IsGravityTPActive then
					return
				end
				fn16(humanoidRootPart)

				if _G.Cuongdz_LockTween and _G.Cuongdz_LastBlingCF and _G.Cuongdz_LastBlingTarget == v then
					local cuongdzLastBlingCF = _G.Cuongdz_LastBlingCF
					local n12 = (tonumber(getgenv().Config and getgenv().Config.BlingDistance) or 60) + 25
					local v33 = getTargetCFrame(v)

					if v33 and _G.Cuongdz_LastLookPos then
						local n13 = v33.Position - _G.Cuongdz_LastLookPos

						if n13.Magnitude > n12 then
							_G.Cuongdz_LockTween = false
							_G.Cuongdz_LastBlingCF = nil
							_G.Cuongdz_LastBlingTarget = nil
							return
						end

						if n13.Magnitude > 0.01 and n13.Magnitude <= 40 then
							cuongdzLastBlingCF += n13
						end
					end

					if ((cuongdzLastBlingCF.Position - humanoidRootPart.Position)).Magnitude > n12 then
						_G.Cuongdz_LockTween = false
						_G.Cuongdz_LastBlingCF = nil
						_G.Cuongdz_LastBlingTarget = nil
						return
					end

					humanoidRootPart.CFrame = cuongdzLastBlingCF
					humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
					humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
				end
			end)
		end
	end
end

local str10 = "Cuongdz Hub Earned {Bounty} Bounty From Target {Target}"

sendKillMessage = function(arg317_1, arg317_2)
	local v29 = arg317_1
	local v30 = arg317_2

	if not (not getgenv().Config.Message or not getgenv().Config.Message.Enabled) then
		local v31 = tostring
		local v32 = string.gsub(string.gsub(str10, "{Bounty}", tostring(v29)), "{Target}", v31(v30))

		pcall(function()
			local v33 = game
			local textChatService = Enum.ChatVersion.TextChatService

			if not (v33:GetService("TextChatService").ChatVersion == textChatService) then
				game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(v32, "All")
			else
				game:GetService("TextChatService").TextChannels.RBXGeneral:SendAsync(v32)
			end
		end)

		return
	end
end

task.spawn(function()
	while task.wait(1) do
		pcall(function()
			if getgenv().Config and getgenv().Config.Message and getgenv().Config.Message.Enabled then
				local priorityList = getgenv().Config.Message.PriorityList
				local n6 = tonumber(getgenv().Config.Message.Delay) or 5

				if type(priorityList) == "table" and #priorityList > 0 then
					local n7 = #priorityList
					local n8 = 1
					local n9 = 1

					while if n8 > 0 then n9 <= n7 else n9 >= n7 do
						local v29 = n9

						if getgenv().Config.Message.Enabled then
							local v30 = priorityList[v29]

							pcall(function()
								local v31 = game
								local textChatService = Enum.ChatVersion.TextChatService

								if not (v31:GetService("TextChatService").ChatVersion == textChatService) then
									game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(v30, "All")
								else
									game:GetService("TextChatService").TextChannels.RBXGeneral:SendAsync(v30)
								end
							end)

							task.wait(n6)
							n9 += n8
							continue
						end

						break
					end
				end
			end
		end)
	end
end)

getgenv().SavedServers = getgenv().SavedServers or {}
getgenv().SavedServers = getgenv().SavedServers or {}
getgenv().SavedApiServers = getgenv().SavedApiServers or {}

do
	local flag7 = false
	local tbl11 = {}

	local function fn3()
		pcall(function()
			local guiService = Services.GuiService or game:GetService("GuiService")

			if guiService and guiService.ClearError then
				pcall(function()
					guiService:ClearError()
				end)
			end

			local coreGui = Services.CoreGui or game:GetService("CoreGui")
			local robloxPromptGui = coreGui and coreGui:FindFirstChild("RobloxPromptGui")
			if not robloxPromptGui then
				return
			end
			local promptOverlay = robloxPromptGui:FindFirstChild("promptOverlay")
			local errorPrompt = promptOverlay and promptOverlay:FindFirstChild("ErrorPrompt")
			if not errorPrompt then
				return
			end
			local v29, v30, v31 = ipairs(errorPrompt:GetDescendants())
			local v32, v33, v34 = __cuongdz_forgprep(v29, v30, v31)

			while true do
				local v35 = table.pack(v32(v33, v34))
				v34 = v35[1]

				if not (v34 ~= nil) then
					break
				else
					local v36 = v35[2]

					if v36:IsA("GuiButton") then
						if firesignal then
							pcall(firesignal, v36.MouseButton1Click)
							pcall(firesignal, v36.Activated)
						end

						if getconnections then
							local v37, v38, v39 = ipairs(getconnections(v36.MouseButton1Click))
							local v40, v41, v42 = __cuongdz_forgprep(v37, v38, v39)

							while true do
								local v43 = table.pack(v40(v41, v42))
								v42 = v43[1]

								if not (v42 ~= nil) then
									break
								else
									local v44 = v43[2]

									pcall(function()
										v44:Fire()
									end)
								end
							end

							local v43, v44, v45 = ipairs(getconnections(v36.Activated))
							local v46, v47, v48 = __cuongdz_forgprep(v43, v44, v45)

							while true do
								local v49 = table.pack(v46(v47, v48))
								v48 = v49[1]

								if not (v48 ~= nil) then
									break
								else
									local v50 = v49[2]

									pcall(function()
										v50:Fire()
									end)
								end
							end
						end
					end
				end
			end

			errorPrompt.Visible = false
		end)
	end

	GetConfiguredHopRegion = function()
		local config = getgenv().Config
		if config and config["Hop API"] == true then
			return "All"
		end
		local hopRegion = config

		if config then
			hopRegion = config.HopRegion or config.Region
		end

		local v29 = hopRegion
		if not (type(v29) ~= "string" or v29 == "") then
			return v29
		end
		return "All"
	end

	IsRegionMatch = function(arg328_1)
		local v29 = arg328_1
		local v30 = string.lower(GetConfiguredHopRegion())
		if v30 == "all" then
			return true
		end
		return string.find(v29 and string.lower(tostring(v29)) or "", v30, 1, true) ~= nil
	end

	getBackendHubJobIds = function()
		local tbl12 = { [game.JobId] = true }

		pcall(function()
			local str11 = "http://103.252.137.160:3000/multi/api/Bounty"
			local request_ = syn and syn.request or request
			local str12 = "iemnacutez.19.09.2011"
			local str13 = "BountyTrack"
			local n6 = math.floor(os.time())
			local hash = syn and syn.crypt and syn.crypt.hash
			local hash2 = hash

			if not hash then
				hash2 = crypt and crypt.hash
			end

			local v29 = hash2
			local str14 = ""

			if v29 then
				str14 = v29(tostring(n6) .. str13 .. str12, "sha256")
			end

			if request_ then
				local v30 = request_({
					Url = str11,
					Method = "GET",
					Headers = {
						["Content-Type"] = "application/json",
						["x-group"] = str13,
						["x-timestamp"] = tostring(n6),
						["x-signature"] = str14,
					},
				})

				if v30 and v30.StatusCode == 200 then
					local data = Services.HttpService:JSONDecode(v30.Body)

					if type(data) == "table" then
						local v31, v32, v33 = pairs(data)
						local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

						while true do
							local v37 = table.pack(v34(v35, v36))
							v36 = v37[1]

							if not (v36 ~= nil) then
								break
							else
								local v38 = v37[2]

								if type(v38) == "table" and v38.JobId and v38.JobId ~= "" then
									tbl12[tostring(v38.JobId)] = true
								end
							end
						end
					end
				end
			end
		end)

		return tbl12
	end

	local tbl12 = { placeId = nil, nextCursor = nil, updatedAt = 0 }

	local function fn4(arg331_1)
		local v29 = arg331_1
		local body = nil
		local request_ = syn and syn.request or http_request or request
		local request_2 = request_

		if not request_ then
			request_2 = http and http.request
		end

		local v30 = request_2
		local n6 = 0

		if not v30 then
			local ok, result = pcall(function()
				return game:HttpGet(v29)
			end)

			if ok and type(result) == "string" then
				n6 = 200
				body = result
			end
		else
			local ok, result = pcall(v30, { Url = v29, Method = "GET", Headers = { ["User-Agent"] = "Mozilla/5.0" } })

			if ok and type(result) == "table" then
				n6 = tonumber(result.StatusCode) or 0
				body = result.Body
			end
		end

		if n6 == 429 then
			return nil, 429
		end

		if n6 ~= 200 or type(body) ~= "string" or body == "" then
			return nil, n6
		end
		local httpService = Services.HttpService or game:GetService("HttpService")
		local ok, result = pcall(httpService.JSONDecode, httpService, body)
		if not (ok and type(result) == "table") then
			return nil, -1
		end
		return result, 200
	end

	local function fn5(arg333_1, arg333_2)
		local v29 = arg333_1
		local v30 = arg333_2
		if type(v29) ~= "table" then
			return
		end
		local str11 = v29.id and tostring(v29.id)
		if not str11 or str11 == "" or str11 == game.JobId then
			return
		end

		if v30 and v30[str11] or tbl11[str11] then
			return
		end
		local playing = tonumber(v29.playing) or 0
		local n6 = tonumber(v29.maxPlayers) or 12
		if playing < 8 or playing > 11 or playing >= n6 then
			return
		end
		local ping = tonumber(v29.ping) or 250
		local score = ping - (playing >= 9 and playing <= 10 and 40 or 0)
		local v31, v32, v33 = ipairs(getgenv().SavedApiServers)
		local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)
		local v37

		while true do
			local v38 = table.pack(v34(v35, v36))
			v36 = v38[1]

			if not (v36 ~= nil) then
				table.insert(getgenv().SavedApiServers, { id = str11, playing = playing, ping = ping, score = score })
				return
			else
				v37 = v38[2]
				if not (v37.id == str11) then
					continue
				end
				break
			end
		end

		v37.playing = playing
		v37.ping = ping
		v37.score = score
	end

	local function fn6()
		table.sort(getgenv().SavedApiServers, function(arg335_1, arg335_2)
			return (arg335_1.score or 9999) < (arg335_2.score or 9999)
		end)
	end

	local function fn7(arg336_1, arg336_2, arg336_3, arg336_4)
		local v29 = arg336_1
		local v30 = arg336_2
		local v31 = arg336_3
		local v32 = arg336_4
		local placeId = tostring(game.PlaceId)
		local flag8 = tbl12.placeId ~= placeId
		local flag9 = flag8

		if not flag8 then
			local updatedAt = tbl12.updatedAt
			flag9 = tick() - updatedAt > 180
		end

		if flag9 then
			tbl12.placeId = placeId
			tbl12.nextCursor = nil
			tbl12.updatedAt = tick()
		end

		local httpService = Services.HttpService or game:GetService("HttpService")
		local nextCursor = tbl12.nextCursor
		local n6 = 0
		local n7 = 1
		local n8 = v31 or 12
		local n9 = 1
		local v33 = n7

		while if n9 > 0 then v33 <= n8 else v33 >= n8 do
			if getgenv()._CuongdzRunning then
				if not (v32 and flag2) then
					if not (#getgenv().SavedApiServers > (v30 or 30)) then
						local str11 = "https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true"

						if nextCursor and nextCursor ~= "" then
							str11 ..= "&cursor=" .. httpService:UrlEncode(nextCursor)
						end

						local v34 = table.pack(fn4(str11))
						local v35 = v34[1]

						if not (v34[2] == 429) then
							if not v35 or type(v35.data) ~= "table" or #v35.data == 0 then
								tbl12.nextCursor = nil
								break
							end
							local v36, v37, v38 = ipairs(v35.data)
							local v39, v40, v41 = __cuongdz_forgprep(v36, v37, v38)

							while true do
								local v42 = table.pack(v39(v40, v41))
								v41 = v42[1]

								if not (v41 ~= nil) then
									break
								else
									fn5(v42[2], v29)
								end
							end

							fn6()
							nextCursor = v35.nextPageCursor
							tbl12.nextCursor = nextCursor
							tbl12.updatedAt = tick()
							if not nextCursor or nextCursor == "" then
								tbl12.nextCursor = nil
								break
							end

							if v32 and flag2 then
								break
							end

							if #getgenv().SavedApiServers > (v30 or 30) then
								break
							end
							task.wait(0.45)
						else
							n6 += 1
							if n6 >= 2 then
								break
							end
							task.wait(2.5)
						end

						v33 += n9
						continue
					end
				end
			end

			break
		end
	end

	local str11 = "_CuongdzFetchApiServers"
	getgenv()[str11] = fn7

	StartBackgroundServerScanner = function()
		if not flag7 then
			flag7 = true
			local spawn_ = task.spawn

			table.insert(getgenv()._CuongdzExtraThreads, spawn_(function()
				while getgenv()._CuongdzRunning do
					pcall(function()
						if flag2 then
							return
						end

						if not (getgenv().Config and getgenv().Config["Hop API"] == true) then
							if v or #getgenv().SavedServers >= 15 then
								return
							end
							local v29 = getBackendHubJobIds()
							local n6 = 150
							local n7 = 1
							local n8 = 1
							local v30

							while if n7 > 0 then n8 <= n6 else n8 >= n6 do
								v30 = n8

								if not (not getgenv()._CuongdzRunning or flag2 or v or #getgenv().SavedServers >= 15) then
									local ok, result = pcall(function()
										return game.ReplicatedStorage.__ServerBrowser:InvokeServer(v30)
									end)

									if ok and type(result) == "table" then
										local v31, v32, v33 = pairs(result)
										local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

										while true do
											local v37 = table.pack(v34(v35, v36))
											v36 = v37[1]

											if not (v36 ~= nil) then
												break
											else
												local v38 = v37[1]
												local v39 = v37[2]
												local n9 = tonumber(v39.Count) or 0

												if not (not (v38 ~= game.JobId and not v29[v38] and not tbl11[v38] and n9 >= 8 and n9 < 12) or not IsRegionMatch(v39.Region)) then
													local n10 = tonumber(v39.Bounty) or 0

													if not (not (n10 == 0 or n10 > n9 * 1200000) or not not table.find(getgenv().SavedServers, v38)) then
														table.insert(getgenv().SavedServers, v38)
													end
												end
											end
										end
									end

									task.wait(0.5)
									n8 += n7
									continue
								end

								break
							end
						else
							if #getgenv().SavedApiServers > 30 then
								return
							end
							fn7(getBackendHubJobIds(), 30, 12, true)
						end
					end)

					task.wait(getgenv().Config and getgenv().Config["Hop API"] == true and 5 or 15)
				end
			end))

			return
		end
	end

	StartBackgroundServerScanner()

	flyToSkySafety = function(arg341_1)
		local v29 = arg341_1
		local character = localPlayer2.Character
		local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
		local humanoid = character and character:FindFirstChild("Humanoid")
		if not humanoidRootPart or not humanoid then
			return
		end

		local v30, v31, v32 = ipairs({
			[1] = Enum.HumanoidStateType.FallingDown,
			[2] = Enum.HumanoidStateType.Ragdoll,
			[3] = Enum.HumanoidStateType.Physics,
			[4] = Enum.HumanoidStateType.Climbing,
			[5] = Enum.HumanoidStateType.GettingUp,
			[6] = Enum.HumanoidStateType.Freefall,
		})

		local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

		while true do
			local v36 = table.pack(v33(v34, v35))
			v35 = v36[1]

			if not (v35 ~= nil) then
				break
			else
				humanoid:SetStateEnabled(v36[2], false)
			end
		end

		humanoid.PlatformStand = true
		local tpBodyGyro = humanoidRootPart:FindFirstChild("TP_BodyGyro")

		if not tpBodyGyro then
			tpBodyGyro = Instance.new("BodyGyro")
			tpBodyGyro.Name = "TP_BodyGyro"
			tpBodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
			tpBodyGyro.P = 50000
			tpBodyGyro.D = 500
			tpBodyGyro.Parent = humanoidRootPart
		end

		local lookVector = humanoidRootPart.CFrame.LookVector
		local vector_ = Vector3.new(lookVector.X, 0, lookVector.Z)
		local unit = vector_.Magnitude > 0.001 and vector_.Unit or Vector3.new(0, 0, -1)
		tpBodyGyro.CFrame = CFrame.new(humanoidRootPart.Position, humanoidRootPart.Position + unit)
		local hopSkyTargetAtt2 = workspace.Terrain:FindFirstChild("HopSkyTargetAtt")

		if not hopSkyTargetAtt2 then
			hopSkyTargetAtt2 = Instance.new("Attachment")
			hopSkyTargetAtt2.Name = "HopSkyTargetAtt"
			hopSkyTargetAtt2.Parent = workspace.Terrain
		end

		local hopSkyRootAtt = humanoidRootPart:FindFirstChild("HopSkyRootAtt")

		if not hopSkyRootAtt then
			hopSkyRootAtt = Instance.new("Attachment")
			hopSkyRootAtt.Name = "HopSkyRootAtt"
			hopSkyRootAtt.Parent = humanoidRootPart
		end

		local hopSkyAlign2 = humanoidRootPart:FindFirstChild("HopSkyAlign")

		if not hopSkyAlign2 then
			hopSkyAlign2 = Instance.new("AlignPosition")
			hopSkyAlign2.Name = "HopSkyAlign"
			hopSkyAlign2.Mode = Enum.PositionAlignmentMode.TwoAttachment
			hopSkyAlign2.Attachment0 = hopSkyRootAtt
			hopSkyAlign2.Attachment1 = hopSkyTargetAtt2
			hopSkyAlign2.MaxForce = 9e9
			local v36 = hopSkyAlign2
			local str12 = "MaxVelocity"
			local getOptimalTweenSpeed = getgenv().GetOptimalTweenSpeed and getgenv().GetOptimalTweenSpeed()
			local num = getOptimalTweenSpeed

			if not getOptimalTweenSpeed then
				num = tonumber(getgenv().Config and getgenv().Config.TweenSpeed)
			end

			v36[str12] = num or n
			hopSkyAlign2.Responsiveness = 200
			hopSkyAlign2.ApplyAtCenterOfMass = true
			hopSkyAlign2.Parent = humanoidRootPart
		end

		hopSkyTargetAtt2.WorldPosition = Vector3.new(humanoidRootPart.Position.X, v29, humanoidRootPart.Position.Z)
		hopSkyAlign2.Enabled = true

		task.spawn(function()
			while true do
				if flag2 and humanoidRootPart and humanoidRootPart.Parent then
					hopSkyTargetAtt2.WorldPosition = Vector3.new(humanoidRootPart.Position.X, v29, humanoidRootPart.Position.Z)
					tpBodyGyro.CFrame = CFrame.new(humanoidRootPart.Position, humanoidRootPart.Position + unit)
					local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity

					if assemblyLinearVelocity.Y < 0 then
						humanoidRootPart.AssemblyLinearVelocity = Vector3.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z)
					end

					humanoidRootPart.AssemblyAngularVelocity = Vector3.zero

					if not (humanoidRootPart.Position.Y >= v29 - 1000) then
						task.wait(0.1)
						continue
					else
						humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
						break
					end
				end

				break
			end
		end)
	end

	local function fn8()
		local vector_ = nil
		local bodyVelocity = nil
		local connection6 = nil
		local v29 = nil

		local tbl13 = {
			StandaloneKey = nil,
			Sword = "Dragonheart",
			CooldownLag = 0.85,
			SettleTime = 0.15,
			HoldTime = 0.1,
			CastTimeout = 3,
			GuardTime = 1,
			HitWindow = 3,
			HoldName = "FarmVelocity",
		}

		local Players2 = game:GetService("Players")
		local ReplicatedStorage = game:GetService("ReplicatedStorage")
		local RunService2 = game:GetService("RunService")
		game:GetService("UserInputService")
		local VirtualInputManager = game:GetService("VirtualInputManager")
		local localPlayer3 = Players2.LocalPlayer
		local genv = getgenv and getgenv() or _G

		if genv._CuongdzInfRangeCaster then
			genv._CuongdzInfRangeCaster.Destroy()
		end

		local cuongdzInfRangeCaster = {
			Config = tbl13,
			BeforeHold = function(arg344_1, arg344_2)
			end,
			AfterRelease = function(arg345_1, arg345_2)
			end,
			IsBlocked = function()
				return false
			end,
		}

		local n6 = 0
		local flag8 = false
		local flag9 = false
		local tbl14 = {}
		local tbl15 = {}
		local cooldownLag = tbl13.CooldownLag
		local huge = math.huge

		local function fn9()
			local character = localPlayer3.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
			if not (humanoid and humanoidRootPart and humanoid.Health > 0) then
				return nil, nil
			end
			return humanoid, humanoidRootPart
		end

		local function fn10()
			local character = localPlayer3.Character
			local backpack = localPlayer3:FindFirstChildOfClass("Backpack")
			local v30 = character and character:FindFirstChild(tbl13.Sword)
			local v31 = v30

			if not v30 then
				v31 = backpack and backpack:FindFirstChild(tbl13.Sword)
			end

			return v31
		end

		local function fn11()
			local character = localPlayer3.Character
			local attribute = character and character:GetAttribute("ZSwordCooldown")
			return type(attribute) == "number" and math.max(0, attribute + cooldownLag - workspace:GetServerTimeNow()) or 0
		end

		local function fn12()
			if not cuongdzInfRangeCaster.IsBlocked() then
				pcall(function()
					VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Z, false, game)
					VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Z, false, game)
				end)

				return
			end
		end

		local function fn13(arg352_1, arg352_2, arg352_3)
			local v30 = arg352_1
			local v31 = arg352_2
			local v32 = arg352_3
			local now2 = os.clock()

			while true do
				if not (n6 == v30 and os.clock() - now2 < v31) then
					return false
				end

				if v32 and v32() then
					break
				end
				task.wait()
			end

			return true
		end

		local function fn14()
			local tbl16 = {}

			local function fn15(arg354_1, arg354_2)
				local v30 = arg354_1
				local v31 = arg354_2
				local humanoid = v31 and v31:FindFirstChildOfClass("Humanoid")
				local humanoidRootPart = v31 and v31:FindFirstChild("HumanoidRootPart")

				if humanoid and humanoidRootPart and humanoid.Health > 0 then
					tbl16[#tbl16 + 1] = {
						name = v30,
						hum = humanoid,
						root = humanoidRootPart,
						before = humanoid.Health,
						lowest = humanoid.Health,
					}
				end
			end

			local v30, v31, v32 = ipairs(Players2:GetPlayers())
			local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

			while true do
				local v36 = table.pack(v33(v34, v35))
				v35 = v36[1]

				if not (v35 ~= nil) then
					break
				else
					local v37 = v36[2]

					if v37 ~= localPlayer3 then
						fn15(v37.Name, v37.Character)
					end
				end
			end

			local enemies = workspace:FindFirstChild("Enemies")
			local v36, v37, v38 = ipairs(enemies and enemies:GetChildren() or {})
			local v39, v40, v41 = __cuongdz_forgprep(v36, v37, v38)

			while true do
				local v42 = table.pack(v39(v40, v41))
				v41 = v42[1]

				if not (v41 ~= nil) then
					break
				else
					local v43 = v42[2]
					fn15(v43.Name, v43)
				end
			end

			return tbl16
		end

		genv._CuongdzInfRangeAim = function()
			return vector_
		end

		local function fn15()
			local Mouse = require(ReplicatedStorage:WaitForChild("Mouse", 10))
			local hit = Mouse.Hit
			if hit and hit.Position == vector_ then
				return
			end

			local fn16 = setreadonly or function()
			end

			local tbl16 = ((getrawmetatable or getmetatable))(Mouse)

			if not tbl16 then
				tbl16 = {}
				setmetatable(Mouse, tbl16)
			else
				fn16(tbl16, false)
			end

			local value = rawget(Mouse, "Hit")
			local index = tbl16.__index
			local newindex = tbl16.__newindex

			tbl16.__index = function(arg358_1, arg358_2)
				local v30 = arg358_1
				local v31 = arg358_2

				if v31 == "Hit" then
					local cuongdzInfRangeAim = genv._CuongdzInfRangeAim and genv._CuongdzInfRangeAim()
					if cuongdzInfRangeAim then
						return CFrame.new(cuongdzInfRangeAim)
					end

					if value ~= nil then
						return value
					end
				end

				if type(index) == "function" then
					return index(v30, v31)
				end
				return index and index[v31]
			end

			tbl16.__newindex = function(arg359_1, arg359_2, arg359_3)
				local v30 = arg359_1
				local v31 = arg359_2
				local v32 = arg359_3
				local flag10 = v31 == "Hit"
				local flag11 = flag10

				if flag10 then
					flag11 = value ~= nil or not newindex
				end

				if not flag11 then
					if not (type(newindex) == "function") then
						rawset(newindex or v30, v31, v32)
					else
						newindex(v30, v31, v32)
					end
				else
					value = v32
				end
			end

			rawset(Mouse, "Hit", nil)
			fn16(tbl16, true)
		end

		local function fn16(arg360_1)
			local v30, v31, v32 = ipairs(arg360_1:GetDescendants())
			local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

			while true do
				local v36 = table.pack(v33(v34, v35))
				v35 = v36[1]

				if not (v35 ~= nil) then
					break
				else
					local v37 = v36[2]
					local str12 = nil
					local flag10 = nil

					if not v37:IsA("BodyVelocity") then
						if not v37:IsA("BodyGyro") then
							if v37:IsA("LinearVelocity") or v37:IsA("AlignOrientation") then
								str12 = "Enabled"
								flag10 = false
							end
						else
							str12 = "MaxTorque"
							flag10 = Vector3.zero
						end
					else
						str12 = "MaxForce"
						flag10 = Vector3.zero
					end

					if str12 then
						tbl15[#tbl15 + 1] = { [1] = v37, [2] = str12, [3] = v37[str12] }
						v37[str12] = flag10
					end
				end
			end
		end

		local function fn17()
			local flag10 = vector_ ~= nil
			vector_ = nil
			local v30, v31, v32 = ipairs(tbl14)
			local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

			while true do
				local v36 = table.pack(v33(v34, v35))
				v35 = v36[1]

				if not (v35 ~= nil) then
					break
				else
					(v36[2]):Disconnect()
				end
			end

			table.clear(tbl14)

			if connection6 then
				connection6:Disconnect()
				connection6 = nil
			end

			if bodyVelocity then
				bodyVelocity:Destroy()
				bodyVelocity = nil
			end

			local v36, v37, v38 = ipairs(tbl15)
			local v39, v40, v41 = __cuongdz_forgprep(v36, v37, v38)

			while true do
				local v42 = table.pack(v39(v40, v41))
				v41 = v42[1]

				if not (v41 ~= nil) then
					break
				else
					local v43 = v42[2]
					v43[1][v43[2]] = v43[3]
				end
			end

			table.clear(tbl15)

			if flag10 then
				local v42, v43 = fn9()
				pcall(cuongdzInfRangeCaster.AfterRelease, v43, v42)
			end
		end

		local function fn18(arg362_1, arg362_2)
			local v30 = arg362_1
			local v31 = arg362_2
			local position2 = v31.Position
			local round = math.round
			local z = position2.Z
			vector_ = Vector3.new(math.round(position2.X), math.ceil(position2.Y), round(z))
			pcall(cuongdzInfRangeCaster.BeforeHold, v31, v30)
			fn16(v31)
			bodyVelocity = Instance.new("BodyVelocity")
			bodyVelocity.Name = tbl13.HoldName
			bodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000)
			bodyVelocity.P = 10000
			bodyVelocity.Velocity = Vector3.zero
			bodyVelocity.Parent = v31
			local cframe = CFrame.new(vector_)

			local function fn19()
				local v32 = table.pack(fn9())

				if not (v32[2] ~= v31 or cuongdzInfRangeCaster.IsBlocked()) then
					v31.CFrame = cframe
					v31.AssemblyLinearVelocity = Vector3.zero
					v31.AssemblyAngularVelocity = Vector3.zero
					return
				end

				fn17()
			end

			local v32, v33, v34 = ipairs({ [1] = RunService2.Stepped, [2] = RunService2.RenderStepped, [3] = RunService2.Heartbeat })
			local v35, v36, v37 = __cuongdz_forgprep(v32, v33, v34)

			while true do
				local v38 = table.pack(v35(v36, v37))
				v37 = v38[1]

				if not (v37 ~= nil) then
					break
				else
					tbl14[#tbl14 + 1] = (v38[2]):Connect(fn19)
				end
			end

			fn19()
		end

		local function fn19(arg364_1)
			local v30 = arg364_1
			local v31 = nil
			local v32, v33 = fn9()
			local clock = os.clock
			local cframe = CFrame.new(v30)
			local v34 = clock()

			v31 = RunService2.Heartbeat:Connect(function(arg365_1)
				local v35 = arg365_1
				local v36, v37 = fn9()
				local flag10 = not v37 or v37 ~= v33 or cuongdzInfRangeCaster.IsBlocked()
				local flag11 = flag10

				if not flag10 then
					local guardTime = tbl13.GuardTime
					flag11 = os.clock() - v34 > guardTime
				end

				if flag11 then
					v31:Disconnect()
					return
				end

				if not (((v33.Position - cframe.Position)).Magnitude <= 10 + 500 * v35) then
					v33.CFrame = cframe
					v33.AssemblyLinearVelocity = Vector3.zero
				else
					cframe = v33.CFrame
				end
			end)
			connection6 = v31
		end

		local function fn20(arg366_1)
			local v30 = arg366_1
			local v31, v32 = fn9()
			local v33 = fn10()

			if v33.Parent ~= localPlayer3.Character then
				v31:EquipTool(v33)
				fn13(v30, 0.15)
				if n6 ~= v30 then
					return nil, "stopped"
				end
			end

			fn18(v31, v32)
			local v34 = vector_
			if not v34 then
				return nil, "blocked"
			end
			fn15()
			fn13(v30, tbl13.SettleTime)
			local v35 = fn14()
			local now2 = os.clock()
			local n7 = 0

			local v36 = fn13(v30, tbl13.CastTimeout, function()
				if not vector_ then
					return true
				end

				if os.clock() >= n7 then
					n7 = os.clock() + 0.1
					fn12()
				end

				return fn11() > 1.5
			end)

			if n6 ~= v30 then
				return nil, "stopped"
			end

			if not vector_ then
				return nil, "blocked"
			end

			if not v36 then
				fn17()
				return nil, "not started"
			end
			local now3 = os.clock()
			local n8 = now3 - now2
			huge = math.min(huge, n8)
			cooldownLag = math.clamp(cooldownLag + (n8 <= huge + 0.06 and -0.05 or 0.1), 0, 1.5)

			fn13(v30, math.max(tbl13.HoldTime, tbl13.HitWindow), function()
				local v37, v38, v39 = ipairs(v35)
				local v40, v41, v42 = __cuongdz_forgprep(v37, v38, v39)

				while true do
					local v43 = table.pack(v40(v41, v42))
					v42 = v43[1]

					if not (v42 ~= nil) then
						break
					else
						local v44 = v43[2]
						v44.lowest = math.min(v44.lowest, v44.hum.Health)
					end
				end

				local flag10 = vector_

				if vector_ then
					local holdTime = tbl13.HoldTime
					flag10 = os.clock() - now3 >= holdTime
				end

				if flag10 then
					fn17()
					fn19(v34)
				end

				if not (genv.Config and genv.Config.ResetCD == true and os.clock() - now3 >= 1.5) then
					return false
				end
				local busy = localPlayer3.Character and localPlayer3.Character:FindFirstChild("Busy")
				return not busy or busy.Value ~= true
			end)

			if n6 ~= v30 then
				return nil, "stopped"
			end
			local tbl16 = {}
			local v37, v38, v39 = ipairs(v35)
			local v40, v41, v42 = __cuongdz_forgprep(v37, v38, v39)

			while true do
				local v43 = table.pack(v40(v41, v42))
				v42 = v43[1]

				if not (v42 ~= nil) then
					break
				else
					local v44 = v43[2]

					if v44.lowest < v44.before then
						tbl16[#tbl16 + 1] = {
							name = v44.name,
							damage = v44.before - v44.lowest,
							distance = ((v44.root.Position - v34)).Magnitude,
						}
					end
				end
			end

			if n6 == v30 and not cuongdzInfRangeCaster.IsBlocked() and genv.Config and genv.Config.ResetCD == true and v31.Parent == localPlayer3.Character and v31.Health > 0 then
				v31.Health = 0
			end

			return { spot = v34, loaded = #v35, hits = tbl16 }
		end

		cuongdzInfRangeCaster.TimeUntilCast = function()
			local character = localPlayer3.Character and localPlayer3.Character:FindFirstChild(tbl13.Sword)
			local max = math.max
			local n7 = 0
			local settleTime = tbl13.SettleTime
			return max(n7, fn11() - settleTime - (character and 0 or 0.15))
		end

		cuongdzInfRangeCaster.Cast = function()
			if flag9 then
				return nil, "busy"
			end

			if cuongdzInfRangeCaster.IsBlocked() then
				return nil, "blocked"
			end

			if not fn9() then
				return nil, "dead"
			end

			if not fn10() then
				return nil, "no sword"
			end

			if cuongdzInfRangeCaster.TimeUntilCast() > 0 then
				return nil, "cooldown"
			end
			flag9 = true
			local ok, result, result2 = pcall(fn20, n6)
			flag9 = false
			if ok then
				return result, result2
			end
			fn17()
			return nil, tostring(result)
		end

		cuongdzInfRangeCaster.IsRunning = function()
			return flag8
		end

		cuongdzInfRangeCaster.Stop = function()
			n6 += 1
			flag8 = false
			fn17()
		end

		cuongdzInfRangeCaster.Start = function(arg373_1)
			local v30 = arg373_1

			if not flag8 then
				flag8 = true
				local v31 = n6

				task.spawn(function()
					while true do
						if not (n6 == v31) then
							return
						else
							if not fn9() then
								cuongdzInfRangeCaster.Stop()
								continue
							end

							if cuongdzInfRangeCaster.TimeUntilCast() > 0 or cuongdzInfRangeCaster.IsBlocked() then
								task.wait()
								continue
							end
							local v32, v33 = cuongdzInfRangeCaster.Cast()
							if n6 ~= v31 then
								break
							end

							if not v32 then
								if not (v33 == "no sword") then
									if v33 ~= "busy" and v33 ~= "blocked" then
										warn("[DH Z] " .. tostring(v33))
									end

									fn13(v31, 1)
								else
									warn("[DH Z] stopped: " .. v33)
									cuongdzInfRangeCaster.Stop()
								end
							elseif v30 then
								task.spawn(v30, v32)
							end
						end
					end
				end)

				return
			end
		end

		cuongdzInfRangeCaster.Destroy = function()
			cuongdzInfRangeCaster.Stop()

			if v29 then
				v29:Disconnect()
				v29 = nil
			end

			local str12 = "_CuongdzInfRangeCaster"
			local v30 = genv
			local str13 = "_CuongdzInfRangeAim"
			genv[str12] = nil
			v30[str13] = nil
		end

		genv._CuongdzInfRangeCaster = cuongdzInfRangeCaster
		return cuongdzInfRangeCaster
	end

	local genv = getgenv()
	local tbl13 = { Ready = false, Pending = false, Destroyed = false }
	local heartbeat = game:GetService("RunService").Heartbeat

	local function fn9(arg376_1, arg376_2, arg376_3, ...)
		local v29 = arg376_1
		local v30 = arg376_2
		local v31 = arg376_3
		local original = tbl13.Original

		if not tbl13.Destroyed and genv._CuongdzInfRangeActive then
			local magnitude = ((v30 - v31)).Magnitude

			if magnitude ~= magnitude or magnitude == 0 then
				local v32 = table.pack(original(v29, v30, v31, ...))
				heartbeat:Wait()
				return table.unpack(v32, 1, v32.n)
			end
		end

		return original(v29, v30, v31, ...)
	end

	local function fn10()
		local ok, result = pcall(function()
			local v29 = nil
			local v30 = getupvalues
			local getupvalues_ = v30

			if not v30 then
				getupvalues_ = debug and debug.getupvalues
			end

			local v31 = getupvalues_

			if type(hookfunction) ~= "function" or type(v31) ~= "function" or not debug or type(debug.info) ~= "function" then
				error("TrailCurve frame guard unsupported by this executor; original Z retained")
			end

			local effectContainer = game:GetService("ReplicatedStorage"):FindFirstChild("EffectContainer")
			local dragonheart = effectContainer and effectContainer:FindFirstChild("Dragonheart")
			local z = dragonheart and dragonheart:FindFirstChild("Z")

			if not z then
				error("Dragonheart Z effect module unavailable")
			end

			local module3 = require(z)

			if type(module3) ~= "function" then
				error("Dragonheart Z effect module changed")
			end

			local v32, v33, v34 = pairs(v31(module3))
			local v35, v36, v37 = __cuongdz_forgprep(v32, v33, v34)

			while true do
				local v38 = table.pack(v35(v36, v37))
				v37 = v38[1]

				if not (v37 ~= nil) then
					break
				else
					local v39 = v38[2]

					if type(v39) == "function" then
						local ok, result = pcall(debug.info, v39, "n")
						if ok and result == "TrailCurve" then
							v29 = v39
							break
						end
					end
				end
			end

			if not v29 then
				error("TrailCurve not found; original Z retained")
			end

			if not tbl13.Destroyed then
				tbl13.Original = hookfunction(v29, fn9)
				tbl13.Target = v29
				return
			end
		end)

		local str12 = "Pending"
		local v29 = tbl13
		local str13 = "Ready"
		tbl13[str12] = false
		v29[str13] = true

		if not ok then
			warn("[Cuongdz infRange frame guard] " .. tostring(result))
		end
	end

	local function fn11()
		if not (tbl13.Ready or tbl13.Pending) then
			tbl13.Pending = true
			task.spawn(fn10)
			return
		end
	end

	local function fn12()
		tbl13.Destroyed = true

		if tbl13.Target and tbl13.Original then
			pcall(hookfunction, tbl13.Target, tbl13.Original)
			tbl13.Target = nil
		end
	end

	local n6 = 0
	local n7 = 0
	local flag8 = false

	local function fn13()
		local v29 = localPlayer2
		local character = v29.Character
		if not character then
			return true
		end

		if v29:GetAttribute("InSafeZone") == true or character:GetAttribute("InSafeZone") == true or character:FindFirstChild("TempSafeZone") or character:FindFirstChildOfClass("ForceField") then
			return true
		end
		local now2 = os.clock()

		if (not safeZone or not safeZone.Parent) and now2 >= n6 then
			n6 = now2 + 0.5
			local playerGui = v29:FindFirstChild("PlayerGui")
			local main = playerGui

			if playerGui then
				main = playerGui:FindFirstChild("Main") or playerGui:FindFirstChild("Main (minimal)")
			end

			local v30 = main
			safeZone = v30 and v30:FindFirstChild("SafeZone", true) or nil
		end

		if safeZone and safeZone.Parent and safeZone:IsA("GuiObject") and safeZone.Visible then
			local flag9 = true
			local parent = safeZone.Parent

			while true do
				if parent and parent ~= v29 then
					local flag10 = parent:IsA("GuiObject") and not parent.Visible
					local flag11 = flag10

					if not flag10 then
						flag11 = parent:IsA("ScreenGui") and not parent.Enabled
					end

					if not flag11 then
						parent = parent.Parent
						continue
					else
						flag9 = false
						break
					end
				end

				break
			end

			if flag9 then
				return true
			end
		end

		if now2 >= n7 then
			n7 = now2 + 0.1
			flag8 = type(isInSafeZone) == "function" and isInSafeZone(v29) or false
		end

		return flag8
	end

	local v29 = fn8()
	local cuongdzInfRangeMode = { Active = false, Holding = false, Caster = v29 }
	local vector_ = Vector3.new(0, 0, -1)
	local tbl14 = {}
	local tbl15 = {}
	local tbl16 = {}
	local n8 = 0
	local n9 = 0
	local n10 = 0

	local tbl17 = {
		[1] = Enum.HumanoidStateType.FallingDown,
		[2] = Enum.HumanoidStateType.Ragdoll,
		[3] = Enum.HumanoidStateType.Physics,
		[4] = Enum.HumanoidStateType.Climbing,
		[5] = Enum.HumanoidStateType.GettingUp,
		[6] = Enum.HumanoidStateType.Freefall,
	}

	local function fn14()
		local character = localPlayer2.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
		if not (humanoid and humanoidRootPart and humanoid.Health > 0) then
			return
		end
		return character, humanoid, humanoidRootPart
	end

	cuongdzInfRangeMode.Enabled = function()
		local config = genv.Config
		return config ~= nil and config.infRange == true and genv._CuongdzRunning == true and flag3 == true and genv.AutoAimbot ~= false and not flag2
	end

	cuongdzInfRangeMode.Wanted = function()
		if not cuongdzInfRangeMode.Enabled() then
			return false
		end
		local v30 = fn14()
		local backpack = localPlayer2:FindFirstChildOfClass("Backpack")
		local flag9 = v30 ~= nil
		local v31 = flag9

		if flag9 then
			local flag10 = v30:FindFirstChild("Dragonheart") ~= nil
			local flag11 = flag10

			if not flag10 then
				flag11 = backpack ~= nil and backpack:FindFirstChild("Dragonheart") ~= nil
			end

			v31 = flag11
		end

		return v31
	end

	local function fn15(arg385_1, arg385_2)
		local v30 = arg385_1
		local v31 = arg385_2

		if v30.Parent then
			v30.Enabled = v31
		end
	end

	local function fn16()
		if not cuongdzInfRangeMode.Active or cuongdzInfRangeMode.Holding or not v10 or not v10.Parent then
			return
		end

		if not hopSkyAlign or not hopSkyAlign.Parent or not hopSkyTargetAtt or not hopSkyTargetAtt.Parent then
			return
		end
		local max = math.max
		local n11 = 1000
		local n12 = tonumber(genv.Config and genv.Config.SkyHopHeight) or 2000
		local position2 = v10.Position
		local str12 = "WorldPosition"
		local z = position2.Z
		hopSkyTargetAtt[str12] = Vector3.new(position2.X, position2.Y + max(n11, n12), z)
		hopSkyAlign.Enabled = true
		local tpBodyGyro = v10:FindFirstChild("TP_BodyGyro")

		if tpBodyGyro then
			tpBodyGyro.CFrame = CFrame.new(position2, position2 + vector_)
		end
	end

	v29.BeforeHold = function(arg387_1, arg387_2)
		local v30 = arg387_1
		local str12 = "Holding"
		local v31 = genv
		local str13 = "_CuongdzInfRangeHolding"
		cuongdzInfRangeMode[str12] = true
		v31[str13] = true
		table.clear(tbl16)
		local v32, v33, v34 = ipairs(v30:GetDescendants())
		local v35, v36, v37 = __cuongdz_forgprep(v32, v33, v34)

		while true do
			local v38 = table.pack(v35(v36, v37))
			v37 = v38[1]

			if not (v37 ~= nil) then
				break
			else
				local v39 = v38[2]

				if v39:IsA("AlignPosition") then
					tbl16[v39] = v39.Enabled
					v39.Enabled = false
				end
			end
		end
	end

	v29.AfterRelease = function(arg388_1, arg388_2)
		local v30 = arg388_1
		local v31 = arg388_2
		local v32, v33, v34 = pairs(tbl16)
		local v35, v36, v37 = __cuongdz_forgprep(v32, v33, v34)

		while true do
			local v38 = table.pack(v35(v36, v37))
			v37 = v38[1]

			if not (v37 ~= nil) then
				break
			else
				pcall(fn15, v38[1], v38[2])
			end
		end

		table.clear(tbl16)
		local str12 = "Holding"
		local v38 = genv
		local str13 = "_CuongdzInfRangeHolding"
		cuongdzInfRangeMode[str12] = false
		v38[str13] = false

		if cuongdzInfRangeMode.Active and v30 == v10 and v31 and v31.Health > 0 then
			v31.PlatformStand = true
			fn16()
			v30.AssemblyLinearVelocity = Vector3.new(0, hopSkyAlign and hopSkyAlign.MaxVelocity or n, 0)
		end
	end

	v29.IsBlocked = function()
		if fn13() then
			genv._CuongdzInfRangeStatus = "Waiting: Safe zone"
			return true
		end
		local flag9 = not cuongdzInfRangeMode.Active or not cuongdzInfRangeMode.Wanted() or not tbl13.Ready
		local flag10 = flag9

		if not flag9 then
			flag10 = not (genv._CuongdzBusoReady and genv._CuongdzBusoReady())
		end

		return flag10 or _G.IsGravityTPActive == true or flag6 or genv._CuongdzPreloadingGravityUI == true
	end

	local function fn17(arg390_1)
		local v30 = arg390_1
		genv._CuongdzInfRangeLastResult = v30
		genv._CuongdzInfRangeStatus = string.format("Dragonheart Z: %d/%d loaded targets", #v30.hits, v30.loaded)
	end

	cuongdzInfRangeMode.Stop = function()
		v29.Stop()

		if connection3 then
			connection3:Disconnect()
			connection3 = nil
		end

		if not cuongdzInfRangeMode.Active then
			local str12 = "_CuongdzInfRangeActive"
			local v30 = genv
			local str13 = "_CuongdzInfRangeHolding"
			genv[str12] = false
			v30[str13] = false
			return
		end

		if hopSkyAlign and hopSkyAlign.Parent then
			hopSkyAlign.Enabled = false
		end

		local v30, v31, v32 = pairs(tbl15)
		local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

		while true do
			local v36 = table.pack(v33(v34, v35))
			v35 = v36[1]

			if not (v35 ~= nil) then
				break
			else
				pcall(fn15, v36[1], v36[2])
			end
		end

		table.clear(tbl15)
		local v36, v37, v38 = ipairs(tbl14)
		local v39, v40, v41 = __cuongdz_forgprep(v36, v37, v38)

		while true do
			local v42 = table.pack(v39(v40, v41))
			v41 = v42[1]

			if not (v41 ~= nil) then
				break
			else
				local v43 = v42[2]

				if v43.Parent then
					v43:Destroy()
				end
			end
		end

		table.clear(tbl14)

		if v11 and v11.Parent then
			v11.PlatformStand = platformStand
			local v42, v43, v44 = ipairs(tbl17)
			local v45, v46, v47 = __cuongdz_forgprep(v42, v43, v44)

			while true do
				local v48 = table.pack(v45(v46, v47))
				v47 = v48[1]

				if not (v47 ~= nil) then
					break
				else
					v11:SetStateEnabled(v48[2], tbl6[v48[1]])
				end
			end
		end

		if v10 and v10.Parent then
			local str12 = "AssemblyLinearVelocity"
			local v42 = v10
			local str13 = "AssemblyAngularVelocity"
			local vector_2 = Vector3.zero
			v10[str12] = Vector3.zero
			v42[str13] = vector_2
		end

		local str12 = "Active"
		local v42 = cuongdzInfRangeMode
		local str13 = "Holding"
		cuongdzInfRangeMode[str12] = false
		v42[str13] = false
		local str14 = "_CuongdzInfRangeActive"
		local v43 = genv
		local str15 = "_CuongdzInfRangeHolding"
		genv[str14] = false
		v43[str15] = false
		v10 = nil
		v11 = nil
		hopSkyAlign = nil
		hopSkyTargetAtt = nil
		v13 = nil
		local v44 = game
		local z = Enum.KeyCode.Z
		local v45 = game
		pcall(game:GetService("VirtualInputManager").SendKeyEvent, v44:GetService("VirtualInputManager"), false, z, false, v45)
	end

	local function fn18(arg392_1, arg392_2, arg392_3)
		local v30 = arg392_1
		local v31 = arg392_2
		local v32 = arg392_3

		if v9 then
			v9:Cancel()
			v9 = nil
		end

		if connection2 then
			connection2:Disconnect()
			connection2 = nil
		end

		if genv._CuongdzTPHeartbeatConn then
			genv._CuongdzTPHeartbeatConn:Disconnect()
			genv._CuongdzTPHeartbeatConn = nil
		end

		genv._CuongdzTPConn = nil
		local str12 = "Cuongdz_LockTween"
		local v33 = _G
		local str13 = "Cuongdz_LastBlingCF"
		local v34 = _G
		local str14 = "IsSkyHopping"
		_G[str12] = false
		v33[str13] = nil
		v34[str14] = false
		genv._SafeJumped = false
		v10 = v32
		v11 = v31
		local backpack = localPlayer2:FindFirstChildOfClass("Backpack")
		local dragonheart = v30:FindFirstChild("Dragonheart")
		local dragonheart2 = dragonheart

		if not dragonheart then
			dragonheart2 = backpack and backpack:FindFirstChild("Dragonheart")
		end

		local v35 = dragonheart2

		if v35 and v35.Parent ~= v30 then
			v31:EquipTool(v35)
		end

		local y = v32.Position.Y
		local v36 = table.pack(os.clock())
		n9 = y
		n10 = v36[1]
		platformStand = v31.PlatformStand
		tbl6 = {}
		local v37, v38, v39 = ipairs(tbl17)
		local v40, v41, v42 = __cuongdz_forgprep(v37, v38, v39)

		while true do
			local v43 = table.pack(v40(v41, v42))
			v42 = v43[1]

			if not (v42 ~= nil) then
				break
			else
				tbl6[v43[1]] = v31:GetStateEnabled(v43[2])
			end
		end

		local v43, v44, v45 = ipairs(v32:GetDescendants())
		local v46, v47, v48 = __cuongdz_forgprep(v43, v44, v45)

		while true do
			local v49 = table.pack(v46(v47, v48))
			v48 = v49[1]

			if not (v48 ~= nil) then
				break
			else
				local v50 = v49[2]

				if v50:IsA("AlignPosition") then
					tbl15[v50] = v50.Enabled
					v50.Enabled = false
				end
			end
		end

		local tbl18 = {}
		local v49, v50, v51 = ipairs({ [1] = "TP_BodyGyro", [2] = "HopSkyRootAtt", [3] = "HopSkyAlign" })
		local v52, v53, v54 = __cuongdz_forgprep(v49, v50, v51)

		while true do
			local v55 = table.pack(v52(v53, v54))
			v54 = v55[1]

			if not (v54 ~= nil) then
				break
			else
				local v56 = v55[2]
				tbl18[v56] = v32:FindFirstChild(v56)
			end
		end

		local hopSkyTargetAtt2 = workspace.Terrain:FindFirstChild("HopSkyTargetAtt")
		local str15 = "Active"
		local v55 = genv
		local str16 = "_CuongdzInfRangeActive"
		cuongdzInfRangeMode[str15] = true
		v55[str16] = true
		local lookVector = v32.CFrame.LookVector
		local vector_2 = Vector3.new(lookVector.X, 0, lookVector.Z)
		vector_ = vector_2.Magnitude > 0.001 and vector_2.Unit or Vector3.new(0, 0, -1)
		local n11 = v32.Position + Vector3.new(0, 1000, 0)
		v32.CFrame = CFrame.new(n11, n11 + vector_)
		local str17 = "AssemblyLinearVelocity"
		local str18 = "AssemblyAngularVelocity"
		local vector_3 = Vector3.zero
		v32[str17] = Vector3.zero
		v32[str18] = vector_3
		n9 = v32.Position.Y
		flyToSkySafety(v32.Position.Y + math.max(1000, tonumber(genv.Config.SkyHopHeight) or 2000))
		hopSkyAlign = v32:FindFirstChild("HopSkyAlign")
		hopSkyTargetAtt = workspace.Terrain:FindFirstChild("HopSkyTargetAtt")
		local v56, v57, v58 = ipairs({ [1] = "TP_BodyGyro", [2] = "HopSkyRootAtt", [3] = "HopSkyAlign" })
		local v59, v60, v61 = __cuongdz_forgprep(v56, v57, v58)

		while true do
			local v62 = table.pack(v59(v60, v61))
			v61 = v62[1]

			if not (v61 ~= nil) then
				break
			else
				local v63 = v62[2]
				local v64 = v32:FindFirstChild(v63)

				if v64 and not tbl18[v63] then
					tbl14[#tbl14 + 1] = v64
				end
			end
		end

		if hopSkyTargetAtt and not hopSkyTargetAtt2 then
			tbl14[#tbl14 + 1] = hopSkyTargetAtt
		end

		connection3 = game:GetService("RunService").Stepped:Connect(fn16)
		fn16()
		fn11()
	end

	cuongdzInfRangeMode.Step = function()
		if not cuongdzInfRangeMode.Wanted() then
			if cuongdzInfRangeMode.Active then
				cuongdzInfRangeMode.Stop()
			end

			local v30 = cuongdzInfRangeMode.Enabled()
			genv._CuongdzInfRangeActive = v30
			return v30
		end

		local v30, v31, v32 = fn14()

		if genv._CuongdzEnsureBuso then
			genv._CuongdzEnsureBuso()
		end

		if cuongdzInfRangeMode.Active and v32 ~= v10 then
			cuongdzInfRangeMode.Stop()
		end

		if not cuongdzInfRangeMode.Active then
			if _G.IsGravityTPActive or flag6 or genv._CuongdzPreloadingGravityUI then
				return true
			end
			fn18(v30, v31, v32)
		end

		local now2 = os.clock()

		if not v29.IsRunning() and now2 >= n10 and v32.Position.Y >= n9 + 50 then
			v29.Start(fn17)
		end

		if now2 >= n8 and getRandomPlayer then
			n8 = now2 + 0.5
			v = getRandomPlayer()
			local str12 = "CurrentTargetPlayer"
			local v33 = genv
			local str13 = "targ"
			local v34 = v
			genv[str12] = v
			v33[str13] = v34
			genv.CurrentTargetPart = v and v.Character and v.Character:FindFirstChild("HumanoidRootPart") or nil

			if not v then
				v13 = v13 or now2

				if now2 - v13 >= 2 and hopServer then
					local attribute = v30:GetAttribute("InCombat")

					if not (attribute == true or attribute == 1 or attribute == "1") or now2 - v13 >= 60 then
						cuongdzInfRangeMode.Stop()
						hopServer()
					end
				end
			else
				v13 = nil
			end
		end

		return true
	end

	cuongdzInfRangeMode.Destroy = function()
		cuongdzInfRangeMode.Stop()
		fn12()
		v29.Destroy()

		if v12 and v12 ~= coroutine.running() then
			pcall(task.cancel, v12)
		end

		v12 = nil
	end

	genv._CuongdzInfRangeMode = cuongdzInfRangeMode

	local function fn19()
		if cuongdzInfRangeMode.Active then
			cuongdzInfRangeMode.Step()
		end
	end

	local thread2 = task.spawn(function()
		while genv._CuongdzRunning do
			local ok, result = pcall(fn19)

			if not ok then
				cuongdzInfRangeMode.Stop()
				warn("[Cuongdz infRange] " .. tostring(result))
			end

			task.wait(0.05)
		end

		cuongdzInfRangeMode.Stop()
	end)

	table.insert(genv._CuongdzExtraThreads, thread2)

	hopServer = function()
		if flag2 then
			return
		end
		flag2 = true

		if getgenv()._CuongdzInfRangeMode then
			getgenv()._CuongdzInfRangeMode.Stop()
		end

		v = nil

		if connection2 then
			connection2:Disconnect()
			connection2 = nil
		end

		DisableNoclip()

		task.spawn(function()
			if not (getgenv().Config and getgenv().Config.Reset) then
				notify("Hop System", "Moving to safety...", 3)
				_G.DisableSpecialTP = true
				flyToSkySafety(3500)

				if risk() then
					notify("Hop System", "Risk detected! Waiting to clear...", 4)

					while risk() do
						pcall(function()
							local character = localPlayer2.Character
							local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

							if humanoidRootPart and humanoidRootPart.Position.Y < 3000 then
								flyToSkySafety(3500)
							end
						end)

						task.wait(1)
					end

					notify("Hop System", "Risk cleared! Ready to hop...", 2)
				end
			end

			local flag9 = getgenv().Config and getgenv().Config["Hop API"] == true
			local v30 = GetConfiguredHopRegion()

			if not flag9 then
				notify("Hop System", "Reading hub servers & searching " .. v30 .. "...", 3)

				pcall(function()
					localPlayer2.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = string.lower(v30) == "all" and "" or v30
				end)
			else
				notify("Hop System", "Searching lowest-ping servers via Roblox API...", 3)
			end

			local v31 = getBackendHubJobIds()

			local function fn20(arg401_1)
				local v32 = arg401_1
				local now2 = tick()

				while true do
					local cuongdzRunning = flag2 and getgenv()._CuongdzRunning
					local flag10 = cuongdzRunning

					if cuongdzRunning then
						flag10 = tick() - now2 < (v32 or 4.5)
					end

					if not flag10 then
						return true
					end
					fn3()
					if _G.Cuongdz_TeleportFailed then
						break
					end
					task.wait(0.15)
				end

				_G.Cuongdz_TeleportFailed = false
				return false
			end

			local id, serverRegions, v32, v33

			while flag2 and getgenv()._CuongdzRunning do
				fn3()
				if risk() then
					task.wait(1)
					continue
				end
				id = nil
				local v34 = nil
				serverRegions = v30

				if not flag9 then
					while #getgenv().SavedServers > 0 do
						local v35 = table.remove(getgenv().SavedServers, 1)

						if v35 and v35 ~= game.JobId and not v31[v35] and not tbl11[v35] then
							id = v35
							serverRegions = getgenv().ServerRegions and getgenv().ServerRegions[v35] or v30
							break
						end
					end

					if not id then
						notify("Hop System", "Scanning " .. v30 .. " servers...", 2)
						local n11 = 100
						local n12 = 1
						local n13 = 1

						while if n12 > 0 then n13 <= n11 else n13 >= n11 do
							v32 = n13

							if not (not flag2 or not getgenv()._CuongdzRunning or risk()) then
								local ok, result = pcall(function()
									return game.ReplicatedStorage.__ServerBrowser:InvokeServer(v32)
								end)

								if ok and type(result) == "table" then
									local v35, v36, v37 = pairs(result)
									local v38, v39, v40 = __cuongdz_forgprep(v35, v36, v37)

									while true do
										local v41 = table.pack(v38(v39, v40))
										v40 = v41[1]

										if not (v40 ~= nil) then
											break
										else
											local v42 = v41[1]
											local v43 = v41[2]
											local n14 = tonumber(v43.Count) or 0

											if not (not (v42 ~= game.JobId and not v31[v42] and not tbl11[v42] and n14 >= 8 and n14 <= 11) or not IsRegionMatch(v43.Region)) then
												local n15 = tonumber(v43.Bounty) or 0

												if n15 == 0 or n15 > n14 * 1200000 then
													id = v42
													serverRegions = tostring(v43.Region or v30)
													break
												end
											end
										end
									end
								end

								if not id then
									task.wait(0.08)
									n13 += n12
									continue
								else
									if not risk(true) then
										tbl11[id] = true
										_G.Cuongdz_TeleportFailed = false
										local str12 = "CurrentServerRegion"
										getgenv()[str12] = serverRegions

										pcall(function()
											writefile("CuongdzHub_DataBounty/CurrentRegion.txt", serverRegions)
										end)

										notify("Hop System", "Teleporting to " .. tostring(serverRegions) .. " | JobId: " .. tostring(id), 4)

										pcall(function()
											game.ReplicatedStorage.__ServerBrowser:InvokeServer("teleport", id)
										end)

										fn20(5)
									end

									break
								end
							end

							break
						end
					else
						if risk(true) then
							continue
						end
						tbl11[id] = true
						_G.Cuongdz_TeleportFailed = false
						local str12 = "CurrentServerRegion"
						getgenv()[str12] = serverRegions

						pcall(function()
							writefile("CuongdzHub_DataBounty/CurrentRegion.txt", serverRegions)
						end)

						notify("Hop System", "Teleporting to " .. tostring(serverRegions) .. " | JobId: " .. tostring(id), 4)

						pcall(function()
							game.ReplicatedStorage.__ServerBrowser:InvokeServer("teleport", id)
						end)

						fn20(5)
					end
				else
					while #getgenv().SavedApiServers > 0 do
						local v35 = table.remove(getgenv().SavedApiServers, 1)

						if v35 and v35.id and v35.id ~= game.JobId and not v31[v35.id] and not tbl11[v35.id] then
							id = v35.id
							v34 = v35
							break
						end
					end

					if not id and getgenv()._CuongdzFetchApiServers then
						notify("Hop System", "Fetching fresh API servers (PlaceId " .. tostring(game.PlaceId) .. ")...", 2)
						pcall(getgenv()._CuongdzFetchApiServers, v31, 5, 8, false)

						while #getgenv().SavedApiServers > 0 do
							local v35 = table.remove(getgenv().SavedApiServers, 1)

							if v35 and v35.id and v35.id ~= game.JobId and not v31[v35.id] and not tbl11[v35.id] then
								id = v35.id
								v34 = v35
								break
							end
						end
					end

					if not id then
						local n11 = 50
						local n12 = 1
						local n13 = 1

						while if n12 > 0 then n13 <= n11 else n13 >= n11 do
							v33 = n13

							if not (not flag2 or not getgenv()._CuongdzRunning or risk()) then
								local ok, result = pcall(function()
									return game.ReplicatedStorage.__ServerBrowser:InvokeServer(v33)
								end)

								if ok and type(result) == "table" then
									local v35, v36, v37 = pairs(result)
									local v38, v39, v40 = __cuongdz_forgprep(v35, v36, v37)

									while true do
										local v41 = table.pack(v38(v39, v40))
										v40 = v41[1]

										if not (v40 ~= nil) then
											break
										else
											local v42 = v41[1]
											local n14 = tonumber((v41[2]).Count) or 0
											if v42 ~= game.JobId and not v31[v42] and not tbl11[v42] and n14 >= 8 and n14 <= 11 then
												id = v42
												break
											end
										end
									end
								end

								if not id then
									task.wait(0.08)
									n13 += n12
									continue
								else
									if not risk(true) then
										tbl11[id] = true
										_G.Cuongdz_TeleportFailed = false
										notify("Hop System", "Fallback __ServerBrowser -> " .. tostring(id), 4)

										pcall(function()
											game.ReplicatedStorage.__ServerBrowser:InvokeServer("teleport", id)
										end)

										fn20(4.5)
									end

									break
								end
							end

							break
						end
					else
						if risk(true) then
							continue
						end
						tbl11[id] = true
						_G.Cuongdz_TeleportFailed = false
						local str12 = v34 and v34.ping and tostring(math.floor(v34.ping)) .. "ms" or "?"
						notify("Hop System", "API Hop: " .. (v34 and v34.playing and tostring(v34.playing) .. "p" or "?") .. " | " .. str12 .. " | " .. tostring(id), 4)

						pcall(function()
							game.ReplicatedStorage.__ServerBrowser:InvokeServer("teleport", id)
						end)

						fn20(4.5)
					end
				end

				task.wait(0.25)
			end

			flag2 = false
		end)
	end

	local str12 = "_CuongdzTeleportFailConn"

	getgenv()[str12] = game:GetService("TeleportService").TeleportInitFailed:Connect(function(arg410_1, arg410_2, arg410_3)
		if arg410_2 or arg410_3 then
			_G.Cuongdz_TeleportFailed = true
			task.defer(fn3)
			task.delay(0.15, fn3)

			if not flag2 then
				task.delay(1.5, function()
					if hopServer and getgenv()._CuongdzRunning then
						hopServer()
					end
				end)
			end
		end
	end)

	pcall(function()
		local coreGui = Services.CoreGui or game:GetService("CoreGui")
		local robloxPromptGui = coreGui and coreGui:FindFirstChild("RobloxPromptGui")

		if robloxPromptGui then
			local str13 = "_CuongdzPromptWatchConn"
			local descendantAdded = robloxPromptGui.DescendantAdded

			getgenv()[str13] = descendantAdded:Connect(function(arg413_1)
				if arg413_1.Name == "ErrorPrompt" then
					task.wait(0.1)
					fn3()
				end
			end)
		end
	end)
end

do
	local tbl11 = {
		["kitsune-kitsune"] = true,
		["buddha-buddha"] = true,
		["yeti-yeti"] = true,
		["gas-gas"] = true,
		["dragon-dragon"] = true,
		["t-rex-t-rex"] = true,
		["leopard-leopard"] = true,
		["tiger-tiger"] = true,
		["mammoth-mammoth"] = true,
		["venom-venom"] = true,
		["phoenix-phoenix"] = true,
		["pain-pain"] = true,
		["magnet-magnet"] = true,
		["falcon-falcon"] = true,
		["diamond-diamond"] = true,
		["creation-creation"] = true,
	}

	local tbl12 = {
		YetiRig = "char",
		TRex = "char",
		Dragon = "char",
		DragonHybrid = "char",
		PainTransformed = "char",
		Buddha = "hrp",
		Buddha2 = "hrp",
		GasRig = "char",
		Kitsune = "char",
		MagnetRig = "char",
		TigerRig = "char",
		Phoenix = "char",
		Phoenix2 = "char",
		DogHouseForm = "char",
		LeopardRig = "char",
		HydraRig = "char",
		Mammoth = "char",
		FalconBody = "char",
		BuilderMode = "char",
		DiamondBody = "char",
	}

	local flag7 = false

	local function fn3(arg414_1)
		local v29 = arg414_1
		if type(v29) ~= "string" then
			return false
		end
		local v30 = string.lower(v29)
		if tbl11[v30] then
			return true
		end

		if not tbl11[v30 .. "-" .. v30] then
			return false
		end
		return true
	end

	local function fn4(arg415_1)
		local v29 = arg415_1
		if not v29 then
			return false
		end

		if not flag7 then
			flag7 = true
			local util = replicatedStorage:FindFirstChild("Util")
			local isTransformed = util and util:FindFirstChild("IsTransformed")

			if isTransformed and isTransformed:IsA("ModuleScript") then
				local ok, result = pcall(require, isTransformed)

				if ok and type(result) == "function" then
					v14 = result
				end
			end
		end

		if v14 then
			local ok, result = pcall(v14, v29, false, true)
			if ok then
				return result == true
			end
		end

		local character = v29.Character
		if not character then
			return false
		end
		local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
		local v30, v31, v32 = pairs(tbl12)
		local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

		while true do
			local v36 = table.pack(v33(v34, v35))
			v35 = v36[1]

			if not (v35 ~= nil) then
				return false
			else
				local v37 = v36[1]

				if not (v36[2] == "hrp") then
					if not character:FindFirstChild(v37) then
						continue
					end
					return true
				end

				if not (humanoidRootPart and humanoidRootPart:FindFirstChild(v37)) then
					continue
				end
				break
			end
		end

		return true
	end

	local function fn5(arg416_1, arg416_2)
		local v29 = arg416_1
		local v30 = arg416_2
		if not v29 then
			return false
		end
		local v31, v32, v33 = ipairs(v29:GetChildren())
		local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

		while true do
			local v37 = table.pack(v34(v35, v36))
			v36 = v37[1]

			if not (v36 ~= nil) then
				return false
			else
				local v38 = string.lower((v37[2]).Name)
				if not (v38 == v30 or string.find(v38, v30, 1, true)) then
					continue
				end
				break
			end
		end

		return true
	end

	isPlayerSkippedByFruit = function(arg417_1)
		local v29 = arg417_1
		if not v29 then
			return false
		end
		local skipIfUse = getgenv().Config and getgenv().Config.SkipIfUse or {}
		local backpack = v29:FindFirstChild("Backpack")
		local character = v29.Character
		local flag8 = false
		local flag9 = false
		local v30, v31, v32 = pairs(skipIfUse)
		local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

		while true do
			local v36 = table.pack(v33(v34, v35))
			v35 = v36[1]

			if not (v35 ~= nil) then
				return false
			else
				local v37 = v36[1]
				if not v36[2] then
					continue
				end
				local v38 = string.lower(tostring(v37))
				if not (fn5(backpack, v38) or fn5(character, v38)) then
					continue
				end

				if not fn3(v37) then
					return true
				end

				if not flag8 then
					flag8 = true
					flag9 = fn4(v29)
				end

				if not flag9 then
					continue
				end
				break
			end
		end

		return true
	end
end

getPlayersWithFruit = function()
	local tbl11 = {}
	local v29, v30, v31 = ipairs(Players:GetPlayers())
	local v32, v33, v34 = __cuongdz_forgprep(v29, v30, v31)

	while true do
		local v35 = table.pack(v32(v33, v34))
		v34 = v35[1]

		if not (v34 ~= nil) then
			break
		else
			local v36 = v35[2]

			if isPlayerSkippedByFruit(v36) then
				table.insert(tbl11, v36.Name)
			end
		end
	end

	return tbl11
end

do
	local tbl11 = {
		human = "Human",
		mink = "Mink",
		skypiea = "Skypiea",
		shark = "Shark",
		cyborg = "Cyborg",
		ghoul = "Ghoul",
		draco = "Draco",
	}

	getActiveV4PlayersByRace = function(arg419_1)
		local v29 = arg419_1
		if not v29 or typeof(v29) ~= "string" then
			return {}
		end
		local v30 = tbl11[string.lower(string.gsub(v29, "%s+", ""))]
		if not v30 then
			return {}
		end
		local tbl12 = {}
		local v31, v32, v33 = ipairs(Players:GetPlayers())
		local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

		while true do
			local v37 = table.pack(v34(v35, v36))
			v36 = v37[1]

			if not (v36 ~= nil) then
				break
			else
				local v38 = v37[2]
				local character = v38.Character

				if character then
					local raceTransformed = character:FindFirstChild("RaceTransformed")
					local flag7 = false

					if raceTransformed then
						if not raceTransformed:IsA("ValueBase") then
							flag7 = true
						else
							flag7 = raceTransformed.Value == true
						end
					end

					if flag7 then
						local race = v38:FindFirstChild("Data") and v38.Data:FindFirstChild("Race")

						if race and race:IsA("ValueBase") then
							local str11 = string.lower(string.gsub(tostring(race.Value), "%s+", ""))

							if str11 == "fishman" then
								str11 = "shark"
							end

							if tbl11[str11] == v30 then
								table.insert(tbl12, v38.Name)
							end
						end
					end
				end
			end
		end

		return tbl12
	end

	isInSoloPvp = function(arg420_1)
		return isInFriendlyOrArenaPvp(arg420_1)
	end

	local n6 = 0
	local tbl12 = {}

	hasBuddySword = function(arg421_1)
		local v29 = arg421_1
		local backpack = v29:FindFirstChild("Backpack")
		local character = v29.Character

		if backpack then
			local v30, v31, v32 = pairs(backpack:GetChildren())
			local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)
			local exitTo = nil

			while true do
				local v36 = table.pack(v33(v34, v35))
				v35 = v36[1]

				if not (v35 ~= nil) then
					exitTo = 1
					break
				else
					local v37 = v36[2]
					if not (v37:IsA("Tool") and string.find(string.lower(v37.Name), "buddy sword")) then
						continue
					end
					break
				end
			end

			if exitTo ~= 1 then
				return true
			end
		end

		if character then
			local v30, v31, v32 = pairs(character:GetChildren())
			local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

			while true do
				local v36 = table.pack(v33(v34, v35))
				v35 = v36[1]

				if not (v35 ~= nil) then
					return false
				else
					local v37 = v36[2]
					if not (v37:IsA("Tool") and string.find(string.lower(v37.Name), "buddy sword")) then
						continue
					end
					break
				end
			end

			return true
		end

		return false
	end

	local flag7 = false

	refreshApiCacheAsync = function()
		if not (flag7 or tick() - n6 <= 30) then
			flag7 = true
			n6 = tick()

			task.spawn(function()
				pcall(function()
					local str11 = "http://103.252.137.160:3000/multi/api/Bounty"
					local request_ = syn and syn.request or request
					local str12 = "iemnacutez.19.09.2011"
					local str13 = "BountyTrack"
					local n7 = math.floor(os.time())
					local hash = syn and syn.crypt and syn.crypt.hash
					local hash2 = hash

					if not hash then
						hash2 = crypt and crypt.hash
					end

					local v29 = hash2
					local str14 = ""

					if v29 then
						str14 = v29(tostring(n7) .. str13 .. str12, "sha256")
					end

					if request_ then
						local v30 = request_({
							Url = str11,
							Method = "GET",
							Headers = {
								["Content-Type"] = "application/json",
								["x-group"] = str13,
								["x-timestamp"] = tostring(n7),
								["x-signature"] = str14,
							},
						})

						if v30 and v30.StatusCode == 200 then
							tbl12 = Services.HttpService:JSONDecode(v30.Body) or {}
						end
					end
				end)

				flag7 = false
			end)

			return
		end
	end

	buildScanContext = function()
		local n7 = nil
		refreshApiCacheAsync()
		local tbl13 = {}
		local v29, v30, v31 = ipairs(getPlayersWithFruit())
		local v32, v33, v34 = __cuongdz_forgprep(v29, v30, v31)

		while true do
			local v35 = table.pack(v32(v33, v34))
			v34 = v35[1]

			if not (v34 ~= nil) then
				break
			else
				tbl13[v35[2]] = true
			end
		end

		local avoidPlayerV4 = getgenv().Config and getgenv().Config.avoidPlayerV4

		if avoidPlayerV4 and avoidPlayerV4.Enabled == true and type(avoidPlayerV4.TransformRace) == "table" then
			local v35, v36, v37 = ipairs(avoidPlayerV4.TransformRace)
			local v38, v39, v40 = __cuongdz_forgprep(v35, v36, v37)

			while true do
				local v41 = table.pack(v38(v39, v40))
				v40 = v41[1]

				if not (v40 ~= nil) then
					break
				else
					local v42, v43, v44 = ipairs(getActiveV4PlayersByRace(v41[2]))
					local v45, v46, v47 = __cuongdz_forgprep(v42, v43, v44)

					while true do
						local v48 = table.pack(v45(v46, v47))
						v47 = v48[1]

						if not (v47 ~= nil) then
							break
						else
							tbl13[v48[2]] = true
						end
					end
				end
			end
		end

		local v35, v36, v37 = pairs(tbl12)
		local v38, v39, v40 = __cuongdz_forgprep(v35, v36, v37)

		while true do
			local v41 = table.pack(v38(v39, v40))
			v40 = v41[1]

			if not (v40 ~= nil) then
				break
			else
				local v42 = v41[1]
				local v43 = v41[2]
				local str11 = tostring(type(v43) == "table" and v43.Name or v42)
				tbl13[string.lower(str11)] = true

				if type(v43) == "table" and v43.Target and str11 ~= localPlayer2.Name then
					tbl13[string.lower(tostring(v43.Target))] = true
				end
			end
		end

		local tbl14 = {}
		local enemies = workspace:FindFirstChild("Enemies")

		if enemies then
			local v41, v42, v43 = ipairs(enemies:GetChildren())
			local v44, v45, v46 = __cuongdz_forgprep(v41, v42, v43)

			while true do
				local v47 = table.pack(v44(v45, v46))
				v46 = v47[1]

				if not (v46 ~= nil) then
					break
				else
					local v48 = v47[2]

					if v48.Name == "Order" and v48:FindFirstChild("HumanoidRootPart") then
						table.insert(tbl14, v48.HumanoidRootPart.Position)
					end
				end
			end
		end

		local map = workspace:FindFirstChild("Map")
		local waterBasePlane = map and map:FindFirstChild("WaterBase-Plane")

		if waterBasePlane then
			n7 = waterBasePlane.Position.Y + waterBasePlane.Size.Y / 2
		end

		local data = localPlayer2:FindFirstChild("Data")

		return {
			skipMap = tbl13,
			orderPositions = tbl14,
			waterY = n7,
			myLv = data and data:FindFirstChild("Level") and data.Level.Value or 0,
		}
	end

	isValidTarget = function(arg426_1, arg426_2)
		local v29 = arg426_1
		local v30 = arg426_2
		if v29 == localPlayer2 then
			return false
		end

		if tbl8[v29.Name] then
			return false
		end

		if not v29.Character then
			return false
		end
		local humanoidRootPart = v29.Character:FindFirstChild("HumanoidRootPart")
		local humanoid = v29.Character:FindFirstChildOfClass("Humanoid")
		if not humanoidRootPart or not humanoid or humanoid.Health <= 0 then
			return false
		end

		if localPlayer2.Team and localPlayer2.Team.Name == "Marines" then
			if v29.Team and v29.Team.Name == "Marines" then
				return false
			end
		end

		if isAlliedWithLocal(v29) then
			return false
		end
		local v31 = v30 or buildScanContext()
		local v32 = string.lower(v29.Name)
		if v31.skipMap[v29.Name] or v31.skipMap[v32] then
			return false
		end

		if hasBuddySword(v29) then
			return false
		end
		local data = v29:FindFirstChild("Data")
		local avoidRace = getgenv().Config and getgenv().Config.avoidRace

		if avoidRace and avoidRace.Enabled == true and type(avoidRace.Race) == "table" then
			local race = data and data:FindFirstChild("Race")

			if race and race:IsA("ValueBase") then
				local str11 = string.lower(string.gsub(tostring(race.Value), "%s+", ""))

				if str11 == "fishman" then
					str11 = "shark"
				end

				local v33 = tbl11[str11] or str11
				local v34, v35, v36 = ipairs(avoidRace.Race)
				local v37, v38, v39 = __cuongdz_forgprep(v34, v35, v36)
				local exitTo = nil

				while true do
					local v40 = table.pack(v37(v38, v39))
					v39 = v40[1]

					if not (v39 ~= nil) then
						exitTo = 1
						break
					else
						local v41 = v40[2]

						if not (typeof(v41) == "string") then
							continue
						else
							local str12 = string.lower(string.gsub(v41, "%s+", ""))

							if str12 == "fishman" then
								str12 = "shark"
							end

							if not (v33 == (tbl11[str12] or str12)) then
								continue
							end
						end

						break
					end
				end

				if exitTo ~= 1 then
					return false
				end
			end
		end

		local n7 = data and data:FindFirstChild("Level") and data.Level.Value or 0
		if n7 > 0 and n7 < 20 then
			return false
		end

		if math.abs(v31.myLv - n7) > 500 then
			return false
		end

		if isPvPDisabled(v29) then
			return false
		end

		if isInRaidOrCutscene(v29) then
			return false
		end

		if isInSafeZone(v29) then
			return false
		end

		if isInPveZone(v29) then
			return false
		end

		if isPlayerSeated(v29) then
			return false
		end

		if isInFriendlyOrArenaPvp(v29) then
			return false
		end
		local character = localPlayer2.Character
		local humanoidRootPart2 = character and character:FindFirstChild("HumanoidRootPart")
		local flag8 = humanoidRootPart:GetAttribute("PortaledToAnotherDimension") == true
		local flag9 = humanoidRootPart2 and humanoidRootPart2:GetAttribute("PortaledToAnotherDimension") == true

		if not (flag8 and not flag9) then
			if not flag8 then
				if humanoidRootPart2 and ((humanoidRootPart2.Position - humanoidRootPart.Position)).Magnitude > 50000 then
					return false
				end

				if v31.waterY and humanoidRootPart.Position.Y < v31.waterY then
					local config = getgenv().Config or Config
					local swimming = Enum.HumanoidStateType.Swimming
					local flag10 = humanoid:GetState() == swimming
					local flag11 = flag10

					if not flag10 then
						flag11 = config and config.FruitInstantKill == true
					end

					if flag11 then
						return false
					end
				end

				local vector_ = Vector3.new(923.5252, 125.1196, 32846.4492)

				if ((humanoidRootPart.Position - vector_)).Magnitude <= 600 then
					if not humanoidRootPart2 or ((humanoidRootPart2.Position - vector_)).Magnitude > 600 then
						return false
					end
				end
			end
		elseif not (getgenv().HasActiveVPortal and getgenv().HasActiveVPortal()) then
			return false
		end

		local v33, v34, v35 = ipairs(v31.orderPositions)
		local v36, v37, v38 = __cuongdz_forgprep(v33, v34, v35)

		while true do
			local v39 = table.pack(v36(v37, v38))
			v38 = v39[1]

			if not (v38 ~= nil) then
				return true
			else
				if not (((humanoidRootPart.Position - v39[2])).Magnitude <= 1000) then
					continue
				end
				break
			end
		end

		return false
	end
end

getRandomPlayer = function()
	local v29 = nil
	local huge = math.huge
	local character = localPlayer2.Character
	local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
	if not humanoidRootPart then
		return nil
	end
	local v30 = buildScanContext()
	local v31, v32, v33 = ipairs(Players:GetPlayers())
	local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

	while true do
		local v37 = table.pack(v34(v35, v36))
		v36 = v37[1]

		if not (v36 ~= nil) then
			break
		else
			local v38 = v37[2]

			if isValidTarget(v38, v30) then
				local character2 = v38.Character
				local humanoidRootPart2 = character2 and character2:FindFirstChild("HumanoidRootPart")

				if humanoidRootPart2 then
					local magnitude = ((humanoidRootPart.Position - humanoidRootPart2.Position)).Magnitude

					if magnitude < huge then
						huge = magnitude
						v29 = v38
					end
				end
			end
		end
	end

	return v29
end

getSingleTarget = function()
	local singlePlayer = getgenv().Config and getgenv().Config.SinglePlayer

	if singlePlayer and singlePlayer.Enabled and singlePlayer.TargetName and singlePlayer.TargetName ~= "" then
		local v29 = string.lower(singlePlayer.TargetName)
		local v30, v31, v32 = pairs(Players:GetPlayers())
		local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)
		local v36

		while true do
			local v37 = table.pack(v33(v34, v35))
			v35 = v37[1]

			if not (v35 ~= nil) then
				return nil
			else
				v36 = v37[2]
				if not (string.lower(v36.Name) == v29 or string.lower(v36.DisplayName) == v29) then
					continue
				end
				break
			end
		end

		return v36
	end

	return nil
end

_G.cantsafezone = false
local str11 = "LastValidDamageTick"
getgenv()[str11] = 0

do
	local n6 = 0
	local n7 = 0
	local n8 = 0

	syncTargetCombatState = function()
		if not v or not v.Character then
			return false
		end
		local humanoid = v.Character:FindFirstChild("Humanoid")
		if not humanoid then
			return false
		end
		local now2 = tick()
		local flag7 = false

		if v15 ~= humanoid then
			if connection4 then
				connection4:Disconnect()
				connection4 = nil
			end

			v15 = humanoid
			n3 = humanoid.Health

			if CheckDamageFromUI then
				n6 = CheckDamageFromUI()
			end

			connection4 = humanoid.HealthChanged:Connect(function(arg430_1)
				local v29 = arg430_1

				if n3 > 0 and v29 < n3 then
					n7 = tick()

					if CheckDamageFromUI then
						local v30 = CheckDamageFromUI()

						if v30 > 0 and v30 ~= n6 then
							n8 = n7
							n6 = v30
						end
					end

					if n8 > 0 and math.abs(n7 - n8) <= 1.5 then
						now = n7
						_G.cantsafezone = true
						local str12 = "LastValidDamageTick"
						getgenv()[str12] = n7
					end
				end

				n3 = v29
			end)
		end

		local health = humanoid.Health

		if not (n3 <= 0) then
			if not (health < n3) then
				n3 = health
			else
				n7 = now2
				n3 = health
			end
		else
			n3 = health
		end

		if CheckDamageFromUI then
			local v29 = CheckDamageFromUI()

			if not (v29 > 0 and v29 ~= n6) then
				if v29 == 0 then
					n6 = 0
				end
			else
				n8 = now2
				n6 = v29
			end
		end

		if n7 > 0 and n8 > 0 and math.abs(n7 - n8) <= 1.5 then
			now = now2
			_G.cantsafezone = true
			local str12 = "LastValidDamageTick"
			getgenv()[str12] = now2
			n7 = 0
			n8 = 0
			flag7 = true
		end

		return flag7
	end

	pickNewTarget = function(arg431_1)
		local v29 = arg431_1
		local cuongdzInfRangeMode = getgenv()._CuongdzInfRangeMode
		if cuongdzInfRangeMode and cuongdzInfRangeMode.Step() then
			return
		end
		_G.cantsafezone = false
		local str12 = "LastValidDamageTick"
		getgenv()[str12] = 0
		n7 = 0
		n8 = 0
		v15 = nil

		if connection4 then
			connection4:Disconnect()
			connection4 = nil
		end

		if CheckDamageFromUI then
			n6 = CheckDamageFromUI()
		end

		local name = v and v.Name or "none"
		local singlePlayer = getgenv().Config and getgenv().Config.SinglePlayer

		if singlePlayer and singlePlayer.Enabled then
			local v30 = getSingleTarget()

			if not v30 then
				v = nil
				print("Waiting for single target to join...")
				return
			end

			v = v30
			n2 = 0
			local humanoid = v30.Character and v30.Character:FindFirstChild("Humanoid")
			n3 = humanoid and humanoid.Health or 0
			now = tick()
			syncTargetCombatState()
			print(string.format("Single Target Lock -> %s", v.Name))
			return
		end

		v = getRandomPlayer()
		n2 = 0
		local humanoid = v and v.Character and v.Character:FindFirstChild("Humanoid")
		n3 = humanoid and humanoid.Health or 0
		now = tick()

		if not v then
			print("Waiting for valid targets...")
			notify("Auto Bounty", "No targets left, hopping server...", 5)
			hopServer()
		else
			syncTargetCombatState()
			print(string.format("Target [%s] %s -> %s", v29, name, v.Name))
		end
	end

	checkCurrentTarget = function()
		local singlePlayer = getgenv().Config and getgenv().Config.SinglePlayer

		if singlePlayer and singlePlayer.Enabled then
			local v29 = getSingleTarget()
			if v29 then
				v = v29
				return true
			end
			v = nil
			return false
		end

		if not v then
			return false
		end

		if not v.Parent then
			pickNewTarget("left game")
			return false
		end
		local character = v.Character
		if not character then
			pickNewTarget("no character")
			return false
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid or humanoid.Health <= 0 then
			pickNewTarget("died")
			return false
		end

		if isAlliedWithLocal(v) then
			pickNewTarget("allied player")
			return false
		end

		if hasBuddySword(v) then
			pickNewTarget("plr using buddy sword")
			return false
		end

		if isInRaidOrCutscene(v) then
			pickNewTarget("raid or cutscene")
			return false
		end

		if isFightingOrderBoss(v) then
			pickNewTarget("fighting order boss")
			return false
		end

		if isInPveZone(v) then
			pickNewTarget("entered pve zone")
			return false
		end

		if isPlayerSeated(v) then
			pickNewTarget("target seated")
			return false
		end

		if isInFriendlyOrArenaPvp(v) then
			pickNewTarget("in arena/duel")
			return false
		end

		if isPlayerSkippedByFruit(v) then
			pickNewTarget("skip fruit")
			return false
		end
		local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
		local character2 = localPlayer2.Character
		local humanoidRootPart2 = character2 and character2:FindFirstChild("HumanoidRootPart")
		local flag7 = humanoidRootPart and humanoidRootPart:GetAttribute("PortaledToAnotherDimension") == true
		local flag8 = humanoidRootPart2 and humanoidRootPart2:GetAttribute("PortaledToAnotherDimension") == true

		if not (flag7 and not flag8) then
			if humanoidRootPart and not flag7 then
				local config = getgenv().Config or Config
				local flag9 = config and config.FruitInstantKill == true
				local flag10 = flag9

				if not flag9 then
					local swimming = Enum.HumanoidStateType.Swimming
					flag10 = humanoid:GetState() == swimming
				end

				if flag10 then
					local map = workspace:FindFirstChild("Map")
					local waterBasePlane = map and map:FindFirstChild("WaterBase-Plane")
					if not (not waterBasePlane or not (humanoidRootPart.Position.Y < waterBasePlane.Position.Y + waterBasePlane.Size.Y / 2)) then
						pickNewTarget("target in water")
						return false
					end
				end
			end
		elseif not (getgenv().HasActiveVPortal and getgenv().HasActiveVPortal()) then
			pickNewTarget("dimension unreachable")
			return false
		end

		syncTargetCombatState()

		if not isInSafeZone(v) or _G.cantsafezone then
			if not isPvPDisabled(v) then
				return true
			end
			pickNewTarget("pvp disabled")
			return false
		end

		local now2 = tick()
		local flag9 = n7 > 0 and now2 - n7 < 1.2
		local flag10 = flag9

		if not flag9 then
			flag10 = n8 > 0 and now2 - n8 < 1.2
		end

		if not flag10 then
			pickNewTarget("entered safezone")
			return false
		end
		return true
	end
end

getPingInMs = function()
	if not localPlayer2 then
		return 0
	end
	return math.round(localPlayer2:GetNetworkPing() * 1000)
end

stopAll = function()
	if getgenv()._CuongdzInfRangeMode then
		getgenv()._CuongdzInfRangeMode.Stop()
	end

	print("Stopping all activities...")
	flag3 = false
	flag5 = false

	if thread then
		task.cancel(thread)
		thread = nil
	end

	v = nil
	local str12 = "CurrentTarget"
	getgenv()[str12] = nil
	local str13 = "targ"
	getgenv()[str13] = nil
	local str14 = "CurrentTargetPart"
	getgenv()[str14] = nil
	local str15 = "MacroAimPos"
	getgenv()[str15] = nil
	local str16 = "LatestPredictedPos"
	getgenv()[str16] = nil
	local str17 = "_CuongdzOverrideAimPos"
	getgenv()[str17] = nil
	_G.IsGravityTPActive = false
	_G.GravityTPPhase = nil

	pcall(function()
		virtualInputManager:SendKeyEvent(false, "F", false, game)
	end)

	teleportTo(nil)
	n2 = 0
	hopServer()
end

task.spawn(function()
	while task.wait(1) do
		pcall(function()
			local hopServerLowPing = getgenv().Config and getgenv().Config.HopServerLowPing

			if hopServerLowPing and hopServerLowPing.Enabled == true then
				local num = tonumber(hopServerLowPing.PingMs)
				local v29 = getPingInMs()

				if v29 > 0 and v29 > num then
					if flag3 or flag5 then
						notify("Ping Monitor", "High Ping: " .. tostring(v29) .. "ms! Hopping...", 5)
						stopAll()
						print("High Ping Detected: " .. tostring(v29) .. "ms. Hopping server...")
						hopServer()
					end
				end
			end
		end)
	end
end)

task.spawn(function()
	while task.wait(2) do
		pcall(function()
			if getgenv().Config and getgenv().Config["Bounty Find"] then
				local num = tonumber(getgenv().Config["Bounty Find"])

				if num and num > 0 then
					local v29 = getBounty(localPlayer2)

					if v29 >= num then
						if flag3 or flag5 then
							task.wait(3)
							print("Target Bounty Reached: " .. tostring(v29) .. ". Stopping all activities.")
							stopAll()
						end
					end
				end
			end
		end)
	end
end)

CheckDamageFromUI = function()
	local v29 = nil
	if v16 and v16.Parent then
		local v30 = string.gsub(v16.Text, "[^%d]", "")
		return tonumber(v30) or 0
	end
	local localPlayer3 = Players.LocalPlayer
	if not localPlayer3 then
		return 0
	end
	local playerGui = localPlayer3:FindFirstChild("PlayerGui")
	if not playerGui then
		return 0
	end
	local main = playerGui:FindFirstChild("Main")
	if not main then
		return 0
	end
	local dmgCounter = main:FindFirstChild("DmgCounter")
	if not dmgCounter then
		return 0
	end

	local function fn3(arg441_1)
		local v30 = arg441_1

		if v30:IsA("TextLabel") or v30:IsA("TextButton") or v30:IsA("TextBox") then
			local v31 = string.gsub(v30.Text, "[^%d]", "")
			local num = tonumber(v31)
			if num then
				v16 = v30
				return num
			end
		end

		local v31, v32, v33 = ipairs(v30:GetChildren())
		local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)
		local v37

		while true do
			local v38 = table.pack(v34(v35, v36))
			v36 = v38[1]

			if not (v36 ~= nil) then
				return nil
			else
				v37 = fn3(v38[2])
				if not v37 then
					continue
				end
				break
			end
		end

		return v37
	end

	return fn3(dmgCounter) or 0
end

SmartTeleport = function()
	local safeCoolDown = getgenv().Config and getgenv().Config.SafeCoolDown

	if type(safeCoolDown) == "table" and safeCoolDown.Enabled then
		local v29 = getTargetCFrame(v)
		local skillsOnCooldown = getgenv().SkillsOnCooldown

		if skillsOnCooldown then
			if tick() - (getgenv()._LastSkillTick or 0) < (getgenv()._SkillDelayNeeded or 0.5) then
				skillsOnCooldown = false
			end
		end

		if skillsOnCooldown then
			local hightDistance = safeCoolDown.HightDistance or 150
			local n6 = tonumber(getgenv().Config and getgenv().Config.BlingDistance) or 60

			if not getgenv()._SafeJumped then
				local character = localPlayer2.Character
				local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

				if humanoidRootPart then
					local yHightDistance = getgenv().Config and getgenv().Config.yHightDistance or 5
					local flag7 = v29 and Vector3.new(v29.Position.X - humanoidRootPart.Position.X, 0, v29.Position.Z - humanoidRootPart.Position.Z).Magnitude <= n6
					local position2 = flag7 and v29.Position or humanoidRootPart.Position
					local z = position2.Z
					local cframe = CFrame.new(position2.X, math.max(position2.Y + yHightDistance + hightDistance, getWaterSafeY()), z)
					humanoidRootPart.CFrame = cframe
					humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
					humanoidRootPart.AssemblyAngularVelocity = Vector3.zero

					if not flag7 then
						_G.Cuongdz_LockTween = false
						_G.Cuongdz_LastBlingCF = nil
						_G.Cuongdz_LastBlingTarget = nil
					else
						_G.Cuongdz_LastBlingCF = cframe
						_G.Cuongdz_LastLookPos = cframe.Position
						_G.Cuongdz_LastBlingTarget = v
					end
				end

				local str12 = "_SafeJumped"
				getgenv()[str12] = true
			end

			if v29 then
				teleportTo(v)
			end

			return
		end

		if getgenv()._SafeJumped then
			local character = localPlayer2.Character
			local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
			local n6 = tonumber(getgenv().Config and getgenv().Config.BlingDistance) or 60

			if humanoidRootPart and v29 then
				local yHightDistance = getgenv().Config and getgenv().Config.yHightDistance or 5
				local spinLock = getgenv().Config and getgenv().Config.SpinLock or "Body"
				local position2 = v29.Position

				if spinLock == "Prediction" and getgenv().LatestPredictedPos then
					local x = position2.X
					local z = position2.Z
					local vector_ = Vector3.new(getgenv().LatestPredictedPos.X - x, 0, getgenv().LatestPredictedPos.Z - z)

					if vector_.Magnitude > 5.5 then
						vector_ = vector_.Unit * 5.5
					end

					position2 = Vector3.new(position2.X + vector_.X, position2.Y, position2.Z + vector_.Z)
				end

				if not (Vector3.new(position2.X - humanoidRootPart.Position.X, 0, position2.Z - humanoidRootPart.Position.Z).Magnitude <= n6) then
					local z = humanoidRootPart.Position.Z
					humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.Position.X, math.max(position2.Y + yHightDistance, getWaterSafeY()), z)
					humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
					humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
					_G.Cuongdz_LockTween = false
					_G.Cuongdz_LastBlingCF = nil
					_G.Cuongdz_LastBlingTarget = nil
				else
					local cuongdzLastLookPos = position2 + Vector3.new(0, yHightDistance, 0)
					local z = position2.Z
					local cframe = CFrame.new(position2.X, math.max(cuongdzLastLookPos.Y, getWaterSafeY()), z)
					humanoidRootPart.CFrame = cframe
					humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
					humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
					_G.Cuongdz_LastBlingCF = cframe
					_G.Cuongdz_LastLookPos = cuongdzLastLookPos
					_G.Cuongdz_LastBlingTarget = v
				end
			end

			local str12 = "_SafeJumped"
			getgenv()[str12] = false
			local str13 = "_LastSafeLanded"
			getgenv()[str13] = tick()
		end
	end

	teleportTo(v)
end

startRandom = function()
	if thread then
		pcall(task.cancel, thread)
		thread = nil
	end

	if getgenv()._CuongdzFollowThread then
		pcall(task.cancel, getgenv()._CuongdzFollowThread)
		local str12 = "_CuongdzFollowThread"
		getgenv()[str12] = nil
	end

	flag3 = true
	pickNewTarget("start")
	local now2 = tick()
	local now3 = tick()
	local n6 = 0
	local n7 = 0

	thread = task.spawn(function()
		while true do
			if flag3 and getgenv()._CuongdzRunning then
				task.wait(0.05)

				if not (not flag3 or not getgenv()._CuongdzRunning) then
					local cuongdzInfRangeMode = getgenv()._CuongdzInfRangeMode
					if cuongdzInfRangeMode and cuongdzInfRangeMode.Step() then
						continue
					end

					if not checkCurrentTarget() then
						task.wait(0.5)
						continue
					end
					SmartTeleport(v)
					local humanoidRootPart = v.Character and v.Character:FindFirstChild("HumanoidRootPart")
					local humanoidRootPart2 = localPlayer2.Character and localPlayer2.Character:FindFirstChild("HumanoidRootPart")
					local v29 = syncTargetCombatState()
					local flag7 = v29

					if not v29 then
						flag7 = getgenv().LastValidDamageTick and getgenv().LastValidDamageTick ~= n7 and getgenv().LastValidDamageTick > 0
					end

					if flag7 then
						n7 = getgenv().LastValidDamageTick
						now2 = tick()
						now3 = tick()
					end

					if not (not (_G.cantsafezone and getgenv().LastValidDamageTick and getgenv().LastValidDamageTick > 0) or not (tick() - getgenv().LastValidDamageTick >= 30)) then
						_G.cantsafezone = false
					end

					if not (humanoidRootPart2 and humanoidRootPart) then
						continue
					end
					local position2 = humanoidRootPart2.Position
					local position3 = humanoidRootPart.Position

					if not (((Vector3.new(position2.X, 0, position2.Z) - Vector3.new(position3.X, 0, position3.Z))).Magnitude < 100) then
						now2 = tick()

						if tick() - n6 >= 1 then
							n6 = tick()
							local n8 = math.max(0, math.floor(600 - (tick() - now3)))
							local str12 = "s | " .. v.Name
							notify("Target Timeout", "Approach: " .. tostring(n8) .. str12, 2)
						end

						if not (tick() - now3 >= 600) then
							continue
						end

						if v then
							tbl8[v.Name] = true
						end

						now2 = tick()
						now3 = tick()
						pickNewTarget("600s approach timeout (distance >= 100)")
						continue
					end

					now3 = tick()

					if tick() - n6 >= 1 then
						n6 = tick()
						local n8 = math.max(0, math.floor(240 - (tick() - now2)))
						local str12 = "s | " .. v.Name
						notify("Target Timeout", "Near: " .. tostring(n8) .. str12, 2)
					end

					if not (tick() - now2 >= 240) then
						continue
					end

					if v then
						tbl8[v.Name] = true
					end

					now2 = tick()
					now3 = tick()
					pickNewTarget("240s timeout near target")
					continue
				end
			end

			break
		end
	end)

	local str12 = "_CuongdzFollowThread"
	getgenv()[str12] = thread
end

do
	local tbl11 = {
		[1] = "bounty",
		[2] = "honor",
		[3] = "honour",
		[4] = "pvp",
		[5] = "player",
		[6] = "truy nÃ£",
		[7] = "truy na",
		[8] = "danh dá»±",
		[9] = "danh du",
		[10] = "tiá»n thÆ°á»Ÿng",
		[11] = "tien thuong",
		[12] = "ngÆ°á»i chÆ¡i",
		[13] = "nguoi choi",
		[14] = "quest",
		[15] = "mission",
		[16] = "nhiá»‡m vá»¥",
		[17] = "nhiem vu",
		[18] = "level up",
		[19] = "lÃªn cáº¥p",
		[20] = "len cap",
	}

	local function fn3(arg445_1)
		local lower = string.lower
		local v29 = string.gsub(arg445_1, "<[^>]*>", "")
		return lower(v29)
	end

	local function fn4(arg446_1)
		local v29 = arg446_1
		if type(v29) ~= "string" then
			return false
		end
		local v30 = fn3(v29)
		local v31, v32, v33 = ipairs(tbl11)
		local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

		while true do
			local v37 = table.pack(v34(v35, v36))
			v36 = v37[1]

			if not (v36 ~= nil) then
				return false
			else
				if not string.find(v30, v37[2], 1, true) then
					continue
				end
				break
			end
		end

		return true
	end

	local function fn5(arg447_1, arg447_2)
		local v29 = arg447_1
		if not arg447_2 or type(v29) ~= "string" or fn4(v29) then
			return false
		end
		local v30 = fn3(v29)
		if not (string.find(v30, "earned", 1, true) or string.find(v30, "received", 1, true) or string.find(v30, "nháº­n", 1, true) or string.find(v30, "nhan", 1, true)) then
			return false
		end
		return string.find(v30, "%$%s*[%d,%.]+") ~= nil or string.find(v30, "%f[%a]exp%f[%A]") ~= nil or string.find(v30, "experience", 1, true) ~= nil or string.find(v30, "kinh nghiá»‡m", 1, true) ~= nil
	end

	local tbl12 = {
		[1] = "bounty",
		[2] = "honor",
		[3] = "honour",
		[4] = "truy nÃ£",
		[5] = "truy na",
		[6] = "danh dá»±",
		[7] = "danh du",
		[8] = "tiá»n thÆ°á»Ÿng",
		[9] = "tien thuong",
	}

	local function fn6(arg448_1)
		local v29 = arg448_1
		if type(v29) ~= "string" then
			return false
		end
		local v30 = fn3(v29)
		local v31, v32, v33 = ipairs(tbl12)
		local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

		while true do
			local v37 = table.pack(v34(v35, v36))
			v36 = v37[1]

			if not (v36 ~= nil) then
				return false
			else
				if not string.find(v30, v37[2], 1, true) then
					continue
				end
				break
			end
		end

		return true
	end

	local genv = getgenv()
	local cuongdzMobNoticeFilter = genv._CuongdzMobNoticeFilter
	local flag7 = cuongdzMobNoticeFilter ~= nil and cuongdzMobNoticeFilter.QueueBased ~= true

	if cuongdzMobNoticeFilter then
		cuongdzMobNoticeFilter.Destroy()
	end

	local localPlayer3 = game:GetService("Players").LocalPlayer
	local cuongdzMobNoticeFilter2 = { Suppressed = 0, Prioritized = 0, QueueBased = true }
	local flag8 = true
	local n6 = -math.huge
	local tbl13 = {}
	local tbl14 = {}

	local function fn7(arg449_1)
		local v29 = arg449_1

		if v29 then
			v29:Disconnect()
		end
	end

	local function fn8(arg450_1)
		local v29, v30, v31 = ipairs(arg450_1)
		local v32, v33, v34 = __cuongdz_forgprep(v29, v30, v31)

		while true do
			local v35 = table.pack(v32(v33, v34))
			v34 = v35[1]

			if not (v34 ~= nil) then
				break
			else
				(v35[2]):Disconnect()
			end
		end
	end

	local function fn9(arg451_1)
		local v29 = arg451_1
		if type(v29) == "string" then
			return v29
		end

		if not (type(v29) == "table") then
			return
		end
		return v29.Text
	end

	local function fn10(arg452_1)
		local tbl15 = {}
		local v29, v30, v31 = pairs(arg452_1)
		local v32, v33, v34 = __cuongdz_forgprep(v29, v30, v31)

		while true do
			local v35 = table.pack(v32(v33, v34))
			v34 = v35[1]

			if not (v34 ~= nil) then
				break
			else
				tbl15[v35[1]] = v35[2]
			end
		end

		return tbl15
	end

	local function fn11()
		if not flag8 or not v20 or type(v20._Entries) ~= "table" then
			return
		end
		local flag9 = os.clock() <= n6
		local flag10 = false
		local entries = {}
		local v29, v30, v31 = ipairs(v20._Entries)
		local v32, v33, v34 = __cuongdz_forgprep(v29, v30, v31)

		while true do
			local v35 = table.pack(v32(v33, v34))
			v34 = v35[1]

			if not (v34 ~= nil) then
				break
			else
				local v36 = v35[2]
				local notification = v36.Notification
				local v37 = fn9(notification)

				if not fn5(v37, flag9) then
					if not (fn6(v37) and type(notification) == "table" and notification.Type ~= "Announcement") then
						entries[#entries + 1] = v36
					else
						local v38 = fn10(v36)
						v38.Notification = fn10(notification)
						v38.Notification.Type = "Announcement"
						entries[#entries + 1] = v38
						local str12 = "Prioritized"
						cuongdzMobNoticeFilter2[str12] = cuongdzMobNoticeFilter2[str12] + 1
						flag10 = true
					end
				else
					local str12 = "Suppressed"
					cuongdzMobNoticeFilter2[str12] = cuongdzMobNoticeFilter2[str12] + 1
					flag10 = true
				end
			end
		end

		if flag10 then
			v20._Entries = entries

			if v20._OnEntriesChanged then
				v20._OnEntriesChanged:Fire()
			end
		end
	end

	local function fn12(arg454_1)
		local v29 = arg454_1
		n6 = math.max(n6, os.clock() + v29)
		fn11()
	end

	local function fn13(arg455_1)
		local v29 = arg455_1
		if not flag7 or not v20 then
			return
		end
		local root = v20._Root
		local internalRoot = root and root._internalRoot
		local current = internalRoot and internalRoot.current
		local element = current and current.memoizedState and current.memoizedState.element
		if type(element) ~= "table" or element.containerInfo ~= v20._Gui or not element.children then
			return
		end
		local packages = v29:FindFirstChild("Packages")
		local reactRoblox = packages and packages:FindFirstChild("ReactRoblox")
		if not reactRoblox then
			return
		end
		local module3 = require(reactRoblox)

		if type(module3.createPortal) == "function" and type(root.render) == "function" then
			root:render(module3.createPortal(element.children, v20._Gui, "CuongdzNoticeQueue-" .. tostring(os.clock())))
		end
	end

	local function fn14()
		local ReplicatedStorage = game:GetService("ReplicatedStorage")
		local controllers = ReplicatedStorage:FindFirstChild("Controllers")
		local ui = controllers and controllers:FindFirstChild("UI")
		local notificationFeed = ui and ui:FindFirstChild("NotificationFeed")

		if notificationFeed then
			local module3 = require(notificationFeed)

			if type(module3) == "table" and module3.IsInitialized and type(module3.Notify) == "function" and type(module3._Entries) == "table" and type(module3._NextId) == "number" then
				local notify_2 = module3.Notify
				v20 = module3
				v21 = notify_2

				notify_ = function(arg457_1, arg457_2, arg457_3, ...)
					local v29 = arg457_1
					local v30 = arg457_2
					local v31 = arg457_3
					local v32 = fn9(v30)

					if flag8 and fn5(v32, os.clock() <= n6) then
						local nextId = v29._NextId
						local now2 = os.clock()
						local v33 = nextId
						v29._NextId = v33 + 1
						local str12 = "Suppressed"
						cuongdzMobNoticeFilter2[str12] = cuongdzMobNoticeFilter2[str12] + 1

						return {
							Id = v33,
							Notification = type(v30) == "table" and v30 or { Type = "Currency", Text = v30, Duration = v31 },
							CreatedAt = now2,
							ExpiresAt = now2,
						}
					end

					if not (flag8 and fn6(v32)) then
						return v21(v29, v30, v31, ...)
					end
					local tbl15 = type(v30) == "table" and fn10(v30) or { Text = v30, Duration = v31 }
					tbl15.Type = "Announcement"
					local str12 = "Prioritized"
					cuongdzMobNoticeFilter2[str12] = cuongdzMobNoticeFilter2[str12] + 1
					return v21(v29, tbl15, v31, ...)
				end

				v20.Notify = notify_
				fn11()
				fn13(ReplicatedStorage)
				return
			end
		end

		local notification = ReplicatedStorage:FindFirstChild("Notification")

		if not notification then
			error("Notification API unavailable")
		end

		module = require(notification)

		if type(module) ~= "table" or type(module.Display) ~= "function" then
			error("Notification Display API changed")
		end

		display = module.Display

		display2 = function(arg458_1, ...)
			local v29 = arg458_1

			if flag8 and fn5(v29.Text, os.clock() <= n6) then
				local str12 = "Displayed"
				local str13 = "CreationTime"
				local v30 = table.pack(tick())
				v29[str12] = true
				v29[str13] = v30[1]
				local str14 = "Suppressed"
				cuongdzMobNoticeFilter2[str14] = cuongdzMobNoticeFilter2[str14] + 1
				return false
			end

			if flag8 and fn6(v29.Text) then
				v29.Prioritized = true
			end

			return display(v29, ...)
		end

		module.Display = display2
	end

	local function fn15(arg459_1)
		local v29 = arg459_1

		if tbl14[v29] then
			fn8(tbl14[v29])
			tbl14[v29] = nil
		end
	end

	local function fn16(arg460_1)
		local v29 = arg460_1
		local v30 = nil
		if tbl14[v29] then
			return
		end
		local tbl15 = {}
		tbl14[v29] = tbl15

		local function fn17(arg461_1)
			local v31 = arg461_1

			if not (v30 or not v31:IsA("Humanoid")) then
				v30 = v31

				tbl15[#tbl15 + 1] = v31.Died:Connect(function()
					fn12(2)
				end)

				return
			end
		end

		tbl15[#tbl15 + 1] = v29.ChildAdded:Connect(fn17)
		local humanoid = v29:FindFirstChildOfClass("Humanoid")

		if humanoid then
			fn17(humanoid)
		end
	end

	local function fn17(arg463_1)
		local v29 = arg463_1
		if v17 == v29 then
			return
		end
		fn7(v18)
		fn7(v19)
		local v30, v31, v32 = pairs(tbl14)
		local v33, v34, v35 = __cuongdz_forgprep(v30, v31, v32)

		while true do
			local v36 = table.pack(v33(v34, v35))
			v35 = v36[1]

			if not (v35 ~= nil) then
				break
			else
				fn15(v36[1])
			end
		end

		v17 = v29
		local connection6 = v29.ChildAdded:Connect(fn16)
		local v36 = table.pack(v29.ChildRemoved:Connect(fn15))
		v18 = connection6
		v19 = v36[1]
		local v37, v38, v39 = ipairs(v29:GetChildren())
		local v40, v41, v42 = __cuongdz_forgprep(v37, v38, v39)

		while true do
			local v43 = table.pack(v40(v41, v42))
			v42 = v43[1]

			if not (v42 ~= nil) then
				break
			else
				fn16(v43[2])
			end
		end
	end

	local function fn18(arg464_1)
		local v29 = arg464_1
		fn7(connection5)

		local function fn19()
			local attribute = v29:GetAttribute("ZSwordCooldown")

			if genv._CuongdzInfRangeActive and type(attribute) == "number" and attribute - workspace:GetServerTimeNow() > 1.5 then
				fn12(4)
			end
		end

		connection5 = v29:GetAttributeChangedSignal("ZSwordCooldown"):Connect(fn19)
		fn19()
	end

	cuongdzMobNoticeFilter2.Destroy = function()
		flag8 = false
		fn8(tbl13)
		fn7(v18)
		fn7(v19)
		fn7(connection5)
		local v29, v30, v31 = pairs(tbl14)
		local v32, v33, v34 = __cuongdz_forgprep(v29, v30, v31)

		while true do
			local v35 = table.pack(v32(v33, v34))
			v34 = v35[1]

			if not (v34 ~= nil) then
				break
			else
				fn15(v35[1])
			end
		end

		if v20 and v20.Notify == notify_ then
			v20.Notify = v21
		end

		if module and module.Display == display2 then
			module.Display = display
		end
	end

	local ok, result = pcall(fn14)

	if not ok then
		warn("[Cuongdz notifications] " .. tostring(result))
	end

	tbl13[#tbl13 + 1] = workspace.ChildAdded:Connect(function(arg467_1)
		local v29 = arg467_1

		if v29.Name == "Enemies" then
			fn17(v29)
		end
	end)

	local enemies = workspace:FindFirstChild("Enemies")

	if enemies then
		fn17(enemies)
	end

	tbl13[#tbl13 + 1] = localPlayer3.CharacterAdded:Connect(fn18)

	if localPlayer3.Character then
		fn18(localPlayer3.Character)
	end

	genv._CuongdzMobNoticeFilter = cuongdzMobNoticeFilter2
end

local tbl11 = {
	[1] = "chua bat",
	[2] = "cannot attack",
	[3] = "unable to attack",
	[4] = "khong the tan cong",
	[5] = "player recently",
	[6] = "vua tu tran",
	[7] = "protection",
	[8] = "bao ve",
	[9] = "safezone",
}

task.spawn(function()
	local function fn3()
		if getgenv()._CuongdzInfRangeActive then
			return
		end
		local notifications = localPlayer2.PlayerGui:FindFirstChild("Notifications")

		if notifications then
			local v29, v30, v31 = v24(notifications:GetChildren())
			local v32, v33, v34 = __cuongdz_forgprep(v29, v30, v31)

			while true do
				local v35 = table.pack(v32(v33, v34))
				v34 = v35[1]

				if not (v34 ~= nil) then
					break
				else
					local v36 = v35[2]
					local isTextLabel = v36:IsA("TextLabel") and v36 or v36:FindFirstChildWhichIsA("TextLabel", true)

					if isTextLabel and isTextLabel.Text and isTextLabel.Text ~= "" then
						local str12 = isTextLabel.Text:lower()
						local v37, v38, v39 = v24(tbl11)
						local v40, v41, v42 = __cuongdz_forgprep(v37, v38, v39)

						while true do
							local v43 = table.pack(v40(v41, v42))
							v42 = v43[1]

							if not (v42 ~= nil) then
								break
							elseif find(str12, v43[2], 1, true) then
								if v then
									tbl8[v.Name] = true
								end

								pickNewTarget("notification bypass")
								v23(fn, v36)
								break
							end
						end
					end
				end
			end
		end
	end

	while task.wait(0.25) do
		v23(fn3)
	end
end)

task.spawn(function()
	local v29 = nil
	local v30 = nil
	local n6 = 0

	while task.wait(1) do
		pcall(function()
			if not (flag3 and not getgenv()._CuongdzInfRangeActive and localPlayer2.Character and localPlayer2.Character:FindFirstChild("HumanoidRootPart")) then
				v29 = nil
				v30 = nil
				n6 = 0
			else
				local x = localPlayer2.Character.HumanoidRootPart.Position.X
				local z = localPlayer2.Character.HumanoidRootPart.Position.Z

				if not (v29 and v30) then
					v29 = x
					v30 = z
					n6 = 0
				else
					if not (math.abs(x - v29) < 1 and math.abs(z - v30) < 1) then
						v29 = x
						v30 = z
						n6 = 0
					else
						n6 += 1
					end

					if n6 >= 600 then
						print("Player seems stuck for 10 minutes. Stopping all activities and hopping server.")
						stopAll()
						n6 = 0
					end
				end
			end
		end)
	end
end)

task.spawn(function()
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local localPlayer3 = Services.Players.LocalPlayer or game:GetService("Players").LocalPlayer
	local n6 = 0

	local function fn3()
		local config = v27().Config

		if flag4 and config and config.Observation == true then
			local character = localPlayer3.Character

			if character and not character:FindFirstChild("KenDisabled") and not character:FindFirstChild("HasObservation") and localPlayer3:GetAttribute("KenActive") ~= true and v26() - n6 >= 1 then
				n6 = v26()
				local remotes = ReplicatedStorage:FindFirstChild("Remotes")
				local commE = remotes and remotes:FindFirstChild("CommE")

				if commE then
					commE:FireServer("Ken", true)
				end
			end
		end
	end

	while task.wait(0.35) do
		v23(fn3)
	end
end)

task.spawn(function()
	local n6 = 0

	local function fn3(arg475_1)
		local v29 = arg475_1
		local awakening = localPlayer2.Backpack:FindFirstChild("Awakening") or v29:FindFirstChild("Awakening")

		if not (awakening and awakening:FindFirstChild("RemoteFunction")) then
			local activateRaceV4 = replicatedStorage:FindFirstChild("Events") and replicatedStorage.Events:FindFirstChild("ActivateRaceV4")

			if activateRaceV4 then
				activateRaceV4:Fire()
			end
		else
			awakening.RemoteFunction:InvokeServer(true)
		end
	end

	while task.wait(0.08) do
		local config = v27().Config
		local character = localPlayer2.Character

		if character and config and config.TurnOnV4 == true then
			local raceTransformed = character:FindFirstChild("RaceTransformed")
			local flag7 = raceTransformed and raceTransformed:IsA("BoolValue") and raceTransformed.Value == true or character:GetAttribute("RaceTransformed") == true
			local raceEnergy = character:FindFirstChild("RaceEnergy")
			local v29 = v26()

			if not flag7 and raceEnergy and raceEnergy.Value >= 1 and v29 - n6 >= 0.35 then
				n6 = v29
				v23(fn3, character)
			end
		end
	end
end)

pcall(function()
	if isfile and delfile and isfile("hitbox.cuongdz") then
		delfile("hitbox.cuongdz")
	end
end)

do
	local tbl12 = {
		["Buddha-Buddha"] = true,
		["Dragon-Dragon"] = true,
		["Leopard-Leopard"] = true,
		["Tiger-Tiger"] = true,
		["Kitsune-Kitsune"] = true,
		["Gas-Gas"] = true,
		["Yeti-Yeti"] = true,
		["T-Rex-T-Rex"] = true,
		["Mammoth-Mammoth"] = true,
		["Venom-Venom"] = true,
		["Phoenix-Phoenix"] = true,
		["Pain-Pain"] = true,
		["Magnet-Magnet"] = true,
		["Diamond-Diamond"] = true,
		["Falcon-Falcon"] = true,
		["Creation-Creation"] = true,
	}

	local tbl13 = {
		["Gas-Gas"] = true,
		["Kitsune-Kitsune"] = true,
		["T-Rex-T-Rex"] = true,
		["Venom-Venom"] = true,
		["Yeti-Yeti"] = true,
	}

	local tbl14 = {
		[1] = "Phoenix2",
		[2] = "Phoenix",
		[3] = "Dragon",
		[4] = "HydraRig",
		[5] = "Mammoth",
		[6] = "TRex",
		[7] = "Kitsune",
		[8] = "LeopardRig",
		[9] = "TigerRig",
		[10] = "YetiRig",
		[11] = "GasRig",
		[12] = "PainTransformed",
		[13] = "MagnetRig",
		[14] = "MagnetFlightTDisable",
		[15] = "DogHouseForm",
		[16] = "EasternBloxfruitsDragon",
		[17] = "WesternDragonRig",
		[18] = "DragonHybrid",
		[19] = "DiamondBody",
		[20] = "FalconBody",
		[21] = "FalconFlight",
		[22] = "BuilderMode",
		[23] = "Transformed",
	}

	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local flag7 = false

	local function fn3()
		if not flag7 then
			flag7 = true

			pcall(function()
				local util = ReplicatedStorage:FindFirstChild("Util")
				local isTransformed = util and util:FindFirstChild("IsTransformed")

				if isTransformed then
					module2 = require(isTransformed)
				end
			end)

			return module2
		end

		return module2
	end

	local function fn4(arg479_1, arg479_2)
		local v29 = arg479_1
		local v30 = arg479_2

		if v29 then
			local v31, v32, v33 = ipairs(v29:GetChildren())
			local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)
			local exitTo = nil
			local v37

			while true do
				local v38 = table.pack(v34(v35, v36))
				v36 = v38[1]

				if not (v36 ~= nil) then
					exitTo = 1
					break
				else
					v37 = v38[2]
					if not (v37:IsA("Tool") and v37.ToolTip == "Blox Fruit") then
						continue
					end
					break
				end
			end

			if exitTo ~= 1 then
				return v37
			end
		end

		local backpack = v30 and v30:FindFirstChild("Backpack")

		if backpack then
			local v31, v32, v33 = ipairs(backpack:GetChildren())
			local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)
			local v37

			while true do
				local v38 = table.pack(v34(v35, v36))
				v36 = v38[1]

				if not (v36 ~= nil) then
					return nil
				else
					v37 = v38[2]
					if not (v37:IsA("Tool") and v37.ToolTip == "Blox Fruit") then
						continue
					end
					break
				end
			end

			return v37
		end

		return nil
	end

	local function fn5(arg480_1, arg480_2)
		local v29 = arg480_1
		local v30 = arg480_2
		if not v29 then
			return false
		end

		if v29:GetAttribute("IsTransformed") == true or v29:GetAttribute("Transformed") == true then
			return true
		end
		local v31 = fn3()

		if v31 then
			local ok, result = pcall(function()
				if type(v31) == "function" then
					return v31(v29)
				end

				if not (type(v31) == "table") then
					return false
				end

				if type(v31.isTransformed) == "function" then
					return v31.isTransformed(v29)
				end

				if not (type(v31.IsTransformed) == "function") then
					return v31(v29)
				end
				return v31.IsTransformed(v29)
			end)

			if ok and result == true then
				return true
			end
		end

		if v29:FindFirstChild("__TemporaryTransformation") then
			return true
		end
		local v32, v33, v34 = ipairs(tbl14)
		local v35, v36, v37 = __cuongdz_forgprep(v32, v33, v34)

		while true do
			local v38 = table.pack(v35(v36, v37))
			v37 = v38[1]

			if not (v37 ~= nil) then
				local humanoidRootPart = v29:FindFirstChild("HumanoidRootPart")
				local buddha = humanoidRootPart

				if humanoidRootPart then
					buddha = humanoidRootPart:FindFirstChild("Buddha") or humanoidRootPart:FindFirstChild("Buddha2")
				end

				if buddha then
					return true
				end

				if v30 then
					local transformedRigObject = v30:FindFirstChild("TransformedRigObject")
					if transformedRigObject and transformedRigObject.Value ~= nil then
						return true
					end
					local isTransformed = v30:FindFirstChild("IsTransformed")
					if isTransformed and isTransformed:IsA("BoolValue") and isTransformed.Value == true then
						return true
					end

					if v30.Name == "Buddha-Buddha" then
						if v29:FindFirstChild("Buddha") or v29:FindFirstChild("Buddha2") then
							return true
						end
						local humanoidRootPart2 = v29:FindFirstChild("HumanoidRootPart")
						if humanoidRootPart2 and humanoidRootPart2.Size.Magnitude > 5.5 then
							return true
						end
					end
				end

				return false
			else
				if not v29:FindFirstChild(v38[2]) then
					continue
				end
				break
			end
		end

		return true
	end

	local str12 = "IsCharacterTransformed"
	getgenv()[str12] = fn5

	local function fn6(arg482_1, arg482_2)
		local v29 = arg482_1
		local v30 = arg482_2
		if not v29 or not v30 then
			return false, nil
		end
		local humanoid = v29:FindFirstChildOfClass("Humanoid")
		local humanoidRootPart = v29:FindFirstChild("HumanoidRootPart")
		if not humanoid or not humanoidRootPart or humanoid.Health <= 0 then
			return false, nil
		end
		local stun = v29:FindFirstChild("Stun")
		local busy = v29:FindFirstChild("Busy")
		local flag8 = stun and stun.Value > 0
		local value = flag8

		if not flag8 then
			value = busy and busy.Value
		end

		if value then
			return false, nil
		end

		if flag6 or _G.IsSkyHopping or getgenv()._SafeJumped or _G.IsGravityTPActive or getgenv()._CuongdzPreloadingGravityUI then
			return false, nil
		end

		if v29:GetAttribute("InSafeZone") == true then
			return false, nil
		end
		local v31 = fn4(v29, v30)
		if not v31 then
			return false, nil
		end

		if not (tbl12[v31.Name] or v31:FindFirstChild("TransformedRigObject") ~= nil or v31:FindFirstChild("IsTransformed") ~= nil) then
			return false, nil
		end

		if fn5(v29, v31) then
			return false, v31
		end
		local rage = v29:FindFirstChild("Rage")
		local playerGui = v30:FindFirstChild("PlayerGui")
		local main = playerGui and playerGui:FindFirstChild("Main")
		local skillsInterface = main and main:FindFirstChild("SkillsInterface")
		local rageBar = skillsInterface and skillsInterface:FindFirstChild("RageBar")
		local bar = rageBar and rageBar:FindFirstChild("Bar")
		local scale = bar and bar.Size and bar.Size.X and bar.Size.X.Scale or nil

		if not (v31.Name == "Dragon-Dragon") then
			local flag9 = tbl13[v31.Name] or rage ~= nil
			local visible = flag9

			if not flag9 then
				visible = rageBar and rageBar.Visible
			end

			if visible then
				local flag10 = false

				if not (rage and tonumber(rage.Value)) then
					if scale then
						flag10 = scale >= 0.995
					end
				else
					flag10 = rage.Value >= 99.5
				end

				if not flag10 then
					return false, v31
				end
			end
		else
			local num = rage and tonumber(rage.Value)
			local n6 = num

			if not num then
				n6 = scale and scale * 100
			end

			local n7 = n6 or 0
			if n7 < 50 then
				return false, v31
			end

			if n7 < 100 then
				local raycastParams = RaycastParams.new()
				raycastParams.FilterType = Enum.RaycastFilterType.Exclude
				raycastParams.FilterDescendantsInstances = { [1] = v29 }
				if not workspace:Raycast(humanoidRootPart.Position, Vector3.new(0, 200, 0), raycastParams) then
					return false, v31
				end
			end
		end

		if tick() - (v29:GetAttribute("VBloxFruitCooldownClient") or 0) < 0.6 then
			return false, v31
		end
		local skills = main and main:FindFirstChild("Skills")
		local v32 = skills and skills:FindFirstChild(v31.Name)

		if v32 then
			local v33 = v32:FindFirstChild("V")
			if not v33 or not v33.Visible then
				return false, v31
			end
			local cooldown = v33:FindFirstChild("Cooldown")
			if cooldown and cooldown.AbsoluteSize.X > 2 then
				return false, v31
			end
		end

		return true, v31
	end

	local str13 = "CanFruitTransformNow"
	getgenv()[str13] = fn6

	task.spawn(function()
		local n6 = 0

		local function fn7()
			if getgenv()._CuongdzInfRangeActive then
				return
			end
			local config = v27().Config
			if not (config and config.transform == true) then
				return
			end

			if v26() - n6 < 1.5 then
				return
			end
			local character = localPlayer2.Character
			local v29, v30 = fn6(character, localPlayer2)
			if not v29 or not v30 then
				return
			end
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
			if not humanoid or not humanoidRootPart then
				return
			end

			if v30.Parent ~= character then
				humanoid:EquipTool(v30)
				task.wait(0.06)
			end

			if fn6(character, localPlayer2) and v30.Parent == character then
				n6 = v26()
				local virtualInputManager2 = Services.VirtualInputManager or virtualInputManager
				virtualInputManager2:SendKeyEvent(true, Enum.KeyCode.V, false, humanoidRootPart)
				task.wait(0.08)
				virtualInputManager2:SendKeyEvent(false, Enum.KeyCode.V, false, humanoidRootPart)
			end
		end

		while task.wait(0.35) do
			v23(fn7)
		end
	end)
end

task.spawn(function()
	local VirtualInputManager = game:GetService("VirtualInputManager")
	local Players2 = game:GetService("Players")

	local function fn3()
		if getgenv()._CuongdzInfRangeActive then
			return
		end
		local config = v27().Config
		local flag7 = config

		if config then
			flag7 = config.SoruDame == true or config.SoruDracoDame == true
		end

		if flag7 then
			local localPlayer3 = Players2.LocalPlayer
			local v29 = v

			if v29 and v29.Character and v29.Character:FindFirstChild("HumanoidRootPart") then
				if not (not (localPlayer3 and localPlayer3.Character and localPlayer3.Character:FindFirstChild("HumanoidRootPart")) or not (((localPlayer3.Character.HumanoidRootPart.Position - v29.Character.HumanoidRootPart.Position)).Magnitude < 150)) then
					VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.R, false, game)
					task.wait(0.05)
					VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.R, false, game)
				end
			end
		end
	end

	while task.wait(0.15) do
		v23(fn3)
	end
end)

ForceEnablePvP = function()
	pcall(function()
		local main = localPlayer2.PlayerGui:FindFirstChild("Main")
		Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("EnablePvp")

		if main then
			local pvpDisabled = main:FindFirstChild("PvpDisabled") or main:FindFirstChild("SafeZone")

			if pvpDisabled and pvpDisabled.Visible then
				local v29, v30, v31 = pairs(getconnections(pvpDisabled.MouseButton1Click))
				local v32, v33, v34 = __cuongdz_forgprep(v29, v30, v31)

				while true do
					local v35 = table.pack(v32(v33, v34))
					v34 = v35[1]

					if not (v34 ~= nil) then
						break
					else
						(v35[2]):Fire()
					end
				end
			end
		end
	end)
end

pcall(function()
	local waterBasePlane = workspace.Map and workspace.Map["WaterBase-Plane"]

	if waterBasePlane then
		waterBasePlane.Size = Vector3.new(1000, 112, 1000)
	end
end)

task.spawn(function()
	while task.wait(2) do
		ForceEnablePvP()
	end
end)

if getgenv().MainUI then
	pcall(function()
		getgenv().MainUI:Destroy()
	end)

	local str12 = "MainUI"
	getgenv()[str12] = nil
end

if getgenv().Config.BlackScreen then
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "ScreenGui"
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui.Parent = Services.CoreGui
	local frame = Instance.new("Frame")
	frame.Name = "Frame"
	frame.Position = UDim2.new(-0.206146, 0, -0.150063, 0)
	frame.Size = UDim2.new(0, 2544, 0, 1355)
	frame.BackgroundColor3 = Color3.new(0.0235294, 0.0235294, 0.0235294)
	frame.BorderSizePixel = 0
	frame.Parent = screenGui
	local textLabel = Instance.new("TextLabel")
	textLabel.Position = UDim2.new(0.462572, 0, 0.343508, 0)
	textLabel.Size = UDim2.new(0, 200, 0, 50)
	textLabel.BackgroundTransparency = 1
	textLabel.Text = "Time Elapsed : ..."
	textLabel.TextColor3 = Color3.new(1, 1, 1)
	textLabel.TextSize = 28
	textLabel.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	textLabel.Parent = screenGui
	local str12 = "_BS_TimeLabel"
	getgenv()[str12] = textLabel
	local textLabel2 = Instance.new("TextLabel")
	textLabel2.Position = UDim2.new(0.462572, 0, 0.266818, 0)
	textLabel2.Size = UDim2.new(0, 200, 0, 50)
	textLabel2.BackgroundTransparency = 1
	textLabel2.Text = "Bounty Earned : ...."
	textLabel2.TextColor3 = Color3.new(1, 1, 1)
	textLabel2.TextSize = 28
	textLabel2.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	textLabel2.Parent = screenGui
	local str13 = "_BS_BountyLabel"
	getgenv()[str13] = textLabel2
	local textLabel3 = Instance.new("TextLabel")
	textLabel3.Position = UDim2.new(0.462572, 0, 0.204578, 0)
	textLabel3.Size = UDim2.new(0, 200, 0, 50)
	textLabel3.BackgroundTransparency = 1
	textLabel3.Text = "Target : "
	textLabel3.TextColor3 = Color3.new(1, 1, 1)
	textLabel3.TextSize = 25
	textLabel3.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	textLabel3.Parent = screenGui
	local str14 = "_BS_TargetLabel"
	getgenv()[str14] = textLabel3
	local textLabel4 = Instance.new("TextLabel")
	textLabel4.Position = UDim2.new(0.350045, 0, 0.0638366, 0)
	textLabel4.Size = UDim2.new(0, 571, 0, 102)
	textLabel4.BackgroundTransparency = 1
	textLabel4.Text = "Cuongdz Hub - Auto Bounty"
	textLabel4.TextColor3 = Color3.new(1, 1, 1)
	textLabel4.TextSize = 35
	textLabel4.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	textLabel4.Parent = screenGui
	local frame2 = Instance.new("Frame")
	frame2.Position = UDim2.new(0.361577, 0, 0.191517, 0)
	frame2.Size = UDim2.new(0, 533, 0, 1)
	frame2.BackgroundColor3 = Color3.new(0.686275, 0.0980392, 0.658824)
	frame2.BorderSizePixel = 0
	frame2.Parent = screenGui
	local str15 = "MainUI"
	getgenv()[str15] = screenGui
end

localPlayer2.Chatted:Connect(function(arg492_1)
	local str12 = arg492_1:lower()

	if not (str12 == "/randtp") then
		if not (str12 == "/stoptp") then
			if str12 == "/newtp" then
				pickNewTarget("manual")
			end
		else
			print("Button Clicked Stopping all activities and hopping server...")
			stopAll(true)
		end
	else
		startRandom()
	end
end)

stopRandomTp = function()
	print("Stopping RandomTP ...")
	stopAll(true)
end

newTarget = function()
	pickNewTarget("manual")
end

startRandom()

sendKillWebhook = function(arg495_1, arg495_2, arg495_3, arg495_4, arg495_5, arg495_6)
	local v29 = arg495_1
	local v30 = arg495_2
	local v31 = arg495_3
	local v32 = arg495_4
	local v33 = arg495_5
	local v34 = arg495_6

	if not (not getgenv().Config.Webhook.Enabled or getgenv().Config.Webhook.Url == "") then
		local url = getgenv().Config.Webhook.Url

		formatBounty = function(arg496_1)
			local v35 = arg496_1
			if v35 >= 1000000 then
				return string.format("%.1fM", v35 / 1000000)
			end

			if not (v35 >= 1000) then
				return tostring(v35)
			end
			return string.format("%.1fK", v35 / 1000)
		end

		local tbl12 = {
			username = "Cuongdz Bot",
			avatar_url = "https://cdn.discordapp.com/attachments/1483412809957113917/1505120553734766713/cte_2.jfif?ex=6a09783f&is=6a0826bf&hm=8d8bf1376c3a05cbf82f7f36dc174b1c4d026c73fd391c5daea947010c6b4d41&",
			embeds = {
				[1] = {
					title = " <a:a_afx_heart_pink:1213626268205973504> Î±Ï…Ñ‚Ïƒ Ð²ÏƒÏ…Î·Ñ‚Ñƒ <a:a_afx_heart_pink:1213626268205973504> ",
					description = "Kill Player",
					color = 11986679,
					fields = {
						[1] = {
							name = " <a:ast_dcr_thovotay:1418115206671892521> Target",
							value = "```" .. v29 .. "```",
							inline = true,
						},
						[2] = {
							name = " <a:ast_dcr_thovotay:1418115206671892521> Bounty Earned",
							value = "```" .. formatBounty(v30) .. "```",
							inline = false,
						},
						[3] = {
							name = " <a:ast_dcr_thovotay:1418115206671892521> Total Earned",
							value = "```" .. formatBounty(v32) .. "```",
							inline = false,
						},
						[4] = {
							name = " <a:ast_dcr_thovotay:1418115206671892521> Current Bounty",
							value = "```" .. formatBounty(v31) .. "```",
							inline = true,
						},
						[5] = {
							name = " <a:ast_dcr_thovotay:1418115206671892521> Total Kill",
							value = "```" .. tostring(v33) .. "```",
							inline = true,
						},
						[6] = {
							name = " <a:ast_dcr_thovotay:1418115206671892521> Bounty Per Hour",
							value = "```" .. formatBounty(v34) .. " / hr```",
							inline = false,
						},
						[7] = {
							name = " <a:ast_dcr_thovotay:1418115206671892521> Hunter",
							value = "```" .. localPlayer.Name .. "```",
							inline = false,
						},
					},
					footer = {
						text = "Cuongdz Hub | " .. os.date("%H:%M:%S %d/%m/%Y"),
						icon_url = "https://cdn.discordapp.com/attachments/1483412809957113917/1505120554104127528/cute.jfif?ex=6a09783f&is=6a0826bf&hm=5cf5e8f83ba3c797a5901813eb66d4df716f617473ce7c089d6f66912f205dc5&",
					},
					thumbnail = {
						url = "https://cdn.discordapp.com/attachments/1503282260856672367/1504877443993833714/1778860380021.png?ex=6a0895d5&is=6a074455&hm=86c9de11e9c2f8b291bda710bb406d11144c7af5fe5fd26edb34ea84b7c8aeef&",
					},
					image = {
						url = "https://cdn.discordapp.com/attachments/1325479541195673610/1504873598450663595/1778860201529.png?ex=6a089241&is=6a0740c1&hm=5b09db29f8c9e48e88f5026c45977d2a41c9343746dae3bae37bbdbf4f7cfc3e&",
					},
				},
			},
		}

		pcall(function()
			local json = Services.HttpService:JSONEncode(tbl12)

			local ok, result = pcall(function()
				if not syn then
					return request({
						Url = url,
						Method = "POST",
						Headers = { ["Content-Type"] = "application/json" },
						Body = json,
					})
				end

				return syn.request({
					Url = url,
					Method = "POST",
					Headers = { ["Content-Type"] = "application/json" },
					Body = json,
				})
			end)

			if not ok then
				print(" Webhook error: " .. tostring(result))
			else
				print(" Sent kill webhook: " .. v29)
			end
		end)

		return
	end
end

do
	local str12 = "CuongdzHub_DataBounty"
	local str13 = str12 .. "/TotalBounty_" .. game.Players.LocalPlayer.Name .. ".json"

	if not isfolder(str12) then
		makefolder(str12)
	end

	local n6 = 0
	local n7 = 0
	local n8 = 0
	local n9 = 0
	local now2 = os.time()
	local now3 = os.time()

	loadEarnedData = function()
		local ok, result = pcall(function()
			if not isfile(str13) then
				writefile(str13, Services.HttpService:JSONEncode({
					TotalEarned = 0,
					AllTimeKills = 0,
					TotalTimeElapsed = 0,
					SessionEarned = 0,
					LastSaveTimestamp = os.time(),
					LastSave = os.date("%H:%M %d/%m/%Y"),
					Player = game.Players.LocalPlayer.Name,
				}))
			else
				local v29 = readfile(str13)

				if v29 and v29 ~= "" then
					local data = Services.HttpService:JSONDecode(v29)
					n6 = tonumber(data.TotalEarned) or 0
					n7 = tonumber(data.AllTimeKills) or 0
					n9 = tonumber(data.TotalTimeElapsed) or 0
					n8 = 0
				end
			end
		end)

		if not ok then
			n6 = 0
			n7 = 0
			n8 = 0
			n9 = 0
		end
	end

	loadEarnedData()

	saveEarnedData = function()
		pcall(function()
			local n10 = math.floor(os.time() - now2)
			now3 = os.time()

			writefile(str13, Services.HttpService:JSONEncode({
				TotalEarned = n6,
				AllTimeKills = n7,
				TotalTimeElapsed = n9 + n10,
				SessionEarned = n8,
				LastSaveTimestamp = now3,
				LastSave = os.date("%H:%M %d/%m/%Y"),
				Player = game.Players.LocalPlayer.Name,
			}))
		end)
	end

	postBountyToBackend = function(arg503_1)
		local v29 = arg503_1

		task.spawn(function()
			pcall(function()
				local str14 = "http://103.252.137.160:3000/multi/api/Bounty"
				local name = game.Players.LocalPlayer.Name
				local str15 = "iemnacutez.19.09.2011"
				local str16 = "BountyTrack"

				local function fn3(arg506_1)
					local v30 = arg506_1
					local str17 = v30

					if v30 == "Fruit" then
						str17 = "Blox Fruit"
					end

					local localPlayer3 = game.Players.LocalPlayer

					if localPlayer3.Character then
						local v31, v32, v33 = pairs(localPlayer3.Character:GetChildren())
						local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)
						local exitTo = nil
						local v37

						while true do
							local v38 = table.pack(v34(v35, v36))
							v36 = v38[1]

							if not (v36 ~= nil) then
								exitTo = 1
								break
							else
								v37 = v38[2]
								if not (v37:IsA("Tool") and v37.ToolTip == str17) then
									continue
								end
								break
							end
						end

						if exitTo ~= 1 then
							return v37.Name
						end
					end

					local backpack = localPlayer3:FindFirstChild("Backpack")

					if backpack then
						local v31, v32, v33 = pairs(backpack:GetChildren())
						local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)
						local v37

						while true do
							local v38 = table.pack(v34(v35, v36))
							v36 = v38[1]

							if not (v36 ~= nil) then
								return "None"
							else
								v37 = v38[2]
								if not (v37:IsA("Tool") and v37.ToolTip == str17) then
									continue
								end
								break
							end
						end

						return v37.Name
					end

					return "None"
				end

				local n10 = n9 + math.floor(os.time() - now2)
				local n11 = 0

				if n10 > 0 and n6 > 0 then
					n11 = math.floor(n6 / n10 * 3600)
				end

				local currentServerRegion = getgenv().CurrentServerRegion

				if not currentServerRegion then
					pcall(function()
						if isfile("CuongdzHub_DataBounty/CurrentRegion.txt") then
							currentServerRegion = readfile("CuongdzHub_DataBounty/CurrentRegion.txt")
						end
					end)
				end

				if not currentServerRegion or currentServerRegion == "" then
					local config = getgenv().Config
					local hopRegion = config

					if config then
						hopRegion = getgenv().Config.HopRegion or getgenv().Config.Region
					end

					currentServerRegion = hopRegion or "Unknown"
				end

				local json = Services.HttpService:JSONEncode({
					Name = name,
					Target = v29 or "",
					SessionBounty = n8,
					TotalBounty = n6,
					BPH = n11,
					Kills = n7,
					TimeElapsed = n10,
					Melee = fn3("Melee"),
					Sword = fn3("Sword"),
					Gun = fn3("Gun"),
					Fruit = fn3("Fruit"),
					JobId = game.JobId,
					Region = tostring(currentServerRegion),
				})

				local hash = syn and syn.crypt and syn.crypt.hash
				local hash2 = hash

				if not hash then
					hash2 = crypt and crypt.hash
				end

				local v30 = hash2
				local str17 = ""

				if v30 then
					str17 = v30(str16 .. name .. str15, "sha256")
				end

				local request_ = syn and syn.request or request

				if request_ then
					request_({
						Url = str14,
						Method = "POST",
						Headers = {
							["Content-Type"] = "application/json",
							["x-group"] = str16,
							["x-signature"] = str17,
						},
						Body = json,
					})
				end
			end)
		end)
	end

	task.spawn(function()
		task.wait(3)
		postBountyToBackend("")
	end)

	formatTime = function(arg509_1)
		local v29 = arg509_1
		return string.format("%dh %dm %02ds", math.floor(v29 / 3600), math.floor(v29 % 3600 / 60), v29 % 60)
	end

	task.spawn(function()
		task.wait(2)
		local now4 = tick()

		while task.wait(1) do
			pcall(function()
				if tick() - now4 >= 15 then
					now4 = tick()
					saveEarnedData()
				end

				if not getgenv().Config.BlackScreen then
					return
				end
				local bsTimeLabel = getgenv()._BS_TimeLabel
				local bsBountyLabel = getgenv()._BS_BountyLabel
				local bsTargetLabel = getgenv()._BS_TargetLabel
				if not bsTimeLabel or not bsBountyLabel or not bsTargetLabel then
					return
				end
				bsTimeLabel.Text = "Time Elapsed : " .. formatTime(n9 + math.floor(os.time() - now2))
				bsBountyLabel.Text = "Bounty Earned : +" .. tostring(n8) .. "$ | Total: " .. tostring(n6) .. "$"

				if not flag5 then
					if not v then
						bsTargetLabel.Text = "Target : Searching..."
					else
						bsTargetLabel.Text = "Target : " .. v.Name .. " (" .. tostring(getBounty(v)) .. "$)"
					end
				else
					bsTargetLabel.Text = "Target : Scanning..."
				end
			end)
		end
	end)

	local n10 = 0

	spawn(function()
		task.wait(1)

		pcall(function()
			n10 = tonumber(getBounty(game.Players.LocalPlayer)) or 0
		end)

		while task.wait(0.1) do
			pcall(function()
				local n11 = tonumber(getBounty(game.Players.LocalPlayer)) or 0

				if n10 > 0 then
					if not (n11 > n10) then
						if n11 < n10 then
							local n12 = n10 - n11
							n6 = (tonumber(n6) or 0) - n12
							saveEarnedData()
						end
					else
						local n12 = n11 - n10
						local str14 = "Unknown"

						pcall(function()
							local notifications = game.Players.LocalPlayer.PlayerGui:FindFirstChild("Notifications")

							if notifications then
								local v29, v30, v31 = ipairs(notifications:GetChildren())
								local v32, v33, v34 = __cuongdz_forgprep(v29, v30, v31)

								while true do
									local v35 = table.pack(v32(v33, v34))
									v34 = v35[1]

									if not (v34 ~= nil) then
										break
									else
										local v36 = v35[2]
										local isTextLabel = v36:IsA("TextLabel") and v36 or v36:FindFirstChildWhichIsA("TextLabel", true)

										if isTextLabel and isTextLabel.Text and isTextLabel.Text ~= "" then
											local match = isTextLabel.Text:match("([%w_]+)!")
											if match then
												str14 = match
												break
											end
										end
									end
								end
							end
						end)

						if str14 == "Unknown" and v and v.Name then
							str14 = v.Name
						end

						task.spawn(function()
							sendKillMessage(n12, str14)
						end)

						n8 = (tonumber(n8) or 0) + n12
						n6 = (tonumber(n6) or 0) + n12
						n7 = (tonumber(n7) or 0) + 1
						local n13 = n9 + math.floor(os.time() - now2)
						local n14 = 0

						if n13 > 0 and n6 > 0 then
							n14 = math.floor(n6 / n13 * 3600)
						end

						sendKillWebhook(str14, n12, n11, n6, n7, n14)
						saveEarnedData()

						task.spawn(function()
							postBountyToBackend(str14)
						end)

						if getgenv().DynamicBounty_API then
							getgenv().DynamicBounty_API.SetStatus("Earned " .. tostring(n12) .. " From " .. str14, 5)
						end
					end
				end

				if n11 > 0 then
					n10 = n11
				end
			end)
		end
	end)

	IsPvpOn = function(arg518_1)
		return arg518_1:GetAttribute("PvpDisabled") ~= true
	end

	if not getgenv().Config.BlackScreen then
		local TweenService, RunService2, localPlayer3, v29, str14, tbl12, screenGui

		do
			local CoreGui = game:GetService("CoreGui")
			TweenService = game:GetService("TweenService")
			RunService2 = game:GetService("RunService")
			game:GetService("UserInputService")
			localPlayer3 = game:GetService("Players").LocalPlayer
			local tbl13 = {}
			local str15 = "Dark"

			local tbl14 = {
				MainBg = Color3.fromHex("#000000"),
				MainBgTrans = 0.25,
				ContainerBg = Color3.fromHex("#525252"),
				ContainerTrans = 0.6,
				PillBack = Color3.fromRGB(15, 15, 15),
				TextColor = Color3.fromHex("#FFFFFF"),
				DescTextColor = Color3.fromHex("#AAAAAA"),
				MainStroke = Color3.fromHex("#FFFFFF"),
			}

			local str16 = "TextContrast"
			local colorSequence = ColorSequence.new

			local tbl15 = {
				[1] = ColorSequenceKeypoint.new(0, Color3.fromHex("#808080")),
				[2] = ColorSequenceKeypoint.new(0.5, Color3.fromHex("#D3D3D3")),
				[3] = ColorSequenceKeypoint.new(1, Color3.fromHex("#000000")),
			}

			tbl14[str16] = colorSequence(tbl15)
			local str17 = "Wave"
			local colorSequence2 = ColorSequence.new

			local tbl16 = {
				[1] = ColorSequenceKeypoint.new(0, Color3.fromHex("#0D0D0D")),
				[2] = ColorSequenceKeypoint.new(0.5, Color3.fromHex("#1A1A1A")),
				[3] = ColorSequenceKeypoint.new(1, Color3.fromHex("#0D0D0D")),
			}

			tbl14[str17] = colorSequence2(tbl16)
			local str18 = "TextGrad"
			local colorSequence3 = ColorSequence.new

			local tbl17 = {
				[1] = ColorSequenceKeypoint.new(0, Color3.fromHex("#FFFFFF")),
				[2] = ColorSequenceKeypoint.new(0.5, Color3.fromHex("#8A8A8A")),
				[3] = ColorSequenceKeypoint.new(1, Color3.fromHex("#1A1A1A")),
			}

			tbl14[str18] = colorSequence3(tbl17)
			tbl14.RowStroke = Color3.fromHex("#FFFFFF")
			local str19 = "RowStrokeGrad"
			local colorSequence4 = ColorSequence.new

			local tbl18 = {
				[1] = ColorSequenceKeypoint.new(0, Color3.fromHex("#FFFFFF")),
				[2] = ColorSequenceKeypoint.new(0.5, Color3.fromHex("#555555")),
				[3] = ColorSequenceKeypoint.new(1, Color3.fromHex("#54626F")),
			}

			tbl14[str19] = colorSequence4(tbl18)
			tbl14.ToggleActive = Color3.fromHex("#888888")
			local str20 = "LoopSeq"
			local colorSequence5 = ColorSequence.new

			local tbl19 = {
				[1] = ColorSequenceKeypoint.new(0, Color3.fromHex("#AAAAAA")),
				[2] = ColorSequenceKeypoint.new(0.5, Color3.fromHex("#222222")),
				[3] = ColorSequenceKeypoint.new(1, Color3.fromHex("#000000")),
			}

			tbl14[str20] = colorSequence5(tbl19)
			tbl14.HoloBeam = Color3.fromHex("#B4DCFF")
			tbl13[str15] = tbl14
			v29 = tbl13
			str14 = "Dark"

			tbl12 = {
				Containers = {},
				TextGradients = {},
				RotatingGradients = {},
				AnimatedGradients = {},
				RowStrokes = {},
				RowStrokeGradients = {},
				Descriptions = {},
				Switches = {},
			}

			screenGui = Instance.new("ScreenGui")
			screenGui.Name = "Cuongdz_DynamicBounty_" .. math.random(1000, 9999)
			screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			screenGui.ResetOnSpawn = false

			if not gethui then
				pcall(function()
					screenGui.Parent = CoreGui
				end)

				if not screenGui.Parent then
					screenGui.Parent = localPlayer3:WaitForChild("PlayerGui")
				end
			else
				screenGui.Parent = gethui()
			end
		end

		local str15 = "MainUI"
		getgenv()[str15] = screenGui

		ApplyTextGradient = function(arg520_1)
			local v30 = arg520_1

			if v30:IsA("TextLabel") or v30:IsA("TextButton") or v30:IsA("TextBox") then
				v30.TextColor3 = v29[str14].TextColor
				local uiGradient = Instance.new("UIGradient", v30)
				uiGradient.Rotation = 90
				uiGradient.Color = v29[str14].TextContrast
				table.insert(tbl12.TextGradients, uiGradient)
				local uiStroke = Instance.new("UIStroke")
				uiStroke.Color = Color3.fromRGB(10, 10, 10)
				uiStroke.Thickness = 0.5
				uiStroke.Transparency = 0
				uiStroke.Parent = v30
			end
		end

		local frame
		frame = Instance.new("Frame", screenGui)
		frame.Name = "DynamicIslandNotch"
		frame.Size = UDim2.new(0, 200, 0, 32)
		frame.Position = UDim2.new(0.5, 0, 0, 12)
		frame.AnchorPoint = Vector2.new(0.5, 0)
		frame.BackgroundColor3 = v29[str14].PillBack
		frame.BackgroundTransparency = 0.1
		frame.BorderSizePixel = 0
		frame.ZIndex = 20
		local str16 = "CornerRadius"
		Instance.new("UICorner", frame)[str16] = UDim.new(1, 0)
		local uiGradient
		local uiStroke = Instance.new("UIStroke", frame)
		uiStroke.Thickness = 1.5
		uiStroke.Color = v29[str14].MainStroke
		uiGradient = Instance.new("UIGradient", uiStroke)
		uiGradient.Color = v29[str14].LoopSeq
		table.insert(tbl12.RotatingGradients, uiGradient)
		local uiScale
		uiScale = Instance.new("UIScale", frame)
		uiScale.Scale = 1
		local textButton
		textButton = Instance.new("TextButton", frame)
		textButton.Size = UDim2.new(1, 0, 1, 0)
		textButton.BackgroundTransparency = 1
		textButton.Text = ""
		textButton.ZIndex = 25

		do
			local frame2 = Instance.new("Frame", frame)
			frame2.Size = UDim2.new(0, 11, 0, 11)
			frame2.Position = UDim2.new(0, 14, 0.5, 0)
			frame2.AnchorPoint = Vector2.new(0, 0.5)
			frame2.BackgroundColor3 = Color3.fromRGB(20, 30, 45)
			local str17 = "CornerRadius"
			Instance.new("UICorner", frame2)[str17] = UDim.new(1, 0)
			local frame3 = Instance.new("Frame", frame2)
			frame3.Size = UDim2.new(0, 5, 0, 5)
			frame3.Position = UDim2.new(0.5, 0, 0.5, 0)
			frame3.AnchorPoint = Vector2.new(0.5, 0.5)
			frame3.BackgroundColor3 = Color3.fromRGB(40, 80, 120)
			local str18 = "CornerRadius"
			Instance.new("UICorner", frame3)[str18] = UDim.new(1, 0)
		end

		do
			local frame2 = Instance.new("Frame", frame)
			frame2.Size = UDim2.new(0, 7, 0, 7)
			frame2.Position = UDim2.new(0, 32, 0.5, 0)
			frame2.AnchorPoint = Vector2.new(0, 0.5)
			frame2.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
			local str17 = "CornerRadius"
			Instance.new("UICorner", frame2)[str17] = UDim.new(1, 0)
		end

		do
			local canvasGroup = Instance.new("CanvasGroup", frame)
			canvasGroup.Name = "TextContainer"
			canvasGroup.Size = UDim2.new(1, -50, 1, 0)
			canvasGroup.Position = UDim2.new(0, 44, 0, 0)
			canvasGroup.BackgroundTransparency = 1
			local uiGradient2 = Instance.new("UIGradient", canvasGroup)
			local str17 = "Transparency"
			local numberSequence = NumberSequence.new

			local tbl13 = {
				[1] = NumberSequenceKeypoint.new(0, 1),
				[2] = NumberSequenceKeypoint.new(0.15, 0),
				[3] = NumberSequenceKeypoint.new(0.85, 0),
				[4] = NumberSequenceKeypoint.new(1, 1),
			}

			uiGradient2[str17] = numberSequence(tbl13)
			local textLabel = Instance.new("TextLabel", canvasGroup)
			textLabel.Name = "DefaultStatus"
			textLabel.Size = UDim2.new(1, 0, 1, 0)
			textLabel.Position = UDim2.new(0, -17.5, 0, 0)
			textLabel.BackgroundTransparency = 1
			textLabel.Font = Enum.Font.GothamBold
			textLabel.Text = "cuongdz hub"
			textLabel.TextSize = 14
			textLabel.TextTransparency = 0
			textLabel.TextXAlignment = Enum.TextXAlignment.Center
			textLabel.TextYAlignment = Enum.TextYAlignment.Center
			ApplyTextGradient(textLabel)
			local textLabel2 = Instance.new("TextLabel", canvasGroup)
			textLabel2.Name = "StatusMarquee"
			textLabel2.Size = UDim2.new(0, 0, 1, 0)
			textLabel2.Position = UDim2.new(0, 0, 0, 0)
			textLabel2.BackgroundTransparency = 1
			textLabel2.Font = Enum.Font.GothamBold
			textLabel2.Text = ""
			textLabel2.TextSize = 11.5
			textLabel2.TextXAlignment = Enum.TextXAlignment.Left
			textLabel2.AutomaticSize = Enum.AutomaticSize.X
			ApplyTextGradient(textLabel2)
			local tbl14 = {}
			local flag7 = false
			local str18 = ""

			ProcessStatusQueue = function()
				if flag7 then
					return
				end
				flag7 = true
				local uiStroke2 = textLabel:FindFirstChildOfClass("UIStroke")

				while #tbl14 > 0 do
					local v30 = table.remove(tbl14, 1)
					local text = v30.text
					local duration = v30.duration
					textLabel2.Position = UDim2.new(2, 0, 0, 0)
					textLabel2.Text = ""
					local tween2 = TweenService:Create(textLabel, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { TextTransparency = 1 })
					tween2:Play()

					if uiStroke2 then
						TweenService:Create(uiStroke2, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { Transparency = 1 }):Play()
					end

					tween2.Completed:Wait()
					textLabel.Visible = false
					textLabel2.Text = tostring(text)
					task.wait()
					local x = canvasGroup.AbsoluteSize.X
					local n11 = -(textLabel2.AbsoluteSize.X + 150)
					local n12 = x + math.abs(n11)
					local n13 = 50
					local n14 = type(duration) == "number" and duration > 0 and duration or n12 / n13
					textLabel2.Position = UDim2.new(0, x + 10, 0, 0)
					tween = TweenService:Create(textLabel2, TweenInfo.new(n14, Enum.EasingStyle.Linear), { Position = UDim2.new(0, n11, 0, 0) })
					tween:Play()
					tween.Completed:Wait()
					tween = nil
					textLabel2.Text = ""
					textLabel2.Position = UDim2.new(0, 0, 0, 0)
					textLabel.Visible = true
					textLabel.TextTransparency = 1

					if uiStroke2 then
						uiStroke2.Transparency = 1
					end

					local tween3 = TweenService:Create(textLabel, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { TextTransparency = 0 })
					tween3:Play()

					if uiStroke2 then
						TweenService:Create(uiStroke2, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { Transparency = 0 }):Play()
					end

					tween3.Completed:Wait()
				end

				flag7 = false
				str18 = ""
			end

			SetStatus = function(arg522_1, arg522_2)
				local v30 = arg522_2
				local text = tostring(arg522_1)
				if text == "" then
					return
				end
				local flag8 = string.sub(text, 1, 7) == "Target:"
				local flag9 = string.sub(str18, 1, 7) == "Target:"

				if flag8 and flag9 then
					if flag7 and tween then
						if textLabel2 and string.sub(textLabel2.Text, 1, 7) == "Target:" then
							textLabel2.Text = text
						end
					end

					return
				end

				if text == str18 then
					return
				end
				local v31, v32, v33 = ipairs(tbl14)
				local v34, v35, v36 = __cuongdz_forgprep(v31, v32, v33)

				while true do
					local v37 = table.pack(v34(v35, v36))
					v36 = v37[1]

					if not (v36 ~= nil) then
						str18 = text
						table.insert(tbl14, { text = text, duration = v30 })

						if not flag7 then
							task.spawn(ProcessStatusQueue)
						end

						return
					else
						if not ((v37[2]).text == text) then
							continue
						end
						break
					end
				end
			end
		end

		local v30, v31, v32, frame2
		local frame3 = Instance.new("Frame", screenGui)
		frame3.Name = "HologramEmitters"
		frame3.Size = UDim2.new(1, 0, 1, 0)
		frame3.BackgroundTransparency = 1
		frame3.ZIndex = 5

		CreateLightRay = function(arg523_1, arg523_2, arg523_3)
			local v33 = arg523_1
			local v34 = arg523_2
			local v35 = arg523_3
			local frame4 = Instance.new("Frame", frame3)
			frame4.Name = "LightRay"
			frame4.AnchorPoint = Vector2.new(0.5, 0)
			frame4.Position = UDim2.new(0.5, v33, 0, 44)
			frame4.Size = UDim2.new(0, v35, 0, 0)
			frame4.BackgroundColor3 = v29[str14].HoloBeam
			frame4.BackgroundTransparency = 1
			frame4.BorderSizePixel = 0
			frame4.Rotation = v34
			local uiGradient2 = Instance.new("UIGradient", frame4)
			local str17 = "Transparency"
			local numberSequence = NumberSequence.new

			local tbl13 = {
				[1] = NumberSequenceKeypoint.new(0, 0.2),
				[2] = NumberSequenceKeypoint.new(0.4, 0.6),
				[3] = NumberSequenceKeypoint.new(0.85, 0.9),
				[4] = NumberSequenceKeypoint.new(1, 1),
			}

			uiGradient2[str17] = numberSequence(tbl13)
			local str18 = "Color"
			local colorSequence = ColorSequence.new

			local tbl14 = {
				[1] = ColorSequenceKeypoint.new(0, Color3.fromHex("#FFFFFF")),
				[2] = ColorSequenceKeypoint.new(0.5, v29[str14].HoloBeam),
				[3] = ColorSequenceKeypoint.new(1, Color3.fromHex("#54626F")),
			}

			uiGradient2[str18] = colorSequence(tbl14)
			uiGradient2.Rotation = 90
			return frame4
		end

		v30 = CreateLightRay(0, 0, 220)
		v31 = CreateLightRay(-50, -18, 140)
		v32 = CreateLightRay(50, 18, 140)
		frame2 = Instance.new("Frame", frame3)
		frame2.Name = "ProjectorRing"
		frame2.AnchorPoint = Vector2.new(0.5, 0.5)
		frame2.Position = UDim2.new(0.5, 0, 0, 44)
		frame2.Size = UDim2.new(0, 0, 0, 0)
		frame2.BackgroundTransparency = 1
		local uiStroke2
		uiStroke2 = Instance.new("UIStroke", frame2)
		uiStroke2.Color = Color3.fromHex("#FFFFFF")
		uiStroke2.Thickness = 2
		uiStroke2.Transparency = 1
		local str17 = "CornerRadius"
		Instance.new("UICorner", frame2)[str17] = UDim.new(1, 0)
		local canvasGroup
		canvasGroup = Instance.new("CanvasGroup", screenGui)
		canvasGroup.Name = "HoloBountyWindow"
		canvasGroup.Size = UDim2.new(0, 360, 0, 280)
		canvasGroup.Position = UDim2.new(0.5, 0, 0, 68)
		canvasGroup.AnchorPoint = Vector2.new(0.5, 0)
		canvasGroup.BackgroundColor3 = v29[str14].MainBg
		canvasGroup.BackgroundTransparency = v29[str14].MainBgTrans
		canvasGroup.BorderSizePixel = 0
		canvasGroup.GroupTransparency = 1
		canvasGroup.Visible = false
		canvasGroup.ZIndex = 15
		local str18 = "CornerRadius"
		Instance.new("UICorner", canvasGroup)[str18] = UDim.new(0, 14)
		local uiScale2
		uiScale2 = Instance.new("UIScale", canvasGroup)
		uiScale2.Scale = 0.7
		local uiGradient2
		local uiStroke3 = Instance.new("UIStroke", canvasGroup)
		uiStroke3.Thickness = 1.5
		uiStroke3.Color = v29[str14].MainStroke
		uiGradient2 = Instance.new("UIGradient", uiStroke3)
		uiGradient2.Color = v29[str14].LoopSeq

		do
			local str19 = "Transparency"
			local numberSequence = NumberSequence.new

			local tbl13 = {
				[1] = NumberSequenceKeypoint.new(0, 1),
				[2] = NumberSequenceKeypoint.new(0.15, 0.4),
				[3] = NumberSequenceKeypoint.new(0.5, 0),
				[4] = NumberSequenceKeypoint.new(0.85, 0.4),
				[5] = NumberSequenceKeypoint.new(1, 1),
			}

			uiGradient2[str19] = numberSequence(tbl13)
		end

		table.insert(tbl12.RotatingGradients, uiGradient2)
		local frame4
		frame4 = Instance.new("Frame", canvasGroup)
		frame4.Name = "Scanline"
		frame4.Size = UDim2.new(1, 0, 0, 2)
		frame4.Position = UDim2.new(0, 0, 0, 0)
		frame4.BackgroundColor3 = Color3.fromHex("#FFFFFF")
		frame4.BackgroundTransparency = 0.7
		frame4.BorderSizePixel = 0
		frame4.ZIndex = 20

		do
			local uiGradient3 = Instance.new("UIGradient", frame4)
			local str19 = "Transparency"
			local numberSequence = NumberSequence.new
			local tbl13 = { [1] = NumberSequenceKeypoint.new(0, 1), [2] = NumberSequenceKeypoint.new(0.5, 0.2), [3] = NumberSequenceKeypoint.new(1, 1) }
			uiGradient3[str19] = numberSequence(tbl13)
		end

		do
			local frame5 = Instance.new("Frame", canvasGroup)
			frame5.Name = "Header"
			frame5.Size = UDim2.new(1, 0, 0, 42)
			frame5.BackgroundTransparency = 1
			local textLabel = Instance.new("TextLabel", frame5)
			textLabel.Size = UDim2.new(0, 200, 1, 0)
			textLabel.Position = UDim2.new(0, 14, 0, 0)
			textLabel.BackgroundTransparency = 1
			textLabel.Font = Enum.Font.GothamBold
			textLabel.Text = "BOUNTY STATS"
			textLabel.TextSize = 13
			textLabel.TextXAlignment = Enum.TextXAlignment.Left
			ApplyTextGradient(textLabel)
			local frame6 = Instance.new("Frame", frame5)
			frame6.Size = UDim2.new(0, 100, 0, 22)
			frame6.Position = UDim2.new(1, -112, 0.5, 0)
			frame6.AnchorPoint = Vector2.new(0, 0.5)
			frame6.BackgroundColor3 = v29[str14].ContainerBg
			frame6.BackgroundTransparency = v29[str14].ContainerTrans
			local str19 = "CornerRadius"
			Instance.new("UICorner", frame6)[str19] = UDim.new(0, 6)
			local uiStroke4 = Instance.new("UIStroke", frame6)
			uiStroke4.Color = v29[str14].RowStroke
			uiStroke4.Thickness = 1
			local uiGradient3 = Instance.new("UIGradient", uiStroke4)
			uiGradient3.Color = v29[str14].RowStrokeGrad
			table.insert(tbl12.RowStrokeGradients, uiGradient3)
			local textLabel2 = Instance.new("TextLabel", frame6)
			textLabel2.Size = UDim2.new(1, 0, 1, 0)
			textLabel2.BackgroundTransparency = 1
			textLabel2.Font = Enum.Font.GothamBold
			textLabel2.Text = "LIVE TRACKING"
			textLabel2.TextSize = 9.5
			ApplyTextGradient(textLabel2)
		end

		do
			local frame5 = Instance.new("Frame", canvasGroup)
			frame5.Name = "HeaderDiv"
			frame5.Size = UDim2.new(1, -20, 0, 1)
			frame5.Position = UDim2.new(0, 10, 0, 42)
			frame5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			frame5.BorderSizePixel = 0
			local uiGradient3 = Instance.new("UIGradient", frame5)
			local str19 = "Transparency"
			local numberSequence = NumberSequence.new
			local tbl13 = { [1] = NumberSequenceKeypoint.new(0, 1), [2] = NumberSequenceKeypoint.new(0.5, 0.4), [3] = NumberSequenceKeypoint.new(1, 1) }
			uiGradient3[str19] = numberSequence(tbl13)
		end

		do
			local scrollingFrame = Instance.new("ScrollingFrame", canvasGroup)
			scrollingFrame.Name = "Content"
			scrollingFrame.Size = UDim2.new(1, -20, 1, -48)
			scrollingFrame.Position = UDim2.new(0, 10, 0, 44)
			scrollingFrame.BackgroundTransparency = 1
			scrollingFrame.BorderSizePixel = 0
			scrollingFrame.ScrollBarThickness = 0
			scrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
			local uiPadding = Instance.new("UIPadding", scrollingFrame)
			uiPadding.PaddingTop = UDim.new(0, 4)
			uiPadding.PaddingBottom = UDim.new(0, 6)
			local uiListLayout = Instance.new("UIListLayout", scrollingFrame)
			uiListLayout.Padding = UDim.new(0, 9)
			uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
			uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder

			CreateStatRow = function(arg524_1, arg524_2, arg524_3, arg524_4)
				local v33 = arg524_2
				local v34 = arg524_3
				local v35 = arg524_4
				local frame5 = Instance.new("Frame", arg524_1)
				frame5.Size = UDim2.new(1, -4, 0, 34)
				frame5.BackgroundColor3 = v29[str14].ContainerBg
				frame5.BackgroundTransparency = v29[str14].ContainerTrans
				frame5.LayoutOrder = v35
				local str19 = "CornerRadius"
				Instance.new("UICorner", frame5)[str19] = UDim.new(0, 6)
				table.insert(tbl12.Containers, frame5)
				local uiStroke4 = Instance.new("UIStroke", frame5)
				uiStroke4.Color = v29[str14].RowStroke
				uiStroke4.Thickness = 1.2
				table.insert(tbl12.RowStrokes, uiStroke4)
				local uiGradient3 = Instance.new("UIGradient", uiStroke4)
				uiGradient3.Color = v29[str14].RowStrokeGrad
				table.insert(tbl12.RowStrokeGradients, uiGradient3)
				table.insert(tbl12.AnimatedGradients, uiGradient3)
				local textLabel = Instance.new("TextLabel", frame5)
				textLabel.Size = UDim2.new(0.5, -5, 1, 0)
				textLabel.Position = UDim2.new(0, 12, 0, 0)
				textLabel.BackgroundTransparency = 1
				textLabel.Font = Enum.Font.GothamBold
				textLabel.Text = v33
				textLabel.TextColor3 = v29[str14].DescTextColor
				textLabel.TextSize = 11
				textLabel.TextXAlignment = Enum.TextXAlignment.Left
				table.insert(tbl12.Descriptions, textLabel)
				local textLabel2 = Instance.new("TextLabel", frame5)
				textLabel2.Size = UDim2.new(0.5, -15, 1, 0)
				textLabel2.Position = UDim2.new(0.5, 5, 0, 0)
				textLabel2.BackgroundTransparency = 1
				textLabel2.Font = Enum.Font.GothamBold
				textLabel2.Text = v34
				textLabel2.TextSize = 12
				textLabel2.TextXAlignment = Enum.TextXAlignment.Right
				ApplyTextGradient(textLabel2)
				return { Row = frame5, Value = textLabel2 }
			end

			local tbl13 = {
				["Current Bounty"] = CreateStatRow(scrollingFrame, "Current Bounty", "0", 1).Value,
				["Bounty Earned"] = CreateStatRow(scrollingFrame, "Bounty Earned", "+0", 2).Value,
				["Bounty Per Hour"] = CreateStatRow(scrollingFrame, "Bounty Per Hour", "0 / hr", 3).Value,
				["Total Kill"] = CreateStatRow(scrollingFrame, "Total Kill", "0", 4).Value,
				["Total Earned"] = CreateStatRow(scrollingFrame, "Total Earned", "0", 5).Value,
			}

			local flag7 = false
			local flag8 = false

			ToggleHologramUI = function()
				if flag8 then
					return
				end
				flag8 = true
				flag7 = not flag7

				if not flag7 then
					TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Size = UDim2.new(0, 200, 0, 32) }):Play()
					TweenService:Create(frame2, TweenInfo.new(0.25, Enum.EasingStyle.Sine), { Size = UDim2.new(0, 0, 0, 0) }):Play()
					TweenService:Create(v30, TweenInfo.new(0.25, Enum.EasingStyle.Sine), { Size = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1 }):Play()
					TweenService:Create(v31, TweenInfo.new(0.25, Enum.EasingStyle.Sine), { Size = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1 }):Play()
					TweenService:Create(v32, TweenInfo.new(0.25, Enum.EasingStyle.Sine), { Size = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1 }):Play()
					local tween2 = TweenService:Create(canvasGroup, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), { Position = UDim2.new(0.5, 0, 0, 48), GroupTransparency = 1 })
					TweenService:Create(uiScale2, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), { Scale = 0.65 }):Play()
					tween2:Play()

					tween2.Completed:Connect(function()
						if not flag7 then
							canvasGroup.Visible = false
						end

						flag8 = false
					end)
				else
					canvasGroup.Visible = true
					TweenService:Create(frame, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.new(0, 260, 0, 36) }):Play()
					frame2.Size = UDim2.new(0, 10, 0, 10)
					uiStroke2.Transparency = 0.2
					TweenService:Create(frame2, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Size = UDim2.new(0, 160, 0, 28) }):Play()
					v30.Size = UDim2.new(0, 240, 0, 0)
					v31.Size = UDim2.new(0, 150, 0, 0)
					v32.Size = UDim2.new(0, 150, 0, 0)
					v30.BackgroundTransparency = 0.4
					v31.BackgroundTransparency = 0.5
					v32.BackgroundTransparency = 0.5
					local tween2 = TweenService:Create(v30, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Size = UDim2.new(0, 300, 0, 240), BackgroundTransparency = 0.8 })
					local tween3 = TweenService:Create(v31, TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Size = UDim2.new(0, 160, 0, 250), BackgroundTransparency = 0.85 })
					local tween4 = TweenService:Create(v32, TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Size = UDim2.new(0, 160, 0, 250), BackgroundTransparency = 0.85 })
					tween2:Play()
					tween3:Play()
					tween4:Play()
					canvasGroup.Position = UDim2.new(0.5, 0, 0, 48)
					canvasGroup.GroupTransparency = 1
					uiScale2.Scale = 0.65

					task.delay(0.12, function()
						TweenService:Create(canvasGroup, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0.5, 0, 0, 68), GroupTransparency = 0 }):Play()
						TweenService:Create(uiScale2, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
					end)

					task.delay(0.5, function()
						flag8 = false
					end)
				end
			end

			local n11 = 0
			local n12 = 0

			textButton.MouseButton1Click:Connect(function()
				TweenService:Create(uiScale, TweenInfo.new(0.1, Enum.EasingStyle.Sine), { Scale = 0.9 }):Play()

				task.delay(0.1, function()
					TweenService:Create(uiScale, TweenInfo.new(0.25, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), { Scale = 1 }):Play()
				end)

				local now4 = tick()

				if now4 - n12 > 0.4 then
					n11 = 0
				end

				n11 += 1
				n12 = now4

				task.delay(0.4, function()
					if not (n11 == 1 and tick() - n12 >= 0.4) then
						if not (n11 == 2 and tick() - n12 >= 0.4) then
							if n11 >= 3 then
								print("Button Clicked Stopping all activities and hopping server...")
								notify("Auto Bounty", "Script Stopped!", 2)
								stopAll(true)
								n11 = 0
							end
						else
							if v then
								tbl8[v.Name] = true
							end

							pickNewTarget("manual skip from notch")
							notify("Auto Bounty", "Player Skipped!", 2)
							n11 = 0
						end
					else
						ToggleHologramUI()
						n11 = 0
					end
				end)
			end)

			local rotation = 0

			RunService2.RenderStepped:Connect(function(arg532_1)
				rotation = (rotation + 1.5) % 360

				if uiGradient and uiGradient.Parent then
					uiGradient.Rotation = rotation
				end

				if flag7 and canvasGroup.Visible then
					if uiGradient2 and uiGradient2.Parent then
						uiGradient2.Rotation = rotation
					end

					local vector2 = Vector2.new(math.sin(tick() * 2) * 0.4, 0)
					local v33, v34, v35 = ipairs(tbl12.AnimatedGradients)
					local v36, v37, v38 = __cuongdz_forgprep(v33, v34, v35)

					while true do
						local v39 = table.pack(v36(v37, v38))
						v38 = v39[1]

						if not (v38 ~= nil) then
							break
						else
							local v40 = v39[2]

							if v40 and v40.Parent then
								v40.Offset = vector2
							end
						end
					end

					frame4.Position = UDim2.new(0, 0, tick() * 0.4 % 1, 0)
					local n13 = (math.sin(tick() * 4) + 1) / 2
					v30.BackgroundTransparency = 0.8 + n13 * 0.1
					v31.BackgroundTransparency = 0.85 + n13 * 0.1
					v32.BackgroundTransparency = 0.85 + n13 * 0.1
				end
			end)

			local str19 = "DynamicBounty_API"

			local tbl14 = {
				Toggle = ToggleHologramUI,
				SetStatus = SetStatus,
				UpdateStat = function(arg533_1, arg533_2)
					local v33 = arg533_1
					local v34 = arg533_2

					if tbl13[v33] then
						tbl13[v33].Text = tostring(v34)
					end
				end,
			}

			getgenv()[str19] = tbl14
			tick()
			local n13 = getBounty(localPlayer3) or 0

			task.spawn(function()
				local function fn3()
					local dynamicBountyApi = v27().DynamicBounty_API
					if not dynamicBountyApi then
						return
					end
					local str20 = tostring(getBounty(localPlayer3) or 0):reverse():gsub("%d%d%d", "%1,"):reverse():gsub("^,", "")
					dynamicBountyApi.UpdateStat("Current Bounty", str20)
					dynamicBountyApi.UpdateStat("Bounty Earned", "+" .. tostring(n8):reverse():gsub("%d%d%d", "%1,"):reverse():gsub("^,", ""))
					local str21 = tostring(n6):reverse():gsub("%d%d%d", "%1,"):reverse():gsub("^,", "")
					dynamicBountyApi.UpdateStat("Total Earned", str21)
					dynamicBountyApi.UpdateStat("Total Kill", tostring(n7))
					local n14 = n9 + math.floor(os.time() - now2)
					local n15 = 0

					if n14 > 0 and n6 > 0 then
						n15 = math.floor(n6 / n14 * 3600)
					end

					dynamicBountyApi.UpdateStat("Bounty Per Hour", tostring(n15):reverse():gsub("%d%d%d", "%1,"):reverse():gsub("^,", "") .. " / hr")

					if not flag5 then
						if v then
							local str22 = "--"
							local str23 = "--"

							if v.Character and localPlayer3.Character then
								local humanoidRootPart = v.Character:FindFirstChild("HumanoidRootPart")
								local humanoid = v.Character:FindFirstChild("Humanoid")
								local humanoidRootPart2 = localPlayer3.Character:FindFirstChild("HumanoidRootPart")

								if humanoidRootPart and humanoidRootPart2 then
									str22 = tostring(math.floor(((humanoidRootPart2.Position - humanoidRootPart.Position)).Magnitude)) .. "m"
								end

								if humanoid and humanoid.MaxHealth > 0 then
									str23 = tostring(math.floor(humanoid.Health / humanoid.MaxHealth * 100)) .. "%"
								end
							end

							dynamicBountyApi.SetStatus("Target: " .. v.Name .. " | HP: " .. str23 .. " | Dist: " .. str22, 3)
						else
							dynamicBountyApi.SetStatus("Searching for target...", 3)
						end
					else
						dynamicBountyApi.SetStatus("Scanning Server...", 3)
					end
				end

				while task.wait(0.5) do
					v23(fn3)
				end
			end)

			if getgenv().Config and getgenv().Config.HideUI == false then
				task.delay(1.5, function()
					if not flag7 then
						ToggleHologramUI()
					end
				end)
			end
		end
	end
end

do
	local v29 = v27()
	local v30 = getrawmetatable(game)

	if not v29._CuongdzOrigNameCall then
		v29._CuongdzOrigNameCall = v30.__namecall
	end

	if not v29._CuongdzOrigIndex then
		v29._CuongdzOrigIndex = v30.__index
	end

	if not v29._CuongdzOrigNewIndex then
		v29._CuongdzOrigNewIndex = v30.__newindex
	end

	local cuongdzOrigNameCall = v29._CuongdzOrigNameCall
	local cuongdzOrigIndex = v29._CuongdzOrigIndex
	local cuongdzOrigNewIndex = v29._CuongdzOrigNewIndex
	local localPlayer3 = game:GetService("Players").LocalPlayer
	local mouse = localPlayer3:GetMouse()
	local create = vector and vector.create or Vector3.new
	local clock = os.clock

	local function fn3(arg537_1)
		local v31 = arg537_1
		if not v31 then
			return false
		end
		local v32 = string.lower(cuongdzOrigIndex(v31, "Name") or "")
		return v32 == "portal-portal" or string.find(v32, "portal", 1, true) ~= nil
	end

	local function fn4(arg538_1, arg538_2)
		local v31 = arg538_1
		local v32 = arg538_2
		if not v31 or type(v32) ~= "string" then
			return false
		end
		local v33 = string.lower(cuongdzOrigIndex(v31, "Name") or "")
		if v32 == "X" and string.find(v33, "buddy", 1, true) ~= nil then
			return true
		end
		local flag7 = v32 == "C"
		local flag8 = flag7

		if flag7 then
			flag8 = string.find(v33, "spider", 1, true) ~= nil or string.find(v33, "string", 1, true) ~= nil
		end

		if not flag8 then
			return false
		end
		return true
	end

	local function fn5(arg539_1, arg539_2)
		return cuongdzOrigIndex(arg539_1, arg539_2)
	end

	local function fn6(arg540_1, arg540_2, ...)
		local v31 = arg540_1
		local v32 = arg540_2

		if getnamecallmethod and getnamecallmethod() ~= v32 then
			local v33 = setnamecallmethod or set_namecall_method
			if not (type(v33) == "function" and v23(v33, v32)) or getnamecallmethod() ~= v32 then
				return cuongdzOrigIndex(v31, v32)(v31, ...)
			end
		end

		return cuongdzOrigNameCall(v31, ...)
	end

	local function fn7(arg541_1, arg541_2, arg541_3, arg541_4)
		local v31 = arg541_1
		local v32 = arg541_2
		local v33 = arg541_3
		local v34 = arg541_4
		if not (v34 and ((v31.Position - v34)).Magnitude < 4 and ((v33 - v31.Position)).Magnitude > 0.05) then
			return v32
		end
		return CFrame.lookAt(v31.Position, v33)
	end

	local function fn8(arg542_1, arg542_2, arg542_3, arg542_4, arg542_5, arg542_6, arg542_7)
		local v31 = arg542_1
		local v32 = arg542_2
		local v33 = arg542_3
		local v34 = arg542_4
		local v35 = arg542_5
		local v36 = arg542_6
		local v37 = arg542_7
		local v38 = v28(v31)

		if v38 == "Vector3" then
			if not (v31.Magnitude < 1e20) then
				return v31, false
			end
			return v33, true
		end

		if v38 == "vector" then
			return create(v33.X, v33.Y, v33.Z), true
		end

		if v38 == "CFrame" then
			return fn7(v31, v34, v33, v35), true
		end
		local flag7 = v38 == "Instance"
		local isBasePart = flag7

		if flag7 then
			isBasePart = v31:IsA("BasePart") or v31:IsA("Model")
		end

		if isBasePart then
			local character = cuongdzOrigIndex(localPlayer3, "Character")
			local flag8 = v31 ~= character
			local flag9 = flag8

			if flag8 then
				flag9 = not character or cuongdzOrigIndex(v31, "Parent") ~= character
			end

			if flag9 then
				if v32 and cuongdzOrigIndex(v32, "Parent") then
					return v32, true
				end
			end

			return v31, false
		end

		if not (v38 == "table" and v37 < 6) then
			return v31, false
		end

		if v36[v31] then
			return v36[v31], true
		end
		local tbl12 = {}
		v36[v31] = tbl12
		local flag8 = false
		local v39, v40, v41 = v25(v31)
		local v42, v43, v44 = __cuongdz_forgprep(v39, v40, v41)

		while true do
			local v45 = table.pack(v42(v43, v44))
			v44 = v45[1]

			if not (v44 ~= nil) then
				break
			else
				local v46 = v45[1]
				flag8 = true
				tbl12[v46] = v22(v45[2], v32, v33, v34, v35, v36, v37 + 1)
			end
		end

		if not flag8 and v32 and cuongdzOrigIndex(v32, "Parent") then
			tbl12[1] = v32
		end

		return tbl12, true
	end

	local function fn9(arg543_1)
		local v31 = arg543_1
		local cuongdzOverrideAimPos = v29._CuongdzOverrideAimPos

		if cuongdzOverrideAimPos and v28(cuongdzOverrideAimPos) == "Vector3" and cuongdzOverrideAimPos == cuongdzOverrideAimPos and cuongdzOverrideAimPos.Magnitude < 10000000 then
			local currentCamera = cuongdzOrigIndex(Workspace_, "CurrentCamera")
			local position2 = currentCamera and cuongdzOrigIndex(currentCamera, "CFrame").Position or cuongdzOverrideAimPos
			return cuongdzOverrideAimPos, ((cuongdzOverrideAimPos - position2)).Magnitude > 0.01 and CFrame.lookAt(cuongdzOverrideAimPos, cuongdzOverrideAimPos + ((cuongdzOverrideAimPos - position2)).Unit) or CFrame.new(cuongdzOverrideAimPos)
		end

		local position2 = cuongdzOrigIndex(v31, "Position")
		local config = v29.Config
		local flag7 = config

		if config then
			flag7 = config.PredictionAim == false or config.Prediction == false
		end

		local flag8 = not flag7
		local latestPredictedPos = v29.LatestPredictedPos

		if flag8 and latestPredictedPos and v28(latestPredictedPos) == "Vector3" and latestPredictedPos == latestPredictedPos and latestPredictedPos.Magnitude < 10000000 and ((latestPredictedPos - position2)).Magnitude <= 15 then
			position2 = latestPredictedPos
		end

		local macroAimPos = flag8 and v29.MacroAimPos

		if not (macroAimPos and v28(macroAimPos) == "CFrame" and ((macroAimPos.Position - position2)).Magnitude <= 1) then
			local currentCamera = cuongdzOrigIndex(Workspace_, "CurrentCamera")
			local position3 = currentCamera and cuongdzOrigIndex(currentCamera, "CFrame").Position or position2

			if not (((position2 - position3)).Magnitude > 0.01) then
				macroAimPos = CFrame.new(position2)
			else
				macroAimPos = CFrame.lookAt(position2, position2 + ((position2 - position3)).Unit)
			end
		end

		return position2, macroAimPos
	end

	local cuongdzHookState = v29.__CuongdzHookState

	if type(cuongdzHookState) ~= "table" then
		cuongdzHookState = {}
		v29.__CuongdzHookState = cuongdzHookState
	end

	cuongdzHookState.OriginalNewIndex = cuongdzOrigNewIndex
	cuongdzHookState.OriginalIndex = cuongdzOrigIndex
	cuongdzHookState.OriginalNamecall = cuongdzOrigNameCall
	cuongdzHookState.PlayerMouse = mouse

	cuongdzHookState.NewIndexHandler = function(arg544_1, arg544_2, arg544_3)
		local v31 = arg544_1
		local v32 = arg544_2
		local v33 = arg544_3
		local autoAimbot = not v29._CuongdzInfRangeActive and not v29._CuongdzSteeringMover and v29.AutoAimbot
		local flag7 = autoAimbot

		if autoAimbot then
			flag7 = clock() < (v29._CuongdzMeleeZUntil or 0)
		end

		if flag7 then
			local currentTargetPart = v29.CurrentTargetPart
			local character = cuongdzOrigIndex(localPlayer3, "Character")
			local humanoidRootPart = character

			if character then
				humanoidRootPart = character:FindFirstChild("HumanoidRootPart") or cuongdzOrigIndex(character, "PrimaryPart")
			end

			local v34 = humanoidRootPart

			if currentTargetPart and cuongdzOrigIndex(currentTargetPart, "Parent") and v34 and cuongdzOrigIndex(v34, "Parent") then
				if not (v32 == "Velocity" and v28(v33) == "Vector3" and cuongdzOrigIndex(v31, "Parent") == v34) then
					if v32 == "Parent" and v33 == v34 then
						local velocity = cuongdzOrigIndex(v31, "Velocity")

						if v28(velocity) == "Vector3" and velocity.Magnitude >= 1 and velocity.Magnitude < math.huge then
							local n6 = fn9(currentTargetPart) - cuongdzOrigIndex(v34, "Position")

							if n6.Magnitude > 0.05 then
								v29._CuongdzSteeringMover = true
								v23(cuongdzOrigNewIndex, v31, "Velocity", n6.Unit * velocity.Magnitude)
								v29._CuongdzSteeringMover = false
							end
						end
					end
				else
					local magnitude = v33.Magnitude

					if magnitude >= 1 and magnitude < math.huge then
						local n6 = fn9(currentTargetPart) - cuongdzOrigIndex(v34, "Position")
						if n6.Magnitude > 0.05 then
							return cuongdzOrigNewIndex(v31, v32, n6.Unit * magnitude)
						end
					end
				end
			end
		end

		return cuongdzOrigNewIndex(v31, v32, v33)
	end

	cuongdzHookState.IndexHandler = function(arg545_1, arg545_2)
		local v31 = arg545_1
		local v32 = arg545_2

		if v29._CuongdzInfRangeActive then
			local cuongdzInfRangeAim = v29._CuongdzInfRangeAim
			local flag7 = v32 == "Hit" and cuongdzInfRangeAim and cuongdzInfRangeAim()
			if not flag7 then
				return fn5(v31, v32)
			end
			return CFrame.new(flag7)
		end

		local currentTargetPart = v29.CurrentTargetPart

		if currentTargetPart and cuongdzOrigIndex(currentTargetPart, "Parent") then
			local v33, v34 = fn9(currentTargetPart)

			if v32 == "Hit" then
				if not (not v29._CuongdzOverrideAimPos and v29.Config and v29.Config.GunAim == false) then
					return v34
				end
				return cuongdzOrigIndex(currentTargetPart, "CFrame")
			end

			if v32 == "Target" then
				return currentTargetPart
			end

			if v32 == "UnitRay" then
				local currentCamera = cuongdzOrigIndex(Workspace_, "CurrentCamera")
				local position2 = currentCamera and cuongdzOrigIndex(currentCamera, "CFrame").Position or v33
				local n6 = v33 - position2
				if n6.Magnitude > 0.001 then
					return Ray.new(position2, n6.Unit)
				end
			end
		end

		return fn5(v31, v32)
	end

	cuongdzHookState.NamecallFast = function(arg546_1, arg546_2, ...)
		local v31 = arg546_1
		local v32 = arg546_2
		if v29._CuongdzInfRangeActive then
			return fn6(v31, v32, ...)
		end
		local isGravityTPActive = _G.IsGravityTPActive or v29._CuongdzGravityBusyFlag
		local flag7 = isGravityTPActive

		if not isGravityTPActive then
			flag7 = v26() < (v29._CuongdzBlockTapUntil or 0)
		end

		if flag7 then
			local value = select(1, ...)
			local name = cuongdzOrigIndex(v31, "Name")
			if value == "TAP" or name == "LeftClickRemote" then
				return nil
			end
		end

		if v29.AutoAimbot then
			local currentTargetPart = v29.CurrentTargetPart

			if currentTargetPart and cuongdzOrigIndex(currentTargetPart, "Parent") then
				local className = cuongdzOrigIndex(v31, "ClassName")
				local name = cuongdzOrigIndex(v31, "Name")
				local tbl12 = { ... }
				local v33 = tbl12
				local value = select("#", ...)
				local v34, v35 = fn9(currentTargetPart)
				local character = cuongdzOrigIndex(localPlayer3, "Character")
				local primaryPart = character and cuongdzOrigIndex(character, "PrimaryPart")
				local position2 = primaryPart and cuongdzOrigIndex(primaryPart, "Position") or v29._CuongdzMyRootPos
				local parent = cuongdzOrigIndex(v31, "Parent")
				local tool = character and character:FindFirstChildOfClass("Tool")
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				local v36 = character

				if character then
					local flag8 = parent == character
					local flag9 = flag8

					if not flag8 then
						flag9 = tool and parent == tool
					end

					local flag10 = flag9

					if not flag9 then
						flag10 = humanoid and parent == humanoid
					end

					v36 = flag10 or v31:IsDescendantOf(character)
				end

				local v37 = v36
				local flag8 = v32 == "FireServer"
				local flag9 = flag8

				if flag8 then
					flag9 = name == "RE/ShootGunEvent" or name == "ShootGunEvent"
				end

				if flag9 then
					v33[1] = create(v34.X, v34.Y, v34.Z)
					v33[2] = { [1] = currentTargetPart }
					local n6 = math.max(value, 2)
					return fn6(v31, v32, unpack_(v33, 1, n6))
				end

				if v32 == "FireServer" and name == "LeftClickRemote" then
					if v28(v33[1]) == "Vector3" and v33[1].Magnitude < 5 and position2 and ((v34 - position2)).Magnitude > 0.05 then
						v33[1] = ((v34 - position2)).Unit
					end

					return fn6(v31, v32, unpack_(v33, 1, value))
				end

				local flag10 = v32 == "FireServer"
				local flag11 = flag10

				if flag10 then
					flag11 = className == "RemoteEvent" or name == "RemoteEvent"
				end

				local flag12 = flag11

				if flag11 then
					flag12 = v37 or name == "RemoteEvent"
				end

				if not (flag12 and name ~= "CommE") then
					local flag13 = v32 == "InvokeServer" and className == "RemoteFunction"
					local flag14 = flag13

					if flag13 then
						flag14 = v37 or name == "" or name == "RemoteFunction"
					end

					if flag14 then
						local v38 = v33[1]

						if v38 == "TAP" then
							local tbl13 = {}
							local v39 = value
							local n6 = 1
							local n7 = 2

							while if n6 > 0 then n7 <= v39 else n7 >= v39 do
								local v40 = n7
								local v41 = v28(v33[v40])
								local flag15 = v41 == "Vector3" and v33[v40]
								local vector_ = flag15

								if not flag15 then
									vector_ = v41 == "vector" and Vector3.new(v33[v40].X, v33[v40].Y, v33[v40].Z)
								end

								local v42 = vector_ or nil

								if v42 then
									insert(tbl13, {
										idx = v40,
										origType = v41,
										dMy = position2 and ((v42 - position2)).Magnitude or 999,
									})
								end

								n7 += n6
							end

							if not (#tbl13 >= 2) then
								if #tbl13 == 1 then
									local v40 = tbl13[1]

									if not (v40.origType == "vector") then
										v33[v40.idx] = v34
									else
										v33[v40.idx] = create(v34.X, v34.Y, v34.Z)
									end
								end
							else
								local n8 = 1
								local n9 = #tbl13
								local n10 = 1
								local n11 = 2

								while if n10 > 0 then n11 <= n9 else n11 >= n9 do
									local v40 = n11

									if tbl13[v40].dMy < tbl13[n8].dMy then
										n8 = v40
									end

									n11 += n10
								end

								local v40, v41, v42 = v24(tbl13)
								local v43, v44, v45 = __cuongdz_forgprep(v40, v41, v42)

								while true do
									local v46 = table.pack(v43(v44, v45))
									v45 = v46[1]

									if not (v45 ~= nil) then
										break
									else
										local v47 = v46[2]

										if not (v46[1] == n8 and v47.dMy < 12) then
											if not (v47.origType == "vector") then
												v33[v47.idx] = v34
											else
												v33[v47.idx] = create(v34.X, v34.Y, v34.Z)
											end
										end
									end
								end
							end

							return fn6(v31, v32, unpack_(v33, 1, value))
						end

						local flag15 = v38 == "F" and tool and cuongdzOrigIndex(tool, "Name") == "Gravity-Gravity" and value >= 4 and v28(v33[3]) == "CFrame"
						local flag16 = flag15

						if flag15 then
							flag16 = v28(v33[4]) == "vector" or v28(v33[4]) == "Vector3"
						end

						if flag16 then
							v33[3] = fn7(v33[3], v35, v34, position2)
							v33[4] = v28(v33[4]) == "vector" and create(0, 0, 0) or Vector3.zero
							return fn6(v31, v32, unpack_(v33, 1, value))
						end

						if type(v38) == "string" and #v38 == 1 and v38:match("%u") then
							if v38 == "Z" and tool then
								local name2 = cuongdzOrigIndex(tool, "Name")

								if name2 == "Sanguine Art" or name2 == "Dragon Talon" then
									v29._CuongdzMeleeZUntil = clock() + 0.35
								end
							end

							local tbl13 = {}
							local v39 = value
							local n6 = 1
							local n7 = 2

							while if n6 > 0 then n7 <= v39 else n7 >= v39 do
								v33[n7] = fn8(v33[n7], currentTargetPart, v34, v35, position2, tbl13, 0)
								n7 += n6
							end

							if fn4(tool, v38) and currentTargetPart and cuongdzOrigIndex(currentTargetPart, "Parent") then
								local v40 = value
								local n8 = 1
								local n9 = 2

								while if n8 > 0 then n9 <= v40 else n9 >= v40 do
									local v41 = n9

									if v33[v41] == nil then
										v33[v41] = currentTargetPart
									end

									n9 += n8
								end

								if v28(v33[2]) == "CFrame" then
									v33[2] = v35
								end
							end

							return fn6(v31, v32, unpack_(v33, 1, value))
						end

						if name == "RemoteFunction" and v38 ~= true and v38 ~= false then
							local tbl13 = {}
							local v39 = value
							local n6 = 1
							local n7 = 1

							while if n6 > 0 then n7 <= v39 else n7 >= v39 do
								v33[n7] = fn8(v33[n7], currentTargetPart, v34, v35, position2, tbl13, 0)
								n7 += n6
							end

							return fn6(v31, v32, unpack_(v33, 1, value))
						end
					end
				elseif v33[1] ~= true and v33[1] ~= false then
					local tbl13 = {}
					local v38 = value
					local n6 = 1
					local n7 = 1

					while if n6 > 0 then n7 <= v38 else n7 >= v38 do
						v33[n7] = fn8(v33[n7], currentTargetPart, v34, v35, position2, tbl13, 0)
						n7 += n6
					end

					return fn6(v31, v32, unpack_(v33, 1, value))
				end
			end
		end

		return fn6(v31, v32, ...)
	end

	local flag7 = false

	if not (cuongdzHookState.HookVersion ~= 4 and loadstring) then
		if cuongdzHookState.HookVersion == 4 then
			flag7 = true
		end
	else
		local v31, v32 = v23(loadstring, [[            local genv = getgenv()
            local state = genv.__CuongdzHookState
            local mt = getrawmetatable(game)
            local origNewIndex, origIndex, origNamecall = state.OriginalNewIndex, state.OriginalIndex, state.OriginalNamecall
            local getMethod, checkCaller, tickFn, clockFn, typeofFn = getnamecallmethod, checkcaller, tick, os.clock, typeof
            setreadonly(mt, false)
            mt.__newindex = newcclosure(function(self, key, value)
                if checkCaller() then
                    return origNewIndex(self, key, value)
                end
                if genv.AutoAimbot and clockFn() < (genv._CuongdzMeleeZUntil or 0) and typeofFn(self) == "Instance" and self.ClassName == "BodyVelocity" and (key == "Velocity" or key == "Parent") then
                    return state.NewIndexHandler(self, key, value)
                end
                return origNewIndex(self, key, value)
            end)
            mt.__index = newcclosure(function(self, key)
                if self ~= state.PlayerMouse or (key ~= "Hit" and key ~= "Target" and key ~= "UnitRay") or not genv.AutoAimbot or checkCaller() then
                    return origIndex(self, key)
                end
                return state.IndexHandler(self, key)
            end)
            mt.__namecall = newcclosure(function(self, ...)
                local method = getMethod()
                if (method ~= "FireServer" and method ~= "InvokeServer") or checkCaller() or typeofFn(self) ~= "Instance" then
                    return origNamecall(self, ...)
                end
                if not genv.AutoAimbot and not (_G.IsGravityTPActive or genv._CuongdzGravityBusyFlag or (tickFn() < (genv._CuongdzBlockTapUntil or 0))) then
                    return origNamecall(self, ...)
                end
                return state.NamecallFast(self, method, ...)
            end)
            setreadonly(mt, true)
            state.HookVersion = 4
        ]])

		if v31 and type(v32) == "function" then
			if v23(v32) and cuongdzHookState.HookVersion == 4 then
				flag7 = true
			end
		end
	end

	if not flag7 then
		setreadonly(v30, false)

		v30.__newindex = newcclosure(function(arg547_1, arg547_2, arg547_3)
			local v31 = arg547_1
			local v32 = arg547_2
			local v33 = arg547_3
			if checkcaller() then
				return cuongdzOrigNewIndex(v31, v32, v33)
			end
			local autoAimbot = v29.AutoAimbot
			local flag8 = autoAimbot

			if autoAimbot then
				flag8 = clock() < (v29._CuongdzMeleeZUntil or 0)
			end

			local flag9 = flag8 and v28(v31) == "Instance" and v31.ClassName == "BodyVelocity"
			local flag10 = flag9

			if flag9 then
				flag10 = v32 == "Velocity" or v32 == "Parent"
			end

			if not flag10 then
				return cuongdzOrigNewIndex(v31, v32, v33)
			end
			return cuongdzHookState.NewIndexHandler(v31, v32, v33)
		end)

		v30.__index = newcclosure(function(arg548_1, arg548_2)
			local v31 = arg548_1
			local v32 = arg548_2
			local flag8 = v31 ~= mouse
			local flag9 = flag8

			if not flag8 then
				flag9 = v32 ~= "Hit" and v32 ~= "Target" and v32 ~= "UnitRay"
			end

			if not (flag9 or not v29.AutoAimbot or checkcaller()) then
				return cuongdzHookState.IndexHandler(v31, v32)
			end
			return cuongdzOrigIndex(v31, v32)
		end)

		v30.__namecall = newcclosure(function(arg549_1, ...)
			local v31 = arg549_1
			local v32 = getnamecallmethod()
			if v32 ~= "FireServer" and v32 ~= "InvokeServer" or checkcaller() or v28(v31) ~= "Instance" then
				return cuongdzOrigNameCall(v31, ...)
			end
			local flag8 = not v29.AutoAimbot
			local flag9 = flag8

			if flag8 then
				local isGravityTPActive = _G.IsGravityTPActive or v29._CuongdzGravityBusyFlag
				local flag10 = isGravityTPActive

				if not isGravityTPActive then
					flag10 = v26() < (v29._CuongdzBlockTapUntil or 0)
				end

				flag9 = not flag10
			end

			if not flag9 then
				return cuongdzHookState.NamecallFast(v31, v32, ...)
			end
			return cuongdzOrigNameCall(v31, ...)
		end)

		setreadonly(v30, true)
	end
end


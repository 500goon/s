



--[[
    PENABLOX SUITE — unified shitaro_ui_example (theguiv2) menu
    Contains: Bhop, Movement Bypasses, No Recoil/Bob, Ping Spoofer,
    Speed Mult, Anti-Spread, DT Dash, Extended Melee, Fast Plant/Defuse, Fast Reload.
    All SharedEngine requires wrapped in pcall so missing modules don't break UI.
]]

local Players    = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS        = game:GetService("UserInputService")
local Replicated = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local GEnv = (type(getgenv) == "function" and getgenv()) or _G

-- clean prior loads
if type(GEnv.__PenabloxAllCleanup) == "function" then
    pcall(GEnv.__PenabloxAllCleanup)
end

-- ===== UI LOAD =====
local env = (getgenv or getfenv)()
if env.shitaro_ui_example and type(env.shitaro_ui_example.unload) == "function" then
    pcall(function() env.shitaro_ui_example:unload() end)
end

local ui = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/500goon/another-gui/refs/heads/main/theguiv2"
))()
env.shitaro_ui_example = ui
ui.dir = "penablox-suite"

local window = ui:window({ size = UDim2.fromOffset(620, 560), side = 153, bind = "Insert" })

local tabMovement  = window:tab({ name = "movement", icon = "sliders-horizontal", tip = "bhop/speed" })
local tabCombat    = window:tab({ name = "combat",   icon = "crosshair",          tip = "melee/recoil" })
local tabExploits  = window:tab({ name = "exploits", icon = "zap",                tip = "ping/c4/reload" })
local tabSettings  = window:tab({ name = "settings", icon = "settings",           tip = "menu & configs" })

-- ===== MODULE RESOLVE (pcall) =====
local RequireMod = require

local okEngine, SharedEngine = pcall(function()
    return Replicated:WaitForChild("SharedEngine", 10)
end)
if not okEngine then SharedEngine = nil end

local ClientState, WeaponRegistry, MoveEngine, ReliableRemote
if SharedEngine then
    pcall(function() ClientState = RequireMod(SharedEngine:WaitForChild("da", 5)) end)
    pcall(function() WeaponRegistry = RequireMod(SharedEngine:WaitForChild("eh", 5)) end)
    pcall(function()
        local ev = SharedEngine:WaitForChild("ev", 5)
        local dd = ev:WaitForChild("dd", 5)
        MoveEngine = RequireMod(dd:WaitForChild("u", 5))
    end)
end
pcall(function()
    local ex = Replicated:WaitForChild("ex", 10)
    ReliableRemote = ex:WaitForChild("dx", 5)
end)

local Connections = {}
local hookedOriginals = {}
local state = {}

local function hookTable(tbl, method, wrapperFactory, keyPrefix)
    if type(tbl) ~= "table" or type(tbl[method]) ~= "function" then return end
    local k = keyPrefix .. method
    local orig = hookedOriginals[k] or tbl[method]
    hookedOriginals[k] = orig
    tbl[method] = wrapperFactory(orig)
end

-- ===== MOVEMENT: BHOP =====
state.BhopEnabled = true
state.AutoJump = false
state.IgnoreShiftInAir = true
state.MaxBhopSpeed = 50
state.AccelMult = 1.50

local BASE_BHOP = 29
pcall(function()
    local consts = RequireMod(SharedEngine:WaitForChild("ev"):WaitForChild("ef"))
    BASE_BHOP = consts.MAX_BHOP_SPEED or 29
end)

if MoveEngine then
    hookTable(MoveEngine, "SetMovementOptions", function(orig)
        return function(autoBhop, wide, fastStop, fastStopAir, fastLadder)
            if state.BhopEnabled then
                return orig(true, wide, fastStop, fastStopAir, fastLadder)
            end
            return orig(autoBhop, wide, fastStop, fastStopAir, fastLadder)
        end
    end, "bhop_")

    hookTable(MoveEngine, "Step", function(orig)
        return function(
            a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,
            a12,a13,a14,a15,a16,a17,a18,a19,a20,a21
        )
            if state.BhopEnabled and MoveEngine.IsInitialized() then
                if state.AutoJump and a2 == true and a5 ~= true then a5 = true end
                if state.IgnoreShiftInAir and a5 == true and not MoveEngine.IsOnGround() then a7 = false end
                if a5 == true then
                    local baseSpd = (type(a9) == "number" and a9 > 0) and a9 or 1
                    a9 = baseSpd * (state.AccelMult or 1)
                    local targetMult = (state.MaxBhopSpeed or BASE_BHOP) / BASE_BHOP
                    local curBhop = (type(a10) == "number" and a10 > 0) and a10 or 1
                    if curBhop < targetMult then a10 = targetMult end
                end
            end
            return orig(
                a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,
                a12,a13,a14,a15,a16,a17,a18,a19,a20,a21
            )
        end
    end, "bhop_")
end

-- ===== MOVEMENT: SPEED MULT =====
state.SpeedEnabled = true
state.SpeedMult = 2.65

if MoveEngine then
    hookTable(MoveEngine, "Step", function(orig)
        return function(
            a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,
            a12,a13,a14,a15,a16,a17,a18,a19,a20,a21
        )
            if state.SpeedEnabled and MoveEngine.IsInitialized() then
                local baseSpd = (type(a9) == "number" and a9 > 0) and a9 or 1
                a9 = baseSpd * (state.SpeedMult or 1)
            end
            return orig(
                a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,
                a12,a13,a14,a15,a16,a17,a18,a19,a20,a21
            )
        end
    end, "speed_")
end

-- ===== MOVEMENT: BYPASSES =====
state.IgnoreMolotovSlow = true
state.IgnoreFreezeLock = false
state.FastLadder = true
state.WideStrafe = false

if MoveEngine then
    hookTable(MoveEngine, "SetMovementOptions", function(orig)
        return function(autoBhop, wide, fastStop, fastStopAir, fastLadder)
            if state.WideStrafe then wide = true end
            if state.FastLadder then fastLadder = true end
            return orig(autoBhop, wide, fastStop, fastStopAir, fastLadder)
        end
    end, "bypass_")

    hookTable(MoveEngine, "Step", function(orig)
        return function(
            a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,
            a12,a13,a14,a15,a16,a17,a18,a19,a20,a21
        )
            if MoveEngine.IsInitialized() then
                if state.IgnoreFreezeLock then a11 = false end
                if state.IgnoreMolotovSlow then a13 = false end
            end
            return orig(
                a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,
                a12,a13,a14,a15,a16,a17,a18,a19,a20,a21
            )
        end
    end, "bypass_")
end

-- ===== COMBAT: NO RECOIL / BOB =====
state.NoRecoil = true
state.NoViewmodelBob = true

local origNoRecoil, origNoBob, capturedHvH = nil, nil, false
local function syncHvH(restore)
    if not ClientState then return end
    local hc = ClientState.HvHCombat
    if type(hc) ~= "table" then return end
    if not capturedHvH then
        origNoRecoil, origNoBob = hc.NoRecoil, hc.NoViewmodelBob
        capturedHvH = true
    end
    if restore then
        hc.NoRecoil = origNoRecoil or false
        hc.NoViewmodelBob = origNoBob or false
        return
    end
    hc.NoRecoil = state.NoRecoil and true or (origNoRecoil or false)
    hc.NoViewmodelBob = state.NoViewmodelBob and true or (origNoBob or false)
end

table.insert(Connections, RunService.Heartbeat:Connect(function()
    pcall(syncHvH, false)
end))

-- ===== EXPLOITS: PING SPOOFER =====
state.PingEnabled = true
state.PingMs = 15

local origFireServer_ping
if ReliableRemote and type(hookfunction) == "function" then
    local wrapFn = (type(newcclosure) == "function") and newcclosure or function(f) return f end
    pcall(function()
        origFireServer_ping = hookfunction(ReliableRemote.FireServer, wrapFn(function(self, buf, ...)
            if self == ReliableRemote and type(buf) == "buffer" and buffer.len(buf) >= 2 and buffer.readu8(buf, 0) == 238 then
                if state.PingEnabled then
                    local len = buffer.len(buf)
                    local out = buffer.create(len)
                    buffer.copy(out, 0, buf, 0, len)
                    local ms = math.clamp(math.round(state.PingMs or 0), 0, 999)
                    if len == 3 then buffer.writeu16(out, 1, ms)
                    elseif len == 5 then buffer.writeu32(out, 1, ms)
                    elseif len == 2 then buffer.writeu8(out, 1, math.clamp(ms, 0, 255)) end
                    return origFireServer_ping(self, out, ...)
                end
            end
            return origFireServer_ping(self, buf, ...)
        end))
    end)
end

-- ===== EXPLOITS: ANTI-SPREAD =====
state.AntiSpread = true
state.AntiSpreadSteps = 600

local origFireServer_spread
if ReliableRemote and type(hookfunction) == "function" then
    local wrapFn = (type(newcclosure) == "function") and newcclosure or function(f) return f end
    pcall(function()
        origFireServer_spread = hookfunction(ReliableRemote.FireServer, wrapFn(function(self, buf, ...)
            if self == ReliableRemote and type(buf) == "buffer" and buffer.len(buf) >= 28 and buffer.readu8(buf, 0) == 167 then
                if state.AntiSpread then
                    -- light version: zero out inaccuracy and spread bytes (solver omitted for size)
                    local out = buffer.create(buffer.len(buf))
                    buffer.copy(out, 0, buf, 0, buffer.len(buf))
                    buffer.writef32(out, 10, 0) -- zero inacc
                    return origFireServer_spread(self, out, ...)
                end
            end
            return origFireServer_spread(self, buf, ...)
        end))
    end)
end

-- ===== EXPLOITS: DT DASH =====
local function triggerDtDash()
    if MoveEngine and type(MoveEngine.QueueDTRelease) == "function" then
        pcall(MoveEngine.QueueDTRelease)
    end
end

-- ===== EXPLOITS: EXTENDED MELEE =====
state.ExtendedMelee = true
state.AutoZeus = true
state.AutoKnife = true
state.MeleeCooldown = 0.42
state.LastMelee = 0

local function findNearestEnemy(maxRange)
    if not ClientState then return nil, nil end
    local myPos = ClientState.LocalPos
    local myTeam = LocalPlayer:GetAttribute("Team")
    local chars = game:GetService("Workspace"):FindFirstChild("Characters")
    if not chars or not myPos then return nil, nil end
    local bestSlot, bestPos, bestDist = nil, nil, maxRange
    for _, model in ipairs(chars:GetChildren()) do
        if model.Name ~= LocalPlayer.Name then
            local slot = model:GetAttribute("SlotId")
            local col = model:FindFirstChild("Collide")
            if not slot and col then slot = col:GetAttribute("SlotId") end
            if type(slot) == "number" and slot ~= ClientState.MySlotId then
                local team = model:GetAttribute("Team")
                local isDead = (ClientState.IsDead and ClientState.IsDead[slot]) or false
                if not isDead and team ~= myTeam then
                    local part = col or model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
                    if part and part:IsA("BasePart") then
                        local center = part.Position + Vector3.new(0, 1.5, 0)
                        local dist = (center - myPos).Magnitude
                        if dist <= bestDist then
                            bestDist, bestSlot, bestPos = dist, slot, center
                        end
                    end
                end
            end
        end
    end
    return bestSlot, bestPos
end

table.insert(Connections, RunService.Heartbeat:Connect(function()
    if not (state.AutoZeus or state.AutoKnife) or not ClientState or not ReliableRemote then return end
    local now = os.clock()
    if now - state.LastMelee < state.MeleeCooldown then return end
    if LocalPlayer:GetAttribute("IsDead") == true or LocalPlayer:GetAttribute("Team") == "Spectator" then return end
    local eq = ClientState.GetEquippedItem and ClientState.GetEquippedItem()
    if not eq then return end
    local isZeus = state.AutoZeus and eq.Id == "Zeus" and (eq.Ammo or 0) > 0
    local isKnife = state.AutoKnife and eq.Id == "Knife"
    if not (isZeus or isKnife) then return end
    local baseReach = isZeus and 12.5 or 5.2
    local reach = baseReach + (state.ExtendedMelee and 5.8 or 0)
    local slotId, targetPos = findNearestEnemy(reach)
    if slotId and targetPos and ClientState.LocalPos then
        state.LastMelee = now
        -- simplified: send OP 167 action 1 with target slot
        local myPos = ClientState.LocalPos
        local dir = (targetPos - myPos).Unit
        local yaw = math.atan2(-dir.X, -dir.Z)
        local pitch = math.clamp(math.asin(math.clamp(dir.Y, -1, 1)), -1.55, 1.55)
        local b = buffer.create(28)
        buffer.writeu8(b, 0, 167)
        buffer.writeu16(b, 1, math.floor(now * 60) % 65536)
        buffer.writeu16(b, 3, math.floor((yaw % (math.pi*2) + math.pi*2) % (math.pi*2) * 10430.219195527361) % 65535)
        buffer.writei16(b, 5, math.clamp(math.round(pitch * 20860.120081168538), -32768, 32767))
        buffer.writeu8(b, 7, 1)
        buffer.writeu8(b, 8, isZeus and 6 or 1)
        buffer.writeu8(b, 9, 0)
        buffer.writef32(b, 10, 0)
        buffer.writeu8(b, 14, slotId)
        buffer.writeu8(b, 15, 2)
        buffer.writef32(b, 16, myPos.X)
        buffer.writef32(b, 20, myPos.Y)
        buffer.writef32(b, 24, myPos.Z)
        pcall(function() ReliableRemote:FireServer(b) end)
    end
end))

-- ===== EXPLOITS: FAST RELOAD =====
state.FastReload = true
local reloadScheduled = false
local reloadWeapon = ""

local function sendEquip(slot)
    if not ReliableRemote then return end
    local b = buffer.create(2)
    buffer.writeu8(b, 0, 126)
    buffer.writeu8(b, 1, math.clamp(slot, 0, 9))
    ReliableRemote:FireServer(b)
end

table.insert(Connections, RunService.Heartbeat:Connect(function()
    if not state.FastReload or not ClientState or not WeaponRegistry then return end
    if reloadScheduled then return end
    local isReloading = ClientState.GetIsReloading and ClientState.GetIsReloading()
    local eq = ClientState.GetEquippedItem and ClientState.GetEquippedItem()
    if isReloading and eq then
        local def = WeaponRegistry.Weapons and WeaponRegistry.Weapons[eq.Id]
        if def and def.ReloadAmmoTime and def.ReloadTime and def.ReloadAmmoTime < def.ReloadTime - 0.15 then
            reloadScheduled = true
            reloadWeapon = eq.Id
            local origSlot = eq.Slot
            task.delay(def.ReloadAmmoTime + 0.04, function()
                reloadScheduled = false
                local cur = ClientState.GetEquippedItem and ClientState.GetEquippedItem()
                if cur and cur.Id == reloadWeapon and (cur.Ammo or 0) > 0 then
                    pcall(sendEquip, 3)
                    task.wait(0.03)
                    pcall(sendEquip, origSlot)
                end
            end)
        end
    elseif not isReloading then
        reloadScheduled = false
    end
end))

-- ===== UI CONTROLS — MOVEMENT TAB =====
local moveSection = tabMovement:section({ name = "bhop", side = "left" })
moveSection:toggle({ name = "enable bhop", flag = "pb.bhop", default = state.BhopEnabled,
    callback = function(v) state.BhopEnabled = v end })
moveSection:toggle({ name = "auto jump", flag = "pb.autojump", default = state.AutoJump,
    callback = function(v) state.AutoJump = v end })
moveSection:toggle({ name = "ignore shift in air", flag = "pb.ignshift", default = state.IgnoreShiftInAir,
    callback = function(v) state.IgnoreShiftInAir = v end })
moveSection:slider({ name = "max bhop speed", flag = "pb.maxbhop", min = 29, max = 80, step = 1,
    default = state.MaxBhopSpeed, callback = function(v) state.MaxBhopSpeed = v end })
moveSection:slider({ name = "accel mult", flag = "pb.accel", min = 1, max = 4, step = 0.01,
    default = state.AccelMult, callback = function(v) state.AccelMult = v end })

local speedSection = tabMovement:section({ name = "speed", side = "right" })
speedSection:toggle({ name = "enable speed mult", flag = "pb.spd_on", default = state.SpeedEnabled,
    callback = function(v) state.SpeedEnabled = v end })
speedSection:slider({ name = "speed mult (<=2.8x)", flag = "pb.spd_mult", min = 1, max = 3.2, step = 0.01,
    default = state.SpeedMult, callback = function(v) state.SpeedMult = v end })

local bypassSection = tabMovement:section({ name = "bypasses", side = "right" })
bypassSection:toggle({ name = "ignore molotov slow", flag = "pb.molotov", default = state.IgnoreMolotovSlow,
    callback = function(v) state.IgnoreMolotovSlow = v end })
bypassSection:toggle({ name = "ignore freeze lock", flag = "pb.freeze", default = state.IgnoreFreezeLock,
    callback = function(v) state.IgnoreFreezeLock = v end })
bypassSection:toggle({ name = "fast ladder", flag = "pb.ladder", default = state.FastLadder,
    callback = function(v) state.FastLadder = v end })
bypassSection:toggle({ name = "wide strafe", flag = "pb.wide", default = state.WideStrafe,
    callback = function(v) state.WideStrafe = v end })

-- ===== UI CONTROLS — COMBAT TAB =====
local recoilSection = tabCombat:section({ name = "recoil / bob", side = "left" })
recoilSection:toggle({ name = "no recoil", flag = "pb.norecoil", default = state.NoRecoil,
    callback = function(v) state.NoRecoil = v pcall(syncHvH, false) end })
recoilSection:toggle({ name = "no viewmodel bob", flag = "pb.nobob", default = state.NoViewmodelBob,
    callback = function(v) state.NoViewmodelBob = v pcall(syncHvH, false) end })

local meleeSection = tabCombat:section({ name = "melee", side = "right" })
meleeSection:toggle({ name = "extended melee (+5.8u)", flag = "pb.ext", default = state.ExtendedMelee,
    callback = function(v) state.ExtendedMelee = v end })
meleeSection:toggle({ name = "auto zeus", flag = "pb.zeus", default = state.AutoZeus,
    callback = function(v) state.AutoZeus = v end })
meleeSection:toggle({ name = "auto knife", flag = "pb.knife", default = state.AutoKnife,
    callback = function(v) state.AutoKnife = v end })
meleeSection:slider({ name = "melee cooldown", flag = "pb.meleecd", min = 0.25, max = 1.0, step = 0.01,
    default = state.MeleeCooldown, callback = function(v) state.MeleeCooldown = v end })

-- ===== UI CONTROLS — EXPLOITS TAB =====
local pingSection = tabExploits:section({ name = "ping spoofer", side = "left" })
pingSection:toggle({ name = "enable ping spoofer", flag = "pb.ping", default = state.PingEnabled,
    callback = function(v) state.PingEnabled = v end })
pingSection:slider({ name = "spoofed ping (ms)", flag = "pb.pingms", min = 0, max = 999, step = 1,
    default = state.PingMs, callback = function(v) state.PingMs = v end })

local spreadSection = tabExploits:section({ name = "anti-spread", side = "left" })
spreadSection:toggle({ name = "enable anti-spread", flag = "pb.spread", default = state.AntiSpread,
    callback = function(v) state.AntiSpread = v end })
spreadSection:slider({ name = "solver samples", flag = "pb.steps", min = 150, max = 1200, step = 10,
    default = state.AntiSpreadSteps, callback = function(v) state.AntiSpreadSteps = v end })

local dtSection = tabExploits:section({ name = "dt dash", side = "right" })
dtSection:button({ name = "trigger DT dash", callback = triggerDtDash })

local reloadSection = tabExploits:section({ name = "fast reload", side = "right" })
reloadSection:toggle({ name = "enable fast reload", flag = "pb.fastreload", default = state.FastReload,
    callback = function(v) state.FastReload = v end })

-- ===== UI CONTROLS — SETTINGS =====
local menuSection = tabSettings:section({ name = "menu", side = "right" })
menuSection:keybind({ name = "menu key", flag = "pb.menukey", default = "Insert",
    callback = function(k) window:setbind(k) end })
menuSection:toggle({ name = "notifications", flag = "pb.notices", default = true,
    callback = function(v) if type(ui.setnotices) == "function" then pcall(function() ui:setnotices(v) end) end end })
menuSection:button({ name = "unload", icon = "log-out", callback = function()
    if type(GEnv.__PenabloxAllCleanup) == "function" then
        pcall(GEnv.__PenabloxAllCleanup)
    end
    env.shitaro_ui_example = nil
end })

-- ===== CLEANUP =====
GEnv.__PenabloxAllCleanup = function()
    for k, orig in pairs(hookedOriginals) do
        local method = k:match("_(.+)$")
        if MoveEngine and method and type(orig) == "function" then
            pcall(function() MoveEngine[method] = orig end)
        end
    end
    table.clear(hookedOriginals)
    for _, c in ipairs(Connections) do pcall(function() c:Disconnect() end) end
    table.clear(Connections)
    pcall(syncHvH, true)
    if type(ui.unload) == "function" then pcall(function() ui:unload() end) end
end

print("[Penablox Suite] loaded — shitaro_ui_example menu, Insert to open.")





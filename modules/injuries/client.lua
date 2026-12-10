--[[
    Skader til inventory'ets helbreds-panel.

    p_ambulancejob (p-scripts Ambulance Job v2) eksponerer i deres dokumentation KUN:
      - exports.p_ambulancejob:getBleedingValue()  -> number
      - exports.p_ambulancejob:getDeathInfo()       -> { isDead, stage }
      - LocalPlayer.state.pulse / criticalPulse
    Der findes ingen dokumenteret export for skader pr. kropsdel, så vi registrerer
    selv træffere pr. kropsdel ud fra GTA's skade-event (kun læsning — vi ændrer intet
    i p_ambulancejob). Skaderne nulstilles når du bliver revived eller er fuldt helet.

    Hvis p-scripts giver dig en export til kropsdele, så udfyld `customZones` herunder.
]]

local Injuries = {}
local AMBULANCE = 'p_ambulancejob'

---@type fun(): table<string, number>? -- returnér { head = 0-3, torso = 0-3, ... }
local customZones = nil

local ZONES = { 'head', 'torso', 'larm', 'rarm', 'lleg', 'rleg' }

local BONES = {
    [31086] = 'head', [39317] = 'head', [12844] = 'head', [65068] = 'head',
    [24816] = 'torso', [24817] = 'torso', [24818] = 'torso', [23553] = 'torso', [11816] = 'torso', [57597] = 'torso',
    [64729] = 'larm', [45509] = 'larm', [61163] = 'larm', [18905] = 'larm', [26610] = 'larm', [4089] = 'larm',
    [10706] = 'rarm', [40269] = 'rarm', [28252] = 'rarm', [57005] = 'rarm', [58866] = 'rarm', [64016] = 'rarm',
    [58271] = 'lleg', [63931] = 'lleg', [14201] = 'lleg', [2108] = 'lleg', [65245] = 'lleg', [46078] = 'lleg',
    [51826] = 'rleg', [36864] = 'rleg', [52301] = 'rleg', [20781] = 'rleg', [35502] = 'rleg', [16335] = 'rleg',
}

-- Knogle hvor skade-markøren tegnes på karakteren
local MARKER_BONES = {
    head = 31086, torso = 24817, larm = 61163, rarm = 28252, lleg = 63931, rleg = 36864,
}

-- [zone] = { hits = n, type = 'bullet' | 'melee' | 'fall' | 'other' }
local wounds = {}

local function ambulanceStarted()
    return GetResourceState(AMBULANCE) == 'started'
end

local function ambulanceCall(name)
    if not ambulanceStarted() then return end
    local ok, result = pcall(function() return exports[AMBULANCE][name]() end)
    if ok then return result end
end

local function damageType(weapon)
    if weapon == `WEAPON_FALL` then return 'fall' end
    local t = GetWeaponDamageType(weapon)
    if t == 3 then return 'bullet' end
    if t == 2 then return 'melee' end
    return 'other'
end

AddEventHandler('gameEventTriggered', function(name, args)
    if name ~= 'CEventNetworkEntityDamage' then return end
    if args[1] ~= cache.ped then return end

    local hit, bone = GetPedLastDamageBone(cache.ped)
    local zone = hit and BONES[bone] or 'torso'
    local w = wounds[zone] or { hits = 0 }

    w.hits += 1
    w.type = damageType(args[7])
    wounds[zone] = w
end)

local function clear() table.wipe(wounds) end

AddEventHandler('p_ambulancejob/client/death/revive', clear)
RegisterNetEvent('p_ambulancejob/client/death/revive', clear)
RegisterNetEvent('hospital:client:Revive', clear)
RegisterNetEvent('hospital:client:RevivePlayer', clear)
RegisterNetEvent('esx_ambulancejob:revive', clear)

local function severity(hits)
    if hits >= 4 then return 3 end
    if hits >= 2 then return 2 end
    return hits > 0 and 1 or 0
end

function Injuries.get()
    local ped = cache.ped
    local maxHealth = GetEntityMaxHealth(ped) - 100
    local health = math.max(0, GetEntityHealth(ped) - 100)
    local bleeding = ambulanceCall('getBleedingValue') or 0

    -- fuldt helet og ingen blødning => ingen sår
    if health >= maxHealth and (tonumber(bleeding) or 0) <= 0 then clear() end

    local zones = {}
    local custom = customZones and customZones()

    for i = 1, #ZONES do
        local z = ZONES[i]
        local w = wounds[z]
        local bone = GetPedBoneCoords(ped, MARKER_BONES[z], 0.0, 0.0, 0.0)
        local onScreen, x, y = GetScreenCoordFromWorldCoord(bone.x, bone.y, bone.z)

        zones[z] = {
            level = custom and custom[z] or (w and severity(w.hits) or 0),
            type = w and w.type or nil,
            -- skærm-position (0-1) så UI kan sætte markøren direkte på karakteren
            x = onScreen and x or nil,
            y = onScreen and y or nil,
        }
    end

    local death = ambulanceCall('getDeathInfo')
    local state = LocalPlayer.state

    return {
        source = ambulanceStarted() and AMBULANCE or nil,
        health = maxHealth > 0 and math.floor(health / maxHealth * 100) or 0,
        armour = GetPedArmour(ped),
        bleeding = tonumber(bleeding) or 0,
        pulse = state.pulse,
        criticalPulse = state.criticalPulse or false,
        stage = death and death.stage or state.deathType or 'none',
        zones = zones,
    }
end

return Injuries

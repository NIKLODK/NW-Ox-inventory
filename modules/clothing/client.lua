--- Tøj-slots omkring karakteren (NoPixel-stil).
--- data/clothing.lua:
---   asItem = true  -> klik tager tøjet af og lægger det i inventory som item; brug itemmet for at tage på
---   asItem = false -> klik slår bare tøjet af/på
--- Billeder hentes fra op-clothing / lb-appearance (provider), ellers de faste billeder.
local ClothingShared = require 'modules.clothing.shared'

local Clothing = {}
local config = ClothingShared.config
local slots = ClothingShared.slots
local asItem = config.asItem ~= false

local stored = {} -- kun asItem = false: [slot] = { drawable, texture, extra = {...} }

local MALE, FEMALE = `mp_m_freemode_01`, `mp_f_freemode_01`

local function genderIndex(ped)
    local model = GetEntityModel(ped)
    if model == MALE then return 1 end
    if model == FEMALE then return 2 end
end

local function read(ped, data)
    if data.kind == 'prop' then
        return GetPedPropIndex(ped, data.id), GetPedPropTextureIndex(ped, data.id)
    end
    return GetPedDrawableVariation(ped, data.id), GetPedTextureVariation(ped, data.id)
end

local function isWorn(data, drawable, g)
    if data.kind == 'prop' then return drawable ~= -1 end
    return drawable ~= data.naked[g]
end

local function strip(ped, data, g)
    if data.kind == 'prop' then return ClearPedProp(ped, data.id) end

    SetPedComponentVariation(ped, data.id, data.naked[g], 0, 0)
    for i = 1, #(data.extra or {}) do
        local e = data.extra[i]
        SetPedComponentVariation(ped, e.id, e.naked[g], 0, 0)
    end
end

local function apply(ped, data, g, drawable, texture)
    if drawable < 0 then return strip(ped, data, g) end

    if data.kind == 'prop' then
        SetPedPropIndex(ped, data.id, drawable, texture or 0, true)
    else
        SetPedComponentVariation(ped, data.id, drawable, texture or 0, 0)
        -- jakke: sæt arme tilbage til en passende torso hvis de er "nøgne"
        for i = 1, #(data.extra or {}) do
            local e = data.extra[i]
            if GetPedDrawableVariation(ped, e.id) == e.naked[g] then
                SetPedComponentVariation(ped, e.id, 0, 0, 0)
            end
        end
    end
end

--- Gem i clothing-scriptet hvis det understøttes (så skin'et matcher efter relog)
local function persist()
    if ClothingShared.provider() == 'lb-appearance' then
        local res = config.lbAppearance?.resource or 'lb-appearance'
        local ok, saved = pcall(function() return exports[res]:SaveAppearance() end)
        if ok and saved then
            local names = {}
            for name in pairs(slots) do names[#names + 1] = name end
            TriggerServerEvent('ox_inventory:clearClothingFlags', names)
        end
    end
end

---@param target? number en anden spillers ped (visitering) — så er det kun til visning
---@return { gender: string, asItem: boolean, slots: table<string, table> } | false
function Clothing.getState(target)
    local ped = target or cache.ped
    local g = genderIndex(ped)

    if not g then return false end

    local gender = g == 1 and 'male' or 'female'
    local result = {}

    for name, data in pairs(slots) do
        local entry = { kind = data.kind == 'prop' and 'prop' or 'comp', id = data.id }
        local saved = not target and stored[name]

        if saved then
            entry.state = 'removed'
            entry.drawable, entry.texture = saved.drawable, saved.texture
        else
            entry.drawable, entry.texture = read(ped, data)
            entry.state = isWorn(data, entry.drawable, g) and 'worn' or 'none'
        end

        if entry.state ~= 'none' then
            entry.images = ClothingShared.images(gender, data.kind, data.id, entry.drawable, entry.texture)
        end

        result[name] = entry
    end

    return { gender = gender, asItem = asItem, readOnly = target and true or nil, slots = result }
end

local busy = false

--- Tag tøj af og læg det i inventory
---@return boolean
function Clothing.takeOff(name)
    local data = slots[name]
    local ped = cache.ped
    local g = genderIndex(ped)

    if not data or not g or busy then return false end

    local drawable, texture = read(ped, data)
    if not isWorn(data, drawable, g) then return false end

    busy = true
    local success, ok, err = pcall(lib.callback.await, 'ox_inventory:clothingToItem', false, name, { drawable = drawable, texture = texture })
    busy = false

    if not success or not ok then
        lib.notify({ type = 'error', description = locale((success and err) or 'cannot_carry') })
        return false
    end

    strip(ped, data, g)
    persist()
    return true
end

--- Brug et tøj-item fra inventory (slot = inventory slot)
function Clothing.wear(invSlot)
    local ped = cache.ped
    local g = genderIndex(ped)
    if not g or busy then return false end

    local item = PlayerData and PlayerData.inventory and PlayerData.inventory[invSlot]
    local name = item and item.metadata and item.metadata.clothing

    -- Har man allerede noget på i den slot, ryger det i inventory først (byt)
    if name and slots[name] then
        local d = read(ped, slots[name])
        if isWorn(slots[name], d, g) and not Clothing.takeOff(name) then return false end
    end

    local before
    if name and slots[name] then
        local d, t = read(ped, slots[name])
        before = { drawable = d, texture = t }
    end

    busy = true
    local success, ok, res = pcall(lib.callback.await, 'ox_inventory:wearClothing', false, invSlot, before)
    busy = false

    if not success or not ok or type(res) ~= 'table' then
        lib.notify({ type = 'error', description = locale((success and type(res) == 'string' and res) or 'clothing_invalid') })
        return false
    end

    local data = slots[res.name]
    apply(ped, data, g, res.drawable, res.texture)
    persist()
    return true
end

---@param name string
function Clothing.toggle(name)
    if asItem then
        Clothing.takeOff(name)
        return Clothing.getState()
    end

    local data = slots[name]
    local ped = cache.ped
    local g = genderIndex(ped)

    if not data or not g then return false end

    local saved = stored[name]

    if saved then
        if data.kind == 'prop' then
            SetPedPropIndex(ped, data.id, saved.drawable, saved.texture, true)
        else
            SetPedComponentVariation(ped, data.id, saved.drawable, saved.texture, 0)
            for i = 1, #(saved.extra or {}) do
                local e = saved.extra[i]
                SetPedComponentVariation(ped, e.id, e.drawable, e.texture, 0)
            end
        end

        stored[name] = nil
    else
        local drawable, texture = read(ped, data)
        if not isWorn(data, drawable, g) then return Clothing.getState() end

        local entry = { drawable = drawable, texture = texture, extra = {} }

        for i = 1, #(data.extra or {}) do
            local e = data.extra[i]
            entry.extra[i] = { id = e.id, drawable = GetPedDrawableVariation(ped, e.id), texture = GetPedTextureVariation(ped, e.id) }
        end

        stored[name] = entry
        strip(ped, data, g)
    end

    return Clothing.getState()
end

--- Login / respawn: genskab det man har taget af/på via items, hvis skin'et stadig er det gamle
function Clothing.reconcile()
    if not asItem then return end

    local ped = cache.ped
    local g = genderIndex(ped)
    if not g then return end

    local flags = lib.callback.await('ox_inventory:getClothingFlags', false) or {}
    local done = {}

    for name, flag in pairs(flags) do
        local data = slots[name]
        if data and flag.base then
            local d, t = read(ped, data)
            local cur = flag.cur

            if d == flag.base[1] and t == (flag.base[2] or 0) then
                if cur then apply(ped, data, g, cur[1], cur[2]) else strip(ped, data, g) end
            elseif cur and d == cur[1] and t == (cur[2] or 0) then
                done[#done + 1] = name -- skin er allerede gemt sådan
            elseif not cur and not isWorn(data, d, g) then
                done[#done + 1] = name
            end
        end
    end

    if #done > 0 then TriggerServerEvent('ox_inventory:clearClothingFlags', done) end
end

local function scheduleReconcile(delay)
    if not asItem then return end
    SetTimeout(delay, function()
        if genderIndex(cache.ped) then Clothing.reconcile() end
    end)
end

AddEventHandler('ox_inventory:useClothingItem', function(slot)
    Clothing.wear(slot)
end)

-- Ny ped (respawn / model): skin bliver typisk sat igen af clothing-scriptet
lib.onCache('ped', function()
    table.wipe(stored)
    scheduleReconcile(4000)
end)

function Clothing.onPlayerLoaded()
    scheduleReconcile(6000)
    scheduleReconcile(15000)
end

return Clothing

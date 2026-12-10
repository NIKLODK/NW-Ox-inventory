--- Tøj som items: tag af -> item, brug item -> tag på.
---
--- Hvad der er ændret i forhold til skin'et gemmes pr. karakter (KVP) som
---   flags[slot] = { base = {d, t}, cur = {d, t} | false }
--- base = hvad clothing-scriptet havde gemt, cur = hvad spilleren har på nu (false = taget af).
--- Ved login sættes `cur` igen, hvis skin'et stadig er `base` — så kan man ikke duplikere tøj
--- ved at relogge, uanset om man bruger op-clothing, lb-appearance eller noget helt tredje.
local ClothingShared = require 'modules.clothing.shared'
local Inventory = require 'modules.inventory.server'

local slots = ClothingShared.slots
local ITEM = 'clothing'

local function flagKey(inv)
    return ('clothing:%s'):format(inv.owner or inv.id)
end

local function getFlags(inv)
    local raw = GetResourceKvpString(flagKey(inv))
    return raw and json.decode(raw) or {}
end

local function saveFlags(inv, flags)
    SetResourceKvp(flagKey(inv), json.encode(flags))
end

local function same(a, b)
    return a and b and a[1] == b[1] and (a[2] or 0) == (b[2] or 0)
end

local function pedGender(ped)
    local model = GetEntityModel(ped)
    if model == `mp_m_freemode_01` then return 'male' end
    if model == `mp_f_freemode_01` then return 'female' end
end

---@return table metadata for et clothing-item
local function buildMetadata(name, gender, drawable, texture)
    local data = slots[name]
    local images = ClothingShared.images(gender, data.kind, data.id, drawable, texture)

    return {
        clothing = name,
        [data.kind == 'prop' and 'prop' or 'component'] = data.id,
        drawable = drawable,
        texture = texture,
        gender = gender,
        label = ('%s #%d'):format(data.label, drawable),
        description = ('%s · %s · farve %d'):format(data.label, gender == 'male' and 'Mand' or 'Kvinde', texture),
        imageurl = images[1],
    }
end

lib.callback.register('ox_inventory:clothingToItem', function(source, name, current)
    local data = slots[name]
    local inv = Inventory(source)

    if not data or not inv or type(current) ~= 'table' then return false end

    local gender = pedGender(GetPlayerPed(source))
    if not gender then return false, 'clothing_invalid_ped' end

    local drawable, texture = tonumber(current.drawable), tonumber(current.texture) or 0
    if not drawable or drawable < 0 then return false, 'clothing_invalid' end
    if data.naked and drawable == data.naked[gender == 'male' and 1 or 2] then return false, 'clothing_invalid' end

    local flags = getFlags(inv)
    local flag = flags[name]

    -- Har spilleren fået andet tøj på siden sidst (clothing-butik, skin-reload, relog),
    -- så passer det gamle flag ikke længere -> start forfra med det nuværende tøj som base.
    if flag and (flag.cur == false or not same(flag.cur, { drawable, texture })) then
        flag = nil
    end

    local metadata = buildMetadata(name, gender, drawable, texture)

    if not Inventory.CanCarryItem(inv, ITEM, 1, metadata) then return false, 'cannot_carry' end
    if not Inventory.AddItem(inv, ITEM, 1, metadata) then return false, 'cannot_carry' end

    flags[name] = { base = flag and flag.base or { drawable, texture }, cur = false }
    saveFlags(inv, flags)

    return true
end)

lib.callback.register('ox_inventory:wearClothing', function(source, slot, before)
    local inv = Inventory(source)
    if not inv or type(slot) ~= 'number' then return false end

    local item = inv.items[slot]
    if not item or item.name ~= ITEM then return false end

    local md = item.metadata or {}
    local name = md.clothing

    -- understøt gammel ox metadata { component = x } / { prop = x }
    if not name then
        for k, v in pairs(slots) do
            if (v.kind == 'prop' and md.prop == v.id) or (v.kind == 'comp' and md.component == v.id) then
                name = k
                break
            end
        end
    end

    if not name or not slots[name] or not md.drawable then return false, 'clothing_invalid' end

    local gender = pedGender(GetPlayerPed(source))
    if md.gender and gender and md.gender ~= gender then return false, 'clothing_wrong_gender' end

    if not Inventory.RemoveItem(inv, ITEM, 1, nil, slot) then return false end

    local flags = getFlags(inv)
    local flag = flags[name]
    local cur = { md.drawable, md.texture or 0 }
    local base = flag and flag.base
        or (type(before) == 'table' and { tonumber(before.drawable) or -1, tonumber(before.texture) or 0 })
        or { -1, 0 }

    flags[name] = not same(base, cur) and { base = base, cur = cur } or nil
    saveFlags(inv, flags)

    return true, { name = name, drawable = md.drawable, texture = md.texture or 0 }
end)

lib.callback.register('ox_inventory:getClothingFlags', function(source)
    local inv = Inventory(source)
    return inv and getFlags(inv) or {}
end)

-- Klienten melder at skin'et nu er gemt (fx lb-appearance SaveAppearance)
RegisterNetEvent('ox_inventory:clearClothingFlags', function(names)
    local inv = Inventory(source)
    if not inv or type(names) ~= 'table' then return end

    local flags = getFlags(inv)
    for i = 1, #names do flags[names[i]] = nil end
    saveFlags(inv, flags)
end)

local ClothingServer = {}

--- Admin: lav et tøj-item direkte
function ClothingServer.give(target, name, gender, drawable, texture)
    if not slots[name] then return false end
    return Inventory.AddItem(target, ITEM, 1, buildMetadata(name, gender, drawable, texture))
end

function ClothingServer.resetFlags(target)
    local inv = Inventory(target)
    if inv then SetResourceKvp(flagKey(inv), '{}') end
end

return ClothingServer

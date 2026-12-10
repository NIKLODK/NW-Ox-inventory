--- Server-side: validering af item-størrelser i grid + rygsæk-udstyr.
local Grid = require 'modules.grid.shared'
local Items = require 'modules.items.server'

local GridServer = {}
local backpacks = Grid.backpacks

local function getDef(name)
    return Items(name)
end

---@param name string
function GridServer.size(name)
    return Grid.resolve(name, Items(name)).size
end

--- Simulerer et flyt/byt og tjekker at ingen items overlapper.
---@return boolean ok, string? err
function GridServer.validateMove(fromInv, toInv, fromSlot, toSlot, fromData, toData, count)
    if toData and toData.name == fromData.name and toData.stack and table.matches(toData.metadata, fromData.metadata) then
        return true
    end

    local same = fromInv == toInv
    local simTo = setmetatable({}, { __index = toInv.items })
    local simFrom = same and simTo or setmetatable({}, { __index = fromInv.items })

    if toData then
        simFrom[fromSlot] = toData
    elseif count >= fromData.count then
        simFrom[fromSlot] = false
    end

    simTo[toSlot] = fromData

    if Grid.applies(toInv.type) and not Grid.fits(simTo, toInv.slots, toSlot, GridServer.size(fromData.name), getDef, toInv.type) then
        return false, 'item_no_space'
    end

    if toData and Grid.applies(fromInv.type) and not Grid.fits(simFrom, fromInv.slots, fromSlot, GridServer.size(toData.name), getDef, fromInv.type) then
        return false, 'item_no_space'
    end

    return true
end

--- Kan `item` lægges i den tomme slot `slot`? (bruges af AddItem)
function GridServer.canPlace(inv, slot, item, items)
    if not Grid.applies(inv.type) then return true end
    return Grid.fits(items or inv.items, inv.slots, slot, Grid.resolve(item.name, item).size, getDef, inv.type)
end

---------------------------------------------------------------------------
-- Rygsæk
-- Når rygsækken er på, ligger den IKKE i inventory'et. Den gemmes pr. karakter
-- (KVP "backpack:<identifier>") og vises på rygsæk-pladsen ved karakteren.
---------------------------------------------------------------------------

local function bpKey(owner) return ('backpack:%s'):format(owner) end

---@param owner string? identifier
---@return { name: string, metadata: table }?
function GridServer.getEquipped(owner)
    if not owner then return end
    local raw = GetResourceKvpString(bpKey(owner))
    local data = raw and json.decode(raw)
    if data and backpacks[data.name] then return data end
end

local function setEquipped(owner, data)
    if data then
        SetResourceKvp(bpKey(owner), json.encode(data))
    else
        DeleteResourceKvp(bpKey(owner))
    end
end

--- Synk til klienter (egen UI + når andre visiterer dig)
function GridServer.syncState(source, owner)
    local data = GridServer.getEquipped(owner)
    local item = data and Items(data.name)

    Player(source).state:set('invBackpack', data and {
        name = data.name,
        label = data.metadata?.label or item?.label or data.name,
        metadata = data.metadata,
        slots = backpacks[data.name].slots,
        weight = backpacks[data.name].weight,
    } or false, true)
end

--- Gammelt format: rygsæk med metadata.equipped lå i inventory -> flyt ud
---@param owner string
---@param items table<number, table>
---@return number removedWeight
function GridServer.migrate(owner, items)
    for slot, item in pairs(items) do
        if item and item.metadata?.equipped and backpacks[item.name] then
            items[slot] = nil
            if not GridServer.getEquipped(owner) then
                local metadata = table.clone(item.metadata)
                metadata.equipped = nil
                setEquipped(owner, { name = item.name, metadata = metadata })
            end
            return item.weight or 0
        end
    end
    return 0
end

---@param owner string? identifier
---@return number slots, number maxWeight
function GridServer.getPlayerLimits(owner)
    local data = GridServer.getEquipped(owner)
    local cfg = data and backpacks[data.name]
    return shared.playerslots + (cfg?.slots or 0), shared.playerweight + (cfg?.weight or 0)
end

---@param inv OxInventory
function GridServer.applyBackpack(inv)
    local Inventory = require 'modules.inventory.server'
    local slots, maxWeight = GridServer.getPlayerLimits(inv.owner)

    if inv.slots ~= slots then Inventory.SetSlotCount(inv, slots) end
    if inv.maxWeight ~= maxWeight then Inventory.SetMaxWeight(inv, maxWeight) end
end

lib.callback.register('ox_inventory:equipBackpack', function(source, slot)
    local Inventory = require 'modules.inventory.server'
    local inv = Inventory(source)

    if not inv or type(slot) ~= 'number' then return false end

    local item = inv.items[slot]

    if not item or not backpacks[item.name] then return false, 'backpack_invalid' end
    if GridServer.getEquipped(inv.owner) then return false, 'backpack_already' end

    local data = { name = item.name, metadata = table.clone(item.metadata or {}) }
    data.metadata.equipped = nil

    if not Inventory.RemoveItem(inv, item.name, 1, nil, slot) then return false, 'backpack_invalid' end

    setEquipped(inv.owner, data)
    GridServer.applyBackpack(inv)
    GridServer.syncState(source, inv.owner)

    return true
end)

lib.callback.register('ox_inventory:unequipBackpack', function(source)
    local Inventory = require 'modules.inventory.server'
    local inv = Inventory(source)

    if not inv then return false end

    local data = GridServer.getEquipped(inv.owner)
    if not data then return false end

    for i = shared.playerslots + 1, inv.slots do
        if inv.items[i] then return false, 'backpack_not_empty' end
    end

    local item = Items(data.name)
    if inv.weight + (item?.weight or 0) > shared.playerweight then return false, 'backpack_too_heavy' end

    -- Skru ned til normal størrelse og læg rygsækken tilbage i inventory
    setEquipped(inv.owner, nil)
    GridServer.applyBackpack(inv)

    if not Inventory.AddItem(inv, data.name, 1, data.metadata) then
        -- ingen plads: tag den på igen
        setEquipped(inv.owner, data)
        GridServer.applyBackpack(inv)
        return false, 'cannot_carry'
    end

    GridServer.syncState(source, inv.owner)

    return true
end)

return GridServer
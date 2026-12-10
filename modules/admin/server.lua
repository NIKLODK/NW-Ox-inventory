--- /inventoryadmin — ingame admin-menu (ox_lib context menu).
--- Adgang: group.admin (samme som /giveitem). Giv andre adgang med fx
---   add_ace group.mod command.inventoryadmin allow
local Inventory = require 'modules.inventory.server'
local Items = require 'modules.items.server'
local ClothingServer = require 'modules.clothing.server'

local function allowed(source)
    return source == 0 or IsPlayerAceAllowed(source, 'command.inventoryadmin')
end

local function log(source, msg)
    if server.loglevel > 0 then
        local inv = Inventory(source)
        lib.logger(inv and inv.owner or 'console', 'admin', ('"%s" %s'):format(inv and inv.label or GetPlayerName(source) or 'console', msg))
    end
end

local function players()
    local list = {}
    for _, id in ipairs(GetPlayers()) do
        local src = tonumber(id)
        local inv = Inventory(src)
        list[#list + 1] = {
            id = src,
            name = GetPlayerName(src) or ('#' .. id),
            label = inv and inv.player and inv.player.name or nil,
            weight = inv and inv.weight or 0,
            maxWeight = inv and inv.maxWeight or 0,
        }
    end
    table.sort(list, function(a, b) return a.id < b.id end)
    return list
end

local actions = {}

function actions.players() return players() end

function actions.give(source, d)
    local item = Items(d.item)
    local target = Inventory(tonumber(d.target))
    if not item or not target then return false, 'Ugyldigt item eller spiller' end

    local count = math.max(1, tonumber(d.count) or 1)
    local metadata = d.metatype and d.metatype ~= '' and { type = tonumber(d.metatype) or d.metatype } or nil
    local ok, resp = Inventory.AddItem(target, item.name, count, metadata)

    if not ok then return false, resp or 'Ikke plads' end
    log(source, ('gave %sx %s to "%s"'):format(count, item.name, target.label))
    return true, ('Gav %sx %s til %s'):format(count, item.label, target.label)
end

function actions.remove(source, d)
    local item = Items(d.item)
    local target = Inventory(tonumber(d.target))
    if not item or not target then return false, 'Ugyldigt item eller spiller' end

    local count = math.max(1, tonumber(d.count) or 1)
    local ok, resp = Inventory.RemoveItem(target, item.name, count, nil, nil, true)

    if not ok then return false, resp or 'Kunne ikke fjerne' end
    log(source, ('removed %sx %s from "%s"'):format(count, item.name, target.label))
    return true, ('Fjernede %sx %s fra %s'):format(count, item.label, target.label)
end

function actions.clear(source, d)
    local target = tonumber(d.target) or d.target
    Inventory.Clear(target)
    log(source, ('cleared inventory "%s"'):format(target))
    return true, 'Inventory tømt'
end

function actions.open(source, d)
    local target = tonumber(d.target)
    if not target or not Inventory(target) then return false, 'Spiller ikke fundet' end
    server.forceOpenInventory(source, 'player', target)
    log(source, ('opened inventory of %s'):format(target))
    return true
end

function actions.view(source, d)
    Inventory.InspectInventory(source, tonumber(d.target) or d.target)
    return true
end

function actions.stash(source, d)
    if not d.id or d.id == '' then return false, 'Mangler stash id' end
    local id = server.forceOpenInventory(source, 'stash', tonumber(d.id) or d.id)
    if not id then return false, 'Stash findes ikke' end
    return true
end

function actions.confiscate(source, d)
    Inventory.Confiscate(tonumber(d.target))
    log(source, ('confiscated %s'):format(d.target))
    return true, 'Inventory konfiskeret'
end

function actions.restore(source, d)
    Inventory.Return(tonumber(d.target))
    log(source, ('restored %s'):format(d.target))
    return true, 'Inventory givet tilbage'
end

function actions.clothing(source, d)
    local target = tonumber(d.target)
    if not target or not Inventory(target) then return false, 'Spiller ikke fundet' end

    local ok = ClothingServer.give(target, d.slot, d.gender or 'male', tonumber(d.drawable) or 0, tonumber(d.texture) or 0)
    if not ok then return false, 'Kunne ikke give tøj' end

    log(source, ('gave clothing %s #%s to %s'):format(d.slot, d.drawable, target))
    return true, 'Tøj givet'
end

function actions.resetclothing(source, d)
    ClothingServer.resetFlags(tonumber(d.target))
    return true, 'Tøj-status nulstillet (skin bruges ved næste login)'
end

function actions.save(source)
    Inventory.SaveInventories(false, false)
    return true, 'Alle inventories gemt'
end

lib.callback.register('ox_inventory:admin', function(source, action, data)
    if not allowed(source) then return false, 'Ingen adgang' end

    local fn = actions[action]
    if not fn then return false, 'Ukendt handling' end

    local ok, a, b = pcall(fn, source, type(data) == 'table' and data or {})
    if not ok then
        warn(('inventoryadmin %s failed: %s'):format(action, a))
        return false, 'Fejl — se server konsol'
    end

    return a, b
end)

lib.addCommand('inventoryadmin', {
    help = 'Åbn inventory admin-menuen',
    restricted = 'group.admin',
}, function(source)
    if source == 0 then return print('Kun ingame') end
    TriggerClientEvent('ox_inventory:openAdmin', source)
end)

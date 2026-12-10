--- /inventoryadmin — ox_lib menu. Al logik/rettigheder tjekkes på serveren.
local Items = require 'modules.items.client'
local ClothingShared = require 'modules.clothing.shared'

local function call(action, data)
    local ok, msg = lib.callback.await('ox_inventory:admin', false, action, data)
    if msg then
        lib.notify({ title = 'Inventory admin', description = msg, type = ok and 'success' or 'error' })
    end
    return ok
end

local function itemOptions()
    local list = {}
    for name, item in pairs(Items()) do
        list[#list + 1] = { value = name, label = ('%s (%s)'):format(item.label or name, name) }
    end
    table.sort(list, function(a, b) return a.label < b.label end)
    return list
end

local itemCache

local function itemDialog(title, target, withType)
    itemCache = itemCache or itemOptions()

    local fields = {
        { type = 'select', label = 'Item', options = itemCache, searchable = true, required = true },
        { type = 'number', label = 'Antal', default = 1, min = 1 },
    }
    if withType then fields[3] = { type = 'input', label = 'Metadata "type" (valgfri)' } end

    local input = lib.inputDialog(title, fields)
    if not input then return end

    return { target = target, item = input[1], count = input[2], metatype = input[3] }
end

local openPlayer

local function clothingDialog(target)
    local slotOptions = {}
    for name, data in pairs(ClothingShared.slots) do
        slotOptions[#slotOptions + 1] = { value = name, label = ('%s (%s %d)'):format(data.label, data.kind == 'prop' and 'prop' or 'component', data.id) }
    end
    table.sort(slotOptions, function(a, b) return a.label < b.label end)

    local input = lib.inputDialog('Giv tøj-item', {
        { type = 'select', label = 'Type', options = slotOptions, required = true },
        { type = 'select', label = 'Køn', options = { { value = 'male', label = 'Mand' }, { value = 'female', label = 'Kvinde' } }, default = 'male', required = true },
        { type = 'number', label = 'Drawable', default = 0, min = 0, required = true },
        { type = 'number', label = 'Texture (farve)', default = 0, min = 0 },
    })
    if not input then return end

    call('clothing', { target = target, slot = input[1], gender = input[2], drawable = input[3], texture = input[4] or 0 })
end

openPlayer = function(p)
    local id = p.id
    lib.registerContext({
        id = 'ox_inv_admin_player',
        title = ('%s [%d]'):format(p.label or p.name, id),
        menu = 'ox_inv_admin',
        options = {
            { title = 'Åbn inventory', description = 'Flyt items frit', icon = 'box-open', onSelect = function() call('open', { target = id }) end },
            { title = 'Se inventory', description = 'Kun læse', icon = 'eye', onSelect = function() call('view', { target = id }) end },
            { title = 'Giv item', icon = 'plus', onSelect = function()
                local d = itemDialog('Giv item', id, true)
                if d then call('give', d) end
                openPlayer(p)
            end },
            { title = 'Fjern item', icon = 'minus', onSelect = function()
                local d = itemDialog('Fjern item', id)
                if d then call('remove', d) end
                openPlayer(p)
            end },
            { title = 'Giv tøj-item', description = 'Component/prop + drawable/texture', icon = 'shirt', onSelect = function()
                clothingDialog(id)
                openPlayer(p)
            end },
            { title = 'Nulstil tøj-status', description = 'Brug skin fra clothing-script ved næste login', icon = 'rotate-left', onSelect = function() call('resetclothing', { target = id }) end },
            { title = 'Konfiskér inventory', icon = 'lock', onSelect = function()
                if lib.alertDialog({ header = 'Konfiskér', content = ('Tag alle items fra %s?'):format(p.name), centered = true, cancel = true }) == 'confirm' then
                    call('confiscate', { target = id })
                end
            end },
            { title = 'Giv konfiskeret tilbage', icon = 'unlock', onSelect = function() call('restore', { target = id }) end },
            { title = 'Tøm inventory', icon = 'trash', iconColor = '#e5383b', onSelect = function()
                if lib.alertDialog({ header = 'Tøm inventory', content = ('Slet ALLE items hos %s? Kan ikke fortrydes.'):format(p.name), centered = true, cancel = true }) == 'confirm' then
                    call('clear', { target = id })
                end
            end },
        },
    })
    lib.showContext('ox_inv_admin_player')
end

local function openAdmin()
    local players = lib.callback.await('ox_inventory:admin', false, 'players')
    if type(players) ~= 'table' then
        return lib.notify({ title = 'Inventory admin', description = 'Ingen adgang', type = 'error' })
    end

    local playerOptions = {}
    for i = 1, #players do
        local p = players[i]
        playerOptions[i] = {
            title = ('[%d] %s'):format(p.id, p.label or p.name),
            description = ('%s · %.1f / %.0f kg'):format(p.name, (p.weight or 0) / 1000, (p.maxWeight or 0) / 1000),
            icon = 'user',
            arrow = true,
            onSelect = function() openPlayer(p) end,
        }
    end

    lib.registerContext({
        id = 'ox_inv_admin_players',
        title = ('Spillere (%d)'):format(#players),
        menu = 'ox_inv_admin',
        options = playerOptions,
    })

    lib.registerContext({
        id = 'ox_inv_admin',
        title = 'Inventory Admin',
        options = {
            { title = 'Spillere', description = 'Giv/fjern items, åbn inventory, tøj', icon = 'users', menu = 'ox_inv_admin_players', arrow = true },
            { title = 'Giv mig et item', icon = 'gift', onSelect = function()
                local d = itemDialog('Giv mig et item', cache.serverId, true)
                if d then call('give', d) end
            end },
            { title = 'Giv mig en rygsæk', icon = 'bag-shopping', onSelect = function()
                local opts = {}
                for name in pairs(lib.load('data.backpacks') or {}) do
                    opts[#opts + 1] = { value = name, label = Items(name)?.label or name }
                end
                table.sort(opts, function(a, b) return a.label < b.label end)
                local input = lib.inputDialog('Rygsæk', { { type = 'select', label = 'Type', options = opts, required = true } })
                if input then call('give', { target = cache.serverId, item = input[1], count = 1 }) end
            end },
            { title = 'Giv mig tøj-item', icon = 'shirt', onSelect = function() clothingDialog(cache.serverId) end },
            { title = 'Åbn stash', description = 'Efter stash id', icon = 'warehouse', onSelect = function()
                local input = lib.inputDialog('Åbn stash', { { type = 'input', label = 'Stash id', required = true } })
                if input then call('stash', { id = input[1] }) end
            end },
            { title = 'Se inventory efter id', description = 'Fx trunk/glovebox/stash id', icon = 'magnifying-glass', onSelect = function()
                local input = lib.inputDialog('Se inventory', { { type = 'input', label = 'Inventory id', required = true } })
                if input then call('view', { target = input[1] }) end
            end },
            { title = 'Gem alle inventories', icon = 'floppy-disk', onSelect = function() call('save') end },
        },
    })

    lib.showContext('ox_inv_admin')
end

RegisterNetEvent('ox_inventory:openAdmin', openAdmin)

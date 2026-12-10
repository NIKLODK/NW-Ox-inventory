--- Rarity, item-størrelser og grid-validering (delt mellem client og server).
local config = lib.load('data.itemgrid') or {}
local backpacks = lib.load('data.backpacks') or {}

local Grid = {
    columns = config.columns or 5,
    backpacks = backpacks,
}

local default = config.default or { rarity = 'common', size = 1 }
local cache = {}

---@param name string
---@param def? table item-definitionen (Items[name])
---@return { rarity: string, size: number }
function Grid.resolve(name, def)
    if not name then return default end

    local cached = cache[name]
    if cached then return cached end

    local rarity, size = def and def.rarity, def and def.size
    local entry = config.items and config.items[name]

    if entry then
        rarity = rarity or entry.rarity
        size = size or entry.size
    end

    if (not rarity or not size) and config.patterns then
        local upper = name:upper()

        for i = 1, #config.patterns do
            local p = config.patterns[i]

            if name:find(p.match) or upper:find(p.match) then
                rarity = rarity or p.rarity
                size = size or p.size
                break
            end
        end
    end

    size = math.floor(math.max(1, math.min(size or default.size or 1, Grid.columns)))
    local result = { rarity = rarity or default.rarity or 'common', size = size }
    cache[name] = result

    return result
end

---@param invType string
function Grid.applies(invType)
    return not (config.ignoreTypes and config.ignoreTypes[invType])
end

--- Spillerens første række (slot 1-5) = lommer/hotbar: items fylder altid 1 slot der
function Grid.isHotbar(invType, slot)
    return invType == 'player' and slot <= Grid.columns
end

---@param items table<number, table|false|nil>
---@param slot number
local function sizeAt(items, slot, getDef)
    local item = items[slot]
    if not item then return 0 end
    return Grid.resolve(item.name, getDef(item.name)).size
end

--- Tjekker at et item med `size` kan ligge i `slot` givet `items` (som kan være en simuleret tabel).
---@param items table
---@param maxSlots number
---@param slot number
---@param size number
---@param getDef fun(name: string): table?
---@param invType? string
---@return boolean
function Grid.fits(items, maxSlots, slot, size, getDef, invType)
    local cols = Grid.columns

    -- Lommerne / hotbaren (spillerens første række) har altid 1 slot pr. item
    if Grid.isHotbar(invType, slot) then return true end

    local col = (slot - 1) % cols

    if col + size > cols then return false end
    if slot + size - 1 > maxSlots then return false end

    for i = slot + 1, slot + size - 1 do
        if items[i] then return false end
    end

    -- Er slot dækket af et større item tidligere i samme række?
    for j = slot - col, slot - 1 do
        local s = sizeAt(items, j, getDef)

        if s > 1 and j + s - 1 >= slot then return false end
    end

    return true
end

return Grid

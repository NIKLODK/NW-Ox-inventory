--- Delt mellem client/server: tøj-slots, provider og billed-URL'er.
local config = lib.load('data.clothing') or {}

local ClothingShared = { config = config }

-- kind = 'comp' (component) / 'prop'. naked = { male, female } drawable uden tøj
-- lb = navnet lb-appearance bruger i RemoveClothing/RestoreClothing
ClothingShared.slots = {
    hat      = { kind = 'prop', id = 0, label = 'Hat', lb = 'hat' },
    glasses  = { kind = 'prop', id = 1, label = 'Briller', lb = 'glasses' },
    ears     = { kind = 'prop', id = 2, label = 'Øreringe', lb = 'earrings' },
    watch    = { kind = 'prop', id = 6, label = 'Ur', lb = 'watch' },
    bracelet = { kind = 'prop', id = 7, label = 'Armbånd', lb = 'bracelet' },
    mask     = { kind = 'comp', id = 1, naked = { 0, 0 }, label = 'Maske', lb = 'mask' },
    pants    = { kind = 'comp', id = 4, naked = { 61, 15 }, label = 'Bukser', lb = 'pants' },
    bag      = { kind = 'comp', id = 5, naked = { 0, 0 }, label = 'Taske', lb = 'bag' },
    shoes    = { kind = 'comp', id = 6, naked = { 34, 35 }, label = 'Sko', lb = 'shoes' },
    chain    = { kind = 'comp', id = 7, naked = { 0, 0 }, label = 'Halskæde', lb = 'accessory' },
    shirt    = { kind = 'comp', id = 8, naked = { 15, 14 }, label = 'Trøje', lb = 'undershirt' },
    vest     = { kind = 'comp', id = 9, naked = { 0, 0 }, label = 'Vest', lb = 'kevlar' },
    -- jakke tager også arme (3) med, så torsoen passer
    jacket   = { kind = 'comp', id = 11, naked = { 15, 15 }, label = 'Jakke', lb = 'top', extra = { { id = 3, naked = { 15, 15 } } } },
}

---@return 'op-clothing' | 'lb-appearance' | 'none'
function ClothingShared.provider()
    local p = config.provider or 'auto'

    if p ~= 'auto' then return p end
    if GetResourceState(config.opClothing?.resource or 'op-clothing') == 'started' then return 'op-clothing' end
    if GetResourceState(config.lbAppearance?.resource or 'lb-appearance') == 'started' then return 'lb-appearance' end

    return 'none'
end

---@return string[] URL'er i prioriteret rækkefølge (UI prøver dem én efter én)
function ClothingShared.images(gender, kind, id, drawable, texture)
    if not drawable or drawable < 0 then return {} end

    local provider = ClothingShared.provider()
    local typeName = kind == 'prop' and 'prop' or 'component'

    if provider == 'op-clothing' then
        local op = config.opClothing or {}
        local key = ('%s_%s_%d_%d_%d'):format(gender, typeName, id, drawable, texture or 0)
        local cdn = (op.cdnUrl or 'https://data.otherplanet.dev/clothing/%s.png'):format(key)
        local loc = (op.localUrl or 'nui://op-clothing/thumbnails/%s.png'):format(key)

        return op.itemImage == 'local' and { loc, cdn } or { cdn, loc }
    elseif provider == 'lb-appearance' then
        local lb = config.lbAppearance or {}
        if not lb.baseUrl or lb.baseUrl == '' then return {} end

        local path = (lb.path or '{gender}/{type}/{id}/{drawable}_{texture}.png')
            :gsub('{gender}', gender)
            :gsub('{type}', typeName)
            :gsub('{id}', tostring(id))
            :gsub('{drawable}', tostring(drawable))
            :gsub('{texture}', tostring(texture or 0))

        return { lb.baseUrl:gsub('/$', '') .. '/' .. path }
    end

    return {}
end

return ClothingShared

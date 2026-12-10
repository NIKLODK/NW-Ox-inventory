--[[
    Rygsække/tasker der kan tages på i karakter-panelet (rygsæk-pladsen).
    Når en er på, får spilleren ekstra vægt (gram) og ekstra slots.
    Ekstra slots vises som "Rygsæk"-sektionen under spillerens inventory.

    Hold `slots` som et multiplum af kolonnetallet (5) for pænest layout.
    Itemsene skal også findes i data/items.lua.
]]

return {
    backpack_school   = { weight = 5000,  slots = 5 },   -- Skoletaske
    backpack_small    = { weight = 10000, slots = 10 },  -- Lille rygsæk
    backpack_medium   = { weight = 20000, slots = 15 },  -- Rygsæk
    backpack_duffel   = { weight = 25000, slots = 15 },  -- Sportstaske
    backpack_large    = { weight = 35000, slots = 20 },  -- Stor rygsæk
    backpack_tactical = { weight = 40000, slots = 25 },  -- Taktisk rygsæk
    backpack_hiking   = { weight = 50000, slots = 30 },  -- Vandrerygsæk
}

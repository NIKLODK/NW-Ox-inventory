--[[
    Tøj i inventory (slots omkring karakteren)

    provider:
      'op-clothing'   - billeder fra op-clothing (CDN data.otherplanet.dev + lokale thumbnails)
      'lb-appearance' - billeder fra lb-appearance's clothing library (sæt baseUrl herunder)
                        + tøj fjernes/gemmes via lb-appearance's exports
      'auto'          - op-clothing hvis den kører, ellers lb-appearance, ellers faste billeder
      'none'          - kun de faste billeder i web/images/clothing/
]]

return {
    provider = 'auto',

    -- true  = klik på et stykke tøj tager det af og lægger det i dit inventory som et item.
    --         Brug itemmet (eller træk det op på tøj-pladsen) for at tage det på igen.
    -- false = klik slår bare tøjet af/på (intet item).
    asItem = true,

    opClothing = {
        resource = 'op-clothing',
        -- Samme som Config.Thumbnails i op-clothing. %s = fx "male_component_11_15_0"
        cdnUrl = 'https://data.otherplanet.dev/clothing/%s.png',
        localUrl = 'nui://op-clothing/thumbnails/%s.png',
        -- Hvilket billede tøj-ITEMS får: 'cdn' (vanilla GTA tøj) eller 'local' (egne captures / addon tøj)
        itemImage = 'cdn',
    },

    lbAppearance = {
        resource = 'lb-appearance',
        -- Base URL fra lb-appearance admin-menu -> image hosting (fx Fivemanage / nui://lb-appearance/uploads)
        baseUrl = '',
        -- Stien efter baseUrl. Tjek et billede i jeres clothing library og ret skabelonen hvis den afviger.
        -- Variabler: {gender} male/female, {type} component/prop, {id}, {drawable}, {texture}
        path = '{gender}/{type}/{id}/{drawable}_{texture}.png',
    },
}

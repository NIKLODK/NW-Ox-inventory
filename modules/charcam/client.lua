--- Kamera der viser spillerens karakter i venstre side af inventory (NoPixel 4.0 stil).
--- Slå fra med: setr inventory:charactercamera 0
local CharCam = {}
local cam

local function isEnabled()
    return GetConvarInt('inventory:charactercamera', 1) == 1
end

---@param target? number ped at vise (fx en spiller man visiterer). Standard = en selv
---@return boolean active
function CharCam.start(target)
    -- Allerede åbent (fx inventory genopfriskes mens det er åbent): behold kameraet
    if cam then return true end
    if not isEnabled() or cache.vehicle then return false end

    local ped = target or cache.ped

    if not target and (IsPedRagdoll(ped) or IsEntityDead(ped) or IsPedFalling(ped)) then return false end

    -- Kamera ~3.4m foran karakteren, karakteren står midt på skærmen
    -- mellem tøj-slotsene i UI'en.
    local camPos = GetOffsetFromEntityInWorldCoords(ped, 0.0, 3.4, 0.1)
    local lookAt = GetOffsetFromEntityInWorldCoords(ped, 0.0, 0.0, -0.08)

    cam = CreateCamWithParams('DEFAULT_SCRIPTED_CAMERA', camPos.x, camPos.y, camPos.z, 0.0, 0.0, 0.0, 40.0, false, 2)
    PointCamAtCoord(cam, lookAt.x, lookAt.y, lookAt.z)
    SetCamActive(cam, true)
    RenderScriptCams(true, true, 450, true, true)

    return true
end

function CharCam.stop()
    if not cam then return end

    RenderScriptCams(false, true, 350, true, true)
    SetCamActive(cam, false)
    DestroyCam(cam, false)
    cam = nil
end

function CharCam.isActive()
    return cam ~= nil
end

AddEventHandler('onResourceStop', function(resource)
    if resource == cache.resource then CharCam.stop() end
end)

return CharCam

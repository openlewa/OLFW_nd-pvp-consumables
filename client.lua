local focusUntil = 0

local function applyFood()
    local ped = PlayerPedId()
    if IsEntityDead(ped) then return end

    local health = GetEntityHealth(ped)
    local maxHealth = GetEntityMaxHealth(ped)
    SetEntityHealth(ped, math.min(maxHealth, health + (Config.FoodHeal or 25)))
end

local function applyWater()
    RestorePlayerStamina(PlayerId(), 1.0)
    focusUntil = GetGameTimer() + (Config.FocusDurationMs or 8000)
    SetTimecycleModifier('hud_def_focus')
    SetTimeScale(Config.FocusTimescale or 0.65)
end

RegisterNetEvent('nd-pvp-consumables:client:food', applyFood)
RegisterNetEvent('nd-pvp-consumables:client:water', applyWater)

CreateThread(function()
    while true do
        if focusUntil > 0 and GetGameTimer() >= focusUntil then
            focusUntil = 0
            SetTimeScale(1.0)
            ClearTimecycleModifier()
        end
        Wait(focusUntil > 0 and 100 or 400)
    end
end)

AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    SetTimeScale(1.0)
    ClearTimecycleModifier()
end)

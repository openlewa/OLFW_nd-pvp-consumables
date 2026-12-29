local focus = 0.0
local focusActive = false
local focusRecovering = false
local lastTick = GetGameTimer()

local function clampFocus(value)
    if value < 0.0 then return 0.0 end
    if value > (Config.FocusMax or 100) then return Config.FocusMax or 100 end
    return value
end

local function stopFocusEffects()
    SetTimeScale(1.0)
    ClearTimecycleModifier()
end

local function startFocusEffects()
    SetTimecycleModifier('hud_def_focus')
    SetTimeScale(Config.FocusTimescale or 0.65)
end

local function applyFood()
    local ped = PlayerPedId()
    if IsEntityDead(ped) then return end

    local health = GetEntityHealth(ped)
    local maxHealth = GetEntityMaxHealth(ped)
    SetEntityHealth(ped, math.min(maxHealth, health + (Config.FoodHeal or 25)))
end

local function applyDrink()
    RestorePlayerStamina(PlayerId(), 1.0)
    focus = Config.FocusMax or 100
    focusRecovering = false
end

local function applyAlcohol(amount)
    amount = tonumber(amount) or 0
    if amount <= 0 then return end
    if GetResourceState('ND_Status') ~= 'started' then return end

    pcall(function()
        exports['ND_Status']:changeStatus('alcohol', amount)
    end)
end

local function toggleFocus()
    if focusActive then
        focusActive = false
        stopFocusEffects()
        return
    end

    if focus <= 0.0 or focusRecovering then
        lib.notify({ description = 'Fokus ist leer oder regeneriert noch.', type = 'error' })
        return
    end

    focusActive = true
    startFocusEffects()
end

RegisterNetEvent('nd-pvp-consumables:client:food', applyFood)
RegisterNetEvent('nd-pvp-consumables:client:drink', applyDrink)
RegisterNetEvent('nd-pvp-consumables:client:alcohol', applyAlcohol)

lib.addKeybind({
    name = 'nd_pvp_focus',
    description = 'Fokus / Zeitlupe',
    defaultKey = Config.FocusKey or 'LMENU',
    onPressed = toggleFocus,
})

CreateThread(function()
    while true do
        local now = GetGameTimer()
        local dt = math.max(0.0, (now - lastTick) / 1000.0)
        lastTick = now

        if IsEntityDead(PlayerPedId()) and focusActive then
            focusActive = false
            stopFocusEffects()
            focusRecovering = focus < (Config.FocusMax or 100)
        end

        if focusActive then
            focus = clampFocus(focus - (Config.FocusDrainPerSecond or 12.5) * dt)
            if focus <= 0.0 then
                focus = 0.0
                focusActive = false
                focusRecovering = true
                stopFocusEffects()
            end
        elseif focusRecovering then
            focus = clampFocus(focus + (Config.FocusRecoverPerSecond or 5.0) * dt)
            if focus >= (Config.FocusMax or 100) then
                focus = Config.FocusMax or 100
                focusRecovering = false
            end
        end

        Wait((focusActive or focusRecovering) and 100 or 250)
    end
end)

AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    stopFocusEffects()
end)

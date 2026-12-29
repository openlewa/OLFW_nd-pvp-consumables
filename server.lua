AddEventHandler('ox_inventory:usedItem', function(src, itemName)
    src = tonumber(src)
    itemName = tostring(itemName or '')
    if not src or itemName == '' then return end

    if Config.FoodItems[itemName] then
        TriggerClientEvent('nd-pvp-consumables:client:food', src)
        return
    end

    if Config.DrinkItems[itemName] then
        TriggerClientEvent('nd-pvp-consumables:client:drink', src)
        return
    end

    local alcohol = Config.AlcoholItems[itemName]
    if alcohol then
        TriggerClientEvent('nd-pvp-consumables:client:alcohol', src, alcohol)
    end
end)

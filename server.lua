AddEventHandler('ox_inventory:usedItem', function(src, itemName)
    src = tonumber(src)
    itemName = tostring(itemName or '')
    if not src or itemName == '' then return end

    if Config.FoodItems[itemName] then
        TriggerClientEvent('nd-pvp-consumables:client:food', src)
        return
    end

    if Config.WaterItems[itemName] then
        TriggerClientEvent('nd-pvp-consumables:client:water', src)
    end
end)

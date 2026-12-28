local steam_fuel = {}
local target = 50

function steam_fuel.top_up(steam)
    if not (steam and steam.valid) then return end
    if steam.name ~= STEAM_ENTITY_NAME and steam.name ~= RUIN_SMOKE_NAME then return end
    local inventory = steam.get_fuel_inventory()
    if not inventory then return end

    -- Leave the item currently burning and its remaining energy untouched.
    local missing = target - inventory.get_item_count("solid-fuel")
    if missing > 0 then
        inventory.insert{name="solid-fuel", count=missing}
    end
end

function steam_fuel.refill_all()
    for _, tower in pairs(storage.towers) do steam_fuel.top_up(tower.steam) end
    for _, ruin in pairs(storage.ruins) do steam_fuel.top_up(ruin.steam) end
end

script.on_nth_tick(60 * 60, steam_fuel.refill_all)

return steam_fuel

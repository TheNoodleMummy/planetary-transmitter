local M = {}

local platforms =
require("platform")


local IDLE_POWER = 10000000
-- 10 MW this should sync with prototypes.entity.lua energy_use of the transmitter there

local BEAM_POWER_PER_ITEM = 2000000
-- 2 MW per item moved per tick

local MAX_TRANSFER_RATE = 500


local function get_target_inventory(destination)

    if not destination then
        return nil
    end


    -- Support old saves
    if type(destination) == "number" then

        local receiver =
            storage.receivers[destination]

        if receiver
        and receiver.entity.valid then

            return receiver.entity.get_inventory(
                defines.inventory.chest
            )

        end

        return nil

    end



    if destination.type == "receiver" then


        local receiver =
            storage.receivers[
                destination.id
            ]


        if receiver
        and receiver.entity.valid then

            return receiver.entity.get_inventory(
                defines.inventory.chest
            )

        end



    elseif destination.type == "platform" then


        local platform =
            platforms.get_by_id(
                destination.id
            )


        if platform then

            return platforms.get_inventory(
                platform
            )

        end


    end


    return nil

end





local function calculate_beam_efficiency(transmitter,item_amount)

    -- Temporary full power availability
    -- until electric network handling is added

    return 1

end




local function transfer_items(
    transmitter,
    destination
)

    if not transmitter
    or not transmitter.valid then
        return
    end


    local source =
        transmitter.get_inventory(
            defines.inventory.chest
        )


    local target =
        get_target_inventory(
            destination
        )


    if not source
    or not target then
        return
    end


    local moved = 0




    for i = 1, #source do


        if moved >= MAX_TRANSFER_RATE then
            break
        end



        local stack =
    source[i]


if stack
and stack.valid
and stack.valid_for_read then


    local item_name =
        stack.name


    local available =
        stack.count



    local amount =
        math.min(
            available,
            MAX_TRANSFER_RATE - moved
        )



    local efficiency =
        calculate_beam_efficiency(
            transmitter,
            amount
        )



    local removed =
        source.remove(
        {
            name = item_name,
            count = amount
        })



    if removed > 0 then


        local arriving =
            math.floor(
                removed * efficiency
            )



        if arriving > 0 then


            local inserted =
                target.insert(
                {
                    name = item_name,
                    count = arriving
                })


            moved =
                moved + inserted


        end


    end
    end
    end
end





function M.update()


    if not storage.transmitters then
        return
    end



    for _,data in pairs(storage.transmitters) do



        local transmitter =
            data.entity



        if transmitter and transmitter.valid then


            if data.destination then
                transfer_items(transmitter, data.destination)
            else


            transmitter.energy_usage = IDLE_POWER


        end
    end
end
end

return M
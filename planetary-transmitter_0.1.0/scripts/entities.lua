local M = {}


local TRANSMITTER = "planetary-transmitter"
local RECEIVER = "orbital-receiver"


function M.register(entity)

    if not entity.valid then
        return
    end


    if entity.name == TRANSMITTER then

        storage.transmitters =
            storage.transmitters or {}


        storage.transmitters[
            entity.unit_number
        ] =
        {
            entity = entity,
             destination = nil
        }


    elseif entity.name == RECEIVER then


        storage.receivers =
            storage.receivers or {}


        storage.receivers[
            entity.unit_number
        ] =
        {
            entity = entity
        }

    end

end



function M.remove(entity)

    if not entity.valid then
        return
    end


    if entity.name == TRANSMITTER then

        if storage.transmitters then

            storage.transmitters[
                entity.unit_number
            ] = nil

        end


    elseif entity.name == RECEIVER then


        if storage.receivers then

            storage.receivers[
                entity.unit_number
            ] = nil

        end

    end

end


return M
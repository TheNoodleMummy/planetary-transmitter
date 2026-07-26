local logger = require("scripts.core.logger")
local Maintenance = {}

local restricted = {
    ["pt-beam-generator"] = true,
    ["pt-power-controller"] = true,
    ["pt-beam-emitter"] = true
}

local lastMessage = {}

function Maintenance.onPlayerRepairedEntity(event)

    local entity = event.entity

    if not entity.valid then
        return
    end

    if not restricted[entity.name] then
        return
    end

    -- Temporary implementation:
    -- Undo the repair until the Maintenance Station exists.
    entity.health = entity.health - 1

    local player = game.get_player(event.player_index)



    if player then


        
        local tick = game.tick
        local last = lastMessage[player.index] or 0

        if tick - last > 180 then

           logger.info("Requires Maintenance Station.")

            lastMessage[player.index] = tick

        end

    end

end

return Maintenance
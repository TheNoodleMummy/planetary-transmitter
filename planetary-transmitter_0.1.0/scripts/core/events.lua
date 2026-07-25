local Events = {}
local Registry = require("scripts.core.registry")
local Simulation = require("scripts.core.simulation")
local Logger = require("scripts.core.logger")




function Events.register()

    
    -- Build events
    script.on_event(
        {
            defines.events.on_built_entity,
            defines.events.on_robot_built_entity,
            defines.events.script_raised_built,
            defines.events.script_raised_revive
        },
        function(event)

            Registry.register(event.entity)

        end
    )

    -- Remove events    
    script.on_event(
        {   
            defines.events.on_player_mined_entity,
            defines.events.on_robot_mined_entity,
            defines.events.on_entity_died,
            defines.events.script_raised_destroy
        },
        function(event)

            Registry.unregister(event.entity)

        end
    )

    
    -- Tick event
    script.on_nth_tick(10, 
        function()

            Simulation.update()

        end
    )


    Logger.info("Event handlers registered.")
end

return Events
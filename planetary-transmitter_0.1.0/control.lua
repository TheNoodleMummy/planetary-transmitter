local entities =
require("scripts.entities")
local transfer =
require("scripts.transfer")
local gui =
require("scripts.gui")


script.on_event(
defines.events.on_gui_opened,

function(event)

    local player =
        game.get_player(event.player_index)


    local entity =
        event.entity


    if entity
    and entity.valid
    and entity.name == "planetary-transmitter" then


        player.opened = nil


        gui.open(
            player,
            entity
        )


    end

end)

script.on_event(
defines.events.on_gui_click,

function(event)

    local player =
        game.get_player(
            event.player_index
        )


    if event.element.name ==
        "transmitter-close" then


        gui.close(player)


    elseif event.element.name ==
        "transmitter-save" then


        gui.save(player)

    end

end)

script.on_init(function()

    storage.transmitters = {}
    storage.receivers = {}
    storage.platforms = {}

end)



script.on_event(
defines.events.on_built_entity,

function(event)

    entities.register(
        event.entity
    )

end)



script.on_event(
defines.events.on_robot_built_entity,

function(event)

    entities.register(
        event.entity
    )

end)



script.on_event(
defines.events.on_player_mined_entity,

function(event)

    entities.remove(
        event.entity
    )

end)



script.on_event(
defines.events.on_robot_mined_entity,

function(event)

    entities.remove(
        event.entity
    )

end)



script.on_event(
defines.events.on_entity_died,

function(event)

    entities.remove(
        event.entity
    )

end)

script.on_nth_tick(
60,
function()

    transfer.update()

end)
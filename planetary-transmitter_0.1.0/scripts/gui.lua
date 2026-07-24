local M = {}

local platforms =
require("platform")

local GUI_NAME =
"planetary-transmitter-gui"



function M.open(player, transmitter)

    if player.gui.screen[GUI_NAME] then
        player.gui.screen[GUI_NAME].destroy()
    end


    storage.open_guis =
        storage.open_guis or {}


    storage.open_guis[player.index] =
        transmitter.unit_number



    local frame =
        player.gui.screen.add
        {
            type = "frame",
            name = GUI_NAME,
            caption = "Planetary Transmitter"
        }


    frame.auto_center = true



    frame.add
    {
        type = "label",
        caption = "Destination:"
    }



    local dropdown =
        frame.add
        {
            type = "drop-down",
            name = "receiver-select",
            items = {}
        }



    local current_destination = nil


    local transmitter_data =
        storage.transmitters[
            transmitter.unit_number
        ]


    if transmitter_data then

        current_destination =
            transmitter_data.destination

    end



    local destinations = {}



    -- Add orbital receivers

    for id,data in pairs(
        storage.receivers or {}
    ) do


        if data.entity.valid then


            table.insert(
                destinations,
                {
                    type = "receiver",
                    id = id,
                    name = "Receiver " .. id
                }
            )


        end

    end



    -- Add space platforms

    for _,platform in pairs(
        platforms.get_platforms()
    ) do


        table.insert(
            destinations,
            {
                type = "platform",
                id = platform.index,
                name = "Platform: " .. platform.name
            }
        )


    end





    local selected_index = 0



    for index,destination in pairs(
        destinations
    ) do


        dropdown.add_item(
            destination.name
        )



        if current_destination
        and current_destination.type ==
            destination.type
        and current_destination.id ==
            destination.id then


            selected_index =
                index


        end


    end



    if selected_index > 0 then

        dropdown.selected_index =
            selected_index

    end





    frame.add
    {
        type = "button",
        name = "transmitter-save",
        caption = "Save"
    }



    frame.add
    {
        type = "button",
        name = "transmitter-close",
        caption = "Close"
    }


end





function M.save(player)


    local frame =
        player.gui.screen[GUI_NAME]


    if not frame then
        return
    end



    local transmitter_id =
        storage.open_guis
        and storage.open_guis[player.index]



    if not transmitter_id then
        return
    end



    local dropdown =
        frame["receiver-select"]



    if not dropdown then
        return
    end



    local selected =
        dropdown.selected_index



    if selected == 0 then
        return
    end



    local destinations = {}



    for id,data in pairs(
        storage.receivers or {}
    ) do


        if data.entity.valid then


            table.insert(
                destinations,
                {
                    type = "receiver",
                    id = id
                }
            )


        end

    end




    for _,platform in pairs(
        platforms.get_platforms()
    ) do


        table.insert(
            destinations,
            {
                type = "platform",
                id = platform.index
            }
        )


    end




    local destination =
        destinations[selected]



    if destination
    and storage.transmitters[transmitter_id] then


        storage.transmitters[transmitter_id].destination =
            destination


        player.print(
            "Destination saved: "
            ..
            destination.type
            ..
            " "
            ..
            destination.id
        )


    end



    M.close(player)


end





function M.close(player)


    local gui =
        player.gui.screen[GUI_NAME]


    if gui then

        gui.destroy()

    end



    if storage.open_guis then

        storage.open_guis[player.index] = nil

    end


end



return M
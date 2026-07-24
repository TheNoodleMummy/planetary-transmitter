local M = {}



function M.get_platforms()

    local platforms = {}


    for _,force in pairs(game.forces) do


        if force.platforms then


            for _,platform in pairs(
                force.platforms
            ) do


                if platform.valid then

                    table.insert(
                        platforms,
                        platform
                    )

                end


            end


        end


    end


    return platforms

end





function M.get_by_id(id)


    for _,platform in pairs(
        M.get_platforms()
    ) do


        if platform.index == id then

            return platform

        end


    end


    return nil

end





function M.get_inventory(platform)


    if not platform then
        return nil
    end



    if not platform.hub then
        return nil
    end



    return platform.hub.get_inventory(
        defines.inventory.chest
    )

end





return M
local Defines = require("scripts.core.defines")
local Logger = require("scripts.core.logger")

local MaintenanceStation = {}

--------------------------------------------------
-- Create
--------------------------------------------------

function MaintenanceStation.create(entity)

    local station = {

        entity = entity,

        generators = {},

        active = true

    }


    Logger.debug(
        "Created Maintenance Station #" ..
        entity.unit_number
    )


    return station

end


--------------------------------------------------
-- Update
--------------------------------------------------

function MaintenanceStation.update(station)

    if not station.entity.valid then
        return
    end


    -- repair logic comes later

end


--------------------------------------------------
-- Destroy
--------------------------------------------------

function MaintenanceStation.destroy(station)

    Logger.debug(
        "Destroyed Maintenance Station #" ..
        station.entity.unit_number
    )

end


return MaintenanceStation
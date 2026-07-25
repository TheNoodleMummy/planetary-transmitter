local Storage = require("scripts.core.storage")
local Logger = require("scripts.core.logger")
local Defines = require("scripts.core.defines")

local BeamGenerator = {}

--------------------------------------------------------------------------------
-- Create
--------------------------------------------------------------------------------

function BeamGenerator.create(entity)

    local generator = {

        entity = entity,

        unit_number = entity.unit_number,

        state = Defines.States.OFF,

        temperature = 20,

        integrity = 1.0,

        requested_beam_power = 0,

        actual_beam_power = 0

    }

    Storage.generators()[entity.unit_number] = generator

    Logger.debug(
        "Created Beam Generator #" .. entity.unit_number
    )

end

--------------------------------------------------------------------------------
-- Destroy
--------------------------------------------------------------------------------

function BeamGenerator.destroy(entity)

    Storage.generators()[entity.unit_number] = nil

    Logger.debug(
        "Destroyed Beam Generator #" .. entity.unit_number
    )

end

--------------------------------------------------------------------------------
-- Update
--------------------------------------------------------------------------------

function BeamGenerator.update(generator)

    Logger.debug("Updating Beam Generator #" .. generator.unit_number)

end

return BeamGenerator
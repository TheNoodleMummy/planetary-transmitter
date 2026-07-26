local Defines = require("scripts.core.defines")
local Logger = require("scripts.core.logger")

local BeamGenerator = require("scripts.beam_generator.beam_generator")
local PowerController = require("scripts.power_controller.power_controller")
local Transmitter = require("scripts.transmitter.transmitter")

local Registry = {}

--------------------------------------------------------------------------------
-- Register
--------------------------------------------------------------------------------

function Registry.register(entity)

    if not entity or not entity.valid then
        return
    end

    if entity.name == Defines.Entities.BeamGenerator then

        Logger.debug("Registering Beam Generator #" .. entity.unit_number)
        BeamGenerator.create(entity)

    elseif entity.name == Defines.Entities.PowerController then

        Logger.debug("Registering Power Controller #" .. entity.unit_number)
        PowerController.create(entity)

    elseif entity.name == Defines.Entities.Transmitter then

        Logger.debug("Registering Transmitter #" .. entity.unit_number)
        Transmitter.create(entity)
elseif entity.name == Defines.Entities.MaintenanceStation then

    Logger.debug(
        "Registering Maintenance Station #" ..
        entity.unit_number
    )

    MaintenanceStation.create(entity)

end
    end

end

--------------------------------------------------------------------------------
-- Unregister
--------------------------------------------------------------------------------

function Registry.unregister(entity)

    if not entity or not entity.valid then
        return
    end

    if entity.name == Defines.Entities.BeamGenerator then

        Logger.debug("Unregistering Beam Generator #" .. entity.unit_number)
        BeamGenerator.destroy(entity)

    elseif entity.name == Defines.Entities.PowerController then

        Logger.debug("Unregistering Power Controller #" .. entity.unit_number)
        PowerController.destroy(entity)

    elseif entity.name == Defines.Entities.Transmitter then

        Logger.debug("Unregistering Transmitter #" .. entity.unit_number)
        Transmitter.destroy(entity)

    end

end

return Registry
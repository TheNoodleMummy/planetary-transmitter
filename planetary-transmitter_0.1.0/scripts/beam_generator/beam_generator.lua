local Constants = require("scripts.core.constants")
local Defines = require("scripts.core.defines")
local Storage = require("scripts.core.storage")
local Logger = require("scripts.core.logger")
local Environment = require("scripts.core.environment")

local BeamGenerator = {}

--------------------------------------------------------------------------------
-- Private Helpers
--------------------------------------------------------------------------------

local function getConfig(generator)

    return Constants.Generator[generator.tier]

end

--------------------------------------------------------------------------------

local function calculateEfficiency(generator)

    local config = getConfig(generator)
    local temperature = generator.temperature

    if temperature <= config.EfficiencyStart then
        return 1.0
    end

    if temperature >= config.SafetyTemperature then
        return Constants.Generator.MinimumEfficiency
    end

    local range = config.SafetyTemperature - config.EfficiencyStart

    local progress =
        (temperature - config.EfficiencyStart) /
        range

    return
        1.0 -
        (
            progress *
            (
                1.0 - Constants.Generator.MinimumEfficiency
            )
        )

end

--------------------------------------------------------------------------------
-- Public API
--------------------------------------------------------------------------------

function BeamGenerator.create(entity)

    local tier = Constants.EntityTiers[entity.name]

    if not tier then
        error("Unknown Beam Generator entity: " .. entity.name)
    end

    local generator = {

        entity = entity,
        unit_number = entity.unit_number,

        tier = tier,

        state = Defines.States.OFF,

        temperature = Environment.getAmbientTemperature(generator.entity.surface),
        efficiency = 1.0,
        integrity = 1.0

    }

    Storage.generators()[entity.unit_number] = generator

    Logger.debug(
        "Created Beam Generator #" ..
        entity.unit_number
    )

end

--------------------------------------------------------------------------------

function BeamGenerator.destroy(entity)

    Storage.generators()[entity.unit_number] = nil

    Logger.debug(
        "Destroyed Beam Generator #" ..
        entity.unit_number
    )

end

--------------------------------------------------------------------------------

function BeamGenerator.update(generator)

    updateTemperature(generator)

    updateState(generator)
    
    updateEfficiency(generator)

    debugOutput(generator)

end

--------------------------------------------------------------------------------

local function updateState(generator)

    local config = getConfig(generator)

    if generator.state == Defines.States.OFF then

        generator.state = Defines.States.STARTING

    elseif generator.state == Defines.States.STARTING then

        if generator.temperature >= config.RunningTemperature then
            generator.state = Defines.States.RUNNING
        end

    end

end

--------------------------------------------------------------------------------
                --temprature controlling
--------------------------------------------------------------------------------

local function updateTemperature(generator)

    local config = getConfig(generator)

    local heating = calculateHeating(generator)
    local cooling = calculateCooling(generator)

    generator.temperature = generator.temperature + heating - cooling

    local ambient = Environment.getAmbientTemperature(generator.entity.surface)

    if generator.temperature < ambient then
        generator.temperature = ambient
    end

    if generator.temperature > config.MaximumTemperature then
        generator.temperature = config.MaximumTemperature
    end

end

--heating
local function calculateHeating(generator)

    local config = getConfig(generator)

    return config.HeatingRate

end

--passive cooling
local function calculateCooling(generator)

    local config = getConfig(generator)

    local ambient = Environment.getAmbientTemperature(generator.entity.surface)

    local difference = generator.temperature - ambient

    if difference <= 0 then
        return 0
    end

    return difference * config.PassiveCoolingRate

end


--------------------------------------------------------------------------------

local function updateEfficiency(generator)

    generator.efficiency = calculateEfficiency(generator)

end


--------------------------------------------------------------------------------

local function debugOutput(generator)

    if generator.temperature % 100 ~= 0 then
        return
    end

    Logger.info(

        string.format(

            "Generator #%d | %s | Temp: %d°C | Efficiency: %.0f%%",

            generator.unit_number,

            generator.state,

            generator.temperature,

            generator.efficiency * 100

        )

    )

end

return BeamGenerator
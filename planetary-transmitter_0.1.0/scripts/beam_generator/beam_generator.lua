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


    local range =
        config.SafetyTemperature -
        config.EfficiencyStart


    local progress =
        (temperature - config.EfficiencyStart) /
        range


    return
        1.0 -
        (
            progress *
            (
                1.0 -
                Constants.Generator.MinimumEfficiency
            )
        )

end


--------------------------------------------------------------------------------

local function getCondition(generator)

    local integrity = generator.integrity


    if integrity >= Defines.Condition.GOOD then
        return "GOOD"

    elseif integrity >= Defines.Condition.WORN then
        return "WORN"

    elseif integrity >= Defines.Condition.POOR then
        return "POOR"

    elseif integrity >= Defines.Condition.CRITICAL then
        return "CRITICAL"

    else
        return "FAILED"

    end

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


    elseif generator.state == Defines.States.RUNNING then

        -- Running logic handled elsewhere

    end

end


--------------------------------------------------------------------------------


local function calculateHeating(generator)

    local config = getConfig(generator)

    if generator.state == Defines.States.STARTING
    or generator.state == Defines.States.RUNNING then

        return config.HeatingRate

    end

    return 0

end

local function calculateCooling(generator)

    local config = getConfig(generator)

    local temperatureDelta =generator.temperature - generator.ambient_temperature


    if temperatureDelta <= 0 then
        return 0
    end


    return temperatureDelta * config.PassiveCoolingRate

end


local function updateTemperature(generator)

    local heating = calculateHeating(generator)


    local cooling = calculateCooling(generator)


    generator.temperature = generator.temperature + heating - cooling


    if generator.temperature < generator.ambient_temperature then

        generator.temperature = generator.ambient_temperature

    end


    local config = getConfig(generator)

    if generator.temperature > config.MaximumTemperature then

        generator.temperature = config.MaximumTemperature

    end

end

--------------------------------------------------------------------------------

local function updateEfficiency(generator)

    generator.efficiency = calculateEfficiency(generator)

end


--------------------------------------------------------------------------------

local function updateIntegrity(generator)

    local config = getConfig(generator)


    local structuralTemperature = config.MaximumTemperature + Constants.Integrity.StructuralMargin


    if generator.temperature <= structuralTemperature then
        return
    end


    generator.integrity =
        math.max(
            Defines.Condition.FAILED,
            generator.integrity -
            Constants.Integrity.DamagePerSecond
        )

end


--------------------------------------------------------------------------------

local function updateDebug(generator)


    local condition =
        getCondition(generator)


    if generator.last_condition ~= condition then


        Logger.info(string.format("Generator #%d | Temperature: %.0f°C | Efficiency: %.0f%%", generator.unit_number, generator.temperature, generator.efficiency * 100))



        generator.last_condition = condition

    end



    if generator.last_state ~= generator.state then


        Logger.info(string.format("Generator #%d | Temperature: %.0f°C | Efficiency: %.0f%%", generator.unit_number, generator.temperature, generator.efficiency * 100))



        generator.last_state = generator.state

    end



    if math.abs(generator.last_efficiency - generator.efficiency) >= 0.05 then


        Logger.info(string.format("Generator #%d | Temperature: %.0f°C | Efficiency: %.0f%%", generator.unit_number, generator.temperature, generator.efficiency * 100))

        generator.last_efficiency = generator.efficiency

    end

    Logger.info(
    string.format(
        "Generator #%d | Temperature: %.0f°C | Efficiency: %.0f%% | Integrity: %.0f%%",
        generator.unit_number,
        generator.temperature,
        generator.efficiency * 100,
        generator.integrity * 100
    )
)
end


--------------------------------------------------------------------------------
-- Public API
--------------------------------------------------------------------------------

function BeamGenerator.create(entity)


    local tier =
        Constants.EntityTiers[entity.name]


    if not tier then

        error(
            "Unknown Beam Generator entity: "
            .. entity.name
        )

    end



    local generator = {

        entity = entity,

        unit_number = entity.unit_number,

        tier = tier,

        state = Defines.States.OFF,

        ambient_temperature = Environment.getAmbientTemperature(entity.surface),

        temperature = Environment.getAmbientTemperature(entity.surface),

        efficiency = 1.0,

        integrity = 1.0,

        last_state = nil,

        last_condition = nil,

        last_efficiency = 1.0
    }



    Storage.generators()[entity.unit_number] =
        generator



    Logger.debug(
        "Created Beam Generator #"
        .. entity.unit_number
    )


end


--------------------------------------------------------------------------------

function BeamGenerator.destroy(entity)


    Storage.generators()[entity.unit_number] =
        nil


    Logger.debug(
        "Destroyed Beam Generator #"
        .. entity.unit_number
    )


end


--------------------------------------------------------------------------------

function BeamGenerator.update(generator)


    updateState(generator)

    updateTemperature(generator)

    updateEfficiency(generator)

    updateIntegrity(generator)


    updateDebug(generator)


end


--------------------------------------------------------------------------------

return BeamGenerator
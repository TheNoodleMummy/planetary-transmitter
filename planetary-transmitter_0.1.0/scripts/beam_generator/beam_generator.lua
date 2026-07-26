local Constants = require("scripts.core.constants")
local Defines = require("scripts.core.defines")
local Storage = require("scripts.core.storage")
local Logger = require("scripts.core.logger")
local Environment = require("scripts.core.environment")
local Maintenance = require("scripts.maintenance.maintenance")

local BeamGenerator = {}

--------------------------------------------------------------------------------
-- Private Helpers
--------------------------------------------------------------------------------

local function getConfig(generator)

    return Constants.Generator[generator.tier]

end

--------------------------------------------------------------------------------

local function getCondition(generator)

    local health = BeamGenerator.getHealthPercent(generator)

    if health >= Defines.ConditionThresholds.GOOD then
        return "GOOD"

    elseif health >= Defines.ConditionThresholds.WORN then
        return "WORN"

    elseif health >= Defines.ConditionThresholds.POOR then
        return "POOR"

    elseif health >= Defines.ConditionThresholds.CRITICAL then
        return "CRITICAL"

    else
        return "FAILED"

    end

end

local function getConditionModifier(generator)

    local condition = getCondition(generator)

    return Constants.ConditionModifiers[condition]

end

--------------------------------------------------------------------------------

local function calculateEfficiency(generator)

    local config = getConfig(generator)

    if generator.temperature <= config.EfficiencyStart then
        return 1
    end


    local range =
        config.MaximumTemperature -
        config.EfficiencyStart


    local drop =
        (generator.temperature - config.EfficiencyStart) /
        range


    return math.max(
        Constants.Generator.MinimumEfficiency,
        1 - drop
    )

end

local function updateEfficiency(generator)


    if Defines.ConditionThresholds.FAILED == "FAILED"
    or generator.state == Defines.States.EMERGENCY_SHUTDOWN
    or generator.state == Defines.States.COOLDOWN then

        generator.efficiency = 0
        return

    end

    local thermalEfficiency = calculateEfficiency(generator)

    local conditionModifier = getConditionModifier(generator)

    generator.efficiency = thermalEfficiency * conditionModifier

end



--------------------------------------------------------------------------------

local function updateState(generator)

    local condition = getCondition(generator)

    if condition == "FAILED" then

        if generator.state ~= Defines.States.FAILED then

            Logger.warn(
                string.format(
                    "Generator #%d failed due to structural damage",
                    generator.unit_number
                )
            )

        end

        generator.state = Defines.States.FAILED
        return

    end


    local config = getConfig(generator)


    if generator.state == Defines.States.OFF then

        generator.state = Defines.States.STARTING


    elseif generator.state == Defines.States.STARTING then


        if generator.temperature >= config.RunningTemperature then

            generator.state = Defines.States.RUNNING

        end


    elseif generator.state == Defines.States.RUNNING then

        -- Running logic handled elsewhere


    elseif generator.state == Defines.States.COOLDOWN then

    if generator.temperature <= config.RunningTemperature then

        Logger.debug(
            string.format(
                "Generator #%d cooldown complete, restarting",
                generator.unit_number
            )
        )

        generator.state = Defines.States.STARTING

    end

end

end


--------------------------------------------------------------------------------


local function calculateHeating(generator)

    local config = getConfig(generator)

    if generator.state == Defines.States.STARTING
    or generator.state == Defines.States.RUNNING
    or generator.state == Defines.States.OVERHEATING then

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


local function updateThermalState(generator)

    local config = getConfig(generator)


    if generator.state == Defines.States.EMERGENCY_SHUTDOWN then

        if generator.temperature <= config.RunningTemperature then

            generator.state = Defines.States.COOLDOWN

            Logger.debug("changing state to cooldown")
        end

        return

    end


    if generator.temperature >= config.MaximumTemperature then

        generator.state = Defines.States.EMERGENCY_SHUTDOWN
            Logger.warn("Generator overheated, going into Emegency shutdown")
            Logger.debug("changing state to emgency shutdown")
        return

    end


    if generator.temperature >= config.SafetyTemperature then

        if generator.state == Defines.States.RUNNING then

            generator.state = Defines.States.OVERHEATING
            Logger.warn("Generator overheating")
            Logger.debug("changing state to overheating")

        end

    end

end

local function updateTemperature(generator)

    local heating = calculateHeating(generator)

    local cooling = calculateCooling(generator)

    generator.temperature = generator.temperature + heating - cooling

end

--------------------------------------------------------------------------------




--------------------------------------------------------------------------------

function BeamGenerator.getHealth(generator)
    return generator.entity.health
end

function BeamGenerator.getHealthPercent(generator)

    if not generator.max_health then
        return 1
    end

    return generator.entity.health / generator.max_health

end

function BeamGenerator.damage(generator, amount)
    generator.entity.damage(amount, game.forces.neutral)
    Logger.debug(
    string.format(
        "Damaged Generator #%d | Temp: %.0f°C | Damage: %.5f | Health: %.1f%%",
        generator.unit_number,
        generator.temperature,
        amount,
        BeamGenerator.getHealthPercent(generator) * 100
    )
)
end

function BeamGenerator.repair(generator, amount)

    local oldHealth = generator.entity.health

    generator.entity.health = math.min(
        generator.entity.health + amount,
        generator.max_health
    )

    local repaired = generator.entity.health - oldHealth

    Logger.debug(
        string.format(
            "Generator #%d repaired %.0f health",
            generator.unit_number,
            repaired
        )
    )

end

--------------------------------------------------------------------------------

local function updateStructuralDamage(generator)
    
    local config = getConfig(generator)


    local structuralTemperature = config.SafetyTemperature + Constants.Damage.StructuralMargin


    if generator.temperature <= structuralTemperature then
        return
    end


    local updateInterval = 10 / 60 -- on_nth_tick(10) converted to seconds

    local damage = Constants.Damage.StructuralDamagePerSecond* updateInterval
     BeamGenerator.damage(generator, damage)
Logger.debug(
    string.format(
        "Damaged Generator #%d | Temp: %.0f°C | Damage: %.5f | Health: %.1f%%",
        generator.unit_number,
        generator.temperature,
        damage,
        BeamGenerator.getHealthPercent(generator) * 100
    )
)
end


--------------------------------------------------------------------------------

local function updateDebug(generator)

local condition = getCondition(generator)

if generator.last_condition ~= condition then

    Logger.warn(
        string.format(
            "Generator #%d condition changed: %s -> %s",
            generator.unit_number,
            generator.last_condition or "UNKNOWN",
            condition
        )
    )

    generator.last_condition = condition

end

end

local function updateRepairDebug(generator)

    local repairTier = Maintenance.getRepairTier(generator)

    Logger.debug(
        string.format(
            "Generator #%d | Health: %.0f%% | Repair tier: %s",
            generator.unit_number,
            (generator.entity.health / generator.max_health) * 100,
            repairTier and "AVAILABLE" or "NONE"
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

        max_health = entity.health,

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
    updateStructuralDamage(generator)
updateThermalState(generator)
    updateRepairDebug(generator)

    updateDebug(generator)

end


--------------------------------------------------------------------------------

return BeamGenerator
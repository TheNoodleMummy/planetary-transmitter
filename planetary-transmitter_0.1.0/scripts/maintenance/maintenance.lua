local Defines = require("scripts.core.defines")
local RepairRules = require("scripts.maintenance.repair_rules")
local Logger = require("scripts.core.logger")

local Maintenance = {}


function Maintenance.getHealthPercent(generator)

    return generator.entity.health / generator.max_health

end

function Maintenance.getRepairTier(generator)

    local health = Maintenance.getHealthPercent(generator)


    if health < 0.25 then
        return RepairRules.FAILED

    elseif health < 0.50 then
        return RepairRules.CRITICAL

    elseif health < 0.70 then
        return RepairRules.ADVANCED

    elseif health < 1.0 then
        return RepairRules.STRUCTURAL

    end


    return nil

end

function Maintenance.needsRepair(generator)

    return Maintenance.getRepairTier(generator) ~= nil

end

function Maintenance.getRepairMaterials(generator)

    local tier = Maintenance.getRepairTier(generator)

    if not tier then
        return nil
    end

    return tier.materials

end

function Maintenance.debug(generator)

    local health = Maintenance.getHealthPercent(generator)

    local tier = Maintenance.getRepairTier(generator)

    local materials = Maintenance.getRepairMaterials(generator)


    if not tier then

        Logger.debug(
            string.format(
                "Generator #%d | Health: %.0f%% | No repair needed",
                generator.unit_number,
                health * 100
            )
        )

        return

    end


    local materialText = "none"


    if materials then

        local list = {}

        for item, amount in pairs(materials) do
            table.insert(
                list,
                item .. " x" .. amount
            )
        end

        materialText = table.concat(list, ", ")

    end


    Logger.debug(
        string.format(
            "Generator #%d | Health: %.0f%% | Repair tier: %s | Materials: %s",
            generator.unit_number,
            health * 100,
            tier,
            materialText
        )
    )

end

return Maintenance
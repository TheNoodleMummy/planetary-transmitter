local RepairRules = require("scripts.maintenance.repair_rules")
local Defines = require("scripts.core.defines")

local Maintenance = {}


function Maintenance.getRepairTier(generator)

    local healthPercent =
        generator.entity.health / generator.max_health


    if generator.state == Defines.States.FAILED then
        return RepairRules.FAILED
    end


    if healthPercent >= 0.70 then

        return RepairRules.STRUCTURAL

    elseif healthPercent >= 0.50 then

        return RepairRules.ADVANCED

    elseif healthPercent >= 0.25 then

        return RepairRules.CRITICAL

    end


    return nil

end


return Maintenance
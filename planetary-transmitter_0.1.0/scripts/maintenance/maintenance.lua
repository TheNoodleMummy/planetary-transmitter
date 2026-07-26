local Defines = require("scripts.core.defines")
local RepairRules = require("scripts.maintenance.repair_rules")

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


-- Point 5 goes here
function Maintenance.needsRepair(generator)

    return Maintenance.getRepairTier(generator) ~= nil

end


return Maintenance
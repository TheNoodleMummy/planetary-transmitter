
local Defines = {}

Defines.Entities = {
    BeamGenerator = "pt-beam-generator",
    PowerController = "pt-power-controllerMK1",
    MaintenanceStation = "pt-maintenace-station"
}

Defines.States = {
    OFF = "off",
    STARTING = "starting",
    RUNNING = "running",
    HOT = "hot",
    CRITICAL = "critical",
    OVERHEATING = "overheating",
    EMERGENCY_SHUTDOWN = "emergency_shutdown",
    COOLDOWN = "cooldown",
    READY = "ready",
    FAILED = "failed",
}

Defines.ConditionThresholds = {

    PERFECT = 1.00,

    GOOD = 0.90,

    WORN = 0.75,

    POOR = 0.50,

    CRITICAL = 0.25,

    FAILED = 0.00

}
Defines.BeamModes = {
    OFF,
    STANDBY,
    NORMAL,
    HIGH_FLUX,
    MAINTENANCE
}

Defines.ControllerStates = {
    OFF,
    STARTING,
    RUNNING,
    FAULT
}

Defines.BeamRoles = {
    PRIMARY,
    BACKUP
}

return Defines
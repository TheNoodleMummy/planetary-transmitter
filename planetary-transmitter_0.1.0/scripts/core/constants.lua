local Defines = require("scripts.core.defines")

local Constants = {}

Constants.Debug = {
    EnableLogging = true
}

Constants.EntityTiers = {
    ["pt-beam-generator"] = "MK1"
}

Constants.Generator = {

    AmbientTemperature = 20,

    MinimumEfficiency = 0.25,

    MK1 = {
        HeatingRate = 1,
        RunningTemperature = 300,
        EfficiencyStart = 600,
        SafetyTemperature = 900,
        MaximumTemperature = 1000
    },

    MK2 = {
        HeatingRate = 1,
        RunningTemperature = 350,
        EfficiencyStart = 700,
        SafetyTemperature = 1200,
        MaximumTemperature = 1400
    },

    MK3 = {
        HeatingRate = 1,
        RunningTemperature = 400,
        EfficiencyStart = 800,
        SafetyTemperature = 1400,
        MaximumTemperature = 1600
    }
}
return Constants
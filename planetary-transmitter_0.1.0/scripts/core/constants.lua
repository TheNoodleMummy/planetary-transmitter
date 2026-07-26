local Defines = require("scripts.core.defines")

local Constants = {}

Constants.Debug = {
    EnableLogging = true
}

Constants.EntityTiers = {
    ["pt-beam-generator"] = "MK1"
}

Constants.Damage = {

    StructuralDamagePerSecond = 0.1,
    StructuralMargin = 50,
    CriticalThreshold = 0.25

}

Constants.ConditionModifiers = {
    GOOD = 1.0,
    WORN = 0.95,
    POOR = 0.80,
    CRITICAL = 0.50,
    FAILED = 0.0
}

Constants.Repair = {

    WORN = {
        amount = 0.25
    },

    POOR = {
        amount = 0.50
    },

    CRITICAL = {
        amount = 0.75
    },

    FAILED = {
        amount = 1.0
    }

}

Constants.Environment = {

    TemperatureProperty = "temperature",

    DefaultAmbientTemperature = 20,

    SurfaceDefaults = {

        nauvis = 20,
        vulcanus = 180,
        fulgora = 35,
        gleba = 45,
        aquilo = -80

    }

}

Constants.Generator = {

    MinimumEfficiency = 0.25,

    MK1 = {
        PassiveCoolingRate = 0.01,
        HeatingRate = 12,
        RunningTemperature = 300,
        EfficiencyStart = 600,
        SafetyTemperature = 900,
        MaximumTemperature = 1000
    },

    MK2 = {
        PassiveCoolingRate = 0.7,
        HeatingRate = 1,
        RunningTemperature = 350,
        EfficiencyStart = 700,
        SafetyTemperature = 1200,
        MaximumTemperature = 1400
    },

    MK3 = {
        PassiveCoolingRate = 0.9,
        HeatingRate = 1,
        RunningTemperature = 400,
        EfficiencyStart = 800,
        SafetyTemperature = 1400,
        MaximumTemperature = 1600
    }
}
return Constants
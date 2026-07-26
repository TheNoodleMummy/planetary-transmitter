local RepairRules = {

STRUCTURAL = {

    minimumHealth = 0.70,
    maximumHealth = 1.0,

    materials = {
        ["lithium-plate"] = 10
    },

    repairAmount = 0.10
},
ADVANCED = {

    minimumHealth = 0.50,
    maximumHealth = 0.70,

    materials = {
        ["superconductor"] = 5,
        ["carbon-fiber"] = 10
    },

    repairAmount = 0.20

},
CRITICAL = {

    minimumHealth = 0.25,
    maximumHealth = 0.50,

    materials = {
        ["superconductor"] = 10,
        ["carbon-fiber"] = 20
    },

    repairAmount = 0.25

},
FAILED = {

    minimumHealth = 0.0,
    maximumHealth = 0.25,

    materials = {
        ["quantum-processor"] = 1,
        ["superconductor"] = 20
    },

    repairAmount = 0.50

}
}


return RepairRules
local RepairRules = {

    STRUCTURAL = {

        material = "lithium_plate",

        minimumHealth = 0.70,

        maximumHealth = 1.0

    },


    ADVANCED = {

        materials = {
            "superconductor",
            "gleba_cloth"
        },

        minimumHealth = 0.50,

        maximumHealth = 0.70

    },
CRITICAL = {

    materials = {
        "superconductor",
        "gleba_cloth"
    },

    minimumHealth = 0.25,

    maximumHealth = 0.50

},

    FAILED = {

        materials = {
            "aquilo_computer"
        },

        minimumHealth = 0.0,

        maximumHealth = 0.25,

        failedOnly = true

    }

}

return RepairRules
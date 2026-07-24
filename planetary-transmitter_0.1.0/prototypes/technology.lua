data:extend({
    {
        type = "technology",
        name = "planetary-transmission",

        icon = "__base__/graphics/technology/logistic-system.png",
        icon_size = 256,

        prerequisites = {
            "logistic-system"
        },

        unit = {
            count = 500,
            ingredients = {
                { "automation-science-pack", 1 },
                { "logistic-science-pack", 1 },
                { "chemical-science-pack", 1 }
            },
            time = 30
        },

        effects = {
            {
                type = "unlock-recipe",
                recipe = "planetary-transmitter"
            },
            {
                type = "unlock-recipe",
                recipe = "orbital-receiver"
            }
        }
    }
})
local transmitter_recipe =
{
    type = "recipe",
    name = "planetary-transmitter",

    enabled = false,

    ingredients =
    {
        {
            type = "item",
            name = "steel-chest",
            amount = 10
        },
        {
            type = "item",
            name = "processing-unit",
            amount = 20
        }
    },

    results =
    {
        {
            type = "item",
            name = "planetary-transmitter",
            amount = 1
        }
    }
}



local receiver_recipe =
{
    type = "recipe",
    name = "orbital-receiver",

    enabled = false,

    ingredients =
    {
        {
            type = "item",
            name = "steel-chest",
            amount = 5
        },
        {
            type = "item",
            name = "processing-unit",
            amount = 10
        }
    },

    results =
    {
        {
            type = "item",
            name = "orbital-receiver",
            amount = 1
        }
    }
}



data:extend(
{
    transmitter_recipe,
    receiver_recipe
})
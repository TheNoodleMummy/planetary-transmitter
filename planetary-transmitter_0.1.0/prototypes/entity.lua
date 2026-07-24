local transmitter =
{
    type = "container",
    name = "planetary-transmitter",

    icon = "__base__/graphics/icons/steel-chest.png",
    icon_size = 64,

    flags =
    {
        "placeable-neutral",
        "placeable-player",
        "player-creation"
    },

    minable =
    {
        mining_time = 2,
        result = "planetary-transmitter"
    },

    max_health = 500,

    corpse = "steel-chest-remnants",

    collision_box =
    {
        {-0.7, -0.7},
        {0.7, 0.7}
    },

    selection_box =
    {
        {-0.9, -0.9},
        {0.9, 0.9}
    },

    inventory_size = 96,

    picture =
    {
        layers =
        {
            {
                filename =
                "__base__/graphics/entity/steel-chest/steel-chest.png",

                width = 64,
                height = 64,

                shift = {0, 0}
            }
        }
    }
}



local receiver =
    table.deepcopy(
        data.raw["container"]["steel-chest"]
    )


receiver.name =
    "orbital-receiver"

receiver.minable.result =
    "orbital-receiver"

receiver.inventory_size =
    96



data:extend(
{
    transmitter,
    receiver
})
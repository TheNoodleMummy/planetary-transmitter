local beam_generator = table.deepcopy(data.raw["assembling-machine"]["assembling-machine-2"])

beam_generator.name = "pt-beam-generator"
beam_generator.minable.result = "pt-beam-generator"

beam_generator.icon = "__base__/graphics/icons/assembling-machine-2.png"
beam_generator.icon_size = 64

beam_generator.crafting_categories = {"pt-power-controller"}
beam_generator.crafting_speed = 1

beam_generator.energy_usage = "1W"

beam_generator.energy_source =
{
    type = "void"
}

data:extend({beam_generator})
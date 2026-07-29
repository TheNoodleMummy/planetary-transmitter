local hit_effects = require("__base__.prototypes.entity.hit-effects")


----------------------------------------------------
-- Runtime:
--
-- Control logic lives in control.lua
-- This entity itself contains no intelligence.
----------------------------------------------------


data:extend({
{
    type = "assembling-machine",
    name = "pt-array-controller-mk1",

    icon = "__planetary-transmitter__/graphics/icons/array-controller-mk1.png",
    icon_size = 64,

    flags = {
        "placeable-neutral",
        "placeable-player",
        "player-creation"
    },

    minable =
    {
        mining_time = 1,
        result = "pt-array-controller-mk1"
    },

    max_health = 5000,

    corpse = "big-remnants",
    dying_explosion = "medium-explosion",

    impact_category = "metal",

    collision_box = {{-1.4,-1.4},{1.4,1.4}},
    selection_box = {{-1.5,-1.5},{1.5,1.5}},

    damaged_trigger_effect = hit_effects.entity(),

    crafting_categories = {"pt-array-controller"},

    crafting_speed = 1,

    energy_source =
    {
        type = "electric",
        usage_priority = "secondary-input"
    },

    energy_usage = "500kW",

    module_slots = 0,

    graphics_set =
    {
        animation =
        {
            layers =
            {
                {
                    filename = "__planetary-transmitter__/graphics/entity/array-controller/array-controller-mk1.png",
                    width = 192,
                    height = 192,
                    frame_count = 1,
                    line_length = 1,
                    shift = {0,0},
                    scale = 0.5
                }
            }
        }
    },

    working_sound =
    {
        sound =
        {
            filename = "__base__/sound/lab.ogg",
            volume = 0.35
        },
        idle_sound =
        {
            filename = "__base__/sound/idle1.ogg",
            volume = 0.20
        },
        apparent_volume = 1.0
    }
}
})
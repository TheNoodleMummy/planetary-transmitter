local Constants = require("scripts.core.constants")

local Environment = {}

--------------------------------------------------------------------------------
-- Private Helpers
--------------------------------------------------------------------------------

local function getSurfaceProperty(surface, property, defaultValue)

    local success, value = pcall(function()

        return surface.get_property(property)

    end)

    if success and value ~= nil then
        return value
    end

    return defaultValue

end

--------------------------------------------------------------------------------
-- Public API
--------------------------------------------------------------------------------

function Environment.getAmbientTemperature(surface)

    local fallback =
        Constants.Environment.SurfaceDefaults[string.lower(surface.name)]
        or
        Constants.Environment.DefaultAmbientTemperature

    return getSurfaceProperty(surface, Constants.Environment.TemperatureProperty, fallback)

end

--------------------------------------------------------------------------------

return Environment
local Storage = require("scripts.core.storage")
local Events = require("scripts.core.events")

script.on_init(function()
    Storage.init()
    Events.register()
end)
local Logger = require("scripts.core.logger")

local Storage = {}

function Storage.init()

    storage.generators = storage.generators or {}
    storage.controllers = storage.controllers or {}
    storage.transmitters = storage.transmitters or {}

        game.print("Storage.init() reached")
    Logger.info("Storage initialized.")

end

return Storage
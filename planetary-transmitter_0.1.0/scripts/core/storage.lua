local Logger = require("scripts.core.logger")

local Storage = {}

function Storage.init()

    storage.generators = storage.generators or {}
    storage.controllers = storage.controllers or {}

    Logger.info("Storage initialized.")

end

function Storage.generators()
    return storage.generators
end

function Storage.controllers()
    return storage.controllers
end



return Storage
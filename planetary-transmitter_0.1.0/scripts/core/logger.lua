local Constants = require("scripts.core.constants")

local Logger = {}

--------------------------------------------------------------------------------
-- Private Helpers
--------------------------------------------------------------------------------

local PREFIX = "[Planetary Transmitter]"

local function format(level, message)
    return string.format("%s[%s] %s", PREFIX, level, message)
end

local function print_to_players(message)
    if game then
        game.print(message)
    end
end

--------------------------------------------------------------------------------
-- Public API
--------------------------------------------------------------------------------

function Logger.info(message)
    local text = format("INFO", message)

    log(text)

    if game then
        print_to_players(text)
    end
end

function Logger.warn(message)
    local text = format("WARN", message)

    log(text)

    if game then
        print_to_players(text)
    end
end

function Logger.error(message)
    local text = format("ERROR", message)

    log(text)

    if game then
        print_to_players(text)
    end
end

function Logger.debug(message)

    if not Constants.Debug.EnableLogging then
        return
    end

    local text = format("DEBUG", message)

    log(text)

    if game then
        print_to_players(text)
    end
end

return Logger
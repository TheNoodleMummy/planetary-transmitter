local Constants = require("scripts.core.constants")

local Logger = {}

--------------------------------------------------------------------------------
-- Private Helpers
--------------------------------------------------------------------------------

local PREFIX = "[Planetary Transmitter]"

local function format(level, message)
    return string.format("%s[%s] %s", PREFIX, level, message)
end

local COLORS = {
    INFO = "#66ccff",
    WARN = "#ffcc33",
    ERROR = "#ff3333",
    DEBUG = "#aaaaaa"
}

local function print_to_players(level, message)

    if game then

        game.print(
            string.format(
                "[color=%s]%s[/color][%s] %s",
                COLORS[level],
                PREFIX,
                level,
                message
            )
        )

    end

end

--------------------------------------------------------------------------------
-- Public API
--------------------------------------------------------------------------------

function Logger.info(message)

    local text = format("INFO", message)

    log(text)

    print_to_players("INFO", message)

end

function Logger.error(message)

    local text = format("ERROR", message)

    log(text)

    print_to_players("ERROR", message)

end

function Logger.warn(message)

    local text = format("WARN", message)

    log(text)

    print_to_players("WARN", message)

end

function Logger.debug(message)

    if not Constants.Debug.EnableLogging then
        return
    end

    local text = format("DEBUG", message)

    log(text)

    print_to_players("DEBUG", message)

end

return Logger
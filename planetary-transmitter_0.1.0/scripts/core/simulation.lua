local Storage = require("scripts.core.storage")
local BeamGenerator = require("scripts.beam_generator.beam_generator")

local Simulation = {}

--------------------------------------------------------------------------------
-- Update
--------------------------------------------------------------------------------

function Simulation.update()

    for _, generator in pairs(Storage.generators()) do
        BeamGenerator.update(generator)
    end

end

return Simulation
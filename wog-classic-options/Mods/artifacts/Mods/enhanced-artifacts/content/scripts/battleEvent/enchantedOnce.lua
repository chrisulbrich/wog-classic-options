local Base = require("battleEvent/enchanted")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

--- WoG option 71 (script71, function 7035): the artifact spells are cast once when the
--- battle starts, on the stacks present at that moment, for 50 rounds. Dispel removes them
--- for good. The core "enchanted" script re-applies its spell every round instead, so this
--- script keeps its battle start handler and drops the round start one.
---
--- Parameters are the same as those of the core "enchanted" script.

function Script:onRoundStart(server, battle, unit, other)
end

return Script

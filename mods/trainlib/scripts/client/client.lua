--------------------------------------------------------------------------------
-- Trainlib Client
--
-- The Trainlib Client is loaded by third party mods and acts as the primary
-- interface point for interacting with the Trainlib API.
--------------------------------------------------------------------------------

local types = require("types")

---@class trainlib.Client
local lib = {}

---@return trainlib.Error
function lib.Error()
	return {
		code = types.ErrorCode.UNKNOWN,
		readable = { "trainlib-errors.unknown" },
	}
end

return lib

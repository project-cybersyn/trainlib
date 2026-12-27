--------------------------------------------------------------------------------
-- Public types and enums.
--------------------------------------------------------------------------------

local lib = {}

---Error codes used by the Trainlib API.
---@enum trainlib.ErrorCode
local ErrorCode = {
	"UNKNOWN",
	"UNIMPLEMENTED",
	"INVALID_ARGUMENT",
	["UNKNOWN"] = 0,
	["UNIMPLEMENTED"] = 1,
	["INVALID_ARGUMENT"] = 2,
}

lib.ErrorCode = ErrorCode

---Common error structure returned by Trainlib API.
---@class trainlib.Error
---@field code trainlib.ErrorCode
---@field readable LocalisedString

return lib

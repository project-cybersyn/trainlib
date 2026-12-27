--------------------------------------------------------------------------------
-- Trainlib Client
--
-- The Trainlib Client is loaded by third party mods and acts as the primary
-- interface point for interacting with the Trainlib API.
--------------------------------------------------------------------------------

local types = require("__trainlib__.scripts.client.types")

local ErrorCode = types.ErrorCode

---@class trainlib.Client
local lib = {}

lib.types = types

---@param train LuaTrain The train to route.
---@param destination LuaEntity A `train-stop` entity to route to.
---@param wait_conditions WaitCondition[] A list of wait conditions to apply to the train at the destination. These wait conditions apply only to the final destination stop.
---@param user_data Any? Arbitrary user data to associate with this routing request ticket. Must be serializable, as it will be placed in `storage`. It is recommended to use a primitive or small object, as this will be attached to every event associated with this ticket.
---@return trainlib.Error? err If routing fails synchronously, returns an error object.
---@return trainlib.Id? ticket_id The ID of the routing ticket if routing is successfully initiated.
function lib.route_to_target_stop(
	train,
	destination,
	wait_conditions,
	user_data
)
	return {
		code = ErrorCode.UNIMPLEMENTED,
		readable = { "trainlib-errors.unimplemented" },
	}
end

---Cancels an ongoing routing request.
---@param ticket_id trainlib.Id The ID of the routing ticket to cancel.
---@return trainlib.Error? err If cancellation fails synchronously, returns an error object.
function lib.cancel_route(ticket_id)
	return {
		code = ErrorCode.UNIMPLEMENTED,
		readable = { "trainlib-errors.unimplemented" },
	}
end

return lib

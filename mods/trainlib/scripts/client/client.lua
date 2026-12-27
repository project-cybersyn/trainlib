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

---@class trainlib.ExtendedRouteOptions
---@field general_timeout_ticks uint64? The maximum number of ticks to wait from the creation of the request until it is force-failed regardless of circumstances.
---@field state_timeout_ticks uint64? The maximum number of ticks, from state entry to state exit, that a train can be in a bad Factorio state (`no_path` or `destination_full`) before the routing request is force-failed.
---@field callback trainlib.RemoteCallbackSpec? If given, any time the routing ticket raises an event, this callback will be invoked synchronously with the event. This is in addition to firing events from the `event_map`

---Routes a train to a specific target stop given by the target `train-stop` entity. The train may pass through arbitrary intermediate stops or portals before reaching the final destination. When it reaches the final destination stop, the specified wait conditions will be applied.
---
---A ticket ID is returned if trainlib thinks routing can proceed. This object and the associated events may be used to track the progress and status of the routing request.
---
---If trainlib is able to synchronously determine that routing cannot proceed, an error object will be returned instead of a ticket ID.
---@param train LuaTrain The train to route.
---@param destination LuaEntity A `train-stop` entity to route to.
---@param wait_conditions WaitCondition[] A list of wait conditions to apply to the train at the destination. These wait conditions apply only to the final destination stop.
---@param event_map? table<trainlib.EventName, string> A mapping from Trainlib event names to names of Factorio custom event prototypes, which will be raised when the corresponding Trainlib event occurs. This allows the caller to specify which custom events should be fired for each trainlib event.
---@param user_data Any? Arbitrary user data to associate with this routing request ticket. Must be serializable, as it will be placed in `storage`. It is recommended to use a primitive or a small non-LuaObject table, as this will be attached to every event associated with this ticket.
---@param options? trainlib.ExtendedRouteOptions Additional routing options to customize the behavior of the routing request.
---@return trainlib.Error? err If routing fails synchronously, returns an error object.
---@return trainlib.Id? ticket_id The ID of the routing ticket if routing is successfully initiated.
function lib.route_to_target_stop(
	train,
	destination,
	wait_conditions,
	event_map,
	user_data,
	options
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

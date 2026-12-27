--------------------------------------------------------------------------------
-- Public types and enums.
--------------------------------------------------------------------------------

local lib = {}

---Specifies the name of a remote interface and the callback function within that interface. Trainlib uses this to call back into your mod in certain situations.
---@alias trainlib.RemoteCallbackSpec [string, string]

---Error codes used by the Trainlib API.
---@enum trainlib.ErrorCode
local ErrorCode = {
	"UNKNOWN",
	"UNIMPLEMENTED",
	"INVALID_ARGUMENT",
	"VEHICLE_BUSY",
	"VEHICLE_INVALID",
	"DESTINATION_INVALID",
	"TICKET_INVALID",
	"DESTINATION_FULL",
	["UNKNOWN"] = 0,
	["UNIMPLEMENTED"] = 1,
	["INVALID_ARGUMENT"] = 2,
	["VEHICLE_BUSY"] = 3,
	["VEHICLE_INVALID"] = 4,
	["DESTINATION_INVALID"] = 5,
	["TICKET_INVALID"] = 6,
	["DESTINATION_FULL"] = 7,
}
lib.ErrorCode = ErrorCode

---Common error structure returned by Trainlib API.
---@class trainlib.Error
---@field code trainlib.ErrorCode
---@field readable LocalisedString

---A unique identifier for a particular type of Trainlib object.
---@alias trainlib.Id int64

---Types of routing tickets.
---@enum trainlib.TicketType
local TicketType = {
	"TO_TARGET_STOP",
	["TO_TARGET_STOP"] = 0,
}
lib.TicketType = TicketType

---Ticket for a routing request.
---@class trainlib.Ticket
---@field id trainlib.Id The unique identifier for this ticket.
---@field type trainlib.TicketType The type of this ticket.
---@field created_at MapTick The game tick when this ticket was created.
---@field user_data Any? Arbitrary user data associated with this ticket.
---@field initial_luatrain_id uint32 The ID of the initial LuaTrain associated with this ticket.
---@field luatrain_id uint32 The ID of the current LuaTrain associated with this ticket. May differ from the initial LuaTrain ID if e.g. the train has gone through a portal.

--------------------------------------------------------------------------------
-- EVENT DATA TYPES
--------------------------------------------------------------------------------

---@alias trainlib.EventName "on_ticket_created"|"on_ticket_completed"

---Event fired when a routing ticket is created. Does not fire if the ticket fails synchronously at creation time.
---@class trainlib.EventData.on_ticket_created: EventData
---@field ticket_id trainlib.Id The ID of the ticket that was created.
---@field user_data Any? Arbitrary user data associated with the ticket.

---Event fired when a routing ticket is completed, whether successful or not.
---@class trainlib.EventData.on_ticket_completed: EventData
---@field ticket_id trainlib.Id The ID of the ticket that was completed.
---@field success boolean Indicates whether the routing ticket was successfully completed.
---@field user_data Any? Arbitrary user data associated with the ticket.

return lib

---@class (exact) trainlib.Storage
---@field tickets table<trainlib.Id, trainlib.Ticket> A mapping from ticket IDs to their corresponding ticket data.
---@field luatrain_id_to_ticket_id table<uint64, trainlib.Id> A mapping from LuaTrain IDs to their corresponding routing ticket IDs.

---@type trainlib.Storage
storage = storage --[[@as trainlib.Storage]]

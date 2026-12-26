--------------------------------------------------------------------------------
-- PLAYER STATE MANAGEMENT
--------------------------------------------------------------------------------

local class = require("lib.core.class").class
local pstate_lib = require("lib.core.player-state")

---@class (partial) PlayerState: Core.PlayerStateClass
---@field lua_player LuaPlayer The associated Lua player object.
local PlayerState = class("PlayerState")

function PlayerState:new(player)
	local obj = setmetatable({}, self)
	obj.lua_player = player
	return obj
end

function PlayerState:destroy()
	-- Cleanup logic for player state goes here.
end

pstate_lib.bootstrap_player_state(PlayerState)

--------------------------------------------------------------------------------
-- CONTROL PHASE
--------------------------------------------------------------------------------

-- Logging system bootstrap
local strace = require("lib.core.strace")
strace.set_handler(strace.standard_log_handler)

-- Relm bootstrap
local relm = require("lib.core.relm.relm")
local event = require("lib.core.event")
relm.bootstrap_with_core_events(event)

require("scripts.types")

require("scripts.player-state")

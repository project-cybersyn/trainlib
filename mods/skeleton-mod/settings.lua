--------------------------------------------------------------------------------
-- SETTINGS PHASE
--------------------------------------------------------------------------------

data:extend({
	{
		type = "string-setting",
		name = "skeleton-mod-setting-log-level",
		order = "a",
		setting_type = "runtime-global",
		default_value = "NONE",
		allowed_values = { "NONE", "WARN", "INFO", "DEBUG", "TRACE" },
	},
})

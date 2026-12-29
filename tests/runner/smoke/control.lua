script.on_init(function()
	assert(script.active_mods["trainlib"], "trainlib was not loaded")
	script.finish_test(true)
end)

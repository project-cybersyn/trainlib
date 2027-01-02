
---@diagnostic disable-next-line: unresolved-require
local test_runner = require("__funit__.test_runner")
test_runner.register("funit")
test_runner.report("my-mod")
test_runner.test("passing", function()
  test_runner.assert(1==1, "Hopefully this is true")
end)

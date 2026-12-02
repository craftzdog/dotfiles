-- Open the focused pane's directory in Finder on prefix+o.

local focused_pane = require("focused_pane")

rex.action{
  name  = "open_directory",
  title = "Open Pane Directory in Finder",
  run   = function(ctx, args)
    local directory = focused_pane.directory(ctx.block_id)
    if directory == nil then error("the pane has no working directory", 0) end
    local result = rex.exec{ "open", directory }
    if not result.ok then error("open " .. directory .. " failed: " .. result.stderr, 0) end
  end,
}

rex.bind("ctrl+t>o", "open_directory")

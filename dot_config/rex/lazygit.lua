-- lazygit in a floating pane on prefix+g, opened in the focused pane's directory.

local floating_pane = require("floating_pane")
local focused_pane = require("focused_pane")

rex.action{
  name  = "lazygit_popup",
  title = "Open lazygit in a Floating Pane",
  run   = function(ctx, args)
    floating_pane.run(ctx, "lazygit", focused_pane.directory(ctx.block_id))
  end,
}

rex.bind("ctrl+t>g", "lazygit_popup")

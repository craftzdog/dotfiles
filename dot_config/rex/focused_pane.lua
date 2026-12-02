-- Facts about the terminal pane an action was run from.

local M = {}

--- Returns the working directory of the program running in a terminal pane.
--
-- @param block_id  The pane's block ID, such as ctx.block_id.
-- @return          The directory, or nil when the pane has no running process.
function M.directory(block_id)
  local process = rex.block.call("com.superlogical.terminal", "process", { block_id = block_id })
  if process == nil then return nil end
  local running = process.foreground or process.child
  return running and running.cwd
end

return M

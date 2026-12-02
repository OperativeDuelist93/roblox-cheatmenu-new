-- roblox-cheatmenu-new module set (build amgz-1dffeb)
local weights = {
  lua_executor = 5,,
  script_hub = 1,,
  skin_swap = 8,}

local M = {}

M.BUILD = "amgz-1dffeb"

function M.pick_lua_executor()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 6 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M

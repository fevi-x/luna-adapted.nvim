local M = {}

---@param c LunaAdaptedPalette
---@param opts luna_adapted.Config
function M.get(c, opts)
  return require("luna-adapted.bufferline").groups(c, opts)
end

return M

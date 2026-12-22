local M = {}

---@param c LunaAdaptedPalette
---@param opts? luna_adapted.Config
function M.highlights(c, opts)
  opts = opts or {}
  local tab_bg = opts.transparent and "NONE" or c.bg
  local active_bg = c.bg_alt
  local sep_fg = c.bg

  return {
    fill = { fg = c.comment, bg = tab_bg },
    trunc_marker = { fg = c.comment, bg = tab_bg },
    offset_separator = { fg = c.bg_alt, bg = tab_bg },
    group_separator = { fg = c.comment, bg = tab_bg },
    group_label = { fg = c.bg, bg = c.comment },

    background = { fg = c.comment, bg = tab_bg },
    buffer = { fg = c.comment, bg = tab_bg },
    buffer_visible = { fg = c.grey_light, bg = tab_bg },
    buffer_selected = { fg = c.fg, bg = active_bg, bold = true, italic = false },

    tab = { fg = c.comment, bg = tab_bg },
    tab_selected = { fg = c.fg, bg = active_bg, bold = true },
    tab_close = { fg = c.comment, bg = tab_bg },
    tab_separator = { fg = sep_fg, bg = tab_bg },
    tab_separator_selected = { fg = sep_fg, bg = active_bg },

    close_button = { fg = c.comment, bg = tab_bg },
    close_button_visible = { fg = c.grey_light, bg = tab_bg },
    close_button_selected = { fg = c.fg, bg = active_bg },

    separator = { fg = sep_fg, bg = tab_bg },
    separator_visible = { fg = sep_fg, bg = tab_bg },
    separator_selected = { fg = sep_fg, bg = active_bg },

    indicator_visible = { fg = sep_fg, bg = tab_bg },
    indicator_selected = { fg = active_bg, bg = active_bg },

    numbers = { fg = c.comment, bg = tab_bg },
    numbers_visible = { fg = c.grey_light, bg = tab_bg },
    numbers_selected = { fg = c.fg, bg = active_bg, bold = true, italic = false },

    duplicate = { fg = c.comment, bg = tab_bg, italic = true },
    duplicate_visible = { fg = c.comment, bg = tab_bg, italic = true },
    duplicate_selected = { fg = c.grey_light, bg = active_bg, italic = true },

    modified = { fg = c.string, bg = tab_bg },
    modified_visible = { fg = c.string, bg = tab_bg },
    modified_selected = { fg = c.string, bg = active_bg },

    pick = { fg = c.error, bg = tab_bg, bold = true, italic = false },
    pick_visible = { fg = c.error, bg = tab_bg, bold = true, italic = false },
    pick_selected = { fg = c.error, bg = active_bg, bold = true, italic = false },

    diagnostic = { fg = c.comment, bg = tab_bg },
    diagnostic_visible = { fg = c.comment, bg = tab_bg },
    diagnostic_selected = { fg = c.grey_light, bg = active_bg, bold = true, italic = false },

    error = { fg = c.comment, bg = tab_bg },
    error_visible = { fg = c.grey_light, bg = tab_bg },
    error_selected = { fg = c.error, bg = active_bg, bold = true, italic = false },
    error_diagnostic = { fg = c.error, bg = tab_bg },
    error_diagnostic_visible = { fg = c.error, bg = tab_bg },
    error_diagnostic_selected = { fg = c.error, bg = active_bg, bold = true, italic = false },

    warning = { fg = c.comment, bg = tab_bg },
    warning_visible = { fg = c.grey_light, bg = tab_bg },
    warning_selected = { fg = c.warning, bg = active_bg, bold = true, italic = false },
    warning_diagnostic = { fg = c.warning, bg = tab_bg },
    warning_diagnostic_visible = { fg = c.warning, bg = tab_bg },
    warning_diagnostic_selected = { fg = c.warning, bg = active_bg, bold = true, italic = false },

    info = { fg = c.comment, bg = tab_bg },
    info_visible = { fg = c.grey_light, bg = tab_bg },
    info_selected = { fg = c.info, bg = active_bg, bold = true, italic = false },
    info_diagnostic = { fg = c.info, bg = tab_bg },
    info_diagnostic_visible = { fg = c.info, bg = tab_bg },
    info_diagnostic_selected = { fg = c.info, bg = active_bg, bold = true, italic = false },

    hint = { fg = c.comment, bg = tab_bg },
    hint_visible = { fg = c.grey_light, bg = tab_bg },
    hint_selected = { fg = c.hint, bg = active_bg, bold = true, italic = false },
    hint_diagnostic = { fg = c.hint, bg = tab_bg },
    hint_diagnostic_visible = { fg = c.hint, bg = tab_bg },
    hint_diagnostic_selected = { fg = c.hint, bg = active_bg, bold = true, italic = false },
  }
end

---@param c LunaAdaptedPalette
---@param opts? luna_adapted.Config
function M.groups(c, opts)
  local ret = {}
  for name, hl in pairs(M.highlights(c, opts)) do
    local group = "BufferLine" .. name:gsub("_(.)", string.upper):gsub("^%l", string.upper)
    ret[group] = hl
  end
  return ret
end

--- Return a function for bufferline.nvim's `highlights` option.
--- Recomputes colors on every ColorScheme event so dark/light switching and
--- icon backgrounds stay in sync with luna-adapted.
---@param overrides? table<string, table>
function M.get(overrides)
  return function()
    if vim.g.colors_name and vim.g.colors_name ~= "luna-adapted" then
      return {}
    end
    local theme = require("luna-adapted")
    local config = require("luna-adapted.config")
    local opts = config.opts or config.defaults
    local c = theme.colors or require("luna-adapted.palette").get(vim.o.background, opts)
    local hls = M.highlights(c, opts)
    if overrides then
      hls = vim.tbl_deep_extend("force", hls, overrides)
    end
    return hls
  end
end

return M

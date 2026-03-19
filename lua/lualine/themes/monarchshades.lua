local palette_mod = require("monarchshades.palette")

local variant = (vim.o.background == "light") and "dawn" or "dusk"
local c = palette_mod.get(variant)

return {
  normal = {
    a = { fg = c.bg, bg = c.kwd, gui = "bold" },
    b = { fg = c.textPrimary, bg = c.border },
    c = { fg = c.textSecondary, bg = c.surface },
  },
  insert = {
    a = { fg = c.bg, bg = c.opr, gui = "bold" },
  },
  visual = {
    a = { fg = c.bg, bg = c.typ, gui = "bold" },
  },
  replace = {
    a = { fg = c.bg, bg = c.fnc, gui = "bold" },
  },
  inactive = {
    a = { fg = c.textMuted, bg = c.bg },
    b = { fg = c.textMuted, bg = c.bg },
    c = { fg = c.textMuted, bg = c.bg },
  },
}

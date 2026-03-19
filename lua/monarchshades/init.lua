local M = {}

M.config = {
  overrides = {},
}

function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
end

function M.load(variant)
  variant = variant or "dusk"

  local is_transparent = false
  if variant:match("transparent$") then
    is_transparent = true
    variant = variant:gsub("-transparent$", "")
  end

  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end

  vim.o.background = (variant == "dawn") and "light" or "dark"
  vim.opt.termguicolors = true
  vim.g.colors_name = "MonarchShades-" .. variant .. (is_transparent and "-transparent" or "")

  local palette = require("monarchshades.palette").get(variant, is_transparent)

  require("monarchshades.groups")(palette, M.config.overrides)
end

return M

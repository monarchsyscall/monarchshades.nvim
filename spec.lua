return {
  "monarchsyscall/monarchshades.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    overrides = {},
  },
  config = function(_, opts)
    require("monarchshades").setup(opts)
  end,
}

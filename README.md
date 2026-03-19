<div align=center>

# monarchshades.nvim

A Neovim colorscheme designed with a strict semantic hierarchy to eliminate visual noise. MonarchShades avoids the conventional multi-colored approach in favor of analogous cohesion, utilizing a dedicated purple, red, and teal mapping system.

This is port of [MonarchShades](https://codeberg.org/monarchsyscall/monarchshades)

</div>


> [!NOTE]  
> [GitHub](https://github.com/monarchsyscall/monarchshades.nvim) is a Stable release mirror. Real development happen on [Codeberg](https://codeberg.org/monarchsyscall/monarchshades).

## Design Philosophy

The colorscheme applies colors based on code function rather than arbitrary syntax tokenization:

*   **Structure (Purple):** Keywords, types, and declarations.
*   **Execution (Red):** Functions, macros, exceptions, and system built-ins.
*   **Logic (Teal):** Operators, booleans, and control flow variables.
*   **Data (Gold/Pink):** Strings, numbers, and literals.
*   **Muted (Gray):** Comments, UI borders, and line numbers.

## Variants

The plugin provides two distinct variants, designed for different lighting environments while maintaining the exact same semantic hierarchy:

*   **MonarchShades-Dusk:** High-contrast dark theme on a deep aubergine background.
*   **MonarchShades-Dawn:** Low-fatigue light theme on a warm, peachy sepia background.
*   **MonarchShades-transparent:** Transparent variant of the dark theme.

<pre>

monarchshades-dawn
<img src="https://codeberg.org/monarchsyscall/monarchshades.nvim/raw/branch/main/preview/monarchshades-dawn.png" alt="MonarchShades-Dawn">

monarchshades-dusk
<img src="https://codeberg.org/monarchsyscall/monarchshades.nvim/raw/branch/main/preview/monarchshades-dusk.png" alt="MonarchShades-Dusk">

</pre>

## Installation

Using `lazy.nvim`:

```lua
{
    "monarchsyscall/monarchshades.nvim",
    url = "https://codeberg.org/monarchsyscall/monarchshades.nvim",
    lazy = false,
    priority = 1000,
    config = function()
        -- Load the dark variant
        vim.cmd.colorscheme("monarhdawn")
        
        -- Or load the transparent variant
        -- vim.cmd.colorscheme("monarchshades-transparent")

        -- Or load the light variant
        -- vim.cmd.colorscheme("monarchdawn")
    end
}
```

## Configuration

The colorscheme works out of the box, but can be customized by calling the `setup` function before setting the colorscheme.

```lua
require("monarchshades").setup({
    -- Override specific highlight groups
    overrides = {
        Comment = { italic = false },
        TelescopeBorder = { fg = "#6E6A86" },
    }
})

vim.cmd.colorscheme("MonarchShades-Dusk")
```

For a transparent variant, use the dedicated entry point:
*   `vim.cmd.colorscheme("MonarchShades-transparent")`

## Integrations

MonarchShades includes native support and highlight groups for:

*   Tree-sitter
*   Neovim LSP (Semantic Tokens & Diagnostics)
*   Lualine
*   Telescope
*   Nvim-Tree
*   Nvim-cmp
*   GitSigns

To use the included Lualine theme, configure your Lualine setup as follows:

```lua
require('lualine').setup({
    options = {
        theme = 'monarchshades'
    }
})
```

## License

This project is licensed under the Apache License, Version 2.0. See the LICENSE file for details.

## Special thanks

This codebase is inspired/forked from [samharju/synthweave.nvim](https://github.com/samharju/synthweave.nvim.git) special thanks to him.

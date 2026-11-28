-- lua/plugins/ui.lua
-- A file can return several plugins: just return a list of specs.
return {
  { "nvim-tree/nvim-web-devicons", lazy = true }, -- icons, needs a Nerd Font

  {
    "nvim-lualine/lualine.nvim",
    opts = { options = { theme = "tokyonight" } },
  },

  {
    "folke/which-key.nvim",  -- press <leader> and wait to see available keys
    event = "VeryLazy",
    opts = {},
  },
}
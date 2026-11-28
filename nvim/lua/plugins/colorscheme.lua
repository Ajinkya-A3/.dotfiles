-- lua/plugins/colorscheme.lua
return {
  "folke/tokyonight.nvim",
  priority = 1000, -- load before other plugins
  config = function()
    vim.cmd.colorscheme("tokyonight-night")
  end,
}
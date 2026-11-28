-- lua/plugins/editor.lua
-- Small quality-of-life plugins grouped together.
return {
  {
    "nvim-tree/nvim-tree.lua",
    cmd = "NvimTreeToggle",
    keys = { { "<leader>n", "<cmd>NvimTreeToggle<CR>", desc = "File explorer" } },
    opts = {},
  },

  { "lewis6991/gitsigns.nvim", event = "BufReadPre", opts = {} },

  { "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },
}
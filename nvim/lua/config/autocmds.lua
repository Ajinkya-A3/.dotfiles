-- lua/config/autocmds.lua
-- Things that happen automatically on events.

local autocmd = vim.api.nvim_create_autocmd

-- Briefly highlight text after yanking
autocmd("TextYankPost", {
  callback = function() vim.hl.on_yank({ timeout = 200 }) end,
})

-- Show diagnostic messages at the end of the line
vim.diagnostic.config({ virtual_text = true })

-- Nomad: validate the current job file with <leader>nv
-- (only active in buffers with filetype hcl.nomad)
autocmd("FileType", {
  pattern = "hcl.nomad",
  callback = function(ev)
    vim.keymap.set("n", "<leader>nv", "<cmd>w | !nomad job validate %<CR>",
      { buffer = ev.buf, desc = "Nomad: validate job" })
  end,
})
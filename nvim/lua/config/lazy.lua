-- lua/config/lazy.lua
-- Installs lazy.nvim on first run, then loads every file in lua/plugins/.

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- Step 1: clone lazy.nvim if it isn't there yet
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath,
  })
end

-- Step 2: put it on the runtime path so require("lazy") works
vim.opt.rtp:prepend(lazypath)

-- Step 3: start it. `import = "plugins"` means: read every lua/plugins/*.lua file
require("lazy").setup({
  spec = { { import = "plugins" } },
  install = { colorscheme = { "tokyonight" } }, -- theme used during first install
  checker = { enabled = true, notify = false }, -- check for updates silently
  change_detection = { notify = false },        -- reload quietly when you edit config
})
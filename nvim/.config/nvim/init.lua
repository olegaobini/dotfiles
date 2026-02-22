-- Basic sane defaults
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.opt.cursorline = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- Monokai theme
  {
    "tanvirtin/monokai.nvim",
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("monokai")
    end,
  },
})

-- allow ctrl - c for copy
-vim.keymap.set("v", "<C-c>", '"+y', { silent = true })

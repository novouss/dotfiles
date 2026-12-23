-- Indentation standards
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Enables line numbers
vim.opt.number = true

-- Enables relative line numbers
vim.opt.relativenumber = true

-- Enables status columns
vim.opt.statuscolumn = "%s%=%{v:relnum?v:relnum:v:lnum} "
vim.opt.relativenumber = true
vim.opt.number = true

-- Enables cursor line
vim.opt.cursorline = true

-- Enables Spell Checker
vim.opt.spell = true

-- Disables Wrapping
vim.wo.wrap = false

-- Enables copying and pasting outside of neovim

vim.g.clipboard = {
  name = "osc52",
  copy = {
    ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
    ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
  },
  paste = {
    ["+"] = require("vim.ui.clipboard.osc52").paste("+"),
    ["*"] = require("vim.ui.clipboard.osc52").paste("*"),
  },
  cache_enabled = true,
}

vim.opt.clipboard = "unnamedplus"

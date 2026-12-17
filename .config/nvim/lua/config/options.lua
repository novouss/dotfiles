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
vim.opt.statuscolumn = "%s%{v:lnum}"

-- Enables cursor line
vim.opt.cursorline = true

-- Enables Spell Checker
vim.opt.spell = true

-- Disables Wrapping
vim.wo.wrap = false

-- Enables copying and pasting outside of neovim
-- vim.api.nvim_set_option("clipboard", "unnamedplus")

vim.g.clipboard = {
  name = "termux",
  copy = { 
    ["+"] = { "/data/data/com.termux/files/usr/bin/termux-clipboard-set" },
    ["*"] = { "/data/data/com.termux/files/usr/bin/termux-clipboard-set" },
  },
  paste = { 
    ["+"] = { "/data/data/com.termux/files/usr/bin/termux-clipboard-get" },
    ["*"] = { "/data/data/com.termux/files/usr/bin/termux-clipboard-get" },
  },
  cache_enabled = true,
}

vim.opt.clipboard = "unnamedplus"


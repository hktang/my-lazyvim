-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.g.autoformat = true
vim.g.nvim_treesitter_prefer_compiler = true

-- Copy to macOS clipboard over SSH using OSC 52
vim.g.clipboard = "osc52"

-- Disable Neovim mouse handling so Ghostty handles selections
-- vim.opt.mouse = ""

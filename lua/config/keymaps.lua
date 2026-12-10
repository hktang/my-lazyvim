-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- DAP: Load on first use
vim.keymap.set("n", "<leader>db", function()
  require("lazy").load({ plugins = { "nvim-dap", "nvim-dap-ui" } })
  vim.cmd("DapToggleBreakpoint")
end, { noremap = true, silent = true, desc = "DAP Toggle Breakpoint" })

vim.keymap.set("n", "<leader>dc", function()
  require("lazy").load({ plugins = { "nvim-dap", "nvim-dap-ui" } })
  vim.cmd("DapContinue")
end, { noremap = true, silent = true, desc = "DAP Continue" })

vim.keymap.set("n", "<leader>di", function()
  require("lazy").load({ plugins = { "nvim-dap", "nvim-dap-ui" } })
  vim.cmd("DapStepInto")
end, { noremap = true, silent = true, desc = "DAP Step Into" })

vim.keymap.set("n", "<leader>do", function()
  require("lazy").load({ plugins = { "nvim-dap", "nvim-dap-ui" } })
  vim.cmd("DapStepOver")
end, { noremap = true, silent = true, desc = "DAP Step Over" })


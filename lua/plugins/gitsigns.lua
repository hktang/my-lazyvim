return {
  "lewis6991/gitsigns.nvim",
  keys = {
    {
      "<leader>ghc",
      function()
        local gs = require("gitsigns")
        gs.diffthis()
        vim.defer_fn(function()
          -- Switch to the gitsigns index buffer and diff it against HEAD
          for _, win in ipairs(vim.api.nvim_list_wins()) do
            local buf = vim.api.nvim_win_get_buf(win)
            if vim.api.nvim_buf_get_name(buf):match("^gitsigns://") then
              vim.api.nvim_set_current_win(win)
              gs.diffthis("~")
              break
            end
          end
        end, 50)
      end,
      desc = "Diff Staged vs HEAD",
    },
  },
}

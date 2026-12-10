-- PHP step debugging with Xdebug in DDEV, through LazyVim's DAP extra.
--
-- Use:
--   1. In the project: `ddev xdebug on` (no restart; `ddev xdebug status`).
--   2. <leader>db (:DapToggleBreakpoint) sets a breakpoint.
--      <leader>dc (:DapContinue) starts listening on port 9003.
--   3. Load the page in the browser, or run `ddev drush` or
--      `ddev composer test-modules`. Xdebug connects for CLI PHP too.
--   4. Step: <leader>di into, <leader>dO over, <leader>do out,
--      <leader>dt stop. <leader>dw shows the value under the cursor,
--      <leader>du opens the DAP UI (watches, stack trace).
--   5. `ddev xdebug off` when done. Xdebug slows every PHP request.
--
-- Troubleshooting:
--   - "No debugger attached": :DapContinue must be listening first.
--   - PHP runs but breakpoints never hit: the file must be under the
--     project root, which DDEV mounts at /var/www/html (pathMappings below).
--     Neovim's working directory must be the project root.
--   - "Connection refused" in the Xdebug log: see the comments in the
--     project's .ddev/config.local.yaml.
--   - Settings in the container: ddev exec php -r 'print_r(ini_get_all("xdebug"));'
--
-- This file is global. A project can override it in .nvim/settings.json.
return {
  {
    "mfussenegger/nvim-dap",
    -- Load nvim-dap when you type one of these commands, too. LazyVim's DAP
    -- extra otherwise loads it only on its <leader>d key maps.
    cmd = { "DapToggleBreakpoint", "DapContinue", "DapStepInto", "DapStepOver", "DapStepOut", "DapTerminate" },
  },
  {
    -- LazyVim's DAP extra sets up the Mason debug adapters through
    -- mason-nvim-dap, including php-debug-adapter. This handler replaces the
    -- default PHP configuration, which has no DDEV path mapping.
    "jay-babu/mason-nvim-dap.nvim",
    opts = {
      handlers = {
        php = function(config)
          config.configurations = {
            {
              type = "php",
              request = "launch",
              name = "Listen for Xdebug (DDEV)",
              port = 9003,
              -- DDEV: Maps Docker /var/www/html to your local project root
              pathMappings = {
                ["/var/www/html"] = "${workspaceFolder}",
              },
            },
          }
          require("mason-nvim-dap").default_setup(config)
        end,
      },
    },
  },
}

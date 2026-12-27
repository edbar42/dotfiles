local has_inline_values = vim.fn.has("nvim-0.12") == 1

return {
  { "rcarriga/nvim-dap-ui", enabled = false },
  { "theHamsta/nvim-dap-virtual-text", enabled = not has_inline_values },
  {
    "mfussenegger/nvim-dap",
    dependencies = { "igorlfs/nvim-dap-view" },
  },
  {
    "igorlfs/nvim-dap-view",
    version = "^1.3.0",
    lazy = true,
    main = "dap-view",
    cmd = { "DapViewOpen", "DapViewToggle", "DapViewHover" },
    keys = {
      { "<leader>du", "<cmd>DapViewToggle!<cr>", desc = "Toggle Debug Panel" },
      {
        "<leader>de",
        function()
          require("dap-view").hover(nil, true)
        end,
        mode = { "n", "x" },
        desc = "Evaluate Expression",
      },
    },
    opts = {
      auto_toggle = true,
      winbar = {
        sections = { "scopes", "threads", "watches", "breakpoints", "repl", "console" },
        default_section = "scopes",
        controls = { enabled = true },
      },
      virtual_text = { enabled = has_inline_values },
    },
  },
}

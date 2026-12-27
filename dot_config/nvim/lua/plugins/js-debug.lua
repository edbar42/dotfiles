return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      table.insert(opts.ensure_installed, "js-debug-adapter")
    end,
  },
  {
    "mfussenegger/nvim-dap",
    opts = function()
      local dap = require("dap")
      local filetypes = { "javascript", "typescript" }

      dap.adapters["pwa-node"] = dap.adapters["pwa-node"] or {
        type = "server",
        host = "localhost",
        port = "${port}",
        executable = {
          command = "js-debug-adapter",
          args = { "${port}" },
        },
      }
      require("dap.ext.vscode").type_to_filetypes["pwa-node"] = filetypes

      for _, filetype in ipairs(filetypes) do
        dap.configurations[filetype] = dap.configurations[filetype] or {}
        table.insert(dap.configurations[filetype], {
          name = "Launch current file (Node.js)",
          type = "pwa-node",
          request = "launch",
          program = "${file}",
          cwd = "${workspaceFolder}",
          console = "integratedTerminal",
          sourceMaps = true,
          skipFiles = { "<node_internals>/**", "**/node_modules/**" },
        })
      end
    end,
  },
}

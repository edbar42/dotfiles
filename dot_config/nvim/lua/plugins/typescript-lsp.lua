return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        tsc = { enabled = false },
        ts_ls = {},
      },
    },
  },
}

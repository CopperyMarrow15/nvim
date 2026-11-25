return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      basedpyright = {
        settings = {
          basedpyright = {
            analysis = {
              typeCheckingMode = "standard", -- "off" | "basic" | "standard" | "strict" | "recommended" | "all"
            },
          },
        },
      },
    },
  },
}

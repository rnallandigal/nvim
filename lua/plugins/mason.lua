---@type LazySpec
return {
  {
    "mason-org/mason.nvim",
    opts = {
      max_concurrent_installers = 8,
    },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = {
      ensure_installed = {
        "bash-language-server",
        "clangd",
        "lua-language-server",
        "pyright",
        "ruff",
        "shfmt",
        "stylua",
        "typescript-language-server",
      },
    },
  },
}

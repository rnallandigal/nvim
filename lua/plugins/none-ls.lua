---@type LazySpec
return {
  "nvimtools/none-ls.nvim",
  opts = function(_, opts)
    local null_ls = require("null-ls")
    opts.sources = opts.sources or {}
    table.insert(opts.sources, {
      name = "stylish-haskell",
      method = null_ls.methods.FORMATTING,
      filetypes = { "haskell" },
      generator = null_ls.formatter({
        command = "stylish-haskell",
        to_stdin = true,
        cwd = function(params)
          return vim.fs.dirname(params.bufname)
        end,
      }),
    })
  end,
}

return {
  "smart-splits-nvim/smart-splits.nvim",
  lazy = not vim.env.TMUX,
  dependencies = {
    { "smart-splits-nvim/backend-tmux", main = "smart-splits-backend-tmux" },
  },
  opts = function(_, opts)
    if vim.env.TMUX then opts.mux = { backend = "smart-splits-backend-tmux" } end
  end,
}

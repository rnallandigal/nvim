---@type LazySpec
return {
  "nvim-telescope/telescope.nvim",
  cmd = "Telescope",
  opts = function(_, opts)
    opts.defaults = opts.defaults or {}
    opts.defaults.mappings = opts.defaults.mappings or {}
    opts.defaults.mappings.i = opts.defaults.mappings.i or {}
    opts.defaults.mappings.i["<ESC>"] = require("telescope.actions").close
  end,
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  specs = {
    {
      "AstroNvim/astrocore",
      opts = function(_, opts)
        local maps = opts.mappings
        maps.n["<C-d>"] = {
          function()
            require("telescope.builtin").buffers({ ignore_current_buffer = true, sort_mru = true })
          end,
          desc = "Find buffers",
        }
        maps.n["<C-f>"] = {
          function()
            require("telescope.builtin").find_files({
              find_command = { "rg", "--files", "--sortr", "modified" },
            })
          end,
          desc = "Find files",
        }
        maps.n["<leader>fs"] = {
          function()
            require("telescope.builtin").treesitter()
          end,
          desc = "Find treesitter symbols",
        }
        maps.n["<leader>fp"] = {
          function()
            require("telescope.builtin").builtin()
          end,
          desc = "Find telescope pickers",
        }
        maps.n["<leader>ff"] = {
          function()
            require("telescope.builtin").find_files({
              find_command = { "rg", "--files", "--hidden", "--no-ignore", "--sortr", "modified" },
            })
          end,
          desc = "Find all files",
        }

        maps.n["<Leader>fF"] = nil
        maps.n["<Leader>fb"] = nil
        maps.n["<Leader>fg"] = nil
      end,
    },
  },
}

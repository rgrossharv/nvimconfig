return {
  {
    "Julian/lean.nvim",
    event = { "BufReadPre *.lean", "BufNewFile *.lean" },

    dependencies = {
      "nvim-lua/plenary.nvim",
    },

    opts = {
      mappings = true,

      abbreviations = {
        enable = true,
        leader = "\\",
      },

      infoview = {
        autoopen = true,
        orientation = "vertical",
        width = 0.35,
      },

      progress_bars = {
        enable = true,
        character = "│",
      },

      signs = {
        enabled = true,
      },
      goal_markers = {
        unsolved = " ⚒ ",
        accomplished = " ✓ ",
      },
    },

    config = function(_, opts)
      require("lean").setup(opts)

      -- Lean rejects literal tab characters.
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "lean",
        callback = function()
          vim.opt_local.expandtab = true
          vim.opt_local.tabstop = 2
          vim.opt_local.shiftwidth = 2
          vim.opt_local.softtabstop = 2
        end,
      })

      -- Show Lean errors while you are still typing.
      vim.diagnostic.config({
        update_in_insert = true,
        virtual_text = true,
        signs = true,
        underline = true,
      })
    end,
  },
} 

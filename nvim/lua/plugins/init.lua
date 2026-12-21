return {
  -- Recria o cache de highlights (base46) a cada abertura: assim mudanças de
  -- tema/transparência no chadrc.lua valem na hora, sem precisar de :Lazy build
  {
    "nvchad/base46",
    lazy = false,
    config = function()
      require("base46").load_all_highlights()
    end,
  },

  { "stevearc/conform.nvim", opts = require "configs.conform" },
  { "neovim/nvim-lspconfig", config = function() require "configs.lspconfig" end },

  -- Treesitter: garante o parser de C/C++ (o Neovim 0.13 já traz o de C
  -- embutido, isso é só para não depender disso)
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "c", "cpp", "lua", "luadoc", "printf", "vim", "vimdoc" },
    },
  },

  -- Plugin de indentação corrigido
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = "VeryLazy",
    opts = {
      indent = {
        char = "│",
        highlight = "Comment",
      },
      whitespace = {
        remove_blankline_trail = false,
      },
      scope = { enabled = false },
    },
  },

  -- O tema antigo (vercel.nvim) e o hack de bg=none foram removidos:
  -- a transparência agora é do próprio base46 (chadrc.lua -> transparency).
}

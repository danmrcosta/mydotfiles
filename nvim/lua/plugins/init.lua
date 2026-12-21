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

  {
    "stevearc/conform.nvim",
    -- BufWritePre: carrega o conform antes de salvar, senão o format_on_save
    -- nunca roda (o spec padrão do NvChad só carrega no <leader>fm)
    event = { "BufWritePre" },
    opts = require "configs.conform",
  },
  { "neovim/nvim-lspconfig", config = function() require "configs.lspconfig" end },

  -- Treesitter: parsers das linguagens que uso (C/C++, Python, shell, etc.)
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "c",
        "cpp",
        "python",
        "bash",
        "json",
        "yaml",
        "lua",
        "luadoc",
        "printf",
        "vim",
        "vimdoc",
      },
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

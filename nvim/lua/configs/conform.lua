local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    c = { "clang-format" },
    cpp = { "clang-format" },
    python = { "ruff_format" },
    -- css = { "prettier" },
    -- html = { "prettier" },
  },

  -- Formata ao salvar só para lua e python.
  -- Em C/C++ o clang-format pode reformatar um código que você escreveu com
  -- outro estilo, então lá é manual: use <leader>fm.
  format_on_save = function(bufnr)
    local ft = vim.bo[bufnr].filetype
    if ft == "lua" or ft == "python" then
      return { timeout_ms = 1000, lsp_format = "fallback" }
    end
  end,
}

return options

require("nvchad.configs.lspconfig").defaults()

-- ╭──────────────────────────────────────────────────────────────────────╮
-- │ Servidores LSP                                                       │
-- │                                                                      │
-- │ O NvChad já liga o lua_ls em defaults(). Aqui vão os outros:         │
-- │   clangd       -> C / C++ (erros, autocomplete, ir pra definição)    │
-- │   basedpyright -> Python (tipos, erros, autocomplete)                │
-- │   bashls       -> shell scripts                                      │
-- │   jsonls       -> JSON                                                │
-- │   yamlls       -> YAML                                                │
-- │                                                                      │
-- │ Os binários são instalados pelo Mason (ver M.mason.pkgs)             │
-- ╰──────────────────────────────────────────────────────────────────────╯
local servers = {
  "clangd",
  "basedpyright",
  "bashls",
  "jsonls",
  "yamlls",
}

vim.lsp.enable(servers)

-- ── clangd (C/C++) ──────────────────────────────────────────────────────
-- background-index: indexa o projeto em background (ir pra definição melhor)
-- clang-tidy: além dos erros de compilação, aponta avisos de estilo/bug
-- header-insertion=iwyu: completa #include que falta
vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--header-insertion=iwyu",
    "--completion-style=detailed",
    "--function-arg-placeholders",
  },
})

-- ── basedpyright (Python) ───────────────────────────────────────────────
-- typeCheckingMode = "basic": avisa o que costuma ser erro de verdade sem
-- encher o saco com tipagem estrita. Para mais rigor, troque para
-- "standard" ou "strict".
vim.lsp.config("basedpyright", {
  settings = {
    basedpyright = {
      analysis = {
        typeCheckingMode = "basic",
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "openFilesOnly",
      },
    },
  },
})

-- ╭──────────────────────────────────────────────────────────────────────╮
-- │ Diagnósticos: sublinhado vermelho, texto fantasma e ordenação        │
-- ╰──────────────────────────────────────────────────────────────────────╯
local severity = vim.diagnostic.severity

vim.diagnostic.config {
  -- sublinha o trecho com problema (erro em vermelho, aviso em amarelo...)
  underline = true,
  -- mostra a mensagem ao lado da linha (mais legível que só o sublinhado)
  virtual_text = { prefix = "", spacing = 4, source = "if_many" },
  -- nunca atualiza no meio da digitação (evita piscar)
  update_in_insert = false,
  -- ordem por gravidade (erro primeiro)
  severity_sort = true,
  signs = {
    text = {
      [severity.ERROR] = "󰅙",
      [severity.WARN] = "",
      [severity.INFO] = "󰋼",
      [severity.HINT] = "󰌵",
    },
  },
  float = { border = "single", source = "if_many" },
}

-- ╭──────────────────────────────────────────────────────────────────────╮
-- │ Atalhos de diagnóstico / LSP (os do NvChad continuam valendo)        │
-- ╰──────────────────────────────────────────────────────────────────────╯
local map = vim.keymap.set

map("n", "]d", function()
  vim.diagnostic.jump { count = 1, float = true }
end, { desc = "LSP: próximo erro/aviso" })

map("n", "[d", function()
  vim.diagnostic.jump { count = -1, float = true }
end, { desc = "LSP: erro/aviso anterior" })

map("n", "<leader>dd", vim.diagnostic.open_float, { desc = "LSP: mostrar erro na linha" })
map("n", "<leader>dl", vim.diagnostic.setloclist, { desc = "LSP: lista de erros" })

-- Inlay hints (tipos/parâmetros escritos na tela) — toggle
map("n", "<leader>ih", function()
  if vim.lsp.inlay_hint.is_enabled { bufnr = 0 } then
    vim.lsp.inlay_hint.enable(false, { bufnr = 0 })
  else
    vim.lsp.inlay_hint.enable(true, { bufnr = 0 })
  end
end, { desc = "LSP: ligar/desligar inlay hints" })

-- read :h vim.lsp.config for changing options of lsp servers

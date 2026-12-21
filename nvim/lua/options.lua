require "nvchad.options"

-- add yours here!

local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!

-- ╭──────────────────────────────────────────────────────────────────────╮
-- │ C / C++ — indentação de 4 espaços (o padrão do NvChad é 2)           │
-- ╰──────────────────────────────────────────────────────────────────────╯
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp", "objc", "objcpp" },
  callback = function()
    vim.opt_local.shiftwidth = 4
    vim.opt_local.tabstop = 4
    vim.opt_local.softtabstop = 4
    vim.opt_local.expandtab = true
  end,
})

-- Cabeçalhos (.h) às vezes são C++: deixa o treesitter/LSP decidirem bem
vim.filetype.add {
  extension = {
    h = "c",
  },
}

-- Números de linha com um pouco mais de respiro (arquivos de C costumam
-- passar de 100 linhas) e coluna-guia em 80/100 para não escrever linha gigante
o.numberwidth = 3
vim.opt.colorcolumn = "100"

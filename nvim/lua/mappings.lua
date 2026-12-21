require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

--map("n", ";", ":", { desc = "CMD enter command mode" })
map("t", "jk", "<C-\\><C-n>", { desc = "Sair do modo terminal com jk" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- ╭──────────────────────────────────────────────────────────────────────╮
-- │ C — compilar e rodar o arquivo atual com gcc                         │
-- │   <leader>cr = salva, compila com -Wall -Wextra -g e executa         │
-- │   (abre num terminal embaixo; feche com <C-x> ou saindo do terminal) │
-- ╰──────────────────────────────────────────────────────────────────────╯
map("n", "<leader>cr", function()
  if vim.bo.filetype ~= "c" and vim.fn.expand "%:e" ~= "c" then
    vim.notify("Não é um arquivo .c", vim.log.levels.WARN)
    return
  end
  vim.cmd "write"
  local src = vim.fn.expand "%:p"
  local bin = vim.fn.expand "%:p:r"
  vim.cmd(
    "botright split | term gcc -Wall -Wextra -g '"
      .. src
      .. "' -o '"
      .. bin
      .. "' && '"
      .. bin
      .. "'"
  )
end, { desc = "C: compilar com gcc e rodar o arquivo atual" })

-- <leader>cb = só compila (sem rodar), mostrando os erros de gcc
map("n", "<leader>cb", function()
  vim.cmd "write"
  local src = vim.fn.expand "%:p"
  local bin = vim.fn.expand "%:p:r"
  vim.cmd("botright split | term gcc -Wall -Wextra -g '" .. src .. "' -o '" .. bin .. "'")
end, { desc = "C: compilar com gcc (sem rodar)" })

-- ╭──────────────────────────────────────────────────────────────────────╮
-- │ Python — rodar o arquivo atual                                        │
-- ╰──────────────────────────────────────────────────────────────────────╯
map("n", "<leader>pr", function()
  if vim.fn.expand "%:e" ~= "py" then
    vim.notify("Não é um arquivo .py", vim.log.levels.WARN)
    return
  end
  vim.cmd "write"
  local file = vim.fn.expand "%:p"
  vim.cmd("botright split | term python3 '" .. file .. "'")
end, { desc = "Python: rodar o arquivo atual" })

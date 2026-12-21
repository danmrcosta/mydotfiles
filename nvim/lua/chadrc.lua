-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
	-- Tema "kanagawa" (onda): cores quentes e suaves, ótimas para escrever C
	-- de madrugada. Para ver/trocar: <leader>th abre o seletor de temas.
	theme = "kanagawa",

	-- Fundo transparente: o nvim não pinta o próprio fundo, então aparece o
	-- que estiver atrás — o papel de parede via alacritty (opacity) + blur
	-- do niri (window-rule "background-effect").
	transparency = true,

	hl_override = {
		Comment = { italic = true },
		["@comment"] = { italic = true },
		["@comment.documentation"] = { italic = true },
	},

	-- Alterna entre dois temas (útil se quiser testar claro/escuro rápido)
	theme_toggle = { "kanagawa", "catppuccin-latte" },
}

M.ui = {
	-- Janelas de busca sem borda: fica mais limpo sobre o fundo transparente
	telescope = { style = "borderless" },
}

-- M.nvdash = { load_on_startup = true }
-- M.ui = {
--       tabufline = {
--          lazyload = false
--      }
-- }

return M

# mydotfiles

Minhas configs do dia a dia. O setup é Wayland com niri: niri + waybar +
alacritty + rofi + pcmanfm, tela de bloqueio em gtklock e login pelo ly.

## O que tem aqui

- `niri/` — config do compositor (layout, binds, startup)
- `waybar/` — barra (workspaces, relógio, bandeja, bateria)
- `alacritty/` — terminal com tema cinza/retrô (transparência vem do niri)
- `tmux/` — multiplexador (prefixo `Ctrl+Space`, navegação HJKL igual ao niri)
- `nvim/` — NvChad: tema kanagawa, transparente, LSP clangd + gcc para C
- `mako/` — notificações
- `pcmanfm/` — gerenciador de arquivos
- `lockscreen/` — tela de bloqueio estilo macOS com gtklock (senha ou digital, atalhos de energia, auto-bloqueio com swayidle). Detalhes em `lockscreen/README.md`.
- `.bashrc`, `.bash_profile` — shell

## Instalar em uma máquina nova

```bash
git clone https://github.com/danmrcosta/mydotfiles.git ~/mydotfiles
cd ~/mydotfiles
./install.sh
```

O script instala os pacotes, o `paru` e o `cliphist`, habilita o `ly` e o
`accounts-daemon` e cria os links em `~/.config` apontando para este
repositório.

## Coisas que uso

- **Login:** `ly` (TUI, `ly@tty1.service`)
- **Compositor:** niri, configurado para `eDP-1` com escala 1.25
- **Terminal:** alacritty, fonte JetBrainsMono Nerd Font, translúcido (0.9) com
  blur via `window-rule` do niri
- **Multiplexador:** tmux (prefixo `Ctrl+Space`, splits `v` e `b`, navegação HJKL)
- **Editor:** NvChad (Neovim) — tema `kanagawa`, fundo transparente, clangd
  (LSP) para C
- **Launcher:** rofi (Super+D); Super+V abre o histórico do cliphist
- **Arquivos:** pcmanfm (Super+E)
- **Screenshots:** nativo do niri (Print, Super+Shift+S, Super+Shift+Print)
- **Brilho/volume:** brightnessctl e wpctl
- **Luz noturna:** gammastep
- **Tela de bloqueio:** gtklock (Super+Alt+L), bloqueia sozinho em 5 min e
  apaga o monitor em 10 min
- **Wallpaper:** swaybg

## Atalhos principais do niri

- `Super+Return` terminal, `Super+Shift+Return` terminal flutuante
- `Super+D` rofi, `Super+E` pcmanfm, `Super+B` firefox
- `Super+H/J/K/L` foco, `Super+Shift+H/J/K/L` move
- `Super+1..9` workspaces, `Super+Tab` workspace anterior
- `Super+F` maximiza coluna, `Super+Space` flutua, `Super+R` largura
- `Super+Shift+Q` fecha janela, `Super+Shift+E` sai do niri

## Editor (NvChad)

- **Tema:** `kanagawa`, com `transparency = true` (chadrc.lua). Trocar de tema
  na hora: `<leader>th` (abre o seletor de temas).
- **Transparência:** o fundo do editor não é pintado pelo Neovim; quem deixa a
  janela translúcida é o niri (`opacity 0.9` + `blur` no `window-rule` do
  Alacritty em `niri/config.kdl`). Ajuste o `opacity` lá para mais/menos.
- **Indentação:** 4 espaços automáticos para `c`, `cpp`, `objc` (padrão do
  NvChad é 2); o resto segue o padrão (2).

### Linguagens (LSP + autocomplete + erros)

Cada linguagem tem LSP (autocomplete, ir para definição, erros em tempo real),
formatter e parser de treesitter:

| Linguagem | LSP | Formatter | Treesitter |
| --- | --- | --- | --- |
| C / C++ | `clangd` | `clang-format` | `c`, `cpp` |
| Python | `basedpyright` | `ruff_format` | `python` |
| Lua | `lua_ls` | `stylua` | `lua`, `luadoc` |
| Shell | `bashls` | — | `bash` |
| JSON | `jsonls` | — | `json` |
| YAML | `yamlls` | — | `yaml` |

- Os binários são instalados pelo **Mason** em `~/.local/share/nvim/mason/bin`.
  Numa máquina nova rode `:MasonInstallAll` (ou `:Mason` pra ver a lista).
- **Erros:** sublinhado vermelho (erro) / amarelo (aviso) no trecho, mensagem
  ao lado da linha (`virtual_text`) e ícone na coluna de sinais. Tudo vem do
  LSP + `vim.diagnostic.config` em `lua/configs/lspconfig.lua`.
- **Autocomplete:** `nvim-cmp` com fonte LSP (mais snippets, buffer e caminhos).
  `Tab`/`Shift-Tab` seleciona, `Enter` confirma, `Ctrl+Space` abre na mão.
- **Formatação:** automática ao salvar para `lua` e `python`; em C/C++ é manual
  (`<leader>fm`) pra não reformatar arquivo com estilo próprio.
- **clangd:** roda com `--background-index --clang-tidy` (mais avisos de bug e
  índice do projeto) e completa `#include` com `--header-insertion=iwyu`.
- **basedpyright:** `typeCheckingMode = "basic"` (dá pra trocar pra `standard`
  ou `strict` em `lua/configs/lspconfig.lua`).

### Atalhos de Código

| Atalho | Ação |
| --- | --- |
| `<leader>cr` | C: salva, compila com `gcc -Wall -Wextra -g` e **roda** (terminal embaixo) |
| `<leader>cb` | C: só **compila** (mostra os erros do gcc) |
| `<leader>pr` | Python: **roda** o arquivo atual com `python3` |
| `<leader>fm` | formata o arquivo (conform: clang-format / ruff / stylua) |
| `]d` / `[d` | próximo / anterior erro ou aviso |
| `<leader>dd` | mostra o erro da linha num float |
| `<leader>dl` | lista todos os erros na location list |
| `<leader>ih` | liga/desliga inlay hints (tipos/parâmetros inline) |
| `gd` / `gD` | ir para definição / declaração |
| `<leader>ra` | renomear símbolo (LSP rename) |
| `<leader>ds` | diagnósticos na location list (padrão do NvChad) |


## Atalhos do tmux

> ⚠️ **A tecla prefix é `Ctrl+Space`** (Ctrl + barra de espaço).
>
> Em toda a tabela abaixo, `prefix` significa: **aperte e solte `Ctrl+Space`,
> depois aperte a tecla**. Exemplo: `prefix` + `v` = `Ctrl+Space`, solta,
> depois `v`.
>
> - Aperte `Ctrl+Space` **duas vezes** se quiser mandar um `Ctrl+Space`
>   literal pro programa (ex.: `set-mark` no bash).
> - `prefix` + `?` mostra a lista de todos os atalhos na hora.
> - A barra de status do tmux também mostra `Ctrl+Space` escrito nela.

### Primeiros 30 segundos

```text
Ctrl+Space  v     →  abre uma coluna do lado (split vertical)   [LETRA v]
Ctrl+Space  b     →  abre uma linha embaixo (split horizontal)   [LETRA b]
Ctrl+Space  h/l   →  pula entre as colunas da esquerda/direita
Ctrl+Space  j/k   →  pula entre as linhas de baixo/cima
Ctrl+Space  z     →  maximiza o pane atual (aperta de novo pra voltar)
Ctrl+Space  x     →  fecha o pane
```

Os splits são **teclas de letra** (sem Shift e sem símbolo), então não têm
como falhar por causa de layout/tecla morta do `us intl`.

A navegação espelha o niri: `hjkl` foca o pane, `HJKL` (Shift) redimensiona,
`z` maximiza o pane (como o `Super+F` do niri).

| Atalho | Ação |
| --- | --- |
| `prefix` + `v` | **split vertical** (duas colunas lado a lado) — letra `v` de vertical |
| `prefix` + `b` | **split horizontal** (duas linhas, novo pane *below*/embaixo) |
| `prefix` + `\|` ou `%` | alias antigo do split vertical (com Shift) |
| `prefix` + `-` ou `"` | alias antigo do split horizontal |
| `prefix` + `h/j/k/l` | ir para o pane à esquerda/baixo/cima/direita |
| `prefix` + `H/J/K/L` | redimensionar o pane (Shift, repetível) |
| `prefix` + `Ctrl+h/j/k/l` | redimensionar o pane (sem Shift, repetível) |
| `prefix` + setas | navegar entre panes (alternativa ao hjkl) |
| `prefix` + `z` | maximizar / restaurar o pane |
| `prefix` + `Space` | próximo layout (tiled, main, etc.) |
| `prefix` + `c` | nova janela (aba), no diretório atual |
| `prefix` + `n` / `p` / `Tab` | próxima janela / anterior / última |
| `prefix` + `1..9` | ir direto para a janela |
| `prefix` + `,` / `&` | renomear / fechar janela |
| `prefix` + `w` | lista visual de janelas/panes |
| `prefix` + `x` | fechar pane |
| `prefix` + `!` | desmanchar o pane em janela própria |
| `prefix` + `o` / `q` | próximo pane / mostrar números dos panes |
| `prefix` + `{` / `}` | trocar o pane de lugar |
| `prefix` + `d` / `D` | detach / escolher sessão |
| `prefix` + `(` / `)` | sessão anterior / próxima |
| `prefix` + `[` | copy-mode (vi: `hjkl`, `v` seleciona, `y` copia pro Wayland) |
| `prefix` + `y` | copiar todo o pane pro clipboard (`wl-copy`) |
| `prefix` + `r` | recarregar a config |
| `prefix` + `?` | lista todos os atalhos |
| `prefix` + `:` | prompt de comando do tmux |

Cores da barra e das bordas seguem a paleta retrô do alacritty
(`#2e2e2e` / `#c0c0c0` / `#3252a8`), e a borda do pane ativo usa o mesmo
azul do focus-ring do niri.

# mydotfiles

Minhas configs do dia a dia. O setup é Wayland com niri: niri + waybar +
alacritty + rofi + pcmanfm, tela de bloqueio em gtklock e login pelo ly.

## O que tem aqui

- `niri/` — config do compositor (layout, binds, startup)
- `waybar/` — barra (workspaces, relógio, bandeja, bateria)
- `alacritty/` — terminal com tema cinza/retrô
- `nvim/` — NvChad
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
- **Terminal:** alacritty, fonte JetBrainsMono Nerd Font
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

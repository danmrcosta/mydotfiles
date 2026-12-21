#!/bin/bash
# Instala os pacotes e liga as configs deste repositório.

set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "==> Pacotes (pacman)"
sudo pacman -Syu --needed \
    git base-devel \
    niri waybar rofi \
    alacritty neovim tmux \
    pcmanfm gvfs \
    mako polkit-gnome \
    swaybg swayidle gammastep \
    wl-clipboard brightnessctl \
    wireplumber \
    gtklock gtklock-userinfo-module gtklock-powerbar-module \
    fprintd accountsservice inter-font \
    otf-font-awesome ttf-jetbrains-mono-nerd \
    ly flatpak

echo "==> Paru + cliphist (AUR)"
if ! command -v paru >/dev/null 2>&1; then
    git clone https://aur.archlinux.org/paru.git /tmp/paru
    (cd /tmp/paru && makepkg -si --noconfirm)
fi
paru -S --needed --noconfirm cliphist

echo "==> Flathub"
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

echo "==> Login (ly) e avatar"
sudo systemctl enable ly@tty1.service
sudo systemctl enable --now accounts-daemon

link() {
    local src="$1" dst="$2"
    mkdir -p "$(dirname "$dst")"
    if [ -e "$dst" ] && [ ! -L "$dst" ]; then
        mv "$dst" "$dst.bak-$(date +%Y%m%d%H%M%S)"
    fi
    ln -sfn "$src" "$dst"
}

echo "==> Links das configs"
link "$REPO_DIR/alacritty" "$HOME/.config/alacritty"
link "$REPO_DIR/tmux" "$HOME/.config/tmux"
link "$REPO_DIR/niri" "$HOME/.config/niri"
link "$REPO_DIR/waybar" "$HOME/.config/waybar"
link "$REPO_DIR/mako" "$HOME/.config/mako"
link "$REPO_DIR/nvim" "$HOME/.config/nvim"
link "$REPO_DIR/pcmanfm" "$HOME/.config/pcmanfm"
link "$REPO_DIR/lockscreen" "$HOME/.config/gtklock"
link "$REPO_DIR/lockscreen/assets/sabrina-avatar.jpg" "$HOME/.face"
link "$REPO_DIR/.bash_profile" "$HOME/.bash_profile"
link "$REPO_DIR/.bashrc" "$HOME/.bashrc"

echo "Pronto. Faça logout (ou reinicie) para entrar pelo niri."

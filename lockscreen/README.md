# 🔒 Tela de bloqueio estilo macOS

Tela de bloqueio minimalista feita com [gtklock](https://github.com/jovanlanik/gtklock),
com visual inspirado no macOS: relógio e data no topo, avatar do usuário, campo de
senha em pílula e botões discretos de energia na parte inferior.

![Preview da tela de bloqueio](preview.png)

## ✨ O que está incluído

- **Foto da Sabrina em preto e branco** como fundo (`assets/sabrina-lock.jpg`)
  e avatar circular (`assets/sabrina-avatar.jpg`).
- **Relógio e data em português** (`%H:%M` e `%A, %d de %B`).
- **Desbloqueio por senha da conta do usuário** (PAM do sistema). A senha **não**
  fica salva em nenhum arquivo do repositório.
- **Desbloqueio pela digital do ThinkPad**: um watcher roda `fprintd-verify` em
  segundo plano enquanto a tela está bloqueada; quando a digital é reconhecida,
  ele envia `SIGUSR1` ao gtklock (mecanismo oficial de desbloqueio do gtklock).
- **Botões inferiores**:
  - ⏻ Desligar direto (`systemctl -i poweroff`)
  - ↻ Reiniciar (`systemctl reboot`)
  - ☾ Suspender (`systemctl suspend`)
  - 👥 Trocar usuário (encerra a sessão do niri e volta para o `ly`)
- **Bloqueio automático por inatividade** (`scripts/idle.sh` com `swayidle`):
  - **5 min** sem atividade → bloqueia a tela
  - **10 min** sem atividade → desliga o monitor (economia de bateria)
  - **antes de suspender/fechar a tampa** → bloqueia a tela

## 📦 Dependências

```bash
sudo pacman -S --needed \
    gtklock \
    gtklock-userinfo-module \
    gtklock-powerbar-module \
    fprintd \
    accountsservice \
    inter-font \
    swayidle
```

A digital é cadastrada com `fprintd-enroll` (no ThinkPad já está cadastrada como
`right-index-finger`). O módulo `userinfo` usa o `accounts-daemon` para exibir o
avatar/nome; o `install.sh` já habilita o serviço.

## 🚀 Instalação

O `install.sh` do repositório cria os links simbólicos:

```text
~/.config/gtklock -> <repo>/lockscreen
~/.face           -> <repo>/lockscreen/assets/sabrina-avatar.jpg
```

Depois é só chamar o script de bloqueio:

```bash
~/.config/gtklock/scripts/lock.sh
```

### Atalho no Niri

Adicione (ou substitua o bind do swaylock) em `~/.config/niri/config.kdl`:

```kdl
Super+Alt+L {
    spawn "sh" "-c" "exec $HOME/.config/gtklock/scripts/lock.sh"
}
```

### Bloqueio automático no Niri

Troque o `spawn-at-startup` do idle em `~/.config/niri/config.kdl` por:

```kdl
spawn-at-startup "sh" "-c" "exec $HOME/.config/gtklock/scripts/idle.sh"
```

Os tempos ficam no `scripts/idle.sh` (`timeout 300` para bloquear e
`timeout 600` para desligar o monitor).

### Atalho no River

```sh
riverctl map normal Super+Alt L spawn '~/.config/gtklock/scripts/lock.sh'
```

## 🗂️ Arquivos

```text
lockscreen/
├── config.ini              # configuração do gtklock e dos módulos
├── style.css               # tema estilo macOS
├── layout.ui               # layout (relógio no topo, avatar/senha no centro)
├── preview.png             # print de como a tela fica
├── assets/
│   ├── sabrina-lock.jpg    # wallpaper P&B (1920x1080)
│   └── sabrina-avatar.jpg  # avatar circular do usuário
└── scripts/
    ├── lock.sh             # inicia o gtklock com todo o tema
    ├── fingerprint-watch.sh# aguarda a digital e desbloqueia
    ├── fingerprint-stop.sh # encerra o watcher ao desbloquear
    ├── idle.sh            # auto-bloqueio em 5 min + monitor off em 10 min
    └── switch-user.sh      # volta para a tela de login (ly)
```

## 🔐 Segurança

- A autenticação por senha usa o PAM do sistema (`/etc/pam.d/gtklock` →
  `include login`), ou seja, a senha real da conta (`dan`) — nada de senha
  hardcoded no repositório.
- A digital é verificada pelo `fprintd` (D-Bus do sistema) para o usuário da
  sessão; somente após o retorno de sucesso o script envia `SIGUSR1` ao gtklock.
- O bloqueio usa o protocolo `ext-session-lock` do Wayland (suportado pelo Niri),
  então a tela não pode ser capturada/contornada por apps normais.

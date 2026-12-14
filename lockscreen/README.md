# Tela de bloqueio

Tela de bloqueio feita com [gtklock](https://github.com/jovanlanik/gtklock),
com visual estilo macOS: relógio e data no topo, avatar, campo de senha em
pílula e botões de energia embaixo.

![Preview](preview.png)

## O que faz

- Fundo com a foto da Sabrina em preto e branco (`assets/sabrina-lock.jpg`) e
  avatar circular (`assets/sabrina-avatar.jpg`).
- Desbloqueio por senha (PAM do sistema) ou pela digital do ThinkPad
  (`fprintd` + um watcher que manda `SIGUSR1` pro gtklock quando reconhece).
- Botões: desligar, reiniciar, suspender e trocar usuário (encerra a sessão do
  niri e volta pro ly).
- Bloqueio automático com `swayidle`: 5 min bloqueia, 10 min desliga o monitor,
  e bloqueia antes de suspender/fechar a tampa.

## Dependências

```bash
sudo pacman -S --needed \
    gtklock gtklock-userinfo-module gtklock-powerbar-module \
    fprintd accountsservice inter-font swayidle
```

A digital é cadastrada com `fprintd-enroll`. O módulo userinfo usa o
`accounts-daemon` pra pegar nome/avatar; o `install.sh` já habilita o serviço.

## Uso

```bash
~/.config/gtklock/scripts/lock.sh
```

Já está ligado no niri em dois lugares (`niri/config.kdl`):

```kdl
spawn-at-startup "sh" "-c" "exec $HOME/.config/gtklock/scripts/idle.sh"

Super+Alt+L {
    spawn "sh" "-c" "exec $HOME/.config/gtklock/scripts/lock.sh"
}
```

Os tempos do idle ficam em `scripts/idle.sh`.

## Arquivos

```text
lockscreen/
├── config.ini
├── style.css
├── layout.ui
├── preview.png
├── assets/
│   ├── sabrina-lock.jpg
│   └── sabrina-avatar.jpg
└── scripts/
    ├── lock.sh             # abre o gtklock com o tema
    ├── fingerprint-watch.sh
    ├── fingerprint-stop.sh
    ├── idle.sh
    └── switch-user.sh
```

## Segurança

- Senha via PAM do sistema, nada salvo no repositório.
- Digital verificada pelo `fprintd`; só depois do sucesso o watcher manda o
  sinal de desbloqueio.
- Usa o protocolo `ext-session-lock` do Wayland (suportado pelo niri).

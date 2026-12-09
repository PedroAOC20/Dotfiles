# Dotfiles

Configurações do meu ambiente Linux.

## Ambiente

| Camada        | Uso                                                        |
| ------------- | ---------------------------------------------------------- |
| Distro        | **Fedora**                                                 |
| Sessão principal  | **[niri](https://niri-wm.github.io/niri/)** (compositor Wayland com tiling em rolagem) + **[Noctalia Shell](https://github.com/noctalia-dev/noctalia-shell)** |
| Sessão secundária | **GNOME**                                              |
| Terminal      | Ghostty                                                    |
| Shell         | fish                                                       |
| Editor        | Helix                                                      |
| Arquivos      | Yazi                                                       |
| Tema          | Noctalia (aplicado no niri, Ghostty e Helix)               |

## Estrutura

```
desktop/          ambiente gráfico
├── niri/         compositor: config modular (core, apps, binds) — veja desktop/niri/README.md
├── noctalia/     shell (barra, cores, plugins)
└── ghostty/      terminal + tema noctalia
shell/
└── fish/         config, aliases, completions
editors/
└── helix/        config, LSPs (languages.toml) e temas
tools/
└── yazi/         gerenciador de arquivos no terminal
system/
└── nixos/        ⚠️ apenas backup — ver abaixo
```

## Onde cada pasta vai

| Pasta do repo        | Destino                 |
| -------------------- | ----------------------- |
| `desktop/niri`       | `~/.config/niri`        |
| `desktop/noctalia`   | `~/.config/noctalia`    |
| `desktop/ghostty`    | `~/.config/ghostty`     |
| `shell/fish`         | `~/.config/fish`        |
| `editors/helix`      | `~/.config/helix`       |
| `tools/yazi`         | `~/.config/yazi`        |

Exemplo com symlink:

```sh
ln -s "$PWD/desktop/niri" ~/.config/niri
```

## Sobre o `system/nixos`

**Não é o sistema em uso.** É um backup da configuração NixOS (flake + home-manager)
de quando testei a distro. Fica aqui como referência; o sistema atual é o Fedora.

## Licença

[MIT](LICENSE)

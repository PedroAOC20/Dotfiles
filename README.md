<div align="center">

# ✦ Dotfiles

**Meu ambiente Linux: Wayland, tiling em rolagem e terminal em primeiro lugar.**

<p>
  <img alt="Fedora" src="https://img.shields.io/badge/Fedora-51A2DA?style=for-the-badge&logo=fedora&logoColor=white">
  <img alt="niri" src="https://img.shields.io/badge/niri-Wayland-7E57C2?style=for-the-badge&logo=wayland&logoColor=white">
  <img alt="fish" src="https://img.shields.io/badge/fish-shell-4AAE46?style=for-the-badge&logo=fishshell&logoColor=white">
  <img alt="Helix" src="https://img.shields.io/badge/Helix-editor-281733?style=for-the-badge&logo=helix&logoColor=white">
  <img alt="Licença MIT" src="https://img.shields.io/badge/licen%C3%A7a-MIT-informational?style=for-the-badge">
</p>

<sub>Fedora · niri · Noctalia Shell · Ghostty · fish · Helix · Yazi</sub>

</div>

---

## 📑 Sumário

- [Visão geral](#-visão-geral)
- [Estrutura do repositório](#-estrutura-do-repositório)
- [Instalação](#-instalação)
- [Destaques por ferramenta](#-destaques-por-ferramenta)
- [Atalhos essenciais](#️-atalhos-essenciais)
- [Hardware](#-hardware)
- [Sobre o `system/nixos`](#-sobre-o-systemnixos)
- [Licença](#-licença)

---

## 🧭 Visão geral

| Camada                | Ferramenta                                                                                   | Papel                                              |
| --------------------- | -------------------------------------------------------------------------------------------- | -------------------------------------------------- |
| 🐧 **Distro**         | [Fedora](https://fedoraproject.org/)                                                         | Sistema base                                       |
| 🪟 **Compositor**     | [niri](https://niri-wm.github.io/niri/)                                                      | Wayland com tiling em rolagem — sessão principal  |
| 🌙 **Shell gráfico**  | [Noctalia Shell](https://github.com/noctalia-dev/noctalia-shell)                             | Barra, notificações, wallpaper, launcher e cores  |
| 🧩 **Sessão extra**   | GNOME                                                                                        | Sessão secundária, para quando precisar           |
| 👻 **Terminal**       | [Ghostty](https://ghostty.org/)                                                              | Splits, quick terminal e transparência com blur   |
| 🐟 **Shell**          | [fish](https://fishshell.com/) + [Starship](https://starship.rs/)                            | Prompt, aliases e ambiente de desenvolvimento     |
| ✏️ **Editor**         | [Helix](https://helix-editor.com/)                                                           | Editor modal com LSPs e formatadores              |
| 📁 **Arquivos**       | [Yazi](https://yazi-rs.github.io/)                                                           | Gerenciador de arquivos no terminal               |
| 🎨 **Tema**           | Noctalia                                                                                     | Cores aplicadas no niri, Ghostty e Helix          |

---

## 🗂 Estrutura do repositório

```text
Dotfiles/
├── desktop/                ambiente gráfico
│   ├── niri/               compositor — config modular (core, apps, binds)
│   ├── noctalia/           shell: settings, cores e plugins
│   └── ghostty/            terminal + tema noctalia
├── shell/
│   └── fish/               config, aliases (conf.d) e completions
├── editors/
│   └── helix/              config, LSPs (languages.toml) e temas
├── tools/
│   └── yazi/               gerenciador de arquivos no terminal
└── system/
    └── nixos/              ⚠️ apenas backup (veja abaixo)
```

> [!TIP]
> O niri tem uma documentação própria e detalhada em
> [`desktop/niri/README.md`](desktop/niri/README.md): regras de include, GPU híbrida e notas.

---

## 🚀 Instalação

Cada pasta do repositório corresponde a um diretório em `~/.config`:

| Pasta do repo       | Destino               |
| ------------------- | --------------------- |
| `desktop/niri`      | `~/.config/niri`      |
| `desktop/noctalia`  | `~/.config/noctalia`  |
| `desktop/ghostty`   | `~/.config/ghostty`   |
| `shell/fish`        | `~/.config/fish`      |
| `editors/helix`     | `~/.config/helix`     |
| `tools/yazi`        | `~/.config/yazi`      |

### 1. Clonar

```sh
git clone https://github.com/PedroAOC20/Dotfiles.git ~/Projetos/Dotfiles
cd ~/Projetos/Dotfiles
```

### 2. Criar os symlinks

Um por vez:

```sh
ln -s "$PWD/desktop/niri" ~/.config/niri
```

Ou todos de uma vez (faz backup do que já existir):

```sh
for pair in \
  desktop/niri:niri desktop/noctalia:noctalia desktop/ghostty:ghostty \
  shell/fish:fish editors/helix:helix tools/yazi:yazi
do
  src="${pair%%:*}"; dst="$HOME/.config/${pair##*:}"
  [ -e "$dst" ] && [ ! -L "$dst" ] && mv "$dst" "$dst.bak"
  ln -sfn "$PWD/$src" "$dst"
done
```

### 3. Dependências

<details>
<summary><b>Pacotes usados pelas configs</b></summary>

<br>

| Para              | Pacotes                                                          |
| ----------------- | ---------------------------------------------------------------- |
| Desktop           | `niri`, `noctalia-shell`, `playerctl`, `wireplumber` (`wpctl`)   |
| Terminal & shell  | `ghostty`, `fish`, `starship`, `fastfetch`, `mise`               |
| CLI               | `eza`, `fd`                                                      |
| Editor            | `helix`, `basedpyright`, `ruff`, `prettier`, `shfmt`, `rust-analyzer` |
| Arquivos          | `yazi`                                                           |
| Fonte             | [Hurmit Nerd Font](https://www.nerdfonts.com/)                   |
| Navegador         | Zen Browser (Flatpak: `app.zen_browser.zen`)                     |

</details>

### 4. Validar

```sh
niri validate   # checa a config do niri antes de recarregar
```

---

## ✨ Destaques por ferramenta

<details open>
<summary><b>🪟 niri</b> — compositor modular</summary>

<br>

A config é dividida em arquivos pequenos e incluídos por `config.kdl`:

| Pasta    | Conteúdo                                                                 |
| -------- | ------------------------------------------------------------------------ |
| `core/`  | teclado (`us,br` com <kbd>Alt</kbd>+<kbd>Shift</kbd>), monitor, layout, variáveis |
| `apps/`  | regras para Noctalia, Steam/jogos (tela cheia com VRR) e navegador        |
| `binds/` | atalhos separados por tema: launchers, navegação, workspaces, janelas, mídia, sistema |

- `noctalia.kdl` é incluído **por último**: as cores do tema sobrescrevem as do layout.
- Picture-in-picture abre sempre flutuante.

</details>

<details>
<summary><b>👻 Ghostty</b> — terminal</summary>

<br>

- Tema `noctalia`, fonte **Hurmit Nerd Font**, fundo com **20% de opacidade + blur**.
- **Quick terminal** global em <kbd>Super</kbd>+<kbd>Y</kbd> (45% da tela).
- Notificação quando um comando de mais de **30 s** termina num split sem foco.
- Splits com navegação estilo Vim (<kbd>Alt</kbd>+<kbd>H J K L</kbd>) que repassam a tecla
  ao programa quando não há split naquela direção.

</details>

<details>
<summary><b>🐟 fish</b> — shell</summary>

<br>

- `fastfetch` ao abrir, prompt com **Starship**, versões de linguagem com **mise**.
- `EDITOR` e `VISUAL` apontam para o Helix.
- Aliases com `eza` e `fd`:

| Alias          | Faz                                  |
| -------------- | ------------------------------------ |
| `ls` `l` `la` `ll` | listagens com ícones             |
| `lt` / `ltt`   | árvore com 2 / 3 níveis              |
| `lg`           | listagem com status do git           |
| `lm` / `lsz`   | ordena por modificação / tamanho     |
| `fdo`          | busca incluindo ocultos              |
| `fdir` / `fdar`| busca só diretórios / só arquivos    |

</details>

<details>
<summary><b>✏️ Helix</b> — editor</summary>

<br>

- Números relativos, régua em 100 colunas, `bufferline` e diagnósticos inline.
- <kbd>y</kbd>/<kbd>p</kbd> usam a **área de transferência do sistema**.
- Ao salvar: remove espaços sobrando e garante newline final. Auto-save ao perder o foco.
- Temas inclusos: `night_owl_ghostty` (padrão) e `noctalia` — troque com `:theme <Tab>`.

| Linguagem                         | Ferramentas                     |
| --------------------------------- | ------------------------------- |
| Python                            | `basedpyright` + `ruff`         |
| Rust                              | `rust-analyzer` com `clippy`    |
| JS / TS / JSX / TSX / JSON / HTML / CSS / YAML | `prettier`         |
| Bash                              | `shfmt`                         |
| Markdown                          | —                               |

</details>

<details>
<summary><b>📁 Yazi</b> — arquivos</summary>

<br>

- <kbd>Enter</kbd> / <kbd>o</kbd> em arquivo de texto abre direto no **Helix**, mesmo fora do fish.
- Arquivos de config (`toml`, `yaml`, `kdl`, `nix`, `fish`, `conf`, `md`…) também abrem no editor.

</details>

---

## ⌨️ Atalhos essenciais

<kbd>Mod</kbd> = tecla Super. Lista completa no próprio niri com <kbd>Mod</kbd>+<kbd>Shift</kbd>+<kbd>/</kbd>.

| Atalho                                              | Ação                                     |
| --------------------------------------------------- | ---------------------------------------- |
| <kbd>Mod</kbd>+<kbd>Enter</kbd>                     | Terminal (Ghostty)                       |
| <kbd>Mod</kbd>+<kbd>E</kbd>                         | Arquivos                                 |
| <kbd>Mod</kbd>+<kbd>B</kbd>                         | Navegador (Zen)                          |
| <kbd>Mod</kbd>+<kbd>H J K L</kbd> / setas           | Foco entre colunas e janelas             |
| <kbd>Mod</kbd>+<kbd>Ctrl</kbd>+<kbd>H J K L</kbd>   | Move colunas e janelas                   |
| <kbd>Mod</kbd>+<kbd>1</kbd>…<kbd>9</kbd>            | Vai para o workspace                     |
| <kbd>Mod</kbd>+<kbd>Ctrl</kbd>+<kbd>1</kbd>…<kbd>9</kbd> | Envia a coluna para o workspace     |
| <kbd>Mod</kbd>+<kbd>U</kbd> / <kbd>I</kbd>          | Workspace abaixo / acima                 |
| <kbd>Mod</kbd>+<kbd>O</kbd>                         | Overview                                 |
| <kbd>Mod</kbd>+<kbd>Q</kbd>                         | Fecha a janela                           |
| <kbd>Mod</kbd>+<kbd>F</kbd> / <kbd>Shift</kbd>+<kbd>F</kbd> | Maximiza coluna / tela cheia     |
| <kbd>Mod</kbd>+<kbd>R</kbd>                         | Alterna larguras predefinidas            |
| <kbd>Mod</kbd>+<kbd>C</kbd>                         | Centraliza a coluna                      |
| <kbd>Mod</kbd>+<kbd>W</kbd>                         | Coluna em abas                           |
| <kbd>Mod</kbd>+<kbd>V</kbd>                         | Janela flutuante                         |
| <kbd>Print</kbd> · <kbd>Ctrl</kbd>/<kbd>Alt</kbd>+<kbd>Print</kbd> | Captura: seleção · tela · janela |
| <kbd>Super</kbd>+<kbd>Y</kbd>                       | Quick terminal do Ghostty                |
| <kbd>Mod</kbd>+<kbd>Shift</kbd>+<kbd>E</kbd>        | Sair do niri                             |

---

## 💻 Hardware

Configurado para um notebook **híbrido Intel (iGPU) + NVIDIA RTX 4050 (dGPU)**, tela
1920×1080 @ 165 Hz:

- O niri desenha na Intel; a NVIDIA dorme quando ociosa.
- Jogos da Steam usam a NVIDIA via PRIME offload; outros apps com `prime-run <app>`.

Detalhes em [`desktop/niri/README.md`](desktop/niri/README.md#gpu-híbrida).

---

## ❄️ Sobre o `system/nixos`

> [!WARNING]
> **Não é o sistema em uso.** É um backup da configuração NixOS (flake + home-manager)
> de quando testei a distro. Fica aqui como referência; o sistema atual é o Fedora.

```text
system/nixos/
├── flake.nix · flake.lock
├── configuration.nix · hardware-configuration.nix
├── modules/   desktop · development · services · system
└── home/      desktop · editors · noctalia · shell · terminal
```

---

## 📄 Licença

Distribuído sob a licença [MIT](LICENSE). Sinta-se à vontade para copiar o que for útil.

<div align="center">
<br>
<sub>Feito com ☕ e muitas horas de <code>niri validate</code>.</sub>
</div>

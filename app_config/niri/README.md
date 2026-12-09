# Configuração do niri

Notebook híbrido Intel (iGPU) + NVIDIA RTX 4050 (dGPU), com Noctalia como shell.

Docs: https://niri-wm.github.io/niri/Configuration:-Introduction

## Estrutura

```
config.kdl              ponto de entrada: só includes
core/
  input.kdl             teclado (us,br com Alt+Shift), touchpad, mouse
  outputs.kdl           monitor eDP-1 (1920x1080@165, escala 1.15)
  layout.kdl            gaps, larguras de coluna, focus-ring, sombra, overview, cantos arredondados
  misc.kdl              prefer-no-csd, pasta de screenshots, hotkey-overlay, variáveis de ambiente, debug
apps/
  noctalia.kdl          startup, backdrop no overview, janela de configurações flutuante, atalhos
  steam-games.kdl       notificações e janelas auxiliares da Steam, jogos em tela cheia com VRR
  browser.kdl           Mod+B (Zen via Flatpak) e picture-in-picture flutuante
binds/
  launchers.kdl         terminal (ghostty) e arquivos (luciole)
  navigation.kdl        foco/movimento de colunas, janelas e monitores (setas e HJKL)
  workspaces.kdl        troca e envio de colunas entre workspaces
  windows.kdl           fechar, overview, colunas, tamanho, floating, abas
  media.kdl             volume, brilho, microfone, playerctl
  system.kdl            ajuda, capturas de tela, inibição de atalhos, sair
noctalia.kdl            cores geradas pelo Noctalia (não editar à mão)
```

## Regras de include

- Seções repetidas (`binds`, `layout`, `window-rule`...) são combinadas entre arquivos.
- Em conflito, vale o que foi incluído **depois**. Por isso `noctalia.kdl` vem por último:
  as cores do tema sobrescrevem as de `core/layout.kdl`.
- Para desativar um app inteiro, remova o `include` correspondente em `config.kdl`.
  Atenção: volume e brilho em `binds/media.kdl` também usam `noctalia msg`.
- Depois de editar, valide com `niri validate`.

## GPU híbrida

- O niri desenha na Intel (GPU primária / boot_vga); a NVIDIA dorme (RTD3) quando ociosa.
- Jogos da Steam usam a NVIDIA via PRIME offload (opções de inicialização de cada jogo).
- Outros apps na NVIDIA: `prime-run <app>` (script em `~/.local/bin`).
- A Intel (`renderD128` = `0000:00:02.0`) é escolhida automaticamente. Se o niri escolher a
  NVIDIA por engano (confira com `ls -l /dev/dri/by-path`), adicione em `core/misc.kdl`:

  ```kdl
  debug {
      render-drm-device "/dev/dri/renderD128"
  }
  ```

## Notas

- **Monitores:** rode `niri msg outputs` para ver os nomes. Para VRR no monitor, adicione
  `variable-refresh-rate on-demand=true` no bloco `output` (os jogos já pedem VRR pela regra em
  `apps/steam-games.kdl`).
- **Backdrop do overview:** requer `[backdrop] enabled = true` no Noctalia (camada
  `noctalia-backdrop`, wallpaper com blur + tint). Para voltar ao wallpaper nítido, troque o
  match para `namespace="^noctalia-wallpaper"`.
- **`honor-xdg-activation-with-invalid-serial`** (em `debug`): permite que as ações de
  notificação do Noctalia ativem janelas.
- **Jogos:** a regra cobre `steam_app_*`, `gamescope` e `*.exe` (Proton/Wine): tela cheia,
  sem cantos arredondados e com VRR.
- **Mod+Escape** libera os atalhos quando um jogo ou VM captura o teclado.

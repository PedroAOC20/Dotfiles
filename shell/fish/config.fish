if status is-interactive
    fastfetch
end

# =============
# Configuracoes de desenvolvimento
# =============

fish_add_path -g $HOME/.local/bin
mise activate fish | source

set -gx EDITOR hx
set -gx VISUAL hx

# ===============
# inicializadores
# ===============
starship init fish | source

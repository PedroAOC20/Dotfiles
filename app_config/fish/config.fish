if status is-interactive
    fastfetch
end

# =============
# Configuracoes de desenvolvimento
# =============

mise activate fish | source

# ===============
# inicializadores
# ===============
starship init fish | source

set -gx EDITOR nvim
set -gx VISUAL nvim
mise activate fish | source

# Minimal fallback if zsh does not work.

# environment variables
# shellcheck source=/dev/null
. ~/.config/shell/environment

HISTSIZE=10000

# load spack and module environment; its exported vars must exist before the
# zsh exec in .bash_profile (functions are lost at exec, vars are inherited)
# shellcheck source=/dev/null
[ -f /opt/spack/share/spack/setup-env.sh ] && . /opt/spack/share/spack/setup-env.sh

# site hooks, e.g. MUSICA
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        # shellcheck source=/dev/null
        [ -f "$rc" ] && . "$rc"
    done
    unset rc
fi

# fallback aliases
command -v eza > /dev/null 2>&1 || alias l='ls --almost-all --human-readable -l'

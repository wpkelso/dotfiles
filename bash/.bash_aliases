alias lsd='lsd'
alias ls='lsd'
alias ll='lsd -AlF'
alias la='lsd -A'
alias l='lsd -CF'
alias lt='lsd --tree'

alias cat='bat'

alias bathelp='bat --plain --language=help'
help() {
    "$@" --help 2>&1 | bathelp
}

#!/bin/sh

# Detect the current shell 
## fzf will not work with zsh with this command, see the install directions
SHELL=bash

# Aliases
alias cd="z"

# Shell Sourcing
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
[ -f "$HOME/.atuin/bin/env" ] && . "$HOME/.atuin/bin/env"
[ -f "$HOME/.fzf.bash" ] && . "$HOME/.fzf.bash"

# Initializations
eval "$(fzf --bash)"
eval "$(zoxide init "$SHELL")"
eval "$(starship init "$SHELL")"
eval "$(atuin init "$SHELL")"

#!/bin/sh

# Requires:
## vim
## tmux
## curl
## git
## A Nerd Font

exists() {
    command -v "$1" >/dev/null 2>&1
}

# Setup
## vim
if [ ! -f ~/.vimrc ]; then
    echo "Configuring vim..."
    cp .vimrc ~/.vimrc
fi

## tmux
if [ ! -f ~/.config/tmux/tmux.conf ]; then
    echo "Configuring tmux..."
    mkdir -p ~/.config/tmux
    cp tmux.conf ~/.config/tmux/tmux.conf
fi

# Installations
## cargo
if ! exists cargo; then
    echo "Installing cargo..."
    curl https://sh.rustup.rs -sSf | sh -s -- -y
    . "$HOME/.cargo/env"
fi

## zoxide
if ! exists zoxide; then
    echo "Installing zoxide..."
    cargo install zoxide
fi

## starship
if ! exists starship; then
    echo "Installing starship..."
    curl -sS https://starship.rs/install.sh | sh -s -- --yes
fi

if [ ! -f ~/.config/starship.toml ]; then
    mkdir -p ~/.config
    cp ./starship.toml ~/.config/starship.toml
fi

## atuin
if ! exists atuin; then
    echo "Installing atuin..."
    curl --proto '=https' --tlsv1.2 -LsSf https://setup.atuin.sh | sh
fi

## fzf
if [ ! -d ~/.fzf ] && ! exists fzf; then
    echo "Installing fzf..."
    git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
    ~/.fzf/install --all
fi

echo "Make sure to add shell-startup.sh to your ~/bashrc."

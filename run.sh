#!/usr/bin/env bash

stow -Rv helix images kitty yazi bat nix dms bash fastfetch fish ghostty tmux niri mangowm nushell nvim starship

# 4. fonts
mkdir -p ~/.local/share/fonts
cp -r ~/.dotfiles/Fonts/MapleMono-NF-unhinted/* ~/.local/share/fonts/
fc-cache -fv

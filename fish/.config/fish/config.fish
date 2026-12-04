if status is-interactive
    # Commands to run in interactive sessions can go here

    set -g fish_greeting ""
    set -x EDITOR (command -v hx; or command -v helix)
    set -x VISUAL $EDITOR

    # Alias

    alias ff fzf

    alias cd z
    alias cdf zi
    alias grep rg

    alias ls "eza --long --icons --group-directories-first"
    alias lsa "ls -a"
    alias lt "eza --long --icons --tree --level=2"
    alias lta "lt -a"

    # Sources
    command -q direnv; and direnv hook fish | source
    starship init fish | source
    zoxide init fish | source
end

set -gx PATH /home/grim/.local/bin $PATH

# Created by `pipx` on 2026-02-13 14:56:16
set PATH $PATH /home/skarr/.local/bin

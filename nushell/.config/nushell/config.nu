# config.nu
#
# Installed by:
# version = "0.108.0"
#
# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html
#
# Nushell sets "sensible defaults" for most configuration settings, 
# so your `config.nu` only needs to override these defaults if desired.
#
# You can open this file in your default editor using:
#     config nu
#
# You can also pretty-print and page through the documentation for configuration
# options using:
#     config nu --doc | nu-highlight | less -R

$env.config = {
    show_banner: false  
}

# Aliases

alias ff = fzf
alias grep = rg

alias cd = z
alias cdf = zi

alias lsa = ls -a 
alias lsl = ls -l

# Functions

def ll [path?: string] {
    if ($path == null) { ls | sort-by type } else { ls $path | sort-by type }
}

def la [path?: string] {
    if ($path == null) { ls -a | sort-by type } else { ls $path | sort-by type }
}


# Starship
mkdir ($nu.data-dir | path join "vendor/autoload")
starship init nu | save -f ($nu.data-dir | path join "vendor/autoload/starship.nu")

# Zoxide 

source "~/.cargo/env.nu"

# direnv: per-project nix devShells (replaces mise)
$env.config.hooks.pre_prompt = ($env.config.hooks.pre_prompt? | default [] | append {||
    if (which direnv | is-empty) { return }
    direnv export json | from json | default {} | load-env
    if 'ENV_CONVERSIONS' in $env and 'PATH' in $env.ENV_CONVERSIONS {
        $env.PATH = do $env.ENV_CONVERSIONS.PATH.from_string $env.PATH
    }
})

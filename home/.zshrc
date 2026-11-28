# history
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_ALL_DUPS HIST_REDUCE_BLANKS SHARE_HISTORY INC_APPEND_HISTORY AUTO_CD INTERACTIVE_COMMENTS

# PATH, SECLISTS and the cheat alias, taken from the bash setup
source <(grep -E '^(export|alias cheat)' ~/.bashrc)
export EDITOR=nvim

# completion
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# keys
bindkey -e
bindkey '^[[A' up-line-or-search
bindkey '^[[B' down-line-or-search
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[3~' delete-char
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

# aliases
alias ls='eza --icons --group-directories-first'
alias ll='eza -lah --icons --group-directories-first --git'
alias lt='eza --tree --level=2 --icons'
alias cat='bat --paging=never --style=plain'
alias grep='grep --color=auto'
alias ..='cd ..'
alias update='sudo pacman -Syu'

# fzf (Ctrl+R history, Ctrl+T files) and zoxide (z folder)
export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border --color=bg+:#12301a,fg+:#e6efe8,hl:#7ce000,hl+:#7ce000,pointer:#7ce000,prompt:#7ce000,info:#6b7d70,border:#243026"
command -v fzf >/dev/null && source <(fzf --zsh)
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# prompt
eval "$(starship init zsh)"

# suggestions and highlighting (highlighting must come last)
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#4d5f52'
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
ZSH_HIGHLIGHT_STYLES[command]='fg=#7ce000'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#7ce000'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#7ce000'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#e0503a'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#e0b030'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#e0b030'

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ── Environment ──────────────────────────
# export PATH="$HOME/.local/bin:$PATH"
export TERM="xterm-256color"
export EDITOR="nvim"
export VISUAL="nvim"
export MANPAGER="bat -l man -p"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"

export FZF_DEFAULT_COMMAND="fd --type f --hidden --follow --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type d --hidden --follow --exclude .git"
export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border --info=inline"


# ── Node & NVM ───────────────────────────
export NVM_DIR="$HOME/.nvm"
if [ -d "$NVM_DIR/versions/node" ]; then
  NODE_VER=$(find "$NVM_DIR/versions/node" -mindepth 1 -maxdepth 1 -type d | sort -V | tail -n 1)
  [ -n "$NODE_VER" ] && export PATH="$NODE_VER/bin:$PATH"
fi
if [ -s "$NVM_DIR/nvm.sh" ]; then
  nvm() {
    unset -f nvm
    \. "$NVM_DIR/nvm.sh"
    nvm "$@"
  }
fi

# export NVM_DIR="$HOME/.nvm"
# [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
# [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"


# ── History Settings ─────────────────────
HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000
setopt appendhistory
setopt sharehistory
setopt inc_append_history
setopt hist_ignore_all_dups
setopt hist_ignore_space
setopt hist_expire_dups_first
setopt hist_find_no_dups
setopt hist_reduce_blanks


# ── Shell Behavior ───────────────────────
setopt numeric_glob_sort
setopt nobeep
setopt interactive_comments


# ── Hotkeys & Smart Search ───────────────
autoload -U up-line-or-beginning-search
autoload -U down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey -e
bindkey "${terminfo[kcuu1]}" up-line-or-beginning-search
bindkey "${terminfo[kcud1]}" down-line-or-beginning-search
bindkey '^F' autosuggest-accept
bindkey '^[[1;3C' forward-word
bindkey "^[k" up-line-or-beginning-search
bindkey "^[j" down-line-or-beginning-search
bindkey '^[[Z' reverse-menu-complete
bindkey -r '^L'
bindkey -r '^J'


# ── Autocompletion & FZF Config ──────────
autoload -Uz compinit
if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.m+1) ]]; then
  compinit
else
  compinit -C
fi
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always $realpath'
zstyle ':fzf-tab:complete:ls:*' fzf-preview 'cat $realpath'


# ── Plugins & Init ───────────────────────
# export STARSHIP_CONFIG="~/.config/starship/starship.toml"
# eval "$(starship init zsh)"

eval "$(uv generate-shell-completion zsh)"
eval "$(uvx --generate-shell-completion zsh)"

# Современный fzf вместо устаревших путей /usr/share/doc
if command -v fzf >/dev/null 2>&1; then
  eval "$(fzf --zsh)"
fi
# source /usr/share/doc/fzf/examples/key-bindings.zsh
# source /usr/share/doc/fzf/examples/completion.zsh
# modules
source ~/.aliases.zsh
# local plugins
source ~/.zsh_plgs/fzf-tab/fzf-tab.plugin.zsh
source ~/.zsh_plgs/powerlevel10k/powerlevel10k.zsh-theme
source ~/.zsh_plgs/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh_plgs/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

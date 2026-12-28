 # --- zinit -----------------------------------------------------------------
typeset -g ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
if [[ ! -f "${ZINIT_HOME}/zinit.zsh" ]]; then
    command mkdir -p "${ZINIT_HOME:h}"
    command git clone --depth 1 https://github.com/zdharma-continuum/zinit.git "${ZINIT_HOME}"
fi
source "${ZINIT_HOME}/zinit.zsh"

# eza читает ~/.config/eza/theme.yml. LS_COLORS его перекрывает.
unset LS_COLORS
unset EZA_COLORS

# prompt theme powerlevel10k
zinit ice depth=1 
zinit light romkatv/powerlevel10k

zinit light zdharma-continuum/fast-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions

autoload -Uz compinit && compinit

# to customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

bindkey -v
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward

# history
HISTSIZE=5000
HISTFILE=$HOME/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

export PATH=$HOME/.local/bin:$PATH
# completions
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# aliases
alias ls='eza -a --icons=auto --group-directories-first'
alias ll='eza -lh --icons=auto --git --group-directories-first --time-style=long-iso'
alias la='eza -lah --icons=auto --git --group-directories-first'
alias lt='eza -T --icons=auto --git-ignore --group-directories-first'
alias lta='eza -Ta --icons=auto --group-directories-first'

alias vim='nvim .'
alias shutdown="pkill helium; shutdown"
alias ..='cd ..'

# Shell integration
eval "$(fzf --zsh)"

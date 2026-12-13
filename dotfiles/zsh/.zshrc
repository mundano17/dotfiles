HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE

ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"

autoload -Uz compinit && compinit
zinit cdreplay -q
zstyle ':completion:*' menu select

source <(fzf --zsh)
zinit light Aloxaf/fzf-tab

source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

alias un='paru -Qqe | fzf --multi --preview "paru -Qi {}" | xargs -ro paru -Rns'
alias in='paru -Slq | fzf --multi --preview "paru -Si {}" | xargs -ro paru -S'
alias ina='paru -Ssq | fzf --multi --preview "paru -Si {}" | xargs -ro paru -S'

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"

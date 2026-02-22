# Starship Config
eval "$(starship init zsh)"

# Auto-start tmux
if command -v tmux &> /dev/null && [ -z "$TMUX" ]; then
  tmux attach -t main || tmux new -s main
fi


# Meta/Alt + Arrow keys in kitty: jump to line start/end
bindkey '^[[1~' beginning-of-line
bindkey '^[[4~' end-of-line

# ctrl + Arrow keys in kitty: jump to next word type shi
bindkey '^[[1;5D' backward-word
bindkey '^[[1;5C' forward-word

# delete key
bindkey '^[[3~' delete-char

# Turn off bell sound
setopt NO_BEEP

# Commands
## Neovim as Vim
	alias vim="nvim"
	alias vi="nvim"
## xdg-open
  alias open="xdg-open"
## la
  alias la="ll -a"
## cdir
cdir() {
  if [ $# -lt 1 ]; then
    echo "Usage: cdir <path>"
    return 2
  fi
  mkdir -p -- "$1" && cd -- "$1"
}




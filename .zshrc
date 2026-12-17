export ZSH="$HOME/.oh-my-zsh"

fpath+=($HOME/.zsh/pure)
autoload -U promptinit; promptinit
prompt pure

plugins=(
	git 
	sudo
	zsh-autosuggestions
	zsh-syntax-highlighting
)

export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8   

if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR="vim"
else
  export EDITOR="nvim"
fi

alias ll="ls -alF"
alias la="ls -A"
alias ls="ls -CF"

alias grep="grep --color=auto"

alias vi="nvim"
alias vim="nvim"

alias ga="git add $1"
alias gs="git status"

alias ff="fastfetch"
alias vnv="source .venv/bin/activate"

function open() {
	nvim "$(fzf --walker=file,hidden --walker-skip .git)"
}

function goto() {
	cd "$(fzf --walker=dir,hidden --walker-skip .git)"
}

alias clock="watch -n 1 -t date"

# . "$HOME/.local/bin/env"

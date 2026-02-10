#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

eval "$(starship init bash)"

PS1='[\u@\h \W]\$ '

export EDITOR='nvim'

alias c=clear
alias ls='ls --color=auto'
alias ll="ls -l --color=auto"
alias la="ls -la --color=auto"
alias v="nvim"
alias zs="source $HOME/.bashrc"
alias zv="$EDITOR $HOME/.bashrc"
alias lg="lazygit"
alias grep='grep --color=auto'

function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd <"$tmp"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}

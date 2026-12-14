#!/usr/bin/env bash

# Environment
export PATH="$(cygpath -Wu)/System32/OpenSSH:$HOME/.local/bin:$(cygpath -F 38)/Git/cmd:$(cygpath -F 38)/aeos:$HOME/.cargo/bin:$(cygpath -F 28)/Microsoft/WindowsApps:$PATH"
export MSYS=winsymlinks:nativestrict
export GREP_COLORS='mt=4;34'
export LS_COLORS='rs=0:fi=37:di=37:ln=90:ex=34:pi=37:so=37:bd=37:cd=37:or=31:mi=31:su=37:sg=37:tw=37:ow=37:st=37'
export EDITOR='emacs -nw'
export VISUAL='emacsclient -c -a emacs'
export BAT_THEME=dustveil

# Aliases
alias ls='ls -F --color=auto --group-directories-first'
alias la='ls -lah'
[[ -x /usr/bin/tree ]] && alias lt="tree -C -a -L 2 --dirsfirst -I '.*'"
command -v trash >/dev/null && alias rm='trash'
alias c='clear'
command -v fastfetch >/dev/null && alias ff='fastfetch && echo'
alias em='emacsclient -t --alternate-editor='
alias ..="echo 'cd ..'; cd .."
alias hl='rg --passthru'
alias ga='git add'
alias gaa='git add --all'
alias gb='git branch'
alias gcl='git clone'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gc='git commit --verbose'
alias gcm='git commit -m'
alias gm='git merge'
alias gd='git diff'
alias gf='git fetch'
alias gl='git pull'
alias gp='git push'
alias gst='git status'
alias gss='git status --short'
alias gsw='git switch'
alias e='emacs -nw'
alias ff='fastfetch'

fh() {
  local selection
  selection=$(history | fzf --tac | sed 's/^[[:space:]]*[0-9]*[[:space:]]*//') || return
  printf '%s' "$selection" | clip.exe
}

# Shell Options
shopt -s cdspell
shopt -s checkwinsize
shopt -s extglob
shopt -s autocd 2>/dev/null || true
shopt -s dirspell 2>/dev/null || true
shopt -s histappend
shopt -s cmdhist
shopt -s lithist
shopt -s progcomp_alias

eval "$(zoxide init bash)"

# Why is this on by default?
stty -ixon

# History
HISTFILE="$HOME/.bash_history"
HISTSIZE=50000
HISTFILESIZE=50000
HISTCONTROL=ignoreboth:erasedups

# Completion
if [[ -r $HOME/.config/bash/completions.bash ]]; then
  . "$HOME/.config/bash/completions.bash"
fi

# fzf settings
export FZF_DEFAULT_OPTS="
  --color=fg:#e2e2e2
  --color=fg+:#f4f4f4
  --color=bg:#1b1b1b
  --color=bg+:#525252
  --color=hl:#d6c99a
  --color=hl+:#e6d9ac
  --color=info:#818181
  --color=marker:#d6c99a
  --color=prompt:#e2e2e2
  --color=spinner:#818181
  --color=pointer:#f4f4f4
  --color=header:#e2e2e2
  --color=border:#494949
  --color=query:#e2e2e2
  --color=gutter:#1b1b1b
  --highlight-line
  --info=inline-right
  --layout=reverse
  --pointer='█'
  --scrollbar='▌'
  --multi
  --border=top
"

# Prompt
git_prompt_segment() {
  local output line
  local branch=''
  local ahead=0
  local behind=0
  local dirty=0

  output=$(git status --porcelain=v2 --branch 2>/dev/null) || return

  while IFS= read -r line; do
    case $line in
      '# branch.head '*)
        branch=${line#'# branch.head '}
        ;;

      '# branch.ab '*)
        local ab=${line#'# branch.ab '}
        local a b
        read -r a b <<<"$ab"
        ahead=${a#+}
        behind=${b#-}
        ;;

      *)
        if [[ -n $line && $line != \#* && $line != \!* ]]; then
          dirty=1
        fi
        ;;
    esac
  done <<<"$output"

  if [[ $branch == '(detached)' ]]; then
    branch=$(git rev-parse --short HEAD 2>/dev/null) || return
  fi

  printf ' %s' "$branch"

  ((ahead > 0)) && printf ' ⇡%d' "$ahead"
  ((behind > 0)) && printf ' ⇣%d' "$behind"
  ((dirty)) && printf ' *'
  return 0
}

venv_prompt_name() {
  local key value

  [[ -r $VIRTUAL_ENV/pyvenv.cfg ]] || return 1

  while IFS='=' read -r key value; do
    key=${key//[[:space:]]/}

    if [[ $key == prompt ]]; then
      value=${value#"${value%%[![:space:]]*}"}
      value=${value%"${value##*[![:space:]]}"}

      printf '%s' "$value"
      return
    fi
  done <"$VIRTUAL_ENV/pyvenv.cfg"
}

make_prompt() {
  local status=$1
  local reset=$'\e[0m'
  local bold=$'\e[1m'
  local error=$'\e[38;2;194;149;147m'
  local primary=$'\e[38;2;226;226;226m'
  local secondary=$'\e[38;2;129;129;129m'
  local bright_secondary=$'\e[38;2;214;201;154m'
  local tertiary=$'\e[38;2;226;226;226m'
  local muted=$'\e[38;2;110;110;110m'
  local info=$'\e[38;2;142;142;142m'
  local host=$'\e[38;2;129;129;129m'
  local git_segment=''
  local status_segment=''
  local venv_segment=''
  local jobs_segment=''

  if _prompt_git_text=$(git_prompt_segment); then
    git_segment=" \[${tertiary}\]"'${_prompt_git_text}'"\[${reset}\]"
  fi

  if ((status != 0)); then
    status_segment=" \[${error}\] ${status}\[${reset}\]"
  fi

  if [[ -n ${VIRTUAL_ENV:-} ]]; then
    _prompt_venv_text=$(venv_prompt_name)
    [[ -n $_prompt_venv_text ]] || _prompt_venv_text=${VIRTUAL_ENV##*/}
    venv_segment=" \[${secondary}\] "'${_prompt_venv_text}'"\[${reset}\]"
  fi

  local job_count
  job_count=$(jobs -p | wc -l)

  if ((job_count > 0)); then
    jobs_segment=" \[${info}\]󱑞 ${job_count}\[${reset}\]"
  fi

  PS1="\[${primary}${bold}\]\w\[${reset}\]"
  PS1+="${git_segment}"
  PS1+="${venv_segment}"
  PS1+="${jobs_segment}"
  PS1+=" \[${muted}\]• \[${host}\]\h\[${reset}\]"
  PS1+="${status_segment}"
  PS1+="\n\[${bright_secondary}${bold}\]❯\[${reset}\] "
}

_prompt_command() {
  local status=$?

  history -a
  history -n
  make_prompt "$status"

  return "$status"
}

if [[ " ${PROMPT_COMMAND[*]-} " != *' _prompt_command '* ]]; then
  PROMPT_COMMAND=(_prompt_command "${PROMPT_COMMAND[@]}")
fi

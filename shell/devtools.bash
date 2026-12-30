# Dev shortcuts, loaded by getsuga.bash
# Type `dev` to list everything in here.

# --- shell behaviour ---
shopt -s checkwinsize
shopt -s autocd globstar cdspell 2>/dev/null   # type a folder name to cd; ** matches subfolders

# --- tool defaults ---
command -v direnv >/dev/null && eval "$(direnv hook bash)"
command -v delta >/dev/null && export GIT_PAGER=delta
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_DEFAULT_OPTS='--height=40% --layout=reverse --border --color=fg:#c8d3f5,hl:#65bcff,fg+:#c8d3f5,bg+:#2d3f76,hl+:#65bcff,info:#c099ff,prompt:#65bcff,pointer:#ff757f,marker:#c3e88d,spinner:#ff757f,header:#ff966c,border:#589ed7'
export BAT_THEME='tokyonight_moon'
export MANROFFOPT=-c MANPAGER="sh -c 'col -bx | bat -l man -p'" # coloured man pages
command -v vivid >/dev/null && export LS_COLORS="$(vivid generate tokyonight-moon)"
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --line-range=:200 {}'"

# --- editor ---
command -v nvim >/dev/null && alias v=nvim vim=nvim # Neovim

# --- navigation ---
alias ..='cd ..'            # up one folder
alias ...='cd ../..'        # up two folders
alias reload='exec bash -l' # restart the shell with new config
alias path='echo "$PATH" | tr ":" "\n"' # show PATH one per line

# --- git ---
alias g=git                 # git
alias gs='git status -sb'   # short status
alias gd='git diff'         # unstaged changes
alias gds='git diff --staged' # staged changes
alias gl='git log --oneline --graph --decorate -20' # recent history
alias lg=lazygit            # git UI

# --- docker ---
alias d=docker              # docker
alias dc='docker compose'   # docker compose
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"' # running containers
alias lzd=lazydocker        # docker UI

# --- kubernetes ---
alias k=kubectl             # kubectl
alias kgp='kubectl get pods' # list pods
alias kga='kubectl get all' # list common resources
alias kd='kubectl describe' # describe a resource
alias kl='kubectl logs -f'  # follow logs
alias kx=kubectx            # switch cluster
alias kn=kubens             # switch namespace

# --- terraform ---
alias tf=terraform          # terraform
alias tfi='terraform init'  # init
alias tfp='terraform plan'  # plan
alias tfv='terraform validate' # validate
alias tff='terraform fmt -recursive' # format

# --- functions ---
mkcd() { mkdir -p -- "$1" && cd -- "$1"; } # make a folder and enter it

port() { # what is using a port: port 8080
  [[ $1 ]] || { echo "usage: port <number>"; return 1; }
  lsof -nP -iTCP:"$1" -sTCP:LISTEN
}

ff() { # find a file with preview and open it in $EDITOR
  local f
  f=$(fzf --preview 'bat --color=always --line-range=:200 {}') && "${EDITOR:-nano}" "$f"
}

dsh() { # shell into a container: dsh <name>
  [[ $1 ]] || { echo "usage: dsh <container>"; return 1; }
  docker exec -it "$1" sh -c 'command -v bash >/dev/null && exec bash || exec sh'
}

dev() { # list these shortcuts
  grep -E '^(# ---|alias |[a-z]+\(\))' ~/.config/final-getsuga/devtools.bash | bat -l bash --style=plain --paging=never
}

# --- web search (opens your browser) ---
_web() { # _web <url prefix> <words...>
  local u=$1; shift
  [[ $* ]] || { echo "usage: ${FUNCNAME[1]} <words>"; return 1; }
  open "$u$(jq -rn --arg q "$*" '$q|@uri')"
}
google() { _web 'https://www.google.com/search?q=' "$@"; } # google terraform s3 backend
ddg() { _web 'https://duckduckgo.com/?q=' "$@"; } # DuckDuckGo
so() { _web 'https://stackoverflow.com/search?q=' "$@"; } # Stack Overflow
ghs() { _web 'https://github.com/search?type=repositories&q=' "$@"; } # GitHub repos
yt() { _web 'https://www.youtube.com/results?search_query=' "$@"; } # YouTube

# --- tab completion for the short names ---
command -v aws_completer >/dev/null && complete -C aws_completer aws
declare -F __start_kubectl >/dev/null && complete -o default -F __start_kubectl k
declare -F __git_complete >/dev/null && __git_complete g git
declare -F __start_docker >/dev/null && complete -o default -F __start_docker d
command -v terraform >/dev/null && complete -C "$(type -P terraform)" tf

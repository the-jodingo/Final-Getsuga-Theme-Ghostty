# Final Getsuga shell setup: prompt, autosuggestions, shortcuts.
# Source this as the LAST line of ~/.bashrc.
[[ $- != *i* ]] && return
(( BASH_VERSINFO[0] >= 5 )) || return   # macOS's own bash 3.2 is too old

G=~/.config/final-getsuga
[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"
[[ -x /usr/local/bin/brew ]] && eval "$(/usr/local/bin/brew shellenv)"
export STARSHIP_CONFIG=$G/starship.toml

HISTSIZE=100000
HISTFILESIZE=200000
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend
bind -f "$G/inputrc"

# tab completion for git, brew, kubectl, etc.
[[ -r $HOMEBREW_PREFIX/etc/profile.d/bash_completion.sh ]] && . "$HOMEBREW_PREFIX/etc/profile.d/bash_completion.sh"

# ble.sh: fish-style autosuggestions + syntax highlighting (attached at end of file)
[[ -f ~/.local/share/blesh/ble.sh ]] && source ~/.local/share/blesh/ble.sh --noattach --rcfile "$G/blerc"

eval "$(starship init bash)"
eval "$(zoxide init bash)"
if [[ ${BLE_VERSION-} ]]; then
  ble-import -d integration/fzf-completion
  ble-import -d integration/fzf-key-bindings
  _ble_contrib_fzf_git_config=key-binding   # Ctrl+G then Ctrl+B branches, Ctrl+F files, Ctrl+H commits
  ble-import -d integration/fzf-git
else
  eval "$(fzf --bash)"
fi

source "$G/devtools.bash"   # type `dev` to list the shortcuts

alias ls='eza --icons=auto --group-directories-first'
alias ll='eza -lah --icons=auto --git --group-directories-first'
alias lt='eza --tree --level=2 --icons=auto'

# system summary when a Ghostty window or tab opens
if [[ $TERM_PROGRAM == ghostty && -z ${TMUX-} && -z ${FASTFETCH_SHOWN-} ]]; then
  export FASTFETCH_SHOWN=1
  fastfetch -c "$G/fastfetch.jsonc"
fi
unset G

# keep last: attach ble.sh
[[ ${BLE_VERSION-} ]] && ble-attach

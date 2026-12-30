#!/bin/bash
# Final Getsuga theme for Ghostty (macOS).
#   ./install.sh           Ghostty, font and theme
#   ./install.sh --shell   the same, plus the bash prompt, autosuggestions and shortcuts
set -euo pipefail
cd "$(dirname "$0")"

case "${1-}" in ''|--shell) ;; *) echo "usage: ./install.sh [--shell]" >&2; exit 2 ;; esac
[[ $(uname) == Darwin ]] || { echo "This installer is for macOS. See 'Linux' in README.md." >&2; exit 1; }
command -v brew >/dev/null || { echo "Install Homebrew first: https://brew.sh" >&2; exit 1; }

STAMP=$(date +%Y%m%d-%H%M%S)
put() { # put <source> <destination>: copy, keeping a backup of a different existing file
  mkdir -p "$(dirname "$2")"
  if [[ -e $2 ]] && ! cmp -s "$1" "$2"; then
    cp -p "$2" "$2.backup-$STAMP"
    echo "Backed up $2 to $2.backup-$STAMP"
  fi
  cp "$1" "$2"
}

[[ -d /Applications/Ghostty.app ]] || brew install --cask ghostty
compgen -G "$HOME/Library/Fonts/JetBrainsMonoNerdFontMono-*" >/dev/null || brew install --cask font-jetbrains-mono-nerd-font

D=$HOME/.config/ghostty
for f in config ichigo.jpg focus-fade.glsl "themes/Final Getsuga"; do put "ghostty/$f" "$D/$f"; done

if [[ ${1-} == --shell ]]; then
  brew install bash bash-completion@2 starship zoxide direnv fzf eza bat fd git-delta fastfetch jq vivid lazygit
  T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
  if [[ ! -f $HOME/.local/share/blesh/ble.sh ]]; then
    curl -fsSL https://github.com/akinomyoga/ble.sh/releases/download/nightly/ble-nightly.tar.xz | tar xJf - -C "$T"
    "$(brew --prefix)/bin/bash" "$T/ble-nightly/ble.sh" --install "$HOME/.local/share"
  fi
  BAT=$HOME/.config/bat/themes/tokyonight_moon.tmTheme
  if [[ ! -f $BAT ]]; then
    curl -fsSL -o "$T/bat" https://raw.githubusercontent.com/folke/tokyonight.nvim/main/extras/sublime/tokyonight_moon.tmTheme
    put "$T/bat" "$BAT"
    "$(brew --prefix)/bin/bat" cache --build
  fi
  for f in shell/*; do put "$f" "$HOME/.config/final-getsuga/${f#shell/}"; done
  printf 'command = %s/bin/bash --login\nshell-integration = bash\n' "$(brew --prefix)" > "$T/shell.conf"
  put "$T/shell.conf" "$D/shell.conf"

  # Only add lines to your own startup files, never replace them
  LINE='source ~/.config/final-getsuga/getsuga.bash'
  grep -qxF "$LINE" ~/.bashrc 2>/dev/null || printf '\n%s\n' "$LINE" >> ~/.bashrc
  # bash reads only the first of these that exists
  P=$HOME/.bash_profile
  for f in ~/.bash_profile ~/.bash_login ~/.profile; do [[ -f $f ]] && { P=$f; break; }; done
  grep -q '\.bashrc' "$P" 2>/dev/null || printf '\n[ -f ~/.bashrc ] && . ~/.bashrc\n' >> "$P"
fi

for f in "$HOME/Library/Application Support/com.mitchellh.ghostty/"config{,.ghostty} "$D/config.ghostty"; do
  [[ ! -s $f ]] || echo "Note: Ghostty also reads '$f', and its settings can override this theme."
done
/Applications/Ghostty.app/Contents/MacOS/ghostty +validate-config --config-file="$D/config"
echo "Done. Quit Ghostty with Cmd+Q and open it again."

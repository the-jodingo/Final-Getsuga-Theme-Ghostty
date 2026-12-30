# Final Getsuga Theme Ghostty

A dark [Ghostty](https://ghostty.org) theme inspired by Ichigo's Final Getsuga Tensho in *Bleach*: Tokyo Night Moon colours on near-black, see-through blur, and a soft fade when you switch tabs or splits.

![Ghostty with the Final Getsuga theme and the matching prompt](screenshots/startup.png)

*Shown with the optional shell setup (`./install.sh --shell`), which adds the coloured prompt.*

## Install on a Mac

Works on a fresh Mac or with an existing Ghostty. You need [Homebrew](https://brew.sh).

```bash
git clone https://github.com/the-jodingo/Final-Getsuga-Theme-Ghostty.git
cd Final-Getsuga-Theme-Ghostty
./install.sh
```

Then quit Ghostty with `Cmd+Q` and open it again.

This installs Ghostty and the JetBrainsMono Nerd Font if they are missing, then copies the theme to `~/.config/ghostty`. If you already have a config there, it is saved next to the new one as `config.backup-<date>`.

### Optional: the full shell setup

```bash
./install.sh --shell
```

This also makes Ghostty open Homebrew's bash (instead of zsh) with:

- a matching [Starship](https://starship.rs) prompt
- grey autosuggestions and coloured commands as you type ([ble.sh](https://github.com/akinomyoga/ble.sh))
- file icons, fuzzy search and a system summary in new windows
- short commands for git, Docker, Kubernetes and Terraform: type `dev` to list them

It adds one line to `~/.bashrc`, and one to your bash login file if that doesn't load `~/.bashrc` yet. Nothing in them is replaced. The first launch takes a few extra seconds.

## Install by hand

1. Install [Ghostty](https://ghostty.org/download) and the [JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads).
2. Back up `~/.config/ghostty/config` if you have one.
3. From this repo's folder, run:

   ```bash
   mkdir -p ~/.config/ghostty
   cp -R ghostty/. ~/.config/ghostty/
   ```

4. Restart Ghostty.

**Linux:** use these steps. The Mac-only settings have no effect, and `cmd` in the shortcuts is the Super key. I have only tested this theme on macOS.

**Only want the colours?** Copy `ghostty/themes/Final Getsuga` to `~/.config/ghostty/themes/` and put `theme = Final Getsuga` in your own config.

## Shortcuts

| Keys | Action |
|---|---|
| `Cmd+D` | Split right |
| `Cmd+Shift+D` | Split down |
| `Cmd+Shift+Enter` | Zoom the current split |
| Ctrl + backtick | Drop-down terminal from any app (macOS asks for Accessibility permission) |
| `Cmd+Shift+,` | Reload the config |

## Make it yours

Edit `~/.config/ghostty/config`:

| Setting | What it changes |
|---|---|
| `background-image` | The picture. Point it at any PNG or JPEG. |
| `background-image-opacity` | How strong the picture is. Lower is easier to read. |
| `background-opacity`, `background-blur` | How see-through the window is |
| `font-size` | Text size |
| `custom-shader` | The fade. Delete the line to turn it off. |

## If something looks wrong

- **Boxes or question marks instead of icons:** the Nerd Font is missing. Install it and restart Ghostty.
- **The theme doesn't show:** Ghostty also reads `config.ghostty` in the same folder, and `~/Library/Application Support/com.mitchellh.ghostty/`. Settings there can override this theme.
- **Check for mistakes:** run `ghostty +validate-config`.

## Uninstall

Copy your `config.backup-<date>` back over `~/.config/ghostty/config`, or delete that file for Ghostty's defaults. If you used `--shell`, also delete `~/.config/ghostty/shell.conf` and the `final-getsuga` line in `~/.bashrc`.

## Credits

- Colours: [Tokyo Night](https://github.com/folke/tokyonight.nvim) (Moon) by folke
- *Bleach* and its characters belong to Tite Kubo and their publishers. This is an unofficial fan project. I didn't make the background picture; if it's yours, open an issue and I'll credit or remove it.

## License

Free for everyone to use, change and share under the [MIT License](LICENSE). The one exception is the background picture, `ghostty/ichigo.jpg` (also visible in the screenshots), which belongs to its owners and isn't covered by that license.

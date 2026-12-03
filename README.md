# CyzmiX dotfiles

My personal **Hyprland and Noctalia Shell** setup.

> [!WARNING]
> This repository is intended primarily for personal use. Feel free to change it how ever you like to fit your needs.
 
## System Overview

| Component | Application |
|---|---|
| Compositor | [Hyprland](https://hypr.land/) |
| Desktop shell | [Noctalia](https://noctalia.dev/) |
| Terminal | [Kitty](https://sw.kovidgoyal.net/kitty/) |
| Shell | [Fish](https://fishshell.com/) |
| Browser | Firefox |
| File manager | Dolphin |
| Text editor | [Zed](https://zed.dev/) / [Helix](https://helix-editor.com/) |
| Lock screen | [hyprlock](https://github.com/hyprwm/hyprlock) |
| Idle manager | [hypridle](https://github.com/hyprwm/hypridle) |
| Animated wallpaper | mpvpaper |
| Screen recording | wl-screenrec |
| Session/launcher wrapper | UWSM |
| Font | JetBrains Mono ExtraBold |

## Screenshots

<img width="1920" height="1080" alt="Lock screen" src="https://github.com/user-attachments/assets/2ea741e4-6488-473e-bfd0-af34b33b5690" />
<img width="1920" height="1080" alt="swash-2026-12-03_14:08:15" src="https://github.com/user-attachments/assets/d0ab6695-4298-479a-95ce-80951cc7b633" />
<img width="1920" height="1079" alt="image" src="https://github.com/user-attachments/assets/0403cdb1-c86c-4f22-95f4-98223d950ff2" />


## Required Dependencies

### Desktop

- Hyprland
- Noctalia Shell
- hyprlock
- hypridle
- UWSM or XDG autostart
- hyprpicker
- mpvpaper
- mpv
- Kitty
- Dolphin
- Firefox (Mod Blur)
- btop
- swash
- Quickshell (for the Wallpaper Carousel plugin)
- JetBrains Mono ExtraBold

### System Utilities

- `hyprctl`
- `loginctl`
- `systemctl`
- `dbus-update-activation-environment`
- `pactl`
- `pidof`
- `jq`
- `grep`
- `seq`
- `sleep`
- `awk`
- `pkill`
- `xhost`

### Recording

- wl-screenrec
- PipeWire with PulseAudio compatibility or PulseAudio
- `date`
- `read`
- `kill`
- `wait`

## Installation

Use the installer at [`install.sh`](install.sh). It clones or updates the repository, backs up existing configuration, creates symlinks, sets script permissions, and copies included wallpapers.

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/ItzCyzmiX/dotfiles/refs/heads/main/install.sh)"
```

## Post-install

After installing, add `~/.local/bin` to `PATH` if it is not already present:

```bash
fish_add_path ~/.local/bin
```

For Bash or Zsh:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

For firefox, install [Mod Blur](https://github.com/datguypiko/Firefox-Mod-Blur)

Also, please note that:

- The laptop monitor is initially named `eDP-1`.
- The resolution is configured around 1920×1080.
- Videos are stored under `~/Videos`.
- Pictures are stored under `~/Pictures`.
- UWSM is used to launch applications.

So change those accordingly.

Restart or log out and back into Hyprland after installation.

## Keybindings

`Super` is the main modifier.

| Binding | Action |
|---|---|
| `Super + Return` | Open terminal |
| `Super + E` | Open Dolphin |
| `Super + W` | Open Firefox |
| `Super + C` | Open calculator |
| `Super + Q` | Close active window |
| `Super + F` | Fullscreen |
| `Super + D` | Maximized fullscreen |
| `Super + J` | Toggle split direction |
| `Super + L` | Lock session |
| `Super + Space` | Open launcher |
| `Super + .` | Open emoji launcher |
| `Super + Z` | Open settings |
| `Super + X` | Open control center |
| `Super + A` | Open notifications |
| `Super + V` | Open clipboard |
| `Super + O` | Change wallpaper |
| `Super + Shift + W` | Toggle Wallpaper Carousel |
| `Super + P` | Pick a color |
| `Print` | Capture a region |
| `Super + Print` | Capture the full screen |
| `Super + R` | Start screen recording |
| `Super + T` | Stop screen recording |
| `Super + Tab` | Open window switcher |
| `Alt + Tab` | Cycle windows |
| `Super + Alt + C` | Open session menu |
| `Control + Alt + Delete` | Open btop |

## Updating

```bash
cd ~/dotfiles
git pull
```

or run the install script again.

Symlinked configuration files update immediately. Noctalia plugins and scripts may need to be restarted.

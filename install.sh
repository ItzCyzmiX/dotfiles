#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/ItzCyzmiX/dotfiles.git"
DOTFILES_DIR="${DOTFILES_DIR:-$HOME/dotfiles}"
BACKUP_DIR="${BACKUP_DIR:-$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)}"

info() { printf '\n[INFO] %s\n' "$*"; }
warn() { printf '\n[WARNING] %s\n' "$*"; }

command -v git >/dev/null || {
    echo "Git is required."
    exit 1
}

# update if git repo is found, or else clone it 
if [[ -d "$DOTFILES_DIR/.git" ]]; then
    info "Updating existing dotfiles repository..."
    git -C "$DOTFILES_DIR" pull --ff-only
elif [[ -e "$DOTFILES_DIR" ]]; then
    echo "$DOTFILES_DIR exists but is not a Git repository."
    exit 1
else
    info "Cloning dotfiles..."
    git clone "$REPO_URL" "$DOTFILES_DIR"
fi

# create the needed directories
mkdir -p \
    "$HOME/.config" \
    "$HOME/.local/bin" \
    "$HOME/.local/share" \
    "${XDG_PICTURES_DIR:-$HOME/Pictures}/wallpapers" \
    "${XDG_VIDEOS_DIR:-$HOME/Videos}/wallpapers" \
    "${XDG_VIDEOS_DIR:-$HOME/Videos}/Recordings"

# backs up directories and symlinks them from ./dotfiles to your config
backup_and_link() {
    local source="$1"
    local destination="$2"

    mkdir -p "$(dirname "$destination")"
    
    if [[ -e "$destination" || -L "$destination" ]]; then
        mkdir -p "$BACKUP_DIR"
        local relative="${destination#$HOME/}"
        local backup="$BACKUP_DIR/$relative"

        mkdir -p "$(dirname "$backup")"
        mv "$destination" "$backup"
        warn "Backed up $destination to $backup"
    fi

    ln -s "$source" "$destination"
    info "Linked $destination"
}

backup_and_link "$DOTFILES_DIR/.config/hypr" "$HOME/.config/hypr"
backup_and_link "$DOTFILES_DIR/.config/noctalia" "$HOME/.config/noctalia"
backup_and_link "$DOTFILES_DIR/.config/fish" "$HOME/.config/fish"
backup_and_link "$DOTFILES_DIR/.config/helix" "$HOME/.config/helix"
backup_and_link "$DOTFILES_DIR/.config/zed" "$HOME/.config/zed"
backup_and_link "$DOTFILES_DIR/.local/share/noctalia" "$HOME/.local/share/noctalia"

# copies the lock screen and recording scripts and makes them executable
for script in lock-live.sh record; do
    local_source="$DOTFILES_DIR/.local/bin/$script"
    local_destination="$HOME/.local/bin/$script"

    [[ -f "$local_source" ]] || {
        warn "Missing $local_source"
        continue
    }

    if [[ -e "$local_destination" || -L "$local_destination" ]]; then
        mkdir -p "$BACKUP_DIR"
        mv "$local_destination" "$BACKUP_DIR/$script"
        warn "Backed up $local_destination"
    fi

    ln -s "$local_source" "$local_destination"
    chmod +x "$local_source"
    info "Installed $script"
done

# copies animated and static wallpaper
if [[ -d "$DOTFILES_DIR/Pictures/wallpapers" ]]; then
    cp -a "$DOTFILES_DIR/Pictures/wallpapers/." \
        "${XDG_PICTURES_DIR:-$HOME/Pictures}/wallpapers/"
fi

if [[ -d "$DOTFILES_DIR/Videos/wallpapers" ]]; then
    cp -a "$DOTFILES_DIR/Videos/wallpapers/." \
        "${XDG_VIDEOS_DIR:-$HOME/Videos}/wallpapers/"
fi

if [[ -d "$BACKUP_DIR" ]]; then
    info "Backups are stored in $BACKUP_DIR"
fi

warn "Review monitor names, hard-coded paths, applications, and CachyOS-specific Fish configuration before restarting."
info "Installation complete."

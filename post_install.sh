#!/usr/bin/env bash
set -euo pipefail

sudo pacman -S --noconfirm stow
mkdir -p ~/.config ~/.local/share
mkdir -p ~/Pictures/Screenshots/ 
mv ./dotfiles ~/
cd ~/dotfiles/
stow sway starship zsh emacs

cd ~
sudo pacman -S --needed --noconfirm base-devel git
git clone https://aur.archlinux.org/paru.git
cd paru && makepkg -si --noconfirm
cd ~
rm -rf paru

utilpkgs=(
    tmux
    ripgrep
    fd
    man-db
    man-pages
    pacman-contrib
    xdg-user-dirs
    bluez
    bluez-utils
    htop
    fastfetch
    curl
    cmake
    clang
    sqlite
)
sudo pacman -S --needed --noconfirm "${utilpkgs[@]}"
sudo timedatectl set-ntp true
sudo pacman -S pipewire pipewire-pulse pipewire-alsa wireplumber

waylandpkgs=(
    sway
    swaybg
    swayidle
    swaylock
    swaync
    libnotify
    foot
    grim
    slurp
    wl-clipboard
    ly
    kitty
    fuzzel
    polkit
    polkit-gnome
    brightnessctl
    playerctl
    pavucontrol
    xdg-desktop-portal
    xdg-desktop-portal-wlr
    xdg-desktop-portal-gtk
    xorg-xwayland
)
sudo pacman -S --needed --noconfirm "${waylandpkgs[@]}"

sudo systemctl disable getty@tty2.service
sudo systemctl enable ly@tty2.service

sudo pacman -S --needed --noconfirm noto-fonts noto-fonts-cjk noto-fonts-emoji ttf-nerd-fonts-symbols ttf-jetbrains-mono-nerd ttf-jetbrains-mono ttf-liberation

sudo pacman -S --needed --noconfirm emacs-wayland tree-sitter
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
source "$HOME/.cargo/env"
rustup component add rust-analyzer
sudo pacman -S --needed --noconfirm go gopls golangci-lint python ruff shellcheck lazygit r gcc-fortran

sudo pacman -S --needed --noconfirm tlp
sudo tee /etc/tlp.d/01-battery.conf > /dev/null << 'EOF'
START_CHARGE_THRESH_BAT0=0
STOP_CHARGE_THRESH_BAT0=60
EOF
sudo systemctl enable --now tlp.service

sudo pacman -S --needed --noconfirm zsh-autosuggestions zsh-completions zsh-syntax-highlighting zoxide fzf starship

sudo pacman -S --needed --noconfirm snapper snap-pac

paru -S --needed brave-origin-bin visual-studio-code-bin

sudo pacman -S docker docker-compose docker-buildx lazydocker
sudo systemctl enable --now docker.socket
sudo usermod -aG docker "$USER"

echo "Post-install packages complete."

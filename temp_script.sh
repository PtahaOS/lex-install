#!/usr/bin/env bash

SETUP_PATH=$HOME/dev/lex-install

PACMAN_PACKEGE=(
    #Base
    man man-db man-pages
    zip unzip
    rsync
    fzf
    base-devel
    zsh wezterm ghostty
    eza
    keyd keychain
    hyprlauncher
    #Audio
    pipewire pipewire-pulse
    #GPU Drivers nvidia
    nvidia-open nvidia-utils lib32-nvidia-utils nvidia-prime
    #GPU Drivers AMD
    mesa lib32-mesa vulkan-radeon lib32-vulkan-radeon
    #Programing
    git github-cli
    python
    npm
    go go-tools gofumpt
    rustup
    shfmt shellcheck
    clang gcc make cmake
    lua luarocks stylua
    neovim ripgrep tree-sitter tree-sitter-cli wl-clipboard fd
    #Desktop
    swaync
    #Fonts
    ttf-jetbrains-mono-nerd ttf-nerd-fonts-symbols-mono noto-fonts-emoji ttf-liberation
    # Amane
    wayland libxkbcommon fontconfig vulkan-icd-loader libpulse pam
    # Steam
    steam xorg-xwayland
    #Other
    tmux
    keepassxc
)

AUR_PACKEGE=(
    helium-browser-bin
    claude-code claude-desktop

    # Audio
    pwvucontrol
    # Dark theme for desktop breeze
    xdg-desktop-portal-hyprland xdg-desktop-portal-gtk adw-gtk-theme qt6ct-kde breeze breeze-icons
    # Wallpaper
    awww
)

install_pacman() {
    sudo pacman -S --noconfirm --needed "${PACMAN_PACKEGE[@]}"
}

install_aur() {
    paru -S --noconfirm --needed --skipreview "${AUR_PACKEGE[@]}"
}

install_rustup() {
    rustup toolchain install stable
    rustup default stable
    rustup component add rust-analyzer clippy rustfmt
}

install_paru() {
    if command -v paru >/dev/null; then
        return 0
    fi
    rustup default stable
    local tmp
    tmp="$(mktemp -d)"
    git clone --depth 1 https://aur.archlinux.org/paru.git "${tmp}/paru"
    (cd "${tmp}/paru" && makepkg -si --noconfirm)
    rm -rf "${tmp}"
    command -v paru >/dev/null || echo "paru does not exitst in PATH"
}

setup_term() {
    rsync -av "$SETUP_PATH/dotfiles/.config/wezterm" "$HOME/.config/"

    rsync -av "$SETUP_PATH/dotfiles/.zshrc" "$HOME/.zshrc"
}

setup_desktop() {
    rsync -av "$SETUP_PATH/dotfiles/.config/hypr" "$HOME/.config/"

    # Capslock -> Esc, Ctrl
    # mkdir /etc/keyd
    # sudo cp -r "$SETUP_PATH/dotfiles/.config/keyd/default.conf" "/etc/keyd/default.conf"
    # sudo systemctl enable --now keyd
    # sudo keyd reload

    # Dark theme
    gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
    gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'
    rsync -av "$SETUP_PATH/dotfiles/.config/qt6ct" "$HOME/.config/"
    awww img "$HOME/.config/hypr/wallpapers/asus-tuf.jpg"
}

setup_dev() {
    # rsync -av "$SETUP_PATH/dotfiles/.config/tmux" "$HOME/.config/"
    # tmux source-file "$HOME/.config/tmux/tmux.conf"

    local url="https://github.com/PtahaOS/nvim-config.git"
    local dest="${HOME}/.config/nvim"

    if [[ -d "${dest}/.git" ]]; then
        git -C "${dest}" pull --ff-only
    else
        if [[ -e "${dest}" ]]; then
            local bak
            bak="${dest}.bak.$(date +%Y%m%d-%H%M%S)"
            mv "${dest}" "${bak}"
        fi
        mkdir -p "$(dirname "${dest}")"
        git clone --depth 1 "${url}" "${dest}"
    fi
}

main() {
    install_pacman
    install_rustup
    install_paru
    install_aur

    setup_term
    setup_desktop
    setup_dev
}

main

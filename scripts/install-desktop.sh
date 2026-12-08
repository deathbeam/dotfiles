log "Installing desktop packages"
packages=(
    alsa-utils
    vulkan-tools
    libva-utils
    brightnessctl
    gcr
    fonts-meta-base terminus-font terminus-font-ttf ttf-terminus-nerd
    udiskie
    imagemagick imv swayimg
    gammastep geoclue
    jamesdsp
    gpu-screen-recorder
    dunst
    cava
    zathura zathura-pdf-mupdf libreoffice-fresh gimp krita kdenlive dragon-drop # viewers and editors
    # qutebrowser python-adblock python-readability-lxml # browser
    brave-bin # browser
    mpv yt-dlp # video player and downloader
    gamescope gamemode steam steamguard-cli millenium proton-ge-custom-bin steamtinkerlaunch-git leshade-bin wine winetricks umu-launcher lutris # gaming
    stremio-enhanced-bin limusic-bin # media streaming
    vesktop-bin # discord
    calibre # ebook management
)
install_pkgs "${packages[@]}"

packages=(
    subliminal
)
install_pipx_pkgs "${packages[@]}"

log "Configuring desktop"

# Enable ntsync
echo ntsync | sudo tee /etc/modules-load.d/ntsync.conf

# Add steamtinkerlaunch compat
steamtinkerlaunch compat add

# Enable bitmap fonts (we need them to correctly render Terminus)
if [ -f "/etc/fonts/conf.d/70-no-bitmaps.conf" ]; then
    sudo rm -f /etc/fonts/conf.d/70-no-bitmaps.conf
fi

# Remove URW Nimbus Mono PS override (it overrides user monospace preference)
if [ -f "/etc/fonts/conf.d/69-urw-nimbus-mono-ps.conf" ]; then
    sudo rm -f /etc/fonts/conf.d/69-urw-nimbus-mono-ps.conf
fi
fc-cache -f

# pipewire crackling sometimes
sudo mkdir -p /etc/pipewire/pipewire.conf.d
echo 'context.properties = {
    default.clock.quantum     = 2048
    default.clock.min-quantum = 1024
    default.clock.max-quantum = 4096
}' | sudo tee /etc/pipewire/pipewire.conf.d/99-quantum.conf > /dev/null
systemctl --user restart pipewire pipewire-pulse || true

# Set default browser
xdg-settings set default-web-browser brave-browser.desktop || true

# Set default image viewer
xdg-mime default imv.desktop image/png
xdg-mime default imv.desktop image/jpeg
xdg-mime default imv.desktop image/gif
xdg-mime default imv.desktop image/webp
xdg-mime default imv.desktop image/bmp

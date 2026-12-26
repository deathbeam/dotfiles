# Adjust path to use various bin folders
export PATH="$HOME/.local/bin:$HOME/.nimble/bin:$HOME/.cargo/bin:$HOME/.local/share/gem/ruby/3.3.0/bin/:$HOME/.gem/ruby/3.3.0/bin/:$HOME/.luarocks/bin/:$HOME/.npm-global/bin:$HOME/.bun/bin:$HOME/.dotnet/tools:$HOME/Apps/:$PATH"


# Added by LM Studio CLI (lms)
export PATH="$PATH:$HOME/.lmstudio/bin"

# Set go path to user home
export GOPATH="$HOME/go"

# Set npm home to user home
export NPM_CONFIG_PREFIX="$HOME/.npm-global"

# Set JAVA_HOME
export JAVA_HOME=/usr/lib/jvm/default

# Preferred editor for local and remote sessions
export EDITOR="nvim"
export VISUAL="$EDITOR"

# Browser
export BROWSER="brave"

# Better pager
export PAGER="less"
export MANPAGER="$EDITOR +Man!"

# Set the default Less options.
# Mouse-wheel scrolling has been disabled by -X (disable screen clearing).
# Remove -X and -F (exit if the content fits on one screen) to enable it.
export LESS='-g -i -M -R -S -w -X'

# Manually set your language environment
export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"

# Allow node to use system proxy and CA
export NODE_USE_SYSTEM_CA=1
export NODE_USE_ENV_PROXY=1

# Node performance improvements
export NODE_COMPILE_CACHE=~/.cache/node-compile-cache

# Use GPG agent for SSH
# export SSH_AGENT_PID=""
# export SSH_AUTH_SOCK="${XDG_RUNTIME_DIR}/gnupg/S.gpg-agent.ssh"

# Theme
export BASE16_THEME_DEFAULT="solarized-dark"
export BASE16_SHELL_ENABLE_VARS="true"

# Set the default terminal emulator
export TERMINAL="footclient"

# Set path to wallpaper
export WALLPAPER="$HOME/.wallpaper"

# Fix Java window resizing in TWM
export _JAVA_AWT_WM_NONREPARENTING=1
export _MOTIF_WM_HINTS=1

# Stuff
export MSBUILDDISABLENODEREUSE=1     # nodes exit after each build
export DOTNET_CLI_USE_MSBUILD_SERVER=false  # no long-lived build server

# pass: user extensions live in ~/.local/share/password-store/extensions (overrides pass's default ~/.password-store/.extensions)
export PASSWORD_STORE_ENABLE_EXTENSIONS=true
export PASSWORD_STORE_EXTENSIONS_DIR="$HOME/.local/share/password-store/extensions"

# Set scaling
export QT_AUTO_SCREEN_SCALE_FACTOR=0
export QT_ENABLE_HIGHDPI_SCALING=1
export SCALE_FACTOR=1

[[ -f "$HOME/.profile.local" ]] && source "$HOME/.profile.local"
[[ -f "$HOME/.profile.work" ]] && source "$HOME/.profile.work"

# Apply scale factor to all variables
function apply_scale_factor() {
    if [[ -z $SCALE_FACTOR ]]; then
        echo $1
        return
    fi

    local new_val=$(echo "$1 * $SCALE_FACTOR" | bc)
    new_val=${new_val%.*}
    echo $new_val
}

export DPI=$(apply_scale_factor 96)
export BAR_HEIGHT=30
export BAR_FONT_SIZE=16
export GDK_SCALE=$SCALE_FACTOR
export WINIT_X11_SCALE_FACTOR=$SCALE_FACTOR
export STEAM_FORCE_DESKTOPUI_SCALING=$SCALE_FACTOR

# Subliminal
export SUBLIMINAL_PROVIDER_OPENSUBTITLESCOM_USERNAME="$OPENSUBTITLES_USERNAME"
export SUBLIMINAL_PROVIDER_OPENSUBTITLESCOM_PASSWORD="$OPENSUBTITLES_PASSWORD"

set -g -x MAC_TYPE_MINI djzhang-mini
set -g -x MAC_NAME_MINI mini
set -g -x MAC_TYPE_PRO djzhang-pro
set -g -x MAC_NAME_PRO pro
set -g -x MAC_TYPE_NEO djzhang-neo
set -g -x MAC_NEO neo

function info_red_color
    echo -e "\033[31m$argv\033[0m"
end

function info_green_color
    echo -e "\033[32m$argv\033[0m"
end

if status is-interactive
    # Commands to run in interactive sessions can go here

    if [ -f $HOME/.config/fish/functions/check_macos_type.fish ]
        source $HOME/.config/fish/functions/check_macos_type.fish
        welcome_message
    end
end

function tabEvent
    if commandline --search-field >/dev/null
        commandline -f complete
    else
        commandline -f complete-and-search
        # echo wh
        # commandline -f fzf-search-functions
    end
end

function fish_user_key_bindings
    # bind tab 'if commandline --search-field >/dev/null; commandline -f complete; else; commandline -f complete-and-search; end'
    # bind tab 'if commandline --search-field >/dev/null; commandline -f complete; else; fzf-search-functions; end'
    # bind tab fzf-search-functions
    # bind tab tabEvent
end

# Bind to Control + F
# bind tab fzf-search-functions

set -Ux fifc_editor neovim
# to disable the --exact flag and increase the fuzziness
# It can search more
set -U fifc_custom_fzf_opts +e

set -gx TERM xterm-256color

# environment variable
set -g -x ORGANIZATIONS_HOME "$HOME/Documents/Organizations"
set -g -x TRUJUNZHANG_DOTFILES_HOME "$ORGANIZATIONS_HOME/TRUJUNZHANG/_oh-my-zsh-macbook"

# Android SDK
# ======================================================================
# Add environment variable ANDROID_SDK_ROOT for cocos2d-x
set -g -x ANDROID_HOME "$HOME/Library/Android/sdk"
set -g -x ANDROID_SDK_ROOT "$HOME/Library/Android/sdk"
set -g -x ANDROID_USER_HOME "$HOME/Library/Android/sdk"
set -g -x REACT_NATIVE_DOWNLOADS_DIR "$HOME/.local/RN_DOWNLOADS"
set -g -x ACT_BINARY "$HOME/.local/bin/act"

# Maestro
set -g -x MAESTRO_CLI_NO_ANALYTICS true
set -g -x MAESTRO_CLI_ANALYSIS_NOTIFICATION_DISABLED true
# export MAESTRO_CLI_NO_ANALYTICS=true
# export MAESTRO_CLI_ANALYSIS_NOTIFICATION_DISABLED=true

# Wine
#export PATH="/Applications/Wine Staging.app/Contents/Resources/wine/bin:$PATH"
#export PATH="/Applications/Wine Devel.app/Contents/Resources/wine/bin:$PATH"
# export PATH="/Applications/Wine Stable.app/Contents/Resources/wine/bin:$PATH"

# export FREETYPE_PROPERTIES="truetype:interpreter-version=35"
# export DYLD_FALLBACK_LIBRARY_PATH="/usr/lib:/opt/X11/lib:$DYLD_FALLBACK_LIBRARY_PATH"

fish_add_path "$HOME/.asdf/installs/nodejs/26.4.0/bin"
# export PATH="/Volumes/MacUser/djzhang/.asdf/installs/nodejs/25.5.0/bin:$PATH"

# Playing games on the crossover platform
set -g -x ROSETTA_ADVERTISE_AVX 1

# set -g -x SCCACHE_CXX sccache
# set -g -x SCCACHE_CC sccache

# set -g -x NDK_CCACHE ccache
# set -g -x NDK_CCACHE sccache
set -g -x ANDROID_NDK_HOME $HOME/Library/Android/sdk/ndk/25.1.8937393

set -g -x HOMEBREW_CASK_OPTS "--appdir=$HOME/Applications"
set -g -x HOMEBREW_NO_ASK 1

# set -g -x HOMEBREW_BOTTLE_DOMAIN "https://mirrors.aliyun.com/homebrew/homebrew-bottles"
# set -g -x HOMEBREW_API_DOMAIN "https://mirrors.aliyun.com/homebrew/homebrew-bottles/api"

set -g -x HOMEBREW_NO_AUTO_UPDATE 1

if test $MY_MAC_TYPE = $MAC_TYPE_MINI
    if test -d /opt/homebrew # MacOS arm64
        set -gx HOMEBREW_PREFIX /opt/homebrew
    end

    if test -d $HOME/Applications/homebrew # MacOS arm64
        set -gx HOMEBREW_PREFIX $HOME/Applications/homebrew
    end

    set -gx HOMEBREW_CELLAR "$HOMEBREW_PREFIX/Cellar"
    set -gx HOMEBREW_REPOSITORY "$HOMEBREW_PREFIX/homebrew"
    fish_add_path "$HOMEBREW_PREFIX/opt/ruby@3.3/bin"
end

fish_add_path -gP "$HOMEBREW_PREFIX/bin" "$HOMEBREW_PREFIX/sbin"
set -q MANPATH; and set MANPATH ''
set -gx MANPATH "$HOMEBREW_PREFIX/share/man" $MANPATH
set -q INFOPATH; and set INFOPATH ''
set -gx INFOPATH "$HOMEBREW_PREFIX/share/info" $INFOPATH

# set -g -x http_proxy "http://127.0.0.1:1087"
# set -g -x https_proxy "http://127.0.0.1:1087"
# set -g -x ALL_PROXY "socks5://127.0.0.1:1086"

set -g -x NVM_NODEJS_ORG_MIRROR "http://nodejs.org/dist"

set -g -x ZELLIJ_AUTO_ATTACH true

fish_add_path "$ANDROID_SDK_ROOT"
fish_add_path "$ANDROID_SDK_ROOT/tools"
fish_add_path "$ANDROID_SDK_ROOT/platform-tools"

# djzhang's bin
# ======================================================================
fish_add_path /opt/local/bin
fish_add_path "$HOME/.local/bin"
fish_add_path "$HOME/Documents/Organizations/__APPLICATIONS/BinApps"

if test $MY_MAC_TYPE = $MAC_TYPE_MINI
    # fish_add_path "$HOME/.local/bin/maestro/bin"
    fish_add_path "$HOME/.local/bin/helix-aarch64-macos"
    # https://github.com/zellij-org/zellij/releases/tag/v0.43.1
    # fish_add_path "$HOME/.local/bin/zellij/0.45.1"
    # fish_add_path "$HOME/.local/bin/starship/1.28.0"
    # fish_add_path "$HOME/.local/bin/asdf/0.20.0"
    # fish_add_path "$HOME/.local/bin/ripgrep"
    # fish_add_path "$HOME/.local/bin/lazygit/0.68.0"
    # fish_add_path "$HOME/.local/bin/fzf/0.77.0"
    fish_add_path "$HOME/.local/bin/android-platform-tools/37.0.0/platform-tools"
    fish_add_path "$HOME/.local/bin/nvim-macos-arm64/bin"

    # emacs version
    set EMACS_VERAION_NAME "emacs-plus-31.1-arm64-15"
    set EMACS_APP_PATH "$HOME/Applications/$EMACS_VERAION_NAME/Emacs.app"
    # fish_add_path "$EMACS_APP_PATH/Contents/MacOS/bin"
    # fish_add_path "$EMACS_APP_PATH/Contents/MacOS"

    # doom emacs config
    set DOOM_CONFIG_PATH "$HOME/emacsConfig/emacs.doom"
    fish_add_path "$DOOM_CONFIG_PATH/bin"

    # python version on the homebrew

    # set PYTHON_ON_HOMEBREW "$(brew --prefix python)/libexec/bin"

    # echo "python on homebrew: $PYTHON_ON_HOMEBREW"
    # fish_add_path "$PYTHON_ON_HOMEBREW"

    # fish_add_path (brew --prefix)/bin
end

if test $MY_MAC_TYPE = $MAC_TYPE_PRO
    # if test "$(uname -m)" = x86_64
    fish_add_path "$HOME/.local/bin/helix-x86_64-macos"
    # https://github.com/zellij-org/zellij/releases/tag/v0.43.1
    fish_add_path "$HOME/.local/bin/zellij/0.43.1"
    fish_add_path "$HOME/.local/bin/starship"
    fish_add_path "$HOME/.local/bin/lazygit/0.63.0"
    fish_add_path "$HOME/.local/bin/fzf/0.74.0"
    fish_add_path "$HOME/.local/bin/nvim-macos-x86_64/bin"
end

# if "$(uname -m)" == 'arm64'
# end

# switch "$(uname -m)"
#     case "x86_64"
#         echo "wanghao x86_64"
#     case '*'
#         echo I have no idea what a $animal is
# end

# echo "arm macos system! $(uname -m)"
# echo "arm macos system! $(uname)"

# ======================================================================
# java environment
# ======================================================================
# set up java with jenv
# do not set JAVA_HOME here
if [ -d $HOME/.jenv ]
    set PATH $HOME/.jenv/bin $PATH
    eval (jenv init - | source)
end

if [ -d $HOME/Applications/vphone-cli.app ]
    fish_add_path "$HOME/Applications/vphone-cli.app/Contents/MacOS"
end

# set -e JAVA_HOME ( jenv javahome )

# ======================================================================
# Python environment
# ======================================================================
# alias -s python=python3
# alias -s pip=pip3
# >>> conda initialize >>>
# Refer:
#    https://stackoverflow.com/questions/34280113/add-conda-to-path-in-fish
if [ -f $HOME/miniforge3/bin/conda ]
    eval "$HOME/miniforge3/bin/conda" "shell.fish" hook $argv | source
end
# <<< conda initialize <<<

if type conda &>/dev/null
    conda activate tf_m1
end

if type starship &>/dev/null
    starship init fish | source
end

if [ -d $HOME/.pyenv ]
    set -Ux PYENV_ROOT $HOME/.pyenv
    test -d $PYENV_ROOT/bin; and fish_add_path $PYENV_ROOT/bin

    if type pyenv &>/dev/null
        pyenv init - fish | source
    end
end

if type -q eza
    alias ll "eza -l -g --icons"
    alias lla "ll -a"
end

# ======================================================================
# finally
# ======================================================================
# Aliases
if [ -f $HOME/.config/fish/functions/trujunzhang.fish ]
    source $HOME/.config/fish/functions/trujunzhang.fish
end

if [ -f $HOME/.config/fish/functions/trujunzhang/maestro.fish ]
    source $HOME/.config/fish/functions/trujunzhang/maestro.fish
end

if [ -f $HOME/.config/fish/functions/trujunzhang/ide.fish ]
    source $HOME/.config/fish/functions/trujunzhang/ide.fish
end

if [ -f $HOME/.config/fish/functions/trujunzhang/mobile.fish ]
    source $HOME/.config/fish/functions/trujunzhang/mobile.fish
end

if [ -f $HOME/.config/fish/functions/trujunzhang/macos.fish ]
    source $HOME/.config/fish/functions/trujunzhang/macos.fish
end

if [ -f $HOME/.config/fish/functions/trujunzhang/clean.fish ]
    source $HOME/.config/fish/functions/trujunzhang/clean.fish
end

if [ -f $HOME/Documents/my_macos.fish ]
    source $HOME/Documents/my_macos.fish
end

if not set -q GEMINI_API_KEY 
    info_red_color "GEMINI_API_KEY is not defined at all"
end

# https://rvm.io/integration/fish
if [ -d $HOME/.rvm ]
    rvm default
end

if type fzf &>/dev/null
    fzf --fish | source

    # Fzf
    set -g FZF_PREVIEW_FILE_CMD "bat --style=numbers --color=always --line-range :500"
    set -g FZF_LEGACY_KEYBINDINGS 0
end

set -x THEFUCK_OVERRIDDEN_ALIASES 'gsed,git'

if type zellij &>/dev/null
    if set -q ZELLIJ
    else
        zellij attach -c djzhang-mac
    end

    # if status is-interactive
    #     # ...
    #     eval (zellij setup --generate-auto-start fish | string collect)
    # end

end

# if status is-interactive
#     eval (zellij setup --generate-auto-start fish | string collect)
# end

# if not set -q ZELLIJ
#     if test "$ZELLIJ_AUTO_ATTACH" = true
#         zellij attach -c
#     else
#         zellij
#     end

#     if test "$ZELLIJ_AUTO_EXIT" = true
#         kill $fish_pid
#     end
# end

# ASDF configuration code
if test -z $ASDF_DATA_DIR
    set _asdf_shims "$HOME/.asdf/shims"
else
    set _asdf_shims "$ASDF_DATA_DIR/shims"
end

# Do not use fish_add_path (added in Fish 3.2) because it
# potentially changes the order of items in PATH
if not contains $_asdf_shims $PATH
    set -gx --prepend PATH $_asdf_shims
end
set --erase _asdf_shims

# This prevents me from installing packages with pip without being
# in a virtualenv first.
#
# This allows me to keep my system Python clean, and install all my
# packages inside virtualenvs.
#
# See https://docs.python-guide.org/dev/pip-virtualenv/#requiring-an-active-virtual-environment-for-pip
# See https://blog.glyph.im/2023/08/get-your-mac-python-from-python-dot-org.html#and-always-use-virtual-environments
#

# set -g -x PIP_REQUIRE_VIRTUALENV true

if test $MY_MAC_TYPE = $MAC_TYPE_MINI
    if [ -d $HOMEBREW_PREFIX/opt/micromamba ]
        # >>> mamba initialize >>>
        # !! Contents within this block are managed by 'mamba shell init' !!
        set -gx MAMBA_EXE "$HOMEBREW_PREFIX/opt/micromamba/bin/mamba"
        set -gx MAMBA_ROOT_PREFIX "$HOME/mamba"
        # $MAMBA_EXE shell hook --shell fish --root-prefix $MAMBA_ROOT_PREFIX | source
        # <<< mamba initialize <<<
    end
end

if test $MY_MAC_TYPE = $MAC_TYPE_PRO
    # >>> mamba initialize >>>
    # !! Contents within this block are managed by 'mamba init' !!
    set -gx MAMBA_EXE /opt/local/bin/micromamba
    # set -gx MAMBA_ROOT_PREFIX /Users/djzhang/mamba
    set -gx MAMBA_ROOT_PREFIX "$HOME/mamba"

    # if [ -f $MAMBA_EXE ]
    #    $MAMBA_EXE shell hook --shell fish --root-prefix $MAMBA_ROOT_PREFIX | source
    # end

    # <<< mamba initialize <<<
end

alias conda="micromamba"

# Added by Windsurf
if [ -d $HOME/.codeium ]
    fish_add_path "$HOME/.codeium/windsurf/bin"
end

# OpenClaw Completion
if [ -f "$HOME/.openclaw/completions/openclaw.fish" ]
    source "$HOME/.openclaw/completions/openclaw.fish"
end

# if [ -d $HOME/CraftRoot ]
# bass source ~/CraftRoot/craft/craftenv.sh
# bass source "$HOME/CraftRoot/craft/craftenv.sh"
# bass source ~/CraftRoot/craft/craftenv.sh
# end

# Added by LM Studio CLI (lms)
set -gx PATH $PATH /Volumes/MacUser/djzhang/.lmstudio/bin
# End of LM Studio CLI section


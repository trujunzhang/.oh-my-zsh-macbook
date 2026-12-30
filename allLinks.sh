#!/usr/bin/env bash

# Import function files.
source ./bash/files-functions.sh

source ./bash/shellUtils.sh
source ./bash/games/documents_fix.sh
source ./bash/games/games-data.sh

CURRENT=$(pwd)
# Folders in Home.

if [[ $MY_MAC_TYPE == "$MAC_TYPE_MINI" ]]; then
    # info M2
    ORGANIZATIONS_HOME="$HOME/Documents/Organizations"
fi

if [[ $MY_MAC_TYPE == "$MAC_TYPE_PRO" ]]; then
    # info Mackook
    ORGANIZATIONS_HOME="$HOME/Documents/Organizations"
fi

TRUJUNZHANG_DOTFILES_HOME="$ORGANIZATIONS_HOME/TRUJUNZHANG/_oh-my-zsh-macbook"
HOMEBREW_HOME="$(brew --prefix)"

show_info() {
    info "                         "
    info "=================================================================================="
    info "Bash version ${BASH_VERSION}...           "
    info "                                          "
    info "** CURRENT:                         ${CURRENT}       "
    info "** ORGANIZATIONS_HOME:              ${ORGANIZATIONS_HOME}       "
    info "** TRUJUNZHANG_DOTFILES_HOME:       ${TRUJUNZHANG_DOTFILES_HOME}       "
    info "** HOMEBREW_HOME:                   ${HOMEBREW_HOME}       "
    info "=================================================================================="
    info "                                          "
}

# ====================================================================
# ====================================================================
#          Variables
# ====================================================================
# ====================================================================

# Home(All)
# ======================================
# ORGANIZATIONS_APPLICATION_HOME="$ORGANIZATIONS_HOME/__APPLICATIONS/Applications"

# User's profile
# USERPROFILE_HOME="$ORGANIZATIONS_HOME/__UserProfile"
PATH_USERPROFILE_LIBRARY="$HOME/Library"
PATH_USERPROFILE_APPLICATION_SUPPORT="$HOME/Library/Application Support"

# *Links(Caches)
# ======================================
CACHES_HOME="$ORGANIZATIONS_HOME/__CACHES"
# ==Items==
LIBRARY_YARN_HOME="$CACHES_HOME/Yarn"
LIBRARY_COCOAPODS_HOME="$CACHES_HOME/CocoaPods"

# system shell(bin) fold
# SYSTEM_BIN_PATH="/usr/bin"
SYSTEM_BIN_PATH="$HOME/.local/bin"

# Trujunzhag's tmux
TMUX_CONFIG="$TRUJUNZHANG_DOTFILES_HOME/tmux.conf.symlink"
TMUX_CONFIG_LOCAL="$TRUJUNZHANG_DOTFILES_HOME/tmux.conf.local.symlink"

# Applications
SYSTEM_APPLICATION="/Applications"

# ====================================================================
# ====================================================================
#         All Links
# ====================================================================
# ====================================================================

function link_homebrew {
    fileLink "brew(fish)" "$HOMEBREW_HOME/bin/fish" "$SYSTEM_BIN_PATH/fish" "delete"
}

function link_applescript {
    # shell that run when os startup.
    fileLink "shellstartup.json" "$TRUJUNZHANG_DOTFILES_HOME/applescript/system/shellstartup-${MY_MAC_NAME}.json" "$HOME/shellstartup.json"

    # plist that run terminal cmds
    fileLink "terminalcmds.plist" "$TRUJUNZHANG_DOTFILES_HOME/applescript/terminals/terminalcmds.plist" "$HOME/terminalcmds.plist"
}

function link_config_fold {
    directoryLink "Maestro(coding)" "$TRUJUNZHANG_DOTFILES_HOME/config/Maestro" "$HOME/Documents/Maestro"

    directoryLink "config(ghostty)" "$TRUJUNZHANG_DOTFILES_HOME/config/ghostty" "$HOME/.config/ghostty"
    directoryLink "config(kitty)" "$TRUJUNZHANG_DOTFILES_HOME/config/kitty" "$HOME/.config/kitty"
    directoryLink "config(mpv)" "$TRUJUNZHANG_DOTFILES_HOME/config/mpv" "$HOME/.config/mpv"
    directoryLink "config(qutebrowser)" "$TRUJUNZHANG_DOTFILES_HOME/config/qutebrowser" "$HOME/.config/qutebrowser"

    directoryLink "config(bat)" "$TRUJUNZHANG_DOTFILES_HOME/config/bat" "$HOME/.config/bat"
    directoryLink "config(helix)" "$TRUJUNZHANG_DOTFILES_HOME/config/helix" "$HOME/.config/helix"

    # SpaceLauncher
    mkdir -p "$PATH_USERPROFILE_APPLICATION_SUPPORT/name.guoc.SpaceLauncher"
    fileLink "config(SpaceLauncher)" "$TRUJUNZHANG_DOTFILES_HOME/config/SpaceLauncher/configuration.json" "$PATH_USERPROFILE_APPLICATION_SUPPORT/name.guoc.SpaceLauncher/configuration.json"

    fileLink "config(tmux.conf)" "$TRUJUNZHANG_DOTFILES_HOME/config/tmux/tmux.conf" "$HOME/.tmux.conf"

    # window management(yabai/skhdrc)
    directoryLink "config(yabai)" "$TRUJUNZHANG_DOTFILES_HOME/config/yabai" "$HOME/.config/yabai"
    directoryLink "config(skhd)" "$TRUJUNZHANG_DOTFILES_HOME/config/skhd" "$HOME/.config/skhd"

    # ruby-bundle
    fileLink "config(bundle)" "$TRUJUNZHANG_DOTFILES_HOME/config/bundle/config" "$HOME/.bundle/config"

    # Maven
    mkdir -p "$HOME/.m2"
    fileLink "config(Maven)" "$TRUJUNZHANG_DOTFILES_HOME/config/maven/settings.xml" "$HOME/.m2/settings.xml"

    # zellij
    directoryLink "config(zellij)" "$TRUJUNZHANG_DOTFILES_HOME/config/zellij" "$HOME/.config/zellij"

    # lazygit
    directoryLink "config(lazygit)" "$TRUJUNZHANG_DOTFILES_HOME/config/lazygit" "$PATH_USERPROFILE_APPLICATION_SUPPORT/lazygit"

    # asdf-vm
    fileLink "config(asdfrc)" "$TRUJUNZHANG_DOTFILES_HOME/config/asdf/.asdfrc" "$HOME/.asdfrc"
    fileLink "config(tool_versions)" "$TRUJUNZHANG_DOTFILES_HOME/config/asdf/.tool-versions" "$HOME/.tool-versions"
    fileLink "config(asdf-python)" "$TRUJUNZHANG_DOTFILES_HOME/config/asdf/.default-python-packages" "$HOME/.default-python-packages"
    fileLink "config(asdf-node)" "$TRUJUNZHANG_DOTFILES_HOME/config/asdf/.default-npm-packages" "$HOME/.default-npm-packages"
    fileLink "config(asdf-ruby)" "$TRUJUNZHANG_DOTFILES_HOME/config/asdf/.default-gems" "$HOME/.default-gems"

    # nix
    directoryLink "config(nix)" "$TRUJUNZHANG_DOTFILES_HOME/config/nix" "$HOME/.config/nix"

    # nix-darwin
    # rm -rf "$HOME/.config/nix-darwin"
    # cp -Rvp "$TRUJUNZHANG_DOTFILES_HOME/config/nix-darwin/$(uname -m)" "$HOME/.config/nix-darwin"

    # nixpkgs
    directoryLink "config(nixpkgs)" "$TRUJUNZHANG_DOTFILES_HOME/config/nixpkgs" "$HOME/.nixpkgs"

    # v2ray-core
    directoryLink "source(v2ray-core)" "$TRUJUNZHANG_DOTFILES_HOME/config/v2ray-core-4.31.0" "$HOME/.config/v2ray-core"

    # zed IDE
    mkdir -p "$HOME/.config/zed"
    fileLink "config(zed-ide)" "$TRUJUNZHANG_DOTFILES_HOME/config/zed/settings.json" "$HOME/.config/zed/settings.json"
    fileLink "config(zed-ide)" "$TRUJUNZHANG_DOTFILES_HOME/config/zed/keymap.json" "$HOME/.config/zed/keymap.json"

    # alacritty
    directoryLink "config(alacritty)" "$TRUJUNZHANG_DOTFILES_HOME/config/alacritty" "$HOME/.config/alacritty"

    # aerospace
    directoryLink "config(alacritty)" "$TRUJUNZHANG_DOTFILES_HOME/config/aerospace" "$HOME/.config/aerospace"

    # sketchybar
    directoryLink "config(sketchybar)" "$TRUJUNZHANG_DOTFILES_HOME/config/sketchybar" "$HOME/.config/sketchybar"

    # wezterm
    directoryLink "config(sketchybar)" "$TRUJUNZHANG_DOTFILES_HOME/config/wezterm" "$HOME/.config/wezterm"

    # quicklisp
    fileLink "quicklisp(rc)" "$TRUJUNZHANG_DOTFILES_HOME/config/quicklisp/sbclrc.symlink" "$HOME/.sbclrc"

    # pip
    fileLink "pip(config)" "$TRUJUNZHANG_DOTFILES_HOME/config/pip/pip.conf" "$HOME/pip.conf"

    # clash
    mkdir -p "$HOME/.config/clash"
    fileLink "clash(config)" "$TRUJUNZHANG_DOTFILES_HOME/config/cloudflare/edgetunnel/djzhang/djzhang.trujunzhang.workers.dev.yaml" "$HOME/.config/clash/config.yaml" "delete"
    # fileLink "clash(config)" "$TRUJUNZHANG_DOTFILES_HOME/config/cloudflare/edgetunnel/singbox/singbox.yaml" "$HOME/.config/clash/singbox.yaml" "delete"
    # fileLink "clash(config)" "$TRUJUNZHANG_DOTFILES_HOME/config/cloudflare/edgetunnel/singbox/singbox-domain.yaml" "$HOME/.config/clash/singbox.yaml" "delete"

    # nvim-snippet
    # directoryLink "nvim(snippets)" "$TRUJUNZHANG_DOTFILES_HOME/config/nvim-snippets" "$HOME/.config/nvim-snippets"
    directoryLink "nvim(snippets)" "$TRUJUNZHANG_DOTFILES_HOME/config/nvim-snippets/debug-snippets" "$HOME/.config/snippets"

    # lvim
    # directoryLink  "config(lvim)"     "$TRUJUNZHANG_DOTFILES_HOME/config/lvim-abzcoding"       "$HOME/.config/lvim"             "delete"
    # directoryLink  "config(lvim)"     "$TRUJUNZHANG_DOTFILES_HOME/config/lvim-adibhanna"       "$HOME/.config/lvim"             "delete"
    # directoryLink "config(lvim)" "$TRUJUNZHANG_DOTFILES_HOME/config/lvim-ChristianChiarulli" "$HOME/.config/lvim" "delete"

    # directoryLink "config(lvim)" "$TRUJUNZHANG_DOTFILES_HOME/config/lvim-branch" "$HOME/.local/share/lunarvim/lvim"
    # directoryLink  "config(lvim)"     "$TRUJUNZHANG_DOTFILES_HOME/config/lvim-master"       "$HOME/.local/share/lunarvim/lvim"

    # directoryLink  "config(nvim)"     "$TRUJUNZHANG_DOTFILES_HOME/config/nvim"       "$HOME/.config/nvim/lua/custom"         "delete"
    # directoryLink  "config(nvim)"     "$TRUJUNZHANG_DOTFILES_HOME/config/nvim-BrunoKrugel"       "$HOME/.config/nvim"          "delete"

    # nvim
    # directoryLink "config(nvim-starter)" "$TRUJUNZHANG_DOTFILES_HOME/config/nvchad-Starter" "$HOME/.config/nvchad-Starter" "delete"
    # directoryLink "config(neovim-linkarzu)" "$TRUJUNZHANG_DOTFILES_HOME/config/neovim-linkarzu" "$HOME/.config/neovim-linkarzu" "delete"

    directoryLink "config(neovim-djzhang)" "$TRUJUNZHANG_DOTFILES_HOME/config/neovim-djzhang" "$HOME/.config/neovim-djzhang" "delete"
    directoryLink "config(nvchad-djzhang)" "$TRUJUNZHANG_DOTFILES_HOME/config/nvchad-djzhang" "$HOME/.config/nvchad-djzhang" "delete"

    directoryLink "nvim(snippets for 'neovim-linkarzu')" "$TRUJUNZHANG_DOTFILES_HOME/config/nvim-snippets/debug-snippets" "$HOME/.config/neovim-linkarzu/snippets"

    # directoryLink "config(nvim_lazy)" "$TRUJUNZHANG_DOTFILES_HOME/config/nvim-lazy" "$HOME/.config/nvim" "delete"
    # directoryLink "config(nvim)" "$TRUJUNZHANG_DOTFILES_HOME/config/nvchad-Starter" "$HOME/.config/nvchad-Backup" "delete"
    # directoryLink "config(nvim)" "$TRUJUNZHANG_DOTFILES_HOME/config/nvchad-wSedlacek" "$HOME/.config/nvchad-wSedlacek" "delete"
    # directoryLink "config(nvim)" "$TRUJUNZHANG_DOTFILES_HOME/config/nvchad-mgastonportillo" "$HOME/.config/nvchad-mgastonportillo" "delete"
    # directoryLink "config(nvim)" "$TRUJUNZHANG_DOTFILES_HOME/config/nvchad-Alexis12119" "$HOME/.config/nvchad-Alexis12119" "delete"
    # directoryLink "config(nvim)" "$TRUJUNZHANG_DOTFILES_HOME/config/nvim-2kabhishek" "$HOME/.config/nvim-2kabhishek" "delete"
    # directoryLink "config(nvim)" "$TRUJUNZHANG_DOTFILES_HOME/config/nvim-craftzdog" "$HOME/.config/nvim-craftzdog" "delete"

    # fish
    directoryLink "config(fish)" "$TRUJUNZHANG_DOTFILES_HOME/config/fish" "$HOME/.config/fish"

    # apps
    directoryLink "config(vlc)" "$TRUJUNZHANG_DOTFILES_HOME/config/vlc" "$HOME/.config/vlc"

    # nginx
    fileLink "config(nginx)" "$TRUJUNZHANG_DOTFILES_HOME/USERS/homebrew/etc/nginx/nginx.conf" "$HOMEBREW_HOME/etc/nginx/nginx.conf" "delete"
}

function link_ide_configs {
    ### IDES(HOME)
    ### /Users/djzhang/Library/Application Support/**
    DEST_APPLICATION_SUPPOR="$HOME/Library/Application Support"
    IDES_TRUJUNZHANG_HOME="$TRUJUNZHANG_DOTFILES_HOME/USERS/IDES"
    ### IDES(VSCODE)
    VSCODE_HOME="$IDES_TRUJUNZHANG_HOME/vscode"
    VSCODE_USERS_HOME="$VSCODE_HOME/User"
    ### /Users/djzhang/Library/Application Support/Code/User
    DEST_VSCODE_USER_HOME="$DEST_APPLICATION_SUPPOR/Code/User"
    ### IDES(Atom)
    ATOM_HOME_SOURCE="$IDES_TRUJUNZHANG_HOME/atom"
    ATOM_HOME_DEST="$HOME/.atom"
    ### IDES(Sublime)
    SUBLIME_HOME_SOURCE="$IDES_TRUJUNZHANG_HOME/sublime"
    ### /Users/djzhang/Library/Application\ Support/Sublime\ Text\ /Packages/User
    SUBLIME_SUPPORT_USER="$DEST_APPLICATION_SUPPOR/Sublime Text/Packages/User"

    # IDES(VSCode|Webstorm)
    # https://github.com/VSpaceCode/VSpaceCode
    mkdir -p "$HOME/Library/Application Support/Code"
    mkdir -p "$HOME/Library/Application Support/Code/User"
    mkdir -p "$DEST_VSCODE_USER_HOME/globalStorage/alefragnani.project-manager"
    directoryLink "snippet(vscode)" "$VSCODE_USERS_HOME/snippets" "$DEST_VSCODE_USER_HOME/snippets"
    fileLink "keybindings.json(vscode)" "$VSCODE_USERS_HOME/keybindings.json" "$DEST_VSCODE_USER_HOME/keybindings.json"
    fileLink "settings.json(vscode)" "$VSCODE_USERS_HOME/settings.json" "$DEST_VSCODE_USER_HOME/settings.json"
    fileLink "projects.json(vscode)" "$VSCODE_HOME/projects.json" "$DEST_VSCODE_USER_HOME/globalStorage/alefragnani.project-manager/projects.json"

    # IDES(atom)
    fileLink "config.cson(atom)" "$ATOM_HOME_SOURCE/config.cson" "$ATOM_HOME_DEST/config.cson"
    fileLink "keymap.cson(atom)" "$ATOM_HOME_SOURCE/keymap.cson" "$ATOM_HOME_DEST/keymap.cson"
    fileLink "projects.cson(atom)" "$ATOM_HOME_SOURCE/projects.cson" "$ATOM_HOME_DEST/projects.cson"

    # IDES(Sublime)
    mkdir -p "$SUBLIME_SUPPORT_USER"
    fileLink "Preferences.sublime-settings(sublime)" "$SUBLIME_HOME_SOURCE/Preferences.sublime-settings" "$SUBLIME_SUPPORT_USER/Preferences.sublime-settings" "delete"
    # SUBLIME_APP_HOME="$ORGANIZATIONS_HOME/__APPLICATIONS/IDES/Sublime Text.app/Contents"
    # ln -sv "$SUBLIME_APP_HOME/SharedSupport/bin/subl" "/usr/local/bin/subl"

    # IDES(LightTable)
    # LIGHT_TABLE_APP="$ORGANIZATIONS_HOME/__APPLICATIONS/IDES/lighttable/light"
    # ln -sv "$LIGHT_TABLE_APP" "/usr/local/bin/light"

    # IDE(Sublime Merge)
    # ln -s "$ORGANIZATIONS_HOME/__APPLICATIONS/IDES/Sublime Merge.app/Contents/SharedSupport/bin/smerge" ~/bin/smerge

    # Path
    # fileLink   "studio(path)"   "$ORGANIZATIONS_HOME/__APPLICATIONS/BinApps/studio"   "/usr/local/bin/studio"
}

# nginx default site
# directoryLink  "nginx(site)"         "$CACHES_HOME/www"    "/usr/local/var/www"

# $USERPROFILE/Library/Caches
# directoryLink  "Caches(Yarn)"       "$LIBRARY_YARN_HOME"         "$HOME/Library/Caches/Yarn"
# directoryLink  "Caches(CocoaPods)"  "$LIBRARY_COCOAPODS_HOME"    "$HOME/Library/Caches/CocoaPods"

# Environment(pyenv)
# directoryLink  "Env(Pyenv)"  "$PYENV_HOME"  "$HOME/.pyenv"

# trujunzhang's profile
# directoryLink  "Application(djzhang)"  "$ORGANIZATIONS_APPLICATION_HOME"  "$HOME/Applications"

function link_emacs {
    # **IDES(chemacs2[emacs-shim])
    EMACS_SHIM_HOME="$IDES_HOME/emacs-shim"

    # **IDES(purcell's emacs.d)
    PURCELL_EMACS_HOME="$TRUJUNZHANG_DOTFILES_HOME/purcell/emacs.d"
    # **IDES(spacemacs)
    SPACEMACS_HOME="$IDES_HOME/spacemacs"
    # ==Items==
    SPACEMACS_IDE_HOME="$SPACEMACS_HOME/spacemacs"
    SPACEMACS_W3M_HOME="$SPACEMACS_HOME/venmos/w3m-layer"
    SPACEMACS_VUE_HOME="$SPACEMACS_HOME/lawrsp/vue-layer"

    # **IDES(purcell's emacs.d)
    # directoryLink  "purcell(emacs.d)"       "$PURCELL_EMACS_HOME"         "$HOME/.emacs.d"

    # **IDES(chemacs2[emacs-shim])
    # EMACS_SHIM_HOME="$IDES_HOME/emacs-shim"
    # https://github.com/plexus/chemacs2.git
    # directoryLink "chemacs2(.emacs.d)" "$EMACS_SHIM_HOME/chemacs2" "$HOME/.emacs.d"
    # fileLink "chemacs2(.emacs-profile)" "$EMACS_SHIM_HOME/.emacs-profile" "$HOME/.emacs-profile"
    directoryLink "Doom(.doom.d)" "$TRUJUNZHANG_DOTFILES_HOME/editors/doom.d" "$HOME/.doom.d"
    fileLink "chemacs2(.emacs-profiles.el)" "$TRUJUNZHANG_DOTFILES_HOME/editors/.emacs-profiles.el" "$HOME/.emacs-profiles.el"

    # spacemacs(All)
    fileLink ".spacemacs(profile)" "$TRUJUNZHANG_DOTFILES_HOME/spacemacs.symlink" "$HOME/.spacemacs"
    directoryLink ".spacemacs(fold)" "$TRUJUNZHANG_DOTFILES_HOME/editors/spacemacs/spacemacs.d" "$HOME/.spacemacs.d"

    ## spacemacs(plugins)
    # directoryLink "emacs_layout(trujunzhang)"  "$TRUJUNZHANG_DOTFILES_HOME/emacs.d/layers/trujunzhang-workspace"    "$HOME/.emacs.d/private/trujunzhang-workspace"
    # directoryLink "emacs_layout(dart-layer)"   "$TRUJUNZHANG_DOTFILES_HOME/emacs.d/layers/dart-layer"               "$HOME/.emacs.d/private/dart-layer"
    # directoryLink "w3m(third Layout)"          "$SPACEMACS_W3M_HOME"                                                "$HOME/.emacs.d/private/w3m"
    # directoryLink "vue(third Layout)"        "$SPACEMACS_VUE_HOME"                                                "$HOME/.emacs.d/private/vue"
    ## spacemacs(Snippets)
    # directoryLink "emacs(My Snippet)" "$TRUJUNZHANG_DOTFILES_HOME/emacs.d/mySnippets"  "$HOME/.emacs.d/private/mySnippets"
}

function link_symlink {
    # *Links(IDES)
    # ======================================
    IDES_HOME="$ORGANIZATIONS_HOME/IDES"
    # **IDES(zsh)
    OH_MY_ZSH_HOME="$IDES_HOME/oh-my-zsh"
    # ==Items==
    OH_MY_ZSH_IDE_HOME="$OH_MY_ZSH_HOME/oh-my-zsh"
    POWER_LEVEL_9K_HOME="$OH_MY_ZSH_HOME/powerlevel9k"
    ### IDES(cocoapods)
    COCOAPODS_HOME="$IDES_HOME/cocoapods/.cocoapods"
    ### IDES(ENVS)
    ENVS_HOME="$IDES_HOME/ENVS"
    # ==Items==
    # git clone https://github.com/pyenv/pyenv.git ~/.pyenv
    PYENV_HOME="$ENVS_HOME/pyenv"

    # cocoapods(ruby)
    # directoryLink  "cocoapods(respository)"  "$COCOAPODS_HOME"  "$HOME/.cocoapods"

    # .oh-my-fish
    # fileLink  "oh-my-fish(functions:trujunzhang)"  "$TRUJUNZHANG_DOTFILES_HOME/oh-my-zsh/custom/plugins/trujunzhang/trujunzhang.fish"    "$HOME/.config/fish/functions/trujunzhang.fish"   "delete"

    # .oh-my-zsh
    # directoryLink  "oh-my-zsh(offline)"  "$OH_MY_ZSH_IDE_HOME"  "$HOME/.oh-my-zsh"

    directoryLink "oh-my-zsh(zsh_functions)" "$TRUJUNZHANG_DOTFILES_HOME/zsh_functions" "$HOME/.zsh_functions"
    directoryLink "oh-my-zsh(plugin:trujunzhang)" "$TRUJUNZHANG_DOTFILES_HOME/oh-my-zsh/custom/plugins/trujunzhang" "$HOME/.oh-my-zsh/custom/plugins/trujunzhang" "delete"

    # bash
    fileLink ".bash(profile)" "$TRUJUNZHANG_DOTFILES_HOME/bash_profile.symlink" "$HOME/.bash_profile"
    fileLink ".bash(rc)" "$TRUJUNZHANG_DOTFILES_HOME/bashrc.symlink" "$HOME/.bashrc"

    # zshrc(rc)
    fileLink ".zsh(env)" "$TRUJUNZHANG_DOTFILES_HOME/zshenv.symlink" "$HOME/.zshenv"
    fileLink ".zsh(rc)" "$TRUJUNZHANG_DOTFILES_HOME/zshrc.symlink" "$HOME/.zshrc"

    # zshrc(theme)
    fileLink ".zsh(powerlevel10k)" "$TRUJUNZHANG_DOTFILES_HOME/p10k.zsh.symlink" "$HOME/.p10k.zsh"

    # jetbrains's ideavim(config)
    fileLink ".ideavim(config)" "$TRUJUNZHANG_DOTFILES_HOME/ideavimrc.symlink" "$HOME/.ideavimrc"

    # editor(config)
    fileLink ".editor(config)" "$TRUJUNZHANG_DOTFILES_HOME/editorconfig.symlink" "$HOME/.editorconfig"

    # Leader Key(config)
    fileLink "Leader-Key(config)" "$TRUJUNZHANG_DOTFILES_HOME/config/leader-key/config.json" "$PATH_USERPROFILE_APPLICATION_SUPPORT/Leader Key/config.json"

    # docker(daemon.json)
    mkdir -p "$Home/.docker"
    fileLink "docker(daemon.json)" "$TRUJUNZHANG_DOTFILES_HOME/config/docker/daemon.json" "$HOME/.docker/daemon.json"

    # git(config)
    fileLink ".git(config)" "$TRUJUNZHANG_DOTFILES_HOME/gitconfig.symlink" "$HOME/.gitconfig"
    fileLink ".git(global)" "$TRUJUNZHANG_DOTFILES_HOME/gitignore_global.symlink" "$HOME/.gitignore_global"

    directoryLink "dotenv(Express.js environment variables)" "$ORGANIZATIONS_HOME/TRUJUNZHANG/dotenv" "$HOME/.dotenv"
    # x86
    #  v1.0.0
    #  https://github.com/Hammerspoon/hammerspoon/releases/tag/1.0.0
    directoryLink "hammerspoon(config)" "$TRUJUNZHANG_DOTFILES_HOME/config/hammerspoon" "$HOME/.hammerspoon"
    directoryLink "karabiner(config)" "$TRUJUNZHANG_DOTFILES_HOME/config/karabiner" "$HOME/.config/karabiner"

    fileLink "ruby(gemrc)" "$TRUJUNZHANG_DOTFILES_HOME/config/gem/gemrc" "$HOME/.config/gem/gemrc"

    # Tmux(All)
    # fileLink "tmux(config)"       "$TMUX_CONFIG"          "$HOME/.tmux.conf"
    # fileLink "tmux(config.local)" "$TMUX_CONFIG_LOCAL"    "$HOME/.tmux.conf.local"

    # Android Environment
    # directoryLink "sdk(Android)"       "/Volumes/Data/ALLNew_Macbook/Users/djzhang/Library/Android"   "$HOME/Library/Android"
    # directoryLink ".android(Android)"  "/Volumes/Data/ALLNew_Macbook/Users/djzhang/.android"          "$HOME/.android"
    # directoryLink ".gradle(Android)"   "/Volumes/Data/ALLNew_Macbook/Users/djzhang/.gradle"           "$HOME/.gradle"

    # Node.js
    fileLink "Yarn(config)" "$TRUJUNZHANG_DOTFILES_HOME/config/yarn/.yarnrc" "$HOME/.yarnrc" "delete"
    directoryLink "npm(config)" "$TRUJUNZHANG_DOTFILES_HOME/config/npm" "$HOME/.config/npm" "delete"
    fileLink "npm(config)" "$TRUJUNZHANG_DOTFILES_HOME/config/npm/npmrc" "$HOME/.npmrc" "delete"
    fileLink "npm(netrc)" "$TRUJUNZHANG_DOTFILES_HOME/config/npm/netrc" "$HOME/.netrc" "delete"

    fileLink "curl(curlrc)" "$TRUJUNZHANG_DOTFILES_HOME/config/curl/curlrc" "$HOME/.curlrc"

    # GUI.for.SingBox
    # v1.8.8
    # directoryLink "SingBox(config)" "$TRUJUNZHANG_DOTFILES_HOME/config/GUI.for.SingBox-djzhang" "/Users/djzhang/Library/Application Support/GUI.for.SingBox" "delete"
    # v1.9.3
    directoryLink "SingBox(config)" "$TRUJUNZHANG_DOTFILES_HOME/config/GUI.for.SingBox-hxyin" "/Users/djzhang/Library/Application Support/GUI.for.SingBox" "delete"
    # directoryLink "SingBox(config)" "$TRUJUNZHANG_DOTFILES_HOME/config/GUI.for.SingBox-singbox" "/Users/djzhang/Library/Application Support/GUI.for.SingBox" "delete"

    # GUI.for.clash
    # v1.14.1(ok)
    # directoryLink "clash(config)" "$TRUJUNZHANG_DOTFILES_HOME/config/GUI.for.Clash-djzhang" "/Users/djzhang/Library/Application Support/GUI.for.Clash" "delete"
    directoryLink "clash(config)" "$TRUJUNZHANG_DOTFILES_HOME/config/GUI.for.Clash-singbox" "/Users/djzhang/Library/Application Support/GUI.for.Clash" "delete"
    # directoryLink "clash(config)" "$TRUJUNZHANG_DOTFILES_HOME/config/GUI.for.Clash-wanghao" "/Users/djzhang/Library/Application Support/GUI.for.Clash" "delete"
}

# function link_cocoapods {
# cocoapods(Repository)
# mkdir -p "$HOME/.cocoapods/repos/trunk"
# directoryLink ".cocoapods(Repository)"   "/Volumes/MacDevelop/.cocoapods/Specs/Specs"           "$HOME/.cocoapods/repos/trunk/Specs"

# cocoapods(Github)
# directoryLink ".cocoapods(github[@common])"   "/Volumes/MacDevelop/.github/@common"    "$ORGANIZATIONS_HOME/__CACHES/github/@common"
# directoryLink ".cocoapods(github[@spec])"   "/Volumes/MacDevelop/.github/@spec"        "$ORGANIZATIONS_HOME/__CACHES/github/@spec"

# cocoapods(Cache)
# directoryLink ".cocoapods(Cache)"   "/Volumes/MacDevelop/.Caches/CocoaPods"           "$HOME/Library/Caches/CocoaPods"
# }

# =============================
# Flutter
# =============================

function link_getx_shell {
    # flutter tool(getx style)
    fileLink "Getx(style)" "$TRUJUNZHANG_DOTFILES_HOME/bash/flutter/getx_style.sh" "$SYSTEM_BIN_PATH/getx_style"
    chmod +x "$SYSTEM_BIN_PATH/getx_style"

    # flutter tool(getx page)
    fileLink "Getx(page)" "$TRUJUNZHANG_DOTFILES_HOME/bash/flutter/getx_page.sh" "$SYSTEM_BIN_PATH/getx_page"
    chmod +x "$SYSTEM_BIN_PATH/getx_page"

    # flutter tool(getx page no binding)
    fileLink "Getx(page_no_binding)" "$TRUJUNZHANG_DOTFILES_HOME/bash/flutter/getx_page_no_binding.sh" "$SYSTEM_BIN_PATH/getx_page_no_binding"
    chmod +x "$SYSTEM_BIN_PATH/getx_page_no_binding"

    # flutter tool(getx widget)
    fileLink "Getx(widget)" "$TRUJUNZHANG_DOTFILES_HOME/bash/flutter/getx_widget.sh" "$SYSTEM_BIN_PATH/getx_widget"
    chmod +x "$SYSTEM_BIN_PATH/getx_widget"

    # flutter tool(getx rest)
    fileLink "Getx(rest)" "$TRUJUNZHANG_DOTFILES_HOME/bash/flutter/getx_rest.sh" "$SYSTEM_BIN_PATH/getx_rest"
    chmod +x "$SYSTEM_BIN_PATH/getx_rest"
}

# ======================================
# ios cocoapods for React native
# ======================================

function link_user_bin_shell {
    fileLink "Cocoapods(offline)" "$TRUJUNZHANG_DOTFILES_HOME/USERS/cocoapods/offline_local_ios_pods.sh" "$SYSTEM_BIN_PATH/offline_local_ios_pods"
    chmod +x "$SYSTEM_BIN_PATH/offline_local_ios_pods"

    fileLink "okular(run)" "$TRUJUNZHANG_DOTFILES_HOME/linux/okular/okular_macos.sh" "$SYSTEM_BIN_PATH/okular_macos"
}

# ======================================
# Run custom apps
# ======================================
function link_run_apps_shell {
    fileLink "Apps(custom)" "$TRUJUNZHANG_DOTFILES_HOME/applescript/system/run_my_apps.sh" "$SYSTEM_BIN_PATH/run_my_apps"
    chmod +x "$SYSTEM_BIN_PATH/run_my_apps"
}

function link_user_apps_to_system_folder {
    directoryLink "App(Karabiner-Elements)" "$HOME/Applications/Karabiner-Elements.app" "/Applications/Karabiner-Elements.app"
    directoryLink "App(Karabiner-EventViewer)" "$HOME/Applications/Karabiner-EventViewer.app" "/Applications/Karabiner-EventViewer.app"
    directoryLink "App(Vibe Island)" "$HOME/Applications/Vibe Island.app" "/Applications/Vibe Island.app"

    # Applications
    # directoryLink "yybao(Application)" "$HOME/Applications/YYBMacApp.app" "/Applications/YYBMacApp.app"
    directoryLink "yybao(Application-mobile)" "$HOME/Applications/腾讯应用宝" "/Applications/腾讯应用宝"
}

# Nginx downloads
function link_nginx_http {
    # directoryLink "nginx(Download)"   "$ORGANIZATIONS_HOME/__CACHES/github/@http"     "/usr/local/var/www/@http"
    directoryLink "nginx(Download)" "$ORGANIZATIONS_HOME/__CACHES/github/@http" "$HOMEBREW_HOME/var/www/@http"
}

function link_yybao_allxxx {
    YYBAO_LINK_ALL_PATH="/Volumes/MacGame/MacApps/YYBao-ALL"
    YYBAO_LINK_APPLICATION_PATH="$YYBAO_LINK_ALL_PATH/Applications"
    YYBAO_LINK_SUPPORT_PATH="$YYBAO_LINK_ALL_PATH/Application Support"

    YYBAO_LINK_ALL_PATHxxx="/Volumes/MacGame/MacApps/YYBao-ALL/Application/腾讯应用宝"

    # Applications
    directoryLink "yybao(Application)" "${YYBAO_LINK_APPLICATION_PATH}/YYBMacApp.app" "/Applications/YYBMacApp.app"
    directoryLink "yybao(Application-mobile)" "${YYBAO_LINK_APPLICATION_PATH}/腾讯应用宝" "/Applications/腾讯应用宝"

    # drwxr-xr-x  22 djzhang  staff   704B Oct 28 20:22 com.tencent.yybmac
    # drwxr-xr-x   5 djzhang  staff   160B Oct 28 18:06 com.tencent.yybmac.app.com.cat.readall
    # drwxr-xr-x   5 djzhang  staff   160B Oct 28 18:05 com.tencent.yybmac.app.com.phoenix.read
    # drwxr-xr-x   5 djzhang  staff   160B Oct 28 20:20 com.tencent.yybmac.app.com.ss.android.article.video
    # drwxr-xr-x  11 djzhang  staff   352B Oct 28 20:18 com.tencent.yybmac.engine
    # drwxr-xr-x   5 djzhang  staff   160B Oct 28 18:03 com.tencent.yybmac.healthagent
    # drwxr-xr-x  11 djzhang  staff   352B Oct 28 18:13 com.tencent.yybmac.wine.engine

    # Application support in the $HOME's Library
    directoryLink "yybao(Library)" "${YYBAO_LINK_SUPPORT_PATH}/com.tencent.yybmac" "/$PATH_USERPROFILE_APPLICATION_SUPPORT/com.tencent.yybmac"
    directoryLink "yybao(Library)" "${YYBAO_LINK_SUPPORT_PATH}/com.tencent.yybmac.app.com.cat.readall" "/$PATH_USERPROFILE_APPLICATION_SUPPORT/com.tencent.yybmac.app.com.cat.readall"
    directoryLink "yybao(Library)" "${YYBAO_LINK_SUPPORT_PATH}/com.tencent.yybmac.app.com.phoenix.read" "/$PATH_USERPROFILE_APPLICATION_SUPPORT/com.tencent.yybmac.app.com.phoenix.read"
    directoryLink "yybao(Library)" "${YYBAO_LINK_SUPPORT_PATH}/com.tencent.yybmac.app.com.ss.android.article.video" "/$PATH_USERPROFILE_APPLICATION_SUPPORT/com.tencent.yybmac.app.com.ss.android.article.video"
    directoryLink "yybao(Library)" "${YYBAO_LINK_SUPPORT_PATH}/com.tencent.yybmac.engine" "/$PATH_USERPROFILE_APPLICATION_SUPPORT/com.tencent.yybmac.engine"
    directoryLink "yybao(Library)" "${YYBAO_LINK_SUPPORT_PATH}/com.tencent.yybmac.healthagent" "/$PATH_USERPROFILE_APPLICATION_SUPPORT/com.tencent.yybmac.healthagent"
    directoryLink "yybao(Library)" "${YYBAO_LINK_SUPPORT_PATH}/com.tencent.yybmac.wine.engine" "/$PATH_USERPROFILE_APPLICATION_SUPPORT/com.tencent.yybmac.wine.engine"
}

function link_mac_app_cloud {
    HOME_ONE_DRIVE_APP_CLOUD="$PATH_USERPROFILE_LIBRARY/CloudStorage/OneDrive-Personal/AppCloud"
    # directoryLink "cloud(Pieces.os)" "$HOME_ONE_DRIVE_APP_CLOUD/com.pieces.os" "$PATH_USERPROFILE_LIBRARY/com.pieces.os"
    # directoryLink "cloud(Pieces.app)" "$HOME_ONE_DRIVE_APP_CLOUD/com.pieces.pfd" "$PATH_USERPROFILE_LIBRARY/com.pieces.pfd"
}

function link_mac_user {
    HOME_PROFILE_BACKUP_PATH="/Volumes/MacWork/ProfileBackup"
    HOME_MACGAME_PATH="/Volumes/MacGame"
    HOME_MAC_CACHE_PATH="/Volumes/MacGame/MacCache"

    # directoryLink "app(google chrome)" "$HOME/Applications/Google Chrome.app" "/Applications/Google Chrome.app"
    # directoryLink "app(brave nightly)" "$HOME/Applications/Browser Nightly.app" "/Applications/Browser Nightly.app"

    # infuse
    directoryLink "Parallels(vm)" "$HOME_MACGAME_PATH/Parallels" "$HOME/Parallels"

    # infuse
    directoryLink "fold(infuse)" "$HOME_MACGAME_PATH/movies/tmpFold" "$HOME/Movies/Infuse/tmpFold"

    # orbstack
    directoryLink "data(orbstack)" "$HOME_MAC_CACHE_PATH/orbstack/data" "$HOME/Library/Group Containers/HUAQ24HBR6.dev.orbstack/data"

    # genymotion
    directoryLink "data(genymotion)" "$HOME_MAC_CACHE_PATH/.Genymobile" "$HOME/.Genymobile"

    # android
    # directoryLink "android(avd-fold)" "/Users/djzhang/.android" "$HOME/.android"
    directoryLink "android(avd)" "$HOME_MAC_CACHE_PATH/.android" "$HOME/.android"

    # directoryLink "android(gradle)"    "/Users/djzhang/.gradle"                                  "$HOME/.gradle"
    # directoryLink "android(gradle)"    "$HOME_PROFILE_BACKUP_PATH/dev-android/Gradle/.gradle"     "$HOME/.gradle"
    directoryLink "android(gradle)" "$HOME_MAC_CACHE_PATH/.gradle" "$HOME/.gradle"

    directoryLink "android(sdk)" "$HOME_MAC_CACHE_PATH/Android" "$HOME/Library/Android"

    # pyenv
    directoryLink "python(env)" "$HOME_MAC_CACHE_PATH/.pyenv" "$HOME/.pyenv"

    # npm(cache)
    directoryLink "npm(cache)" "$HOME_MAC_CACHE_PATH/nvmCaches/.npm" "$HOME/.npm"

    # craft(cache)
    directoryLink "craft(cache)" "$HOME_MAC_CACHE_PATH/CraftRoot" "$HOME/CraftRoot"

    # home(cache)
    directoryLink "HomeCache(npm)" "$HOME_MAC_CACHE_PATH/HomeCache/npm" "$HOME/.cache/npm"
    directoryLink "HomeCache(ccache)" "$HOME_MAC_CACHE_PATH/HomeCache/ccache" "$HOME/.cache/ccache"
    directoryLink "HomeCache(typescript)" "$HOME_MAC_CACHE_PATH/HomeCache/typescript" "$HOME/.cache/typescript"

    # home(ollama)
    directoryLink "HomeCache(ollama)" "$HOME_MAC_CACHE_PATH/HomeOllama" "$HOME/.ollama"

    # ios
    # directoryLink "ios(.cocoapods)"          "$HOME_PROFILE_BACKUP_PATH/dev-ios/.cocoapods"           "$HOME/.cocoapods"
    directoryLink "ios(.offline-git)" "$HOME_MAC_CACHE_PATH/__CACHES" "$ORGANIZATIONS_HOME/__CACHES"
    # directoryLink "ios(.offline-git)"        "$HOME_MACMINI_PATH/dev-ios/__CACHES"                    "$ORGANIZATIONS_HOME/__CACHES"
    # directoryLink "ios(Library-Caches)"      "$HOME_PROFILE_BACKUP_PATH/dev-ios/Caches/CocoaPods"     "$PATH_USERPROFILE_LIBRARY/Caches/CocoaPods"

    # home
    directoryLink "home(miniforge3)" "$HOME_PROFILE_BACKUP_PATH/home/miniforge3" "$HOME/miniforge3"

    # Parallels Desktop
    directoryLink "win11(Parallels Desktop)" "$HOME_MACGAME_PATH/VMDesktop/Windows 11.pvm" "$HOME/Parallels/Windows 11.pvm"

    # jenkins
    directoryLink "jenkins(profile)" "$HOME_MAC_CACHE_PATH/jenkins" "$HOME/jenkins"
    directoryLink "jenkins(profile)" "$HOME_MAC_CACHE_PATH/jenkins" "$HOME/.jenkins"

    # crossover
    directoryLink "crossover(app)" "$HOME_MACGAME_PATH/MacApps/current/CrossOver-26.3.app" "/Applications/CrossOver.app" "delete"

    # Enjoyable
    # fileLink "Enjoyable(plist)" "$TRUJUNZHANG_DOTFILES_HOME/config/Enjoyable/com.yukkurigames.Enjoyable.plist" "$HOME/Library/Preferences/com.yukkurigames.Enjoyable.plist"

    # homebrew
    # directoryLink "homebrew(home)" "$HOME_MAC_CACHE_PATH/homebrew" "/opt/homebrew"

    # docker
    # directoryLink "docker(containers)" "$HOME_MAC_CACHE_PATH/docker-containers" "$HOME/Library/Containers/Docker"
}

# mkdir -p "/usr/local/bin"

# ====================================================================
# ====================================================================
#         All folder
# ====================================================================
# ====================================================================
mkdir -p "$HOME/.local"
mkdir -p "$HOME/.local/share"
mkdir -p "$HOME/.local/bin"
mkdir -p "$HOME/.config"

if [[ $MY_MAC_TYPE == "$MAC_TYPE_MINI" ]]; then
    mkdir -p "/Volumes/MacOS/Users/djzhang/Desktop/TAGGame"
fi

link_all() {
    link_homebrew
    link_applescript
    link_config_fold
    link_ide_configs
    link_symlink
    link_emacs
    # link_cocoapods
    # link_getx_shell
    link_user_bin_shell
    link_run_apps_shell
    link_nginx_http
    # link_yybao_all
    # link_mac_app_cloud
    if [[ $MY_MAC_TYPE == "$MAC_TYPE_MINI" ]]; then
        # info M2
        link_mac_user
    fi
    link_games_save_location_path
    link_apps_games_in_applications
    link_saved_games_location
    link_user_apps_to_system_folder
}

link_only_test() {
    # link_yybao_all
    link_symlink
}

link_all
# link_only_test

show_info

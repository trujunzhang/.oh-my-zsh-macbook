function dinstall_emacs_plus
    brew trust d12frosted/emacs-plus
    brew tap d12frosted/emacs-plus

    # Pre-built binaries (fast, ~1 min)
    # brew install --cask emacs-plus-app # latest release

    brew install emacs-plus
end

# homebrew
# brew services start d12frosted/emacs-plus/emacs-plus@30
# function binstall-emacs
#     if not test -d "$HOMEBREW_HOME/opt/emacs-plus@30"
#         brew tap d12frosted/emacs-plus
#         brew install emacs-plus@30 --with-spacemacs-icon --with-native-comp
#         brew link emacs-plus@30
#     end
#     if not test -d "/Applications/Emacs.app"
#         ln -s $HOMEBREW_HOME/opt/emacs-plus@30/Emacs.app /Applications
#     end
# end

# macvim
# alias gvim='$ORGANIZATIONS_HOME/__APPLICATIONS/IDES/MacVim.app/Contents/MacOS/Vim -g'

# neovim
alias neovimcheck="nvim +checkhealth"
alias neovimplugininstall="nvim +PlugInstall"

# lunarvim
alias lvimUpdateReset="lvim +LvimUpdate +LvimCacheReset +q"
alias wrmvimsession="rm -rf $HOME/.local/share/nvim/sessions"

# chemacs2
# https://github.com/plexus/chemacs2
alias emacsdoom="emacs --with-profile=doom"
alias emacsspace="emacs --with-profile=spacemacs"
alias etspace="echo spacemacs >~/.emacs-profile"
alias etdoom="echo doom >~/.emacs-profile"
alias edoominstall="$ORGANIZATIONS_HOME/IDES/emacs-shim/doom-emacs/bin/doom install"
alias edoomsync="$ORGANIZATIONS_HOME/IDES/emacs-shim/doom-emacs/bin/doom sync"
alias edoomdoctor="$ORGANIZATIONS_HOME/IDES/emacs-shim/doom-emacs/bin/doom doctor"

function killvim
    kill $(ps aux | grep 'neovim' | awk '{print $2}')
end

# neovim
alias l="lvim"
# alias n="nvim"
alias vsc="code ."

# Switching Configs in Neovim
# see: https://michaeluloth.com/neovim-switch-configs/
# UpdateRemotePlugins

alias NVIM_APPNAME='nvim-lazyvim nvim'
alias vd='nvim' # default Neovim config
# alias vz='NVIM_APPNAME=nvim-lazyvim nvim' # LazyVim
# alias vc='NVIM_APPNAME=nvim-nvchad nvim' # NvChad
# alias vk='NVIM_APPNAME=nvim-kickstart nvim' # Kickstart
# alias va='NVIM_APPNAME=nvim-astrovim nvim' # AstroVim
# alias w='NVIM_APPNAME=nvchad-wSedlacek nvim' # NvChad
# alias m='NVIM_APPNAME=nvchad-mgastonportillo nvim' # NvChad
# alias a='NVIM_APPNAME=nvchad-Alexis12119 nvim' # NvChad
# alias nv='NVIM_APPNAME=nvim-2kabhishek nvim' # Standard neovim
# alias c='NVIM_APPNAME=nvim-craftzdog nvim' # Standard neovim
# alias vb='NVIM_APPNAME=nvchad-Backup nvim' # Standard neovim
alias t='NVIM_APPNAME=nvchad-Starter nvim' # Standard neovim
# alias k='NVIM_APPNAME=nvchad-djzhang nvim' # Standard neovim
alias k='NVIM_APPNAME=neovim-linkarzu nvim' # Standard neovim
alias j='NVIM_APPNAME=neovim-djzhang nvim' # Standard neovim
alias b='NVIM_APPNAME=nvchad-djzhang nvim' # Standard neovim

# alias uw='NVIM_APPNAME=nvchad-wSedlacek neovide' # NvChad
# alias un='NVIM_APPNAME=nvim-2kabhishek neovide' # Standard neovim
# alias uc='NVIM_APPNAME=nvim-craftzdog neovide' # Standard neovim
# alias ucb='NVIM_APPNAME=nvchad-Backup neovide' # Standard neovim
# alias ut='NVIM_APPNAME=nvchad-Starter neovide' # Standard neovim
alias ub='NVIM_APPNAME=nvchad-linkarzu neovide' # Standard neovim

# Emacs
# alias emacs='open -a $ORGANIZATIONS_HOME/__APPLICATIONS/IDES/Emacs.app $1'
alias emacsd="emacs -debug-init"
alias e="emacs -nw --with-profile doom"
alias s="emacs -nw --with-profile spacemacs"

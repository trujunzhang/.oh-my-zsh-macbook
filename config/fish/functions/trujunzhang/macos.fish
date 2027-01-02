alias dcd_home="cd $TRUJUNZHANG_DOTFILES_HOME"

alias dinstall_lm_studio_bionic="brew install --cask --appdir='~/Applications' lm-studio-bionic"

function dsearch_homebrew_app_by_name
    set appName $argv[1]
    brew search --casks $appName
end

# Homebrew
# alias brew_upgrade='brew upgrade'
# alias brew_outDated='brew outdated'

function dupdate_homebrew_app
    brew update --verbose
    brew upgrade --verbose
    # brew outdated --verbose
end

# function brew_install_kegworks
#     export HOMEBREW_API_DOMAIN="https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles/api"
#     export HOMEBREW_BOTTLE_DOMAIN="https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles"
#
#     # https://github.com/Kegworks-App/Kegworks
#     brew install --cask --no-quarantine Kegworks-App/kegworks/kegworks
# end

function brew_install_app
    export HOMEBREW_API_DOMAIN="https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles/api"
    export HOMEBREW_BOTTLE_DOMAIN="https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles"

    set app $argv[1]
    brew install $app
end

function dinstall_sikarugir
    # brew upgrade
    brew trust Sikarugir-App/sikarugir
    brew install --cask Sikarugir-App/sikarugir/sikarugir
end

function dmac_user_link
    echo "link: /Volumes/MacUser/djzhang -> /Volumes/MacOS/Users/djzhang"

    if [ -d /Volumes/MacOS/Users/djzhangxxx ]
        echo "already exist: /Volumes/MacOS/Users/djzhangxxx"
    else if [ -d /Volumes/MacOS/Users/djzhang ]
        echo "already exist: /Volumes/MacOS/Users/djzhang"
        sudo mv /Volumes/MacOS/Users/djzhang /Volumes/MacOS/Users/djzhangxxx
    end
    sudo ln -s /Volumes/MacUser/djzhang /Volumes/MacOS/Users/djzhang
end

alias denv_info_mac_type='echo "your mac type, $MY_MAC_TYPE!"'

alias wcdxxx="mkdir -p /tmp/xxx && cd /tmp/xxx"
alias wdwxxx="mkdir -p ~/Downloads/xxx && cd ~/Downloads/xxx"

# macos
alias wh_shutdown_mac="sudo shutdown -h now"
alias wh_restart_mac="sudo shutdown -r now"

alias https_proxy_v2ray="export https_proxy=http://127.0.0.1:1087"
alias http_proxy_v2ray="export http_proxy=http://127.0.0.1:1087"

# proxy on the terminal
alias dproxy_ip="curl ipinfo.io"
alias dproxy_git="git config --global http.proxy http://127.0.0.1:7890 && git config --global https.proxy https://127.0.0.1:7890"
alias dproxy_npm="npm config set proxy http://127.0.0.1:7890 && npm config set https-proxy http://127.0.0.1:7890"

# alias git_set_v2ray_proxy="git config --global http.proxy http://127.0.0.1:1087"
# alias git_set_clash_proxy_http="git config --global http.proxy http://127.0.0.1:7890"
# alias git_set_clash_proxy_https="git config --global https.proxy https://127.0.0.1:7890"
# alias git_set_clash_proxy="git_set_clash_proxy_http && git_set_clash_proxy_https"
# alias git_checkout_proxy="git config --global http.proxy"

# ssh-agent.plugin

alias slssh="ssh djzhang@192.168.1.106"
alias sdssh="ssh deploy@192.168.1.106"

alias vpssh="ssh root@162.243.193.200"
alias vdssh="ssh deploy@104.236.77.182"
alias vaassh="ssh deploy@139.59.15.125"

alias ecssh="sudo ssh -i "/Applications/scruby-ubuntu-virginia.pem" ubuntu@ec2-107-22-106-218.compute-1.amazonaws.com"

function dmac_run_app_ok
    set app $argv[1]
    xattr -cr /Applications/$app
end

function dmac_genymotion_vm_open
    set genymotion_app_folder /Volumes/MacGame/MacApps/current/Genymotion
    set vm_name 44812fe8-3294-40aa-a9d1-ebd08b971ecc

    $genymotion_app_folder/Genymotion.app/Contents/MacOS/player.app/Contents/MacOS/player --vm-name $vm_name --referer launchpad --no-update-check
end

function dmac_genymotion_local_network
    adb shell settings put global captive_portal_http_url https://www.google.cn/generate_204
    adb shell settings put global captive_portal_https_url https://www.google.cn/generate_204
    adb shell settings put global ntp_server 1.hk.pool.ntp.org
end

# Global library
# melos
#   Splitting up large code bases into separate independently versioned packages is extremely useful for code sharing.
#   https://pub.dev/packages/melos
# asset generator
#   Automatically generate the dart file for pubspec.yaml
#   https://pub.dev/packages/flutter_asset_generator
# dartdoc
#   Use dartdoc to generate HTML documentaton for your Dart package.
#   https://pub.dev/packages/dartdoc
# dhttpd
#   An easy way to run an HTTP server locally is to use the dhttpd package.
#   https://pub.dev/packages/dhttpd
alias fglobal='pub global activate melos && pub global activate flutter_asset_generator && pub global activate dartdoc && pub global activate dhttpd'
alias fgendoc='dartdoc'
alias fhttpdoc='dhttpd --path doc/api'
alias fhttpweb='dhttpd --path build/web'

# VPS
alias wsshbwg='ssh -p 27449 root@176.122.172.101'
alias wsshcopybwg='ssh-copy-id -p 27449 root@176.122.172.101'
alias wsshlocal='ssh ubuntu@'
alias wsshcopylocal='ssh-copy-id ubuntu@'
# alias wsshtmp='ssh root@'
# alias wsshcopytmp='ssh-copy-id root@'
alias wsshtmp='ssh root@'
alias wsshcopytmp='ssh-copy-id root@'
alias wsshdns='ssh root@ok.myv2ray.xyz'

# djzhang's cmd
alias dfpython="cd $TRUJUNZHANG_DOTFILES_HOME/USERS/python"
alias drunvpn="cd $TRUJUNZHANG_DOTFILES_HOME/USERS/python && python vpn_connect.py"
alias drv="cd $TRUJUNZHANG_DOTFILES_HOME/USERS/python && python vpn_connect.py"
alias drun_onekeymac="cd $TRUJUNZHANG_DOTFILES_HOME && ./one_key_macbook.sh"
alias drun_onekeyenv="cd $TRUJUNZHANG_DOTFILES_HOME && ./envLinks.sh"
alias drun_git_offline="cd $TRUJUNZHANG_DOTFILES_HOME/USERS/cocoapods && ./generator_git_offline.sh"
alias drun_grpc__branch="cd $TRUJUNZHANG_DOTFILES_HOME/USERS/cocoapods/grpc && ./generator_grpc_git_branch.sh"
alias drun_all_local_git_update="cd $TRUJUNZHANG_DOTFILES_HOME/bash && ./local_git_update.sh"
alias drun_pods_offline="cd $TRUJUNZHANG_DOTFILES_HOME/USERS/cocoapods && node offline.js"

# alias drun_http='cd $ORGANIZATIONS_HOME/__CACHES/github && python -m http.server --cgi 8080'
alias drun_http_github="python -m http.server --cgi 9000 --directory $ORGANIZATIONS_HOME/__CACHES/github"
alias drun_http_share_linux="python -m http.server --cgi 9000 --directory /Volumes/MacGame/movies/ubuntu_http"

alias dopen_okular="bash $TRUJUNZHANG_DOTFILES_HOME /linux/okular/okular_macos.sh"

alias dproject_git_push="bash $TRUJUNZHANG_DOTFILES_HOME/bash/project_local_git_push.sh push"
alias dproject_git_restore="bash $TRUJUNZHANG_DOTFILES_HOME/bash/project_local_git_push.sh restore"

alias dkill_paralles_desktop="sh $TRUJUNZHANG_DOTFILES_HOME/bash/umac/kill_macos_apps.sh 'prl_client_app'"

alias dapp_fish_reload="exec fish"

alias dmac_install_homebrew_official='/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"'

# alias dmac_first_unzip='unzip -o "/Volumes/MacGame/MacCache/apps/Applications/*.zip" -d /Applications'
# alias dmac_second_unzip='unzip -o "/Volumes/MacGame/MacCache/apps/v2ray/*.zip" -d /Applications'

alias dmac_macbook_pro_disable_sleeping_mode="sudo pmset disablesleep 1"

alias dmac_switch_off_spotlight="sudo mdutil -a -i off"
alias dmac_link_homebrew="sudo ln -s /Volumes/MacGame/MacCache/homebrew /opt/homebrew"
alias dmac_vim_jenkins_plist="sudo vim /opt/homebrew/opt/jenkins-lts/homebrew.mxcl.jenkins-lts.plist"

alias dmac_jenkins_services_restart="brew services restart jenkins-lts"
alias dmac_aerospace_enable_toggle="aerospace enable toggle"

# macos
alias dmac_install_rosetta="softwareupdate --install-rosetta"

alias dmac_master_disable="sudo spctl --master-disable"

alias dmac_metalhub_on="/bin/launchctl setenv MTL_HUD_ENABLED 1"
alias dmac_metalhub_off="/bin/launchctl setenv MTL_HUD_ENABLED 0"

function dmac_install_common_apps
    mkdir -p /tmp/Applications/unzip
    cp /Volumes/MacGame/MacCache/apps/Applications/*.zip /tmp/Applications
    unzip "/tmp/Applications/*.zip" -d /tmp/Applications/unzip
    # cp -Rvp "/tmp/Applications/unzip/*.app" "/Applications"

    open /tmp/Applications/unzip
end

function dmac_games_sign
    set gameFolder /Volumes/MacGame/AppGames
    set file_path (p_scan_files_names_with_dir "$gameFolder" "app")

    info_red_color "selected game name: $file_path"

    if [ -d $file_path]
        info_red_color " Processing file: $file_path"
        xattr -cr "$file_path" && codesign --force --deep --sign - "$file_path"
    end
end

function dsetup_mkv_default_player
    # Example for VLC:
    # set media_player_Bundle_ID "org.videolan.vlc"
    set media_player_Bundle_ID "com.etinysoft.totalvideoplayer"
    duti -s $media_player_Bundle_ID mkv all
end

function dapp_link_macos_to_application
    set user_applications /Volumes/MacUser/Applications
    # set file_name (p_scan_files_names "$user_applications" "app")
    # set file_name (find "$user_applications" -iname "*macOS*")
    # set file_name (find "/Volumes/MacUser/Applications" -iname "*macOS*")
    # set file_name (find "$user_applications" -iname "*Install*" -maxdepth 1)

    # echo 'link macos name: $file_name'

    # if [ -d $file_name ]
    #     info_red_color " 🎉 Selected macos file name: <$file_name>"
    #     ln -s "$user_applications/$file_name" "/Applications/$file_name"
    # else
    #     info_green_color "no selected file! <$file_name>"
    # end

    set -l target_dir /Volumes/MacUser/Applications
    set -l pattern macos

    # Search for the first matching file and store it in a local variable
    set -l found_file (find "$target_dir" -maxdepth 1 -type d -iname "*$pattern*" | head -n 1)

    if test -n "$found_file"
        # $found_file is "/Volumes/MacUser/Applications/Install macOS 27 Golden Gate.app" 
        echo "Found file path: $found_file"
        set file_name (path basename $found_file)
        echo "Found file name: $file_name"
        # Use $found_file here for your next steps

        set dest_path "/Applications/$file_name"
        if [ -L "$dest_path" ]
            rm "$dest_path"
        end
        ln -s "$found_file" "$dest_path"
        echo "link to $dest_path successfully"
    else
        echo "No matching file found. $found_file"
    end
end

# MacUserApplications
# /Volumes/MacUserApplications
# /Volumes/MacUser/MacUserApplications
function dapp_create_volumes_MacUserApplications
    set source_path /Volumes/MacUser/MacUserApplications
    set dest_path /Volumes/MacUserApplications
    if [ -L "$dest_path" ]
        sudo rm "$dest_path"
    end
    sudo ln -s "$source_path" "$dest_path"
    echo "link to $dest_path successfully"
end

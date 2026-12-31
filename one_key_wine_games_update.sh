#!/usr/bin/env bash

source ./bash/shellUtils.sh
source ./bash/games/native-games.sh
source ./bash/games/games-data.sh

# OLD_VERSION="107103"
# OLD_VERSION="108103"
# OLD_VERSION="1010104"
# OLD_VERSION="1011106"
# OLD_VERSION="1011x106"
# OLD_VERSION="1101x1021"
OLD_VERSION="toxic1113"
# OLD_VERSION="toxic1113"
# OLD_VERSION="toxic262"
# NEW_VERSION="108103"
# NEW_VERSION="toxic262"
# NEW_VERSION="1101x1021"
# NEW_VERSION="toxic1113"
NEW_VERSION="1102x1031"

# 108103_wine
TEMPLATE_WINE_FILE_NAME="${NEW_VERSION}.app"
TEMPLATE_WINE_APP_PATH="$APP_GAMES_PATH/${TEMPLATE_WINE_FILE_NAME}"

DEFAULTVALUE="ready"
# params: 'ready' "update"
Params="${1:-$DEFAULTVALUE}"

info "                         "
info "=================================================================================="
info "Bash version ${BASH_VERSION}...           "
info "                                          "
info "** OLD VERSION:              $OLD_VERSION                        "
info "** NEW VERSION:              $NEW_VERSION                        "
info "** TEMPLATE FILE NAME:       $TEMPLATE_WINE_FILE_NAME            "
info "** TEMPLATE WINE APP PATH:   $TEMPLATE_WINE_APP_PATH                  "
info "=================================================================================="
info "                                          "

check_old_app_name() {
    game_name=$1

    check_real_app_name "$game_name"

    # check_app_existed "10" "$game_name"
    # check_app_existed "103" "$game_name"
    # check_app_existed "$OLD_VERSION" "$game_name"
    # check_app_existed "2477" "$game_name"
    # check_app_existed "whiskey" "$game_name"
}

OpenWineInlineConfigApp() {
    gameAppPath=$1

    normalConfigApp="${gameAppPath}/${InlineConfigAppInNornal}"
    toxicConfigApp="${gameAppPath}/${InlineConfigAppInToxicGame}"

    if [ -d "$normalConfigApp" ]; then
        info "  Open WineInline Config App: $normalConfigApp"
        open "$normalConfigApp"
    elif [ -d "$toxicConfigApp" ]; then
        info "  Open ToxicInline Config App: $toxicConfigApp"
        open "$toxicConfigApp"
    fi
}

do_when_new_file_exist() {
    install_folder_name=$1
    old_version_file_name=$2
    new_version_file_name=$3
    old_version_app_path=$4
    new_version_app_path=$5
    game_exe_name=$6

    success " [info] already exist new version game: $new_version_file_name"

    if [ -d "$old_version_app_path" ]; then

        old_game_path="${old_version_app_path}/$DRIVER_C_FOLDER_IN_WINE_APP/Games/$install_folder_name"
        if [ -d "$old_version_app_path/$DRIVER_C_FOLDER_IN_TOXICGAME_APP" ]; then
            old_game_path="${old_version_app_path}/$DRIVER_C_FOLDER_IN_TOXICGAME_APP/Games/$install_folder_name"
        fi

        new_game_path="${new_version_app_path}/$DRIVER_C_FOLDER_IN_WINE_APP/Games/$install_folder_name"
        if [ -d "$new_version_app_path/$DRIVER_C_FOLDER_IN_TOXICGAME_APP" ]; then
            new_game_path="${new_version_app_path}/$DRIVER_C_FOLDER_IN_TOXICGAME_APP/Games/$install_folder_name"
        fi

        if [ -d "$new_game_path" ]; then
            error "     new game path: '$new_game_path' already exist!"
        elif [ -d "$old_game_path" ]; then
            info "  [info]   Moving the installed game to new version app: $new_version_file_name"
            info "  [info]   old_game_path: $old_game_path"
            info "  [info]   new_game_path: $new_game_path"

            info "         Start moving the installed game to new version app: $new_version_file_name"
            mv "$old_game_path" "$new_game_path"
        else
            error "     old_game_path: $old_game_path not exist!"
        fi

    fi
}

do_when_old_file_exist() {
    install_folder_name=$1
    old_version_file_name=$2
    new_version_file_name=$3
    old_version_app_path=$4
    new_version_app_path=$5
    game_exe_name=$6

    success "Updating game: from $old_version_file_name to $new_version_file_name"

    if [ -d "$TEMPLATE_WINE_APP_PATH" ]; then
        info "[info]  Template app path:    $TEMPLATE_WINE_APP_PATH"
        info "[info]  New version app path: $new_version_app_path"
        info "[info]  Game exe name:        $game_exe_name"

        info "    Copying template app to new version app"

        cp -R "$TEMPLATE_WINE_APP_PATH" "$new_version_app_path"

        OpenWineInlineConfigApp "$new_version_app_path"
    else
        echo
        error "   [error]  new version app:'${new_version_file_name}' not exist!"
    fi
}

write_game_exe_file_to_config_file() {
    install_folder_name=$1
    old_version_file_name=$2
    new_version_file_name=$3
    old_version_app_path=$4
    new_version_app_path=$5
    game_exe_name=$6

    normalConfigApp="${new_version_app_path}/${InlineConfigAppInNornal}"
    normalConfigPlist="${new_version_app_path}/${InlineConfigPlistAppInNornal}"

    toxicConfigApp="${new_version_app_path}/${InlineConfigAppInToxicGame}"
    toxicConfigJson="${new_version_app_path}/${InlineConfigJsonInToxicGame}"

    if [ -d "$normalConfigApp" ]; then
        sleep 5
        killall launcher
        sleep 10

        info "    [info] <Sikarugir> writing 'game_exe_file' to plist file: '$game_exe_name'"

        if [[ -n "$game_exe_name" ]]; then
            plist_config_path=$normalConfigPlist

            # <key>Program Name and Path</key>
            # <string>/Games/Need for Speed Payback/NeedForSpeedPayback.exe</string>
            key="Program Name and Path"
            value="/Games/${install_folder_name}/${game_exe_name}"
            modify_plist_game_config $plist_config_path $key $value

            if [[ "$new_version_file_name" == *"mt"* ]]; then
                # <key>D3DMETAL</key>
                # <integer>0</integer>
                modify_plist_game_config $plist_config_path "D3DMETAL" "0"
            fi
        fi
    fi

    if [ -d "$toxicConfigApp" ]; then
        sleep 5
        killall launcher
        sleep 10

        # "exe_path" : "ToxicGame\/drive_c\/Games\/Assassins Creed IV Black Flag\/AC4BFSP.exe",
        # "exe_path" : "ToxicGame\/drive_c\/Games\/Assassins Creed IV Black Flag\/AC4BFSP.exe",
        # "backend" : "dxmt",
        # "backend" : "dxmt",

        info "    [info] <ToxicGame> writing 'game_exe_file' to config file: '$game_exe_name'"

        # check if a '$game_exe_name' is not empty
        if [[ -n "$game_exe_name" ]]; then
            node -e "let pkg=require('${toxicConfigJson}'); pkg['exe_path'] = \"ToxicGame\/drive_c\/Games\/${install_folder_name}\/${game_exe_name}\"; require('fs').writeFileSync('${toxicConfigJson}', JSON.stringify(pkg, null, 2));"

            if [[ "$new_version_file_name" == *"mt"* ]]; then
                node -e "let pkg=require('${toxicConfigJson}'); pkg['backend'] = 'dxmt'; require('fs').writeFileSync('${toxicConfigJson}', JSON.stringify(pkg, null, 2));"
            fi
        else
            error "    [error]  'game_exe_name' is empty!"
        fi
    fi
}

after_update() {
    install_folder_name=$1
    old_version_file_name=$2
    new_version_file_name=$3
    old_version_app_path=$4
    new_version_app_path=$5
    game_exe_name=$6

    old_version_app_path="$KegworksGames_Folder/${old_version_file_name}"
    old_version_app_back_path="$KegworksGames_Back_Folder/${old_version_file_name}"

    success "After update:"

    info "  [info]   old_game_path: $old_version_app_path"
    info "  [info]   old_game_back_path: $old_version_app_back_path"

    if [ ! -d "$old_version_app_path" ]; then
        error "not exist old version game: $old_version_file_name"
    elif [ -d "$old_version_app_back_path" ]; then
        error "    [error]  old version app back path: '$old_version_app_back_path' already exist!"
    else
        mkdir -p "$KegworksGames_Back_Folder"
        mv "$old_version_app_path" "$old_version_app_back_path"
    fi
}

update_wine_games() {
    info "Update wine games:"

    array=("$@")

    for ((i = 0; i < ${#array[@]}; i = i + 3)); do
        game_name="${array[$i + 0]}"
        install_folder_name="${array[$i + 1]}"
        game_exe_name="${array[$i + 2]}"

        # old version file name and path
        my_global_file_name="$game_name"
        check_old_app_name "$game_name"
        old_version_file_name="${my_global_file_name}.app"
        old_version_app_path="$KegworksGames_Folder/${old_version_file_name}"

        # new version file name and path
        new_version_file_name="${old_version_file_name//${OLD_VERSION}/${NEW_VERSION}}"
        new_version_app_path="$KegworksGames_Folder/${new_version_file_name}"

        echo
        info "  =========                                        "
        info "** old version file name:         $old_version_file_name                       "
        info "** old version app path:          $old_version_app_path                       "
        info "** new version file name:         $new_version_file_name                       "
        info "** new version app path:          $new_version_app_path                       "
        info "** game exe name:                 $game_exe_name"
        info "                                          "

        if [ ! -d "$old_version_app_path" ]; then
            error "not exist old version game: $old_version_file_name"
            continue

        elif [ -d "$new_version_app_path" ]; then
            do_when_new_file_exist "$install_folder_name" "$old_version_file_name" "$new_version_file_name" "$old_version_app_path" "$new_version_app_path" "$game_exe_name"
            write_game_exe_file_to_config_file "$install_folder_name" "$old_version_file_name" "$new_version_file_name" "$old_version_app_path" "$new_version_app_path" "$game_exe_name"

            after_update "$install_folder_name" "$old_version_file_name" "$new_version_file_name" "$old_version_app_path" "$new_version_app_path" "$game_exe_name"
        elif [ -d "$old_version_app_path" ]; then
            do_when_old_file_exist "$install_folder_name" "$old_version_file_name" "$new_version_file_name" "$old_version_app_path" "$new_version_app_path" "$game_exe_name"

            error "Waiting 80 seconds"
            sleep 80
            do_when_new_file_exist "$install_folder_name" "$old_version_file_name" "$new_version_file_name" "$old_version_app_path" "$new_version_app_path" "$game_exe_name"
            write_game_exe_file_to_config_file "$install_folder_name" "$old_version_file_name" "$new_version_file_name" "$old_version_app_path" "$new_version_app_path" "$game_exe_name"

            after_update "$install_folder_name" "$old_version_file_name" "$new_version_file_name" "$old_version_app_path" "$new_version_app_path" "$game_exe_name"
        fi

    done
}

# update_wine_games "${games_in_kegworks[@]}"
update_wine_games "${test_games_in_kegworks[@]}"

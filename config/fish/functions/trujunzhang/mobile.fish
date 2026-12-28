# xcode
alias xcode_path_info="xcode-select --print-path"
alias xcode_select_current="sudo xcode-select --switch /Volumes/MacGame/MacApps/current/Current.app/Contents/Developer"
alias xcode_select_default="sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer"
alias xcode_select_reset="sudo xcode-select --reset"
alias xcode_download_ios="xcodebuild -downloadPlatform iOS"

alias ios_devices="xcrun simctl list devices --json"
alias ios_open_simulator="open -a Simulator"

alias ios_shutdown_all="xcrun simctl shutdown all"
alias ios_kill="killall 'Simulator'"
alias ios_list="xcrun simctl list devices available"
alias ios_simctl="xcrun simctl list devices | grep 'iPhone'"

# alias iosiphone16plus="open -a Simulator --args -CurrentDeviceUDID $(xcrun simctl list devices | grep -m 1 'iPhone 16 Plus' |grep -E -o -i '([0-9a-f]{8}-([0-9a-f]{4}-){3}[0-9a-f]{12})')"

function iosiphone17pro
    open -a Simulator --args -CurrentDeviceUDID $(xcrun simctl list devices | grep -m 1 'iPhone 17 pro' |grep -E -o -i '([0-9a-f]{8}-([0-9a-f]{4}-){3}[0-9a-f]{12})')
end

#open -a Simulator && xcrun simctl boot 'iPhone 16 Plus'
function ios_new_ieatta_iphone16plus
    set bundle 'com.ieatta.track.dev'
    set UUID $(xcrun simctl list devices | grep -m 1 'iPhone 16 Plus' |grep -E -o -i '([0-9a-f]{8}-([0-9a-f]{4}-){3}[0-9a-f]{12})')
    echo "iphone 16 Plus <UUID >: $UUID"

    xcrun simctl shutdown all
    open -a Simulator --args -CurrentDeviceUDID $UUID
    sleep 10
    xcrun simctl launch $UUID $bundle
end

#const mainActivity = "com.ieatta.track.MainActivity";
#const packageName = "com.ieatta.track.dev";
alias android_new_ieatta_genymotion="node $TRUJUNZHANG_DOTFILES_HOME/bash/run_android_simulator.js --mainActivity 'com.ieatta.track.MainActivity' --packageName 'com.ieatta.track.dev'"

function android_new_ieatta_genymotion_stop
    $ANDROID_SDK_ROOT/emulator/emulator -avd genymotion
    sleep 20
    adb shell am start -n com.ieatta.track.dev/com.ieatta.track.dev.MainActivity
end

alias androidopen="$ANDROID_SDK_ROOT/emulator/emulator -avd genymotion"
alias adb_restart="adb kill-server && adb start-server"
alias adb_devices="adb devices"

alias abd_push_clash_cfg="adb push '/Volumes/MacUser/djzhang/Documents/Organizations/TRUJUNZHANG/_oh-my-zsh-macbook/config/cloudflare/edgetunnel/djzhang/djzhang.trujunzhang.workers.dev.yaml' /sdcard"

# install apk
alias finstallapkrelease='adb install build/app/outputs/apk/release/app-arm64-v8a-release.apk'
alias fopenapkrelease='open build/app/outputs/apk/release'

#!/usr/bin/env bash

CURRENT=$(pwd)

# Import function files.
source ./bash/files-functions.sh
source ./bash/tools.sh

export HOMEBREW_API_DOMAIN="https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles/api"
export HOMEBREW_BOTTLE_DOMAIN="https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles"

brew_apps=(
    # "ollama"
    # "lm-studio-bionic"

    "clash-verge-rev"

    "homerow"
    "telegram"

    "microsoft-edge"

    "firefox"
    # "firefox@beta"
    "firefox@developer-edition"
    "firefox@nightly"

    "brave-browser"
    "brave-browser@beta"
    "brave-browser@nightly"

    "vivaldi"
    "vivaldi@snapshot"

    "opera"
    "opera-air"
    "opera-gx"
    "opera@developer"
    # Opera Neon
)

function install_apps {
    apps=("${brew_apps[@]}")
    for ((i = 0; i < ${#apps[@]}; i = i + 1)); do
        echo "element $i is ${apps[$i + 0]}"

        brew install --cask --adopt "${apps[$i + 0]}"
    done
}

install_apps

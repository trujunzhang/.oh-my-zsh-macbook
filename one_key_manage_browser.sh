#!/usr/bin/env bash

CURRENT=$(pwd)

# Import function files.
source ./bash/files-functions.sh
source ./bash/tools.sh

brew_apps_arm=(
    "firefox"
    "firefox@beta"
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

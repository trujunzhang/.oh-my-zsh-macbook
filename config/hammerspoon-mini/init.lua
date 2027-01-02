print("=================== load djzhang's config===============================")

GFileNotFoundColor = { red = 253 / 255, green = 117 / 255, blue = 143 / 255, alpha = 1.0 }
GFileExistedColor = { red = 72 / 255, green = 202 / 255, blue = 228 / 255, alpha = 1.0 }

GTRUJUNZHANG_DOTFILES_HOME = os.getenv("HOME") .. "/Documents/Organizations/TRUJUNZHANG/_oh-my-zsh-macbook"

GMacCurrentVolume = 0
-- GMacDefaultVolume = 15
GMacDefaultVolume = 13
GCurrentGameName = ""

-- GCurrentBrowserApp = "Google Chrome.app"
-- GCurrentBrowserApp = "Firefox Nightly.app"
GCurrentBrowserApp = "Firefox.app"

-- TerminalApp = "Wezterm.app"
-- TerminalAppID = "com.github.wez.wezterm"
TerminalApp = "Ghostty.app"
TerminalAppID = "com.mitchellh.ghostty"

-- GamesFolder = "/Volumes/MacGame/AppGames/Kegworks"
GGameVolume = "/Volumes/MacGame/"
GamesFolder = GGameVolume .. "AppGames/"
GamesControllerFolder = GGameVolume .. "MacApps/GameController/"
KegworksGames = GamesFolder .. "Kegworks/"
Moving_Games_Folder = GGameVolume .. "crossover/kegworks_games"

OpenGameStatus = "open"
DRIVER_C_FOLDER_IN_WINE_APP = "Contents/drive_c"
DRIVER_C_FOLDER_IN_TOXICGAME_APP = "Contents/Resources/ToxicGame/drive_c"
APP_GAME_FOLDER_IN_DRIVER_C = DRIVER_C_FOLDER_IN_WINE_APP .. "/Games"
TAGGameFolder = "/Volumes/MacOS/Users/djzhang/Desktop/TAGGame/"

InlineConfigAppInNornal = "Contents/Configure.app"
InlineConfigAppInToxicGame = "Contents/Resources/Toxic Engine.app"

GMediaFoldPath = "/Volumes/MacGame/movies/tmpFold"
GTotalVideoPlayerAppName = "Total Video Player.app"
GTotalVideoPlayerBinName = "Total Video Player"
GTotalVideoPlayerBinPath = os.getenv("HOME")
    .. "/Applications/"
    .. GTotalVideoPlayerAppName
    .. "/Contents/MacOS/"
    .. GTotalVideoPlayerBinName

GameHotkeyMods = { "Cmd", "Alt", "shift", "ctrl" }

-- require "reload.reload"
require("utils.tools")
require("utils.file_utils")
require("utils.string_utils")
-- system
require("system.system_utils")
require("system.gui_list_all_media_files")
-- applications
require("applications.app_utils")
require("applications.app_kill")
require("applications.app")
require("applications.app_restart")
require("applications.app_titles")
require("applications.app_windows")
require("applications.bluetooth_info")
require("applications.app_custom_shortcuts")
-- require("games.hotkey")
require("games.games_utils")
require("games.games_apps")
require("games.games_info")
require("games.games_dialogues")
require("games.games_run_alpha")
require("games.games_run_numbers")
require("games.games_kill")
require("games.games_list")
require("games.system")
require("developing.run.ios")
require("developing.run.android")

-- Create and start the watcher
local appMusicWatcher = hs.application.watcher.new(Mac_Apps_Watcher)
appMusicWatcher:start()

ConsoleFilter:subscribe({ "windowFocused" }, ConsoleWindowFocusHandler)

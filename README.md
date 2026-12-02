# Woodward

A top-down 2D action RPG built with [LÖVE](https://love2d.org/) (Lua). Explore maps, talk to NPCs, loot chests, trade with shopkeepers, repair gear at the blacksmith and fight enemies in turn-based combat.

## Features

- Tile-based exploration with multiple maps (Tiled maps loaded via STI) and map transitions (Not complete maps, due to time)
- Inventory
- Chests, shopkeeper (buy/sell) and a blacksmith (repair)
- NPC dialogs
- Combat with enemies placed in the map
- Win / Lose condition

## Controls

| Key | Action |
|---|---|
| `W` `A` `S` `D` | Move |
| `E` | Interact (talk, open chest, change map) / confirm in dialogs |
| `Tab` | Open / close inventory book |
| `Up` / `Down` | Navigate lists and menus |
| `Left` / `Right` | Switch between Yes / No in popups |
| `Enter` | Confirm selection |
| `Esc` | Cancel popup |

## Play without installing LÖVE

Pre-built executables are available on the [Releases page](https://github.com/remoweirich/love2d-project/releases):

| Platform | File |
|---|---|
| Windows | `Woodward-Windows.zip` |
| macOS | `Woodward-MacOS.zip` |

### Windows

1. Download and unzip `Woodward-Windows.zip`.
2. Run `Woodward.exe`.

If Windows SmartScreen warns about an unknown publisher, click **More info → Run anyway**.

### macOS

1. Download and unzip `Woodward-MacOS.zip`.
2. Right-click `Woodward.app` and choose **Open** (needed the first time, because the app is not signed).

If macOS still refuses to open it, remove the quarantine flag in the terminal:

```bash
xattr -dr com.apple.quarantine /path/to/GameName.app
```

## Run from source

### Requirements

- [LÖVE](https://love2d.org/) 11.x (tested with 11.5)

### Setup

1. Install LÖVE:
   - **Windows:** download the installer or zip from [love2d.org](https://love2d.org/)
   - **macOS:** `brew install --cask love` or download from [love2d.org](https://love2d.org/)
   - **Linux:** use your package manager (e.g. `sudo apt install love`) or the AppImage

2. Clone the repository:


### Run

From the repository root (the parent folder of `Game/`), pass the game folder to LÖVE:

```bash
love Game/
```

On Windows you can also drag the `Game` folder onto `love.exe`.

On macOS, if `love` is not in your PATH:

```bash
/Applications/love.app/Contents/MacOS/love Game/
```

## Project structure

```
Game/
├── main.lua        Entry point, game setup, global HUD
├── states/         Game states (Explore, CombatState, DialogState, ...)
├── UI/             Different Inventory UIs
├── entities/       Entity, Player, Enemy
├── inventory/      Inventory logic
├── data/           Item, enemy and inventory template data
├── maps/           Tiled maps (.lua exports)
├── images/         Sprites, tilesets and icons
└── libraries/      Third-party libraries and fonts
```

The game uses a simple state stack (`states/State.lua`): states are pushed on top of each other (e.g. `Explore` → `CombatState` → `LoseState`), and states marked as `overlay` are drawn on top of the one below.

## Credits

- Engine: [LÖVE](https://love2d.org/)
- Libraries: [STI](https://github.com/karai17/Simple-Tiled-Implementation), [anim8](https://github.com/kikito/anim8), [windfield](https://github.com/a327ex/windfield), [hump.camera / camera library](https://github.com/vrld/hump)
- Art / sprites / icons: [Itch.io](https://itch.io/game-assets)

------

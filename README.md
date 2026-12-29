# roblox-starter

A tiny Roblox game starter, synced to Studio with [Rojo](https://rojo.space).

What works out of the box:

- A **Coins** leaderboard that pays every player on a timer
- **Hold Left Shift to sprint**
- One config file for all the numbers

Coins are not saved between sessions.

## Run it

1. Install Rojo and its Roblox Studio plugin.
2. In this folder, run `rojo serve`.
3. In Studio, open the Rojo plugin, click **Connect**, then press **Play**.

Or build a place file: `rojo build -o game.rbxlx`

## Layout

| Path | Goes to | For |
| --- | --- | --- |
| `src/server` | ServerScriptService | Game rules, coins |
| `src/client` | StarterPlayerScripts | Input, camera, UI |
| `src/shared` | ReplicatedStorage | Code and settings both sides use |

Start by changing the numbers in `src/shared/Config.luau`.

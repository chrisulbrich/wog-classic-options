# WoG Classic Options for VCMI

Classic options of **Wake of Gods 3.58** for [VCMI](https://github.com/vcmi/vcmi) (Heroes of Might and Magic III). Each option is a submod that you can switch on or off in the VCMI Launcher, like in the WoGify options dialog of the original WoG.

The mod adds options that VCMI and the mod "In The Wake of Gods" do not cover yet. It works with the official VCMI app on Windows, iPad and other platforms; it only uses JSON configuration and Lua battle scripts.

**[Download the latest release](https://github.com/chrisulbrich/wog-classic-options/releases/latest)**

> Unofficial fan project, made with the help of Claude (AI). Not affiliated with the VCMI team, the WoG team or Ubisoft.

## What you need

- your own copy of Heroes of Might and Magic III (Shadow of Death or Complete)
- **VCMI 1.8.0** or newer ([download](https://vcmi.eu)), set up with your game files
- an internet connection for the first start of a preset: the Launcher then downloads "In The Wake of Gods", "VCMI Extras" and "Market of Time" itself

## Installation

1. Download [`wog-classic-options.zip`](https://github.com/chrisulbrich/wog-classic-options/releases/latest/download/wog-classic-options.zip) and one [preset](#presets) (`preset_….txt`). Do not use the green "Code → Download ZIP" button.
2. **Do not rename the ZIP and do not unpack it.** VCMI takes the name of the mod from the file name. If your browser saved it as `wog-classic-options (1).zip`, rename it back to `wog-classic-options.zip`.
3. In the VCMI Launcher choose **Import files** and select the ZIP.
4. Open the preset file in a text editor (iPad: Files app or Notes), select **all** of the text and copy it.
5. In the Launcher open **Game → Mod Preset → Import from Clipboard**. Missing mods are downloaded, then the preset is active.
6. Start a **new game**. Options do not change games that are already running.

Install the mod first and the preset second. The other way round the Launcher waits for the missing mod.

**Update:** import the new ZIP the same way; it replaces the old version. Then import the preset again.

## Presets

| File | What it does |
|---|---|
| [`preset_wog-classic-defaults.txt`](https://github.com/chrisulbrich/wog-classic-options/releases/latest/download/preset_wog-classic-defaults.txt) | **WoG Classic (3.58 defaults)**: the options that were switched on by default in WoG 3.58f |
| [`preset_wog-classic-plus.txt`](https://github.com/chrisulbrich/wog-classic-options/releases/latest/download/preset_wog-classic-plus.txt) | **WoG Classic Plus**: also Neutral Town, Rebalanced Heroes and Armies, Enhanced Artifacts and more |
| [`preset_wog-classic-plus-rebalanced-creatures.txt`](https://github.com/chrisulbrich/wog-classic-options/releases/latest/download/preset_wog-classic-plus-rebalanced-creatures.txt) | **WoG Classic Plus + Rebalanced Creatures**: additionally WoG option 37 |

Original WoG options that neither VCMI nor one of the mods offers are missing in all presets. This includes most options that need scripts on the adventure map, such as Week of Monsters or the Loan Bank.

You can change every option in the Launcher under **Mods → WoG Classic Options**.

## Playing together

- **Network:** everyone needs the same VCMI version, the same version of this mod and the same preset.
- **Hotseat:** nothing to do, only one device is involved.

## Options

"WoG" is the option number in the original. "3.58" and "Plus" show whether the option is on in that preset. What differs from the original WoG is listed in the description of each option in the Launcher.

| WoG | Option | 3.58 | Plus | What it does |
|---|---|---|---|---|
| 132 | Richer Treasure Chests | on | on | Some Treasure Chests contain more gold or experience than usual. |
| 171 | Mithril from Windmills and Gardens | on | on | Windmills and Mystical Gardens sometimes give Mithril. |
| 33 | Living Scrolls | on | on | Equipped spell scrolls cast their spells by themselves in combat. |
| 71 | Enhanced Artifacts | – | on | Makes many weak artifacts stronger, mainly pendants, orbs and the Conjuring set. |
| 55 | Enhanced War Machines II | – | – | Makes Ballista, First Aid Tent and Ammo Cart stronger, at a price of 1000 gold each. |
| 67 | Neutral Town | – | on | The Conflux town recruits neutral creatures instead of Elementals. |
| 173 | Extended Creature Upgrades | – | on | Adds new creature upgrades at the Hill Fort. |
| 37 | Rebalanced Creatures | – | – | Changes 14 creatures, mainly in Inferno and Fortress. Off by default, as in WoG. |
| 198 | Rebalanced Hero Abilities | – | on | Changes the skills, spells, specialties or primary skills of 73 heroes. |
| 199 | Rebalanced Starting Armies | – | on | Gives 62 heroes a different starting army. |
| 35 | Mysticism I | on | on | Mysticism restores a percentage of the hero's maximum spell points each day. |
| 190 | First Aid II | – | on | Heroes with First Aid bring more First Aid Tents into battle, and each heal also casts Cure. |
| 201 | Artillery | on | on | A hero with a Ballista fires one extra shot at the enemy army before the battle. |
| 202 | Eagle Eye II | on | on | A hero with Eagle Eye can counter beneficial spells of the enemy hero. |
| 203 | Estates I | on | on | Estates gives extra gold that grows with the hero's level. |
| 206 | Luck | on | on | Luck makes some of the hero's troops 'lucky' for the whole battle. |
| 208 | Navigation | on | on | Navigation makes the hero's troops stronger in naval battles. |
| 210 | Resistance II | on | on | Resistance protects the hero's troops better against magic. |
| 213 | Sorcery II | on | on | Sorcery increases spell damage more than in H3. |
| 214 | Armorer | on | on | Armorer protects the hero's troops better. |
| 61 | Enhanced Protection from the Elements | – | on | The four Protection spells can also block harmful spells that deal no damage. |

## Problems

Please open an issue with your VCMI version, the preset you use and, if possible, the log files (Launcher → "Export logs").

## Credits and license

- **Wake of Gods** was created by the WoG team. This mod rebuilds options from its ERM scripts. The rebalanced factions (options 37, 198, 199) are based on script 37 by Steven Lynch.
- **VCMI** and the mod **In The Wake of Gods** are made by the VCMI team and its contributors.

The parts of this mod that are our own work are licensed under the [GNU General Public License v2.0 or later](LICENSE), the license of VCMI. Game rules, values and short texts taken from Heroes III and Wake of Gods remain the property of their owners. This repository contains no graphics, sounds or other files of the original games.

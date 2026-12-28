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
| 132 | Richer Treasure Chests | on | on | Standard Treasure Chests: 8% contain 2500 gold (or 2000 experience) and 2% contain 3000 gold (or 2500 experience). |
| 171 | Mithril from Windmills and Gardens | on | on | Every week each Windmill has a 10% chance to give 3-6 Mithril instead of another resource, and each Mystical Garden a 10% chance to give 5 Mithril instead of 5 Gems or 500 Gold. |
| 33 | Living Scrolls | on | on | Spell scrolls become Living Scrolls: from the second round on, each equipped scroll gives a 20% chance per round that one of them casts its spell by itself, at Basic level with the hero's spell power, on a random valid target (enemies for harmful spells, own troops for beneficial ones). |
| 71 | Enhanced Artifacts | – | on | Pendants of Dispassion, Second Sight, Holiness, Free Will and Total Recall keep Basic Bloodlust, Air Shield, Bless, Stone Skin and Precision (shooters) on your troops; the four elemental orbs give the matching Protection spell; the Orb of Vulnerability gives Disease to enemy troops. |
| 55 | Enhanced War Machines II | – | – | Only the fixed values: Ballista damage 4-6 (H3: 2-3), First Aid Tent and Ammo Cart 150 health, all three cost 1000 gold. |
| 67 | Neutral Town | – | on | The Conflux town recruits neutral creatures: Halfling/Rogue, Boar/Nomad, Fire/Air Messenger, Werewolf/Troll, Sorceress/Enchanter, Hell Steed/Nightmare, Gorynych/Rust Dragon. |
| 173 | Extended Creature Upgrades | – | on | New upgrades at the Hill Fort: Zealot → War Zealot, Archangel → Supreme Archangel, Grand Elf → Sylvan Centaur, Gold Dragon → Diamond Dragon, Master Gremlin → Santa Gremlin, Iron Golem → Gold Golem → Diamond Golem, Titan → Lord of Thunder, Arch Devil → Hell Baron, Zombie → Mummy, Ghost Dragon → Blood Dragon, Black Dragon → Darkness Dragon, Ancient Behemoth → Ghost Behemoth, Chaos Hydra → Hell Hydra, Phoenix → Sacred Phoenix, Sharpshooter → Arctic Sharpshooter → Lava Sharpshooter, Enchanter ↔ Arcane Sorceress, Storm/Magma/Energy/Ice Elemental → Air/Earth/Fire/Water Messenger. |
| 37 | Rebalanced Creatures | – | – | Changes 14 creatures, mainly in Inferno and Fortress: Imps/Familiars +5 growth, Hell Hounds/Cerberi +1 growth, tougher Gogs, Magogs, Horned Demons and Efreet Sultans, cheaper Pit Lords and Arch Devils, Lizard Warriors shoot twice (but weaker), Wyvern Monarchs +2 Attack/+1 Defense, Chaos Hydras +2 Attack, +50 HP and +2 Speed (cost +500), Phoenixes -50 HP. |
| 198 | Rebalanced Hero Abilities | – | on | 73 heroes get changed starting skills, spells, specialties or primary skills, and some get daily 'blessings' (gold, spell points or movement). |
| 199 | Rebalanced Starting Armies | – | on | 62 heroes start with changed troops, for example Rampart heroes with Centaurs instead of slow Dwarves and Tower heroes with Gargoyles instead of Golems. |
| 35 | Mysticism I | on | on | Each day the hero regenerates 10% / 20% / 30% of maximum spell points, or the usual 2 / 3 / 4 if that is more (H3: 2 / 3 / 4). |
| 190 | First Aid II | – | on | A hero with First Aid gets one extra First Aid Tent per hero level for each battle (two per level with the First Aid specialty: Rion, Gem, Verdish); a hero without a tent gets that many tents. |
| 201 | Artillery | on | on | A hero with a Ballista fires once at the enemy army before the battle: 1-50 + hero level damage, doubled with an Ammo Cart and increased by another 100/200/300% with Basic/Advanced/Expert Artillery. |
| 202 | Eagle Eye II | on | on | A hero with Eagle Eye counters a beneficial spell cast by the enemy hero with 10/20/30% chance (Basic/Advanced/Expert), plus 5% for Bird of Perception, 10% for Stoic Watchman, 15% for Emblem of Cognizance and another 30% when all three are worn. |
| 203 | Estates I | on | on | In addition to the usual income, the hero generates 5 / 10 / 15 gold per hero level each day. |
| 206 | Luck | on | on | Besides the normal Luck bonus, each army stack of a hero with Luck has a 10/20/30% chance (Basic/Advanced/Expert) to get +2 Attack, +2 Defense and Fortune for the battle; at most one/two/three stacks. |
| 208 | Navigation | on | on | In addition to the usual sea movement bonus, the hero's troops gain +1 / +2 / +3 Attack and Defense in naval battles. |
| 210 | Resistance II | on | on | Magic resistance of the hero's troops raised to 10% / 20% / 30% (H3: 5% / 10% / 20%). |
| 213 | Sorcery II | on | on | Spell damage bonus raised to +10% / +20% / +30% (H3: +5% / +10% / +15%). |
| 214 | Armorer | on | on | Damage taken by the hero's troops reduced by 10% / 15% / 20% (H3: 5% / 10% / 15%). |
| 61 | Enhanced Protection from the Elements | – | on | Protection from Air, Fire, Water and Earth also protect against the non-damage spells of their school: a protected troop resists Curse, Misfortune, Berserk and Blind (Fire), Weakness and Forgetfulness (Water), Disrupting Ray and Hypnotize (Air), Sorrow and Slow (Earth) with 20% chance if the protection was cast without the school skill, 33% at Basic and 50% at Advanced or Expert. |

## Problems

Please open an issue with your VCMI version, the preset you use and, if possible, the log files (Launcher → "Export logs").

## Credits and license

- **Wake of Gods** was created by the WoG team. This mod rebuilds options from its ERM scripts. The rebalanced factions (options 37, 198, 199) are based on script 37 by Steven Lynch.
- **VCMI** and the mod **In The Wake of Gods** are made by the VCMI team and its contributors.

The parts of this mod that are our own work are licensed under the [GNU General Public License v2.0 or later](LICENSE), the license of VCMI. Game rules, values and short texts taken from Heroes III and Wake of Gods remain the property of their owners. This repository contains no graphics, sounds or other files of the original games.

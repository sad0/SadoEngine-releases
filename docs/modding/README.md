# Making mods for Sado Engine

For people who know WeiDU, Near Infinity or EEex and want to change the game on Sado Engine. If you have never made a mod, the
first page still takes you to one that runs in five minutes.

| Page | What is in it |
|---|---|
| [1. Start here](1-start-here.md) | A first mod in ten lines, its folder, `mod.toml`, options, languages, errors |
| [2. Lua reference](2-lua-reference.md) | Every event, field and function of the rules' Lua |
| [3. Items, spells and classes](3-items-spells-classes.md) | Changing and adding them, upgrades, cantrips, levels above 9, features for Hero |
| [4. Coming from WeiDU or EEex](4-from-weidu-or-eeex.md) | You used to do this, now you do this |
| [5. Interface, maps, dialogues](5-interface-maps-dialogues.md) | Your own windows, the map editor, replies and quests |
| [6. What is not supported yet](6-not-supported-yet.md) | Read it before you start something large |

**How a mod works here.** Nothing is installed into the game. A mod is a folder or a .zip that says what it changes; the engine
lays the changes over the game's files each time it starts. Switch the mod off and they are gone. Two mods may change the same
file, as long as they do not change the same field.

## Stable and experimental
Each chapter carries a label and the version it works from. This describes version **0.1.0-alpha.12**.

- **Stable**: a mod that uses it keeps working in later versions. If it ever has to change, the release notes say so one version
  before.
- **Experimental**: it works, it is tested, and it may still change its names or its shape from one version to the next.

| Feature | Label | From | Page |
|---|---|---|---|
| `mod.toml`: `[mod]`, `[strings]`, `[options]`, `when`; whole files in `files/` | stable | alpha.1 | 1 |
| `[translations]`; tile picture, category and games | stable | alpha.7 | 1 |
| The mod's own name, description and options in other languages; `{strref:name}` in tables, scripts and texts | stable | alpha.8 | 1 |
| Patches of items, spells, creatures, 2DA and IDS files, texts | stable | alpha.1 | 3, 4 |
| Sounds of texts, a heroine's wording, texts of the game changed | experimental | alpha.11 | 1 |
| Stores, .INI files, blocks inside scripts, rows and columns of tables, the music and rest of an area | experimental | alpha.11 | 3, 4, 5 |
| BAF blocks in scripts | stable | alpha.1 | 4 |
| Items, spells and effects of a creature; `met_creatures` | experimental | alpha.8 | 3 |
| New states and replies in dialogues | stable | alpha.1 | 5 |
| Replies and states of the game changed or taken away; chains with branches | experimental | alpha.8 | 5 |
| Interjections in dialogues | experimental | alpha.1 | 5 |
| `[[needs]]`, `[[clashes]]`, `[[after]]`; replacing and removing a mod on the page | experimental | alpha.11 | 1 |
| Rules in Lua: events, creatures, own effects, actions, conditions, statistics, timers | stable | alpha.1 | 2 |
| Cantrips and spell levels above the game's | experimental | alpha.7 | 3 |
| Upgrades of single items; paying, handing items over, the forge | experimental | alpha.7 | 2, 3 |
| Features of the class Hero | experimental | alpha.7 | 3 |
| Changes to areas, and the map editor | experimental | alpha.2 | 5 |
| Windows and add-ons in Lua | experimental | alpha.1 | 5 |
| Skins and themes | experimental | alpha.1 | 5 |
| Characters in three dimensions | experimental | alpha.9 | 5 |
| Mods written for EEex | experimental | alpha.1 | 4 |
| `mods check` | stable | alpha.1 | 4 |
| `mods convert` | experimental | alpha.1 | 4 |

## The examples
Every piece of a mod shown on these pages is cut from a mod in [`mods/examples`](../../mods/examples), and each of those is
loaded and played by a test. Take one, change its `id`, and start from there.

| Example | What it shows |
|---|---|
| `ex-first` | the first mod: one event |
| `ex-gear` | a new item, changed items, a table, options, a second language |
| `ex-spells` | a cantrip and a spell of level 10 |
| `ex-hone` | an upgrade of one item, paid with gold |
| `ex-class` | three features for Hero |
| `ex-days` | timers, dice, and what a mod remembers |
| `ex-tally` | a window of its own |
| `ex-quest` | a small quest in a dialogue |
| `ex-talk` | a state and a reply of the game changed, a conversation with a branch |
| `ex-wizard` | what a creature carries and knows |
| `ex-area` | a chest, a wall, light, a creature changed |
| `ex-models` | a character in three dimensions |
| `ex-eeex` | a mod written for EEex |
| `dis-second-wind`, `dis-mending-ring`, `dis-deeds` | events; an own effect on an item; an own statistic, action, condition and object |
| `dis-chat`, `dis-fireball`, `dis-hello` | an interjection; one spell by its fields; a block in a script |

Three larger ones come with the engine, in `gui/mods` beside the program: `cantrips`, `weapon-upgrade` and `customclass` (Hero).
Read them for how a whole mod is put together.

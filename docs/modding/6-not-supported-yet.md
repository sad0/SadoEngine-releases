# 6. What is not supported yet

[Index](README.md) · before: [Interface, maps, dialogues](5-interface-maps-dialogues.md)

Version 0.1.0-alpha.7. Nothing here is a promise of when. If something stops your mod, tell us: it changes the order in which we work.

## Texts

| What | What to do today |
|---|---|
| Names of `[strings]` in a 2DA cell, a BAF block or an appended text. So the name and help of a new kit, or `DisplayString` in a script | in Lua `c:say(tr"name")` and `message(tr"name")` work |
| Sounds on your texts, and another wording for a heroine | |
| The name and description of the mod, and the labels of its options, in other languages | write them in English |

## Files

| What | What to do today |
|---|---|
| Creatures: items, spells, effects and many fields (charisma, saves, resistances, class, allegiance ...) as a patch | a whole CRE file; `write` with an offset; Lua when the creature appears |
| Stores, the world map, projectiles, EFF, VVC and INI files as patches | whole files, or `write` with an offset. Two mods that bring the same store clash |
| 2DA: a new column, a row taken away | a whole file |
| Taking a block out of a script, or changing one in the middle | a block at the top that comes before it |
| Changing or removing a reply, a text or a trigger of a dialogue; conditions on single lines of an interjection | a new reply beside it |
| PNG portraits, films and music in `files/` | portraits as BMP |
| Files in subfolders of `files/` | put them directly into `files/` |

## The mod itself

| What | What to do today |
|---|---|
| Saying that it needs another mod, clashes with one or comes after one | write it in the description |
| A warning for a misspelt line in `mod.toml` | look at the list on [page 1](1-start-here.md) again |
| "Add a mod..." with a newer version of a mod that is there; removing one on the page | replace or delete its folder in `mods` |

## Lua

| What | What to do today |
|---|---|
| Events for a dialogue, a store, an item picked up or dropped, a trap, a lock | `action_started`, or an `action` of yours in the dialogue |
| Setting a field of a creature | its functions, effects, script actions |
| Creatures of an area where nobody looks | wait for `area_entered` |
| Upgrades that give an item a new ability, another icon or other users | a new item |
| Places of the camp other than the forge | |

## Interface and maps

| What | What to do today |
|---|---|
| Pictures of the mod as PNG in its windows | a BAM or BMP in `files/` |
| A skin or theme inside a mod | the player's `gui` folder |
| New doors that open, heights and moving water in the map editor | whole files made with other tools |

## WeiDU and EEex

| What | What to do today |
|---|---|
| `.tp2`, `.d` and `.tra` files read as they are; a WeiDU mod added on the mods page | install it into the game with WeiDU, or `mods convert` |
| `mods convert` on Windows; texts inside scripts and tables of a converted mod | see [page 4](4-from-weidu-or-eeex.md) |
| EEex: menus, action bar, options page, opcode 400 | the engine's own windows |

## Never
The memory or machine code of the original program, pointers, files outside the mod, starting programs, the network. A mod from a stranger
can spoil a game, not a computer.

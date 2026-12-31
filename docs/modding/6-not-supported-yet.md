# 6. What is not supported yet

[Index](README.md) · before: [Interface, maps, dialogues](5-interface-maps-dialogues.md)

Version 0.1.0-alpha.11. Nothing here is a promise of when. If something stops your mod, tell us: it changes the order in which we work.

## Texts

| What | What to do today |
|---|---|
| In alpha.7: names of `[strings]` in a 2DA cell, a BAF block or an appended text | from alpha.8 `{strref:name}`, see [page 1](1-start-here.md) |
| Before alpha.11: sounds on your texts, another wording for a heroine, changing a text of the game | from alpha.11, see [page 1](1-start-here.md) |
| In alpha.7: the name and description of the mod, and the labels of its options, in other languages | from alpha.8, see [page 1](1-start-here.md) |

## Files

| What | What to do today |
|---|---|
| Creatures: many fields (charisma, saves, resistances, class, allegiance ...) as a patch | `write` with an offset; Lua when the creature appears |
| In alpha.7: items, spells and effects of a creature | from alpha.8, see [page 3](3-items-spells-classes.md) |
| The world map, projectiles, EFF and VVC files as patches | whole files, or `write` with an offset. Two mods that bring the same one clash |
| Before alpha.11: stores and .INI files as patches; a new column or a row taken away in a 2DA; a block of a script changed or taken out | from alpha.11, see pages [3](3-items-spells-classes.md) and [4](4-from-weidu-or-eeex.md) |
| Tables whose rows are called by their number (SPLPROT.2DA): two mods that add rows shift each other's numbers | one mod for both |
| In alpha.7: changing or removing a reply, a text or a trigger of a dialogue; conditions on single lines | from alpha.8, see [page 5](5-interface-maps-dialogues.md) |
| A reply put between two others of the game | at the top or the bottom |
| Films and music in `files/` | |
| Files in subfolders of `files/` | put them directly into `files/` |

## The mod itself

| What | What to do today |
|---|---|
| Until alpha.10: saying that it needs another mod, clashes with one or comes after one | from alpha.11, see [page 1](1-start-here.md) |
| Until alpha.10: a warning for a misspelt line in `mod.toml` | from alpha.11, see [page 1](1-start-here.md) |
| Until alpha.10: "Add a mod..." with a newer version of a mod that is there; removing one on the page | from alpha.11, see [page 1](1-start-here.md) |
| Needing one of two mods, or one component of a converted mod | write it in the description |
| Being told that there is a newer version | the player looks where the mod came from |

## Rules of the game

| What | What to do today |
|---|---|
| `SUMMLIMT.2DA`: the engine has no limit of summoned creatures, so the table changes nothing | |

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
| Pictures with transparent places in the windows of a mod | a BAM in `files/`. A PNG there works from alpha.11, its transparent places are black |
| A skin or theme inside a mod | the player's `gui` folder |
| New doors that open, heights and moving water in the map editor | whole files made with other tools |

## WeiDU and EEex

| What | What to do today |
|---|---|
| `.tp2`, `.d` and `.tra` files read as they are | install the mod into the game with WeiDU, or convert it ([page 4](4-from-weidu-or-eeex.md)) |
| In alpha.7: a WeiDU mod added on the mods page | from alpha.8 the page converts it |
| Before alpha.11: converting a component that asks questions, that is made for another game, or that requires EEex | from alpha.11 the page does it ([page 4](4-from-weidu-or-eeex.md)) |
| Answering what a mod's own .bat or .sh asks | install it into the game with WeiDU |
| `mods convert` on Windows; texts inside scripts and tables of a converted mod | see [page 4](4-from-weidu-or-eeex.md) |
| EEex: menus and .menu files, opcode 400; until alpha.8 also the action bar and the options page | the engine's own windows |

## Never
The memory or machine code of the original program, pointers, files outside the mod, starting programs, the network. A mod from a stranger
can spoil a game, not a computer.

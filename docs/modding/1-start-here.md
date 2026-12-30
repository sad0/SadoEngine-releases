# 1. Start here

[Index](README.md) · next: [Lua reference](2-lua-reference.md)

## A first mod in ten lines
**Stable, from alpha.1**

Make a folder `ex-first` with two files. `mod.toml` says what the mod is:

<!-- from mods/examples/ex-first/mod.toml -->
```toml
[mod]
id = "ex-first"
name = "Next! (example)"
version = "1.0"
description = "A companion who strikes an enemy down heals two points."
category = "rules"

[lua]
rules = ["rules.lua"]
```

`rules.lua` says what it does:

<!-- from mods/examples/ex-first/rules.lua -->
```lua
on("died", function(e)
  if e.killer and e.killer.party then e.killer:heal(2); e.killer:say("Next!") end
end)
```

Now start the game, open **Mods** on the title screen, press **Add a mod...** and pick the folder. It is copied and switched on;
it counts from the next start, which the page offers. Kill something.

## Where mods live
Your own list is `mods.toml` in `Documents/Sado Engine`, the folder of the saves. The mods lie beside it:

```text
Documents/Sado Engine/
  mods.toml            the list: which mods, in which order, with which options (the page writes it)
  mods/
    ex-first/          a folder...
    another.zip        ...or a .zip, with mod.toml at its top or in the one folder it holds
  logs/                what went wrong
```

A folder or .zip put into `mods` by hand is on the page too, switched off. While you write a mod, work on the copy in `mods`: it is
the one that runs.

A mod looks like this. Only `mod.toml` has to be there:

```text
my-mod/
  mod.toml
  rules.lua            named in [lua]
  window.lua           named in [lua]
  tile.png             the picture on the page
  files/               whole files of the game's formats: MYSWORD.ITM, MYAREA.ARE, MYICON.BAM ...
```

What is in `files/` replaces the game's file of that name or adds a new one. Put the files directly there, not in subfolders. For a
file of the game, prefer a patch: a whole file throws away what other mods changed in it.

## mod.toml
**Stable, from alpha.1; picture, category, games and translations from alpha.7**

| Line in `[mod]` | What |
|---|---|
| `id` | the only line that must be there. Short, without `:`. Saves remember your mod by it: never change it |
| `name`, `version`, `author` | shown as they are |
| `description` | what it does, in a sentence or two |
| `category` | `items`, `spells`, `quests`, `companions`, `rules`, `interface` or `comfort`; the page filters by it. Anything else counts as "Other" |
| `games` | the parts of the saga it is for: `["bg1", "sod", "bg2"]`. Its tile is grey in a game that has none of them. Left out: all |
| `texts_in` | whole text files of your `files/` in which `{strref:name}` stands for a text, from alpha.8: below |
| `met_creatures` | `true`: changes to creatures also reach those a save has met, from alpha.8: [3](3-items-spells-classes.md) |
| `picture` | a .png or .jpg of the mod, at most 4 MB. The middle is shown, 16:9; 640x360 is enough. Without one the page draws your initials |

The other parts of the file:

| Part | What | Where to read on |
|---|---|---|
| `[strings]`, `[translations.fr_FR]` | your texts | below |
| `[options.name]` | what the player can choose | below |
| `[[patch]]` | one change to one file of the game; as many as you like | [3](3-items-spells-classes.md), [4](4-from-weidu-or-eeex.md), [5](5-interface-maps-dialogues.md) |
| `[lua]` | your Lua files and the names they add | [2](2-lua-reference.md) |
| `[[spells]]`, `[[spell_levels]]` | cantrips and levels above the game's | [3](3-items-spells-classes.md) |
| `[[class_features]]`, `[[class_models]]`, `[class_prices]` | Hero | [3](3-items-spells-classes.md) |

> **Check your spelling.** An unknown word in `[mod]`, `[options]` or most patches is ignored without a message: `probabilty = 50`
> gives 100. The areas, `[lua]`, the spell levels and the class features do refuse one.

## Texts and languages
Give each text a name in `[strings]`, in English, and use the name where the game wants a number of `dialog.tlk`. The engine hands
out the numbers; you never see them. Other languages are optional, and a text missing there stays English.

<!-- from mods/examples/ex-gear/mod.toml -->
```toml
[strings]
dirk = "Dirk"
frost_dirk = "Winter's Dirk"
dirk_text = "A plain dirk, cold to the touch."
frost_dirk_text = "It bites with the cold of a winter night.\n\n+1 to hit, 1d4 damage and 1 point of cold. +1 to armor class while it is held."

[translations.fr_FR]
dirk = "Dague"
frost_dirk = "Dague de l'hiver"
```

A name of `[strings]` works in the text fields of items, spells and creatures, in dialogues and in areas; in Lua it is `tr"name"`.

**From alpha.8** `{strref:name}` stands for the number of a text in a 2DA value, in a BAF block and in an appended text; in a whole text file
of `files/` too, when `texts_in` in `[mod]` names that file, as in `texts_in = ["MYKIT.2DA"]`.

**From alpha.8** the mod itself speaks the player's language: under `[translations.fr_FR]`, `mod_name` and `mod_description` stand for the
name and description of `[mod]`, `option_light` for the label of the option `light`, `option_price_steep` for its choice `steep`. In alpha.7
they are shown as written.

## Options
<!-- from mods/examples/ex-gear/mod.toml -->
```toml
[options.light]
label = "The bastard sword is lighter"
default = false

[options.price]
label = "Price of the bastard sword"
choices = ["fair", "steep"]
default = "fair"
```

Without `choices` it is a switch, `true` or `false`. Then `when` on a patch, a spell, a spell level or a class feature says when it counts:

| `when` | Counts when |
|---|---|
| `"light"` | the switch is on |
| `"!light"` | it is off |
| `"price=steep"` | that choice was taken |

<!-- from mods/examples/ex-gear/mod.toml -->
```toml
value = 90
when = "price=steep"

[[patch]]
file = "SW1H01.ITM"
op = "field"
field = "weight"
value = 6
when = "light"
```

In Lua the same options are `mod.options.light` (true or false) and `mod.options.price` (a text).

## The order of mods
The buttons "Earlier" and "Later" on the page order them. Two mods that set the same field of the same file to two values are in conflict: the later
one wins and both tiles say so. Everything else adds up.

## Trying things quickly
- A file named in `rules` or `interface` is read again within a second when it changes, as long as the mod is a folder. The text box
  says "Mods read again". Named timers, `saved` and statistics stay.
- `mod.toml`, `files/` and what a file takes in with `include` count from the next start.
- A changed area shows in a new game, or where the party has not been yet. Its walls and its ground change at once.

## When something is wrong
- **A patch that cannot be made** is told in the text box and on the mod's tile, and the rest of the mod works.
- **An error in Lua** switches off the handler it happened in, once, with the mod, file and line:
  `... is switched off: ...`. The others go on.
- **An error in an interface file** switches off that file: `mod my-mod/window.lua is off: ...`.
- `print(...)` writes to the newest file in `Documents/Sado Engine/logs`; `message(...)` writes to the text box.
- **A mod that is missing or broken** is left out, and the game starts anyway.

From a terminal, in the folder of the program (`sado-engine.exe` on Windows, where these commands may show no output yet):

```text
sado-engine mods --profile <mods.toml>                       the list and its options
sado-engine mods --conflicts --profile <mods.toml>           tries every patch, says every conflict
sado-engine mods --file SW1H01.ITM --profile <mods.toml>     which mods made this file what it is
sado-engine mods install <folder or zip> --profile <file>    adds it to that list, switched on
sado-engine mods enable <id> --profile <file>                or disable
sado-engine play --profile <file>                            plays with that list instead of yours
```

A list of your own, `--profile test.toml`, keeps your experiments away from the game you are playing.

## Mods and saves
A save remembers its mods, their versions and options. Loading it with others switched on asks which to play with. What a missing
mod kept in the save sleeps there and is found again when it comes back.

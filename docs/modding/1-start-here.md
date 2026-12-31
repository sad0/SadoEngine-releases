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

**From alpha.11** a picture may be a PNG: `MYFACEL.png` is the game's `MYFACEL.BMP`, for portraits and for `bmp:` in your windows. It has no
transparent places, those turn black, and no side longer than 4096 pixels. Search, height and light maps stay BMP with their palette.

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
| `[strings_woman]`, `[translations_woman.fr_FR]`, `[sounds]`, `[[text]]` | what a heroine reads, the sounds of your texts, changes to texts of the game; from alpha.11 | below |
| `[options.name]` | what the player can choose | below |
| `[[patch]]` | one change to one file of the game; as many as you like | [3](3-items-spells-classes.md), [4](4-from-weidu-or-eeex.md), [5](5-interface-maps-dialogues.md) |
| `[lua]` | your Lua files and the names they add | [2](2-lua-reference.md) |
| `[[spells]]`, `[[spell_levels]]` | cantrips and levels above the game's | [3](3-items-spells-classes.md) |
| `[[class_features]]`, `[[class_models]]`, `[class_prices]` | Hero | [3](3-items-spells-classes.md) |
| `[[needs]]`, `[[clashes]]`, `[[after]]` | what you know of other mods | below |

> **Check your spelling.** From alpha.11 a word that means nothing where it stands is told on the mod's page and by
> `mods check`, with its line: `"probabilty" is not known here. Did you mean "probability"?` The mod runs all the same, without that
> word. In `[lua]`, areas, spell levels and class features a wrong word stops the mod or the patch, as before.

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

### Sounds, a heroine's wording, texts of the game
**Experimental, from alpha.11**

| Part | A line in it | What |
|---|---|---|
| `[strings_woman]` | `hello = "Well met, my lady."` | what the text `hello` of `[strings]` says when the hero is a woman. Left out: the same for both |
| `[translations_woman.fr_FR]` | `hello = "Bienvenue, ma dame."` | the same in another language. Left out: the text of `[translations.fr_FR]` |
| `[sounds]` | `hello = "MYHELLO"` | the sound that is played when the text is said: `files/MYHELLO.WAV`, or a sound of the game. Up to 8 letters. WAV, WAVC and Ogg (named .WAV) all play |
| `[sounds]` | `hello = { sound = "MYHELLO", woman = "MYHELLOF" }` | another sound for a heroine |
| `[tokens]` | `hello = false` | `<NAME>` in the text is shown as it stands. Left out: it is filled in, as in the game's own texts |

A file of your mod goes before a sound of the game with the same name: give yours names of their own.

`[[text]]` puts one of your texts in place of one that is there:

| Line | What |
|---|---|
| `string` | the name in `[strings]` of what is said now, with its translations, its sound and its wording for a heroine |
| `number` | the number of the game's text in `dialog.tlk` |
| `game` | the game that has it there: `"bg1"`, `"bg2"`, or `"trilogy"` for both in one. A change made on `"bg1"` or `"bg2"` finds its text in the trilogy too, and the other way round |
| `was` | what the text says in English before your change, word for word; or by language, `{ en_US = "...", fr_FR = "..." }` |
| `of` | in place of the three above: a text of another mod, `"othermod:name"` |
| `when` | an option, as for a patch |

If the text with that number does not read as `was` says, nothing is changed and the mods page tells you: a wrong number never writes
over somebody else's line. Without a sound of your own the text keeps the one it has. Two mods on one text: the later one wins, and
both tiles say so.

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

## Other mods: needs, clashes, after
**Experimental, from alpha.11.** Earlier versions read past these lines.

| Part | It says | What the page does |
|---|---|---|
| `[[needs]]` | your mod does not work without that one | says what is missing, and offers to switch it on with yours |
| `[[clashes]]` | the two should not be on together | asks when the second is switched on, and tells it on both tiles |
| `[[after]]` | if that one is on too, yours comes later in the list | says when the order is wrong, with a button that puts it right |

<!-- from mods/examples/ex-talk/mod.toml -->
```toml
[[after]]
id = "ex-quest"
name = "A loan (example)"
reason = "Both give Firebead a reply more: this one stands above the loan."
```

- `id` is the `id` of the other mod, and the only line that must be there. `name` is what players read when they do not have it.
- `version`, if only some versions are meant: `"1.2"` is 1.2 or later; `"<2.0"`, `"<=1.9"`, `">1.0"` and `"=1.4"` work too.
- `reason` is shown to the player. In other languages it is `needs_id`, `clashes_id` or `after_id` under `[translations.fr_FR]`, with the
  id of the other mod: `after_ex-quest`.
- A mod that needs another does not come after it by itself. If the order matters, say `[[after]]` too.
- Nothing is switched or moved without the player, and nothing is forbidden: who wants to try two mods that clash can.
- Three mods that each want to come after the next one have no right order: the page says so and names them.

## A new version of your mod
**From alpha.11.** The player picks it with **Add a mod...** as the first time. The page shows both versions and asks. The new one takes
the old one's place in the list, its switch and its options; a setting that is no longer there is named. The old one can be brought back
until the next start that goes well. The `id` is what makes it the same mod, `version` is what is compared: `1.10` is newer than `1.9`.

**Take this mod away...** on the mod's page removes it, after a question that names the saves made with it. It can be undone until the
next start as well.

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
sado-engine mods check <folder or zip>                       misspelt lines of its mod.toml, and what it wants of EEex
sado-engine play --profile <file>                            plays with that list instead of yours
```

A list of your own, `--profile test.toml`, keeps your experiments away from the game you are playing.

## Mods and saves
A save remembers its mods, their versions and options. Loading it with others switched on asks which to play with. What a missing
mod kept in the save sleeps there and is found again when it comes back.

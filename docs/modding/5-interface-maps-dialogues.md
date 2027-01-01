# 5. Interface, maps, dialogues

[Index](README.md) · before: [Coming from WeiDU or EEex](4-from-weidu-or-eeex.md) · next: [What is not supported yet](6-not-supported-yet.md)

## A window of your own
**Experimental, from alpha.1; talking with the rules from alpha.7**

The interface is written in Lua files that say what is on the screen. A mod's `[lua] interface` files are read with them. The rules and
the interface are two programs: they do not see each other's variables, they pass notes.

| From | To | How |
|---|---|---|
| rules | window | `publish("tally", table)`; the window reads `game.mod_data("ex-tally", "tally")` |
| window | rules | `game.tell_mod("ex-tally", "clear", value)`; the rules have `on_message("clear", f)` |
| rules | window | `open_window("ex_tally")` |
| `[strings]` | window | `game.mod_text("ex-tally", "title", { x = "..." })` |

The rules of `ex-tally` count and publish:

<!-- from mods/examples/ex-tally/rules.lua -->
```lua
local function show()
  local list = {}
  for _, who in ipairs(party()) do
    local n = stat(who, "kills")
    if n > 0 then list[#list + 1] = { name = who.name, n = n } end
  end
  publish("tally", list)
end

on("died", function(e)
  if e.killer and e.killer.party and not e.creature.party then
    add_stat(e.killer, "kills", 1)
    show()
  end
end)
```

And its window shows the list:

<!-- from mods/examples/ex-tally/window.lua -->
```lua
-- The window's half: it shows what the rules published, and tells them what was clicked.
local MOD = "ex-tally"
local function T(name, with) return game.mod_text(MOD, name, with) end

shared.window "ex_tally" {
  title = function() return T"title" end,
  width = 300, height = 260,
  body = function()
    local w, h = shared.body("ex_tally")
    local list = column { name = "ex_tally_list", scroll = true, x = 0, y = 0, width = w, height = h - 34, gap = 4 }
    for _, one in ipairs(game.mod_data(MOD, "tally") or {}) do
      list[#list + 1] = text { T("line", { name = one.name, n = one.n }), style = "fact", width = w - 14 }
    end
    if #list == 0 then list[1] = text { T"none", style = "fact_dim", width = w - 14 } end
    return column {
      width = w, height = h, gap = 0,
      list,
      shared.flat { T"clear", name = "ex_tally_clear", x = 0, y = h - 26, width = w, height = 24, on_click = function() game.tell_mod(MOD, "clear") end },
    }
  end,
}
```

A function inside a window is called again whenever something changes: write what is there now, not what changed.

### What a window is made of
`panel "name" { ... }` makes a bare window, `shared.window "name" { ... }` one with our frame. Inside stand elements; a misspelt
property is an error at its line. All of them know `name`, `when`, `x`, `y`, `width`, `height`, `grow`, `tip`, `off`, `on_click`, `on_double`, `sound`,
`on_right`, `on_drop`, `on_drag`, `on_wheel`, `on_out`, `accepts`, `style`, `stop`, and besides:

| Element | Own properties |
|---|---|
| `panel` | `title`, `on_close`, `on_return`, `float`, `modal`, `gap`, `dock`, `margin`, `scale`, `opacity`, `over`, `above`, `popup`, `yields`, `hides`, `on_move`, `on_resize`, `on_edit`, `on_undo`, `order`, `big`, `beside`, `pause`, `cross`, `whole`, `aside`, `low`, `on_key`, `on_text` (these three from alpha.11), `fits` (from alpha.12: with larger letters the window grows no higher than the screen, for one that a picture fills) |
| `row` | `gap`, `align`, `opacity` |
| `column` | `gap`, `align`, `opacity`, `scroll`, `follow`, `bar`, `whole_lines`, `whole_rows`, `most`, `items`, `each`, `row_height` |
| `text` | `align`, `coded` |
| `image` | `image`, `whole`, `item`, `drag`, `tone` |
| `button` | `item`, `drag`, `align`, `tall` |
| `field` | `hint`, `limit`, `lines`, `all` |
| `slot` | `item`, `empty`, `drag`, `size`, `box` |
| `grid` | `items`, `columns`, `rows`, `gap`, `row_gap`, `empty`, `drag`, `scroll`, `size`, `box`, `bar`, `exact` (as many cells as items) |
| `space` | none: it fills what is left |

`shared.window` takes `title`, `width`, `height`, `big` (alone on the screen), `pause`, `tabs`, `side`, `right`, `body`, `foot`, `when`. Ready pieces:
`shared.body(name)` (the room of the body), `shared.heading`, `shared.fact`, `shared.flat` (a flat button), `shared.choices`, `shared.tabs`,
`shared.gauge`, `shared.section`, `shared.book`, `shared.ask`. `ui` holds what the windows have in common: `ui.open`, `ui.close`, `ui.is_open`,
`ui.value`, `ui.set_value`. The screens in `gui/screens` beside the program are the best place to see them used.

Pictures come from the game's formats, a BAM or BMP in your `files/`. A PNG of your mod cannot be shown yet.

### Adding to a window that is there
`extend(panel, f)` hands you the panel before it is shown, `find(panel, name)` finds an element in it, `mark_items(f)` puts an outline on
items. The names inside our screens may change with any version. The add-on `gui/addons/valuables/addon.lua` beside the program is a
complete example of ten lines.

## Skins and themes
**Experimental, from alpha.1**

Colours, boxes and letters are in theme files. Yours goes into `Documents/Sado Engine/gui/theme.lua`: only what you change. A whole skin is
a folder `Documents/Sado Engine/gui/skins/<name>` with a `theme.lua` and its PNG files, chosen by `Skin` in the options file, section
`Dissident GUI`. Start from `gui/theme.lua` and `gui/skins/sado` beside the program. It is read again while the game runs. A mod cannot
bring a skin yet.

## Characters in three dimensions
A mod can draw characters as 3D models in place of their sprites. Only the picture changes: who hits, when and how hard stays
the same. This part is experimental.

`[models]` in `mod.toml` says which sprite, weapon, shield and helmet has which model:

<!-- from mods/examples/ex-models/mod.toml -->
```toml
[models]
painted = "painted"
outline = "outline"

[[models.body]]
file = "models/body.glb"
sprites = ["CHMB1", "CHMC1", "CHMF1", "CHMT1", "CHMW1"]

# long sword, bastard sword, short sword, dagger: the two letters of the item's look when worn
[[models.weapon]]
file = "models/sword.glb"
codes = ["S1", "S0", "SS", "DD"]
```

- `sprites`: the first letters of the sprite's files. The longest match wins, then the last one said, then the mod lower in the list.
- `[[models.shield]]` takes `file` and `codes` too. `[[models.helmet]]` without `codes` is for every helmet; `bone` is what it sits on (`head`).
- `clips = "heavy"` on a weapon gives it motions of its own (below). Each entry can have a `when`.
- `painted` (a few calm tones, as with a brush) and `outline` (a thin line around): true, false, or the name of an option. Left out: true.

**All or nothing**: when one thing a character wears or holds has no model, the whole character keeps its sprite. So does one whose file is
missing or broken: the mods page and the log say which and why.

**The files** are glTF 2.0, `.glb` or `.gltf`, as Blender writes them. One unit is a metre, the figure stands on the origin and looks along +z.

- A body: meshes with a skin (118 joints at most) and motions named `stand` (the only one required), `ready`, `walk`, `attack`, `attack2`, `attack3`, `shoot`,
  `damage`, `die`, `getup`, `conjure`, `cast`. They stay on the spot. The blow lands about half way.
- A motion for one way of fighting has it in front: `two:attack` (two hands), `bow:`, `crossbow:`, `sling:`, `shield:`, or the name in `clips`.
- Joints named `held_r`, `held_l`, `bow` and `shield` carry the things. A weapon points along +y with the hand at the origin; a shield looks along +z;
  an arrow flies along +x. A helmet lies where it sits on the body at rest.
- Parts of a weapon that move have a joint `tip`, `cord`, `nock` or `arrow`, and the body moves the joint of that name (`tip_r`, `cord_r`, `nock`, `arrow`).
- Coarser meshes for when the player is far: the same name with `_lod1`, `_lod2`, `_lod3` at the end.
- Colours: a material has its own colour or picture. With a custom property `colors` (`metal`, `minor`, `major`, `skin`, `leather`, `armor`, `hair`) it
  takes the character's. With up to three of them and a picture, red, green and blue say how much of each, and alpha is light and dark.
- Limits: 64 MB and one picture a file, 2 million corners, 60 seconds a motion.

Give away only models whose licence lets you, and name their authors.

## Changing an area
**Experimental, from alpha.2**

The easy way is the **map editor**: title screen, **Tools**. You see the area as it is played, move and add things, paint the ground and the
light, and it writes a mod with the lines below into `mods/`. Read them, change them by hand, open them again.

<!-- from mods/examples/ex-area/mod.toml -->
```toml
# a container more, with what it holds. Kind 2: a chest
[[patch]]
file = "BG2300.ARE"
op = "area_add"
list = "container"
set = { name = "ex-area chest", kind = 2, x = 1240, y = 792, locked = true, lock = 30, lock_text = "locked" }
shapes = { shape = [[1230, 740], [1275, 755], [1260, 790]] }
items = [{ item = "SCRL75", identified = true }, { item = "MISC07", count = 40 }]
```

A thing of the game is named by what the file says of it: `at` its name, `of` its creature, picture or sound, `place` where it is when there are
several, `twin = [2, 3]` for the second of three exact doubles. Never by a number: another mod may have added one before.

<!-- from mods/examples/ex-area/mod.toml -->
```toml
# one thing changed: named by what the game's file says of it, never by its number
[[patch]]
file = "BG2300.ARE"
op = "area_set"
list = "creature"
at = "Tarnesh"
of = "TARNES"
set = { facing = 8 }

# one thing taken away: there are several cows, `place` tells which
[[patch]]
file = "BG2300.ARE"
op = "area_remove"
list = "creature"
at = "Cow"
of = "COW"
place = [2049, 1530]
```

| `op` | On | Lines |
|---|---|---|
| `area_add` | .ARE, .WED for walls | `list`, `set`; `shapes`, `items` |
| `area_set` | .ARE, .WED | `list`, `at`; `of`, `place`, `twin`, `set`, `shapes` |
| `area_remove` | .ARE, .WED | `list`, `at`; `of`, `place`, `twin` |
| `area_items` | .ARE | `at`; `place`, `twin`, `add`, `remove` |
| `area_cells` | ...SR.BMP | `cells`: x, y, how many to the right, kind of ground |
| `area_light` | ...LM.BMP by day, ...LN.BMP at night | `lights`: x, y, the colours from there to the right |

An item in `items` or `add`: `item`, `count`, `charges2`, `charges3`, `identified`, `unstealable`, `stolen`, `undroppable`.

What `set` may say, by `list`:

| `list` | Fields |
|---|---|
| `creature` | `name`, `x`, `y`, `goal_x`, `goal_y`, `name_is_script_name`, `facing`, `stays`, `wander`, `follow`, `hours`, `dialogue`, `script_override`, `script_general`, `script_class`, `script_race`, `script_default`, `script_area`, `creature` |
| `container` | `name`, `x`, `y`, `kind`, `lock`, `locked`, `trap_resets`, `disabled`, `trap_find`, `trap_disarm`, `trapped`, `trap_found`, `trap_x`, `trap_y`, `script`, `owner`, `key`, `lock_text` |
| `door` | `name`, `picture`, `is_open`, `locked`, `trap_resets`, `trap_visible`, `secret`, `see_through`, `takes_key`, `sound_open`, `sound_close`, `cursor`, `trap_find`, `trap_disarm`, `trapped`, `trap_found`, `trap_x`, `trap_y`, `key`, `script`, `secret_find`, `lock`, `walk_x`, `walk_y`, `walk_x2`, `walk_y2`, `lock_text`, `travel`, `dialogue` |
| `region` | `name`, `kind`, `cursor`, `to`, `entrance`, `key_needed`, `trap_resets`, `whole_party`, `trap_visible`, `set_off_by_all`, `off`, `party_only`, `own_point`, `text`, `trap_find`, `trap_disarm`, `trapped`, `trap_found`, `trap_x`, `trap_y`, `key`, `script`, `point_x`, `point_y` |
| `entrance` | `name`, `x`, `y`, `facing` |
| `note` | `x`, `y`, `text`, `color` |
| `sound` | `name`, `x`, `y`, `radius`, `height`, `pitch_varies`, `volume_varies`, `volume`, `sound1`, `sound2`, `sound3`, `sound4`, `sound5`, `sound6`, `sound7`, `sound8`, `sound9`, `sound10`, `sounds`, `every`, `every_varies`, `hours`, `on`, `loops`, `everywhere`, `at_random` |
| `animation` | `name`, `x`, `y`, `hours`, `picture`, `cycle`, `frame`, `on`, `bright`, `unlit`, `once`, `together`, `not_hidden`, `in_fog`, `lies_flat`, `mirrored`, `height`, `transparency`, `start_range`, `loop_chance`, `pause` |
| `spawn` | `name`, `x`, `y`, `creature1`, `creature2`, `creature3`, `creature4`, `creature5`, `creature6`, `creature7`, `creature8`, `creature9`, `creature10`, `creatures`, `difficulty`, `every`, `most`, `on`, `hours`, `chance_day`, `chance_night` |
| `wall` | `has_foot`, `off`, `foot_apart`, `hides_animations` |

Yes or no: `at_random`, `bright`, `disabled`, `everywhere`, `foot_apart`, `has_foot`, `hides_animations`, `in_fog`, `is_open`, `key_needed`,
`lies_flat`, `locked`, `loops`, `mirrored`, `name_is_script_name`, `not_hidden`, `off`, `on`, `once`, `own_point`, `party_only`, `secret`,
`see_through`, `set_off_by_all`, `takes_key`, `together`, `trap_resets`, `trap_visible`, `unlit`, `whole_party`. Files of the game, by name:
`creature`, `creatureN`, `dialogue`, `key`, `picture`, `script`, `script_area`, `script_class`, `script_default`, `script_general`,
`script_override`, `script_race`, `soundN`, `sound_close`, `sound_open`, `to`. Texts, a name of `[strings]` or a number of the game:
`lock_text`, `text`. Names are texts too; everything else is a number.

`hours` are 24 bits, bit 0 from 0:30 to 1:30. Shapes are lists of corners: `shape` for a container, a region or a wall; `open`, `closed`,
`open_cells`, `closed_cells` for a door. Walls have no name: `at` is their size as the editor writes it.

**From alpha.11** the area itself has fields for `op = "set"`: `flags`, `type`, `rain`, `snow`, `fog`, `lightning`, `wind`; files `north`, `east`, `south`,
`west`, `script`, `rest_movie_day`, `rest_movie_night`. Its music and its rest, as a `path`: `song.day`, `song.night`, `song.victory`, `song.battle`, `song.defeat`, `song.day_sound`, `song.day_sound2`, `song.day_volume`, `song.night_sound`, `song.night_sound2`, `song.night_volume`, `song.reverb`;
`rest.text1` to `rest.text10`, `rest.creature1` to `rest.creature10`, `rest.creatures`, `rest.difficulty`, `rest.stays`, `rest.wander`, `rest.follow`, `rest.most`, `rest.on`, `rest.chance_day`, `rest.chance_night`.

Two mods may add things to one area and change different fields of one creature. A changed area shows in a new game or where the party has
not been; its walls and its ground change at once. A whole new area is a set of files: ARE, WED, TIS or PVRZ and its BMPs in `files/`.

## Dialogues
**States and replies: stable, from alpha.1. Interjections: experimental, from alpha.1. Changes and chains: experimental, from alpha.8**

A new state has a `label` of yours, unique in the mod. `next` leads to a label, to a state number of the game, to `"OTHER/12"` in another
dialogue, or ends the talk when it is left out or `"exit"`.

<!-- from mods/examples/ex-quest/mod.toml -->
```toml
# a reply more in a state of the game
[[patch]]
file = "FIREBE.DLG"
op = "dlg_add_reply"
state = 6
text = "worried"
trigger = 'Global("EX_LOAN","GLOBAL",0)'
next = "asks"

# the new states, by a name of ours
[[patch]]
file = "FIREBE.DLG"
op = "dlg_add_state"
label = "asks"
text = "asks"

  [[patch.replies]]
  text = "lend"
  trigger = 'PartyGoldGT(99)'
  action = 'TakePartyGold(100) SetGlobal("EX_LOAN","GLOBAL",1) SetGlobalTimer("EX_LOAN_DAY","GLOBAL",ONE_DAY)'
  journal = "journal_lent"
  flags = 64                     # an open quest
  next = "thanks"

  [[patch.replies]]
  text = "refuse"
```

| `op` | Lines |
|---|---|
| `dlg_add_reply` | `state` (a number, or a label), `top = true` to put it first, and a reply |
| `dlg_add_state` | `label`, `text`, `trigger`, and its `[[patch.replies]]`; from alpha.8 `weight` |
| `dlg_interject` | `state`, `global`, `trigger`, `lines` (each `dlg` and `text`), `copy_trans`, `next`; from alpha.8 `replies`, `keep_actions`, `enter_anywhere` |
| `dlg_set_reply` | from alpha.8: `state`, `reply`, and what changes; `clear` |
| `dlg_remove_reply` | from alpha.8: `state`, `reply` |
| `dlg_set_state` | from alpha.8: `state`, and `text`, `trigger`, `weight`; `clear` |
| `dlg_chain` | from alpha.8: `label`, `trigger`, `weight`, `lines`; `next`, `replies` or `copy` |

A reply takes `text`, `trigger`, `action`, `journal`, `next`, `flags`. Texts are names of `[strings]`, or a number of the game's own texts. Triggers and
actions are written as in a .d file.

**An interjection** puts a companion's words between a line of the game and its replies, once: the `global` remembers it. After the last line
come the replies the state has, those of other mods too (`copy_trans = true`, what you get when you leave it out). With
`copy_trans = false` the talk goes to `next`.

<!-- from mods/examples/dis-chat/mod.toml -->
```toml
op = "dlg_interject"
state = 6
global = "DIS_FIREBEAD_IJ"
trigger = 'InParty("IMOEN2")'
lines = [{ dlg = "IMOEN2J", text = "imoen" }, { dlg = "FIREBE", text = "firebead" }]
```

### Changing what is there
**Experimental, from alpha.8**

State and reply are numbers from 0 in the game's own file, whatever other mods add or take away. So mods work in any order.

<!-- from mods/examples/ex-talk/mod.toml -->
```toml
[[patch]]
file = "FIREBE.DLG"
op = "dlg_set_state"
state = 6
text = "greets"

[[patch]]
file = "FIREBE.DLG"
op = "dlg_set_reply"
state = 6
reply = 0
text = "farewell"
```

Only what you write changes; `clear = ["trigger"]` takes something off (`text`, `trigger`, `action`, `journal`). When two mods change the same
thing of one reply, the later one wins and both tiles say so. Of the states whose trigger holds, the one with the smallest `weight` speaks;
the game's own count from 0.

### Conversations with branches
**Experimental, from alpha.8**

`dlg_chain` begins a conversation at a state of your own. A line with a `trigger` is said only when that holds. A line with `lines` and no
text is a branch: its trigger holds for all the lines in it.

<!-- from mods/examples/ex-talk/mod.toml -->
```toml
[[patch]]
file = "FIREBE.DLG"
op = "dlg_chain"
label = "story"
lines = [
  { dlg = "FIREBE", text = "story" },
  { trigger = 'InParty("IMOEN2")', lines = [
    { dlg = "IMOEN2J", text = "imoen" },
    { dlg = "FIREBE", text = "answer", action = 'SetGlobal("EX_WELL","GLOBAL",1)' },
  ] },
  { dlg = "FIREBE", text = "offer" },
]
next = "exit"
```

At the end come `replies`, or `next`, or with `copy = "OTHER/3"` the replies of that state. The lines of `dlg_interject` may have triggers and
branches too. `keep_actions = true` leaves what the state's replies do to its own speaker, `enter_anywhere = true` lets the talk begin with a
later line when the trigger of the first does not hold.

## Quests
A quest is variables, replies and journal entries. `journal` on a reply writes the entry; `flags` says where it goes: 64 an open quest, 128
a note, 256 a finished quest. The first line of the text is its title.

<!-- from mods/examples/ex-quest/mod.toml -->
```toml
text = "back"
trigger = 'Global("EX_LOAN","GLOBAL",1) GlobalTimerExpired("EX_LOAN_DAY","GLOBAL")'
action = 'GiveGoldForce(150) SetGlobal("EX_LOAN","GLOBAL",2)'
journal = "journal_paid"
flags = 256                      # a finished quest
next = "paid"
```

- Name your variables with your own letters in front, as you always did.
- `GiveGoldForce`, `TakePartyGold`, `GiveItemCreate`, `AddexperienceParty` and all other script actions work here.
- For what no trigger can say, make a `condition` or an `action` in Lua and use its name in the dialogue: `dis-deeds` does.
- `on("died", ...)`, `on("area_entered", ...)` and `set_global` move a quest on without touching a script.

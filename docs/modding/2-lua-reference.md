# 2. Lua reference

[Index](README.md) · before: [Start here](1-start-here.md) · next: [Items, spells and classes](3-items-spells-classes.md)

**Stable, from alpha.1**, except the chapter "Items handed over, payments, the camp" and `c:learn`, `c:forget`, `c:spell_slots`:
**experimental, from alpha.7**.

This is the Lua of the rules, the files in `[lua] rules`. The Lua of windows is on [page 5](5-interface-maps-dialogues.md).

## How it runs
- **A file is read once, when the game opens**, and only declares: `on(...)`, `effect(...)`, `timer(...)`. The world is not there yet: asking for
  `party()` in the open is an error. Ask inside the functions that the game calls.
- **Each mod is alone.** Its global variables are its own; no other mod sees them.
- **Reading is immediate, changing waits.** A handler sees the world as it is in the middle of a step. Damage, items, effects and orders are carried out
  in order when the step is over, in the same update. Own statistics and script variables change at once.
- **The dice are the game's.** `roll` and `math.random` draw from the same stream as the fight.
- **What there is**: `string`, `table`, `math` and the usual base functions (`type`, `tonumber`, `tostring`, `error`, `assert`, `pairs`, `ipairs`,
  `next`, `select`, `pcall`, `unpack`, `setmetatable`, `rawset`, `rawget`, `rawequal`, `rawlen`). No files, no system, no `require`.
- **Limits**: five million steps for one call, 64 MB for all mods together, 5000 changes in one update. Past them the handler is switched
  off, with a line that says why.

## [lua] in mod.toml

| Line | What |
|---|---|
| `rules` | files run in order: the rules |
| `interface` | files of the interface |
| `effects` | names of own effects; an `effect_add` patch may then say `effect = "name"` |
| `actions`, `conditions` | own script actions and conditions, written as in ACTION.IDS: `"Praise(O:Who*,I:Amount*)"` |
| `objects` | own names for script objects: `"Bravest"` |
| `eeex` | `true`: written for EEex ([page 4](4-from-weidu-or-eeex.md)) |

## Events
`on("name", function(e) ... end)`. `e.event` is the name. Fields in **bold** may be changed; "stop" means that `e.cancel = true` prevents it.
Mods are called in the order of the page, and each sees what the one before left. A creature may be nil where nobody is known: test it.

Before it happens (in the middle of a rule):

| Event | Fields |
|---|---|
| `attack_roll` | attacker, target, **roll**, **bonus**, ranged, offhand; stop |
| `damage` | target, attacker, **amount**, **type**, source, critical; stop. Before resistances |
| `saving_throw` | creature, caster, source, against, opcode, **roll**, **bonus**, **needed** |
| `spell_hits` | target, caster, source, level, caster_level, hostile; stop: this creature is spared |
| `effect` | target, caster, source, opcode, resource, timing, duration, special, **param1**, **param2**; stop. Each effect about to be put on a creature |
| `xp` | creature, **amount**; stop. Experience from kills and scripts; from an item or spell it is an `effect` of opcode 104 |
| `roll` | reason, creature, count, sides, **result**. The other rolls of the rules |

After it happened:

| Event | Fields |
|---|---|
| `attacked` | attacker, target, roll, total, needed, hit, critical, offhand |
| `damaged` | target, attacker, amount, type, hp |
| `saved` | creature, source, against, roll, bonus, needed, saved |
| `healed` | creature, amount, hp |
| `died` | creature, killer |
| `kill_xp` | total, each, members |
| `cast_started` | caster, spell |
| `cast_interrupted` | caster, spell, reason |
| `cast_finished` | caster, spell, target |
| `effect_added` | creature, opcode, source, param1, param2 |
| `effect_removed` | creature, opcode, source: its time ran out |
| `creature_created` | creature |
| `creature_loaded` | creature: with its area |
| `level_gained` | creature, level, before |
| `joined`, `left` | creature |
| `equipped`, `unequipped` | creature, item, slot |
| `item_used` | creature, item, ability, target |
| `rested` | creature, hours |
| `action_started` | creature, action (lower case), target, number, text |
| `action_ended` | creature, action. An action that is over within one update has a start and no end |
| `new_game`, `game_loaded` | area |
| `before_save` | nothing. What a handler asks for here is in the save |
| `area_entered` | area, from |
| `area_left` | area |
| `combat_started`, `combat_ended` | nothing |
| `hour` | hour, passed |
| `day` | day |
| `paused` | on |
| `key` | key, shift, ctrl, alt; stop: the game does not get it. `a`, `1`, `f5`, `space`, `bracketleft`... |
| `click` | creature, x, y, shift, ctrl; stop. A left click on the world |
| `selection_changed` | count, creature |
| `options_changed` | nothing |

**Damage types**: piercing, crushing, slashing, missile, fist, fire, cold, electricity, acid, magic, magic_fire, magic_cold, poison.

`against` is `death`, `wands`, `polymorph`, `breath` or `spell`. The `reason` of a `roll` is `attack`, `healing`, `launcher damage`, `magic resistance`,
`saving throw`, `spell damage` or `weapon damage`.

<!-- from mods/examples/dis-second-wind/rules.lua -->
```lua
-- Once a day each companion who drops below a quarter of their hit points heals a little.
local amount = mod.options.healing == "much" and 12 or 6

on("damaged", function(e)
  local who = e.target
  if e.amount <= 0 or not who.party or who.dead or who.hp * 4 >= who.hp_max then return end
  if stat(who, "day") == game.day then return end
  set_stat(who, "day", game.day)
  saved.times = (saved.times or 0) + 1
  who:heal(amount)
  who:say("Not yet!")
end)

-- Fire hurts a companion one point less: a "before" event may be changed.
on("damage", function(e)
  if e.type == "fire" and e.target.party then e.amount = e.amount - 1 end
end)
```

## A creature
Fields, read at the moment you ask; they cannot be set. All but `gone` are nil when the creature is not in an area where you look.

| Field | What |
|---|---|
| `id`, `gone` | its number in this session; true when it is no more |
| `name`, `script_name`, `resref` | shown name, name in scripts, creature file |
| `x`, `y`, `facing`, `area` | place |
| `party`, `selected`, `dead` | true or false |
| `hp`, `hp_max`, `level`, `levels`, `xp` | `levels`: up to three |
| `allegiance`, `general`, `race`, `class`, `specific`, `gender`, `alignment`, `kit` | numbers of the IDS files |
| `strength`, `strength_extra`, `dexterity`, `constitution`, `intelligence`, `wisdom`, `charisma` | abilities now |
| `armor_class`, `thac0`, `attacks`, `luck`, `morale`, `fatigue` | as they are now |
| `saves`, `resistances`, `magic_resistance` | `saves.spell` (also `death`, `wands`, `polymorph`, `breath`); `resistances.fire` (also `cold`, `electricity`, `acid`, `magic`, `magic_fire`, `magic_cold`, `slashing`, `crushing`, `piercing`, `missile`) |
| `state` | bits of STATE.IDS |
| `gold`, `weapon` | own gold; weapon in hand |
| `action`, `casting`, `target`, `last_attacker` | script action, spell being cast, whom it attacks, who hit it |
| `effects` | list: opcode, param1, param2, special, resource, source, caster, seconds_left, equipped, effect (`mod:name` of an own one) |
| `items` | list: item, slot, charges, equipped, upgrades (list of `mod:name`) |
| `spells` | list: spell, kind (priest, wizard, innate), level, memorized, known (true: the entry in the book, false: a copy to cast), at_will |

What it can be asked to do. Everything is carried out after the running step, in the same update:

| Function | What |
|---|---|
| `c:damage(amount, type, by)`, `c:heal(amount)` | `type`: a damage type, `magic` when left out; `by`: who did it |
| `c:apply({opcode=, param1=, param2=, seconds=, ...}, by)` | an effect. Also: resource, special, source, power, resist, save_type, save_bonus, dice_count, dice_sides, timing, duration; after alpha.11 also level (the caster's), param3, param4, min_level, max_level, prob_low, prob_high, school, sectype, projectile |
| `c:apply_spell("SPWI112", by, level)`, `c:remove_effects("SPWI112")` | |
| `c:learn("SPWI112")`, `c:forget("SPWI112")` | into its book, or out of it for good. No class is asked: that is for your mod to do |
| `c:spell_slots("wizard", level)` | at once, two values: places a day, and copies ready. nil for cantrips at will, or without such a book |
| `c:give(item, count)`, `c:take(item, count)`, `c:add_xp(amount)` | one item when `count` is left out |
| `c:say(text)` | over its head; a text or a number of dialog.tlk |
| `c:order("Attack(NearestEnemyOf(Myself))")`, `c:run("...")` | script actions: behind what it does, or at once |
| `c:attack(who)`, `c:cast(spell, who)`, `c:move(x, y)`, `c:stop()` | `cast` without `who`: on itself |
| `c:distance(other)`, `c:has_item(item)`, `c:game_stat("LORE")` | at once; `game_stat`: STATS.IDS |
| `c:global(name)`, `c:set_global(name, value)` | its LOCALS |

**Numbers of `c:apply`**: without `seconds` it lasts until it is removed, or is done at once, as its opcode says. `target`, `timing` and the others are
those of an effect in a spell file.

**Slots**: 0 amulet, 1 armor, 2 belt, 3 boots, 4 cloak, 5 gloves, 6 helmet, 7 and 8 rings, 9 shield, 10 fist, 11 to 14 quiver, 15 to 17
quick items, 18 to 33 pack, 34 conjured weapon, 35 to 38 weapons.

## The world and its files

| Function | What |
|---|---|
| `party()`, `selected()`, `creatures()` | lists: the party in its order, who is selected, everybody in the area |
| `creature("name")` | one, by its name in scripts; nil when it is not there |
| `game.time`, `.hour`, `.day`, `.area`, `.gold`, `.reputation`, `.in_combat`, `.party_size`, `.part`, `.chapter` | read only. `time` in seconds; `part` is "bg1", "sod", "bg2" or "tob"; the chapter counts from the start of its game |
| `global(name, scope)`, `set_global(name, value, scope)` | script variables; GLOBAL when no scope is given, or an area's name |
| `run(actions)` | script actions, as in a BAF response, by nobody in particular |
| `add_party_gold(amount)` | below 0 takes. An amount above 0 gives nothing in alpha.7, where `run("GiveGoldForce(50)")` does; it works from alpha.8 |
| `roll(count, sides, bonus)` | dice |
| `table_value(table, row, column)` | a cell of a 2DA, as a text. Row and column by name, or by number from 0 |
| `table_rows(table)`, `table_columns(table)` | lists of their names; nil when there is no such table |
| `ids(file, name or number)` | the other one of the two; nil when it is not there |
| `text(strref)` | a text of the game |
| `spell(name)` | `name`, `level`, `kind`, `school`, `secondary_type`, `flags`, `icon`; nil when there is none |
| `item(name)` | `name`, `kind`, `price`, `stack`, `flags`, `icon`; nil when there is none |

## Talking to the player, and to yourself

| Function | What |
|---|---|
| `message(text)` | the text box |
| `print(...)` | the log |
| `tr"name"`, `tr("name", { x = "..." })` | a text of `[strings]` in the language of the game, `{x}` replaced. From alpha.7 |
| `include(file)`, `read_file(file)` | runs another Lua file of the mod; reads a file of the mod as a text |
| `mod.id`, `mod.name`, `mod.version`, `mod.options` | your own `mod.toml` |

## What a mod remembers

| | Kept | Holds |
|---|---|---|
| `stat(c, name)`, `set_stat(c, name, n)`, `add_stat(c, name, n)` | with the creature, in the save | a number, 0 at first |
| `saved` | in the save | a table: numbers, texts, true and false, tables of these. No creatures |
| `settings` | for the player, in every game | the same, 1 MB at most |

In scripts and dialogues a statistic is asked for with `ModStat(Myself,"my-mod:name",3)`, `ModStatGT` and `ModStatLT`. In Lua, `"other-mod:name"` is
the one of another mod.

## Time

| Function | What |
|---|---|
| `after(seconds, f)`, `every(seconds, f)`, `cancel(t)` | timers of this session; both give the `t` to cancel. Gone after a load |
| `timer(name, f)` | declares what a named timer does; `f(data)` |
| `start_timer(name, seconds, again, data)`, `stop_timer(name)` | a named timer goes on after a load. `again`: true to repeat |
| `ROUND`, `TURN`, `HOUR` | 6, 60 and 300 seconds of the game |

<!-- from mods/examples/ex-days/rules.lua -->
```lua
-- a timer kept with the save, by its name: it goes on after a load
timer("purse", function(data)
  local coins = roll(2, 6)
  run("GiveGoldForce(" .. coins .. ")")
  saved.found = (saved.found or 0) + coins
  message(("Somebody finds %d gold. %d so far, for the %s time."):format(coins, saved.found, data.nth))
  start_timer("purse", 8 * HOUR, false, { nth = "next" })
end)

on("new_game", function()
  settings.games = (settings.games or 0) + 1      -- for the player, in every game
end)

on("game_loaded", function()
  if not saved.started then                       -- with this save only
    saved.started = true
    start_timer("purse", HOUR, false, { nth = "first" })
  end
end)

-- a timer of this session only
local tired = every(TURN, function()
  for _, who in ipairs(party()) do
    if who.fatigue > 6 and stat(who, "told") ~= game.day then
      set_stat(who, "told", game.day)             -- on the creature, once a day
      who:say("I could sleep where I stand.")
    end
  end
end)

on("rested", function() print("rested; the timer is", tired) end)
```

## Effects of your own
Write its name in `[lua] effects`, then say what it does. It is an effect like any other: it can sit on an item or a spell, be dispelled, and
last for a while.

<!-- from mods/examples/dis-mending-ring/rules.lua -->
```lua
effect("mending", {
  every = ROUND,
  start = function(e) e.creature:say("It hums.") end,
  tick = function(e)
    local who = e.creature
    if who.hp < who.hp_max and not game.in_combat then
      who:heal(e.param1)
      add_stat(who, "mended", 1)
    end
  end,
  stop = function(e) e.creature:say("It falls silent.") end,
})
```

| Function | What |
|---|---|
| `effect(name, { start =, tick =, every =, stop = })` | each function gets `e`: `e.creature`, `e.caster`, `e.source`, `e.param1`, `e.param2`, `e.seconds_left`. `tick` runs each `every` seconds |
| `apply_effect(c, name, { seconds = 60 }, by)` | puts it on a creature; the table is that of `c:apply` |
| `remove_effect(c, name)`, `has_effect(c, name)` | |

## Actions, conditions and objects for scripts
Write the signature in `[lua]`, and the name works in BAF blocks and dialogues, beside those of the game.

<!-- from mods/examples/dis-deeds/mod.toml -->
```toml
rules = ["rules.lua"]
conditions = ["Deeds(O:Object*,I:Count*)"]
actions = ["Praise(O:Object*,I:Xp*)"]
objects = ["Bravest"]
```

<!-- from mods/examples/dis-deeds/rules.lua -->
```lua
-- Deeds(O:Object*,I:Count*): that creature killed so many at least
condition("Deeds", function(c) return c.object and stat(c.object, "kills") >= c.number end)

object("Bravest", function()
  local best
  for _, who in ipairs(party()) do
    if stat(who, "kills") > (best and stat(best, "kills") or 0) then best = who end
  end
  return best
end)
```

| Function | What |
|---|---|
| `action(name, f)` | an own action. Return false: not over, call me again |
| `condition(name, f)` | an own condition: answer true or false |
| `object(name, f)` | an own object: answer a creature, or nil |

`f` gets a table: `me` (who runs the script), `object`, `number`, `text`, then `object2`, `number2`, `text2` and so on for further ones, `x` and `y`. An action also
has `first`: true at the first call.

## Upgrades of single items
**Experimental, from alpha.7.** What an upgrade may say is on [page 3](3-items-spells-classes.md).

| Function | What |
|---|---|
| `upgrade(name, {...})` | declares one, only while the file is read. A wrong word in the table switches the mod off, with the reason |
| `item_upgrades(c, slot)` | list of `mod:name`; nil when the slot is empty |
| `can_upgrade(c, slot, name)` | true, or false and why |
| `upgrade_item(c, slot, name)`, `remove_upgrade(c, slot, name)` | true, or false and why |

## Items handed over, payments, the camp
**Experimental, from alpha.7.** Together these make a craftsperson; the mod `weapon-upgrade` is built with nothing else.

| Function | What |
|---|---|
| `party_items()` | everything the party can hand over: packs, hands, bags, the stash. Each: `ref`, `item`, `name`, `count`, `charges`, `icon`, `kind`, `weight`, `fits`, `upgrades`, `identified`, `two_handed`, `who`, `slot`, `equipped`, `bag` (`"stash"` or the bag's file); `stuck`: why it cannot be handed over. Only when identified: `enchantment`, `price`, `magical`, `silver`, `cold_iron`, `thac0`, `damage`, `dice_count`, `dice_sides`, `speed` |
| `item_with(ref, { "upgrade", ... })` | the same table as the item would be; nil and why when they do not fit |
| `can_pay(price)` | true, or false and why |
| `pay(price, f)` | takes the whole price or nothing, then calls `f(true, nil, id)` or `f(false, why)` |
| `kept_items()` | what this mod holds: the item's table with `id` and `data` |
| `give_back(id, { to = creature, upgrades = {...} }, f)` | the item goes back, with these upgrades more. Then `f()` |
| `camp_place("forge", f)` | the forge of the camp can be clicked; `f(e)` when `e.me` has walked there. The only place so far |
| `on_message(name, f)` | the interface file said `game.tell_mod(mod, name, value)`: `f(value)`, also in a pause |
| `publish(name, table)` | for the interface file: `game.mod_data(mod, name)` |
| `open_window(name)` | opens a window of the interface file |

A price has `gold`, `items = { MISC34 = 2 }`, `these = { ref, ... }` (exactly these), `keep = ref` (not lost: the mod holds it) and `data` (kept with it).

- A `ref` is good until the party's things change. Never put one into `saved`.
- Quest items, bags, gold and a cursed item that somebody wears cannot be handed over.
- What a mod holds is in the save. Without the mod, the items are back with the party.

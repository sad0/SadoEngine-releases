# 3. Items, spells and classes

[Index](README.md) · before: [Lua reference](2-lua-reference.md) · next: [Coming from WeiDU or EEex](4-from-weidu-or-eeex.md)

## Changing an item, a spell, a creature
**Stable, from alpha.1**

One `[[patch]]` is one change to one file. Two mods may change the same sword, one its price and the other its speed.

<!-- from mods/examples/ex-gear/mod.toml -->
```toml
file = "SW1H01.ITM"
op = "field"
field = "price"
value = 40
```

| `op` | Lines | What |
|---|---|---|
| `field` | `field`, `value` | a named field of the header |
| `strref` | `field` or `offset`, `string` | a text field: a name of your `[strings]` |
| `set` | `path`, `value` | any named field, also inside abilities and effects |
| `effect_add` | the fields of an effect, below; `ability`; `first` or `at` | an effect more. `ability = 0`: of the first ability; without: while it is equipped (an item), or of the spell itself. After the others, unless `first = true` or `at = 2` (as the third) say otherwise: `at` from alpha.11 |
| `effect_remove` | `opcode`; `ability`, or `all = true`; `nth` | takes away the effects of that opcode; `all`: in every ability. `nth = 1`, from alpha.11: only the second of them |
| `ability_add` | `copy`; `at` | a copy of that ability, put last; from alpha.11 `at = 0` puts it first |
| `ability_remove` | `ability` | takes one away |
| `ability_field` | `field`, `value`; `ability` | a named field of one ability, or of all of them |
| `write` | `offset`, `size` (1, 2 or 4), `value` | for what has no name. Offsets as in IESDP |

A `path` says where, and may meet many places at once. One that meets nothing is told as a mistake.

<!-- from mods/examples/dis-fireball/mod.toml -->
```toml
[[patch]]
file = "SPWI304.SPL"
op = "set"
path = "ability[*].effect[opcode=12].dice_sides"
value = 8
```

| `path` | Meets |
|---|---|
| `price` | the header |
| `ability[0].speed` | the first ability |
| `ability[*].range` | every ability |
| `ability[*].effect[opcode=12].dice_sides` | the damage of every ability |
| `effect[2].resource` | the third effect of the header; the value is a file name in quotes |

### The names of the fields

| File | Header |
|---|---|
| ITM | `name_unidentified`, `name_identified`, `flags`, `type`, `usability`, `min_level`, `min_strength`, `price`, `stack`, `lore`, `weight`, `desc_unidentified`, `desc_identified`, `enchantment`; files: `icon`, `ground_icon`, `description_icon` |
| SPL | `name`, `name_identified`, `flags`, `type`, `casting_glow`, `school`, `level`, `desc`; file: `icon` |
| CRE | `name`, `tooltip`, `xp_value`, `xp`, `gold`, `hp`, `hp_max`, `animation`, `metal_color`, `minor_color`, `major_color`, `skin_color`, `leather_color`, `armor_color`, `hair_color`, `ac`, `thac0`, `level1`, `str`, `dex`, `con`; files: `small_portrait`, `large_portrait`, `override_script`, `class_script`, `race_script`, `general_script`, `default_script`, `dialog` |
| STO | `type`, `name`, `flags`, `sell_markup`, `buy_markup`, `depreciation`, `steal_difficulty`, `capacity`, `lore`, `identify_price`, `rooms`, `room_peasant`, `room_merchant`, `room_noble`, `room_royal`; files: `rumours_tavern`, `rumours_temple` |

File names (`icon` and the others after "files") are set with `set` and take a text. The row STO is from alpha.11. **From alpha.8** a spell's `school` is
its school of magic (the byte at 0x25), and `casting_glow` the glow of the casting (the word at 0x22). In alpha.7 `school` wrote the glow.

| File | Ability |
|---|---|
| ITM | `type`, `location`, `target`, `target_count`, `range`, `speed`, `thac0_bonus`, `dice_sides`, `dice_count`, `damage_bonus`, `damage_type`, `charges`, `projectile`, `identified_only`, `alt_dice_sides`, `alt_dice_count`, `launcher`, `school`, `kind`, `recharge`, `flags`, `overhand`, `backhand`, `thrust`, `is_arrow`, `is_bolt`, `is_bullet`; file: `icon` |
| SPL | `type`, `location`, `target`, `target_count`, `range`, `min_level`, `speed`, `projectile`; file: `icon` |

An effect in a `path`: `opcode`, `target`, `power`, `param1` (or `p1`), `param2` (or `p2`), `timing`, `resist`, `duration`,
`probability` (or `probability1`), `probability2`, `resource`, `dice_count`, `dice_sides`, `save_type`, `save_bonus`, `special`.

`effect_add` takes `opcode`, `target`, `power`, `param1`, `param2`, `timing`, `resist` (1 when left out), `duration`, `probability` (100 when
left out), `probability2` (the low end, 0 when left out), `resource`, `dice_count`, `dice_sides`, `save_type`, `save_bonus`, `special`. In place of `opcode` it may say
`effect = "name"`, an effect of your own in Lua: see `dis-mending-ring`.

## What a creature carries and knows
**Experimental, from alpha.8**

<!-- from mods/examples/ex-wizard/mod.toml -->
```toml
[[patch]]
file = "FIREBE.CRE"
op = "item_add"
item = "POTN08"
count = 3
slot = "quick1"
identified = true

[[patch]]
file = "FIREBE.CRE"
op = "spell_set"
spell = "SPWI304"
memorized = 2
```

| `op` | Lines | What |
|---|---|---|
| `item_add` | `item`; `slot`, `count`, `charges2`, `charges3`, `identified`, `unstealable`, `stolen`, `undroppable` | without `slot` into the backpack; what lies in the slot goes there too |
| `item_set` | `item`; `to`, and the lines above; `all` | the first of that name, or `all = true`. `to` puts another item in its place |
| `item_remove` | `item`; `all` | |
| `spell_add` | `spell`; `memorized`, `known`, `kind`, `level` | known, and ready that many times. `known = false`: only ready |
| `spell_set` | `spell`; `memorized`, `to`, `level` | |
| `spell_remove` | `spell`; `known`, `memorized` | both, unless one of them is `false` |
| `effect_add`, `effect_remove` | as for items, without `ability` | `first = true` puts a new effect before those there are |
| `effects_long` | | from alpha.11: writes its effects in the long form, which holds more. `effect_add` then takes `parent` too: the item or spell the effect counts as |

Slots: `helmet`, `armor`, `shield`, `gloves`, `ring_left`, `ring_right`, `amulet`, `belt`, `boots`, `weapon1` to `weapon4`, `quiver1` to `quiver4`,
`cloak`, `quick1` to `quick3`. A spell named like the game's (SPWI304) needs no `kind` and `level`; another says `kind = "wizard"`, `"priest"`
or `"innate"`, and its level. `set` reaches the effects a creature has: `path = "effect[opcode=30].param1"`.

**Creatures a game has met already.** A save keeps every creature the party has met, so your changes reach only the others. With
`met_creatures = true` in `[mod]` they reach the met ones too, once in each game. What was played stays: an item stolen, sold, dropped or used
does not come back, nobody is healed or raised, the dead get nothing, and a number changes only where it is still the one of the file.
This is for patches, not for whole CRE files; a later version of your mod is not given a second time; and a save of alpha.7 or
older that had your mod on is left alone.

## A new item
Make the file with Near Infinity or a tool of your own, put it into `files/`, and give it its texts and effects in `mod.toml`, where they
can be read and translated:

<!-- from mods/examples/ex-gear/mod.toml -->
```toml
file = "EXDIRK.ITM"
op = "strref"
field = "name_unidentified"
string = "dirk"
```

<!-- from mods/examples/ex-gear/mod.toml -->
```toml
# one point of cold with each hit: on the target (2), at once and for good (timing 1), cold is 2 << 16
[[patch]]
file = "EXDIRK.ITM"
op = "effect_add"
ability = 0
opcode = 12
target = 2
timing = 1
param1 = 1
param2 = 0x20000
```

Then it needs a place in the world. A container:

<!-- from mods/examples/ex-gear/mod.toml -->
```toml
file = "BG3333.ARE"
op = "area_items"
at = "Container 1"
add = [{ item = "EXDIRK" }]
```

A store, next section. Or from Lua: `party()[1]:give("EXDIRK")` puts one into a pack.

## What a store sells
**Experimental, from alpha.11**

<!-- from mods/examples/ex-gear/mod.toml -->
```toml
[[patch]]
file = "INN3351.STO"
op = "store_add"
item = "EXDIRK"
count = 2
identified = true
```

| `op` | Lines | What |
|---|---|---|
| `store_add` | `item`; `count`, `endless`, `charges`, `charges2`, `charges3`, `expiry`, `identified`, `unstealable`, `stolen`, `undroppable`, `before`, `at` | `count` pieces for sale, one without it; `endless = true` never runs out. `charges` is also the number in a pile, such as 20 arrows. `before = "POTN08"` gives the place in the list, else it is the last; `at` says it as a number from 0 |
| `store_set` | `item`; `to`, `nth`, and the lines above without `before` and `at` | changes what is sold already: every entry of that name, or its `nth` (from 0). `to` sells another item in its place |
| `store_remove` | `item`; `nth` | no longer sold: every entry of that name, or its `nth` |
| `drink_add` | `name`, a text; `price`, `strength`, `rumour`, `at` | a drink; `rumour`: the dialogue its rumours come from |
| `drink_remove` | `number` | takes a drink off the list, by its number from 0 |
| `cure_add` | `spell`; `price`, `at` | a spell cast for money |
| `cure_remove` | `spell` | |
| `store_buys` | `add`, `remove`: lists of kinds of items | what it buys from the party |

- Two mods may fill the same store. The same item added twice adds up. When one mod takes away what another adds, or both set another
  `count`, the later one wins and both tiles say so.
- Names for `field` and `set`, with the prices in percent and `rooms` as bits: the row STO in the table above.
- Two mods that change the same drink or cure are not told apart: the later one wins.
- A save keeps the stores the party has been in. Your changes reach the others, and all of them in a new game.

## Upgrades of single items
**Experimental, from alpha.7**

An upgrade belongs to one sword, not to all swords of that name. It goes where the sword goes: another pack, the ground, a store and
back, the stash, a save. The file of the item never changes. Declare it while your Lua file is read, then put it on:

<!-- from mods/examples/ex-hone/rules.lua -->
```lua
upgrade("honed", { title = tr"honed", text = tr"honed_text", thac0 = 1, price = 100, fits = { "melee" } })

local PRICE = { gold = 100 }

-- the weapon in hand: what `items` says is equipped, in one of the four weapon slots
local function in_hand(who)
  for _, i in ipairs(who.items) do
    if i.equipped and i.slot >= 35 and i.slot <= 38 then return i end
  end
end

on("key", function(e)
  if e.key ~= "u" or not e.alt then return end
  e.cancel = true
  local who = selected()[1]
  local weapon = who and in_hand(who)
  if not weapon then return end
  local ok, why = can_upgrade(who, weapon.slot, "honed")
  if ok then ok, why = can_pay(PRICE) end
  if not ok then return message(why) end
  pay(PRICE, function(paid, reason)
    if not paid then return message(reason) end
    upgrade_item(who, weapon.slot, "honed")
    message(tr("done", { item = item(weapon.item).name }))
  end)
end)
```

The table `upgrade` takes:

| Field | What |
|---|---|
| `title`, `text` | its line in the description of the item |
| `rename` | the new name; `{item}` is the name before. Without one the name gets " (upgraded)" |
| `fits` | list of `weapon`, `melee`, `ranged`, `launcher`, `ammunition`, `armor`, `shield`, `helmet`, `ring`, `amulet`, `belt`, `boots`, `cloak`, `gloves`, or numbers of item types. None: every item |
| `most` | how often on one item (1) |
| `group`, `needs` | only one upgrade of a group on an item; list of upgrades that must be there before |
| `thac0`, `damage`, `dice_count`, `dice_sides`, `speed`, `range` | added to its attacks. `thac0 = 1` hits better, `speed = -1` is faster |
| `enchantment`, `magical`, `silver`, `cold_iron` | what it can hit: a number that is added; the others `true` |
| `armor_class` | better by so much while it is worn |
| `weight`, `price` | added, never below 0 |
| `equipped`, `hit` | lists of effects: while it is worn or held; with each hit. `chance`: percent |

- An item takes 16 at most. The fist, conjured weapons, gold and bags take none.
- Two items whose upgrades differ do not stack.
- Scripts and dialogues know the item by its own name.
- Without your mod the item is the plain one and still works. The upgrade sleeps in the save.
- `mods/weapon-upgrade`, which comes with the engine, is a whole smith at the camp made of this.

## A new spell
A spell is an SPL file in `files/`, with its texts and effects in `mod.toml` as for an item. Name its icons `SP...`, as the game does:
windows show others at the size of an item. To give it to somebody: a scroll, `c:learn("MYSPELL")` in Lua, or a class table.

## Cantrips, and levels above the game's
**Experimental, from alpha.7**

The game has wizard levels 1 to 9 and priest levels 1 to 7. A mod may add level 0, wizard levels from 10 and priest levels from 8, up to 99.
Say which level a spell has. The SPL file itself says wizard or priest, and needs a level the game knows.

<!-- from mods/examples/ex-spells/mod.toml -->
```toml
[[spells]]
file = "EXWARM"
level = 0
classes = ["MAGE", "SORCERER"]

[[spells]]
file = "EXSTORM"
level = 10
when = "high"
```

Then say who can cast on that level:

<!-- from mods/examples/ex-spells/mod.toml -->
```toml
# cantrips at will: a mage chooses one, a second one from level 5
[[spell_levels]]
classes = ["MAGE", "SORCERER"]
level = 0
known = { 1 = 1, 5 = 2 }

# a level above the game's: one place a day from class level 21, two from 24
[[spell_levels]]
classes = ["MAGE"]
level = 10
slots = { 21 = 1, 24 = 2 }
when = "high"
```

| Key | What |
|---|---|
| `classes` | MAGE, SORCERER, BARD, CLERIC, DRUID, PALADIN, RANGER, SHAMAN, or a kit by the first column of KITLIST.2DA. A kit counts beside its class: the higher number wins. An INQUISITOR counts only under that name |
| `slots` | from which level of the class: places a day. Exact: nothing more for a specialist or for wisdom |
| `known` | from which level of the class: how many are chosen in all, at the creation and at each level |

- **Level 0 without `slots` is at will**: always ready, never spent. With `slots` it is a level like the others.
- **Two classes with the same kind of book** (a mage and sorcerer) share their cantrips: the higher number of the two.
- **Without `known`**, priests know every spell of a level they can cast. The others learn from scrolls or from `c:learn`.
- A level the game has cannot be declared: change its MXSPL table.
- Several mods may use one level. Each class gets the highest number, and all the spells.
- **Protections by level** look at the `power` of each effect, not at the level. Power 0 passes through all of them; the game's stop at 9.
- Dispelling, magic resistance, silence and armour treat them as any spell.
- A game that uses none of this is saved as before.

## Features for Hero
**Experimental, from alpha.7**

"Hero" is a class made of features that the player buys, in percent of a fighter's experience. A mod sells more of them in `mod.toml`,
without Lua. They stand beside those of the mod Hero, which must be switched on.

<!-- from mods/examples/ex-class/mod.toml -->
```toml
# a ladder: one of a `group` at most, named "Ladder: step"
[[class_features]]
id = "ex_skin_1"
name = "Thick skin: a little"
price = 6
group = "ex_skin"
theme = "body"
about = "Physical resistance: half a point at each level."
gives = { grows = { physical_resistance = 50 } }

[[class_features]]
id = "ex_skin_2"
name = "Thick skin: a lot"
price = 11
group = "ex_skin"
theme = "body"
about = "Physical resistance: one point at each level."
gives = { grows = { physical_resistance = 100 } }

[[class_features]]
id = "ex_stories"
name = "Old stories"
names = { fr_FR = "Vieilles histoires" }
price = 3
theme = "rogue"
about = "Six points of lore at each level."
gives = { lore = 6 }
```

A feature may also hand out powers of the game: cells of a class table, at the levels where they stand there.

<!-- from mods/examples/ex-class/mod.toml -->
```toml
# powers of the game: the cells of a class table, at their levels
[[class_features]]
id = "ex_rage"
name = "Rage of the old stories"
price = 8
theme = "warrior"
class = "FIGHTER"
kit = "BERSERKER"
needs = ["ex_stories"]
powers = [{ from = "CLABFI02", spells = ["SPCL321"] }]
```

| Key | What |
|---|---|
| `id`, `name`, `names` | the id is kept in saves; `names` are other languages |
| `price` | points of percent |
| `about`, `abouts` | what it does, in a sentence, and in other languages. Without: the description of its powers |
| `icon` | its picture on the page, for a feature that gives no spell: `png:skins/sado/e_armor.png`, `icon:SPWI304B`. Without: the emblem of its `class`. Spells and abilities show their own icons |
| `theme` | where it stands: `body`, `magic`, `rogue`, `warrior`, `faith`, `nature`, `high` or `gear` |
| `advanced` | `true`: shown with the page's Advanced button |
| `group` | one of a group at most. Names that read "Ladder: step" become a ladder. Its step of price 0 shows as taken when no other is: it must give what everybody has |
| `clashes` | a list of `{ with = ["ids"], why = "In a few words", whys = { fr_FR = "..." } }`: while one is bought the other is closed, and says why |
| `family` | the price depends on how many of the family are bought: `first_less`, `shares` |
| `needs`, `without` | one of these must be bought too; these cannot be there with it |
| `class`, `kit` | what the character counts as; `kit` by its name in KITLIST.2DA |
| `warrior` | two features with it make the character count as a fighter |
| `follows` | the class whose level table the experience climbs like, for these points |
| `powers` | `from`: a class table; `spells`: which cells, or all when left out |
| `gives` | what it writes: below |
| `when` | an option of the mod |

`gives` sets a value, adds to a list, or adds up the numbers of a table. An unknown name is refused. The names:

| Name | What |
|---|---|
| `hit_die`, `constitution_most` | the die; most hit points a level for a high constitution (4: like a fighter) |
| `thac0`, `thac0_a_level` | the class whose row it follows; or hundredths won at each level |
| `saves` | each saving throw at the first level and from the 21st on |
| `extra_attacks` | half attacks that a warrior's levels give, 0 to 2 |
| `first_stars`, `star_every`, `most_stars`, `stars_in`, `free_stars` | proficiencies |
| `weapons`, `armour`, `items` | the class whose weapons, whose armour, whose own items it may use |
| `casts`, `places` | classes it has the spells of; places more or fewer at each level |
| `skill_points`, `skills`, `growing_skills` | thief skills; classes whose skills grow by themselves |
| `backstab`, `most_backstab` | row of BACKSTAB.2DA; the most |
| `lore` | at each level |
| `turns_late` | levels it turns undead late |
| `high_level` | classes or kits whose high-level abilities it may choose |
| `curve` | how the experience climbs: a weight for each class |
| `places_worn` | where it may wear something: `helmet`, `shield`, `gloves`, `amulet`, `cloak`, `belt`, `boots`, `ring`, `second ring` |
| `barred` | what it can never use |
| `protections` | how many magical protections may be worn together |
| `grows` | hundredths at each level: `armour_class`, `magic_resistance`, `physical_resistance` |
| `marks` | rules without a number |

`[[class_models]]` (`id`, `name`, `names`, `features`) adds a class to start from. `[class_prices]` (`base`, `floor`, `first_less`, `shares`, `soft`) sets the
prices of all; the last mod that says it wins. The whole catalogue to copy from is `gui/mods/customclass/mod.toml`.

A kit in the old sense, with its own table and its line in KITLIST.2DA, can be added with `twoda_row` and whole files; its name and
help cannot be texts of your mod yet ([page 6](6-not-supported-yet.md)).

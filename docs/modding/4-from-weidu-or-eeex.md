# 4. Coming from WeiDU or EEex

[Index](README.md) · before: [Items, spells and classes](3-items-spells-classes.md) · next: [Interface, maps, dialogues](5-interface-maps-dialogues.md)

## What is different
- **Nothing is installed.** WeiDU changes the game once and keeps a way back. Here the changes are made in memory at each start. No
  uninstalling, no order of installation to regret, no biffing.
- **You say what, not how.** A patch names a field and its value. There are no loops or conditions in `mod.toml`; an option with
  `when` is all. What has to be worked out is worked out in Lua, while the game runs.
- **String numbers are not yours.** Name your texts; the engine numbers them.

## You used to do this, now you do this
**Stable, from alpha.1, except where page 1 says otherwise**

| WeiDU | Sado Engine |
|---|---|
| `COPY` a new file into `override` | put it into `files/` |
| `COPY_EXISTING` + `WRITE_LONG` | `op = "field"` or `"set"`; `op = "write"` for an offset without a name |
| `SAY NAME1 @1`, `.tra` files | `op = "strref"`, `[strings]`, `[translations.fr_FR]` |
| `ADD_ITEM_EQEFFECT`, `ADD_SPELL_EFFECT`, `LPF ADD_...` | `op = "effect_add"` |
| `LPF DELETE_EFFECT` | `op = "effect_remove"` |
| `LPF ALTER_EFFECT` | `op = "set"` with `ability[*].effect[opcode=N].field` |
| `ADD_STORE_ITEM` | not yet: a whole STO file |
| `ADD_CRE_ITEM`, `REPLACE_CRE_ITEM`, `REMOVE_CRE_ITEM` | from alpha.8: `op = "item_add"`, `"item_set"`, `"item_remove"` |
| `ADD_KNOWN_SPELL`, `ADD_MEMORIZED_SPELL` | from alpha.8: `op = "spell_add"` |
| `SET_2DA_ENTRY` | `op = "twoda_set"`: `row`, `col`, `value` |
| `APPEND` a row to a 2DA | `op = "twoda_row"`: `row`, `values` |
| `APPEND` to an IDS file | `op = "ids_add"`: `value`, `name` |
| `APPEND` any other text file | `op = "append"`: `text` |
| `EXTEND_TOP`, `EXTEND_BOTTOM` | `op = "script_top"`, `"script_bottom"`: `baf`, or `source` for a file of the mod |
| `ADD_KIT` | `twoda_row` for each table; your texts as `{strref:name}` from alpha.8 |
| `ADD_SPELL` | the file in `files/`, `ids_add` on SPELL.IDS |
| `EXTEND_BOTTOM` in a .d file | `op = "dlg_add_reply"` |
| `APPEND` states in a .d file | `op = "dlg_add_state"` |
| `INTERJECT_COPY_TRANS`, `INTERJECT` | `op = "dlg_interject"`, with `copy_trans = true` or `false` |
| `ALTER_TRANS`, `ADD_TRANS_TRIGGER`, `ADD_TRANS_ACTION` | from alpha.8: `op = "dlg_set_reply"`, `"dlg_remove_reply"`; you give the whole trigger or action |
| `REPLACE_SAY`, `REPLACE_STATE_TRIGGER`, `SET_WEIGHT` | from alpha.8: `op = "dlg_set_state"` |
| `CHAIN` | from alpha.8: `op = "dlg_chain"` |
| `INTERJECT_COPY_TRANS2`, `3`, `4` | from alpha.8: `keep_actions`, `enter_anywhere`, both |
| `ADD_AREA_...`, `fj_are_structure` | `op = "area_add"`, `"area_set"`, `"area_remove"`, `"area_items"` |
| components, `ASK_EVERY_COMPONENT` | `[options]` and `when`, or two mods |
| `REQUIRE_COMPONENT`, `FORBID_COMPONENT` | not yet: say it in the description |
| `GAME_IS`, `GAME_INCLUDES` | `games` in `[mod]` greys the tile; in Lua `game.part` |
| `ACTION_IF`, `PATCH_IF`, loops, macros | Lua, while the game runs |
| `WeiDU.log`, `--change-log` | `sado-engine mods --file NAME.EXT` |

A block in a script, as `EXTEND_BOTTOM` would put it:

<!-- from mods/examples/dis-hello/mod.toml -->
```toml
[[patch]]
file = "BALDUR.BCS"
op = "script_bottom"
source = "scripts/hello.baf"
```

<!-- from mods/examples/dis-hello/scripts/hello.baf -->
```text
// Once per game: the party gains 1 XP and the global DIS_HELLO marks it.
IF
  Global("DIS_HELLO","GLOBAL",0)
THEN
  RESPONSE #100
    SetGlobal("DIS_HELLO","GLOBAL",1)
    AddexperienceParty(1)
END
```

Rows and cells of tables are texts, always in quotes:

<!-- from mods/examples/ex-gear/mod.toml -->
```toml
file = "LOREBON.2DA"
op = "twoda_set"
row = "18"
col = "VALUE"
value = "12"
```

## Mods already installed by WeiDU
They are part of the game's folder, and the engine reads that folder: its `override`, its `dialog.tlk`. Install them with WeiDU into the
game as always, before you play. How well each mod plays depends on what it does; tell us what does not. Everything on the mods page
is laid over it.

In alpha.7 the mods page refuses a WeiDU mod and says so: it has no `mod.toml`. From alpha.8 it can convert one.

## Turning a WeiDU mod into one of ours
**Experimental, from alpha.1**

From alpha.8 a player can do it on the mods page: "Add a mod...", the folder or .zip with the `.tp2`, "Convert it...". WeiDU comes with the
engine. The player is asked first, because your mod's installer runs on their computer; then they choose language and components. The
result is one tile, off at first, with a switch for each component. What this means for your mod:
- A component that asks a question while it installs (`READLN`) cannot be converted. Offer the choices as subcomponents.
- `REQUIRE_COMPONENT` and `FORBID_COMPONENT` between your components are followed by the switches.
- When a component changes what an earlier one made, switching the earlier one off needs a new conversion. The page says so.
- The packed Siege of Dragonspear of the Steam, GOG and Beamdog games lies open in that copy: your mod sees one game, as after DLC Merger.
- EEex is not there. A component that requires it is left out, and the page says so.
- Give the mod's name, author and version in `<mod>.ini` or in the tp2: the tile shows them.

The same from the command line, for one component or several (`--component 0,10,20`, from alpha.8):

```text
sado-engine mods convert <mod folder> --tp2 setup-mymod.tp2 --component 0 --game <game folder> --out my-mod --weidu <weidu program>
```

It copies the game, installs the component into the copy with WeiDU, compares, and writes a mod with patches, texts and files. Your
game is not touched. Then it checks its own work: with the mod, the game must give the files WeiDU gave. More options: `--id`, `--lang en_US`,
`--work <folder>` for the copy, `--keep` to keep it.

Know before you share the result:
- The components as they install on **that** game with **those** answers.
- Effects and abilities of items and spells added or taken away, and formats without a patch, come as whole files. Creatures beyond their
  header and changed replies do too in alpha.7; from alpha.8 they are patches where a patch can say it.
- Changed texts of the game and removed files are left out, with a note.
- **In alpha.7, texts inside scripts, 2DA cells and whole files keep WeiDU's numbers.** They are right while the mod is alone, and may show
  the wrong text beside another mod. From alpha.8 they are named like all others: convert the mod again.
- In alpha.7 it does not work on Windows. From alpha.8 it does: tried with the Windows program under Wine, not yet on a real Windows.
- Convert your own mods, or ask their author. A converted mod is still the author's work.

## Mods for EEex
**Experimental, from alpha.1**

The engine has a layer that knows EEex's names, written from its public documentation. EEex itself is not needed and does not run. First
look at what a mod asks for, without running it:

```text
sado-engine mods check <mod folder>
```

It lists the names that work, those accepted without effect, those not here yet, those that can never work, and ends with one sentence:

| It says | It means |
|---|---|
| "Everything it uses is there: it should work." | try it |
| "Its rules, settings and buttons work. The windows it draws by hand do not show here." | from alpha.8: its options and its action bar buttons are in our interface, its .menu files do nothing |
| "Its rules work. The windows it draws by hand do not show here." | the same, for a mod without settings or buttons |
| "It asks for things this program does not have yet..." | those parts are switched off when they run; the rest works |
| "Parts of it change or read the original program's own memory..." | those parts can never work here, and probably the mod as a whole |
| "It does not use EEex: nothing here stands in its way." | |

It looks at names only: a good answer is not a promise.

To run one, put its `M_*.LUA` into `files/` and add this `mod.toml`:

<!-- from mods/examples/ex-eeex/mod.toml -->
```toml
[mod]
id = "ex-eeex"
name = "Written for EEex (example)"
version = "1.0"
description = "The H key heals the selected character a little, once in the game."
category = "comfort"

[lua]
eeex = true
```

The Lua file of that example, unchanged from how EEex would load it:

<!-- from mods/examples/ex-eeex/files/M_EXKEYS.LUA -->
```lua
-- H: the selected character heals 5 points, once in the game. Only names of EEex's public documentation.
EEex_Key_AddPressedListener(function(key)
  if key ~= EEex_Key_GetFromName("h") then return end
  local sprite = EEex_Sprite_GetSelected()
  if not sprite or sprite:getLocalInt("EX_KEYS_USED") == 1 then return end
  sprite:setLocalInt("EX_KEYS_USED", 1)
  sprite:applyEffect({ effectID = 17, effectAmount = 5, durationType = 1, sourceID = sprite.m_id, sourceTarget = sprite.m_id })
end)
```

The installer of many such mods asks for EEex and refuses a game without it. "Convert it..." then says so, with the installer's reason:
install EEex and the mod into the game's folder with WeiDU instead.

Mods for EEex that WeiDU put into the game's folder have one tile on the mods page, "Mods made for EEex": all of them or none, off at
first. From a terminal: `sado-engine play --eeex`.

| | |
|---|---|
| **Works** | creatures and their statistics, `applyEffect`, opcodes 401, 402 and 403, `EEex_LuaTrigger`, `EEex_LuaAction`, `EEex_LuaObject`, `EEex_Target`, the `EEex_...SpellObjectOffset` actions, variables, tables and IDS lists, listeners of keys, actions and loads, data kept with a save, the hotkey list |
| **In our interface** (from alpha.8, experimental) | `EEex_Options_*` settings: page "Settings of mods" of the options, while a game is played. `EEex_Actionbar_*`: a game button set or greyed by the mod. In alpha.8, settings registered from a "menu file loaded" listener, as BuffBot does, do not show yet |
| **Accepted, does nothing** | `EEex_Menu_*` and .menu files, and so the buttons a mod draws beside the action bar. From alpha.9 the listeners `EEex_Menu_AddMainFileLoadedListener` and `EEex_Menu_AddAfterMainFileLoadedListener` are called once, when the files of all mods are read |
| **Never** | reading or writing memory, machine code, hooks, pointers |
| **Not there** | opcode 400 |

What is different, also in a mod that works:
- A change is carried out at the end of the running step, even with "Instantly" in the name. Variables change at once.
- The fields of a creature (`sprite.m_...`) are read, never written.
- `EEex_GameState_AddInitializedListener` is called when the first game is there.
- One error switches off that one function or file, not the game.

For something new, use the engine's own Lua ([page 2](2-lua-reference.md)): it does more, with less.

| EEex | Sado Engine |
|---|---|
| `EEex_Sprite_GetSelected()` | `selected()[1]` |
| `sprite:getStat(n)` | `c:game_stat("LORE")`, or a field: `c.strength` |
| `sprite:applyEffect({ effectID = 12, ... })` | `c:apply { opcode = 12, ... }`, or simply `c:damage(5, "fire")` |
| `sprite:getLocalInt("X")` | `c:global("X")`; for your own numbers `stat(c, "x")` |
| `EEex_GameState_GetGlobalInt("X")` | `global("X")` |
| `EEex_Key_AddPressedListener(f)` | `on("key", f)` |
| `EEex_Action_AddSpriteStartedActionListener(f)` | `on("action_started", f)` |
| opcode 403 with a function | `on("effect", f)` |
| opcode 402 with a function | `on("spell_hits", f)`, or an effect of your own |
| `EEex_LuaTrigger("...")` | `condition(name, f)`: a condition with a name |
| `EEex_LuaAction("...")` | `action(name, f)` |
| `EEex_Resource_Load2DA` | `table_value(table, row, column)` |

# Sado Engine: alpha for testers

Sado Engine plays the Baldur's Gate games with its own program and its own interface. It holds nothing of the games: no picture, no
sound, no text of theirs. It reads them from **your own copy** of the Enhanced Editions, and never writes into it.

**This is an alpha.** Things are missing, things are broken, and a save may not work with the next version. That is why you are here.

## New in alpha.6
**Saving works whatever the game's folder is called.** When it had "Baldur's Gate" in its name, as the stores name it, every save was
refused with "looks like an EE game folder". Thank you to twicetested for the report.

## New in alpha.5
**A companion could be lost for good.** Whoever was dead when the siege of Dragonspear began left the party and could not be raised any more. A few
other scenes may have done the same. A save made after such a loss is not mended: go back to one from before.

**Siege of Dragonspear: two defects that stopped the story**
- After your companions had talked among themselves, nothing scripted happened in that area any more: no scene, no arrival, no battle. If you
  are stuck that way, load your save: it goes on.
- In Bridgefort, the Khalid of the first game could come in the place of Dragonspear's, and the siege went no further. **A save made after you
  first reached Bridgefort may still bring the wrong one**: go back to a save from before you arrived there.
- Companions you have never met now come at your party's level, as in the original.
- A character's last words are no longer cut off and said again.

**The pointer** is now shown by the system, so that it follows your mouse at once. If it looks wrong, turn off "Pointer of the system" in
Options > Interface, and tell us.

**Ctrl+F10** also switches between our interface and the original's on the title screen. Before, it did so in a game only.

**Shamans** choose their new spells at a level-up; they were never offered any. One who missed some is offered them at the next level.

**Enemies**
- Those with a mind for it fight more as a group: they shield their casters, a third fighter goes round your front line, a caster with Dispel
  Magic frees its own from your spells, and archers fall back when struck at. In our simulated fights the difference is small. Tell us how it plays.

## New in alpha.4
**Companions**
- They walk around the traps you have found, leave harmful clouds, and no longer walk or cast into one.
- Out of ammunition, they say so and go on with other ammunition, or with a melee weapon. Mind your best arrows: magical ones are used too.
- They change weapon or target when a weapon does nothing to an enemy.

**Enemies**
- One enemy AI for now: the choice of levels is gone from the options. The "Original" profile still has the game's own scripts.
- With our AI, they no longer repeat the same special ability without pause.
- An ally struck by a dominated companion should no longer turn against you afterwards.
- Nobody attacks the birds and bats of the scenery any more.

**Siege of Dragonspear**
- The parade in Baldur's Gate could go on for ever after your speech, with no way to play or save. If you are stuck there, load the save: it goes on now.
- Saving and resting work again on the Coast Way.
- A new hero gets the weapon they are trained in, not a sling.

Also: who dies right after their last words now dies properly.

## New in alpha.3
- A scene that a character starts at the end of a dialogue is no longer lost now and then, which left the screen locked for good. It
  depended on the very moment of your last reply. If it happened to you, load the save from before: the scene plays now.
- What you left on the ground outside no longer disappears when you save and load inside a building or a cave. It could also take what a
  fallen companion had dropped. What is already gone in a save does not come back.

## New in alpha.2
- Gaining a level after loading a save no longer doubles what spells and tomes left on a character, a loss or a bonus: one Constitution tome could
  count 2, 4, then 8 times. **Update before you play on**: a save where something was doubled already keeps it.
- Enemies you left behind a door no longer stop you from saving or resting in the next area.

## What to play
| | State |
|---|---|
| **Baldur's Gate** | **Start here.** The main story has been played from Candlekeep to the end in our automated runs, with help in two fights |
| Baldur's Gate II | Experimental. The main story has been played from the first dungeon to the end in our automated runs, with help in the ambush that opens it. Many side quests were not tried |
| Siege of Dragonspear | Experimental. Our automated run has reached the siege of the castle so far |
| Throne of Bhaal | Experimental. Not played through by us |
| The trilogy, one party from game to game | Experimental. Built from your two games, no EET needed. Keep a save from before each passage |
| Mods | Experimental. A few were installed as a test, most were not |
| Multiplayer | None |

Please also try **the camp**, our own addition: talk to Imoen on the road out of Candlekeep, read the letter she gives you, then visit
the camp from the world map. The setup page of a new game can turn it off.

## What you need
- Baldur's Gate: Enhanced Edition or Baldur's Gate II: Enhanced Edition, from Steam, GOG or Beamdog. We test with 2.7.3.
- Windows 10 or 11 (DirectX 12 or Vulkan), or Linux (Vulkan, glibc 2.39 or newer). 64 bits.

**The Windows version has only been run under Wine so far, never on a real Windows.** If it does not start, that is the most useful
report you can send.

## Start
1. Download the archive for your system from the [releases page](https://github.com/sad0/SadoEngine-releases/releases/latest), and unpack it into a folder of its own (not the game's). [Step by step](INSTALL.md)
2. Start `sado-engine`. The program is not signed: Windows may ask before it runs it the first time.
3. It looks for your games by itself. If it finds none, paste the path of the game's folder (Ctrl+V), or find it in the list of folders.

## Report a bug
Press **B** in the game (or "Report a bug" in the options), write what happened, and send the file it makes in the testers' channel.
It holds the log, a picture and a save. Nothing is ever sent by itself.
If the program does not start, send the newest file of `Documents/Sado Engine/logs`.

## New versions
The title screen tells you when there is one; one click fetches it, checks it and restarts. The version you had is kept. It asks this
page for the list of versions and sends nothing about you; you can turn it off in the options, page "Game".

---
Sado Engine is not made, approved or supported by Beamdog, BioWare or Wizards of the Coast.

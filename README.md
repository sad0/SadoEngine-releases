# Sado Engine: alpha for testers

Sado Engine plays the Baldur's Gate games with its own program and its own interface. It holds nothing of the games: no picture, no
sound, no text of theirs. It reads them from **your own copy** of the Enhanced Editions, and never writes into it.

**This is an alpha.** Things are missing, things are broken, and a save may not work with the next version. That is why you are here.

## New in alpha.12
**From your reports**
- **Bhaalspawn powers**: a hero who starts in Siege of Dragonspear or Shadows of Amn gets their six powers. They always go to the hero, even when
  someone else has the first portrait, and an imprisoned hero stays in the party.
- **Character creation**: going back to pick another race or class rolls the scores again, so the racial bonuses count.
- **Hero class**: THAC0 8 and 9 in 10 levels no longer cost more than a fighter's 10.
- **Two weapons**: the second weapon is in the other hand, on the paper doll and in the world, with its own swings.
- **Time Stop**: the world turns grey except for the caster and whoever can still move; a save made during it carries on in it.
- **Quick loot bar**: it no longer covers open windows.
- **Zoom**: zooming out past the edge of a map no longer jumps away from the edge.
- **Water**: moving water stays water while paused (no more dark squares along the camp's river).

**New**
- **Text size**: Options > Interface, 100 to 150 %. A window too tall for the screen scrolls under its title.
- **Stores**: a star marks the weapons the selected character is proficient in, a book marks the scrolls they can still learn (in the inventory
  too), and the filters stay when you switch characters. The party stash beside a store can be hidden, and stays hidden.
- **Converting a mod**: a bar with the real steps; while the mod's installer runs it shows the time, not a fake percentage. Lighter on disk when
  the game has to be copied.
- **Honour mode** is coming: a greyed card in the setup. One single save, nothing that makes life easier.

**For modders**: the EEex bridge passes every field of an effect; a panel can use `fits`.

**Know your way around animations?** I honestly have no idea what I'm doing there :D If you've worked with 3D character animation (walks, attacks,
retargeting), any help or advice is welcome. Come say hi in the Sado Engine discussion channel.

## New in alpha.11
**Mods made for WeiDU and EEex**
- **Try anyway**: a mod whose installer refuses your game, because it was written for another one, can be converted all the same. Its tile keeps a
  warning and names the pictures or files your game lacks.
- **Mods that ask for EEex** are let in. The tile says when they use something we do not have yet, so you know before you play.
- Installers that ask questions show them on the mods page.
- **The texts of the game a mod rewrites, the voices of its lines and the wording for a heroine are converted.** They were lost before:
  **convert your mods again** to have them.
- Two mods can now change the same store, script or table. Most of the files that made mods clash do not any more.
- **Replace a mod by a newer version, or take it away, from the page.** Both can be undone. A mod can say what it needs and what it clashes with.
- We started playing with real mods: BG1 NPC Project, Tweaks Anthology, Item Revisions and Artisan's Kitpack. They work in part, and seven faults of
  the engine were repaired on the way. No quest of a mod was played to its end yet: tell us what you find.

**Spells**
- **Preparations**, the shield button: your protections in a set, cast at one click. One spell a round for each caster, in fast-forward
  outside fights. A set stops when an enemy comes. "Remember what I cast" makes one while you play.
- **The big spell menu**, the book button beside the bar's tabs: every level at once, by kind, with a search and favourites. The game waits
  while it is open; an option turns that off.
- **The prayers a kit gives go to the prayer book**, as in the original: avengers, stalkers, beast masters and shamans. They were special
  abilities before. They are memorised like the others; a shaman casts them freely. A save made before is changed once, when you load it: rest to have
  them ready.
- A sequencer or a contingency takes the copy of the book you picked.

**Several characters selected**: the bar shows stealth, turn undead, find traps and the song when one of them at least has the skill. A click is for
each who can, and the tooltip tells how each of them stands.

**Rules**: fighters, paladins, rangers and monks reach a THAC0 of 0 at level 21, as in the original. They stopped at 1.

**For modders**: patches for stores, scripts, tables, .INI files and texts of the game, `[[needs]]` and `[[clashes]]`, and `mods check`, which finds
misspelt lines. See the modding pages.

## New in alpha.10
**From your reports**
- **What became of an action shows above the head**, in green or red with the reason: hiding, locks, traps, pickpocketing, turning undead, spells
  interrupted, weapons without effect. It is in the message box too. Options > Interface turns it off.
- Hiding: a character shown as hidden is hidden for everybody, and the game says why it failed: an enemy is near, or too little skill here.
  The button's tooltip tells the chance to hide where you stand. At level 1 in full daylight it is often under 10 %.
- The sound of hiding comes when the character is really hidden, not at the press. A companion you hid waits for your order to strike.
- **Stealth, find traps, turn undead, the bard's song and the shaman's dance** were all checked: they tell when they begin and end, a greyed
  button says why, their key works for everybody selected, and the companions' AI no longer undoes your choice.
- A companion whose AI is switched off waits for your orders, and does nothing alone.
- Companions stop hitting what their weapons cannot hurt, tell each other about it, and leave guards far away alone.
- Escape or a right click puts a spell or an attack down. The weapon you pick during a fight stays in hand.
- The camera starts and stops at once, and the edges of the screen scroll without "Smooth camera".

**Hero**
- Every feature was checked, most of them in play: ten defects repaired, half of them in the original classes too.
- The page shows a picture for each feature and the icons of the spells it gives, with their description.
- It also says at which level the experience cap stops your class.
- High-level abilities open at the level of the class they come from. Before, all of them opened with the first.
- **New prices: points only, and no more drawbacks.** What you do not buy is the gain. The levels of a mix of many classes stay within reach: a second kind of spells costs half, the next ones a quarter, and past 200 % a point counts for half.
- **Equipment has its own tab**: armor by steps (none, leather, studded leather, chain mail, plate), and each place for an item is bought: helmet, shield, gloves, one or two rings, amulet, cloak, belt, boots.
- **The talents of the kits cost twice as much**, and what was there two or three times is there once. Immunities are sold one by one, and backstab goes from x2 to x7.
- A Hero you already made keeps its level and every place for items. Powers that came with a drawback are gone.
- The monk's features are priced again, now that they work.

**Repairs**
- **A level-up could lose the spells learnt since the last load.** This touched every character.
- Monks: the hardened skin protects, the fists win attacks with the levels, and the stunning blow works.
- Barbarians cannot be backstabbed. Barbarians and kensai walk faster, as they should.
- The bonus of undead hunters, and of some weapons, against a kind of creature counts.
- Winning very many levels at once no longer loses high-level abilities.
- Looking for traps dispels illusions, with the detect illusions skill. The shaman's dance goes on after a load.
- A blow taken by Stoneskin or Mirror Image still delivers what the weapon does besides damage, such as poison.
- A thief who picks a lock or a pocket, or opens a chest, is seen at once.

**New**: choose the look of your character's body on the Appearance page.

## New in alpha.9
**From your reports**
- Making a character: going back no longer adds spells or locks the ones you picked. The racial enemy is asked again too.
- Shamans choose a cantrip, with the Cantrips mod on.
- The spell window opens on a book the character has, instead of an empty page.
- The difficulty chosen on the first page is still there on the last one.
- Hero: the most stars you bought for a weapon holds, whatever the other options say.
- The Shamanic Dance has its own icon, and starts the dance instead of a song.
- A "Tactics" button on the character page leads to the rules of the companions' AI, the hero's included: "heal anyone below 25 %", for example.
- **Reveal Details** (Options > Interface) keeps names and outlines shown, as when you hold Tab. It can have a key.

**Repairs**
- Throne of Bhaal: diving into a pool of Abazigal's lair could leave you without interface for good. Other scenes written the same way could too.
- Throne of Bhaal: the pools of Abazigal's lair lead where they should. The mad wizard's laboratory could not be entered at all.
- Armour put on or taken off shows at once, instead of after the next load.
- Companions no longer walk into lava by themselves. With "Avoid Found Traps", the party also walks around it when there is another way.
- Companions give up an enemy they can see but not reach, and take another. An attack you ordered is never given up.
- Mods made for EEex: the settings of published mods such as BuffBot show in the options. Their windows still do not.
- Mods converted from WeiDU: the texts in their Lua files are right, and so are tables with several rows of one name. In alpha.8 this put the
  weapon proficiencies of Skills and Abilities wrong: **convert that mod again**.
- Converting a mod with many dialogues takes much less time.

**For modders**: a mod can bring 3D models for characters (experimental). See the modding pages.

## New in alpha.8
**Mods made for WeiDU, from the mods page.** Add the mod's folder or .zip. The game tells you that the mod's own installer has to run, and asks first.
You choose the language and the components, and get one tile with a switch for each component. The work is done in a copy of your game, which is
deleted afterwards: your game is not changed.
- This is new, and **no mod can be promised**. The tile lists what could not be converted. Components that ask questions while they install are left out.
- The copy needs room on the disk: about 5 GB for Baldur's Gate, more for a trilogy; less when your disk can share files.
- Siege of Dragonspear is opened up in that copy, so you need no DLC Merger or Modmerge first. Components that ask for EEex are left out.
- Tried in part, on Linux: Tweaks Anthology (13 of 15 components), BG1 NPC Project (all 8; 694 of its lines have their text but not their voice),
  Item Revisions on Baldur's Gate II (9; some items may differ from the original mod), Artisan's Kitpack (11 of 12), Skills and Abilities (9 of 16,
  the others mostly ask for EEex). The first four start, save and load. Nobody has played through any of them here yet.
- A big mod takes a while: count several minutes, more on a busy computer.
- On Windows we only tried it through Wine, with a small mod of our own: tell us how it goes on yours.

**Mods made for EEex**, a first part: the game actions they add to a class or kit (Find Traps, Stealth...) come to the action bar. Windows and buttons they draw
themselves do not show, so a mod that is itself a window, such as BuffBot or Bubb's Spell Menu, is of no use here yet. The settings of published mods
do not show yet either: we tried with BuffBot, and the repair comes in alpha.9.

**Repairs**
- The message box says why a spell was refused: during a fight, indoors, and so on. Before, the button did nothing.
- A double click on armour in the bag puts it on and leaves it on.
- The temple's page shows who is being healed, with the hit points.

**For modders**: replies can be changed or removed, conversations can have branches, and creatures' items, spells and effects can be edited. See the modding pages.

## New in alpha.7
**From your reports**
- **Edit the interface**: the padlock on the screen, or the button at the top of Options > Interface. Every part of the game screen lights up.
  Drag it, pull its corner, or click it for its own settings: size, text, rows, columns, background, shown or hidden. Undo with Ctrl+Z,
  keep three layouts with a name, and share yours as one line of text. The dialogue window and the ground loot bar are part of it.
- The area of a spell shows on the ground before you cast it, in red when it would touch your party.
- Experience can be scaled from 0 to 200 %, one setting each for kills, for quests, and for spells, locks and traps (Options > Game).
  You can change them at any time, and each save keeps its own.
- Dropping a stack on the same item fills it, instead of swapping the two.
- Spells can be dragged from the spell window to your own slots on the action bar.
- The test tools give experience to the whole party. The character editor shows the names of the resistances again.

**A page for mods**, from the menu and when a new game begins: tiles, a search, filters, and a button to add a mod. Each save remembers its mods.
Three of ours are there, all off until you turn them on:
- **Cantrips**: eight small spells for mages and priests, cast at will.
- **Weapon Upgrade**: the forge of the camp betters a weapon you like, up to +5 as the story goes on. It takes gold, gems, sometimes
  another magic weapon, and some days. Its prices are a first guess: tell us what you think.
- **Hero**: a class of your own, made from what the game's classes and kits can do. Each thing you take makes the levels cost more
  experience. Simulated melee fights set part of its prices, the rest is a first
  guess: tell us what is too cheap.

**Your characters**
- Kits now work on characters with several classes, each with its powers and its name.
- "No limits" has two more options: weapons learned by family, and the best class's limits for multi-class characters.
- At creation, each ability score tells what it really gives to the class you chose.
- At creation, the kit has its own step after the class. Characters with several classes are made there too.

**Music in the menus**: a small player at the bottom left, with 29 pieces of the games.

**Repairs**
- The original's screens no longer flash between ours.
- Shift and Alt with a click work now: ten points at a time, splitting a stack, adding a portrait to the selection, marking an item.
- A dead companion no longer keeps the party from resting, and stays in the party when a scene clears the stage.
- Throne of Bhaal: the pocket plane power could be refused for good after leaving the plane at the wrong instant.
- Clicking on something to look at no longer walks the party there.
- Spells that only touch the caster are cast at once. The Rod of Resurrection asks whom to raise.
- Siege of Dragonspear's movies, songs and voices are found when you own the game as sold. Several of its scenes are repaired.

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
1. Download the archive for your system below, and unpack it into a folder of its own (not the game's).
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

# pokered-gbc

Hilda's walking and biking overworld sprites use the existing purple palette
for their upper tiles and blue palette for their lower tiles. Rosa uses brown
upper tiles and blue lower tiles. Misty's lower overworld tiles also use blue.
Her battle portrait uses PAL_JUGGLER on a centered 3-by-5-tile area and a
two-tile sleeve strip, leaving her head and hands unchanged. Other player
characters, surfing, and flying retain their original palettes.

When a capture attempt finds both the party and current PC box full, it
automatically switches to the next box with space, wrapping from Box 12 to
Box 1. If all boxes are full, the ball is not used. This also applies to
Safari Balls; the old-man tutorial is unchanged. After an automatic box
switch, the game saves once battle and any following map scripts or warps
have finished, even if AUTO SAVE is off. This saves all current progress.
An automatic switch announces the full box and the destination box before
the ball is thrown. Filling a box shows a warning without asking for a
manual box change.
Capture transfer messages show the destination box number for both BILL's
PC and someone's PC.
The Change Box menu uses compact BOX1-BOX12 labels and displays the current
box capacity (18) in both the list and current-box panel.
BILL's PC shows party icons and levels without names; the box list retains
Pokemon names and levels.
Choose SWITCH on either list, then select another Pokemon in the party or
current box to exchange their positions. B cancels the switch.
SELECT starts a switch directly. DEPOSIT or WITHDRAW also starts a switch
when its destination is full.

Pokemon Center link receptionists offer a choice of multiplayer or offline
Wonder Trade. Multiplayer retains the usual Cable Club requirements.
Received Pokemon match the offered Pokemon's level. Level evolutions use
their normal evolution thresholds; item and trade evolutions use level 40,
as do move-based evolutions. Earlier stages leave the pool when their next
evolution becomes available.
Below level 40, Articuno, Moltres, Zapdos, Mew, Mewtwo, and Latios each have
a 1% chance per trade; at level 40 and above they join the normal species pool.
Wonder Trade randomly chooses an OT name from `WonderTradeOTNames` in
`engine/events/wonder_trade.asm`, with a random trainer ID. Regular NPC trades
still use TRAINER as their OT name.
OT names use `WONDER_TRADE_OT_NAME_LENGTH`-byte records, including the `@`
terminator; keep each record padded to that width. The runtime expands them
to the normal party-name width.
One Wonder Trade is available after receiving the Pokedex and after each Gym
Leader or Champion victory, including repeat League wins. The Pokedex is
required even if a victory would otherwise unlock a trade. Completing a trade
uses the opportunity; cancelling does not. Unused opportunities do not accumulate.
Wonder Trades replace the offered Pokemon, consume the opportunity, and save
before the animation reveals the result, regardless of the Auto Save option.
This limit is saved, and the receptionist only says to check back later
while Wonder Trade is unavailable.

The Town Map uses the D-pad to move the cursor freely, one map tile at a time.
The header names the town, landmark, or route under the cursor and is blank
over unnamed terrain. The player marker stays at the current location.
A or B closes the map. Fly and Pokedex habitat maps retain their own controls.

After Oak asks you to choose a starter, interact with his lab PC to access
a secret starter cheat. Answer Yes to hear the PC power-on sound and choose
Mew, Mewtwo, Articuno, Zapdos, or Moltres at level 5. No or B cancels without
choosing a starter. Selecting any opens its Pokedex preview and a Yes/No confirmation,
just like the starter Poke Balls. Declining leaves your starter unchosen.
Before the cheat question, "<PLAYER> discovered a Secret!" plays with the
found-item jingle. The discovery, cheat introduction and Yes/No prompt appear
only once per lab visit, like
tutor introductions. Reopening the PC after declining or cancelling goes
straight to the secret starter menu. Each time, the PC sound plays first, then
a bottom dialogue box says "Choose your secret starter!" beneath the menu.
The bottom box is not drawn during the PC sound.
Overworld sprites are hidden while the secret starter menu is drawn.
The rival protests, gets Oak's permission, and uses the unoccupied PC space
to choose Mew if you chose Mewtwo, or Mewtwo for any other secret starter.
His receipt message appears at the PC,
before he returns to his original spot.
He keeps that starter in later battles; his other teammates follow the
Charmander team lineup. Each encounter has separate, editable Mew and Mewtwo
parties in `data/trainers/parties.asm`, under `Rival1MewData`/`Rival1MewtwoData`,
`Rival2MewData`/`Rival2MewtwoData`, and `Rival3MewData`/`Rival3MewtwoData`.
The PC shows its usual email before Oak's invitation
and after you choose a starter.
After choosing a secret starter, the remaining lab Poke Balls say their
Pokemon are for other trainers. Normal starters retain the original message.

Trainer parties use `def_trainer`, `tr_mon`, and `end_trainer`. Each `tr_mon`
has a level and species and may be followed by optional customization macros:

```
	tr_mon 50, PIKACHU
		tr_moves THUNDERBOLT, QUICK_ATTACK
		tr_dvs 15, 15, 15, 15
		tr_stat_exp 0, 0, 0, 0, 2560, 0
```

`tr_moves` replaces the full moveset; `tr_move slot, MOVE` replaces one
1-based slot while retaining the other level-up moves. Without either, the
normal level-up moves are used. When using `tr_move`, do not leave an empty
slot before a move: trainer AI treats the first empty slot as the end of the
moveset. Use `tr_moves` to define a contiguous moveset instead.
DVs are Attack, Defense, Speed, and Special (0-15). Special is used for both
Special Attack and Special Defense; HP is derived from the four DVs. Stat
experience is HP, Attack, Defense, Speed, Special Attack, and Special Defense
(0-65535). Unspecified DVs and stat experience retain the original trainer
defaults. These macros do not add trainer Pokemon nicknames.

Pokedex entry data is drawn before its cry plays. Cry playback does not block
input and plays at every text speed. Pokemon status screens also play their
cries without blocking input at every text speed. PC deposit and withdrawal
update the lists without waiting for cries to finish. PC deposit, withdrawal,
and release cries play at every text speed; release still waits for its cry.
Nonblocking cries replace any previous cry so rapid switching keeps the
correct sound and pitch. Starter previews restore all temporary owned flags.
Returning from PC status screens restores tiles and palette attributes while
hidden before revealing the PC lists.

The Pokemon status screen displays Attack, Defense, Sp.Atk, Sp.Def, and Speed
in the right-hand panel, with types and trainer details on the left without
a vertical divider.
STATUS/OK is omitted; ailments and fainting appear beside the level.
SELECT toggles a view with Stat EXP bonuses on the left and DVs on the right,
including HP; Special Attack and Special Defence share the same DV. Bonuses
are prefixed with "+" and show extra stat points at the Pokemon's current level
compared with zero Stat EXP, including rounding and the stat cap. This view
does not change the Pokemon's stored stats or training. The panel's top border
shows STATS initially and STAT EXP/DVS in the alternate view.
RIGHT (or A) opens the moves page; LEFT returns to stats from the moves page.
Returning with LEFT redraws the page without fading or replaying the cry.
The Pokedex shows compact four-tile type badges below the name, with base
stats in two columns and the six-stat total beside the Base Stats heading.
On the data screen, SELECT swaps between the front and back sprites; A or B
still closes the screen.
Pokemon base data stores HP, Attack, Defense, Speed, Special Attack, and
Special Defence, in that order. All six base stats use current main-series
(Gen IX) values, including Hisuian values for Hisuian Zorua and Zoroark.
Special damage selects the attacker's Special Attack and defender's Special
Defence. Light Screen doubles Special Defence; critical hits select the
corresponding unmodified stats.
Status, stat-experience, Pokedex, and level-up/Rare Candy panels show both stats.
Growth raises Special Attack, Amnesia sharply raises Special Defence, and
Psychic, Energy Ball, and Flash Cannon can lower Special Defence. Moonblast
and Mystical Fire can lower Special Attack. Existing side-effect chances
are unchanged. Transform and Haze include both stats.
`BULK_UP_EFFECT` raises the user's Attack and Defense by one stage;
`CALM_MIND_EFFECT` does the same for Special Attack and Special Defence.
`DRAGON_DANCE_EFFECT` raises the user's Attack and Speed by one stage.
`NASTY_PLOT_EFFECT` raises the user's Special Attack by two stages, matching
`ATTACK_UP2_EFFECT` for Attack.
`ALL_STATSUP_20P_EFFECT` is for damaging moves: after a hit, including a KO,
one 20% roll raises the user's Attack, Defense, Speed, Special Attack, and
Special Defence by one stage each. It shows one message: "ALL STATS" when all
five rise, the stat name when only one rises, or "STATS" for other partial
boosts. Fully capped stats are skipped silently.
Paired boosts show one message naming only the stats that rose (both names when
both rise), and only show "Nothing happened!" when neither can rise.
Rejected boosts leave the original stage unchanged, including two-stage boosts
when the calculated stat is already capped at 999.
The Volcano Badge still boosts only Special Attack. Calcium and X Special
affect Special Attack; Zinc and X Sp. Def are not added.

Sand Tomb, Wrap, and Fire Spin deal their usual initial damage, then trap the target
for 4-5 end-of-turn damage ticks, including the application turn. Each tick deals
1/8 of the target's maximum HP (minimum 1), independently of Toxic, and replays
the trapping move's animation with its own type palette when battle animations
are enabled.
Both Pokemon can choose and use moves normally. Trapping blocks voluntary
switching, ordinary running, and Teleport; link-battle forfeiting is unchanged.
Hits blocked by Substitute (even if it breaks), misses, and immunities do not
apply trapping. Repeated hits do not refresh an existing trap.
Trapping ends after its last damage tick or when either Pokemon leaves or faints.
Poke Dolls and forced escape moves retain their existing behavior.

Normal battle palette redraws, including returns from the Bag, use the EXP
palette rather than the last attack's type. Move previews still use type colors.
Entering and leaving FIGHT commits the shared EXP/type palette in the same
VBlank as the corresponding row's tiles, preventing either display from
briefly using the other's colors.
Move-preview tile transfers remain disabled until the palette is queued.
Changing the move cursor also commits the type icon's graphics and palette
together, so the new type never briefly inherits the previous type's colors.
The trainer switch prompt shows the incoming Pokemon's animated icon, name and
type icons. If the species has not been seen before, the icon is replaced by
the unknown icon and its types are hidden. At Fast text speed, it skips the
introductory announcement and goes straight to the switch question.
START in the normal battle command menu opens battle info; B returns without
taking a turn. The opponent is above the player, with animated species icons,
current levels/types/statuses, and party balls in trainer battles only.
Party balls use the red/orange `PAL_REDMON` palette in both panels.
Attack, Defense, Speed, Special Attack, Special Defence, Accuracy, and Evasion
show their live stages: +0 normally, red for decreases, blue for increases.
Crit shows +2 while Focus Energy is active and +0 otherwise; move-specific
high-crit bonuses are not shown. Critical hits use Gen 7 stages: high-crit moves
+1, Focus Energy +2; stage 0/1/2/3+ is 1/24, 1/8, 1/2, and guaranteed.
Safari battles and the old-man tutorial
do not open this screen.
Accuracy/evasion scaling and battle stat recalculation use the banked stat-ratio
lookup shared with stat-changing effects. At neutral accuracy and evasion,
100%-accuracy moves do not make a random accuracy roll.
X items raise their stat by two stages. X Accuracy uses the normal Accuracy
stage rather than Gen 1's hidden always-hit flag. X-item animations play even
if the last selected move dealt damage.

Vitamins add 2,560 stat experience and can be used while the relevant stat
is below 56,320, allowing 22 vitamins from zero. The final vitamin can bring
the total above that threshold.
Save files and link partners from before the split are incompatible because
Pokemon records and PC box layouts have changed. Start a new save; do not
reuse old saves or save states. PC boxes now hold 18 Pokemon.

Red's front picture uses extra palettes on the pants tiles in character
selection, Oak's intro and name entry, the Trainer Card, Hall of Fame, and
link battles (`PAL_CELADON` on the Trainer Card, `PAL_POLIWRATH` elsewhere).
The rest of the picture keeps its normal palette. Accents are
defined in `TrainerPicPaletteRects` in `color/color.asm`, using the same
rectangle format as `PokemonPicPaletteRects`. The Trainer Card entries use
tile indices rather than screen positions because its palettes are tile-based.
Other trainer entries share picture-relative rectangles; `SetPal_PlayerFrontPic`
selects the screen origin and normalizes their context to `TRAINER_PIC_INTRO`.
The Hall of Fame clears these palette assignments while faded out before
the credits begin.
Hilda's front picture uses `PAL_YOUNGSTER` on the selected torso/arm and
shorts tiles in character selection, the intro/name entry, Hall of Fame,
and the visible portion of her Trainer Card picture. Link opponents still
use Red's picture and accents.
Gold's front picture uses `PAL_JOLTEON` on the three selected cap tiles
in character selection, the intro/name entry, Hall of Fame, and Trainer Card.
Lyra's front picture uses `PAL_LASS` on the selected clothing tiles in those
same screens.
Rosa's front picture uses `PAL_PSYDUCK` on the selected shorts tiles in those
same screens.
Brendan's front picture uses `PAL_YOUNGSTER` on the selected upper-body and
shoe tiles in those same screens.

Debug new games currently leave the Pokédex incomplete, apart from the granted
party. Pokédex ratings ignore unused padding bits, including those left in
older debug saves, so the Hall of Fame rating stays within its text table.

LevelUp and TM/HM learnsets show move names only for Pokemon registered as
owned in the Pokedex. Seen-but-unowned Pokemon show dashed move names and
`----` in place of TM/HM labels; learn levels remain visible. Start opens the
selected move's Movedex entry only for owned Pokemon.
All three Learnset pages display the Pokemon's menu icon to the left of its
species name, alternating its two animation frames every 10 V-blanks.
Animation pauses in Movedex and stops when leaving the Learnset menu.
On Game Boy Color, the icon uses its species palette from
`MonsterPalettes`; the rest of the menu uses `PAL_VIRIDIAN` for LevelUp,
`PAL_LAVENDER` for TM/HM, and `PAL_INDIGO` for Evolution.
Opening Movedex clears the icon's palette assignments; returning restores them
and the current tab's palette.
Movedex displays the move's type using the eight-tile type icon. On Game Boy
Color, the menu uses `PAL_TOWNMAP` and the type and category icons use their
respective palettes.
The Movedex UI graphics support four grayscale shades.
Returning to the status screen clears sprites and reloads the font and textbox
tiles reused by the Learnset menu.
The same species palettes color menu icons in the party list, nickname/Name
Rater screen, Bill's PC lists, and the link-trade animation. Each visible
Pokemon has its own palette, including both animation frames; scrolling,
swapping party positions, and returning from other screens restore the colors.
Leaving Bill's PC restores the overworld sprite palettes and clears the icon
assignments. Town/Fly maps also reload their normal sprite palettes on entry.
Party redraws keep the species sprite palettes loaded, and party/PC icons are
placed with their correct palette attributes immediately to avoid color flicker.
Bill's PC rebuilds its lists off-screen after deposits and withdrawals without
blanking the menu. Only party icons hide briefly while their graphics and
palettes reload; they reappear together once the new colors are ready.
Entering Bill's PC or returning from Change Box clears the previous screen
before loading the list graphics and icons.
Fainted party Pokemon (HP = 0) use `PAL_BLACK` for their icons in party and
Bill's PC lists. Reviving them restores their species colors on the next redraw.
Non-fainted party/PC icons use `PAL_PURPLEMON` when poisoned, `PAL_PSYDUCK`
when paralyzed, `PAL_CHARMANDER` when burned, and `PAL_EXP` when frozen.
Curing the status restores the species palette; sleep keeps the species colors.
TM/HM and move-tutor selection menus instead color party icons by the move:
normal species colors for eligible Pokemon and Pokemon that already know it,
and `PAL_BLACK` for incompatible Pokemon. These colors override
HP/status colors only in move-teaching menus; the ABLE/NOT ABLE labels and
existing selected-icon animation are unchanged.

Pokémon Red/Blue overhauled with full GBC support. Made by FroggestSpirit, Drenn, and dannye. Also check out the crysaudio branch.

Connected town/route crossings skip the two-frame palette-settling delay used
when restoring the overworld from menus. Map loading and palette updates still
run normally; doors, stairs, and menu transitions keep their existing timing.
Split-map sprite lookup stays within the loaded sprite set, avoiding a long scan
for offscreen NPCs belonging to the other half of routes such as Route 12.

The Options Menu contains text speed, Auto Save, battle animation, battle style,
nicknames, and Auto Run.
**AUTO RUN** defaults to **No**. **Yes** makes running the default and holding B
slows movement, including when cycling or surfing. Scripted movement is unchanged.
**AUTO SAVE** defaults to **Off**. **On** silently replaces the current save after
entering a different map, including connected routes, once movement and scripts
have settled. Forced movement and NPC escorts defer the save until they finish,
including Oak's escort into the lab. The initial map load and same-map reloads
do not trigger a save.
Full saves copy each data region once and calculate the checksum once to reduce
the Auto Save hitch. Saving remains synchronous; it does not run in the background.
Move, item, Pokemon, and trainer class names use mixed case. Standard species
names from older saves are displayed in mixed case without rewriting saved
nicknames; custom nicknames and player-entered trainer names retain their spelling.
Press A on a setting for a normal scrolling dialogue description; press A or B
to advance or dismiss it. Closing the dialogue restores the same row.
Press Down to reach **Done**, then press A. B or START also closes the menu.

With **TEXT SPEED** set to **Fast**, walking into a Cut tree or water
automatically uses Cut or Surf, and pushing a boulder automatically activates
Strength. The required badge and either a party Pokemon knowing the move or
the corresponding HM in the bag are required. Automatic attempts are silent,
including where Surf is forbidden.
At other text speeds, use the party menu or the A-button Smart HM shortcuts.
The A-button Cut and Surf shortcuts ask for YES/NO confirmation at Medium
and Slow text speeds; Fast skips these prompts.
Strength already activated on the current map remains active at any text speed.
Smart Cut, Surf, and Strength first search the party for the move, then check
the TM/HM pocket for the corresponding HM if no party Pokemon knows it.
Badges, location restrictions, and confirmation/text-speed behavior still
apply. The inventory fallback uses the player as the user and Seel for Surf.

In the bag, HMs offer **Learn/Use** instead of **Use/Toss**. **Learn** teaches
the move as before; **Use** performs Cut, Fly, Surf, Strength, or Flash without
requiring a party Pokemon to know it. Badge and location restrictions still
apply. HM Fly and Surf use the default Pidgey and Seel overworld sprites.
HM Use displays its message in place of the item description, then restores
the overworld and performs the move. Failed attempts and canceled Fly
selections reopen the bag.
HM Cut restores the overworld only once before its animation and does not
fade or reload the pre-cut screen after removing the tree.
The fresh map tilemap is transferred before revealing it, hiding the saved
Start menu during HM-use transitions.
HM Surf, Strength, and Flash also reuse the restored overworld instead of
fading out and reloading it again after the move.
HM Fly restores the overworld graphics and palettes after destination selection.
Failed HM attempts redraw the description in place without fading the bag.
TMs offer **Learn/Toss**; teaching and tossing work as before.

The Options Menu includes **POKEMON NICKNAMES**, which defaults to **Show**.
Use Left/Right to switch it to **Hide** to display species names instead; saved
nicknames are preserved and reappear when the option is switched back to **Show**.
**Hide** also skips nickname prompts for newly received or caught Pokemon, using
their species names instead. The Name Rater remains available for renaming.

The Name Rater in Lavender Town also handles move relearning and deletion.
After his introduction, choose **Rename**, **Relearn**, **Unlearn**, or **See ya!**.
Rename opens the naming screen immediately after selecting a Pokemon, without
rating dialogue or a confirmation prompt.
Relearn and Unlearn open their move lists directly after Pokemon selection.
Their move boxes sit one tile higher, above the unchanged move-description panel.
Like move tutors, his introduction plays only once per map visit; changing maps
resets it, but reloading the same map does not.
The separate Move Relearner and Move Deleter NPCs have been removed.
Relearn lists unknown Lv0 moves first, then evolution moves regardless of level,
then Lv1+ moves up to the Pokemon's current level, without duplicate entries.
The Learnsets LevelUp page uses the same Lv0, evolution, then Lv1+ ordering,
but retains duplicates and shows the full level-up learnset.

Both fossil labs revive Dome Fossils, Helix Fossils, Old Amber, Jaw Fossils
(Tyrunt), and Sail Fossils (Amaura) immediately. Revived Pokemon are level 45
at Cinnabar and level 25 at Route 10. If the party and current PC box are full,
the lab keeps the pending Pokemon; speak to either lab again after making room
to collect it without handing over another fossil. Both labs share one pending
revival.
Like move tutors, each fossil scientist gives their introduction only once
per map visit; changing maps resets it, but reloading the same map does not.

In ordinary wild battles, **SELECT** on the **FIGHT / ITEM / PKMN / RUN** menu
throws the first Poke Ball, Great Ball, Ultra Ball, or Master Ball in Items-pocket
order. **LEFT** while **ITEM** is highlighted cycles through available balls in
that order, wrapping around. Cycling is disabled on all other menu entries.
A left arrow beside the ball appears while ITEM is highlighted if at least two
different ball types are available.
The choice is remembered for the rest of the battle, including submenu returns;
if that ball runs out, the first available ball is selected instead.
The lower-left panel shows a SELECT graphic beside the ball's icon and
two-digit quantity (preceded by **×**). It stays blank when no balls are available
and disappears while using a submenu. Trainer battles, link battles, Safari battles,
and the old man's tutorial do not have this shortcut. Normal capture restrictions
still apply.
Each ball icon has its own palette; the SELECT graphic and quantity retain their
usual colors.

The Mart's Buy screen uses a white background and a borderless item/price list.
A top-left **Bag ×##** box tracks the highlighted item's owned quantity and
clears its text on CANCEL while keeping its border. The purchase quantity box shows only quantity and total price;
the Sell screen retains its existing layout. Item descriptions update as the Buy
cursor moves, with **Exit?** displayed when CANCEL is highlighted.
Live preview updates are scoped to item-list input, so other menus such as
the Pokédex cannot inherit the Buy/Bag overlays from a previous list.
TMs also show their move names directly below their list entries.
The secondary TM/HM move-name lines in Buy and both Bags use the normal text
colors, without a separate palette. Buy confirmation text and its YES/NO box
preserve the item-icon colors, resetting only the description's palettes.
Switching away from TM/HMs restores the description's original text colors,
including on cavern maps with tile-based palettes.
Pocket changes keep the Bag visible without a white-screen transition while
graphics, descriptions, and palette attributes are rebuilt. Only the description
contents briefly clear before their tiles and palettes are reused, preventing the
outgoing TM stats from changing colors. The selected-item icon stays visible.
Loading a map, starting a battle, or opening the Player PC resets the Bag to
the first item in the Items pocket, with no scroll offset.
Returning from Buy to BUY/SELL/QUIT hides the screen until the shop's tiles
and palette attributes are both restored, preventing colored blocks on the map.
Initial Buy entry also hides the shop before loading item/TM palettes; quantity
and confirmation returns keep their existing flash-free redraw.
Returning from the purchase quantity menu redraws without a blank-screen flash.
TM/HM descriptions in Buy, Sell, and Bag use a single stats row with a complete
TypeIcon4Tile badge, category, power, accuracy, and PP. Category icons use their
corresponding colors; the PP icon extends into the right border.
The move/type labels and separate stats box are omitted.
The existing Movedex description appears beneath the stats, using single-spaced
text to fit up to three lines without changing the description wording.
The Buy screen shows the highlighted item's 24x24 graphic to the left of the
list, clearing it on CANCEL or when no matching graphic exists. For TM/HM
entries, this is replaced by the current party's icons in a two-column,
three-row grid, ordered left-to-right. Normal species colors mean the Pokemon
can learn the highlighted move or already knows it; `PAL_BLACK` means it cannot.
Compatibility updates as the cursor moves; the
icons remain visible during quantity selection and purchase confirmation.
Eligible icons animate between their two party-icon frames every 10 frames;
incompatible and already-known icons stay still.
Bag and Sell icons are unchanged. The
Buy list starts one tile farther right to leave space between the icon and cursor.
The indexed
mapping is in `data/items/icons.asm` and uses only graphics from `gfx/items`.
Vitamins share `vitamin.png`, X items share `battle_item.png`, and all TMs/HMs
share `tm_hm.png`. Link Cable, EXP.ALL, and SILPH SCOPE use the linking cord,
EXP Share, and Silph Scope graphics respectively. Super/Hyper Potions share the
Potion icon, Full Restore shares Max Potion, all Ether/Elixer variants share
Ether, and all Repels share Repel. Dawn Stone uses the Shiny Stone graphic.
Other missing item variants are not substituted.
Gold Teeth, Oak's Parcel, Poke Flute, Jaw Fossil, and Sail Fossil use their
matching graphics.
Each matched Buy icon uses an existing palette (for example, red Poke
Balls, purple Potions, green Leaf Stones, and gold Nuggets). Icon palette
assignments are in `ItemIconPalettes` alongside the graphic pointers; no palette
definitions are added or changed. The original menu palettes are restored when
leaving the panel.
TM/HM discs use their move's type-icon palette rather than a fixed disc color.
The four-tile badges come from `gfx/battle/types4tile.png`; the existing
eight-tile graphics and their loaders are named TypeIcon8Tile and remain in use
on the other type-icon screens.
The four-tile sheet is used without modifying its source colors; existing type
palettes color both the badges and TM/HM discs.
Leaving Buy replaces the displayed screen before restoring the borrowed icon
graphics and palettes, so the outgoing icon and TM stats do not glitch or recolor.
The live Buy preview is reused by the quantity menu rather than redrawn on
selection.
The overworld and in-battle Bags use the same white, borderless item-list
template with live descriptions and selected-item icons. The pocket heading
and arrows remain at the top; list quantities replace Buy's prices. CANCEL
clears the icon and shows `Exit?`. Sell, PC lists, and the scripted Old Man
tutorial retain their original layouts.
The 40x32 pocket graphic from `gfx/pack` appears below the selected-item icon,
uses `PAL_PIKACHU`, and changes with the Items, Key Items, or TM/HM pocket.
It remains visible on CANCEL and in empty pockets in both player Bags.
START opens a sort menu in either Bag: Items can be sorted by type or name,
Key Items by usability or name, and TM/HMs by number, move name, or power.
Press B to cancel; Items and Key Items also have a Cancel option.
Type sorting groups related items in a practical order; power sorting puts
status and non-fixed-power moves last. Sorting rearranges the saved pocket
entries without combining stacks, and newly acquired items are not auto-sorted.
SELECT still rearranges entries manually; opening the sort menu cancels an
in-progress manual swap.
The registered key item displays the two-tile SELECT icon beside its name in
the Bag; assigning another item moves the marker to that item.
EXP ALL displays the ON or OFF badge from `gfx/gs/on_off.png` beside its name,
reflecting its current USE toggle.
Receiving EXP ALL, depositing it in the PC, or withdrawing it leaves it OFF.
Talking to the aide again does not change the selected state.
Battle Bag transitions hide the outgoing screen before borrowing or restoring
HP-bar tiles for the item and SELECT icons.
The two player-picture tiles shared with the item icon are saved and restored
verbatim, preserving the current battle appearance.
Failed battle Bag item uses return to the Bag rather than the quick-ball
shortcut's battle-menu destination.
Overworld Bag entry and exit use a white transition while the tilemap and
palettes change, preventing the map or Bag from appearing in the other's colors.
The full-screen Bag keeps its normal colors in unlit caves; closing it restores
the cave's darkness without requiring or activating FLASH.
Using FLASH on either floor of Rock Tunnel permanently lights both floors for
that save, including after leaving and re-entering the tunnel.
Bag exit waits for all three screen thirds to receive their restored palette
attributes before revealing the overworld, including exits from the TM pocket.
Choosing TOSS keeps the icon and description visible throughout quantity
selection; preview cleanup is reserved for items that open another screen or
return to the overworld. Confirmation text can replace the description normally.
Rejected field-item uses, such as trying to ride the Bicycle indoors, retain
the icon; cleanup waits until the item actually switches to the overworld.
Screen-changing uses hide the entire Bag together before clearing its preview
and restoring borrowed graphics and palettes.
Returning from an item's party menu rebuilds the Bag directly, without restoring
an intermediate overworld screen or repeating the Bag-entry transition.

The learn-move menu starts on the new move in its own box above the four known
moves. Up/Down browses all five moves, updating a shared TM/HM-style stats and
description panel. A on the new move displays the forget prompt; A on a known
move selects it for replacement. HMs remain protected, and B cancels learning.
The Move Reminder and Move Deleter also show the shared TM/HM-style stats and
description panel while browsing their move lists. CANCEL clears the move info
and shows `Exit?`.
Move-list previews retain their palettes while scrolling and use the house's
unused palette slots, keeping the surrounding map colors unchanged.
The Move Reminder's lessons are free, with no money requirement or deduction.
Declining to replace a move or canceling the forget-move screen returns to the
Reminder's move list for the same Pokemon. Canceling that list still ends the visit.
Ether, Max Ether, and PP Max use a dedicated move selector with each move's
current PP / maximum PP on the row beneath its name, including PP Max bonuses.
Current PP is red at 0 or 1 and yellow at or below half the maximum (rounded up),
matching the battle move preview and status-screen move page; higher values and
maximum PP keep their usual colors. PP text colors are restored when either move
selector closes or the status screen returns to the stats page.
Status-page switches briefly white out while tiles and palettes update, preventing
type-icon and PP colors from appearing on the outgoing page.
Elixir and Max Elixir continue to restore all moves without a move selector.

Original README follows...

# Pokémon Red and Blue [![Build Status][ci-badge]][ci]

This is a disassembly of Pokémon Red and Blue.

It builds the following ROMs:

- Pokemon Red (UE) [S][!].gb `sha1: ea9bcae617fdf159b045185467ae58b2e4a48b9a`
- Pokemon Blue (UE) [S][!].gb `sha1: d7037c83e1ae5b39bde3c30787637ba1d4c48ce2`
- BLUEMONS.GB (debug build) `sha1: 5b1456177671b79b263c614ea0e7cc9ac542e9c4`
- dmgapae0.e69.patch `sha1: 0fb5f743696adfe1dbb2e062111f08f9bc5a293a`
- dmgapee0.e68.patch `sha1: ed4be94dc29c64271942c87f2157bca9ca1019c7`

To set up the repository, see [**INSTALL.md**](INSTALL.md).


## See also

- [**Wiki**][wiki] (includes [tutorials][tutorials])
- [**Symbols**][symbols]
- [**Tools**][tools]

You can find us on [Discord (pret, #pokered)](https://discord.gg/d5dubZ3).

For other pret projects, see [pret.github.io](https://pret.github.io/).

[wiki]: https://github.com/pret/pokered/wiki
[tutorials]: https://github.com/pret/pokered/wiki/Tutorials
[symbols]: https://github.com/pret/pokered/tree/symbols
[tools]: https://github.com/pret/gb-asm-tools
[ci]: https://github.com/pret/pokered/actions
[ci-badge]: https://github.com/pret/pokered/actions/workflows/main.yml/badge.svg

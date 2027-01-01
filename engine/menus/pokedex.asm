ShowPokedexMenu:
	call GBPalWhiteOut
	call ClearScreen
	call UpdateSprites
	ld a, [wListScrollOffset]
	push af
	ldh a, [hTileAnimations]
	push af
	xor a
	ldh [hTileAnimations], a
	ld [wCurrentMenuItem], a
	ld [wListScrollOffset], a
	ld [wLastMenuItem], a
	inc a
	ld [wPokedexNum], a
	ldh [hJoy7], a
	; Save borrowed tiles once; subscreens do not use the pocket graphic.
	farcall DrawBagPocketIcon
.setUpGraphics
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	call LoadPokedexFramePalette
	callfar LoadPokedexTilePatterns
	; Subscreens can overwrite the frame while the original tiles remain saved.
	ld de, BagFrameGraphics
	ld hl, vChars2 tile BAG_FRAME_TILE
	lb bc, BANK(BagFrameGraphics), BAG_FRAME_TILES
	call CopyVideoData
.doPokemonListMenu
	ld hl, wTopMenuItemY
	ld a, 4
	ld [hli], a ; top menu item Y
	ld a, 1
	ld [hli], a ; top menu item X
	ld [wMenuWatchMovingOutOfBounds], a
	inc hl
	inc hl
	ld a, 6
	ld [hli], a ; max menu item ID
	ld [hl], PAD_LEFT | PAD_RIGHT | PAD_B | PAD_A
	call HandlePokedexListMenu
	jr c, .goToSideMenu ; if the player chose a pokemon from the list
.exitPokedex
	xor a
	ld [wMenuWatchMovingOutOfBounds], a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ldh [hJoy7], a
	ld [wUnusedOverrideSimulatedJoypadStatesIndex], a
	ld [wOverrideSimulatedJoypadStatesMask], a
	pop af
	ldh [hTileAnimations], a
	pop af
	ld [wListScrollOffset], a
	call GBPalWhiteOutWithDelay3
	farcall RestoreBagPocketTiles
	call RunDefaultPaletteCommand
	jp ReloadMapData
.goToSideMenu
	call HandlePokedexSideMenu
	dec b
	jr z, .exitPokedex ; if the player chose Quit
	dec b
	jr z, .doPokemonListMenu ; if pokemon not seen or player pressed B button
	jp .setUpGraphics ; if pokemon data or area was shown

; handles the menu on the lower right in the pokedex screen
; OUTPUT:
; b = reason for exiting menu
; 00: showed pokemon data or area
; 01: the player chose Quit
; 02: the pokemon has not been seen yet or the player pressed the B button
HandlePokedexSideMenu:
	call PlaceUnfilledArrowMenuCursor
	ld a, [wCurrentMenuItem]
	push af
	ld b, a
	ld a, [wLastMenuItem]
	push af
	ld a, [wListScrollOffset]
	push af
	add b
	inc a
	ld [wPokedexNum], a
	ld a, [wPokedexNum]
	push af
	ld a, [wDexMaxSeenMon]
	push af ; this doesn't need to be preserved
	ld hl, wPokedexSeen
	call IsPokemonBitSet
	ld b, 2
	jr z, .exitSideMenu
	call PokedexToIndex
	ld hl, wTopMenuItemY
	ld a, 9
	ld [hli], a ; top menu item Y
	ld a, 15
	ld [hli], a ; top menu item X
	xor a
	ld [hli], a ; current menu item ID
	inc hl
	ld a, 3
	ld [hli], a ; max menu item ID
	;ld a, PAD_A | PAD_B
	ld [hli], a ; menu watched keys (A button and B button)
	xor a
	ld [hli], a ; old menu item ID
	ld [wMenuWatchMovingOutOfBounds], a
.handleMenuInput
	call HandleMenuInput
	bit B_PAD_B, a
	ld b, 2
	jr nz, .buttonBPressed
	ld a, [wCurrentMenuItem]
	and a
	jr z, .choseData
	dec a
	jr z, .choseEvo
	dec a
	jr z, .choseArea
.choseQuit
	ld b, 1
.exitSideMenu
	pop af
	ld [wDexMaxSeenMon], a
	pop af
	ld [wPokedexNum], a
	pop af
	ld [wListScrollOffset], a
	pop af
	ld [wLastMenuItem], a
	pop af
	ld [wCurrentMenuItem], a
	push bc
	hlcoord 1, 4
	ld de, 20
	lb bc, " ", 13
	call DrawTileLine ; cover up the menu cursor in the pokemon list
	pop bc
	ret

.buttonBPressed
	push bc
	hlcoord 15, 9
	ld de, 20
	lb bc, " ", 7
	call DrawTileLine ; cover up the menu cursor in the side menu
	pop bc
	jr .exitSideMenu

.choseData
	call ShowPokedexDataInternal
	ld b, 0
	jr .exitSideMenu

; play pokemon cry
.choseEvo
	push bc
	ld a, SFX_PRESS_AB
	call PlaySound
	call ShowMonLearnsetMenu;ShowPokedexMoves
	pop bc
	call ClearScreen
	jr .exitSideMenu

.choseArea
	predef LoadTownMap_Nest ; display pokemon areas
	ld b, 0
	jr .exitSideMenu

; handles the list of pokemon on the left of the pokedex screen
; sets carry flag if player presses A, unsets carry flag if player presses B
HandlePokedexListMenu:
	xor a
	ldh [hAutoBGTransferEnabled], a
	call DrawPokedexMenuFrame
	call SetPokedexFramePaletteMap
	ld de, wPokedexSeen
	farcall CountDexMenuEntries
	ld de, wNumSetBits
	hlcoord 16, 3
	lb bc, 1, 3
	call PrintNumber ; print number of seen pokemon
	ld de, wPokedexOwned
	farcall CountDexMenuEntries
	ld de, wNumSetBits
	hlcoord 16, 6
	lb bc, 1, 3
	call PrintNumber ; print number of owned pokemon
	hlcoord 16, 2
	ld de, PokedexSeenText
	call PlaceString
	hlcoord 16, 5
	ld de, PokedexOwnText
	call PlaceString
	hlcoord 1, 1
	ld de, PokedexContentsText
	call PlaceString
	hlcoord 16, 9
	ld de, PokedexMenuItemsText
	call PlaceString
	call .findMaxSeenPokemon
	jr .loop

; find the highest pokedex number among the pokemon the player has seen
.findMaxSeenPokemon
	ld hl, wPokedexSeenEnd - 1
	ld b, ((wPokedexSeenEnd - wPokedexSeen) * 8) & $ff
	ld a, [hld]
IF NUM_POKEMON % 8
	and (1 << (NUM_POKEMON % 8)) - 1
ENDC
	jr .maxSeenPokemonByte
.maxSeenPokemonLoop
	ld a, [hld]
.maxSeenPokemonByte
	ld c, 8
.maxSeenPokemonInnerLoop
	sla a
	jr c, .storeMaxSeenPokemon
	dec b
	jr z, .storeMaxSeenPokemon
	dec c
	jr nz, .maxSeenPokemonInnerLoop
	jr .maxSeenPokemonLoop

.storeMaxSeenPokemon
	ld a, b
	ld [wDexMaxSeenMon], a
	ret

.loop
	xor a
	ldh [hAutoBGTransferEnabled], a
	hlcoord 4, 3
	lb bc, 14, 10
	call ClearScreenArea
	hlcoord 2, 4
	ld a, [wListScrollOffset]
	ld [wPokedexNum], a
	ld d, 7
	ld a, [wDexMaxSeenMon]
	and a
	jr nz, .hasSeenPokemon
	ld [wMaxMenuItem], a
	jp .finishedPokemonList
.hasSeenPokemon
	cp 7
	jr nc, .printPokemonLoop
	ld d, a
	dec a
	ld [wMaxMenuItem], a
; loop to print pokemon pokedex numbers and names
; if the player has owned the pokemon, it puts a pokeball beside the name
.printPokemonLoop
	ld a, [wPokedexNum]
	inc a
	ld [wPokedexNum], a
	push af
	push de
	push hl
	ld de, -SCREEN_WIDTH
	add hl, de
	ld de, wPokedexNum
	lb bc, LEADING_ZEROES | 1, 3
	call PrintNumber
	ld de, SCREEN_WIDTH
	add hl, de
	dec hl
	dec hl
	push hl
	ld hl, wPokedexOwned
	call IsPokemonBitSet
	pop hl
	ld a, " "
	jr z, .writeTile
	ld a, $72 ; pokeball tile
.writeTile
	ld [hl], a ; put a pokeball next to pokemon that the player has owned
	push hl
	ld hl, wPokedexSeen
	call IsPokemonBitSet
	jr nz, .getPokemonName ; if the player has seen the pokemon
	ld de, .dashedLine ; print a dashed line in place of the name if the player hasn't seen the pokemon
	jr .skipGettingName
.dashedLine ; for unseen pokemon in the list
	db "----------@"
.getPokemonName
	call PokedexToIndex
	call GetMonName
.skipGettingName
	pop hl
	inc hl
	call PlaceString
	pop hl
	ld bc, 2 * SCREEN_WIDTH
	add hl, bc
	pop de
	pop af
	ld [wPokedexNum], a
	dec d
	jr nz, .printPokemonLoop
.finishedPokemonList
	ld a, 01
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	call GBPalNormal
	call HandleMenuInput
	bit B_PAD_B, a
	jp nz, .buttonBPressed
.checkIfUpPressed
	bit B_PAD_UP, a
	jr z, .checkIfDownPressed
.upPressed ; scroll up one row
	ld a, [wListScrollOffset]
	and a
	jp z, .loop
	dec a
	ld [wListScrollOffset], a
	jp .loop
.checkIfDownPressed
	bit B_PAD_DOWN, a
	jr z, .checkIfRightPressed
.downPressed ; scroll down one row
	ld a, [wDexMaxSeenMon]
	cp 7
	jp c, .loop ; can't if the list is shorter than 7
	sub 7
	ld b, a
	ld a, [wListScrollOffset]
	cp b
	jp z, .loop
	inc a
	ld [wListScrollOffset], a
	jp .loop
.checkIfRightPressed
	bit B_PAD_RIGHT, a
	jr z, .checkIfLeftPressed
.rightPressed ; scroll down 7 rows
	ld a, [wDexMaxSeenMon]
	cp 7
	jp c, .loop ; can't if the list is shorter than 7
	sub 6
	ld b, a
	ld a, [wListScrollOffset]
	add 7
	ld [wListScrollOffset], a
	cp b
	jp c, .loop
	dec b
	ld a, b
	ld [wListScrollOffset], a
	jp .loop
.checkIfLeftPressed ; scroll up 7 rows
	bit B_PAD_LEFT, a
	jr z, .buttonAPressed
.leftPressed
	ld a, [wListScrollOffset]
	sub 7
	ld [wListScrollOffset], a
	jp nc, .loop
	xor a
	ld [wListScrollOffset], a
	jp .loop
.buttonAPressed
	scf
	ret
.buttonBPressed
	and a
	ret

DrawPokedexMenuFrame:
	; The two columns share a frame with dividers below the title and counts.
	hlcoord 0, 0
	ld de, 1
	lb bc, BAG_FRAME_TILE + 7, SCREEN_WIDTH
	call DrawTileLine
	ld a, BAG_FRAME_TILE + 19
	ldcoord_a 0, 0
	ld a, BAG_FRAME_TILE + 9
	ldcoord_a 14, 0

	hlcoord 0, 1
	ld de, SCREEN_WIDTH
	lb bc, BAG_FRAME_TILE + 16, 16
	call DrawTileLine
	hlcoord 14, 1
	lb bc, BAG_FRAME_TILE + 6, 16
	call DrawTileLine

	hlcoord 1, 2
	ld de, 1
	lb bc, BAG_FRAME_TILE, 13
	call DrawTileLine
	ld a, BAG_FRAME_TILE + 17
	ldcoord_a 0, 2
	ld a, BAG_FRAME_TILE + 14
	ldcoord_a 14, 2

	hlcoord 15, 7
	lb bc, BAG_FRAME_TILE, 5
	call DrawTileLine
	ld a, BAG_FRAME_TILE + 4
	ldcoord_a 14, 7

	hlcoord 0, 17
	lb bc, BAG_FRAME_TILE + 3, SCREEN_WIDTH
	call DrawTileLine
	ld a, BAG_FRAME_TILE + 12
	ldcoord_a 0, 17
	ld a, BAG_FRAME_TILE + 18
	ldcoord_a 14, 17
	ret

LoadPokedexFramePalette:
	ld d, PAL_CINNABAR
	ld e, 7
	farcall LoadSGBPalette
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	pop bc
	ld a, b
	ldh [rWBK], a
	ret

SetPokedexFramePaletteMap:
	; SET_PAL_GENERIC uses a positional map; color only borrowed frame tiles.
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	ld hl, wTileMap
	ld de, W2_TilesetPaletteMap
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
.loop
	ld a, [hli]
	sub BAG_FRAME_TILE
	cp BAG_FRAME_TILES
	jr nc, .next
	ld a, 7
	ld [de], a
.next
	inc de
	dec bc
	ld a, b
	or c
	jr nz, .loop
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	pop bc
	ld a, b
	ldh [rWBK], a
	ret

PokedexSeenText:
	db "Seen@"

PokedexOwnText:
	db "Own@"

PokedexContentsText:
	db "Contents@"

PokedexMenuItemsText:
	db   "Stat"
	next "Wiki"
	next "Area"
	next "Quit@"

; tests if a pokemon's bit is set in the seen or owned pokemon bit fields
; INPUT:
; [wPokedexNum] = pokedex number
; hl = address of bit field
IsPokemonBitSet:
	ld a, [wPokedexNum]
	dec a
	ld c, a
	ld b, FLAG_TEST
	predef FlagActionPredef
	ld a, c
	and a
	ret

; function to display pokedex data from outside the pokedex
ShowPokedexData:
	call GBPalWhiteOutWithDelay3
	call ClearScreen
	call UpdateSprites
	callfar LoadPokedexTilePatterns ; load pokedex tiles

; function to display pokedex data from inside the pokedex
ShowPokedexDataInternal:
	ld hl, wStatusFlags2
	set BIT_NO_AUDIO_FADE_OUT, [hl]
	ld a, $33 ; 3/7 volume
	ldh [rAUDVOL], a
	call GBPalWhiteOut ; zero all palettes
	call ClearScreen
	ld a, [wPokedexNum]
	ld [wCurPartySpecies], a
	push af
	ld b, SET_PAL_POKEDEX
	call RunPaletteCommand
	pop af
	ld [wPokedexNum], a
	ldh a, [hTileAnimations]
	push af
	xor a
	ldh [hTileAnimations], a

	hlcoord 0, 0
	ld de, 1
	lb bc, $64, SCREEN_WIDTH
	call DrawTileLine ; draw top border

	hlcoord 0, 17
	ld b, $6f
	call DrawTileLine ; draw bottom border

	hlcoord 0, 1
	ld de, 20
	lb bc, $66, $10
	call DrawTileLine ; draw left border

	hlcoord 19, 1
	ld b, $67
	call DrawTileLine ; draw right border

	ld a, $63 ; upper left corner tile
	ldcoord_a 0, 0
	ld a, $65 ; upper right corner tile
	ldcoord_a 19, 0
	ld a, $6c ; lower left corner tile
	ldcoord_a 0, 17
	ld a, $6e ; lower right corner tile
	ldcoord_a 19, 17

	hlcoord 9, 4
	ld de, HeightText
	call PlaceString
	hlcoord 9, 5
	ld de, WeightText
	call PlaceString

	call GetMonName
	hlcoord 9, 1
	call PlaceString

	ld hl, PokedexEntryPointers
	ld a, [wPokedexNum]
	dec a
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	ld a, [hli]
	ld e, a
	ld d, [hl] ; de = address of pokedex entry

	hlcoord 9, 3
	call PlaceString ; print species name

	ld h, b
	ld l, c
	push de
	ld a, [wPokedexNum]
	push af
	call IndexToPokedex

	hlcoord 2, 8
	ld a, "№"
	ld [hli], a
	ld a, "<DOT>"
	ld [hli], a
	ld de, wPokedexNum
	lb bc, LEADING_ZEROES | 1, 3
	call PrintNumber ; print pokedex number

	ld hl, wPokedexOwned
	call IsPokemonBitSet
	pop af
	ld [wPokedexNum], a
	ld a, [wCurPartySpecies]
	ld [wCurSpecies], a
	pop de

	push af
	push bc
	push de
	push hl

	; Assemble all labels before revealing the screen or transferring graphics.
	call GetMonHeader
	call DrawPokedexBaseStatsPanel
	call PrintDexTypeLabels
	call Delay3
	call GBPalNormal
	hlcoord 1, 1
	call LoadFlippedFrontSpriteByMonIndex ; draw pokemon picture
	pop hl
	pop de
	pop bc
	pop af

	push bc
	push de
	call PrintMonTypes
	pop de
	pop bc
	ld a, c
	and a
	jp z, .dataReady ; Only owned entries replace the question-mark values.
	inc de ; de = address of feet (height)
	hlcoord 12, 4
	lb bc, 1, 2
	call PrintNumber ; print feet (height)
	ld a, "′"
	ld [hl], a
	inc de
	inc de ; de = address of inches (height)
	hlcoord 15, 4
	lb bc, LEADING_ZEROES | 1, 2
	call PrintNumber ; print inches (height)
	ld a, "″"
	ld [hl], a
; now print the weight (note that weight is stored in tenths of pounds internally)
	inc de
	inc de
	inc de ; de = address of upper byte of weight
	push de
; put weight in big-endian order at hDexWeight
	ld hl, hDexWeight
	ld a, [hl] ; save existing value of [hDexWeight]
	push af
	ld a, [de] ; a = upper byte of weight
	ld [hli], a ; store upper byte of weight in [hDexWeight]
	ld a, [hl] ; save existing value of [hDexWeight + 1]
	push af
	dec de
	ld a, [de] ; a = lower byte of weight
	ld [hl], a ; store lower byte of weight in [hDexWeight + 1]
	ld de, hDexWeight
	hlcoord 11, 5
	lb bc, 2, 5 ; 2 bytes, 5 digits
	call PrintNumber ; print weight
	hlcoord 14, 5
	ldh a, [hDexWeight + 1]
	sub 10
	ldh a, [hDexWeight]
	sbc 0
	jr nc, .next
	ld [hl], "0" ; if the weight is less than 10, put a 0 before the decimal point
.next
	inc hl
	ld a, [hli]
	ld [hld], a ; make space for the decimal point by moving the last digit forward one tile
	ld [hl], "<DOT>" ; decimal point tile
	pop af
	ldh [hDexWeight + 1], a ; restore original value of [hDexWeight + 1]
	pop af
	ldh [hDexWeight], a ; restore original value of [hDexWeight]
	pop hl
	; Turned off description text. Uncomment to turn Pokedex descriptions back on ; inc hl ; hl = address of pokedex description text
	; Turned off description text. Uncomment to turn Pokedex descriptions back on ; bccoord 1, 11
	; Turned off description text. Uncomment to turn Pokedex descriptions back on ; ld a, %10
	ldh [hClearLetterPrintingDelayFlags], a
	; Turned off description text. Uncomment to turn Pokedex descriptions back on ; call TextCommandProcessor ; print pokedex description text
	;;;;;;;;;; PureRGBnote: ADDED: pokedex will display the pokemon's types and their base stats on a new third page.
	; CheckEvent EVENT_GOT_POKEDEX
	; jp z, .clearLetterPrintingFlags ; don't display this new third page if we're showing the starters before getting the pokedex.
	; ld hl, PromptText
	; call TextCommandProcessor
	; print mon base stats
	; Stat rows are consecutive; the offsets reorder the header's speed field.
	hlcoord 16, 9
	ld de, DexBaseStatOffsets
	ld b, NUM_STATS
.printBaseStat
	push bc
	push de
	push hl
	ld a, [de]
	ld hl, wMonHBaseStats
	ld b, 0
	ld c, a
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	push hl
	lb bc, 1, 3
	call PrintDexStatNumber
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop de
	inc de
	pop bc
	dec b
	jr nz, .printBaseStat
	; calculate the base stat total to print it
	ld hl, wMonHBaseStats
	ld de, 0
	ld b, NUM_STATS
.sumBaseStat
	ld a, [hli]
	add e
	ld e, a
	jr nc, .noSumCarry
	inc d
.noSumCarry
	dec b
	jr nz, .sumBaseStat
	ld a, d
	ld [wSum], a
	ld a, e
	ld [wSum+1], a
	ld de, wSum
	hlcoord 16, 16
	lb bc, 2, 3
	call PrintDexStatNumber
.clearLetterPrintingFlags
;;;;;;;;;;
	xor a
	ldh [hClearLetterPrintingDelayFlags], a
.dataReady
	call Delay3
	farcall PlayCryNoWait
	ld e, 0 ; showing the front sprite
.waitForButtonPress
	push de
	call JoypadLowSensitivity
	pop de
	ldh a, [hJoyPressed]
	bit B_PAD_SELECT, a
	jr z, .checkExit
	ld a, e
	xor 1
	ld e, a
	push de
	farcall TogglePokedexPic
	pop de
	jr .waitForButtonPress
.checkExit
	ldh a, [hJoy5]
	and PAD_A | PAD_B
	jr z, .waitForButtonPress
	pop af
	ldh [hTileAnimations], a
	call GBPalWhiteOut
	call ClearScreen
	call RunDefaultPaletteCommand
	call LoadTextBoxTilePatterns
	call GBPalNormal
	ld hl, wStatusFlags2
	res BIT_NO_AUDIO_FADE_OUT, [hl]
	ld a, $77 ; max volume
	ldh [rAUDVOL], a
	ret

PrintDexStatNumber:
	; PrintNumber skips leading spaces rather than overwriting the placeholders.
	push hl
	ld a, " "
	REPT 3
	ld [hli], a
	ENDR
	pop hl
	jp PrintNumber

DrawPokedexBaseStatsPanel:
	hlcoord 9, 7
	ld de, BaseStatsText
	call PlaceString
	ldh a, [hUILayoutFlags]
	push af
	set BIT_SINGLE_SPACED_LINES, a
	ldh [hUILayoutFlags], a
	hlcoord 11, 9
	ld de, DexStatsText
	call PlaceString
	pop af
	ldh [hUILayoutFlags], a
	hlcoord 10, 16
	ld de, DexTotalText
	jp PlaceString

PrintDexTypeLabels:
	hlcoord 1, 10
	ld de, DexType1Text
	call PlaceString
	ld a, [wMonHType1]
	ld b, a
	ld a, [wMonHType2]
	cp b
	ret z
	hlcoord 1, 13
	ld de, DexType2Text
	jp PlaceString

PrintMonTypes:
	hlcoord 2, 11
	ld a, [wMonHType1]
	ld c, $c9
	call PrintDexTypeIcon
	ld a, [wMonHType1]
	ld b, a
	ld a, [wMonHType2]
	cp b
	jr z, .done
	hlcoord 2, 14
	ld a, [wMonHType2]
	ld c, $d1
	call PrintDexTypeIcon
.done
	ret

; a = type ID, c = first icon tile ID, hl = tile-map destination
PrintDexTypeIcon:
	push hl
	push bc
	ld d, a
	ld e, c
	call LoadTypeIcon8TileAt
	pop bc
	pop hl
	ld b, 8
.tile
	ld a, c
	ld [hli], a
	inc c
	dec b
	jr nz, .tile
	ret

HeightText:
	db "HT  ?′??″@"

WeightText:
	db "WT   ???lb@"

; XXX does anything point to this?
PokeText:
	db "#@"

; draws a line of tiles
; INPUT:
; b = tile ID
; c = number of tile ID's to write
; de = amount to destination address after each tile (1 for horizontal, 20 for vertical)
; hl = destination address
DrawTileLine:
	push bc
	push de
.loop
	ld [hl], b
	add hl, de
	dec c
	jr nz, .loop
	pop de
	pop bc
	ret

INCLUDE "data/pokemon/dex_entries.asm"

PokedexToIndex:
	; converts the Pokédex number at [wPokedexNum] to an index
	push bc
	push hl
	ld a, [wPokedexNum]
	ld b, a
	ld c, 0
	ld hl, PokedexOrder

.loop ; go through the list until we find an entry with a matching dex number
	inc c
	ld a, [hli]
	cp b
	jr nz, .loop

	ld a, c
	ld [wPokedexNum], a
	pop hl
	pop bc
	ret

IndexToPokedex:
	; converts the index number at [wPokedexNum] to a Pokédex number
	push bc
	push hl
	ld a, [wPokedexNum]
	dec a
	ld hl, PokedexOrder
	ld b, 0
	ld c, a
	add hl, bc
	ld a, [hl]
	ld [wPokedexNum], a
	pop hl
	pop bc
	ret

PromptText:
	text_promptbutton
	text_end

BaseStatsText:
	db "Base Stats@"

DexType1Text:
	db "TYPE1/@"

DexType2Text:
	db "TYPE2/@"

DexTotalText:
	db "Total ???@"

DexStatsText:
	db   " HP   ??"
	next "Atk   ??"
	next "Def   ??"
	next "SAtk  ??"
	next "SDef  ??"
	next "Spd   ??@"

DexBaseStatOffsets:
	table_width 1
	db BASE_HP - BASE_HP
	db BASE_ATK - BASE_HP
	db BASE_DEF - BASE_HP
	db BASE_SAT - BASE_HP
	db BASE_SDF - BASE_HP
	db BASE_SPD - BASE_HP
	assert_table_length NUM_STATS


INCLUDE "data/pokemon/dex_order.asm"


EnableSpriteUpdates::
	ld a, 1
	jr ChangeUpdateSpritesEnabled
DisableSpriteUpdates::
	ld a, $FF
	; fall through
ChangeUpdateSpritesEnabled:
	ld [wUpdateSpritesEnabled], a
	ret

LoadLearnsetTiles:
	xor a
	ld [wLearnsetMonIconAnimationCounter], a
	ld [wLearnsetEvolutionIconAnimationMask], a
	; call DisableSpriteUpdates
	; wPokedexNum carries the internal species index here; use it for both
	; the header lookup and the name lookup performed by GetMonName.
	ld a, [wPokedexNum]
	push af
	call DisableLCD
	farcall LoadLearnsetMonIcon
	call EnableLCD
	pop af
	; The icon loader converts wPokedexNum to a display number.
	ld [wPokedexNum], a
	ld [wCurSpecies], a
	ld [wNamedObjectIndex], a
	call GetMonHeader
	; load menu graphics
	ld de, LearnsetMenuUI2BPP
	ld hl, vChars1 tile $40
	lb bc, BANK(LearnsetMenuUI2BPP), 23
	call CopyVideoData
	ld de, LearnsetMenuUI1BPP
	ld hl, vChars2 tile $75
	lb bc, BANK(LearnsetMenuUI1BPP), 6
	call CopyVideoDataDouble
	; Status screens reuse $6B for an HP bar tile.
	ld de, PokedexTileGraphics + $0B tiles
	ld hl, vChars2 tile $6B
	lb bc, BANK(PokedexTileGraphics), 1
	call CopyVideoData
	; draw basic border tiles that will stay the same regardless of page
	hlcoord 0, 4
	lb bc, $CC, 7 
	ld de, 1
	call DrawTileLine
	hlcoord 19, 4
	ld [hl], $CD
	hlcoord 19, 5
	lb bc, $D3, 13
	ld de, SCREEN_WIDTH
	call DrawTileLine
	; Both icon frames use background tiles, without borrowing OAM.
	ld a, $D7
	call DrawLearnsetMonIconFrame
	; draw "(POKEMON)'s"
	call GetMonName
	hlcoord 4, 1
	ld de, wNameBuffer
	call PlaceString
	call FindFirstBlankTile
	; put 's in this blank tile next to the pokemon's name
	ld [hl], "'s"
	farcall SetPal_LearnsetMonIcon
	ld a, 1
	ld [wLearnsetMonIconAnimationCounter], a
	ret

AnimateLearnsetMonIcon:
	ld hl, wLearnsetMonIconAnimationCounter
	inc [hl]
	ld a, [hl]
	cp 11
	ret c
	ld [hl], 1
	hlcoord 1, 0
	ld a, [hl]
	xor $0E ; Toggle the top-left tile between $D7 and $D9.
	call DrawLearnsetMonIconFrame
	ld a, [wLearnsetEvolutionIconAnimationMask]
	and a
	ret z
	ld b, a
	ld c, 3
	hlcoord 1, 7
	; Toggle only rows whose icon tiles have finished loading.
.evolutionLoop
	srl b
	jr nc, .nextEvolution
	push hl
	ld a, [hl]
	xor 2
	ld [hli], a
	ld a, [hl]
	xor 2
	ld [hl], a
	ld de, SCREEN_WIDTH - 1
	add hl, de
	ld a, [hl]
	xor 2
	ld [hli], a
	ld a, [hl]
	xor 2
	ld [hl], a
	pop hl
.nextEvolution
	ld de, 4 * SCREEN_WIDTH
	add hl, de
	dec c
	jr nz, .evolutionLoop
	ret

DrawLearnsetMonIconFrame:
	hlcoord 1, 0
	ld [hli], a
	inc a
	ld [hl], a
	add 3
	hlcoord 1, 1
	ld [hli], a
	inc a
	ld [hl], a
	ret

ShowMonLearnsetMenu:
	; The learnset can be opened from screens with different sprite-update
	; states, so preserve the caller's state.
	ld a, [wUpdateSpritesEnabled]
	push af
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	call ClearScreen
	call LoadLearnsetTiles
	xor a
	ld [wLearnsetPage], a
.learnsetList
	ld hl, wTopMenuItemY
	ld a, 5
	ld [hli], a ; top menu item Y
	xor a
	ld [hli], a ; top menu item X
	inc a
	ld [wMenuWatchMovingOutOfBounds], a
	inc hl
	inc hl
	ld a, 6
	ld [hli], a ; max menu item ID
.showLearnsetPage
	xor a
	ld [wLearnsetEvolutionIconAnimationMask], a
	; clear page body tiles
	hlcoord 0, 5
	lb bc, 13, 19
	call ClearScreenArea
	; clear the page text description tiles
	hlcoord 11, 2
	ld [hl], " "
	hlcoord 12, 2
	lb bc, 1, 8
	call ClearScreenArea
	xor a
	ld [wListScrollOffset], a
	ld [wCurrentMenuItem], a

.reshowLearnsetPage
	farcall SetPal_LearnsetPage
	ld a, [wLearnsetPage]
	ld hl, LearnsetViewJumpTable
	call GetAddressFromPointerArray
	call hl_caller
	jr c, .showMovedex
	cp 1
	jr z, .changePage
	call EnableSpriteUpdates
.exitLearnset
	xor a
	ld [wLearnsetMonIconAnimationCounter], a
	; Return sprite-update control to the screen that opened the Learnset;
	; do not assume the caller had updates enabled on entry.
	pop af
	ld [wUpdateSpritesEnabled], a
	ret
.changePage
	ld a, SFX_LEDGE
	call PlaySound
	jr .showLearnsetPage
.showMovedex
	call IsLearnsetMonOwned
	jr z, .reshowLearnsetPage
	; Keep the species index so it can be restored after the Movedex uses
	; shared menu state and the Learnset header is redrawn.
	ld a, [wPokedexNum]
	push af
	ld a, [wCurrentMenuItem]
	ld b, a
	ld a, [wListScrollOffset]
	add b
	ld b, 0
	ld c, a
	ld hl, wLearnsetList
	; c = which menu item was chosen
	ld a, [wLearnsetPage]
	and a
	jr nz, .tm
	add hl, bc
	add hl, bc
	inc hl
	ld a, [hl]
	ld [wMovedexMoveID], a
	jr .gotItemID
.tm
	add hl, bc
	ld a, [hl]
	call ConvertTMItemIDToMove
.gotItemID
	; ld hl, wMovedexSeen
	; call IsMoveBitSet
	; jr z, .notSeen
	; The Movedex uses shared tile/sprite resources; pause sprite updates
	; while it is displayed, then restore the state expected by the caller.
	ld a, [wUpdateSpritesEnabled]
	push af
	xor a
	ld [wLearnsetMonIconAnimationCounter], a
	call DisableSpriteUpdates
	ld hl, wPokedexDataFlags
	set 3, [hl]
	call ShowMoveDataFromPokedex
	pop af
	ld [wUpdateSpritesEnabled], a
	pop af
	ld [wPokedexNum], a
	; The Movedex may change palettes and tile data; restore the Learnset
	; palette and redraw its title/header before showing the list again.
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	call LoadLearnsetTiles
	jr .reshowLearnsetPage
; .notSeen
; 	pop af
; 	ld [wPokedexNum], a
; 	jr .reshowLearnsetPage

LearnsetViewJumpTable:
	dw ShowLevelUpLearnset
	dw ShowTMLearnset
	dw ShowEvolutions
	
PrepLearnsetList:
	xor a
	ldh [hAutoBGTransferEnabled], a
	hlcoord 7, 5
	lb bc, 13, 12
	call ClearScreenArea
	hlcoord 1, 5
	ld a, [wListScrollOffset]
	ld [wLearnsetIndex], a
	ld d, 7
	ld a, [wDexLearnsetListCount]
	cp 7
	jr c, .longerList
	ld a, d
	jr .load
.longerList
	ld d, a
.load
	dec a
	ld [wMaxMenuItem], a
	ret
	
	
IsLearnsetMonOwned:
	push bc
	push de
	push hl
	ld a, [wPokedexNum]
	push af
	; Learnsets use internal species IDs; owned flags use Pokedex numbers.
	call IndexToPokedex
	ld hl, wPokedexOwned
	call IsPokemonBitSet
	pop bc
	ld a, b
	ld [wPokedexNum], a
	pop hl
	pop de
	pop bc
	ret

SetLearnsetWatchedKeys:
	push af
	call IsLearnsetMonOwned
	pop bc
	ld a, b
	jr nz, .owned
	and ~PAD_START
.owned
	ld [wMenuWatchedKeys], a
	ret

GetLearnsetMoveName:
	; A = species index; wNamedObjectIndex = move ID. These share storage.
	push af
	ld c, a
	ld a, [wNamedObjectIndex]
	push af
	ld a, c
	ld [wPokedexNum], a
	call IsLearnsetMonOwned
	pop bc
	ld a, b
	ld [wNamedObjectIndex], a
	ld de, MoveDashedLine
	jr z, .done
	call GetMoveName
.done
	pop af
	ld [wPokedexNum], a
	ret

ShowLevelUpLearnset:
	; ld a, SFX_LEDGE
	; call PlaySound
	; call ClearScreen
	; call LoadLearnsetTiles
	; xor a
	; ld [wListScrollOffset], a
	; ld [wCurrentMenuItem], a
	
	; Start requests the selected move's Movedex entry; B still exits and
	; Right still changes pages.
	ld a, PAD_RIGHT | PAD_B | PAD_START
	call SetLearnsetWatchedKeys
	callfar LoadLevelUpLearnsetIntoWRAM
	hlcoord 7, 3
	ld de, LevelUpLearnsetTabTiles
	call DrawLearnsetTab
	hlcoord 11, 3
	call DrawNonCurrentLearnsetTab
	hlcoord 15, 3
	call DrawNonCurrentLearnsetTab
	hlcoord 11, 1
	ld a, [hli]
	cp " "
	jr z, .notLongName
	inc hl
.notLongName
	ld de, LevelUpText
	hlcoord 2, 2
	call PlaceString
	; ld bc, SCREEN_WIDTH - 1
	; add hl, bc
	; ld de, LearnsetText
	; call PlaceString
	; call Delay3
.loop
	call PrepLearnsetList
.printMoveEntryLoop
	ld a, [wLearnsetIndex]
	inc a
	ld [wLearnsetIndex], a
	push af
	push de
	push hl
	;;;; page specific code starts
	ld de, LvText
	push af
	call PlaceString ; Place "Lv" text
	pop af
	push hl
	; get level the move is learned at into e
	ld hl, wLearnsetList
	ld d, 0
	dec a
	ld e, a
	add hl, de
	add hl, de
	ld a, [hl]
	cp 10
	; pop hl
	jr nc, .twoDigit
	pop hl
	inc hl
	inc hl
	ld [hl], " "
	inc hl
	add NUMBER_CHAR_OFFSET
	ld [hli], a
	jr .doneLevel
.twoDigit
	ld a, [hl]
	cp EVOLUTION_MOVE
	pop hl
	jr nc, .evoText
	inc hl
	inc hl
	ld de, wStringBuffer
	ld [de], a
	lb bc, LEADING_ZEROES | 1, 2
	call PrintNumber ; print level
	jr .doneLevel
.evoText
	ld de, EvoMoveText
	call PlaceString
	inc hl
	inc hl
	inc hl
	inc hl
.doneLevel
	push hl
	ld a, [wPokedexNum]
	push af
	ld a, [wLearnsetIndex]
	ld hl, wLearnsetList
	ld d, 0
	dec a
	ld e, a
	add hl, de
	add hl, de
	inc hl
;;;; page specific code ends
	ld a, [hl]
    ld [wMovedexMoveID], a
	pop af
	call GetLearnsetMoveName
	pop hl
	inc hl ; add a space before the move name is printed
	call PlaceString
	pop hl
	ld bc, 2 * SCREEN_WIDTH
	add hl, bc
	pop de
	pop af
	ld [wLearnsetIndex], a
	dec d
	jp nz, .printMoveEntryLoop
	ld a, 01
	ldh [hAutoBGTransferEnabled], a
	call GBPalNormal
	call HandleMenuInput
	bit B_PAD_B, a
	jp nz, .buttonBPressed
	bit B_PAD_START, a
	jp nz, .buttonStartPressed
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
	ld a, [wDexLearnsetListCount]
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
.rightPressed 
	ld hl, wLearnsetPage
	inc [hl]
	ld a, 1
	and a
	ret
.checkIfLeftPressed
	bit B_PAD_LEFT, a
	jr z, .buttonStartPressed
.leftPressed
	ld hl, wLearnsetPage
	dec [hl]
	ld a, 1
	and a
	ret
.buttonStartPressed
	; Carry signals ShowMonLearnsetMenu to open the selected move in Movedex.
	xor a
	scf
	ret
.buttonBPressed
	xor a
	and a
	ret

LvText:
	db "Lv@"

EvoMoveText: 
	db "EVO @"

LevelUpText:
	db "LevelUp Learnset@"

; LearnsetText:
; 	db "Learnset@"

TMPlusHMText:
	db " TM HM Learnset@"

TMLearnsetListPrint:
	push hl
	; get the item ID into 
	ld hl, wLearnsetList
	ld d, 0
	dec a
	ld e, a
	add hl, de
	ld a, [hl]
	ld e, a
	pop hl
	lb bc, LEADING_ZEROES | 1, 3
	jp PrintNumber ; print level
	ret

ShowTMLearnset:
	; ld a, SFX_LEDGE
	; call PlaySound
	; call ClearScreen
	; call LoadLearnsetTiles
	; xor a
	; ld [wListScrollOffset], a
	; ld [wCurrentMenuItem], a
	
	; Start requests the selected move's Movedex entry on this page too.
	ld a, PAD_LEFT | PAD_RIGHT | PAD_B | PAD_START
	call SetLearnsetWatchedKeys
	hlcoord 7, 3
	call DrawNonCurrentLearnsetTab
	hlcoord 11, 3
	ld de, TMLearnsetTabTiles
	call DrawLearnsetTab
	hlcoord 15, 3
	call DrawNonCurrentLearnsetTab
	hlcoord 11, 1
	ld a, [hli]
	cp " "
	jr z, .notLongName
	inc hl
.notLongName
	ld de, TMPlusHMText
	hlcoord 2, 2
	call PlaceString
	; ld bc, SCREEN_WIDTH - 1
	; add hl, bc
	; ld de, LearnsetText
	; call PlaceString
	callfar LoadTMLearnsetIntoWram
	ld a, [wDexLearnsetListCount]
	and a
	jp z, .noTMLearnset
.loop
	call PrepLearnsetList
.printMoveEntryLoop
	ld a, [wLearnsetIndex]
	inc a
	ld [wLearnsetIndex], a
	push af
	push de
	push hl
;;;; page specific code starts
	push hl
	; get level the move is learned at into e
	ld hl, wLearnsetList
	ld d, 0
	dec a
	ld e, a
	add hl, de
	ld d, [hl]
	pop hl
	ld a, [wPokedexNum]
	push af
	ld a, d
	ld [wNamedObjectIndex], a
	push af
	call GetItemName
	call PlaceString
	inc hl
	inc hl
	inc hl
	inc hl
	pop af
	push hl
	call ConvertTMItemIDToMove
;;;; page specific code ends
	pop hl
	pop af
	push hl
	call GetLearnsetMoveName
	pop hl
	inc hl ; add a space before the move name is printed
	call PlaceString
	pop hl
	ld bc, 2 * SCREEN_WIDTH
	add hl, bc
	pop de
	pop af
	ld [wLearnsetIndex], a
	dec d
	jr nz, .printMoveEntryLoop
	ld a, 01
	ldh [hAutoBGTransferEnabled], a
	call GBPalNormal
	call HandleMenuInput
	bit B_PAD_B, a
	jp nz, CheckPageLeftRight.buttonBPressed
	bit B_PAD_START, a
	jp nz, CheckPageLeftRight.buttonStartPressed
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
	jr z, CheckPageLeftRight
.downPressed ; scroll down one row
	ld a, [wDexLearnsetListCount]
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
.noTMLearnset
	hlcoord 6, 6
	ld de, NoneText
	call PlaceString
	ld hl, wMenuWatchedKeys
	; There is no selected TM move to inspect, so don't treat Start as a
	; Movedex request while this empty-list message is shown.
	res B_PAD_START, [hl]
	jp ShowEvolutions.waitForButtonPress

CheckPageLeftRight:
.checkIfRightPressed
	bit B_PAD_RIGHT, a
	jr z, .checkIfLeftPressed
.rightPressed 
	ld hl, wLearnsetPage
	inc [hl]
	jr .changedPage
.checkIfLeftPressed
	bit B_PAD_LEFT, a
	jr z, .buttonStartPressed
.leftPressed
	ld hl, wLearnsetPage
	dec [hl]
.changedPage
	ld a, 1
	and a
	ret
.buttonStartPressed
	; Carry signals ShowMonLearnsetMenu to open the selected move in Movedex.
	xor a
	scf
	ret
.buttonBPressed
	xor a
	and a
	ret

WaysToText:
	db " Evolution Data@"

EvolveText:
	db "Evolve@"

WithItemText:
	db "with item:@"

TradeText:
	db "by trading@"

AtLevelText:
	db "at Lvl@"

DoesNotText:
	db "Does Not @"

NoneText:
	db "None@"

IntoLearnsetText:
	db "into @"

ShowEvolutions:
	; ld a, SFX_LEDGE
	; call PlaySound
	; call ClearScreen
	; call LoadLearnsetTiles
	; xor a
	; ld [wListScrollOffset], a
	; ld [wCurrentMenuItem], a

	ld a, PAD_LEFT | PAD_B
	ld [wMenuWatchedKeys], a
	hlcoord 7, 3
	call DrawNonCurrentLearnsetTab
	hlcoord 11, 3
	call DrawNonCurrentLearnsetTab
	hlcoord 15, 3
	ld de, EvoTabTiles
	call DrawLearnsetTab
	hlcoord 11, 1
	ld a, [hli]
	cp " "
	jr z, .notLongName
	inc hl
.notLongName
	ld de, WaysToText
	hlcoord 2, 2
	call PlaceString
	; call .printEvolveText
	callfar LoadEvosIntoWram
	ld a, [wDexLearnsetListCount]
	and a
	jp z, .doesNotEvolve
	ld b, a
	push bc
	hlcoord 0, 5
	call .drawSeparator
	pop bc
	ld de, wLearnsetList
	xor a
	ld [wLearnsetIndex], a
.drawEvosLoop
	ld a, [wPokedexNum]
	push af
	push bc
	push de
	call .printEvolveText
	call FindFirstBlankTile
	ld [hl], "s"
	inc hl
	inc hl
	pop de
	ld a, [de]
	push de
	dec a ; EVOLVE_LEVEL
	jr z, .level
	dec a
	jr z, .item
.trade
	ld de, TradeText
	call PlaceString
	pop de
	inc de
	push de
	ld bc, SCREEN_WIDTH - 5
	jr .evoName
.item
	ld de, WithItemText
	call PlaceString
	ld bc, 15
	add hl, bc
	pop de
	inc de
	ld a, [de]
	inc de
	ld [wNamedObjectIndex], a
	push de
	call GetItemName
	call PlaceString
	ld bc, 0
	jr .evoName
.level
	ld de, AtLevelText
	call PlaceString
	pop de
	inc de
	ld a, [de]
	push de
	ld de, wStringBuffer
	ld [de], a
	ld bc, 6
	add hl, bc
	lb bc, LEADING_ZEROES | 1, 2
	call PrintNumber ; print level
	ld bc, 7
.evoName
	add hl, bc
	call .nextLine
	ld de, IntoLearnsetText
	call PlaceString
	ld bc, 5
	add hl, bc
	pop de
	inc de
	ld a, [de]
	push de
	ld [wNamedObjectIndex], a
	push hl
	push hl
	; check if the evolution has been seen before
	push af
	call IndexToPokedex
	ld hl, wPokedexSeen
	call IsPokemonBitSet
	pop hl ; af into hl to preserve flags
	ld a, h
	ld [wNamedObjectIndex], a
	; if not dont show its name
	pop hl
	jr z, .unknownEvolution
	; otherwise show its name
	call GetMonName
	call PlaceString
	ld a, [wLearnsetIndex]
	cp 3 ; only three evolution rows fit on screen
	jr nc, .skipGetName
	ld a, [wPokedexNum]
	push af
	farcall LoadEvolutionMonIcon
	pop af
	ld [wPokedexNum], a
	farcall SetPal_LearnsetEvolutionIcon
	; The original menu species is restored from the stack after this row.
	jr .drawEvolutionIcon
.unknownEvolution
	; Reuse the last four dashes and terminator from the hidden move name.
	ASSERT BANK(MoveDashedLine) == BANK(ShowEvolutions)
	ASSERT MoveDashedLineEnd - MoveDashedLine >= 5
	ld de, MoveDashedLineEnd - 5
	call PlaceString
	ld a, [wLearnsetIndex]
	cp 3
	jr nc, .skipGetName
	farcall LoadUnknownEvolutionIcon
	farcall SetPal_UnknownEvolutionIcon
.drawEvolutionIcon
	pop hl
	push hl
	ld bc, -SCREEN_WIDTH - 8
	add hl, bc
	ld a, [wLearnsetIndex]
	add a
	add a
	add a
	add $40
	ld [hli], a
	inc a
	ld [hl], a
	ld bc, SCREEN_WIDTH - 1
	add hl, bc
	add 3
	ld [hli], a
	inc a
	ld [hl], a
	ld a, [wLearnsetIndex]
	ld b, a
	inc b
	ld a, 1
.animationBit
	dec b
	jr z, .enableAnimation
	add a
	jr .animationBit
.enableAnimation
	ld hl, wLearnsetEvolutionIconAnimationMask
	or [hl]
	ld [hl], a
.skipGetName
	pop hl
.doneEvoEntryGoToNext
	ld bc, SCREEN_WIDTH - 9
	add hl, bc
	call .drawSeparator
	pop de
	inc de
	pop bc
	pop af
	ld [wPokedexNum], a
	push hl
	ld hl, wLearnsetIndex
	inc [hl]
	pop hl
	dec b
	jp nz, .drawEvosLoop
.waitForButtonPress
	call JoypadLowSensitivity
	ld a, [wMenuWatchedKeys]
	ld c, a
	ldh a, [hJoy5]
	and c
	jr z, .waitForButtonPress
	push af
	xor a
	ld [wLearnsetEvolutionIconAnimationMask], a
	ld a, [wLearnsetPage]
	cp 2
	jr nz, .skipEvolutionPaletteCleanup
	farcall ClearPal_LearnsetEvolutionIcons
.skipEvolutionPaletteCleanup
	pop af
	bit B_PAD_B, a
	jp nz, CheckPageLeftRight.buttonBPressed
	jp CheckPageLeftRight
.doesNotEvolve
	hlcoord 1, 6
	ld de, DoesNotText
	call PlaceString
	hlcoord 10, 6
	call .printEvolveText
	jr .waitForButtonPress
.nextLine
	ld bc, SCREEN_WIDTH
	add hl, bc
	ret
.drawSeparator
	ld de, 1
	lb bc, $6B, 19 
	call DrawTileLine
	inc hl
	inc hl ; move to the next line's start
	ret
.printEvolveText
	ld de, EvolveText
	jp PlaceString



NonCurrentLearnsetTabTiles:
	db $D0, $D1, $D1, $D2
	db $D5, $D6, $D6, $CA

LevelUpLearnsetTabTiles:
	db $C0, $C1, $C2, $C3
	db $CB, $75, $76, $CE

TMLearnsetTabTiles:
	db $C4, $C5, $C6, $C3
	db $CF, $77, $78, $CE

EvoTabTiles:
	db $C4, $C7, $C8, $C9
	db $CF, $79, $7A, $D4

DrawNonCurrentLearnsetTab:
	ld de, NonCurrentLearnsetTabTiles
; input hl = top left coord
; input de = 8 tiles to draw
DrawLearnsetTab:
	push hl
	ld b, 4
	call .drawTiles
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	ld b, 4
	; fall through
.drawTiles
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, .drawTiles
	ret

; input hl = coordinate to start horizontal search at
FindFirstMonNameBlankTile:
	hlcoord 1,1
FindFirstBlankTile:
.loop
	; we're still at hlcoord 1,1
	; after printing the name keep iterating the coord horizontally until we hit a blank space
	ld a, [hli]
	cp " "
	jr nz, .loop
	dec hl
	ret

LearnsetMonIconsOAM:
	db 32,16,$D7,$00
	db 32,24,$D8,$00
	db 40,16,$DB,$00
	db 40,24,$DC,$00

	db 32,40,$D9,$00
	db 32,48,$DA,$00
	db 40,40,$DD,$00
	db 40,48,$DE,$00

ConvertTMItemIDToMove:
	; convert item ID to tm or hm index (HMs come after TMs in the index whereas they come before them in item IDs)
	cp $C4 + NUM_HMS
	jr nc, .tm
	add NUM_TMS
	jr .gotItemID
.tm
	sub NUM_HMS
.gotItemID
	sub $C3 ; TM/HM item offset - 1 since the below function expects the first TM to start at 1 not 0
	ld [wTempTMHM], a
	jpfar TMToMove
	ret

; SetPokemonLearnsetUnlocked::
; 	ld b, FLAG_SET
; 	jr LearnsetFlagAction
; IsPokemonLearnsetUnlocked:
; 	call AreLearnsetsEnabled
; 	ret z
; IsPokemonLearnsetUnlockedDirect::
; 	ld b, FLAG_TEST
; LearnsetFlagAction:
; 	ld hl, PokemonFamilyMapping
; 	ld a, [wPokedexNum]
; 	dec a
; 	ld d, 0
; 	ld e, a
; 	add hl, de
; 	ld a, [hl] ; a = pokedex family number
; 	ld hl, wLearnsetFlags
; 	ld c, a
; 	predef FlagActionPredef
; 	ld a, c
; 	and a ; has pokemon learnset been unlocked?
; 	ret

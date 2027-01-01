; Extending bank 1C, same bank as engine/palettes.asm (for "SetPal" functions)
SECTION "bank1C_extension", ROMX

; Set all palettes to black at beginning of battle
SetPal_BattleBlack:
	ld a, $02
	ldh [rWBK], a

	ld d, PAL_BLACK
	ld e, 7
.palLoop ; Set all bg and sprite palettes to SGB Palette $1e
	push de
	farcall LoadSGBPalette
	pop de
	push de
	farcall LoadSGBPalette_Sprite
	pop de
	dec e
	ld a, e
	inc a
	jr nz, .palLoop

	ld a, 1
	ld [W2_ForceBGPUpdate], a
	ld [W2_ForceOBPUpdate], a

	xor a
	ldh [rWBK], a
	ret


; This is almost identical to SetPal_Battle, but it's specifically called after the player
; and enemy scroll in, not at other times. The only difference is the timing of when it
; requests a palette update.
SetPal_BattleAfterBlack:
	call SetPal_Battle_Common

	; Wait 3 frames (if LCD is on) to allow tilemap updates to apply. Prevents garbage
	; from appearing on player/enemy silhouettes.
	ldh a, [rLCDC]
	and LCDC_ON
	jr z, .doneDelay
	ld c, 3
	call DelayFrames
.doneDelay

	; Update palettes (AFTER frame delay, so the tilemap is updated after player/enemy
	; scroll in)
	ld a, 2
	ldh [rWBK], a
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	ld [W2_ForceOBPUpdate], a
	ldh [rWBK], a
	ret

; Set proper palettes for pokemon/trainers. Called a lot during battle, like when the
; active pokemon changes.
SetPal_Battle:
	call SetPal_Battle_Common

	; Update palettes (BEFORE frame delay, so lifebars get updated snappily)
	ld a, 2
	ldh [rWBK], a
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	ld [W2_ForceOBPUpdate], a
	ldh [rWBK], a

	; Wait 3 frames (if LCD is on) to allow tilemap updates to apply. Prevents garbage
	; from appearing after closing pokemon menu.
	ldh a, [rLCDC]
	and LCDC_ON
	jr z, .doneDelay
	ld c, 3
	call DelayFrames
.doneDelay
	ret

; Quick-ball helpers share this bank because Battle Core is nearly full.
UpdateBattleMenuBallHint:
	; The blank between SELECT and the ball is reserved for the cycling hint.
	hlcoord 1, 16
	ld a, [hl]
	cp $d9
	ret nz
	ld a, " "
	ldcoord_a 3, 16
	ld a, [wTopMenuItemX]
	cp 9
	ret nz
	ld a, [wCurrentMenuItem]
	cp 1
	ret nz
	ld a, [wNumBagItems]
	ld b, a
	ld d, 0
	ld hl, wBagItems
.loop
	ld a, b
	and a
	ret z
	ld a, [hli]
	cp MASTER_BALL
	jr c, .next
	cp POKE_BALL + 1
	jr nc, .next
	ld e, a
	ld a, [hl]
	and a
	jr z, .next
	ld a, d
	and a
	jr z, .firstBall
	cp e
	jr nz, .showHint
.firstBall
	ld d, e
.next
	inc hl
	dec b
	jr .loop
.showHint
	ld a, "◀"
	ldcoord_a 3, 16
	ret

; E = current bag slot. A ball is guaranteed, so wrapping always terminates.
; Returns HL pointing to the new quantity, ready for UpdateBattleMenuBall.
CycleBattleMenuBall:
	ld a, [wNumBagItems]
	ld b, a
	ld c, e
.next
	inc c
	ld a, c
	cp b
	jr c, .slot
	ld c, 0
.slot
	ld hl, wBagItems
	ld a, c
	add a
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hli]
	cp MASTER_BALL
	jr c, .next
	cp POKE_BALL + 1
	jr nc, .next
	ld d, a
	ld a, [hl]
	and a
	jr z, .next
	ld a, d
	ld [wBattleMenuBall], a
	ret

; E = ball item ID. Borrows the move category slot, which the main battle menu doesn't
; display; slots 6-7 belong to the status icons.
SetBattleMenuBallPalette:
	ld a, e
	dec a
	ld e, a
	ld d, 0
	ld hl, .palettes
	add hl, de
	ld d, [hl]
	ld e, 5
	farcall LoadSGBPalette
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	ld a, 5
	jr UpdateBattleMenuBallPalette
.palettes
	; Item ID order: Master, Ultra, Great, Poke Ball.
	db PAL_MUK, PAL_TENTACOOL, PAL_TENTACRUEL, PAL_FLAREON

ClearBattleMenuBallPalette:
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	xor a
UpdateBattleMenuBallPalette:
	ld [W2_TilesetPaletteMap + 16 * SCREEN_WIDTH + 4], a
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	pop af
	ldh [rWBK], a
	ret

SetPal_Battle_Common:
	ld a, [wPlayerBattleStatus3]
	bit TRANSFORMED, a
	jr z, .getBattleMonPal

	; If transformed, don't trust the "DetermineBackSpritePaletteID" function.
	ld a, $02
	ldh [rWBK], a
	ld a, [W2_BattleMonPalette]
	ld b, a
	xor a
	ldh [rWBK], a
	jr .getEnemyMonPal

.getBattleMonPal
	ld a, [wBattleMonSpecies]        ; player Pokemon ID
	call DetermineBackSpritePaletteID
	ld b, a

.getEnemyMonPal
	push bc ; Preserve the player's palette across the ghost check.
	callfar IsGhostBattle
	pop bc
	ld a, PAL_GASTLY
	jr z, .gotEnemyMonPal
	ld a, [wEnemyMonSpecies2]         ; enemy Pokemon ID (without transform effect?)
	call DeterminePaletteID
.gotEnemyMonPal
	ld c, a

	ld a, $02
	ldh [rWBK], a

	; Save the player mon's palette in case it transforms later
	ld a, b
	ld [W2_BattleMonPalette], a

	; Player palette
	push bc
	ld d, b
	ld e, 0
	farcall LoadSGBPalette

	; Enemy palette
	pop bc
	ld d, c
	ld e, 1
	farcall LoadSGBPalette

	; Player lifebar
	ld a, [wPlayerHPBarColor]
	add PAL_GREENBAR
	ld d, a
	ld e, 2
	farcall LoadSGBPalette

	; Enemy lifebar
	ld a, [wEnemyHPBarColor]
	add PAL_GREENBAR
	ld d, a
	ld e, 3
	farcall LoadSGBPalette

	; Normal battle HUD; SetPal_MovePreview separately owns the type preview.
	IF GEN_2_GRAPHICS
    ld d, PAL_EXP
ELSE
    ld d, PAL_BLACK
ENDC
    ld e, 4
    farcall QueueBattleTypePalette

	; Catagory icons (physical/special/status)
	farcall DetermineMoveCategory
	ld a, [wPlayerMoveCategory]
    cp MOVE_PHYSICAL
    jr z, .physicalAttack
	cp MOVE_SPECIAL
    jr z, .specialAttack
	jr .moveStatus
.physicalAttack
	ld d, PAL_PIKACHU
	jr .nextStep
.specialAttack
	ld d, PAL_BLUEMON
	jr .nextStep
.moveStatus
	ld d, PAL_GRAYMON
	jr .nextStep
.nextStep
	ld e, 5
	farcall LoadSGBPalette

	; Now set the tilemap

	; Top half; enemy lifebar
	ld hl, W2_TilesetPaletteMap
	ld a, 3
	ld b, 4
	ld c, 11
	call FillBox

IF GEN_2_GRAPHICS
	; Bottom half; player lifebar
	ld hl, W2_TilesetPaletteMap + 7 * 20 + 9
	ld a, 2
	ld b, 4
	ld c, 11
	call FillBox

	; Player exp bar
	ld hl, W2_TilesetPaletteMap + 9 + 11 * 20
	ld a, 4
	ld b, 1
	ld c, 11
	call FillBox
ENDC

IF !GEN_2_GRAPHICS
	; Bottom half; player lifebar
	ld hl, W2_TilesetPaletteMap + 7 * 20 + 9
	ld a, 2
	ld b, 5
	ld c, 11
	call FillBox
ENDC

	; Player pokemon
	ld hl, W2_TilesetPaletteMap + 4 * 20
	ld a, 0
	ld b, 8
	ld c, 9
	call FillBox

	; Enemy pokemon
	ld hl, W2_TilesetPaletteMap + 11
	ld a, 1
	ld b, 7
	ld c, 9
	call FillBox

	; text box
	ld hl, W2_TilesetPaletteMap + 12 * 20
	ld a, 0
	ld b, 6
	ld c, 20
	call FillBox

	; Catagory icons (physical/special/status)
	ld hl, W2_TilesetPaletteMap + $114
	ld a, 5 ; palette slot
	ld b, 1 ; Determins Height. was 2
	ld c, 2 ; Determines width. Was 4
	call FillBox

	; Set the Enemy pokemon extra palettes. This is done after the tilemap is set so that the enemy pokemon's palette is applied to the correct tiles.
	ld a, [wEnemyMonSpecies2]
	ld b, a
	ld a, PIC_CONTEXT_BATTLE
	ld hl, PokemonPicPaletteRects
	call ApplyPokemonPicPaletteRects

	ld e, TRAINER_PIC_LINK_BATTLE
	call SetPal_PlayerFrontPic

	call ApplyTrainerBattlePicPaletteRects

	callfar CaptureBattlePicturePalette
	callfar RefreshBattleStatusIconColors

	xor a
	ld [W2_TileBasedPalettes], a ; Use a direct color map instead of assigning colors to tiles
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a

	xor a
	ldh [rWBK], a

	ld a, SET_PAL_BATTLE
	ld [wDefaultPaletteCommand], a

	ret

; Trainer state is in WRAM bank 0; restore the caller's bank before using the stack.
ApplyTrainerBattlePicPaletteRects:
	ldh a, [rWBK]
	ld c, a
	xor a
	ldh [rWBK], a
	ld a, [wIsTrainerBattle]
	and a
	jr z, .restoreWRAMBank
	ld a, [wLinkState]
	and a
	jr nz, .restoreWRAMBank
	; Species 0 marks trainer portraits; later palette resets use the actual mon.
	ld a, [wEnemyMonSpecies2]
	and a
	jr nz, .restoreWRAMBank
	ld a, [wTrainerClass]
	ld b, a
	ld a, c
	ldh [rWBK], a
	ld a, TRAINER_PIC_BATTLE
	ld hl, TrainerPicPaletteRects
	ld de, W2_TilesetPaletteMap + 12
	jp ApplyPokemonPicPaletteRectsAtDE
.restoreWRAMBank
	ld a, c
	ldh [rWBK], a
	ret

SetPal_MovePreview::
IF GEN_2_GRAPHICS
    ; Move type palette for the EXP bar.
    ld a, [wPlayerMoveType]
    ld hl, MoveTypeExpBarPalette
    ld c, a
    ld b, 0
    add hl, bc
    ld d, [hl]
ELSE
    ld d, PAL_BLACK
ENDC
    ld e, 4
    farcall QueueBattleTypePalette

    ; Palette for the physical/special/status category icon.
    ld a, [wPlayerMoveCategory]
    call LoadMoveCategoryPalette

    ; Use a separate palette for the current PP value when low.
    ld a, [wMaxPP]
    ld b, a
    ld a, [wBattleMenuCurrentPP]
    call GetPPTextPalette
    and a
    jr z, .normalPP
    ld d, a
    farcall SetBattleLowPPPalette
    ld a, 6
    jr .setPPPaletteMap
.normalPP
    farcall ClearBattlePaletteSplit
    xor a
.setPPPaletteMap
    call UpdateBattleMenuPPPalette

    ; Apply these palette changes during the menu's existing final delay.
    ld a, 2
    ldh [rWBK], a
    ld a, 1
    ld [W2_ForceBGPUpdate], a
    ldh [rWBK], a
    ret

ClearBattleMenuPPPalette:
    farcall ClearBattlePaletteSplit
    xor a
UpdateBattleMenuPPPalette:
    ld c, a
    ldh a, [rWBK]
    ld b, a ; The stack is banked WRAM; do not use it until the bank is restored.
    ld a, 2
    ldh [rWBK], a
    ld a, c
    ld hl, W2_TilesetPaletteMap + 16 * SCREEN_WIDTH + 16
    ld [hli], a
    ld [hl], a
    ld a, 3
    ld [W2_StaticPaletteMapChanged], a
    ld a, b
    ldh [rWBK], a
    ret

; a = current PP, b = maximum PP; returns a = text palette, or 0 for unchanged.
GetPPTextPalette:
    cp 2
    jr c, .red
    ld c, a
    ld a, b
    inc a
    srl a ; ceiling of half the maximum PP
    cp c
    ld a, 0
    ret c
    ld a, PAL_YELLOWTEXT
    ret
.red
    ld a, PAL_REDTEXT
    ret

; The move page replaces type icons, freeing their palette slots 5-6.
InitStatusScreenPPPalettes:
    ldh a, [rWBK]
    ld b, a
    ld a, 2
    ldh [rWBK], a
    push bc
    ld d, PAL_REDTEXT
    ld e, 5
    farcall LoadSGBPalette
    ld d, PAL_YELLOWTEXT
    ld e, 6
    farcall LoadSGBPalette
    ld a, 1
    ld [W2_ForceBGPUpdate], a
    pop af
    ldh [rWBK], a
    ret

; de = current PP's tile-map address on the status-screen move page.
SetStatusScreenPPPalette:
    push de
    ld a, [wMaxPP]
    ld b, a
    ld a, [wStatusScreenCurrentPP]
    call GetPPTextPalette
    pop hl
    and a
    ret z
    cp PAL_REDTEXT
    ld e, 5
    jr z, .slotReady
    inc e
.slotReady
    ld bc, W2_TilesetPaletteMap - wTileMap
    add hl, bc
    jp SetCurrentPPPaletteTiles

; Keep PP colors through the result message; the next full redraw resets them.
InitPPRestorePPPalettes:
    ldh a, [rWBK]
    ld b, a
    ld a, 2
    ldh [rWBK], a
    push bc
    ld d, PAL_REDTEXT
    ld e, 4
    farcall LoadSGBPalette
    ld d, PAL_YELLOWTEXT
    ld e, 5
    farcall LoadSGBPalette
    ld a, 1
    ld [W2_ForceBGPUpdate], a
    pop af
    ldh [rWBK], a
    ret

SetPPRestorePPPalette:
    ld a, [wMaxPP]
    ld b, a
    ld a, [wStatusScreenCurrentPP]
    call GetPPTextPalette
    and a
    ret z
    cp PAL_REDTEXT
    ld e, 4
    jr z, .slotReady
    inc e
.slotReady
    ld a, [wCurrentMenuItem]
    ld hl, W2_TilesetPaletteMap + 5 * SCREEN_WIDTH + 14
    ld bc, 2 * SCREEN_WIDTH
    call AddNTimes
SetCurrentPPPaletteTiles:
    ldh a, [rWBK]
    ld b, a
    ld a, 2
    ldh [rWBK], a
    ld a, e
    ld [hli], a
    ld [hl], a
    ld a, 3
    ld [W2_StaticPaletteMapChanged], a
    ld a, b
    ldh [rWBK], a
    ret

; a = move category; palette slot 5
LoadMoveCategoryPalette:
	ld e, 5
LoadMoveCategoryPaletteAt:
    cp MOVE_PHYSICAL
    jr z, .physical
    cp MOVE_SPECIAL
    jr z, .special
    ld d, PAL_GRAYMON
    jr .loadCategoryPalette
.physical
    ld d, PAL_PIKACHU
    jr .loadCategoryPalette
.special
    ld d, PAL_BLUEMON
.loadCategoryPalette
    farjp LoadSGBPalette

; Save the battle map before replacing HUD attributes with normal menu text.
InitBattleLearnMovePalettes:
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	call SaveItemMenuPalettes
	ld hl, W2_TilesetPaletteMap
	ld bc, 12 * SCREEN_WIDTH
	xor a
	call FillMemory
	jp ItemMenuPalettesChanged

; Type (slot 4) and category (slot 5, or 6 for the house move lists).
SetPal_ItemMenu::
	ld e, 5
	; The house uses slot 5 for brown map tiles; slot 6 is unused there.
	ld a, [wListMenuID]
	cp MOVESLISTMENU
	jr nz, .categorySlotReady
	ldh a, [hJoy7]
	and a
	jr z, .categorySlotReady
	inc e
.categorySlotReady
	; Type and category live in bank 1; capture them before selecting palette WRAM.
	ld a, [wPlayerMoveType]
	ld d, a
	ld a, [wPlayerMoveCategory]
	ld c, a
	ld a, [wBagPocketsFlags]
	ld h, a
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	push hl
	push de
	call SaveItemMenuPalettes
	pop de
	pop hl
	ld c, h
	push de
	ld a, [W2_TileBasedPalettes]
	and a
	jr z, .staticMap
	ld hl, W2_TilesetPaletteMap + $c9
	ld bc, 4
	ld a, 4
	call FillMemory
	ld hl, W2_TilesetPaletteMap + $da
	ld bc, 6
	ld a, e
	call FillMemory
	jr .loadPalettes
.staticMap
	ld hl, W2_TilesetPaletteMap + 13 * SCREEN_WIDTH
	ld b, 7
.restoreStaticCell
	call GetOriginalItemMenuPalette
	ld [hli], a
	dec b
	jr nz, .restoreStaticCell
	ld hl, W2_TilesetPaletteMap + 13 * SCREEN_WIDTH + 1
	ld a, [wListMenuID]
	cp PRICEDITEMLISTMENU
	jr nz, .checkBagTypePosition
	ld a, [wPrintItemPrices]
	and a
	jr nz, .wideStaticTypePosition
	jr .staticTypePosition
.checkBagTypePosition
	cp ITEMLISTMENU
	jr nz, .staticTypePosition
	ld a, c
	and (1 << BIT_PRINT_INFO_BOX) | (1 << BIT_TM_HM_POCKET)
	cp (1 << BIT_PRINT_INFO_BOX) | (1 << BIT_TM_HM_POCKET)
	jr nz, .staticTypePosition
.wideStaticTypePosition
	dec hl
.staticTypePosition
	ld bc, 4
	ld a, 4
	call FillMemory
	ld bc, 2
	ld a, e
	call FillMemory
.loadPalettes
	pop de
	push de
	ld e, d
	ld d, 0
	ld hl, MoveTypeExpBarPalette
	add hl, de
	ld d, [hl]
	ld e, 4
	farcall LoadSGBPalette
	pop de
	pop bc
	push bc
	ld a, c
	call LoadMoveCategoryPaletteAt
	jp ItemMenuPalettesChanged

; WRAM bank 2 must be selected before calling (including before pushing).
; Save once so switching items or opening quantity menus preserves the original.
SaveItemMenuPalettes:
	; Item previews own slot 6; battle raster swaps must not recolor them.
	xor a
	ld [W2_BattlePaletteSplitActive], a
	ld [W2_BattlePictureSplitActive], a
	ld a, [W2_ItemMenuPalettesActive]
	and a
	ret nz
	ld [W2_BagSelectPalettesActive], a
	inc a
	ld [W2_ItemMenuPalettesActive], a
	ld a, [W2_TileBasedPalettes]
	ld [W2_ItemMenuTileBasedPalettes], a
	ld hl, W2_BgPaletteData + ITEM_MENU_FIRST_SAVED_PAL * 8
	ld de, W2_ItemMenuSavedBgPalettes
	ld bc, ITEM_MENU_NUM_SAVED_PALS * 8
	call CopyData
	ld hl, W2_TilesetPaletteMap
	ld de, W2_ItemMenuSavedPaletteMap
	ld bc, $180
	jp CopyData

SetPal_TMHMDisc::
	ld a, [wCurItem]
	sub TM01
	jr nc, .tm
	add NUM_TM_HM
.tm
	inc a
	ld [wTempTMHM], a
	predef TMToMove
	ld a, [wTempTMHM]
	dec a
	ld hl, Moves + MOVE_TYPE
	ld bc, MOVE_LENGTH
	call AddNTimes
	ld de, wTempByteValue
	ld bc, 1
	ld a, BANK(Moves)
	call FarCopyData
	ld a, [wTempByteValue]
	ld c, a
	ld b, 0
	ld hl, MoveTypeExpBarPalette
	add hl, bc
	ld d, [hl]
	jr SetPal_ItemMenuIcon

; d = existing palette ID; Buy and Bag item icons use palette slot 6.
SetPal_ItemMenuIcon::
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	push de
	call SaveItemMenuPalettes
	ld a, [W2_TileBasedPalettes]
	and a
	jr z, .staticMap
	ld hl, W2_TilesetPaletteMap + ITEM_MENU_ICON_TILE
	ld bc, ITEM_ICON_TILES
	ld a, 6
	call FillMemory
	jr .loadPalette
.staticMap
	ld hl, W2_TilesetPaletteMap + 4 * SCREEN_WIDTH + 1
	ld a, [wListMenuID]
	cp PRICEDITEMLISTMENU
	jr nz, .checkBagIconPosition
	ld hl, W2_TilesetPaletteMap + 2 * SCREEN_WIDTH + 1
	jr .iconPosition
.checkBagIconPosition
	cp ITEMLISTMENU
	jr nz, .iconPosition
	ld hl, W2_TilesetPaletteMap + 8 * SCREEN_WIDTH + 1
.iconPosition
	lb bc, 3, 3
	ld a, 6
	call FillBox
.loadPalette
	pop de
	ld e, 6
	farcall LoadSGBPalette
	; fallthrough

; Shared exits for item-menu palette routines. They must be reached with jp/jr
; after the routine selected WRAM bank 2 and pushed bc with b = caller's bank.
; (The stack is in banked WRAM, so bank 2 can't be selected by a called helper.)
; StaticPaletteMapChanged is only consumed in static-map mode, so tile-based
; callers can share this exit harmlessly.
ItemMenuPalettesChanged:
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	ld a, 1
	ld [W2_ForceBGPUpdate], a
RestoreItemMenuWRAMBank:
	pop bc
	ld a, b
	ldh [rWBK], a
	ret

RestoreItemMenuPalettes::
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
.inBank2
	ld a, [W2_ItemMenuPalettesActive]
	and a
	jr z, RestoreItemMenuWRAMBank
	xor a
	ld [W2_ItemMenuPalettesActive], a
	ld [W2_BagSelectPalettesActive], a
	ld a, [W2_ItemMenuTileBasedPalettes]
	ld [W2_TileBasedPalettes], a
	ld hl, W2_ItemMenuSavedBgPalettes
	ld de, W2_BgPaletteData + ITEM_MENU_FIRST_SAVED_PAL * 8
	ld bc, ITEM_MENU_NUM_SAVED_PALS * 8
	call CopyData
	ld hl, W2_ItemMenuSavedPaletteMap
	ld de, W2_TilesetPaletteMap
	ld bc, $180
	call CopyData
	jr ItemMenuPalettesChanged

; A normal description replaces the TM row but leaves the icon visible.
; Restore only the type/category slots and assignments, never icon slot 6.
RestoreItemDescriptionPalettes::
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	ld a, [W2_ItemMenuPalettesActive]
	and a
	jr z, RestoreItemMenuWRAMBank
	call RestoreItemMenuTMPalettes
	jr ItemMenuPalettesChanged

; WRAM bank 2 selected; restore TM type/category slots and their tiles.
RestoreItemMenuTMPalettes:
	ld a, [W2_BagSelectPalettesActive]
	and a
	ret nz
	ld hl, W2_ItemMenuSavedTMPalettes
	ld de, W2_BgPaletteData + 4 * 8
	ld bc, 2 * 8
	call CopyData
	ld a, [W2_TileBasedPalettes]
	and a
	jr z, .staticMap
	ld hl, W2_ItemMenuSavedPaletteMap + $c9
	ld de, W2_TilesetPaletteMap + $c9
	ld bc, 4
	call CopyData
	ld hl, W2_ItemMenuSavedPaletteMap + $da
	ld de, W2_TilesetPaletteMap + $da
	ld bc, 6
	jp CopyData
.staticMap
	ld hl, W2_TilesetPaletteMap + 13 * SCREEN_WIDTH
	ld b, 7
.restoreCell
	call GetOriginalItemMenuPalette
	ld [hli], a
	dec b
	jr nz, .restoreCell
	ret

SetPal_BagPocketIcon::
	ld a, [wListMenuID]
	cp ITEMLISTMENU
	ret nz
	ld a, [wBagPocketsFlags]
	bit BIT_PRINT_INFO_BOX, a
	ret z
	ld c, a
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	call SaveItemMenuPalettes
	ld a, [W2_TileBasedPalettes]
	and a
	jr z, .staticMap
	ld hl, W2_TilesetPaletteMap + BAG_POCKET_ICON_TILE
	ld bc, BAG_POCKET_ICON_TILES
	ld a, 2
	call FillMemory
	jr .load
.staticMap
	ld hl, W2_TilesetPaletteMap + 2 * SCREEN_WIDTH
	lb bc, 4, 5
	ld a, 2
	call FillBox
.load
	ld d, PAL_YELLOWMON
	ld e, 2
	farcall LoadSGBPalette
	jp SetPal_BagFrame

PUSHS
SECTION "Bag SELECT Palette", ROMX, BANK[$1c]

DrawShopBuyMenuBackground::
	call HideSprites
	farcall DrawBagPocketIcon
	hlcoord 6, 1
	lb bc, 10, 12
	call DrawShopHorizontalRules
	hlcoord 0, 1
	lb bc, 3, 4
	call DrawShopHorizontalRules
	hlcoord 0, 1
	ld bc, SCREEN_WIDTH
	ld a, BAG_FRAME_TILE
	call FillMemory
	ld a, BAG_FRAME_TILE + 1
	ldcoord_a 5, 1
	hlcoord 5, 2
	ld de, SCREEN_WIDTH
	ld b, 11
	ld a, BAG_FRAME_TILE + 6
.shopDivider
	ld [hl], a
	add hl, de
	dec b
	jr nz, .shopDivider
	hlcoord 0, 5
	ld a, BAG_FRAME_TILE + 10
	ld [hli], a
	ld a, BAG_FRAME_TILE
	ld b, 4
.partyDivider
	ld [hli], a
	dec b
	jr nz, .partyDivider
	ld a, BAG_FRAME_TILE + 14
	ld [hl], a
	hlcoord 0, 6
	ld de, SCREEN_WIDTH
	ld b, 6
	ld a, BAG_FRAME_TILE + 16
.partyAreaDivider
	ld [hl], a
	add hl, de
	dec b
	jr nz, .partyAreaDivider
	ld a, [wStatusFlags5]
	push af
	set BIT_NO_TEXT_DELAY, a
	ld [wStatusFlags5], a
	hlcoord 12, 0
	ld de, wPlayerMoney
	ld c, 3 | LEADING_ZEROES | MONEY_SIGN
	call PrintBCDNumber
	pop af
	ld [wStatusFlags5], a
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	call SaveItemMenuPalettes
	xor a
	ld c, a
	; The shared exit consumes the saved bank, so this must be a tail jump.
	jp SetPal_BagFrame

DrawShopHorizontalRules:
	push hl
	ld a, "─"
	ld d, c
	inc d
	inc d
.topRow
	ld [hli], a
	dec d
	jr nz, .topRow
	pop hl
	ld de, SCREEN_WIDTH
	inc b
.bottomRowPosition
	add hl, de
	dec b
	jr nz, .bottomRowPosition
	ret

DrawShopPartyPreviewBackground::
	ld a, [wCurItem]
	cp HM01
	jr c, .regularItem
	cp TM01 + NUM_TMS
	jr nc, .regularItem
	ld d, 0
	ld a, " "
	jr .fill
.regularItem
	ld d, 1
	ld a, BAG_FRAME_TILE + 5
.fill
	push de
	hlcoord 1, 6
	lb bc, 6, 4
	call FillBox
	pop de
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	ld a, [W2_TileBasedPalettes]
	and a
	jp nz, ItemMenuPalettesChanged
	ld hl, W2_TilesetPaletteMap + 6 * SCREEN_WIDTH + 1
	ld a, d
	and a
	jr z, .restorePalettes
	lb bc, 6, 4
	ld a, 7
	call FillBox
	jp ItemMenuPalettesChanged
.restorePalettes
	ld b, 6
.row
	push bc
	push hl
	ld b, 4
.cell
	call GetOriginalItemMenuPalette
	ld [hli], a
	dec b
	jr nz, .cell
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	pop bc
	dec b
	jr nz, .row
	jp ItemMenuPalettesChanged

DrawItemMenuDescriptionBorder::
	ld a, [wListMenuID]
	cp PRICEDITEMLISTMENU
	jr nz, .boxed
	; Sell quantity menus reuse the priced-list ID but keep their boxed panel.
	ld a, [wPrintItemPrices]
	and a
	jr nz, .shop
.boxed
	hlcoord 0, 12
	lb bc, 4, 18
	jp TextBoxBorder
.shop
	hlcoord 0, 13
	lb bc, 4, SCREEN_WIDTH
	call ClearScreenArea
	hlcoord 0, 12
	ld bc, SCREEN_WIDTH
	ld a, BAG_FRAME_TILE
	call FillMemory
	ld a, BAG_FRAME_TILE + 8
	ldcoord_a 0, 12
	ld a, BAG_FRAME_TILE + 1
	ldcoord_a 5, 12
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	ld a, [W2_TileBasedPalettes]
	and a
	jr nz, .paletteReady
	ld hl, W2_TilesetPaletteMap + 12 * SCREEN_WIDTH
	ld bc, SCREEN_WIDTH
	ld a, 7
	call FillMemory
.paletteReady
	jp ItemMenuPalettesChanged

; Bank 2 is selected and the caller's bank is already on its stack.
SetPal_BagFrame:
	ld a, [W2_TileBasedPalettes]
	and a
	jr z, .staticMap
	ld hl, W2_TilesetPaletteMap + BAG_FRAME_TILE
	ld bc, BAG_FRAME_TILES
	ld a, 7
	call FillMemory
	jr .load
.staticMap
	ld hl, wTileMap
	ld de, W2_TilesetPaletteMap
	ld bc, 13 * SCREEN_WIDTH
.cell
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
	jr nz, .cell
.load
	pop bc
	push bc
	ld a, [wListMenuID]
	cp PRICEDITEMLISTMENU
	jr z, .shopPalette
	ld a, c
	and (1 << BIT_KEY_ITEMS_POCKET) | (1 << BIT_TM_HM_POCKET)
	ld c, a
	ld b, 0
	ld hl, .palettes
	add hl, bc
	ld d, [hl]
	jr .loadPalette
.shopPalette
	ld d, PAL_INDIGO
.loadPalette
	ld e, 7
	farcall LoadSGBPalette
	jp ItemMenuPalettesChanged
.palettes
	db PAL_GREENMON, PAL_MEWMON, PAL_PURPLEMON

; Slot 4 preserves any existing users of slot 3 while the key pocket is open.
SetPal_BagSelectMarker::
	ld a, [wListMenuID]
	cp ITEMLISTMENU
	ret nz
	ld a, [wBagPocketsFlags]
	bit BIT_PRINT_INFO_BOX, a
	ret z
	ld c, a
	res 7, c
	ld a, [wIsInBattle]
	and a
	jr z, .battleStateReady
	set 7, c
.battleStateReady
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	ld a, c
	bit BIT_KEY_ITEMS_POCKET, a
	jp z, .leaveKeyPocket
	call SaveItemMenuPalettes
	ld a, [W2_BagSelectPalettesActive]
	and a
	jr nz, .setMarker
	call RestoreItemMenuTMPalettes
	ld hl, W2_ItemMenuSavedBgPalettes + 8
	ld de, W2_BgPaletteData + 4 * 8
	ld bc, 8
	call CopyData
	ld hl, W2_TilesetPaletteMap
	ld bc, $180
.replaceSlot
	ld a, [hl]
	cp 3
	jr nz, .nextSlot
	ld [hl], 4
.nextSlot
	inc hl
	dec bc
	ld a, b
	or c
	jr nz, .replaceSlot
	xor a
	ld [W2_BagSelectPaletteCell + 1], a
	ld [W2_BagSelectPaletteCell + 3], a
	inc a
	ld [W2_BagSelectPalettesActive], a
	pop bc
	push bc
	bit 7, c
	jr z, .loadMarkerPalette
	inc a
	ld [W2_BagSelectPalettesActive], a
	jr .setMarker
.loadMarkerPalette
	ld d, PAL_REDTEXT
	ld e, 3
	farcall LoadSGBPalette
.setMarker
	ld a, [W2_TileBasedPalettes]
	and a
	jr z, .staticMap
	ld hl, W2_TilesetPaletteMap + BAG_EXP_ALL_ICON_TILE
	ld a, 3
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a
	jp ItemMenuPalettesChanged
.staticMap
	call RestoreBagSelectPaletteCells
	hlcoord 0, 2
	ld bc, 10 * SCREEN_WIDTH
	ld de, W2_BagSelectPaletteCell
.findMarker
	ld a, [hli]
	cp BAG_EXP_ALL_ICON_TILE
	jr z, .foundMarker
	cp BAG_SELECT_ICON_TILE
	jr z, .foundMarker
.nextMarker
	dec bc
	ld a, b
	or c
	jr nz, .findMarker
	jp ItemMenuPalettesChanged
.foundMarker
	push hl
	push bc
	dec hl
	ld bc, W2_TilesetPaletteMap - wTileMap
	add hl, bc
	ld a, l
	ld [de], a
	inc de
	ld a, h
	ld [de], a
	inc de
	ld a, 3
	ld [hli], a
	ld [hl], a
	pop bc
	pop hl
	ld a, e
	cp LOW(W2_BagSelectPaletteCellEnd)
	jr nz, .nextMarker
	jp ItemMenuPalettesChanged
.leaveKeyPocket
	ld a, [W2_ItemMenuPalettesActive]
	and a
	jp z, RestoreItemMenuWRAMBank
	ld a, [W2_BagSelectPalettesActive]
	and a
	jp z, RestoreItemMenuWRAMBank
	call RestoreBagSelectPaletteCells
	ld hl, W2_TilesetPaletteMap
	ld de, W2_ItemMenuSavedPaletteMap
	ld bc, $180
.restoreSlot
	ld a, [de]
	cp 3
	jr nz, .nextRestore
	ld a, [hl]
	cp 4
	jr nz, .nextRestore
	ld [hl], 3
.nextRestore
	inc hl
	inc de
	dec bc
	ld a, b
	or c
	jr nz, .restoreSlot
	ld a, [W2_TileBasedPalettes]
	and a
	jr z, .restoreColors
	ld hl, W2_ItemMenuSavedPaletteMap + BAG_EXP_ALL_ICON_TILE
	ld de, W2_TilesetPaletteMap + BAG_EXP_ALL_ICON_TILE
	ld bc, 4
	call CopyData
.restoreColors
	ld hl, W2_ItemMenuSavedBgPalettes + 8
	ld de, W2_BgPaletteData + 3 * 8
	ld bc, 2 * 8
	call CopyData
	xor a
	ld [W2_BagSelectPalettesActive], a
	jp ItemMenuPalettesChanged

; Restore the previous marker cells after the list has been redrawn.
RestoreBagSelectPaletteCells:
	ld de, W2_BagSelectPaletteCell
	ld c, 2
.nextCell
	ld a, [de]
	ld l, a
	inc de
	ld a, [de]
	and a
	jr z, .cellRestored
	ld h, a
	xor a
	ld [de], a
	ld b, 2
.loop
	call GetOriginalItemMenuPalette
	cp 3
	jr nz, .store
	ld a, 4
.store
	ld [hli], a
	dec b
	jr nz, .loop
.cellRestored
	inc de
	dec c
	jr nz, .nextCell
	ret

; Publish the battle badge color after the new pocket has reached the screen.
FinishBattleBagSelectPalette:
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	ld a, [W2_BagSelectPalettesActive]
	cp 2
	jp nz, RestoreItemMenuWRAMBank
	dec a
	ld [W2_BagSelectPalettesActive], a
	ld d, PAL_REDTEXT
	ld e, 3
	farcall LoadSGBPalette
	jp ItemMenuPalettesChanged

; Keep this in the bank $1c palette section, away from fixed-address code.
; CANCEL clears the item preview, but the pocket graphic remains.
RestoreItemMenuCursorPalettes::
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	ld a, [W2_BagPocketTilesActive]
	and a
	jp z, RestoreItemMenuPalettes.inBank2
	ld a, [W2_ItemMenuPalettesActive]
	and a
	jp z, RestoreItemMenuWRAMBank
	call RestoreItemMenuTMPalettes
	ld hl, W2_ItemMenuSavedIconPalette
	ld de, W2_BgPaletteData + 6 * 8
	ld bc, 8
	call CopyData
	ld a, [W2_TileBasedPalettes]
	and a
	jr z, .staticMap
	ld hl, W2_ItemMenuSavedPaletteMap + ITEM_MENU_ICON_TILE
	ld de, W2_TilesetPaletteMap + ITEM_MENU_ICON_TILE
	ld bc, ITEM_ICON_TILES
	call CopyData
	jr .refresh
.staticMap
	ld hl, W2_TilesetPaletteMap + 8 * SCREEN_WIDTH + 1
	ld b, 3
	ld a, [wListMenuID]
	cp PRICEDITEMLISTMENU
	jr nz, .row
	ld hl, W2_TilesetPaletteMap + 2 * SCREEN_WIDTH + 1
.row
	push bc
	push hl
	ld b, 3
.column
	call GetOriginalItemMenuPalette
	ld [hli], a
	dec b
	jr nz, .column
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	pop bc
	dec b
	jr nz, .row
.refresh
	jp ItemMenuPalettesChanged

POPS

; hl = screen palette-map cell, WRAM bank 2 selected; preserves bc/de/hl.
GetOriginalItemMenuPalette:
	push hl
	push bc
	ld a, [W2_ItemMenuTileBasedPalettes]
	and a
	ld bc, W2_ItemMenuSavedPaletteMap - W2_TilesetPaletteMap
	jr z, .staticMap
	ld bc, wTileMap - W2_TilesetPaletteMap
	add hl, bc
	ld c, [hl]
	ld b, 0
	ld hl, W2_ItemMenuSavedPaletteMap
.staticMap
	add hl, bc
	ld a, [hl]
	pop bc
	pop hl
	ret

; hl: starting address
; a: pal number
; b: number of rows
; c: number of columns
FillBox:
	push af
	ld a, SCREEN_WIDTH
	sub c
	ld e, a
	ld d, 0
	pop af
	push bc
.loop
	ld [hli], a
	dec c
	jr nz, .loop
	add hl, de
	pop bc
	dec b
	push bc
	jr nz, .loop
	pop bc
	ret

; Load town map
SetPal_TownMap:
	CALL_INDIRECT RestoreOverworldSpritePalettes
	ld a, [wWalkBikeSurfState]
	cp a, 2
	jr z, .surfMap
	; Capture both halves before selecting palette WRAM, which hides player data.
	ld e, 0
	farcall GetPlayerOverworldTilePalette
	ld a, e
	push af
	ld e, UNDER_GRASS
	farcall GetPlayerOverworldTilePalette
	pop af
	ld d, a
	ld a, 2
	ldh [rSVBK], a
	ld hl, W2_SpritePaletteMap
	ld a, d
	ld [hli], a
	ld [hli], a
	ld a, e
	ld [hli], a
	ld [hli], a
	jr .playerMapDone
.surfMap
	ld a, 2
	ldh [rSVBK], a
	farcall GetSurfingMonSpriteData
	ld a, l
	ld hl, W2_SpritePaletteMap
	ld bc, $4
	call FillMemory
.playerMapDone
	push hl
	farcall GetFlyingMonSpriteData
	ld a, l
	pop hl
	ld bc, $4
	call FillMemory

	; The town map fades in OBP0 only, so every sprite palette must use it.
	xor a
	ld [W2_UseOBP1], a

	ld d, PAL_TOWNMAP
	ld e, 0
	farcall LoadSGBPalette

	ld d, PAL_TOWNMAP2
	ld e, 1
	farcall LoadSGBPalette

	ld a, 1
	ld [W2_TileBasedPalettes], a

	ld hl, W2_TilesetPaletteMap
	ld bc, $100
	xor a
	call FillMemory

	; Give tile $65 a different color
	ld hl, W2_TilesetPaletteMap + $65
	ld [hl], 1

	xor a
	ldh [rWBK], a
	ret

; Status screen
SetPal_StatusScreen:
	ld a, [wCurPartySpecies]
	cp NUM_POKEMON_INDEXES + 1
	jr c, .pokemon
	ld a, $1 ; not pokemon
.pokemon
	call DeterminePaletteID
	ld b, a

	ld a, 2
	ldh [rWBK], a

	push bc

	; Load Lifebar palette
	ld a, [wStatusScreenHPBarColor]
	add PAL_GREENBAR
	ld d, a
	ld e, 1
	farcall LoadSGBPalette

IF GEN_2_GRAPHICS
	ld d, PAL_EXP
	ld e, 4
	farcall LoadSGBPalette
ENDC

	; Load pokemon palette
	pop af
	ld d, a
	ld e, 0
	farcall LoadSGBPalette

IF GEN_2_GRAPHICS
	; Load palettes for the type icons shown in the status screen.
	ld a, [wCurPartySpecies]
	ld [wCurSpecies], a
	call GetMonHeader

	ld a, [wMonHType1]
	ld hl, MoveTypeExpBarPalette
	ld c, a
	ld b, 0
	add hl, bc
	ld d, [hl]
	ld e, 5 ; Keep type palettes separate from slot 2 used by picture accents.
	farcall LoadSGBPalette

	ld a, [wMonHType2]
	ld hl, MoveTypeExpBarPalette
	ld c, a
	ld b, 0
	add hl, bc
	ld d, [hl]
	ld e, 6
	farcall LoadSGBPalette
ENDC

	; Set palette map
	xor a
	ld [W2_TileBasedPalettes], a
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a

	; Set everything to the lifebar palette
	ld hl, W2_TilesetPaletteMap
	ld bc, 18 * 20
	ld d, 1
.fillLoop
	ld [hl], d
	inc hl
	dec bc
	ld a, b
	or c
	jr nz, .fillLoop

	; Set upper-left to pokemon's palette
	ld hl, W2_TilesetPaletteMap
	ld de, 20 - 8
	ld b, 7
	xor a
.drawRow
	ld c, 8
.palLoop
	ld [hli], a
	dec c
	jr nz, .palLoop
	add hl, de
	dec b
	jr nz, .drawRow

IF GEN_2_GRAPHICS
	; Player exp bar
	ld hl, W2_TilesetPaletteMap + 11 + 5 * SCREEN_WIDTH
	ld b, 8
	ld a, 4
.expLoop
	ld [hli], a
	dec b
	jr nz, .expLoop

	; Match the status-screen type icon rows to their type palette slots.
	ld hl, W2_TilesetPaletteMap + 10 * SCREEN_WIDTH + 2
	ld b, 8
	ld a, 5
.type1IconPaletteLoop
	ld [hli], a
	dec b
	jr nz, .type1IconPaletteLoop

	ld a, [wMonHType1]
	ld b, a
	ld a, [wMonHType2]
	cp b
	jr z, .noType2IconPalette
	ld hl, W2_TilesetPaletteMap + 12 * SCREEN_WIDTH + 2
	ld b, 8
	ld a, 6
.type2IconPaletteLoop
	ld [hli], a
	dec b
	jr nz, .type2IconPaletteLoop
.noType2IconPalette
ENDC

	; Set the pokemon's picture extra palette
	ld a, [wCurPartySpecies]
	ld b, a
	ld a, PIC_CONTEXT_STATUS
	ld hl, PokemonPicPaletteRects
	call ApplyPokemonPicPaletteRects

	; Page changes keep BGP unchanged, so explicitly refresh the restored palettes.
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	xor a
	ldh [rWBK], a
	ret

; Show pokedex data
SetPal_Pokedex:
	ld a, [wCurPartySpecies]
	call DeterminePaletteID
	ld d, a
	ld e, 0

	ld a, 2
	ldh [rWBK], a

	farcall LoadSGBPalette

IF DEF(_BLUE)
	ld d, PAL_BLUEMON
ELSE
	ld d, PAL_REDMON
ENDC
	ld e, 1
	farcall LoadSGBPalette

IF GEN_2_GRAPHICS
	; Load the palettes for this Pokémon's two types into separate slots.
	ld a, [wCurPartySpecies]
	ld [wCurSpecies], a
	call GetMonHeader

	ld a, [wMonHType1]
	ld hl, MoveTypeExpBarPalette
	ld c, a
	ld b, 0
	add hl, bc
	ld d, [hl]
	ld e, 5 ; Keep type palettes separate from slot 2 used by picture accents.
	farcall LoadSGBPalette

	ld a, [wMonHType2]
	ld hl, MoveTypeExpBarPalette
	ld c, a
	ld b, 0
	add hl, bc
	ld d, [hl]
	ld e, 6
	farcall LoadSGBPalette
ENDC

	ld bc, 20 * 18
	ld hl, W2_TilesetPaletteMap
	ld d, 1
.palLoop
	ld [hl], d
	inc hl
	dec bc
	ld a, b
	or c
	jr nz, .palLoop

	ld hl, W2_TilesetPaletteMap + 21
	ld de, 20 - 8
	ld b, 7
	xor a
.pokeLoop
	ld c, 8
.pokeInnerLoop
	ld [hli], a
	dec c
	jr nz, .pokeInnerLoop
	add hl, de
	dec b
	jr nz, .pokeLoop

IF GEN_2_GRAPHICS
	; Full-width badges occupy the two type rows to the left of the stats.
	ld hl, W2_TilesetPaletteMap + 11 * SCREEN_WIDTH + 2
	ld b, 8
	ld a, 5
.type1IconPaletteLoop
	ld [hli], a
	dec b
	jr nz, .type1IconPaletteLoop

	ld a, [wMonHType1]
	ld b, a
	ld a, [wMonHType2]
	cp b
	jr z, .noType2IconPalette
	ld hl, W2_TilesetPaletteMap + 14 * SCREEN_WIDTH + 2
	ld b, 8
	ld a, 6
.type2IconPaletteLoop
	ld [hli], a
	dec b
	jr nz, .type2IconPaletteLoop
.noType2IconPalette
ENDC

    ; Accent tiles, relative to the Pokédex picture area.
    call ApplyPokedexPicAccents

	CALL_INDIRECT ClearSpritePaletteMap

	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	xor a
	ld [W2_TileBasedPalettes], a

	;xor a
	ldh [rWBK], a
	ret

; Applies the picture accents for wCurPartySpecies. Requires WRAM bank 2.
ApplyPokedexPicAccents:
	ld a, [wCurPartySpecies]
	ld b, a
	ld a, PIC_CONTEXT_POKEDEX
	ld hl, PokemonPicPaletteRects
	jp ApplyPokemonPicPaletteRects

; Slots
SetPal_Slots:
	ld a, 2
	ldh [rWBK], a

	ld d, PAL_SLOTS1
	ld e, 0
	farcall LoadSGBPalette
	ld d, PAL_SLOTS2
	ld e, 1
	farcall LoadSGBPalette
	ld d, PAL_SLOTS3
	ld e, 2
	farcall LoadSGBPalette
	ld d, PAL_SLOTS4
	ld e, 3
	farcall LoadSGBPalette
	ld d, PAL_SLOTS5
	ld e, 4
	farcall LoadSGBPalette

	ld hl, SlotPaletteMap
	ld a, BANK(SlotPaletteMap)
	ld de, W2_TilesetPaletteMap
	ld bc, 20 * 18
	call FarCopyData

	ld a, 3
	ld [W2_StaticPaletteMapChanged], a

	xor a
	ld [W2_TileBasedPalettes], a

	; Manage sprites

	CALL_INDIRECT LoadAttackSpritePalettes

	xor a
	ld [W2_UseOBP1], a

	ld hl, SlotSpritePaletteMap
	ld a, BANK(SlotSpritePaletteMap)
	ld de, W2_SpritePaletteMap
	ld bc, $18
	call FarCopyData

	xor a
	ldh [rWBK], a
	
	; Wait 3 frames to allow tilemap updates to apply.
	; Prevents garbage from appearing when the slots machine open.
	jp Delay3

; Titlescreen with cycling pokemon
SetPal_TitleScreen:
	ld a, [wWhichTrade] ; Get the pokemon on the screen
	call DeterminePaletteID
	ld d, a
	ld e, 0

	ld a, 2
	ldh [rWBK], a

	farcall LoadSGBPalette

	ld d, PAL_LOGO2 ; Title logo
	ld e, 1
	farcall LoadSGBPalette

	ld d, PAL_LOGO1
	ld e, 2
	farcall LoadSGBPalette

	ld d, PAL_BLACK
	ld e, 3
	farcall LoadSGBPalette

IF GEN_2_GRAPHICS
	ld d, PAL_HERO
ELSE
	ld d, PAL_REDMON
ENDC
	ld e, 0
	farcall LoadSGBPalette_Sprite

	; Start drawing the palette map

	; Pokemon logo
	ld hl, W2_TilesetPaletteMap
	ld a, 1
	ld b, 8
.logo2Loop
	ld c, 20
.logo2InnerLoop
	ld [hli], a
	dec c
	jr nz, .logo2InnerLoop
	dec b
	jr nz, .logo2Loop

	; "Red/Blue Version"
	ld bc, 20
	ld a, 2
	call FillMemory

	; Set the text at the bottom to grey
	ld hl, W2_TilesetPaletteMap + 17 * 20
	ld bc, 20
	ld a, 3
	call FillMemory

	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	xor a
	ld [W2_TileBasedPalettes], a

	ld a, 1
	ld [W2_ForceBGPUpdate], a ; Palettes must be redrawn

	;ld a, 1
	ldh [rWBK], a

	; This fixes the text at the bottom being the wrong color for a second or so.
	; It's a real hack, but the game's using two vram maps at once, and the color code
	; will only update one of them.
	; I'm not sure why this didn't used to be a problem...
	di
	ld a, 1
	ldh [rVBK], a
.vblankWait
	ldh a, [rLY]
	cp $90
	jr nz, .vblankWait

	ld hl, $9c00 + 9 * 32
	ld bc, 20
	ld a, 3
	call FillMemory

	xor a
	ldh [rVBK], a
	ei

	; Execute custom command 0e after titlescreen to clear colors.
	ld a, SET_PAL_OAK_INTRO
	ld [wDefaultPaletteCommand], a
	ret

; Called during the intro
SetPal_NidorinoIntro:
	ld a, 2
	ldh [rWBK], a

IF GEN_2_GRAPHICS
	ld d, PAL_NIDORINO
ELSE
	ld d, PAL_PURPLEMON
ENDC
	ld e, 0
	farcall LoadSGBPalette_Sprite

	ld d, PAL_PURPLEMON
	ld e, 0
	farcall LoadSGBPalette

	ld a, 1
	ld [W2_ForceOBPUpdate], a
	ld [W2_ForceBGPUpdate], a ; Palettes must be redrawn

	xor a
	ldh [rWBK], a
	ret

; used mostly for menus and the Oak intro, pokedex screen
SetPal_Generic:
	ld a, 2
	ldh [rWBK], a

	ld d, PAL_REDBAR ; Red lifebar color (for pokeballs)
	ld e, 0
	push de
	farcall LoadSGBPalette
	pop de
	inc e
	farcall LoadSGBPalette ; Load it into the second slot as well. Prevents a minor glitch.

	ld bc, 20 * 18
	ld hl, W2_TilesetPaletteMap
	xor a
	call FillMemory

	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	xor a
	ld [W2_TileBasedPalettes], a

	ld a, 1
	ld [W2_ForceBGPUpdate], a

	;xor a
	ldh [rWBK], a
	ret

SetPal_LearnsetPage:
	ld a, [wOnSGB]
	and a
	ret z
	ld a, [wLearnsetPage]
	ld e, a
	ld d, 0
	ld hl, .palettes
	add hl, de
	ld d, [hl]
	; Only replace slot 0; the species-colored icon uses slot 1.
	ld e, 0
	farcall LoadSGBPalette

	; The stack is in switchable WRAM, so keep the old bank in a register.
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	ld a, b
	ldh [rWBK], a
	ret

.palettes
	db PAL_VIRIDIAN, PAL_LAVENDER, PAL_INDIGO

SetPal_LearnsetMonIcon:
	ld a, [wOnSGB]
	and a
	ret z
	ld a, [wPokedexNum]
	push af
	call DeterminePaletteID
	ld d, a
	pop af
	ld [wPokedexNum], a
	ld e, 1
	farcall LoadSGBPalette

	ld hl, W2_TilesetPaletteMap + 1
	ld c, 1
	jr SetPal_MenuIcon

SetPal_LearnsetEvolutionIcon:
	ld a, [wOnSGB]
	and a
	ret z
	ld a, [wPokedexNum]
	call DeterminePaletteID
	ld d, a
	jr SetPal_EvolutionIcon

SetPal_UnknownEvolutionIcon:
	ld a, [wOnSGB]
	and a
	ret z
	ld d, PAL_GRAYMON
SetPal_EvolutionIcon:
	ld a, [wLearnsetIndex]
	add 2
	ld e, a
	farcall LoadSGBPalette
	ld a, [wLearnsetIndex]
	ld hl, W2_TilesetPaletteMap + 7 * SCREEN_WIDTH + 1
	ld bc, 4 * SCREEN_WIDTH
	call AddNTimes
	ld a, [wLearnsetIndex]
	add 2
	ld c, a
	jr SetPal_MenuIcon

ClearPal_LearnsetEvolutionIcons:
	ld a, [wOnSGB]
	and a
	ret z
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	ld hl, W2_TilesetPaletteMap + 7 * SCREEN_WIDTH + 1
	lb bc, 10, 2
	xor a
	call FillBox
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	pop af
	ldh [rWBK], a
	ret

PUSHS
SECTION "Movedex Palettes", ROMX, BANK[$1c]

; Keep the type and category colors separate from the Movedex menu palette.
SetPal_Movedex:
	ASSERT BANK(SetPal_Movedex) == BANK(GetBattleInfoTypePalette)
	ASSERT BANK(SetPal_Movedex) == BANK(LoadMoveCategoryPaletteAt)
	ld a, [wOnSGB]
	and a
	ret z
	ld d, PAL_TOWNMAP
	ld e, 0
	farcall LoadSGBPalette

	ld a, [wPlayerMoveType]
	ld d, a
	call GetBattleInfoTypePalette
	ld e, 5
	farcall LoadSGBPalette

	ld a, [wPlayerMoveCategory]
	ld e, 6
	call LoadMoveCategoryPaletteAt

	; Preserve the WRAM bank before pushing, since the stack is banked too.
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	ld hl, W2_TilesetPaletteMap + 4 * SCREEN_WIDTH + 2
	ld bc, 8
	ld a, 5
	call FillMemory
	ld hl, W2_TilesetPaletteMap + 4 * SCREEN_WIDTH + 14
	ld bc, 4
	ld a, 6
	call FillMemory
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	pop af
	ldh [rWBK], a
	ret

SetPal_DexNav:
	ld a, [wOnSGB]
	and a
	ret z
	lb de, PAL_TOWNMAP, 0
	farcall LoadSGBPalette
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	ld hl, W2_TilesetPaletteMap
	ld bc, $180
	xor a
	call FillMemory
	ld [W2_TileBasedPalettes], a
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	pop af
	ldh [rWBK], a
	ret

SetPal_DexNavCategory:
	ld a, [wOnSGB]
	and a
	ret z
	ld a, [wDexNavCategory]
	ld d, PAL_TOWNMAP
	and a
	jr z, .load
	ld d, PAL_BLUEMON
	dec a
	jr z, .load
	ld d, PAL_REDMON
.load
	ld e, 0
	farcall LoadSGBPalette
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	ld a, b
	ldh [rWBK], a
	ret

POPS

; HL = top-left palette-map address, C = palette slot for a 2x2 BG icon.
SetPal_MenuIcon:
	; The stack is in switchable WRAM, so keep the old bank in a register.
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	ld a, c
	lb bc, 2, 2
	call FillBox
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	pop af
	ldh [rWBK], a
	ret

SetPal_DexNavUnknownIcon:
	farcall IsDexNavInPokemonTower
	jr c, SetPal_GhostMonIconSprite
	ld a, PAL_BLACK
	jr SetMonIconSpritePalette

SetPal_GhostMonIconSprite:
	ld a, PAL_GASTLY
	jr SetMonIconSpritePalette

; wPokedexNum = dex number, de = first of the icon's eight sprite tiles.
; Each visible row has its own palette; slot 0 remains available to other sprites.
SetPal_MonIconSprite:
	ld a, [wPokedexNum]
	ld hl, MonsterPalettes
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hl]

; a = palette ID, de = 128-byte-aligned icon destination in vSprites.
SetMonIconSpritePalette:
	push af
	ld a, [wOnSGB]
	and a
	jr z, .skip
	ld a, d
	sub HIGH(vSprites)
	cp PARTY_LENGTH / 2
	jr nc, .skip ; Learnset icons use background tiles.
	; Two icons fit in each VRAM page; palette slots are row + 1.
	ASSERT LOW(vSprites) == 0 && 8 tiles == $80
	add a
	ld c, a
	ld a, e
	rlca
	and 1
	or c
	inc a
	ld e, a
	dec a
	add a
	add a
	add a
	ld c, a ; first of the row's eight tile-to-palette assignments
	pop af
	ld d, a
	push bc
	push de
	farcall LoadSGBPalette_Sprite
	pop de
	pop bc

	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	ld hl, W2_SpritePaletteMap
	ld b, 0
	add hl, bc
	ld a, e
	ld bc, 8
	call FillMemory
	ld a, 1
	ld [W2_ForceOBPUpdate], a
	ld a, e
	cp 4
	jr c, .restoreBank
	xor a
	ld [W2_UseOBP1], a ; Rows using palettes 4-6 must follow OBP0.
.restoreBank
	pop af
	ldh [rWBK], a
	ret
.skip
	pop af
	ret

; wTempByteValue = override palette, de = the icon's destination in vSprites.
SetPal_MoveTeachingMonIcon::
	ld a, [wTempByteValue]
	jp SetMonIconSpritePalette

ReloadPCMonIconPalettes:
	ld a, [wListScrollOffset]
	jr ReloadMonIconPalettes

ReloadPartyMonIconPalettes:
	xor a
; Both PC sides draw party icons; only their starting party index differs.
ReloadMonIconPalettes:
	ld c, a
	ld b, 0
	ld hl, wPartySpecies
	add hl, bc
	ld a, [wPokedexNum]
	push af
	ld de, vSprites
	ASSERT PC_LIST_VISIBLE_ROWS == PARTY_LENGTH
	ld b, PARTY_LENGTH
.loop
	ld a, [hli]
	cp -1
	jr z, .done
	push hl
	push bc
	push de
	ld [wPokedexNum], a
	predef IndexToPokedex
	pop de
	push de
	call SetPal_MonIconSprite
	pop de
	pop bc
	pop hl
	ld a, e
	add 8 tiles
	ld e, a
	jr nc, .next
	inc d
.next
	dec b
	jr nz, .loop
.done
	pop af
	ld [wPokedexNum], a
	ret

; Loading a map. Called when first loading, and when transitioning between maps.
SetPal_Overworld:
	call LoadOverworldPalettes

	; Wait 2 frames before updating palettes (if LCD is on)
	ldh a, [rLCDC]
	and LCDC_ON
	jr z, .doneDelay
	ld c, 2
	call DelayFrames
.doneDelay:
	jr FinishOverworldPalettes

; Connected maps keep the existing tilemap visible; no menu redraw needs to settle.
SetPal_MapConnection:
	call LoadOverworldPalettes

FinishOverworldPalettes:
	ld a, 2
	ldh [rWBK], a

	; Signal to refresh palettes
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	ld [W2_ForceOBPUpdate], a

	xor a
	ldh [rWBK], a

	ld a, SET_PAL_OVERWORLD
	ld [wDefaultPaletteCommand], a
	ret

LoadOverworldPalettes:
	ld a, 2
	ldh [rWBK], a
	dec a ; ld a, 1
	ld [W2_TileBasedPalettes], a

	CALL_INDIRECT RestoreOverworldSpritePalettes

	xor a
	ldh [rWBK], a

	CALL_INDIRECT LoadTilesetPalette
	ret

; Open pokemon menu
SetPal_PartyMenu:
	ld a, 2
	ldh [rWBK], a

	ld d, PAL_GREENBAR ; Filler for palette 0 (technically, green)
	ld e, 0
	farcall LoadSGBPalette
	ld d, PAL_GREENBAR
	ld e, 1
	farcall LoadSGBPalette
	ld d, PAL_YELLOWBAR
	ld e, 2
	farcall LoadSGBPalette
	ld d, PAL_REDBAR
	ld e, 3
	farcall LoadSGBPalette

	ld b, 9 ; there are only 6 pokemon but iterate 9 times to fill the whole screen
	ld hl, wPartyMenuHPBarColors
	ld de, W2_TilesetPaletteMap
.loop
	ld a, [hli]
	and 3
	inc a

	ld c, 40
.loop2
	ld [de], a
	inc de
	dec c
	jr nz, .loop2

	dec b
	jr nz, .loop

	CALL_INDIRECT ClearSpritePaletteMap

	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	xor a
	ld [W2_TileBasedPalettes], a
	ld [W2_UseOBP1], a
	ldh [rWBK], a
	jp ReloadPartyMonIconPalettes


; used when a Pokemon is the only thing on the screen
; such as evolution, trading and the Hall of Fame
; Evolution / Hall of Fame
;
; Takes parameter 'c' from 0-2.
; 0: calculate palette based on loaded pokemon
; 1: make palettes black
; 2: previously used during trades, now unused.
SetPal_PokemonWholeScreen:
	ld a, c
	dec a
	ld a, PAL_BLACK
	jr z, .loadPalette
	ld a, c
	cp 2
	ld a, PAL_MEWMON
	jr z, .loadPalette
	ld a, [wWholeScreenPaletteMonSpecies]
	; Use the "BackSprite" version for the player sprite in the hall of fame.
	call DetermineBackSpritePaletteID

.loadPalette
	ld d, a
	ld a, 2
	ldh [rWBK], a

	ld e, 0
	farcall LoadSGBPalette

	ld d, PAL_MEWMON
	ld e, 1
	push de
.loop
	farcall LoadSGBPalette
	pop de
	ld a, e
	inc a
	ld e, a
	push de
	cp 8
	jr nz, .loop
	pop de

	ld d, PAL_MEWMON
	ld e, 0
	push de
.loop_sprites
	farcall LoadSGBPalette_Sprite
	pop de
	ld a, e
	inc a
	ld e, a
	push de
	cp 8
	jr nz, .loop_sprites
	pop de

	xor a
	ld [W2_TileBasedPalettes], a
	ld hl, W2_TilesetPaletteMap
	ld bc, 20 * 18
	call FillMemory

	inc a ; ld a, 1
	ld [W2_ForceBGPUpdate], a ; Refresh palettes
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a

	; After the routine clears W2_TilesetPaletteMap to palette 0:
	; Use slot 1 for the accent (the routine initially fills it with PAL_MEWMON).
	ld a, [wWholeScreenPaletteMonSpecies]
	ld b, a
	ld a, PIC_CONTEXT_EVOLUTION
	ld hl, PokemonPicPaletteRects
	call ApplyPokemonPicPaletteRects

	xor a
	ldh [rWBK], a
	ret


; Called as the game starts up
SetPal_GameFreakIntro:
	ld a, $02
	ldh [rWBK], a

	; Load "INTRO_GRAY" palette from map_palettes.asm
	ld hl, MapPalettes + INTRO_GRAY * 4
	ld a, BANK(MapPalettes)
	ld de, W2_BgPaletteData
	ld bc, $08
	call FarCopyData

	; Palette 0 used by logo; palettes 4-7 used by sparkles
	ld d, PAL_GAMEFREAK
	ld e, 0
	farcall LoadSGBPalette_Sprite

	ld d, PAL_REDMON
	ld e, 4
	farcall LoadSGBPalette_Sprite

	ld d, PAL_BLUEMON
	ld e, 5
	farcall LoadSGBPalette_Sprite

	ld d, PAL_GAMEFREAK
	ld e, 6
	farcall LoadSGBPalette_Sprite

	ld d, PAL_VIRIDIAN ; PAL_GREENMON
	ld e, 7
	farcall LoadSGBPalette_Sprite

	; Set the star to use palette 6
	ld a, 6
	ld hl, W2_SpritePaletteMap + $a0
	ld [hli], a
	ld [hli], a
	; Set the sparkles underneath the logo to all use different palettes (4-7)
	ld [hl], 10

	; Everything else will use palette 0 by default

	; Use OBP1 just for the shooting star
	ld a, 1
	ld [W2_UseOBP1], a

	xor a
	ldh [rWBK], a
	ret

; Trainer card
SetPal_TrainerCard:
	farcall GetPlayerPalettes ; d = pic palette, h = card border palette
	ld a, 2
	ldh [rSVBK], a
	push hl
	ld e, 4
	farcall LoadSGBPalette
	pop hl
	ld d, h ; Border
	ld e, 5
	farcall LoadSGBPalette

.EndTrainerCard	
	ld d, PAL_MEWMON
	ld e, 0
	farcall LoadSGBPalette
	ld d, PAL_BADGE
	ld e, 1
	farcall LoadSGBPalette
	ld d, PAL_REDMON
	ld e, 2
	farcall LoadSGBPalette
	ld d, PAL_YELLOWMON
	ld e, 3
	farcall LoadSGBPalette

	; Load palette map
	ld hl, BadgePalettes
	ld a, BANK(BadgePalettes)
	ld de, W2_TilesetPaletteMap
	ld bc, $60
	call FarCopyData
	; Set everything else to be red or blue (depending on game)
	push de
	pop hl
	ld bc, $a0
	ld a, 5
	call FillMemory

	ld e, TRAINER_PIC_CARD
	call SetPal_PlayerFrontPic

	; Wait 2 frames before updating palettes
	ld c, 2
	call DelayFrames

	ld a, 1
	ld [W2_ForceBGPUpdate], a ; Signal to update palettes
	ldh [rWBK], a
	ret


; Clear BG assignments between intro pictures and before the credits.
; Call from WRAM bank 0/1: this helper returns to bank 0 (the bank 1 alias).
SetPal_OakIntro:
	ld a, 2
	ldh [rWBK], a

	ld bc, 20 * 18
	ld hl, W2_TilesetPaletteMap
	xor a
	call FillMemory

	xor a
	ld [W2_TileBasedPalettes], a
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a

	xor a
	ldh [rWBK], a
	ret

; Name entry
; Deals with sprites for the pokemon naming screen
SetPal_NameEntry:
	ld a, 2
	ldh [rWBK], a

	CALL_INDIRECT LoadOverworldSpritePalettes

	CALL_INDIRECT ClearSpritePaletteMap

	xor a
	ldh [rWBK], a
	ret


; Code for the pokemon in the titlescreen.
; There's no particular reason it needs to be in this bank.
LoadTitleMonTilesAndPalettes:
	push de
	ld b, SET_PAL_TITLE_SCREEN
	call RunPaletteCommand
	pop de
	farcall TitleScroll ; removed from caller to make space for hook
	ret

; E = TRAINER_PIC_* context. Preserves the caller's WRAM bank.
; Trainer battle rectangles are class-keyed and applied separately.
SetPal_PlayerFrontPic:
	ld a, [wOnSGB]
	and a
	ret z
	ldh a, [rWBK]
	ld d, a
	ld a, 1
	ldh [rWBK], a
	ld a, [wPlayerGender]
	ld b, a
	ld a, e
	cp TRAINER_PIC_LINK_BATTLE
	jr nz, .gotCharacter
	ld a, [wLinkState]
	cp LINK_STATE_BATTLING
	jr nz, .restoreBank
	ld a, [wEnemyMonSpecies2]
	and a
	jr nz, .restoreBank
	; Link opponents always use RedPicFront, regardless of the local character.
	ld b, PLAYER_RED
.gotCharacter
	ld a, 2
	ldh [rWBK], a
	push de
	; Non-card screens share picture-relative rectangles at different origins.
	ld a, e
	ld c, a
	add a
	ld e, a
	ld d, 0
	ld hl, .origins
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld e, a
	ld a, c
	cp TRAINER_PIC_CARD
	jr z, .gotContext
	ld a, TRAINER_PIC_INTRO
.gotContext
	ld hl, TrainerPicPaletteRects
	call ApplyPokemonPicPaletteRectsAtDE
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	pop de
.restoreBank
	ld a, d
	ldh [rWBK], a
	ret

.origins
	dw W2_TilesetPaletteMap + 4 * SCREEN_WIDTH + 6 ; intro/name entry
	dw W2_TilesetPaletteMap + 4 * SCREEN_WIDTH + 4 ; character selection
	dw W2_TilesetPaletteMap ; Trainer Card offsets are tile IDs
	dw W2_TilesetPaletteMap + 5 * SCREEN_WIDTH + 12 ; Hall of Fame
	dw W2_TilesetPaletteMap + 12 ; link opponent

; DE = the tilemap source pointer for one step of OakSpeechSlidePicCommon.
; Keep the picture's palette assignments attached to its tiles while naming.
SlideIntroPicPaletteMap:
	ld a, [wOnSGB]
	and a
	ret z
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	ld hl, W2_TilesetPaletteMap - wTileMap
	add hl, de
	ldh a, [hSlidingRegionSize]
	ld c, a
.loop
	ldh a, [hSlideDirection]
	and a
	jr nz, .slideLeft
	ld a, [hli]
	ld [hld], a
	dec hl
	jr .next
.slideLeft
	ld a, [hld]
	ld [hli], a
	inc hl
.next
	dec c
	jr nz, .loop
	ldh a, [hSlideDirection]
	and a
	jr z, .done
	xor a
	dec hl
	ld [hl], a
.done
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	pop bc
	ld a, b
	ldh [rWBK], a
	ret

; A = picture context, B = species/character, HL = palette rectangle table.
; Each entry is: context, species, palette ID, palette slot,
; map offset (word), height, width. A context byte of $ff ends the table.
ApplyPokemonPicPaletteRects:
	ld de, W2_TilesetPaletteMap
; DE = palette-map origin; trainer pictures use offsets relative to this address.
ApplyPokemonPicPaletteRectsAtDE:
	push de
	ld c, b ; Preserve species for the table scan.
	ld b, a ; Preserve context for the table scan.
.loop
	ld a, [hli] ; Context
	cp $ff
	jr z, .done
	cp b
	jr nz, .skipEntry

	ld a, [hli] ; Species
	cp c
	jr nz, .skipEntryData

	ld a, [hli] ; Palette ID
	ld d, a
	ld a, [hli] ; Palette slot
	ld e, a
	push bc
	push hl
	push de
	farcall LoadSGBPalette
	pop de
	pop hl
	pop bc

	push bc
	ld a, e ; Keep palette slot while reading the rectangle.
	push af
	ld a, [hli] ; Map offset, low byte
	ld e, a
	ld a, [hli] ; Map offset, high byte
	ld d, a
	ld a, [hli] ; Height
	ld b, a
	ld a, [hli] ; Width
	ld c, a
	push hl ; Save the next table entry.
	; The origin is below the saved table pointer, palette slot, and BC.
	ld hl, sp + 6
	ld a, [hli]
	ld h, [hl]
	ld l, a
	add hl, de
	pop de
	pop af
	push de
	call FillBox
	pop hl
	pop bc

	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	jr .loop

.skipEntry
	; Context didn't match; skip the remaining seven bytes in this entry.
	ld de, 7
	add hl, de
	jr .loop

.skipEntryData
	; Species didn't match; skip the remaining six bytes in this entry.
	ld de, 6
	add hl, de
	jr .loop

.done
	pop de
	ret

PUSHS
SECTION "Trainer Picture Palette Rectangles", ROMX
; Same format as PokemonPicPaletteRects. Non-card offsets are picture-relative;
; battle rectangles start at the enemy trainer picture's map origin.
TrainerPicPaletteRects:
	db TRAINER_PIC_INTRO, PLAYER_RED, PAL_POLIWRATH, 6
	dw 4 * SCREEN_WIDTH + 3
	db 2, 2
	db TRAINER_PIC_INTRO, PLAYER_RED, PAL_POLIWRATH, 6
	dw 5 * SCREEN_WIDTH + 2
	db 1, 1
IF GEN_2_GRAPHICS
	db TRAINER_PIC_INTRO, PLAYER_RED, PAL_POLIWRATH, 6
	dw 4 * SCREEN_WIDTH + 2
	db 1, 1
ENDC

	db TRAINER_PIC_INTRO, PLAYER_HILDA, PAL_BEAUTY, 6
	dw 3 * SCREEN_WIDTH + 2
	db 1, 4
	db TRAINER_PIC_INTRO, PLAYER_HILDA, PAL_BEAUTY, 6
	dw 4 * SCREEN_WIDTH + 2
	db 1, 3

	db TRAINER_PIC_INTRO, PLAYER_GOLD, PAL_JOLTEON, 6
	dw 2
	db 1, 2
	db TRAINER_PIC_INTRO, PLAYER_GOLD, PAL_JOLTEON, 6
	dw SCREEN_WIDTH + 2
	db 1, 1

	db TRAINER_PIC_INTRO, PLAYER_LYRA, PAL_BEAUTY, 6
	dw 3 * SCREEN_WIDTH + 2
	db 2, 2

	db TRAINER_PIC_INTRO, PLAYER_ROSA, PAL_PSYDUCK, 6
	dw 4 * SCREEN_WIDTH + 3
	db 1, 2

	db TRAINER_PIC_INTRO, PLAYER_BRENDAN, PAL_YOUNGSTER, 6
	dw 2 * SCREEN_WIDTH + 2
	db 1, 3
	db TRAINER_PIC_INTRO, PLAYER_BRENDAN, PAL_YOUNGSTER, 6
	dw 3 * SCREEN_WIDTH + 3
	db 1, 2
	db TRAINER_PIC_INTRO, PLAYER_BRENDAN, PAL_YOUNGSTER, 6
	dw 6 * SCREEN_WIDTH + 2
	db 1, 3

	; Slot 6 isolates these accents from the portrait's base palette in slot 1.
	db TRAINER_PIC_BATTLE, MISTY, PAL_JUGGLER, 6
	dw 2 * SCREEN_WIDTH + 2
	db 5, 3
	db TRAINER_PIC_BATTLE, MISTY, PAL_JUGGLER, 6
	dw 2 * SCREEN_WIDTH + 1
	db 2, 1

	; The Trainer Card uses tile-based palettes and removes the first pic column.
	db TRAINER_PIC_CARD, PLAYER_RED, PAL_POLIWRATH, 6
	dw 3 * 7 + 4 - 7
	db 1, 2
	db TRAINER_PIC_CARD, PLAYER_RED, PAL_POLIWRATH, 6
	dw 4 * 7 + 4 - 7
	db 1, 2
	db TRAINER_PIC_CARD, PLAYER_RED, PAL_POLIWRATH, 6
	dw 2 * 7 + 5 - 7
	db 1, 1
IF GEN_2_GRAPHICS
	db TRAINER_PIC_CARD, PLAYER_RED, PAL_POLIWRATH, 6
	dw 2 * 7 + 4 - 7
	db 1, 1
ENDC

	; Only picture columns 1-4 are visible on the Trainer Card.
	db TRAINER_PIC_CARD, PLAYER_HILDA, PAL_BEAUTY, 6
	dw 2 * 7 + 3 - 7
	db 1, 2
	db TRAINER_PIC_CARD, PLAYER_HILDA, PAL_BEAUTY, 6
	dw 3 * 7 + 3 - 7
	db 1, 2
	db TRAINER_PIC_CARD, PLAYER_HILDA, PAL_BEAUTY, 6
	dw 4 * 7 + 3 - 7
	db 1, 2

	db TRAINER_PIC_CARD, PLAYER_GOLD, PAL_JOLTEON, 6
	dw 2 * 7 - 7
	db 1, 2
	db TRAINER_PIC_CARD, PLAYER_GOLD, PAL_JOLTEON, 6
	dw 3 * 7 - 7
	db 1, 1

	db TRAINER_PIC_CARD, PLAYER_LYRA, PAL_BEAUTY, 6
	dw 2 * 7 + 3 - 7
	db 1, 2
	db TRAINER_PIC_CARD, PLAYER_LYRA, PAL_BEAUTY, 6
	dw 3 * 7 + 3 - 7
	db 1, 2

	db TRAINER_PIC_CARD, PLAYER_ROSA, PAL_PSYDUCK, 6
	dw 3 * 7 + 4 - 7
	db 1, 1
	db TRAINER_PIC_CARD, PLAYER_ROSA, PAL_PSYDUCK, 6
	dw 4 * 7 + 4 - 7
	db 1, 1

	db TRAINER_PIC_CARD, PLAYER_BRENDAN, PAL_YOUNGSTER, 6
	dw 2 * 7 + 2 - 7
	db 1, 1
	db TRAINER_PIC_CARD, PLAYER_BRENDAN, PAL_YOUNGSTER, 6
	dw 3 * 7 + 2 - 7
	db 1, 2
	db TRAINER_PIC_CARD, PLAYER_BRENDAN, PAL_YOUNGSTER, 6
	dw 4 * 7 + 2 - 7
	db 1, 2
	db TRAINER_PIC_CARD, PLAYER_BRENDAN, PAL_YOUNGSTER, 6
	dw 2 * 7 + 6 - 7
	db 1, 1
	db TRAINER_PIC_CARD, PLAYER_BRENDAN, PAL_YOUNGSTER, 6
	dw 3 * 7 + 6 - 7
	db 1, 1
	db TRAINER_PIC_CARD, PLAYER_BRENDAN, PAL_YOUNGSTER, 6
	dw 4 * 7 + 6 - 7
	db 1, 1
	db $ff
POPS

; Slot-6 battle accents: species, palette ID, screen x, screen y, height, width.
; Use this macro for new slot-6 PIC_CONTEXT_BATTLE entries. Rows 0-1 use the
; enemy status palette; animation tracking covers the 7x7 picture at (12, 0).
; Upward slides borrow slot 5 so moving accents can cross the status rows.
; A species can have multiple rectangles, but only one slot-6 palette.
MACRO battle_pic_slot6_rect
	ASSERT _NARG == 6, "battle_pic_slot6_rect needs six arguments"
	ASSERT (\3) >= 12 && (\5) > 0 && (\6) > 0, "Invalid battle picture rectangle"
	ASSERT (\3) + (\6) <= 19, "Battle picture rectangle exceeds picture width"
	ASSERT (\4) >= 2 && (\4) + (\5) <= 7, "Slot-6 battle accents must stay in picture rows 2-6"
	IF DEF(_battle_pic_slot6_palette_\1)
		ASSERT _battle_pic_slot6_palette_\1 == (\2), "A species must use one slot-6 battle palette"
	ELSE
		DEF _battle_pic_slot6_palette_\1 EQU \2
	ENDC
	db PIC_CONTEXT_BATTLE, \1, \2, 6
	dw (\4) * SCREEN_WIDTH + (\3)
	db \5, \6
ENDM

; context, species, palette data ID, palette slot, map offset, height, width
PokemonPicPaletteRects:
;STARMIE
	battle_pic_slot6_rect STARMIE, PAL_REDMON, 14, 3, 2, 3
	battle_pic_slot6_rect STARMIE, PAL_REDMON, 15, 5, 1, 1

	db PIC_CONTEXT_STATUS, STARMIE, PAL_REDMON, 2
	dw 3 * SCREEN_WIDTH + 3
	db 2, 3
	db PIC_CONTEXT_STATUS, STARMIE, PAL_REDMON, 2
	dw 5 * SCREEN_WIDTH + 4
	db 1, 1

	db PIC_CONTEXT_POKEDEX, STARMIE, PAL_REDMON, 2
	dw 21 + 3 * SCREEN_WIDTH + 2
	db 2, 3
	db PIC_CONTEXT_POKEDEX, STARMIE, PAL_REDMON, 2
	dw 21 + 5 * SCREEN_WIDTH + 3
	db 1, 1
	
	db PIC_CONTEXT_EVOLUTION, STARMIE, PAL_REDMON, 1
    dw 5 * SCREEN_WIDTH + 9 ; screen x=9, y=5
    db 2, 3
    db PIC_CONTEXT_EVOLUTION, STARMIE, PAL_REDMON, 1
    dw 7 * SCREEN_WIDTH + 10 ; screen x=10, y=7
    db 1, 1

    ; db PIC_CONTEXT_HOF, STARMIE, PAL_REDMON, 1
    ; dw 6 * SCREEN_WIDTH + 13
    ; db 2, 3
    ; db PIC_CONTEXT_HOF, STARMIE, PAL_REDMON, 1
    ; dw 8 * SCREEN_WIDTH + 14
    ; db 1, 1

    db $ff ; end marker: context

MoveTypeExpBarPalette:
    table_width 1

    db PAL_MACHOP     ; $00 NORMAL
    db PAL_FLAREON    ; $01 FIGHTING
    db PAL_DRAGONAIR    ; $02 FLYING
    db PAL_PURPLEMON  ; $03 POISON
    db PAL_BROWNMON   ; $04 GROUND
    db PAL_KAKUNA     ; $05 ROCK
    db PAL_EXP        ; $06 BIRD
    db PAL_SCYTHER    ; $07 BUG
    db PAL_NIDOKING     ; $08 GHOST
    db PAL_RHYHORN    ; $09 STEEL

    REPT UNUSED_TYPES_END - UNUSED_TYPES
        db PAL_EXP
    ENDR

    db PAL_CHARMANDER ; $14 FIRE
    db PAL_BLUEMON   ; $15 WATER
    db PAL_GREENMON  ; $16 GRASS
    db PAL_PSYDUCK   ; $17 ELECTRIC
    db PAL_GASTLY    ; $18 PSYCHIC
    db PAL_EXP       ; $19 ICE
    db PAL_POLIWAG   ; $1A DRAGON
    db PAL_BLACK     ; $1B DARK
    db PAL_CHANSEY   ; $1C FAIRY

    assert_table_length NUM_TYPES

SetPal_NextTrainerMonIcon:
	farcall IsNextTrainerMonSeen
	ld d, PAL_BLACK
	jr z, .loadPalette
	ld a, [wPokedexNum]
	ld c, a
	ld b, 0
	ld hl, MonsterPalettes
	add hl, bc
	ld d, [hl]
.loadPalette
	ld e, 1
	jpfar LoadSGBPalette

GetBattleInfoTypePalette:
	ld hl, MoveTypeExpBarPalette
	ld b, 0
	ld c, d
	add hl, bc
	ld d, [hl]
	ret

; Everything else goes in bank $2C (unused by original game)
SECTION "bank2C", ROMX

INCLUDE "color/init.asm"
INCLUDE "color/refreshmaps.asm"
INCLUDE "color/loadpalettes.asm"

INCLUDE "color/vblank.asm"
INCLUDE "color/sprites.asm"
INCLUDE "color/ssanne.asm"
INCLUDE "color/boulder.asm"
INCLUDE "color/super_palettes.asm"

INCLUDE "color/data/badgepalettemap.asm"

INCLUDE "color/dmg.asm"

; Copy of sound engine used by dmg-mode to play jingle
SECTION "bank31", ROMX
INCBIN "color/data/bank31.bin", $0000, $c8000 - $c4000

DEF NEXT_MON_TYPE_TILE EQU $40
DEF NEXT_MON_ICON_TILE EQU $48

; Returns NZ when the trainer switch prompt will be shown.
ShouldShowTrainerSwitchPrompt:
	ld a, [wFirstMonsNotOutYet]
	dec a
	jr z, .no
	ld a, [wPartyCount]
	dec a
	jr z, .no
	ld a, [wLinkState]
	cp LINK_STATE_BATTLING
	jr z, .no
	ld a, [wOptions]
	and 1 << BIT_BATTLE_SHIFT
	xor 1 << BIT_BATTLE_SHIFT
	ret
.no
	xor a
	ret

DrawNextTrainerMonTypes:
	farcall PlaceEnemyHUDTiles
	; The enemy picture is gone; its raster palette split must not replace type 2.
	farcall ClearBattlePaletteSplits
	call DrawNextTrainerMonIcon
	farcall IsNextTrainerMonSeen
	; Preserve the result until the palette attributes have been committed.
	push af
	jr nz, .loadTypes
	hlcoord 4, 2
	lb bc, 1, 8
	call ClearScreenArea
	ld a, 2
	ldh [rWBK], a
	jp .attributesDone
.loadTypes
	; Bank 0 contains the visible back picture at these tile addresses.
	ldh a, [hAutoBGTransferEnabled]
	push af
	xor a
	ldh [hAutoBGTransferEnabled], a
	inc a
	ldh [rVBK], a
	ld a, [wEnemyMonType1]
	ld d, a
	ld e, NEXT_MON_TYPE_TILE
	farcall LoadTypeIcon4TileAt
	ld a, [wEnemyMonType1]
	ld b, a
	ld a, [wEnemyMonType2]
	cp b
	jr z, .tilesLoaded
	ld d, a
	ld e, NEXT_MON_TYPE_TILE + 4
	farcall LoadTypeIcon4TileAt
.tilesLoaded
	xor a
	ldh [rVBK], a
	pop af
	ldh [hAutoBGTransferEnabled], a

	ld a, [wEnemyMonType1]
	ld d, a
	farcall GetBattleInfoTypePalette
	ld e, 5
	farcall LoadSGBPalette
	ld a, [wEnemyMonType1]
	ld b, a
	ld a, [wEnemyMonType2]
	cp b
	jr z, .palettesLoaded
	ld d, a
	farcall GetBattleInfoTypePalette
	ld e, 6
	farcall LoadSGBPalette
.palettesLoaded
	ld a, 2
	ldh [rWBK], a
	ld hl, W2_TilesetPaletteMap + 2 * SCREEN_WIDTH + 4
	ld a, 1 << B_BG_BANK1 | 5
	REPT 4
		ld [hli], a
	ENDR
	ld a, [wEnemyMonType1]
	ld b, a
	ld a, [wEnemyMonType2]
	cp b
	jr z, .attributesDone
	ld a, 1 << B_BG_BANK1 | 6
	REPT 4
		ld [hli], a
	ENDR
.attributesDone
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	ld a, 1
	ld [W2_ForceBGPUpdate], a
	xor a
	ldh [rWBK], a
	pop af
	ret z
	hlcoord 4, 2
	ld a, NEXT_MON_TYPE_TILE
	REPT 4
		ld [hli], a
		inc a
	ENDR
	ld a, [wEnemyMonType1]
	ld b, a
	ld a, [wEnemyMonType2]
	cp b
	jr nz, .drawSecondType
	; The last cell extends beyond the cleared enemy HUD area.
	lb bc, 1, 4
	jp ClearScreenArea
.drawSecondType
	ld a, NEXT_MON_TYPE_TILE + 4
	REPT 4
		ld [hli], a
		inc a
	ENDR
	ret

DrawNextTrainerMonIcon:
	ld a, [wPokedexNum]
	push af
	ld de, vChars2 tile NEXT_MON_ICON_TILE
	ld a, 1
	ldh [rVBK], a
	farcall LoadNextTrainerMonIcon
	xor a
	ldh [rVBK], a

	farcall SetPal_NextTrainerMonIcon
	pop af
	ld [wPokedexNum], a

	ld a, 2
	ldh [rWBK], a
	ld a, 1 << B_BG_BANK1 | 1
	ld [W2_TilesetPaletteMap + SCREEN_WIDTH + 2], a
	ld [W2_TilesetPaletteMap + SCREEN_WIDTH + 3], a
	ld [W2_TilesetPaletteMap + 2 * SCREEN_WIDTH + 2], a
	ld [W2_TilesetPaletteMap + 2 * SCREEN_WIDTH + 3], a
	xor a
	ldh [rWBK], a
	hlcoord 2, 1
	ld a, NEXT_MON_ICON_TILE
	ld [hli], a
	inc a
	ld [hl], a
	hlcoord 2, 2
	ld a, NEXT_MON_ICON_TILE + 4
	ld [hli], a
	inc a
	ld [hl], a
	ret

AnimateNextTrainerMonIcon:
	ld hl, wNextTrainerMonIconAnimationCounter
	inc [hl]
	ld a, [hl]
	cp 11
	ret c
	ld [hl], 1
	hlcoord 2, 1
	call .toggleRow
	hlcoord 2, 2
.toggleRow
	ld a, [hl]
	xor 2
	ld [hli], a
	ld a, [hl]
	xor 2
	ld [hl], a
	ret

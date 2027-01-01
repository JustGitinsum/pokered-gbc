; The bank containing the Pokédex menu is nearly full.
SECTION "Pokedex Picture Toggle", ROMX

; Redraws the data screen's picture. E = 0 for the front sprite, 1 for the back.
TogglePokedexPic:
	push de
	; Blank the picture while its tiles and colors are replaced.
	hlcoord 1, 1
	lb bc, 7, 7
	call ClearScreenArea
	call Delay3
	pop de
	push de
	call .setPalette
	pop de
	ld a, e
	and a
	jr nz, .back
	hlcoord 1, 1
	jp LoadFlippedFrontSpriteByMonIndex

.back
	ld a, [wCurPartySpecies]
	ld [wCurSpecies], a
	call GetMonHeader
	ld hl, wMonHBackSprite - wMonHeader
	call UncompressMonSprite
	; Reuse the front sprite's tiles so no other screen graphics are overwritten.
IF GEN_2_GRAPHICS
	ld de, vFrontPic
	ld a, $66 ; 6x6 tiles
	ld c, a
	call LoadUncompressedSpriteData
ELSE
	predef ScaleSpriteByTwo
	ld de, vFrontPic
	call InterlaceMergeSpriteBuffers
ENDC
	xor a
	ldh [hStartTileID], a
	hlcoord 1, 1
	predef_jump CopyUncompressedPicToTilemap

; Resets the picture to its base palette, then restores the front sprite's accents.
.setPalette
	ld a, [wOnSGB]
	and a
	ret z
	ldh a, [rWBK]
	ld d, a
	ld a, 2
	ldh [rWBK], a
	push de ; the stack is banked too, so pop this before restoring the bank

	ld hl, W2_TilesetPaletteMap + SCREEN_WIDTH + 1
	ld de, SCREEN_WIDTH - 7
	ld b, 7
.row
	ld c, 7
	xor a
.column
	ld [hli], a
	dec c
	jr nz, .column
	add hl, de
	dec b
	jr nz, .row

	pop de
	push de
	ld a, e
	and a
	jr nz, .paletteDone
	farcall ApplyPokedexPicAccents
.paletteDone
	ld a, 3
	ld [W2_StaticPaletteMapChanged], a
	pop de
	ld a, d
	ldh [rWBK], a
	ret

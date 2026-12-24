; Copy the current map's sprites' tile patterns to VRAM again after they have
; been overwritten by other tile patterns.
ReloadMapSpriteTilePatterns::
	call ReloadMapSpriteTilePatternsWithoutFont
	call LoadFontTilePatterns
	jp UpdateSprites

ReloadMapSpriteTilePatternsWithoutFont::
	ld hl, wFontLoaded
	ld a, [hl]
	push af
	res BIT_FONT_LOADED, [hl]
	push hl
	xor a
	ld [wSpriteSetID], a
	call DisableLCD
	farcall InitMapSprites
	call EnableLCD
	pop hl
	pop af
	ld [hl], a
	jp LoadPlayerSpriteGraphics

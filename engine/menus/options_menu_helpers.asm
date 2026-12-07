; Load the move in wNamedObjectIndex.
GetMoveName_::
	ld a, MOVE_NAME
	ld [wNameListType], a
	ld a, [wNamedObjectIndex]
	ld [wNameListIndex], a
	ld a, BANK(MoveNames)
	ld [wPredefBank], a
	call GetName
	ld de, wNameBuffer
	ret

; Rebuild from text speed, whose value leaves all setting flags clear.
SetOptionsFromCursorPositions::
	ld hl, TextSpeedOptionData
	ld a, [wOptionsTextSpeedCursorX] ; text speed cursor X coordinate
	ld c, a
.loop
	ld a, [hli]
	cp c
	jr z, .textSpeedMatchFound
	inc hl
	jr .loop
.textSpeedMatchFound
	ld a, [hl]
	ld d, a
	ASSERT (TEXT_DELAY_FAST | TEXT_DELAY_MEDIUM | TEXT_DELAY_SLOW) & ~TEXT_DELAY_MASK == 0
	; Battle choices map to bits 7 and 6; choice 10 sets the bit.
	ASSERT wOptionsBattleStyleCursorX == wOptionsBattleAnimCursorX + 1
	ASSERT BIT_BATTLE_ANIMATION == 7 && BIT_BATTLE_SHIFT == 6
	ld hl, wOptionsBattleAnimCursorX
	ld b, 2
	ld e, 1 << BIT_BATTLE_ANIMATION
.optionFlags
	ld a, [hli]
	dec a
	jr z, .nextOption
	ld a, d
	or e
	ld d, a
.nextOption
	srl e
	dec b
	jr nz, .optionFlags
	ld a, [wOptionsNicknamesCursorX]
	cp 1
	jr z, .autoRun
	set BIT_HIDE_NICKNAMES, d
.autoRun
	ld a, [wOptionsAutoRunCursorX]
	cp 1
	jr nz, .storeOptions
	set BIT_AUTO_RUN, d
.storeOptions
	ld a, d
	ld [wOptions], a
	ld hl, wExtraOptions
	res BIT_AUTO_SAVE, [hl]
	ld a, [wOptionsAutoSaveCursorX]
	cp 1
	ret nz
	set BIT_AUTO_SAVE, [hl]
	ret

; Retain the original choice encodings; they no longer control cursor placement.
SetCursorPositionsFromOptions::
	ld hl, TextSpeedOptionData + 1
	ld a, [wOptions]
	ld c, a
	and TEXT_DELAY_MASK
	push bc
	ld de, 2
	call IsInArray
	pop bc
	dec hl
	ld a, [hl]
	ld [wOptionsTextSpeedCursorX], a ; text speed cursor X coordinate
	ld hl, wOptionsBattleAnimCursorX
	ld b, 2
.optionFlags
	sla c
	ld a, 1
	jr nc, .storeOption
	ld a, 10
.storeOption
	ld [hli], a
	dec b
	jr nz, .optionFlags
	ld a, [wOptions]
	bit BIT_HIDE_NICKNAMES, a
	ld a, 1
	jr z, .storeNicknames
	ld a, 10
.storeNicknames
	ld [wOptionsNicknamesCursorX], a
	ld a, [wOptions]
	bit BIT_AUTO_RUN, a
	ld a, 10
	jr z, .storeAutoRun
	ld a, 1
.storeAutoRun
	ld [wOptionsAutoRunCursorX], a
	ld a, [wExtraOptions]
	bit BIT_AUTO_SAVE, a
	ld a, 10
	jr z, .storeAutoSave
	ld a, 1
.storeAutoSave
	ld [wOptionsAutoSaveCursorX], a
	ret

DrawOptionsPage::
	call ClearScreen
	hlcoord 0, 0
	lb bc, 15, 18
	call TextBoxBorder
	ld a, 2
	ld [wTopMenuItemY], a
	ld a, 7
	ld [wTopMenuItemX], a
	hlcoord 2, 17
	ld de, OptionMenuCancelText
	call PlaceString
	; Labels occupy every other row, in the same order as the descriptions.
	ld bc, .labels
	hlcoord 1, 1
	ld a, (.labelsEnd - .labels) / 2
.labelLoop
	push af
	push hl
	ld a, [bc]
	ld e, a
	inc bc
	ld a, [bc]
	ld d, a
	inc bc
	push bc
	call PlaceString
	pop bc
	pop hl
	ld de, 2 * SCREEN_WIDTH
	add hl, de
	pop af
	dec a
	jr nz, .labelLoop
	ret
.labels
	dw TextSpeedOptionText, AutoSaveOptionText, AutoRunOptionText
	dw ShowNicknamesOptionText, BattleAnimationOptionText, BattleShiftOptionText
.labelsEnd

; Labels must share the drawing routine's ROM bank for PlaceString.
TextSpeedOptionText:
	db "TEXT SPEED@"
AutoSaveOptionText:
	db "AUTO SAVE@"
BattleAnimationOptionText:
	db "BATTLE ANIMATION@"
BattleShiftOptionText:
	db "BATTLE SHIFT@"
ShowNicknamesOptionText:
	db "#MON NICKNAMES@"
AutoRunOptionText:
	db "AUTO RUN@"
OptionMenuCancelText:
	db "Done@"

; Center the eight-tile value field on screen; only the active row gets paired arrows.
DrawSelectedOptionValues::
	ld a, [wOptionsTextSpeedCursorX]
	ld de, .fast
	cp 1
	jr z, .textSpeed
	ld de, .medium
	cp 7
	jr z, .textSpeed
	ld de, .slow
.textSpeed
	hlcoord 6, 2
	ld b, 2
	call .drawValue
	ld a, [wOptionsAutoSaveCursorX]
	ld de, .on
	cp 1
	jr z, .autoSave
	ld de, .off
.autoSave
	hlcoord 6, 4
	ld b, 4
	call .drawValue
	ld a, [wOptionsAutoRunCursorX]
	ld de, .on
	cp 1
	jr z, .autoRun
	ld de, .off
.autoRun
	hlcoord 6, 6
	ld b, 6
	call .drawValue
	ld a, [wOptionsNicknamesCursorX]
	ld de, .show
	cp 1
	jr z, .nicknames
	ld de, .hide
.nicknames
	hlcoord 6, 8
	ld b, 8
	call .drawValue
	ld a, [wOptionsBattleAnimCursorX]
	ld de, .on
	cp 1
	jr z, .battleAnimation
	ld de, .off
.battleAnimation
	hlcoord 6, 10
	ld b, 10
	call .drawValue
	ld a, [wOptionsBattleStyleCursorX]
	ld de, .shift
	cp 1
	jr z, .battleStyle
	ld de, .set
.battleStyle
	hlcoord 6, 12
	ld b, 12
	call .drawValue
.footer
	; Done is the only footer entry, at a fixed column.
	ld a, [wTopMenuItemY]
	cp 17
	ld a, " "
	jr nz, .footerCursor
	ld a, "▶"
.footerCursor
	ldcoord_a 1, 17
	ret
.drawValue
	push bc
	push hl
	call PlaceString
	pop hl
	pop bc
	dec hl
	ld a, [wTopMenuItemY]
	cp b
	ld a, " "
	jr nz, .leftArrow
	ld a, "◀"
.leftArrow
	ld [hl], a
	ld de, 9
	add hl, de
	; A still holds the left arrow or a blank; mirror it without another row lookup.
	cp "◀"
	jr nz, .rightArrow
	ld a, "▶"
.rightArrow
	ld [hl], a
	ret
.fast
	db "  Fast  @"
.medium
	db " Medium @"
.slow
	db "  Slow  @"
.on
	db "   On   @"
.off
	db "  Off   @"
.show
	db "  Show  @"
.hide
	db "  Hide  @"
.shift
	db " Shift  @"
.set
	db "  Set   @"

; table that indicates how the 3 text speed options affect frame delays
; Format:
; 00: X coordinate of menu cursor
; 01: delay after printing a letter (in frames)
TextSpeedOptionData:
	db 14, TEXT_DELAY_SLOW
	db  7, TEXT_DELAY_MEDIUM
	db  1, TEXT_DELAY_FAST
	db  7, -1 ; end (default X coordinate)

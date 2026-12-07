; DE = saved nickname, wNamedObjectIndex = species.
; Standard species names use the current spelling; custom nicknames stay unchanged.
GetDefaultSpeciesName::
	ASSERT BANK(GetDefaultSpeciesName) == BANK(MonsterNames)
	ld hl, MonsterNames
	ld a, [wNamedObjectIndex]
	dec a
	ld bc, NAME_LENGTH - 1
	call AddNTimes
	push hl
	call .compare
	pop hl
	jp z, GetMonName
	call .compareLegacyUppercase
	jp z, GetMonName
	ret
.compare
	push de
	ld b, NAME_LENGTH - 1
.loop
	ld a, [de]
	cp [hl]
	jr nz, .done
	inc de
	inc hl
	cp "@"
	jr z, .done
	dec b
	jr nz, .loop
.done
	pop de
	ret

; Older saves use uppercase species names, including an uncompressed apostrophe-D.
.compareLegacyUppercase
	push de
	ld b, NAME_LENGTH - 1
.legacyLoop
	ld a, [hli]
	cp "'d"
	jr nz, .uppercase
	ld a, [de]
	cp "'"
	jr nz, .legacyDone
	inc de
	ld a, "D"
	jr .legacyCompare
.uppercase
	cp "a"
	jr c, .legacyCompare
	cp "z" + 1
	jr nc, .legacyCompare
	sub "a" - "A"
.legacyCompare
	ld c, a
	ld a, [de]
	cp c
	jr nz, .legacyDone
	inc de
	ld a, c
	cp "@"
	jr z, .legacyDone
	dec b
	jr nz, .legacyLoop
.legacyDone
	pop de
	ret

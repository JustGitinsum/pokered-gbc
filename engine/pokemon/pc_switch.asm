SECTION "PC Pokemon Switching", ROMX

; Source/target encode side in bit 7 and slot + 1 in bits 0-6.
SwitchPCMons::
	ld a, [wWhichPokemon]
	inc a
	ld b, a
	ld a, [wPCListSide] ; 0/1 becomes bit 7 of the encoded slot
	rrca
	or b
	ld [wPCSwitchTarget], a
	ld b, a
	ld a, [wPCSwitchSource]
	cp b
	ret z

	; A party mon's current level, not its potentially stale box level, is
	; stored when it moves into a box.
	xor b
	bit 7, a
	jr z, .swapFields
	ld a, [wPCSwitchSource]
	bit 7, a
	jr z, .partySlot
	ld a, [wPCSwitchTarget]
.partySlot
	ld b, a
	ld a, 1
	ld [wPCSwitchField], a
	ld a, b
	call PCSwitchFieldPointer
	push hl
	ld bc, MON_LEVEL
	add hl, bc
	ld a, [hl]
	pop hl
	ld bc, MON_BOX_LEVEL
	add hl, bc
	ld [hl], a

.swapFields
	xor a
	ld [wPCSwitchField], a
.fieldLoop
	ld a, [wPCSwitchSource]
	call PCSwitchFieldPointer
	push hl
	ld a, [wPCSwitchTarget]
	call PCSwitchFieldPointer
	ld d, h
	ld e, l
	pop hl
	ld a, [wPCSwitchField]
	and a
	ld b, 1
	jr z, .swapBytes
	cp 1
	ld b, NAME_LENGTH
	jr nz, .swapBytes
	ld b, BOXMON_STRUCT_LENGTH
	ld a, [wPCSwitchSource]
	ld c, a
	ld a, [wPCSwitchTarget]
	or c
	bit 7, a
	jr nz, .swapBytes
	ld b, PARTYMON_STRUCT_LENGTH
.swapBytes
	ld a, [de]
	ld c, a
	ld a, [hl]
	ld [de], a
	ld [hl], c
	inc hl
	inc de
	dec b
	jr nz, .swapBytes
	ld hl, wPCSwitchField
	inc [hl]
	ld a, [hl]
	cp 4
	jr c, .fieldLoop

	ld a, [wPCSwitchSource]
	ld b, a
	ld a, [wPCSwitchTarget]
	xor b
	bit 7, a
	jr z, .done
	; Rebuild the incoming party mon's level and stats like BOX_TO_PARTY.
	ld a, b
	bit 7, a
	jr z, .recalculate
	ld a, [wPCSwitchTarget]
.recalculate
	dec a
	ld [wWhichPokemon], a
	xor a ; PLAYER_PARTY_DATA
	ld [wMonDataLocation], a
	call LoadMonData
	farcall CalcLevelFromExperience
	ld a, d
	ld [wCurEnemyLevel], a
	ld a, 1
	ld [wPCSwitchField], a
	ld a, [wWhichPokemon]
	inc a
	call PCSwitchFieldPointer
	ld bc, MON_LEVEL
	add hl, bc
	ld a, [wCurEnemyLevel]
	ld [hli], a
	ld d, h
	ld e, l
	ld bc, (MON_HP_EXP - 1) - (MON_LEVEL + 1)
	add hl, bc
	ld b, 1
	call CalcStats
.done
	ld a, SFX_SWAP
	jp PlaySound

; a = encoded side/slot, wPCSwitchField = species, data, OT, or nickname.
; Returns hl pointing to that field.
PCSwitchFieldPointer:
	push af
	ld a, [wPCSwitchField]
	ld l, a
	add a
	add l
	add a
	ld e, a
	ld d, 0
	ld hl, PCSwitchFieldTable
	add hl, de
	pop af
	push af
	bit 7, a
	jr z, .entry
	inc hl
	inc hl
	inc hl
.entry
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld c, [hl]
	ld b, 0
	ld h, d
	ld l, e
	pop af
	and $7f
	dec a
	jp AddNTimes

PCSwitchFieldTable:
	dw wPartySpecies
	db 1
	dw wBoxSpecies
	db 1
	dw wPartyMons
	db PARTYMON_STRUCT_LENGTH
	dw wBoxMons
	db BOXMON_STRUCT_LENGTH
	dw wPartyMonOT
	db NAME_LENGTH
	dw wBoxMonOT
	db NAME_LENGTH
	dw wPartyMonNicks
	db NAME_LENGTH
	dw wBoxMonNicks
	db NAME_LENGTH

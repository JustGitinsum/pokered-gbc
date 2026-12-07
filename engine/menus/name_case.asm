; Z if the stored nickname is either standard spelling of the pre-evolution species.
; Never treat a hidden display substitute as permission to overwrite a real nickname.
IsDefaultMonNickname::
	ld a, [wMonHIndex]
	ld [wNamedObjectIndex], a
	ld hl, wPartyMonNicks
	ld a, [wWhichPokemon]
	call SkipFixedLengthTextEntries
	ld d, h
	ld e, l
	callfar GetDefaultSpeciesName
	; A match returns wNameBuffer; a custom nickname retains its party address.
	ld a, d
	cp HIGH(wNameBuffer)
	ret nz
	ld a, e
	cp LOW(wNameBuffer)
	ret

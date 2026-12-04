SetDebugNewGameParty: ; unreferenced except in _DEBUG
	ld de, DebugNewGameParty
.loop
	ld a, [de]
	cp -1
	ret z
	ld [wCurPartySpecies], a
	inc de
	ld a, [de]
	ld [wCurEnemyLevel], a
	inc de
	call AddPartyMon
	jr .loop

DebugNewGameParty: ; unreferenced except in _DEBUG
	; Exeggutor is the only debug party member shared with Red, Green, and Japanese Blue.
	; "Tsunekazu Ishihara: Exeggutor is my favorite. That's because I was
	; always using this character while I was debugging the program."
	; From https://web.archive.org/web/20000607152840/http://pocket.ign.com/news/14973.html
	db LATIOS, 90
	db MEW, 99
	db MAGNEZONE, 70
	db MOLTRES, 70
	db GLISCOR, 90
	db PIKACHU, 5
	db -1 ; end

PrepareNewGameDebug: ; dummy except in _DEBUG
IF DEF(_DEBUG)
	xor a ; PLAYER_PARTY_DATA
	ld [wMonDataLocation], a

	; Fly anywhere.
	dec a ; $ff (all bits)
	ld [wTownVisitedFlag], a
	ld [wTownVisitedFlag + 1], a

	; Get all badges except Earth Badge.
	ld a, ~(1 << BIT_EARTHBADGE)
	ld [wObtainedBadges], a

	call SetDebugNewGameParty

	; Temporary status-icon test party, in party-slot order.
	ld a, 3 ; sleep turns remaining
	ld [wPartyMon1Status], a
	ld a, 1 << BRN
	ld [wPartyMon2Status], a
	ld a, 1 << FRZ
	ld [wPartyMon3Status], a
	ld a, 1 << PAR
	ld [wPartyMon4Status], a
	ld a, 1 << PSN
	ld [wPartyMon5Status], a
	xor a
	ld [wPartyMon6Status], a
	ld [wPartyMon6HP], a
	ld [wPartyMon6HP + 1], a

	; Exeggutor gets four HM moves.
	ld hl, wPartyMon1Moves
	ld a, FLY
	ld [hli], a
	ld a, SURF
	ld [hli], a
	ld a, STRENGTH
	ld [hli], a
	ld a, CUT
	ld [hl], a
	ld hl, wPartyMon1PP
	ld a, 15
	ld [hli], a
	ld a, 30
	ld [hli], a
	ld a, 15
	ld [hli], a
	ld [hl], a

	; Jolteon gets Thunderbolt.
	ld hl, wPartyMon3Moves + 3
	ld a, SURF
	ld [hl], a
	ld hl, wPartyMon3PP + 3
	ld a, 15
	ld [hl], a

	; Articuno gets Fly.
	ld hl, wPartyMon5Moves
	ld a, FLY
	ld [hli], a
	ld a, ICE_BEAM
	ld [hli], a
	ld a, ROOST
	ld [hli], a
	ld a, CLOSE_COMBAT
	ld [hl], a
	ld hl, wPartyMon1PP
	ld a, 15
	ld [hli], a
	ld a, 30
	ld [hli], a
	ld a, 15
	ld [hli], a
	ld [hl], a

	; Pikachu gets Surf.
	ld hl, wPartyMon6Moves + 2
	ld a, FOCUS_ENERGY
	ld [hl], a
	ld hl, wPartyMon6PP + 2
	ld a, 15
	ld [hl], a

	; Get some debug items.
	ld hl, wNumBagItems
	ld de, DebugNewGameItemsList
.items_loop
	ld a, [de]
	cp -1
	jr z, .items_end
	ld [wCurItem], a
	inc de
	ld a, [de]
	inc de
	ld [wItemQuantity], a
	; Debug-granted items use the same item-to-pocket routing as normal rewards.
	farcall GetBagItemList
	call AddItemToInventory
	jr .items_loop
.items_end

	; Get some more debug items. ; marcelnote - new for Key items pocket
	ld hl, wNumBagKeyItems
	ld de, DebugKeyItemsList
.key_items_loop
	ld a, [de]
	cp -1
	jr z, .key_items_end
	ld [wCurItem], a
	inc de
	ld a, [de]
	inc de
	ld [wItemQuantity], a
	; Keep debug key items in their dedicated pocket.
	farcall GetBagItemList
	call AddItemToInventory
	jr .key_items_loop
.key_items_end

	; Complete the Pokédex.
	ld hl, wPokedexOwned
	call DebugSetPokedexEntries
	ld hl, wPokedexSeen
	call DebugSetPokedexEntries
	SetEvent EVENT_GOT_POKEDEX

	; Rival chose Squirtle,
	; Player chose Charmander.
	ld hl, wRivalStarter
	ASSERT wRivalStarter + 2 == wPlayerStarter
	ld a, STARTER2
	ld [hli], a
	inc hl
	ld a, STARTER1
	ld [hl], a

	ret

DebugSetPokedexEntries:
	ld b, wPokedexOwnedEnd - wPokedexOwned - 1
	ld a, %11111111
.loop
	ld [hli], a
	dec b
	jr nz, .loop
	ld [hl], (1 << ((NUM_POKEMON - 1) % 8 + 1)) - 1
	ret

DebugNewGameItemsList:
	db MAX_REPEL, 99
	db FULL_RESTORE, 99
	db FULL_HEAL, 99
	db ELIXER, 99
	db ETHER, 99
	db ESCAPE_ROPE, 99
	db RARE_CANDY, 99
	db MASTER_BALL, 99
	db PP_MAX, 99
	db NUGGET, 99
	db -1 ; end

DebugKeyItemsList:    ; new for Key Items pocket
	db BICYCLE, 1
	db TOWN_MAP, 1
	db OLD_ROD, 1
	db ITEMFINDER, 1
	db POKE_FLUTE, 1
	db SECRET_KEY, 1
	db GOLD_TEETH, 1
	db BIKE_VOUCHER, 1
	db CARD_KEY, 1
	db S_S_TICKET, 1
	db LIFT_KEY, 1
	db SILPH_SCOPE, 1 
	db HM_CUT, 1 
	db HM_FLY, 1 
	db HM_SURF, 1 
	db HM_STRENGTH, 1 
	db HM_FLASH, 1 
	db OLD_AMBER, 1
	db HELIX_FOSSIL, 1
	db DOME_FOSSIL, 1
	db -1 ; end

; DebugUnusedList: ; unreferenced
; 	db -1 ; end
ELSE
	ret
ENDC

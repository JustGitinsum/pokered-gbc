DEF WONDER_TRADE_LEGENDARY_NORMAL_LEVEL EQU 40

PokemonCenterReceptionist::
	ld hl, ReceptionistWelcomeText
	call PrintText
	call WaitForTextScrollButtonPress
	ld hl, ReceptionistQuestionText
	call PrintText
	call SaveScreenTilesToBuffer1
	ldh a, [hUILayoutFlags]
	push af
	res BIT_DOUBLE_SPACED_MENU, a
	res BIT_SINGLE_SPACED_LINES, a
	ldh [hUILayoutFlags], a
	ld a, [wStatusFlags5]
	push af
	set BIT_NO_TEXT_DELAY, a
	ld [wStatusFlags5], a
	hlcoord 4, 5
	lb bc, 5, 14
	call TextBoxBorder
	hlcoord 6, 6
	ld de, ReceptionistMenuEntries
	call PlaceString
	pop af
	ld [wStatusFlags5], a
	call UpdateSprites
	ld a, 6
	ld [wTopMenuItemY], a
	ld a, 5
	ld [wTopMenuItemX], a
	ld a, 2
	ld [wMaxMenuItem], a
	ld a, PAD_A | PAD_B
	ld [wMenuWatchedKeys], a
	xor a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ld [wMenuWatchMovingOutOfBounds], a
	ld [wMenuWrappingEnabled], a
	ld [wMenuJoypadPollCount], a
	call HandleMenuInput
	push af
	call LoadScreenTilesFromBuffer1
	; Keep the B-button result while restoring the caller's menu spacing.
	pop bc
	pop af
	ldh [hUILayoutFlags], a
	bit B_PAD_B, b
	jr nz, .goodbye
	ld a, [wCurrentMenuItem]
	and a
	jr z, .multiplayer
	dec a
	jp z, DoWonderTradeDialogue
.goodbye
	ld hl, ReceptionistGoodbyeText
	jp PrintText
.multiplayer
	; Unhide sprites and finish restoring tiles before the connection wait.
	call UpdateSprites
	call Delay3
	farjp CableClubNPC

ReceptionistMenuEntries:
	db   "Multiplayer"
	next "Wonder Trade"
	next "See ya!@"

ReceptionistWelcomeText:
	text_far _CableClubNPCWelcomeText
	text_end

ReceptionistQuestionText:
	text_far _ReceptionistQuestionText
	text_end

ReceptionistGoodbyeText:
	text_far _CableClubNPCPleaseComeAgainText
	text_end

DoWonderTradeDialogue:
	CheckEvent EVENT_GOT_POKEDEX
	jr z, .unavailable
	CheckEvent EVENT_WONDER_TRADE_USED
	jr z, .available
.unavailable
	ld hl, WonderTradeUnavailableText
	jp PrintText
.available
	call SaveScreenTilesToBuffer2
	ld hl, WonderTradePromptText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jp nz, DisableWaitingAfterTextDisplay
	xor a ; NORMAL_PARTY_MENU
	ld [wPartyMenuTypeOrMessageID], a
	dec a
	ld [wUpdateSpritesEnabled], a
	call DisplayPartyMenu
	push af
	jr nc, .restoreScreen
	; Do not show the old receptionist prompt while restoring the map.
	ld a, SCREEN_HEIGHT_PX
	ldh [hWY], a
.restoreScreen
	farcall InGameTrade_RestoreScreen
	pop af
	jp c, DisableWaitingAfterTextDisplay
	ld a, [wCurPartySpecies]
	ld [wInGameTradeGiveMonSpecies], a
	farcall WonderTrade_GetOfferedMonName
	ld a, [wWhichPokemon]
	push af
	ld hl, WonderTradeConfirmText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr z, .confirmed
	pop af
	jp DisableWaitingAfterTextDisplay
.confirmed
	pop af
	ld [wWhichPokemon], a
	ld hl, wPartyMon1Level
	ld bc, wPartyMon2 - wPartyMon1
	call AddNTimes
	ld a, [hl]
	ld [wCurEnemyLevel], a
	cp WONDER_TRADE_LEGENDARY_NORMAL_LEVEL
	jr nc, .getReceiveMon
.legendaryRoll
	; Reject 200-255 to make the remaining 100 outcomes equally likely.
	call Random
	cp 200
	jr nc, .legendaryRoll
	cp 100
	jr c, .checkLegendaryRoll
	sub 100
.checkLegendaryRoll
	; Roll once per trade, not per candidate retry, to preserve each 1% chance.
	cp NUM_WONDER_TRADE_LEGENDARIES
	jr nc, .getReceiveMon
	ld e, a
	ld d, 0
	ld hl, WonderTradeLegendaries
	add hl, de
	ld a, [hl]
	ld [wInGameTradeReceiveMonSpecies], a
	jr .receiveMonChosen
.getReceiveMon
	call Random
	and a
	jr z, .getReceiveMon
	cp NUM_POKEMON_INDEXES + 1
	jr nc, .getReceiveMon
	ld [wInGameTradeReceiveMonSpecies], a
	ld [wPokedexNum], a
	predef IndexToPokedex
	ld a, [wPokedexNum]
	and a
	jr z, .getReceiveMon
	ld a, [wCurEnemyLevel]
	cp WONDER_TRADE_LEGENDARY_NORMAL_LEVEL
	jr nc, .checkEvolutionLevel
	ld a, [wInGameTradeReceiveMonSpecies]
	ld hl, WonderTradeLegendaries
	ld b, NUM_WONDER_TRADE_LEGENDARIES
.checkLegendary
	cp [hl]
	jr z, .getReceiveMon
	inc hl
	dec b
	jr nz, .checkLegendary
.checkEvolutionLevel
	farcall WonderTrade_CheckEvolutionLevel
	jr nz, .getReceiveMon
.receiveMonChosen
	farcall WonderTrade_GetReceivedMonNames
	ld hl, WonderTradeProcessingText
	call PrintText
	; Snapshot the outgoing mon before replacing it and committing the trade.
	; These helpers preserve the selected slot and level; the animation does not.
	farcall InGameTrade_PrepareTradeData
	call WonderTrade_SetOTName
	ld a, [wInGameTradeReceiveMonSpecies]
	ld [wCurPartySpecies], a
	xor a
	ld [wMonDataLocation], a ; player party
	ld [wRemoveMonFromBox], a
	call RemovePokemon
	ld a, $80 ; prevent the player from naming the received mon
	ld [wMonDataLocation], a
	call AddPartyMon
	farcall InGameTrade_CopyDataToReceivedMon
	; Only the completed party replacement consumes this saved opportunity.
	SetEvent EVENT_WONDER_TRADE_USED
	; The link trainer name overlaps saved wild data. Save the map's encounters,
	; then restore the animation's name from the separate trade record.
	farcall LoadWildData
	farcall SaveSAVtoSRAM
	ld hl, wTradedEnemyMonOT
	ld de, wLinkEnemyTrainerName
	ld bc, NAME_LENGTH
	call CopyData
	call LoadHpBarAndStatusTilePatterns
	predef InternalClockTradeAnim
	call ClearScreen
	farcall InGameTrade_RestoreScreen
	farcall RedrawMapView
	ld hl, WonderTradeReceivedText
	jp PrintText

DEF WONDER_TRADE_OT_NAME_LENGTH EQU 7
ASSERT WONDER_TRADE_OT_NAME_LENGTH > 0 && WONDER_TRADE_OT_NAME_LENGTH < NAME_LENGTH
WonderTradeOTNames:
	table_width WONDER_TRADE_OT_NAME_LENGTH
	db "Alex@@@"
	db "Bailey@"
	db "Casey@@"
	db "Drew@@@"
	db "Jamie@@"
	db "Jordan@"
	db "Morgan@"
	db "Riley@@"
	db "Robin@@"
	db "Sam@@@@"
	db "Taylor@"
	db "Toby@@@"
DEF NUM_WONDER_TRADE_OT_NAMES EQU (@ - WonderTradeOTNames) / WONDER_TRADE_OT_NAME_LENGTH
	assert_table_length NUM_WONDER_TRADE_OT_NAMES
ASSERT NUM_WONDER_TRADE_OT_NAMES > 0 && NUM_WONDER_TRADE_OT_NAMES < 256

WonderTrade_SetOTName:
.roll
	call Random
	; Rejection stays unbiased; discard unused high bits for small name lists.
	IF NUM_WONDER_TRADE_OT_NAMES <= 16
		and $f
	ENDC
	cp NUM_WONDER_TRADE_OT_NAMES
	jr nc, .roll
	ld hl, WonderTradeOTNames
	ld bc, WONDER_TRADE_OT_NAME_LENGTH
	call AddNTimes
	ld de, wTradedEnemyMonOT
	call CopyData
	; Expand the compact ROM record to a fully padded party/animation name.
	ld b, NAME_LENGTH - WONDER_TRADE_OT_NAME_LENGTH
	ld a, "@"
.pad
	ld [de], a
	inc de
	dec b
	jr nz, .pad
	ret

WonderTradePromptText:
	text_far _WonderTradePromptText
	text_end

WonderTradeUnavailableText:
	text_far _WonderTradeUnavailableText
	text_end

WonderTradeConfirmText:
	text_far _WonderTradeConfirmText
	text_end

WonderTradeProcessingText:
	text_far _WonderTradeProcessingText
	text_end

WonderTradeReceivedText:
	text_far _WonderTradeReceivedText
	text_end

WonderTradeLegendaries:
	db ARTICUNO, MOLTRES, ZAPDOS, MEW, MEWTWO, LATIOS
DEF NUM_WONDER_TRADE_LEGENDARIES EQU @ - WonderTradeLegendaries
ASSERT NUM_WONDER_TRADE_LEGENDARIES > 0 && NUM_WONDER_TRADE_LEGENDARIES <= 100

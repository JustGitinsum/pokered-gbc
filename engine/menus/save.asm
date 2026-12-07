LoadSAV:
; if carry, write "the file data is destroyed"
	call ClearScreen
	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
	call LoadSAV0
	jr c, .badsum
	call LoadSAV1
	jr c, .badsum
	call LoadSAV2
	jr c, .badsum
	ld a, $2 ; good checksum
	jr .goodsum
.badsum
	ld hl, wStatusFlags5
	push hl
	set BIT_NO_TEXT_DELAY, [hl]
	ld hl, FileDataDestroyedText
	call PrintText
	ld c, 100
	call DelayFrames
	pop hl
	res BIT_NO_TEXT_DELAY, [hl]
	ld a, $1 ; bad checksum
.goodsum
	ld [wSaveFileStatus], a
	ret

FileDataDestroyedText:
	text_far _FileDataDestroyedText
	text_end

LoadSAV0:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, $1
	ld [rBMODE], a
	ld [rRAMB], a
; This vc_hook does not have to be in any particular location.
; It is defined here because it refers to the same labels as the two lines below.
	vc_hook Unknown_save_limit
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call SAVCheckSum
	ld c, a
	ld a, [sMainDataCheckSum]
	cp c
	jp z, .checkSumsMatched

; If the computed checksum didn't match the saved on, try again.
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call SAVCheckSum
	ld c, a
	ld a, [sMainDataCheckSum]
	cp c
	jp nz, SAVBadCheckSum

.checkSumsMatched
	ld hl, sPlayerName
	ld de, wPlayerName
	ld bc, NAME_LENGTH
	call CopyData
	ld hl, sMainData
	ld de, wMainDataStart
	ld bc, wMainDataEnd - wMainDataStart
	call CopyData
	ld hl, wCurMapTileset
	set BIT_NO_PREVIOUS_MAP, [hl]
	ld hl, sSpriteData
	ld de, wSpriteDataStart
	ld bc, wSpriteDataEnd - wSpriteDataStart
	call CopyData
	ld a, [sTileAnimations]
	ldh [hTileAnimations], a
	ld hl, sCurBoxData
	ld de, wBoxDataStart
	ld bc, wBoxDataEnd - wBoxDataStart
	call CopyData
	and a
	jp SAVGoodChecksum

LoadSAV1:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, $1
	ld [rBMODE], a
	ld [rRAMB], a
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call SAVCheckSum
	ld c, a
	ld a, [sMainDataCheckSum]
	cp c
	jr nz, SAVBadCheckSum
	ld hl, sCurBoxData
	ld de, wBoxDataStart
	ld bc, wBoxDataEnd - wBoxDataStart
	call CopyData
	and a
	jp SAVGoodChecksum

LoadSAV2:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, $1
	ld [rBMODE], a
	ld [rRAMB], a
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call SAVCheckSum
	ld c, a
	ld a, [sMainDataCheckSum]
	cp c
	jp nz, SAVBadCheckSum
	ld hl, sPartyData
	ld de, wPartyDataStart
	ld bc, wPartyDataEnd - wPartyDataStart
	call CopyData
	ld hl, sMainData
	ld de, wPokedexOwned
	ld bc, wPokedexSeenEnd - wPokedexOwned
	call CopyData
	and a
	jp SAVGoodChecksum

SAVBadCheckSum:
	scf

SAVGoodChecksum:
	ld a, $0
	ld [rBMODE], a
	ld [rRAMG], a
	ret

LoadSAVIgnoreBadCheckSum:
; unused function that loads save data and ignores bad checksums
	call LoadSAV0
	call LoadSAV1
	jp LoadSAV2

SaveSAV:
	farcall PrintSaveScreenText
	ld hl, WouldYouLikeToSaveText
	call SaveSAVConfirm
	and a   ;|0 = Yes|1 = No|
	ret nz
	ld a, [wSaveFileStatus]
	dec a
	jr z, .save
	call SAVCheckRandomID
	jr z, .save
	ld hl, OlderFileWillBeErasedText
	call SaveSAVConfirm
	and a
	ret nz
.save
	call SaveSAVtoSRAM
	hlcoord 1, 13
	lb bc, 4, 18
	call ClearScreenArea
	hlcoord 1, 14
	ld de, NowSavingString
	call PlaceString
	ld c, 120
	call DelayFrames
	ld hl, GameSavedText
	call PrintText
	ld a, SFX_SAVE
	call PlaySoundWaitForCurrent
	call WaitForSoundToFinish
	ld c, 30
	jp DelayFrames

NowSavingString:
	db "Now saving...@"

SaveSAVConfirm:
	call PrintText
	hlcoord 0, 7
	lb bc, 8, 1
	ld a, TWO_OPTION_MENU
	ld [wTextBoxID], a
	call DisplayTextBoxID ; yes/no menu
	ld a, [wCurrentMenuItem]
	ret

WouldYouLikeToSaveText:
	text_far _WouldYouLikeToSaveText
	text_end

GameSavedText:
	text_far _GameSavedText
	text_end

OlderFileWillBeErasedText:
	text_far _OlderFileWillBeErasedText
	text_end

SaveSAVtoSRAM0:
	call CopyMainSaveData
	jr FinalizeSaveData

CopyMainSaveData:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, $1
	ld [rBMODE], a
	ld [rRAMB], a
	ld hl, wPlayerName
	ld de, sPlayerName
	ld bc, NAME_LENGTH
	call CopyData
	ld hl, wMainDataStart
	ld de, sMainData
	ld bc, wMainDataEnd - wMainDataStart
	call CopyData
	ld hl, wSpriteDataStart
	ld de, sSpriteData
	ld bc, wSpriteDataEnd - wSpriteDataStart
	call CopyData
	ld hl, wBoxDataStart
	ld de, sCurBoxData
	ld bc, wBoxDataEnd - wBoxDataStart
	call CopyData
	ldh a, [hTileAnimations]
	ld [sTileAnimations], a
	ret

FinalizeSaveData:
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call SAVCheckSum
	ld [sMainDataCheckSum], a
	xor a
	ld [rBMODE], a
	ld [rRAMG], a
	ret

SaveSAVtoSRAM1:
; stored pokémon
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, $1
	ld [rBMODE], a
	ld [rRAMB], a
	ld hl, wBoxDataStart
	ld de, sCurBoxData
	ld bc, wBoxDataEnd - wBoxDataStart
	call CopyData
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call SAVCheckSum
	ld [sMainDataCheckSum], a
	xor a
	ld [rBMODE], a
	ld [rRAMG], a
	ret

SaveSAVtoSRAM2:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, $1
	ld [rBMODE], a
	ld [rRAMB], a
	ld hl, wPartyDataStart
	ld de, sPartyData
	ld bc, wPartyDataEnd - wPartyDataStart
	call CopyData
	ld hl, wPokedexOwned ; pokédex only
	ld de, sMainData
	ld bc, wPokedexSeenEnd - wPokedexOwned
	call CopyData
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call SAVCheckSum
	ld [sMainDataCheckSum], a
	xor a
	ld [rBMODE], a
	ld [rRAMG], a
	ret

SaveSAVtoSRAM::
	ld a, $2
	ld [wSaveFileStatus], a
	; The main copy already includes the current box and Pokedex. Partial-save
	; entry points remain available, but a full save needs only one checksum.
	call CopyMainSaveData
	ld hl, wPartyDataStart
	ld de, sPartyData
	ld bc, wPartyDataEnd - wPartyDataStart
	call CopyData
	jp FinalizeSaveData

SAVCheckSum:
;Check Sum (result[1 byte] is complemented)
	ld d, 0
	; Count the low byte each iteration; only touch B at 256-byte boundaries.
	inc b
	inc c
	jr .next
.loop
	ld a, [hli]
	add d
	ld d, a
.next
	dec c
	jr nz, .loop
	dec b
	jr nz, .loop
	ld a, d
	cpl
	ret

CalcIndividualBoxCheckSums:
	ld hl, sBox1 ; sBox7
	ld de, sBank2IndividualBoxChecksums ; sBank3IndividualBoxChecksums
	ld b, NUM_BOXES / 2
.loop
	push bc
	push de
	ld bc, wBoxDataEnd - wBoxDataStart
	call SAVCheckSum
	pop de
	ld [de], a
	inc de
	pop bc
	dec b
	jr nz, .loop
	ret

GetBoxSRAMLocation:
; uses the 0-based box number in wCurrentBoxNum (ignoring its changed-box flag)
; out: b = box SRAM bank, hl = pointer to start of box
	ld hl, BoxSRAMPointerTable
	ld a, [wCurrentBoxNum]
	and $7f
	cp NUM_BOXES / 2
	ld b, 2
	jr c, .next
	inc b
	sub NUM_BOXES / 2
.next
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

BoxSRAMPointerTable:
	dw sBox1 ; sBox7
	dw sBox2 ; sBox8
	dw sBox3 ; sBox9
	dw sBox4 ; sBox10
	dw sBox5 ; sBox11
	dw sBox6 ; sBox12

ChangeBox::
	set BIT_NO_TEXT_DELAY, a ; turn off letter printing delay so we get instant text
	ld [wStatusFlags5], a
	ld hl, wCurrentBoxNum
	bit BIT_HAS_CHANGED_BOXES, [hl] ; is it the first time player is changing the box?
	call z, EmptyAllSRAMBoxes ; if so, empty all boxes in SRAM
	callfar DisplayChangeBoxMenu
	call UpdateSprites
	ld a, 1
	ldh [hJoy7], a
	ld [wMenuWrappingEnabled], a
	ld hl, hUILayoutFlags
	set BIT_DOUBLE_SPACED_MENU, [hl]
	call HandleMenuInput
	ld hl, hUILayoutFlags
	res BIT_DOUBLE_SPACED_MENU, [hl]
	bit B_PAD_B, a
	jr nz, .done
	ld a, [wCurrentMenuItem]
	ld d, a
	jr ChangeBoxTo
.done
	; xor a
	; ldh [hJoy7], a
	; pop af
	; ld [wStatusFlags5], a
	ret

; Changes to the previous or next box (LEFT/RIGHT on the Deposit screen's CHANGE BOX).
QuickChangeBox::
	ld hl, wCurrentBoxNum
	bit BIT_HAS_CHANGED_BOXES, [hl] ; is it the first time player is changing the box?
	call z, EmptyAllSRAMBoxes ; if so, empty all boxes in SRAM
	ld a, [wCurrentBoxNum]
	and $7f
	ld d, a
	ldh a, [hJoy5]
	bit B_PAD_RIGHT, a
	jr nz, .next
	ld a, d
	and a
	jr nz, .previous
	ld a, NUM_BOXES
.previous
	dec a
	jr .go
.next
	ld a, d
	inc a
	cp NUM_BOXES
	jr nz, .go
	xor a
.go
	ld d, a
	call ChangeBoxData
	ld a, 1
	ldh [hUnusedCoinsByte], a ; box change not saved yet; see FlushBoxChange
	ld a, SFX_PRESS_AB
	jp PlaySound

; Saves a box change made by QuickChangeBox.
FlushBoxChange::
	ldh a, [hUnusedCoinsByte]
	and a
	ret z
	jr SaveBoxChangeSilently

; d = the box to change to
ChangeBoxTo:
	call ChangeBoxData
	call SaveBoxChangeSilently
	ld a, SFX_SAVE
	call PlaySoundWaitForCurrent
	jp WaitForSoundToFinish

SaveBoxChangeSilently:
	xor a
	ldh [hUnusedCoinsByte], a
	ld hl, wCurMapTextPtr
	ld de, wChangeBoxSavedMapTextPointer
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	call RestoreMapTextPointer
	call SaveSAVtoSRAM
	ld hl, wChangeBoxSavedMapTextPointer
	call SetMapTextPointer
	ret

ChangeBoxData::
	call StoreCurrentBoxAndSelectNewBox
	ld de, wBoxDataStart
	jp CopyBoxToOrFromSRAM ; copy new box from SRAM to WRAM

StoreCurrentBoxAndSelectNewBox:
; d = destination box; returns its SRAM bank in b and address in hl
	push de
	call GetBoxSRAMLocation
	ld e, l
	ld d, h
	ld hl, wBoxDataStart
	call CopyBoxToOrFromSRAM ; copy old box from WRAM to SRAM
	pop de
	ld a, d
	set BIT_HAS_CHANGED_BOXES, a
	ld [wCurrentBoxNum], a
	jp GetBoxSRAMLocation

; Current box must be full. Carry means switched; clear means all boxes full.
; Does not save battle state.
SwitchToNextAvailableBox::
	ld hl, wCurrentBoxNum
	bit BIT_HAS_CHANGED_BOXES, [hl]
	call z, EmptyAllSRAMBoxes
	call GetMonCountsForAllBoxes
	ld a, [wCurrentBoxNum]
	and $7f
	ld d, a
	ld e, NUM_BOXES - 1
	; GetMonCountsForAllBoxes leaves hl on the current box's count.
.next
	inc d
	inc hl
	ld a, d
	cp NUM_BOXES
	jr c, .check
	ld d, 0
	ld hl, wBoxMonCounts
.check
	ld a, [hl]
	cp MONS_PER_BOX
	jr c, .switch
	dec e
	jr nz, .next
	and a
	ret
.switch
	call StoreCurrentBoxAndSelectNewBox
	ld de, wBoxDataStart
	; Keep the destination in SRAM too: the existing save still points to
	; its original current-box snapshot until the next normal save.
	call CopyBoxData
	call SAVGoodChecksum
	ld a, 1
	ld [wBattleBoxSavePending], a
	scf
	ret

CopyBoxData:
; copy an entire box from hl to de with b as the SRAM bank; leaves SRAM enabled
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, $1
	ld [rBMODE], a
	ld a, b
	ld [rRAMB], a
	ld bc, wBoxDataEnd - wBoxDataStart
	jp CopyData


; WhenYouChangeBoxText:
; 	text_far _WhenYouChangeBoxText
; 	text_end

CopyBoxToOrFromSRAM:
; copy an entire box from hl to de with b as the SRAM bank
	push hl
	call CopyBoxData
	pop hl

; mark the memory that the box was copied from as am empty box
	xor a
	ld [hli], a
	dec a
	ld [hl], a

	ld hl, sBox1 ; sBox7
	ld bc, sBank2AllBoxesChecksum - sBox1
	call SAVCheckSum
	ld [sBank2AllBoxesChecksum], a ; sBank3AllBoxesChecksum
	call CalcIndividualBoxCheckSums
	xor a
	ld [rBMODE], a
	ld [rRAMG], a
	ret

; ; DisplayChangeBoxMenu:
; ; 	xor a
; ; 	ldh [hAutoBGTransferEnabled], a
; ; 	ld a, PAD_A | PAD_B
; ; 	ld [wMenuWatchedKeys], a
; ; 	ld a, 11
; ; 	ld [wMaxMenuItem], a
; ; 	ld a, 1
; ; 	ld [wTopMenuItemY], a
; ; 	ld a, 12
; ; 	ld [wTopMenuItemX], a
; ; 	xor a
; ; 	ld [wMenuWatchMovingOutOfBounds], a
; ; 	ld a, [wCurrentBoxNum]
; ; 	and $7f
; ; 	ld [wCurrentMenuItem], a
; ; 	ld [wLastMenuItem], a
; ; 	hlcoord 0, 0
; ; 	ld b, 2
; ; 	ld c, 9
; ; 	call TextBoxBorder
; ; 	ld hl, ChooseABoxText
; ; 	call PrintText
; ; 	hlcoord 11, 0
; ; 	ld b, 12
; ; 	ld c, 7
; ; 	call TextBoxBorder
; ; 	ld hl, hUILayoutFlags
; ; 	set BIT_SINGLE_SPACED_LINES, [hl]
; ; 	ld de, BoxNames
; ; 	hlcoord 13, 1
; ; 	call PlaceString
; ; 	ld hl, hUILayoutFlags
; ; 	res BIT_SINGLE_SPACED_LINES, [hl]
; ; 	ld a, [wCurrentBoxNum]
; ; 	and $7f
; ; 	cp 9
; ; 	jr c, .singleDigitBoxNum
; ; 	sub 9
; ; 	hlcoord 8, 2
; ; 	ld [hl], "1"
; ; 	add "0"
; ; 	jr .next
; ; .singleDigitBoxNum
; ; 	add "1"
; ; .next
; ; 	ldcoord_a 9, 2
; ; 	hlcoord 1, 2
; ; 	ld de, BoxNoText
; ; 	call PlaceString
; ; 	call GetMonCountsForAllBoxes
; ; 	hlcoord 18, 1
; ; 	ld de, wBoxMonCounts
; ; 	ld bc, SCREEN_WIDTH
; ; 	ld a, $c
; ; .loop
; ; 	push af
; ; 	ld a, [de]
; ; 	and a ; is the box empty?
; ; 	jr z, .skipPlacingPokeball
; ; 	ld [hl], $78 ; place pokeball tile next to box name if box not empty
; ; .skipPlacingPokeball
; ; 	add hl, bc
; ; 	inc de
; ; 	pop af
; ; 	dec a
; ; 	jr nz, .loop
; ; 	ld a, 1
; ; 	ldh [hAutoBGTransferEnabled], a
; ; 	ret

; ChooseABoxText:
; 	text_far _ChooseABoxText
; 	text_end

; BoxNames:
; 	db   "BOX 1"
; 	next "BOX 2"
; 	next "BOX 3"
; 	next "BOX 4"
; 	next "BOX 5"
; 	next "BOX 6"
; 	next "BOX 7"
; 	next "BOX 8"
; 	next "BOX 9"
; 	next "BOX10"
; 	next "BOX11"
; 	next "BOX12@"

; BoxNoText:
; 	db "BOX No.@"

EmptyAllSRAMBoxes:
; marks all boxes in SRAM as empty (initialisation for the first time the
; player changes the box)
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, $1
	ld [rBMODE], a
	ld a, 2
	ld [rRAMB], a
	call EmptySRAMBoxesInBank
	ld a, 3
	ld [rRAMB], a
	call EmptySRAMBoxesInBank
	xor a
	ld [rBMODE], a
	ld [rRAMG], a
	ret

EmptySRAMBoxesInBank:
; marks every box in the current SRAM bank as empty
	ld hl, sBox1 ; sBox7
	call EmptySRAMBox
	ld hl, sBox2 ; sBox8
	call EmptySRAMBox
	ld hl, sBox3 ; sBox9
	call EmptySRAMBox
	ld hl, sBox4 ; sBox10
	call EmptySRAMBox
	ld hl, sBox5 ; sBox11
	call EmptySRAMBox
	ld hl, sBox6 ; sBox12
	call EmptySRAMBox
	ld hl, sBox1 ; sBox7
	ld bc, sBank2AllBoxesChecksum - sBox1
	call SAVCheckSum
	ld [sBank2AllBoxesChecksum], a ; sBank3AllBoxesChecksum
	call CalcIndividualBoxCheckSums
	ret

EmptySRAMBox:
	xor a
	ld [hli], a
	dec a
	ld [hl], a
	ret

GetMonCountsForAllBoxes:
; Returns hl pointing at the active box's WRAM count in wBoxMonCounts.
	ld hl, wBoxMonCounts
	push hl
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, $1
	ld [rBMODE], a
	ld a, $2
	ld [rRAMB], a
	call GetMonCountsForBoxesInBank
	ld a, $3
	ld [rRAMB], a
	call GetMonCountsForBoxesInBank
	xor a
	ld [rBMODE], a
	ld [rRAMG], a
	pop hl

; copy the count for the current box from WRAM
	ld a, [wCurrentBoxNum]
	and $7f
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [wBoxCount]
	ld [hl], a

	ret

GetMonCountsForBoxesInBank:
	ld a, [sBox1] ; sBox7
	ld [hli], a
	ld a, [sBox2] ; sBox8
	ld [hli], a
	ld a, [sBox3] ; sBox9
	ld [hli], a
	ld a, [sBox4] ; sBox10
	ld [hli], a
	ld a, [sBox5] ; sBox11
	ld [hli], a
	ld a, [sBox6] ; sBox12
	ld [hli], a
	ret

SAVCheckRandomID:
; checks if Sav file is the same by checking player's name 1st letter
; and the two random numbers generated at game beginning
; (which are stored at wPlayerID)s
	ld a, $0a
	ld [rRAMG], a
	ld a, $01
	ld [rBMODE], a
	ld [rRAMB], a
	ld a, [sPlayerName]
	and a
	jr z, .next
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call SAVCheckSum
	ld c, a
	ld a, [sMainDataCheckSum]
	cp c
	jr nz, .next
	ld hl, sMainData + (wPlayerID - wMainDataStart) ; player ID
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wPlayerID]
	cp l
	jr nz, .next
	ld a, [wPlayerID + 1]
	cp h
.next
	ld a, $00
	ld [rBMODE], a
	ld [rRAMG], a
	ret

SaveHallOfFameTeams:
	ld a, [wNumHoFTeams]
	dec a
	cp HOF_TEAM_CAPACITY
	jr nc, .shiftHOFTeams
	ld hl, sHallOfFame
	ld bc, HOF_TEAM
	call AddNTimes
	ld e, l
	ld d, h
	ld hl, wHallOfFame
	ld bc, HOF_TEAM
	jr HallOfFame_Copy

.shiftHOFTeams
; if the space designated for HOF teams is full, then shift all HOF teams to the next slot, making space for the new HOF team
; this deletes the last HOF team though
	ld hl, sHallOfFame + HOF_TEAM
	ld de, sHallOfFame
	ld bc, HOF_TEAM * (HOF_TEAM_CAPACITY - 1)
	call HallOfFame_Copy
	ld hl, wHallOfFame
	ld de, sHallOfFame + HOF_TEAM * (HOF_TEAM_CAPACITY - 1)
	ld bc, HOF_TEAM
	jr HallOfFame_Copy

LoadHallOfFameTeams:
	ld hl, sHallOfFame
	ld bc, HOF_TEAM
	ld a, [wHoFTeamIndex]
	call AddNTimes
	ld de, wHallOfFame
	ld bc, HOF_TEAM
	; fallthrough

HallOfFame_Copy:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, $1
	ld [rBMODE], a
	xor a
	ld [rRAMB], a
	call CopyData
	xor a
	ld [rBMODE], a
	ld [rRAMG], a
	ret

ClearSAV:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, $1
	ld [rBMODE], a
	xor a
	call PadSRAM_FF
	ld a, $1
	call PadSRAM_FF
	ld a, $2
	call PadSRAM_FF
	ld a, $3
	call PadSRAM_FF
	xor a
	ld [rBMODE], a
	ld [rRAMG], a
	ret

PadSRAM_FF:
	ld [rRAMB], a
	ld hl, STARTOF(SRAM)
	ld bc, SIZEOF(SRAM)
	ld a, $ff
	jp FillMemory

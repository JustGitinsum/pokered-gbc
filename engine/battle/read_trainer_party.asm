ReadTrainer:

; don't change any moves in a link battle
	ld a, [wLinkState]
	and a
	ret nz

; set [wEnemyPartyCount] to 0, [wEnemyPartySpecies] to FF
; XXX first is total enemy pokemon?
; XXX second is species of first pokemon?
	ld hl, wEnemyPartyCount
	xor a
	ld [hli], a
	dec a
	ld [hl], a

; get the pointer to trainer data for this class
	ld a, [wCurOpponent]
	sub OPP_ID_OFFSET + 1 ; convert value from pokemon to trainer
	ld c, a
	add a
	add c
	ld hl, TrainerDataPointers
	ld c, a
	ld b, 0
	add hl, bc ; hl points to trainer class
	ld a, [hli]
	ldh [hTrainerPartyBank], a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wTrainerNo]
	ld b, a
	call SelectRivalSecretParty
; At this point b contains the trainer number,
; and hl points to the trainer class.
; Our next task is to iterate through the trainers,
; decrementing b each time, until we get to the right one.
.CheckNextTrainer
	dec b
	jr z, .IterateTrainer
	call GetTrainerDataByte
	add l
	ld l, a
	jr nc, .CheckNextTrainer
	inc h
	jr .CheckNextTrainer

.IterateTrainer
	call GetTrainerDataByte
	add l
	ld c, a ; party length is at most 255, so the low byte identifies its end
	push bc
.LoopTrainerData
	pop bc
	ld a, l
	cp c
	jp z, .FinishUp
	push bc
	call GetTrainerDataByte
	; The level's high bit indicates that this mon has a flags byte.
	ld c, a
	and ~TRAINER_MON_HAS_FLAGS
	ld [wCurEnemyLevel], a
	call GetTrainerDataByte
	ld [wCurPartySpecies], a
	xor a
	bit 7, c
	jr z, .gotFlags
	call GetTrainerDataByte
.gotFlags
	ldh [hTrainerMonFlags], a
	ld a, ENEMY_PARTY_DATA
	ld [wMonDataLocation], a
	push hl
	call AddPartyMon
	pop hl

	ldh a, [hTrainerMonFlags]
	and TRAINER_MON_MOVES | TRAINER_MON_MOVE_PATCH
	jr z, .noMoves
	push hl
	ld a, [wEnemyPartyCount]
	dec a
	ld hl, wEnemyMon1Moves
	ld bc, wEnemyMon2 - wEnemyMon1
	call AddNTimes
	ld d, h
	ld e, l
	pop hl
	ld b, NUM_MOVES
.copyMoves
	call GetTrainerDataByte
	ld c, a
	ldh a, [hTrainerMonFlags]
	and TRAINER_MON_MOVE_PATCH
	jr z, .writeMove
	; Zero patch entries leave the generated move in that slot unchanged.
	ld a, c
	and a
	jr z, .nextMove
.writeMove
	ld a, c
	ld [de], a
.nextMove
	inc de
	dec b
	jr nz, .copyMoves
.noMoves
	ldh a, [hTrainerMonFlags]
	and TRAINER_MON_DVS
	jr z, .noDVs
	push hl
	ld a, [wEnemyPartyCount]
	dec a
	ld hl, wEnemyMon1DVs
	ld bc, wEnemyMon2 - wEnemyMon1
	call AddNTimes
	ld d, h
	ld e, l
	pop hl
	call GetTrainerDataByte
	ld [de], a
	inc de
	call GetTrainerDataByte
	ld [de], a
.noDVs
	ldh a, [hTrainerMonFlags]
	and TRAINER_MON_STAT_EXP
	jr z, .noStatExp
	push hl
	ld a, [wEnemyPartyCount]
	dec a
	ld hl, wEnemyMon1HPExp
	ld bc, wEnemyMon2 - wEnemyMon1
	call AddNTimes
	ld d, h
	ld e, l
	pop hl
	ld b, NUM_STATS * 2
.copyStatExp
	call GetTrainerDataByte
	ld [de], a
	inc de
	dec b
	jr nz, .copyStatExp
.noStatExp
	ldh a, [hTrainerMonFlags]
	and TRAINER_MON_DVS | TRAINER_MON_STAT_EXP
	jp z, .LoopTrainerData
	; Recalculate the party stats after applying DVs or stat experience.
	push hl
	ld a, [wEnemyPartyCount]
	dec a
	ld hl, wEnemyMon1MaxHP
	ld bc, wEnemyMon2 - wEnemyMon1
	call AddNTimes
	ld d, h
	ld e, l
	push de
	ld bc, (wEnemyMon1HPExp - 1) - wEnemyMon1MaxHP
	add hl, bc
	ld b, TRUE
	call CalcStats
	pop hl
	push hl
	ld bc, wEnemyMon1HP - wEnemyMon1MaxHP
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	pop hl
	jp .LoopTrainerData
.FinishUp
; clear wAmountMoneyWon addresses
	xor a
	ld de, wAmountMoneyWon
	ld [de], a
	inc de
	ld [de], a
	inc de
	ld [de], a
	ld a, [wCurEnemyLevel]
	ld b, a
.LastLoop
; update wAmountMoneyWon addresses (money to win) based on enemy's level
	ld hl, wTrainerBaseMoney + 1
	ld c, 2 ; wAmountMoneyWon is a 3-byte number
	push bc
	predef AddBCDPredef
	pop bc
	inc de
	inc de
	dec b
	jr nz, .LastLoop ; repeat wCurEnemyLevel times
	ret

SelectRivalSecretParty:
	ld a, [wRivalStarter]
	ld c, 0
	cp MEW
	jr z, .secretStarter
	cp MEWTWO
	ret nz
	ld c, 3
.secretStarter
	push hl
	ld a, [wCurOpponent]
	cp OPP_RIVAL1
	jr z, .rival1
	cp OPP_RIVAL2
	jr z, .rival2
	cp OPP_RIVAL3
	jr z, .rival3
	pop hl
	ret
.rival1
	ld hl, .Rival1Parties
	jr .select
.rival2
	ld hl, .Rival2Parties
	jr .select
.rival3
	ld hl, .Rival3Parties
.select
	pop de
	ld b, 0
	add hl, bc
	ld a, [hli]
	ldh [hTrainerPartyBank], a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	; Secret starters use the third variant of each encounter in map scripts.
	ld a, [wTrainerNo]
	ld b, 0
.encounter
	inc b
	sub 3
	jr nz, .encounter
	ret

.Rival1Parties:
	dba Rival1MewData, Rival1MewtwoData
.Rival2Parties:
	dba Rival2MewData, Rival2MewtwoData
.Rival3Parties:
	dba Rival3MewData, Rival3MewtwoData

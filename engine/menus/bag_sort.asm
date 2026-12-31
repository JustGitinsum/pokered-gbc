PUSHS
SECTION "Bag sorting", ROMX

DEF BAG_SORT_SCRATCH_BYTES EQU 10
ASSERT BAG_SORT_SCRATCH_BYTES % 2 == 0
ASSERT wBagSortScratchEnd <= wBuffer + BAG_SORT_SCRATCH_BYTES

; Carry is set only when START was handled by the player Bag.
TryBagSort::
	ld a, [wListMenuID]
	cp ITEMLISTMENU
	jr z, .checkBag
	and a
	ret
.checkBag
	ld a, [wBagPocketsFlags]
	bit BIT_PRINT_INFO_BOX, a
	ret z
	xor a
	ld [wMenuItemToSwap], a
	ld a, [wCurrentMenuItem]
	push af
	ld a, [wListScrollOffset]
	push af
	ldh a, [hUILayoutFlags]
	push af
	res BIT_DOUBLE_SPACED_MENU, a
	res BIT_SINGLE_SPACED_LINES, a
	ldh [hUILayoutFlags], a
	hlcoord 0, 12
	lb bc, 4, 18
	call TextBoxBorder
	hlcoord 1, 14
	ld de, .prompt
	call PlaceString
	hlcoord 7, 2
	lb bc, 7, 11
	call TextBoxBorder
	hlcoord 9, 4
	ld de, .byType
	ld a, [wBagPocketsFlags]
	bit BIT_TM_HM_POCKET, a
	jr nz, .machines
	bit BIT_KEY_ITEMS_POCKET, a
	jr z, .firstOption
	ld de, .usable
	jr .firstOption
.machines
	ld de, .byNumber
.firstOption
	call PlaceString
	hlcoord 9, 6
	ld de, .byName
	ld a, [wBagPocketsFlags]
	bit BIT_TM_HM_POCKET, a
	jr z, .secondOption
	ld de, .byMove
.secondOption
	call PlaceString
	hlcoord 9, 8
	ld de, .cancel
	ld a, [wBagPocketsFlags]
	bit BIT_TM_HM_POCKET, a
	jr z, .thirdOption
	ld de, .byPower
.thirdOption
	call PlaceString
	ld a, 2
	ld [wMaxMenuItem], a
	ld a, 4
	ld [wTopMenuItemY], a
	ld a, 8
	ld [wTopMenuItemX], a
	ld a, PAD_A | PAD_B
	ld [wMenuWatchedKeys], a
	xor a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ld [wMenuWatchMovingOutOfBounds], a
.waitInput
	call HandleMenuInput
	bit B_PAD_B, a
	jr nz, .cancelled
	bit B_PAD_A, a
	jr z, .waitInput
	ld a, [wCurrentMenuItem]
	cp 2
	jr nz, .sort
	ld a, [wBagPocketsFlags]
	bit BIT_TM_HM_POCKET, a
	jr z, .cancelled
.sort
	call SortCurrentBagPocket
	pop af
	ldh [hUILayoutFlags], a
	pop af
	pop af
	xor a
	ld [wListScrollOffset], a
	ld [wCurrentMenuItem], a
	scf
	ret
.cancelled
	pop af
	ldh [hUILayoutFlags], a
	pop af
	ld [wListScrollOffset], a
	pop af
	ld [wCurrentMenuItem], a
	scf
	ret

.prompt           db "How do you want to<NEXT>sort items?@"
.byType           db "By Type@"
.usable           db "Usable@"
.byNumber         db "By Number@"
.byName           db "By Name@"
.byMove           db "By Move@"
.byPower          db "By Power@"
.cancel           db "Cancel@"

; Save the even-sized scratch region in pairs, including FarCopyData's byte.
SortCurrentBagPocket:
	ld hl, wBuffer
	ld b, BAG_SORT_SCRATCH_BYTES / 2
.saveScratch
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	push de
	dec b
	jr nz, .saveScratch
	ld a, [wCurrentMenuItem]
	ld [wBagSortMode], a
	ld a, [wListCount]
	cp 2
	jr c, .restoreScratch
	dec a
	ld [wBagSortPass], a
	; Stable adjacent swaps keep equal stacks in their original order.
.pass
	ld a, [wBagSortPass]
	ld [wBagSortCount], a
	ld a, [wListPointer]
	ld l, a
	ld a, [wListPointer + 1]
	ld h, a
	inc hl
.compare
	ld a, [hl]
	ld [wBagSortLeft], a
	inc hl
	inc hl
	ld a, [hld]
	ld [wBagSortRight], a
	dec hl
	push hl
	call CompareBagSortItems
	pop hl
	jr nc, .next
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld c, a
	ld a, [hld]
	dec hl
	ld [hli], a
	inc hl
	ld a, b
	ld [hli], a
	ld a, [hl]
	dec hl
	dec hl
	ld [hli], a
	inc hl
	ld a, c
	ld [hl], a
	dec hl
	dec hl
	dec hl
.next
	inc hl
	inc hl
	ld a, [wBagSortCount]
	dec a
	ld [wBagSortCount], a
	jr nz, .compare
	ld a, [wBagSortPass]
	dec a
	ld [wBagSortPass], a
	jr nz, .pass
.restoreScratch
	ld hl, wBuffer + BAG_SORT_SCRATCH_BYTES - 1
	ld b, BAG_SORT_SCRATCH_BYTES / 2
.restoreLoop
	pop de
	ld a, d
	ld [hld], a
	ld a, e
	ld [hld], a
	dec b
	jr nz, .restoreLoop
	ret

; Carry means the left entry belongs after the right entry.
CompareBagSortItems:
	ld a, [wBagSortLeft]
	ld b, a
	ld a, [wBagSortRight]
	cp b
	ret z
	ld a, b
	call GetBagSortKey
	ld [wBagSortLeftKey], a
	ld a, [wBagSortRight]
	call GetBagSortKey
	ld b, a
	ld a, [wBagSortLeftKey]
	cp b
	jr nz, .ordered
	; Names break ties, including equal power and the two key-item groups.
	ld a, [wBagSortLeft]
	call GetBagSortNameRank
	ld [wBagSortLeftKey], a
	ld a, [wBagSortRight]
	call GetBagSortNameRank
	ld b, a
	ld a, [wBagSortLeftKey]
	cp b
.ordered
	ret z
	ccf
	ret

; Lower keys sort first. Name sorting gives every item the same key.
GetBagSortKey:
	ld b, a
	ld a, [wBagSortMode]
	cp 1
	jr z, .sameKey
	ld a, [wBagPocketsFlags]
	bit BIT_TM_HM_POCKET, a
	jr nz, .machine
	bit BIT_KEY_ITEMS_POCKET, a
	jr nz, .keyItem
	ld hl, BagItemTypeOrder
	ld a, b
	jp FindBagSortItem
.keyItem
	ld hl, UsableBagKeyItems
	ld a, b
	call FindBagSortItem
	cp $ff
	ld a, 0
	ret nz
	inc a
	ret
.machine
	ld a, [wBagSortMode]
	and a
	ld a, b
	ret z
	call BagSortMachineMove
	cp COUNTER
	jr z, .noPower
	dec a
	ld hl, Moves + MOVE_EFFECT
	ld bc, MOVE_LENGTH
	call AddNTimes
	ld de, wBagSortMoveEffect
	ld bc, 2
	ld a, BANK(Moves)
	call FarCopyData
	ld a, [wBagSortMoveEffect]
	cp OHKO_EFFECT
	jr z, .noPower
	cp SPECIAL_DAMAGE_EFFECT
	jr z, .noPower
	cp SUPER_FANG_EFFECT
	jr z, .noPower
	ld a, [wBagSortMovePower]
	and a
	jr z, .noPower
	cpl
	ret
.noPower
	ld a, $ff
	ret
.sameKey
	xor a
	ret

; Return the index in a, or $ff when the item is absent.
FindBagSortItem:
	ld b, a
	ld c, 0
.loop
	ld a, [hli]
	cp $ff
	ret z
	cp b
	ld a, c
	ret z
	inc c
	jr .loop

GetBagSortNameRank:
	ld b, a
	ld a, [wBagPocketsFlags]
	bit BIT_TM_HM_POCKET, a
	ld hl, BagItemNameOrder
	jr z, .find
	ld hl, BagMachineNameOrder
.find
	ld a, b
	jp FindBagSortItem

BagSortMachineMove:
	cp TM01
	jr nc, .tm
	sub HM01
	add NUM_TMS + 1
	jr .lookup
.tm
	sub TM01 - 1
.lookup
	ld [wTempTMHM], a
	callfar TMToMove
	ld a, [wTempTMHM]
	ret

; Explicit type order, including relative strength within medicine and balls.
BagItemTypeOrder:
	db POTION, SUPER_POTION, FRESH_WATER, SODA_POP, LEMONADE
	db HYPER_POTION, MAX_POTION, FULL_RESTORE
	db FULL_HEAL
	db ETHER, MAX_ETHER, ELIXER, MAX_ELIXER
	db REVIVE, MAX_REVIVE
	db POKE_BALL, GREAT_BALL, ULTRA_BALL, MASTER_BALL
	db POKE_DOLL, X_ACCURACY, X_ATTACK, X_DEFEND, X_SPECIAL, X_SPEED
	db ESCAPE_ROPE, REPEL, SUPER_REPEL, MAX_REPEL
	db CALCIUM, CARBOS, HP_UP, IRON, PP_MAX, PROTEIN, RARE_CANDY
	db DAWN_STONE, DUSK_STONE, FIRE_STONE, LEAF_STONE, LINK_STONE
	db METAL_COAT, MOON_STONE, RAZOR_FANG, THUNDER_STONE, WATER_STONE
	db NUGGET
	db $ff

; Context restrictions do not change this grouping; Oak's Parcel is passive.
UsableBagKeyItems:
	db TOWN_MAP, BICYCLE, SURFBOARD, POKEDEX, CARD_KEY, COIN_CASE
	db ITEMFINDER, POKE_FLUTE, EXP_ALL, DEX_NAV, FISHING_ROD
	db $ff

; Keep these lists in displayed-name order when item or move names change.
BagItemNameOrder:
	db SURFBOARD, ITEM_2C, ITEM_4D
	db BICYCLE, BIKE_VOUCHER, BOULDERBADGE
	db CALCIUM, CARBOS, CARD_KEY, CASCADEBADGE, COIN, COIN_CASE
	db DAWN_STONE, DEX_NAV, DOME_FOSSIL, DUSK_STONE, EARTHBADGE
	db ELIXER, ESCAPE_ROPE, ETHER, EXP_ALL, FIRE_STONE, FISHING_ROD
	db FRESH_WATER, FULL_HEAL, FULL_RESTORE, GOLD_TEETH, GREAT_BALL
	db HELIX_FOSSIL, HP_UP, HYPER_POTION, IRON, ITEMFINDER, JAW_FOSSIL
	db LEAF_STONE, LEMONADE, LIFT_KEY, LINK_STONE, MARSHBADGE, MASTER_BALL
	db MAX_ELIXER, MAX_ETHER, MAX_POTION, MAX_REPEL, MAX_REVIVE
	db METAL_COAT, MOON_STONE, NUGGET, OAKS_PARCEL, OLD_AMBER
	db POKE_BALL, POKE_DOLL, POKE_FLUTE, POKEDEX, POTION, PP_MAX, ITEM_32
	db PROTEIN, RAINBOWBADGE, RARE_CANDY, RAZOR_FANG, REPEL, REVIVE
	db S_S_TICKET, SAFARI_BALL, SAIL_FOSSIL, SECRET_KEY, SILPH_SCOPE
	db SODA_POP, SOULBADGE, SUPER_POTION, SUPER_REPEL, THUNDERBADGE
	db THUNDER_STONE, TOWN_MAP, ULTRA_BALL, VOLCANOBADGE, WATER_STONE
	db X_ACCURACY, X_ATTACK, X_DEFEND, X_SPECIAL, X_SPEED
	ASSERT @ - BagItemNameOrder == NUM_ITEMS
	db $ff

BagMachineNameOrder:
	db TM_ACCELEROCK, TM_AERIAL_ACE, TM_AIR_SLASH, TM_ANCIENTPOWER
	db TM_AURA_SPHERE, TM_AURA_WHEEL, TM_AURORA_BEAM, TM_BUBBLEBEAM
	db TM_CLOSE_COMBAT, HM_CUT, TM_DARK_PULSE, TM_DIG, TM_DRAGON_CLAW
	db TM_DRAGON_PULSE, TM_DRAGONBREATH, TM_EARTH_POWER, TM_EARTHQUAKE
	db TM_ENERGY_BALL, TM_FIRE_FANG, TM_FIRE_PUNCH, TM_FLAMETHROWER
	db HM_FLASH, TM_FLASH_CANNON, HM_FLY, TM_GIGA_DRAIN, TM_GLACIAL_LANCE
	db TM_HEAT_CRASH, TM_HYPER_BEAM, TM_ICE_BEAM, TM_ICE_FANG, TM_ICE_PUNCH
	db TM_LEAF_BLADE, TM_MIGHTY_CLEAVE, TM_MOONBLAST, TM_POISON_JAB
	db TM_POWER_GEM, TM_PSYBEAM, TM_PSYCHIC_M, TM_PSYCHO_CUT, TM_SHADOW_BALL
	db TM_SHADOW_CLAW, TM_SIGNAL_BEAM, TM_SLUDGE_BOMB, TM_SPORE, TM_STEEL_WING
	db HM_STRENGTH, HM_SURF, TM_THUNDERFANG, TM_THUNDER_WAVE, TM_THUNDERBOLT
	db TM_THUNDERPUNCH, TM_TOXIC, TM_TRAILBLAZE, TM_WATERFALL, TM_X_SCISSOR
	ASSERT @ - BagMachineNameOrder == NUM_TM_HM
	db $ff

POPS

DisplayItemDescription::
	ld a, [wCurListMenuItem]
	dec a
	cp a, HM01 - 1
	jp c, .NonTMHMs
	ld a, [wCurListMenuItem]
	sub TM01
	jr nc, .tm
	add NUM_TM_HM
.tm
	inc a
	ld [wTempTMHM], a
	predef TMToMove
	ld a, [wTempTMHM]
	ld [wPlayerMoveNum], a
	jr DisplayMoveDescription
.NonTMHMs
	ld hl, wStatusFlags5
	set BIT_NO_TEXT_DELAY, [hl]
	push af
	farcall RestoreItemMenuPalettes
	pop af
	call GetItemDescriptionPointer
	jp PrintText

; Shared TM/HM-style panel for the move in wPlayerMoveNum.
DisplayMoveDescription::
	ld a, [wStatusFlags5]
	push af
	set BIT_NO_TEXT_DELAY, a
	ld [wStatusFlags5], a
	farcall DrawItemMenuDescriptionBorder
	ld a, [wPlayerMoveNum]
	dec a
	ld hl, Moves
	ld bc, MOVE_LENGTH
	call AddNTimes
	ld de, wPlayerMoveNum
	ld a, BANK(Moves)
	call FarCopyData
	ld a, [wPlayerMoveType]
	ld d, a
	ld e, $c9
	farcall LoadTypeIcon4TileAt
	hlcoord 1, 13
	call ShiftMoveStatPositionLeft
	ld a, $c9
	REPT 4
		ld [hli], a
		inc a
	ENDR
	hlcoord 10, 13
	ld de, SwordText3
	call PlaceString
	hlcoord 14, 13
	call ShiftMoveStatPositionRight
	ld de, PercentText3
	call PlaceString
	hlcoord 18, 13
	call ShiftMoveStatPositionRight
	ld de, PPText3
	call PlaceString
	hlcoord 7, 13
	ld de, wPlayerMovePower
	lb bc, 1, 3
	call PrintNumber ; prints the c-digit, b-byte value at de
	farcall DetermineMoveCategory
	; Select the category label and its icon loader, then draw them once.
	ld a, [wPlayerMoveCategory]
	cp MOVE_PHYSICAL
	ld de, PhysicalCatText3
	ld bc, LoadPhysicalMoveIcon
	jr z, .category
	cp MOVE_SPECIAL
	ld de, SpecialCatText3
	ld bc, LoadSpecialMoveIcon
	jr z, .category
	hlcoord 7, 13
	ld de, NoPowerText3
	call PlaceString
	ld de, StatusCatText3
	ld bc, LoadStatusMoveIcon
.category
	push bc
	hlcoord 5, 13
	call ShiftMoveStatPositionLeft
	call PlaceString
	pop hl
	ASSERT BANK(LoadPhysicalMoveIcon) == BANK(LoadSpecialMoveIcon) \
		&& BANK(LoadPhysicalMoveIcon) == BANK(LoadStatusMoveIcon)
	ld b, BANK(LoadPhysicalMoveIcon)
	call Bankswitch
	farcall SetPal_ItemMenu
	ld a, [wPlayerMoveAccuracy] ; this is a 0-255 value, need to get 0-100
	ld hl, 0
	ld b, 0
	ld c, a
	ld a, 100
	call AddNTimes ; add bc to hl a times
	ld bc, 255
	add hl, bc     ; add 255 for rounding correctly
	ld a, h        ; effectively divides hl by 256
	ld [wPlayerMoveAccuracyPercent], a
	hlcoord 11, 13
	call ShiftMoveStatPositionRight
	ld de, wPlayerMoveAccuracyPercent
	lb bc, 1, 3
	call PrintNumber
	; place Max PP value
	hlcoord 16, 13
	call ShiftMoveStatPositionRight
	ld de, wPlayerMoveMaxPP ; wMaxPP
	lb bc, 1, 2
	call PrintNumber
	farcall PrintItemMoveDescription
	pop af
	ld [wStatusFlags5], a
	ret

; The shop and full-screen TM/HM Bag use the wider move-stat row.
ShiftMoveStatPositionLeft:
	call IsWideMoveStatRow
	ret nz
	dec hl
	ret

ShiftMoveStatPositionRight:
	call IsWideMoveStatRow
	ret nz
	inc hl
	ret

; z for the shop or the full-screen Bag's TM/HM pocket.
IsWideMoveStatRow:
	ld a, [wListMenuID]
	cp PRICEDITEMLISTMENU
	jr nz, .checkBag
	ld a, [wPrintItemPrices]
	dec a ; Buy sets 1; the sell quantity menu uses the same ID with 0.
	ret
.checkBag
	cp ITEMLISTMENU
	ret nz
	ld a, [wBagPocketsFlags]
	and (1 << BIT_PRINT_INFO_BOX) | (1 << BIT_TM_HM_POCKET)
	cp (1 << BIT_PRINT_INFO_BOX) | (1 << BIT_TM_HM_POCKET)
	ret

DisplayItemMenuDescription::
	ld a, [wCurListMenuItem]
	dec a
	cp HM01 - 1
	jr c, .normalItem
	call DisplayItemDescription
	farjp DrawItemMenuIcon
.normalItem
	push af
	farcall RestoreItemDescriptionPalettes
	; Reapply the icon's color before text rendering can wait for a frame.
	farcall DrawItemMenuIcon
	pop af
	call GetItemDescriptionPointer
	push hl
	farcall DrawItemMenuDescriptionBorder
	pop hl
	jp PrintText_NoCreatingTextBox

GetItemDescriptionPointer:
	ld hl, ItemDescriptionPointers
	ld bc, 5
	jp AddNTimes

SwordText3:
	db "ら@"
PercentText3:
	db "%@"
PPText3:
	db "り@"
NoPowerText3:
	db "---@"
PhysicalCatText3:
	db "れろ@"
SpecialCatText3:
	db "わを@"
StatusCatText3:
	db "んっ@"


ItemDescriptionPointers:
	text_far _MasterBallDescription
	text_end
	text_far _UltraBallDescription
	text_end
	text_far _GreatBallDescription
	text_end
	text_far _PokeBallDescription
	text_end
	text_far _TownMapDescription
	text_end
	text_far _BicycleDescription
	text_end
	text_far _UnusedItemDescription
	text_end
	text_far _UnusedItemDescription
	text_end
	text_far _UnusedItemDescription
	text_end
	text_far _MoonStoneDescription
	text_end
	text_far _LinkStoneDescription
	text_end
	text_far _DawnStoneDescription
	text_end
	text_far _DuskStoneDescription
	text_end
	text_far _MetalCoatDescription
	text_end
	text_far _RazorFangDescription
	text_end
	text_far _FullRestoreDescription
	text_end
	text_far _MaxPotionDescription
	text_end
	text_far _HyperPotionDescription
	text_end
	text_far _SuperPotionDescription
	text_end
	text_far _PotionDescription
	text_end
	text_far _UnusedItemDescription
	text_end
	text_far _UnusedItemDescription
	text_end
	text_far _UnusedItemDescription
	text_end
	text_far _UnusedItemDescription
	text_end
	text_far _UnusedItemDescription
	text_end
	text_far _UnusedItemDescription
	text_end
	text_far _UnusedItemDescription
	text_end
	text_far _UnusedItemDescription
	text_end
	text_far _EscapeRopeDescription
	text_end
	text_far _RepelDescription
	text_end
	text_far _OldAmberDescription
	text_end
	text_far _FireStoneDescription
	text_end
	text_far _ThunderStoneDescription
	text_end
	text_far _WaterStoneDescription
	text_end
	text_far _HPUpDescription
	text_end
	text_far _ProteinDescription
	text_end
	text_far _IronDescription
	text_end
	text_far _CarbosDescription
	text_end
	text_far _CalciumDescription
	text_end
	text_far _RareCandyDescription
	text_end
	text_far _DomeFossilDescription
	text_end
	text_far _HelixFossilDescription
	text_end
	text_far _SecretKeyDescription
	text_end
	text_far _UnusedItemDescription
	text_end
	text_far _BikeVoucherDescription
	text_end
	text_far _XAccuracyDescription
	text_end
	text_far _LeafStoneDescription
	text_end
	text_far _CardKeyDescription
	text_end
	text_far _NuggetDescription
	text_end
	text_far _UnusedItemDescription
	text_end
	text_far _PokeDollDescription
	text_end
	text_far _FullHealDescription
	text_end
	text_far _ReviveDescription
	text_end
	text_far _MaxReviveDescription
	text_end
	text_far _JawFossilDescription
	text_end
	text_far _SuperRepelDescription
	text_end
	text_far _MaxRepelDescription
	text_end
	text_far _SailFossilDescription
	text_end
	text_far _UnusedItemDescription
	text_end
	text_far _FreshWaterDescription
	text_end
	text_far _SodaPopDescription
	text_end
	text_far _LemonadeDescription
	text_end
	text_far _SSTicketDescription
	text_end
	text_far _GoldTeethDescription
	text_end
	text_far _XAttackDescription
	text_end
	text_far _XDefendDescription
	text_end
	text_far _XSpeedDescription
	text_end
	text_far _XSpecialDescription
	text_end
	text_far _CoinCaseDescription
	text_end
	text_far _OaksParcelDescription
	text_end
	text_far _ItemfinderDescription
	text_end
	text_far _SilphScopeDescription
	text_end
	text_far _PokeFluteDescription
	text_end
	text_far _LiftKeyDescription
	text_end
	text_far _ExpAllDescription
	text_end
	text_far _DexNavDescription
	text_end
	text_far _UnusedItemDescription ; ITEM_4D (was GOOD_ROD)
	text_end
	text_far _FishingRodDescription
	text_end
	text_far _PPUpDescription
	text_end
	text_far _EtherDescription
	text_end
	text_far _MaxEtherDescription
	text_end
	text_far _ElixerDescription
	text_end
	text_far _MaxElixerDescription
	text_end
	; text_far _HM01Description
	; text_end
	; text_far _HM02Description
	; text_end
	; text_far _HM03Description
	; text_end
	; text_far _HM04Description
	; text_end
	; text_far _HM05Description
	; text_end
	; text_far _TM01Description
	; text_end
	; text_far _TM02Description
	; text_end
	; text_far _TM03Description
	; text_end
	; text_far _TM04Description
	; text_end
	; text_far _TM05Description
	; text_end
	; text_far _TM06Description
	; text_end
	; text_far _TM07Description
	; text_end
	; text_far _TM08Description
	; text_end
	; text_far _TM09Description
	; text_end
	; text_far _TM10Description
	; text_end
	; text_far _TM11Description
	; text_end
	; text_far _TM12Description
	; text_end
	; text_far _TM13Description
	; text_end
	; text_far _TM14Description
	; text_end
	; text_far _TM15Description
	; text_end
	; text_far _TM16Description
	; text_end
	; text_far _TM17Description
	; text_end
	; text_far _TM18Description
	; text_end
	; text_far _TM19Description
	; text_end
	; text_far _TM20Description
	; text_end
	; text_far _TM21Description
	; text_end
	; text_far _TM22Description
	; text_end
	; text_far _TM23Description
	; text_end
	; text_far _TM24Description
	; text_end
	; text_far _TM25Description
	; text_end
	; text_far _TM26Description
	; text_end
	; text_far _TM27Description
	; text_end
	; text_far _TM28Description
	; text_end
	; text_far _TM29Description
	; text_end
	; text_far _TM30Description
	; text_end
	; text_far _TM31Description
	; text_end
	; text_far _TM32Description
	; text_end
	; text_far _TM33Description
	; text_end
	; text_far _TM34Description
	; text_end
	; text_far _TM35Description
	; text_end
	; text_far _TM36Description
	; text_end
	; text_far _TM37Description
	; text_end
	; text_far _TM38Description
	; text_end
	; text_far _TM39Description
	; text_end
	; text_far _TM40Description
	; text_end
	; text_far _TM41Description
	; text_end
	; text_far _TM42Description
	; text_end
	; text_far _TM43Description
	; text_end
	; text_far _TM44Description
	; text_end
	; text_far _TM45Description
	; text_end
	; text_far _TM46Description
	; text_end
	; text_far _TM47Description
	; text_end
	; text_far _TM48Description
	; text_end
	; text_far _TM49Description
	; text_end
	; text_far _TM50Description
	; text_end
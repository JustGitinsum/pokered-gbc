; Buy and Bag borrow nine textbox tiles for a 24x24 icon.
DEF ITEM_MENU_ICON_TILE EQU $60
DEF ITEM_ICON_TILES EQU 9
DEF PARTY_ITEM_ICON_TILE EQU PARTY_LENGTH * 8

DrawItemMenuIcon::
	xor a
	ld [wBuyMenuPartyIconAnimationMask], a
	ld [wBuyMenuPartyIconAnimationCounter], a
	ld a, [wListMenuID]
	cp PRICEDITEMLISTMENU
	jr nz, .itemIcon
	call HideSprites
.itemIcon
	ld a, [wCurItem]
	ld hl, ItemIconPointers
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld e, a
	or d
	jp z, ClearItemMenuIcon
	push de
	ld a, [wCurItem]
	cp HM01
	jr c, .itemPalette
	cp TM01 + NUM_TMS
	jr nc, .itemPalette
	farcall SetPal_TMHMDisc
	jr .loadGraphics
.itemPalette
	ld hl, ItemIconPalettes
	ld c, a
	ld b, 0
	add hl, bc
	ld d, [hl]
	farcall SetPal_ItemMenuIcon
.loadGraphics
	; A matched icon replaces all nine tiles; only missing items need clearing.
	pop de
	ld hl, vChars2 tile ITEM_MENU_ICON_TILE
	lb bc, BANK(ItemIconPointers), ITEM_ICON_TILES
	call CopyVideoData
	call GetItemMenuIconPosition
	ld a, ITEM_MENU_ICON_TILE
	ld b, 3
.row
	ld c, 3
.tile
	ld [hli], a
	inc a
	dec c
	jr nz, .tile
	ld de, SCREEN_WIDTH - 3
	add hl, de
	dec b
	jr nz, .row
	ld a, [wListMenuID]
	cp PRICEDITEMLISTMENU
	ret nz
	ld a, [wCurItem]
	cp HM01
	ret c
	cp TM01 + NUM_TMS
	ret nc
	farjp DrawBuyMenuPartyIcons

ClearItemMenuIcon::
	xor a
	ld [wBuyMenuPartyIconAnimationMask], a
	ld [wBuyMenuPartyIconAnimationCounter], a
	ld a, [wListMenuID]
	cp PRICEDITEMLISTMENU
	call z, HideSprites
	call GetItemMenuIconPosition
	lb bc, 3, 3
	jp ClearScreenArea

GetItemMenuIconPosition:
	hlcoord 1, 2
	ld a, [wListMenuID]
	cp ITEMLISTMENU
	jr z, .bagIcon
	cp PRICEDITEMLISTMENU
	ret z
	hlcoord 1, 4
	ret
.bagIcon
	hlcoord 1, 8
	ret

; wWhichPokemon is the selected bag slot before the party menu reuses it.
SavePartyItemInfo::
	ld a, [wCurItem]
	ld [wPartyItemID], a
	farcall GetBagItemList
	inc hl
	inc hl
	ld a, [wWhichPokemon]
	add a
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hl]
	ld [wPartyItemQuantity], a
	ret

DrawPartyItemUsePrompt::
	hlcoord 0, 12
	lb bc, 4, 18
	call TextBoxBorder
	hlcoord 5, 14
	ld de, .prompt
	call PlaceString
	hlcoord 1, 16
	ld [hl], "×"
	inc hl
	ld de, wPartyItemQuantity
	lb bc, 1, 2
	call PrintNumber
	ld a, [wPartyItemID]
	ld [wNamedObjectIndex], a
	call GetItemName
	hlcoord 5, 16
	call PlaceString
	ld a, "?"
	ld [bc], a
	call DrawPartyItemIcon
	ret
.prompt
	db "Use item@"

; The party's BG tiles and palettes are occupied by HP bars and status icons.
DrawPartyItemIcon::
	ld a, [wPartyItemID]
	ld hl, ItemIconPointers
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld e, a
	or d
	ret z
	ld hl, vSprites tile PARTY_ITEM_ICON_TILE
	lb bc, BANK(ItemIconPointers), ITEM_ICON_TILES
	call CopyVideoData
	ld a, [wPartyItemID]
	ld hl, ItemIconPalettes
	ld c, a
	ld b, 0
	add hl, bc
	ld d, [hl]
	ld e, 7
	farcall LoadSGBPalette_Sprite
	ldh a, [rWBK]
	ld b, a
	ld a, 2
	ldh [rWBK], a
	push bc
	ld hl, W2_SpritePaletteMap + PARTY_ITEM_ICON_TILE
	ld bc, ITEM_ICON_TILES
	ld a, 7
	call FillMemory
	ld a, 1
	ld [W2_ForceOBPUpdate], a
	pop bc
	ld a, b
	ldh [rWBK], a
	ld hl, .oam
	ld de, wShadowOAM + PARTY_LENGTH * 4 * 4
	ld bc, ITEM_ICON_TILES * 4
	jp CopyData
.oam
	FOR row, 0, 3
		FOR col, 0, 3
			db 16 + (13 + row) * 8, 8 + (1 + col) * 8, PARTY_ITEM_ICON_TILE + row * 3 + col, 7
		ENDR
	ENDR

FinishPartyItemMenuSelection::
	call RecordPartyItemMenuSelection
	bit 1, a ; cancelled selection
	jr nz, HidePartyItemIcon
	; The prompt still owns the icon until a result box replaces it.
	ld hl, wPartyItemMenuState
	set BIT_PARTY_ITEM_ICON_PENDING, [hl]
	ret
HidePartyItemIcon::
	ld hl, wPartyItemMenuState
	res BIT_PARTY_ITEM_ICON_PENDING, [hl]
	ld hl, wShadowOAM + PARTY_LENGTH * 4 * 4
	ld bc, ITEM_ICON_TILES * 4
	xor a
	jp FillMemory

RecordPartyItemMenuSelection::
	; DisplayPartyMenu's carry distinguishes cancelling from choosing a mon.
	ld a, 1
	jr nc, .recordResult
	inc a
.recordResult
	ld b, a
	ld a, [wPartyItemMenuState]
	and PARTY_ITEM_USE_ACTIVE
	or b
	ld [wPartyItemMenuState], a
	ret

DrawPartyMenuWithoutSpriteFlash::
	xor a
	ldh [hAutoBGTransferEnabled], a
	call ClearScreen
	; Move learning/evolution can replace bank-0 sprites, but preserve the
	; bank-1 status graphics loaded by the initial party draw.
	farcall LoadPartyMonSpritesDuringVBlank
	jp RedrawPartyMenu

UsePartyBagItem::
	ld a, [wCurItem]
	cp HM01
	jp nc, UseItem
	ld a, [wWhichPokemon]
	push af
	ld a, [wCurItem]
	push af
	ld a, PARTY_ITEM_USE_ACTIVE
	ld [wPartyItemMenuState], a
.useItem
	; Party-use consumables occupy the Items pocket; its count drops when
	; the selected stack is exhausted, even if another stack has the same ID.
	ld a, [wNumBagItems]
	push af
	call UseItem
	pop bc
	ld a, [wPartyItemMenuState]
	cp PARTY_ITEM_USE_ACTIVE | 1
	jr nz, .done
	ld a, [wNumBagItems]
	cp b
	jr nz, .done
	pop af
	ld [wCurItem], a
	pop af
	ld [wWhichPokemon], a
	push af
	ld a, [wCurItem]
	push af
	ld a, PARTY_ITEM_USE_REPEAT
	ld [wPartyItemMenuState], a
	jr .useItem
.done
	xor a
	ld [wPartyItemMenuState], a
	pop af
	pop af
	ret

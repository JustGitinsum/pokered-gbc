CheckLedgesAndIceCavernCollision::
	ld a, [wCurMapTileset]
	cp ICE_CAVERN
	jr z, .currentMap
	call HandleLedges
	and a
	ret
.currentMap
	ld de, 0
	jr CheckIceCavernCollision

CheckIceCavernCollisionFromBackup::
	ld a, [wCurMapTileset]
	cp ICE_CAVERN
	jr z, .iceCavern
	and a
	ret
.iceCavern
	ld de, wTileMapBackup2 - wTileMap

CheckIceCavernCollision:
; DE selects the live map or the screen saved behind the menu.
	ld a, [wSpritePlayerStateData1FacingDirection]
	cp SPRITE_FACING_DOWN
	jr z, .down
	cp SPRITE_FACING_UP
	jr z, .up
	cp SPRITE_FACING_LEFT
	jr z, .left
	cp SPRITE_FACING_RIGHT
	jr nz, .noCollision
	ld a, d
	or e
	jr z, .right
; Buffer 2 contains the Start menu here, not the original map tiles.
	ld hl, wIceCavernMenuRightTiles
	ld bc, 0
	jr .scanDestination
.right
	hlcoord 10, 8
	jr .checkDestination
.left
	hlcoord 6, 8
	jr .checkDestination
.up
	hlcoord 8, 6
	jr .checkDestination
.down
	hlcoord 8, 10
.checkDestination
	add hl, de
	ld bc, SCREEN_WIDTH - 2
.scanDestination
	call .checkSolidSquare
	ret c
	ld a, [wSpritePlayerStateData1FacingDirection]
	cp SPRITE_FACING_DOWN
	jr z, .checkDownLedge
	cp SPRITE_FACING_UP
	jr nz, .noCollision
; Ledge graphics occupy the upper row of a movement square.
	hlcoord 8, 8
	add hl, de
	call .hasLedgeTile
	jr nz, .noCollision
	hlcoord 8, 6
	add hl, de
	call .hasLedgeTile
	jr nz, .collision
	jr .noCollision
.checkDownLedge
	hlcoord 8, 8
	add hl, de
	call .hasLedgeTile
	jr z, .noCollision
	hlcoord 8, 10
	add hl, de
	call .hasLedgeTile
	jr z, .collision
.noCollision
	and a
	ret
.checkMapSolidSquare
; DE carries the tilemap pointer across the bank switch.
	ld h, d
	ld l, e
	ld bc, SCREEN_WIDTH - 2
.checkSolidSquare
; Check all four graphics tiles in the destination movement square.
	ld a, [hli]
	call .isSolidTile
	ret c
	ld a, [hli]
	call .isSolidTile
	ret c
	add hl, bc
	ld a, [hli]
	call .isSolidTile
	ret c
	ld a, [hl]
	jr .isSolidTile
.isSolidTile
	cp $2b
	jr c, .noCollision
	cp $2f
	jr c, .collision
	cp $37
	jr c, .noCollision
	cp $40
	jr nc, .noCollision
.collision
	scf
	ret
.hasLedgeTile
	ld a, [hli]
	call .isLedgeTile
	ret z
	ld a, [hl]
.isLedgeTile
	cp $29
	ret z
	cp $2a
	ret

PUSHS
SECTION "Ice Cavern Field Collision", ROMX

CheckIceCavernBoulderCollision::
	ld hl, TilePairCollisionsLand
	call CheckForTilePairCollisions2
	ret c
	ld a, [wCurMapTileset]
	cp ICE_CAVERN
	jr nz, .noCollision
; A boulder moves into the square two steps in front of the player.
	ld a, [wSpritePlayerStateData1FacingDirection]
	cp SPRITE_FACING_DOWN
	jr z, .down
	cp SPRITE_FACING_UP
	jr z, .up
	cp SPRITE_FACING_LEFT
	jr z, .left
	cp SPRITE_FACING_RIGHT
	jr nz, .noCollision
	hlcoord 12, 8
	jr .checkSquare
.left
	hlcoord 4, 8
	jr .checkSquare
.up
	hlcoord 8, 4
	jr .checkSquare
.down
	hlcoord 8, 12
.checkSquare
	ld d, h
	ld e, l
	farjp CheckIceCavernCollision.checkMapSolidSquare
.noCollision
	and a
	ret

GetTileAndCoordsForDialogue::
	farcall _GetTileAndCoordsInFrontOfPlayer
	ldh a, [hTextID]
	and a
	ret nz
	ld a, [wCurMapTileset]
	cp ICE_CAVERN
	ret nz
; The Start menu covers the square immediately to the player's right.
	hlcoord 10, 8
	ld de, wIceCavernMenuRightTiles
	ld bc, 2
	call CopyData
	hlcoord 10, 9
	ld de, wIceCavernMenuRightTiles + 2
	ld bc, 2
	jp CopyData

POPS

CheckSurfingAllowedFromBackup::
	farcall IsSurfingAllowed
	ld hl, wStatusFlags1
	bit BIT_SURF_ALLOWED, [hl]
	ret z
	call CheckIceCavernCollisionFromBackup
	ret nc
	ld hl, wStatusFlags1
	res BIT_SURF_ALLOWED, [hl]
	farjp SurfingAttemptFailed

HandleLedges::
	ld a, [wMovementFlags]
	bit BIT_LEDGE_OR_FISHING, a
	ret nz
	ld a, [wCurMapTileset]
	and a ; OVERWORLD
	ret nz
	predef GetTileAndCoordsInFrontOfPlayer
	ld a, [wSpritePlayerStateData1FacingDirection]
	ld b, a
	lda_coord 8, 9
	ld c, a
	ld a, [wTileInFrontOfPlayer]
	ld d, a
	ld hl, LedgeTiles
.loop
	ld a, [hli]
	cp $ff
	ret z
	cp b
	jr nz, .nextLedgeTile1
	ld a, [hli]
	cp c
	jr nz, .nextLedgeTile2
	ld a, [hli]
	cp d
	jr nz, .nextLedgeTile3
	ld a, [hl]
	ld e, a
	jr .foundMatch
.nextLedgeTile1
	inc hl
.nextLedgeTile2
	inc hl
.nextLedgeTile3
	inc hl
	jr .loop
.foundMatch
	ldh a, [hJoyHeld]
	and e
	ret z
StartLedgeHop::
; E = joypad direction; also used for scripted hops without a ledge tile.
	ld a, PAD_BUTTONS | PAD_CTRL_PAD
	ld [wJoyIgnore], a
	ld hl, wMovementFlags
	set BIT_LEDGE_OR_FISHING, [hl]
	call StartSimulatingJoypadStates
	ld a, e
	ld [wSimulatedJoypadStatesEnd], a
	ld [wSimulatedJoypadStatesEnd + 1], a
	ld a, $2
	ld [wSimulatedJoypadStatesIndex], a
	call LoadHoppingShadowOAM
	ld a, SFX_LEDGE
	call PlaySound
	ret

INCLUDE "data/tilesets/ledge_tiles.asm"

LoadHoppingShadowOAM:
	ld hl, vChars1 tile $7f
	ld de, LedgeHoppingShadow
	lb bc, BANK(LedgeHoppingShadow), (LedgeHoppingShadowEnd - LedgeHoppingShadow) / $8
	call CopyVideoDataDouble
	ld a, $9
	lb bc, $54, $48 ; b, c = y, x coordinates of shadow
	ld de, LedgeHoppingShadowOAMBlock
	call WriteOAMBlock
	ret

LedgeHoppingShadow:
	INCBIN "gfx/overworld/shadow.1bpp"
LedgeHoppingShadowEnd:

LedgeHoppingShadowOAMBlock:
; tile ID, attributes
	db $ff, OAM_PAL1
	db $ff, OAM_XFLIP
	db $ff, OAM_YFLIP
	db $ff, OAM_XFLIP | OAM_YFLIP

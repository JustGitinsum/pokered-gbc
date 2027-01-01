	db DEX_FRIGIBAX

	db 65, 75, 45, 55, 35, 45
	;  hp  atk def spd sat sdf

	db DRAGON, ICE
	db 45 ; catch rate
	db 64 ; base exp

	INCBIN "gfx/pokemon/gsfront/frigibax.pic", 0, 1
	dw FrigibaxPicFront, FrigibaxPicBack

	db TACKLE, LEER, NO_MOVE, NO_MOVE
	db GROWTH_SLOW

	tmhm ICE_BEAM, DRAGON_PULSE, DIG, DRAGON_CLAW, ICE_FANG, GLACIAL_LANCE, STRENGTH

	db BANK(FrigibaxPicFront)

	db DEX_ARCTIBAX

	db 90, 95, 66, 62, 45, 65
	;  hp  atk def spd sat sdf

	db DRAGON, ICE
	db 25 ; catch rate
	db 148 ; base exp

	INCBIN "gfx/pokemon/gsfront/arctibax.pic", 0, 1
	dw ArctibaxPicFront, ArctibaxPicBack

	db TACKLE, LEER, NO_MOVE, NO_MOVE
	db GROWTH_SLOW

	tmhm AERIAL_ACE, ICE_BEAM, DRAGON_PULSE, DIG, DRAGON_CLAW, ICE_FANG, GLACIAL_LANCE, STRENGTH

	db BANK(ArctibaxPicFront)

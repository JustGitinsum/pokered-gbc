	db DEX_AXEW

	db 46, 87, 60, 57, 30, 40
	;  hp  atk def spd sat sdf

	db DRAGON, DRAGON
	db 75 ; catch rate
	db 64 ; base exp

	INCBIN "gfx/pokemon/gsfront/axew.pic", 0, 1
	dw AxewPicFront, AxewPicBack

	db SCRATCH, LEER, NO_MOVE, NO_MOVE
	db GROWTH_SLOW

	tmhm AERIAL_ACE, X_SCISSOR, TRAILBLAZE, DRAGON_PULSE, POISON_JAB, \
	     DIG, SHADOW_CLAW, DRAGON_CLAW, CUT, SURF, STRENGTH

	db BANK(AxewPicFront)

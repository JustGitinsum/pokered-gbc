	db DEX_FRAXURE

	db 66, 117, 70, 67, 40, 50
	;  hp  atk  def spd sat sdf

	db DRAGON, DRAGON
	db 60 ; catch rate
	db 144 ; base exp

	INCBIN "gfx/pokemon/gsfront/fraxure.pic", 0, 1
	dw FraxurePicFront, FraxurePicBack

	db SCRATCH, LEER, NO_MOVE, NO_MOVE
	db GROWTH_SLOW

	tmhm AERIAL_ACE, X_SCISSOR, TRAILBLAZE, DRAGON_PULSE, POISON_JAB, \
	     DIG, SHADOW_CLAW, DRAGON_CLAW, CUT, SURF, STRENGTH

	db BANK(FraxurePicFront)

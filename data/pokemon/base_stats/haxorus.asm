	db DEX_HAXORUS

	db 76, 147, 90, 97, 60, 70
	;  hp  atk  def spd sat sdf

	db DRAGON, DRAGON
	db 45 ; catch rate
	db 243 ; base exp

	INCBIN "gfx/pokemon/gsfront/haxorus.pic", 0, 1
	dw HaxorusPicFront, HaxorusPicBack

	db SCRATCH, LEER, NO_MOVE, NO_MOVE
	db GROWTH_SLOW

	tmhm AERIAL_ACE, CLOSE_COMBAT, X_SCISSOR, TRAILBLAZE, DRAGON_PULSE, \
	     HYPER_BEAM, POISON_JAB, EARTHQUAKE, DIG, LEAF_BLADE, SHADOW_CLAW, \
	     DRAGON_CLAW, PSYCHO_CUT, CUT, SURF, STRENGTH

	db BANK(HaxorusPicFront)

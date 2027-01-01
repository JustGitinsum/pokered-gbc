	db DEX_DREEPY

	db 28, 60, 30, 82, 40, 30
	;  hp  atk def spd sat sdf

	db DRAGON, GHOST
	db 45 ; catch rate
	db 54 ; base exp

	INCBIN "gfx/pokemon/gsfront/dreepy.pic", 0, 1
	dw DreepyPicFront, DreepyPicBack

	db QUICK_ATTACK, BITE, LICK, POUNCE
	db GROWTH_SLOW

	tmhm DRAGON_PULSE, SHADOW_BALL, THUNDER_WAVE, THUNDERBOLT, \
	     FLAMETHROWER

	db BANK(DreepyPicFront)

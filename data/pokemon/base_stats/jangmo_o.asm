	db DEX_JANGMO_O

	db 45, 55, 65, 45, 45, 45
	;  hp  atk def spd sat sdf

	db DRAGON, DRAGON
	db 45 ; catch rate
	db 60 ; base exp

	INCBIN "gfx/pokemon/gsfront/jangmo-o.pic", 0, 1
	dw JangmoOPicFront, JangmoOPicBack

	db TACKLE, LEER, NO_MOVE, NO_MOVE
	db GROWTH_SLOW

	tmhm X_SCISSOR, DRAGON_PULSE, EARTHQUAKE, SHADOW_CLAW, \
	     DRAGON_CLAW, STRENGTH

	db BANK(JangmoOPicFront)

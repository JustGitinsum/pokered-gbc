	db DEX_HAKAMO_O

	db 55, 75, 90, 65, 65, 70
	;  hp  atk def spd sat sdf

	db DRAGON, FIGHTING
	db 45 ; catch rate
	db 147 ; base exp

	INCBIN "gfx/pokemon/gsfront/hakamo-o.pic", 0, 1
	dw HakamoOPicFront, HakamoOPicBack

	db TACKLE, LEER, NO_MOVE, NO_MOVE
	db GROWTH_SLOW

	tmhm AERIAL_ACE, CLOSE_COMBAT, X_SCISSOR, DRAGON_PULSE, HYPER_BEAM, \
	     POISON_JAB, MIGHTY_CLEAVE, AURA_WHEEL, EARTHQUAKE, ICE_PUNCH, FLASH_CANNON, \
	     THUNDERPUNCH, HEAT_CRASH, FIRE_PUNCH, SHADOW_CLAW, DRAGON_CLAW, AURA_SPHERE, \
	     FLAMETHROWER, STRENGTH

	db BANK(HakamoOPicFront)

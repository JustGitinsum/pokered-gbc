	db DEX_DRAKLOAK

	db 68, 80, 50, 102, 60, 50
	;  hp  atk def spd  sat sdf

	db DRAGON, GHOST
	db 45 ; catch rate
	db 144 ; base exp

	INCBIN "gfx/pokemon/gsfront/drakloak.pic", 0, 1
	dw DrakloakPicFront, DrakloakPicBack

	db QUICK_ATTACK, BITE, LICK, POUNCE
	db GROWTH_SLOW

	; tm/hm learnset
	tmhm AERIAL_ACE,     AIR_SLASH,      DRAGONBREATH,   TOXIC,          DRAGON_PULSE,   \
		 HYPER_BEAM,     WATERFALL,      SIGNAL_BEAM,    ENERGY_BALL,    SHADOW_CLAW,    \
		 SHADOW_BALL,    DRAGON_CLAW,    THUNDER_WAVE,   THUNDERBOLT,    FLAMETHROWER,   \
		 SURF
	; end

	db BANK(DrakloakPicFront)

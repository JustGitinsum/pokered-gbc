	db DEX_DRAGAPULT

	db 88, 120, 75, 142, 100, 75
	;  hp  atk  def spd  sat  sdf

	db DRAGON, GHOST
	db 45 ; catch rate
	db 255 ; base exp (300 in Scarlet/Violet, capped to one byte)

	INCBIN "gfx/pokemon/gsfront/dragapult.pic", 0, 1
	dw DragapultPicFront, DragapultPicBack

	db QUICK_ATTACK, BITE, LICK, POUNCE
	db GROWTH_SLOW

	; tm/hm learnset
	tmhm AERIAL_ACE,     AIR_SLASH,      DRAGONBREATH,   TOXIC,          DRAGON_PULSE,   \
		 HYPER_BEAM,     WATERFALL,      SIGNAL_BEAM,    ENERGY_BALL,    SHADOW_CLAW,    \
		 SHADOW_BALL,    DRAGON_CLAW,    THUNDER_WAVE,   THUNDERBOLT,    FLAMETHROWER,   \
		 FLY,            SURF
	; end

	db BANK(DragapultPicFront)

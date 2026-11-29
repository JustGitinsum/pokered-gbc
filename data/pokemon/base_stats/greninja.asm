	db DEX_GRENINJA ; pokedex id

	db  72,  95, 67,  122,  103, 71
	;   hp  atk  def  spd  sat  sdf

	db WATER, DARK ; type
	db 45 ; catch rate
	db 210 ; base exp

	INCBIN "gfx/pokemon/gsfront/greninja.pic", 0, 1 ; sprite dimensions
	dw GreninjaPicFront, GreninjaPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm AERIAL_ACE,     AIR_SLASH,      AURORA_BEAM,    CLOSE_COMBAT,   TOXIC,          \
	     X_SCISSOR,      SLUDGE_BOMB,    BUBBLEBEAM,     TRAILBLAZE,     ICE_BEAM,       \
		 HYPER_BEAM,     POISON_JAB,     WATERFALL,      MIGHTY_CLEAVE,  DIG,            \
		 DARK_PULSE,     ICE_PUNCH,      GLACIAL_LANCE,  ACCELEROCK,     SHADOW_CLAW,    \
		 PSYCHO_CUT,     CUT,            SURF,           STRENGTH
	; end

	db BANK(GreninjaPicFront)

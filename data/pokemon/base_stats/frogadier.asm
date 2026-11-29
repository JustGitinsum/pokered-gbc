	db DEX_FROGADIER ; pokedex id

	db  54,  63,  52,  97,  83, 56
	;   hp  atk  def  spd  sat  sdf

	db WATER, WATER ; type
	db 45 ; catch rate
	db 143 ; base exp

	INCBIN "gfx/pokemon/gsfront/frogadier.pic", 0, 1 ; sprite dimensions
	dw FrogadierPicFront, FrogadierPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm AERIAL_ACE,     AIR_SLASH,      AURORA_BEAM,    CLOSE_COMBAT,   TOXIC,          \
	     X_SCISSOR,      SLUDGE_BOMB,    BUBBLEBEAM,     TRAILBLAZE,     ICE_BEAM,       \
		 POISON_JAB,     WATERFALL,      MIGHTY_CLEAVE,  DIG,            DARK_PULSE,     \
		 ICE_PUNCH,      GLACIAL_LANCE,  ACCELEROCK,     SHADOW_CLAW,    PSYCHO_CUT,     \
		 CUT,            SURF,           STRENGTH
	; end

	db BANK(FrogadierPicFront)

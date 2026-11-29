	db DEX_FROAKIE ; pokedex id

	db  41,  56,  40,  71,  62, 44
	;   hp  atk  def  spd  sat  sdf

	db WATER, WATER ; type
	db 45 ; catch rate
	db 63 ; base exp

	INCBIN "gfx/pokemon/gsfront/froakie.pic", 0, 1 ; sprite dimensions
	dw FroakiePicFront, FroakiePicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm AERIAL_ACE,     AIR_SLASH,      AURORA_BEAM,    CLOSE_COMBAT,   TOXIC,          \
	     X_SCISSOR,      SLUDGE_BOMB,    BUBBLEBEAM,     TRAILBLAZE,     ICE_BEAM,       \
		 POISON_JAB,     WATERFALL,      MIGHTY_CLEAVE,  DIG,            DARK_PULSE,     \
		 ICE_PUNCH,      GLACIAL_LANCE,  ACCELEROCK,     SHADOW_CLAW,    PSYCHO_CUT,     \
		 CUT,            SURF,           STRENGTH
	; end

	db BANK(FroakiePicFront)

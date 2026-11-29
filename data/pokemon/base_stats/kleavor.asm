	db DEX_KLEAVOR ; pokedex id

	db  70, 135,  95, 85,  45,  70
	;   hp  atk  def  spd  sat  sdf

	db BUG, ROCK ; type
	db 45 ; catch rate
	db 175 ; base exp

	INCBIN "gfx/pokemon/gsfront/kleavor.pic", 0, 1 ; sprite dimensions
	dw KleavorPicFront, KleavorPicBack

	db LEER, QUICK_ATTACK, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm AERIAL_ACE,     AIR_SLASH,      CLOSE_COMBAT,   TOXIC,          X_SCISSOR,      \
	     TRAILBLAZE,     HYPER_BEAM,     POISON_JAB,     MIGHTY_CLEAVE,  ACCELEROCK,     \
		 LEAF_BLADE,     STEEL_WING,     SHADOW_CLAW,    DRAGON_CLAW,    PSYCHO_CUT,     \
		 CUT,            FLY,            STRENGTH 
	; end

	db BANK(KleavorPicFront)

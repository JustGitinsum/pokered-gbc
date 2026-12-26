	db DEX_CYCLIZAR ; pokedex id

	db  70,  95, 65,  121, 85, 65
	;   hp  atk  def  spd  sat  sdf

	db DRAGON, NORMAL ; type
	db 190 ; catch rate
	db 166 ; base exp

	INCBIN "gfx/pokemon/gsfront/cyclizar.pic", 0, 1 ; sprite dimensions
	dw CyclizarPicFront, CyclizarPicBack

	db GROWL, TACKLE, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm AERIAL_ACE,     DRAGONBREATH,   TOXIC,          FIRE_FANG,      TRAILBLAZE,     \
	     DRAGON_PULSE,   HYPER_BEAM,     POISON_JAB,     THUNDERFANG,    AURA_WHEEL,     \
	     ACCELEROCK,     HEAT_CRASH,     DRAGON_CLAW,    THUNDERBOLT,    FLAMETHROWER,   \
	     CUT,            STRENGTH
	; end

	db BANK(CyclizarPicFront)

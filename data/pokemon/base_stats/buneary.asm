	db DEX_BUNEARY ; pokedex id

	db  55,  66,  44,  85,  44,  56
	;   hp  atk  def  spd  sat  sdf

	db NORMAL, NORMAL ; type
	db 190 ; catch rate
	db 57 ; base exp

	INCBIN "gfx/pokemon/gsfront/buneary.pic", 0, 1 ; sprite dimensions
	dw BunearyPicFront, BunearyPicBack

	db POUND, DEFENSE_CURL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm AURORA_BEAM,    TOXIC,          TRAILBLAZE,     ICE_BEAM,       POISON_JAB,     \
	     DIG,            ICE_PUNCH,      ACCELEROCK,     THUNDERPUNCH,   FIRE_PUNCH,     \
		 SHADOW_BALL,    THUNDER_WAVE,   THUNDERBOLT,    CUT,            STRENGTH
	; end

	db BANK(BunearyPicFront)

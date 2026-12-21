	db DEX_LOPUNNY ; pokedex id

	db  65,  76,  84, 105,  54,  96
	;   hp  atk  def  spd  sat  sdf

	db NORMAL, FIGHTING ; type
	db 60 ; catch rate
	db 116 ; base exp

	INCBIN "gfx/pokemon/gsfront/lopunny.pic", 0, 1 ; sprite dimensions
	dw LopunnyPicFront, LopunnyPicBack

	db POUND, DEFENSE_CURL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm AURORA_BEAM,    CLOSE_COMBAT,   TOXIC,          TRAILBLAZE,     ICE_BEAM,       \
	     HYPER_BEAM,     POISON_JAB,     AURA_WHEEL,     DIG,            ICE_PUNCH,      \
		 ACCELEROCK,     THUNDERPUNCH,   HEAT_CRASH,     FIRE_PUNCH,     SHADOW_BALL,    \
		 THUNDER_WAVE,   THUNDERBOLT,    CUT,            STRENGTH,       FLASH
	; end

	db BANK(LopunnyPicFront)

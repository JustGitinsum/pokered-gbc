	db DEX_REVAVROOM ; pokedex id

	db  80, 119,  90,  90,  54,  67
	;   hp  atk  def  spd  sat  sdf

	db STEEL, POISON ; type
	db 75 ; catch rate
	db 138 ; base exp

	INCBIN "gfx/pokemon/gsfront/revavroom.pic", 0, 1 ; sprite dimensions
	dw RevavroomPicFront, RevavroomPicBack

	db TACKLE, LICK, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC,          SLUDGE_BOMB,    TRAILBLAZE,     HYPER_BEAM,     POISON_JAB,     \
	     MIGHTY_CLEAVE,  AURA_WHEEL,     EARTHQUAKE,     EARTH_POWER,    ACCELEROCK,     \
		 FLASH_CANNON,   HEAT_CRASH,     STRENGTH,       FLASH
	; end

	db BANK(RevavroomPicFront)

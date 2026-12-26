	db DEX_VAROOM ; pokedex id

	db  45,  70,  63,  47,  30, 45
	;   hp  atk  def  spd  sat  sdf

	db STEEL, POISON ; type
	db 190 ; catch rate
	db 50 ; base exp

	INCBIN "gfx/pokemon/gsfront/varoom.pic", 0, 1 ; sprite dimensions
	dw VaroomPicFront, VaroomPicBack

	db TACKLE, LICK, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC,          SLUDGE_BOMB,    TRAILBLAZE,     POISON_JAB,     MIGHTY_CLEAVE,  \
	     AURA_WHEEL,     EARTHQUAKE,     EARTH_POWER,    ACCELEROCK,     FLASH_CANNON,   \
		 HEAT_CRASH,     STRENGTH,       FLASH
	; end

	db BANK(VaroomPicFront)

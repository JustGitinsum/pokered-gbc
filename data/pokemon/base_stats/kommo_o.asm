	db DEX_KOMMO_O

	db 75, 110, 125, 85, 100, 105
	;  hp  atk  def  spd sat  sdf

	db DRAGON, FIGHTING
	db 45 ; catch rate
	db 255 ; base exp (270 in Scarlet/Violet, capped to one byte)

	INCBIN "gfx/pokemon/gsfront/kommo-o.pic", 0, 1
	dw KommoOPicFront, KommoOPicBack

	db TACKLE, LEER, NO_MOVE, NO_MOVE
	db GROWTH_SLOW

	tmhm AERIAL_ACE, CLOSE_COMBAT, X_SCISSOR, DRAGON_PULSE, HYPER_BEAM, \
	     POISON_JAB, MIGHTY_CLEAVE, AURA_WHEEL, EARTHQUAKE, ICE_PUNCH, FLASH_CANNON, \
	     THUNDERPUNCH, HEAT_CRASH, FIRE_PUNCH, SHADOW_CLAW, DRAGON_CLAW, AURA_SPHERE, \
	     FLAMETHROWER, STRENGTH

	db BANK(KommoOPicFront)

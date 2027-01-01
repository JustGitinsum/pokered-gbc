	db DEX_BAXCALIBUR

	db 115, 145, 92, 87, 75, 86
	;  hp   atk  def spd sat sdf

	db DRAGON, ICE
	db 10 ; catch rate
	db 255 ; base exp (300 in Scarlet/Violet, capped to one byte)

	INCBIN "gfx/pokemon/gsfront/baxcalibur.pic", 0, 1
	dw BaxcaliburPicFront, BaxcaliburPicBack

	db TACKLE, LEER, NO_MOVE, NO_MOVE
	db GROWTH_SLOW

	tmhm AERIAL_ACE, ICE_BEAM, DRAGON_PULSE, HYPER_BEAM, THUNDERFANG, \
	     EARTHQUAKE, DIG, DRAGON_CLAW, ICE_FANG, GLACIAL_LANCE, STRENGTH

	db BANK(BaxcaliburPicFront)

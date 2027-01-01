PrizeDifferentMenuPtrs:
	dw PrizeMenuMon1Entries, PrizeMenuMon1Cost
	dw PrizeMenuMon2Entries, PrizeMenuMon2Cost
	dw PrizeMenuTMsEntries,  PrizeMenuTMsCost

NoThanksText:
	db "NO THANKS@"

PrizeMenuMon1Entries:
	db ABRA
	db PINSIR
	db SCYTHER
	db PORYGON
	db "@"

PrizeMenuMon1Cost:
	bcd2 500
	bcd2 2500
	bcd2 3000
	bcd2 6500
	db "@"

PrizeMenuMon2Entries:
	db DRATINI
	db JANGMO_O
	db DREEPY
	db FRIGIBAX
	db "@"

PrizeMenuMon2Cost:
	bcd2 5500
	bcd2 5500
	bcd2 5500
	bcd2 5500
	db "@"

PrizeMenuTMsEntries:
	db TM_MIGHTY_CLEAVE
	db TM_HYPER_BEAM
	db TM_MOONBLAST
	db "@"

PrizeMenuTMsCost:
	bcd2 3300
	bcd2 5500
	bcd2 7700
	db "@"

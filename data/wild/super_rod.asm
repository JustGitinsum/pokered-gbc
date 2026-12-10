; super rod encounters
SuperRodData:
	; map, fishing group
	dbw PALLET_TOWN,         .Group1
	dbw VIRIDIAN_CITY,       .Group2
	dbw CERULEAN_CITY,       .Group3
	dbw VERMILION_CITY,      .Group4
	dbw CELADON_CITY,        .Group5
	dbw FUCHSIA_CITY,        .Group10
	dbw CINNABAR_ISLAND,     .Group8
	dbw ROUTE_4,             .Group3
	dbw ROUTE_6,             .Group3
	dbw ROUTE_10,            .Group5
	dbw ROUTE_11,            .Group4
	dbw ROUTE_12,            .Group7
	dbw ROUTE_13,            .Group7
	dbw ROUTE_17,            .Group7
	dbw ROUTE_18,            .Group7
	dbw ROUTE_19,            .Group8
	dbw ROUTE_20,            .Group8
	dbw ROUTE_21,            .Group8
	dbw ROUTE_22,            .Group2
	dbw ROUTE_23,            .Group9
	dbw ROUTE_24,            .Group3
	dbw ROUTE_25,            .Group11
	dbw CERULEAN_GYM,        .Group3
	dbw VERMILION_DOCK,      .Group4
	dbw SEAFOAM_ISLANDS_B3F, .Group12
	dbw SEAFOAM_ISLANDS_B4F, .Group12
	dbw SAFARI_ZONE_EAST,    .Group6
	dbw SAFARI_ZONE_NORTH,   .Group6
	dbw SAFARI_ZONE_WEST,    .Group6
	dbw SAFARI_ZONE_CENTER,  .Group6
	dbw CERULEAN_CAVE_2F,    .Group13
	dbw CERULEAN_CAVE_B1F,   .Group13
	dbw CERULEAN_CAVE_1F,    .Group13
	db -1 ; end

; fishing groups
; 1-4 entries per group, followed by level/monster pairs.
; Each entry is equally likely on a bite; duplicate entries increase its weight.

.Group1:
	db 4
	db 16, TENTACOOL
	db 17, SHELLDER
	db 20, HORSEA
	db 19, STARYU

.Group2:
	db 3
	db 21, GOLDEEN
	db 18, POLIWAG
	db 15, MAGIKARP

.Group3:
	db 3
	db 17, PSYDUCK
	db 16, GOLDEEN
	db 15, MAGIKARP

.Group4:
	db 4
	db 15, MAGIKARP
	db 16, SEEL
	db 17, HORSEA
	db 18, STARYU

.Group5:
	db 3
	db 23, POLIWHIRL
	db 20, SLOWPOKE
	db 18, MAGIKARP

.Group6:
	db 4
	db 30, DRAGONAIR
	db 24, KRABBY
	db 26, PSYDUCK
	db 25, SLOWPOKE

.Group7:
	db 4
	db 24, TENTACOOL
	db 19, SEEL
	db 21, GOLDEEN
	db 15, MAGIKARP

.Group8:
	db 4
	db 18, STARYU
	db 19, HORSEA
	db 20, SHELLDER
	db 19, GOLDEEN

.Group9:
	db 4
	db 28, SLOWBRO
	db 30, GYARADOS
	db 32, KINGDRA
	db 31, POLIWRATH

.Group10:
	db 4
	db 33, SEAKING
	db 20, KRABBY
	db 20, GOLDEEN
	db 15, MAGIKARP

.Group11: ;Bill's House
	db 3
	db 10, MAGIKARP
	db 15, MAGIKARP
	db 20, DRATINI

.Group12: ;Seafoam
	db 3
	db 31, DEWGONG
	db 32, CLOYSTER
	db 35, LAPRAS

.Group13: ;Endgame
	db 4
	db 50, SLOWBRO
	db 50, GYARADOS
	db 50, KINGDRA
	db 50, POLIWRATH
; Example trainer party with custom moves, DVs, and stat experience:
;	trainer_group
;	def_trainer 1
;	tr_mon 50, RATTATA
;		tr_moves TACKLE, QUICK_ATTACK, HYPER_FANG, GROWL
;		tr_dvs 15, 15, 15, 15 ; Attack, Defense, Speed, Special
;		tr_stat_exp 0, 0, 0, 0, 65535, 0 ; HP, Atk, Def, Spd, Sp. Atk, Sp. Def
;	end_trainer

INCLUDE "data/trainers/macros.asm"

YoungsterData:
	trainer_group
; Route 3
	def_trainer 1
	tr_mon 11, RATTATA
	tr_mon 11, TREECKO
	end_trainer
	def_trainer 2
	tr_mon 14, SPEAROW
	end_trainer
; Mt. Moon 1F
	def_trainer 3
	tr_mon 10, FROAKIE
	tr_mon 10, RATTATA
	tr_mon 10, ZUBAT
	end_trainer
; Route 24
	def_trainer 4
	tr_mon 14, RATTATA
	tr_mon 14, EKANS
	tr_mon 14, GLIGAR
	end_trainer
; Route 25
	def_trainer 5
	tr_mon 15, RATTATA
	tr_mon 15, SPEAROW
	end_trainer
	def_trainer 6
	tr_mon 17, SLOWPOKE
	end_trainer
	def_trainer 7
	tr_mon 14, EKANS
	tr_mon 14, SANDSHREW
	end_trainer
; SS Anne 1F Rooms
	def_trainer 8
	tr_mon 21, NIDORAN_M
	end_trainer
; Route 11
	def_trainer 9
	tr_mon 21, EKANS
	end_trainer
	def_trainer 10
	tr_mon 19, SANDSHREW
	tr_mon 19, GLIGAR
	end_trainer
	def_trainer 11
	tr_mon 17, FROGADIER
	tr_mon 17, RATTATA
	tr_mon 17, RATICATE
	end_trainer
	def_trainer 12
	tr_mon 18, NIDORAN_M
	tr_mon 18, NIDORINO
	end_trainer
; Unused
	def_trainer 13
	tr_mon 17, SPEAROW
	tr_mon 17, RATTATA
	tr_mon 17, RATTATA
	tr_mon 17, SPEAROW
	end_trainer

BugCatcherData:
	trainer_group
; Viridian Forest
	def_trainer 1
	tr_mon 6, WEEDLE
	tr_mon 6, CATERPIE
	end_trainer
	def_trainer 2
	tr_mon 7, WEEDLE
	tr_mon 7, KAKUNA
	tr_mon 7, WEEDLE
	end_trainer
	def_trainer 3
	tr_mon 9, WEEDLE
	end_trainer
; Route 3
	def_trainer 4
	tr_mon 10, CATERPIE
	tr_mon 10, WEEDLE
	tr_mon 10, CATERPIE
	end_trainer
	def_trainer 5
	tr_mon 9, WEEDLE
	tr_mon 9, KAKUNA
	tr_mon 9, CATERPIE
	tr_mon 9, METAPOD
	end_trainer
	def_trainer 6
	tr_mon 11, CATERPIE
	tr_mon 11, METAPOD
	end_trainer
; Mt. Moon 1F
	def_trainer 7
	tr_mon 11, WEEDLE
	tr_mon 11, KAKUNA
	end_trainer
	def_trainer 8
	tr_mon 10, CATERPIE
	tr_mon 10, METAPOD
	tr_mon 10, CATERPIE
	end_trainer
; Route 24
	def_trainer 9
	tr_mon 14, CATERPIE
	tr_mon 14, WEEDLE
	end_trainer
; Route 6
	def_trainer 10
	tr_mon 16, WEEDLE
	tr_mon 16, CATERPIE
	tr_mon 16, WEEDLE
	end_trainer
	def_trainer 11
	tr_mon 20, BUTTERFREE
	end_trainer
; Unused
	def_trainer 12
	tr_mon 18, METAPOD
	tr_mon 18, CATERPIE
	tr_mon 18, VENONAT
	end_trainer
; Route 9
	def_trainer 13
	tr_mon 19, BEEDRILL
	tr_mon 19, BEEDRILL
	end_trainer
	def_trainer 14
	tr_mon 20, CATERPIE
	tr_mon 20, WEEDLE
	tr_mon 20, VENONAT
	end_trainer

LassData:
	trainer_group
; Route 3
	def_trainer 1
	tr_mon 9, BUNEARY
	tr_mon 9, TORCHIC
	end_trainer
	def_trainer 2
	tr_mon 10, RALTS
	tr_mon 10, MAREEP
	end_trainer
	def_trainer 3
	tr_mon 14, JIGGLYPUFF
	end_trainer
; Route 4
	def_trainer 4
	tr_mon 31, PARAS
	tr_mon 31, PARAS
	tr_mon 31, PARASECT
	end_trainer
; Mt. Moon 1F
	def_trainer 5
	tr_mon 11, ODDISH
	tr_mon 11, BELLSPROUT
	end_trainer
	def_trainer 6
	tr_mon 14, CLEFAIRY
	end_trainer
; Route 24
	def_trainer 7
	tr_mon 16, MAREEP
	tr_mon 16, BUNEARY
	end_trainer
	def_trainer 8
	tr_mon 14, TORCHIC
	tr_mon 14, NIDORAN_F
	end_trainer
; Route 25
	def_trainer 9
	tr_mon 15, NIDORAN_M
	tr_mon 15, NIDORAN_F
	end_trainer
	def_trainer 10
	tr_mon 13, TREECKO
	tr_mon 13, TORCHIC
	tr_mon 13, MUDKIP
	end_trainer
; SS Anne 1F Rooms
	def_trainer 11
	tr_mon 18, PIDGEY
	tr_mon 18, FLAAFFY
	end_trainer
; SS Anne 2F Rooms
	def_trainer 12
	tr_mon 18, RATTATA
	tr_mon 18, PIKACHU
	end_trainer
; Route 8
	def_trainer 13
	tr_mon 23, NIDORAN_F
	tr_mon 23, NIDORINA
	end_trainer
	def_trainer 14
	tr_mon 24, MEOWTH
	tr_mon 24, MEOWTH
	tr_mon 24, FLAAFFY
	end_trainer
	def_trainer 15
	tr_mon 19, PIDGEY
	tr_mon 19, RATTATA
	tr_mon 19, NIDORAN_M
	tr_mon 19, MEOWTH
	tr_mon 19, PIKACHU
	end_trainer
	def_trainer 16
	tr_mon 22, CLEFAIRY
	tr_mon 22, CLEFAIRY
	end_trainer
; Celadon Gym
	def_trainer 17
	tr_mon 23, BELLSPROUT
	tr_mon 23, WEEPINBELL
	end_trainer
	def_trainer 18
	tr_mon 23, ODDISH
	tr_mon 23, GLOOM
	end_trainer

SailorData:
	trainer_group
; SS Anne Stern
	def_trainer 1
	tr_mon 18, MACHOP
	tr_mon 18, SHELLDER
	end_trainer
	def_trainer 2
	tr_mon 17, MACHOP
	tr_mon 17, TENTACOOL
	end_trainer
; SS Anne B1F Rooms
	def_trainer 3
	tr_mon 21, SHELLDER
	end_trainer
	def_trainer 4
	tr_mon 17, HORSEA
	tr_mon 17, SHELLDER
	tr_mon 17, TENTACOOL
	end_trainer
	def_trainer 5
	tr_mon 18, TENTACOOL
	tr_mon 18, STARYU
	end_trainer
	def_trainer 6
	tr_mon 17, HORSEA
	tr_mon 17, HORSEA
	tr_mon 17, HORSEA
	end_trainer
	def_trainer 7
	tr_mon 20, MACHOP
	end_trainer
; Vermilion Gym
	def_trainer 8
	tr_mon 21, PIKACHU
	tr_mon 21, PIKACHU
	end_trainer

JrTrainerMData:
	trainer_group
; Pewter Gym
	def_trainer 1
	tr_mon 11, DIGLETT
	tr_mon 11, SANDSHREW
	end_trainer
; Route 24/Route 25
	def_trainer 2
	tr_mon 14, CHARCADET
	tr_mon 14, RIOLU
	end_trainer
; Route 24
	def_trainer 3
	tr_mon 18, SQUIRTLE
	end_trainer
; Route 6
	def_trainer 4
	tr_mon 20, KIRLIA
	end_trainer
	def_trainer 5
	tr_mon 16, MUDKIP
	tr_mon 16, RATICATE
	end_trainer
; Unused
	def_trainer 6
	tr_mon 18, DIGLETT
	tr_mon 18, DIGLETT
	tr_mon 18, SANDSHREW
	end_trainer
; Route 9
	def_trainer 7
	tr_mon 21, GROWLITHE
	tr_mon 21, CHARMANDER
	end_trainer
	def_trainer 8
	tr_mon 19, RATTATA
	tr_mon 19, DIGLETT
	tr_mon 19, EKANS
	tr_mon 19, GIBLE
	end_trainer
; Route 12
	def_trainer 9
	tr_mon 29, NIDORAN_M
	tr_mon 29, NIDORINO
	end_trainer

JrTrainerFData:
	trainer_group
; Cerulean Gym
	def_trainer 1
	tr_mon 19, GOLDEEN
	end_trainer
; Route 6
	def_trainer 2
	tr_mon 16, RATTATA
	tr_mon 16, PIKACHU
	end_trainer
	def_trainer 3
	tr_mon 16, PIDGEY
	tr_mon 16, PIDGEY
	tr_mon 16, PIDGEY
	end_trainer
; Unused
	def_trainer 4
	tr_mon 22, BULBASAUR
	end_trainer
; Route 9
	def_trainer 5
	tr_mon 18, ODDISH
	tr_mon 18, BELLSPROUT
	tr_mon 18, ODDISH
	tr_mon 18, BELLSPROUT
	end_trainer
	def_trainer 6
	tr_mon 23, MEOWTH
	end_trainer
; Route 10
	def_trainer 7
	tr_mon 20, PIKACHU
	tr_mon 20, CLEFAIRY
	end_trainer
	def_trainer 8
	tr_mon 21, PIDGEY
	tr_mon 21, PIDGEOTTO
	end_trainer
; Rock Tunnel B1F
	def_trainer 9
	tr_mon 21, JIGGLYPUFF
	tr_mon 21, PIDGEY
	tr_mon 21, MEOWTH
	end_trainer
	def_trainer 10
	tr_mon 22, ODDISH
	tr_mon 22, BULBASAUR
	end_trainer
; Celadon Gym
	def_trainer 11
	tr_mon 24, GROVYLE
	tr_mon 24, IVYSAUR
	end_trainer
; Route 13
	def_trainer 12
	tr_mon 24, PIDGEY
	tr_mon 24, MEOWTH
	tr_mon 24, RATTATA
	tr_mon 24, PIKACHU
	tr_mon 24, MEOWTH
	end_trainer
	def_trainer 13
	tr_mon 30, POLIWAG
	tr_mon 30, POLIWAG
	end_trainer
	def_trainer 14
	tr_mon 27, PIDGEY
	tr_mon 27, MEOWTH
	tr_mon 27, PIDGEY
	tr_mon 27, PIDGEOTTO
	end_trainer
	def_trainer 15
	tr_mon 28, GOLDEEN
	tr_mon 28, POLIWAG
	tr_mon 28, HORSEA
	end_trainer
; Route 20
	def_trainer 16
	tr_mon 31, GOLDEEN
	tr_mon 31, SEAKING
	end_trainer
; Rock Tunnel 1F
	def_trainer 17
	tr_mon 22, BELLSPROUT
	tr_mon 22, CLEFAIRY
	end_trainer
	def_trainer 18
	tr_mon 20, MEOWTH
	tr_mon 20, ODDISH
	tr_mon 20, PIDGEY
	end_trainer
	def_trainer 19
	tr_mon 19, PIDGEY
	tr_mon 19, RATTATA
	tr_mon 19, RATTATA
	tr_mon 19, BELLSPROUT
	end_trainer
; Route 15
	def_trainer 20
	tr_mon 28, GLOOM
	tr_mon 28, ODDISH
	tr_mon 28, ODDISH
	end_trainer
	def_trainer 21
	tr_mon 29, PIKACHU
	tr_mon 29, RAICHU
	end_trainer
	def_trainer 22
	tr_mon 33, CLEFAIRY
	end_trainer
	def_trainer 23
	tr_mon 29, BELLSPROUT
	tr_mon 29, ODDISH
	tr_mon 29, TANGELA
	end_trainer
; Route 20
	def_trainer 24
	tr_mon 30, TENTACOOL
	tr_mon 30, HORSEA
	tr_mon 30, SEEL
	end_trainer

PokemaniacData:
	trainer_group
; Route 10
	def_trainer 1
	tr_mon 30, RHYHORN
	tr_mon 30, LICKITUNG
	end_trainer
	def_trainer 2
	tr_mon 20, CUBONE
	tr_mon 20, RIOLU
	end_trainer
; Rock Tunnel B1F
	def_trainer 3
	tr_mon 20, SLOWPOKE
	tr_mon 20, SLOWPOKE
	tr_mon 20, SLOWPOKE
	end_trainer
	def_trainer 4
	tr_mon 22, CHARMANDER
	tr_mon 22, CUBONE
	end_trainer
	def_trainer 5
	tr_mon 25, SLOWPOKE
	end_trainer
; Victory Road 2F
	def_trainer 6
	tr_mon 40, CHARMELEON
	tr_mon 40, LAPRAS
	tr_mon 40, LICKITUNG
	end_trainer
; Rock Tunnel 1F
	def_trainer 7
	tr_mon 23, CUBONE
	tr_mon 23, SLOWPOKE
	end_trainer

SuperNerdData:
	trainer_group
; Mt. Moon 1F
	def_trainer 1
	tr_mon 11, MAGNEMITE
	tr_mon 11, VOLTORB
	end_trainer
; Mt. Moon B2F
	def_trainer 2
	tr_mon 12, GRIMER
	tr_mon 12, VOLTORB
	tr_mon 12, KOFFING
	end_trainer
; Route 8
	def_trainer 3
	tr_mon 20, VOLTORB
	tr_mon 20, KOFFING
	tr_mon 20, VOLTORB
	tr_mon 20, MAGNEMITE
	end_trainer
	def_trainer 4
	tr_mon 22, GRIMER
	tr_mon 22, MUK
	tr_mon 22, GRIMER
	end_trainer
	def_trainer 5
	tr_mon 26, KOFFING
	end_trainer
; Unused
	def_trainer 6
	tr_mon 22, KOFFING
	tr_mon 22, MAGNEMITE
	tr_mon 22, WEEZING
	end_trainer
	def_trainer 7
	tr_mon 20, MAGNEMITE
	tr_mon 20, MAGNEMITE
	tr_mon 20, KOFFING
	tr_mon 20, MAGNEMITE
	end_trainer
	def_trainer 8
	tr_mon 24, MAGNEMITE
	tr_mon 24, VOLTORB
	end_trainer
; Cinnabar Gym
	def_trainer 9
	tr_mon 36, VULPIX
	tr_mon 36, VULPIX
	tr_mon 36, NINETALES
	end_trainer
	def_trainer 10
	tr_mon 34, PONYTA
	tr_mon 34, CHARMANDER
	tr_mon 34, VULPIX
	tr_mon 34, GROWLITHE
	end_trainer
	def_trainer 11
	tr_mon 41, RAPIDASH
	end_trainer
	def_trainer 12
	tr_mon 37, GROWLITHE
	tr_mon 37, VULPIX
	end_trainer

HikerData:
	trainer_group
; Mt. Moon 1F
	def_trainer 1
	tr_mon 10, GEODUDE
	tr_mon 10, GEODUDE
	tr_mon 10, ONIX
	end_trainer
; Route 25
	def_trainer 2
	tr_mon 15, MACHOP
	tr_mon 15, GEODUDE
	end_trainer
	def_trainer 3
	tr_mon 13, GEODUDE
	tr_mon 13, GEODUDE
	tr_mon 13, MACHOP
	tr_mon 13, GEODUDE
	end_trainer
	def_trainer 4
	tr_mon 17, ONIX
	end_trainer
; Route 9
	def_trainer 5
	tr_mon 21, GEODUDE
	tr_mon 21, SKARMORY
	end_trainer
	def_trainer 6
	tr_mon 20, GEODUDE
	tr_mon 20, MACHOP
	tr_mon 20, GEODUDE
	end_trainer
; Route 10
	def_trainer 7
	tr_mon 21, GEODUDE
	tr_mon 21, ONIX
	end_trainer
	def_trainer 8
	tr_mon 19, SKARMORY
	tr_mon 19, GRAVELER
	end_trainer
; Rock Tunnel B1F
	def_trainer 9
	tr_mon 21, GEODUDE
	tr_mon 21, GEODUDE
	tr_mon 21, GRAVELER
	end_trainer
	def_trainer 10
	tr_mon 25, GEODUDE
	end_trainer
; Route 9/Rock Tunnel B1F
	def_trainer 11
	tr_mon 20, MACHOP
	tr_mon 20, ONIX
	end_trainer
; Rock Tunnel 1F
	def_trainer 12
	tr_mon 19, GEODUDE
	tr_mon 19, MACHOP
	tr_mon 19, GEODUDE
	tr_mon 19, GEODUDE
	end_trainer
	def_trainer 13
	tr_mon 20, ONIX
	tr_mon 20, ONIX
	tr_mon 20, GEODUDE
	end_trainer
	def_trainer 14
	tr_mon 21, GEODUDE
	tr_mon 21, GRAVELER
	end_trainer

BikerData:
	trainer_group
; Route 13
	def_trainer 1
	tr_mon 28, KOFFING
	tr_mon 28, KOFFING
	tr_mon 28, KOFFING
	end_trainer
; Route 14
	def_trainer 2
	tr_mon 29, VAROOM
	tr_mon 29, GRIMER
	end_trainer
; Route 15
	def_trainer 3
	tr_mon 25, KOFFING
	tr_mon 25, KOFFING
	tr_mon 25, WEEZING
	tr_mon 25, KOFFING
	tr_mon 25, GRIMER
	end_trainer
	def_trainer 4
	tr_mon 28, KOFFING
	tr_mon 28, GRIMER
	tr_mon 28, WEEZING
	end_trainer
; Route 16
	def_trainer 5
	tr_mon 29, GRIMER
	tr_mon 29, KOFFING
	end_trainer
	def_trainer 6
	tr_mon 33, CYCLIZAR
	end_trainer
	def_trainer 7
	tr_mon 26, GRIMER
	tr_mon 26, VAROOM
	tr_mon 26, GRIMER
	tr_mon 26, GRIMER
	end_trainer
; Route 17
	; From https://www.smogon.com/smog/issue27/glitch:
	; 0E:5FC2 is offset of the ending 0 for this first Biker on Route 17.
	; BaseStats + (BASE_DATA_SIZE) * (000 - 1) = $5FC2;
	; that's the formula from GetMonHeader for the base stats of mon #000.
	; (BaseStats = $43DE and BANK(BaseStats) = $0E.)
	; Finally, PokedexOrder lists 0 as the dex ID for every MissingNo.
	; The result is that this data gets interpreted as the base stats
	; for MissingNo: 0, 33, MUK, 0, 29, VOLTORB, VOLTORB, 0, ..., 28, GRIMER, GRIMER.
	def_trainer 8
	tr_mon 28, WEEZING
	tr_mon 28, KOFFING
	tr_mon 28, WEEZING
	end_trainer
	def_trainer 9
	tr_mon 33, MUK
	end_trainer
	def_trainer 10
	tr_mon 29, VOLTORB
	tr_mon 29, VOLTORB
	end_trainer
	def_trainer 11
	tr_mon 29, WEEZING
	tr_mon 29, MUK
	end_trainer
	def_trainer 12
	tr_mon 25, KOFFING
	tr_mon 25, WEEZING
	tr_mon 25, KOFFING
	tr_mon 25, KOFFING
	tr_mon 25, WEEZING
	end_trainer
; Route 14
	def_trainer 13
	tr_mon 26, KOFFING
	tr_mon 26, KOFFING
	tr_mon 26, GRIMER
	tr_mon 26, KOFFING
	end_trainer
	def_trainer 14
	tr_mon 28, GRIMER
	tr_mon 28, GRIMER
	tr_mon 28, KOFFING
	end_trainer
	def_trainer 15
	tr_mon 29, KOFFING
	tr_mon 29, MUK
	end_trainer

BurglarData:
	trainer_group
; Unused
	def_trainer 1
	tr_mon 29, GROWLITHE
	tr_mon 29, VULPIX
	end_trainer
	def_trainer 2
	tr_mon 33, GROWLITHE
	end_trainer
	def_trainer 3
	tr_mon 28, VULPIX
	tr_mon 28, CHARMANDER
	tr_mon 28, PONYTA
	end_trainer
; Cinnabar Gym
	def_trainer 4
	tr_mon 36, HOUNDOOM
	tr_mon 36, BLAZIKEN
	tr_mon 36, NINETALES
	end_trainer
	def_trainer 5
	tr_mon 41, PONYTA
	end_trainer
	def_trainer 6
	tr_mon 37, VULPIX
	tr_mon 37, GROWLITHE
	end_trainer
; Mansion 2F
	def_trainer 7
	tr_mon 34, CHARMANDER
	tr_mon 34, CHARMELEON
	end_trainer
; Mansion 3F
	def_trainer 8
	tr_mon 38, NINETALES
	end_trainer
; Mansion B1F
	def_trainer 9
	tr_mon 34, GROWLITHE
	tr_mon 34, PONYTA
	end_trainer

EngineerData:
	trainer_group
; Unused
	def_trainer 1
	tr_mon 21, VOLTORB
	tr_mon 21, MAGNEMITE
	end_trainer
; Route 11
	def_trainer 2
	tr_mon 21, MAGNEMITE
	end_trainer
	def_trainer 3
	tr_mon 18, MAGNEMITE
	tr_mon 18, MAGNEMITE
	tr_mon 18, MAGNETON
	end_trainer

UnusedJugglerData:
	trainer_group
; none

FisherData:
	trainer_group
; SS Anne 2F Rooms
	def_trainer 1
	tr_mon 17, GOLDEEN
	tr_mon 17, TENTACOOL
	tr_mon 17, MARSHTOMP
	end_trainer
; SS Anne B1F Rooms
	def_trainer 2
	tr_mon 17, TENTACOOL
	tr_mon 17, STARYU
	tr_mon 17, SHELLDER
	end_trainer
; Route 12
	def_trainer 3
	tr_mon 22, GOLDEEN
	tr_mon 22, POLIWAG
	tr_mon 22, GOLDEEN
	end_trainer
	def_trainer 4
	tr_mon 24, TENTACOOL
	tr_mon 24, GOLDEEN
	end_trainer
	def_trainer 5
	tr_mon 27, MARSHTOMP
	end_trainer
	def_trainer 6
	tr_mon 21, POLIWAG
	tr_mon 21, SHELLDER
	tr_mon 21, GOLDEEN
	tr_mon 21, HORSEA
	end_trainer
; Route 21
	def_trainer 7
	tr_mon 28, SEAKING
	tr_mon 28, GOLDEEN
	tr_mon 28, SEAKING
	tr_mon 28, SEAKING
	end_trainer
	def_trainer 8
	tr_mon 31, SHELLDER
	tr_mon 31, CLOYSTER
	end_trainer
	def_trainer 9
	tr_mon 27, MAGIKARP
	tr_mon 27, MAGIKARP
	tr_mon 27, MAGIKARP
	tr_mon 27, MAGIKARP
	tr_mon 27, MAGIKARP
	tr_mon 27, MAGIKARP
	end_trainer
	def_trainer 10
	tr_mon 33, SEAKING
	tr_mon 33, GOLDEEN
	end_trainer
; Route 12
	def_trainer 11
	tr_mon 24, MAGIKARP
	tr_mon 24, MAGIKARP
	end_trainer

SwimmerData:
	trainer_group
; Cerulean Gym
	def_trainer 1
	tr_mon 16, HORSEA
	tr_mon 16, SHELLDER
	end_trainer
; Route 19
	def_trainer 2
	tr_mon 30, TENTACOOL
	tr_mon 30, SHELLDER
	end_trainer
	def_trainer 3
	tr_mon 29, GOLDEEN
	tr_mon 29, HORSEA
	tr_mon 29, STARYU
	end_trainer
	def_trainer 4
	tr_mon 30, POLIWAG
	tr_mon 30, POLIWHIRL
	end_trainer
	def_trainer 5
	tr_mon 27, HORSEA
	tr_mon 27, TENTACOOL
	tr_mon 27, TENTACOOL
	tr_mon 27, GOLDEEN
	end_trainer
	def_trainer 6
	tr_mon 29, GOLDEEN
	tr_mon 29, SHELLDER
	tr_mon 29, SEAKING
	end_trainer
	def_trainer 7
	tr_mon 30, HORSEA
	tr_mon 30, HORSEA
	end_trainer
	def_trainer 8
	tr_mon 27, TENTACOOL
	tr_mon 27, TENTACOOL
	tr_mon 27, STARYU
	tr_mon 27, HORSEA
	tr_mon 27, TENTACRUEL
	end_trainer
; Route 20
	def_trainer 9
	tr_mon 31, SHELLDER
	tr_mon 31, CLOYSTER
	end_trainer
	def_trainer 10
	tr_mon 35, STARYU
	end_trainer
	def_trainer 11
	tr_mon 28, HORSEA
	tr_mon 28, HORSEA
	tr_mon 28, SEADRA
	tr_mon 28, HORSEA
	end_trainer
; Route 21
	def_trainer 12
	tr_mon 33, SEADRA
	tr_mon 33, TENTACRUEL
	end_trainer
	def_trainer 13
	tr_mon 37, STARMIE
	end_trainer
	def_trainer 14
	tr_mon 33, STARYU
	tr_mon 33, WARTORTLE
	end_trainer
	def_trainer 15
	tr_mon 32, POLIWHIRL
	tr_mon 32, TENTACOOL
	tr_mon 32, SEADRA
	end_trainer

CueBallData:
	trainer_group
; Route 16
	def_trainer 1
	tr_mon 28, MACHOP
	tr_mon 28, MANKEY
	tr_mon 28, MACHOP
	end_trainer
	def_trainer 2
	tr_mon 29, MANKEY
	tr_mon 29, MACHOP
	end_trainer
	def_trainer 3
	tr_mon 33, MACHOP
	end_trainer
; Route 17
	def_trainer 4
	tr_mon 29, MANKEY
	tr_mon 29, PRIMEAPE
	end_trainer
	def_trainer 5
	tr_mon 29, MACHOP
	tr_mon 29, MACHOKE
	end_trainer
	def_trainer 6
	tr_mon 33, KLEAVOR
	end_trainer
	def_trainer 7
	tr_mon 26, MANKEY
	tr_mon 26, MANKEY
	tr_mon 26, MACHOKE
	tr_mon 26, MACHOP
	end_trainer
	def_trainer 8
	tr_mon 29, PRIMEAPE
	tr_mon 29, CYCLIZAR
	end_trainer
; Route 21
	def_trainer 9
	tr_mon 31, TENTACOOL
	tr_mon 31, TENTACOOL
	tr_mon 31, TENTACRUEL
	end_trainer

GamblerData:
	trainer_group
; Route 11
	def_trainer 1
	tr_mon 18, POLIWAG
	tr_mon 18, HORSEA
	end_trainer
	def_trainer 2
	tr_mon 18, BELLSPROUT
	tr_mon 18, ODDISH
	end_trainer
	def_trainer 3
	tr_mon 18, VOLTORB
	tr_mon 18, MAGNEMITE
	end_trainer
	def_trainer 4
	tr_mon 18, GROWLITHE
	tr_mon 18, VULPIX
	end_trainer
; Route 8
	def_trainer 5
	tr_mon 22, POLIWAG
	tr_mon 22, POLIWAG
	tr_mon 22, POLIWHIRL
	end_trainer
; Unused
	def_trainer 6
	tr_mon 22, ONIX
	tr_mon 22, GEODUDE
	tr_mon 22, GRAVELER
	end_trainer
; Route 8
	def_trainer 7
	tr_mon 24, GROWLITHE
	tr_mon 24, VULPIX
	end_trainer

BeautyData:
	trainer_group
; Celadon Gym
	def_trainer 1
	tr_mon 21, ODDISH
	tr_mon 21, BELLSPROUT
	tr_mon 21, ODDISH
	tr_mon 21, BELLSPROUT
	end_trainer
	def_trainer 2
	tr_mon 24, BELLSPROUT
	tr_mon 24, BELLSPROUT
	end_trainer
	def_trainer 3
	tr_mon 26, EXEGGCUTE
	end_trainer
; Route 13
	def_trainer 4
	tr_mon 27, FLAAFFY
	tr_mon 27, PIKACHU
	tr_mon 27, LOPUNNY
	end_trainer
	def_trainer 5
	tr_mon 29, CLEFAIRY
	tr_mon 29, MEOWTH
	end_trainer
; Route 20
	def_trainer 6
	tr_mon 35, SEAKING
	end_trainer
	def_trainer 7
	tr_mon 30, SHELLDER
	tr_mon 30, SHELLDER
	tr_mon 30, CLOYSTER
	end_trainer
	def_trainer 8
	tr_mon 31, POLIWAG
	tr_mon 31, SEAKING
	end_trainer
; Route 15
	def_trainer 9
	tr_mon 29, PIDGEOTTO
	tr_mon 29, WIGGLYTUFF
	end_trainer
	def_trainer 10
	tr_mon 29, BULBASAUR
	tr_mon 29, IVYSAUR
	end_trainer
; Unused
	def_trainer 11
	tr_mon 33, WEEPINBELL
	tr_mon 33, BELLSPROUT
	tr_mon 33, WEEPINBELL
	end_trainer
; Route 19
	def_trainer 12
	tr_mon 27, POLIWAG
	tr_mon 27, GOLDEEN
	tr_mon 27, SEAKING
	tr_mon 27, GOLDEEN
	tr_mon 27, POLIWAG
	end_trainer
	def_trainer 13
	tr_mon 30, GOLDEEN
	tr_mon 30, SEAKING
	end_trainer
	def_trainer 14
	tr_mon 29, STARYU
	tr_mon 29, STARYU
	tr_mon 29, STARYU
	end_trainer
; Route 20
	def_trainer 15
	tr_mon 30, SEADRA
	tr_mon 30, HORSEA
	tr_mon 30, SEADRA
	end_trainer

PsychicData:
	trainer_group
; Saffron Gym
	def_trainer 1
	tr_mon 31, KADABRA
	tr_mon 31, SLOWPOKE
	tr_mon 31, MR_MIME
	tr_mon 31, KADABRA
	end_trainer
	def_trainer 2
	tr_mon 34, MR_MIME
	tr_mon 34, KADABRA
	end_trainer
	def_trainer 3
	tr_mon 33, SLOWPOKE
	tr_mon 33, SLOWPOKE
	tr_mon 33, SLOWBRO
	end_trainer
	def_trainer 4
	tr_mon 38, SLOWBRO
	end_trainer

RockerData:
	trainer_group
; Vermilion Gym
	def_trainer 1
	tr_mon 20, VOLTORB
	tr_mon 20, MAGNEMITE
	tr_mon 20, VOLTORB
	end_trainer
; Route 12
	def_trainer 2
	tr_mon 29, VOLTORB
	tr_mon 29, ELECTRODE
	end_trainer

JugglerData:
	trainer_group
; Silph Co. 5F
	def_trainer 1
	tr_mon 29, KADABRA
	tr_mon 29, MR_MIME
	end_trainer
; Victory Road 2F
	def_trainer 2
	tr_mon 41, DROWZEE
	tr_mon 41, HYPNO
	tr_mon 41, KADABRA
	tr_mon 41, KADABRA
	end_trainer
; Fuchsia Gym
	def_trainer 3
	tr_mon 31, DROWZEE
	tr_mon 31, DROWZEE
	tr_mon 31, KADABRA
	tr_mon 31, DROWZEE
	end_trainer
	def_trainer 4
	tr_mon 34, DROWZEE
	tr_mon 34, HYPNO
	end_trainer
; Victory Road 2F
	def_trainer 5
	tr_mon 48, MR_MIME
	end_trainer
; Unused
	def_trainer 6
	tr_mon 33, HYPNO
	end_trainer
; Fuchsia Gym
	def_trainer 7
	tr_mon 38, HYPNO
	end_trainer
	def_trainer 8
	tr_mon 34, DROWZEE
	tr_mon 34, KADABRA
	end_trainer

TamerData:
	trainer_group
; Fuchsia Gym
	def_trainer 1
	tr_mon 34, SANDSLASH
	tr_mon 34, ARBOK
	end_trainer
	def_trainer 2
	tr_mon 33, ARBOK
	tr_mon 33, SANDSLASH
	tr_mon 33, ARBOK
	end_trainer
; Viridian Gym
	def_trainer 3
	tr_mon 43, RHYHORN
	end_trainer
	def_trainer 4
	tr_mon 39, STEELIX
	tr_mon 39, GLISCOR
	end_trainer
; Victory Road 2F
	def_trainer 5
	tr_mon 44, PERSIAN
	tr_mon 44, GOLDUCK
	end_trainer
; Unused
	def_trainer 6
	tr_mon 42, RHYHORN
	tr_mon 42, PRIMEAPE
	tr_mon 42, ARBOK
	tr_mon 42, TAUROS
	end_trainer

BirdKeeperData:
	trainer_group
; Route 13
	def_trainer 1
	tr_mon 29, PIDGEY
	tr_mon 29, SKARMORY
	end_trainer
	def_trainer 2
	tr_mon 25, SPEAROW
	tr_mon 25, PIDGEY
	tr_mon 25, PIDGEY
	tr_mon 25, SPEAROW
	tr_mon 25, SPEAROW
	end_trainer
	def_trainer 3
	tr_mon 26, PIDGEY
	tr_mon 26, PIDGEOTTO
	tr_mon 26, SPEAROW
	tr_mon 26, FEAROW
	end_trainer
; Route 14
	def_trainer 4
	tr_mon 33, FARFETCHD
	end_trainer
	def_trainer 5
	tr_mon 29, SPEAROW
	tr_mon 29, FEAROW
	end_trainer
; Route 15
	def_trainer 6
	tr_mon 26, PIDGEOTTO
	tr_mon 26, FARFETCHD
	tr_mon 26, DODUO
	tr_mon 26, SKARMORY
	end_trainer
	def_trainer 7
	tr_mon 28, DODRIO
	tr_mon 28, COMBUSKEN
	tr_mon 28, DODUO
	end_trainer
; Route 18
	def_trainer 8
	tr_mon 29, COMBUSKEN
	tr_mon 29, SIRFETCHD
	end_trainer
	def_trainer 9
	tr_mon 34, DODRIO
	end_trainer
	def_trainer 10
	tr_mon 26, SPEAROW
	tr_mon 26, SPEAROW
	tr_mon 26, FEAROW
	tr_mon 26, SPEAROW
	end_trainer
; Route 20
	def_trainer 11
	tr_mon 30, FEAROW
	tr_mon 30, FEAROW
	tr_mon 30, PIDGEOTTO
	end_trainer
; Unused
	def_trainer 12
	tr_mon 39, PIDGEOTTO
	tr_mon 39, PIDGEOTTO
	tr_mon 39, PIDGEY
	tr_mon 39, PIDGEOTTO
	end_trainer
	def_trainer 13
	tr_mon 42, FARFETCHD
	tr_mon 42, BLAZIKEN
	end_trainer
; Route 14
	def_trainer 14
	tr_mon 28, PIDGEY
	tr_mon 28, DODUO
	tr_mon 28, PIDGEOTTO
	end_trainer
	def_trainer 15
	tr_mon 26, PIDGEY
	tr_mon 26, SPEAROW
	tr_mon 26, PIDGEY
	tr_mon 26, FEAROW
	end_trainer
	def_trainer 16
	tr_mon 29, PIDGEOTTO
	tr_mon 29, FEAROW
	end_trainer
	def_trainer 17
	tr_mon 28, SPEAROW
	tr_mon 28, DODUO
	tr_mon 28, FEAROW
	end_trainer

BlackbeltData:
	trainer_group
; Fighting Dojo
	def_trainer 1
	tr_mon 37, HITMONLEE
	tr_mon 37, HITMONCHAN
	end_trainer
	def_trainer 2
	tr_mon 31, MANKEY
	tr_mon 31, MANKEY
	tr_mon 31, PRIMEAPE
	end_trainer
	def_trainer 3
	tr_mon 32, MACHOP
	tr_mon 32, MACHOKE
	end_trainer
	def_trainer 4
	tr_mon 36, GALLADE
	end_trainer
	def_trainer 5
	tr_mon 31, MACHOP
	tr_mon 31, COMBUSKEN
	tr_mon 31, LUCARIO
	end_trainer
; Viridian Gym
	def_trainer 6
	tr_mon 40, GABITE
	tr_mon 40, GLISCOR
	end_trainer
	def_trainer 7
	tr_mon 43, MACHOKE
	end_trainer
	def_trainer 8
	tr_mon 38, MACHOKE
	tr_mon 38, MACHOP
	tr_mon 38, MACHOKE
	end_trainer
; Victory Road 2F
	def_trainer 9
	tr_mon 43, SIRFETCHD
	tr_mon 43, MACHOP
	tr_mon 43, GRENINJA
	end_trainer

Rival1Data:
	trainer_group
	def_trainer 1
	tr_mon 5, SQUIRTLE
	end_trainer
	def_trainer 2
	tr_mon 5, BULBASAUR
	end_trainer
	def_trainer 3
	tr_mon 5, CHARMANDER
	end_trainer
; Route 22
	def_trainer 4
	tr_mon 9, PIDGEY
	tr_mon 8, SQUIRTLE
	end_trainer
	def_trainer 5
	tr_mon 9, PIDGEY
	tr_mon 8, BULBASAUR
	end_trainer
	def_trainer 6
	tr_mon 9, PIDGEY
	tr_mon 8, CHARMANDER
	end_trainer
; Cerulean City
	def_trainer 7
	tr_mon 18, PIDGEOTTO
	tr_mon 15, ABRA
	tr_mon 15, RATTATA
	tr_mon 17, SQUIRTLE
	end_trainer
	def_trainer 8
	tr_mon 18, PIDGEOTTO
	tr_mon 15, ABRA
	tr_mon 15, RATTATA
	tr_mon 17, BULBASAUR
	end_trainer
	def_trainer 9
	tr_mon 18, PIDGEOTTO
	tr_mon 15, ABRA
	tr_mon 15, RATTATA
	tr_mon 17, CHARMANDER
	end_trainer

Rival1MewData:
	trainer_group
; Oak's Lab
	def_trainer 1
	tr_mon 5, MEW
	end_trainer
; Route 22
	def_trainer 2
	tr_mon 9, PIDGEY
	tr_mon 8, MEW
	end_trainer
; Cerulean City
	def_trainer 3
	tr_mon 18, PIDGEOTTO
	tr_mon 15, GROWLITHE
	tr_mon 15, RATTATA
	tr_mon 17, MEW
	end_trainer

Rival1MewtwoData:
	trainer_group
; Oak's Lab
	def_trainer 1
	tr_mon 5, MEWTWO
	end_trainer
; Route 22
	def_trainer 2
	tr_mon 9, PIDGEY
	tr_mon 8, MEWTWO
	end_trainer
; Cerulean City
	def_trainer 3
	tr_mon 18, PIDGEOTTO
	tr_mon 15, GROWLITHE
	tr_mon 15, RATTATA
	tr_mon 17, MEWTWO
	end_trainer

ProfOakData:
	trainer_group
; Unused
	def_trainer 1
	tr_mon 66, TAUROS
	tr_mon 67, EXEGGUTOR
	tr_mon 68, ARCANINE
	tr_mon 69, BLASTOISE
	tr_mon 70, GYARADOS
	end_trainer
	def_trainer 2
	tr_mon 66, TAUROS
	tr_mon 67, EXEGGUTOR
	tr_mon 68, ARCANINE
	tr_mon 69, VENUSAUR
	tr_mon 70, GYARADOS
	end_trainer
	def_trainer 3
	tr_mon 66, TAUROS
	tr_mon 67, EXEGGUTOR
	tr_mon 68, ARCANINE
	tr_mon 69, CHARIZARD
	tr_mon 70, GYARADOS
	end_trainer

ChiefData:
	trainer_group
; none

ScientistData:
	trainer_group
; Unused
	def_trainer 1
	tr_mon 34, KOFFING
	tr_mon 34, VOLTORB
	end_trainer
; Silph Co. 2F
	def_trainer 2
	tr_mon 26, GRIMER
	tr_mon 26, WEEZING
	tr_mon 26, KOFFING
	tr_mon 26, WEEZING
	end_trainer
	def_trainer 3
	tr_mon 28, MAGNEMITE
	tr_mon 28, VOLTORB
	tr_mon 28, MAGNETON
	end_trainer
; Silph Co. 3F/Mansion 1F
	def_trainer 4
	tr_mon 29, ELECTRODE
	tr_mon 29, WEEZING
	end_trainer
; Silph Co. 4F
	def_trainer 5
	tr_mon 33, AERODACTYL
	end_trainer
; Silph Co. 5F
	def_trainer 6
	tr_mon 26, AMAURA
	tr_mon 26, OMANYTE
	tr_mon 26, MAGNETON
	tr_mon 26, WEEZING
	end_trainer
; Silph Co. 6F
	def_trainer 7
	tr_mon 25, VOLTORB
	tr_mon 25, TYRUNT
	tr_mon 25, MAGNEMITE
	tr_mon 25, KABUTO
	tr_mon 25, MAGNETON
	end_trainer
; Silph Co. 7F
	def_trainer 8
	tr_mon 29, ELECTRODE
	tr_mon 29, MUK
	end_trainer
; Silph Co. 8F
	def_trainer 9
	tr_mon 29, GRIMER
	tr_mon 29, ELECTRODE
	end_trainer
; Silph Co. 9F
	def_trainer 10
	tr_mon 28, VOLTORB
	tr_mon 28, KOFFING
	tr_mon 28, MAGNETON
	end_trainer
; Silph Co. 10F
	def_trainer 11
	tr_mon 29, MAGNEMITE
	tr_mon 29, KOFFING
	end_trainer
; Mansion 3F
	def_trainer 12
	tr_mon 33, MAGNETON
	tr_mon 33, SCIZOR
	tr_mon 33, ROTOM
	end_trainer
; Mansion B1F
	def_trainer 13
	tr_mon 34, KABUTOPS
	tr_mon 34, OMASTAR
	end_trainer

GiovanniData:
	trainer_group
; Rocket Hideout B4F
	def_trainer 1
	tr_mon 25, ONIX
	tr_mon 24, RHYHORN
	tr_mon 29, KANGASKHAN
	end_trainer
; Silph Co. 11F
	def_trainer 2
	tr_mon 37, NIDORINO
	tr_mon 35, KANGASKHAN
	tr_mon 37, RHYHORN
	tr_mon 41, NIDOQUEEN
	end_trainer
; Viridian Gym
	def_trainer 3
	tr_mon 45, STEELIX
	tr_mon 45, SWAMPERT
	tr_mon 42, DUGTRIO
	tr_mon 44, NIDOQUEEN
	tr_mon 45, NIDOKING
		tr_move 3, EARTHQUAKE
	tr_mon 50, RHYDON
	end_trainer

RocketData:
	trainer_group
; Mt. Moon B2F
	def_trainer 1 ;;;Unused Replaced by Jessie and James
	tr_mon 13, RATTATA
	tr_mon 13, ZUBAT
	end_trainer
	def_trainer 2
	tr_mon 11, SANDSHREW
	tr_mon 11, RATTATA
	tr_mon 11, ZUBAT
	end_trainer
	def_trainer 3
	tr_mon 12, HOUNDOUR
	tr_mon 12, GLIGAR
	end_trainer
	def_trainer 4
	tr_mon 16, RATICATE
	end_trainer
; Cerulean City
	def_trainer 5
	tr_mon 17, MACHOP
	tr_mon 17, DROWZEE
	end_trainer
; Route 24
	def_trainer 6
	tr_mon 15, EKANS
	tr_mon 15, HOUNDOUR
	end_trainer
; Game Corner
	def_trainer 7
	tr_mon 20, RATICATE
	tr_mon 20, ZUBAT
	end_trainer
; Rocket Hideout B1F
	def_trainer 8
	tr_mon 21, DROWZEE
	tr_mon 21, MACHOP
	end_trainer
	def_trainer 9
	tr_mon 21, RATICATE
	tr_mon 21, RATICATE
	end_trainer
	def_trainer 10
	tr_mon 20, GRIMER
	tr_mon 20, GLIGAR
	tr_mon 20, KOFFING
	end_trainer
	def_trainer 11
	tr_mon 19, RATTATA
	tr_mon 19, RATICATE
	tr_mon 19, RATICATE
	tr_mon 19, RATTATA
	end_trainer
	def_trainer 12
	tr_mon 22, GRIMER
	tr_mon 22, KOFFING
	end_trainer
; Rocket Hideout B2F
	def_trainer 13
	tr_mon 17, ZUBAT
	tr_mon 17, KOFFING
	tr_mon 17, GRIMER
	tr_mon 17, ZUBAT
	tr_mon 17, RATICATE
	end_trainer
; Rocket Hideout B3F
	def_trainer 14
	tr_mon 20, HOUNDOUR
	tr_mon 20, RATICATE
	tr_mon 20, DROWZEE
	end_trainer
	def_trainer 15
	tr_mon 21, MACHOP
	tr_mon 21, MACHOP
	end_trainer
; Rocket Hideout B4F
	def_trainer 16
	tr_mon 23, SANDSHREW
	tr_mon 23, EKANS
	tr_mon 23, SANDSLASH
	end_trainer
	def_trainer 17
	tr_mon 23, EKANS
	tr_mon 23, SANDSHREW
	tr_mon 23, ARBOK
	end_trainer
	def_trainer 18
	tr_mon 21, KOFFING
	tr_mon 21, ZUBAT
	end_trainer
; Pokémon Tower 7F
	def_trainer 19
	tr_mon 25, ZUBAT
	tr_mon 25, ZUBAT
	tr_mon 25, HOUNDOOM
	end_trainer
	def_trainer 20
	tr_mon 26, KOFFING
	tr_mon 26, DROWZEE
	end_trainer
	def_trainer 21
	tr_mon 23, ZUBAT
	tr_mon 23, RATTATA
	tr_mon 23, RATICATE
	tr_mon 23, ZUBAT
	end_trainer
; Unused
	def_trainer 22
	tr_mon 26, DROWZEE
	tr_mon 26, KOFFING
	end_trainer
; Silph Co. 2F
	def_trainer 23
	tr_mon 29, CUBONE
	tr_mon 29, ZUBAT
	end_trainer
	def_trainer 24
	tr_mon 25, GOLBAT
	tr_mon 25, ZUBAT
	tr_mon 25, ZUBAT
	tr_mon 25, RATICATE
	tr_mon 25, ZUBAT
	end_trainer
; Silph Co. 3F
	def_trainer 25
	tr_mon 28, RATICATE
	tr_mon 28, HYPNO
	tr_mon 28, HOUNDOOM
	end_trainer
; Silph Co. 4F
	def_trainer 26
	tr_mon 29, MACHOP
	tr_mon 29, DROWZEE
	end_trainer
	def_trainer 27
	tr_mon 28, EKANS
	tr_mon 28, ZUBAT
	tr_mon 28, CUBONE
	end_trainer
; Silph Co. 5F
	def_trainer 28
	tr_mon 33, ARBOK
	end_trainer
	def_trainer 29
	tr_mon 33, HYPNO
	end_trainer
; Silph Co. 6F
	def_trainer 30
	tr_mon 29, MACHOP
	tr_mon 29, MACHOKE
	end_trainer
	def_trainer 31
	tr_mon 28, ZUBAT
	tr_mon 28, ZUBAT
	tr_mon 28, GOLBAT
	end_trainer
; Silph Co. 7F
	def_trainer 32
	tr_mon 26, RATICATE
	tr_mon 26, ARBOK
	tr_mon 26, KOFFING
	tr_mon 26, GOLBAT
	end_trainer
	def_trainer 33
	tr_mon 29, CUBONE
	tr_mon 29, CUBONE
	end_trainer
	def_trainer 34
	tr_mon 29, SANDSHREW
	tr_mon 29, SANDSLASH
	end_trainer
; Silph Co. 8F
	def_trainer 35
	tr_mon 26, RATICATE
	tr_mon 26, ZUBAT
	tr_mon 26, GOLBAT
	tr_mon 26, RATTATA
	end_trainer
	def_trainer 36
	tr_mon 28, WEEZING
	tr_mon 28, GOLBAT
	tr_mon 28, KOFFING
	end_trainer
; Silph Co. 9F
	def_trainer 37
	tr_mon 28, DROWZEE
	tr_mon 28, GRIMER
	tr_mon 28, MACHOP
	end_trainer
	def_trainer 38
	tr_mon 28, GOLBAT
	tr_mon 28, DROWZEE
	tr_mon 28, HYPNO
	end_trainer
; Silph Co. 10F
	def_trainer 39
	tr_mon 33, MACHOKE
	end_trainer
; Silph Co. 11F
	def_trainer 40
	tr_mon 25, RATTATA
	tr_mon 25, RATTATA
	tr_mon 25, ZUBAT
	tr_mon 25, RATTATA
	tr_mon 25, EKANS
	end_trainer
	def_trainer 41 ;;;Unused Replaced by Jessie and James
	tr_mon 32, CUBONE
	tr_mon 32, DROWZEE
	tr_mon 32, MAROWAK
	end_trainer
; Jessie & James
	def_trainer 42 ; Mt. Moon B2F
	tr_mon 14, KOFFING
	tr_mon 14, EKANS
	tr_mon 14, MEOWTH
	end_trainer
	def_trainer 43 ; Rocket Hideout B4F
	tr_mon 25, EKANS
	tr_mon 25, KOFFING
	tr_mon 25, ZUBAT
	tr_mon 25, WEEPINBELL
	tr_mon 25, MEOWTH
	end_trainer
	; db 27, MEOWTH, ARBOK, WEEZING, 0 ; Pokémon Tower 7F UNUSED
	def_trainer 44 ; Silph Co. 11F
	tr_mon 31, WEEZING
	tr_mon 31, ARBOK
	tr_mon 31, VICTREEBEL
	tr_mon 31, CROBAT
	tr_mon 31, MEOWTH
	end_trainer

CooltrainerMData:
	trainer_group
; Viridian Gym
	def_trainer 1
	tr_mon 39, NIDORINO
	tr_mon 39, NIDOKING
	end_trainer
; Victory Road 3F
	def_trainer 2
	tr_mon 43, SCEPTILE
	tr_mon 43, CLOYSTER
	tr_mon 43, ARCANINE
	end_trainer
	def_trainer 3
	tr_mon 43, KINGLER
	tr_mon 43, TENTACRUEL
	tr_mon 43, BLASTOISE
	end_trainer
; Unused
	def_trainer 4
	tr_mon 45, KINGLER
	tr_mon 45, STARMIE
	end_trainer
; Victory Road 1F
	def_trainer 5
	tr_mon 42, IVYSAUR
	tr_mon 42, WARTORTLE
	tr_mon 42, CHARMELEON
	tr_mon 42, CHARIZARD
	end_trainer
; Unused
	def_trainer 6
	tr_mon 44, IVYSAUR
	tr_mon 44, WARTORTLE
	tr_mon 44, CHARMELEON
	end_trainer
	def_trainer 7
	tr_mon 49, NIDOKING
	end_trainer
	def_trainer 8
	tr_mon 44, KINGLER
	tr_mon 44, CLOYSTER
	end_trainer
; Viridian Gym
	def_trainer 9
	tr_mon 39, SANDSLASH
	tr_mon 39, DUGTRIO
	end_trainer
	def_trainer 10
	tr_mon 43, RHYHORN
	end_trainer

CooltrainerFData:
	trainer_group
; Celadon Gym
	def_trainer 1
	tr_mon 24, WEEPINBELL
	tr_mon 24, GLOOM
	tr_mon 24, IVYSAUR
	end_trainer
; Victory Road 3F
	def_trainer 2
	tr_mon 43, GLOOM
	tr_mon 43, WEEPINBELL
	tr_mon 43, SCEPTILE
	end_trainer
	def_trainer 3
	tr_mon 43, PARASECT
	tr_mon 43, DEWGONG
	tr_mon 43, CHANSEY
	end_trainer
; Unused
	def_trainer 4
	tr_mon 46, VILEPLUME
	tr_mon 46, BUTTERFREE
	end_trainer
; Victory Road 1F
	def_trainer 5
	tr_mon 44, PERSIAN
	tr_mon 44, NINETALES
	end_trainer
; Unused
	def_trainer 6
	tr_mon 45, IVYSAUR
	tr_mon 45, VENUSAUR
	end_trainer
	def_trainer 7
	tr_mon 45, NIDORINA
	tr_mon 45, NIDOQUEEN
	end_trainer
	def_trainer 8
	tr_mon 43, PERSIAN
	tr_mon 43, NINETALES
	tr_mon 43, RAICHU
	end_trainer

BrunoData:
	trainer_group
	def_trainer 1
	tr_mon 53, ONIX
	tr_mon 55, LUCARIO
	tr_mon 55, HITMONLEE
	tr_mon 56, ONIX
	tr_mon 56, KOMMO_O
	tr_mon 58, MACHAMP
		tr_move 3, EARTH_POWER
	end_trainer

BrockData:
	trainer_group
	def_trainer 1
	tr_mon 12, GEODUDE
	tr_mon 14, ONIX
		tr_move 3, ACCELEROCK
	end_trainer

MistyData:
	trainer_group
	def_trainer 1
	tr_mon 18, STARYU
	tr_mon 21, STARMIE
		tr_move 3, BUBBLEBEAM
	end_trainer

LtSurgeData:
	trainer_group
	def_trainer 1
	tr_mon 21, VOLTORB
	tr_mon 18, PIKACHU
	tr_mon 24, RAICHU
		tr_move 3, THUNDERBOLT
	end_trainer

ErikaData:
	trainer_group
	def_trainer 1
	tr_mon 29, VICTREEBEL
	tr_mon 24, TANGELA
	tr_mon 29, VILEPLUME
		tr_move 3, GIGA_DRAIN
	end_trainer

KogaData:
	trainer_group
	def_trainer 1
	tr_mon 37, KOFFING
	tr_mon 39, MUK
	tr_mon 37, REVAVROOM
	tr_mon 43, WEEZING
		tr_move 3, TOXIC
	end_trainer

BlaineData:
	trainer_group
	def_trainer 1
	tr_mon 42, RAPIDASH
	tr_mon 42, ARMAROUGE
	tr_mon 44, CERULEDGE
	tr_mon 47, ARCANINE
		tr_move 3, FIRE_BLAST
	end_trainer

SabrinaData:
	trainer_group
	def_trainer 1
	tr_mon 38, KADABRA
	tr_mon 37, MR_MIME
	tr_mon 38, GARDEVOIR
	tr_mon 43, ALAKAZAM
		tr_move 3, EXTRASENSORY
	end_trainer

GentlemanData:
	trainer_group
; SS Anne 1F Rooms
	def_trainer 1
	tr_mon 18, GROWLITHE
	tr_mon 18, GROWLITHE
	end_trainer
	def_trainer 2
	tr_mon 19, NIDORAN_M
	tr_mon 19, NIDORAN_F
	end_trainer
; SS Anne 2F Rooms/Vermilion Gym
	def_trainer 3
	tr_mon 23, PIKACHU
	end_trainer
; Unused
	def_trainer 4
	tr_mon 48, PRIMEAPE
	end_trainer
; SS Anne 2F Rooms
	def_trainer 5
	tr_mon 17, GROWLITHE
	tr_mon 17, PONYTA
	end_trainer

Rival2Data:
	trainer_group
; SS Anne 2F
	def_trainer 1
	tr_mon 19, PIDGEOTTO
	tr_mon 16, RATICATE
	tr_mon 18, KADABRA
	tr_mon 20, WARTORTLE
	end_trainer
	def_trainer 2
	tr_mon 19, PIDGEOTTO
	tr_mon 16, RATICATE
	tr_mon 18, KADABRA
	tr_mon 20, IVYSAUR
	end_trainer
	def_trainer 3
	tr_mon 19, PIDGEOTTO
	tr_mon 16, RATICATE
	tr_mon 18, KADABRA
	tr_mon 20, CHARMELEON
	end_trainer
; Pokémon Tower 2F
	def_trainer 4
	tr_mon 25, PIDGEOTTO
	tr_mon 23, GROWLITHE
	tr_mon 22, EXEGGCUTE
	tr_mon 20, KADABRA
	tr_mon 25, WARTORTLE
	end_trainer
	def_trainer 5
	tr_mon 25, PIDGEOTTO
	tr_mon 23, GYARADOS
	tr_mon 22, GROWLITHE
	tr_mon 20, KADABRA
	tr_mon 25, IVYSAUR
	end_trainer
	def_trainer 6
	tr_mon 25, PIDGEOTTO
	tr_mon 23, EXEGGCUTE
	tr_mon 22, GYARADOS
	tr_mon 20, KADABRA
	tr_mon 25, CHARMELEON
	end_trainer
; Silph Co. 7F
	def_trainer 7
	tr_mon 37, PIDGEOT
	tr_mon 38, GROWLITHE
	tr_mon 35, EXEGGCUTE
	tr_mon 35, ALAKAZAM
	tr_mon 40, BLASTOISE
	end_trainer
	def_trainer 8
	tr_mon 37, PIDGEOT
	tr_mon 38, GYARADOS
	tr_mon 35, GROWLITHE
	tr_mon 35, ALAKAZAM
	tr_mon 40, VENUSAUR
	end_trainer
	def_trainer 9
	tr_mon 37, PIDGEOT
	tr_mon 38, EXEGGCUTE
	tr_mon 35, GYARADOS
	tr_mon 35, ALAKAZAM
	tr_mon 40, CHARIZARD
	end_trainer
; Route 22
	def_trainer 10
	tr_mon 47, PIDGEOT
	tr_mon 45, RHYHORN
	tr_mon 45, GROWLITHE
	tr_mon 47, EXEGGCUTE
	tr_mon 50, ALAKAZAM
	tr_mon 53, BLASTOISE
	end_trainer
	def_trainer 11
	tr_mon 47, PIDGEOT
	tr_mon 45, RHYHORN
	tr_mon 45, GYARADOS
	tr_mon 47, GROWLITHE
	tr_mon 50, ALAKAZAM
	tr_mon 53, VENUSAUR
	end_trainer
	def_trainer 12
	tr_mon 47, PIDGEOT
	tr_mon 45, RHYHORN
	tr_mon 45, EXEGGCUTE
	tr_mon 47, GYARADOS
	tr_mon 50, ALAKAZAM
	tr_mon 53, CHARIZARD
	end_trainer

Rival2MewData:
	trainer_group
; SS Anne 2F
	def_trainer 1
	tr_mon 19, PIDGEOTTO
	tr_mon 16, RATICATE
	tr_mon 18, GROWLITHE
	tr_mon 20, MEW
	end_trainer
; Pokemon Tower 2F
	def_trainer 2
	tr_mon 25, PIDGEOTTO
	tr_mon 23, EXEGGCUTE
	tr_mon 22, GYARADOS
	tr_mon 20, ARCANINE
	tr_mon 25, MEW
	end_trainer
; Silph Co. 7F
	def_trainer 3
	tr_mon 37, PIDGEOT
	tr_mon 38, EXEGGCUTE
	tr_mon 35, GYARADOS
	tr_mon 35, ARCANINE
	tr_mon 40, MEW
	end_trainer
; Route 22
	def_trainer 4
	tr_mon 47, PIDGEOT
	tr_mon 45, RHYHORN
	tr_mon 45, EXEGGCUTE
	tr_mon 47, GYARADOS
	tr_mon 50, ARCANINE
	tr_mon 53, MEW
	end_trainer

Rival2MewtwoData:
	trainer_group
; SS Anne 2F
	def_trainer 1
	tr_mon 19, PIDGEOTTO
	tr_mon 16, RATICATE
	tr_mon 18, GROWLITHE
	tr_mon 20, MEWTWO
	end_trainer
; Pokemon Tower 2F
	def_trainer 2
	tr_mon 25, PIDGEOTTO
	tr_mon 23, EXEGGCUTE
	tr_mon 22, GYARADOS
	tr_mon 20, ARCANINE
	tr_mon 25, MEWTWO
	end_trainer
; Silph Co. 7F
	def_trainer 3
	tr_mon 37, PIDGEOT
	tr_mon 38, EXEGGCUTE
	tr_mon 35, GYARADOS
	tr_mon 35, ARCANINE
	tr_mon 40, MEWTWO
	end_trainer
; Route 22
	def_trainer 4
	tr_mon 47, PIDGEOT
	tr_mon 45, RHYHORN
	tr_mon 45, EXEGGCUTE
	tr_mon 47, GYARADOS
	tr_mon 50, ARCANINE
	tr_mon 53, MEWTWO
	end_trainer

Rival3Data:
	trainer_group
	def_trainer 1
	tr_mon 61, PIDGEOT
		tr_move 3, SKY_ATTACK
	tr_mon 59, ALAKAZAM
	tr_mon 61, RHYDON
	tr_mon 61, ARCANINE
	tr_mon 63, EXEGGUTOR
	tr_mon 65, BLASTOISE
		tr_move 3, BLIZZARD
	end_trainer
	def_trainer 2
	tr_mon 61, PIDGEOT
		tr_move 3, SKY_ATTACK
	tr_mon 59, ALAKAZAM
	tr_mon 61, RHYDON
	tr_mon 61, GYARADOS
	tr_mon 63, ARCANINE
	tr_mon 65, VENUSAUR
		tr_move 3, GIGA_DRAIN
	end_trainer
	def_trainer 3
	tr_mon 61, PIDGEOT
		tr_move 3, SKY_ATTACK
	tr_mon 59, ALAKAZAM
	tr_mon 61, RHYDON
	tr_mon 61, EXEGGUTOR
	tr_mon 63, GYARADOS
	tr_mon 65, CHARIZARD
		tr_move 3, FIRE_BLAST
	end_trainer

Rival3MewData:
	trainer_group
	def_trainer 1
	tr_mon 61, PIDGEOT
		tr_move 3, SKY_ATTACK
	tr_mon 61, RHYDON
	tr_mon 61, ARCANINE
	tr_mon 61, EXEGGUTOR
	tr_mon 63, GYARADOS
	tr_mon 65, MEW
		tr_move 3, PSYCHIC_M
	end_trainer

Rival3MewtwoData:
	trainer_group
	def_trainer 1
	tr_mon 61, PIDGEOT
		tr_move 3, SKY_ATTACK
	tr_mon 61, RHYDON
	tr_mon 61, ARCANINE
	tr_mon 61, EXEGGUTOR
	tr_mon 63, GYARADOS
	tr_mon 65, MEWTWO
		tr_move 3, PSYCHIC_M
	end_trainer

LoreleiData:
	trainer_group
	def_trainer 1
	tr_mon 54, DEWGONG
	tr_mon 53, CLOYSTER
	tr_mon 54, AURORUS
	tr_mon 56, JYNX
	tr_mon 56, BAXCALIBUR
	tr_mon 56, LAPRAS
		tr_move 3, BLIZZARD
	end_trainer

ChannelerData:
	trainer_group
; Unused
	def_trainer 1
	tr_mon 22, GASTLY
	end_trainer
	def_trainer 2
	tr_mon 24, GASTLY
	end_trainer
	def_trainer 3
	tr_mon 23, GASTLY
	tr_mon 23, GASTLY
	end_trainer
	def_trainer 4
	tr_mon 24, GASTLY
	end_trainer
; Pokémon Tower 3F
	def_trainer 5
	tr_mon 23, ZORUA
	end_trainer
	def_trainer 6
	tr_mon 24, GASTLY
	end_trainer
; Unused
	def_trainer 7
	tr_mon 24, HAUNTER
	end_trainer
; Pokémon Tower 3F
	def_trainer 8
	tr_mon 22, GASTLY
	end_trainer
; Pokémon Tower 4F
	def_trainer 9
	tr_mon 24, GASTLY
	end_trainer
	def_trainer 10
	tr_mon 23, GASTLY
	tr_mon 23, MIMIKYU
	end_trainer
; Unused
	def_trainer 11
	tr_mon 24, GASTLY
	end_trainer
; Pokémon Tower 4F
	def_trainer 12
	tr_mon 22, GASTLY
	end_trainer
; Unused
	def_trainer 13
	tr_mon 24, GASTLY
	end_trainer
; Pokémon Tower 5F
	def_trainer 14
	tr_mon 23, HAUNTER
	end_trainer
; Unused
	def_trainer 15
	tr_mon 24, GASTLY
	end_trainer
; Pokémon Tower 5F
	def_trainer 16
	tr_mon 22, GASTLY
	end_trainer
	def_trainer 17
	tr_mon 24, GASTLY
	end_trainer
	def_trainer 18
	tr_mon 22, HAUNTER
	end_trainer
; Pokémon Tower 6F
	def_trainer 19
	tr_mon 22, ZORUA
	tr_mon 22, GASTLY
	tr_mon 22, GASTLY
	end_trainer
	def_trainer 20
	tr_mon 24, GASTLY
	end_trainer
	def_trainer 21
	tr_mon 24, GASTLY
	end_trainer
; Saffron Gym
	def_trainer 22
	tr_mon 34, GASTLY
	tr_mon 34, HAUNTER
	end_trainer
	def_trainer 23
	tr_mon 38, HAUNTER
	end_trainer
	def_trainer 24
	tr_mon 33, GASTLY
	tr_mon 33, GASTLY
	tr_mon 33, HAUNTER
	end_trainer

AgathaData:
	trainer_group
	def_trainer 1
	tr_mon 56, MIMIKYU
	tr_mon 56, ANNIHILAPE
	tr_mon 55, ZOROARK
	tr_mon 58, ARBOK
	tr_mon 58, DRAGAPULT
	tr_mon 60, GENGAR
		tr_move 3, TOXIC
	end_trainer

LanceData:
	trainer_group
	def_trainer 1
	tr_mon 58, AMPHAROS
	tr_mon 56, KINGDRA
	tr_mon 60, GARCHOMP
	tr_mon 60, TYRANTRUM
	tr_mon 60, LATIOS
		tr_move 3, BARRIER
	tr_mon 62, DRAGONITE
	end_trainer

assert !_trainer_open, "Last trainer party is unfinished"

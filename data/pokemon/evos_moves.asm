; Evos+moves data structure:
; - Evolution methods:
;    * db EVOLVE_LEVEL, level, species
;    * db EVOLVE_ITEM, used item, min level (1), species
;    * db EVOLVE_TRADE, min level (1), species
;    * db EVOLVE_MOVE, move, min level (1), species
; - db 0 ; no more evolutions
; - Learnset (in increasing level order):
;    * db level, move
; - db 0 ; no more level-up moves

EvosMovesPointerTable:
	table_width 2
	dw RhydonEvosMoves
	dw KangaskhanEvosMoves
	dw NidoranMEvosMoves
	dw ClefairyEvosMoves
	dw SpearowEvosMoves
	dw VoltorbEvosMoves
	dw NidokingEvosMoves
	dw SlowbroEvosMoves
	dw IvysaurEvosMoves
	dw ExeggutorEvosMoves
	dw LickitungEvosMoves
	dw ExeggcuteEvosMoves
	dw GrimerEvosMoves
	dw GengarEvosMoves
	dw NidoranFEvosMoves
	dw NidoqueenEvosMoves
	dw CuboneEvosMoves
	dw RhyhornEvosMoves
	dw LaprasEvosMoves
	dw ArcanineEvosMoves
	dw MewEvosMoves
	dw GyaradosEvosMoves
	dw ShellderEvosMoves
	dw TentacoolEvosMoves
	dw GastlyEvosMoves
	dw ScytherEvosMoves
	dw StaryuEvosMoves
	dw BlastoiseEvosMoves
	dw PinsirEvosMoves
	dw TangelaEvosMoves
	dw CrobatEvosMoves
	dw AnnihilapeEvosMoves
	dw GrowlitheEvosMoves
	dw OnixEvosMoves
	dw FearowEvosMoves
	dw PidgeyEvosMoves
	dw SlowpokeEvosMoves
	dw KadabraEvosMoves
	dw GravelerEvosMoves
	dw ChanseyEvosMoves
	dw MachokeEvosMoves
	dw MrMimeEvosMoves
	dw HitmonleeEvosMoves
	dw HitmonchanEvosMoves
	dw ArbokEvosMoves
	dw ParasectEvosMoves
	dw PsyduckEvosMoves
	dw DrowzeeEvosMoves
	dw GolemEvosMoves
	dw MagmortarEvosMoves
	dw MagmarEvosMoves
	dw ElectivireEvosMoves
	dw ElectabuzzEvosMoves
	dw MagnetonEvosMoves
	dw KoffingEvosMoves
	dw ScizorEvosMoves
	dw MankeyEvosMoves
	dw SeelEvosMoves
	dw DiglettEvosMoves
	dw TaurosEvosMoves
	dw CharcadetEvosMoves
	dw ArmarougeEvosMoves
	dw CeruledgeEvosMoves
	dw FarfetchdEvosMoves
	dw VenonatEvosMoves
	dw DragoniteEvosMoves
	dw GibleEvosMoves
	dw GabiteEvosMoves
	dw GarchompEvosMoves
	dw DoduoEvosMoves
	dw PoliwagEvosMoves
	dw JynxEvosMoves
	dw MoltresEvosMoves
	dw ArticunoEvosMoves
	dw ZapdosEvosMoves
	dw DittoEvosMoves
	dw MeowthEvosMoves
	dw KrabbyEvosMoves
	dw MareepEvosMoves
	dw FlaaffyEvosMoves
	dw AmpharosEvosMoves
	dw VulpixEvosMoves
	dw NinetalesEvosMoves
	dw PikachuEvosMoves
	dw RaichuEvosMoves
	dw TyruntEvosMoves
	dw TyrantrumEvosMoves
	dw DratiniEvosMoves
	dw DragonairEvosMoves
	dw KabutoEvosMoves
	dw KabutopsEvosMoves
	dw HorseaEvosMoves
	dw SeadraEvosMoves
	dw ZoruaEvosMoves
	dw ZoroarkEvosMoves
	dw SandshrewEvosMoves
	dw SandslashEvosMoves
	dw OmanyteEvosMoves
	dw OmastarEvosMoves
	dw JigglypuffEvosMoves
	dw WigglytuffEvosMoves
	dw EeveeEvosMoves
	dw FlareonEvosMoves
	dw JolteonEvosMoves
	dw VaporeonEvosMoves
	dw MachopEvosMoves
	dw ZubatEvosMoves
	dw EkansEvosMoves
	dw ParasEvosMoves
	dw PoliwhirlEvosMoves
	dw PoliwrathEvosMoves
	dw WeedleEvosMoves
	dw KakunaEvosMoves
	dw BeedrillEvosMoves
	dw KingdraEvosMoves
	dw DodrioEvosMoves
	dw PrimeapeEvosMoves
	dw DugtrioEvosMoves
	dw VenomothEvosMoves
	dw DewgongEvosMoves
	dw AmauraEvosMoves
	dw AurorusEvosMoves
	dw CaterpieEvosMoves
	dw MetapodEvosMoves
	dw ButterfreeEvosMoves
	dw MachampEvosMoves
	dw SteelixEvosMoves
	dw GolduckEvosMoves
	dw HypnoEvosMoves
	dw GolbatEvosMoves
	dw MewtwoEvosMoves
	dw SnorlaxEvosMoves
	dw MagikarpEvosMoves
	dw RioluEvosMoves
	dw LucarioEvosMoves
	dw MukEvosMoves
	dw SkarmoryEvosMoves
	dw KinglerEvosMoves
	dw CloysterEvosMoves
	dw SirfetchdEvosMoves
	dw ElectrodeEvosMoves
	dw ClefableEvosMoves
	dw WeezingEvosMoves
	dw PersianEvosMoves
	dw MarowakEvosMoves
	dw MimikyuEvosMoves
	dw HaunterEvosMoves
	dw AbraEvosMoves
	dw AlakazamEvosMoves
	dw PidgeottoEvosMoves
	dw PidgeotEvosMoves
	dw StarmieEvosMoves
	dw BulbasaurEvosMoves
	dw VenusaurEvosMoves
	dw TentacruelEvosMoves
	dw RotomEvosMoves
	dw GoldeenEvosMoves
	dw SeakingEvosMoves
	dw RaltsEvosMoves
	dw KirliaEvosMoves
	dw GardevoirEvosMoves
	dw GalladeEvosMoves
	dw PonytaEvosMoves
	dw RapidashEvosMoves
	dw RattataEvosMoves
	dw RaticateEvosMoves
	dw NidorinoEvosMoves
	dw NidorinaEvosMoves
	dw GeodudeEvosMoves
	dw PorygonEvosMoves
	dw AerodactylEvosMoves
	dw MagnezoneEvosMoves
	dw MagnemiteEvosMoves
	dw GligarEvosMoves
	dw GliscorEvosMoves
	dw CharmanderEvosMoves
	dw SquirtleEvosMoves
	dw CharmeleonEvosMoves
	dw WartortleEvosMoves
	dw CharizardEvosMoves
	dw LatiosEvosMoves
	dw FossilKabutopsEvosMoves
	dw FossilAerodactylEvosMoves
	dw MonGhostEvosMoves
	dw OddishEvosMoves
	dw GloomEvosMoves
	dw VileplumeEvosMoves
	dw BellsproutEvosMoves
	dw WeepinbellEvosMoves
	dw VictreebelEvosMoves
	dw HoundourEvosMoves
	dw HoundoomEvosMoves
	dw TreeckoEvosMoves
	dw GrovyleEvosMoves
	dw SceptileEvosMoves
	dw TorchicEvosMoves
	dw CombuskenEvosMoves
	dw BlazikenEvosMoves
	dw MudkipEvosMoves
	dw MarshtompEvosMoves
	dw SwampertEvosMoves
	dw BunearyEvosMoves
	dw LopunnyEvosMoves
	dw FroakieEvosMoves
	dw FrogadierEvosMoves
	dw GreninjaEvosMoves
	dw KleavorEvosMoves
	dw VaroomEvosMoves
	dw RevavroomEvosMoves
	dw CyclizarEvosMoves
	dw FrigibaxEvosMoves
	dw ArctibaxEvosMoves
	dw BaxcaliburEvosMoves
	dw JangmoOEvosMoves
	dw HakamoOEvosMoves
	dw KommoOEvosMoves
	dw AxewEvosMoves
	dw FraxureEvosMoves
	dw HaxorusEvosMoves
	dw DreepyEvosMoves
	dw DrakloakEvosMoves
	dw DragapultEvosMoves
	assert_table_length NUM_POKEMON_INDEXES

RhydonEvosMoves:
; Evolutions
	db 0
; Learnset SV
	db 5, ACCELEROCK
	db 10, BULLDOZE
	db 15, HORN_ATTACK
	db 20, BULK_UP
	db 25, STOMP
	db 30, ROCK_SLIDE
	;db 35, DRILL_RUN
	db 40, BODY_SLAM
	db 45, EARTHQUAKE
	db 50, MIGHTY_CLEAVE
	;db 55, MEGAHORN
	db 0

KangaskhanEvosMoves:
; Evolutions
	db 0
; Learnset
	db 10, TAIL_WHIP
	db 13, BITE
	db 19, BULLDOZE
	db 25, BODY_SLAM
	db 34, DIZZY_PUNCH
	db 37, CRUNCH
	db 43, REST
	db 46, OUTRAGE
	db 0

NidoranMEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 16, NIDORINO
	db 0
; Learnset LGPE
	db 3, FOCUS_ENERGY
	db 6, POISON_FANG
	db 9, DOUBLE_KICK
	db 12, HORN_ATTACK
	db 21, FURY_ATTACK
	db 28, SUCKER_PUNCH
	db 30, POISON_JAB
	db 35, PLAY_ROUGH
	db 40, EARTH_POWER
	db 0

ClefairyEvosMoves:
; Evolutions
	db EVOLVE_ITEM, MOON_STONE, 1, CLEFABLE
	db 0
; Learnset ZA
	db 5, DEFENSE_CURL
	db 8, DOUBLESLAP
	db 13, SING
	db 16, DRAIN_KISS
	db 20, MAGICAL_LEAF
	db 23, BUBBLEBEAM
	db 27, MOONLIGHT
	db 31, AMNESIA
	db 35, MINIMIZE
	db 40, MYSTICAL_FIRE
	db 48, MOONBLAST
	db 0

SpearowEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 20, FEAROW
	db 0
; Learnset
	db 9, LEER
	db 15, FURY_ATTACK
	db 22, MIRROR_MOVE
	db 29, DRILL_PECK
	db 32, ROOST
	db 36, AGILITY
	db 0

VoltorbEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 30, ELECTRODE
	db 0
; Learnset
	db 14, SWIFT
	db 19, SHOCK_WAVE
	db 24, SCREECH
	db 28, ROLLOUT
	db 31, THUNDERBOLT
	db 45, EXPLOSION
	db 0

NidokingEvosMoves:
; Evolutions
	db 0
; Learnset
	db 3, FOCUS_ENERGY
	db 6, POISON_FANG
	db 9, DOUBLE_KICK
	db 12, HORN_ATTACK
	db 21, FURY_ATTACK
	db 28, SUCKER_PUNCH
	db 30, POISON_JAB
	db 35, PLAY_ROUGH
	db 40, EARTH_POWER
	db EVOLUTION_MOVE, THRASH
	db 0

SlowbroEvosMoves:
; Evolutions
	db 0
; Learnset
	db 6, WATER_GUN
	db 12, CONFUSION
	db 15, DISABLE
	db 18, BUBBLEBEAM
	db 21, HEADBUTT
	db 24, ZEN_HEADBUTT
	db 27, AMNESIA
	db 30, ANCIENTPOWER
	db 36, PSYCHIC_M
	db EVOLUTION_MOVE, WITHDRAW
	db 0

IvysaurEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 32, VENUSAUR
	db 0
; Learnset
	db  6, VINE_WHIP
	db  9, LEECH_SEED
	db 12, POISONPOWDER
	db 16, SLEEP_POWDER
	db 19, MAGICAL_LEAF
	db 25, BODY_SLAM
	db 40, AMNESIA
	db 45, DOUBLE_EDGE
	db 55, ENERGY_BALL
	db 0

ExeggutorEvosMoves:
; Evolutions
	db 0
; Learnset
	db 5, REFLECT
	db 8, BULLET_SEED
	db 10, LEECH_SEED
	db 15, MEGA_DRAIN
	db 20, CONFUSION
	db 25, SYNTHESIS
	db 30, EGG_BOMB
	db 35, GIGA_DRAIN
	db 40, EXTRASENSORY
	db EVOLUTION_MOVE, STOMP
	db 0

LickitungEvosMoves:
; Evolutions
	db 0
; Learnset
	db 6, STOMP
	db 9, SUPERSONIC
	db 12, BULLDOZE
	db 18, ZEN_HEADBUTT
	db 24, DISABLE
	db 31, ROLLOUT
	db 36, BODY_SLAM
	db 39, SCREECH
	db 0

ExeggcuteEvosMoves:
; Evolutions
	db EVOLVE_ITEM, LEAF_STONE, 1, EXEGGUTOR
	db 0
; Learnset
	db 5, REFLECT
	db 8, BULLET_SEED
	db 10, LEECH_SEED
	db 15, MEGA_DRAIN
	db 20, CONFUSION
	db 25, SYNTHESIS
	db 30, EGG_BOMB
	db 35, GIGA_DRAIN
	db 40, EXTRASENSORY
	db 0

GrimerEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 38, MUK
	db 0
; Learnset
	db 4, HARDEN
	db 7, BITE
;;;	db 9, MUD_SLAP
	db 12, DISABLE
	db 15, SLUDGE
;;;	db 18, MUD_SHOT
	db 21, MINIMIZE
	db 26, TOXIC
	db 29, BELCH
	db 32, CRUNCH
	db 37, SCREECH
	db 43, ACID_ARMOR
	db 0

GengarEvosMoves:
; Evolutions
	db 0
; Learnset
	db 4, HYPNOSIS
	db 8, CONFUSION
	db 12, OMINOUS_WIND
	db 20, CALM_MIND
	db 24, HAZE
	db 28, MYSTICAL_FIRE
	db 36, DARK_PULSE
	db 40, SHADOW_BALL
	db 50, DREAM_EATER
	db 55, PHANTOMFORCE
	db 0

NidoranFEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 16, NIDORINA
	db 0
; Learnset
	db 3, TAIL_WHIP
	db 6, POISON_FANG
	db 9, DOUBLE_KICK
	db 13, BITE
	db 21, FURY_SWIPES
	db 24, CRUNCH
	db 27, SUPER_FANG
	db 35, PLAY_ROUGH
	db 40, EARTH_POWER
	db 0

NidoqueenEvosMoves:
; Evolutions
	db 0
; Learnset
	db 3, TAIL_WHIP
	db 6, POISON_FANG
	db 9, DOUBLE_KICK
	db 13, BITE
	db 21, FURY_SWIPES
	db 24, CRUNCH
	db 27, SUPER_FANG
	db 35, PLAY_ROUGH
	db 40, EARTH_POWER
	db EVOLUTION_MOVE, BODY_SLAM
	db 0

CuboneEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 28, MAROWAK
	db 0
; Learnset ;from ZA
	db 12, HEADBUTT
	db 24, BULLDOZE
	db 28, SUCKER_PUNCH
	db 32, FOCUS_ENERGY
	db 38, THRASH
	db 40, BONEMERANG
	db 44, SWORDS_DANCE
	db 48, DOUBLE_EDGE
	db 0

RhyhornEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 42, RHYDON
	db 0
; Learnset SV
	db 5, ACCELEROCK
	db 10, BULLDOZE
	db 15, HORN_ATTACK
	db 20, BULK_UP
	db 25, STOMP
	db 30, ROCK_SLIDE
	;db 35, DRILL_RUN
	db 40, BODY_SLAM
	db 45, EARTHQUAKE
	db 50, MIGHTY_CLEAVE
	;db 55, MEGAHORN
	db 0

LaprasEvosMoves:
; Evolutions
	db 0
; Learnset
	db 5, SING
	db 10, MIST
	db 15, HORN_ATTACK
	db 20, AURORA_BEAM
	db 25, CONFUSE_RAY
	db 30, BUBBLEBEAM
	db 35, ICE_BEAM
	db 40, BODY_SLAM
	db 45, HAZE
	db 50, BLIZZARD
	db 55, HYDRO_PUMP
	db 0

ArcanineEvosMoves:
; Evolutions
	db 0
; Learnset
	db 12, POUNCE
	db 20, AGILITY
	db 24, FIRE_FANG
	db 32, CRUNCH
	db 36, BODY_SLAM
	db 40, HEAT_CRASH
	db 43, OUTRAGE
	db EVOLUTION_MOVE, EXTREMESPEED
	db 0

MewEvosMoves:
; Evolutions
	db 0
; Learnset
	db 6, CONFUSION
	db 10, AMNESIA
	db 20, SWIFT
	db 30, ANCIENTPOWER
	db 35, REFLECT
	db 40, LIGHT_SCREEN
	db 50, NASTY_PLOT
	db 60, METRONOME
	db 80, TRANSFORM
	db 90, AURA_SPHERE
	db 99, PSYCHIC_M
	db 0

GyaradosEvosMoves:
; Evolutions
	db 0
; Learnset ;from SM mix LGPE
	db 20, DRAGONBREATH
	db 24, WATERFALL
	db 30, CRUNCH
	db 33, IRON_HEAD
	db 36, DRAGON_DANCE
	db 40, BOUNCE
	db 45, OUTRAGE
	db 50, HYDRO_PUMP
	db 55, HYPER_BEAM
	db EVOLUTION_MOVE, BITE
	db 0

ShellderEvosMoves:
; Evolutions
	db EVOLVE_ITEM, WATER_STONE, 1, CLOYSTER
	db 0
; Learnset
	db 18, SUPERSONIC
	db 23, RAZOR_SHELL
	db 30, AURORA_BEAM
	db 39, LEER
	db 50, ICE_BEAM
	db 0

TentacoolEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 30, TENTACRUEL
	db 0
; Learnset
	db 7, SUPERSONIC
	db 13, WRAP
	db 18, POISON_FANG
	db 22, WATER_GUN
	db 27, CONSTRICT
	db 33, BARRIER
	db 40, SCREECH
	db 48, HYDRO_PUMP
	db 0

GastlyEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 33, HAUNTER
	db 0
; Learnset ;ZA
	db 4, HYPNOSIS
	db 8, CONFUSION
	db 12, OMINOUS_WIND
	db 20, CALM_MIND
	db 24, HAZE
	db 28, MYSTICAL_FIRE
	db 36, DARK_PULSE
	db 40, SHADOW_BALL
	db 50, DREAM_EATER
	db 0

ScytherEvosMoves:
; Evolutions
	db EVOLVE_ITEM, METAL_COAT, 1, SCIZOR
	db EVOLVE_ITEM, MOON_STONE, 1, KLEAVOR
	db 0
; Learnset
	db 12, WING_ATTACK
	db 16, DOUBLE_TEAM
	db 24, SLASH
	db 28, FOCUS_ENERGY
	db 32, X_SCISSOR
	db 36, AIR_SLASH
	db 42, SWORDS_DANCE
	db 46, LUNGE
	db 0

StaryuEvosMoves:
; Evolutions
	db EVOLVE_ITEM, WATER_STONE, 1, STARMIE
	db 0
; Learnset
	db 12, RAPID_SPIN
	db 16, MINIMIZE
	db 20, SWIFT
	db 24, PSYBEAM
	db 28, BUBBLEBEAM
	db 32, LIGHT_SCREEN
	db 36, POWER_GEM
	db 40, PSYCHIC_M
	db 48, RECOVER
	db 56, HYDRO_PUMP
	db 0

BlastoiseEvosMoves:
; Evolutions
	db 0
; Learnset
	db  9, WITHDRAW
	db 12, BITE
	db 16, RAPID_SPIN
	db 22, AURORA_BEAM
	db 27, BUBBLEBEAM
	db 33, HEADBUTT
	db 44, HYDRO_PUMP
	db EVOLUTION_MOVE, FLASH_CANNON
	db 0

PinsirEvosMoves:
; Evolutions
	db 0
; Learnset
	db 7, FOCUS_ENERGY
	db 11, SEISMIC_TOSS
	db 19, SUCKER_PUNCH
	db 23, DISABLE
	db 27, BODY_SLAM
	db 36, X_SCISSOR
	db 40, SWORDS_DANCE
	db 50, CLOSE_COMBAT
	db 0

TangelaEvosMoves:
; Evolutions
	db 0
; Learnset
	db 29, MEGA_DRAIN
	db 32, POISONPOWDER
	db 36, STUN_SPORE
	db 39, SLEEP_POWDER
	db 45, SLAM
	db 49, GROWTH
	db 0

CrobatEvosMoves:
; Evolutions
	db 0
; Learnset
	db 12, WING_ATTACK
	db 15, QUICK_ATTACK
	db 18, SILVER_WIND
	db 22, HYPNOSIS
	db 26, HAZE
	db 30, CONFUSE_RAY
	db 34, POISON_FANG
	db 50, LEECH_LIFE
	db 0

AnnihilapeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 6, KARATE_CHOP
	db 10, ROCK_TOMB
	db 16, LOW_SWEEP
	db 18, SUCKER_PUNCH
	db 22, BULLDOZE
	db 28, HEADBUTT
	db 35, PHANTOMFORCE
	db 40, SCREECH
	db 44, CLOSE_COMBAT
	db 50, OUTRAGE
	db 0

GrowlitheEvosMoves:
; Evolutions
	db EVOLVE_ITEM, FIRE_STONE, 1, ARCANINE
	db 0
; Learnset
	db 8, BITE
	db 12, POUNCE
	db 20, AGILITY
	db 24, FIRE_FANG
	db 32, CRUNCH
	db 36, BODY_SLAM
	db 40, HEAT_CRASH
	db 43, OUTRAGE
	db 50, EXTREMESPEED
	db 0

OnixEvosMoves:
; Evolutions
	db EVOLVE_ITEM, METAL_COAT, 1, STEELIX
	db 0
; Learnset ;From ZA and PLA Mix
	db 11, BULLDOZE
	db 22, HEADBUTT
	db 24, SCREECH
	db 44, DIG
	db 48, IRON_HEAD
	db 52, ROCK_SLIDE
	db 0

FearowEvosMoves:
; Evolutions
	db 0
; Learnset
	db 9, LEER
	db 15, FURY_ATTACK
	db 25, MIRROR_MOVE
	db 34, DRILL_PECK
	db 36, ROOST
	db 43, AGILITY
	db 0

PidgeyEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 18, PIDGEOTTO
	db 0
; Learnset
	db 5, SAND_ATTACK
	db 9, GUST
	db 13, QUICK_ATTACK
	db 21, WING_ATTACK
	db 25, SILVER_WIND
	db 29, AGILITY
	db 37, ROOST
	db 44, MIRROR_MOVE
	db 0

SlowpokeEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 37, SLOWBRO
	db 0
; Learnset
	db 6, WATER_GUN
	db 12, CONFUSION
	db 15, DISABLE
	db 18, BUBBLEBEAM
	db 21, HEADBUTT
	db 24, ZEN_HEADBUTT
	db 27, AMNESIA
	db 36, PSYCHIC_M
	db 0

KadabraEvosMoves:
; Evolutions
	db EVOLVE_TRADE, 1, ALAKAZAM
	db EVOLVE_ITEM, LINK_STONE, 1, ALAKAZAM
	db 0
; Learnset
	db 14, ANCIENTPOWER
	db 20, REFLECT
	db 25, RECOVER
	db 31, TRI_ATTACK
	db 35, PSYCHIC_M
	db 42, AMNESIA
	db EVOLUTION_MOVE, PSYBEAM
	db 0

GravelerEvosMoves:
; Evolutions
	db EVOLVE_TRADE, 1, GOLEM
	db EVOLVE_ITEM, LINK_STONE, 1, GOLEM
	db 0
; Learnset ;From BD/SP
	db 10, ROCK_TOMB
	db 22, BULLDOZE
	db 24, BODY_SLAM
	db 28, ROLLOUT
	db 34, EARTHQUAKE
	db 36, EXPLOSION
	db 40, DOUBLE_EDGE
	db 42, ROCK_SLIDE
	db 0

ChanseyEvosMoves:
; Evolutions
	db 0
; Learnset PLA
	db 16, SING
	db 18, DRAIN_KISS
	db 24, BODY_SLAM
	db 28, MINIMIZE
	db 36, LIGHT_SCREEN
	db 40, DOUBLE_EDGE
	db 44, SOFTBOILED
	db 0

MachokeEvosMoves:
; Evolutions
	db EVOLVE_TRADE, 1, MACHAMP
	db EVOLVE_ITEM, LINK_STONE, 1, MACHAMP
	db 0
; Learnset ;From ZA
;;;	db 16, BULLET_PUNCH
	db 18, SUCKER_PUNCH
	db 25, BRICK_BREAK
	db 30, BULLDOZE
	db 36, SEISMIC_TOSS
	db 44, DOUBLE_EDGE
	db 54, CLOSE_COMBAT
	db 0

MrMimeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 8, MIMIC
	db 12, CONFUSION
	db 18, ANCIENTPOWER
	db 23, BARRIER
	db 28, PSYBEAM
	db 31, DOUBLESLAP
	db 39, MEDITATE
	db 47, SUBSTITUTE
	db 48, PSYCHIC_M
	db 0

HitmonleeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 33, BRICK_BREAK
	db 38, JUMP_KICK
	db 43, FOCUS_ENERGY
	db 48, HI_JUMP_KICK
	db 53, CLOSE_COMBAT
	db 0

HitmonchanEvosMoves:
; Evolutions
	db 0
; Learnset
	db 33, FIRE_PUNCH
	db 38, ICE_PUNCH
	db 43, THUNDERPUNCH
	db 48, AERIAL_ACE
	db 53, COUNTER
	db 0

ArbokEvosMoves:
; Evolutions
	db 0
; Learnset from gen9
	db 9, BITE
	db 12, GLARE
	db 17, SCREECH
	db 20, ACID
	db 22, CRUNCH
	db 27, BELCH
	db 33, LEECH_LIFE
	db 39, SLUDGE_BOMB
	db 51, HAZE
	db 0

ParasectEvosMoves:
; Evolutions
	db 0
; Learnset
	db 6, POISONPOWDER
	db 13, STUN_SPORE
	db 17, SPORE
	db 20, LEECH_LIFE
	db 22, SLASH
	db 33, GIGA_DRAIN
	db 38, GROWTH
	db 43, X_SCISSOR
	db 0

PsyduckEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 33, GOLDUCK
	db 0
; Learnset
	db 9, FURY_SWIPES
	db 12, BUBBLEBEAM
	db 15, DISABLE
	db 18, ZEN_HEADBUTT
	db 21, SCREECH
	db 34, AMNESIA
	db 0

DrowzeeEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 26, HYPNO
	db 0
; Learnset ;from gen9
	db 9, CONFUSION
	db 13, HEADBUTT
	db 17, POISON_GAS
	db 21, PSYBEAM
	db 25, AMNESIA
	db 29, ZEN_HEADBUTT
	db 33, ANCIENTPOWER
	db 37, PSYCHIC_M
	db 41, NASTY_PLOT
	db 0

GolemEvosMoves:
; Evolutions
	db 0
; Learnset ;From BD/SP
	db 10, ROCK_TOMB
	db 22, BULLDOZE
	db 24, BODY_SLAM
	db 28, ROLLOUT
	db 34, EARTHQUAKE
	db 36, EXPLOSION
	db 40, DOUBLE_EDGE
	db 42, ROCK_SLIDE
	db 0

MagmortarEvosMoves:
; Evolutions
	db 0
; Learnset
    db 6, EMBER
	db 12, SMOG
	db 16, FLAME_WHEEL
	db 20, CONFUSE_RAY
	db 24, SMOKESCREEN
	db 28, FIRE_PUNCH
	db 34, BODY_SLAM
	db 40, LOW_SWEEP
	db 46, FLAMETHROWER
	db 52, REFLECT
	db 58, FIRE_BLAST
	db 64, HYPER_BEAM
	db 0

MagmarEvosMoves:
; Evolutions
	db EVOLVE_ITEM, FIRE_STONE, 1, MAGMORTAR
	db 0
; Learnset
    db 6, EMBER
	db 12, SMOG
	db 16, FLAME_WHEEL
	db 20, CONFUSE_RAY
	db 24, SMOKESCREEN
	db 28, FIRE_PUNCH
	db 34, BODY_SLAM
	db 40, LOW_SWEEP
	db 46, FLAMETHROWER
	db 0

ElectivireEvosMoves:
; Evolutions
	db 0
; Learnset SV
    db 6, THUNDERSHOCK
	db 12, SWIFT
	db 16, SHOCK_WAVE
	db 20, THUNDER_WAVE
	db 24, SCREECH
	db 28, THUNDERPUNCH
	db 34, BODY_SLAM
	db 40, LOW_SWEEP
	db 46, THUNDERBOLT
	db 52, LIGHT_SCREEN
	db 58, THUNDER
	db 64, HYPER_BEAM
	db 0

ElectabuzzEvosMoves:
; Evolutions
	db EVOLVE_ITEM, THUNDER_STONE, 1, ELECTIVIRE
	db 0
; Learnset
    db 6, THUNDERSHOCK
	db 12, SWIFT
	db 16, SHOCK_WAVE
	db 20, THUNDER_WAVE
	db 24, SCREECH
	db 28, THUNDERPUNCH
	db 34, BODY_SLAM
	db 40, LOW_SWEEP
	db 46, THUNDERBOLT
	db 0

MagnetonEvosMoves:
; Evolutions
	db EVOLVE_ITEM, THUNDER_STONE, 1, MAGNEZONE
	db 0
; Learnset
	db 07, THUNDERSHOCK
	db 12, THUNDER_WAVE
	db 16, SONICBOOM
	db 20, SHOCK_WAVE
	db 24, SCREECH
	db 32, THUNDERBOLT
	db 36, FLASH_CANNON
	db 40, LIGHT_SCREEN
	db 44, THUNDER
	db EVOLUTION_MOVE, TRI_ATTACK
	db 0

KoffingEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, WEEZING
	db 0
; Learnset
	db 15, SLUDGE
	db 21, MINIMIZE
	db 26, TOXIC
	db 29, BELCH
	db 37, SMOKESCREEN
	db 40, SLUDGE_BOMB
	db 45, HAZE
	db 48, EXPLOSION
	db 0

ScizorEvosMoves:
; Evolutions
	db 0
; Learnset
	db 12, WING_ATTACK
	db 16, DOUBLE_TEAM
	db 18, STEEL_WING
	db 24, SLASH
	db 28, FOCUS_ENERGY
	db 32, X_SCISSOR
	db 36, AIR_SLASH
	db 40, HARDEN
	db 42, SWORDS_DANCE
	db 46, LUNGE
	db 48, IRON_HEAD
	db 0

MankeyEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 28, PRIMEAPE
	db 0
; Learnset
	db 6, KARATE_CHOP
	db 10, ROCK_TOMB
	db 16, LOW_SWEEP
	db 18, SUCKER_PUNCH
	db 22, BULLDOZE
	db 28, HEADBUTT
	db 40, SCREECH
	db 44, CLOSE_COMBAT
	db 50, OUTRAGE
	db 0

SeelEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 34, DEWGONG
	db 0
; Learnset
	db 30, GROWL
	db 35, AURORA_BEAM
	db 40, REST
	db 45, BODY_SLAM
	db 50, ICE_BEAM
	db 0

DiglettEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 26, DUGTRIO
	db 0
; Learnset Gen9
	db 9, BULLDOZE
	db 12, SAND_TOMB
	db 16, METAL_CLAW
	db 20, SUCKER_PUNCH
	db 24, SLASH
	db 29, IRON_HEAD
	db 32, DIG
	db 36, EARTH_POWER
	db 40, EARTHQUAKE
	db 0

TaurosEvosMoves:
; Evolutions
	db 0
; Learnset
	db 10, DOUBLE_KICK
	db 15, BULLDOZE
	db 20, HORN_ATTACK
	db 30, ZEN_HEADBUTT
	db 35, BODY_SLAM
	db 40, REST
	db 46, OUTRAGE
	db 50, THRASH
	db 55, DOUBLE_EDGE
	db 0

CharcadetEvosMoves:
; Evolutions
	db EVOLVE_ITEM, DAWN_STONE, 1, ARMAROUGE
	db EVOLVE_ITEM, DUSK_STONE, 1, CERULEDGE
	db 0
; Learnset
	db 8, SMOKESCREEN
	db 10, CONFUSE_RAY
	db 12, FIRE_SPIN
	db 16, OMINOUS_WIND
	db 21, HEADBUTT
	db 24, FLAME_WHEEL
	db 32, FIRE_PUNCH ;ADDMOVELAVA_PLUME
	db 0

ArmarougeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 8, SMOKESCREEN
	db 10, CONFUSE_RAY
	db 12, FIRE_SPIN
	db 16, OMINOUS_WIND
	db 20, PSYBEAM
	db 24, FLAME_WHEEL
	db 32, FIRE_PUNCH ;ADDMOVE LAVA_PLUME
	db 37, FLAMETHROWER
	db 48, FIRE_BLAST
	db 54, PSYCHIC_M
	db 62, AURA_SPHERE
	db EVOLUTION_MOVE, EXTRASENSORY
	db 0

CeruledgeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 8, SMOKESCREEN
	db 10, CONFUSE_RAY
	db 12, FIRE_SPIN
	db 16, OMINOUS_WIND
	db 21, HEADBUTT
	db 24, FLAME_WHEEL
	db 32, FIRE_PUNCH ;ADDMOVELAVA_PLUME
	db 37, SWORDS_DANCE
	db 44, SACRED_SWORD
	db 48, BITTER_BLADE
	db 54, PSYCHO_CUT
	db 58, PHANTOMFORCE
	db 62, HEAT_CRASH
	db EVOLUTION_MOVE, SHADOW_CLAW
	db 0

MissingNo3FEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

FarfetchdEvosMoves:
; Evolutions
	db EVOLVE_ITEM, LEAF_STONE, 1, SIRFETCHD
	db 0
; Learnset ZA
	db 10, KARATE_CHOP
	db 12, STEEL_WING
	db 16, AERIAL_ACE
	db 20, QUICK_ATTACK
	db 24, SUCKER_PUNCH
	db 27, FOCUS_ENERGY
	db 30, SLASH
	db 34, SWORDS_DANCE
	db 36, LEAF_BLADE
	db 40, BRICK_BREAK
	db 47, AGILITY
	db 60, CLOSE_COMBAT
	db 0

VenonatEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 31, VENOMOTH
	db 0
; Learnset
	db 5, POUNCE
	db 13, POISONPOWDER
	db 17, PSYBEAM
	db 23, STUN_SPORE
	db 29, SLEEP_POWDER
	db 35, LEECH_LIFE
	db 37, ZEN_HEADBUTT
	db 41, POISON_FANG
	db 47, PSYCHIC_M
	db 0

DragoniteEvosMoves:
; Evolutions
	db 0
; Learnset
	db 10, THUNDER_WAVE
	db 15, DRAGONBREATH
	db 20, AGILITY
	db 25, ROOST
	db 35, SLAM
	db 45, DRAGON_RAGE
	db 50, EXTREMESPEED
	db 56, OUTRAGE
	db 60, HYPER_BEAM
	db 62, DRAGON_DANCE
	db EVOLUTION_MOVE, WING_ATTACK
	db 0

GibleEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 24, GABITE
	db 0
; Learnset ZA
	db 7, SAND_TOMB
	db 12, DRAGONBREATH
	db 18, BULLDOZE
	db 25, BITE
	db 30, SLASH
	db 36, DRAGON_CLAW
	db 42, DIG
	db 54, HEADBUTT
	db 60, OUTRAGE
	db 0

GabiteEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 48, GARCHOMP
	db 0
; Learnset ZA
	db 7, SAND_TOMB
	db 12, DRAGONBREATH
	db 18, BULLDOZE
	db 25, BITE
	db 30, SLASH
	db 36, DRAGON_CLAW
	db 42, DIG
	db 54, HEADBUTT
	db 60, OUTRAGE
	db 0

GarchompEvosMoves:
; Evolutions
	db 0
; Learnset ZA
	db 7, SAND_TOMB
	db 12, DRAGONBREATH
	db 18, BULLDOZE
	db 25, BITE
	db 30, SLASH
	db 36, DRAGON_CLAW
	db 42, DIG
	db 54, HEADBUTT
	db 60, OUTRAGE
	db EVOLUTION_MOVE, CRUNCH
	db 0

DoduoEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 31, DODRIO
	db 0
; Learnset
	db 12, FURY_ATTACK
	db 15, WING_ATTACK
	db 19, DOUBLE_KICK
;	db 23, 
	db 26, AGILITY
;	db 30,
	db 0

PoliwagEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, POLIWHIRL
	db 0
; Learnset
	db 16, HYPNOSIS
	db 19, WATER_GUN
	db 25, DOUBLESLAP
	db 31, BODY_SLAM
	db 38, AMNESIA
	db 45, HYDRO_PUMP
	db 0

JynxEvosMoves:
; Evolutions
	db 0
; Learnset BDSP
	db 12, CONFUSION
	db 20, SING
	db 23, DOUBLESLAP
	db 28, ICE_PUNCH
	db 31, BODY_SLAM
	db 34, PSYCHIC_M
	db 40, LOVELY_KISS
	db 58, BLIZZARD
	db 0

MoltresEvosMoves:
; Evolutions
	db 0
; Learnset SV
	db 6, SWIFT
	db 9, EMBER
	db 12, SILVER_WIND
	db 16, FIRE_SPIN
	db 21, MYSTICAL_FIRE
	db 24, WING_ATTACK
	db 29, SMOKESCREEN
	db 33, ANCIENTPOWER
	; db 37, FIERY_WRATH
	db 40, AIR_SLASH
	db 45, AGILITY
	db 50, FLAMETHROWER
	db 55, ROOST
	db 60, SKY_ATTACK
	db 65, FIRE_BLAST
	db 0

ArticunoEvosMoves:
; Evolutions
	db 0
; Learnset SV
	db 6, SWIFT
	db 9, REFLECT
	db 12, SILVER_WIND
	db 15, AURORA_BEAM
	db 24, WING_ATTACK
	db 29, MIST
	db 33, ANCIENTPOWER
	; db 37, FROZEN_GLARE
	db 40, AIR_SLASH
	db 45, AGILITY
	db 50, ICE_BEAM
	db 55, ROOST
	db 60, HAZE
	db 65, BLIZZARD
	db 0

ZapdosEvosMoves:
; Evolutions
	db 0
; Learnset SV
	db 6, SWIFT
	db 9, THUNDERSHOCK
	db 12, SILVER_WIND
	db 16, THUNDER_WAVE
	db 19, SHOCK_WAVE
	db 24, WING_ATTACK
	db 29, LIGHT_SCREEN
	db 33, ANCIENTPOWER
	; db 37, THUNDER_KICK
	db 40, AIR_SLASH
	db 45, AGILITY
	db 50, THUNDERBOLT
	db 55, ROOST
	db 60, LIGHT_SCREEN
	db 65, THUNDER
	db 0

DittoEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MeowthEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 28, PERSIAN
	db 0
; Learnset
	db 8, POUNCE
	db 10, BITE
	db 15, METAL_CLAW
	db 17, SCREECH
	db 22, FURY_SWIPES
	db 32, SLASH
	db 36, CRUNCH
	db 48, PLAY_ROUGH
	db 54, NASTY_PLOT
	db 0

KrabbyEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 28, KINGLER
	db 0
; Learnset SWSH
	db 4, HARDEN
	db 8, METAL_CLAW
	db 12, VICEGRIP
	db 20, BUBBLEBEAM
	db 24, STOMP
	db 29, LUNGE
	db 36, SLAM
	db 40, SWORDS_DANCE
	db 44, CRABHAMMER
	db 0

MareepEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 15, FLAAFFY
	db 0
; Learnset
	db 6, THUNDERSHOCK
	db 10, THUNDER_WAVE
	db 15, CALM_MIND
	db 16, CONFUSE_RAY
	db 19, SHOCK_WAVE
	db 28, AMNESIA
	db 32, POWER_GEM
	db 36, THUNDERBOLT
	db 40, LIGHT_SCREEN
	db 42, THUNDER
	db 0

FlaaffyEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 30, AMPHAROS
	db 0
; Learnset
	db 6, THUNDERSHOCK
	db 10, THUNDER_WAVE
	db 15, CALM_MIND
	db 17, CONFUSE_RAY
	db 20, SHOCK_WAVE
	db 28, AMNESIA
	db 32, POWER_GEM
	db 36, THUNDERBOLT
	db 40, LIGHT_SCREEN
	db 42, THUNDER
	db 0

AmpharosEvosMoves:
; Evolutions
	db 0
; Learnset SV
	db 6, THUNDERSHOCK
	db 10, THUNDER_WAVE
	db 15, CALM_MIND
	db 17, CONFUSE_RAY
	db 20, SHOCK_WAVE
	db 28, AMNESIA
	db 32, POWER_GEM
	db 36, THUNDERBOLT
	db 40, LIGHT_SCREEN
	db 42, THUNDER
	db 50, DRAGON_PULSE
	db EVOLUTION_MOVE, THUNDERPUNCH
	db 0

VulpixEvosMoves:
; Evolutions
	db EVOLVE_ITEM, FIRE_STONE, 1, NINETALES
	db 0
; Learnset
	db 16, QUICK_ATTACK
	db 20, CONFUSE_RAY
	db 28, EXTRASENSORY
	db 32, FLAMETHROWER
	db 40, FIRE_BLAST
	db 0

NinetalesEvosMoves:
; Evolutions
	db 0
; Learnset
	db 16, QUICK_ATTACK
	db 20, CONFUSE_RAY
	db 32, EXTRASENSORY
	db 36, FLAMETHROWER
	db 44, FIRE_BLAST
	db EVOLUTION_MOVE, MYSTICAL_FIRE
	db 0

PikachuEvosMoves:
; Evolutions
	db EVOLVE_ITEM, THUNDER_STONE, 1, RAICHU
	db 0
; Learnset
	db 9, DOUBLE_KICK
	db 12, DOUBLE_TEAM
	db 15, THUNDER_WAVE
	db 18, LIGHT_SCREEN
	db 21, SHOCK_WAVE
	db 24, SLAM
	db 27, AGILITY
	db 32, THUNDERBOLT
	db 43, THUNDER
	db 0

RaichuEvosMoves:
; Evolutions
	db 0
; Learnset
	db 9, DOUBLE_KICK
	db 12, DOUBLE_TEAM
	db 15, THUNDER_WAVE
	db 18, LIGHT_SCREEN
	db 21, SHOCK_WAVE
	db 24, SLAM
	db 27, AGILITY
	db 32, THUNDERBOLT
	db 43, THUNDER
	db EVOLUTION_MOVE, THUNDERPUNCH
	db 0

TyruntEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 39, TYRANTRUM
	db 0
; Learnset ZA/SV
	db 4, ROAR
	db 8, ROCK_TOMB
	db 12, BULK_UP
	db 16, BITE
	db 24, STOMP
	db 28, ROCK_SLIDE
	db 32, CRUNCH
	db 36, DRAGON_CLAW
	db 44, EARTHQUAKE
	db 0

TyrantrumEvosMoves:
; Evolutions
	db 0
; Learnset ZA/SV
	db 4, ROAR
	db 8, ROCK_TOMB
	db 12, BULK_UP
	db 16, BITE
	db 24, STOMP
	db 28, ROCK_SLIDE
	db 32, CRUNCH
	db 36, DRAGON_CLAW
	db 44, EARTHQUAKE
	db 52, OUTRAGE
	db 58, IRON_HEAD
	db 0

DratiniEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 30, DRAGONAIR
	db 0
; Learnset
	db 10, THUNDER_WAVE
	db 15, DRAGONBREATH
	db 20, AGILITY
	db 30, SLAM
	db 40, DRAGON_RAGE
	db 50, DRAGON_DANCE
	db 55, OUTRAGE
	db 60, HYPER_BEAM
	db 0

DragonairEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 55, DRAGONITE
	db 0
; Learnset
	db 10, THUNDER_WAVE
	db 15, DRAGONBREATH
	db 20, AGILITY
	db 35, SLAM
	db 45, DRAGON_RAGE
	db 50, DRAGON_DANCE
	db 56, OUTRAGE
	db 60, HYPER_BEAM
	db 0

KabutoEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 40, KABUTOPS
	db 0
; Learnset BDSP
	db 10, SAND_ATTACK
	db 15, METAL_CLAW
	db 20, LEER
	db 25, ROLLOUT
	db 30, ANCIENTPOWER
	db 35, RAZOR_SHELL
	db 41, FURY_SWIPES
	db 45, LEECH_LIFE
	db 50, WATERFALL
	db 55, SCREECH
	db 60, MIGHTY_CLEAVE
	db 0

KabutopsEvosMoves:
; Evolutions
	db 0
; Learnset BDSP
	db 10, SAND_ATTACK
	db 15, METAL_CLAW
	db 20, LEER
	db 25, ROLLOUT
	db 30, ANCIENTPOWER
	db 35, RAZOR_SHELL
	db 41, FURY_SWIPES
	db 45, LEECH_LIFE
	db 50, WATERFALL
	db 55, SCREECH
	db 60, MIGHTY_CLEAVE
	db EVOLUTION_MOVE, SLASH
	db 0

HorseaEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 32, SEADRA
	db 0
; Learnset
	db 15, SMOKESCREEN
	db 20, DRAGONBREATH
	db 25, BUBBLEBEAM
	db 28, AURORA_BEAM
	db 30, AGILITY
	db 45, HYDRO_PUMP
	db 50, DRAGON_DANCE
	db 0

SeadraEvosMoves:
; Evolutions
	db EVOLVE_ITEM, WATER_STONE, 1, KINGDRA
	db 0
; Learnset
	; db 19, SMOKESCREEN
	db 20, DRAGONBREATH
	db 25, BUBBLEBEAM
	db 28, AURORA_BEAM
	db 30, AGILITY
	db 45, HYDRO_PUMP
	db 58, DRAGON_DANCE
	db 0

ZoruaEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 30, ZOROARK
	db 0
; Learnset SV
	db 7, METAL_CLAW
	db 12, OMINOUS_WIND
	db 16, POUNCE
	db 20, FURY_SWIPES
	db 24, AGILITY
	db 33, MYSTICAL_FIRE
	db 37, MOONLIGHT
	db 40, SHADOW_BALL
	db 44, NASTY_PLOT
	db 0

ZoroarkEvosMoves:
; Evolutions
	db 0
; Learnset
	db 9, METAL_CLAW
	db 15, OMINOUS_WIND
	db 18, POUNCE
	db 22, FURY_SWIPES
	db 26, AGILITY
	db 35, MYSTICAL_FIRE
	db 39, MOONLIGHT
	db 42, SHADOW_BALL
	db 52, NASTY_PLOT
	db 60, SWORDS_DANCE
	db EVOLUTION_MOVE, SLASH
	db 0

MissingNo5FEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

SandshrewEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 22, SANDSLASH
	db 0
; Learnset
	db 3, POISON_FANG
	db 6, SAND_ATTACK
	db 9, BULLDOZE
	db 15, RAPID_SPIN
	db 18, METAL_CLAW
	db 24, FURY_SWIPES
	db 27, AGILITY
	db 30, SLASH
	db 33, DIG
	db 36, ROLLOUT
	db 39, SWORDS_DANCE
	db 45, EARTHQUAKE
	db 0

SandslashEvosMoves:
; Evolutions
	db 0
; Learnset
	db 3, POISON_FANG
	db 6, SAND_ATTACK
	db 9, BULLDOZE
	db 15, RAPID_SPIN
	db 18, METAL_CLAW
	db 24, FURY_SWIPES
	db 27, AGILITY
	db 30, SLASH
	db 33, DIG
	db 36, ROLLOUT
	db 39, SWORDS_DANCE
	db 45, EARTHQUAKE
	db 0

OmanyteEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 40, OMASTAR
	db 0
; Learnset BDSP
	db 10, SAND_ATTACK
	db 15, WATER_GUN
	db 20, LEER
	db 25, ROLLOUT
	db 30, ANCIENTPOWER
	db 35, RAZOR_SHELL
	db 41, SPIKE_CANNON
	db 46, ROCK_SLIDE
	;db 50, 
	db 60, HYDRO_PUMP
	db 0

OmastarEvosMoves:
; Evolutions
	db 0
; Learnset
	db 10, SAND_ATTACK
	db 15, WATER_GUN
	db 20, LEER
	db 25, ROLLOUT
	db 30, ANCIENTPOWER
	db 35, RAZOR_SHELL
	db 41, SPIKE_CANNON
	db 46, ROCK_SLIDE
	;db 50, 
	db 60, HYDRO_PUMP
	db EVOLUTION_MOVE, CRUNCH
	db 0

JigglypuffEvosMoves:
; Evolutions
	db EVOLVE_ITEM, MOON_STONE, 1, WIGGLYTUFF
	db 0
; Learnset
	db 10, DOUBLESLAP
	db 12, DRAIN_KISS
	db 14, DISABLE
	db 16, CONFUSION
	db 19, BODY_SLAM
	db 24, ROLLOUT
	db 28, MIMIC
	db 36, PSYCHIC_M
	db 40, REST
	db 44, DOUBLE_EDGE
	db 53, MOONBLAST
	db 0

WigglytuffEvosMoves:
; Evolutions
	db 0
; Learnset
	db 10, DOUBLESLAP
	db 12, DRAIN_KISS
	db 14, DISABLE
	db 16, CONFUSION
	db 19, BODY_SLAM
	db 24, ROLLOUT
	db 28, MIMIC
	db 36, PSYCHIC_M
	db 40, REST
	db 44, DOUBLE_EDGE
	db 53, MOONBLAST
	db 0

EeveeEvosMoves:
; Evolutions
	db EVOLVE_ITEM, FIRE_STONE, 1, FLAREON
	db EVOLVE_ITEM, THUNDER_STONE, 1, JOLTEON
	db EVOLVE_ITEM, WATER_STONE, 1, VAPOREON
	db 0
; Learnset
	db 27, QUICK_ATTACK
	db 31, TAIL_WHIP
	db 37, BITE
	db 45, BODY_SLAM
	db 0

FlareonEvosMoves:
; Evolutions
	db 0
; Learnset SV
	db 15, DRAIN_KISS
	db 20, SMOG
	db 25, BITE
	db 30, FIRE_FANG
	db 35, LOW_SWEEP
	db 40, DOUBLE_EDGE
	db 50, HEAT_CRASH
	db EVOLUTION_MOVE, FLAMETHROWER
	db 0

JolteonEvosMoves:
; Evolutions
	db 0
; Learnset SV
	db 15, DRAIN_KISS
	db 20, THUNDER_WAVE
	db 25, DOUBLE_KICK
	db 30, THUNDERFANG
	db 35, PIN_MISSILE
	db 45, AGILITY
	db 50, THUNDER
	db EVOLUTION_MOVE, THUNDERBOLT
	db 0

VaporeonEvosMoves:
; Evolutions
	db 0
; Learnset SV
	db 10, QUICK_ATTACK
	db 15, BITE
	db 20, HAZE
	db 25, BUBBLEBEAM
	db 30, AURORA_BEAM
	db 35, MIST
	db 40, DOUBLE_EDGE
	db 45, ACID_ARMOR
	db 50, HYDRO_PUMP
	db EVOLUTION_MOVE, WATERFALL
	db 0

MachopEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 28, MACHOKE
	db 0
; Learnset ;From ZA
;;;	db 16, BULLET_PUNCH
	db 18, SUCKER_PUNCH
	db 25, BRICK_BREAK
	db 30, BULLDOZE
	db 36, SEISMIC_TOSS
	db 44, DOUBLE_EDGE
	db 54, CLOSE_COMBAT
	db 0

ZubatEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 22, GOLBAT
	db 0
; Learnset
	db 12, WING_ATTACK
	db 15, QUICK_ATTACK
	db 18, SILVER_WIND
	db 22, HYPNOSIS
	db 26, HAZE
	db 30, CONFUSE_RAY
	db 34, POISON_FANG
	db 50, LEECH_LIFE
	db 0

EkansEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 22, ARBOK
	db 0
; Learnset from gen9
	db 4, POISON_FANG
	db 9, BITE
	db 12, GLARE
	db 17, SCREECH
	db 20, ACID
	db 27, BELCH
	db 33, SLUDGE_BOMB
	db 41, HAZE
	db 0

ParasEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 24, PARASECT
	db 0
; Learnset
	db 6, POISONPOWDER
	db 13, STUN_SPORE
	db 17, SPORE
	db 20, LEECH_LIFE
	db 22, SLASH
	db 33, GIGA_DRAIN
	db 38, GROWTH
	db 43, X_SCISSOR
	db 0

PoliwhirlEvosMoves:
; Evolutions
	db EVOLVE_ITEM, WATER_STONE, 1, POLIWRATH
	db 0
; Learnset
	db 16, HYPNOSIS
	db 19, WATER_GUN
	db 26, DOUBLESLAP
	db 33, BODY_SLAM
	db 41, AMNESIA
	db 49, HYDRO_PUMP
	db 0

PoliwrathEvosMoves:
; Evolutions
	db 0
; Learnset
	db 16, HYPNOSIS
	db 19, WATER_GUN
	db 0

WeedleEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 7, KAKUNA
	db 0
; Learnset
	db 4, POUNCE
	db 0

KakunaEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 10, BEEDRILL
	db 0
; Learnset
	db 9, ELECTROWEB
	db EVOLUTION_MOVE, HARDEN
	db 0

BeedrillEvosMoves:
; Evolutions
	db 0
; Learnset
	db 10, TWINEEDLE
	db 14, FOCUS_ENERGY
	db 17, FURY_ATTACK
	db 20, PIN_MISSILE
	db 23, SLUDGE
	db 30, X_SCISSOR
	db 38, POISON_JAB
	db 43, AGILITY
	db 0

KingdraEvosMoves:
; Evolutions
	db 0
; Learnset
	; db 19, SMOKESCREEN
	db 20, DRAGONBREATH
	db 25, BUBBLEBEAM
	db 28, AURORA_BEAM
	db 30, AGILITY
	db 45, HYDRO_PUMP
	db 28, DRAGON_DANCE
	db 0

DodrioEvosMoves:
; Evolutions
	db 0
; Learnset
	db 12, FURY_ATTACK
	db 15, WING_ATTACK
	db 19, DOUBLE_KICK
;	db 23, 
	db 26, AGILITY
;	db 30,
	db 34, SWORDS_DANCE
	db 38, DRILL_PECK
	db 43, OUTRAGE
	db 50, THRASH
	db EVOLUTION_MOVE, TRI_ATTACK
	db 0

PrimeapeEvosMoves:
; Evolutions
;	db EVOLVE_MOVE, PHANTOMFORCE, 1, ANNIHILAPE
	db EVOLVE_ITEM, DUSK_STONE, 1, ANNIHILAPE
	db 0
; Learnset
	db 6, KARATE_CHOP
	db 10, ROCK_TOMB
	db 16, LOW_SWEEP
	db 18, SUCKER_PUNCH
	db 22, BULLDOZE
	db 28, HEADBUTT
	db 35, PHANTOMFORCE
	db 40, SCREECH
	db 44, CLOSE_COMBAT
	db 50, OUTRAGE
	db 0

DugtrioEvosMoves:
; Evolutions
	db 0
; Learnset
	db 9, BULLDOZE
	db 12, SAND_TOMB
	db 16, METAL_CLAW
	db 20, SUCKER_PUNCH
	db 24, SLASH
	db 29, IRON_HEAD
	db 32, DIG
	db 38, EARTH_POWER
	db 44, EARTHQUAKE
	db EVOLUTION_MOVE, TRI_ATTACK
	db 0

VenomothEvosMoves:
; Evolutions
	db 0
; Learnset
	db 13, POISONPOWDER
	db 17, PSYBEAM
	db 23, STUN_SPORE
	db 29, SLEEP_POWDER
	db 37, LEECH_LIFE
	db 41, ZEN_HEADBUTT
	db 47, POISON_FANG
	db 55, PSYCHIC_M
	db EVOLUTION_MOVE, AIR_SLASH
	db 0

DewgongEvosMoves:
; Evolutions
	db 0
; Learnset
	db 30, HEADBUTT
	db 35, AURORA_BEAM
	db 44, REST
	db 50, BODY_SLAM
	db 56, ICE_BEAM
	db 0

AmauraEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 39, AURORUS
	db 0
; Learnset ZA
	db 10, ANCIENTPOWER
	db 12, AURORA_BEAM
	db 16, STOMP
	db 20, MIST
	db 24, ROCK_TOMB
	db 28, THUNDER_WAVE
	db 36, ICE_BEAM
	db 40, ROCK_SLIDE
	db 44, LIGHT_SCREEN
	db 52, BLIZZARD
	db 56, HYPER_BEAM
	db 0

AurorusEvosMoves:
; Evolutions
	db 0
; Learnset ZA
	db 10, ANCIENTPOWER
	db 12, AURORA_BEAM
	db 16, STOMP
	db 20, MIST
	db 24, ROCK_TOMB
	db 28, THUNDER_WAVE
	db 36, ICE_BEAM
	db 40, ROCK_SLIDE
	db 44, LIGHT_SCREEN
	db 52, BLIZZARD
	db 56, HYPER_BEAM
	db 0

CaterpieEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 7, METAPOD
	db 0
; Learnset
	db 4, POUNCE
	db 0

MetapodEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 10, BUTTERFREE
	db 0
; Learnset
	db 9, ELECTROWEB
	db EVOLUTION_MOVE, HARDEN
	db 0

ButterfreeEvosMoves:
; Evolutions
	db 0
; Learnset ;from gen 6
	db 10, CONFUSION
	db 13, POISONPOWDER
	db 16, SLEEP_POWDER
	db 19, STUN_SPORE
	db 22, SUPERSONIC
	db 24, PSYBEAM
	db 28, SILVER_WIND
	db 36, SIGNAL_BEAM
	db EVOLUTION_MOVE, GUST
	db 0

MachampEvosMoves:
; Evolutions
	db 0
; Learnset
;;;	db 16, BULLET_PUNCH
	db 18, SUCKER_PUNCH
	db 25, BRICK_BREAK
	db 30, BULLDOZE
	db 36, SEISMIC_TOSS
	db 44, DOUBLE_EDGE
	db 54, CLOSE_COMBAT
	db 0

SteelixEvosMoves:
; Evolutions
	db 0
; Learnset ;From ZA and PLA Mix
	db 11, BULLDOZE
	db 22, HEADBUTT
	db 24, SCREECH
	db 44, DIG
	db 48, IRON_HEAD
	db 52, ROCK_SLIDE
	db 0

GolduckEvosMoves:
; Evolutions
	db 0
; Learnset
	db 9, FURY_SWIPES
	db 12, BUBBLEBEAM
	db 15, DISABLE
	db 18, ZEN_HEADBUTT
	db 21, SCREECH
	db 36, AMNESIA
	db 40, HYDRO_PUMP
	db 0

HypnoEvosMoves:
; Evolutions
	db 0
; Learnset
	db 9, CONFUSION
	db 13, HEADBUTT
	db 17, POISON_GAS
	db 21, PSYBEAM
	db 25, AMNESIA
	db 32, ZEN_HEADBUTT
	db 37, ANCIENTPOWER
	db 42, PSYCHIC_M
	db 47, NASTY_PLOT
	db 0

GolbatEvosMoves:
; Evolutions
	db EVOLVE_ITEM, DUSK_STONE, 1, CROBAT
	db 0
; Learnset
	db 12, WING_ATTACK
	db 15, QUICK_ATTACK
	db 18, SILVER_WIND
	db 22, HYPNOSIS
	db 26, HAZE
	db 30, CONFUSE_RAY
	db 34, POISON_FANG
	db 50, LEECH_LIFE
	db EVOLUTION_MOVE, CRUNCH
	db 0

MewtwoEvosMoves:
; Evolutions
	db 0
; Learnset ;from gen9
	db 6, CONFUSION
	db 9, DISABLE
	db 15, SWIFT
	db 20, ANCIENTPOWER
	db 29, PSYBEAM
	db 32, AMNESIA
	db 40, AURA_SPHERE
	db 48, PSYCHIC_M
	db 56, BARRIER
	db 64, RECOVER
	db 80, MIST
	db 0

SnorlaxEvosMoves:
; Evolutions
	db 0
; Learnset ;from PLA
	db 1, ROLLOUT
	db 5, TACKLE
	db 9, REST
	db 15, BULLDOZE
	db 21, BODY_SLAM
	db 29, ZEN_HEADBUTT
	db 32, BELCH
	db 35, CRUNCH
	db 46, DOUBLE_EDGE
	db 57, HYPER_BEAM
	db 0

MagikarpEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 20, GYARADOS
	db 0
; Learnset
	db 15, WATER_GUN
	db 0

RioluEvosMoves:
; Evolutions
	db EVOLVE_ITEM, DAWN_STONE, 1, LUCARIO
	db 0
; Learnset ZA
	db 8, METAL_CLAW
	db 16, MEDITATE
	db 20, LOW_SWEEP
	db 24, SCREECH
	db 25, BULLDOZE
	db 28, DOUBLE_TEAM
	db 35, SWORDS_DANCE
	db 0

LucarioEvosMoves:
; Evolutions
	db 0
; Learnset ZA
	db 8, METAL_CLAW
	db 16, MEDITATE
	db 20, LOW_SWEEP
	db 24, SCREECH
	db 25, BULLDOZE
	db 28, DOUBLE_TEAM
	db 32, AURA_SPHERE
	db 35, SWORDS_DANCE
	db 38, DRAGON_PULSE
	db 45, EXTREMESPEED
	db 54, CLOSE_COMBAT
	db 0

MukEvosMoves:
; Evolutions
	db 0
; Learnset
	db 4, HARDEN
	db 7, BITE
;;;	db 9, MUD_SLAP
	db 12, DISABLE
	db 15, SLUDGE
;;;	db 18, MUD_SHOT
	db 21, MINIMIZE
	db 26, TOXIC
	db 29, BELCH
	db 32, CRUNCH
	db 37, SCREECH
	db 43, ACID_ARMOR
	db 0

SkarmoryEvosMoves:
; Evolutions
	db 0
; Learnset ZA
	db 12, METAL_CLAW
	db 16, AGILITY
	db 20, WING_ATTACK
	db 24, SLASH
	db 28, STEEL_WING
	db 34, SWORDS_DANCE
	db 38, DRILL_PECK
	db 42, ROOST
	db 46, IRON_HEAD
	db 50, SCREECH
	db 56, SKY_ATTACK
	db 0

KinglerEvosMoves:
; Evolutions
	db 0
; Learnset
	db 4, HARDEN
	db 8, METAL_CLAW
	db 12, VICEGRIP
	db 20, BUBBLEBEAM
	db 24, STOMP
	db 29, LUNGE
	db 36, SLAM
	db 40, SWORDS_DANCE
	db 44, CRABHAMMER
	db 0

CloysterEvosMoves:
; Evolutions
	db 0
; Learnset
	db 5, RAZOR_SHELL
	db EVOLUTION_MOVE, SPIKE_CANNON
	db 0

SirfetchdEvosMoves:
; Evolutions
	db 0
; Learnset ZA
	db 10, KARATE_CHOP
	db 12, STEEL_WING
	db 16, AERIAL_ACE
	db 20, QUICK_ATTACK
	db 24, SUCKER_PUNCH
	db 27, FOCUS_ENERGY
	db 30, SLASH
	db 34, SWORDS_DANCE
	db 36, LEAF_BLADE
	db 40, BRICK_BREAK
	db 47, AGILITY
	db 60, CLOSE_COMBAT
	db 0

ElectrodeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 14, SWIFT
	db 19, SHOCK_WAVE
	db 24, SCREECH
	db 28, ROLLOUT
	db 31, THUNDERBOLT
	db 45, EXPLOSION
	db 0

ClefableEvosMoves:
; Evolutions
	db 0
; Learnset ZA
	db 8, DOUBLESLAP
	db 13, SING
	db 16, DRAIN_KISS
	db 20, MAGICAL_LEAF
	db 25, BUBBLEBEAM
	db 27, LIGHT_SCREEN
	db 31, AMNESIA
	db 35, MINIMIZE
	db 40, MYSTICAL_FIRE
	db 48, MOONBLAST
	db EVOLUTION_MOVE, METRONOME
	db 0

WeezingEvosMoves:
; Evolutions
	db 0
; Learnset
	db 15, SLUDGE
	db 21, MINIMIZE
	db 26, TOXIC
	db 29, BELCH
	db 37, SMOKESCREEN
	db 40, SLUDGE_BOMB
	db 45, HAZE
	db 48, EXPLOSION
	db 0

PersianEvosMoves:
; Evolutions
	db 0
; Learnset Gen9
	db 8, POUNCE
	db 10, BITE
	db 15, METAL_CLAW
	db 17, SCREECH
	db 22, FURY_SWIPES
	db 28, POWER_GEM
	db 32, SLASH
	db 36, CRUNCH
	db 48, PLAY_ROUGH
	db 54, NASTY_PLOT
	db 0

MarowakEvosMoves:
; Evolutions
	db 0
; Learnset ;from ZA
	db 12, HEADBUTT
	db 24, BULLDOZE
	db 28, SUCKER_PUNCH
	db 30, SHADOW_BONE
	db 32, FOCUS_ENERGY
	db 38, THRASH
	db 40, BONEMERANG
	db 44, SWORDS_DANCE
	db 0

MimikyuEvosMoves:
; Evolutions
	db 0
; Learnset
	db 3, POUNCE
	db 6, OMINOUS_WIND
	db 12, DOUBLE_TEAM
	db 16, CONFUSE_RAY
	db 24, DRAIN_KISS
	db 28, SLASH
	db 34, SHADOW_CLAW
	db 42, LEECH_LIFE
	db 54, PLAY_ROUGH
	db 60, PHANTOMFORCE
	db 0

HaunterEvosMoves:
; Evolutions
	db EVOLVE_TRADE, 1, GENGAR
	db EVOLVE_ITEM, LINK_STONE, 1, GENGAR
	db 0
; Learnset
	db 4, HYPNOSIS
	db 8, CONFUSION
	db 12, OMINOUS_WIND
	db 20, CALM_MIND
	db 24, HAZE
	db 28, MYSTICAL_FIRE
	db 36, DARK_PULSE
	db 40, SHADOW_BALL
	db 50, DREAM_EATER
	db 55, PHANTOMFORCE
	db 0

AbraEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 16, KADABRA
	db 0
; Learnset
	db 2, DISABLE
	db 6, CONFUSION
	db 0

AlakazamEvosMoves:
; Evolutions
	db 0
; Learnset
	db 16, ANCIENTPOWER
	db 20, REFLECT
	db 25, RECOVER
	db 31, TRI_ATTACK
	db 35, PSYCHIC_M
	db 42, AMNESIA
	db 0

PidgeottoEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 36, PIDGEOT
	db 0
; Learnset
	db 5, SAND_ATTACK
	db 9, GUST
	db 13, QUICK_ATTACK
	db 21, WING_ATTACK
	db 25, SILVER_WIND
	db 29, AGILITY
	db 37, ROOST
	db 44, MIRROR_MOVE
	db 0

PidgeotEvosMoves:
; Evolutions
	db 0
; Learnset
	db 5, SAND_ATTACK
	db 9, GUST
	db 13, QUICK_ATTACK
	db 21, WING_ATTACK
	db 25, SILVER_WIND
	db 29, AGILITY
	db 37, ROOST
	db 44, MIRROR_MOVE
	db 0

StarmieEvosMoves:
; Evolutions
	db 0
; Learnset
	db 12, RAPID_SPIN
	db 16, MINIMIZE
	db 20, SWIFT
	db 24, PSYBEAM
	db 28, BUBBLEBEAM
	db 32, LIGHT_SCREEN
	db 36, POWER_GEM
	db 40, PSYCHIC_M
	db 48, RECOVER
	db 56, HYDRO_PUMP
	db 0

BulbasaurEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 16, IVYSAUR
	db 0
; Learnset
	db  6, VINE_WHIP
	db  9, LEECH_SEED
	db 12, POISONPOWDER
	db 16, SLEEP_POWDER
	db 19, MAGICAL_LEAF
	db 25, BODY_SLAM
	db 40, AMNESIA
	db 45, DOUBLE_EDGE
	db 55, ENERGY_BALL
	db 0

VenusaurEvosMoves:
; Evolutions
	db 0
; Learnset
	db  6, VINE_WHIP
	db  9, LEECH_SEED
	db 12, POISONPOWDER
	db 16, SLEEP_POWDER
	db 19, MAGICAL_LEAF
	db 25, BODY_SLAM
	db 40, AMNESIA
	db 45, DOUBLE_EDGE
	db 55, ENERGY_BALL
	db 0

TentacruelEvosMoves:
; Evolutions
	db 0
; Learnset
	db 7, SUPERSONIC
	db 13, WRAP
	db 18, POISON_FANG
	db 22, WATER_GUN
	db 27, CONSTRICT
	db 35, BARRIER
	db 43, SCREECH
	db 50, HYDRO_PUMP
	db 0

RotomEvosMoves:
; Evolutions
	db 0
; Learnset ZA
	db 8, CONFUSE_RAY
	db 12, CALM_MIND
	db 15, SHOCK_WAVE
	db 17, SWIFT
	db 20, THUNDER_WAVE
	db 23, PSYBEAM
	db 25, SCREECH
	db 30, SHADOW_BALL
	db 34, NASTY_PLOT
	db 40, MYSTICAL_FIRE
	db 44, SUBSTITUTE
	db 50, LIGHT_SCREEN
	db 60, THUNDER
	db 0

GoldeenEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 33, SEAKING
	db 0
; Learnset
	db 19, SUPERSONIC
	db 24, HORN_ATTACK
	db 30, FURY_ATTACK
	db 37, WATERFALL
	db 45, PLAY_ROUGH
	db 54, AGILITY
	db 0

SeakingEvosMoves:
; Evolutions
	db 0
; Learnset
	db 19, SUPERSONIC
	db 24, HORN_ATTACK
	db 30, FURY_ATTACK
	db 39, WATERFALL
	db 48, PLAY_ROUGH
	db 54, AGILITY
	db 0

RaltsEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 20, KIRLIA
	db 0
; Learnset
	db 6, CONFUSION
	db 9, HYPNOSIS
	db 15, TELEPORT
	db 18, DRAIN_KISS
	db 20, MAGICAL_LEAF
	db 24, CONFUSE_RAY
	db 28, PSYBEAM
	db 30, DOUBLE_TEAM
	db 35, AMNESIA
	db 38, PSYCHIC_M
	db 44, MYSTICAL_FIRE
	db 0

KirliaEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 30, GARDEVOIR
	db EVOLVE_ITEM, DAWN_STONE, 1, GALLADE
	db 0
; Learnset
	db 6, CONFUSION
	db 9, HYPNOSIS
	db 15, TELEPORT
	db 18, DRAIN_KISS
	db 20, MAGICAL_LEAF
	db 24, CONFUSE_RAY
	db 28, PSYBEAM
	db 30, DOUBLE_TEAM
	db 35, AMNESIA
	db 38, PSYCHIC_M
	db 44, MYSTICAL_FIRE
	db 0

GardevoirEvosMoves:
; Evolutions
	db 0
; Learnset
	db 6, CONFUSION
	db 9, HYPNOSIS
	db 15, TELEPORT
	db 18, DRAIN_KISS
	db 20, MAGICAL_LEAF
	db 24, CONFUSE_RAY
	db 28, PSYBEAM
	db 30, DOUBLE_TEAM
	db 35, AMNESIA
	db 38, PSYCHIC_M
	db 44, MYSTICAL_FIRE
	db 49, MOONBLAST
	db EVOLUTION_MOVE, HYPER_VOICE
	db 0

GalladeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 6, CONFUSION
	db 9, HYPNOSIS
	db 15, TELEPORT
	db 18, AERIAL_ACE
	db 28, BARRIER
	db 30, DOUBLE_TEAM
	db 35, SWORDS_DANCE
	db 42, PSYCHO_CUT
	db 50, LEAF_BLADE
	db 58, SACRED_SWORD
	db EVOLUTION_MOVE, SLASH
	db 0

PonytaEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 40, RAPIDASH
	db 0
; Learnset
	db 11, DOUBLE_KICK
	db 17, STOMP
	db 21, FLAME_WHEEL
	db 30, BOUNCE
	db 34, FLAMETHROWER
	db 37, AGILITY
	db 44, FIRE_BLAST
	db 49, HEAT_CRASH
	db 0

RapidashEvosMoves:
; Evolutions
	db 0
; Learnset
	db 11, DOUBLE_KICK
	db 17, STOMP
	db 21, FLAME_WHEEL
	db 30, BOUNCE
	db 34, FLAMETHROWER
	db 37, AGILITY
	db 40, HORN_ATTACK
	db 44, FIRE_BLAST
	db 49, HEAT_CRASH
	db EVOLUTION_MOVE, FURY_ATTACK
	db 0

RattataEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 20, RATICATE
	db 0
; Learnset
	db 4, QUICK_ATTACK
	db 10, BITE
	db 16, HYPER_FANG
	db 23, FOCUS_ENERGY
	db 28, SUPER_FANG
	db 31, BODY_SLAM
	db 0

RaticateEvosMoves:
; Evolutions
	db 0
; Learnset
	db 4, QUICK_ATTACK
	db 10, BITE
	db 16, HYPER_FANG
	db 23, FOCUS_ENERGY
	db 28, SUPER_FANG
	db 31, BODY_SLAM
	db 0

NidorinoEvosMoves:
; Evolutions
	db EVOLVE_ITEM, MOON_STONE, 1, NIDOKING
	db 0
; Learnset Gen8
	db 3, FOCUS_ENERGY
	db 6, POISON_FANG
	db 9, DOUBLE_KICK
	db 12, HORN_ATTACK
	db 21, FURY_ATTACK
	db 28, SUCKER_PUNCH
	db 30, POISON_JAB
	db 35, PLAY_ROUGH
	db 40, EARTH_POWER
	db 0

NidorinaEvosMoves:
; Evolutions
	db EVOLVE_ITEM, MOON_STONE, 1, NIDOQUEEN
	db 0
; Learnset
	db 3, TAIL_WHIP
	db 6, POISON_FANG
	db 9, DOUBLE_KICK
	db 13, BITE
	db 21, FURY_SWIPES
	db 24, CRUNCH
	db 27, SUPER_FANG
	db 35, PLAY_ROUGH
	db 40, EARTH_POWER
	db 0

GeodudeEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, GRAVELER
	db 0
; Learnset ;From BD/SP
	db 1, DEFENSE_CURL
	db 10, ROCK_TOMB
	db 22, BULLDOZE
	db 24, BODY_SLAM
	db 28, ROLLOUT
	db 34, EARTHQUAKE
	db 36, EXPLOSION
	db 42, ROCK_SLIDE
	db 0

PorygonEvosMoves:
; Evolutions
	db 0
; Learnset
	db 10, THUNDER_WAVE
	db 15, THUNDERSHOCK
	db 20, PSYBEAM
	db 30, AGILITY
	db 35, RECOVER
	db 40, THUNDERBOLT
	db 45, TRI_ATTACK
	db 50, THUNDER
	db 60, HYPER_BEAM
	db 0

AerodactylEvosMoves:
; Evolutions
	db 0
; Learnset
	db 9, BITE
	db 16, AGILITY
	db 20, ANCIENTPOWER
	db 24, WING_ATTACK
	db 29, DRAGONBREATH
	db 33, SUPERSONIC
	db 38, CRUNCH
	db 45, BODY_SLAM
	db 54, HYPER_BEAM
	db 0

MagnezoneEvosMoves:
; Evolutions
	db 0
; Learnset
	db 07, THUNDERSHOCK
	db 12, THUNDER_WAVE
	db 16, SONICBOOM
	db 20, SHOCK_WAVE
	db 24, SCREECH
	db 32, THUNDERBOLT
	db 36, FLASH_CANNON
	db 40, LIGHT_SCREEN
	db 44, THUNDER
	db 0

MagnemiteEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 30, MAGNETON
	db 0
; Learnset
	db 07, THUNDERSHOCK
	db 12, THUNDER_WAVE
	db 16, SONICBOOM
	db 20, SHOCK_WAVE
	db 24, SCREECH
	db 32, THUNDERBOLT
	db 36, FLASH_CANNON
	db 44, LIGHT_SCREEN
	db 52, THUNDER
	db 0

GligarEvosMoves:
; Evolutions
	db EVOLVE_ITEM, RAZOR_FANG, 1, GLISCOR
	db 0
; Learnset SV
	db 7, HARDEN
	db 10, BITE
	db 13, QUICK_ATTACK
	db 16, BULLDOZE
	db 19, POISON_FANG
	db 22, WING_ATTACK
	db 27, SLASH
	db 30, LEECH_LIFE
	db 35, SCREECH
	db 40, X_SCISSOR
	db 45, CRABHAMMER
	db 50, SWORDS_DANCE
	db 0

GliscorEvosMoves:
; Evolutions
	db 0
; Learnset
	db 7, HARDEN
	db 10, BITE
	db 13, QUICK_ATTACK
	db 16, BULLDOZE
	db 19, POISON_FANG
	db 22, WING_ATTACK
	db 27, SLASH
	db 30, LEECH_LIFE
	db 35, SCREECH
	db 40, X_SCISSOR
	db 45, CRABHAMMER
	db 50, SWORDS_DANCE
	db 0

CharmanderEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 16, CHARMELEON
	db 0
; Learnset
	db  6, EMBER
	db  8, SMOKESCREEN
	db 12, METAL_CLAW
	db 24, FIRE_FANG
	db 30, SLASH
	db 34, FLAMETHROWER
	db 46, FIRE_BLAST
	db 0

SquirtleEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 16, WARTORTLE
	db 0
; Learnset
	db  6, WATER_GUN
	db  9, WITHDRAW
	db 12, BITE
	db 16, RAPID_SPIN
	db 20, AURORA_BEAM
	db 25, BUBBLEBEAM
	db 31, HEADBUTT
	db 42, HYDRO_PUMP
	db 0

CharmeleonEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 36, CHARIZARD
	db 0
; Learnset
	db  6, EMBER
	db  8, SMOKESCREEN
	db 12, METAL_CLAW
	db 24, FIRE_FANG
	db 30, SLASH
	db 34, FLAMETHROWER
	db 46, FIRE_BLAST
	db 0

WartortleEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 36, BLASTOISE
	db 0
; Learnset
	db  6, WATER_GUN
	db  9, WITHDRAW
	db 12, BITE
	db 16, RAPID_SPIN
	db 22, AURORA_BEAM
	db 27, BUBBLEBEAM
	db 33, HEADBUTT
	db 44, HYDRO_PUMP
	db 0

CharizardEvosMoves:
; Evolutions
	db 0
; Learnset
	db  6, EMBER
	db  8, SMOKESCREEN
	db 12, METAL_CLAW
	db 24, FIRE_FANG
	db 30, SLASH
	db 34, FLAMETHROWER
	db 56, FIRE_BLAST
	db EVOLUTION_MOVE, WING_ATTACK
	db 0

LatiosEvosMoves:
; Evolutions
	db 0
; Learnset ZA
	db 6, SWIFT
	db 10, RECOVER
	db 15, CONFUSION
	db 20, PSYBEAM
	db 25, DRAGONBREATH
	db 30, TELEPORT
	db 35, BUBBLEBEAM
	db 40, ZEN_HEADBUTT
	db 45, DRAGON_PULSE
	db 50, AURA_SPHERE
	db 55, MYSTICAL_FIRE
	db 60, PSYCHIC_M
	db 65, AIR_SLASH
	db 0

FossilKabutopsEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

FossilAerodactylEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MonGhostEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

OddishEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 21, GLOOM
	db 0
; Learnset SUN/MOON
	db 9, ACID
	db 13, POISONPOWDER
	db 14, STUN_SPORE
	db 15, SLEEP_POWDER
	db 19, MAGICAL_LEAF
	db 27, MOONLIGHT
	db 31, GIGA_DRAIN
	db 35, TOXIC
	db 43, MOONBLAST
	db 51, ENERGY_BALL
	db 0

GloomEvosMoves:
; Evolutions
	db EVOLVE_ITEM, LEAF_STONE, 1, VILEPLUME
	db 0
; Learnset
	db 14, STUN_SPORE
	db 15, SLEEP_POWDER
	db 19, MAGICAL_LEAF
	db 27, MOONLIGHT
	db 31, GIGA_DRAIN
	db 35, TOXIC
	db 43, MOONBLAST
	db 51, ENERGY_BALL
	db 0

VileplumeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 14, STUN_SPORE
	db 15, SLEEP_POWDER
	db 19, MAGICAL_LEAF
	db 27, MOONLIGHT
	db 31, GIGA_DRAIN
	db 35, TOXIC
	db 43, MOONBLAST
	db 51, ENERGY_BALL
	db 0

BellsproutEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 21, WEEPINBELL
	db 0
; Learnset
	db 7, ACID
	db 10, VINE_WHIP
	db 13, SLEEP_POWDER
	db 15, POISONPOWDER
	db 17, STUN_SPORE
	db 19, SLUDGE
	db 23, MAGICAL_LEAF
	db 33, LEECH_LIFE
	db 40, SLUDGE_BOMB
	db 44, LEAF_BLADE
	db 0

WeepinbellEvosMoves:
; Evolutions
	db EVOLVE_ITEM, LEAF_STONE, 1, VICTREEBEL
	db 0
; Learnset
	db 10, VINE_WHIP
	db 13, SLEEP_POWDER
	db 15, POISONPOWDER
	db 17, STUN_SPORE
	db 19, SLUDGE
	db 23, MAGICAL_LEAF
	db 33, LEECH_LIFE
	db 40, SLUDGE_BOMB
	db 44, LEAF_BLADE
	db 0

VictreebelEvosMoves:
; Evolutions
	db 0
; Learnset from gen9
	db 10, VINE_WHIP
	db 13, SLEEP_POWDER
	db 15, POISONPOWDER
	db 17, STUN_SPORE
	db 19, SLUDGE
	db 23, MAGICAL_LEAF
	db 33, LEECH_LIFE
	db 40, SLUDGE_BOMB
	db 44, LEAF_BLADE
	db 0

HoundourEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 24, HOUNDOOM
	db 0
; Learnset
	db 6, EMBER
	db 13, ROAR
	db 16, BITE
	db 21, FURY_SWIPES
	db 24, BODY_SLAM
	db 28, FIRE_FANG
	db 40, NASTY_PLOT
	db 44, FLAMETHROWER
	db 49, CRUNCH
	db 0

HoundoomEvosMoves:
; Evolutions
	db 0
; Learnset ZA
	db 6, EMBER
	db 13, ROAR
	db 16, BITE
	db 21, FURY_SWIPES
	db 24, BODY_SLAM
	db 28, FIRE_FANG
	db 34, DARK_PULSE
	db 40, NASTY_PLOT
	db 44, FLAMETHROWER
	db 49, CRUNCH
	db 55, FIRE_BLAST
	db 0

TreeckoEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 16, GROVYLE
	db 0
; Learnset ZA
	db 3, VINE_WHIP
	db 6, QUICK_ATTACK
	db 9, MEGA_DRAIN
	db 12, LOW_SWEEP
	db 14, LEECH_SEED
	db 21, LEECH_LIFE
	db 27, DOUBLE_TEAM
	db 30, DRAGONBREATH
	db 33, ENERGY_BALL
	db 35, SLASH
	db 40, SCREECH
	db 50, SYNTHESIS
	db 55, X_SCISSOR
	db 0

GrovyleEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 36, SCEPTILE
	db 0
; Learnset ZA
	db 3, VINE_WHIP
	db 6, QUICK_ATTACK
	db 9, MEGA_DRAIN
	db 12, LOW_SWEEP
	db 14, LEECH_SEED
	db 21, LEECH_LIFE
	db 27, DOUBLE_TEAM
	db 30, DRAGONBREATH
	db 33, ENERGY_BALL
	db 35, SLASH
	db 38, LEAF_BLADE
	db 40, SCREECH
	db 44, OUTRAGE
	db 50, SYNTHESIS
	db 55, X_SCISSOR
	db 0

SceptileEvosMoves:
; Evolutions
	db 0
; Learnset ZA
	db 3, VINE_WHIP
	db 6, QUICK_ATTACK
	db 9, MEGA_DRAIN
	db 12, LOW_SWEEP
	db 14, LEECH_SEED
	db 21, LEECH_LIFE
	db 27, DOUBLE_TEAM
	db 30, DRAGONBREATH
	db 33, ENERGY_BALL
	db 35, SLASH
	db 38, LEAF_BLADE
	db 40, SCREECH
	db 44, OUTRAGE
	db 50, SYNTHESIS
	db 55, X_SCISSOR
	db EVOLUTION_MOVE, CRUNCH
	db 0

TorchicEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 16, COMBUSKEN
	db 0
; Learnset ZA
	db 3, EMBER
	db 6, QUICK_ATTACK
	db 9, FLAME_WHEEL
	db 12, LOW_SWEEP
	db 18, AERIAL_ACE
	db 21, SLASH
	db 24, BOUNCE
	db 27, FOCUS_ENERGY
	db 33, FLAMETHROWER
	db 40, BULK_UP
	db 44, HI_JUMP_KICK
	db 50, AGILITY
	db 55, HEAT_CRASH
	db 0

CombuskenEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 36, BLAZIKEN
	db 0
; Learnset ZA
	db 3, EMBER
	db 6, QUICK_ATTACK
	db 9, FLAME_WHEEL
	db 12, LOW_SWEEP
	db 18, AERIAL_ACE
	db 21, SLASH
	db 24, BOUNCE
	db 27, FOCUS_ENERGY
	db 33, FLAMETHROWER
	db 40, BULK_UP
	db 44, HI_JUMP_KICK
	db 50, AGILITY
	db 55, HEAT_CRASH
	db 0

BlazikenEvosMoves:
; Evolutions
	db 0
; Learnset ZA
	db 3, EMBER
	db 6, QUICK_ATTACK
	db 9, FLAME_WHEEL
	db 12, LOW_SWEEP
	db 18, AERIAL_ACE
	db 21, SLASH
	db 24, BOUNCE
	db 27, FOCUS_ENERGY
	db 33, FLAMETHROWER
	db 40, BULK_UP
	db 44, HI_JUMP_KICK
	db 50, AGILITY
	db 55, HEAT_CRASH
	db 58, SKY_ATTACK
	db 0

MudkipEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 16, MARSHTOMP
	db 0
; Learnset ZA
	db 6, WATER_GUN
	db 9, DOUBLE_KICK
	db 11, ROCK_TOMB
	db 14, SAND_TOMB
	db 18, SUPERSONIC
	db 22, BUBBLEBEAM
	db 26, ROCK_SLIDE
	db 28, BULLDOZE
	db 30, AMNESIA
	db 36, WATERFALL
	db 38, SCREECH
	db 40, SLUDGE_BOMB
	db 55, HYDRO_PUMP
	db 0

MarshtompEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 36, SWAMPERT
	db 0
; Learnset ZA
	db 6, WATER_GUN
	db 9, DOUBLE_KICK
	db 11, ROCK_TOMB
	db 14, SAND_TOMB
	db 18, SUPERSONIC
	db 22, BUBBLEBEAM
	db 26, ROCK_SLIDE
	db 28, BULLDOZE
	db 30, AMNESIA
	db 36, WATERFALL
	db 38, SCREECH
	db 40, SLUDGE_BOMB
	db 45, HYDRO_PUMP
	db 50, EARTHQUAKE
	db 0

SwampertEvosMoves:
; Evolutions
	db 0
; Learnset ZA
	db 6, WATER_GUN
	db 9, DOUBLE_KICK
	db 11, ROCK_TOMB
	db 14, SAND_TOMB
	db 18, SUPERSONIC
	db 22, BUBBLEBEAM
	db 26, ROCK_SLIDE
	db 28, BULLDOZE
	db 30, AMNESIA
	db 36, WATERFALL
	db 38, SCREECH
	db 40, SLUDGE_BOMB
	db 45, HYDRO_PUMP
	db 50, EARTHQUAKE
	db 0

BunearyEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 18, LOPUNNY
	db 0
; Learnset ZA
	db 6, QUICK_ATTACK
	db 9, DOUBLE_KICK
	db 12, DOUBLE_TEAM
	db 14, DRAIN_KISS
	db 16, SLAM
	db 20, AGILITY 
	db 24, FOCUS_ENERGY
	db 28, SUCKER_PUNCH
	db 32, HEADBUTT
	db 42, REFLECT ;COTTON_GUARD
	db 48, BOUNCE
	db 52, HI_JUMP_KICK
	db 0

LopunnyEvosMoves:
; Evolutions
	db 0
; Learnset ZA
	db 6, QUICK_ATTACK
	db 9, DOUBLE_KICK
	db 12, DOUBLE_TEAM
	db 14, DRAIN_KISS
	db 16, SLAM
	db 20, AGILITY 
	db 24, FOCUS_ENERGY
	db 28, SUCKER_PUNCH
	db 32, HEADBUTT
	db 36, PLAY_ROUGH
	db 42, REFLECT ;COTTON_GUARD
	db 48, BOUNCE
	db 52, HI_JUMP_KICK
	db 0

FroakieEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 16, FROGADIER
	db 0
; Learnset ZA
	db 6, WATER_GUN
	db 8, QUICK_ATTACK
	db 10, LICK
	db 12, DOUBLE_KICK
	db 14, BUBBLEBEAM
	db 18, SMOKESCREEN
	db 35, SUBSTITUTE
	db 38, SHADOW_CLAW
	db 43, BOUNCE
	db 51, DOUBLE_TEAM
	db 57, HYDRO_PUMP
	db 0

FrogadierEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 36, GRENINJA
	db 0
; Learnset ZA
	db 6, WATER_GUN
	db 8, QUICK_ATTACK
	db 10, LICK
	db 12, DOUBLE_KICK
	db 14, BUBBLEBEAM
	db 18, SMOKESCREEN
	db 23, AERIAL_ACE
	db 28, HEADBUTT
	db 35, SUBSTITUTE
	db 38, SHADOW_CLAW
	db 43, BOUNCE
	db 51, DOUBLE_TEAM
	db 57, HYDRO_PUMP
	db 0

GreninjaEvosMoves:
; Evolutions
	db 0
; Learnset ZA
	db 6, WATER_GUN
	db 8, QUICK_ATTACK
	db 10, LICK
	db 12, DOUBLE_KICK
	db 14, BUBBLEBEAM
	db 18, SMOKESCREEN
	db 23, AERIAL_ACE
	db 28, HEADBUTT
	db 36, SUBSTITUTE
	db 38, SHADOW_CLAW
	db 43, BOUNCE
	db 51, DOUBLE_TEAM
	db 57, HYDRO_PUMP
	db 0

KleavorEvosMoves:
; Evolutions
	db 0
; Learnset ZA
	db 12, WING_ATTACK
	db 16, DOUBLE_TEAM
	db 24, SLASH
	db 28, FOCUS_ENERGY
	db 32, X_SCISSOR
	db 36, AIR_SLASH
	db 42, SWORDS_DANCE
	db 46, LUNGE
	db 50, ROCK_SLIDE
	db 0

VaroomEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 40, REVAVROOM
	db 0
; Learnset SV
	db 4, SMOG
	db 7, SONICBOOM
	db 10, BULLDOZE
	db 13, SLUDGE
	db 17, POISON_GAS
	db 21, HEADBUTT
	db 25, SCREECH
	db 28, IRON_HEAD
	db 32, SUPERSONIC
	db 36, POISON_JAB
	db 41, HAZE
	db 46, OUTRAGE
	db 50, HEAT_CRASH
	db 0

RevavroomEvosMoves:
; Evolutions
	db 0
; Learnset SV
	db 4, SMOG
	db 7, SONICBOOM
	db 10, BULLDOZE
	db 13, SLUDGE
	db 17, POISON_GAS
	db 21, HEADBUTT
	db 25, SCREECH
	db 28, IRON_HEAD
	db 32, SUPERSONIC
	db 36, POISON_JAB
	db 46, HAZE
	db 52, OUTRAGE
	db 58, HEAT_CRASH
	db 0

CyclizarEvosMoves:
; Evolutions
	db 0
; Learnset ZA
	db 6, RAPID_SPIN
	db 11, SAND_ATTACK
	db 14, DRAGON_RAGE
	db 18, QUICK_ATTACK
	db 23, BITE
	db 25, BULLDOZE
	db 27, AGILITY
	db 31, SUBSTITUTE
	db 36, DRAGON_CLAW
	db 40, IRON_HEAD
	db 45, DRAGON_PULSE
	db 51, DOUBLE_EDGE
	db 55, DRAGON_DANCE
	db 57, OUTRAGE
	db 0

FrigibaxEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, ARCTIBAX
	db 0
; Learnset SV, substituting existing moves where necessary
	db 6, AURORA_BEAM
	db 12, DRAGONBREATH
	db 18, FOCUS_ENERGY
	db 24, BITE
	db 29, ICE_FANG
	db 32, DRAGON_CLAW
	db 36, BODY_SLAM
	db 40, ICE_BEAM
	db 44, CRUNCH
	db 48, GLACIAL_LANCE
	db 0

ArctibaxEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 54, BAXCALIBUR
	db 0
; Learnset SV, substituting existing moves where necessary
	db 6, AURORA_BEAM
	db 12, DRAGONBREATH
	db 18, FOCUS_ENERGY
	db 24, BITE
	db 29, ICE_FANG
	db 40, BODY_SLAM
	db 45, ICE_BEAM
	db 50, CRUNCH
	db 55, GLACIAL_LANCE
	db 0

BaxcaliburEvosMoves:
; Evolutions
	db 0
; Learnset SV, substituting existing moves where necessary
	db 6, AURORA_BEAM
	db 12, DRAGONBREATH
	db 18, FOCUS_ENERGY
	db 24, BITE
	db 29, ICE_FANG
	db 35, DRAGON_CLAW
	db 42, BODY_SLAM
	db 48, ICE_BEAM
	db 55, CRUNCH
	db 62, GLACIAL_LANCE
	db EVOLUTION_MOVE, OUTRAGE
	db 0

JangmoOEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, HAKAMO_O
	db 0
; Learnset SV, substituting existing moves where necessary
	db 4, HARDEN
	db 8, DRAGONBREATH
	db 16, HEADBUTT
	db 20, BULK_UP
	db 24, SCREECH
	db 28, BARRIER
	db 32, DRAGON_CLAW
	db 36, ROAR
	db 40, DRAGON_DANCE
	db 44, OUTRAGE
	db 0

HakamoOEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, KOMMO_O
	db 0
; Learnset SV, substituting existing moves where necessary
	db 4, HARDEN
	db 8, DRAGONBREATH
	db 16, HEADBUTT
	db 20, BULK_UP
	db 24, SCREECH
	db 28, BARRIER
	db 32, DRAGON_CLAW
	db 38, ROAR
	db 44, DRAGON_DANCE
	db 50, OUTRAGE
	db 56, CLOSE_COMBAT
	db 0

KommoOEvosMoves:
; Evolutions
	db 0
; Learnset SV, substituting existing moves where necessary
	db 4, HARDEN
	db 8, DRAGONBREATH
	db 16, HEADBUTT
	db 20, BULK_UP
	db 24, SCREECH
	db 28, BARRIER
	db 32, DRAGON_CLAW
	db 38, ROAR
	db 44, DRAGON_DANCE
	db 52, OUTRAGE
	db 60, CLOSE_COMBAT
	db 76, HYPER_VOICE
	db EVOLUTION_MOVE, DRAGON_PULSE
	db 0

AxewEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 38, FRAXURE
	db 0
; Learnset SV, substituting existing moves where necessary
	db 3, BITE
	db 6, FURY_SWIPES
	db 15, SLASH
	db 18, DRAGON_CLAW
	db 24, CRUNCH
	db 27, DRAGON_DANCE
	db 33, FOCUS_ENERGY
	db 36, DRAGON_PULSE
	db 39, SWORDS_DANCE
	db 42, OUTRAGE
	db 48, HYPER_BEAM
	db 0

FraxureEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 48, HAXORUS
	db 0
; Learnset SV, substituting existing moves where necessary
	db 3, BITE
	db 6, FURY_SWIPES
	db 15, SLASH
	db 18, DRAGON_CLAW
	db 24, CRUNCH
	db 27, DRAGON_DANCE
	db 33, FOCUS_ENERGY
	db 36, DRAGON_PULSE
	db 41, SWORDS_DANCE
	db 46, OUTRAGE
	db 56, HYPER_BEAM
	db 0

HaxorusEvosMoves:
; Evolutions
	db 0
; Learnset SV, substituting existing moves where necessary
	db 3, BITE
	db 6, FURY_SWIPES
	db 15, SLASH
	db 18, DRAGON_CLAW
	db 24, CRUNCH
	db 27, DRAGON_DANCE
	db 33, FOCUS_ENERGY
	db 36, DRAGON_PULSE
	db 41, SWORDS_DANCE
	db 46, OUTRAGE
	db 60, HYPER_BEAM
	db 0

DreepyEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 50, DRAKLOAK
	db 0
; Learnset
	db 0

DrakloakEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 60, DRAGAPULT
	db 0
; Learnset SV, substituting existing moves where necessary
	db 18, OMINOUS_WIND
	db 24, AGILITY
	db 42, DRAGON_DANCE
	db 48, PHANTOMFORCE
	db 54, BODY_SLAM
	db 61, OUTRAGE
	db 66, DOUBLE_EDGE
	db 72, HYPER_BEAM
	db EVOLUTION_MOVE, DRAGON_PULSE
	db 0

DragapultEvosMoves:
; Evolutions
	db 0
; Learnset SV, substituting existing moves where necessary
	db 18, OMINOUS_WIND
	db 24, AGILITY
	db 42, DRAGON_DANCE
	db 48, PHANTOMFORCE
	db 54, BODY_SLAM
	db 63, OUTRAGE
	db 70, DOUBLE_EDGE
	db 78, HYPER_BEAM
	db EVOLUTION_MOVE, DRAGON_CLAW
	db 0

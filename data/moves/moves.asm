MACRO move
	db \1 ; animation (interchangeable with move id)
	db \2 ; effect
	db \3 ; power
	db \4 ; type
	db \5 percent ; accuracy
	db \6 ; pp
	ASSERT \6 <= 40, "PP must be 40 or less"
ENDM

Moves:
; Characteristics of each move.
	table_width MOVE_LENGTH
	move POUND,        NO_ADDITIONAL_EFFECT,        40, NORMAL,       100, 35
	move KARATE_CHOP,  NO_ADDITIONAL_EFFECT,        50, FIGHTING,     100, 25
	move DOUBLESLAP,   TWO_TO_FIVE_ATTACKS_EFFECT,  15, NORMAL,        85, 10
	move COMET_PUNCH,  TWO_TO_FIVE_ATTACKS_EFFECT,  18, NORMAL,        85, 15
	move AERIAL_ACE,   SWIFT_EFFECT,                60, FLYING,       100, 20
	move PAY_DAY,      PAY_DAY_EFFECT,              40, NORMAL,       100, 20
	move FIRE_PUNCH,   BURN_SIDE_EFFECT1,           75, FIRE,         100, 15
	move ICE_PUNCH,    FREEZE_SIDE_EFFECT1,         75, ICE,          100, 15
	move THUNDERPUNCH, PARALYZE_SIDE_EFFECT1,       75, ELECTRIC,     100, 15
	move SCRATCH,      NO_ADDITIONAL_EFFECT,        40, NORMAL,       100, 35
	move VICEGRIP,     NO_ADDITIONAL_EFFECT,        55, NORMAL,       100, 30
	move SACRED_SWORD, NO_ADDITIONAL_EFFECT,       100, FIGHTING,     100, 20 
	move AIR_SLASH,    FLINCH_SIDE_EFFECT2,         75, FLYING,        95, 15
	move SWORDS_DANCE, ATTACK_UP2_EFFECT,            0, NORMAL,       100, 30
	move CUT,          NO_ADDITIONAL_EFFECT,        75, NORMAL,        95, 30
	move GUST,         NO_ADDITIONAL_EFFECT,        40, FLYING,       100, 35
	move WING_ATTACK,  NO_ADDITIONAL_EFFECT,        60, FLYING,       100, 35
	move SILVER_WIND,  ALL_STATSUP_20P_EFFECT,      60,    BUG,       100, 10
	move FLY,          FLY_EFFECT,                  95, FLYING,       100, 15
	move SAND_TOMB,    TRAPPING_EFFECT,             35, NORMAL,        85, 15
	move SLAM,         NO_ADDITIONAL_EFFECT,        80, NORMAL,        75, 20
	move VINE_WHIP,    NO_ADDITIONAL_EFFECT,        40, GRASS,        100, 25
	move STOMP,        FLINCH_SIDE_EFFECT2,         65, NORMAL,       100, 20
	move DOUBLE_KICK,  ATTACK_TWICE_EFFECT,         30, FIGHTING,     100, 30
	move CLOSE_COMBAT, NO_ADDITIONAL_EFFECT,       120, FIGHTING,     100,  5
	move JUMP_KICK,    JUMP_KICK_EFFECT,            70, FIGHTING,      95, 25 ; BLAZE_KICK
	move BRICK_BREAK,  DEFENSE_DOWN_SIDE_EFFECT,    75, FIGHTING,     100, 15
	move SAND_ATTACK,  ACCURACY_DOWN1_EFFECT,        0, NORMAL,       100, 15
	move HEADBUTT,     FLINCH_SIDE_EFFECT2,         70, NORMAL,       100, 15
	move HORN_ATTACK,  NO_ADDITIONAL_EFFECT,        65, NORMAL,       100, 25
	move FURY_ATTACK,  TWO_TO_FIVE_ATTACKS_EFFECT,  15, NORMAL,        85, 20
	move PLAY_ROUGH,   ATTACK_DOWN_SIDE_EFFECT,     90, FAIRY,         90, 10
	move TACKLE,       NO_ADDITIONAL_EFFECT,        40, NORMAL,       100, 35
	move BODY_SLAM,    PARALYZE_SIDE_EFFECT2,       85, NORMAL,       100, 15
	move WRAP,         TRAPPING_EFFECT,             15, NORMAL,        90, 20
	move BULLDOZE,     SPEED_DOWN_SIDE_EFFECT,      60, GROUND,       100, 20
	move THRASH,       THRASH_PETAL_DANCE_EFFECT,   90, NORMAL,       100, 20
	move DOUBLE_EDGE,  RECOIL_EFFECT,              100, NORMAL,       100, 15
	move TAIL_WHIP,    DEFENSE_DOWN1_EFFECT,         0, NORMAL,       100, 30
	move POISON_FANG,  POISON_SIDE_EFFECT1,         50, POISON,       100, 35
	move TWINEEDLE,    TWINEEDLE_EFFECT,            25, BUG,          100, 20
	move PIN_MISSILE,  TWO_TO_FIVE_ATTACKS_EFFECT,  25, BUG,           95, 20
	move LEER,         DEFENSE_DOWN1_EFFECT,         0, NORMAL,       100, 30
	move BITE,         FLINCH_SIDE_EFFECT1,         60, DARK,         100, 25
	move GROWL,        ATTACK_DOWN1_EFFECT,          0, NORMAL,       100, 40
	move ROAR,         SWITCH_AND_TELEPORT_EFFECT,   0, NORMAL,       100, 20 ;;;maybedump
	move SING,         SLEEP_EFFECT,                 0, NORMAL,        55, 15
	move SUPERSONIC,   CONFUSION_EFFECT,             0, NORMAL,        55, 20
	move SONICBOOM,    SPECIAL_DAMAGE_EFFECT,        1, NORMAL,        90, 20
	move DISABLE,      DISABLE_EFFECT,               0, NORMAL,        55, 20
	move ACID,         DEFENSE_DOWN_SIDE_EFFECT,    40, POISON,       100, 30
	move EMBER,        BURN_SIDE_EFFECT1,           40, FIRE,         100, 25
	move FLAMETHROWER, BURN_SIDE_EFFECT1,           95, FIRE,         100, 15
	move MIST,         MIST_EFFECT,                  0, ICE,          100, 30
	move WATER_GUN,    NO_ADDITIONAL_EFFECT,        40, WATER,        100, 25
	move HYDRO_PUMP,   NO_ADDITIONAL_EFFECT,       120, WATER,         80,  5
	move SURF,         NO_ADDITIONAL_EFFECT,        95, WATER,        100, 15
	move ICE_BEAM,     FREEZE_SIDE_EFFECT1,         95, ICE,          100, 10
	move BLIZZARD,     FREEZE_SIDE_EFFECT1,        120, ICE,           90,  5
	move PSYBEAM,      CONFUSION_SIDE_EFFECT,       65, PSYCHIC_TYPE, 100, 20
	move BUBBLEBEAM,   SPEED_DOWN_SIDE_EFFECT,      65, WATER,        100, 20
	move AURORA_BEAM,  ATTACK_DOWN_SIDE_EFFECT,     65, ICE,          100, 20
	move HYPER_BEAM,   HYPER_BEAM_EFFECT,          150, NORMAL,        90,  5
	move PECK,         NO_ADDITIONAL_EFFECT,        35, FLYING,       100, 35
	move DRILL_PECK,   NO_ADDITIONAL_EFFECT,        80, FLYING,       100, 20
	move EXTREMESPEED, NO_ADDITIONAL_EFFECT,        80, NORMAL,       100,  5
	move LOW_SWEEP,    SPEED_DOWN_SIDE_EFFECT,      65, FIGHTING,     100, 20
	move COUNTER,      NO_ADDITIONAL_EFFECT,         1, FIGHTING,     100, 20
	move SEISMIC_TOSS, SPECIAL_DAMAGE_EFFECT,        1, FIGHTING,     100, 20
	move STRENGTH,     ATTACK_UP1_EFFECT,           95, NORMAL,       100, 15
	move MEGA_DRAIN,   DRAIN_HP_EFFECT,             40, GRASS,        100, 15
	move GIGA_DRAIN,   DRAIN_HP_EFFECT,             75, GRASS,        100, 10
	move LEECH_SEED,   LEECH_SEED_EFFECT,            0, GRASS,         90, 10
	move GROWTH,       SPCLATK_UP1_EFFECT,           0, NORMAL,       100, 40
	move RAZOR_LEAF,   NO_ADDITIONAL_EFFECT,        55, GRASS,         95, 25
	move ENERGY_BALL,  SPCLDEF_DOWN_SIDE_EFFECT,    90, GRASS,        100, 10
	move POISONPOWDER, POISON_EFFECT,                0, POISON,        75, 35
	move STUN_SPORE,   PARALYZE_EFFECT,              0, GRASS,         75, 30
	move SLEEP_POWDER, SLEEP_EFFECT,                 0, GRASS,         75, 15
	move MAGICAL_LEAF, SWIFT_EFFECT,                60, GRASS,        100, 20
	move STRING_SHOT,  SPEED_DOWN1_EFFECT,           0, BUG,           95, 40
	move DRAGON_RAGE,  SPECIAL_DAMAGE_EFFECT,        1, DRAGON,       100, 10
	move FIRE_SPIN,    TRAPPING_EFFECT,             35, FIRE,          85, 15 ;;;Will-O-Wisp?
	move THUNDERSHOCK, PARALYZE_SIDE_EFFECT1,       40, ELECTRIC,     100, 30
	move THUNDERBOLT,  PARALYZE_SIDE_EFFECT1,       95, ELECTRIC,     100, 15
	move THUNDER_WAVE, PARALYZE_EFFECT,              0, ELECTRIC,     100, 20
	move THUNDER,      PARALYZE_SIDE_EFFECT1,      120, ELECTRIC,      70, 10
	move ROCK_TOMB,    SPEED_DOWN_SIDE_EFFECT,      60, ROCK,          95, 15
	move EARTHQUAKE,   NO_ADDITIONAL_EFFECT,       100, GROUND,       100, 10
	move EARTH_POWER,  DEFENSE_DOWN_SIDE_EFFECT,    90, GROUND,       100, 10
	move DIG,          CHARGE_EFFECT,               80, GROUND,       100, 10
	move TOXIC,        POISON_EFFECT,                0, POISON,        90, 10
	move CONFUSION,    CONFUSION_SIDE_EFFECT,       50, PSYCHIC_TYPE, 100, 25
	move PSYCHIC_M,    SPCLDEF_DOWN_SIDE_EFFECT,    90, PSYCHIC_TYPE, 100, 10
	move HYPNOSIS,     SLEEP_EFFECT,                 0, PSYCHIC_TYPE,  60, 20
	move MEDITATE,     ATTACK_UP1_EFFECT,            0, PSYCHIC_TYPE, 100, 40
	move AGILITY,      SPEED_UP2_EFFECT,             0, PSYCHIC_TYPE, 100, 30
	move QUICK_ATTACK, NO_ADDITIONAL_EFFECT,        40, NORMAL,       100, 30
	move RAGE,         RAGE_EFFECT,                 20, NORMAL,       100, 20 ;;;dump
	move TELEPORT,     SWITCH_AND_TELEPORT_EFFECT,   0, PSYCHIC_TYPE, 100, 20
	move OMINOUS_WIND, ALL_STATSUP_20P_EFFECT ,     60, GHOST,        100, 10
	move MIMIC,        MIMIC_EFFECT,                 0, NORMAL,       100, 10 ;;;dump
	move SCREECH,      DEFENSE_DOWN2_EFFECT,         0, NORMAL,        85, 40
	move DOUBLE_TEAM,  EVASION_UP1_EFFECT,           0, NORMAL,       100, 15
	move RECOVER,      HEAL_EFFECT,                  0, NORMAL,       100, 20
	move HARDEN,       DEFENSE_UP1_EFFECT,           0, NORMAL,       100, 30
	move MINIMIZE,     EVASION_UP1_EFFECT,           0, NORMAL,       100, 20
	move SMOKESCREEN,  ACCURACY_DOWN1_EFFECT,        0, NORMAL,       100, 20
	move CONFUSE_RAY,  CONFUSION_EFFECT,             0, GHOST,        100, 10
	move WITHDRAW,     DEFENSE_UP1_EFFECT,           0, WATER,        100, 40
	move DEFENSE_CURL, DEFENSE_UP1_EFFECT,           0, NORMAL,       100, 40
	move BARRIER,      DEFENSE_UP2_EFFECT,           0, PSYCHIC_TYPE, 100, 30
	move LIGHT_SCREEN, LIGHT_SCREEN_EFFECT,          0, PSYCHIC_TYPE, 100, 30
	move HAZE,         HAZE_EFFECT,                  0, ICE,          100, 30
	move REFLECT,      REFLECT_EFFECT,               0, PSYCHIC_TYPE, 100, 20
	move FOCUS_ENERGY, FOCUS_ENERGY_EFFECT,          0, NORMAL,       100, 30
	move BIDE,         BIDE_EFFECT,                  0, NORMAL,       100, 10 ;;;dump
	move METRONOME,    METRONOME_EFFECT,             0, NORMAL,       100, 10
	move MIRROR_MOVE,  MIRROR_MOVE_EFFECT,           0, FLYING,       100, 20
	move SELFDESTRUCT, EXPLODE_EFFECT,             130, NORMAL,       100,  5 ;;;Change to Boomburst
	move EGG_BOMB,     NO_ADDITIONAL_EFFECT,       100, NORMAL,        75, 10
	move LICK,         PARALYZE_SIDE_EFFECT2,       20, GHOST,        100, 30
	move SMOG,         POISON_SIDE_EFFECT2,         20, POISON,        70, 20
	move SLUDGE,       POISON_SIDE_EFFECT2,         65, POISON,       100, 20
	move SHADOW_BONE,  DEFENSE_DOWN_SIDE_EFFECT,    85, GHOST,        100, 10
	move FIRE_BLAST,   BURN_SIDE_EFFECT2,          120, FIRE,          85,  5
	move WATERFALL,    NO_ADDITIONAL_EFFECT,        80, WATER,        100, 15
	move RAZOR_SHELL,  DEFENSE_DOWN_SIDE_EFFECT,    75, WATER,         95, 10
	move SWIFT,        SWIFT_EFFECT,                60, NORMAL,       100, 20
	move IRON_HEAD,    FLINCH_SIDE_EFFECT2,         80, STEEL,        100, 15
	move SPIKE_CANNON, TWO_TO_FIVE_ATTACKS_EFFECT,  20, NORMAL,       100, 15
	move CONSTRICT,    SPEED_DOWN_SIDE_EFFECT,      60, NORMAL,       100, 20
	move AMNESIA,      SPCLDEF_UP2_EFFECT,           0, PSYCHIC_TYPE, 100, 20
	move CALM_MIND,    CALM_MIND_EFFECT,             0, PSYCHIC_TYPE, 100, 20
	move SOFTBOILED,   HEAL_EFFECT,                  0, NORMAL,       100, 10
	move HI_JUMP_KICK, JUMP_KICK_EFFECT,            85, FIGHTING,      90, 20
	move GLARE,        PARALYZE_EFFECT,              0, NORMAL,        75, 30
	move DREAM_EATER,  DREAM_EATER_EFFECT,         100, PSYCHIC_TYPE, 100, 15 ;;;;maybe dump
	move POISON_GAS,   POISON_EFFECT,                0, POISON,        55, 40
	move BULLET_SEED,  TWO_TO_FIVE_ATTACKS_EFFECT,  25, GRASS,         95, 15
	move LEECH_LIFE,   DRAIN_HP_EFFECT,             80, BUG,          100, 10
	move LOVELY_KISS,  SLEEP_EFFECT,                 0, NORMAL,        75, 10
	move SKY_ATTACK,   CHARGE_EFFECT,              140, FLYING,        90,  5 ;;;;maybe dump
	move TRANSFORM,    TRANSFORM_EFFECT,             0, NORMAL,       100, 10
	move BUBBLE,       SPEED_DOWN_SIDE_EFFECT,      20, WATER,        100, 30
	move DIZZY_PUNCH,  CONFUSION_SIDE_EFFECT,       70, NORMAL,       100, 10
	move SPORE,        SLEEP_EFFECT,                 0, GRASS,        100, 15
	move FLASH,        FLINCH_SIDE_EFFECT1,         60, FAIRY,        100, 20
	move EXTRASENSORY, FLINCH_SIDE_EFFECT1,         80, PSYCHIC_TYPE, 100, 20
	move RAPID_SPIN,   NO_ADDITIONAL_EFFECT,        60, NORMAL,       100, 25
	move ACID_ARMOR,   DEFENSE_UP2_EFFECT,           0, POISON,       100, 40
	move CRABHAMMER,   NO_ADDITIONAL_EFFECT,        90, WATER,         85, 10
	move EXPLOSION,    EXPLODE_EFFECT,             170, NORMAL,       100,  5
	move FURY_SWIPES,  TWO_TO_FIVE_ATTACKS_EFFECT,  18, NORMAL,        80, 15
	move BONEMERANG,   ATTACK_TWICE_EFFECT,         50, GROUND,        90, 10
	move REST,         HEAL_EFFECT,                  0, PSYCHIC_TYPE, 100, 10
	move ROCK_SLIDE,   NO_ADDITIONAL_EFFECT,        75, ROCK,          90, 10
	move HYPER_FANG,   FLINCH_SIDE_EFFECT1,         80, NORMAL,        90, 15
	move BULK_UP,      BULK_UP_EFFECT,               0, FIGHTING,     100, 20
	move CONVERSION,   CONVERSION_EFFECT,            0, NORMAL,       100, 30
	move TRI_ATTACK,   TRI_ATTACK_EFFECT,           40, NORMAL,       100, 10
	move SUPER_FANG,   SUPER_FANG_EFFECT,            1, NORMAL,        90, 10
	move SLASH,        NO_ADDITIONAL_EFFECT,        70, NORMAL,       100, 20
	move SUBSTITUTE,   SUBSTITUTE_EFFECT,            0, NORMAL,       100, 10
	move FIRE_FANG,    FLINCH_SIDE_EFFECT2,         65, FIRE,          95, 15
	move ICE_FANG,     FLINCH_SIDE_EFFECT2,         65, ICE,           95, 15
	move THUNDERFANG,  FLINCH_SIDE_EFFECT2,         65, ELECTRIC,      95, 15
	move ANCIENTPOWER, ALL_STATSUP_20P_EFFECT ,     60, ROCK,         100, 10
	move BOUNCE,       NO_ADDITIONAL_EFFECT,        80, FLYING,       100, 10
	move FLAME_WHEEL,  BURN_SIDE_EFFECT1,           60, FIRE,         100, 25
	move SHOCK_WAVE,   SWIFT_EFFECT,  				60, ELECTRIC,     100, 20
	move ACCELEROCK,   NO_ADDITIONAL_EFFECT,        50, ROCK,         100, 20
	move TRAILBLAZE,   SPEED_UP1_EFFECT,            60, GRASS,        100, 20
	move ROLLOUT,      NO_ADDITIONAL_EFFECT,        80, ROCK,          95, 20
	move FLASH_CANNON, SPCLDEF_DOWN_SIDE_EFFECT,    80, STEEL,        100, 10
	move DRAGONBREATH, PARALYZE_SIDE_EFFECT1,       60, DRAGON,       100, 20
	move HEAT_CRASH,   BURN_SIDE_EFFECT1,          100, FIRE,         100, 10
	move DRAGON_CLAW,  NO_ADDITIONAL_EFFECT,        80, DRAGON,       100, 15
	move SUCKER_PUNCH, NO_ADDITIONAL_EFFECT,        70, DARK,         100, 15
	move CRUNCH,       DEFENSE_DOWN_SIDE_EFFECT,    80, DARK,         100, 15
	move ZEN_HEADBUTT, FLINCH_SIDE_EFFECT2,	        80,	PSYCHIC_TYPE,  95, 15
	move PSYCHO_CUT,   NO_ADDITIONAL_EFFECT,        75, PSYCHIC_TYPE, 100, 20
	move SHADOW_BALL,  DEFENSE_DOWN_SIDE_EFFECT,    80, GHOST,   	  100, 15
	move AURA_SPHERE,  SWIFT_EFFECT,                95, FIGHTING,     100, 10
	move POUNCE,       SPEED_DOWN_SIDE_EFFECT,      50, BUG,          100, 20
	move SIGNAL_BEAM,  CONFUSION_SIDE_EFFECT,       90, BUG,          100, 15
	move LUNGE,        ATTACK_DOWN_SIDE_EFFECT,     80, BUG,          100, 15
	move X_SCISSOR,	   NO_ADDITIONAL_EFFECT,	    95,	BUG,	      100, 15
	move OUTRAGE,	   THRASH_PETAL_DANCE_EFFECT,  120,	DRAGON,	      100, 10
	move ELECTROWEB,   SPEED_DOWN_SIDE_EFFECT,      55, ELECTRIC,      95, 15
	move STEEL_WING,   NO_ADDITIONAL_EFFECT,        70, STEEL,        100, 15
	move LEAF_BLADE,   NO_ADDITIONAL_EFFECT,        90, GRASS,        100, 15
	move PHANTOMFORCE, NO_ADDITIONAL_EFFECT,       100, GHOST,        100, 10
	move SLUDGE_BOMB,  DEFENSE_DOWN_SIDE_EFFECT,    80, POISON,       100, 15
	move DARK_PULSE,   FLINCH_SIDE_EFFECT1,         80, DARK,         100, 15
	move MOONBLAST,    SPCLATK_DOWN_SIDE_EFFECT,    95, FAIRY,        100, 10
	move DRAGON_PULSE, NO_ADDITIONAL_EFFECT,        90, DRAGON,       100, 10
	move MIGHTY_CLEAVE,NO_ADDITIONAL_EFFECT,        95, ROCK,         100, 10
	move POWER_GEM,    NO_ADDITIONAL_EFFECT,        80, ROCK,         100, 20
	move THIEF,        PAY_DAY_EFFECT,              60, DARK,         100, 25
	move POISON_JAB,   POISON_SIDE_EFFECT2,         80, POISON,       100, 20
	move DRAIN_KISS,   DRAIN_HP_EFFECT,             50, FAIRY,        100, 35
	move METAL_CLAW,   NO_ADDITIONAL_EFFECT,        50, STEEL,         95, 35
	move BELCH,        DEFENSE_DOWN_SIDE_EFFECT,    75, POISON,        95, 15
	move CHATTER,      CONFUSION_SIDE_EFFECT,       65, FLYING,       100, 20
	move ROOST,        HEAL_EFFECT,                  0, FLYING,       100, 20
	move SYNTHESIS,    HEAL_EFFECT,                  0, GRASS,        100, 20
	move MOONLIGHT,    HEAL_EFFECT,                  0, FAIRY,        100, 20
	move MYSTICAL_FIRE,SPCLATK_DOWN_SIDE_EFFECT,    75, FIRE,         100, 10
	move SHADOW_CLAW,  NO_ADDITIONAL_EFFECT,        70, GHOST,        100, 15
	move HYPER_VOICE,  NO_ADDITIONAL_EFFECT,        90, NORMAL,       100, 10
	move AURA_WHEEL,   PARALYZE_SIDE_EFFECT1,      110, ELECTRIC,     100, 10
	move GLACIAL_LANCE,NO_ADDITIONAL_EFFECT,       120, ICE,          100,  5
	move BITTER_BLADE, DRAIN_HP_EFFECT,             90, FIRE,         100, 10
	move DRAGON_DANCE, DRAGON_DANCE_EFFECT,          0, DRAGON,       100, 20
	move NASTY_PLOT,   NASTY_PLOT_EFFECT,            0, DARK,         100, 20
	move STRUGGLE,     RECOIL_EFFECT,               50, NORMAL,       100, 10
	assert_table_length NUM_ATTACKS

;;; ADD: LAVA_PLUME MAKEITRAIN DRAIN_PUNCH AQUA_TAIL SEED_BOMB, PSYCHIC_FANGS, MEGAHORN, DRILL_RUN, AERO_BLAST, OBLIVIONWING, BHEMOTHBLADE, COTTON_GUARD

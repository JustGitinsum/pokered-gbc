DEF _trainer_open = FALSE
DEF _trainer_serial = 0

assert MAX_LEVEL < TRAINER_MON_HAS_FLAGS, "Trainer levels must fit below the flags marker"

MACRO trainer_group
	assert !_trainer_open, "Previous trainer party is unfinished"
	DEF _trainer_number = 1
ENDM

; def_trainer index; tr_mon level, species; optional tr_moves, tr_move,
; tr_dvs and tr_stat_exp; end_trainer
MACRO def_trainer
	assert !_trainer_open, "Previous trainer party is unfinished"
	assert _NARG == 1, "def_trainer requires a party index"
	assert \1 == _trainer_number, "Trainer party index mismatch"
	DEF _trainer_number += 1
	DEF _trainer_open = TRUE
	DEF _trainer_mons = 0
ENDM

MACRO tr_mon
	assert _trainer_open, "tr_mon outside a trainer party"
	assert _NARG == 2, "tr_mon requires a level and species"
	assert _trainer_mons < PARTY_LENGTH, "Trainer party has too many Pokemon"
	assert \1 >= 1 && \1 <= MAX_LEVEL, "Invalid trainer Pokemon level"
	assert \2 > NO_MON && \2 <= NUM_POKEMON_INDEXES, "Invalid trainer Pokemon species"
	; These indexes are battle graphics, not actual species.
	assert \2 < FOSSIL_KABUTOPS || \2 > MON_GHOST, "Invalid trainer Pokemon species"
	DEF _trainer_current = _trainer_mons
	DEF _tr_level{d:_trainer_current} = \1
	DEF _tr_species{d:_trainer_current} = \2
	DEF _tr_flags{d:_trainer_current} = 0
	FOR i, NUM_MOVES
		DEF _tr_move{d:_trainer_current}_{d:i} = NO_MOVE
	ENDR
	DEF _trainer_mons += 1
ENDM

MACRO tr_moves
	assert _trainer_open && _trainer_mons > 0, "tr_moves requires a Pokemon"
	assert _NARG >= 1 && _NARG <= NUM_MOVES, "A Pokemon needs 1-4 moves"
	assert !(_tr_flags{d:_trainer_current} & (TRAINER_MON_MOVES | TRAINER_MON_MOVE_PATCH)), "Moves already defined"
	DEF _tr_flags{d:_trainer_current} |= TRAINER_MON_MOVES
	FOR i, _NARG
		assert \1 > NO_MOVE && \1 <= NUM_ATTACKS, "Invalid trainer Pokemon move"
		DEF _tr_move{d:_trainer_current}_{d:i} = \1
		SHIFT
	ENDR
ENDM

; Replace one generated move, preserving the other slots.
MACRO tr_move
	assert _trainer_open && _trainer_mons > 0, "tr_move requires a Pokemon"
	assert _NARG == 2 && \1 >= 1 && \1 <= NUM_MOVES, "Invalid move slot"
	assert \2 > NO_MOVE && \2 <= NUM_ATTACKS, "Invalid trainer Pokemon move"
	assert !(_tr_flags{d:_trainer_current} & TRAINER_MON_MOVES), "Full moveset already defined"
	DEF _trainer_move_slot = \1 - 1
	assert _tr_move{d:_trainer_current}_{d:_trainer_move_slot} == NO_MOVE, "Move slot already defined"
	DEF _tr_flags{d:_trainer_current} |= TRAINER_MON_MOVE_PATCH
	DEF _tr_move{d:_trainer_current}_{d:_trainer_move_slot} = \2
ENDM

; DVs are Attack, Defense, Speed, and Special (used for both Special stats).
MACRO tr_dvs
	assert _trainer_open && _trainer_mons > 0, "tr_dvs requires a Pokemon"
	assert _NARG == 4, "tr_dvs requires four DVs"
	assert !(_tr_flags{d:_trainer_current} & TRAINER_MON_DVS), "DVs already defined"
	DEF _tr_flags{d:_trainer_current} |= TRAINER_MON_DVS
	FOR i, _NARG
		assert \1 >= 0 && \1 <= 15, "DV must be between 0 and 15"
		DEF _tr_dv{d:_trainer_current}_{d:i} = \1
		SHIFT
	ENDR
ENDM

; Stat experience: HP, Attack, Defense, Speed, Special Attack, Special Defense.
MACRO tr_stat_exp
	assert _trainer_open && _trainer_mons > 0, "tr_stat_exp requires a Pokemon"
	assert _NARG == NUM_STATS, "tr_stat_exp requires six values"
	assert !(_tr_flags{d:_trainer_current} & TRAINER_MON_STAT_EXP), "Stat experience already defined"
	DEF _tr_flags{d:_trainer_current} |= TRAINER_MON_STAT_EXP
	FOR i, NUM_STATS
		assert \1 >= 0 && \1 <= $ffff, "Stat experience must fit in a word"
		DEF _tr_exp{d:_trainer_current}_{d:i} = \1
		SHIFT
	ENDR
ENDM

MACRO end_trainer
	assert _trainer_open && _trainer_mons > 0, "Trainer party must not be empty"
	; Default mons need only level and species; custom mons carry flags.
	db .trainer_end{d:_trainer_serial} - .trainer_start{d:_trainer_serial}
.trainer_start{d:_trainer_serial}
	FOR p, _trainer_mons
		IF _tr_flags{d:p}
			db _tr_level{d:p} | TRAINER_MON_HAS_FLAGS, _tr_species{d:p}, _tr_flags{d:p}
		ELSE
			db _tr_level{d:p}, _tr_species{d:p}
		ENDC
		IF _tr_flags{d:p} & (TRAINER_MON_MOVES | TRAINER_MON_MOVE_PATCH)
			FOR i, NUM_MOVES
				db _tr_move{d:p}_{d:i}
			ENDR
		ENDC
		IF _tr_flags{d:p} & TRAINER_MON_DVS
			dn _tr_dv{d:p}_0, _tr_dv{d:p}_1, _tr_dv{d:p}_2, _tr_dv{d:p}_3
		ENDC
		IF _tr_flags{d:p} & TRAINER_MON_STAT_EXP
			FOR i, NUM_STATS
				bigdw _tr_exp{d:p}_{d:i}
			ENDR
		ENDC
	ENDR
.trainer_end{d:_trainer_serial}
	assert .trainer_end{d:_trainer_serial} - .trainer_start{d:_trainer_serial} <= $ff, "Trainer party is too large"
	DEF _trainer_serial += 1
	DEF _trainer_open = FALSE
ENDM

; Number of entries in FossilMonTable (engine/events/cinnabar_lab.asm).
DEF NUM_FOSSIL_TYPES EQU 5

; item ids
; indexes for:
; - ItemNames (see data/items/names.asm)
; - ItemPrices (see data/items/prices.asm)
; - TechnicalMachinePrices (see data/items/tm_prices.asm)
; - KeyItemFlags (see data/items/key_items.asm)
; - ItemUsePtrTable (see engine/items/item_effects.asm)
	const_def
	const NO_ITEM       ; $00
	const MASTER_BALL   ; $01
	const ULTRA_BALL    ; $02
	const GREAT_BALL    ; $03
	const POKE_BALL     ; $04
	const TOWN_MAP      ; $05
	const BICYCLE       ; $06
	const SURFBOARD     ; $07
	const SAFARI_BALL   ; $08
	const POKEDEX       ; $09
	const MOON_STONE    ; $0A
	const LINK_STONE    ; $0B was ANTIDOTE
	const DAWN_STONE    ; $0C was BURN_HEAL
	const DUSK_STONE    ; $0D was ICE_HEAL
	const METAL_COAT    ; $0E was AWAKENING
	const RAZOR_FANG    ; $0F was PARLYZ_HEAL
	const FULL_RESTORE  ; $10
	const MAX_POTION    ; $11
	const HYPER_POTION  ; $12
	const SUPER_POTION  ; $13
	const POTION        ; $14
	const BOULDERBADGE  ; $15
DEF SAFARI_BAIT EQU BOULDERBADGE ; overload
	const CASCADEBADGE  ; $16
DEF SAFARI_ROCK EQU CASCADEBADGE ; overload
	const THUNDERBADGE  ; $17
	const RAINBOWBADGE  ; $18
	const SOULBADGE     ; $19
	const MARSHBADGE    ; $1A
	const VOLCANOBADGE  ; $1B
	const EARTHBADGE    ; $1C
	const ESCAPE_ROPE   ; $1D
	const REPEL         ; $1E
	const OLD_AMBER     ; $1F
	const FIRE_STONE    ; $20
	const THUNDER_STONE ; $21
	const WATER_STONE   ; $22
	const HP_UP         ; $23
	const PROTEIN       ; $24
	const IRON          ; $25
	const CARBOS        ; $26
	const CALCIUM       ; $27
	const RARE_CANDY    ; $28
	const DOME_FOSSIL   ; $29
	const HELIX_FOSSIL  ; $2A
	const SECRET_KEY    ; $2B
	const ITEM_2C       ; $2C ; unused
	const BIKE_VOUCHER  ; $2D
	const X_ACCURACY    ; $2E
	const LEAF_STONE    ; $2F
	const CARD_KEY      ; $30
	const NUGGET        ; $31
	const ITEM_32       ; $32 ; unused
	const POKE_DOLL     ; $33
	const FULL_HEAL     ; $34
	const REVIVE        ; $35
	const MAX_REVIVE    ; $36
	const JAW_FOSSIL    ; $37 was GUARD_SPEC
	const SUPER_REPEL   ; $38
	const MAX_REPEL     ; $39
	const SAIL_FOSSIL   ; $3A was DIRE_HIT
	const COIN          ; $3B
	const FRESH_WATER   ; $3C
	const SODA_POP      ; $3D
	const LEMONADE      ; $3E
	const S_S_TICKET    ; $3F
	const GOLD_TEETH    ; $40
	const X_ATTACK      ; $41
	const X_DEFEND      ; $42
	const X_SPEED       ; $43
	const X_SPECIAL     ; $44
	const COIN_CASE     ; $45
	const OAKS_PARCEL   ; $46
	const ITEMFINDER    ; $47
	const SILPH_SCOPE   ; $48
	const POKE_FLUTE    ; $49
	const LIFT_KEY      ; $4A
	const EXP_ALL       ; $4B
	const ITEM_4C       ; $4C ; unused (was OLD_ROD)
	const ITEM_4D       ; $4D ; unused (was GOOD_ROD)
	const FISHING_ROD   ; $4E ; was SUPER_ROD
	const PP_MAX         ; $4F
	const ETHER         ; $50
	const MAX_ETHER     ; $51
	const ELIXER        ; $52
	const MAX_ELIXER    ; $53
DEF NUM_ITEMS EQU const_value - 1

; elevator floors use item IDs
	const FLOOR_B2F     ; $54
	const FLOOR_B1F     ; $55
	const FLOOR_1F      ; $56
	const FLOOR_2F      ; $57
	const FLOOR_3F      ; $58
	const FLOOR_4F      ; $59
	const FLOOR_5F      ; $5A
	const FLOOR_6F      ; $5B
	const FLOOR_7F      ; $5C
	const FLOOR_8F      ; $5D
	const FLOOR_9F      ; $5E
	const FLOOR_10F     ; $5F
	const FLOOR_11F     ; $60
	const FLOOR_B4F     ; $61
DEF NUM_FLOORS EQU const_value - 1 - NUM_ITEMS

	const_next $C4

; HMs are defined before TMs, so the actual number of TM definitions
; is not yet available. The TM quantity is hard-coded here and must
; match the actual number below.
DEF NUM_TMS EQU 50

DEF __tmhm_value__ = NUM_TMS + 1

MACRO add_tmnum
	DEF \1_TMNUM EQU __tmhm_value__
	DEF __tmhm_value__ += 1
ENDM

MACRO add_hm
; Defines three constants:
; - HM_\1: the item id, starting at $C4
; - \1_TMNUM: the learnable TM/HM flag, starting at 51
; - HM##_MOVE: alias for the move id, equal to the value of \1
	const HM_\1
	DEF HM_VALUE = __tmhm_value__ - NUM_TMS
	DEF HM{02d:HM_VALUE}_MOVE EQU \1
	add_tmnum \1
ENDM

DEF HM01 EQU const_value
	add_hm CUT          ; $C4
	add_hm FLY          ; $C5
	add_hm SURF         ; $C6
	add_hm STRENGTH     ; $C7
	add_hm FLASH        ; $C8
DEF NUM_HMS EQU const_value - HM01

DEF __tmhm_value__ = 1

MACRO add_tm
; Defines three constants:
; - TM_\1: the item id, starting at $C9
; - \1_TMNUM: the learnable TM/HM flag, starting at 1
; - TM##_MOVE: alias for the move id, equal to the value of \1
	const TM_\1
	DEF TM{02d:__tmhm_value__}_MOVE EQU \1
	add_tmnum \1
ENDM

DEF TM01 EQU const_value
	add_tm AERIAL_ACE   ; $C9 TM01
	add_tm AIR_SLASH    ; $CA TM02
	add_tm AURORA_BEAM  ; $CB TM03
	add_tm DRAGONBREATH ; $CC TM04
	add_tm CLOSE_COMBAT ; $CD TM05
	add_tm TOXIC        ; $CE TM06
	add_tm X_SCISSOR    ; $CF TM07
	add_tm FIRE_FANG    ; $D0 TM08
	add_tm POWER_GEM    ; $D1 TM09
	add_tm SLUDGE_BOMB  ; $D2 TM10
	add_tm BUBBLEBEAM   ; $D3 TM11
	add_tm TRAILBLAZE   ; $D4 TM12
	add_tm ICE_BEAM     ; $D5 TM13 ;moved to Safari Zone
	add_tm DRAGON_PULSE ; $D6 TM14
	add_tm HYPER_BEAM   ; $D7 TM15
	add_tm SPORE        ; $D8 TM16
	add_tm POISON_JAB   ; $D9 TM17
	add_tm WATERFALL    ; $DA TM18
	add_tm ANCIENTPOWER ; $DB TM19
	add_tm SIGNAL_BEAM  ; $DC TM20
	add_tm GIGA_DRAIN   ; $DD TM21
	add_tm ENERGY_BALL  ; $DE TM22
	add_tm MIGHTY_CLEAVE ; $DF TM23
	add_tm THUNDERFANG  ; $E0 TM24
	add_tm AURA_WHEEL      ; $E1 TM25
	add_tm EARTHQUAKE   ; $E2 TM26
	add_tm EARTH_POWER  ; $E3 TM27
	add_tm DIG          ; $E4 TM28
	add_tm PSYCHIC_M    ; $E5 TM29
	add_tm PSYBEAM      ; $E6 TM30
	add_tm DARK_PULSE   ; $E7 TM31
	add_tm ICE_PUNCH    ; $E8 TM32 ;moved to Department Store roof
	add_tm GLACIAL_LANCE      ; $E9 TM33
	add_tm ACCELEROCK   ; $EA TM34
	add_tm FLASH_CANNON ; $EB TM35
	add_tm LEAF_BLADE   ; $EC TM36
	add_tm THUNDERPUNCH ; $ED TM37 ;moved to Department Store roof
	add_tm HEAT_CRASH   ; $EE TM38
	add_tm STEEL_WING   ; $EF TM39
	add_tm FIRE_PUNCH   ; $F0 TM40 ;moved to Department Store roof
	add_tm SHADOW_CLAW  ; $F1 TM41
	add_tm SHADOW_BALL  ; $F2 TM42
	add_tm DRAGON_CLAW  ; $F3 TM43
	add_tm ICE_FANG     ; $F4 TM44
	add_tm THUNDER_WAVE ; $F5 TM45
	add_tm PSYCHO_CUT   ; $F6 TM46
	add_tm AURA_SPHERE  ; $F7 TM47
	add_tm THUNDERBOLT  ; $F8 TM48 ;moved to Safari Zone
	add_tm FLAMETHROWER ; $F9 TM49 ;moved to Safari Zone
	add_tm MOONBLAST    ; $FA TM50
ASSERT NUM_TMS == const_value - TM01, "NUM_TMS ({d:NUM_TMS}) does not match the number of add_tm definitions"

DEF NUM_TM_HM EQU NUM_TMS + NUM_HMS
ASSERT BAG_TM_HM_CAPACITY >= NUM_TM_HM, "TM/HM pocket must fit every defined machine"

; 50 TMs + 5 HMs = 55 learnable TM/HM flags per Pokémon.
; These fit in 7 bytes, with one unused bit left over.
DEF __tmhm_value__ = NUM_TM_HM + 1
DEF UNUSED_TMNUM EQU __tmhm_value__

DEF MAX_HIDDEN_ITEMS EQU 112
DEF MAX_HIDDEN_COINS EQU 16

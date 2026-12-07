; PrintText shares the option-cursor scratch RAM. Preserve the row on the
; stack, then rebuild the cursor choices from the synchronized saved options.
ShowOptionDescription::
	ld a, [wTopMenuItemY]
	ld b, a
	push bc
	; Value rows 2, 4, ... map directly to two-byte pointer offsets.
	sub 2
	ld e, a
	ld d, 0
	ld hl, .descriptions
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	push hl
	call .waitRelease
	pop hl
	ld a, [wStatusFlags5]
	push af
	res BIT_NO_TEXT_DELAY, a
	ld [wStatusFlags5], a
	call PrintText
	pop af
	ld [wStatusFlags5], a
	call .waitRelease
	pop bc
	push bc
	call SetCursorPositionsFromOptions
	call DrawOptionsPage
	pop bc
	ld a, b
	ld [wTopMenuItemY], a
	jp DrawSelectedOptionValues
.waitRelease
	call DelayFrame
	call Joypad
	ldh a, [hJoyHeld]
	and PAD_A | PAD_B
	jr nz, .waitRelease
	ret
.descriptions
	dw .textSpeed, .autoSave, .autoRun, .nicknames, .animation, .style
.textSpeed
	text "Sets text speed."
	line "Fast also skips"
	cont "field prompts."
	prompt
.animation
	text "Turns battle move"
	line "animations on"
	cont "or off."
	prompt
.autoSave
	text "Saves on map entry"
	line "with no prompt."
	cont "Overwrites save."
	prompt
.style
	text "Shift offers swaps"
	line "when foes faint."
	cont "Set skips swaps."
	prompt
.nicknames
	text "Show: nicknames."
	line "Hide: species;"
	cont "skips nicknaming."
	prompt
.autoRun
	text "Run by default."
	line "Hold B to slow"
	cont "down, even on"
	cont "bike or water."
	prompt

	.section	.text,"ax",@progbits
	.assume	ADL = 1
	.file	"llvm-link"
	.section	.text._main,"ax",@progbits
	.globl	_main                           ; -- Begin function main
	.type	_main,@function
_main:                                  ; @main
; %bb.0:
	ld	hl, -172
	call	__frameset
	ld	de, 2097152
	ld	iyl, -63
	ld	h, 65
	ld	bc, -8388608
	ld	l, 63
	ld	(_win.0), de
	ld	a, iyl
	ld	(_win.0+3), a
	ld	(_win.1), de
	ld	a, h
	ld	(_win.1+3), a
	ld	(_win.2), bc
	ld	a, l
	ld	(_win.2+3), a
	ld	(_win.3), de
	ld	a, iyl
	ld	(_win.3+3), a
	ld	(_win.4), de
	ld	a, h
	ld	(_win.4+3), a
	ld	(_win.5), bc
	ld	a, l
	ld	(_win.5+3), a
	ld	hl, _saved_x
	push	hl
	ld	hl, _.str
	push	hl
	call	_os_GetRealVar
	pop	hl
	pop	hl
	ld	hl, _saved_y
	push	hl
	ld	hl, _.str.1
	push	hl
	call	_os_GetRealVar
	pop	hl
	pop	hl
	call	_gfx_Begin
	ld.sis	hl, 28539
	ld	iy, -1900030
	ld	(iy), l
	ld	(iy + 1), h
	ld.sis	hl, 24311
	ld	iy, -1900028
	ld	(iy), l
	ld	(iy + 1), h
	ld.sis	hl, 0
	ld	iy, -1900026
	ld	(iy), l
	ld	(iy + 1), h
	ld.sis	hl, 27
	ld	iy, -1900024
	ld	(iy), l
	ld	(iy + 1), h
	ld.sis	hl, 22335
	ld	iy, -1900022
	ld	(iy), l
	ld	(iy + 1), h
	ld.sis	hl, 25600
	ld	iy, -1900020
	ld	(iy), l
	ld	(iy + 1), h
	ld.sis	hl, 15855
	ld	iy, -1900018
	ld	(iy), l
	ld	(iy + 1), h
	ld	hl, 1
	push	hl
	call	_gfx_SetDraw
	pop	hl
	or	a, a
	sbc	hl, hl
	push	hl
	ld	hl, _.str.2
	push	hl
	call	_os_GetEquationData
	pop	de
	pop	de
	push	hl
	pop	de
	add	hl, bc
	or	a, a
	sbc	hl, bc
	jr	z, .LBB0_2
; %bb.1:
	ex	de, hl
	ld	hl, (hl)
	add.sis	hl, bc
	or	a, a
	sbc.sis	hl, bc
	jr	nz, .LBB0_3
	.local	.LBB0_2
.LBB0_2:
	ld	hl, _.str.3
	ld	de, _.str.4
	push	de
	push	hl
	call	_show_halt
	jp	.LBB0_220
	.local	.LBB0_3
.LBB0_3:
	lea	hl, ix - 18
	ld	(ix - 120), hl
	lea	hl, ix - 22
	ld	de, -132
	lea	iy, ix + 0
	add	iy, de
	ld	(iy + 0), hl
	lea	hl, ix - 38
	lea	de, ix - 70
	ld	bc, -152
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), de
	lea	de, ix - 80
	ld	bc, -141
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), de
	lea	de, ix - 38
	ld	bc, -164
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), de
	ld	(ix - 126), hl
	inc	hl
	ld	de, -155
	lea	iy, ix + 0
	add	iy, de
	ld	(iy + 0), hl
	ld	iyl, 0
	or	a, a
	sbc	hl, hl
	ex	de, hl
	ld	iyh, e
	ex	de, hl
	ld	l, -10
	ld	(ix - 99), l
	ld	(ix - 98), h
                                        ; implicit-def: $a
                                        ; kill: killed $a
	ld	de, -149
	lea	hl, ix + 0
	add	hl, de
	push	af
	ld	a, iyh
	ld	(hl), a
	pop	af
	.local	.LBB0_4
.LBB0_4:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_5 Depth 2
                                        ;       Child Loop BB0_7 Depth 3
                                        ;         Child Loop BB0_19 Depth 4
                                        ;     Child Loop BB0_34 Depth 2
                                        ;     Child Loop BB0_41 Depth 2
                                        ;     Child Loop BB0_50 Depth 2
                                        ;       Child Loop BB0_52 Depth 3
                                        ;     Child Loop BB0_59 Depth 2
                                        ;       Child Loop BB0_71 Depth 3
                                        ;         Child Loop BB0_72 Depth 4
                                        ;           Child Loop BB0_75 Depth 5
                                        ;             Child Loop BB0_95 Depth 6
                                        ;             Child Loop BB0_97 Depth 6
                                        ;             Child Loop BB0_102 Depth 6
                                        ;             Child Loop BB0_105 Depth 6
                                        ;             Child Loop BB0_109 Depth 6
                                        ;           Child Loop BB0_122 Depth 5
	ld	a, (_grid_cols)
	ld	c, a
	ld	(ix - 94), c
	ld	a, (_grid_rows)
	ld	l, a
	ld	(ix - 102), l
	ld	a, c
	ld	(_grid.4), a
	ld	a, l
	ld	(_grid.5), a
	ld	bc, (_win.1)
	ld	a, (_win.1+3)
	ld	d, a
	ld	hl, (_win.0)
	ld	(ix - 88), hl
	ld	a, (_win.0+3)
	ld	e, a
	ld	(ix - 91), e
	ld	a, d
	call	__fsub
	ld	(ix - 97), bc
	ld	e, a
	push	af
	ld	a, iyl
	ld	(ix - 85), a
	pop	af
	ld	bc, (ix - 87)
	ld	b, iyl
	ld	c, (ix - 94)                    ; 1-byte Folded Reload
	ld	a, iyh
	call	__ultof
	push	bc
	pop	hl
	ld	d, a
	ld	bc, (ix - 97)
	ld	a, e
	ld	e, d
	call	__fdiv
	ld	(ix - 105), bc
	ld	(ix - 108), a
	ld	(_grid.2), bc
	ld	(_grid.2+3), a
	ld	bc, (_win.4)
	ld	a, (_win.4+3)
	ld	e, a
	ld	hl, (_win.3)
	ld	(ix - 94), hl
	ld	a, (_win.3+3)
	ld	d, a
	ld	(ix - 97), d
	ld	a, e
	ld	e, d
	call	__fsub
	ld	(ix - 111), bc
	ld	e, a
	push	af
	ld	a, iyl
	ld	(ix - 84), a
	pop	af
	ld	bc, (ix - 86)
	ld	b, iyl
	ld	c, (ix - 102)                   ; 1-byte Folded Reload
	ld	a, iyh
	call	__ultof
	push	bc
	pop	hl
	ld	d, a
	ld	bc, (ix - 111)
	ld	a, e
	ld	e, d
	call	__fdiv
	push	bc
	pop	iy
	ld	d, a
	ld	(_grid.3), iy
	ld	(_grid.3+3), a
	ld	bc, (ix - 105)
	ld	a, (ix - 108)                   ; 1-byte Folded Reload
	or	a, a
	sbc	hl, hl
	ld	e, 63
	call	__fmul
	push	bc
	pop	hl
	ld	e, a
	ld	bc, (ix - 88)
	ld	a, (ix - 91)                    ; 1-byte Folded Reload
	call	__fadd
	ld	(_grid.0), bc
	ld	(_grid.0+3), a
	lea	bc, iy + 0
	ld	a, d
	or	a, a
	sbc	hl, hl
	ld	e, 63
	call	__fmul
	push	bc
	pop	hl
	ld	e, a
	ld	bc, (ix - 94)
	ld	a, (ix - 97)                    ; 1-byte Folded Reload
	call	__fadd
	ld	(_grid.1), bc
	ld	(_grid.1+3), a
	or	a, a
	sbc	hl, hl
	push	hl
	call	_gfx_SetDraw
	pop	hl
	ld	hl, 240
	push	hl
	ld	hl, 320
	push	hl
	or	a, a
	sbc	hl, hl
	push	hl
	push	hl
	call	_gfx_SetClipRegion
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	hl, _.str.9
	push	hl
	call	_draw_status
	pop	hl
	xor	a, a
	ld	(_spin_step), a
	call	_busy_step
	ld	iy, 0
	ld	bc, 0
	.local	.LBB0_5
.LBB0_5:                                ;   Parent Loop BB0_4 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB0_7 Depth 3
                                        ;         Child Loop BB0_19 Depth 4
	ld	a, (_grid.5)
	push	bc
	pop	de
	ld	e, a
	lea	hl, iy + 0
	or	a, a
	sbc	hl, de
	jp	nc, .LBB0_25
; %bb.6:                                ;   in Loop: Header=BB0_5 Depth=2
	ld	(ix - 91), iy
	push	iy
	call	_grid_y
	ld	(ix - 97), hl
                                        ; kill: def $e killed $e def $ude
	ld	(ix - 102), de
	pop	hl
	ld	iy, 0
	.local	.LBB0_7
.LBB0_7:                                ;   Parent Loop BB0_4 Depth=1
                                        ;     Parent Loop BB0_5 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_19 Depth 4
	ld	a, (_grid.4)
	ld	bc, 0
	push	bc
	pop	de
	ld	e, a
	lea	hl, iy + 0
	or	a, a
	sbc	hl, de
	jp	nc, .LBB0_24
; %bb.8:                                ;   in Loop: Header=BB0_7 Depth=3
	ld	(ix - 94), iy
	push	iy
	call	_grid_x
                                        ; kill: def $e killed $e def $ude
	pop	bc
	push	de
	push	hl
	ld	de, -152
	lea	iy, ix + 0
	add	iy, de
	ld	hl, (iy + 0)
	push	hl
	call	_os_FloatToReal
	pop	hl
	pop	hl
	pop	hl
	ld	hl, (ix - 102)
	push	hl
	ld	hl, (ix - 97)
	push	hl
	ld	de, -164
	lea	iy, ix + 0
	add	iy, de
	ld	hl, (iy + 0)
	push	hl
	call	_os_FloatToReal
	pop	hl
	pop	hl
	pop	hl
	ld	de, -152
	lea	iy, ix + 0
	add	iy, de
	ld	hl, (iy + 0)
	push	hl
	ld	hl, _.str
	push	hl
	call	_os_SetRealVar
	pop	hl
	pop	hl
	ld	de, -164
	lea	iy, ix + 0
	add	iy, de
	ld	hl, (iy + 0)
	push	hl
	ld	hl, _.str.1
	push	hl
	call	_os_SetRealVar
	pop	hl
	pop	hl
	ld	hl, _.str.2
	push	hl
	call	_os_EvalVar
	ex	de, hl
	pop	hl
	sbc	hl, hl
	adc	hl, de
	jp	nz, .LBB0_18
; %bb.9:                                ;   in Loop: Header=BB0_7 Depth=3
	pea	ix - 18
	call	_os_GetAnsData
	ex	de, hl
	pop	hl
	sbc	hl, hl
	adc	hl, de
	jp	z, .LBB0_21
; %bb.10:                               ;   in Loop: Header=BB0_7 Depth=3
	ld	a, (ix - 18)
	or	a, a
	jp	nz, .LBB0_21
; %bb.11:                               ;   in Loop: Header=BB0_7 Depth=3
	push	de
	call	_os_RealToFloat
	push	hl
	pop	bc
                                        ; kill: def $e killed $e def $ude
	pop	hl
	or	a, a
	ld	hl, 0
	ld	(ix - 105), hl
	ld	a, h
	ld	(ix - 88), a                    ; 1-byte Folded Spill
	jp	c, .LBB0_22
; %bb.12:                               ;   in Loop: Header=BB0_7 Depth=3
	ld	(ix - 108), de
	push	de
	ld	(ix - 111), bc
	push	bc
	call	_fabsf
	push	hl
	pop	bc
	ld	a, e
	pop	hl
	pop	hl
	ld	hl, 6512553
	ld	e, 88
	call	__fcmp
	jp	p, .LBB0_23
; %bb.13:                               ;   in Loop: Header=BB0_7 Depth=3
	or	a, a
	sbc	hl, hl
	ld	e, h
	ld	bc, (ix - 111)
	ld	iy, (ix - 108)
	ld	a, iyl
	call	__fcmp
	ld	a, 1
	jp	m, .LBB0_15
; %bb.14:                               ;   in Loop: Header=BB0_7 Depth=3
	ld	a, 0
	.local	.LBB0_15
.LBB0_15:                               ;   in Loop: Header=BB0_7 Depth=3
	bit	0, a
	bit	0, a
	ld	a, 63
	ld	hl, 0
	jr	nz, .LBB0_17
; %bb.16:                               ;   in Loop: Header=BB0_7 Depth=3
	ld	a, -65
	.local	.LBB0_17
.LBB0_17:                               ;   in Loop: Header=BB0_7 Depth=3
	ld	(ix - 105), hl
	ld	(ix - 88), e                    ; 1-byte Folded Spill
	ld	de, -8388608
	ex	de, hl
	jr	.LBB0_22
	.local	.LBB0_18
.LBB0_18:                               ;   in Loop: Header=BB0_7 Depth=3
	ld	(ix - 88), de
	ld	iy, 0
	ld	bc, 1
	.local	.LBB0_19
.LBB0_19:                               ;   Parent Loop BB0_4 Depth=1
                                        ;     Parent Loop BB0_5 Depth=2
                                        ;       Parent Loop BB0_7 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ld	(ix - 105), iy
	ld	de, 3
	add	iy, de
	lea	hl, iy + 0
	ld	de, 15
	or	a, a
	sbc	hl, de
	jp	z, .LBB0_26
; %bb.20:                               ;   in Loop: Header=BB0_19 Depth=4
	ld	hl, _is_math_error.math_errors
	ld	de, (ix - 105)
	add	hl, de
	ld	a, (hl)
	ld	hl, (ix - 88)
	xor	a, l
	ld	l, a
	ld	e, 127
	ld	a, l
	and	a, e
	ld	l, a
	or	a, a
	jr	nz, .LBB0_19
	.local	.LBB0_21
.LBB0_21:                               ;   in Loop: Header=BB0_7 Depth=3
	or	a, a
	sbc	hl, hl
	push	hl
	pop	de
	ld	(ix - 105), de
	xor	a, a
	ld	(ix - 88), a                    ; 1-byte Folded Spill
	.local	.LBB0_22
.LBB0_22:                               ; %.loopexit40
                                        ;   in Loop: Header=BB0_7 Depth=3
	ex	de, hl
	ld	hl, (ix - 91)
	ld	bc, 320
	call	__imulu
	push	hl
	pop	bc
	ld	iy, _field
	add	iy, bc
	ld	hl, (ix - 94)
	add	hl, hl
	add	hl, hl
	add	hl, hl
	push	hl
	pop	bc
	add	iy, bc
	ld	hl, (ix - 105)
	ld	(iy), hl
	ld	l, (ix - 88)
	ld	(iy + 3), l
	ld	(iy + 4), de
	ld	(iy + 7), a
	call	_busy_step
	ld	iy, (ix - 94)
	inc	iy
	jp	.LBB0_7
	.local	.LBB0_23
.LBB0_23:                               ;   in Loop: Header=BB0_7 Depth=3
	ld	bc, (ix - 111)
	ld	de, (ix - 108)
	ld	a, e
	push	bc
	pop	hl
                                        ; kill: def $e killed $e killed $ude
	call	__fmul
	ld	hl, -8388608
	ld	e, 63
	call	__fadd
	ld	l, a
	push	hl
	push	bc
	call	_sqrtf
	pop	bc
	pop	bc
	ld	bc, -8388608
	ld	a, 63
	call	__fdiv
	ld	(ix - 105), bc
	ld	(ix - 88), a                    ; 1-byte Folded Spill
	ld	bc, (ix - 111)
	ld	iy, (ix - 108)
	ld	a, iyl
	call	__fdiv
	push	bc
	pop	hl
	jp	.LBB0_22
	.local	.LBB0_24
.LBB0_24:                               ;   in Loop: Header=BB0_5 Depth=2
	ld	iy, (ix - 91)
	inc	iy
	jp	.LBB0_5
	.local	.LBB0_25
.LBB0_25:                               ;   in Loop: Header=BB0_4 Depth=1
	or	a, a
	sbc	hl, hl
	ld	(ix - 88), hl
	ld	bc, 1
	.local	.LBB0_26
.LBB0_26:                               ; %.loopexit39
                                        ;   in Loop: Header=BB0_4 Depth=1
	push	bc
	call	_gfx_SetDraw
	pop	hl
	ld	hl, (ix - 88)
	add	hl, bc
	or	a, a
	sbc	hl, bc
	jp	nz, .LBB0_213
; %bb.27:                               ;   in Loop: Header=BB0_4 Depth=1
	ld	hl, 240
	push	hl
	ld	hl, 320
	push	hl
	or	a, a
	sbc	hl, hl
	push	hl
	push	hl
	call	_gfx_SetClipRegion
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	hl, 1
	push	hl
	call	_gfx_FillScreen
	pop	hl
	ld	hl, _.str.6
	push	hl
	call	_draw_status
	pop	hl
	ld	hl, 5
	push	hl
	inc	hl
	push	hl
	ld	hl, _.str.7
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	ld	hl, 18
	push	hl
	ld	hl, 6
	push	hl
	ld	hl, _.str.8
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	ld	hl, 255
	push	hl
	call	_gfx_SetColor
	pop	hl
	ld	hl, 165
	push	hl
	ld	hl, 265
	push	hl
	ld	hl, 52
	push	hl
	ld	hl, 27
	push	hl
	call	_gfx_FillRectangle_NoClip
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	hl, 217
	push	hl
	ld	hl, 292
	push	hl
	ld	hl, 52
	push	hl
	ld	hl, 27
	push	hl
	call	_gfx_SetClipRegion
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	or	a, a
	sbc	hl, hl
	push	hl
	push	hl
	call	_to_px
	ld	(ix - 111), hl
	pop	hl
	pop	hl
	or	a, a
	sbc	hl, hl
	push	hl
	push	hl
	call	_to_py
	ld	(ix - 114), hl
	pop	hl
	pop	hl
	ld	hl, (_win.3)
	ld	(ix - 94), hl
	ld	a, (_win.3+3)
	ld	(ix - 97), a                    ; 1-byte Folded Spill
	ld	hl, (_win.4)
	ld	(ix - 105), hl
	ld	a, (_win.4+3)
	ld	(ix - 108), a                   ; 1-byte Folded Spill
	ld	hl, (_win.0)
	ld	(ix - 88), hl
	ld	a, (_win.0+3)
	ld	(ix - 91), a                    ; 1-byte Folded Spill
	ld	hl, (_win.1)
	ld	a, (_win.1+3)
	ld	e, a
	ld	bc, 0
	xor	a, a
	call	__fcmp
	ld	a, -1
	jp	p, .LBB0_29
; %bb.28:                               ;   in Loop: Header=BB0_4 Depth=1
	ld	a, 0
	.local	.LBB0_29
.LBB0_29:                               ;   in Loop: Header=BB0_4 Depth=1
	ld	(ix - 102), a
	ld	hl, 3
	push	hl
	call	_gfx_SetColor
	pop	hl
	ld	iy, 0
	lea	hl, iy + 0
	ld	d, iyh
	ld	e, d
	ld	bc, (ix - 94)
	ld	a, (ix - 97)                    ; 1-byte Folded Reload
	call	__fcmp
	jp	m, .LBB0_36
; %bb.30:                               ;   in Loop: Header=BB0_4 Depth=1
	ld	hl, (ix - 105)
	ld	e, (ix - 108)                   ; 1-byte Folded Reload
	lea	bc, iy + 0
	ld	a, d
	call	__fcmp
	jp	m, .LBB0_36
; %bb.31:                               ;   in Loop: Header=BB0_4 Depth=1
	ld	de, (ix - 114)
	push	de
	ld	hl, 291
	push	hl
	push	de
	ld	hl, 27
	push	hl
	call	_gfx_Line
	ld	iy, 0
	ld	d, iyh
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	bc, (_win.2)
	ld	a, (_win.2+3)
	lea	hl, iy + 0
	ld	e, d
	ld	(ix - 105), bc
	ld	(ix - 108), a                   ; 1-byte Folded Spill
	call	__fcmp
	jp	p, .LBB0_36
; %bb.32:                               ;   in Loop: Header=BB0_4 Depth=1
	ld	bc, (_win.0)
	ld	a, (_win.0+3)
	ld	hl, (ix - 105)
	ld	e, (ix - 108)                   ; 1-byte Folded Reload
	call	__fdiv
	ld	l, a
	push	hl
	push	bc
	call	_ceilf
	push	hl
	pop	bc
	ld	a, e
	pop	hl
	pop	hl
	call	__ftol
	ld	(ix - 94), bc
	ld	(ix - 97), a                    ; 1-byte Folded Spill
	ld	bc, (_win.1)
	ld	a, (_win.1+3)
	ld	hl, (ix - 105)
	ld	e, (ix - 108)                   ; 1-byte Folded Reload
	call	__fdiv
	ld	l, a
	push	hl
	push	bc
	call	_floorf
	ld	iy, 0
	ld	d, iyh
	push	hl
	pop	bc
	ld	a, e
	pop	hl
	pop	hl
	call	__ftol
	ld	(ix - 105), bc
	push	bc
	pop	hl
	ld	(ix - 108), a                   ; 1-byte Folded Spill
	ld	e, a
	ld	bc, (ix - 94)
	ld	a, (ix - 97)                    ; 1-byte Folded Reload
	call	__lsub
	ld	bc, 132
	ld	a, d
	call	__lcmps
	call	pe, __setflag
	jp	p, .LBB0_36
; %bb.33:                               ;   in Loop: Header=BB0_4 Depth=1
	ld	hl, (ix - 114)
	push	hl
	pop	iy
	ld	bc, -2
	add	iy, bc
	ld	(ix - 117), iy
	ld	bc, 2
	add	hl, bc
	ld	(ix - 114), hl
	ld	bc, (ix - 94)
	ld	a, (ix - 97)                    ; 1-byte Folded Reload
	.local	.LBB0_34
.LBB0_34:                               ;   Parent Loop BB0_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ld	hl, (ix - 105)
	ld	e, (ix - 108)                   ; 1-byte Folded Reload
	ld	(ix - 94), bc
	ld	(ix - 97), a                    ; 1-byte Folded Spill
	call	__lcmps
	call	pe, __setflag
	ld	iy, 0
	jp	m, .LBB0_36
; %bb.35:                               ;   in Loop: Header=BB0_34 Depth=2
	ld	bc, (ix - 94)
	ld	a, (ix - 97)                    ; 1-byte Folded Reload
	call	__ltof
	push	bc
	pop	hl
	ld	e, a
	ld	bc, (_win.2)
	ld	a, (_win.2+3)
	call	__fmul
	ld	l, a
	push	hl
	push	bc
	call	_to_px
	pop	de
	pop	de
	ld	de, (ix - 114)
	push	de
	push	hl
	ld	de, (ix - 117)
	push	de
	push	hl
	call	_gfx_Line
	ld	d, 0
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	hl, (ix - 94)
	ld	e, (ix - 97)                    ; 1-byte Folded Reload
	ld	bc, 1
	ld	a, d
	call	__ladd
	push	hl
	pop	bc
	ld	a, e
	jr	.LBB0_34
	.local	.LBB0_36
.LBB0_36:                               ; %.loopexit43
                                        ;   in Loop: Header=BB0_4 Depth=1
	lea	hl, iy + 0
	ld	e, d
	ld	bc, (ix - 88)
	ld	a, (ix - 91)                    ; 1-byte Folded Reload
	call	__fcmp
	jp	m, .LBB0_43
; %bb.37:                               ; %.loopexit43
                                        ;   in Loop: Header=BB0_4 Depth=1
	bit	0, (ix - 102)                   ; 1-byte Folded Reload
	jp	z, .LBB0_43
; %bb.38:                               ;   in Loop: Header=BB0_4 Depth=1
	ld	hl, 216
	push	hl
	ld	de, (ix - 111)
	push	de
	ld	hl, 52
	push	hl
	push	de
	call	_gfx_Line
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	iy, (_win.5)
	ld	a, (_win.5+3)
	ld	d, a
	or	a, a
	sbc	hl, hl
	ld	e, h
	lea	bc, iy + 0
	call	__fcmp
	jp	p, .LBB0_43
; %bb.39:                               ;   in Loop: Header=BB0_4 Depth=1
	ld	bc, (_win.3)
	ld	a, (_win.3+3)
	lea	hl, iy + 0
	ld	e, d
	call	__fdiv
	ld	l, a
	push	hl
	push	bc
	ld	(ix - 97), iy
	ld	(ix - 94), d                    ; 1-byte Folded Spill
	call	_ceilf
	push	hl
	pop	bc
	ld	a, e
	pop	hl
	pop	hl
	call	__ftol
	ld	(ix - 88), bc
	ld	(ix - 91), a                    ; 1-byte Folded Spill
	ld	bc, (_win.4)
	ld	a, (_win.4+3)
	ld	hl, (ix - 97)
	ld	e, (ix - 94)                    ; 1-byte Folded Reload
	call	__fdiv
	ld	l, a
	push	hl
	push	bc
	call	_floorf
	ld	d, (ix - 91)                    ; 1-byte Folded Reload
	push	hl
	pop	bc
	ld	a, e
	pop	hl
	pop	hl
	call	__ftol
	ld	(ix - 94), bc
	push	bc
	pop	hl
	ld	(ix - 97), a                    ; 1-byte Folded Spill
	ld	e, a
	ld	bc, (ix - 88)
	ld	a, d
	call	__lsub
	ld	bc, 82
	xor	a, a
	call	__lcmps
	call	pe, __setflag
	jp	p, .LBB0_43
; %bb.40:                               ;   in Loop: Header=BB0_4 Depth=1
	ld	hl, (ix - 111)
	push	hl
	pop	iy
	ld	a, d
	ld	de, -2
	add	iy, de
	ld	(ix - 102), iy
	ld	de, 2
	add	hl, de
	ld	d, a
	ld	(ix - 111), hl
	.local	.LBB0_41
.LBB0_41:                               ;   Parent Loop BB0_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ld	hl, (ix - 94)
	ld	e, (ix - 97)                    ; 1-byte Folded Reload
	ld	bc, (ix - 88)
	ld	a, d
	call	__lcmps
	call	pe, __setflag
	jp	m, .LBB0_43
; %bb.42:                               ;   in Loop: Header=BB0_41 Depth=2
	ld	bc, (ix - 88)
	ld	a, d
	call	__ltof
	push	bc
	pop	hl
	ld	e, a
	ld	bc, (_win.5)
	ld	a, (_win.5+3)
	call	__fmul
	ld	l, a
	push	hl
	push	bc
	ld	(ix - 91), d                    ; 1-byte Folded Spill
	call	_to_py
	pop	de
	pop	de
	push	hl
	ld	de, (ix - 111)
	push	de
	push	hl
	ld	hl, (ix - 102)
	push	hl
	call	_gfx_Line
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	hl, (ix - 88)
	ld	e, (ix - 91)                    ; 1-byte Folded Reload
	ld	bc, 1
	xor	a, a
	call	__ladd
	ld	(ix - 88), hl
	ld	d, e
	jr	.LBB0_41
	.local	.LBB0_43
.LBB0_43:                               ; %.loopexit42
                                        ;   in Loop: Header=BB0_4 Depth=1
	ld	hl, (_grid.2)
	ld	a, (_grid.2+3)
	ld	e, a
	ld	bc, (_grid.3)
	ld	a, (_grid.3+3)
	call	__fcmp
	ld	d, 1
	jp	m, .LBB0_45
; %bb.44:                               ; %.loopexit42
                                        ;   in Loop: Header=BB0_4 Depth=1
	ld	d, 0
	.local	.LBB0_45
.LBB0_45:                               ; %.loopexit42
                                        ;   in Loop: Header=BB0_4 Depth=1
	bit	0, d
	jr	nz, .LBB0_47
; %bb.46:                               ; %.loopexit42
                                        ;   in Loop: Header=BB0_4 Depth=1
	push	bc
	pop	hl
	.local	.LBB0_47
.LBB0_47:                               ; %.loopexit42
                                        ;   in Loop: Header=BB0_4 Depth=1
	bit	0, d
	jr	nz, .LBB0_49
; %bb.48:                               ; %.loopexit42
                                        ;   in Loop: Header=BB0_4 Depth=1
	ld	e, a
	.local	.LBB0_49
.LBB0_49:                               ; %.loopexit42
                                        ;   in Loop: Header=BB0_4 Depth=1
	push	hl
	pop	bc
	ld	a, e
	ld	hl, 5033165
	ld	e, 63
	call	__fmul
	or	a, a
	sbc	hl, hl
	call	__fmul
	ld	(ix - 97), bc
	ld	(ix - 102), a                   ; 1-byte Folded Spill
	ld	hl, 4
	push	hl
	call	_gfx_SetColor
	pop	hl
	ld	bc, (ix - 97)
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	call	__fneg
	ld	de, -138
	lea	iy, ix + 0
	add	iy, de
	ld	(iy + 0), bc
	ld	de, -142
	lea	iy, ix + 0
	add	iy, de
	ld	(iy + 0), a                     ; 1-byte Folded Spill
	ld	hl, _field+4
	ld	(ix - 88), hl
	ld	bc, 0
	.local	.LBB0_50
.LBB0_50:                               ;   Parent Loop BB0_4 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB0_52 Depth 3
	ld	a, (_grid.5)
	ld	de, 0
	ld	e, a
	push	bc
	pop	hl
	or	a, a
	sbc	hl, de
	jp	nc, .LBB0_58
; %bb.51:                               ;   in Loop: Header=BB0_50 Depth=2
	ld	de, -129
	lea	iy, ix + 0
	add	iy, de
	ld	(iy + 0), bc
	push	bc
	call	_grid_y
	ld	(ix - 111), hl
	ld	(ix - 114), e                   ; 1-byte Folded Spill
	pop	hl
	ld	a, (_grid.4)
	ld	d, 0
	ld	iyl, d
	ex	de, hl
	ld	e, iyl
	ex	de, hl
	ld	(ix - 94), hl
	ld	hl, (ix - 88)
	ld	(ix - 91), hl
	ld	de, 0
	.local	.LBB0_52
.LBB0_52:                               ;   Parent Loop BB0_4 Depth=1
                                        ;     Parent Loop BB0_50 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ld	bc, 0
	ld	c, a
	push	de
	pop	hl
	or	a, a
	sbc	hl, bc
	jp	nc, .LBB0_57
; %bb.53:                               ;   in Loop: Header=BB0_52 Depth=3
	ld	(ix - 108), a                   ; 1-byte Folded Spill
	ld	bc, -135
	lea	hl, ix + 0
	add	hl, bc
	ld	(hl), de
	ld	a, iyl
	ld	iy, (ix - 91)
	ld	bc, (iy - 4)
	ld	e, (iy - 1)
	ld	hl, (iy)
	ld	(ix - 105), hl
	ld	d, (iy + 3)
	ld	(ix - 117), bc
	push	bc
	pop	hl
	ld	(ix - 123), e                   ; 1-byte Folded Spill
	ld	bc, 0
	ld	iyl, a
	call	__fcmp
	jr	nz, .LBB0_55
; %bb.54:                               ;   in Loop: Header=BB0_52 Depth=3
	ld	hl, (ix - 105)
	ld	e, d
	ld	bc, 0
	ld	a, iyl
	call	__fcmp
	jp	z, .LBB0_56
	.local	.LBB0_55
.LBB0_55:                               ;   in Loop: Header=BB0_52 Depth=3
	ld	hl, (ix - 94)
	push	hl
	ld	(ix - 108), d                   ; 1-byte Folded Spill
	call	_grid_x
	push	hl
	pop	iy
	ld	bc, -167
	lea	hl, ix + 0
	add	hl, bc
	ld	(hl), iy
	ld	d, e
	dec	bc
	lea	hl, ix + 0
	add	hl, bc
	ld	(hl), d
	pop	hl
	ld	bc, (ix - 97)
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	hl, (ix - 117)
	ld	e, (ix - 123)                   ; 1-byte Folded Reload
	call	__fmul
	lea	hl, iy + 0
	ld	e, d
	call	__fadd
	ld	de, -145
	lea	iy, ix + 0
	add	iy, de
	ld	(iy + 0), bc
	ld	l, a
	ld	de, -148
	lea	iy, ix + 0
	add	iy, de
	ld	(iy + 0), hl
	ld	bc, (ix - 97)
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	hl, (ix - 105)
	ld	e, (ix - 108)                   ; 1-byte Folded Reload
	call	__fmul
	ld	hl, (ix - 111)
	ld	e, (ix - 114)                   ; 1-byte Folded Reload
	call	__fadd
	ld	de, -158
	lea	iy, ix + 0
	add	iy, de
	ld	(iy + 0), bc
	ld	l, a
	ld	de, -161
	lea	iy, ix + 0
	add	iy, de
	ld	(iy + 0), hl
	ld	de, -138
	lea	hl, ix + 0
	add	hl, de
	ld	iy, (hl)
	lea	bc, iy + 0
	push	ix
	lea	ix, ix - 128
	ld	d, (ix - 14)                    ; 1-byte Folded Reload
	pop	ix
	ld	a, d
	ld	hl, (ix - 117)
	ld	e, (ix - 123)                   ; 1-byte Folded Reload
	call	__fmul
	push	ix
	lea	ix, ix - 128
	ld	hl, (ix - 39)
	pop	ix
	push	ix
	lea	ix, ix - 128
	ld	e, (ix - 40)                    ; 1-byte Folded Reload
	pop	ix
	call	__fadd
	ld	(ix - 117), bc
	ld	l, a
	ld	(ix - 123), hl
	lea	bc, iy + 0
	ld	a, d
	ld	hl, (ix - 105)
	ld	e, (ix - 108)                   ; 1-byte Folded Reload
	call	__fmul
	ld	hl, (ix - 111)
	ld	e, (ix - 114)                   ; 1-byte Folded Reload
	call	__fadd
	ld	(ix - 108), bc
	ld	l, a
	ld	de, -167
	lea	iy, ix + 0
	add	iy, de
	ld	(iy + 0), hl
	ld	de, -148
	lea	iy, ix + 0
	add	iy, de
	ld	hl, (iy + 0)
	push	hl
	ld	de, -145
	lea	iy, ix + 0
	add	iy, de
	ld	hl, (iy + 0)
	push	hl
	call	_to_px
	ld	(ix - 105), hl
	pop	hl
	pop	hl
	ld	de, -161
	lea	iy, ix + 0
	add	iy, de
	ld	hl, (iy + 0)
	push	hl
	ld	de, -158
	lea	iy, ix + 0
	add	iy, de
	ld	hl, (iy + 0)
	push	hl
	call	_to_py
	ld	de, -145
	lea	iy, ix + 0
	add	iy, de
	ld	(iy + 0), hl
	pop	hl
	pop	hl
	ld	hl, (ix - 123)
	push	hl
	ld	hl, (ix - 117)
	push	hl
	call	_to_px
	ld	(ix - 117), hl
	pop	hl
	pop	hl
	ld	de, -167
	lea	iy, ix + 0
	add	iy, de
	ld	hl, (iy + 0)
	push	hl
	ld	hl, (ix - 108)
	push	hl
	call	_to_py
	pop	de
	pop	de
	push	hl
	ld	hl, (ix - 117)
	push	hl
	ld	de, -145
	lea	iy, ix + 0
	add	iy, de
	ld	hl, (iy + 0)
	push	hl
	ld	hl, (ix - 105)
	push	hl
	call	_gfx_Line
	ld	iyl, 0
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	a, (_grid.4)
	ld	(ix - 108), a                   ; 1-byte Folded Spill
	.local	.LBB0_56
.LBB0_56:                               ;   in Loop: Header=BB0_52 Depth=3
	ld	bc, -135
	lea	hl, ix + 0
	add	hl, bc
	ld	de, (hl)
	inc	de
	ld	a, iyl
	ld	iy, (ix - 91)
	lea	iy, iy + 8
	ld	(ix - 91), iy
	inc	(ix - 94)
	ld	iyl, a
	ld	a, (ix - 108)                   ; 1-byte Folded Reload
	jp	.LBB0_52
	.local	.LBB0_57
.LBB0_57:                               ;   in Loop: Header=BB0_50 Depth=2
	ld	de, -129
	lea	iy, ix + 0
	add	iy, de
	ld	bc, (iy + 0)
	inc	bc
	ld	de, 320
	ld	hl, (ix - 88)
	add	hl, de
	ld	(ix - 88), hl
	jp	.LBB0_50
	.local	.LBB0_58
.LBB0_58:                               ;   in Loop: Header=BB0_4 Depth=1
	call	_gfx_SwapDraw
	xor	a, a
	.local	.LBB0_59
.LBB0_59:                               ;   Parent Loop BB0_4 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB0_71 Depth 3
                                        ;         Child Loop BB0_72 Depth 4
                                        ;           Child Loop BB0_75 Depth 5
                                        ;             Child Loop BB0_95 Depth 6
                                        ;             Child Loop BB0_97 Depth 6
                                        ;             Child Loop BB0_102 Depth 6
                                        ;             Child Loop BB0_105 Depth 6
                                        ;             Child Loop BB0_109 Depth 6
                                        ;           Child Loop BB0_122 Depth 5
	bit	0, a
	jp	nz, .LBB0_212
; %bb.60:                               ;   in Loop: Header=BB0_59 Depth=2
	call	_wait_key
	cp	a, 10
	ld	de, -172
	lea	iy, ix + 0
	push	af
	add	iy, de
	pop	af
	ld	(iy + 0), a
	jr	nz, .LBB0_62
; %bb.61:                               ;   in Loop: Header=BB0_59 Depth=2
	ld	hl, 63
	jr	.LBB0_64
	.local	.LBB0_62
.LBB0_62:                               ;   in Loop: Header=BB0_59 Depth=2
	cp	a, 11
	jr	nz, .LBB0_65
; %bb.63:                               ;   in Loop: Header=BB0_59 Depth=2
	ld	hl, 64
	.local	.LBB0_64
.LBB0_64:                               ;   in Loop: Header=BB0_59 Depth=2
	push	hl
	or	a, a
	sbc	hl, hl
	push	hl
	call	_zoom_window
	pop	hl
	pop	hl
	jr	.LBB0_59
	.local	.LBB0_65
.LBB0_65:                               ;   in Loop: Header=BB0_59 Depth=2
	cp	a, 15
	ld	bc, -149
	lea	iy, ix + 0
	push	af
	add	iy, bc
	pop	af
	ld	e, (iy + 0)                     ; 1-byte Folded Reload
	jp	z, .LBB0_219
; %bb.66:                               ;   in Loop: Header=BB0_59 Depth=2
	ld	bc, -172
	lea	iy, ix + 0
	add	iy, bc
	ld	a, (iy + 0)                     ; 1-byte Folded Reload
	cp	a, 51
	jp	nz, .LBB0_69
; %bb.67:                               ;   in Loop: Header=BB0_59 Depth=2
	ld	bc, (_win.1)
	ld	a, (_win.1+3)
	ld	iyl, a
	ld	hl, (_win.0)
	ld	a, (_win.0+3)
	ld	e, a
	ld	(ix - 94), bc
	ld	(ix - 97), iy
	ld	a, iyl
	ld	(ix - 88), hl
	ld	(ix - 91), de
                                        ; kill: def $e killed $e killed $ude
	call	__fsub
	ld	hl, -8126464
	ld	e, 67
	call	__fdiv
	ld	(ix - 102), bc
	ld	(ix - 105), a                   ; 1-byte Folded Spill
	ld	bc, (_win.4)
	ld	a, (_win.4+3)
	ld	iyl, a
	ld	hl, (_win.3)
	ld	a, (_win.3+3)
	ld	e, a
	ld	(ix - 114), bc
	ld	(ix - 117), iy
	ld	a, iyl
	ld	(ix - 108), hl
	ld	(ix - 111), de
                                        ; kill: def $e killed $e killed $ude
	call	__fsub
	ld	hl, 2359296
	ld	e, 67
	call	__fdiv
	push	bc
	pop	iy
	ld	d, a
	ld	hl, (ix - 102)
	ld	e, (ix - 105)                   ; 1-byte Folded Reload
	call	__fcmp
	jp	p, .LBB0_190
; %bb.68:                               ;   in Loop: Header=BB0_59 Depth=2
	ld	bc, (ix - 94)
	ld	hl, (ix - 97)
	ld	a, l
	ld	hl, (ix - 88)
	ld	(ix - 88), d                    ; 1-byte Folded Spill
	ld	de, (ix - 91)
                                        ; kill: def $e killed $e killed $ude
	call	__fadd
	or	a, a
	sbc	hl, hl
	ld	e, 63
	call	__fmul
	ld	(ix - 94), bc
	ld	d, a
	lea	bc, iy + 0
	ld	a, (ix - 88)                    ; 1-byte Folded Reload
	ld	hl, -8126464
	ld	e, 67
	call	__fmul
	or	a, a
	sbc	hl, hl
	ld	e, 63
	call	__fmul
	push	bc
	pop	hl
	ld	e, a
	ld	iy, (ix - 94)
	lea	bc, iy + 0
	ld	a, d
	call	__fsub
	ld	(ix - 88), bc
	ld	c, a
	ld	(ix - 91), bc
	lea	bc, iy + 0
	ld	a, d
	call	__fadd
	ld	de, (ix - 91)
	ld	(ix - 94), bc
	ld	hl, (ix - 88)
	ld	c, a
	ld	(ix - 97), bc
	jp	.LBB0_192
	.local	.LBB0_69
.LBB0_69:                               ;   in Loop: Header=BB0_59 Depth=2
	cp	a, 52
	jp	nz, .LBB0_197
; %bb.70:                               ;   in Loop: Header=BB0_59 Depth=2
	ld	hl, (_win.0)
	ld	a, (_win.0+3)
	ld	(ix - 70), hl
	ld	(ix - 67), a
	ld	hl, (_win.1)
	ld	a, (_win.1+3)
	ld	(ix - 66), hl
	ld	(ix - 63), a
	ld	hl, (_win.2)
	ld	a, (_win.2+3)
	ld	(ix - 62), hl
	ld	(ix - 59), a
	ld	hl, (_win.3)
	ld	a, (_win.3+3)
	ld	(ix - 58), hl
	ld	(ix - 55), a
	ld	hl, (_win.4)
	ld	a, (_win.4+3)
	ld	(ix - 54), hl
	ld	(ix - 51), a
	ld	hl, (_win.5)
	ld	a, (_win.5+3)
	ld	(ix - 50), hl
	ld	(ix - 47), a
	ld	a, (_grid_cols)
	ld	l, 0
	ld	(ix - 83), l
	ld	bc, (ix - 85)
	ld	b, l
	ld	c, a
	ld	a, e
	call	__ultof
	ld	(ix - 46), bc
	ld	(ix - 43), a
	ld	a, (_grid_rows)
	ld	(ix - 82), l
	ld	bc, (ix - 84)
	ld	b, l
	ld	c, a
	ld	a, e
	call	__ultof
	ld	(ix - 42), bc
	ld	(ix - 39), a
	ld	(ix - 80), l
	ld	e, l
	ld	iyl, e
	xor	a, a
	ld	bc, -148
	lea	hl, ix + 0
	add	hl, bc
	ld	(hl), a                         ; 1-byte Folded Spill
	or	a, a
	sbc	hl, hl
	ld	(ix - 117), hl
	ld	(ix - 94), e                    ; 1-byte Folded Spill
	.local	.LBB0_71
.LBB0_71:                               ; %.loopexit38
                                        ;   Parent Loop BB0_4 Depth=1
                                        ;     Parent Loop BB0_59 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_72 Depth 4
                                        ;           Child Loop BB0_75 Depth 5
                                        ;             Child Loop BB0_95 Depth 6
                                        ;             Child Loop BB0_97 Depth 6
                                        ;             Child Loop BB0_102 Depth 6
                                        ;             Child Loop BB0_105 Depth 6
                                        ;             Child Loop BB0_109 Depth 6
                                        ;           Child Loop BB0_122 Depth 5
	ld	de, -142
	lea	hl, ix + 0
	add	hl, de
	ld	(hl), a                         ; 1-byte Folded Spill
	.local	.LBB0_72
.LBB0_72:                               ; %.loopexit38
                                        ;   Parent Loop BB0_4 Depth=1
                                        ;     Parent Loop BB0_59 Depth=2
                                        ;       Parent Loop BB0_71 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB0_75 Depth 5
                                        ;             Child Loop BB0_95 Depth 6
                                        ;             Child Loop BB0_97 Depth 6
                                        ;             Child Loop BB0_102 Depth 6
                                        ;             Child Loop BB0_105 Depth 6
                                        ;             Child Loop BB0_109 Depth 6
                                        ;           Child Loop BB0_122 Depth 5
	push	af
	ld	a, iyl
	ld	(ix - 102), a                   ; 1-byte Folded Spill
	pop	af
	bit	0, (ix - 94)                    ; 1-byte Folded Reload
	ld	bc, -141
	lea	iy, ix + 0
	push	af
	add	iy, bc
	pop	af
	ld	de, (iy + 0)
	ld	hl, 0
	jr	nz, .LBB0_74
; %bb.73:                               ; %.loopexit38
                                        ;   in Loop: Header=BB0_72 Depth=4
	push	hl
	pop	de
	.local	.LBB0_74
.LBB0_74:                               ; %.loopexit38
                                        ;   in Loop: Header=BB0_72 Depth=4
	ld	bc, -145
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), de
	ld	de, 240
	push	de
	ld	de, 320
	push	de
	push	hl
	push	hl
	call	_gfx_SetClipRegion
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	hl, 255
	push	hl
	call	_gfx_FillScreen
	pop	hl
	ld	hl, _.str.21
	push	hl
	call	_draw_status
	pop	hl
	ld	hl, 2
	push	hl
	push	hl
	call	_gfx_SetTextScale
	pop	hl
	pop	hl
	or	a, a
	sbc	hl, hl
	ld	de, -148
	lea	iy, ix + 0
	add	iy, de
	ld	l, (iy + 0)                     ; 1-byte Folded Reload
	ld	(ix - 114), hl
	ld	iy, 0
	.local	.LBB0_75
.LBB0_75:                               ;   Parent Loop BB0_4 Depth=1
                                        ;     Parent Loop BB0_59 Depth=2
                                        ;       Parent Loop BB0_71 Depth=3
                                        ;         Parent Loop BB0_72 Depth=4
                                        ; =>        This Loop Header: Depth=5
                                        ;             Child Loop BB0_95 Depth 6
                                        ;             Child Loop BB0_97 Depth 6
                                        ;             Child Loop BB0_102 Depth 6
                                        ;             Child Loop BB0_105 Depth 6
                                        ;             Child Loop BB0_109 Depth 6
	lea	hl, iy + 0
	ld	de, 8
	or	a, a
	sbc	hl, de
	jp	z, .LBB0_114
; %bb.76:                               ;   in Loop: Header=BB0_75 Depth=5
	lea	hl, iy + 0
	ld	bc, 20
	call	__imulu
	ld	(ix - 105), hl
	ld	de, 40
	add	hl, de
	ld	(ix - 97), hl
	ld	(ix - 91), iy
	lea	hl, iy + 0
	ld	de, (ix - 114)
	or	a, a
	sbc	hl, de
	ld	a, -1
	jr	nz, .LBB0_78
; %bb.77:                               ;   in Loop: Header=BB0_75 Depth=5
	ld	a, 0
	.local	.LBB0_78
.LBB0_78:                               ;   in Loop: Header=BB0_75 Depth=5
	ld	l, 5
	or	a, l
	ld	l, a
	ld	(ix - 88), hl
	push	hl
	call	_gfx_SetColor
	pop	hl
	ld	l, 38
	ld	de, (ix - 105)
	ld	a, e
	add	a, l
	ld	l, a
	ld	de, 20
	push	de
	ld	de, 320
	push	de
	push	hl
	or	a, a
	sbc	hl, hl
	push	hl
	call	_gfx_FillRectangle_NoClip
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	or	a, a
	sbc	hl, hl
	push	hl
	call	_gfx_SetTextFGColor
	pop	hl
	ld	hl, (ix - 88)
	push	hl
	call	_gfx_SetTextBGColor
	pop	hl
	ld	hl, (ix - 88)
	push	hl
	call	_gfx_SetTextTransparentColor
	pop	hl
	ld	hl, (ix - 91)
	ld	bc, 3
	call	__imulu
	ex	de, hl
	ld	hl, _setting_label
	add	hl, de
	ld	hl, (hl)
	ld	de, (ix - 97)
	push	de
	ld	de, 8
	push	de
	push	hl
	call	_gfx_PrintStringXY
	ld	bc, (ix - 91)
	pop	hl
	pop	hl
	pop	hl
	bit	0, (ix - 94)                    ; 1-byte Folded Reload
	jr	z, .LBB0_81
; %bb.79:                               ;   in Loop: Header=BB0_75 Depth=5
	push	bc
	pop	hl
	ld	de, (ix - 114)
	or	a, a
	sbc	hl, de
	jr	nz, .LBB0_81
; %bb.80:                               ;   in Loop: Header=BB0_75 Depth=5
	ld	de, -145
	lea	iy, ix + 0
	add	iy, de
	ld	hl, (iy + 0)
	push	hl
	call	_gfx_PrintString
	pop	hl
	ld	hl, _.str.22
	jp	.LBB0_113
	.local	.LBB0_81
.LBB0_81:                               ;   in Loop: Header=BB0_75 Depth=5
	push	bc
	pop	hl
	add	hl, hl
	add	hl, hl
	ex	de, hl
	ld	bc, -152
	lea	hl, ix + 0
	add	hl, bc
	ld	iy, (hl)
	add	iy, de
	ld	hl, (iy)
	ld	d, (iy + 3)
	ld	(ix - 97), hl
	ld	e, d
	ld	bc, 0
	xor	a, a
	call	__fcmp
	ld	e, 1
	jp	p, .LBB0_83
; %bb.82:                               ;   in Loop: Header=BB0_75 Depth=5
	ld	e, 0
	.local	.LBB0_83
.LBB0_83:                               ;   in Loop: Header=BB0_75 Depth=5
	ld	hl, (ix - 97)
	push	hl
	pop	bc
	ld	a, d
	call	__fneg
	bit	0, e
	jr	nz, .LBB0_85
; %bb.84:                               ;   in Loop: Header=BB0_75 Depth=5
	push	bc
	pop	hl
	.local	.LBB0_85
.LBB0_85:                               ;   in Loop: Header=BB0_75 Depth=5
	bit	0, e
	ld	(ix - 105), d                   ; 1-byte Folded Spill
	ld	e, d
	jr	nz, .LBB0_87
; %bb.86:                               ;   in Loop: Header=BB0_75 Depth=5
	ld	e, a
	.local	.LBB0_87
.LBB0_87:                               ;   in Loop: Header=BB0_75 Depth=5
	push	hl
	pop	bc
	ld	a, e
	call	__ftoul
	ld	(ix - 88), bc
	ld	(ix - 108), a
	call	__ultof
	push	bc
	pop	iy
	ld	d, a
	push	hl
	pop	bc
	ld	a, e
	lea	hl, iy + 0
	ld	e, d
	call	__fsub
	ld	hl, 1851392
	ld	e, 70
	call	__fmul
	ld	iy, 0
	lea	hl, iy + 0
	ld	e, 63
	call	__fadd
	call	__ftoul
	ld	hl, 9999
	ld	e, iyh
	ld	(ix - 123), bc
	push	ix
	lea	ix, ix - 128
	ld	(ix - 1), a                     ; 1-byte Folded Spill
	pop	ix
	call	__lcmpu
	ccf
                                        ; kill: def $a killed $a
	sbc	a, a
	ld	d, a
	inc	d
	ld	a, d
	and	a, 1
	ld	bc, 0
	ld	c, a
	ld	hl, (ix - 88)
	ld	e, (ix - 108)                   ; 1-byte Folded Reload
	push	ix
	lea	ix, ix - 128
	ld	a, (ix - 21)                    ; 1-byte Folded Reload
	pop	ix
	call	__ladd
	bit	0, d
	lea	bc, iy + 0
	jr	nz, .LBB0_89
; %bb.88:                               ;   in Loop: Header=BB0_75 Depth=5
	ld	bc, (ix - 123)
	.local	.LBB0_89
.LBB0_89:                               ;   in Loop: Header=BB0_75 Depth=5
	bit	0, d
	ld	iyl, 0
	ld	a, iyl
	jr	nz, .LBB0_91
; %bb.90:                               ;   in Loop: Header=BB0_75 Depth=5
	push	ix
	lea	ix, ix - 128
	ld	a, (ix - 1)                     ; 1-byte Folded Reload
	pop	ix
	.local	.LBB0_91
.LBB0_91:                               ;   in Loop: Header=BB0_75 Depth=5
	ld	(ix - 88), hl
	ld	iyh, e
	push	ix
	lea	ix, ix - 128
	ld	(ix - 7), bc
	pop	ix
	push	ix
	lea	ix, ix - 128
	ld	(ix - 10), a                    ; 1-byte Folded Spill
	pop	ix
	call	__lor
	ld	(ix - 108), hl
	ld	d, e
	ld	hl, (ix - 97)
	ld	e, (ix - 105)                   ; 1-byte Folded Reload
	ld	bc, 0
	ld	a, iyl
	call	__fcmp
	ld	hl, (ix - 126)
	ld	(ix - 97), hl
	jp	p, .LBB0_94
; %bb.92:                               ;   in Loop: Header=BB0_75 Depth=5
	ld	hl, (ix - 108)
	ld	e, d
	call	__lcmpzero
	ld	hl, (ix - 126)
	ld	(ix - 97), hl
	jr	z, .LBB0_94
; %bb.93:                               ;   in Loop: Header=BB0_75 Depth=5
	ld	(ix - 38), 45
	push	ix
	lea	ix, ix - 128
	ld	hl, (ix - 27)
	pop	ix
	ld	(ix - 97), hl
	.local	.LBB0_94
.LBB0_94:                               ;   in Loop: Header=BB0_75 Depth=5
	ld	hl, (ix - 88)
	.local	.LBB0_95
.LBB0_95:                               ;   Parent Loop BB0_4 Depth=1
                                        ;     Parent Loop BB0_59 Depth=2
                                        ;       Parent Loop BB0_71 Depth=3
                                        ;         Parent Loop BB0_72 Depth=4
                                        ;           Parent Loop BB0_75 Depth=5
                                        ; =>          This Inner Loop Header: Depth=6
	ld	(ix - 88), hl
	ld	e, iyh
	ld	(ix - 111), e
	ld	bc, 10
	xor	a, a
	call	__ldivu
	ld	(ix - 108), hl
	ld	(ix - 105), e                   ; 1-byte Folded Spill
	ld	e, (ix - 99)
	ld	d, (ix - 98)
	ld	d, l
	ld	(ix - 99), e
	ld	(ix - 98), d
	ex.sis	de, hl
	mlt	hl
	ld	bc, (ix - 88)
	ld	e, c
	ld	a, l
	add	a, e
	ld	l, a
	ld	e, 48
	ld	a, l
	or	a, e
	ld	iyh, a
	ld	de, 0
	ld	e, iyl
	inc	iyl
	ld	hl, (ix - 120)
	add	hl, de
	ld	(hl), a
	push	bc
	pop	hl
	ld	e, (ix - 111)                   ; 1-byte Folded Reload
	ld	bc, 10
	xor	a, a
	call	__lcmpu
	ld	hl, (ix - 108)
	push	af
	ld	a, (ix - 105)                   ; 1-byte Folded Reload
	ld	iyh, a
	pop	af
	jr	nc, .LBB0_95
; %bb.96:                               ;   in Loop: Header=BB0_75 Depth=5
	ld	de, 0
	ld	e, iyl
	lea	iy, ix + 0
	lea	iy, iy - 128
	lea	iy, iy - 7
	ld	bc, (iy + 0)
	ld	iyh, d
	.local	.LBB0_97
.LBB0_97:                               ;   Parent Loop BB0_4 Depth=1
                                        ;     Parent Loop BB0_59 Depth=2
                                        ;       Parent Loop BB0_71 Depth=3
                                        ;         Parent Loop BB0_72 Depth=4
                                        ;           Parent Loop BB0_75 Depth=5
                                        ; =>          This Inner Loop Header: Depth=6
	sbc	hl, hl
	adc	hl, de
	jr	z, .LBB0_99
; %bb.98:                               ;   in Loop: Header=BB0_97 Depth=6
	ld	iy, (ix - 120)
	add	iy, de
	dec	de
	ld	a, (iy - 1)
	ld	iyh, 0
	ld	hl, (ix - 97)
	ld	(hl), a
	inc	hl
	ld	(ix - 97), hl
	jr	.LBB0_97
	.local	.LBB0_99
.LBB0_99:                               ;   in Loop: Header=BB0_75 Depth=5
	push	bc
	pop	hl
	push	ix
	lea	ix, ix - 128
	ld	e, (ix - 10)                    ; 1-byte Folded Reload
	pop	ix
	call	__lcmpzero
	jr	nz, .LBB0_101
; %bb.100:                              ;   in Loop: Header=BB0_75 Depth=5
	ld	hl, (ix - 97)
	jp	.LBB0_112
	.local	.LBB0_101
.LBB0_101:                              ;   in Loop: Header=BB0_75 Depth=5
	ld	d, 3
	.local	.LBB0_102
.LBB0_102:                              ;   Parent Loop BB0_4 Depth=1
                                        ;     Parent Loop BB0_59 Depth=2
                                        ;       Parent Loop BB0_71 Depth=3
                                        ;         Parent Loop BB0_72 Depth=4
                                        ;           Parent Loop BB0_75 Depth=5
                                        ; =>          This Inner Loop Header: Depth=6
	ld	a, d
	cp	a, 0
	call	pe, __setflag
	jp	m, .LBB0_104
; %bb.103:                              ;   in Loop: Header=BB0_102 Depth=6
	or	a, a
	sbc	hl, hl
	ld	l, d
	ld	(ix - 88), hl
	ld	hl, (ix - 123)
	push	ix
	lea	ix, ix - 128
	ld	e, (ix - 1)                     ; 1-byte Folded Reload
	pop	ix
	ld	bc, 10
	ld	a, iyh
	call	__ldivu
	ld	(ix - 105), hl
	ld	bc, -129
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), e                     ; 1-byte Folded Spill
	ld	h, l
	ld	c, (ix - 99)
	ld	b, (ix - 98)
	ld	l, c
	mlt	hl
	ld	bc, (ix - 123)
	ld	e, c
	ld	a, l
	add	a, e
	ld	e, a
	ld	c, 48
	ld	a, e
	or	a, c
	ld	e, a
	ld	bc, -132
	lea	hl, ix + 0
	add	hl, bc
	ld	iy, (hl)
	ld	bc, (ix - 88)
	add	iy, bc
	ld	(iy), e
	ld	iyh, 0
	dec	d
	ld	hl, (ix - 105)
	ld	(ix - 123), hl
	jr	.LBB0_102
	.local	.LBB0_104
.LBB0_104:                              ;   in Loop: Header=BB0_75 Depth=5
	ld	e, 3
	.local	.LBB0_105
.LBB0_105:                              ; %.preheader37
                                        ;   Parent Loop BB0_4 Depth=1
                                        ;     Parent Loop BB0_59 Depth=2
                                        ;       Parent Loop BB0_71 Depth=3
                                        ;         Parent Loop BB0_72 Depth=4
                                        ;           Parent Loop BB0_75 Depth=5
                                        ; =>          This Inner Loop Header: Depth=6
	ld	d, e
	ld	a, d
	rlc	a
	sbc	hl, hl
	push	hl
	pop	bc
	ld	c, d
	lea	iy, ix + 0
	lea	iy, iy - 128
	lea	iy, iy - 4
	ld	hl, (iy + 0)
	add	hl, bc
	dec	e
	ld	a, (hl)
	cp	a, 48
	jr	z, .LBB0_105
; %bb.106:                              ;   in Loop: Header=BB0_75 Depth=5
	ld	iy, (ix - 97)
	ld	(iy), 46
	ld	a, d
	rlc	a
	sbc	hl, hl
	ld	l, d
	ld	(ix - 88), hl
	ld	de, 0
	or	a, a
	sbc	hl, de
	call	pe, __setflag
	jp	p, .LBB0_108
; %bb.107:                              ;   in Loop: Header=BB0_75 Depth=5
	scf
	sbc	hl, hl
	ld	(ix - 88), hl
	.local	.LBB0_108
.LBB0_108:                              ;   in Loop: Header=BB0_75 Depth=5
	ld	hl, (ix - 88)
	inc	hl
	ld	(ix - 88), hl
	ld	bc, 0
	.local	.LBB0_109
.LBB0_109:                              ;   Parent Loop BB0_4 Depth=1
                                        ;     Parent Loop BB0_59 Depth=2
                                        ;       Parent Loop BB0_71 Depth=3
                                        ;         Parent Loop BB0_72 Depth=4
                                        ;           Parent Loop BB0_75 Depth=5
                                        ; =>          This Inner Loop Header: Depth=6
	lea	de, iy + 0
	add	iy, bc
	ld	hl, (ix - 88)
	or	a, a
	sbc	hl, bc
	jr	z, .LBB0_111
; %bb.110:                              ;   in Loop: Header=BB0_109 Depth=6
	push	ix
	lea	ix, ix - 128
	ld	hl, (ix - 4)
	pop	ix
	add	hl, bc
	ld	a, (hl)
	ld	(iy + 1), a
	inc	bc
	push	de
	pop	iy
	jr	.LBB0_109
	.local	.LBB0_111
.LBB0_111:                              ;   in Loop: Header=BB0_75 Depth=5
	ex	de, hl
	add	hl, bc
	inc	hl
	.local	.LBB0_112
.LBB0_112:                              ;   in Loop: Header=BB0_75 Depth=5
	ld	(hl), 0
	ld	hl, (ix - 126)
	.local	.LBB0_113
.LBB0_113:                              ;   in Loop: Header=BB0_75 Depth=5
	push	hl
	call	_gfx_PrintString
	pop	hl
	ld	iy, (ix - 91)
	inc	iy
	jp	.LBB0_75
	.local	.LBB0_114
.LBB0_114:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	hl, 1
	push	hl
	push	hl
	call	_gfx_SetTextScale
	pop	hl
	pop	hl
	ld	hl, 255
	push	hl
	call	_gfx_SetTextBGColor
	pop	hl
	ld	hl, 255
	push	hl
	call	_gfx_SetTextTransparentColor
	pop	hl
	ld	hl, (ix - 117)
	add	hl, bc
	or	a, a
	sbc	hl, bc
	jr	z, .LBB0_116
; %bb.115:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	hl, 6
	push	hl
	call	_gfx_SetTextFGColor
	pop	hl
	ld	hl, 208
	push	hl
	ld	hl, 8
	push	hl
	ld	hl, (ix - 117)
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	.local	.LBB0_116
.LBB0_116:                              ;   in Loop: Header=BB0_72 Depth=4
	or	a, a
	sbc	hl, hl
	push	hl
	call	_gfx_SetTextFGColor
	pop	hl
	ld	hl, 226
	push	hl
	ld	hl, 8
	push	hl
	ld	hl, _.str.23
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	call	_gfx_SwapDraw
	call	_wait_key
	ld	c, a
	dec	a
	cp	a, 36
	jp	c, .LBB0_130
; %bb.117:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	a, c
	cp	a, 49
	jp	nz, .LBB0_132
	.local	.LBB0_118
.LBB0_118:                              ;   in Loop: Header=BB0_72 Depth=4
	bit	0, (ix - 94)                    ; 1-byte Folded Reload
	jp	z, .LBB0_149
; %bb.119:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	(ix - 105), c                   ; 1-byte Folded Spill
	ld	a, (ix - 80)
	ld	(ix - 108), a                   ; 1-byte Folded Spill
	cp	a, 45
	ld	de, 1
	jr	z, .LBB0_121
; %bb.120:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	de, 0
	.local	.LBB0_121
.LBB0_121:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	bc, -141
	lea	hl, ix + 0
	add	hl, bc
	ld	iy, (hl)
	add	iy, de
	ld	c, 0
	xor	a, a
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	sbc	hl, hl
	ld	(ix - 91), hl
	ld	l, a
	ld	(ix - 88), hl
	ld	hl, -3355443
	ld	(ix - 97), hl
	ld	h, 61
	.local	.LBB0_122
.LBB0_122:                              ;   Parent Loop BB0_4 Depth=1
                                        ;     Parent Loop BB0_59 Depth=2
                                        ;       Parent Loop BB0_71 Depth=3
                                        ;         Parent Loop BB0_72 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	ld	l, (iy)
	ld	a, l
	or	a, a
	jp	z, .LBB0_140
; %bb.123:                              ;   in Loop: Header=BB0_122 Depth=5
	ld	e, -48
	ld	a, l
	add	a, e
	ld	e, a
	cp	a, 10
	ld	a, 0
	jp	nc, .LBB0_126
; %bb.124:                              ;   in Loop: Header=BB0_122 Depth=5
	ld	(ix - 111), h                   ; 1-byte Folded Spill
	ld	(ix - 81), a
	ld	bc, (ix - 83)
	ld	b, a
	ld	c, e
	ld	de, -149
	lea	hl, ix + 0
	add	hl, de
	ld	a, (hl)                         ; 1-byte Folded Reload
	call	__ultof
	ld	d, a
	bit	0, (ix - 94)                    ; 1-byte Folded Reload
	jp	z, .LBB0_128
; %bb.125:                              ;   in Loop: Header=BB0_122 Depth=5
	ld	a, d
	ld	hl, (ix - 97)
	ld	e, (ix - 111)                   ; 1-byte Folded Reload
	call	__fmul
	ld	hl, (ix - 91)
	ld	de, (ix - 88)
                                        ; kill: def $e killed $e killed $ude
	call	__fadd
	ld	(ix - 91), bc
	ld	l, a
	ld	(ix - 88), hl
	ld	bc, (ix - 97)
	ld	a, (ix - 111)                   ; 1-byte Folded Reload
	ld	hl, -3355443
	ld	e, 61
	call	__fmul
	ld	(ix - 97), bc
	ld	h, a
	ld	c, 1
	jr	.LBB0_129
	.local	.LBB0_126
.LBB0_126:                              ;   in Loop: Header=BB0_122 Depth=5
	ld	a, l
	cp	a, 46
	jp	nz, .LBB0_187
; %bb.127:                              ;   in Loop: Header=BB0_122 Depth=5
	bit	0, (ix - 94)                    ; 1-byte Folded Reload
	ld	a, 1
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	nz, .LBB0_188
	jr	.LBB0_129
	.local	.LBB0_128
.LBB0_128:                              ;   in Loop: Header=BB0_122 Depth=5
	ld	(ix - 117), bc
	ld	bc, (ix - 91)
	ld	hl, (ix - 88)
	ld	a, l
	ld	hl, 2097152
	ld	e, 65
	call	__fmul
	ld	hl, (ix - 117)
	ld	e, d
	call	__fadd
	ld	(ix - 91), bc
	ld	l, a
	ld	(ix - 88), hl
	ld	c, 1
	ld	h, (ix - 111)                   ; 1-byte Folded Reload
	.local	.LBB0_129
.LBB0_129:                              ;   in Loop: Header=BB0_122 Depth=5
	inc	iy
	jp	.LBB0_122
	.local	.LBB0_130
.LBB0_130:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	de, 0
	ld	e, a
	ld	hl, JTI0_0
	add	hl, de
	add	hl, de
	add	hl, de
	ld	hl, (hl)
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	xor	a, a
	ld	e, a
	ld	d, a
	ld	b, 48
	ld	iyh, b
	jp	(hl)
	.local	.LBB0_131
.LBB0_131:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	e, 1
	xor	a, a
	ld	d, a
	ld	b, 45
	jp	.LBB0_176
	.local	.LBB0_132
.LBB0_132:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	a, c
	cp	a, 56
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	jp	nz, .LBB0_72
; %bb.133:                              ;   in Loop: Header=BB0_72 Depth=4
	bit	0, (ix - 94)                    ; 1-byte Folded Reload
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	jp	z, .LBB0_72
; %bb.134:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	de, -142
	lea	iy, ix + 0
	add	iy, de
	ld	a, (iy + 0)                     ; 1-byte Folded Reload
	or	a, a
	ld	a, d
	jr	nz, .LBB0_136
; %bb.135:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	a, 0
	.local	.LBB0_136
.LBB0_136:                              ;   in Loop: Header=BB0_72 Depth=4
	bit	0, a
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	jp	z, .LBB0_72
; %bb.137:                              ;   in Loop: Header=BB0_72 Depth=4
	lea	iy, ix + 0
	add	iy, de
	ld	a, (iy + 0)                     ; 1-byte Folded Reload
	dec	a
	lea	iy, ix + 0
	add	iy, de
	ld	(iy + 0), a                     ; 1-byte Folded Spill
	or	a, a
	sbc	hl, hl
	ex	de, hl
	ld	e, a
	ld	bc, -141
	lea	iy, ix + 0
	add	iy, bc
	ld	hl, (iy + 0)
	add	hl, de
	ld	a, (hl)
	cp	a, 46
	ld	a, b
	jr	nz, .LBB0_139
; %bb.138:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	a, 0
	.local	.LBB0_139
.LBB0_139:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	e, (ix - 102)
	and	a, e
	ld	iyl, a
	ld	(hl), 0
	jp	.LBB0_186
	.local	.LBB0_140
.LBB0_140:                              ;   in Loop: Header=BB0_72 Depth=4
	bit	0, c
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	ld	hl, _.str.19
	ld	(ix - 117), hl
	ld	a, 1
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	z, .LBB0_72
; %bb.141:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	hl, (ix - 88)
	push	hl
	ld	hl, (ix - 91)
	push	hl
	call	_fabsf
	push	hl
	pop	bc
	ld	a, e
	pop	hl
	pop	hl
	ld	hl, -3977344
	ld	e, 71
	call	__fcmp
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	ld	hl, _.str.20
	ld	(ix - 117), hl
	ld	a, 1
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	m, .LBB0_72
; %bb.142:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	a, (ix - 108)                   ; 1-byte Folded Reload
	cp	a, 45
	ld	l, -1
	jr	z, .LBB0_144
; %bb.143:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	l, 0
	.local	.LBB0_144
.LBB0_144:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	iy, (ix - 91)
	lea	bc, iy + 0
	ld	de, (ix - 88)
	ld	a, e
	call	__fneg
	bit	0, l
	jr	nz, .LBB0_146
; %bb.145:                              ;   in Loop: Header=BB0_72 Depth=4
	lea	bc, iy + 0
	.local	.LBB0_146
.LBB0_146:                              ;   in Loop: Header=BB0_72 Depth=4
	bit	0, l
	jr	nz, .LBB0_148
; %bb.147:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	hl, (ix - 88)
	ld	a, l
	.local	.LBB0_148
.LBB0_148:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	hl, (ix - 114)
	add	hl, hl
	add	hl, hl
	ex	de, hl
	push	ix
	lea	ix, ix - 128
	ld	iy, (ix - 24)
	pop	ix
	add	iy, de
	ld	(iy), bc
	ld	(iy + 3), a
	ld	c, (ix - 105)                   ; 1-byte Folded Reload
	.local	.LBB0_149
.LBB0_149:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	a, c
	cp	a, 4
	jr	nz, .LBB0_153
; %bb.150:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	bc, -148
	lea	iy, ix + 0
	add	iy, bc
	ld	e, (iy + 0)                     ; 1-byte Folded Reload
	ld	a, e
	or	a, a
	ld	a, 7
	ld	hl, 0
	jr	z, .LBB0_152
; %bb.151:                              ;   in Loop: Header=BB0_72 Depth=4
	dec	e
	ld	a, e
	.local	.LBB0_152
.LBB0_152:                              ;   in Loop: Header=BB0_72 Depth=4
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	push	ix
	lea	ix, ix - 128
	ld	(ix - 20), a                    ; 1-byte Folded Spill
	pop	ix
	jp	.LBB0_165
	.local	.LBB0_153
.LBB0_153:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	a, c
	cp	a, 49
	jp	nz, .LBB0_164
; %bb.154:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	hl, (ix - 46)
	ld	(ix - 88), hl
	ld	a, (ix - 43)
	ld	(ix - 91), a
	ld	hl, (ix - 42)
	ld	(ix - 97), hl
	ld	a, (ix - 39)
	ld	(ix - 105), a
	ld	hl, (ix - 70)
	ld	e, (ix - 67)
	ld	bc, (ix - 66)
	ld	a, (ix - 63)
	ld	(ix - 114), hl
	ld	(ix - 123), e                   ; 1-byte Folded Spill
	ld	(ix - 108), bc
	ld	(ix - 111), a                   ; 1-byte Folded Spill
	call	__fcmp
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	ld	hl, _.str.32
	ld	(ix - 117), hl
	ld	a, 0
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	p, .LBB0_72
; %bb.155:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	hl, (ix - 58)
	ld	e, (ix - 55)
	ld	bc, (ix - 54)
	ld	a, (ix - 51)
	lea	iy, ix + 0
	lea	iy, iy - 128
	lea	iy, iy - 10
	ld	(iy + 0), hl
	lea	iy, ix + 0
	lea	iy, iy - 128
	lea	iy, iy - 17
	ld	(iy + 0), e                     ; 1-byte Folded Spill
	lea	iy, ix + 0
	lea	iy, iy - 128
	lea	iy, iy - 1
	ld	(iy + 0), bc
	lea	iy, ix + 0
	lea	iy, iy - 128
	lea	iy, iy - 7
	ld	(iy + 0), a                     ; 1-byte Folded Spill
	call	__fcmp
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	ld	hl, _.str.33
	ld	(ix - 117), hl
	ld	a, 0
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	p, .LBB0_72
; %bb.156:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	hl, (ix - 62)
	ld	e, (ix - 59)
	ld	bc, -158
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), hl
	ld	bc, -161
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), e                     ; 1-byte Folded Spill
	ld	bc, 0
	xor	a, a
	call	__fcmp
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	ld	hl, _.str.34
	ld	(ix - 117), hl
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	m, .LBB0_72
; %bb.157:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	hl, (ix - 50)
	ld	e, (ix - 47)
	ld	bc, -167
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), hl
	dec	bc
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), e                     ; 1-byte Folded Spill
	ld	bc, 0
	xor	a, a
	call	__fcmp
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	ld	hl, _.str.35
	ld	(ix - 117), hl
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	m, .LBB0_72
; %bb.158:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	l, (ix - 91)                    ; 1-byte Folded Reload
	push	hl
	ld	hl, (ix - 88)
	push	hl
	call	_floorf
	ld	bc, -171
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), hl
	ld	d, e
	pop	hl
	pop	hl
	ld	hl, 2097152
	ld	e, 66
	ld	bc, (ix - 88)
	ld	a, (ix - 91)                    ; 1-byte Folded Reload
	call	__fcmp
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	ld	hl, _.str.36
	ld	(ix - 117), hl
	ld	a, 0
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	m, .LBB0_72
; %bb.159:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	hl, (ix - 88)
	ld	e, (ix - 91)                    ; 1-byte Folded Reload
	ld	bc, -8388608
	ld	a, 63
	call	__fcmp
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	ld	hl, _.str.36
	ld	(ix - 117), hl
	ld	a, b
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	m, .LBB0_72
; %bb.160:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	hl, (ix - 88)
	ld	e, (ix - 91)                    ; 1-byte Folded Reload
	lea	iy, ix + 0
	lea	iy, iy - 128
	lea	iy, iy - 43
	ld	bc, (iy + 0)
	ld	a, d
	call	__fcmp
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	ld	hl, _.str.36
	ld	(ix - 117), hl
	ld	a, 0
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	nz, .LBB0_72
; %bb.161:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	l, (ix - 105)                   ; 1-byte Folded Reload
	push	hl
	ld	hl, (ix - 97)
	push	hl
	call	_floorf
	ld	bc, -171
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), hl
	ld	d, e
	pop	hl
	pop	hl
	ld	hl, -1048576
	ld	e, 65
	ld	bc, (ix - 97)
	ld	a, (ix - 105)                   ; 1-byte Folded Reload
	call	__fcmp
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	ld	hl, _.str.37
	ld	(ix - 117), hl
	ld	a, 0
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	m, .LBB0_72
; %bb.162:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	hl, (ix - 97)
	ld	e, (ix - 105)                   ; 1-byte Folded Reload
	ld	bc, -8388608
	ld	a, 63
	call	__fcmp
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	ld	hl, _.str.37
	ld	(ix - 117), hl
	ld	a, b
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	m, .LBB0_72
; %bb.163:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	hl, (ix - 97)
	ld	e, (ix - 105)                   ; 1-byte Folded Reload
	lea	iy, ix + 0
	lea	iy, iy - 128
	lea	iy, iy - 43
	ld	bc, (iy + 0)
	ld	a, d
	call	__fcmp
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	ld	hl, _.str.37
	ld	(ix - 117), hl
	ld	a, 0
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	nz, .LBB0_72
	jp	.LBB0_200
	.local	.LBB0_164
.LBB0_164:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	bc, -148
	lea	iy, ix + 0
	add	iy, bc
	ld	e, (iy + 0)                     ; 1-byte Folded Reload
	inc	e
	ld	l, 7
	ld	a, e
	and	a, l
	ld	e, a
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), e
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	or	a, a
	sbc	hl, hl
	.local	.LBB0_165
.LBB0_165:                              ; %.loopexit38
                                        ;   in Loop: Header=BB0_72 Depth=4
	ld	(ix - 117), hl
	xor	a, a
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	.LBB0_72
	.local	.LBB0_166
.LBB0_166:                              ;   in Loop: Header=BB0_72 Depth=4
	xor	a, a
	ld	e, a
	ld	d, a
	ld	b, 49
	jr	.LBB0_176
	.local	.LBB0_167
.LBB0_167:                              ;   in Loop: Header=BB0_72 Depth=4
	xor	a, a
	ld	e, a
	ld	d, a
	ld	b, 51
	jr	.LBB0_176
	.local	.LBB0_168
.LBB0_168:                              ;   in Loop: Header=BB0_72 Depth=4
	xor	a, a
	ld	e, a
	ld	d, a
	ld	b, 52
	jr	.LBB0_176
	.local	.LBB0_169
.LBB0_169:                              ;   in Loop: Header=BB0_72 Depth=4
	xor	a, a
	ld	e, a
	ld	d, a
	ld	b, 53
	jr	.LBB0_176
	.local	.LBB0_170
.LBB0_170:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	e, 0
	ld	a, 1
	ld	d, a
	ld	b, 46
	jr	.LBB0_176
	.local	.LBB0_171
.LBB0_171:                              ;   in Loop: Header=BB0_72 Depth=4
	xor	a, a
	ld	e, a
	ld	d, a
	ld	b, 54
	jr	.LBB0_176
	.local	.LBB0_172
.LBB0_172:                              ;   in Loop: Header=BB0_72 Depth=4
	xor	a, a
	ld	e, a
	ld	d, a
	ld	b, 55
	jr	.LBB0_176
	.local	.LBB0_173
.LBB0_173:                              ;   in Loop: Header=BB0_72 Depth=4
	xor	a, a
	ld	e, a
	ld	d, a
	ld	b, 57
	jr	.LBB0_176
	.local	.LBB0_174
.LBB0_174:                              ;   in Loop: Header=BB0_72 Depth=4
	xor	a, a
	ld	e, a
	ld	d, a
	ld	b, 56
	jr	.LBB0_176
	.local	.LBB0_175
.LBB0_175:                              ;   in Loop: Header=BB0_72 Depth=4
	xor	a, a
	ld	e, a
	ld	d, a
	ld	b, 50
	.local	.LBB0_176
.LBB0_176:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	iyh, b
	.local	.LBB0_177
.LBB0_177:                              ;   in Loop: Header=BB0_72 Depth=4
	bit	0, (ix - 94)                    ; 1-byte Folded Reload
	jr	z, .LBB0_183
; %bb.178:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	bc, -142
	lea	hl, ix + 0
	add	hl, bc
	ld	a, (hl)                         ; 1-byte Folded Reload
	cp	a, 9
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	ld	hl, 0
	ld	(ix - 117), hl
	ld	a, 1
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	nc, .LBB0_72
; %bb.179:                              ;   in Loop: Header=BB0_72 Depth=4
	lea	hl, ix + 0
	add	hl, bc
	ld	a, (hl)                         ; 1-byte Folded Reload
	or	a, a
	jr	z, .LBB0_181
; %bb.180:                              ;   in Loop: Header=BB0_72 Depth=4
	bit	0, e
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	ld	hl, 0
	ld	(ix - 117), hl
	ld	a, 1
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	nz, .LBB0_72
	.local	.LBB0_181
.LBB0_181:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	bc, 0
	push	ix
	lea	ix, ix - 128
	ld	c, (ix - 14)                    ; 1-byte Folded Reload
	pop	ix
	bit	0, d
	jr	z, .LBB0_184
; %bb.182:                              ;   in Loop: Header=BB0_72 Depth=4
	bit	0, (ix - 102)                   ; 1-byte Folded Reload
	ld	a, 1
	ld	iyl, a
	ld	hl, 0
	ld	(ix - 117), hl
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	nz, .LBB0_72
	jr	.LBB0_184
	.local	.LBB0_183
.LBB0_183:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	(ix - 80), 0
	ld	bc, 0
	xor	a, a
	push	ix
	lea	ix, ix - 128
	ld	(ix - 14), a                    ; 1-byte Folded Spill
	pop	ix
	ld	(ix - 102), a                   ; 1-byte Folded Spill
	.local	.LBB0_184
.LBB0_184:                              ;   in Loop: Header=BB0_72 Depth=4
	ld	l, (ix - 102)
	ld	a, d
	or	a, l
	ld	iyl, a
	ld	de, -142
	lea	hl, ix + 0
	add	hl, de
	ld	a, (hl)                         ; 1-byte Folded Reload
	inc	a
	push	ix
	lea	ix, ix - 128
	ld	de, (ix - 13)
	pop	ix
	push	de
	pop	hl
	add	hl, bc
	ld	c, iyh
	ld	(hl), c
	ld	bc, -142
	lea	hl, ix + 0
	add	hl, bc
	ld	(hl), a                         ; 1-byte Folded Spill
	ld	bc, 0
	ld	c, a
	ex	de, hl
	add	hl, bc
	ld	(hl), b
	or	a, a
	sbc	hl, hl
	.local	.LBB0_185
.LBB0_185:                              ; %.loopexit38
                                        ;   in Loop: Header=BB0_72 Depth=4
	ld	(ix - 117), hl
	.local	.LBB0_186
.LBB0_186:                              ; %.loopexit38
                                        ;   in Loop: Header=BB0_72 Depth=4
	ld	a, 1
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	.LBB0_72
	.local	.LBB0_187
.LBB0_187:                              ;   in Loop: Header=BB0_72 Depth=4
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	ld	hl, _.str.19
	jr	.LBB0_185
	.local	.LBB0_188
.LBB0_188:                              ;   in Loop: Header=BB0_72 Depth=4
	push	af
	ld	a, (ix - 102)                   ; 1-byte Folded Reload
	ld	iyl, a
	pop	af
	ld	hl, _.str.19
	ld	(ix - 117), hl
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	jp	.LBB0_72
	.local	.LBB0_189
.LBB0_189:                              ;   in Loop: Header=BB0_71 Depth=3
	ld	(ix - 80), 0
	ld	iyl, 0
	ld	a, 1
	ld	(ix - 94), a                    ; 1-byte Folded Spill
	dec	a
	jp	.LBB0_71
	.local	.LBB0_190
.LBB0_190:                              ;   in Loop: Header=BB0_59 Depth=2
	lea	hl, iy + 0
	ld	e, d
	ld	bc, (ix - 102)
	ld	a, (ix - 105)                   ; 1-byte Folded Reload
	call	__fcmp
	ld	a, 0
	jp	p, .LBB0_59
; %bb.191:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	bc, (ix - 114)
	ld	hl, (ix - 117)
	ld	a, l
	ld	hl, (ix - 108)
	ld	de, (ix - 111)
                                        ; kill: def $e killed $e killed $ude
	call	__fadd
	or	a, a
	sbc	hl, hl
	ld	e, 63
	call	__fmul
	push	bc
	pop	iy
	ld	d, a
	ld	bc, (ix - 102)
	ld	a, (ix - 105)                   ; 1-byte Folded Reload
	ld	hl, 2359296
	ld	e, 67
	call	__fmul
	or	a, a
	sbc	hl, hl
	ld	e, 63
	call	__fmul
	push	bc
	pop	hl
	ld	e, a
	lea	bc, iy + 0
	ld	a, d
	call	__fsub
	ld	(ix - 108), bc
	ld	c, a
	ld	(ix - 111), bc
	lea	bc, iy + 0
	ld	a, d
	call	__fadd
	ld	(ix - 114), bc
	ld	l, a
	ld	(ix - 117), hl
	ld	hl, (ix - 88)
	ld	de, (ix - 91)
	.local	.LBB0_192
.LBB0_192:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	(ix - 91), de
	push	de
	ld	(ix - 88), hl
	push	hl
	call	_fabsf
	ld	(ix - 102), hl
	ld	(ix - 105), e                   ; 1-byte Folded Spill
	pop	hl
	pop	hl
	ld	hl, (ix - 97)
	push	hl
	ld	hl, (ix - 94)
	push	hl
	call	_fabsf
	ld	(ix - 123), hl
	ld	bc, -129
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), e                     ; 1-byte Folded Spill
	pop	hl
	pop	hl
	ld	hl, (ix - 111)
	push	hl
	ld	hl, (ix - 108)
	push	hl
	call	_fabsf
	ld	bc, -135
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), hl
	ld	bc, -138
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), e                     ; 1-byte Folded Spill
	pop	hl
	pop	hl
	ld	hl, (ix - 117)
	push	hl
	ld	hl, (ix - 114)
	push	hl
	call	_fabsf
	push	hl
	pop	iy
	ld	d, e
	pop	hl
	pop	hl
	ld	hl, -3977344
	ld	e, 71
	ld	bc, (ix - 102)
	ld	a, (ix - 105)                   ; 1-byte Folded Reload
	call	__fcmp
	ld	a, 0
	jp	m, .LBB0_59
; %bb.193:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	bc, (ix - 123)
	push	ix
	lea	ix, ix - 128
	ld	a, (ix - 1)                     ; 1-byte Folded Reload
	pop	ix
	call	__fcmp
	ld	a, 0
	jp	m, .LBB0_59
; %bb.194:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	hl, -3977344
	ld	e, 71
	push	ix
	lea	ix, ix - 128
	ld	bc, (ix - 7)
	pop	ix
	push	ix
	lea	ix, ix - 128
	ld	a, (ix - 10)                    ; 1-byte Folded Reload
	pop	ix
	call	__fcmp
	ld	a, 0
	jp	m, .LBB0_59
; %bb.195:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	hl, -3977344
	ld	e, 71
	lea	bc, iy + 0
	ld	a, d
	call	__fcmp
	ld	a, 0
	jp	m, .LBB0_59
; %bb.196:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	hl, (ix - 88)
	ld	(_win.0), hl
	ld	hl, (ix - 91)
	ld	a, l
	ld	(_win.0+3), a
	ld	hl, (ix - 94)
	ld	(_win.1), hl
	ld	hl, (ix - 97)
	ld	a, l
	ld	(_win.1+3), a
	ld	hl, (ix - 108)
	ld	(_win.3), hl
	ld	hl, (ix - 111)
	ld	a, l
	ld	(_win.3+3), a
	ld	hl, (ix - 114)
	ld	(_win.4), hl
	ld	hl, (ix - 117)
	jp	.LBB0_211
	.local	.LBB0_197
.LBB0_197:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	bc, (_win.1)
	ld	a, (_win.1+3)
	ld	iyl, a
	ld	hl, (_win.0)
	ld	a, (_win.0+3)
	ld	e, a
	ld	(ix - 91), bc
	ld	(ix - 94), iy
	ld	a, iyl
	ld	(ix - 88), hl
	ld	(ix - 97), de
                                        ; kill: def $e killed $e killed $ude
	call	__fsub
	ld	iy, -8388608
	lea	hl, iy + 0
	ld	d, 62
	ld	e, d
	call	__fmul
	ld	(ix - 114), bc
	ld	(ix - 117), a                   ; 1-byte Folded Spill
	ld	bc, (_win.4)
	ld	a, (_win.4+3)
	ld	l, a
	ld	iy, (_win.3)
	ld	a, (_win.3+3)
	ld	e, a
	ld	(ix - 102), bc
	ld	(ix - 105), hl
	ld	a, l
	ld	(ix - 108), iy
	lea	hl, iy + 0
	ld	(ix - 111), de
                                        ; kill: def $e killed $e killed $ude
	call	__fsub
	ld	hl, -8388608
	ld	e, d
	call	__fmul
	ld	(ix - 123), a                   ; 1-byte Folded Spill
	ld	de, -172
	lea	iy, ix + 0
	add	iy, de
	ld	l, (iy + 0)                     ; 1-byte Folded Reload
	dec	l
	ld	a, l
	cp	a, 4
	ld	a, h
	jp	nc, .LBB0_59
; %bb.198:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	de, -129
	lea	iy, ix + 0
	add	iy, de
	ld	(iy + 0), bc
	ld	de, 0
	ld	e, l
	ld	iy, JTI0_1
	add	iy, de
	add	iy, de
	add	iy, de
	ld	hl, (iy)
	jp	(hl)
	.local	.LBB0_199
.LBB0_199:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	e, (ix - 123)                   ; 1-byte Folded Reload
	ld	bc, (ix - 108)
	ld	hl, (ix - 111)
	ld	a, l
	push	ix
	lea	ix, ix - 128
	ld	iy, (ix - 1)
	pop	ix
	lea	hl, iy + 0
	call	__fsub
	ld	(ix - 108), bc
	ld	l, a
	ld	(ix - 111), hl
	ld	bc, (ix - 102)
	ld	hl, (ix - 105)
	ld	a, l
	lea	hl, iy + 0
	call	__fsub
	jp	.LBB0_203
	.local	.LBB0_200
.LBB0_200:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	hl, (ix - 114)
	ld	(_win.0), hl
	ld	a, (ix - 123)                   ; 1-byte Folded Reload
	ld	(_win.0+3), a
	ld	hl, (ix - 108)
	ld	(_win.1), hl
	ld	a, (ix - 111)                   ; 1-byte Folded Reload
	ld	(_win.1+3), a
	ld	de, -158
	lea	iy, ix + 0
	add	iy, de
	ld	hl, (iy + 0)
	ld	(_win.2), hl
	ld	de, -161
	lea	iy, ix + 0
	add	iy, de
	ld	a, (iy + 0)                     ; 1-byte Folded Reload
	ld	(_win.2+3), a
	ld	de, -138
	lea	iy, ix + 0
	add	iy, de
	ld	hl, (iy + 0)
	ld	(_win.3), hl
	ld	de, -145
	lea	iy, ix + 0
	add	iy, de
	ld	a, (iy + 0)                     ; 1-byte Folded Reload
	ld	(_win.3+3), a
	ld	de, -129
	lea	iy, ix + 0
	add	iy, de
	ld	hl, (iy + 0)
	ld	(_win.4), hl
	ld	de, -135
	lea	iy, ix + 0
	add	iy, de
	ld	a, (iy + 0)                     ; 1-byte Folded Reload
	ld	(_win.4+3), a
	ld	de, -167
	lea	iy, ix + 0
	add	iy, de
	ld	hl, (iy + 0)
	ld	(_win.5), hl
	dec	de
	lea	iy, ix + 0
	add	iy, de
	ld	a, (iy + 0)                     ; 1-byte Folded Reload
	ld	(_win.5+3), a
	ld	bc, (ix - 88)
	ld	a, (ix - 91)                    ; 1-byte Folded Reload
	call	__ftoul
	ld	a, c
	ld	(_grid_cols), a
	ld	bc, (ix - 97)
	ld	a, (ix - 105)                   ; 1-byte Folded Reload
	call	__ftoul
	ld	a, c
	ld	(_grid_rows), a
	ld	a, 1
	jp	.LBB0_59
	.local	.LBB0_201
.LBB0_201:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	bc, (ix - 88)
	ld	hl, (ix - 97)
	ld	a, l
	ld	hl, (ix - 114)
	ld	e, (ix - 117)                   ; 1-byte Folded Reload
	call	__fadd
	ld	(ix - 88), bc
	ld	iyl, a
	ld	bc, (ix - 91)
	ld	hl, (ix - 94)
	ld	a, l
	ld	hl, (ix - 114)
	call	__fadd
	jr	.LBB0_205
	.local	.LBB0_202
.LBB0_202:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	e, (ix - 123)                   ; 1-byte Folded Reload
	ld	bc, (ix - 108)
	ld	hl, (ix - 111)
	ld	a, l
	push	ix
	lea	ix, ix - 128
	ld	iy, (ix - 1)
	pop	ix
	lea	hl, iy + 0
	call	__fadd
	ld	(ix - 108), bc
	ld	l, a
	ld	(ix - 111), hl
	ld	bc, (ix - 102)
	ld	hl, (ix - 105)
	ld	a, l
	lea	hl, iy + 0
	call	__fadd
	.local	.LBB0_203
.LBB0_203:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	(ix - 102), bc
	ld	l, a
	ld	(ix - 105), hl
	ld	hl, (ix - 88)
	ld	iy, (ix - 97)
	jr	.LBB0_206
	.local	.LBB0_204
.LBB0_204:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	bc, (ix - 88)
	ld	hl, (ix - 97)
	ld	a, l
	ld	hl, (ix - 114)
	ld	e, (ix - 117)                   ; 1-byte Folded Reload
	call	__fsub
	ld	(ix - 88), bc
	ld	iyl, a
	ld	bc, (ix - 91)
	ld	hl, (ix - 94)
	ld	a, l
	ld	hl, (ix - 114)
	call	__fsub
	.local	.LBB0_205
.LBB0_205:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	(ix - 91), bc
	ld	hl, (ix - 88)
	ld	e, a
	ld	(ix - 94), de
	.local	.LBB0_206
.LBB0_206:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	(ix - 97), iy
	push	iy
	ld	(ix - 88), hl
	push	hl
	call	_fabsf
	ld	(ix - 114), hl
	ld	(ix - 117), e                   ; 1-byte Folded Spill
	pop	hl
	pop	hl
	ld	hl, (ix - 94)
	push	hl
	ld	hl, (ix - 91)
	push	hl
	call	_fabsf
	ld	(ix - 123), hl
	ld	bc, -129
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), e                     ; 1-byte Folded Spill
	pop	hl
	pop	hl
	ld	hl, (ix - 111)
	push	hl
	ld	hl, (ix - 108)
	push	hl
	call	_fabsf
	ld	bc, -135
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), hl
	ld	bc, -138
	lea	iy, ix + 0
	add	iy, bc
	ld	(iy + 0), e                     ; 1-byte Folded Spill
	pop	hl
	pop	hl
	ld	hl, (ix - 105)
	push	hl
	ld	hl, (ix - 102)
	push	hl
	call	_fabsf
	push	hl
	pop	iy
	ld	d, e
	pop	hl
	pop	hl
	ld	hl, -3977344
	ld	e, 71
	ld	bc, (ix - 114)
	ld	a, (ix - 117)                   ; 1-byte Folded Reload
	call	__fcmp
	ld	a, 0
	jp	m, .LBB0_59
; %bb.207:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	bc, (ix - 123)
	push	ix
	lea	ix, ix - 128
	ld	a, (ix - 1)                     ; 1-byte Folded Reload
	pop	ix
	call	__fcmp
	ld	a, 0
	jp	m, .LBB0_59
; %bb.208:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	hl, -3977344
	ld	e, 71
	push	ix
	lea	ix, ix - 128
	ld	bc, (ix - 7)
	pop	ix
	push	ix
	lea	ix, ix - 128
	ld	a, (ix - 10)                    ; 1-byte Folded Reload
	pop	ix
	call	__fcmp
	ld	a, 0
	jp	m, .LBB0_59
; %bb.209:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	hl, -3977344
	ld	e, 71
	lea	bc, iy + 0
	ld	a, d
	call	__fcmp
	ld	a, 0
	jp	m, .LBB0_59
; %bb.210:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	hl, (ix - 88)
	ld	(_win.0), hl
	ld	hl, (ix - 97)
	ld	a, l
	ld	(_win.0+3), a
	ld	hl, (ix - 91)
	ld	(_win.1), hl
	ld	hl, (ix - 94)
	ld	a, l
	ld	(_win.1+3), a
	ld	hl, (ix - 108)
	ld	(_win.3), hl
	ld	hl, (ix - 111)
	ld	a, l
	ld	(_win.3+3), a
	ld	hl, (ix - 102)
	ld	(_win.4), hl
	ld	hl, (ix - 105)
	.local	.LBB0_211
.LBB0_211:                              ;   in Loop: Header=BB0_59 Depth=2
	ld	a, l
	ld	(_win.4+3), a
	ld	a, 1
	jp	.LBB0_59
	.local	.LBB0_212
.LBB0_212:                              ;   in Loop: Header=BB0_4 Depth=1
	ld	de, -172
	lea	iy, ix + 0
	add	iy, de
	ld	a, (iy + 0)                     ; 1-byte Folded Reload
	cp	a, 15
	ld	iyl, 0
	ld	de, -149
	lea	hl, ix + 0
	push	af
	add	hl, de
	pop	af
	push	af
	ld	a, (hl)                         ; 1-byte Folded Reload
	ld	iyh, a
	pop	af
	jp	nz, .LBB0_4
	jr	.LBB0_219
	.local	.LBB0_213
.LBB0_213:                              ; %.preheader.preheader
	ld	de, 42
	ld	bc, 0
	.local	.LBB0_214
.LBB0_214:                              ; %.preheader
                                        ; =>This Inner Loop Header: Depth=1
	ld	(ix - 91), bc
	push	bc
	pop	iy
	ld	bc, 6
	add	iy, bc
	lea	hl, iy + 0
	or	a, a
	sbc	hl, de
	jr	z, .LBB0_217
; %bb.215:                              ;   in Loop: Header=BB0_214 Depth=1
	ld	hl, _error_name.names
	ld	bc, (ix - 91)
	add	hl, bc
	ld	a, (hl)
	ld	hl, (ix - 88)
	xor	a, l
	ld	l, a
	ld	c, 127
	ld	a, l
	and	a, c
	ld	l, a
	or	a, a
	lea	bc, iy + 0
	jr	nz, .LBB0_214
; %bb.216:
	ld	hl, _error_name.names
	push	hl
	pop	iy
	ld	de, (ix - 91)
	add	iy, de
	ld	de, (iy + 3)
	jr	.LBB0_218
	.local	.LBB0_217
.LBB0_217:
	ld	de, _.str.18
	.local	.LBB0_218
.LBB0_218:                              ; %.loopexit
	ld	hl, _.str.5
	push	hl
	push	de
	call	_show_halt
	pop	hl
	pop	hl
	.local	.LBB0_219
.LBB0_219:                              ; %.loopexit41
	ld	hl, _saved_x
	push	hl
	ld	hl, _.str
	push	hl
	call	_os_SetRealVar
	pop	hl
	pop	hl
	ld	hl, _saved_y
	push	hl
	ld	hl, _.str.1
	push	hl
	call	_os_SetRealVar
	.local	.LBB0_220
.LBB0_220:
	pop	hl
	pop	hl
	call	_gfx_End
	or	a, a
	sbc	hl, hl
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end0
.Lfunc_end0:
	.size	_main, .Lfunc_end0-_main
	.section	.rodata._main,"a",@progbits
JTI0_0:
	d24	.LBB0_118
	d24	.LBB0_72
	d24	.LBB0_72
	d24	.LBB0_118
	d24	.LBB0_72
	d24	.LBB0_72
	d24	.LBB0_72
	d24	.LBB0_72
	d24	.LBB0_118
	d24	.LBB0_72
	d24	.LBB0_131
	d24	.LBB0_72
	d24	.LBB0_72
	d24	.LBB0_72
	d24	.LBB0_189
	d24	.LBB0_72
	d24	.LBB0_131
	d24	.LBB0_167
	d24	.LBB0_171
	d24	.LBB0_173
	d24	.LBB0_72
	d24	.LBB0_72
	d24	.LBB0_72
	d24	.LBB0_72
	d24	.LBB0_170
	d24	.LBB0_175
	d24	.LBB0_169
	d24	.LBB0_174
	d24	.LBB0_72
	d24	.LBB0_72
	d24	.LBB0_72
	d24	.LBB0_72
	d24	.LBB0_177
	d24	.LBB0_166
	d24	.LBB0_168
	d24	.LBB0_172
JTI0_1:
	d24	.LBB0_199
	d24	.LBB0_204
	d24	.LBB0_201
	d24	.LBB0_202
                                        ; -- End function
	.section	.text._show_halt,"ax",@progbits
	.type	_show_halt,@function            ; -- Begin function show_halt
_show_halt:                             ; @show_halt
; %bb.0:
	ld	hl, -6
	call	__frameset
	ld	hl, (ix + 6)
	ld	(ix - 6), hl
	ld	hl, (ix + 9)
	ld	(ix - 3), hl
	ld	bc, 0
	ld	hl, 320
	ld	de, 240
	push	de
	push	hl
	push	bc
	push	bc
	call	_gfx_SetClipRegion
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	hl, 255
	push	hl
	call	_gfx_FillScreen
	pop	hl
	ld	hl, _.str.10
	push	hl
	call	_draw_status
	pop	hl
	ld	hl, 1
	push	hl
	push	hl
	call	_gfx_SetTextScale
	pop	hl
	pop	hl
	ld	hl, 255
	push	hl
	call	_gfx_SetTextBGColor
	pop	hl
	ld	hl, 255
	push	hl
	call	_gfx_SetTextTransparentColor
	pop	hl
	ld	hl, 6
	push	hl
	call	_gfx_SetTextFGColor
	pop	hl
	ld	hl, 60
	push	hl
	ld	hl, 8
	push	hl
	ld	hl, (ix - 6)
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	or	a, a
	sbc	hl, hl
	push	hl
	call	_gfx_SetTextFGColor
	pop	hl
	ld	hl, 80
	push	hl
	ld	hl, 8
	push	hl
	ld	hl, (ix - 3)
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	ld	hl, 110
	push	hl
	ld	hl, 8
	push	hl
	ld	hl, _.str.11
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	call	_gfx_SwapDraw
	ld	sp, ix
	pop	ix
	jp	_wait_key
	.local	.Lfunc_end1
.Lfunc_end1:
	.size	_show_halt, .Lfunc_end1-_show_halt
                                        ; -- End function
	.section	.text._draw_status,"ax",@progbits
	.type	_draw_status,@function          ; -- Begin function draw_status
_draw_status:                           ; @draw_status
; %bb.0:
	call	__frameset0
	ld	hl, 2
	push	hl
	call	_gfx_SetColor
	pop	hl
	ld	hl, 30
	push	hl
	ld	hl, 320
	push	hl
	or	a, a
	sbc	hl, hl
	push	hl
	push	hl
	call	_gfx_FillRectangle_NoClip
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	hl, 1
	push	hl
	push	hl
	call	_gfx_SetTextScale
	pop	hl
	pop	hl
	or	a, a
	sbc	hl, hl
	push	hl
	call	_gfx_SetTextFGColor
	pop	hl
	ld	hl, 2
	push	hl
	call	_gfx_SetTextBGColor
	pop	hl
	ld	hl, 2
	push	hl
	call	_gfx_SetTextTransparentColor
	pop	hl
	ld	hl, 11
	push	hl
	ld	hl, 6
	push	hl
	ld	hl, (ix + 6)
	push	hl
	call	_gfx_PrintStringXY
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end2
.Lfunc_end2:
	.size	_draw_status, .Lfunc_end2-_draw_status
                                        ; -- End function
	.section	.text._busy_step,"ax",@progbits
	.type	_busy_step,@function            ; -- Begin function busy_step
_busy_step:                             ; @busy_step
; %bb.0:
	ld	hl, -4
	call	__frameset
	ld	hl, 2
	push	hl
	call	_gfx_SetColor
	pop	hl
	ld	hl, 19
	push	hl
	push	hl
	ld	hl, 6
	push	hl
	ld	hl, 291
	push	hl
	call	_gfx_FillRectangle_NoClip
	ld	iy, 0
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	bc, 8
	ld	d, b
	.local	.LBB3_1
.LBB3_1:                                ; =>This Inner Loop Header: Depth=1
	ld	a, (_spin_step)
	ld	e, a
	lea	hl, iy + 0
	or	a, a
	sbc	hl, bc
	jr	z, .LBB3_7
; %bb.2:                                ;   in Loop: Header=BB3_1 Depth=1
	ld	a, d
	add	a, e
	ld	l, a
	ld	e, 7
	ld	a, l
	and	a, e
	ld	l, a
	cp	a, 3
	jr	c, .LBB3_4
; %bb.3:                                ;   in Loop: Header=BB3_1 Depth=1
	ld	e, 1
	.local	.LBB3_4
.LBB3_4:                                ;   in Loop: Header=BB3_1 Depth=1
	ld	(ix - 4), d                     ; 1-byte Folded Spill
	ld	(ix - 3), iy
	ld	a, l
	or	a, a
	ld	a, 0
	ld	l, a
	jr	z, .LBB3_6
; %bb.5:                                ;   in Loop: Header=BB3_1 Depth=1
	ld	l, e
	.local	.LBB3_6
.LBB3_6:                                ;   in Loop: Header=BB3_1 Depth=1
	push	hl
	call	_gfx_SetColor
	pop	hl
	ld	hl, _spin_dx
	ld	de, (ix - 3)
	add	hl, de
	push	de
	pop	bc
	ld	a, (hl)
	ld	l, a
	rlc	l
	sbc	hl, hl
	ld	l, a
	ld	de, 299
	add	hl, de
	ld	iy, _spin_dy
	add	iy, bc
	ld	a, (iy)
	ld	e, 14
	add	a, e
	ld	e, a
	ld	bc, 3
	push	bc
	push	bc
	push	de
	push	hl
	call	_gfx_FillRectangle_NoClip
	ld	iy, (ix - 3)
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	inc	iy
	ld	d, (ix - 4)                     ; 1-byte Folded Reload
	dec	d
	ld	bc, 8
	jr	.LBB3_1
	.local	.LBB3_7
.LBB3_7:
	inc	e
	ld	l, 7
	ld	a, e
	and	a, l
	ld	l, a
	ld	(_spin_step), a
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end3
.Lfunc_end3:
	.size	_busy_step, .Lfunc_end3-_busy_step
                                        ; -- End function
	.section	.text._grid_y,"ax",@progbits
	.type	_grid_y,@function               ; -- Begin function grid_y
_grid_y:                                ; @grid_y
; %bb.0:
	ld	hl, -4
	call	__frameset
	ld	l, (ix + 6)
	ld	de, (_grid.1)
	ld	(ix - 4), de
	ld	a, (_grid.1+3)
	ld	iyl, a
	xor	a, a
	ld	(ix - 1), a
	ld	bc, (ix - 3)
	ld	b, a
	ld	c, l
	sbc	hl, hl
	ld	a, l
	call	__ultof
	ld	d, a
	ld	hl, (_grid.3)
	ld	a, (_grid.3+3)
	ld	e, a
	ld	a, d
	call	__fmul
	ld	hl, (ix - 4)
	ld	e, iyl
	call	__fadd
	push	bc
	pop	hl
	ld	e, a
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end4
.Lfunc_end4:
	.size	_grid_y, .Lfunc_end4-_grid_y
                                        ; -- End function
	.section	.text._grid_x,"ax",@progbits
	.type	_grid_x,@function               ; -- Begin function grid_x
_grid_x:                                ; @grid_x
; %bb.0:
	ld	hl, -4
	call	__frameset
	ld	l, (ix + 6)
	ld	de, (_grid.0)
	ld	(ix - 4), de
	ld	a, (_grid.0+3)
	ld	iyl, a
	xor	a, a
	ld	(ix - 1), a
	ld	bc, (ix - 3)
	ld	b, a
	ld	c, l
	sbc	hl, hl
	ld	a, l
	call	__ultof
	ld	d, a
	ld	hl, (_grid.2)
	ld	a, (_grid.2+3)
	ld	e, a
	ld	a, d
	call	__fmul
	ld	hl, (ix - 4)
	ld	e, iyl
	call	__fadd
	push	bc
	pop	hl
	ld	e, a
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end5
.Lfunc_end5:
	.size	_grid_x, .Lfunc_end5-_grid_x
                                        ; -- End function
	.section	.text._to_px,"ax",@progbits
	.type	_to_px,@function                ; -- Begin function to_px
_to_px:                                 ; @to_px
; %bb.0:
	call	__frameset0
	ld	bc, (ix + 6)
	ld	hl, (_win.0)
	ld	a, (_win.0+3)
	ld	e, a
	ld	a, (ix + 9)
	call	__fsub
	push	bc
	pop	iy
	ld	d, a
	ld	bc, (_win.1)
	ld	a, (_win.1+3)
	call	__fsub
	push	bc
	pop	hl
	ld	e, a
	lea	bc, iy + 0
	ld	a, d
	call	__fdiv
	ld	hl, -8126464
	ld	e, 67
	call	__fmul
	or	a, a
	sbc	hl, hl
	ld	e, 63
	call	__fadd
	ld	l, a
	push	hl
	push	bc
	call	_floorf
	push	hl
	pop	bc
	ld	a, e
	pop	hl
	pop	hl
	call	__ftol
	push	bc
	pop	hl
	ld	de, 27
	add	hl, de
	pop	ix
	ret
	.local	.Lfunc_end6
.Lfunc_end6:
	.size	_to_px, .Lfunc_end6-_to_px
                                        ; -- End function
	.section	.text._to_py,"ax",@progbits
	.type	_to_py,@function                ; -- Begin function to_py
_to_py:                                 ; @to_py
; %bb.0:
	ld	hl, -4
	call	__frameset
	ld	hl, (ix + 6)
	ld	iy, (_win.4)
	ld	a, (_win.4+3)
	ld	d, a
	lea	bc, iy + 0
	ld	e, (ix + 9)
	call	__fsub
	ld	(ix - 3), bc
	ld	(ix - 4), a                     ; 1-byte Folded Spill
	ld	hl, (_win.3)
	ld	a, (_win.3+3)
	ld	e, a
	lea	bc, iy + 0
	ld	a, d
	call	__fsub
	push	bc
	pop	hl
	ld	e, a
	ld	bc, (ix - 3)
	ld	a, (ix - 4)                     ; 1-byte Folded Reload
	call	__fdiv
	ld	hl, 2359296
	ld	e, 67
	call	__fmul
	or	a, a
	sbc	hl, hl
	ld	e, 63
	call	__fadd
	ld	l, a
	push	hl
	push	bc
	call	_floorf
	push	hl
	pop	bc
	ld	a, e
	pop	hl
	pop	hl
	call	__ftol
	push	bc
	pop	hl
	ld	de, 52
	add	hl, de
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end7
.Lfunc_end7:
	.size	_to_py, .Lfunc_end7-_to_py
                                        ; -- End function
	.section	.text._wait_key,"ax",@progbits
	.type	_wait_key,@function             ; -- Begin function wait_key
_wait_key:                              ; @wait_key
; %bb.0:
	.local	.LBB8_1
.LBB8_1:                                ; =>This Inner Loop Header: Depth=1
	call	_os_GetCSC
	ld	l, a
	or	a, a
	jr	z, .LBB8_1
; %bb.2:
	ld	a, l
	ret
	.local	.Lfunc_end8
.Lfunc_end8:
	.size	_wait_key, .Lfunc_end8-_wait_key
                                        ; -- End function
	.section	.text._zoom_window,"ax",@progbits
	.type	_zoom_window,@function          ; -- Begin function zoom_window
_zoom_window:                           ; @zoom_window
; %bb.0:
	ld	hl, -40
	call	__frameset
	ld	d, 63
	ld	bc, (_win.0)
	ld	(ix - 6), bc
	ld	a, (_win.0+3)
	ld	e, a
	ld	(ix - 9), e
	ld	hl, (_win.1)
	ld	(ix - 30), hl
	ld	a, (_win.1+3)
	ld	iyl, a
	ld	a, e
	ld	e, iyl
	call	__fadd
	or	a, a
	sbc	hl, hl
	ld	e, d
	call	__fmul
	ld	(ix - 3), bc
	ld	(ix - 18), a                    ; 1-byte Folded Spill
	ld	bc, (_win.3)
	ld	(ix - 12), bc
	ld	a, (_win.3+3)
	ld	e, a
	ld	(ix - 15), e
	ld	hl, (_win.4)
	ld	(ix - 27), hl
	ld	a, (_win.4+3)
	ld	iyh, a
	ld	a, e
	ld	e, iyh
	call	__fadd
	or	a, a
	sbc	hl, hl
	ld	e, d
	call	__fmul
	ld	(ix - 21), bc
	ld	(ix - 24), a                    ; 1-byte Folded Spill
	ld	bc, (ix - 30)
	ld	a, iyl
	ld	hl, (ix - 6)
	ld	e, (ix - 9)                     ; 1-byte Folded Reload
	call	__fsub
	or	a, a
	sbc	hl, hl
	ld	e, d
	call	__fmul
	ld	hl, (ix + 6)
	ld	e, (ix + 9)
	call	__fmul
	ld	(ix - 6), bc
	ld	(ix - 9), a                     ; 1-byte Folded Spill
	ld	bc, (ix - 27)
	ld	a, iyh
	ld	hl, (ix - 12)
	ld	e, (ix - 15)                    ; 1-byte Folded Reload
	call	__fsub
	or	a, a
	sbc	hl, hl
	ld	e, d
	call	__fmul
	ld	hl, (ix + 6)
	ld	e, (ix + 9)
	call	__fmul
	ld	(ix - 12), bc
	ld	(ix - 15), a                    ; 1-byte Folded Spill
	ld	bc, (ix - 3)
	ld	d, (ix - 18)                    ; 1-byte Folded Reload
	ld	a, d
	ld	iy, (ix - 6)
	lea	hl, iy + 0
	ld	e, (ix - 9)                     ; 1-byte Folded Reload
	call	__fsub
	ld	(ix - 30), bc
	ld	l, a
	ld	(ix - 27), hl
	ld	bc, (ix - 3)
	ld	a, d
	lea	hl, iy + 0
	call	__fadd
	ld	(ix - 33), bc
	ld	l, a
	ld	(ix - 18), hl
	ld	iy, (ix - 21)
	lea	bc, iy + 0
	ld	d, (ix - 24)                    ; 1-byte Folded Reload
	ld	a, d
	ld	hl, (ix - 12)
	ld	e, (ix - 15)                    ; 1-byte Folded Reload
	call	__fsub
	ld	(ix - 39), bc
	ld	l, a
	ld	(ix - 36), hl
	lea	bc, iy + 0
	ld	a, d
	ld	iy, (ix - 12)
	lea	hl, iy + 0
	ld	d, (ix - 15)                    ; 1-byte Folded Reload
	ld	e, d
	call	__fadd
	ld	(ix - 24), bc
	ld	l, a
	ld	(ix - 21), hl
	ld	bc, (ix - 6)
	ld	a, (ix - 9)                     ; 1-byte Folded Reload
	or	a, a
	sbc	hl, hl
	ld	e, 64
	call	__fmul
	ld	(ix - 3), bc
	ld	(ix - 6), a                     ; 1-byte Folded Spill
	lea	bc, iy + 0
	ld	a, d
	call	__fmul
	push	bc
	pop	iy
	ld	d, a
	ld	hl, (ix - 3)
	ld	e, (ix - 6)                     ; 1-byte Folded Reload
	ld	bc, -8187281
	ld	a, 58
	call	__fcmp
	jp	m, .LBB9_5
; %bb.1:
	lea	hl, iy + 0
	ld	e, d
	call	__fcmp
	jp	m, .LBB9_5
; %bb.2:
	ld	hl, (ix - 27)
	push	hl
	ld	hl, (ix - 30)
	push	hl
	call	_fabsf
	ld	(ix - 3), hl
	ld	(ix - 6), e                     ; 1-byte Folded Spill
	pop	hl
	pop	hl
	ld	hl, (ix - 18)
	push	hl
	ld	hl, (ix - 33)
	push	hl
	call	_fabsf
	ld	(ix - 9), hl
	ld	(ix - 12), e                    ; 1-byte Folded Spill
	pop	hl
	pop	hl
	ld	hl, (ix - 36)
	push	hl
	ld	hl, (ix - 39)
	push	hl
	call	_fabsf
	ld	(ix - 15), hl
	ld	(ix - 40), e                    ; 1-byte Folded Spill
	pop	hl
	pop	hl
	ld	hl, (ix - 21)
	push	hl
	ld	hl, (ix - 24)
	push	hl
	call	_fabsf
	push	hl
	pop	iy
	ld	d, e
	pop	hl
	pop	hl
	ld	hl, -3977344
	ld	e, 71
	ld	bc, (ix - 3)
	ld	a, (ix - 6)                     ; 1-byte Folded Reload
	call	__fcmp
	jp	m, .LBB9_5
; %bb.3:
	ld	bc, (ix - 9)
	ld	a, (ix - 12)                    ; 1-byte Folded Reload
	call	__fcmp
	jp	m, .LBB9_5
; %bb.4:
	ld	bc, (ix - 15)
	ld	a, (ix - 40)                    ; 1-byte Folded Reload
	call	__fcmp
	jp	p, .LBB9_7
	.local	.LBB9_5
.LBB9_5:
	ld	l, 0
	.local	.LBB9_6
.LBB9_6:
	ld	a, l
	ld	sp, ix
	pop	ix
	ret
	.local	.LBB9_7
.LBB9_7:
	lea	bc, iy + 0
	ld	a, d
	call	__fcmp
	ld	l, 0
	jp	m, .LBB9_6
; %bb.8:
	ld	l, 1
	ld	de, (ix - 30)
	ld	(_win.0), de
	ld	de, (ix - 27)
	ld	a, e
	ld	(_win.0+3), a
	ld	de, (ix - 33)
	ld	(_win.1), de
	ld	de, (ix - 18)
	ld	a, e
	ld	(_win.1+3), a
	ld	de, (ix - 39)
	ld	(_win.3), de
	ld	de, (ix - 36)
	ld	a, e
	ld	(_win.3+3), a
	ld	de, (ix - 24)
	ld	(_win.4), de
	ld	de, (ix - 21)
	ld	a, e
	ld	(_win.4+3), a
	jr	.LBB9_6
	.local	.Lfunc_end9
.Lfunc_end9:
	.size	_zoom_window, .Lfunc_end9-_zoom_window
                                        ; -- End function
	.section	.bss._win.0,"aw",@nobits
	.balign	1
	.local	_win.0
_win.0:
	.zero	4

	.section	.bss._win.1,"aw",@nobits
	.balign	1
	.local	_win.1
_win.1:
	.zero	4

	.section	.bss._win.2,"aw",@nobits
	.balign	1
	.local	_win.2
_win.2:
	.zero	4

	.section	.bss._win.3,"aw",@nobits
	.balign	1
	.local	_win.3
_win.3:
	.zero	4

	.section	.bss._win.4,"aw",@nobits
	.balign	1
	.local	_win.4
_win.4:
	.zero	4

	.section	.bss._win.5,"aw",@nobits
	.balign	1
	.local	_win.5
_win.5:
	.zero	4

	.section	.rodata._.str,"a",@progbits
	.balign	1
	.local	_.str
_.str:
	.asciz	"X\000\000"

	.section	.bss._saved_x,"aw",@nobits
	.balign	1
	.local	_saved_x
_saved_x:
	.zero	9

	.section	.rodata._.str.1,"a",@progbits
	.balign	1
	.local	_.str.1
_.str.1:
	.asciz	"Y\000\000"

	.section	.bss._saved_y,"aw",@nobits
	.balign	1
	.local	_saved_y
_saved_y:
	.zero	9

	.section	.rodata._.str.2,"a",@progbits
	.balign	1
	.local	_.str.2
_.str.2:
	.asciz	"^\020\000"

	.section	.rodata._.str.3,"a",@progbits
	.balign	1
	.local	_.str.3
_.str.3:
	.asciz	"Y1 is empty."

	.section	.rodata._.str.4,"a",@progbits
	.balign	1
	.local	_.str.4
_.str.4:
	.asciz	"Type dy/dx in Y1 with [y=], then run again."

	.section	.bss._grid.0,"aw",@nobits
	.balign	1
	.local	_grid.0
_grid.0:
	.zero	4

	.section	.bss._grid.1,"aw",@nobits
	.balign	1
	.local	_grid.1
_grid.1:
	.zero	4

	.section	.bss._grid.2,"aw",@nobits
	.balign	1
	.local	_grid.2
_grid.2:
	.zero	4

	.section	.bss._grid.3,"aw",@nobits
	.balign	1
	.local	_grid.3
_grid.3:
	.zero	4

	.section	.bss._grid.4,"aw",@nobits
	.balign	1
	.local	_grid.4
_grid.4:
	.zero	1

	.section	.bss._grid.5,"aw",@nobits
	.balign	1
	.local	_grid.5
_grid.5:
	.zero	1

	.section	.data._grid_cols,"aw",@progbits
	.balign	1
	.local	_grid_cols
_grid_cols:
	db	16                              ; 0x10

	.section	.data._grid_rows,"aw",@progbits
	.balign	1
	.local	_grid_rows
_grid_rows:
	db	10                              ; 0xa

	.section	.rodata._.str.5,"a",@progbits
	.balign	1
	.local	_.str.5
_.str.5:
	.asciz	"Fix Y1 with [y=], then run again."

	.section	.bss._field,"aw",@nobits
	.balign	1
	.local	_field
_field:
	.zero	9600

	.section	.rodata._is_math_error.math_errors,"a",@progbits
	.balign	1
	.local	_is_math_error.math_errors
_is_math_error.math_errors:
	d24	129                             ; 0x81
	d24	130                             ; 0x82
	d24	132                             ; 0x84
	d24	135                             ; 0x87

	.section	.bss._spin_step,"aw",@nobits
	.balign	1
	.local	_spin_step
_spin_step:
	.zero	1

	.section	.rodata._spin_dx,"a",@progbits
	.balign	1
	.local	_spin_dx
_spin_dx:
	.ascii	"\000\005\007\005\000\373\371\373"

	.section	.rodata._spin_dy,"a",@progbits
	.balign	1
	.local	_spin_dy
_spin_dy:
	.ascii	"\371\373\000\005\007\005\000\373"

	.section	.rodata._.str.6,"a",@progbits
	.balign	1
	.local	_.str.6
_.str.6:
	.zero	1

	.section	.rodata._.str.7,"a",@progbits
	.balign	1
	.local	_.str.7
_.str.7:
	.asciz	"arrows pan    [+] [-] zoom in / out"

	.section	.rodata._.str.8,"a",@progbits
	.balign	1
	.local	_.str.8
_.str.8:
	.asciz	"[zoom] square   [window]   [clear] quit"

	.section	.rodata._.str.9,"a",@progbits
	.balign	1
	.local	_.str.9
_.str.9:
	.asciz	"Calculating..."

	.section	.rodata._.str.10,"a",@progbits
	.balign	1
	.local	_.str.10
_.str.10:
	.asciz	"SLOPE FIELD stopped"

	.section	.rodata._.str.11,"a",@progbits
	.balign	1
	.local	_.str.11
_.str.11:
	.asciz	"Press any key to quit."

	.section	.rodata._error_name.names,"a",@progbits
	.balign	1
	.local	_error_name.names
_error_name.names:
	d24	136                             ; 0x88
	d24	_.str.12
	d24	137                             ; 0x89
	d24	_.str.13
	d24	138                             ; 0x8a
	d24	_.str.14
	d24	141                             ; 0x8d
	d24	_.str.15
	d24	143                             ; 0x8f
	d24	_.str.16
	d24	142                             ; 0x8e
	d24	_.str.17

	.section	.rodata._.str.12,"a",@progbits
	.balign	1
	.local	_.str.12
_.str.12:
	.asciz	"Error in Y1: SYNTAX"

	.section	.rodata._.str.13,"a",@progbits
	.balign	1
	.local	_.str.13
_.str.13:
	.asciz	"Error in Y1: DATA TYPE"

	.section	.rodata._.str.14,"a",@progbits
	.balign	1
	.local	_.str.14
_.str.14:
	.asciz	"Error in Y1: ARGUMENT"

	.section	.rodata._.str.15,"a",@progbits
	.balign	1
	.local	_.str.15
_.str.15:
	.asciz	"Error in Y1: UNDEFINED"

	.section	.rodata._.str.16,"a",@progbits
	.balign	1
	.local	_.str.16
_.str.16:
	.asciz	"Error in Y1: INVALID"

	.section	.rodata._.str.17,"a",@progbits
	.balign	1
	.local	_.str.17
_.str.17:
	.asciz	"Error in Y1: MEMORY"

	.section	.rodata._.str.18,"a",@progbits
	.balign	1
	.local	_.str.18
_.str.18:
	.asciz	"Error in Y1"

	.section	.rodata._.str.19,"a",@progbits
	.balign	1
	.local	_.str.19
_.str.19:
	.asciz	"Not a number"

	.section	.rodata._.str.20,"a",@progbits
	.balign	1
	.local	_.str.20
_.str.20:
	.asciz	"Value too large"

	.section	.rodata._.str.21,"a",@progbits
	.balign	1
	.local	_.str.21
_.str.21:
	.asciz	"WINDOW"

	.section	.rodata._setting_label,"a",@progbits
	.balign	1
	.local	_setting_label
_setting_label:
	d24	_.str.24
	d24	_.str.25
	d24	_.str.26
	d24	_.str.27
	d24	_.str.28
	d24	_.str.29
	d24	_.str.30
	d24	_.str.31

	.section	.rodata._.str.22,"a",@progbits
	.balign	1
	.local	_.str.22
_.str.22:
	.asciz	"_"

	.section	.rodata._.str.23,"a",@progbits
	.balign	1
	.local	_.str.23
_.str.23:
	.asciz	"[enter] next  [clear] erase  [graph] draw"

	.section	.rodata._.str.24,"a",@progbits
	.balign	1
	.local	_.str.24
_.str.24:
	.asciz	"Xmin="

	.section	.rodata._.str.25,"a",@progbits
	.balign	1
	.local	_.str.25
_.str.25:
	.asciz	"Xmax="

	.section	.rodata._.str.26,"a",@progbits
	.balign	1
	.local	_.str.26
_.str.26:
	.asciz	"Xscl="

	.section	.rodata._.str.27,"a",@progbits
	.balign	1
	.local	_.str.27
_.str.27:
	.asciz	"Ymin="

	.section	.rodata._.str.28,"a",@progbits
	.balign	1
	.local	_.str.28
_.str.28:
	.asciz	"Ymax="

	.section	.rodata._.str.29,"a",@progbits
	.balign	1
	.local	_.str.29
_.str.29:
	.asciz	"Yscl="

	.section	.rodata._.str.30,"a",@progbits
	.balign	1
	.local	_.str.30
_.str.30:
	.asciz	"Cols="

	.section	.rodata._.str.31,"a",@progbits
	.balign	1
	.local	_.str.31
_.str.31:
	.asciz	"Rows="

	.section	.rodata._.str.32,"a",@progbits
	.balign	1
	.local	_.str.32
_.str.32:
	.asciz	"Xmin must be less than Xmax"

	.section	.rodata._.str.33,"a",@progbits
	.balign	1
	.local	_.str.33
_.str.33:
	.asciz	"Ymin must be less than Ymax"

	.section	.rodata._.str.34,"a",@progbits
	.balign	1
	.local	_.str.34
_.str.34:
	.asciz	"Xscl can't be negative"

	.section	.rodata._.str.35,"a",@progbits
	.balign	1
	.local	_.str.35
_.str.35:
	.asciz	"Yscl can't be negative"

	.section	.rodata._.str.36,"a",@progbits
	.balign	1
	.local	_.str.36
_.str.36:
	.asciz	"Cols must be a whole number 1-40"

	.section	.rodata._.str.37,"a",@progbits
	.balign	1
	.local	_.str.37
_.str.37:
	.asciz	"Rows must be a whole number 1-30"

	.ident	"clang version 19.1.0 (https://github.com/CE-Programming/llvm-project ef28e9c54cd1333a6091ab2ffbd315b465fc5090)"
	.section	".note.GNU-stack","",@progbits
	.extern	_os_RealToFloat
	.extern	__ldivu
	.extern	_llvm.eh.sjlj.functioncontext
	.extern	_gfx_PrintString
	.extern	__ftoul
	.extern	_llvm.lifetime.end.p0
	.extern	_os_GetRealVar
	.extern	__ltof
	.extern	__Unwind_SjLj_Unregister
	.extern	_gfx_FillScreen
	.extern	_gfx_FillRectangle_NoClip
	.extern	__fsub
	.extern	_gfx_PrintStringXY
	.extern	__fmul
	.extern	_gfx_SetColor
	.extern	_llvm.fabs.f32
	.extern	_os_GetCSC
	.extern	_gfx_End
	.extern	__lsub
	.extern	_gfx_Line
	.extern	_llvm.eh.sjlj.setup.dispatch
	.extern	_os_EvalVar
	.extern	__lcmpzero
	.extern	_llvm.frameaddress.p0
	.extern	_llvm.stackrestore.p0
	.extern	__lcmpu
	.extern	_llvm.fmuladd.f32
	.extern	_fabsf
	.extern	_gfx_SetTextFGColor
	.extern	__fneg
	.extern	_gfx_SetTextScale
	.extern	_sqrtf
	.extern	_gfx_Begin
	.extern	__ladd
	.extern	_llvm.sqrt.f32
	.extern	_llvm.floor.f32
	.extern	_llvm.smax.i24
	.extern	__lcmps
	.extern	__fadd
	.extern	__fcmp
	.extern	_gfx_SetTextBGColor
	.extern	_gfx_SwapDraw
	.extern	_llvm.eh.sjlj.lsda
	.extern	_os_FloatToReal
	.extern	_os_GetAnsData
	.extern	__lor
	.extern	__frameset
	.extern	__ftol
	.extern	__imulu
	.extern	_os_SetRealVar
	.extern	__setflag
	.extern	__fdiv
	.extern	_floorf
	.extern	_llvm.eh.sjlj.callsite
	.extern	_llvm.stacksave.p0
	.extern	__ultof
	.extern	_llvm.lifetime.start.p0
	.extern	_gfx_SetClipRegion
	.extern	__frameset0
	.extern	__Unwind_SjLj_Register
	.extern	_gfx_SetTextTransparentColor
	.extern	_os_GetEquationData
	.extern	_gfx_SetDraw
	.extern	_ceilf
	.extern	_llvm.ceil.f32

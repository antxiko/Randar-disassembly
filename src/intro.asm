; ==========================================================================
; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - SIN.BIN: el logotipo de KEMSX en espiral
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ======================================================================
; CODIGO 0xa000..0xa0b8  (184 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL LOGOTIPO DE KEMSX =====
; Cinco sprites, uno por letra, que recorren el mismo camino de 146 pasos separados por unos puntos hasta quedar en fila. El camino,
; los dibujos y las fichas de los sprites van en SIN.DAT, desde 0xD100.
; ----------------------------------------------------------------------
intro:		; Los dibujos a la VRAM
	ld hl,0d230h		;a000   ; los cinco dibujos, 32 bytes cada uno
	ld de,07800h		;a003   ; la tabla de dibujos de sprites en SCREEN 5
	ld bc,000a0h		;a006
	call 0005ch		;a009   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	ld a,095h		;a00c   ; 148 pasos
	ld (0d2e4h),a		;a00e   ; 0xD2E4 pasos que quedan
	ld bc,0d100h		;a011   ; el camino: Y y X de cada paso
	ld (0d2e5h),bc		;a014   ; 0xD2E5 por donde va el camino
paso:		; Un paso
	ld a,(0d2e4h)		;a018   ; 0xD2E4 pasos que quedan
	dec a			;a01b   ; cuantos quedan
	jp z,intro_fin		;a01c   ; se acabo
	ld (0d2e4h),a		;a01f   ; 0xD2E4 pasos que quedan
	ld bc,(0d2e5h)		;a022   ; donde se va en el camino
	ld a,(bc)			;a026
	ld b,020h		;a027   ; el primero, 32 puntos a la izquierda
	sub b			;a029
	ld (0d2d1h),a		;a02a   ; su X
	ld bc,(0d2e5h)		;a02d   ; 0xD2E5 por donde va el camino
	inc bc			;a031   ; el byte siguiente
	ld a,(bc)			;a032
	ld (0d2d0h),a		;a033   ; su Y
	dec bc			;a036   ; vuelve al principio del paso para el sprite siguiente
	ld (0d2e5h),bc		;a037   ; 0xD2E5 por donde va el camino
	ld bc,(0d2e5h)		;a03b   ; 0xD2E5 por donde va el camino
	ld a,(bc)			;a03f
	ld b,010h		;a040   ; el segundo, 16 a la izquierda
	sub b			;a042
	ld (0d2d5h),a		;a043   ; su X
	ld bc,(0d2e5h)		;a046   ; 0xD2E5 por donde va el camino
	inc bc			;a04a
	ld a,(bc)			;a04b
	ld (0d2d4h),a		;a04c   ; su Y
	dec bc			;a04f
	ld (0d2e5h),bc		;a050   ; 0xD2E5 por donde va el camino
	ld bc,(0d2e5h)		;a054   ; 0xD2E5 por donde va el camino
	ld a,(bc)			;a058
	ld (0d2d9h),a		;a059   ; el tercero, en el sitio
	ld bc,(0d2e5h)		;a05c   ; 0xD2E5 por donde va el camino
	inc bc			;a060
	ld a,(bc)			;a061
	ld (0d2d8h),a		;a062   ; su Y
	dec bc			;a065
	ld (0d2e5h),bc		;a066   ; 0xD2E5 por donde va el camino
	ld bc,(0d2e5h)		;a06a   ; 0xD2E5 por donde va el camino
	ld a,(bc)			;a06e
	ld b,010h		;a06f   ; el cuarto, 16 a la derecha
	add a,b			;a071
	ld (0d2ddh),a		;a072   ; su X
	ld bc,(0d2e5h)		;a075   ; 0xD2E5 por donde va el camino
	inc bc			;a079
	ld a,(bc)			;a07a
	ld (0d2dch),a		;a07b   ; su Y
	dec bc			;a07e
	ld (0d2e5h),bc		;a07f   ; 0xD2E5 por donde va el camino
	ld bc,(0d2e5h)		;a083   ; 0xD2E5 por donde va el camino
	ld a,(bc)			;a087
	ld b,020h		;a088   ; el quinto, 32 a la derecha
	add a,b			;a08a
	ld (0d2e1h),a		;a08b   ; su X
	ld bc,(0d2e5h)		;a08e   ; 0xD2E5 por donde va el camino
	inc bc			;a092
	ld a,(bc)			;a093
	ld (0d2e0h),a		;a094   ; su Y
	inc bc			;a097   ; y aqui si se pasa al paso siguiente
	ld (0d2e5h),bc		;a098   ; 0xD2E5 por donde va el camino
	ld hl,0d2d0h		;a09c   ; las cinco fichas
	ld de,07600h		;a09f   ; la tabla de fichas de sprites
	ld bc,00014h		;a0a2
	call 0005ch		;a0a5   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	ld a,008h		;a0a8   ; ocho vueltas de 175: unos 5 milisegundos
espera:		; Una vuelta
	ld b,0afh		;a0aa
espera_dentro:		; Gasta tiempo
	djnz espera_dentro		;a0ac   ; espera_dentro: Gasta tiempo
	dec a			;a0ae
	jr nz,espera		;a0af   ; espera: Una vuelta
	ld a,(0d2e4h)		;a0b1   ; cuantos quedan
	jp paso		;a0b4   ; paso: Un paso
intro_fin:		; Al BASIC
	ret			;a0b7

; ----------------------------------------------------------------------
; DATOS sobra: Un cero que sobra
;   0xa0b8..0xa0b9  (1 bytes)
DATA_sobra:
	defb 000h	; a0b8

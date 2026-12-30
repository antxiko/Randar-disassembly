; ==========================================================================
; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - el sector 0, el arranque de un disco formateado
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ----------------------------------------------------------------------
; DATOS salto_pc: Un salto de PC, como en todos los discos
;   0xc000..0xc003  (3 bytes)

; ----------------------------------------------------------------------
; ===== EL SECTOR DE ARRANQUE =====
; El que pone FORMAT en un disco de dos caras. Busca MSXDOS.SYS y, como no esta, devuelve el mando a la ROM de disco, que arranca el BASIC y
; ejecuta AUTOEXEC.BAS. El juego no lo cambia.
; ----------------------------------------------------------------------
DATA_salto_pc:
	defb 0ebh,0feh,090h	; c000

; ----------------------------------------------------------------------
; DATOS marca: "SNYJX205": el nombre que escribio el ordenador que lo formateo
;   0xc003..0xc00b  (8 bytes)
DATA_marca:
	defb 053h,04eh,059h,04ah,058h,032h,030h,035h	; c003  SNYJX205

; ----------------------------------------------------------------------
; DATOS formato: Los numeros del formato: 512 bytes por sector, 2 por trozo, 2
;   FAT, 112 fichas, 1.440 sectores, F9, 3 sectores por FAT, 9 por pista y 2
;   caras
;   0xc00b..0xc01e  (19 bytes)
DATA_formato:
	defw 00200h	; c00b
	defb 002h,001h	; c00d
	defw 00200h,00070h	; c00f
	defb 0a0h	; c013
	defw 0f905h,00003h,00009h,00002h,00000h	; c014

; ======================================================================
; CODIGO 0xc01e..0xc056  (56 bytes)
; ======================================================================


arranca:		; La ROM entra aqui; la primera vez, sin acarreo
	ret nc			;c01e   ; a la primera no hace nada
	ld (0c059h),de		;c01f   ; DE: donde guarda la ROM su gancho de errores
	ld (0c0d0h),a		;c023   ; de quien es la llamada
	ld (hl),056h		;c026   ; los errores de disco, a 0xC058
	inc hl			;c028
	ld (hl),0c0h		;c029
arranca_C02B:
	ld sp,0f51fh		;c02b   ; la pila, debajo del programa
	ld de,0c0abh		;c02e   ; la ficha de MSXDOS.SYS
	ld c,00fh		;c031   ; 0F: abrir un fichero
	call 0f37dh		;c033   ; el BDOS
	inc a			;c036   ; FF: no esta
	jp z,sin_msxdos		;c037   ; no esta: aqui acaba siempre este disco
	ld de,00100h		;c03a   ; desde 0x0100
	ld c,01ah		;c03d   ; 1A: donde se va a leer
	call 0f37dh		;c03f   ; el BDOS
	ld hl,00001h		;c042   ; trozos de un byte
	ld (0c0b9h),hl		;c045
	ld hl,03f00h		;c048   ; 16.128 como mucho
	ld de,0c0abh		;c04b
	ld c,027h		;c04e   ; 27: leer
	call 0f37dh		;c050   ; el BDOS
	jp 00100h		;c053   ; y a ejecutarlo

; ----------------------------------------------------------------------
; DATOS errores: Donde esta la rutina que sigue, para los errores de disco
;   0xc056..0xc058  (2 bytes)
DATA_errores:
	defw 0c058h	; c056  -> error_disco

; ======================================================================
; CODIGO 0xc058..0xc085  (45 bytes)
; ======================================================================


error_disco:		; La ROM llama aqui si algo falla al leer
	call 00000h		;c058   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | la direccion la pone la 0xC01F
	ld a,c			;c05b   ; que ha pasado
	and 0feh		;c05c
	cp 002h		;c05e   ; lector sin preparar
	jp nz,otra_vez		;c060   ; otra_vez: Pide una tecla y lo intenta otra vez
sin_msxdos:		; Si se vino al encender, al BASIC
	ld a,(0c0d0h)		;c063
	and a			;c066
	jp z,04022h		;c067   ; en la ROM de disco: arranca el BASIC de disco
otra_vez:		; Pide una tecla y lo intenta otra vez
	ld de,0c085h		;c06a
	call escribe		;c06d   ; el mensaje
	ld c,007h		;c070   ; 7: leer una tecla
	call 0f37dh		;c072   ; el BDOS
	jr $-74		;c075
escribe:		; Escribe hasta el cero
	ld a,(de)			;c077
	or a			;c078
	ret z			;c079
	push de			;c07a
	ld e,a			;c07b
	ld c,006h		;c07c   ; 6: una letra a la pantalla
	call 0f37dh		;c07e   ; el BDOS
	pop de			;c081
	inc de			;c082
	jr escribe		;c083   ; escribe: Escribe hasta el cero

; ----------------------------------------------------------------------
; DATOS texto_error: "Boot error / Press any key for retry"
;   0xc085..0xc0ab  (38 bytes)
DATA_texto_error:
	defb 042h,06fh,06fh,074h,020h,065h,072h,072h,06fh,072h,00dh,00ah,050h,072h,065h,073h	; c085  Boot error..Pres
	defb 073h,020h,061h,06eh,079h,020h,06bh,065h,079h,020h,066h,06fh,072h,020h,072h,065h	; c095  s any key for re
	defb 074h,072h,079h,00dh,00ah,000h	; c0a5

; ----------------------------------------------------------------------
; DATOS ficha_msxdos: La ficha para abrir MSXDOS.SYS
;   0xc0ab..0xc0d0  (37 bytes)
DATA_ficha_msxdos:
	defb 000h,04dh,053h,058h,044h,04fh,053h,020h,020h,053h,059h,053h,000h,000h,000h,000h	; c0ab  .MSXDOS  SYS....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0bb  ................
	defb 000h,000h,000h,000h,000h	; c0cb

; ----------------------------------------------------------------------
; DATOS ceros: El motivo de la llamada, y ceros
;   0xc0d0..0xc200  (304 bytes)
DATA_ceros:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c100  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c110  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c120  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c130  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c140  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c150  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c160  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c170  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c180  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c190  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1f0  ................

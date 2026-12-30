; ==========================================================================
; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - SPEM1.OBJ: el codigo del editor de sprites de MSX1
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d000


; ----------------------------------------------------------------------
; DATOS rutinas: Once direcciones: la de leer una palabra, poner y quitar el
;   gancho, las variables, repintar la lupa y la tabla, y cinco de copiar
;   0xd000..0xd016  (22 bytes)

; ----------------------------------------------------------------------
; ===== EL CODIGO DEL EDITOR DE SPRITES =====
; No es del juego: es el que carga el SPEM de su mismo numero. El BASIC lee la direccion de cada rutina de la tabla del principio con
; USR(&HD002), &HD004..., porque la que hay en 0xD05C devuelve la palabra que haya donde se le diga.
; Las variables estan en 0xD800: el BASIC las llama RQ.
; ----------------------------------------------------------------------
DATA_rutinas:
	defw 0d05ch	; d000  -> lee_palabra
	defw 0d016h	; d002  -> pon_gancho
	defw 0d044h	; d004  -> quita_gancho
	defw 0d800h	; d006
	defw 0d413h	; d008  -> pinta_lupa
	defw 0d458h	; d00a  -> pinta_tabla
	defw 0d125h	; d00c  -> copia_a_vram
	defw 0d11ch	; d00e  -> copia_a_memoria
	defw 0d12eh	; d010  -> copia_en_vram
	defw 0d137h	; d012  -> llena_vram
	defw 0d143h	; d014  -> compara_vram

; ======================================================================
; CODIGO 0xd016..0xd1d8  (450 bytes)
; ======================================================================


pon_gancho:		; Se mete en H.TIMI, si no esta ya, y pinta la pantalla
	di			;d016
	ld a,(0fd9fh)		;d017   ; lo que hay en H.TIMI
	cp 0c3h		;d01a   ; la direccion a la que salta
	jr nz,pon_gancho_D029		;d01c
	ld hl,(0fda0h)		;d01e
	ld de,interrupcion		;d021
	and a			;d024
	sbc hl,de		;d025
	jr z,pon_gancho_D03F		;d027
pon_gancho_D029:
	ld bc,00005h		;d029   ; guarda los cinco bytes que habia
	ld hl,0fd9fh		;d02c
	ld de,0d80bh		;d02f   ; 0xD80B el gancho que habia
	ldir		;d032
	ld a,0c3h		;d034   ; C3: un salto
	ld (0fd9fh),a		;d036
	ld hl,interrupcion		;d039
	ld (0fda0h),hl		;d03c
pon_gancho_D03F:
	call pinta_todo		;d03f   ; repinta todo
	ei			;d042
	ret			;d043
quita_gancho:		; Repone lo que habia en H.TIMI
	di			;d044
	ld bc,00005h		;d045
	ld hl,0d80bh		;d048   ; 0xD80B el gancho que habia
	ld de,0fd9fh		;d04b
	ldir		;d04e
	ei			;d050
	ret			;d051

; ----------------------------------------------------------------------
; Diez bytes que hacen de rutina: es lo que se pone en H.TIMI
; ----------------------------------------------------------------------
interrupcion:		; Lo que se ejecuta 60 veces por segundo
	call 0d80bh		;d052   ; el gancho viejo, donde se guardo
	call cada_cuadro		;d055   ; lo que haya pedido el BASIC
	nop			;d058   ; sitio para otra llamada que no se puso
	nop			;d059
	nop			;d05a
	ret			;d05b
lee_palabra:		; USR: devuelve la palabra que hay en la direccion que se le pasa
	inc hl			;d05c   ; el numero va dos bytes mas alla
	inc hl			;d05d
	ld e,(hl)			;d05e
	inc hl			;d05f
	ld d,(hl)			;d060
	inc de			;d061
	ld a,(de)			;d062   ; el byte alto
	ld (hl),a			;d063
	dec hl			;d064
	dec de			;d065
	ld a,(de)			;d066
	ld (hl),a			;d067
	dec hl			;d068
	dec hl			;d069
	ret			;d06a
lee_mandos:		; Junta los dos mandos y los cursores en 0xD808
	ld hl,0d808h		;d06b   ; 0xD808 mandos y cursores
	ld e,08fh		;d06e   ; el mando 1: por el registro 15 del PSG
	call lee_un_mando		;d070   ; lee_un_mando: E elige cual
	ld d,a			;d073
	ld e,0cfh		;d074   ; el mando 2
	call lee_un_mando		;d076   ; lee_un_mando: E elige cual
	and d			;d079   ; a cero lo que pulse cualquiera de los dos
	ld (hl),a			;d07a
	ld a,008h		;d07b   ; la fila 8 del teclado
	call 00141h		;d07d   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	bit 0,a		;d080   ; la barra: primer boton
	jr nz,lee_mandos_D086		;d082
	res 4,(hl)		;d084
lee_mandos_D086:
	ld a,006h		;d086   ; la fila 6
	call 00141h		;d088   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	bit 2,a		;d08b   ; GRAPH: segundo boton
	jr nz,lee_mandos_D091		;d08d
	res 5,(hl)		;d08f
lee_mandos_D091:
	ld a,007h		;d091   ; la fila 7
	call 00141h		;d093   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	bit 3,a		;d096   ; TAB: los dos
	jr nz,lee_mandos_D09E		;d098
	res 4,(hl)		;d09a
	res 5,(hl)		;d09c
lee_mandos_D09E:
	ld a,008h		;d09e
	call 00141h		;d0a0   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	bit 5,a		;d0a3   ; arriba
	jr nz,lee_mandos_D0A9		;d0a5
	res 0,(hl)		;d0a7
lee_mandos_D0A9:
	bit 6,a		;d0a9   ; abajo
	jr nz,lee_mandos_D0AF		;d0ab
	res 1,(hl)		;d0ad
lee_mandos_D0AF:
	bit 4,a		;d0af   ; izquierda
	jr nz,lee_mandos_D0B5		;d0b1
	res 2,(hl)		;d0b3
lee_mandos_D0B5:
	bit 7,a		;d0b5   ; derecha
	ret nz			;d0b7
	res 3,(hl)		;d0b8
	ret			;d0ba
lee_un_mando:		; E elige cual
	ld a,00fh		;d0bb
	call 00093h		;d0bd   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,00eh		;d0c0   ; el registro 14
	jp 00096h		;d0c2   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
apaga_aviso:		; El VDP deja de avisar al acabar el cuadro
	push bc			;d0c5
	ld bc,(0f3dfh)		;d0c6   ; como esta el registro 1
	ld c,001h		;d0ca
	res 5,b		;d0cc   ; bit 5: avisar
	jr pon_vdp1		;d0ce   ; pon_vdp1: Escribe el registro 1
enciende_aviso:		; Y vuelve a avisar
	push bc			;d0d0
	ld bc,(0f3dfh)		;d0d1
	ld c,001h		;d0d5
	set 5,b		;d0d7   ; bit 5: avisar
pon_vdp1:		; Escribe el registro 1
	call 00047h		;d0d9   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	pop bc			;d0dc
	ret			;d0dd
vram_escribe_di:		; Un byte a la VRAM, sin interrupciones
	di			;d0de
	call vram_escribe		;d0df   ; vram_escribe: Un byte a la VRAM
	ei			;d0e2
	ret			;d0e3
vram_escribe:		; Un byte a la VRAM
	push bc			;d0e4
	ld bc,(00007h)		;d0e5   ; el puerto, de la BIOS
	out (c),a		;d0e9
	pop bc			;d0eb
	push bc			;d0ec   ; estas dos son para esperar
	pop bc			;d0ed
	ret			;d0ee
vram_texto:		; Escribe hasta el cero
	di			;d0ef
vram_texto_letra:		; Una letra
	ld a,(hl)			;d0f0
	and a			;d0f1
	inc hl			;d0f2
	jp nz,vram_texto_pon		;d0f3   ; vram_texto_pon: La escribe y sigue
	ei			;d0f6
	ret			;d0f7
vram_texto_pon:		; La escribe y sigue
	call vram_escribe		;d0f8   ; vram_escribe: Un byte a la VRAM
	jp vram_texto_letra		;d0fb   ; vram_texto_letra: Una letra
vram_texto_aqui:		; El texto va detras de la llamada
	ex (sp),hl			;d0fe   ; la direccion del texto
	call vram_texto		;d0ff   ; vram_texto: Escribe hasta el cero
	ex (sp),hl			;d102   ; y se sigue detras de el
	ret			;d103
vram_texto_en:		; Lo mismo, en la direccion HL
	call apaga_aviso		;d104   ; apaga_aviso: El VDP deja de avisar al acabar el cuadro
	call 00053h		;d107   ; BIOS SETWRT - Enables VDP to write | SETWRT
	jp vram_texto_aqui		;d10a   ; vram_texto_aqui: El texto va detras de la llamada
vram_lee_di:		; Un byte de la VRAM, sin interrupciones
	di			;d10d
	call vram_lee		;d10e   ; vram_lee: Un byte de la VRAM
	ei			;d111
	ret			;d112
vram_lee:		; Un byte de la VRAM
	push bc			;d113
	ld a,(00006h)		;d114   ; el puerto, de la BIOS
	ld c,a			;d117
	in a,(c)		;d118
	pop bc			;d11a
	ret			;d11b
copia_a_memoria:		; De la VRAM a la memoria
	call lee_datos		;d11c   ; lee_datos: Lo que pidio el BASIC: BC cuanto, DE a donde y HL de donde
	call 00059h		;d11f   ; BIOS LDIRMV - Block transfers to memory from VRAM | LDIRMV
	jp copia_fin		;d122   ; copia_fin: Vuelve el aviso del VDP
copia_a_vram:		; De la memoria a la VRAM
	call lee_datos		;d125   ; lee_datos: Lo que pidio el BASIC: BC cuanto, DE a donde y HL de donde
	call 0005ch		;d128   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	jp copia_fin		;d12b   ; copia_fin: Vuelve el aviso del VDP
copia_en_vram:		; De la VRAM a la VRAM
	call lee_datos		;d12e   ; lee_datos: Lo que pidio el BASIC: BC cuanto, DE a donde y HL de donde
	call copia_vram		;d131   ; copia_vram: Copia BC bytes de HL a DE, de 16 en 16
	jp copia_fin		;d134   ; copia_fin: Vuelve el aviso del VDP
llena_vram:		; El mismo byte en un trozo de VRAM
	call lee_datos		;d137   ; lee_datos: Lo que pidio el BASIC: BC cuanto, DE a donde y HL de donde
	ld a,(0d8ceh)		;d13a   ; 0xD8CE con que llenar
	call 00056h		;d13d   ; BIOS FILVRM - Fills VRAM with value | FILVRM
	jp copia_fin		;d140   ; copia_fin: Vuelve el aviso del VDP
compara_vram:		; Compara la VRAM con la memoria
	call lee_datos		;d143   ; lee_datos: Lo que pidio el BASIC: BC cuanto, DE a donde y HL de donde
	call 00050h		;d146   ; BIOS SETRD - Enables VDP to read | SETRD
	ex de,hl			;d149
compara_vram_D14A:
	call vram_lee_di		;d14a   ; vram_lee_di: Un byte de la VRAM, sin interrupciones
	cp (hl)			;d14d   ; distinto
	jr nz,compara_no		;d14e   ; compara_no: 1: distintos
	inc hl			;d150
	dec bc			;d151
	ld a,b			;d152
	or c			;d153
	jr nz,compara_vram_D14A		;d154
	sub a			;d156   ; 0: iguales
compara_fin:		; Lo apunta donde lo lee el BASIC
	ld (0d8cfh),a		;d157   ; 0xD8CF 0 si son iguales
	jp copia_fin		;d15a   ; copia_fin: Vuelve el aviso del VDP
compara_no:		; 1: distintos
	ld a,001h		;d15d
	jr compara_fin		;d15f   ; compara_fin: Lo apunta donde lo lee el BASIC
lee_datos:		; Lo que pidio el BASIC: BC cuanto, DE a donde y HL de donde
	ld bc,(0d8c8h)		;d161   ; 0xD8C8 cuanto copiar
	ld de,(0d8cah)		;d165   ; 0xD8CA a donde
	ld hl,(0d8cch)		;d169   ; 0xD8CC de donde
	jp apaga_aviso		;d16c   ; apaga_aviso: El VDP deja de avisar al acabar el cuadro
copia_fin:		; Vuelve el aviso del VDP
	jp enciende_aviso		;d16f   ; enciende_aviso: Y vuelve a avisar
copia_vram:		; Copia BC bytes de HL a DE, de 16 en 16
	push bc			;d172
	push de			;d173
	push hl			;d174
copia_vram_D175:
	call 00050h		;d175   ; BIOS SETRD - Enables VDP to read | SETRD
	push bc			;d178
	push de			;d179
	ld b,010h		;d17a
	ld de,0d8b8h		;d17c   ; la libreta de paso
copia_lee:		; Dieciseis a la memoria
	call vram_lee_di		;d17f   ; vram_lee_di: Un byte de la VRAM, sin interrupciones
	inc hl			;d182
	ld (de),a			;d183
	inc de			;d184
	djnz copia_lee		;d185   ; copia_lee: Dieciseis a la memoria
	pop de			;d187
	pop bc			;d188
	ex de,hl			;d189
	call 00053h		;d18a   ; BIOS SETWRT - Enables VDP to write | SETWRT
	ex de,hl			;d18d
	push hl			;d18e
	ld a,010h		;d18f   ; y dieciseis a la VRAM
	ld hl,0d8b8h		;d191   ; 0xD8B8 libreta de paso
copia_pon:		; Uno
	push af			;d194
	ld a,(hl)			;d195
	inc hl			;d196
	call vram_escribe_di		;d197   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	inc de			;d19a
	dec bc			;d19b
	ld a,b			;d19c
	or c			;d19d
	jr z,copia_acaba		;d19e   ; ya estan todos
	pop af			;d1a0
	dec a			;d1a1
	jr nz,copia_pon		;d1a2   ; copia_pon: Uno
	pop hl			;d1a4
	jr copia_vram_D175		;d1a5   ; otros dieciseis
copia_acaba:		; Deja la pila como estaba
	pop af			;d1a7
	pop hl			;d1a8
	pop hl			;d1a9
	pop de			;d1aa
	pop bc			;d1ab
casilla:		; De fila y columna a direccion en la pantalla de texto
	push de			;d1ac
	ld e,h			;d1ad
	ld d,000h		;d1ae
	ld h,000h		;d1b0   ; 32 por fila
	add hl,hl			;d1b2
	add hl,hl			;d1b3
	add hl,hl			;d1b4
	add hl,hl			;d1b5
	add hl,hl			;d1b6
	add hl,de			;d1b7
	ld de,01c00h		;d1b8   ; la tabla de nombres
	add hl,de			;d1bb
	pop de			;d1bc
	ret			;d1bd
pinta_todo:		; Los marcos y las tablas, desde cero
	sub a			;d1be
	ld (0d800h),a		;d1bf   ; nada pedido
	ld (0d807h),a		;d1c2   ; 0xD807 toca moverse, repite, tecla
	inc a			;d1c5
	ld (0d806h),a		;d1c6   ; 0xD806 cuenta del parpadeo
	ld hl,0ffffh		;d1c9
	ld (0d811h),hl		;d1cc   ; ningun punto dibujado aun
	ld hl,01c62h		;d1cf   ; fila 3, columna 2
	ld de,0001fh		;d1d2
	call vram_texto_en		;d1d5   ; vram_texto_en: Lo mismo, en la direccion HL

; ----------------------------------------------------------------------
; DATOS marco_1: El borde de arriba de la lupa
;   0xd1d8..0xd1e1  (9 bytes)
DATA_marco_1:
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,000h	; d1d8  .........

; ======================================================================
; CODIGO 0xd1e1..0xd1f1  (16 bytes)
; ======================================================================


L_D1E1:
	add hl,de			;d1e1
	inc de			;d1e2
marco_filas:		; Ocho filas
	ld b,008h		;d1e3
marco_filas_D1E5:
	ld a,b			;d1e5
	cp 005h		;d1e6   ; la del medio es otra
	jr z,$+21		;d1e8   ; marco_medio: La linea del medio
	cp 001h		;d1ea
	jr z,$+17		;d1ec   ; marco_medio: La linea del medio
	call vram_texto_en		;d1ee   ; vram_texto_en: Lo mismo, en la direccion HL

; ----------------------------------------------------------------------
; DATOS marco_2: Los lados
;   0xd1f1..0xd1fb  (10 bytes)
DATA_marco_2:
	defb 090h,080h,080h,080h,090h,080h,080h,080h,090h,000h	; d1f1  ..........

; ======================================================================
; CODIGO 0xd1fb..0xd200  (5 bytes)
; ======================================================================


L_D1FB:
	jr $+15		;d1fb   ; marco_baja: A la fila de abajo
marco_medio:		; La linea del medio
	call vram_texto_en		;d1fd   ; vram_texto_en: Lo mismo, en la direccion HL

; ----------------------------------------------------------------------
; DATOS marco_3: La linea del medio
;   0xd200..0xd20a  (10 bytes)
DATA_marco_3:
	defb 090h,0a0h,0a0h,0a0h,0b0h,0a0h,0a0h,0a0h,0b0h,000h	; d200  ..........

; ======================================================================
; CODIGO 0xd20a..0xd2fb  (241 bytes)
; ======================================================================


marco_baja:		; A la fila de abajo
	ld de,00020h		;d20a
	add hl,de			;d20d
	djnz $-41		;d20e
	ld hl,01c2dh		;d210   ; la tabla de dibujos: fila 1, columna 13
	ld de,003c0h		;d213
marco_baja_D216:
	ld c,002h		;d216
tabla_fila:		; Una fila
	call 00053h		;d218   ; BIOS SETWRT - Enables VDP to write | SETWRT
	ld b,008h		;d21b
	ld a,e			;d21d
tabla_sprite:		; Ocho dibujos, de cuatro en cuatro
	call vram_escribe_di		;d21e   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	inc a			;d221
	inc a			;d222
	djnz tabla_sprite		;d223   ; tabla_sprite: Ocho dibujos, de cuatro en cuatro
	sub 00fh		;d225   ; el siguiente medio renglon
	ld e,a			;d227
	push de			;d228
	ld de,00020h		;d229
	add hl,de			;d22c
	pop de			;d22d
	dec c			;d22e
	jr nz,tabla_fila		;d22f   ; tabla_fila: Una fila
	add a,00eh		;d231
	ld e,a			;d233
	dec d			;d234
	jr nz,marco_baja_D216		;d235
	ld hl,0d803h		;d237   ; los ocho sprites
	ld a,(hl)			;d23a
	push af			;d23b
	ld (hl),007h		;d23c
lista_sprite:		; Escribe sus numeros
	call pinta_sprite		;d23e   ; pinta_sprite: Escribe los cuatro numeros del sprite que se edita
	dec (hl)			;d241
	jp p,lista_sprite		;d242   ; lista_sprite: Escribe sus numeros
	pop af			;d245
	ld (hl),a			;d246
	ld hl,00400h		;d247   ; los dibujos que hacen de puntos en la lupa
	call apaga_aviso		;d24a   ; apaga_aviso: El VDP deja de avisar al acabar el cuadro
	call 00053h		;d24d   ; BIOS SETWRT - Enables VDP to write | SETWRT: a escribir ahi
	ld d,004h		;d250
puntos_bloque:		; Cuatro veces los 32 bytes, cada vez con otro borde
	ld hl,0d2fbh		;d252
	ld c,020h		;d255
puntos_linea:		; Tres lineas iguales
	ld b,003h		;d257
	ld a,(hl)			;d259
	bit 0,d		;d25a
	jr z,puntos_pon		;d25c   ; con raya a la derecha
	or 001h		;d25e
puntos_pon:		; La linea
	call vram_escribe_di		;d260   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	djnz puntos_pon		;d263   ; puntos_pon: La linea
	ld e,a			;d265
	bit 0,c		;d266
	jr z,puntos_pon_D271		;d268   ; cada dos, la raya de abajo
	ld a,d			;d26a
	cp 003h		;d26b
	jr nc,puntos_pon_D271		;d26d
	ld e,0ffh		;d26f
puntos_pon_D271:
	ld a,e			;d271
puntos_ultima:		; La cuarta
	call vram_escribe_di		;d272   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	inc hl			;d275
	dec c			;d276
	jr nz,puntos_linea		;d277   ; puntos_linea: Tres lineas iguales
	dec d			;d279
	jr nz,puntos_bloque		;d27a   ; puntos_bloque: Cuatro veces los 32 bytes, cada vez con otro borde
	ld bc,00800h		;d27c   ; copia el juego de letras a los dibujos de sprites
	ld de,00800h		;d27f
	ld hl,01000h		;d282
	call copia_vram		;d285   ; copia_vram: Copia BC bytes de HL a DE, de 16 en 16
	ld a,(0d80ah)		;d288   ; el dibujo que se edita
	ld l,a			;d28b
	ld h,000h		;d28c
	add hl,hl			;d28e
	add hl,hl			;d28f
	add hl,hl			;d290
	ld de,00800h		;d291
	add hl,de			;d294
	push hl			;d295
	ex de,hl			;d296
	ld bc,00007h		;d297
	ld hl,0d31bh		;d29a
	ld a,(0f3e0h)		;d29d   ; sprites al doble o normales
	bit 0,a		;d2a0
	jr z,puntos_ultima_D2A7		;d2a2
	ld hl,0d322h		;d2a4
puntos_ultima_D2A7:
	call 0005ch		;d2a7   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;d2aa
	ld de,00007h		;d2ab
	add hl,de			;d2ae
	ld bc,00019h		;d2af
	sub a			;d2b2
	call 00056h		;d2b3   ; BIOS FILVRM - Fills VRAM with value | FILVRM
	ld hl,01f20h		;d2b6   ; las fichas de los sprites 8 y 9
	call 00053h		;d2b9   ; BIOS SETWRT - Enables VDP to write | SETWRT: a escribir ahi
	ld a,0ffh		;d2bc   ; abajo del todo
	call vram_escribe_di		;d2be   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	ld a,038h		;d2c1
	call vram_escribe_di		;d2c3   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	ld a,(0d801h)		;d2c6   ; 0xD801 el dibujo que se edita
	call vram_escribe_di		;d2c9   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	ld a,00fh		;d2cc
	call vram_escribe_di		;d2ce   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	call pon_cursor		;d2d1   ; pon_cursor: El cursor de la lupa, ocho puntos por casilla
	ld a,(0d80ah)		;d2d4   ; 0xD80A el dibujo del cursor
	call vram_escribe_di		;d2d7   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	ld a,00fh		;d2da
	call vram_escribe_di		;d2dc   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	ld a,0d0h		;d2df
	call vram_escribe_di		;d2e1   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	call enciende_aviso		;d2e4   ; enciende_aviso: Y vuelve a avisar
	ret			;d2e7
pon_cursor:		; El cursor de la lupa, ocho puntos por casilla
	ld hl,(0d804h)		;d2e8   ; 0xD804 el cursor de la lupa: columna y fila
	ld a,l			;d2eb
	add a,a			;d2ec
	add a,a			;d2ed
	add a,01dh		;d2ee   ; la lupa empieza aqui
	call vram_escribe_di		;d2f0   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	ld a,h			;d2f3
	add a,a			;d2f4
	add a,a			;d2f5
	add a,00eh		;d2f6
	jp vram_escribe_di		;d2f8   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones

; ----------------------------------------------------------------------
; DATOS puntos: Los dieciseis dibujos de cuatro puntos de la lupa: que cuartos
;   estan llenos
;   0xd2fb..0xd31b  (32 bytes)
DATA_puntos:
	defb 000h,000h,0f0h,000h,00fh,000h,0ffh,000h	; d2fb  ........
	defb 000h,0f0h,0f0h,0f0h,00fh,0f0h,0ffh,0f0h	; d303  ........
	defb 000h,00fh,0f0h,00fh,00fh,00fh,0ffh,00fh	; d30b  ........
	defb 000h,0ffh,0f0h,0ffh,00fh,0ffh,0ffh,0ffh	; d313  ........

; ----------------------------------------------------------------------
; DATOS cursor_grande: El cursor con los sprites normales
;   0xd31b..0xd322  (7 bytes)
DATA_cursor_grande:
	defb 000h,07eh,042h,042h,042h,042h,07eh	; d31b

; ----------------------------------------------------------------------
; DATOS cursor_chico: El cursor con los sprites al doble
;   0xd322..0xd329  (7 bytes)
DATA_cursor_chico:
	defb 0f0h,090h,090h,0f0h,000h,000h,000h	; d322

; ======================================================================
; CODIGO 0xd329..0xd73d  (1044 bytes)
; ======================================================================


pinta_sprite:		; Escribe los cuatro numeros del sprite que se edita
	push bc			;d329
	push de			;d32a
	push hl			;d32b
	call apaga_aviso		;d32c   ; apaga_aviso: El VDP deja de avisar al acabar el cuadro
	ld a,(0d803h)		;d32f   ; 0xD803 el sprite que se edita
	add a,a			;d332   ; cuatro bytes por ficha
	add a,a			;d333
	ld c,a			;d334
	ld b,000h		;d335
	ld hl,01f00h		;d337
	add hl,bc			;d33a
	call 00050h		;d33b   ; BIOS SETRD - Enables VDP to read | SETRD
	call vram_lee_di		;d33e   ; vram_lee_di: Un byte de la VRAM, sin interrupciones
	ld c,a			;d341
	call vram_lee_di		;d342   ; vram_lee_di: Un byte de la VRAM, sin interrupciones
	ld b,a			;d345
	call vram_lee_di		;d346   ; vram_lee_di: Un byte de la VRAM, sin interrupciones
	ld e,a			;d349
	call vram_lee_di		;d34a   ; vram_lee_di: Un byte de la VRAM, sin interrupciones
	ld d,a			;d34d
	push bc			;d34e
	ld a,(0d803h)		;d34f   ; 0xD803 el sprite que se edita
	add a,a			;d352   ; 32 letras por fila
	add a,a			;d353
	add a,a			;d354
	add a,a			;d355
	add a,a			;d356
	ld c,a			;d357
	ld b,000h		;d358
	ld hl,01c38h		;d35a
	add hl,bc			;d35d
	call 00053h		;d35e   ; BIOS SETWRT - Enables VDP to write | SETWRT: a escribir ahi
	pop bc			;d361   ; X, Y, dibujo y color
	ld a,b			;d362
	call pinta_byte		;d363   ; pinta_byte: A en hexadecimal
	ld a,c			;d366
	call pinta_byte		;d367   ; pinta_byte: A en hexadecimal
	ld a,e			;d36a
	call pinta_byte		;d36b   ; pinta_byte: A en hexadecimal
	ld a,d			;d36e
	call pinta_cifra		;d36f   ; pinta_cifra: Una cifra
	call enciende_aviso		;d372   ; enciende_aviso: Y vuelve a avisar
	pop hl			;d375
	pop de			;d376
	pop bc			;d377
	ret			;d378
pinta_byte:		; A en hexadecimal
	push af			;d379
	rrca			;d37a   ; la cifra alta
	rrca			;d37b
	rrca			;d37c
	rrca			;d37d
	call pinta_cifra		;d37e   ; pinta_cifra: Una cifra
	pop af			;d381
pinta_cifra:		; Una cifra
	and 00fh		;d382
	add a,030h		;d384   ; de 0 a 9
	cp 03ah		;d386
	jr c,pinta_cifra_D38C		;d388
	add a,007h		;d38a   ; de A a F
pinta_cifra_D38C:
	jp vram_escribe_di		;d38c   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
mira_mandos:		; Decide si toca moverse, con repeticion
	ld hl,0d807h		;d38f   ; 0xD807 toca moverse, repite, tecla
	res 0,(hl)		;d392
	ld a,(0d808h)		;d394   ; lo de antes
	and 03fh		;d397
	ld b,a			;d399
	push bc			;d39a
	call lee_mandos		;d39b   ; lee_mandos: Junta los dos mandos y los cursores en 0xD808
	pop bc			;d39e
	ld a,(hl)			;d39f
	ld hl,0d807h		;d3a0   ; 0xD807 toca moverse, repite, tecla
	and 03fh		;d3a3
	cp 03fh		;d3a5   ; nada apretado
	jr z,mira_mandos_D3AE		;d3a7
	cp b			;d3a9
	jr z,mira_igual		;d3aa   ; mira_igual: Lo mismo que antes: cuenta
	set 0,(hl)		;d3ac   ; ha cambiado: se mueve ya
mira_mandos_D3AE:
	res 1,(hl)		;d3ae
	ld a,010h		;d3b0   ; y espera dieciseis cuadros antes de repetir
	ld (0d809h),a		;d3b2   ; 0xD809 cuenta de la repeticion
	ret			;d3b5
mira_igual:		; Lo mismo que antes: cuenta
	ld a,(0d809h)		;d3b6   ; 0xD809 cuenta de la repeticion
	dec a			;d3b9
	ld (0d809h),a		;d3ba   ; 0xD809 cuenta de la repeticion
	jr z,mira_repite		;d3bd   ; mira_repite: Ya toca
	ld a,002h		;d3bf   ; deprisa o despacio
	bit 1,(hl)		;d3c1
	jr z,mira_tecla_D3DD		;d3c3
	dec a			;d3c5
	jr mira_tecla_D3DD		;d3c6
mira_repite:		; Ya toca
	set 1,(hl)		;d3c8
	set 0,(hl)		;d3ca
	ld a,(0d810h)		;d3cc   ; a este ritmo
	ld (0d809h),a		;d3cf   ; 0xD809 cuenta de la repeticion
	bit 2,c		;d3d2
	jr z,mira_tecla		;d3d4   ; mira_tecla: Calla el teclado de la BIOS un momento
	ld a,001h		;d3d6
mira_pronto:		; Un cuadro
	ld (0d809h),a		;d3d8   ; 0xD809 cuenta de la repeticion
mira_tecla:		; Calla el teclado de la BIOS un momento
	ld a,001h		;d3db
mira_tecla_D3DD:
	ld (0f3f7h),a		;d3dd   ; REPCNT
	ret			;d3e0
cada_cuadro:		; Lo que pide el BASIC en 0xD800: 1 editar, 2 animar, 4 mover un sprite
	ld hl,0d800h		;d3e1   ; 0xD800 lo que pide el BASIC
	ld a,(hl)			;d3e4
	and a			;d3e5
	ret z			;d3e6
	ld a,(hl)			;d3e7
	ld c,a			;d3e8
	ld (hl),000h		;d3e9   ; a cero mientras se hace: si vuelve a entrar, no repite
	push af			;d3eb
	bit 0,a		;d3ec
	jr nz,cada_cuadro_D3F4		;d3ee
	bit 2,a		;d3f0
	jr z,cada_cuadro_D3F7		;d3f2
cada_cuadro_D3F4:
	call mira_mandos		;d3f4   ; mira_mandos: Decide si toca moverse, con repeticion
cada_cuadro_D3F7:
	pop af			;d3f7
	bit 0,a		;d3f8
	push af			;d3fa
	call nz,edita		;d3fb   ; la lupa
	pop af			;d3fe
	bit 1,a		;d3ff
	push af			;d401
	call nz,anima		;d402   ; la animacion
	pop af			;d405
	bit 2,a		;d406
	push af			;d408
	call nz,mueve_sprite		;d409   ; mover el sprite
	pop af			;d40c
	ld (0d800h),a		;d40d   ; y vuelve lo pedido
	jp enciende_aviso		;d410   ; enciende_aviso: Y vuelve a avisar
pinta_lupa:		; Los 16 x 16 puntos del dibujo
	ld l,00fh		;d413
lupa_fila:		; Una fila
	ld h,00fh		;d415
lupa_punto:		; Un punto
	push hl			;d417
	call apaga_aviso		;d418   ; apaga_aviso: El VDP deja de avisar al acabar el cuadro
	call mascara		;d41b   ; mascara: De fila y columna a direccion en el dibujo (HL) y su bit (A)
	ld b,a			;d41e
	call 00050h		;d41f   ; BIOS SETRD - Enables VDP to read | SETRD
	pop hl			;d422
	call vram_lee_di		;d423   ; vram_lee_di: Un byte de la VRAM, sin interrupciones
	and b			;d426
	jr nz,lupa_vacio		;d427   ; lupa_vacio: Vacio
	ld a,001h		;d429   ; lleno
	jr lupa_pon		;d42b   ; lupa_pon: Lo dibuja
lupa_vacio:		; Vacio
	sub a			;d42d
lupa_pon:		; Lo dibuja
	call pon_punto		;d42e   ; pon_punto: Un punto de la lupa: A = 0 lo pone, 1 lo quita y 2 lo cambia
	dec h			;d431
	jp p,lupa_punto		;d432   ; lupa_punto: Un punto
	dec l			;d435
	jp p,lupa_fila		;d436   ; lupa_fila: Una fila
	call apaga_aviso		;d439   ; apaga_aviso: El VDP deja de avisar al acabar el cuadro
	ld hl,01c04h		;d43c
	call 00053h		;d43f   ; BIOS SETWRT - Enables VDP to write | SETWRT: a escribir ahi
	ld a,(0d801h)		;d442   ; el numero del dibujo
	call pinta_byte		;d445   ; pinta_byte: A en hexadecimal
	ld hl,01f22h		;d448
	call 00053h		;d44b   ; BIOS SETWRT - Enables VDP to write | SETWRT: a escribir ahi
	ld a,(0d801h)		;d44e   ; y se pone como sprite
	call vram_escribe_di		;d451   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	call enciende_aviso		;d454   ; enciende_aviso: Y vuelve a avisar
	ret			;d457
pinta_tabla:		; Los 48 dibujos de la tabla
	ld a,(0d802h)		;d458   ; 0xD802 el primero de la tabla
	ld de,00600h		;d45b
	call tabla_copia		;d45e   ; tabla_copia: Dieciseis dibujos
	add a,010h		;d461
	ex de,hl			;d463
	add hl,bc			;d464
	ex de,hl			;d465
	call tabla_copia		;d466   ; tabla_copia: Dieciseis dibujos
	add a,010h		;d469
	ex de,hl			;d46b
	add hl,bc			;d46c
	ex de,hl			;d46d
	call tabla_copia		;d46e   ; tabla_copia: Dieciseis dibujos
	call apaga_aviso		;d471   ; los tres numeros de las filas
	ld hl,01c2bh		;d474
	ld b,003h		;d477
	ld a,(0d802h)		;d479   ; 0xD802 el primero de la tabla
	ld c,a			;d47c
	ld de,00040h		;d47d
tabla_numero:		; Uno
	call 00053h		;d480   ; BIOS SETWRT - Enables VDP to write | SETWRT: a escribir ahi
	ld a,c			;d483
	call pinta_byte		;d484   ; pinta_byte: A en hexadecimal
	ld a,c			;d487
	add a,010h		;d488
	ld c,a			;d48a
	add hl,de			;d48b
	djnz tabla_numero		;d48c   ; tabla_numero: Uno
	call enciende_aviso		;d48e   ; enciende_aviso: Y vuelve a avisar
	ret			;d491
tabla_copia:		; Dieciseis dibujos
	push af			;d492
	ld l,a			;d493
	ld h,000h		;d494
	add hl,hl			;d496
	add hl,hl			;d497
	add hl,hl			;d498
	ld bc,01000h		;d499
	add hl,bc			;d49c
	ld bc,00080h		;d49d   ; 128 bytes
	call copia_vram		;d4a0   ; copia_vram: Copia BC bytes de HL a DE, de 16 en 16
	pop af			;d4a3
	ret			;d4a4
edita:		; Un cuadro de la lupa
	ld hl,0d806h		;d4a5   ; 0xD806 cuenta del parpadeo
	dec (hl)			;d4a8   ; el cursor cambia de color cada cinco cuadros
	jr nz,edita_botones		;d4a9   ; edita_botones: Que se pulsa
	ld (hl),005h		;d4ab
	call apaga_aviso		;d4ad   ; apaga_aviso: El VDP deja de avisar al acabar el cuadro
	ld hl,01f27h		;d4b0
	call 00050h		;d4b3   ; BIOS SETRD - Enables VDP to read | SETRD: a leer de ahi
	call vram_lee_di		;d4b6   ; vram_lee_di: Un byte de la VRAM, sin interrupciones
	inc a			;d4b9
	cp 010h		;d4ba
	jr c,edita_color		;d4bc   ; edita_color: Lo pone
	ld a,001h		;d4be   ; salta el 0, que es transparente
edita_color:		; Lo pone
	ld b,a			;d4c0
	call 00053h		;d4c1   ; BIOS SETWRT - Enables VDP to write | SETWRT: a escribir ahi
	ld a,b			;d4c4
	call vram_escribe_di		;d4c5   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	call enciende_aviso		;d4c8   ; enciende_aviso: Y vuelve a avisar
edita_botones:		; Que se pulsa
	ld hl,0d807h		;d4cb   ; 0xD807 toca moverse, repite, tecla
	ld a,(0d808h)		;d4ce   ; 0xD808 mandos y cursores
	and 030h		;d4d1
	jp z,edita_invierte		;d4d3   ; los dos botones
	bit 0,(hl)		;d4d6
	ld hl,0ffffh		;d4d8
	ld (0d811h),hl		;d4db   ; 0xD811 el ultimo punto cambiado
	jp z,edita_tecla		;d4de   ; edita_tecla: La tecla que cambia el color de las casillas
	ld a,(0d808h)		;d4e1   ; 0xD808 mandos y cursores
	bit 4,a		;d4e4   ; solo el segundo
	jp nz,edita_borra		;d4e6   ; edita_borra: Con el segundo boton quita el punto
	ld hl,(0d804h)		;d4e9   ; donde esta el cursor
	sub a			;d4ec   ; pone un punto
	call pon_punto		;d4ed   ; pon_punto: Un punto de la lupa: A = 0 lo pone, 1 lo quita y 2 lo cambia
	call mascara		;d4f0   ; mascara: De fila y columna a direccion en el dibujo (HL) y su bit (A)
	call lee_punto		;d4f3   ; lee_punto: El byte de la VRAM
	or c			;d4f6
edita_pon:		; En la VRAM: en el dibujo, en su sprite y en la tabla
	call escribe_c		;d4f7   ; escribe_c: Con C = A
	ld de,0f800h		;d4fa   ; el mismo dibujo, en las letras
	add hl,de			;d4fd
	ld a,(0d801h)		;d4fe   ; 0xD801 el dibujo que se edita
	ld b,a			;d501
	ld a,(0d80ah)		;d502   ; 0xD80A el dibujo del cursor
	cp b			;d505   ; si es el que se ve de sprite
	jr z,edita_tabla		;d506   ; edita_tabla: Y si sale en la tabla
	call escribe_punto		;d508   ; escribe_punto: C a la VRAM
edita_tabla:		; Y si sale en la tabla
	ld a,(0d802h)		;d50b   ; 0xD802 el primero de la tabla
	ld e,a			;d50e
	ld a,b			;d50f
	sub e			;d510
	cp 030h		;d511   ; no sale
	jr nc,edita_mueve		;d513   ; edita_mueve: Mueve el cursor
	ld e,a			;d515
	ld d,000h		;d516
	ld a,l			;d518
	and 01fh		;d519
	ld l,a			;d51b
	ld h,d			;d51c
	ex de,hl			;d51d
	add hl,hl			;d51e
	add hl,hl			;d51f
	add hl,hl			;d520
	add hl,de			;d521
	ld de,00600h		;d522
	add hl,de			;d525
	call escribe_punto		;d526   ; escribe_punto: C a la VRAM
	jr edita_mueve		;d529   ; edita_mueve: Mueve el cursor
lee_punto:		; El byte de la VRAM
	ld c,a			;d52b
	call apaga_aviso		;d52c   ; apaga_aviso: El VDP deja de avisar al acabar el cuadro
	call 00050h		;d52f   ; BIOS SETRD - Enables VDP to read | SETRD: a leer de ahi
	jp vram_lee_di		;d532   ; vram_lee_di: Un byte de la VRAM, sin interrupciones
escribe_c:		; Con C = A
	ld c,a			;d535
escribe_punto:		; C a la VRAM
	call 00053h		;d536   ; BIOS SETWRT - Enables VDP to write | SETWRT: a escribir ahi
	ld a,c			;d539
	jp vram_escribe_di		;d53a   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
edita_borra:		; Con el segundo boton quita el punto
	bit 5,a		;d53d
	jr nz,edita_mueve		;d53f   ; ninguno de los dos
	ld hl,(0d804h)		;d541   ; 0xD804 el cursor de la lupa: columna y fila
	ld a,001h		;d544
	call pon_punto		;d546   ; pon_punto: Un punto de la lupa: A = 0 lo pone, 1 lo quita y 2 lo cambia
	call mascara		;d549   ; mascara: De fila y columna a direccion en el dibujo (HL) y su bit (A)
	call lee_punto		;d54c   ; lee_punto: El byte de la VRAM
	ld b,a			;d54f
	ld a,c			;d550
	cpl			;d551
	and b			;d552
	jr edita_pon		;d553   ; edita_pon: En la VRAM: en el dibujo, en su sprite y en la tabla
edita_invierte:		; Con los dos, cambia el punto
	ld bc,(0d811h)		;d555   ; 0xD811 el ultimo punto cambiado
	ld hl,(0d804h)		;d559   ; 0xD804 el cursor de la lupa: columna y fila
	push hl			;d55c
	and a			;d55d
	sbc hl,bc		;d55e   ; el mismo de antes: no se cambia dos veces
	pop hl			;d560
	jr z,edita_mueve		;d561   ; edita_mueve: Mueve el cursor
	ld (0d811h),hl		;d563   ; 0xD811 el ultimo punto cambiado
	ld a,002h		;d566
	call pon_punto		;d568   ; pon_punto: Un punto de la lupa: A = 0 lo pone, 1 lo quita y 2 lo cambia
	call mascara		;d56b   ; mascara: De fila y columna a direccion en el dibujo (HL) y su bit (A)
	call lee_punto		;d56e   ; lee_punto: El byte de la VRAM
	xor c			;d571
	jp edita_pon		;d572   ; edita_pon: En la VRAM: en el dibujo, en su sprite y en la tabla
edita_mueve:		; Mueve el cursor
	ld a,(0d807h)		;d575   ; 0xD807 toca moverse, repite, tecla
	bit 0,a		;d578
	jp z,edita_tecla		;d57a   ; no toca
	ld a,(0d808h)		;d57d   ; 0xD808 mandos y cursores
	ld hl,(0d804h)		;d580   ; 0xD804 el cursor de la lupa: columna y fila
	call mueve		;d583   ; mueve: HL segun los cursores de A
	ld a,h			;d586   ; la columna, sin salirse
	call tope		;d587   ; tope: De 0 a 15
	ld h,a			;d58a
	ld a,l			;d58b   ; la fila
	call tope		;d58c   ; tope: De 0 a 15
	ld l,a			;d58f
	ld (0d804h),hl		;d590   ; 0xD804 el cursor de la lupa: columna y fila
	ld hl,01f24h		;d593
	call apaga_aviso		;d596   ; apaga_aviso: El VDP deja de avisar al acabar el cuadro
	call 00053h		;d599   ; BIOS SETWRT - Enables VDP to write | SETWRT: a escribir ahi
	call pon_cursor		;d59c   ; pon_cursor: El cursor de la lupa, ocho puntos por casilla
edita_tecla:		; La tecla que cambia el color de las casillas
	call apaga_aviso		;d59f   ; apaga_aviso: El VDP deja de avisar al acabar el cuadro
	ld hl,0d807h		;d5a2   ; 0xD807 toca moverse, repite, tecla
	ld a,007h		;d5a5   ; la fila 7
	call 00141h		;d5a7   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	bit 2,a		;d5aa   ; ESC
	jr z,edita_cambia		;d5ac   ; edita_cambia: Una vez por pulsacion
	res 2,(hl)		;d5ae
	jr edita_fin		;d5b0   ; edita_fin: Vuelve el aviso del VDP
edita_cambia:		; Una vez por pulsacion
	bit 2,(hl)		;d5b2
	jr nz,edita_fin		;d5b4   ; edita_fin: Vuelve el aviso del VDP
	set 2,(hl)		;d5b6
	ld hl,01ce2h		;d5b8
	call 00050h		;d5bb   ; BIOS SETRD - Enables VDP to read | SETRD: a leer de ahi
	ld b,008h		;d5be
	ld de,0d8b8h		;d5c0   ; 0xD8B8 libreta de paso
edita_cambia_D5C3:
	call vram_lee_di		;d5c3   ; vram_lee_di: Un byte de la VRAM, sin interrupciones
	ld (de),a			;d5c6
	inc de			;d5c7
	djnz edita_cambia_D5C3		;d5c8
	ld b,008h		;d5ca
	ld de,0d8b8h		;d5cc   ; 0xD8B8 libreta de paso
	call 00053h		;d5cf   ; BIOS SETWRT - Enables VDP to write | SETWRT: a escribir ahi
edita_cambia_D5D2:
	ld a,(de)			;d5d2
	xor 020h		;d5d3   ; cambia unas letras por otras
	call vram_escribe_di		;d5d5   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	inc de			;d5d8
	djnz edita_cambia_D5D2		;d5d9
	ld hl,01c85h		;d5db
	ld b,008h		;d5de
	ld de,00020h		;d5e0
edita_marco:		; Y la columna del marco
	call 00050h		;d5e3   ; BIOS SETRD - Enables VDP to read | SETRD: a leer de ahi
	call vram_lee_di		;d5e6   ; vram_lee_di: Un byte de la VRAM, sin interrupciones
	xor 010h		;d5e9
	ld c,a			;d5eb
	call 00053h		;d5ec   ; BIOS SETWRT - Enables VDP to write | SETWRT: a escribir ahi
	ld a,c			;d5ef
	call vram_escribe_di		;d5f0   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	add hl,de			;d5f3
	djnz edita_marco		;d5f4   ; edita_marco: Y la columna del marco
edita_fin:		; Vuelve el aviso del VDP
	call enciende_aviso		;d5f6   ; enciende_aviso: Y vuelve a avisar
	ret			;d5f9
mueve:		; HL segun los cursores de A
	bit 0,a		;d5fa
	jr nz,mueve_abajo		;d5fc   ; mueve_abajo: Abajo
	bit 1,a		;d5fe
	jr z,mueve_lados		;d600   ; mueve_lados: Izquierda y derecha
	dec l			;d602
	jr mueve_lados		;d603   ; mueve_lados: Izquierda y derecha
mueve_abajo:		; Abajo
	bit 1,a		;d605
	jr nz,mueve_lados		;d607   ; mueve_lados: Izquierda y derecha
	inc l			;d609
	jr mueve_lados		;d60a   ; mueve_lados: Izquierda y derecha
mueve_lados:		; Izquierda y derecha
	bit 2,a		;d60c
	jr nz,mueve_derecha		;d60e   ; mueve_derecha: Derecha
	bit 3,a		;d610
	ret z			;d612
	dec h			;d613
	ret			;d614
mueve_derecha:		; Derecha
	bit 3,a		;d615
	ret nz			;d617
	inc h			;d618
	ret			;d619
tope:		; De 0 a 15
	cp 010h		;d61a
	jr nz,tope_cero		;d61c   ; tope_cero: No baja de 0
	ld a,00fh		;d61e   ; no pasa de 15
	ret			;d620
tope_cero:		; No baja de 0
	cp 0ffh		;d621
	ret nz			;d623
	sub a			;d624
	ret			;d625
anima:		; Los ocho sprites, cada uno a su ritmo
	ld b,000h		;d626
	ld ix,0d8a0h		;d628   ; 0xD8A0 velocidades
anima_uno:		; Uno
	ld a,(ix+010h)		;d62c
	cp 0ffh		;d62f   ; FF: parado
	jr z,anima_uno_D63F		;d631
	ld a,(ix+000h)		;d633
	add a,(ix+008h)		;d636   ; la velocidad: cuando se pasa de 255, al dibujo siguiente
	ld (ix+008h),a		;d639
	jp nc,anima_otro		;d63c   ; anima_otro: El siguiente
anima_uno_D63F:
	ld a,(ix+010h)		;d63f
	inc a			;d642
	and 00fh		;d643   ; dieciseis dibujos como mucho
	ld (ix+010h),a		;d645
	ld a,b			;d648
	add a,a			;d649
	add a,a			;d64a
	add a,a			;d64b   ; dieciseis por sprite
	add a,a			;d64c
	ld e,a			;d64d
	ld d,000h		;d64e
	ld hl,0d820h		;d650   ; 0xD820 las listas de la animacion
	add hl,de			;d653
	ld c,(hl)			;d654
	ld e,(ix+010h)		;d655
	add hl,de			;d658
	ld a,(hl)			;d659
	cp 0ffh		;d65a   ; FF: vuelve al primero
	jr nz,anima_pon		;d65c   ; anima_pon: Pone el dibujo en la ficha
	ld (ix+010h),000h		;d65e
	ld a,c			;d662
anima_pon:		; Pone el dibujo en la ficha
	ld c,a			;d663
	ld a,b			;d664
	add a,a			;d665
	add a,a			;d666
	ld e,a			;d667
	ld d,000h		;d668
	ld hl,01f02h		;d66a
	add hl,de			;d66d
	call apaga_aviso		;d66e   ; apaga_aviso: El VDP deja de avisar al acabar el cuadro
	call 00053h		;d671   ; BIOS SETWRT - Enables VDP to write | SETWRT: a escribir ahi
	ld a,c			;d674
	call vram_escribe_di		;d675   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	ex de,hl			;d678
	add hl,hl			;d679
	add hl,hl			;d67a
	add hl,hl			;d67b
	ld de,01c3ch		;d67c   ; y su numero en la pantalla
	add hl,de			;d67f
	call 00053h		;d680   ; BIOS SETWRT - Enables VDP to write | SETWRT: a escribir ahi
	ld a,c			;d683
	call pinta_byte		;d684   ; pinta_byte: A en hexadecimal
anima_otro:		; El siguiente
	inc ix		;d687
	inc b			;d689
	ld a,b			;d68a
	cp 008h		;d68b
	jp nz,anima_uno		;d68d   ; anima_uno: Uno
	ret			;d690
mueve_sprite:		; Mueve por la pantalla el sprite que se edita
	ld a,(0d807h)		;d691   ; 0xD807 toca moverse, repite, tecla
	bit 0,a		;d694   ; no toca
	ret z			;d696
	ld a,(0d803h)		;d697   ; 0xD803 el sprite que se edita
	add a,a			;d69a
	add a,a			;d69b
	ld c,a			;d69c
	ld b,000h		;d69d
	ld hl,01f00h		;d69f
	add hl,bc			;d6a2
	call apaga_aviso		;d6a3   ; apaga_aviso: El VDP deja de avisar al acabar el cuadro
	call 00050h		;d6a6   ; BIOS SETRD - Enables VDP to read | SETRD
	call vram_lee_di		;d6a9   ; vram_lee_di: Un byte de la VRAM, sin interrupciones
	ld e,a			;d6ac
	call vram_lee_di		;d6ad   ; vram_lee_di: Un byte de la VRAM, sin interrupciones
	ld d,a			;d6b0
	call 00053h		;d6b1   ; BIOS SETWRT - Enables VDP to write | SETWRT: a escribir ahi
	ex de,hl			;d6b4
	ld a,(0d808h)		;d6b5   ; 0xD808 mandos y cursores
	call mueve		;d6b8   ; con los cursores
	ld a,l			;d6bb
	call vram_escribe_di		;d6bc   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	ld a,h			;d6bf
	call vram_escribe_di		;d6c0   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	jp pinta_sprite		;d6c3   ; y sus numeros
pon_punto:		; Un punto de la lupa: A = 0 lo pone, 1 lo quita y 2 lo cambia
	push bc			;d6c6
	push de			;d6c7
	push hl			;d6c8
	push af			;d6c9
	ld d,001h		;d6ca   ; cada letra de la pantalla son cuatro puntos: cual es el suyo
	bit 0,l		;d6cc
	jr z,pon_punto_x		;d6ce   ; pon_punto_x: Columna par o impar
	ld d,004h		;d6d0
pon_punto_x:		; Columna par o impar
	bit 0,h		;d6d2
	jr z,pon_punto_dir		;d6d4   ; pon_punto_dir: Su letra
	sla d		;d6d6
pon_punto_dir:		; Su letra
	ld a,l			;d6d8
	and 0feh		;d6d9
	add a,a			;d6db
	add a,a			;d6dc
	add a,a			;d6dd
	add a,a			;d6de
	srl h		;d6df
	add a,h			;d6e1
	ld bc,01c82h		;d6e2   ; donde empieza la lupa
	ld l,a			;d6e5
	ld h,000h		;d6e6
	add hl,bc			;d6e8
	call apaga_aviso		;d6e9   ; apaga_aviso: El VDP deja de avisar al acabar el cuadro
	call 00050h		;d6ec   ; BIOS SETRD - Enables VDP to read | SETRD: a leer de ahi
	call vram_lee_di		;d6ef   ; la que hay
	ld e,a			;d6f2
	call 00053h		;d6f3   ; BIOS SETWRT - Enables VDP to write | SETWRT: a escribir ahi
	pop af			;d6f6
	and a			;d6f7
	jr nz,pon_punto_quita		;d6f8   ; pon_punto_quita: Lo quita
	ld a,d			;d6fa
	or e			;d6fb
	jr pon_punto_fin		;d6fc   ; pon_punto_fin: La letra nueva
pon_punto_quita:		; Lo quita
	cp 001h		;d6fe
	jr nz,pon_punto_cambia		;d700   ; pon_punto_cambia: Lo cambia
	ld a,d			;d702
	cpl			;d703
	and e			;d704
	jr pon_punto_fin		;d705   ; pon_punto_fin: La letra nueva
pon_punto_cambia:		; Lo cambia
	ld a,d			;d707
	xor e			;d708
pon_punto_fin:		; La letra nueva
	call vram_escribe_di		;d709   ; vram_escribe_di: Un byte a la VRAM, sin interrupciones
	pop hl			;d70c
	pop de			;d70d
	pop bc			;d70e
	ret			;d70f
mascara:		; De fila y columna a direccion en el dibujo (HL) y su bit (A)
	push bc			;d710
	push de			;d711
	ex de,hl			;d712
	ld a,(0d801h)		;d713   ; 0xD801 el dibujo que se edita
	ld l,a			;d716
	ld h,000h		;d717
	add hl,hl			;d719   ; ocho bytes por dibujo
	add hl,hl			;d71a
	add hl,hl			;d71b
	ld bc,01000h		;d71c
	add hl,bc			;d71f
	ex de,hl			;d720
	ld a,h			;d721
	cp 008h		;d722   ; la mitad derecha va 16 bytes mas alla
	jr c,mascara_bit		;d724   ; mascara_bit: El bit de esa columna
	sub 008h		;d726
	ld h,a			;d728
	ld a,l			;d729
	add a,010h		;d72a
	ld l,a			;d72c
mascara_bit:		; El bit de esa columna
	ld c,h			;d72d   ; la columna, de 0 a 7
	ld h,000h		;d72e
	add hl,de			;d730
	push hl			;d731
	ld b,000h		;d732
	ld hl,0d73dh		;d734   ; los ocho bits
	add hl,bc			;d737
	ld a,(hl)			;d738
	pop hl			;d739
	pop de			;d73a
	pop bc			;d73b
	ret			;d73c

; ----------------------------------------------------------------------
; DATOS bits: Los ocho bits, de izquierda a derecha
;   0xd73d..0xd745  (8 bytes)
DATA_bits:
	defb 080h,040h,020h,010h,008h,004h,002h,001h	; d73d  .@ .....

; ======================================================================
; CODIGO 0xd745..0xd753  (14 bytes)
; ======================================================================


da_la_vuelta:		; USR: devuelve el byte del reves
	push hl			;d745
	inc hl			;d746
	inc hl			;d747
	ld a,(hl)			;d748
	ld b,008h		;d749   ; los ocho bits
vuelta_bit:		; Uno
	rla			;d74b
	rr c		;d74c
	djnz vuelta_bit		;d74e   ; vuelta_bit: Uno
	ld (hl),c			;d750
	pop hl			;d751
	ret			;d752

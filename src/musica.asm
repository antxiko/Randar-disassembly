; ==========================================================================
; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - BSRAND.OBJ: las ordenes nuevas, el motor de sonido y las musicas
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS cabecera: Sin "AB": no es un cartucho
;   0x4000..0x4004  (4 bytes)

; ----------------------------------------------------------------------
; ===== EL MOTOR DE SONIDO Y LAS CUATRO ORDENES NUEVAS DEL BASIC =====
; Va en el fichero desde 0x9800; el instalador lo copia a 0x4000 de una ranura con memoria y apunta en SLTATR (0xFCC9) que esa pagina sabe
; atender ordenes CALL. Desde ahi, el BASIC le pasa cada _NOMBRE que no conoce.
;
; _SOUT(n)          toca el sonido n: 1 a 8 son musicas, 16 a 25 ruidos (el 0 es silencio)
; _SOUT(n),(canal)  (con el segundo numero) lo toca en una voz
; _MGSND(n)         0 pausa, 1 sigue, 2 borra el aviso, 3 lo lee en una variable, 4 lo va apagando, 5 lo quita, 6 lo vuelve a poner,
; 7 pone las letras de 0x41B9 y con 8 o mas repone las de la BIOS
; _PSGINT           busca un chip de FM; _PSGINT(0) se queda con el PSG
; _CLRSD            calla todo
; ----------------------------------------------------------------------
DATA_cabecera:
	defb 000h,000h,000h,000h	; 4000

; ----------------------------------------------------------------------
; DATOS cabecera_call: Quien atiende las ordenes CALL
;   0x4004..0x4006  (2 bytes)
DATA_cabecera_call:
	defw 0401ah	; 4004  -> orden_call

; ----------------------------------------------------------------------
; DATOS cabecera_resto: Ni aparatos ni programa en BASIC
;   0x4006..0x4010  (10 bytes)
DATA_cabecera_resto:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4006  ..........

; ----------------------------------------------------------------------
; DATOS gancho: Lo que se pone en H.TIMI: `rst 30h` a 0x49DD de esta ranura
;   (el instalador escribe aqui la ranura) y `ret`
;   0x4010..0x4015  (5 bytes)
DATA_gancho:
	defb 0f7h,000h,0ddh,049h,0c9h	; 4010

; ----------------------------------------------------------------------
; DATOS gancho_viejo: Los cinco bytes que habia en H.TIMI, para seguir la
;   cadena
;   0x4015..0x401a  (5 bytes)
DATA_gancho_viejo:
	defb 000h,000h,000h,000h,000h	; 4015

; ======================================================================
; CODIGO 0x401a..0x4048  (46 bytes)
; ======================================================================


orden_call:		; Busca en la tabla el nombre que el BASIC deja en PROCNM
	push hl			;401a   ; donde va el BASIC en la linea
	ld de,04048h		;401b   ; la tabla de nombres
orden_call_401E:
	ld a,(de)			;401e   ; cuantas letras tiene el que toca
	inc de			;401f
	and a			;4020
	jr nz,call_nombre		;4021   ; 0: se acabaron
	pop hl			;4023
	scf			;4024   ; con acarreo, el BASIC da "Syntax error"
	ret			;4025
call_nombre:		; Un nombre
	ld b,a			;4026
	add a,002h		;4027   ; para saltarselo: sus letras y dos bytes de direccion
	ld c,a			;4029
	push de			;402a
	ld hl,0fd89h		;402b   ; PROCNM
call_letra:		; Una letra
	ld a,(de)			;402e
	cp (hl)			;402f
	jp z,call_igual		;4030   ; call_igual: Hasta que se acaben sus letras
	ld b,000h		;4033
	pop hl			;4035
	add hl,bc			;4036
	ex de,hl			;4037
	jp orden_call_401E		;4038   ; la ficha siguiente
call_igual:		; Hasta que se acaben sus letras
	inc de			;403b
	inc hl			;403c
	djnz call_letra		;403d   ; call_letra: Una letra
	pop hl			;403f
	pop hl			;4040
	ld a,(de)			;4041   ; su rutina va a la pila, y el `ret` salta a ella
	ld c,a			;4042
	inc de			;4043
	ld a,(de)			;4044
	ld b,a			;4045
	push bc			;4046
	ret			;4047

; ----------------------------------------------------------------------
; DATOS ordenes_call: Las cuatro ordenes: largo, letras y rutina
;   0x4048..0x4069  (33 bytes)
DATA_ordenes_call:
	defb 004h,053h,04fh,055h,054h,069h,040h,005h,04dh,047h,053h,04eh,044h,017h,041h,006h	; 4048  .SOUTi@.MGSND.A.
	defb 050h,053h,047h,049h,04eh,054h,0adh,040h,005h,043h,04ch,052h,053h,044h,0a6h,040h	; 4058  PSGINT.@.CLRSD.@
	defb 000h	; 4068

; ======================================================================
; CODIGO 0x4069..0x41b6  (333 bytes)
; ======================================================================


orden_sout:		; _SOUT(n) o _SOUT(n,voz)
	ld a,(hl)			;4069
	cp 028h		;406a   ; hace falta el parentesis
	jr nz,error_sintaxis		;406c   ; error_sintaxis: "Syntax error" del BASIC
	inc hl			;406e
	ld ix,0521ch		;406f   ; GETBYT: un numero de 0 a 255
	ld iy,(0fcc0h)		;4073   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;4077   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	push af			;407a   ; el numero del sonido
	ld a,(hl)			;407b
	inc hl			;407c
	cp 02ch		;407d   ; hay segundo numero
	jr nz,orden_sout_4092		;407f
	ld ix,0521ch		;4081
	ld iy,(0fcc0h)		;4085   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;4089   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	push hl			;408c
	call calla_todo		;408d   ; calla la musica
	pop hl			;4090
	inc hl			;4091   ; pasa el parentesis
orden_sout_4092:
	pop af			;4092
	push hl			;4093
	call pide		;4094   ; y toca la nueva
	pop hl			;4097
	and a			;4098
	ret			;4099
error_sintaxis:		; "Syntax error" del BASIC
	ld ix,04601h		;409a
	ld iy,(0fcc0h)		;409e   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;40a2   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	ret			;40a5
orden_clrsd:		; _CLRSD
	push hl			;40a6
	call calla_todo		;40a7   ; calla_todo: Las diez voces paradas y los chips callados
	pop hl			;40aa
	and a			;40ab
	ret			;40ac
orden_psgint:		; _PSGINT o _PSGINT(n)
	ld a,(hl)			;40ad
	cp 028h		;40ae
	jr nz,psgint_busca		;40b0   ; psgint_busca: Sin numero, busca los chips
	inc hl			;40b2   ; GETBYT
	ld ix,0521ch		;40b3
	ld iy,(0fcc0h)		;40b7   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;40bb   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	inc hl			;40be
	push hl			;40bf
	and a			;40c0   ; 0: solo PSG
	jr z,psgint_prepara		;40c1   ; psgint_prepara: Lo deja a punto
	dec a			;40c3   ; 1: busca los chips
	jr z,psgint_mira		;40c4   ; psgint_mira: Que chip hay
	ld a,040h		;40c6   ; otro numero: sin tambores de FM
	jr psgint_mira		;40c8   ; psgint_mira: Que chip hay
psgint_busca:		; Sin numero, busca los chips
	push hl			;40ca
	ld a,040h		;40cb
psgint_mira:		; Que chip hay
	call busca_chips		;40cd   ; busca_chips: MSX-AUDIO o, si no, MSX-MUSIC; con acarreo, ninguno
psgint_prepara:		; Lo deja a punto
	call prepara		;40d0   ; prepara: Apunta que chip hay y lo deja en su sitio
	call gancho_puesto		;40d3   ; si ya esta el gancho, no se pone otra vez
	jr z,psgint_prepara_40DB		;40d6
	call pon_gancho		;40d8   ; pon_gancho: Guarda el que hubiera y pone el nuestro
psgint_prepara_40DB:
	pop hl			;40db
	and a			;40dc
	ret			;40dd
gancho_puesto:		; Cero si H.TIMI ya es el nuestro
	ld de,04010h		;40de
	ld hl,0fd9fh		;40e1   ; 0xFD9F H.TIMI
	ld b,005h		;40e4   ; cinco bytes
gancho_mira:		; Uno
	ld a,(de)			;40e6
	cp (hl)			;40e7
	ret nz			;40e8
	inc de			;40e9
	inc hl			;40ea
	djnz gancho_mira		;40eb   ; gancho_mira: Uno
	ret			;40ed
pon_gancho:		; Guarda el que hubiera y pone el nuestro
	ld bc,00005h		;40ee
	ld hl,0fd9fh		;40f1   ; 0xFD9F H.TIMI
	ld de,04015h		;40f4
	ldir		;40f7
	ld bc,00005h		;40f9
	ld hl,04010h		;40fc
	ld de,0fd9fh		;40ff   ; 0xFD9F H.TIMI
	di			;4102   ; sin interrupciones mientras se escribe
	ldir		;4103
	ei			;4105
	ret			;4106
quita_gancho:		; Repone el que hubiera
	ld bc,00005h		;4107
	ld hl,04015h		;410a
	ld de,0fd9fh		;410d   ; 0xFD9F H.TIMI
	di			;4110
	ldir		;4111
	ei			;4113
	jp calla_voz_5889		;4114   ; y calla todo
orden_mgsnd:		; _MGSND(n)
	ld a,(hl)			;4117
	cp 028h		;4118
	jp nz,error_sintaxis		;411a   ; error_sintaxis: "Syntax error" del BASIC
	inc hl			;411d
	ld ix,0521ch		;411e   ; GETBYT
	ld iy,(0fcc0h)		;4122   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;4126   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	cp 004h		;4129   ; de 0 a 3 van juntos
	jr nc,mgsnd_apaga		;412b   ; mgsnd_apaga: 4: se va apagando
	push af			;412d
	push hl			;412e
	call sonido_elige		;412f   ; sonido_elige: 0 pausa, 1 sigue, 2 borra el aviso, y lo demas lo lee
	pop hl			;4132
	ld c,a			;4133
	pop af			;4134
	cp 003h		;4135   ; el 3 pide una variable
	jr nz,mgsnd_fin		;4137   ; mgsnd_fin: Pasa el parentesis
	ld a,(hl)			;4139
	cp 02ch		;413a
	jr nz,mgsnd_fin		;413c   ; mgsnd_fin: Pasa el parentesis
	inc hl			;413e
	push bc			;413f
	sub a			;4140
	ld (0f6a5h),a		;4141   ; SUBFLG a cero: se admiten matrices
	ld ix,05ea4h		;4144   ; PTRGET: donde esta la variable
	ld iy,(0fcc0h)		;4148   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;414c   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	pop bc			;414f
	ld a,c			;4150   ; le deja el aviso del sonido
	ld (de),a			;4151
	sub a			;4152
	inc de			;4153
	ld (de),a			;4154
mgsnd_fin:		; Pasa el parentesis
	inc hl			;4155
	and a			;4156
	ret			;4157
mgsnd_apaga:		; 4: se va apagando
	cp 004h		;4158
	jr nz,mgsnd_quita		;415a   ; mgsnd_quita: 5: fuera el gancho y a callar
	call lee_ritmo		;415c   ; lee a que ritmo
	jr c,mgsnd_apaga_4166		;415f
	push hl			;4161
	call funde		;4162   ; funde: Fundido de B voces desde la 0, con rapidez A, hasta C; con el bit 7, hacia arriba
	pop hl			;4165
mgsnd_apaga_4166:
	and a			;4166
	ret			;4167
mgsnd_quita:		; 5: fuera el gancho y a callar
	inc hl			;4168
	cp 005h		;4169
	jr nz,mgsnd_pon		;416b   ; mgsnd_pon: 6: el gancho otra vez
	push hl			;416d
	call gancho_puesto		;416e   ; gancho_puesto: Cero si H.TIMI ya es el nuestro
	jr nz,mgsnd_quita_4176		;4171
	call quita_gancho		;4173   ; quita_gancho: Repone el que hubiera
mgsnd_quita_4176:
	pop hl			;4176
	and a			;4177
	ret			;4178
mgsnd_pon:		; 6: el gancho otra vez
	cp 006h		;4179
	jr nz,mgsnd_letras		;417b   ; mgsnd_letras: 7: las letras propias
	push hl			;417d
	call gancho_puesto		;417e   ; gancho_puesto: Cero si H.TIMI ya es el nuestro
	jr z,mgsnd_pon_4186		;4181
	call pon_gancho		;4183   ; pon_gancho: Guarda el que hubiera y pone el nuestro
mgsnd_pon_4186:
	pop hl			;4186
	and a			;4187
	ret			;4188
mgsnd_letras:		; 7: las letras propias
	push hl			;4189
	cp 007h		;418a
	jr nz,mgsnd_letras_no		;418c   ; mgsnd_letras_no: 8 o mas: las de la BIOS
	ld hl,0f91fh		;418e   ; CGPNT: ranura y direccion de las letras de la BIOS
	ld de,041b6h		;4191   ; se guarda lo que habia
	ld bc,00003h		;4194
	ldir		;4197
	ld hl,041b9h		;4199
	ld (0f920h),hl		;419c   ; las de este motor
	ld a,(04011h)		;419f   ; y su ranura
	ld (0f91fh),a		;41a2   ; 0xF91F CGPNT: las letras de la BIOS
	pop hl			;41a5
	and a			;41a6
	ret			;41a7
mgsnd_letras_no:		; 8 o mas: las de la BIOS
	ld hl,041b6h		;41a8
	ld de,0f91fh		;41ab   ; 0xF91F CGPNT: las letras de la BIOS
	ld bc,00003h		;41ae
	ldir		;41b1
	pop hl			;41b3
	and a			;41b4
	ret			;41b5

; ----------------------------------------------------------------------
; DATOS letras_viejas: Lo que habia en CGPNT
;   0x41b6..0x41b9  (3 bytes)
DATA_letras_viejas:
	defb 000h,000h,000h	; 41b6

; ----------------------------------------------------------------------
; DATOS letras: El juego de letras del juego: 255 dibujos de 8 bytes (el
;   ultimo, el 255, no cabe entero)
;   0x41b9..0x49b1  (2040 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 41b9  ........
	defb 07eh,042h,07eh,042h,07eh,042h,082h,000h	; 41c1  ~B~B~B..
	defb 010h,092h,054h,010h,028h,044h,082h,000h	; 41c9  ..T.(D..
	defb 012h,014h,0f8h,014h,034h,052h,092h,000h	; 41d1  ....4R..
	defb 010h,010h,0feh,010h,038h,054h,092h,000h	; 41d9  ....8T..
	defb 010h,028h,07ch,092h,038h,054h,0feh,000h	; 41e1  .(|.8T..
	defb 010h,010h,010h,07ch,010h,010h,0feh,000h	; 41e9  ...|....
	defb 07eh,042h,042h,07eh,042h,042h,07eh,000h	; 41f1  ~BB~BB~.
	defb 040h,07eh,048h,03ch,028h,07eh,008h,000h	; 41f9  @~H<(~..
	defb 0feh,092h,092h,0feh,082h,082h,086h,000h	; 4201  ........
	defb 004h,0eeh,0a4h,0efh,0a2h,0eah,006h,000h	; 4209  ........
	defb 028h,044h,082h,03ch,014h,024h,04ch,000h	; 4211  (D.<.$L.
	defb 028h,0c8h,05ch,0eah,06ch,0c8h,050h,000h	; 4219  (.\.l.P.
	defb 07ch,020h,07ch,044h,07ch,044h,07ch,000h	; 4221  | |D|D|.
	defb 00ch,070h,010h,0feh,010h,010h,010h,000h	; 4229  .p......
	defb 07eh,010h,01eh,012h,022h,044h,008h,000h	; 4231  ~..."D..
	defb 000h,07ch,028h,028h,028h,04eh,000h,000h	; 4239  .|(((N..
	defb 010h,010h,010h,0ffh,000h,000h,000h,000h	; 4241  ........
	defb 000h,000h,000h,0ffh,010h,010h,010h,010h	; 4249  ........
	defb 010h,010h,010h,0f0h,010h,010h,010h,010h	; 4251  ........
	defb 010h,010h,010h,01fh,010h,010h,010h,010h	; 4259  ........
	defb 010h,010h,010h,0ffh,010h,010h,010h,010h	; 4261  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; 4269  ........
	defb 000h,000h,000h,0ffh,000h,000h,000h,000h	; 4271  ........
	defb 000h,000h,000h,01fh,010h,010h,010h,010h	; 4279  ........
	defb 000h,000h,000h,0f0h,010h,010h,010h,010h	; 4281  ........
	defb 010h,010h,010h,01fh,000h,000h,000h,000h	; 4289  ........
	defb 010h,010h,010h,0f0h,000h,000h,000h,000h	; 4291  ........
	defb 081h,042h,024h,018h,018h,024h,042h,081h	; 4299  .B$..$B.
	defb 010h,07ch,010h,010h,028h,044h,082h,000h	; 42a1  .|..(D..
	defb 010h,010h,0feh,092h,0feh,010h,010h,000h	; 42a9  ........
	defb 010h,010h,054h,054h,092h,010h,030h,000h	; 42b1  ..TT..0.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 42b9  ........
	defb 000h,018h,018h,018h,010h,010h,000h,018h	; 42c1  ........
	defb 050h,050h,050h,000h,000h,000h,000h,000h	; 42c9  PPP.....
	defb 050h,050h,0f8h,050h,0f8h,050h,050h,000h	; 42d1  PP.P.PP.
	defb 020h,078h,0a0h,070h,028h,0f0h,020h,000h	; 42d9   x.p(. .
	defb 0c0h,0c8h,010h,020h,040h,098h,018h,000h	; 42e1  ... @...
	defb 070h,0d8h,060h,0f6h,0d8h,0ceh,070h,000h	; 42e9  p.`...p.
	defb 010h,020h,040h,000h,000h,000h,000h,000h	; 42f1  . @.....
	defb 010h,020h,040h,040h,040h,020h,010h,000h	; 42f9  . @@@ ..
	defb 040h,020h,010h,010h,010h,020h,040h,000h	; 4301  @ ... @.
	defb 020h,0a8h,070h,020h,070h,0a8h,020h,000h	; 4309   .p p. .
	defb 000h,020h,020h,0f8h,020h,020h,000h,000h	; 4311  .  .  ..
	defb 000h,000h,000h,000h,000h,020h,020h,040h	; 4319  .....  @
	defb 000h,000h,000h,078h,000h,000h,000h,000h	; 4321  ...x....
	defb 000h,000h,000h,000h,000h,060h,060h,000h	; 4329  .....``.
	defb 000h,000h,008h,010h,020h,040h,080h,000h	; 4331  .... @..
	defb 038h,04ch,0c6h,0c6h,0c6h,064h,038h,000h	; 4339  8L...d8.
	defb 018h,078h,018h,018h,018h,018h,07eh,000h	; 4341  .x....~.
	defb 07ch,0c6h,006h,07ch,0c0h,0c0h,0feh,000h	; 4349  |..|....
	defb 07ch,0c6h,006h,07ch,006h,0c6h,07ch,000h	; 4351  |..|..|.
	defb 07ch,0cch,0cch,0cch,0cch,0feh,00ch,000h	; 4359  |.......
	defb 0feh,0c0h,0fch,006h,006h,0c6h,07ch,000h	; 4361  ......|.
	defb 07ch,0c0h,0c0h,0fch,0c6h,0c6h,07ch,000h	; 4369  |.....|.
	defb 0feh,0c6h,00ch,018h,030h,030h,030h,000h	; 4371  ....000.
	defb 07ch,0c6h,0c6h,07ch,0c6h,0c6h,07ch,000h	; 4379  |..|..|.
	defb 07ch,0c6h,0c6h,07eh,006h,0c6h,07ch,000h	; 4381  |..~..|.
	defb 000h,030h,030h,000h,030h,030h,000h,000h	; 4389  .00.00..
	defb 000h,000h,020h,000h,000h,020h,020h,040h	; 4391  .. ..  @
	defb 018h,030h,060h,0c0h,060h,030h,018h,000h	; 4399  .0`.`0..
	defb 000h,000h,0f8h,000h,0f8h,000h,000h,000h	; 43a1  ........
	defb 0c0h,060h,030h,018h,030h,060h,0c0h,000h	; 43a9  .`0.0`..
	defb 03ch,046h,006h,00ch,018h,000h,018h,000h	; 43b1  <F......
	defb 07ch,082h,0bah,0a2h,0bah,082h,07ch,000h	; 43b9  |.....|.
	defb 07ch,0c6h,0c6h,0c6h,0feh,0c6h,0c6h,000h	; 43c1  |.......
	defb 0fch,0c6h,0c6h,0fch,0c6h,0c6h,0fch,000h	; 43c9  ........
	defb 07eh,0c0h,0c0h,0c0h,0c0h,0c0h,07eh,000h	; 43d1  ~.....~.
	defb 0f8h,0cch,0c6h,0c6h,0c6h,0cch,0f8h,000h	; 43d9  ........
	defb 07eh,0c0h,0c0h,0feh,0c0h,0c0h,07eh,000h	; 43e1  ~.....~.
	defb 0feh,0c0h,0c0h,0fch,0c0h,0c0h,0c0h,000h	; 43e9  ........
	defb 07eh,0c0h,0c0h,0deh,0c6h,0c6h,07eh,000h	; 43f1  ~.....~.
	defb 0c6h,0c6h,0c6h,0feh,0c6h,0c6h,0c6h,000h	; 43f9  ........
	defb 018h,018h,018h,018h,018h,018h,018h,000h	; 4401  ........
	defb 006h,006h,006h,006h,006h,0c6h,07ch,000h	; 4409  ......|.
	defb 0c6h,0cch,0d8h,0f0h,0d8h,0cch,0c6h,000h	; 4411  ........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0feh,000h	; 4419  ........
	defb 082h,0c6h,0eeh,0feh,0d6h,0c6h,0c6h,000h	; 4421  ........
	defb 0c6h,0e6h,0f6h,0deh,0ceh,0c6h,0c2h,000h	; 4429  ........
	defb 07ch,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h	; 4431  |.....|.
	defb 0fch,0c6h,0c6h,0c6h,0fch,0c0h,0c0h,000h	; 4439  ........
	defb 07ch,0c6h,0c6h,0c6h,0deh,0cch,076h,000h	; 4441  |.....v.
	defb 0fch,0c6h,0c6h,0c6h,0fch,0cch,0c6h,000h	; 4449  ........
	defb 07eh,0c0h,0c0h,07ch,006h,006h,0fch,000h	; 4451  ~..|....
	defb 07eh,018h,018h,018h,018h,018h,018h,000h	; 4459  ~.......
	defb 0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h	; 4461  ......|.
	defb 0c6h,0c6h,0c6h,0c6h,0cch,0d8h,0f0h,000h	; 4469  ........
	defb 0c6h,0c6h,0c6h,0d6h,0feh,0eeh,0c6h,000h	; 4471  ........
	defb 0c6h,0eeh,07ch,038h,07ch,0eeh,0c6h,000h	; 4479  ..|8|...
	defb 066h,066h,066h,03ch,018h,018h,018h,000h	; 4481  fff<....
	defb 0feh,00eh,01ch,038h,070h,0e0h,0feh,000h	; 4489  ...8p...
	defb 070h,040h,040h,040h,040h,040h,070h,000h	; 4491  p@@@@@p.
	defb 088h,050h,020h,070h,020h,070h,020h,000h	; 4499  .P p p .
	defb 070h,010h,010h,010h,010h,010h,070h,000h	; 44a1  p.....p.
	defb 020h,050h,088h,000h,000h,000h,000h,000h	; 44a9   P......
	defb 000h,000h,000h,000h,000h,000h,0f8h,000h	; 44b1  ........
	defb 040h,020h,010h,000h,000h,000h,000h,000h	; 44b9  @ ......
	defb 000h,000h,070h,008h,078h,088h,078h,000h	; 44c1  ..p.x.x.
	defb 080h,080h,0b0h,0c8h,088h,0c8h,0b0h,000h	; 44c9  ........
	defb 000h,000h,070h,088h,080h,088h,070h,000h	; 44d1  ..p...p.
	defb 008h,008h,068h,098h,088h,098h,068h,000h	; 44d9  ..h...h.
	defb 000h,000h,070h,088h,0f8h,080h,070h,000h	; 44e1  ..p...p.
	defb 010h,028h,020h,0f8h,020h,020h,020h,000h	; 44e9  .( .   .
	defb 000h,000h,068h,098h,098h,068h,008h,070h	; 44f1  ..h..h.p
	defb 080h,080h,0f0h,088h,088h,088h,088h,000h	; 44f9  ........
	defb 020h,000h,060h,020h,020h,020h,070h,000h	; 4501   .`   p.
	defb 010h,000h,030h,010h,010h,010h,090h,060h	; 4509  ..0....`
	defb 040h,040h,048h,050h,060h,050h,048h,000h	; 4511  @@HP`PH.
	defb 060h,020h,020h,020h,020h,020h,070h,000h	; 4519  `     p.
	defb 000h,000h,0d0h,0a8h,0a8h,0a8h,0a8h,000h	; 4521  ........
	defb 000h,000h,0b0h,0c8h,088h,088h,088h,000h	; 4529  ........
	defb 000h,000h,070h,088h,088h,088h,070h,000h	; 4531  ..p...p.
	defb 000h,000h,0b0h,0c8h,0c8h,0b0h,080h,080h	; 4539  ........
	defb 000h,000h,068h,098h,098h,068h,008h,008h	; 4541  ..h..h..
	defb 000h,000h,0b0h,0c8h,080h,080h,080h,000h	; 4549  ........
	defb 000h,000h,078h,080h,0f0h,008h,0f0h,000h	; 4551  ..x.....
	defb 040h,040h,0f0h,040h,040h,048h,030h,000h	; 4559  @@.@@H0.
	defb 000h,000h,090h,090h,090h,090h,068h,000h	; 4561  ......h.
	defb 000h,000h,088h,088h,088h,050h,020h,000h	; 4569  .....P .
	defb 000h,000h,088h,0a8h,0a8h,0a8h,050h,000h	; 4571  ......P.
	defb 000h,000h,088h,050h,020h,050h,088h,000h	; 4579  ...P P..
	defb 000h,000h,088h,088h,098h,068h,008h,070h	; 4581  .....h.p
	defb 000h,000h,0f8h,010h,020h,040h,0f8h,000h	; 4589  .... @..
	defb 018h,020h,020h,040h,020h,020h,018h,000h	; 4591  .  @  ..
	defb 020h,020h,020h,000h,020h,020h,020h,000h	; 4599     .   .
	defb 0c0h,020h,020h,010h,020h,020h,0c0h,000h	; 45a1  .  .  ..
	defb 040h,0a8h,010h,000h,000h,000h,000h,000h	; 45a9  @.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 45b1  ........
	defb 010h,038h,07ch,0feh,0feh,038h,07ch,000h	; 45b9  .8|..8|.
	defb 06ch,0feh,0feh,0feh,07ch,038h,010h,000h	; 45c1  l...|8..
	defb 038h,038h,0feh,0feh,0d6h,010h,07ch,000h	; 45c9  88....|.
	defb 010h,038h,07ch,0feh,07ch,038h,010h,000h	; 45d1  .8|.|8..
	defb 000h,078h,084h,084h,084h,084h,078h,000h	; 45d9  .x....x.
	defb 000h,078h,0fch,0fch,0fch,0fch,078h,000h	; 45e1  .x....x.
	defb 040h,0feh,048h,070h,048h,082h,07ch,000h	; 45e9  @.HpH.|.
	defb 000h,010h,07eh,012h,03ch,05ah,034h,000h	; 45f1  ..~.<Z4.
	defb 000h,000h,040h,042h,042h,052h,020h,000h	; 45f9  ..@BBR .
	defb 000h,01ch,000h,01ch,022h,002h,00ch,000h	; 4601  ...."...
	defb 000h,010h,008h,07eh,00ch,018h,06eh,000h	; 4609  ...~..n.
	defb 000h,010h,07ah,012h,03ch,052h,034h,000h	; 4611  ..z.<R4.
	defb 000h,000h,028h,07ch,02ah,022h,024h,000h	; 4619  ..(|*"$.
	defb 000h,000h,008h,05ch,06ah,00ch,030h,000h	; 4621  ...\j.0.
	defb 000h,000h,008h,00eh,038h,04ch,03ah,000h	; 4629  ....8L:.
	defb 000h,000h,000h,03ch,002h,002h,01ch,000h	; 4631  ...<....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 4639  ........
	defb 020h,0feh,020h,07ch,0aah,0b2h,064h,000h	; 4641   . |..d.
	defb 000h,080h,084h,082h,082h,0a0h,040h,000h	; 4649  ......@.
	defb 03ch,000h,03ch,042h,002h,004h,018h,000h	; 4651  <.<B....
	defb 038h,000h,0feh,018h,030h,070h,0ceh,000h	; 4659  8...0p..
	defb 020h,0fah,022h,07ch,0a2h,0a2h,04ch,000h	; 4661   ."|..L.
	defb 040h,044h,0f2h,04ah,048h,088h,030h,000h	; 4669  @D.JH.0.
	defb 010h,0fch,008h,03eh,004h,080h,07ch,000h	; 4671  ...>..|.
	defb 008h,018h,030h,060h,060h,030h,018h,000h	; 4679  ..0``0..
	defb 084h,084h,0beh,084h,084h,084h,048h,000h	; 4681  ......H.
	defb 000h,07ch,002h,000h,040h,080h,07eh,000h	; 4689  .|..@.~.
	defb 010h,0feh,008h,078h,084h,080h,078h,000h	; 4691  ...x..x.
	defb 080h,080h,080h,080h,084h,088h,070h,000h	; 4699  ......p.
	defb 008h,0feh,008h,038h,048h,038h,008h,000h	; 46a1  ...8H8..
	defb 044h,044h,0feh,044h,044h,040h,03eh,000h	; 46a9  DD.DD@>.
	defb 064h,028h,030h,0feh,020h,040h,03ch,000h	; 46b1  d(0. @<.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 46b9  ........
	defb 000h,000h,000h,060h,090h,090h,060h,000h	; 46c1  ...`..`.
	defb 038h,020h,020h,020h,000h,000h,000h,000h	; 46c9  8   ....
	defb 000h,000h,000h,020h,020h,020h,0e0h,000h	; 46d1  ...   ..
	defb 000h,000h,000h,000h,030h,030h,060h,000h	; 46d9  ....00`.
	defb 000h,000h,000h,030h,030h,000h,000h,000h	; 46e1  ...00...
	defb 0fch,00ch,0fch,00ch,018h,030h,060h,000h	; 46e9  .....0`.
	defb 000h,000h,0f8h,018h,050h,060h,0c0h,000h	; 46f1  ....P`..
	defb 000h,018h,030h,070h,0f0h,0b0h,030h,000h	; 46f9  ..0p..0.
	defb 000h,030h,0f8h,0d8h,018h,030h,060h,000h	; 4701  .0...0`.
	defb 000h,000h,0f8h,030h,030h,030h,0f8h,000h	; 4709  ...000..
	defb 000h,030h,0f8h,070h,0f0h,0b0h,030h,000h	; 4711  .0.p..0.
	defb 000h,060h,0fch,06ch,068h,060h,060h,000h	; 4719  .`.lh``.
	defb 000h,000h,078h,018h,018h,018h,0fch,000h	; 4721  ..x.....
	defb 000h,000h,0f8h,018h,0f8h,018h,0f8h,000h	; 4729  ........
	defb 000h,000h,0ach,0ach,00ch,018h,030h,000h	; 4731  ......0.
	defb 000h,000h,000h,0f8h,000h,000h,000h,000h	; 4739  ........
	defb 0fch,00ch,02ch,038h,030h,030h,060h,000h	; 4741  ..,800`.
	defb 00ch,018h,030h,070h,0f0h,0b0h,030h,000h	; 4749  ..0p..0.
	defb 030h,0fch,0cch,0cch,00ch,018h,030h,000h	; 4751  0.....0.
	defb 000h,0fch,030h,030h,030h,030h,0feh,000h	; 4759  ..0000..
	defb 018h,0feh,018h,038h,078h,0d8h,018h,000h	; 4761  ...8x...
	defb 030h,0feh,036h,036h,036h,066h,0c6h,000h	; 4769  0.666f..
	defb 030h,0fch,030h,0fch,030h,030h,030h,000h	; 4771  0.0.000.
	defb 07eh,046h,0c6h,006h,006h,00ch,038h,000h	; 4779  ~F....8.
	defb 060h,07ch,078h,0d8h,018h,018h,030h,000h	; 4781  `|x...0.
	defb 000h,0fch,00ch,00ch,00ch,00ch,0fch,000h	; 4789  ........
	defb 06ch,0feh,06ch,06ch,00ch,018h,030h,000h	; 4791  l.ll..0.
	defb 000h,0e0h,006h,0e6h,006h,00ch,0f8h,000h	; 4799  ........
	defb 000h,0fch,00ch,018h,030h,078h,0cch,000h	; 47a1  ....0x..
	defb 060h,0feh,066h,06ch,060h,060h,03ch,000h	; 47a9  `.fl``<.
	defb 0c6h,0c6h,066h,006h,00ch,018h,070h,000h	; 47b1  ..f...p.
	defb 07eh,066h,07eh,0c6h,006h,00ch,018h,000h	; 47b9  ~f~.....
	defb 018h,0f0h,030h,0fch,030h,030h,060h,000h	; 47c1  ..0.00`.
	defb 0ach,0ach,0ach,00ch,00ch,018h,030h,000h	; 47c9  ......0.
	defb 078h,000h,0fch,030h,030h,030h,060h,000h	; 47d1  x..000`.
	defb 030h,030h,038h,03ch,036h,032h,030h,000h	; 47d9  008<620.
	defb 030h,0fch,030h,030h,030h,030h,060h,000h	; 47e1  0.0000`.
	defb 000h,07ch,000h,000h,000h,000h,0feh,000h	; 47e9  .|......
	defb 000h,0feh,006h,0ech,038h,06ch,0c6h,000h	; 47f1  ....8l..
	defb 030h,0feh,00ch,01ch,0f6h,032h,030h,000h	; 47f9  0....20.
	defb 006h,006h,006h,00ch,018h,030h,0e0h,000h	; 4801  .....0..
	defb 018h,00ch,066h,066h,066h,066h,0c6h,000h	; 4809  ..ffff..
	defb 0c0h,0c0h,0feh,0c0h,0c0h,0c0h,07eh,000h	; 4811  ......~.
	defb 0feh,006h,006h,006h,00ch,018h,070h,000h	; 4819  ......p.
	defb 000h,070h,0d8h,08ch,006h,006h,000h,000h	; 4821  .p......
	defb 030h,0fch,030h,030h,0b4h,0b4h,030h,000h	; 4829  0.00..0.
	defb 000h,0feh,006h,006h,06ch,038h,01ch,000h	; 4831  ....l8..
	defb 0fch,000h,078h,000h,000h,0fch,006h,000h	; 4839  ..x.....
	defb 018h,030h,060h,0c0h,0cch,0c6h,0feh,000h	; 4841  .0`.....
	defb 006h,006h,066h,03ch,018h,03ch,0e6h,000h	; 4849  ..f<.<..
	defb 07ch,030h,0feh,030h,030h,030h,01eh,000h	; 4851  |0.000..
	defb 060h,0feh,066h,066h,06ch,060h,060h,000h	; 4859  `.ffl``.
	defb 000h,078h,018h,018h,018h,018h,0fch,000h	; 4861  .x......
	defb 000h,0feh,006h,0feh,006h,006h,0feh,000h	; 4869  ........
	defb 07ch,000h,0feh,006h,006h,00ch,038h,000h	; 4871  |.....8.
	defb 066h,066h,066h,066h,006h,00ch,018h,000h	; 4879  ffff....
	defb 00ch,06ch,06ch,06ch,06ch,06eh,0cch,000h	; 4881  .lllln..
	defb 060h,060h,060h,066h,066h,06ch,078h,000h	; 4889  ```fflx.
	defb 000h,0feh,0c6h,0c6h,0c6h,0c6h,0feh,000h	; 4891  ........
	defb 0feh,0c6h,0c6h,006h,006h,00ch,018h,000h	; 4899  ........
	defb 000h,0f0h,000h,006h,006h,00ch,0f8h,000h	; 48a1  ........
	defb 0a0h,0a0h,000h,000h,000h,000h,000h,000h	; 48a9  ........
	defb 060h,090h,060h,000h,000h,000h,000h,000h	; 48b1  `.`.....
	defb 040h,0feh,040h,05eh,080h,0a0h,09eh,000h	; 48b9  @.@^....
	defb 020h,0feh,040h,0f8h,004h,004h,078h,000h	; 48c1   .@...x.
	defb 000h,000h,0fch,002h,002h,004h,038h,000h	; 48c9  ......8.
	defb 000h,0feh,00ch,030h,040h,040h,038h,000h	; 48d1  ...0@@8.
	defb 010h,010h,01eh,020h,040h,040h,03eh,000h	; 48d9  ... @@>.
	defb 026h,0f2h,048h,048h,09ch,0aah,010h,000h	; 48e1  &.HH....
	defb 080h,09eh,080h,080h,0a0h,09eh,040h,000h	; 48e9  ......@.
	defb 084h,048h,07ch,092h,0aeh,0aah,04ch,000h	; 48f1  .H|...L.
	defb 040h,0ech,052h,062h,0ceh,052h,04ch,000h	; 48f9  @.Rb.RL.
	defb 000h,038h,054h,092h,0a2h,0a2h,04ch,000h	; 4901  .8T...L.
	defb 084h,0beh,084h,084h,09eh,0a4h,09ch,000h	; 4909  ........
	defb 008h,04ch,0c6h,046h,044h,044h,038h,000h	; 4911  .L.FDD8.
	defb 030h,008h,020h,016h,08ah,0cah,010h,000h	; 4919  0. .....
	defb 000h,020h,070h,0d8h,08ch,006h,002h,000h	; 4921  . p.....
	defb 0beh,084h,0beh,084h,09ch,0a6h,01ah,000h	; 4929  ........
	defb 008h,07eh,008h,07eh,038h,04ch,03ah,000h	; 4931  .~.~8L:.
	defb 0e0h,02ch,024h,07eh,0a4h,0a4h,068h,000h	; 4939  .,$~..h.
	defb 020h,0fch,020h,066h,0a0h,062h,03ch,000h	; 4941   . f.b<.
	defb 004h,044h,07ch,0c6h,0aah,092h,064h,000h	; 4949  .D|...d.
	defb 020h,078h,020h,078h,020h,022h,01ch,000h	; 4951   x x "..
	defb 048h,048h,0fch,04ah,042h,04ch,040h,000h	; 4959  HH.JBL@.
	defb 008h,0bch,0cah,08ah,0bch,008h,030h,000h	; 4961  ......0.
	defb 008h,008h,00eh,008h,078h,08ch,072h,000h	; 4969  ....x.r.
	defb 038h,084h,080h,0fch,082h,002h,03ch,000h	; 4971  8.....<.
	defb 042h,042h,042h,042h,022h,004h,018h,000h	; 4979  BBBB"...
	defb 07ch,018h,03ch,0c2h,032h,04ah,03ch,000h	; 4981  |.<.2J<.
	defb 020h,02ch,0f4h,024h,064h,0e4h,026h,000h	; 4989   ,.$d.&.
	defb 07ch,018h,020h,07ch,082h,002h,07ch,000h	; 4991  |. |..|.
	defb 040h,060h,0dch,062h,042h,0c2h,05ch,000h	; 4999  @`.bB.\.
	defb 010h,020h,020h,070h,048h,08ah,084h,000h	; 49a1  .  pH...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 49a9  ........

; ======================================================================
; CODIGO 0x49b1..0x4a76  (197 bytes)
; ======================================================================


lee_ritmo:		; Dos numeros mas: el volumen al que se va y cada cuantos cuadros baja
	ld a,(hl)			;49b1
	cp 02ch		;49b2
	jr nz,lee_ritmo_no		;49b4   ; lee_ritmo_no: Con acarreo si falta algo
	inc hl			;49b6
	ld ix,0521ch		;49b7   ; GETBYT
	ld iy,(0fcc0h)		;49bb   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;49bf   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	ld a,(hl)			;49c2
	cp 02ch		;49c3   ; falta el segundo
	jr nz,lee_ritmo_no		;49c5   ; lee_ritmo_no: Con acarreo si falta algo
	inc hl			;49c7
	push de			;49c8
	ld ix,0521ch		;49c9   ; GETBYT
	ld iy,(0fcc0h)		;49cd   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;49d1   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	inc hl			;49d4
	pop de			;49d5
	ld c,e			;49d6
	ld b,007h		;49d7   ; siete puntos menos
	and a			;49d9
	ret			;49da
lee_ritmo_no:		; Con acarreo si falta algo
	scf			;49db
	ret			;49dc
cuadro_vivo:		; Lo que se ejecuta en cada interrupcion
	call cuadro		;49dd   ; cuadro: Las diez voces y, al final, lo que haya cambiado a los chips
	jp 04015h		;49e0   ; y sigue la cadena que hubiera

; ----------------------------------------------------------------------
; ===== QUE CHIP HAY =====
; ----------------------------------------------------------------------
busca_chips:		; MSX-AUDIO o, si no, MSX-MUSIC; con acarreo, ninguno
	push af			;49e3
	call mira_audio		;49e4   ; mira_audio: ¿Hay BIOS ampliada con MSX-AUDIO?
	jr c,busca_music		;49e7   ; busca_music: Un MSX-MUSIC
	pop af			;49e9
	or 0a0h		;49ea   ; con MSX-AUDIO
	ret			;49ec
busca_music:		; Un MSX-MUSIC
	call mira_opll		;49ed   ; mira_opll: Busca "OPLL" en 401C de cada ranura y luego "APRL" en 4018
	jr c,busca_psg		;49f0   ; busca_psg: Solo el PSG
	pop af			;49f2
	or 080h		;49f3   ; con MSX-MUSIC
	ret			;49f5
busca_psg:		; Solo el PSG
	pop af			;49f6
	sub a			;49f7
	ret			;49f8
mira_opll:		; Busca "OPLL" en 401C de cada ranura y luego "APRL" en 4018
	ld ix,04a76h		;49f9   ; las ocho letras, para el de dentro del ordenador
	ld hl,04018h		;49fd
	ld b,008h		;4a00
	call mira_ranuras		;4a02   ; mira_ranuras: Las cuatro ranuras y sus subranuras
	scf			;4a05
	ccf			;4a06
	ei			;4a07
	ret z			;4a08
	ld ix,04a7ah		;4a09   ; solo las cuatro ultimas, para un cartucho
	ld hl,0401ch		;4a0d
	ld b,004h		;4a10
	call mira_ranuras		;4a12   ; mira_ranuras: Las cuatro ranuras y sus subranuras
	scf			;4a15
	ei			;4a16
	ret nz			;4a17
	ld hl,07ff6h		;4a18   ; en un cartucho hay que abrirle los puertos
	ld e,001h		;4a1b
	call 00014h		;4a1d   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT
	or 0ffh		;4a20
mira_fin:		; Con acarreo si no esta
	ei			;4a22
	ret			;4a23
mira_ranuras:		; Las cuatro ranuras y sus subranuras
	ld de,0fcc1h		;4a24
	ld c,000h		;4a27
mira_ranura:		; Una
	ld a,(de)			;4a29
	and a			;4a2a
	jp m,mira_subranuras		;4a2b   ; esta ampliada
	ld a,c			;4a2e
	call mira_otra_4A5A		;4a2f
	ret z			;4a32
	jr mira_otra		;4a33   ; mira_otra: La siguiente
mira_subranuras:		; Sus cuatro subranuras
	ld a,c			;4a35   ; F000SSPP: ampliada, subranura 0
	or 080h		;4a36
	call mira_otra_4A5A		;4a38
	ret z			;4a3b
	ld a,c			;4a3c
	or 084h		;4a3d   ; subranura 1
	call mira_otra_4A5A		;4a3f
	ret z			;4a42
	ld a,c			;4a43
	or 088h		;4a44   ; subranura 2
	call mira_otra_4A5A		;4a46
	ret z			;4a49
	ld a,c			;4a4a
	or 08ch		;4a4b   ; subranura 3
	call mira_otra_4A5A		;4a4d
	ret z			;4a50
mira_otra:		; La siguiente
	inc de			;4a51
	inc c			;4a52
	ld a,c			;4a53
	cp 004h		;4a54
	jr nz,mira_ranura		;4a56   ; mira_ranura: Una
	and a			;4a58
	ret			;4a59
mira_otra_4A5A:
	push bc			;4a5a
	push de			;4a5b
	push hl			;4a5c
	push ix		;4a5d
compara_letra:		; Una
	ld c,a			;4a5f
	push bc			;4a60
	call 0000ch		;4a61   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT
	pop bc			;4a64
	cp (ix+000h)		;4a65   ; +0x00 que suena
	jr nz,compara_fin		;4a68   ; compara_fin: Cero si son iguales
	inc hl			;4a6a
	inc ix		;4a6b
	ld a,c			;4a6d
	djnz compara_letra		;4a6e   ; compara_letra: Una
compara_fin:		; Cero si son iguales
	pop ix		;4a70
	pop hl			;4a72
	pop de			;4a73
	pop bc			;4a74
	ret			;4a75

; ----------------------------------------------------------------------
; DATOS letras_fm: "APRL" y "OPLL": asi se reconoce un MSX-MUSIC
;   0x4a76..0x4a7e  (8 bytes)
DATA_letras_fm:
	defb 041h,050h,052h,04ch,04fh,050h,04ch,04ch	; 4a76  APRLOPLL

; ======================================================================
; CODIGO 0x4a7e..0x4fbe  (1344 bytes)
; ======================================================================


mira_audio:		; ¿Hay BIOS ampliada con MSX-AUDIO?
	ld a,(0fb20h)		;4a7e   ; 0xFB20 HOKVLD: si hay BIOS ampliada
	and 001h		;4a81
	scf			;4a83
	ret z			;4a84   ; sin BIOS ampliada, no
	ld hl,(0fd9ah)		;4a85   ; 0xFD9A H.KEYI
	ld a,(0fd9fh)		;4a88   ; los ganchos, a `ret` mientras tanto
	ld h,a			;4a8b
	ld a,0c9h		;4a8c
	ld (0fd9ah),a		;4a8e   ; 0xFD9A H.KEYI
	ld (0fd9fh),a		;4a91   ; 0xFD9F H.TIMI
	push hl			;4a94
	push hl			;4a95
	push hl			;4a96
	ld hl,00000h		;4a97
	add hl,sp			;4a9a   ; la direccion de la pila
	push hl			;4a9b
	ld a,h			;4a9c   ; en que ventana cae
	rlca			;4a9d
	rlca			;4a9e
	and 003h		;4a9f
	ld d,a			;4aa1
	ld e,a			;4aa2
	call 00138h		;4aa3   ; BIOS RSLREG - Reads the primary slot register | RSLREG
audio_ranura:		; Que ranura hay en ella
	dec d			;4aa6
	jp m,audio_ranura2		;4aa7   ; audio_ranura2: La primaria
	rrca			;4aaa
	rrca			;4aab
	jr audio_ranura		;4aac   ; audio_ranura: Que ranura hay en ella
audio_ranura2:		; La primaria
	and 003h		;4aae   ; la ranura de la ventana
	ld c,a			;4ab0
	ld b,000h		;4ab1
	ld hl,0fcc1h		;4ab3
	add hl,bc			;4ab6
	ld a,(hl)			;4ab7
	and 080h		;4ab8
	or c			;4aba   ; bit 7: ampliada
	ld c,a			;4abb
	inc hl			;4abc
	inc hl			;4abd
	inc hl			;4abe
	inc hl			;4abf
	ld a,(hl)			;4ac0   ; la copia del registro de subranuras
audio_sub:		; Y la secundaria
	dec e			;4ac1
	jp m,audio_llama		;4ac2   ; audio_llama: Aparato 0x0A, funcion 0: deja una lista en la pila
	rrca			;4ac5
	rrca			;4ac6
	jr audio_sub		;4ac7   ; audio_sub: Y la secundaria
audio_llama:		; Aparato 0x0A, funcion 0: deja una lista en la pila
	rlca			;4ac9
	rlca			;4aca
	and 00ch		;4acb
	or c			;4acd
	ld b,a			;4ace
	pop hl			;4acf
	push hl			;4ad0
	ld d,00ah		;4ad1
	ld e,000h		;4ad3   ; dispositivo MSX-AUDIO
	call 0ffcah		;4ad5
	pop de			;4ad8
	ex de,hl			;4ad9
	and a			;4ada
	sbc hl,de		;4adb   ; ¿ha escrito algo?
	pop hl			;4add
	pop hl			;4ade
	pop hl			;4adf
	ld a,l			;4ae0   ; los ganchos, como estaban
	ld (0fd9ah),a		;4ae1   ; 0xFD9A H.KEYI
	ld a,h			;4ae4
	ld (0fd9fh),a		;4ae5   ; 0xFD9F H.TIMI
	ccf			;4ae8   ; con acarreo si no ha escrito nada
	ret			;4ae9
cuadro:		; Las diez voces y, al final, lo que haya cambiado a los chips
	ld hl,07d02h		;4aea   ; avisos del motor
	bit 2,(hl)		;4aed
	ret nz			;4aef
	call calla_chips		;4af0   ; a los chips lo del cuadro anterior
	set 2,(hl)		;4af3   ; ya dentro
	bit 0,(hl)		;4af5   ; bit 0: todas las voces como repetidas, siguen por donde iban
	jp z,cuadro_voces		;4af7   ; cuadro_voces: En pausa, o si suena la voz 9, solo ella
	res 0,(hl)		;4afa   ; ya no: piden pausa
	push hl			;4afc
	sub a			;4afd
	call pon_sonido		;4afe   ; pon_sonido: Reparte las voces del sonido A
	ld hl,07d67h		;4b01   ; 0x7D67 mas avisos de la primera voz
	ld de,00026h		;4b04   ; 0x26 bytes por ficha
	ld b,00ah		;4b07   ; las diez voces
cuadro_4B09:
	set 1,(hl)		;4b09
	add hl,de			;4b0b   ; a la ficha siguiente
	djnz cuadro_4B09		;4b0c
	pop hl			;4b0e
	jr cuadro_voces		;4b0f   ; cuadro_voces: En pausa, o si suena la voz 9, solo ella
cuadro_sola:		; Solo la voz 9
	ld b,001h		;4b11
	ld ix,07eb1h		;4b13   ; 0x7EB1 la voz 9, la que calla a las demas
	jr voz		;4b17   ; voz: Una voz, si esta en marcha
cuadro_voces:		; En pausa, o si suena la voz 9, solo ella
	bit 1,(hl)		;4b19
	jr nz,cuadro_sola		;4b1b   ; cuadro_sola: Solo la voz 9
	ld a,(07eb1h)		;4b1d   ; 0x7EB1 la voz 9, la que calla a las demas
	and a			;4b20
	jr nz,cuadro_sola		;4b21   ; cuadro_sola: Solo la voz 9
	ld b,009h		;4b23   ; las nueve primeras
	ld ix,07d5bh		;4b25   ; 0x7D5B la primera voz
voz:		; Una voz, si esta en marcha
	ld a,(ix+000h)		;4b29   ; +0x00 que suena
	and a			;4b2c
	jp z,voz_siguiente		;4b2d   ; voz_siguiente: La ficha siguiente, 0x26 bytes mas alla
	ld d,a			;4b30
	ld e,(ix+00bh)		;4b31   ; +0x0B avisos de la voz
	ld c,(ix+00ch)		;4b34   ; +0x0C mas avisos
	exx			;4b37   ; el otro juego de registros: D que suena, E y C marcas
	ld a,(ix+005h)		;4b38   ; +0x05 lo deprisa que va
	and a			;4b3b   ; velocidad 0: una cuenta por cuadro
	jr z,voz_avanza		;4b3c   ; voz_avanza: Un tiempo mas de la nota
	add a,(ix+00fh)		;4b3e   ; +0x0F cuenta del tiempo
	ld (ix+00fh),a		;4b41   ; la cuenta se pasa de 255: avanza la nota
	jr nc,voz_volumen		;4b44   ; voz_volumen: Con envolvente o el volumen tal cual
voz_avanza:		; Un tiempo mas de la nota
	ld b,(ix+00dh)		;4b46   ; +0x0D cuadros que lleva la nota
	exx			;4b49   ; al otro juego de registros: los avisos
	bit 2,e		;4b4a   ; ya cortada
	exx			;4b4c
	jr z,voz_tiempo		;4b4d   ; voz_tiempo: Al acabar la nota, la orden siguiente
	ld a,(ix+015h)		;4b4f   ; el corte: positivo, tiempos antes del final
	and a			;4b52
	jr z,voz_tiempo		;4b53   ; voz_tiempo: Al acabar la nota, la orden siguiente
	jp m,voz_corte		;4b55   ; voz_corte: Negativo: tiempos desde el principio
	add a,b			;4b58
	jr c,voz_suelta		;4b59   ; voz_suelta: Suelta la nota
	cp (ix+00eh)		;4b5b   ; +0x0E cuadros de la nota
	jr c,voz_tiempo		;4b5e   ; voz_tiempo: Al acabar la nota, la orden siguiente
	jp voz_suelta		;4b60   ; voz_suelta: Suelta la nota
voz_corte:		; Negativo: tiempos desde el principio
	and 07fh		;4b63
	cp b			;4b65
	jr z,voz_suelta		;4b66   ; voz_suelta: Suelta la nota
	jr nc,voz_tiempo		;4b68   ; voz_tiempo: Al acabar la nota, la orden siguiente
voz_suelta:		; Suelta la nota
	exx			;4b6a   ; cambia de registros
	res 2,e		;4b6b   ; ya no: nota soltada
	ld (ix+00bh),e		;4b6d   ; +0x0B avisos de la voz
	exx			;4b70   ; cambia de registros
voz_tiempo:		; Al acabar la nota, la orden siguiente
	inc b			;4b71
	ld (ix+00dh),b		;4b72   ; +0x0D cuadros que lleva la nota
	ld a,b			;4b75
	cp (ix+00eh)		;4b76   ; +0x0E cuadros de la nota
	call z,lee		;4b79   ; lee: La orden siguiente
voz_volumen:		; Con envolvente o el volumen tal cual
	ld a,(ix+002h)		;4b7c   ; +0x02 envolvente
	add a,a			;4b7f   ; x2
	jp nz,voz_envolvente		;4b80   ; voz_envolvente: Con envolvente
	ld a,(ix+001h)		;4b83   ; +0x01 volumen
	ld (07d5ah),a		;4b86   ; 0x7D5A volumen de esta voz
	jp voz_envolvente_4B8F		;4b89
voz_envolvente:		; Con envolvente
	call envolvente		;4b8c   ; envolvente: El volumen de este cuadro
voz_envolvente_4B8F:
	exx			;4b8f   ; al otro juego de registros: los avisos
	bit 0,c		;4b90
	exx			;4b92
	call nz,portamento		;4b93   ; portamento: el periodo se acerca al de la nota
voz_vibrato:		; Vibrato, ruido y deslizado
	ld a,(ix+003h)		;4b96   ; +0x03 temblor
	and 03fh		;4b99   ; el numero de temblor, sin los dos bits altos
	add a,a			;4b9b   ; x2
	call nz,vibrato		;4b9c   ; vibrato: Lo que se suma al periodo este cuadro
	exx			;4b9f   ; al otro juego de registros: los avisos
	bit 1,d		;4ba0   ; ¿suena ruido?
	exx			;4ba2
	call nz,ruido_cambia		;4ba3   ; ruido_cambia: El ruido cambia por cuadro
	exx			;4ba6   ; al otro juego de registros: los avisos
	bit 7,e		;4ba7   ; ¿desliza?
	exx			;4ba9
	call nz,desliza		;4baa   ; desliza: Pasa de una nota a otra: de semitono en semitono, o por fracciones
	call voz_chip		;4bad   ; voz_chip: El tono y el volumen de la voz, al canal que le toca
	exx			;4bb0   ; cambia de registros
	bit 5,e		;4bb1   ; ¿va bajando el volumen?
	jp z,voz_guarda		;4bb3   ; ¿va bajando el volumen?
	ld a,(ix+018h)		;4bb6   ; +0x18 lo deprisa que cambia el volumen
	add a,(ix+019h)		;4bb9   ; +0x19 cuenta del volumen
	ld (ix+019h),a		;4bbc   ; cuando se pasa de 255, un punto menos
	jr nc,voz_guarda		;4bbf   ; voz_guarda: Guarda sus marcas
	ld a,(ix+001h)		;4bc1   ; +0x01 volumen
	cp (ix+01ah)		;4bc4   ; +0x1A hasta que volumen
	jp nz,voz_baja		;4bc7   ; voz_baja: Un punto menos
	set 1,e		;4bca   ; ha llegado al volumen
	jp voz_guarda		;4bcc   ; voz_guarda: Guarda sus marcas
voz_baja:		; Un punto menos
	res 1,e		;4bcf   ; ya no: ha llegado al volumen
	ld a,(ix+001h)		;4bd1   ; +0x01 volumen
	dec a			;4bd4
	bit 4,e		;4bd5
	jr nz,voz_baja_4BDB		;4bd7
	add a,002h		;4bd9
voz_baja_4BDB:
	ld (ix+001h),a		;4bdb   ; +0x01 volumen
voz_guarda:		; Guarda sus marcas
	ld (ix+00bh),e		;4bde   ; +0x0B avisos de la voz
voz_siguiente:		; La ficha siguiente, 0x26 bytes mas alla
	ld a,(07d02h)		;4be1   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	and 03fh		;4be4   ; ya no hay notas nuevas
	ld (07d02h),a		;4be6   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ld de,00026h		;4be9   ; 0x26 bytes por ficha
	add ix,de		;4bec
	dec b			;4bee
	jp nz,voz		;4bef   ; voz: Una voz, si esta en marcha
	ld hl,07d02h		;4bf2   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 5,a		;4bf5   ; ¿hay un fundido de todas las voces?
	jr z,voz_siguiente_4C20		;4bf7
	ld de,(07d0fh)		;4bf9   ; 7D0F cuenta y 7D10 volumen al que va; 7D0E, la rapidez
	ld a,(07d0eh)		;4bfd   ; 0x7D0E cada cuantos cuadros baja el volumen general
	add a,e			;4c00
	ld (07d0fh),a		;4c01   ; 0x7D0F cuenta del volumen general
	jr nc,voz_siguiente_4C20		;4c04
	ld a,(07d11h)		;4c06   ; 0x7D11 volumen general
	cp d			;4c09
	jr z,voz_siguiente_4C20		;4c0a
	bit 4,(hl)		;4c0c   ; bit 4: hacia arriba
	jr nz,voz_siguiente_4C1C		;4c0e
	inc a			;4c10
	ld (07d11h),a		;4c11   ; 0x7D11 volumen general
	cp d			;4c14
	jr nz,voz_siguiente_4C20		;4c15
	call funde_quita		;4c17   ; ha llegado: deja de fundir
	jr voz_siguiente_4C20		;4c1a
voz_siguiente_4C1C:
	dec a			;4c1c   ; hacia abajo
	ld (07d11h),a		;4c1d   ; 0x7D11 volumen general
voz_siguiente_4C20:
	ld hl,07d02h		;4c20   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	res 2,(hl)		;4c23   ; ya se puede volver a entrar

; ----------------------------------------------------------------------
; ===== A LOS CHIPS =====
; ----------------------------------------------------------------------
a_los_chips:		; Manda solo lo que ha cambiado
	ld a,(07d58h)		;4c25   ; 0x7D58 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;4c28   ; sin FM, solo el PSG
	jp p,psg		;4c29   ; psg: Los once registros del PSG, siempre
	ld bc,05c04h		;4c2c
	bit 5,a		;4c2f   ; ¿MSX-AUDIO o MSX-MUSIC?
	jp z,music		;4c31   ; music: El instrumento propio, si ha cambiado
	push bc			;4c34   ; MSX-AUDIO, por los puertos 0xC0 y 0xC1
	ld d,000h		;4c35
	ld e,000h		;4c37
	ld ix,07d12h		;4c39   ; 0x7D12 tonos de FM, byte bajo
	exx			;4c3d   ; cambia de registros
	ld de,07d41h		;4c3e
	ld hl,07d4ah		;4c41
	ld b,006h		;4c44   ; seis canales y tambores, o nueve
	bit 6,a		;4c46   ; sin tambores
	jr z,a_los_chips_4C4C		;4c48
	ld b,009h		;4c4a
a_los_chips_4C4C:
	exx			;4c4c   ; cambia de registros
audio_canal:		; Un canal del MSX-AUDIO
	ld a,(ix+01bh)		;4c4d   ; +0x1B cuanto se acerca el tono
	ld l,a			;4c50
	ld h,000h		;4c51
	add hl,hl			;4c53   ; x2
	add hl,hl			;4c54   ; x4
	add hl,hl			;4c55   ; 8 bytes por instrumento
	pop bc			;4c56
	push bc			;4c57
	add hl,bc			;4c58
	push hl			;4c59
	pop iy		;4c5a
	cp (ix+024h)		;4c5c   ; ¿es el que ya tiene?
	jp z,audio_volumen		;4c5f   ; audio_volumen: El volumen, en el nivel de la portadora
	ld (ix+024h),a		;4c62   ; +0x24 instrumento ya puesto
	ld a,e			;4c65
	or 020h		;4c66   ; registros 0x20: multiplicador
	out (0c0h),a		;4c68   ; registro del MSX-AUDIO
	ld a,(iy+000h)		;4c6a   ; +0x00 que suena
	out (0c1h),a		;4c6d   ; su valor
	call espera_chip		;4c6f   ; una espera
	ld a,e			;4c72
	or 020h		;4c73
	add a,003h		;4c75
	out (0c0h),a		;4c77   ; registro del MSX-AUDIO
	ld a,(iy+001h)		;4c79   ; +0x01 volumen
	out (0c1h),a		;4c7c   ; su valor
	call espera_corta		;4c7e   ; espera_corta: Solo la llamada y el `ret`
	bit 5,(iy+003h)		;4c81
	jp nz,audio_canal_4C97		;4c85
	ld a,e			;4c88   ; registros 0x40: nivel
	or 040h		;4c89
	out (0c0h),a		;4c8b   ; registro del MSX-AUDIO
	ld a,(iy+002h)		;4c8d   ; +0x02 envolvente
	out (0c1h),a		;4c90   ; su valor
	call espera_chip		;4c92   ; espera_chip: Una espera entre escrituras al chip
	add a,000h		;4c95
audio_canal_4C97:
	ld a,e			;4c97
	or 060h		;4c98   ; registros 0x60: ataque y caida
	out (0c0h),a		;4c9a   ; registro del MSX-AUDIO
	ld a,(iy+004h)		;4c9c   ; +0x04 cuanto se transporta
	out (0c1h),a		;4c9f   ; su valor
	call espera_chip		;4ca1   ; espera_chip: Una espera entre escrituras al chip
	ld a,e			;4ca4
	or 060h		;4ca5
	add a,003h		;4ca7
	out (0c0h),a		;4ca9   ; registro del MSX-AUDIO
	ld a,(iy+005h)		;4cab   ; +0x05 lo deprisa que va
	out (0c1h),a		;4cae   ; su valor
	call espera_chip		;4cb0   ; espera_chip: Una espera entre escrituras al chip
	ld a,e			;4cb3
	or 080h		;4cb4   ; registros 0x80: sostenido
	add a,000h		;4cb6
	out (0c0h),a		;4cb8   ; registro del MSX-AUDIO
	ld a,(iy+006h)		;4cba   ; +0x06 su voz
	out (0c1h),a		;4cbd   ; su valor
	bit 5,(ix+009h)		;4cbf   ; si la nota se sostiene, caida lenta
	ld a,(iy+007h)		;4cc3   ; +0x07 la partitura, byte bajo
	jp z,audio_rel		;4cc6   ; audio_rel: La caida de la portadora
	and 0f0h		;4cc9
	or 005h		;4ccb
audio_rel:		; La caida de la portadora
	ld b,a			;4ccd
	ld a,e			;4cce
	or 080h		;4ccf
	add a,003h		;4cd1
	out (0c0h),a		;4cd3   ; registro del MSX-AUDIO
	ld a,b			;4cd5
	out (0c1h),a		;4cd6   ; su valor
	ld a,(iy+003h)		;4cd8   ; +0x03 temblor
	add a,a			;4cdb   ; x2
	bit 6,a		;4cdc
	jr z,audio_rel_4CE2		;4cde
	or 001h		;4ce0
audio_rel_4CE2:
	and 00fh		;4ce2
	ld b,a			;4ce4
	ld a,d			;4ce5
	or 0c0h		;4ce6   ; registro 0xC0: realimentacion
	out (0c0h),a		;4ce8   ; registro del MSX-AUDIO
	ld a,b			;4cea
	out (0c1h),a		;4ceb   ; su valor
	nop			;4ced   ; tiempo
	and 000h		;4cee
audio_volumen:		; El volumen, en el nivel de la portadora
	ld a,(ix+009h)		;4cf0   ; +0x09 instrumento de FM
	and a			;4cf3
	jr nz,audio_nivel		;4cf4   ; audio_nivel: De 4 bits a los 6 del chip
	exx			;4cf6   ; cambia de registros
	cp (hl)			;4cf7
	jp z,audio_otro		;4cf8   ; audio_otro: El canal siguiente
	exx			;4cfb   ; cambia de registros
	ld (ix+012h),00fh		;4cfc   ; +0x12 la duracion de antes
audio_nivel:		; De 4 bits a los 6 del chip
	ld a,e			;4d00
	or 040h		;4d01
	add a,003h		;4d03
	out (0c0h),a		;4d05   ; registro del MSX-AUDIO
	ld a,(ix+012h)		;4d07   ; +0x12 la duracion de antes
	add a,a			;4d0a   ; x2
	add a,a			;4d0b   ; x4
	cp 03ch		;4d0c
	jr nz,audio_suma		;4d0e   ; audio_suma: Con la escala del instrumento
	add a,003h		;4d10
audio_suma:		; Con la escala del instrumento
	ld c,a			;4d12
	ld a,(iy+003h)		;4d13   ; +0x03 temblor
	and 0c0h		;4d16
	or c			;4d18
	out (0c1h),a		;4d19   ; su valor
	bit 5,(iy+003h)		;4d1b   ; en paralelo, tambien el otro operador
	jp z,audio_tono		;4d1f   ; audio_tono: El tono
	ld a,(iy+002h)		;4d22   ; +0x02 envolvente
	and 0c0h		;4d25
	or c			;4d27
	ld c,a			;4d28
	ld a,e			;4d29
	or 040h		;4d2a
	out (0c0h),a		;4d2c   ; registro del MSX-AUDIO
	ld a,c			;4d2e
	out (0c1h),a		;4d2f   ; su valor
	push hl			;4d31
	pop hl			;4d32
	bit 0,a		;4d33   ; tiempo
audio_tono:		; El tono
	ld a,(ix+000h)		;4d35   ; +0x00 que suena
	ld b,(ix+009h)		;4d38   ; +0x09 instrumento de FM
	add a,a			;4d3b   ; x2
	rl b		;4d3c
	jp nc,audio_tecla		;4d3e   ; audio_tecla: Registros 0xB0: tono alto y tecla
	ld c,a			;4d41
	exx			;4d42   ; cambia de registros
	ex de,hl			;4d43
	cp (hl)			;4d44
	ld (hl),a			;4d45
	ex de,hl			;4d46
	exx			;4d47   ; cambia de registros
	jp z,audio_tecla		;4d48   ; audio_tecla: Registros 0xB0: tono alto y tecla
	ld a,d			;4d4b
	or 0a0h		;4d4c   ; registros 0xA0: tono, bajo
	out (0c0h),a		;4d4e   ; registro del MSX-AUDIO
	ld a,c			;4d50
	out (0c1h),a		;4d51   ; su valor
	bit 0,a		;4d53   ; tiempo
	bit 0,a		;4d55   ; tiempo
	and 000h		;4d57
audio_tecla:		; Registros 0xB0: tono alto y tecla
	ld a,b			;4d59
	exx			;4d5a   ; cambia de registros
	cp (hl)			;4d5b
	jp z,audio_otro		;4d5c   ; audio_otro: El canal siguiente
	exx			;4d5f   ; cambia de registros
	ld a,d			;4d60
	or 0b0h		;4d61
	out (0c0h),a		;4d63   ; registro del MSX-AUDIO
	ld a,b			;4d65
	bit 7,a		;4d66
	jp z,audio_sigue		;4d68   ; audio_sigue: Sin volver a pulsar
	and 0dfh		;4d6b   ; primero suelta la tecla
	out (0c1h),a		;4d6d   ; su valor
	and 040h		;4d6f
	ld a,(iy+007h)		;4d71   ; +0x07 la partitura, byte bajo
	jr z,audio_pulsa		;4d74   ; audio_pulsa: Y la vuelve a pulsar
	and 0f0h		;4d76
	or 005h		;4d78
audio_pulsa:		; Y la vuelve a pulsar
	ld c,a			;4d7a
	ld a,b			;4d7b
	and 03fh		;4d7c
	exx			;4d7e   ; cambia de registros
	ld (hl),a			;4d7f
	out (0c1h),a		;4d80   ; su valor
	exx			;4d82   ; cambia de registros
	ld a,e			;4d83
	or 080h		;4d84
	add a,003h		;4d86
	call espera_corta		;4d88   ; espera_corta: Solo la llamada y el `ret`
	bit 0,a		;4d8b   ; tiempo
	and 0ffh		;4d8d   ; no hace nada: pierde tiempo
	out (0c0h),a		;4d8f   ; registro del MSX-AUDIO
	ld a,c			;4d91
	out (0c1h),a		;4d92   ; su valor
	nop			;4d94   ; tiempo
	exx			;4d95   ; cambia de registros
	jp audio_otro		;4d96   ; audio_otro: El canal siguiente
audio_sigue:		; Sin volver a pulsar
	out (0c1h),a		;4d99   ; su valor
	and 03fh		;4d9b
	exx			;4d9d   ; cambia de registros
	ld (hl),a			;4d9e
audio_otro:		; El canal siguiente
	inc de			;4d9f
	inc hl			;4da0
	inc ix		;4da1
	dec b			;4da3
	jp z,audio_tambores		;4da4   ; audio_tambores: Suelta los tambores que vuelven a sonar y los pulsa
	exx			;4da7   ; cambia de registros
	inc d			;4da8
	inc e			;4da9
	ld a,e			;4daa
	cp 003h		;4dab   ; los operadores van de tres en tres, con huecos
	jp nz,audio_hueco		;4dad   ; audio_hueco: El hueco
	ld e,008h		;4db0
	jp audio_canal		;4db2   ; audio_canal: Un canal del MSX-AUDIO
audio_hueco:		; El hueco
	jp c,audio_canal		;4db5   ; audio_canal: Un canal del MSX-AUDIO
	cp 00bh		;4db8
	jp nz,audio_canal		;4dba   ; audio_canal: Un canal del MSX-AUDIO
	ld e,010h		;4dbd
	jp audio_canal		;4dbf   ; audio_canal: Un canal del MSX-AUDIO
audio_tambores:		; Suelta los tambores que vuelven a sonar y los pulsa
	pop bc			;4dc2   ; registro 0xBD: los tambores
	ld a,0bdh		;4dc3
	out (0c0h),a		;4dc5   ; registro del MSX-AUDIO
	ld a,(07d40h)		;4dc7
	ld c,a			;4dca
	or 0c0h		;4dcb
	out (0c1h),a		;4dcd   ; su valor
	ld a,(07d3fh)		;4dcf
	cp c			;4dd2
	jp z,audio_vol_tambores		;4dd3   ; audio_vol_tambores: Sus volumenes
	or 0c0h		;4dd6
	call espera_corta		;4dd8   ; espera_corta: Solo la llamada y el `ret`
	nop			;4ddb   ; tiempo
	out (0c1h),a		;4ddc   ; su valor
	and 03fh		;4dde
audio_vol_tambores:		; Sus volumenes
	and a			;4de0
	jp z,psg		;4de1   ; psg: Los once registros del PSG, siempre
	ld bc,00350h		;4de4
	ld de,07d2ah		;4de7
	ld hl,07d53h		;4dea
audio_tambor:		; Un nivel
	ld a,(de)			;4ded
	cp (hl)			;4dee
	jr z,audio_tambor2		;4def   ; audio_tambor2: El siguiente
	ld a,c			;4df1
	add a,003h		;4df2
	out (0c0h),a		;4df4   ; registro del MSX-AUDIO
	ld a,(de)			;4df6
	add a,a			;4df7   ; x2
	add a,a			;4df8   ; x4
	and 03ch		;4df9
	cp 03ch		;4dfb
	jr nz,audio_nivel1		;4dfd   ; audio_nivel1: El del bajo
	add a,003h		;4dff
audio_nivel1:		; El del bajo
	out (0c1h),a		;4e01   ; su valor
	ld a,c			;4e03
	cp 050h		;4e04
	ld a,(de)			;4e06
	jp nz,audio_nivel2		;4e07   ; audio_nivel2: Los otros, en la mitad alta
	add a,a			;4e0a   ; x2
	add a,a			;4e0b   ; x4
	jp audio_nivel3		;4e0c   ; audio_nivel3: A 6 bits
audio_nivel2:		; Los otros, en la mitad alta
	rrca			;4e0f
	rrca			;4e10
audio_nivel3:		; A 6 bits
	and 03ch		;4e11
	cp 03ch		;4e13
	jr nz,audio_manda		;4e15   ; audio_manda: Al chip
	add a,003h		;4e17
audio_manda:		; Al chip
	ex af,af'			;4e19
	ld a,c			;4e1a
	out (0c0h),a		;4e1b   ; registro del MSX-AUDIO
	ex af,af'			;4e1d   ; su valor
	out (0c1h),a		;4e1e   ; su valor
	ld a,(de)			;4e20   ; se apunta
	ld (hl),a			;4e21
audio_tambor2:		; El siguiente
	inc c			;4e22
	inc de			;4e23
	inc hl			;4e24
	djnz audio_tambor		;4e25   ; audio_tambor: Un nivel
	jp psg		;4e27   ; psg: Los once registros del PSG, siempre

; ----------------------------------------------------------------------
; ===== MSX-MUSIC (puertos 0x7C y 0x7D) =====
; ----------------------------------------------------------------------
music:		; El instrumento propio, si ha cambiado
	ld hl,07d56h		;4e2a   ; 0x7D56 instrumento propio
	bit 7,(hl)		;4e2d
	jr z,music_canales		;4e2f   ; music_canales: Seis canales o nueve
	res 7,(hl)		;4e31
	ld a,(hl)			;4e33
	ld l,a			;4e34
	ld h,000h		;4e35
	add hl,hl			;4e37   ; x2
	add hl,hl			;4e38   ; x4
	add hl,hl			;4e39   ; x8
	add hl,bc			;4e3a
	ld bc,00800h		;4e3b   ; registros 0 a 7
music_byte:		; Un byte
	ld a,c			;4e3e
	out (07ch),a		;4e3f   ; registro del MSX-MUSIC
	ld a,(hl)			;4e41   ; el valor
	out (07dh),a		;4e42   ; su valor
	inc c			;4e44
	inc hl			;4e45   ; el siguiente
	push hl			;4e46
	pop hl			;4e47
	bit 0,a		;4e48   ; tiempo
	bit 0,a		;4e4a   ; tiempo
	djnz music_byte		;4e4c   ; music_byte: Un byte
music_canales:		; Seis canales o nueve
	ld hl,07d12h		;4e4e   ; 0x7D12 tonos de FM, byte bajo
	ld de,07d1bh		;4e51   ; 0x7D1B tonos de FM, byte alto
	ld bc,07d24h		;4e54   ; 0x7D24 volumen e instrumento de FM
	exx			;4e57   ; cambia de registros
	ld de,07d41h		;4e58
	ld hl,07d4ah		;4e5b
	ld c,000h		;4e5e
	ld b,006h		;4e60
	bit 6,a		;4e62
	jr z,music_canal		;4e64   ; music_canal: Un canal: registro 0x30, instrumento y volumen
	ld b,009h		;4e66
music_canal:		; Un canal: registro 0x30, instrumento y volumen
	ld a,c			;4e68
	or 030h		;4e69
	exx			;4e6b   ; cambia de registros
	out (07ch),a		;4e6c   ; registro del MSX-MUSIC
	ld a,(de)			;4e6e
	and a			;4e6f
	jr nz,music_nota		;4e70   ; music_nota: Con nota: instrumento, volumen y tono
	ld a,01fh		;4e72   ; sin nota: volumen a cero
	out (07dh),a		;4e74   ; su valor
	ld a,(de)			;4e76
	inc bc			;4e77
	inc de			;4e78
	inc hl			;4e79
	exx			;4e7a   ; cambia de registros
	cp (hl)			;4e7b
	jr z,music_otro		;4e7c   ; music_otro: El canal siguiente
	ld (hl),a			;4e7e
	ld a,c			;4e7f
	or 020h		;4e80   ; registros 0x20: suelta la tecla
	out (07ch),a		;4e82   ; registro del MSX-MUSIC
	ld a,(hl)			;4e84
	out (07dh),a		;4e85   ; su valor
	nop			;4e87   ; tiempo
	nop			;4e88   ; tiempo
	jp music_otro		;4e89   ; music_otro: El canal siguiente
music_salta:		; No ha cambiado el tono alto
	inc de			;4e8c
	inc hl			;4e8d
	exx			;4e8e   ; cambia de registros
music_otro:		; El canal siguiente
	inc de			;4e8f
	inc hl			;4e90
	inc c			;4e91
	djnz music_canal		;4e92   ; music_canal: Un canal: registro 0x30, instrumento y volumen
	jp music_tambores		;4e94   ; music_tambores: Registro 0x0E: los tambores
music_nota:		; Con nota: instrumento, volumen y tono
	ld a,(bc)			;4e97
	out (07dh),a		;4e98   ; su valor
	inc bc			;4e9a
	ld a,(de)			;4e9b
	exx			;4e9c   ; cambia de registros
	cp (hl)			;4e9d
	jp z,music_tono		;4e9e   ; music_tono: Registro 0x10: tono, bajo
	bit 6,a		;4ea1   ; bit 6: hay que volver a pulsar
	ex af,af'			;4ea3
	ld a,c			;4ea4
	set 5,a		;4ea5
	exx			;4ea7   ; cambia de registros
	out (07ch),a		;4ea8   ; registro del MSX-MUSIC
	ex af,af'			;4eaa
	jr z,music_pulsa		;4eab   ; music_pulsa: Registro 0x20
	and 0efh		;4ead
	out (07dh),a		;4eaf   ; su valor
	or 010h		;4eb1
	call espera_chip		;4eb3   ; espera_chip: Una espera entre escrituras al chip
	and 0ffh		;4eb6   ; no hace nada: pierde tiempo
	nop			;4eb8   ; tiempo
music_pulsa:		; Registro 0x20
	out (07dh),a		;4eb9   ; su valor
	and 09fh		;4ebb
	exx			;4ebd   ; cambia de registros
	ld (hl),a			;4ebe
music_tono:		; Registro 0x10: tono, bajo
	ld a,(de)			;4ebf
	exx			;4ec0   ; cambia de registros
	cp (hl)			;4ec1
	jp z,music_salta		;4ec2   ; music_salta: No ha cambiado el tono alto
	exx			;4ec5   ; cambia de registros
	ld a,c			;4ec6
	or 010h		;4ec7
	exx			;4ec9   ; cambia de registros
	out (07ch),a		;4eca   ; registro del MSX-MUSIC
	ld a,(hl)			;4ecc
	out (07dh),a		;4ecd   ; su valor
	inc de			;4ecf
	inc hl			;4ed0
	exx			;4ed1   ; cambia de registros
	ld (de),a			;4ed2
	inc de			;4ed3
	inc hl			;4ed4
	inc c			;4ed5
	dec b			;4ed6
	jp nz,music_canal		;4ed7   ; music_canal: Un canal: registro 0x30, instrumento y volumen
music_tambores:		; Registro 0x0E: los tambores
	ld a,00eh		;4eda
	out (07ch),a		;4edc   ; registro del MSX-MUSIC
	ld a,(07d40h)		;4ede
	out (07dh),a		;4ee1   ; su valor
	ld c,a			;4ee3
	ld a,(07d3fh)		;4ee4
	cp c			;4ee7
	jp z,music_vol_tambores		;4ee8   ; music_vol_tambores: Sus volumenes
	push hl			;4eeb
	pop hl			;4eec
	and 0ffh		;4eed   ; no hace nada: pierde tiempo
	and 0ffh		;4eef   ; no hace nada: pierde tiempo
	out (07dh),a		;4ef1   ; su valor
music_vol_tambores:		; Sus volumenes
	and a			;4ef3
	jr z,psg		;4ef4   ; psg: Los once registros del PSG, siempre
	ld bc,00336h		;4ef6
	ld de,07d2ah		;4ef9
	ld hl,07d53h		;4efc
music_tambor:		; Registros 0x36 a 0x38
	ld a,(de)			;4eff
	cp (hl)			;4f00
	jr z,music_tambor2		;4f01   ; music_tambor2: El siguiente
	ex af,af'			;4f03
	ld a,c			;4f04
	out (07ch),a		;4f05   ; registro del MSX-MUSIC
	ex af,af'			;4f07
	out (07dh),a		;4f08   ; su valor
	ld (hl),a			;4f0a
music_tambor2:		; El siguiente
	inc c			;4f0b
	inc de			;4f0c
	inc hl			;4f0d
	djnz music_tambor		;4f0e   ; music_tambor: Registros 0x36 a 0x38
psg:		; Los once registros del PSG, siempre
	ld hl,07d03h		;4f10   ; 0x7D03 registros del PSG
	sub a			;4f13
psg_registro:		; Uno, con la BIOS
	ld e,(hl)			;4f14
	call 00093h		;4f15   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	inc hl			;4f18
	inc a			;4f19
	cp 00bh		;4f1a
	jp nz,psg_registro		;4f1c   ; psg_registro: Uno, con la BIOS
	ret			;4f1f
espera_larga:		; Una espera algo mas larga; nadie salta aqui
	push hl			;4f20   ; no hace nada: pierde tiempo
	pop hl			;4f21
espera_chip:		; Una espera entre escrituras al chip
	push hl			;4f22
	pop hl			;4f23
espera_corta:		; Solo la llamada y el `ret`
	ret			;4f24

; ----------------------------------------------------------------------
; ===== DESLIZAR EL TONO =====
; ----------------------------------------------------------------------
desliza:		; Pasa de una nota a otra: de semitono en semitono, o por fracciones
	ld a,(ix+020h)		;4f25   ; +0x20 paso del deslizamiento
	cp 040h		;4f28
	jp c,desliza_fraccion		;4f2a   ; desliza_fraccion: Suma o resta una parte del periodo
	and 03fh		;4f2d   ; 0x40 en adelante: semitonos por cuadro
	ld c,a			;4f2f
	ld a,(07d02h)		;4f30   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,a		;4f33   ; nota nueva: de ella parte
	jr z,desliza_semitonos		;4f35   ; desliza_semitonos: La siguiente nota
	ld a,(ix+013h)		;4f37   ; +0x13 la nota
	and a			;4f3a
	jr z,desliza_parte		;4f3b   ; desliza_parte: La nota de partida
	add a,(ix+004h)		;4f3d   ; +0x04 cuanto se transporta
desliza_parte:		; La nota de partida
	ld (ix+01bh),a		;4f40   ; +0x1B cuanto se acerca el tono
	ret			;4f43
desliza_semitonos:		; La siguiente nota
	ld a,(ix+01bh)		;4f44   ; +0x1B cuanto se acerca el tono
	and a			;4f47
	ret z			;4f48
	exx			;4f49   ; al otro juego de registros: los avisos
	bit 6,e		;4f4a   ; ¿desliza hacia arriba?
	exx			;4f4c
	jr nz,desliza_arriba		;4f4d   ; hacia arriba o hacia abajo
	sub c			;4f4f
	jr desliza_mira		;4f50   ; desliza_mira: ¿Se sale de la tabla?
desliza_arriba:		; Hacia arriba
	add a,c			;4f52
desliza_mira:		; ¿Se sale de la tabla?
	jr z,desliza_calla		;4f53   ; desliza_calla: Callada
	ld b,(ix+009h)		;4f55   ; +0x09 instrumento de FM
	rlc b		;4f58
	jr z,desliza_psg		;4f5a   ; desliza_psg: PSG: 120
	ld hl,05a18h		;4f5c   ; FM: 96 notas
	cp 061h		;4f5f
	jr desliza_tono		;4f61   ; desliza_tono: Su periodo
desliza_psg:		; PSG: 120
	ld hl,05ad8h		;4f63
	cp 079h		;4f66
desliza_tono:		; Su periodo
	jr nc,desliza_fin		;4f68   ; desliza_fin: Fuera de la tabla
	ld (ix+01bh),a		;4f6a   ; +0x1B cuanto se acerca el tono
	add a,a			;4f6d   ; x2
	ld e,a			;4f6e
	ld d,000h		;4f6f
	add hl,de			;4f71
	ld e,(hl)			;4f72
	inc hl			;4f73
	ld d,(hl)			;4f74
	ld (ix+016h),e		;4f75   ; +0x16 periodo, byte bajo
	ld (ix+017h),d		;4f78   ; +0x17 periodo, byte alto
	ret			;4f7b
desliza_fin:		; Fuera de la tabla
	sub a			;4f7c
desliza_calla:		; Callada
	ld (ix+01bh),a		;4f7d   ; +0x1B cuanto se acerca el tono
	ld (ix+016h),a		;4f80   ; +0x16 periodo, byte bajo
	ld (ix+017h),a		;4f83   ; +0x17 periodo, byte alto
	ret			;4f86
desliza_fraccion:		; Suma o resta una parte del periodo
	ld l,(ix+016h)		;4f87   ; +0x16 periodo, byte bajo
	ld h,(ix+017h)		;4f8a   ; +0x17 periodo, byte alto
	ld b,h			;4f8d
	ld c,l			;4f8e
desliza_divide:		; Dividido por dos tantas veces
	srl b		;4f8f
	rr c		;4f91
	dec a			;4f93
	jp nz,desliza_divide		;4f94   ; desliza_divide: Dividido por dos tantas veces
	exx			;4f97   ; al otro juego de registros: los avisos
	bit 6,e		;4f98   ; ¿desliza hacia arriba?
	exx			;4f9a
	jr nz,desliza_resta		;4f9b   ; desliza_resta: Mas agudo en el PSG
	add hl,bc			;4f9d
	ld a,h			;4f9e
	cp 010h		;4f9f
	jr c,desliza_guarda		;4fa1   ; desliza_guarda: Lo apunta
	jp desliza_tope		;4fa3   ; desliza_tope: Sin pasar de cero
desliza_resta:		; Mas agudo en el PSG
	and a			;4fa6
	sbc hl,bc		;4fa7
	jr nc,desliza_guarda		;4fa9   ; desliza_guarda: Lo apunta
desliza_tope:		; Sin pasar de cero
	ld hl,00000h		;4fab
desliza_guarda:		; Lo apunta
	ld (ix+016h),l		;4fae   ; +0x16 periodo, byte bajo
	ld (ix+017h),h		;4fb1   ; +0x17 periodo, byte alto
	ret			;4fb4

; ----------------------------------------------------------------------
; ===== LEER LA PARTITURA =====
; ----------------------------------------------------------------------
lee:		; La orden siguiente
	ld e,(ix+007h)		;4fb5   ; +0x07 la partitura, byte bajo
	ld d,(ix+008h)		;4fb8   ; +0x08 la partitura, byte alto
	jp lee_byte		;4fbb   ; lee_byte: Menos de 0x80, nota; de 0x80 a 0xBF, orden; de 0xC0 a 0xDF, tambor; de 0xE0 en adelante, sigue la misma nota

; ----------------------------------------------------------------------
; DATOS lee_vuelta: Un `inc de`: a el vuelven las ordenes, porque es la
;   direccion que se deja en la pila
;   0x4fbe..0x4fbf  (1 bytes)
DATA_lee_vuelta:
	defb 013h	; 4fbe

; ======================================================================
; CODIGO 0x4fbf..0x4fdc  (29 bytes)
; ======================================================================


lee_byte:		; Menos de 0x80, nota; de 0x80 a 0xBF, orden; de 0xC0 a 0xDF, tambor; de 0xE0 en adelante, sigue la misma nota
	ld a,(de)			;4fbf
	and a			;4fc0
	jp p,nota		;4fc1   ; nota: Una nota: su periodo y lo que dura
	cp 0c0h		;4fc4
	jp nc,nota_tambor		;4fc6   ; nota_tambor: 0xC0 a 0xDF: un tambor
	inc de			;4fc9
	ld hl,04fbeh		;4fca   ; la orden vuelve a 4FBE
	push hl			;4fcd
	ld hl,04fdch		;4fce
	ld b,000h		;4fd1
	add a,a			;4fd3   ; x2
	ld c,a			;4fd4
	add hl,bc			;4fd5
	ld a,(hl)			;4fd6
	inc hl			;4fd7
	ld h,(hl)			;4fd8
	ld l,a			;4fd9
	ld a,(de)			;4fda   ; el parametro
	jp (hl)			;4fdb

; ----------------------------------------------------------------------
; DATOS ordenes: Las 41 ordenes de las partituras, de la 0x80 a la 0xA8
;   0x4fdc..0x502e  (82 bytes)
DATA_ordenes:
	defw 05032h,05039h,05056h,05060h,05068h,05153h,05050h,050bfh	; 4fdc
	defw 05064h,0507ch,050a9h,050c3h,05037h,0508ch,05095h,05099h	; 4fec
	defw 050a5h,050d3h,051f7h,050ech,05111h,0512dh,0515dh,051dah	; 4ffc
	defw 0516bh,05161h,0516bh,0516bh,050d9h,0516fh,05136h,05173h	; 500c
	defw 051e1h,0513fh,05149h,0523bh,05246h,0524ah,05255h,0525eh	; 501c
	defw 05266h	; 502c  -> L_5266

; ----------------------------------------------------------------------
; DATOS ordenes_resto: Dos mas, que apuntan a la tabla de duraciones: ninguna
;   partitura las usa
;   0x502e..0x5032  (4 bytes)
DATA_ordenes_resto:
	defw 05ce4h,05ce4h	; 502e  -> DATA_duraciones DATA_duraciones

; ======================================================================
; CODIGO 0x5032..0x5722  (1776 bytes)
; ======================================================================


o_salta:		; 0x80: sigue en otra direccion
	ld l,a			;5032
	inc de			;5033   ; al parametro
	ld a,(de)			;5034
	ld h,a			;5035
	ex de,hl			;5036
o_nada:		; 0x8C: no hace nada mas que saltarse a si misma
	dec de			;5037
	ret			;5038
o_repite:		; 0x81: repite; 0x11, con la cuenta de fuera, y lo demas con la de dentro
	inc de			;5039
	cp 011h		;503a
	jr z,o_repite2		;503c   ; o_repite2: La cuenta de fuera
	dec (ix+010h)		;503e   ; +0x10 repeticion de dentro
	ld a,(de)			;5041
	jp nz,o_salta		;5042   ; o_salta: 0x80: sigue en otra direccion
	inc de			;5045
	ret			;5046
o_repite2:		; La cuenta de fuera
	dec (ix+011h)		;5047   ; +0x11 repeticion de fuera
	ld a,(de)			;504a
	jp nz,o_salta		;504b   ; o_salta: 0x80: sigue en otra direccion
	inc de			;504e
	ret			;504f
o_acaba_y:		; 0x86: acaba y deja su numero en 7D00
	ld a,(ix+014h)		;5050   ; +0x14 que sonido es
	ld (07d00h),a		;5053   ; 0x7D00 aviso del sonido, para el BASIC
o_acaba:		; 0x82: la voz se para
	ld (ix+000h),000h		;5056   ; +0x00 que suena
o_deja:		; Sale sin tocar mas esta voz
	pop hl			;505a
	pop hl			;505b
	exx			;505c   ; cambia de registros
	jp voz_siguiente		;505d   ; voz_siguiente: La ficha siguiente, 0x26 bytes mas alla
o_vibrato:		; 0x83: vibrato
	ld (ix+003h),a		;5060   ; +0x03 temblor
	ret			;5063
o_envolvente:		; 0x88: envolvente
	ld (ix+002h),a		;5064   ; +0x02 envolvente
	ret			;5067
o_portamento:		; 0x84: la nota no salta al tono, se acerca de A en A
	and a			;5068
	jr z,o_portamento_no		;5069   ; o_portamento_no: Con 0, ya no
	ld (ix+020h),a		;506b   ; el paso
	set 0,(ix+00ch)		;506e
	ld (ix+013h),000h		;5072   ; +0x13 la nota
	ret			;5076
o_portamento_no:		; Con 0, ya no
	res 0,(ix+00ch)		;5077
	ret			;507b
o_transporta:		; 0x89: sube o baja tantos semitonos
	cp 080h		;507c
	jr z,o_sin_transporte		;507e   ; o_sin_transporte: 0x80: ninguno
	add a,(ix+004h)		;5080   ; +0x04 cuanto se transporta
	ld (ix+004h),a		;5083   ; +0x04 cuanto se transporta
	ret			;5086
o_sin_transporte:		; 0x80: ninguno
	ld (ix+004h),000h		;5087   ; +0x04 cuanto se transporta
	ret			;508b
o_escribe:		; 0x8D: un valor en cualquier byte de la ficha
	ld c,a			;508c
	push ix		;508d
	pop hl			;508f
	add hl,bc			;5090
	inc de			;5091   ; al parametro
	ld a,(de)			;5092
	ld (hl),a			;5093
	ret			;5094
o_ruido_paso:		; 0x8E: cuanto cambia el ruido por cuadro
	ld (ix+01ch),a		;5095   ; +0x1C tono de llegada, byte bajo
	ret			;5098
o_ruido:		; 0x8F: suma al periodo del ruido; con 0, a cero
	and a			;5099
	jr z,o_ruido_pon		;509a   ; o_ruido_pon: De 0 a 31
	add a,(ix+01dh)		;509c   ; +0x1D tono de llegada, byte alto, o el ruido
	and 01fh		;509f
o_ruido_pon:		; De 0 a 31
	ld (ix+01dh),a		;50a1   ; +0x1D tono de llegada, byte alto, o el ruido
	ret			;50a4
o_que_suena:		; 0x90: tono, ruido y como
	ld (ix+000h),a		;50a5   ; +0x00 que suena
	ret			;50a8
o_volumen:		; 0x8A: sube o baja el volumen
	ld c,(ix+001h)		;50a9   ; +0x01 volumen
	and a			;50ac
	jp p,o_volumen_mas		;50ad   ; o_volumen_mas: Hasta 15
	add a,c			;50b0
	jr c,o_volumen_pon		;50b1   ; o_volumen_pon: 0x87: el volumen tal cual
	ld (ix+001h),000h		;50b3   ; +0x01 volumen
	ret			;50b7
o_volumen_mas:		; Hasta 15
	add a,c			;50b8
	cp 010h		;50b9
	jr c,o_volumen_pon		;50bb   ; o_volumen_pon: 0x87: el volumen tal cual
	ld a,00fh		;50bd
o_volumen_pon:		; 0x87: el volumen tal cual
	ld (ix+001h),a		;50bf   ; +0x01 volumen
	ret			;50c2
o_toca:		; 0x8B: toca otro sonido; si le quita esta voz, lo deja
	ld b,(ix+014h)		;50c3   ; +0x14 que sonido es
	push bc			;50c6
	call pide		;50c7   ; pide: Toca el sonido A sin tocar los registros de quien llama
	pop bc			;50ca
	ld a,b			;50cb
	cp (ix+014h)		;50cc   ; +0x14 que sonido es
	ret z			;50cf
	jp o_deja		;50d0   ; o_deja: Sale sin tocar mas esta voz
o_avisa:		; 0x91: pone bits en 7D00
	ld hl,07d00h		;50d3   ; 0x7D00 aviso del sonido, para el BASIC
	or (hl)			;50d6
	ld (hl),a			;50d7
	ret			;50d8
o_transporta_tabla:		; 0x9C: transporta segun las vueltas que queden
	sub (ix+010h)		;50d9   ; +0x10 repeticion de dentro
	ld c,a			;50dc
	inc de			;50dd   ; al parametro
	ld a,(de)			;50de
	ld l,a			;50df
	inc de			;50e0   ; al parametro
	ld a,(de)			;50e1
	ld h,a			;50e2
	add hl,bc			;50e3
	ld a,(hl)			;50e4
	add a,(ix+004h)		;50e5   ; +0x04 cuanto se transporta
	ld (ix+004h),a		;50e8   ; +0x04 cuanto se transporta
	ret			;50eb
o_baja_volumen:		; 0x93: va bajando el volumen hasta un valor
	ld c,(ix+00bh)		;50ec   ; +0x0B avisos de la voz
	res 1,c		;50ef   ; ya no: repetida, no suena
	res 4,c		;50f1   ; bit 7 del dato: en vez de bajar, sube
	and a			;50f3
	jp p,o_baja_volumen_50F9		;50f4
	set 4,c		;50f7
o_baja_volumen_50F9:
	and 00fh		;50f9
	ld (ix+01ah),a		;50fb   ; +0x1A hasta que volumen
	inc de			;50fe   ; al parametro
	ld a,(de)			;50ff
	ld (ix+018h),a		;5100   ; +0x18 lo deprisa que cambia el volumen
	ld (ix+019h),b		;5103   ; +0x19 cuenta del volumen
	set 5,c		;5106
	and a			;5108
	jr nz,o_baja_marca		;5109   ; o_baja_marca: Con paso 0, ya no
	res 5,c		;510b
o_baja_marca:		; Con paso 0, ya no
	ld (ix+00bh),c		;510d   ; +0x0B avisos de la voz
	ret			;5110
o_desliza:		; 0x94: desliza el tono
	ld b,(ix+00bh)		;5111   ; +0x0B avisos de la voz
	res 6,b		;5114
	and a			;5116
	jp p,o_desliza_paso		;5117   ; o_desliza_paso: El paso; con 0, no desliza
	set 6,b		;511a
o_desliza_paso:		; El paso; con 0, no desliza
	set 7,b		;511c
	and 07fh		;511e
	jr z,o_desliza_no		;5120   ; o_desliza_no: Ya no
	ld (ix+020h),a		;5122   ; +0x20 paso del deslizamiento
o_desliza_guarda:		; Lo apunta
	ld (ix+00bh),b		;5125   ; +0x0B avisos de la voz
	ret			;5128
o_desliza_no:		; Ya no
	res 7,b		;5129
	jr o_desliza_guarda		;512b   ; o_desliza_guarda: Lo apunta
o_si_baja:		; 0x95: salta mientras el volumen no haya llegado
	bit 1,(ix+00bh)		;512d
	jp z,o_salta		;5131   ; o_salta: 0x80: sigue en otra direccion
	inc de			;5134
	ret			;5135
o_si_nuevo:		; 0x9E: salta si el sonido no se habia pedido ya
	bit 2,(ix+00ch)		;5136
	jp nz,o_salta		;513a   ; o_salta: 0x80: sigue en otra direccion
	inc de			;513d
	ret			;513e
o_si_fm:		; 0xA1: salta si hay FM
	ld a,(07d58h)		;513f   ; 0x7D58 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;5142
	ld a,(de)			;5143
	jp m,o_salta		;5144   ; o_salta: 0x80: sigue en otra direccion
	inc de			;5147
	ret			;5148
o_si_psg:		; 0xA2: salta si no hay FM
	ld a,(07d58h)		;5149   ; 0x7D58 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;514c
	ld a,(de)			;514d
	jp p,o_salta		;514e   ; o_salta: 0x80: sigue en otra direccion
	inc de			;5151
	ret			;5152
o_si_audio:		; 0x85: salta si no es MSX-AUDIO
	ld a,(07d58h)		;5153   ; 0x7D58 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 5,a		;5156   ; MSX-AUDIO
	jp nz,o_salta		;5158   ; o_salta: 0x80: sigue en otra direccion
	inc de			;515b
	ret			;515c
o_velocidad:		; 0x96: la velocidad
	ld (ix+005h),a		;515d   ; +0x05 lo deprisa que va
	ret			;5160
o_ligada:		; 0x99: une o separa las notas
	ld a,(ix+000h)		;5161   ; +0x00 que suena
	xor 010h		;5164
	ld (ix+000h),a		;5166   ; +0x00 que suena
	dec de			;5169
	ret			;516a
o_canal:		; 0x98, 0x9A y 0x9B: el canal del chip
	ld (ix+006h),a		;516b   ; +0x06 su voz
	ret			;516e
o_corte:		; 0x9D: cuando se corta la nota
	ld (ix+015h),a		;516f   ; +0x15 cuando se corta
	ret			;5172
o_funde:		; 0x9F: fundido de varias voces a la vez
	ld hl,07d02h		;5173   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	cp 0ffh		;5176   ; 0xFF lo quita
	jr nz,o_funde_pon		;5178   ; o_funde_pon: Volumen de llegada, sentido y rapidez
funde_quita:		; Todas las voces a su volumen, sin fundido
	res 5,(hl)		;517a   ; ya no: hay fundido
	ld a,00fh		;517c
	ld (07d11h),a		;517e   ; 0x7D11 volumen general
	ld bc,00026h		;5181
	ld hl,07d66h		;5184   ; 0x7D66 los avisos de la primera voz
	ld a,009h		;5187   ; nueve octavos
funde_quita_5189:
	res 3,(hl)		;5189
	add hl,bc			;518b
	dec a			;518c
	jr nz,funde_quita_5189		;518d
	ret			;518f
o_funde_pon:		; Volumen de llegada, sentido y rapidez
	ld c,a			;5190
	inc de			;5191   ; al parametro
	ld a,(de)			;5192
	ld b,a			;5193
	and 00fh		;5194
	ld (07d10h),a		;5196   ; 0x7D10 volumen general al que va
	res 4,(hl)		;5199
	set 5,(hl)		;519b
	bit 7,b		;519d
	jr z,o_funde_pon_51A3		;519f
	set 4,(hl)		;51a1
o_funde_pon_51A3:
	sub a			;51a3
	ld (07d0fh),a		;51a4   ; 0x7D0F cuenta del volumen general
	inc de			;51a7   ; al parametro
	ld a,(de)			;51a8
	ld (07d0eh),a		;51a9   ; 0x7D0E cada cuantos cuadros baja el volumen general
	inc de			;51ac   ; al parametro
	ld a,(de)			;51ad
	and a			;51ae
	jp m,o_funde_pon_51B5		;51af
	ld (07d11h),a		;51b2   ; y desde que volumen, si no es negativo
o_funde_pon_51B5:
	push de			;51b5
	ld a,c			;51b6
	and 00fh		;51b7   ; cuantas voces (mitad baja) y desde cual (mitad alta)
	ld b,a			;51b9
	ld a,c			;51ba
	rrca			;51bb
	rrca			;51bc
	rrca			;51bd
	and 01eh		;51be
	ld e,a			;51c0
	ld d,000h		;51c1
	ld hl,059feh		;51c3
	add hl,de			;51c6
	ld e,(hl)			;51c7
	inc hl			;51c8
	ld d,(hl)			;51c9
	ld hl,0000bh		;51ca
	add hl,de			;51cd
	ld de,00026h		;51ce   ; 0x26 bytes por ficha
o_funde_pon_51D1:
	set 3,(hl)		;51d1   ; cada una, marcada
	add hl,de			;51d3
	dec b			;51d4
	jp p,o_funde_pon_51D1		;51d5
	pop de			;51d8
	ret			;51d9
o_desafina:		; 0x97: desafina
	add a,(ix+021h)		;51da   ; +0x21 desafina
	ld (ix+021h),a		;51dd   ; +0x21 desafina
	ret			;51e0
o_doble:		; 0xA0: la voz suena tambien en otro canal, con su volumen e instrumento
	and a			;51e1
	jr nz,o_doble_pon		;51e2   ; o_doble_pon: Donde estan sus cuatro bytes
	res 0,(ix+00bh)		;51e4
	ret			;51e8
o_doble_pon:		; Donde estan sus cuatro bytes
	set 0,(ix+00bh)		;51e9   ; la otra voz, la que dobla a esta
	ld (ix+022h),e		;51ed
	ld (ix+023h),d		;51f0
	inc de			;51f3
	inc de			;51f4
	inc de			;51f5
	ret			;51f6
o_modo_tambores:		; 0x92: con MSX-MUSIC, pasa de tambores a nueve canales, o vuelve con 6
	ld hl,07d58h		;51f7   ; 0x7D58 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 7,(hl)		;51fa   ; hay FM
	ret p			;51fc   ; sin FM no hay nada que hacer
	cp 006h		;51fd
	jr z,o_modo_seis		;51ff   ; o_modo_seis: De vuelta a seis canales y tambores
	bit 6,(hl)		;5201   ; sin tambores
	ret nz			;5203
	set 6,(hl)		;5204   ; sin tambores
	ld c,016h		;5206
	ld a,0ffh		;5208
	ld (07d33h),a		;520a   ; los tres instrumentos de esos canales, por mandar
	ld (07d34h),a		;520d   ; 0x7D34 tambores de antes
	ld (07d35h),a		;5210   ; 0x7D35 lo ultimo mandado a los chips
	bit 5,(hl)		;5213   ; MSX-AUDIO
	jr z,o_modo_tambores_5219		;5215
	ld c,0a6h		;5217
o_modo_tambores_5219:
	push de			;5219
	ld de,07d47h		;521a
	ld hl,07d50h		;521d
	ld b,003h		;5220
	call prepara_vol_5822		;5222   ; sus tres teclas sueltas
	pop de			;5225
	sub a			;5226
	ld (07d3fh),a		;5227
	ret			;522a
o_modo_seis:		; De vuelta a seis canales y tambores
	bit 6,(hl)		;522b
	ret z			;522d
	res 6,(hl)		;522e
	push de			;5230
	call prepara_57AA		;5231   ; otra vez los tonos de los tambores
	pop de			;5234
	ld a,020h		;5235
	ld (07d3fh),a		;5237
	ret			;523a
o_instrumento:		; 0xA3: el instrumento de FM
	ld hl,07d58h		;523b   ; 0x7D58 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 7,(hl)		;523e   ; hay FM
	jr z,o_instrumento_fin		;5240   ; o_instrumento_fin: Sin FM no se toca
	ld (ix+009h),a		;5242   ; +0x09 instrumento de FM
o_instrumento_fin:		; Sin FM no se toca
	ret			;5245
o_tambor:		; 0xA4: el tambor
	ld (ix+00ah),a		;5246   ; +0x0A octava o tambor
	ret			;5249
o_solo_fm:		; 0xA5: con FM, se salta la orden siguiente
	ld a,(07d58h)		;524a   ; 0x7D58 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;524d
	jp p,o_no_salta		;524e   ; o_no_salta: Ninguno
o_salta_una:		; Un byte mas
	inc de			;5251
	ret			;5252
o_no_salta:		; Ninguno
	dec de			;5253
	ret			;5254
o_solo_psg:		; 0xA6: sin FM, se salta la siguiente
	ld a,(07d58h)		;5255   ; 0x7D58 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;5258
	jp p,o_salta_una		;5259   ; o_salta_una: Un byte mas
	jr o_no_salta		;525c   ; o_no_salta: Ninguno
o_si_canal:		; 0xA7: salta si la voz esta en ese canal
	cp (ix+006h)		;525e   ; +0x06 su voz
	jr z,o_si_canal_5265		;5261   ; si es su voz
	inc de			;5263
	inc de			;5264
o_si_canal_5265:
	ret			;5265
L_5266:
	inc de			;5266   ; si no, mira otra
	cp (ix+006h)		;5267   ; +0x06 su voz
	ld a,(de)			;526a
	jp z,o_salta		;526b   ; o_salta: 0x80: sigue en otra direccion
	inc de			;526e
o_si_canal_526F:
	ret			;526f

; ----------------------------------------------------------------------
; ===== NOTAS =====
; ----------------------------------------------------------------------
nota_misma:		; 0xE0 en adelante: la misma nota, otra vez
	ld a,(ix+013h)		;5270   ; +0x13 la nota
	jp nota_pon		;5273   ; nota_pon: La apunta
nota_tambor:		; 0xC0 a 0xDF: un tambor
	cp 0e0h		;5276
	jp nc,nota_misma		;5278   ; nota_misma: 0xE0 en adelante: la misma nota, otra vez
	sub 0c0h		;527b   ; cuatro bytes cada uno
	jr c,nota_misma		;527d   ; nota_misma: 0xE0 en adelante: la misma nota, otra vez
	add a,a			;527f   ; x2
	add a,a			;5280   ; x4
	ld c,a			;5281
	ld b,000h		;5282
	ld a,(ix+009h)		;5284   ; +0x09 instrumento de FM
	and a			;5287
	jr z,tambor_psg		;5288   ; tambor_psg: En el PSG: envolvente, deslizado y ruido
	ld hl,05cc4h		;528a   ; con FM
	jp tambor_psg_5293		;528d
tambor_psg:		; En el PSG: envolvente, deslizado y ruido
	ld hl,05ca4h		;5290
tambor_psg_5293:
	add hl,bc			;5293
	ld a,(hl)			;5294
	ld (ix+002h),a		;5295   ; +0x02 envolvente
tambor_ruido:		; Su periodo de ruido y que suena
	inc hl			;5298
	ld a,(hl)			;5299
	ld c,a			;529a
	inc hl			;529b
	ld a,(hl)			;529c
	ld b,a			;529d
	and 01fh		;529e
	ld (ix+01dh),a		;52a0   ; +0x1D tono de llegada, byte alto, o el ruido
	ld (ix+00ah),a		;52a3   ; +0x0A octava o tambor
	ld a,b			;52a6
	and 060h		;52a7
	rlca			;52a9
	rlca			;52aa
	rlca			;52ab
	ld b,a			;52ac
	ld a,(ix+000h)		;52ad   ; +0x00 que suena
	and 0fch		;52b0
	or b			;52b2
	ld (ix+000h),a		;52b3   ; +0x00 que suena
	bit 7,(hl)		;52b6   ; ¿desliza?
	jr nz,tambor_ruido_52C1		;52b8
	res 7,(ix+00bh)		;52ba
	jp tambor_vibra		;52be   ; tambor_vibra: Su vibrato
tambor_ruido_52C1:
	ld a,c			;52c1
tambor_desliza:		; Con deslizado
	call o_desliza		;52c2   ; o_desliza: 0x94: desliza el tono
	ld c,000h		;52c5
tambor_vibra:		; Su vibrato
	ld (ix+003h),c		;52c7   ; +0x03 temblor
	inc hl			;52ca
	ld a,(hl)			;52cb
nota:		; Una nota: su periodo y lo que dura
	inc de			;52cc
nota_pon:		; La apunta
	ex af,af'			;52cd
	ld a,(ix+013h)		;52ce   ; +0x13 la nota
	and a			;52d1
	ex af,af'			;52d2
	ld (ix+013h),a		;52d3   ; +0x13 la nota
	call periodo		;52d6   ; periodo: El periodo de la nota A, con su transporte y su desafinado
	ld a,(ix+013h)		;52d9   ; +0x13 la nota
	and a			;52dc
	jr z,nota_pon_52F4		;52dd
	bit 0,(ix+00ch)		;52df
	jr z,nota_pon_52F4		;52e3
	ld (ix+01dh),b		;52e5   ; +0x1D tono de llegada, byte alto, o el ruido
	ld (ix+01ch),c		;52e8   ; +0x1C tono de llegada, byte bajo
	ex af,af'			;52eb
	jp z,nota_pon_52F3		;52ec
	ex af,af'			;52ef
	jp nota_pon_52FA		;52f0
nota_pon_52F3:
	ex af,af'			;52f3
nota_pon_52F4:
	ld (ix+017h),b		;52f4   ; +0x17 periodo, byte alto
	ld (ix+016h),c		;52f7   ; +0x16 periodo, byte bajo
nota_pon_52FA:
	ld a,(de)			;52fa
	cp 0e0h		;52fb   ; 0xE0: la duracion va en el byte siguiente
	jp nc,nota_larga		;52fd   ; nota_larga: Otra duracion
	ld a,(ix+012h)		;5300   ; si no la trae, la de costumbre
	jp nota_empieza		;5303   ; nota_empieza: La cuenta a cero, y la envolvente y el vibrato tambien si no esta ligada
nota_larga:		; Otra duracion
	sub 0e0h		;5306
	jp nz,nota_tabla		;5308   ; nota_tabla: 0xE1 en adelante: una de las de la tabla
	inc de			;530b   ; al parametro
	ld a,(de)			;530c
	jp nota_dura		;530d   ; nota_dura: La lee
nota_tabla:		; 0xE1 en adelante: una de las de la tabla
	ld hl,05ce3h		;5310
	ld c,a			;5313
	ld b,000h		;5314
	add hl,bc			;5316
	ld a,(hl)			;5317
nota_dura:		; La lee
	inc de			;5318
nota_empieza:		; La cuenta a cero, y la envolvente y el vibrato tambien si no esta ligada
	ld (ix+00eh),a		;5319   ; +0x0E cuadros de la nota
	ld (ix+012h),a		;531c   ; +0x12 la duracion de antes
	ld hl,07d02h		;531f   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	sub a			;5322
	ld (ix+00dh),a		;5323   ; +0x0D cuadros que lleva la nota
	ld (ix+01fh),a		;5326   ; +0x1F por donde va el temblor
	ex af,af'			;5329
	jr z,nota_nueva		;532a   ; nota_nueva: Desde el principio
	bit 4,(ix+000h)		;532c
	jr nz,nota_guarda		;5330   ; nota_guarda: Por donde sigue la partitura
nota_nueva:		; Desde el principio
	ld (ix+01eh),000h		;5332   ; +0x1E por donde va la envolvente
	set 2,(ix+00bh)		;5336
	set 6,(hl)		;533a
nota_guarda:		; Por donde sigue la partitura
	res 1,(ix+00ch)		;533c
	set 7,(hl)		;5340
	ld (ix+008h),d		;5342   ; +0x08 la partitura, byte alto
	ld (ix+007h),e		;5345   ; +0x07 la partitura, byte bajo
	exx			;5348   ; cambia de registros
	ld d,(ix+000h)		;5349   ; +0x00 que suena
	ld e,(ix+00bh)		;534c   ; +0x0B avisos de la voz
	ld c,(ix+00ch)		;534f   ; +0x0C mas avisos
	exx			;5352   ; cambia de registros
	ret			;5353
periodo:		; El periodo de la nota A, con su transporte y su desafinado
	ld bc,00000h		;5354
	and a			;5357
	ret z			;5358
	bit 3,(ix+000h)		;5359   ; bit 3: la nota es el periodo del ruido
	jr nz,periodo_ruido		;535d   ; periodo_ruido: La nota, al ruido
	add a,(ix+004h)		;535f   ; +0x04 cuanto se transporta
	add a,a			;5362   ; x2
	ld c,a			;5363
	ld a,(ix+009h)		;5364   ; +0x09 instrumento de FM
	and a			;5367
	jr z,periodo_psg		;5368   ; periodo_psg: PSG
	ld hl,05a18h		;536a   ; FM: numero F y octava
	jp periodo_lee		;536d   ; periodo_lee: De la tabla
periodo_psg:		; PSG
	ld hl,05ad8h		;5370
periodo_lee:		; De la tabla
	add hl,bc			;5373
	ld c,(hl)			;5374
	inc hl			;5375
	ld b,(hl)			;5376
	ld a,(ix+021h)		;5377   ; +0x21 desafina
	and a			;537a
	ret z			;537b
	ld h,000h		;537c
	jp p,periodo_desafina		;537e   ; periodo_desafina: El desafinado, con signo
	dec h			;5381
periodo_desafina:		; El desafinado, con signo
	ld l,a			;5382
	add hl,bc			;5383
	ld c,l			;5384
	ld b,h			;5385
	ret			;5386
periodo_ruido:		; La nota, al ruido
	ld c,a			;5387
	add a,(ix+004h)		;5388   ; +0x04 cuanto se transporta
	dec a			;538b
	ld (ix+01dh),a		;538c   ; +0x1D tono de llegada, byte alto, o el ruido
	ret			;538f

; ----------------------------------------------------------------------
; ===== ENVOLVENTE Y VIBRATO =====
; ----------------------------------------------------------------------
envolvente:		; El volumen de este cuadro
	ld hl,05d4bh		;5390
	ld c,a			;5393
	ld b,000h		;5394
	add hl,bc			;5396
	ld e,(hl)			;5397
	inc hl			;5398
	ld d,(hl)			;5399
	ex de,hl			;539a
	ld c,(ix+01eh)		;539b   ; +0x1E por donde va la envolvente
	add hl,bc			;539e
	ld a,(hl)			;539f
	and a			;53a0
	jp p,env_paso		;53a1   ; env_paso: Un paso mas
	cp 080h		;53a4   ; 0x80: se queda en el ultimo
	jr nz,env_orden		;53a6   ; env_orden: 0x81 a 0x84: ordenes
	dec hl			;53a8
	ld a,(hl)			;53a9
	jp env_suma		;53aa   ; env_suma: Mas el volumen de la voz, sin pasar de cero
env_orden:		; 0x81 a 0x84: ordenes
	call orden_curva		;53ad   ; orden_curva: Ordenes de las envolventes y los vibratos
env_paso:		; Un paso mas
	inc c			;53b0
	ld (ix+01eh),c		;53b1   ; +0x1E por donde va la envolvente
env_suma:		; Mas el volumen de la voz, sin pasar de cero
	add a,(ix+001h)		;53b4   ; +0x01 volumen
	sub 00fh		;53b7
	jp nc,env_guarda		;53b9   ; env_guarda: El volumen de la voz
	sub a			;53bc
env_guarda:		; El volumen de la voz
	ld (07d5ah),a		;53bd   ; 0x7D5A volumen de esta voz
	ret			;53c0
orden_curva:		; Ordenes de las envolventes y los vibratos
	cp 081h		;53c1
	jp nz,curva_vuelve		;53c3   ; curva_vuelve: 0x82: al principio
curva_salta:		; 0x81: al punto que diga el byte siguiente
	inc hl			;53c6   ; a donde
	ld a,c			;53c7
	ld c,(hl)			;53c8
	sbc hl,bc		;53c9
	sub c			;53cb   ; el paso nuevo
	ld c,a			;53cc
	dec hl			;53cd
	ld a,(hl)			;53ce
	ret			;53cf
curva_vuelve:		; 0x82: al principio
	cp 082h		;53d0
	jp nz,curva_espera		;53d2   ; curva_espera: 0x83: se queda hasta que se suelte la nota
	sbc hl,bc		;53d5
	ld a,(hl)			;53d7
	ld c,000h		;53d8
	ret			;53da
curva_espera:		; 0x83: se queda hasta que se suelte la nota
	cp 083h		;53db
	jp nz,curva_repite		;53dd   ; curva_repite: 0x84: salta mientras no se suelte
	exx			;53e0   ; al otro juego de registros: los avisos
	bit 2,e		;53e1   ; ¿nota soltada?
	exx			;53e3
	jr z,curva_suelta		;53e4   ; curva_suelta: Ya soltada: sigue
	dec hl			;53e6
	ld a,(hl)			;53e7
	dec c			;53e8
	ret			;53e9
curva_suelta:		; Ya soltada: sigue
	inc c			;53ea
	inc hl			;53eb
	ld a,(hl)			;53ec
	ret			;53ed
curva_repite:		; 0x84: salta mientras no se suelte
	exx			;53ee   ; al otro juego de registros: los avisos
	bit 2,e		;53ef   ; ¿nota soltada?
	exx			;53f1
	jr nz,curva_salta		;53f2   ; curva_salta: 0x81: al punto que diga el byte siguiente
	inc c			;53f4
	inc c			;53f5
	inc hl			;53f6
	inc hl			;53f7
	ld a,(hl)			;53f8
	ret			;53f9
vibrato:		; Lo que se suma al periodo este cuadro
	ld hl,05d26h		;53fa
	ld c,a			;53fd
	ld b,000h		;53fe
	add hl,bc			;5400
	ld e,(hl)			;5401
	inc hl			;5402
	ld d,(hl)			;5403
	ex de,hl			;5404
	ld c,(ix+01fh)		;5405   ; +0x1F por donde va el temblor
	add hl,bc			;5408
	ld a,(hl)			;5409
	and a			;540a
	jp p,vib_paso		;540b   ; vib_paso: Un paso mas
	cp 085h		;540e
	jp nc,vib_paso		;5410   ; vib_paso: Un paso mas
	call orden_curva		;5413   ; orden_curva: Ordenes de las envolventes y los vibratos
vib_paso:		; Un paso mas
	inc c			;5416
	ld (ix+01fh),c		;5417   ; +0x1F por donde va el temblor
	ld e,(ix+003h)		;541a   ; +0x03 temblor
	bit 7,e		;541d   ; ¿desliza?
	jp z,vib_suma		;541f   ; bit 7: al reves
	cpl			;5422
	inc a			;5423
vib_suma:		; Se resta del periodo
	and a			;5424
	ret z			;5425
	ld b,000h		;5426
	ld c,a			;5428
	jp p,vib_pon		;5429   ; vib_pon: Lo apunta
	dec b			;542c
vib_pon:		; Lo apunta
	ld l,(ix+016h)		;542d   ; +0x16 periodo, byte bajo
	ld h,(ix+017h)		;5430   ; +0x17 periodo, byte alto
	ld a,h			;5433
	or l			;5434
	ret z			;5435
	ld a,h			;5436   ; temblor: el tono que pide
	sbc hl,bc		;5437
	bit 6,e		;5439
	jp z,vib_pon_544F		;543b
	cp h			;543e
	jr z,vib_pon_544F		;543f
	bit 7,b		;5441
	jr z,vib_pon_544A		;5443
	ld (ix+016h),0ffh		;5445   ; el que sale, al tope
	ret			;5449
vib_pon_544A:
	ld (ix+016h),000h		;544a   ; +0x16 periodo, byte bajo
	ret			;544e
vib_pon_544F:
	ld (ix+016h),l		;544f   ; +0x16 periodo, byte bajo
	ld (ix+017h),h		;5452   ; +0x17 periodo, byte alto
	ret			;5455
portamento:		; Acerca el periodo que suena (+0x16) al de la nota (+0x1C)
	ld h,(ix+017h)		;5456   ; +0x17 periodo, byte alto
	ld l,(ix+016h)		;5459   ; +0x16 periodo, byte bajo
	ld a,l			;545c   ; ¿HL = 0?
	or h			;545d
	ret z			;545e   ; callada: no hay desde donde
	ld b,(ix+01dh)		;545f   ; +0x1D tono de llegada, byte alto, o el ruido
	ld c,(ix+01ch)		;5462   ; +0x1C tono de llegada, byte bajo
	ld a,(ix+009h)		;5465   ; +0x09 instrumento de FM
	and a			;5468
	jp nz,portamento_fm		;5469   ; en FM se compara la octava aparte
	push hl			;546c
	sbc hl,bc		;546d
	pop hl			;546f
	ret z			;5470   ; ya esta
	jr c,portamento_mas		;5471   ; portamento_mas: PSG, hacia arriba
	ld a,l			;5473
	sub (ix+020h)		;5474   ; +0x20 paso del deslizamiento
	ld l,a			;5477
	jr nc,portamento_menos		;5478   ; portamento_menos: Sin pasarse
	dec h			;547a
	jp portamento_menos		;547b   ; portamento_menos: Sin pasarse
portamento_mas:		; PSG, hacia arriba
	ld a,l			;547e
	add a,(ix+020h)		;547f   ; +0x20 paso del deslizamiento
	ld l,a			;5482
	jr nc,portamento_mas_5486		;5483
	inc h			;5485
portamento_mas_5486:
	push hl			;5486
	and a			;5487
	sbc hl,bc		;5488
	pop hl			;548a
	jr z,portamento_guarda		;548b   ; portamento_guarda: Lo apunta
	jr c,portamento_guarda		;548d   ; portamento_guarda: Lo apunta
portamento_llega:		; Ya: justo en la nota
	ld (ix+017h),b		;548f   ; +0x17 periodo, byte alto
	ld (ix+016h),c		;5492   ; +0x16 periodo, byte bajo
	ret			;5495
portamento_menos:		; Sin pasarse
	push hl			;5496
	and a			;5497
	sbc hl,bc		;5498
	pop hl			;549a
	jr c,portamento_llega		;549b   ; portamento_llega: Ya: justo en la nota
portamento_guarda:		; Lo apunta
	ld (ix+017h),h		;549d   ; +0x17 periodo, byte alto
	ld (ix+016h),l		;54a0   ; +0x16 periodo, byte bajo
portamento_guarda_54A3:
	ret			;54a3
portamento_fm:		; FM: con la misma octava se compara el numero F
	ld a,h			;54a4
	cp b			;54a5
	jr nz,portamento_octava		;54a6   ; portamento_octava: De otra octava: suma o resta y, al pasar de 256, cambia de octava
	ld a,l			;54a8
	cp c			;54a9
	jr z,portamento_guarda_54A3		;54aa
	jr c,portamento_fm_54BA		;54ac
	sub (ix+020h)		;54ae   ; +0x20 paso del deslizamiento
	jr c,portamento_fm_54B6		;54b1
portamento_fm_54B3:
	cp c			;54b3
	jr nc,portamento_fm_54C2		;54b4
portamento_fm_54B6:
	ld (ix+016h),c		;54b6   ; +0x16 periodo, byte bajo
	ret			;54b9
portamento_fm_54BA:
	add a,(ix+020h)		;54ba   ; +0x20 paso del deslizamiento
	jr c,portamento_fm_54B6		;54bd
portamento_fm_54BF:
	cp c			;54bf
	jr nc,portamento_fm_54B6		;54c0
portamento_fm_54C2:
	ld (ix+016h),a		;54c2   ; +0x16 periodo, byte bajo
	ret			;54c5
portamento_octava:		; De otra octava: suma o resta y, al pasar de 256, cambia de octava
	ld a,l			;54c6
	jr c,portamento_octava_54E0		;54c7
	sub (ix+020h)		;54c9   ; +0x20 paso del deslizamiento
	jr z,portamento_octava_54D0		;54cc
	jr nc,portamento_fm_54C2		;54ce
portamento_octava_54D0:
	sub 001h		;54d0
	ld l,a			;54d2
	dec h			;54d3
	dec h			;54d4
	ld (ix+017h),h		;54d5   ; +0x17 periodo, byte alto
	ld a,h			;54d8
	cp b			;54d9
	jr nz,portamento_octava_54F1		;54da
	ld a,l			;54dc
	jp portamento_fm_54B3		;54dd
portamento_octava_54E0:
	add a,(ix+020h)		;54e0   ; +0x20 paso del deslizamiento
	jr nc,portamento_fm_54C2		;54e3
	inc a			;54e5
	ld l,a			;54e6
	inc h			;54e7
	inc h			;54e8
	ld (ix+017h),h		;54e9   ; +0x17 periodo, byte alto
	ld a,h			;54ec
	cp b			;54ed
	ld a,l			;54ee
	jr z,portamento_fm_54BF		;54ef
portamento_octava_54F1:
	ld (ix+016h),l		;54f1   ; +0x16 periodo, byte bajo
	ret			;54f4
ruido_cambia:		; El ruido cambia por cuadro
	ld a,(ix+01ch)		;54f5   ; +0x1C tono de llegada, byte bajo
	and a			;54f8
	ret z			;54f9
	jp m,ruido_tono		;54fa   ; ruido_tono: Negativo: sale del propio tono
	add a,(ix+01dh)		;54fd   ; +0x1D tono de llegada, byte alto, o el ruido
	ld (ix+01dh),a		;5500   ; +0x1D tono de llegada, byte alto, o el ruido
	ret			;5503
ruido_tono:		; Negativo: sale del propio tono
	ld a,(ix+016h)		;5504   ; +0x16 periodo, byte bajo
	rrca			;5507
	rrca			;5508
	and 01fh		;5509
	ld (ix+01dh),a		;550b   ; +0x1D tono de llegada, byte alto, o el ruido
	ret			;550e

; ----------------------------------------------------------------------
; ===== PREPARAR LO QUE VA A LOS CHIPS =====
; ----------------------------------------------------------------------
calla_chips:		; Mezclador cerrado y volumenes a cero
	ld a,0b8h		;550f
	ld (07d0ah),a		;5511   ; 0x7D0A PSG, R7: mezclador
	sub a			;5514
	ld (07d0bh),a		;5515   ; 0x7D0B PSG, volumen de A
	ld (07d0ch),a		;5518
	ld (07d0dh),a		;551b
	ld a,(07d58h)		;551e   ; 0x7D58 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;5521
	ret p			;5522   ; sin FM, ya esta
	and 040h		;5523
	xor 040h		;5525
	srl a		;5527
	ld (07d3fh),a		;5529
	ld (07d40h),a		;552c
	sub a			;552f   ; los nueve canales de FM
	ld (07d1bh),a		;5530   ; 0x7D1B tonos de FM, byte alto
	ld (07d1ch),a		;5533
	ld (07d1dh),a		;5536
	ld (07d1eh),a		;5539
	ld (07d1fh),a		;553c
	ld (07d20h),a		;553f
	ld (07d21h),a		;5542
	ld (07d22h),a		;5545
	ld (07d23h),a		;5548
	dec a			;554b
	ld (07d2ah),a		;554c
	ld (07d2bh),a		;554f
	ld (07d2ch),a		;5552
	ret			;5555
voz_chip:		; El tono y el volumen de la voz, al canal que le toca
	exx			;5556   ; al otro juego de registros: los avisos
	ld a,d			;5557
	exx			;5558
	ld b,a			;5559
	bit 5,a		;555a   ; bit 5: calla los demas
	call nz,calla_chips		;555c   ; calla_chips: Mezclador cerrado y volumenes a cero
	exx			;555f   ; cambia de registros
	ld a,e			;5560
	bit 1,c		;5561   ; ¿repetida, no suena?
	exx			;5563   ; cambia de registros
	ret nz			;5564   ; repetida: no suena, pero sigue
	bit 3,a		;5565   ; ¿esta en el fundido?
	jr z,voz_chip_5579		;5567
	ld de,(07d11h)		;5569   ; 0x7D11 volumen general
	ld a,(07d5ah)		;556d   ; 0x7D5A volumen de esta voz
	add a,e			;5570   ; su volumen, menos lo que haya bajado el fundido
	sub 00fh		;5571
	jr nc,voz_chip_5576		;5573
	sub a			;5575
voz_chip_5576:
	ld (07d5ah),a		;5576   ; 0x7D5A volumen de esta voz
voz_chip_5579:
	ld e,(ix+016h)		;5579   ; +0x16 periodo, byte bajo
	ld d,(ix+017h)		;557c   ; +0x17 periodo, byte alto
	ld c,(ix+006h)		;557f   ; +0x06 su voz
	exx			;5582   ; al otro juego de registros: los avisos
	bit 0,e		;5583   ; ¿suena tambien en otro canal?
	exx			;5585
	jp z,canal		;5586   ; canal: Un canal: FM si tiene instrumento, PSG si no
	ld a,(ix+013h)		;5589   ; +0x13 la nota
	and a			;558c
	ret z			;558d   ; callada
	push bc			;558e
	ld h,(ix+009h)		;558f   ; +0x09 instrumento de FM
	ld a,(07d5ah)		;5592   ; 0x7D5A volumen de esta voz
	ld l,a			;5595
	push hl			;5596
	ld l,(ix+022h)		;5597
	ld h,(ix+023h)		;559a
	push hl			;559d
	ld a,(hl)			;559e
	and a			;559f   ; volumen propio o el de la voz
	jp p,doble_primera		;55a0   ; doble_primera: La primera
	exx			;55a3   ; al otro juego de registros: los avisos
	bit 3,e		;55a4   ; y la segunda voz, igual
	exx			;55a6
	ld a,(ix+001h)		;55a7   ; +0x01 volumen
	jp z,voz_chip_55B7		;55aa
	ld hl,(07d11h)		;55ad   ; 0x7D11 volumen general
	add a,l			;55b0
	sub 00fh		;55b1
	jp nc,voz_chip_55B7		;55b3
	sub a			;55b6
voz_chip_55B7:
	ld (07d5ah),a		;55b7   ; 0x7D5A volumen de esta voz
doble_primera:		; La primera
	push de			;55ba
	call canal		;55bb   ; canal: Un canal: FM si tiene instrumento, PSG si no
	pop de			;55be
	pop hl			;55bf
	pop bc			;55c0
	ld a,(hl)			;55c1
	add a,c			;55c2
	and 07fh		;55c3
	sub 00fh		;55c5
	jr nc,doble_segunda		;55c7   ; su volumen
	sub a			;55c9
doble_segunda:		; El segundo canal, con su instrumento, octava y desafinado
	ld (07d5ah),a		;55ca   ; 0x7D5A volumen de esta voz
	inc hl			;55cd
	ld a,(hl)			;55ce
	ld (ix+009h),a		;55cf   ; +0x09 instrumento de FM
	inc hl			;55d2
	ld c,(hl)			;55d3
	inc hl			;55d4
	and a			;55d5
	ld a,(hl)			;55d6
	jp nz,doble_fm		;55d7   ; en el PSG, la octava divide
	and 0f0h		;55da
	jr z,doble_desafina		;55dc   ; doble_desafina: El desafinado, con signo
	jp m,doble_aguda		;55de   ; doble_aguda: Una octava mas grave
doble_grave:		; Una octava mas aguda
	srl d		;55e1
	rr e		;55e3
	sub 010h		;55e5
	jr nz,doble_grave		;55e7   ; doble_grave: Una octava mas aguda
	jp doble_desafina		;55e9   ; doble_desafina: El desafinado, con signo
doble_aguda:		; Una octava mas grave
	sla e		;55ec
	rl d		;55ee
	add a,010h		;55f0
	jr nz,doble_aguda		;55f2   ; doble_aguda: Una octava mas grave
	jp doble_desafina		;55f4   ; doble_desafina: El desafinado, con signo
doble_fm:		; En FM se suma a la octava
	and 0f0h		;55f7
	rrca			;55f9   ; de 16 en 16
	rrca			;55fa
	rrca			;55fb
	add a,d			;55fc
	and 00fh		;55fd   ; la octava
	ld d,a			;55ff
doble_desafina:		; El desafinado, con signo
	ld a,b			;5600
	ld b,000h		;5601
	bit 7,c		;5603
	jr z,doble_toca		;5605   ; doble_toca: La segunda
	dec b			;5607
doble_toca:		; La segunda
	ex de,hl			;5608
	add hl,bc			;5609
	ex de,hl			;560a
	pop bc			;560b
	push af			;560c
	ld a,(hl)			;560d
	and 00fh		;560e
	ld c,a			;5610
	call canal		;5611   ; canal: Un canal: FM si tiene instrumento, PSG si no
	pop af			;5614
	ld (ix+009h),a		;5615   ; +0x09 instrumento de FM
	ret			;5618
canal:		; Un canal: FM si tiene instrumento, PSG si no
	ld a,(ix+009h)		;5619   ; +0x09 instrumento de FM
	and a			;561c
	jp z,canal_psg		;561d   ; canal_psg: Un canal del PSG
	bit 0,b		;5620
	jp z,tambores		;5622   ; tambores: El tambor de la voz, si suena ruido
	ld hl,07d12h		;5625   ; 0x7D12 tonos de FM, byte bajo
	ld b,000h		;5628
	add hl,bc			;562a
	ld c,009h		;562b
	ld a,d			;562d   ; sin periodo: apagado
	or e			;562e
	jr nz,canal_fm		;562f   ; canal_fm: Tono, tecla, instrumento y volumen
	add hl,bc			;5631
	ld (hl),000h		;5632
	add hl,bc			;5634
	ld (hl),01fh		;5635
	jp tambores		;5637   ; tambores: El tambor de la voz, si suena ruido
canal_fm:		; Tono, tecla, instrumento y volumen
	ld (hl),e			;563a
	add hl,bc			;563b
	ld a,(ix+00ah)		;563c   ; +0x0A octava o tambor
	and 020h		;563f   ; sostenida
	or d			;5641
	or 080h		;5642
	exx			;5644   ; al otro juego de registros: los avisos
	bit 2,e		;5645   ; ¿nota soltada?
	exx			;5647
	jr z,canal_tecla		;5648   ; canal_tecla: La tecla
	set 4,a		;564a
canal_tecla:		; La tecla
	ld (hl),a			;564c
	ld a,(07d02h)		;564d   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,a		;5650   ; nota nueva
	jr z,canal_instrumento		;5652   ; canal_instrumento: El instrumento
	bit 6,a		;5654   ; nota nueva: hay que volver a pulsar
	jr z,canal_instrumento		;5656   ; canal_instrumento: El instrumento
	set 6,(hl)		;5658
canal_instrumento:		; El instrumento
	add hl,bc			;565a
	ld a,(07d58h)		;565b   ; 0x7D58 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 5,a		;565e   ; MSX-AUDIO
	jp z,canal_music		;5660   ; en MSX-AUDIO, su numero
	push hl			;5663
	add hl,bc			;5664
	ld a,(ix+009h)		;5665   ; +0x09 instrumento de FM
	ld (hl),a			;5668
	pop hl			;5669
	ld c,b			;566a
	jp canal_volumen		;566b   ; canal_volumen: El volumen va al reves
canal_music:		; En MSX-MUSIC, los 15 de la ROM del chip o el propio
	ld a,(ix+009h)		;566e   ; +0x09 instrumento de FM
	ld b,a			;5671
	cp 010h		;5672
	jr c,canal_propio		;5674   ; canal_propio: De 16 en adelante, el propio
	sub a			;5676
canal_propio:		; De 16 en adelante, el propio
	rlca			;5677
	rlca			;5678
	rlca			;5679
	rlca			;567a
	ld c,a			;567b
	jr nz,canal_volumen		;567c   ; canal_volumen: El volumen va al reves
	ld a,(07d56h)		;567e   ; 0x7D56 instrumento propio
	cp b			;5681   ; ¿es otro?
	jr z,canal_volumen		;5682   ; canal_volumen: El volumen va al reves
	ld a,b			;5684
	set 7,a		;5685
	ld (07d56h),a		;5687   ; 0x7D56 instrumento propio
canal_volumen:		; El volumen va al reves
	ld a,(07d5ah)		;568a   ; 0x7D5A volumen de esta voz
	xor 00fh		;568d
	or c			;568f
	ld (hl),a			;5690

; ----------------------------------------------------------------------
; ===== TAMBORES DE FM =====
; ----------------------------------------------------------------------
tambores:		; El tambor de la voz, si suena ruido
	exx			;5691   ; al otro juego de registros: los avisos
	bit 1,d		;5692   ; ¿suena ruido?
	exx			;5694
	ret z			;5695
	ld a,(ix+00ah)		;5696   ; +0x0A octava o tambor
	and 007h		;5699
	cp 005h		;569b   ; cinco tambores; de 5 en adelante, el ruido del PSG
	ld b,000h		;569d
	jr c,tambor_fm		;569f   ; tambor_fm: Uno de los cinco
	sub 005h		;56a1
	ld c,a			;56a3
	ld a,e			;56a4   ; ¿DE = 0?
	or d			;56a5
	jr nz,tambor_ruido_psg		;56a6   ; tambor_ruido_psg: Al ruido del PSG
	ld (07d5ah),a		;56a8   ; 0x7D5A volumen de esta voz
	jp psg_sin_ruido		;56ab   ; psg_sin_ruido: Cierra el ruido de su canal
tambor_ruido_psg:		; Al ruido del PSG
	ld de,00000h		;56ae
	jp psg_con_ruido		;56b1   ; psg_con_ruido: Abre el ruido
tambor_fm:		; Uno de los cinco
	ld c,a			;56b4
	ld hl,05722h		;56b5
	add hl,bc			;56b8
	ld a,e			;56b9   ; ¿DE = 0?
	or d			;56ba
	jr nz,tambor_pulsa		;56bb   ; tambor_pulsa: Suena
	call tambor_quita		;56bd   ; tambor_quita: Lo suelta
	ld e,00fh		;56c0
	jp tambor_donde		;56c2   ; tambor_donde: El registro y la mitad que le toca
tambor_quita:		; Lo suelta
	ld a,(hl)			;56c5   ; el bit de ese tambor, a cero
	xor 0ffh		;56c6
	ld b,a			;56c8
	ld a,(07d3fh)		;56c9
	and b			;56cc
	ld (07d3fh),a		;56cd
	ld (07d40h),a		;56d0
	ret			;56d3
tambor_pulsa:		; Suena
	exx			;56d4   ; al otro juego de registros: los avisos
	bit 2,e		;56d5   ; ¿nota soltada?
	exx			;56d7
	jr nz,tambor_nuevo		;56d8   ; tambor_nuevo: Y si es nota nueva, se vuelve a pulsar
	call tambor_quita		;56da   ; tambor_quita: Lo suelta
	jp tambor_volumen		;56dd   ; tambor_volumen: Su volumen, al reves
tambor_nuevo:		; Y si es nota nueva, se vuelve a pulsar
	ld a,(07d3fh)		;56e0
	or (hl)			;56e3
	ld (07d3fh),a		;56e4
	ld a,(07d02h)		;56e7   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,a		;56ea   ; nota nueva
	jr nz,tambor_volumen		;56ec   ; tambor_volumen: Su volumen, al reves
	ld a,(07d40h)		;56ee
	or (hl)			;56f1
	ld (07d40h),a		;56f2
tambor_volumen:		; Su volumen, al reves
	ld a,(07d5ah)		;56f5   ; 0x7D5A volumen de esta voz
	xor 00fh		;56f8
	ld e,a			;56fa
tambor_donde:		; El registro y la mitad que le toca
	ld hl,07d2ah		;56fb
	ld a,c			;56fe
	cp 003h		;56ff
	jr c,tambor_donde2		;5701   ; tambor_donde2: Los otros
	inc hl			;5703
tambor_donde2:		; Los otros
	cp 001h		;5704
	jr c,tambor_mitad		;5706   ; tambor_mitad: Mitad alta o baja
	inc hl			;5708
	inc a			;5709
tambor_mitad:		; Mitad alta o baja
	and 001h		;570a
	jr nz,tambor_alta		;570c   ; tambor_alta: La mitad alta
	ld a,(hl)			;570e
	and 0f0h		;570f
	or e			;5711
	ld (hl),a			;5712
	ret			;5713
tambor_alta:		; La mitad alta
	ld a,(hl)			;5714
	and 00fh		;5715   ; la mitad baja se queda
	rlc e		;5717   ; a la mitad alta
	rlc e		;5719
	rlc e		;571b
	rlc e		;571d
	or e			;571f
	ld (hl),a			;5720   ; las dos mitades
	ret			;5721

; ----------------------------------------------------------------------
; DATOS tambores_bits: El bit de cada tambor en el registro 0x0E
;   0x5722..0x5727  (5 bytes)
DATA_tambores_bits:
	defb 010h,008h,001h,002h,004h	; 5722

; ======================================================================
; CODIGO 0x5727..0x5794  (109 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PSG =====
; ----------------------------------------------------------------------
canal_psg:		; Un canal del PSG
	ld a,e			;5727   ; ¿DE = 0?
	or d			;5728
	jr nz,canal_psg_5736		;5729
	exx			;572b   ; al otro juego de registros: los avisos
	bit 2,d		;572c   ; ¿sin tocar el volumen?
	exx			;572e
	ret nz			;572f
	ld (07d5ah),a		;5730   ; 0x7D5A volumen de esta voz
	jp psg_tono		;5733   ; psg_tono: Con tono
canal_psg_5736:
	ld a,(07d5ah)		;5736   ; 0x7D5A volumen de esta voz
	and a			;5739
	jr nz,psg_tono		;573a   ; psg_tono: Con tono
	exx			;573c   ; al otro juego de registros: los avisos
	bit 2,d		;573d   ; ¿sin tocar el volumen?
	exx			;573f
	ret nz			;5740
psg_tono:		; Con tono
	bit 0,b		;5741
	jr nz,psg_ruido		;5743   ; psg_ruido: Con ruido
	ld de,00000h		;5745
psg_ruido:		; Con ruido
	bit 1,b		;5748
	ld b,000h		;574a
	jr nz,psg_con_ruido		;574c   ; psg_con_ruido: Abre el ruido
psg_sin_ruido:		; Cierra el ruido de su canal
	ld hl,05797h		;574e
	add hl,bc			;5751
	ld a,(07d0ah)		;5752   ; 0x7D0A PSG, R7: mezclador
	or (hl)			;5755
	jp psg_pon		;5756   ; psg_pon: Mezclador, volumen y periodo del canal
psg_con_ruido:		; Abre el ruido
	ld a,(ix+01dh)		;5759   ; +0x1D tono de llegada, byte alto, o el ruido
	ld (07d09h),a		;575c   ; 0x7D09 PSG, R6: ruido
	ld hl,05794h		;575f
	add hl,bc			;5762
	ld a,(07d0ah)		;5763   ; 0x7D0A PSG, R7: mezclador
	and (hl)			;5766
psg_pon:		; Mezclador, volumen y periodo del canal
	push af			;5767
	ld hl,07d0bh		;5768   ; 0x7D0B PSG, volumen de A
	add hl,bc			;576b
	ld a,(hl)			;576c
	and a			;576d
	ld a,(07d5ah)		;576e   ; 0x7D5A volumen de esta voz
	jr z,psg_periodo		;5771   ; psg_periodo: El periodo
	exx			;5773   ; ¿se guarda el volumen que tuviera?
	bit 3,d		;5774   ; ¿la nota es el ruido?
	exx			;5776
	jr z,psg_periodo		;5777   ; psg_periodo: El periodo
	exx			;5779   ; al otro juego de registros: los avisos
	bit 2,d		;577a   ; ¿sin tocar el volumen?
	exx			;577c
	jr z,psg_periodo		;577d   ; psg_periodo: El periodo
	ld (hl),a			;577f
	pop af			;5780
	ld (07d0ah),a		;5781   ; 0x7D0A PSG, R7: mezclador
	ret			;5784
psg_periodo:		; El periodo
	ld (hl),a			;5785
	ld hl,07d03h		;5786   ; 0x7D03 registros del PSG
	sla c		;5789   ; x2
	add hl,bc			;578b
	ld (hl),e			;578c
	inc hl			;578d
	ld (hl),d			;578e
	pop af			;578f
	ld (07d0ah),a		;5790   ; 0x7D0A PSG, R7: mezclador
	ret			;5793

; ----------------------------------------------------------------------
; DATOS psg_bits: Los bits del mezclador: tres para abrir y tres para cerrar
;   0x5794..0x579a  (6 bytes)
DATA_psg_bits:
	defb 0f7h,0efh,0dfh,008h,010h,020h	; 5794

; ======================================================================
; CODIGO 0x579a..0x59fe  (612 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PREPARAR LOS CHIPS =====
; ----------------------------------------------------------------------
prepara:		; Apunta que chip hay y lo deja en su sitio
	ld (07d58h),a		;579a   ; 0x7D58 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;579d
	jp z,prepara_fin		;579e   ; prepara_fin: Sin instrumento propio ni nota nueva
	ld b,009h		;57a1
	bit 6,a		;57a3   ; sin tambores no hace falta su tono
	call z,prepara_57AA		;57a5
	jr prepara_vol_580C		;57a8
prepara_57AA:
	ld hl,05bdch		;57aa   ; los tonos de los tambores
	ld bc,0067ch		;57ad
	bit 5,a		;57b0
	jr z,prepara_tono		;57b2   ; prepara_tono: Registro y valor
	ld de,0000ch		;57b4   ; los del MSX-AUDIO, 12 bytes mas alla
	add hl,de			;57b7
	ld c,0c0h		;57b8
prepara_tono:		; Registro y valor
	ld a,(hl)			;57ba
	inc hl			;57bb
	out (c),a		;57bc
	inc c			;57be
	ld a,(hl)			;57bf
	out (c),a		;57c0
	inc hl			;57c2
	dec c			;57c3
	call espera_chip		;57c4   ; espera_chip: Una espera entre escrituras al chip
	djnz prepara_tono		;57c7   ; prepara_tono: Registro y valor
	ld a,c			;57c9
	cp 07ch		;57ca
	jr z,prepara_music		;57cc   ; prepara_music: Los volumenes de los tambores del MSX-MUSIC, a cero
prepara_op:		; Los operadores de los tambores del MSX-AUDIO
	ld c,030h		;57ce
prepara_reg:		; Un registro
	ld a,b			;57d0
	or c			;57d1
	out (0c0h),a		;57d2   ; registro del MSX-AUDIO
	ld a,(hl)			;57d4
	out (0c1h),a		;57d5   ; su valor
	inc hl			;57d7
	and 000h		;57d8
	and 000h		;57da
	ld a,c			;57dc
	add a,020h		;57dd
	ld c,a			;57df
	cp 0b0h		;57e0
	jr nz,prepara_reg		;57e2   ; prepara_reg: Un registro
	inc b			;57e4
	ld a,b			;57e5
	cp 006h		;57e6
	jr nz,prepara_op		;57e8   ; prepara_op: Los operadores de los tambores del MSX-AUDIO
	ld hl,0ffffh		;57ea
	ld (07d53h),hl		;57ed
	ld (07d54h),hl		;57f0
	ret			;57f3
prepara_music:		; Los volumenes de los tambores del MSX-MUSIC, a cero
	ld bc,00336h		;57f4
	ld hl,07d53h		;57f7
prepara_vol:		; Uno
	ld a,c			;57fa
	out (07ch),a		;57fb   ; registro del MSX-MUSIC
	ld a,0ffh		;57fd
	out (07dh),a		;57ff   ; su valor
	ld (hl),a			;5801
	inc c			;5802
	inc hl			;5803
	call espera_chip		;5804   ; espera_chip: Una espera entre escrituras al chip
	djnz prepara_vol		;5807   ; prepara_vol: Uno
	ld b,006h		;5809
	ret			;580b
prepara_vol_580C:
	call prepara_vol_5811		;580c
	jr prepara_copia_5840		;580f
prepara_vol_5811:
	ld a,(07d58h)		;5811   ; 0x7D58 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 5,a		;5814   ; MSX-AUDIO
	ld c,0a0h		;5816
	jr nz,prepara_vol_581C		;5818
	ld c,010h		;581a
prepara_vol_581C:
	ld de,07d41h		;581c
	ld hl,07d4ah		;581f
prepara_vol_5822:
	ld a,c			;5822
	cp 019h		;5823
	jp c,prepara_vol_582F		;5825
	out (0c0h),a		;5828   ; registro del MSX-AUDIO
	sub a			;582a
	out (0c1h),a		;582b   ; su valor
	jr prepara_copia		;582d   ; prepara_copia: Y su copia
prepara_vol_582F:
	out (07ch),a		;582f   ; registro del MSX-MUSIC
	sub a			;5831
	out (07dh),a		;5832   ; su valor
prepara_copia:		; Y su copia
	ld (de),a			;5834
	ld (hl),0ffh		;5835
	inc de			;5837
	inc hl			;5838
	inc c			;5839
	call espera_corta		;583a   ; espera_corta: Solo la llamada y el `ret`
	djnz prepara_vol_5822		;583d
	ret			;583f
prepara_copia_5840:
	ld a,(07d58h)		;5840   ; 0x7D58 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 5,a		;5843   ; MSX-AUDIO
	jr z,prepara_fin		;5845   ; prepara_fin: Sin instrumento propio ni nota nueva
	ld hl,07d2dh		;5847
	ld de,07d2eh		;584a
	ld bc,00011h		;584d
	ld (hl),0ffh		;5850
	ldir		;5852
	ld a,001h		;5854   ; registro 1 del MSX-AUDIO
	out (0c0h),a		;5856   ; registro del MSX-AUDIO
	sub a			;5858
	out (0c1h),a		;5859   ; su valor
prepara_fin:		; Sin instrumento propio ni nota nueva
	sub a			;585b
	ld (07d56h),a		;585c   ; 0x7D56 instrumento propio
	sub a			;585f
	ld (07d02h),a		;5860   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	dec a			;5863
	ld (07d0ch),a		;5864

; ----------------------------------------------------------------------
; ===== PARAR, PAUSAR Y TOCAR =====
; ----------------------------------------------------------------------
calla_todo:		; Las diez voces paradas y los chips callados
	push ix		;5867
	ld ix,07d5bh		;5869   ; la primera voz
	ld de,00026h		;586d
	ld b,00ah		;5870   ; las diez
	sub a			;5872
calla_voz:		; Una voz
	ld (ix+000h),a		;5873   ; +0x00 que suena
	add ix,de		;5876
	djnz calla_voz		;5878   ; calla_voz: Una voz
	pop ix		;587a
	ld a,(07d02h)		;587c   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	res 5,a		;587f   ; ya no: hay fundido
	ld (07d02h),a		;5881   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ld a,00fh		;5884
	ld (07d11h),a		;5886   ; 0x7D11 volumen general
calla_voz_5889:
	di			;5889
	call calla_chips		;588a   ; calla_chips: Mezclador cerrado y volumenes a cero
	push ix		;588d
	push iy		;588f
	call a_los_chips		;5891   ; a_los_chips: Manda solo lo que ha cambiado
	pop iy		;5894
	pop ix		;5896
	ld a,(07d58h)		;5898   ; 0x7D58 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	ret			;589b
pide:		; Toca el sonido A sin tocar los registros de quien llama
	push bc			;589c
	push de			;589d
	push hl			;589e   ; lo guarda todo
	push ix		;589f
	di			;58a1   ; sin interrupciones mientras reparte
	call pon_sonido		;58a2   ; pon_sonido: Reparte las voces del sonido A
	ei			;58a5
	pop ix		;58a6
	pop hl			;58a8
	pop de			;58a9
	pop bc			;58aa
	ret			;58ab

; ----------------------------------------------------------------------
; ===== FUNDIDO =====
; ----------------------------------------------------------------------
funde:		; Fundido de B voces desde la 0, con rapidez A, hasta C; con el bit 7, hacia arriba
	di			;58ac
	push de			;58ad
	push hl			;58ae
	push ix		;58af
	ld (07d0eh),a		;58b1   ; 0x7D0E cada cuantos cuadros baja el volumen general
	sub a			;58b4
	ld (07d0fh),a		;58b5   ; 0x7D0F cuenta del volumen general
	ld ix,07d5bh		;58b8   ; la primera voz
funde_58BC:
	ld e,a			;58bc
	ld a,(ix+000h)		;58bd   ; +0x00 que suena
	and a			;58c0
	ld a,e			;58c1
	jr z,funde_58CB		;58c2
	or (ix+00bh)		;58c4   ; las que suenan
	set 3,(ix+00bh)		;58c7
funde_58CB:
	ld de,00026h		;58cb   ; 0x26 bytes por ficha
	add ix,de		;58ce
	djnz funde_58BC		;58d0
	pop ix		;58d2
	push af			;58d4
	ld hl,07d02h		;58d5   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,c		;58d8
	res 7,c		;58da
	jr nz,funde_arriba		;58dc   ; funde_arriba: Hacia arriba
	res 4,(hl)		;58de   ; ya no: fundido hacia arriba
	ld a,c			;58e0
	ld (07d10h),a		;58e1   ; 0x7D10 volumen general al que va
	ld c,000h		;58e4
	jr funde_pon		;58e6   ; funde_pon: En marcha; si ya habia otro, desde donde iba
funde_arriba:		; Hacia arriba
	set 4,(hl)		;58e8   ; fundido hacia arriba
	ld a,c			;58ea
	ld (07d10h),a		;58eb   ; 0x7D10 volumen general al que va
	ld c,00fh		;58ee
funde_pon:		; En marcha; si ya habia otro, desde donde iba
	pop af			;58f0
	bit 5,(hl)		;58f1   ; hay fundido
	set 5,(hl)		;58f3   ; hay fundido
	jr z,funde_pon_58FB		;58f5
	bit 3,a		;58f7
	jr nz,funde_pon_58FF		;58f9
funde_pon_58FB:
	ld a,c			;58fb
	ld (07d11h),a		;58fc   ; 0x7D11 volumen general
funde_pon_58FF:
	pop hl			;58ff
	pop de			;5900
	ei			;5901
	ret			;5902
sonido_elige:		; 0 pausa, 1 sigue, 2 borra el aviso, y lo demas lo lee
	and a			;5903
	jr nz,sigue_sonido3_5910		;5904
pausa_sonido:		; Pide pausa
	ld a,003h		;5906
pausa_pon:		; La apunta
	ld (07d02h),a		;5908   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ret			;590b
sigue_sonido3:		; Quita la pausa
	ld a,001h		;590c
	jr pausa_pon		;590e   ; pausa_pon: La apunta
sigue_sonido3_5910:
	cp 001h		;5910
	jr z,sigue_sonido3		;5912   ; sigue_sonido3: Quita la pausa
	cp 002h		;5914
	jr nz,sigue_sonido3_591D		;5916
	sub a			;5918
	ld (07d00h),a		;5919   ; 0x7D00 aviso del sonido, para el BASIC
	ret			;591c
sigue_sonido3_591D:
	ld a,(07d00h)		;591d   ; 0x7D00 aviso del sonido, para el BASIC
	ret			;5920

; ----------------------------------------------------------------------
; ===== PONER EN MARCHA UN SONIDO =====
; ----------------------------------------------------------------------
pon_sonido:		; Reparte las voces del sonido A
	ld c,a			;5921
	add a,a			;5922   ; x2
	ld e,a			;5923
	ld d,000h		;5924
	ld hl,05cf4h		;5926   ; la tabla de los sonidos
	add hl,de			;5929
	ld e,(hl)			;592a
	inc hl			;592b
	ld d,(hl)			;592c
	ex de,hl			;592d
	ld a,(hl)			;592e
	inc hl			;592f
	and a			;5930
	jr nz,pon_reparto		;5931   ; si empieza por 0, lo que sigue es codigo
	jp (hl)			;5933
para_sonido3:		; Para la voz de un sonido si aun es suya; nadie salta aqui
	pop hl			;5934
	ld a,(hl)			;5935
	add a,a			;5936   ; x2
	ld e,a			;5937
	ld d,000h		;5938
	inc hl			;593a
	push hl			;593b
	ld hl,059feh		;593c
	add hl,de			;593f
	ld e,(hl)			;5940
	inc hl			;5941
	ld d,(hl)			;5942
	push de			;5943
	pop ix		;5944
	ld a,(ix+011h)		;5946   ; +0x11 repeticion de fuera
	cp 0ffh		;5949
	jr nz,para_sonido3_595D		;594b
	ld a,(ix+014h)		;594d   ; +0x14 que sonido es
	cp c			;5950
	jr nz,para_sonido3_595D		;5951
	ld a,(ix+000h)		;5953   ; +0x00 que suena
	and a			;5956
	jr z,para_sonido3_595D		;5957
	ld (ix+000h),001h		;5959   ; las llama desde la partitura: la direccion sale de la pila
para_sonido3_595D:
	pop hl			;595d
	ld a,(hl)			;595e
	and a			;595f
pon_reparto:		; Cuantas voces; con el bit 7, hay dos versiones
	ld b,a			;5960
	jp p,pon_voz		;5961   ; pon_voz: En que ficha va
	ld a,(07d58h)		;5964   ; sin FM...
	and a			;5967
	jp p,pon_psg		;5968   ; pon_psg: La direccion de la version del PSG
	inc hl			;596b
	jp pon_cuantas		;596c   ; pon_cuantas: Con el bit 7 sigue siendo FM: 11 bytes por voz
pon_psg:		; La direccion de la version del PSG
	ld a,(hl)			;596f   ; ...se va a la del PSG
	inc hl			;5970
	ld h,(hl)			;5971
	ld l,a			;5972
	ld b,(hl)			;5973
pon_cuantas:		; Con el bit 7 sigue siendo FM: 11 bytes por voz
	inc hl			;5974
	ld a,b			;5975
	and 07fh		;5976
	jp nz,pon_voz		;5978   ; pon_voz: En que ficha va
	jp (hl)			;597b   ; cero voces: codigo
pon_voz:		; En que ficha va
	ld a,(hl)			;597c
	inc hl			;597d
	push hl			;597e
	add a,a			;597f   ; x2
	ld e,a			;5980
	ld d,000h		;5981
	ld hl,059feh		;5983
	add hl,de			;5986
	ld e,(hl)			;5987
	inc hl			;5988
	ld d,(hl)			;5989
	pop hl			;598a
	ld a,(hl)			;598b
	and a			;598c
	jr z,pon_para		;598d   ; un 0: esa voz se para
	ld a,(de)			;598f
	bit 6,a		;5990   ; bit 6: esta voz no se deja quitar
	ret nz			;5992
	push de			;5993
	pop ix		;5994
	ld (ix+00ch),000h		;5996   ; +0x0C mas avisos
	and a			;599a
	jr z,pon_nueva		;599b   ; pon_nueva: De quien es
	ld a,c			;599d   ; ¿ya era de este sonido?
	cp (ix+014h)		;599e   ; +0x14 que sonido es
	jr nz,pon_nueva		;59a1   ; pon_nueva: De quien es
	set 2,(ix+00ch)		;59a3   ; se apunta que se repite
	jp pon_formato		;59a7   ; pon_formato: 9 u 11 bytes
pon_nueva:		; De quien es
	ld (ix+014h),c		;59aa   ; +0x14 que sonido es
pon_formato:		; 9 u 11 bytes
	ld a,(07d58h)		;59ad   ; 0x7D58 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;59b0
	jp m,pon_larga		;59b1   ; pon_larga: Con instrumento y tambor
pon_corta:		; Sin instrumento: para el PSG
	ld (ix+009h),000h		;59b4   ; +0x09 instrumento de FM
	ld (ix+00ah),000h		;59b8   ; +0x0A octava o tambor
	ld c,009h		;59bc
	jp pon_copia		;59be   ; pon_copia: Copia su cabecera
pon_larga:		; Con instrumento y tambor
	bit 7,b		;59c1
	jr z,pon_corta		;59c3   ; pon_corta: Sin instrumento: para el PSG
	ld c,00bh		;59c5
pon_copia:		; Copia su cabecera
	ld a,b			;59c7
	ld b,000h		;59c8
	ldir		;59ca
	ld b,a			;59cc
	ld c,(ix+014h)		;59cd   ; +0x14 que sonido es
	ld a,(ix+005h)		;59d0   ; para que la primera nota salga en el primer cuadro
	cpl			;59d3
	inc a			;59d4
	ld (ix+00fh),a		;59d5   ; +0x0F cuenta del tiempo
	sub a			;59d8
	ld (ix+00bh),a		;59d9   ; +0x0B avisos de la voz
	ld (ix+00dh),a		;59dc   ; +0x0D cuadros que lleva la nota
	ld (ix+015h),a		;59df   ; +0x15 cuando se corta
	ld (ix+021h),a		;59e2   ; +0x21 desafina
	ld (ix+013h),a		;59e5   ; +0x13 la nota
	ld (ix+01ch),a		;59e8   ; +0x1C tono de llegada, byte bajo
	ld (ix+01dh),a		;59eb   ; +0x1D tono de llegada, byte alto, o el ruido
	inc a			;59ee
	ld (ix+00eh),a		;59ef   ; +0x0E cuadros de la nota
	jr pon_otra		;59f2   ; pon_otra: La voz siguiente
pon_para:		; Parada
	ld (de),a			;59f4
	inc hl			;59f5
pon_otra:		; La voz siguiente
	dec b			;59f6
	ld a,b			;59f7
	and 07fh		;59f8
	jp nz,pon_voz		;59fa   ; pon_voz: En que ficha va
	ret			;59fd

; ----------------------------------------------------------------------
; DATOS fichas_voz: Donde esta la ficha de cada voz (14, pero solo se usan 10)
;   0x59fe..0x5a1a  (28 bytes)
DATA_fichas_voz:
	defw 07d5bh,07d81h,07da7h,07dcdh,07df3h,07e19h,07e3fh	; 59fe
	defw 07e65h,07e8bh,07eb1h,07ed7h,07efdh,07f23h,07f49h	; 5a0c

; ----------------------------------------------------------------------
; DATOS notas_fm: Numero F y octava de las 96 notas del FM
;   0x5a1a..0x5ada  (192 bytes)
DATA_notas_fm:
	defw 00101h,00110h,00120h,00131h,00143h,00157h,0016bh,00181h,00198h,001b0h,001cah,001e5h	; 5a1a
	defw 00301h,00310h,00320h,00331h,00343h,00357h,0036bh,00381h,00398h,003b0h,003cah,003e5h	; 5a32
	defw 00501h,00510h,00520h,00531h,00543h,00557h,0056bh,00581h,00598h,005b0h,005cah,005e5h	; 5a4a
	defw 00701h,00710h,00720h,00731h,00743h,00757h,0076bh,00781h,00798h,007b0h,007cah,007e5h	; 5a62
	defw 00901h,00910h,00920h,00931h,00943h,00957h,0096bh,00981h,00998h,009b0h,009cah,009e5h	; 5a7a
	defw 00b01h,00b10h,00b20h,00b31h,00b43h,00b57h,00b6bh,00b81h,00b98h,00bb0h,00bcah,00be5h	; 5a92
	defw 00d01h,00d10h,00d20h,00d31h,00d43h,00d57h,00d6bh,00d81h,00d98h,00db0h,00dcah,00de5h	; 5aaa
	defw 00f01h,00f10h,00f20h,00f31h,00f43h,00f57h,00f6bh,00f81h,00f98h,00fb0h,00fcah,00fe5h	; 5ac2

; ----------------------------------------------------------------------
; DATOS notas_psg: Periodo de las 120 notas del PSG
;   0x5ada..0x5bca  (240 bytes)
DATA_notas_psg:
	defw 00ffch,00f1ch,00e40h,00d74h,00cb4h,00bfch,00b50h,00aach,00a14h,00984h,008fch,00878h	; 5ada
	defw 007feh,0078eh,00720h,006bah,0065ah,005feh,005a8h,00556h,0050ah,004c2h,0047eh,0043ch	; 5af2
	defw 003ffh,003c7h,00390h,0035dh,0032dh,002ffh,002d4h,002abh,00285h,00261h,0023fh,0021eh	; 5b0a
	defw 001ffh,001e3h,001c8h,001aeh,00196h,0017fh,0016ah,00155h,00142h,00130h,0011fh,0010fh	; 5b22
	defw 000ffh,000f1h,000e4h,000d7h,000cbh,000bfh,000b5h,000aah,000a1h,00098h,0008fh,00087h	; 5b3a
	defw 0007fh,00078h,00072h,0006bh,00065h,0005fh,0005ah,00055h,00050h,0004ch,00047h,00043h	; 5b52
	defw 0003fh,0003ch,00039h,00035h,00032h,0002fh,0002dh,0002ah,00028h,00026h,00023h,00021h	; 5b6a
	defw 0001fh,0001eh,0001ch,0001ah,00019h,00017h,00016h,00015h,00014h,00013h,00011h,00010h	; 5b82
	defw 0000fh,0000fh,0000eh,0000dh,0000ch,0000bh,0000bh,0000ah,0000ah,00009h,00008h,00008h	; 5b9a
	defw 00007h,00007h,00007h,00006h,00006h,00005h,00005h,00005h,00005h,00004h,00004h,00004h	; 5bb2

; ======================================================================
; CODIGO 0x5bca..0x5bdc  (18 bytes)
; ======================================================================


apaga_todo:		; Apaga el sonido a ritmo fijo; nadie salta aqui
	ld b,005h		;5bca   ; cuantos puntos
	ld a,020h		;5bcc   ; cada cuantos cuadros
	ld c,080h		;5bce
	jp funde		;5bd0   ; funde: Fundido de B voces desde la 0, con rapidez A, hasta C; con el bit 7, hacia arriba
apaga_menos:		; Lo mismo, hasta el volumen 15; nadie salta aqui
	ld b,005h		;5bd3
	ld a,020h		;5bd5
	ld c,00fh		;5bd7   ; hasta donde
	jp funde		;5bd9   ; funde: Fundido de B voces desde la 0, con rapidez A, hasta C; con el bit 7, hacia arriba

; ----------------------------------------------------------------------
; DATOS prepara_music_datos: Tonos y volumenes de los tambores del MSX-MUSIC:
;   registro y valor
;   0x5bdc..0x5be8  (12 bytes)
DATA_prepara_music_datos:
	defb 016h,020h,017h,050h,018h,0c0h,026h,005h,027h,000h,028h,001h	; 5bdc  . .P..&.'.(.

; ----------------------------------------------------------------------
; DATOS prepara_audio_datos: Los del MSX-AUDIO
;   0x5be8..0x5bf4  (12 bytes)
DATA_prepara_audio_datos:
	defb 0a6h,080h,0a7h,060h,0a8h,013h,0b6h,000h,0b7h,000h,0b8h,010h	; 5be8  ...`........

; ----------------------------------------------------------------------
; DATOS prepara_ops: Los seis operadores de los tambores del MSX-AUDIO:
;   registros 0x30, 0x50, 0x70 y 0x90
;   0x5bf4..0x5c0c  (24 bytes)
DATA_prepara_ops:
	defb 002h,03fh,0f8h,046h	; 5bf4
	defb 00eh,03fh,0f8h,046h	; 5bf8
	defb 00fh,03fh,0f8h,047h	; 5bfc
	defb 008h,03fh,0f8h,046h	; 5c00
	defb 000h,03fh,0f8h,046h	; 5c04
	defb 000h,03fh,0f8h,045h	; 5c08

; ----------------------------------------------------------------------
; DATOS instrumentos: 19 instrumentos de FM de 8 bytes, del 1 en adelante
;   0x5c0c..0x5ca4  (152 bytes)
DATA_instrumentos:
	defb 061h,021h,014h,047h,0ffh,051h,024h,016h	; 5c0c  a!.G.Q$.
	defb 003h,041h,05fh,047h,0f4h,0e4h,0d5h,032h	; 5c14  .A_G...2
	defb 003h,011h,064h,005h,0d3h,0b2h,0e1h,0f6h	; 5c1c  ..d.....
	defb 071h,071h,024h,005h,05ch,043h,018h,026h	; 5c24  qq$.\C.&
	defb 022h,021h,01dh,005h,099h,063h,004h,016h	; 5c2c  "!...c..
	defb 031h,033h,008h,002h,07ah,052h,03fh,01ah	; 5c34  13..zR?.
	defb 061h,021h,01ch,007h,073h,072h,016h,007h	; 5c3c  a!..sr..
	defb 023h,021h,065h,047h,0fah,061h,008h,006h	; 5c44  #!eG.a..
	defb 061h,061h,01ah,046h,065h,072h,010h,009h	; 5c4c  aa.Fer..
	defb 061h,061h,04ch,007h,0e5h,094h,030h,016h	; 5c54  aaL...0.
	defb 013h,002h,048h,041h,0f0h,0e4h,0f0h,0c4h	; 5c5c  ..HA....
	defb 0b9h,0d1h,026h,002h,0ffh,0f1h,030h,0e1h	; 5c64  ..&...0.
	defb 051h,050h,04ah,005h,0f7h,0f5h,001h,033h	; 5c6c  QPJ....3
	defb 011h,011h,017h,004h,0c2h,0c1h,0f0h,051h	; 5c74  .......Q
	defb 061h,045h,014h,002h,0e3h,0ddh,05ch,013h	; 5c7c  aE....\.
	defb 030h,030h,00bh,017h,0f0h,0e0h,002h,0ffh	; 5c84  00......
	defb 000h,000h,005h,002h,0f0h,0e0h,002h,0ffh	; 5c8c  ........
	defb 022h,001h,01ch,007h,0f0h,0f0h,000h,0ffh	; 5c94  ".......
	defb 061h,02bh,000h,007h,083h,0f2h,030h,007h	; 5c9c  a+....0.

; ----------------------------------------------------------------------
; DATOS tambores_tabla: Los tambores: 8 del PSG y 8 del FM, 4 bytes cada uno
;   0x5ca4..0x5ce4  (64 bytes)
DATA_tambores_tabla:
	defb 002h,000h,044h,019h	; 5ca4
	defb 00eh,000h,04fh,019h	; 5ca8
	defb 00eh,000h,044h,019h	; 5cac
	defb 00eh,000h,04fh,019h	; 5cb0
	defb 00eh,000h,044h,019h	; 5cb4
	defb 002h,000h,044h,019h	; 5cb8
	defb 00eh,000h,04fh,019h	; 5cbc
	defb 00eh,000h,044h,019h	; 5cc0
	defb 000h,000h,041h,019h	; 5cc4
	defb 000h,000h,040h,019h	; 5cc8
	defb 00fh,000h,041h,019h	; 5ccc
	defb 000h,000h,043h,019h	; 5cd0
	defb 000h,000h,044h,019h	; 5cd4
	defb 002h,000h,020h,025h	; 5cd8
	defb 00eh,000h,020h,00dh	; 5cdc
	defb 00fh,000h,020h,031h	; 5ce0

; ----------------------------------------------------------------------
; DATOS duraciones: Las duraciones de 0xE1 a 0xF0
;   0x5ce4..0x5cf4  (16 bytes)
DATA_duraciones:
	defb 001h,002h,003h,004h,006h,008h,00ch,010h,018h,020h,030h,009h,012h,01eh,024h,02ah	; 5ce4  ......... 0...$*

; ----------------------------------------------------------------------
; DATOS sonidos: Los 26 sonidos: el 0, silencio; 1 a 8, musicas; 9 a 15,
;   huecos que apuntan al 16; 16 a 25, ruidos
;   0x5cf4..0x5d28  (52 bytes)
DATA_sonidos:
	defw 05f00h,05f17h,06074h,06336h,064f1h,06739h,06832h,06cf4h	; 5cf4
	defw 06efdh,071d2h,071d2h,071d2h,071d2h,071d2h,071d2h,071d2h	; 5d04
	defw 071d2h,0722ch,07266h,07293h,072d4h,072f9h,07320h,07200h	; 5d14
	defw 07348h,07370h	; 5d24  -> DATA_son_24 DATA_son_25

; ----------------------------------------------------------------------
; DATOS vibratos: Donde empiezan los tres vibratos, y sus pasos
;   0x5d28..0x5d4d  (37 bytes)
DATA_vibratos:
	defw 05d2eh,05d37h,05d44h	; 5d28
	defb 002h,001h,000h,0ffh,0feh,0ffh,000h,001h,082h,000h,000h,000h,001h,000h,000h,000h,000h,000h,0ffh,000h,000h,082h,001h,001h,001h,001h,0ffh,0ffh,0ffh,0ffh,082h	; 5d2e  ...............................

; ----------------------------------------------------------------------
; DATOS envolventes: Donde empieza cada una de las 15 envolventes
;   0x5d4d..0x5d6b  (30 bytes)
DATA_envolventes:
	defw 05d6bh,05d99h,05da4h,05dadh,05dd5h,05de4h,05e08h,05e33h	; 5d4d
	defw 05e40h,05e7bh,05e88h,05e8bh,05ed6h,05ee1h,05ef8h	; 5d5d

; ----------------------------------------------------------------------
; DATOS envolventes_datos: Sus volumenes, cuadro a cuadro
;   0x5d6b..0x5f00  (405 bytes)
DATA_envolventes_datos:
	defb 000h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 5d6b  ................
	defb 00fh,00fh,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah	; 5d7b  ................
	defb 00ah,009h,009h,009h,009h,008h,008h,008h,007h,007h,005h,005h,000h,080h,00fh,00eh	; 5d8b  ................
	defb 00dh,00ch,00bh,00ah,008h,006h,004h,000h,080h,00fh,00dh,00bh,00ah,00ah,00ah,008h	; 5d9b  ................
	defb 000h,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh	; 5dab  ................
	defb 00bh,00bh,00bh,00ah,00ah,00ah,009h,009h,009h,008h,008h,008h,007h,007h,007h,006h	; 5dbb  ................
	defb 006h,006h,005h,005h,004h,004h,003h,003h,000h,080h,00dh,00eh,00fh,00fh,00eh,00eh	; 5dcb  ................
	defb 00dh,00dh,00ch,00ch,00bh,00ah,009h,008h,080h,000h,00fh,083h,00fh,00eh,00eh,00eh	; 5ddb  ................
	defb 00dh,00dh,00dh,00ch,00ch,00bh,00bh,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h	; 5deb  ................
	defb 008h,008h,008h,007h,007h,007h,005h,004h,003h,002h,001h,000h,080h,008h,00ch,00eh	; 5dfb  ................
	defb 00fh,083h,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah,00ah,00ah	; 5e0b  ................
	defb 009h,009h,009h,009h,009h,008h,008h,008h,008h,008h,007h,007h,007h,006h,006h,005h	; 5e1b  ................
	defb 005h,004h,004h,003h,002h,001h,000h,080h,008h,00bh,00dh,00eh,00fh,00fh,00fh,00eh	; 5e2b  ................
	defb 00dh,00ch,00bh,00ah,080h,00fh,00fh,00fh,00fh,00eh,00eh,00eh,00eh,00dh,00dh,00dh	; 5e3b  ................
	defb 00dh,00dh,00ch,00ch,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00ah	; 5e4b  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h,009h,007h,007h,007h	; 5e5b  ................
	defb 007h,007h,005h,005h,005h,005h,005h,003h,003h,003h,002h,002h,002h,002h,000h,080h	; 5e6b  ................
	defb 00ah,00ch,00eh,00fh,00fh,00fh,00eh,00eh,00eh,00dh,00dh,00ch,080h,00fh,000h,080h	; 5e7b  ................
	defb 000h,00fh,00fh,00fh,00eh,00eh,00eh,00dh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh	; 5e8b  ................
	defb 00bh,00bh,00bh,00ah,00ah,00ah,000h,00ch,00ch,00bh,00bh,00ah,00ah,009h,009h,009h	; 5e9b  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,007h,007h,007h,000h,009h,009h,009h,009h	; 5eab  ................
	defb 009h,009h,009h,009h,008h,008h,008h,007h,007h,007h,006h,006h,006h,005h,005h,005h	; 5ebb  ................
	defb 004h,004h,004h,003h,003h,002h,002h,001h,001h,000h,080h,00fh,00fh,00fh,00eh,00eh	; 5ecb  ................
	defb 00dh,00ch,00bh,00ah,000h,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh	; 5edb  ................
	defb 00bh,00bh,00ah,00ah,00ah,009h,008h,007h,006h,005h,004h,000h,080h,00dh,00ch,00ah	; 5eeb  ................
	defb 008h,006h,004h,000h,080h	; 5efb

; ----------------------------------------------------------------------
; DATOS son_0: Sonido 0: silencio
;   0x5f00..0x5f17  (23 bytes)
DATA_son_0:
	defb 001h,009h,001h,00fh,000h,000h,000h,000h,000h,00bh,05fh,0a6h,0a3h,00ch,094h,0c3h	; 5f00  .........._.....
	defb 038h,0e5h,030h,038h,030h,0e6h,082h	; 5f10

; ----------------------------------------------------------------------
; DATOS son_1: Musica 1: el titulo
;   0x5f17..0x6074  (349 bytes)
DATA_son_1:
	defb 087h,06eh,05fh,000h,001h,00ch,000h,002h,000h,052h,000h,08fh,05fh,00ah,000h,001h	; 5f17  .n_......R.._...
	defb 001h,00dh,009h,000h,000h,052h,001h,0cch,05fh,00ch,000h,002h,001h,00dh,000h,000h	; 5f27  .....R.._.......
	defb 000h,052h,002h,020h,060h,00eh,000h,003h,001h,00ch,000h,001h,000h,052h,003h,08dh	; 5f37  .R. `........R..
	defb 05fh,005h,000h,004h,001h,00bh,002h,000h,000h,052h,004h,0cch,05fh,00bh,000h,005h	; 5f47  _........R.._...
	defb 001h,00bh,002h,000h,000h,052h,005h,020h,060h,007h,000h,006h,001h,00ah,000h,000h	; 5f57  .....R. `.......
	defb 000h,052h,006h,08fh,05fh,00bh,000h,003h,000h,001h,00eh,009h,002h,000h,052h,000h	; 5f67  .R.._.........R.
	defb 08fh,05fh,001h,001h,00ch,009h,002h,000h,052h,001h,0cch,05fh,002h,001h,00eh,002h	; 5f77  ._......R.._....
	defb 000h,000h,052h,002h,020h,060h,097h,004h,025h,0e3h,000h,020h,025h,0e5h,029h,031h	; 5f87  ..R. `..%.. %.)1
	defb 0e3h,030h,02ch,0edh,000h,0e3h,027h,000h,023h,027h,0e5h,02ah,033h,0e3h,031h,02fh	; 5f97  .0,...'.#'.*3.1/
	defb 0edh,000h,0e3h,000h,031h,000h,02ch,031h,0e5h,035h,038h,036h,035h,031h,000h,0e3h	; 5fa7  ....1.,1.58651..
	defb 02fh,000h,02ah,02fh,0e5h,033h,036h,035h,033h,02fh,031h,02ch,029h,02ch,02fh,02ah	; 5fb7  /.*/.3653/1,),/*
	defb 027h,02ah,080h,08fh,05fh,02ch,0e3h,029h,031h,02ch,035h,031h,02ch,029h,02ch,029h	; 5fc7  '*.._,.)1,51,),)
	defb 031h,02ch,035h,031h,02ch,029h,02ah,027h,02fh,02ah,033h,02fh,02ah,027h,02ah,027h	; 5fd7  1,51,)*'/*3/*'*'
	defb 02fh,02ah,033h,02fh,02ah,027h,02ch,029h,031h,02ch,035h,031h,02ch,029h,02ch,029h	; 5fe7  /*3/*',)1,51,),)
	defb 031h,02ch,035h,031h,02ch,029h,02ah,027h,02fh,02ah,033h,02fh,02ah,027h,02ah,027h	; 5ff7  1,51,)*'/*3/*'*'
	defb 02fh,02ah,033h,02fh,02ah,027h,02ch,029h,031h,02ch,035h,031h,02ch,029h,02ah,027h	; 6007  /*3/*',)1,51,)*'
	defb 02fh,02ah,033h,02fh,02ah,027h,080h,0cch,05fh,019h,0e3h,019h,019h,025h,019h,019h	; 6017  /*3/*'.._....%..
	defb 019h,025h,019h,019h,019h,025h,019h,019h,019h,025h,017h,017h,017h,023h,017h,017h	; 6027  .%...%...%...#..
	defb 017h,023h,017h,017h,017h,023h,017h,017h,017h,023h,019h,019h,019h,025h,019h,019h	; 6037  .#...#...#...%..
	defb 019h,025h,019h,019h,019h,025h,019h,019h,019h,025h,017h,017h,017h,023h,017h,017h	; 6047  .%...%...%...#..
	defb 017h,023h,017h,017h,017h,023h,017h,017h,017h,023h,019h,019h,019h,025h,019h,019h	; 6057  .#...#...#...%..
	defb 019h,025h,017h,017h,017h,023h,017h,017h,017h,023h,080h,020h,060h	; 6067  .%...#...#. `

; ----------------------------------------------------------------------
; DATOS son_2: Musica 2: el pueblo
;   0x6074..0x6336  (706 bytes)
DATA_son_2:
	defb 087h,0cbh,060h,000h,001h,00eh,000h,001h,000h,066h,000h,0ech,060h,00ch,000h,006h	; 6074  ..`......f..`...
	defb 001h,00ch,000h,003h,000h,066h,006h,0eah,060h,00ch,000h,001h,001h,00bh,000h,000h	; 6084  .....f..`.......
	defb 00ch,066h,001h,0ech,060h,00bh,000h,002h,001h,00dh,002h,000h,00ch,066h,002h,07dh	; 6094  .f..`........f.}
	defb 061h,00ah,000h,003h,001h,00dh,002h,000h,0f4h,066h,003h,024h,062h,00eh,000h,004h	; 60a4  a........f.$b...
	defb 001h,00dh,004h,000h,000h,066h,004h,096h,062h,005h,000h,005h,001h,00fh,000h,000h	; 60b4  .....f..b.......
	defb 000h,066h,005h,0d3h,062h,010h,000h,003h,000h,001h,00eh,009h,002h,000h,066h,000h	; 60c4  .f..b.........f.
	defb 0ech,060h,001h,001h,00dh,004h,000h,000h,066h,001h,07dh,061h,002h,001h,00fh,004h	; 60d4  .`......f.}a....
	defb 001h,000h,066h,002h,029h,062h,000h,0ech,027h,0e5h,027h,027h,0e3h,029h,02ah,0e5h	; 60e4  ..f.)b..'.''.)*.
	defb 029h,029h,029h,0e3h,02ah,02ch,0e5h,02ah,02ah,02ah,0e3h,02ch,02eh,0e5h,02ch,0e7h	; 60f4  ))).*,.***.,..,.
	defb 029h,02ah,0e5h,02ah,02ah,0e3h,02ch,02eh,0e5h,02ch,02ch,02ch,0e3h,02eh,02fh,0e5h	; 6104  )*.**.,..,,,../.
	defb 02eh,0e7h,033h,035h,0e9h,036h,0e3h,035h,033h,0e5h,036h,03ah,03bh,0e9h,038h,0e3h	; 6114  ..35.6.53.6:;.8.
	defb 035h,031h,0e5h,035h,038h,03ah,0e9h,038h,0e3h,03bh,036h,03bh,035h,03bh,036h,038h	; 6124  51.58:.8.;6;5;68
	defb 03ah,03ah,038h,03ah,036h,03ah,033h,03ah,038h,036h,035h,033h,038h,036h,035h,033h	; 6134  ::8:6:3:86538653
	defb 032h,032h,035h,038h,03ah,03ah,032h,035h,08ch,02ah,0e5h,02ah,02ah,0e3h,02ch,02dh	; 6144  2258::25.*.**.,-
	defb 0e5h,02ch,02ch,02ch,0e3h,02dh,02fh,0e5h,02dh,02dh,02dh,0e3h,02fh,031h,0e5h,02fh	; 6154  .,,,.-/.---./1./
	defb 0e7h,02ch,02dh,0e5h,02dh,02dh,0e3h,02fh,031h,0e5h,02fh,02fh,02fh,0e3h,031h,032h	; 6164  .,-.--./1.///.12
	defb 0e5h,031h,0e7h,035h,036h,0e9h,080h,0ech,060h,000h,0e3h,02eh,02ah,02eh,000h,02eh	; 6174  .1.56...`...*...
	defb 02ah,02eh,000h,02ch,029h,02ch,000h,02ch,029h,02ch,000h,02ah,027h,02ah,000h,02ah	; 6184  *..,),.,),.*'*.*
	defb 027h,02ah,000h,029h,026h,029h,000h,029h,026h,029h,000h,02eh,02ah,02eh,000h,02eh	; 6194  '*.)&).)&)..*...
	defb 02ah,02eh,000h,02ah,027h,02ah,000h,02ah,027h,02ah,000h,029h,026h,029h,000h,02ch	; 61a4  *..*'*.*'*.)&).,
	defb 029h,02ch,000h,02eh,02ch,02eh,000h,032h,02eh,032h,000h,0e5h,02ah,0e7h,02eh,033h	; 61b4  ),..,..2.2..*..3
	defb 0e5h,02fh,02eh,000h,029h,0e7h,02ch,031h,0e5h,02eh,02ah,02fh,000h,02ch,000h,033h	; 61c4  ./..).,1..*/.,.3
	defb 000h,02eh,000h,02fh,000h,02ah,000h,02eh,02ch,029h,026h,08ch,000h,0e3h,031h,02dh	; 61d4  .../.*..,)&...1-
	defb 031h,000h,031h,02dh,031h,000h,02fh,02ch,02fh,000h,02fh,02ch,02fh,000h,02dh,02ah	; 61e4  1.1-1./,/./,/.-*
	defb 02dh,000h,02dh,02ah,02dh,000h,02ch,029h,02ch,000h,02ch,029h,02ch,000h,031h,02dh	; 61f4  -.-*-.,),.,),.1-
	defb 031h,000h,031h,02dh,031h,000h,02dh,02ah,02dh,000h,02dh,02ah,02dh,000h,02ch,029h	; 6204  1.1-1.-*-.-*-.,)
	defb 02ch,000h,02fh,02ch,02fh,000h,031h,02dh,031h,000h,036h,031h,036h,080h,07dh,061h	; 6214  ,./,/.1-1.616.}a
	defb 0a0h,08eh,00bh,000h,007h,01bh,0e5h,01bh,000h,01bh,019h,019h,000h,019h,017h,017h	; 6224  ................
	defb 000h,017h,016h,016h,000h,016h,01bh,01bh,000h,01bh,017h,017h,000h,017h,016h,016h	; 6234  ................
	defb 016h,016h,016h,016h,000h,016h,01bh,0e7h,000h,0e5h,01bh,017h,0e7h,000h,0e5h,017h	; 6244  ................
	defb 019h,0e7h,000h,0e5h,019h,01eh,0e7h,000h,0e5h,01eh,020h,0e7h,000h,0e5h,020h,01bh	; 6254  .......... ... .
	defb 0e7h,000h,0e5h,01bh,017h,0e7h,000h,0e5h,017h,016h,0e7h,000h,0e5h,016h,08ch,01eh	; 6264  ................
	defb 01eh,000h,01eh,01ch,01ch,000h,01ch,01ah,01ah,000h,01ah,019h,019h,000h,019h,01eh	; 6274  ................
	defb 01eh,000h,01eh,01ah,01ah,000h,01ah,019h,019h,019h,019h,01eh,019h,000h,01eh,080h	; 6284  ................
	defb 029h,062h,000h,0e7h,02eh,02ch,031h,000h,02fh,032h,02eh,000h,02eh,02ch,033h,032h	; 6294  )b...,1./2...,32
	defb 0e9h,03ah,000h,0e5h,02eh,0e7h,033h,036h,0e5h,033h,033h,000h,02ch,0e7h,031h,036h	; 62a4  .:....36.33.,.16
	defb 0e5h,031h,02eh,02ch,000h,02fh,000h,02eh,000h,033h,000h,033h,000h,02fh,000h,032h	; 62b4  .1.,./...3.3./.2
	defb 02eh,02ch,029h,02dh,0e9h,02fh,031h,035h,031h,032h,035h,039h,080h,096h,062h,08ch	; 62c4  .,)-./151259..b.
	defb 08dh,010h,002h,000h,0e7h,0c5h,0e5h,0c5h,000h,0e7h,0c5h,0e5h,0c5h,000h,0c5h,0e7h	; 62d4  ................
	defb 0c5h,0e5h,000h,0c5h,000h,0c5h,0e3h,0c5h,081h,010h,0d7h,062h,08dh,010h,002h,0c5h	; 62e4  ...........b....
	defb 0e5h,0c5h,000h,0c5h,0c5h,0c5h,000h,0c5h,081h,010h,0f3h,062h,0c5h,0c5h,0e3h,0c5h	; 62f4  ...........b....
	defb 000h,0e5h,0c5h,0c5h,0c5h,0e3h,0c5h,000h,0e5h,0c5h,0c5h,0c5h,0c5h,0c5h,0c5h,0c5h	; 6304  ................
	defb 0c5h,0c5h,08ch,08dh,010h,002h,000h,0e7h,0c5h,0e5h,0c5h,000h,0e7h,0c5h,0e5h,0c5h	; 6314  ................
	defb 000h,0c5h,0e7h,0c5h,0e5h,000h,0c5h,000h,0c5h,0e3h,0c5h,081h,010h,01ah,063h,080h	; 6324  ..............c.
	defb 0d3h,062h	; 6334

; ----------------------------------------------------------------------
; DATOS son_3: Musica 3: el campo
;   0x6336..0x64f1  (443 bytes)
DATA_son_3:
	defb 086h,081h,063h,000h,001h,00eh,000h,000h,00ch,080h,000h,0a2h,063h,00ch,000h,001h	; 6336  ..c.........c...
	defb 001h,00ch,004h,000h,000h,080h,001h,005h,064h,012h,000h,002h,001h,00eh,002h,000h	; 6346  ........d.......
	defb 000h,080h,002h,068h,064h,00eh,000h,003h,001h,00dh,004h,000h,000h,080h,003h,0a0h	; 6356  ...hd...........
	defb 063h,00ch,000h,004h,001h,00ch,004h,001h,000h,080h,004h,003h,064h,00ch,000h,005h	; 6366  c...........d...
	defb 001h,00ch,009h,003h,000h,080h,005h,0a2h,063h,005h,000h,003h,000h,001h,00fh,004h	; 6376  ........c.......
	defb 001h,000h,080h,000h,0a2h,063h,001h,001h,00ch,009h,002h,000h,080h,001h,005h,064h	; 6386  .....c.........d
	defb 002h,001h,00fh,004h,000h,000h,080h,002h,06dh,064h,000h,0e2h,025h,0e6h,027h,029h	; 6396  ........md..%.')
	defb 022h,0e9h,025h,0e6h,027h,029h,022h,0e5h,029h,027h,025h,024h,0e6h,025h,027h,020h	; 63a6  ".%.')".)'%$.%' 
	defb 0e9h,024h,0e6h,025h,027h,020h,0e5h,02ah,029h,027h,025h,0e6h,027h,029h,022h,025h	; 63b6  .$.%' .*)'%.')"%
	defb 027h,02ah,02ch,02eh,025h,029h,02ah,029h,0ebh,030h,025h,0e6h,027h,029h,022h,0e9h	; 63c6  '*,.%)*).0%.')".
	defb 025h,0e6h,027h,029h,022h,0e5h,029h,027h,025h,024h,0e6h,025h,027h,020h,0e9h,024h	; 63d6  %.')".)'%$.%' .$
	defb 0e6h,025h,027h,020h,0e5h,02ah,029h,027h,025h,0e6h,027h,029h,022h,025h,027h,02ah	; 63e6  .%' .*)'%.')"%'*
	defb 02ch,02eh,025h,029h,02ah,029h,0e9h,02eh,030h,033h,080h,0a2h,063h,000h,0e2h,08dh	; 63f6  ,.%)*)..03..c...
	defb 010h,004h,035h,0e5h,000h,000h,0e7h,000h,0e5h,035h,000h,0e7h,081h,010h,008h,064h	; 6406  ..5......5.....d
	defb 08dh,010h,004h,035h,0e5h,030h,035h,03ah,035h,030h,035h,03ah,081h,010h,019h,064h	; 6416  ...5.05:505:...d
	defb 000h,0e7h,031h,0e5h,033h,035h,036h,035h,0e7h,03ah,0e9h,038h,0e6h,036h,035h,000h	; 6426  ..1.3565.:.8.65.
	defb 0e7h,033h,0e5h,031h,033h,030h,033h,0e7h,038h,0e9h,033h,0e6h,035h,036h,000h,0e7h	; 6436  .3.1303.8.3.56..
	defb 031h,0e5h,02eh,031h,036h,031h,0e7h,000h,02eh,0e5h,035h,03ah,035h,02eh,035h,08dh	; 6446  1..161....5:5.5.
	defb 010h,002h,035h,0e5h,030h,035h,03ah,035h,030h,035h,03ah,081h,010h,058h,064h,080h	; 6456  ..5.05:505:..Xd.
	defb 005h,064h,0a0h,08eh,00bh,000h,006h,016h,0e5h,016h,01dh,019h,016h,01dh,019h,016h	; 6466  .d..............
	defb 016h,016h,01dh,019h,016h,01dh,019h,016h,014h,014h,01bh,018h,014h,01bh,018h,014h	; 6476  ................
	defb 014h,014h,01bh,018h,014h,01bh,018h,014h,08dh,010h,002h,012h,0e5h,012h,019h,016h	; 6486  ................
	defb 012h,019h,016h,012h,081h,010h,091h,064h,08dh,010h,002h,011h,0e5h,011h,018h,014h	; 6496  .......d........
	defb 011h,018h,014h,011h,081h,010h,0a1h,064h,08dh,010h,002h,016h,0e5h,016h,01dh,019h	; 64a6  .......d........
	defb 016h,01dh,019h,016h,081h,010h,0b1h,064h,014h,014h,01bh,018h,014h,01bh,018h,014h	; 64b6  .......d........
	defb 014h,014h,01bh,018h,014h,01bh,018h,014h,012h,012h,019h,016h,012h,019h,016h,012h	; 64c6  ................
	defb 012h,012h,019h,016h,012h,019h,016h,012h,08dh,010h,002h,011h,0e5h,011h,018h,014h	; 64d6  ................
	defb 011h,018h,014h,011h,081h,010h,0e1h,064h,080h,06dh,064h	; 64e6  .......d.md

; ----------------------------------------------------------------------
; DATOS son_4: Musica 4: las cuevas
;   0x64f1..0x6739  (584 bytes)
DATA_son_4:
	defb 086h,03ch,065h,000h,001h,00dh,009h,000h,000h,080h,000h,067h,065h,007h,000h,005h	; 64f1  .<e........ge...
	defb 001h,00ch,004h,003h,000h,080h,005h,065h,065h,00ah,000h,001h,001h,00ch,009h,000h	; 6501  .......ee.......
	defb 00ch,080h,001h,0d3h,065h,00bh,000h,002h,001h,00fh,004h,000h,000h,080h,002h,0e0h	; 6511  ....e...........
	defb 065h,00ch,000h,003h,001h,00ch,002h,000h,00ch,080h,003h,06fh,066h,00dh,000h,004h	; 6521  e..........of...
	defb 001h,00fh,000h,000h,000h,080h,004h,0c2h,066h,010h,000h,004h,000h,001h,00eh,001h	; 6531  ........f.......
	defb 001h,000h,080h,000h,067h,065h,001h,001h,00fh,004h,000h,000h,080h,001h,074h,066h	; 6541  ....ge........tf
	defb 002h,001h,00fh,004h,000h,000h,080h,002h,0e0h,065h,003h,002h,00dh,004h,000h,000h	; 6551  .........e......
	defb 080h,002h,0c2h,066h,097h,008h,0a5h,088h,004h,08dh,010h,002h,029h,0e7h,030h,0e5h	; 6561  ...f........).0.
	defb 029h,0e7h,033h,035h,0e5h,038h,0e7h,033h,0e5h,035h,0e7h,030h,0e0h,012h,034h,0e7h	; 6571  ).35.8.3.5.0..4.
	defb 000h,0e5h,037h,033h,0e7h,000h,035h,000h,0e5h,038h,034h,0e9h,081h,010h,06dh,065h	; 6581  ..73..5..84...me
	defb 027h,0e3h,029h,02ah,02eh,036h,0e5h,035h,0e3h,033h,031h,030h,0e7h,000h,0e5h,000h	; 6591  '.)*.6.5.310....
	defb 0e3h,027h,029h,02ah,02eh,036h,0e5h,035h,0e3h,033h,031h,033h,0e7h,000h,0e5h,000h	; 65a1  .')*.6.5.313....
	defb 0e3h,034h,0e7h,000h,0e5h,037h,033h,0e7h,000h,035h,000h,0e5h,038h,034h,0e7h,000h	; 65b1  .4...73..5..84..
	defb 029h,030h,029h,031h,0e5h,029h,029h,03dh,0e7h,03ch,0e0h,01eh,03bh,0ebh,03ah,080h	; 65c1  )0)1.))=.<..;.:.
	defb 067h,065h,0a5h,088h,006h,083h,001h,01dh,0ebh,01dh,01ch,01ch,080h,0d3h,065h,000h	; 65d1  ge............e.
	defb 0e2h,0a5h,088h,005h,083h,001h,029h,0e7h,030h,0e5h,029h,0e7h,033h,035h,0e5h,038h	; 65e1  ......).0.).35.8
	defb 0e7h,033h,0e5h,035h,0e7h,030h,0e0h,012h,034h,0e7h,000h,0e5h,037h,033h,0e7h,000h	; 65f1  .3.5.0..4...73..
	defb 035h,000h,0e5h,038h,034h,0e9h,029h,0e7h,030h,0e5h,029h,0e7h,033h,035h,0e5h,038h	; 6601  5..84.).0.).35.8
	defb 0e7h,033h,0e5h,035h,0e7h,030h,0e0h,012h,034h,0e7h,000h,0e5h,037h,033h,0e7h,000h	; 6611  .3.5.0..4...73..
	defb 035h,000h,0e5h,038h,034h,0e9h,0a5h,088h,003h,027h,0e3h,029h,02ah,02eh,036h,0e5h	; 6621  5..84....'.)*.6.
	defb 035h,0e3h,033h,031h,030h,0e7h,000h,0e5h,000h,0e3h,027h,029h,02ah,02eh,036h,0e5h	; 6631  5.310.....')*.6.
	defb 035h,0e3h,033h,031h,033h,0e7h,000h,0e5h,000h,0e3h,0a5h,088h,005h,034h,0e7h,000h	; 6641  5.313........4..
	defb 0e5h,037h,033h,0e7h,000h,035h,000h,0e5h,038h,034h,0e7h,000h,029h,030h,029h,031h	; 6651  .73..5..84..)0)1
	defb 0e5h,029h,029h,03dh,0e7h,03ch,0e0h,01eh,03bh,0ebh,03ah,080h,0e2h,065h,0a0h,08fh	; 6661  .))=.<..;.:..e..
	defb 00bh,000h,006h,0a3h,00dh,0a5h,088h,002h,011h,0e5h,01dh,011h,01dh,0e3h,01dh,011h	; 6671  ................
	defb 0e5h,01dh,011h,01dh,0e3h,01dh,011h,0e5h,01dh,011h,01dh,0e3h,01dh,011h,0e5h,01dh	; 6681  ................
	defb 011h,01dh,0e3h,01dh,010h,0e5h,01ch,010h,01ch,0e3h,01ch,010h,0e5h,01ch,08ah,0feh	; 6691  ................
	defb 0a3h,00bh,038h,038h,0e3h,038h,08ah,002h,0a3h,00dh,010h,0e5h,01ch,010h,01ch,0e3h	; 66a1  ..88.8..........
	defb 01ch,010h,0e5h,01ch,08ah,0feh,0a3h,00fh,038h,038h,0e3h,038h,08ah,002h,080h,074h	; 66b1  ........88.8...t
	defb 066h,08dh,010h,003h,0c7h,0e5h,0c7h,0c5h,0c7h,0c7h,0c7h,0c5h,0c7h,081h,010h,0c5h	; 66c1  f...............
	defb 066h,0c7h,0c7h,0c5h,0c7h,0e3h,0c7h,0c7h,0e5h,0c5h,0c5h,0c7h,0e3h,0c7h,08dh,010h	; 66d1  f...............
	defb 005h,0c7h,0e5h,0c7h,0c5h,0c7h,0c7h,0c7h,0c5h,0c7h,081h,010h,0e2h,066h,0c7h,0c7h	; 66e1  .............f..
	defb 0c5h,0c7h,0e3h,0c5h,0c5h,0e5h,0c5h,0e3h,0c5h,0c5h,0c5h,0c7h,0e5h,0c7h,0c7h,0c5h	; 66f1  ................
	defb 0c7h,0e3h,0c5h,0c5h,0e5h,0c7h,0c5h,0e3h,0c5h,0c7h,0e5h,0c7h,0c7h,0c5h,0c7h,0e3h	; 6701  ................
	defb 0c5h,0c5h,0e5h,0c5h,0e3h,0c5h,0c5h,0c5h,0c7h,0e5h,08dh,010h,003h,0c7h,0e5h,0c7h	; 6711  ................
	defb 0c5h,0c7h,0c7h,0c5h,0c5h,0c7h,081h,010h,01eh,067h,0c7h,0c7h,0c5h,0c7h,0c7h,0c5h	; 6721  .........g......
	defb 0c5h,0e3h,0c5h,0c5h,0e5h,080h,0c2h,066h	; 6731  .......f

; ----------------------------------------------------------------------
; DATOS son_5: Musica 5: el castillo
;   0x6739..0x6832  (249 bytes)
DATA_son_5:
	defb 086h,084h,067h,000h,001h,00dh,007h,000h,0fch,05dh,000h,0a5h,067h,009h,000h,001h	; 6739  ..g......]..g...
	defb 001h,00ch,007h,001h,0fch,05dh,001h,0a3h,067h,009h,000h,005h,001h,00bh,000h,006h	; 6749  .....]..g.......
	defb 000h,05dh,005h,0d1h,067h,00ch,000h,002h,001h,00fh,004h,000h,014h,05dh,002h,0d1h	; 6759  .]..g........]..
	defb 067h,00ch,000h,004h,001h,00dh,009h,001h,014h,05dh,004h,0cfh,067h,00ch,000h,003h	; 6769  g........]..g...
	defb 001h,00eh,004h,000h,0dch,05dh,003h,015h,068h,013h,000h,003h,000h,001h,00ch,007h	; 6779  .....]..h.......
	defb 041h,000h,05dh,000h,0a5h,067h,001h,001h,00dh,009h,003h,000h,05dh,001h,0cfh,067h	; 6789  A.]..g......]..g
	defb 002h,001h,00fh,004h,000h,000h,05dh,002h,0d1h,067h,000h,0ech,031h,0e9h,038h,0edh	; 6799  ......]..g..1.8.
	defb 036h,0e3h,038h,039h,0e9h,030h,0e7h,034h,031h,0e9h,038h,0edh,036h,0e3h,038h,03ch	; 67a9  6.89.0.41.8.6.8<
	defb 0e9h,038h,0e7h,035h,031h,0e9h,038h,0edh,036h,0e3h,038h,039h,0e9h,030h,0e7h,034h	; 67b9  .8.51.8.6.89.0.4
	defb 031h,0ebh,034h,080h,0a5h,067h,000h,0ech,019h,0e5h,019h,01ch,020h,019h,019h,01ch	; 67c9  1.4..g...... ...
	defb 020h,015h,015h,018h,01ch,015h,015h,018h,01ch,019h,019h,01ch,020h,019h,019h,01ch	; 67d9   ........... ...
	defb 020h,01dh,01dh,020h,024h,01dh,01dh,020h,024h,019h,019h,01ch,020h,019h,019h,01ch	; 67e9   .. $.. $... ...
	defb 020h,015h,015h,018h,01ch,015h,015h,018h,01ch,019h,019h,01ch,020h,019h,019h,01ch	; 67f9   ........... ...
	defb 020h,015h,015h,018h,01ch,015h,015h,018h,01ch,080h,0d1h,067h,0c5h,0e3h,08ah,0feh	; 6809   ..........g....
	defb 0c5h,0ech,0c5h,0e3h,08ah,0feh,0c5h,0ech,0c5h,0e3h,08ah,0ffh,0c5h,0ech,0c5h,0e3h	; 6819  ................
	defb 08ah,0ffh,0c5h,0ech,08ah,006h,080h,015h,068h	; 6829  ........h

; ----------------------------------------------------------------------
; DATOS son_6: Musica 6: las peleas
;   0x6832..0x6cf4  (1218 bytes)
DATA_son_6:
	defb 087h,089h,068h,000h,001h,00eh,004h,000h,000h,078h,000h,0b2h,068h,00ah,000h,001h	; 6832  ..h......x..h...
	defb 001h,00dh,004h,000h,000h,078h,001h,0b2h,068h,00bh,000h,002h,001h,00eh,004h,000h	; 6842  .....x..h.......
	defb 000h,078h,002h,091h,069h,00ah,000h,003h,001h,00dh,000h,000h,000h,078h,003h,002h	; 6852  .x..i........x..
	defb 06ah,00fh,000h,006h,001h,00ch,002h,000h,000h,078h,006h,002h,06ah,00bh,000h,004h	; 6862  j........x..j...
	defb 001h,00fh,000h,000h,000h,078h,004h,071h,06bh,010h,000h,005h,001h,00ch,004h,000h	; 6872  .....x.qk.......
	defb 000h,078h,005h,082h,06bh,00eh,000h,004h,000h,001h,00dh,004h,001h,000h,078h,000h	; 6882  .x..k.........x.
	defb 0b2h,068h,001h,001h,00fh,004h,001h,000h,078h,001h,091h,069h,002h,001h,00fh,002h	; 6892  .h......x..i....
	defb 000h,000h,078h,002h,002h,06ah,003h,002h,00dh,004h,000h,000h,078h,001h,071h,06bh	; 68a2  ..x..j......x.qk
	defb 0a5h,088h,004h,08dh,010h,002h,029h,0e3h,02ch,027h,02ah,029h,02ch,027h,029h,02ch	; 68b2  ......).,'*),'),
	defb 027h,02ah,029h,02ch,027h,081h,010h,0b8h,068h,02eh,031h,02ch,030h,02eh,031h,02ch	; 68c2  '*),'...h.1,0.1,
	defb 02eh,031h,02ch,030h,02eh,031h,02ch,029h,02ch,027h,02ah,029h,02ch,027h,029h,02ch	; 68d2  .1,0.1,),'*),'),
	defb 027h,02ah,029h,02ch,027h,08dh,010h,006h,000h,0e9h,000h,0edh,081h,010h,0eah,068h	; 68e2  '*),'..........h
	defb 000h,0e9h,029h,0e3h,02ch,027h,02ah,029h,02ch,08dh,010h,003h,029h,0e3h,02ch,027h	; 68f2  ..).,'*),...).,'
	defb 02ah,029h,02ch,027h,029h,02ch,027h,02ah,029h,02ch,027h,081h,010h,0feh,068h,08dh	; 6902  *),'),'*),'...h.
	defb 010h,004h,000h,0edh,000h,0e9h,081h,010h,014h,069h,000h,0edh,000h,02ch,0e3h,02bh	; 6912  .........i...,.+
	defb 02ah,029h,028h,027h,026h,025h,024h,023h,022h,021h,020h,01fh,01eh,01dh,01ch,01bh	; 6922  *)('&%$#"! .....
	defb 01ah,019h,018h,011h,0e0h,01bh,08dh,010h,002h,029h,0e3h,02ch,027h,02ah,029h,02ch	; 6932  .........).,'*),
	defb 027h,029h,02ch,027h,02ah,029h,02ch,027h,081h,010h,03bh,069h,02eh,031h,02ch,030h	; 6942  '),'*),'..;i.1,0
	defb 02eh,031h,02ch,02eh,031h,02ch,030h,02eh,031h,02ch,08dh,010h,002h,029h,0e3h,02ch	; 6952  .1,.1,0.1,...).,
	defb 027h,02ah,029h,02ch,027h,029h,02ch,027h,02ah,029h,02ch,027h,081h,010h,05fh,069h	; 6962  '*),'),'*),'.._i
	defb 019h,01ah,01bh,01ch,01dh,01eh,01fh,020h,021h,022h,023h,024h,025h,026h,027h,028h	; 6972  ....... !"#$%&'(
	defb 029h,02ah,02bh,02ch,02dh,02eh,02fh,030h,031h,032h,033h,034h,080h,0b2h,068h,0a5h	; 6982  )*+,-./01234..h.
	defb 088h,004h,08dh,010h,004h,035h,0e3h,036h,035h,036h,035h,036h,035h,036h,035h,036h	; 6992  .....5.656565656
	defb 035h,036h,035h,036h,081h,010h,097h,069h,08dh,010h,006h,000h,0edh,000h,0e9h,081h	; 69a2  5656...i........
	defb 010h,0adh,069h,000h,035h,0e3h,036h,035h,036h,035h,036h,08dh,010h,003h,035h,0e3h	; 69b2  ..i.5.65656...5.
	defb 036h,035h,036h,035h,036h,035h,036h,035h,036h,035h,036h,035h,036h,081h,010h,0c0h	; 69c2  6565656565656...
	defb 069h,08dh,010h,007h,000h,0edh,000h,0e9h,081h,010h,0d6h,069h,08dh,010h,005h,035h	; 69d2  i..........i...5
	defb 0e3h,036h,035h,036h,035h,036h,035h,036h,035h,036h,035h,036h,035h,036h,081h,010h	; 69e2  .6565656565656..
	defb 0e1h,069h,08dh,010h,002h,000h,0edh,000h,0e9h,081h,010h,0f7h,069h,080h,091h,069h	; 69f2  .i..........i..i
	defb 0a5h,088h,002h,08dh,010h,002h,011h,0e3h,011h,011h,020h,01eh,011h,011h,011h,01eh	; 6a02  .......... .....
	defb 01dh,011h,011h,01eh,020h,081h,010h,008h,06ah,016h,016h,016h,025h,024h,016h,016h	; 6a12  .... ...j...%$..
	defb 016h,024h,022h,016h,016h,024h,025h,011h,011h,011h,020h,01eh,011h,011h,011h,01eh	; 6a22  .$"..$%... .....
	defb 01dh,011h,011h,01eh,020h,08dh,010h,002h,016h,0e3h,02eh,02ch,016h,02ch,02ah,016h	; 6a32  .... ......,.,*.
	defb 02ah,029h,016h,029h,027h,016h,027h,081h,010h,03ah,06ah,016h,022h,018h,024h,019h	; 6a42  *).)'.'..:j.".$.
	defb 025h,01bh,027h,01dh,029h,02ah,029h,01dh,029h,02ah,029h,016h,022h,018h,024h,019h	; 6a52  %.'.)*).)*).".$.
	defb 025h,01bh,027h,01dh,029h,02ah,029h,01dh,029h,02ah,029h,022h,02eh,021h,02dh,020h	; 6a62  %.'.)*).)*)".!- 
	defb 02ch,01fh,02bh,01eh,02ah,02ch,02ah,01eh,02ah,02ch,02ah,022h,02eh,021h,02dh,020h	; 6a72  ,.+.*,*.*,*".!- 
	defb 02ch,01fh,02bh,01eh,02ah,02ch,02ah,01eh,02ah,02ch,02ah,011h,011h,01dh,01eh,011h	; 6a82  ,.+.*,*.*,*.....
	defb 020h,011h,01eh,011h,011h,01dh,01eh,011h,020h,011h,01eh,01dh,01bh,019h,018h,08dh	; 6a92   ....... .......
	defb 010h,002h,011h,0e3h,011h,011h,025h,024h,011h,011h,011h,024h,023h,011h,011h,024h	; 6aa2  ......%$...$#..$
	defb 025h,081h,010h,0a4h,06ah,022h,035h,022h,033h,031h,022h,035h,022h,033h,031h,021h	; 6ab2  %...j"5"31"5"31!
	defb 02dh,022h,02eh,022h,036h,035h,022h,035h,033h,022h,033h,031h,022h,031h,030h,022h	; 6ac2  -"."65"53"31"10"
	defb 022h,031h,030h,022h,030h,02eh,030h,022h,031h,033h,022h,036h,035h,022h,022h,036h	; 6ad2  "10"0.0"13"65""6
	defb 035h,022h,035h,033h,022h,033h,031h,022h,030h,02eh,030h,022h,022h,031h,033h,036h	; 6ae2  5"53"31"0.0""136
	defb 035h,033h,031h,022h,02eh,02dh,02eh,022h,022h,022h,02ch,022h,02ch,020h,02ah,01eh	; 6af2  531".-.""",", *.
	defb 029h,01dh,027h,01bh,025h,019h,024h,018h,022h,016h,020h,014h,01eh,012h,01dh,0e7h	; 6b02  ).'.%.$.". .....
	defb 011h,0e3h,011h,011h,01eh,020h,08dh,010h,002h,011h,0e3h,011h,011h,020h,01eh,011h	; 6b12  ..... ....... ..
	defb 011h,011h,01eh,01dh,011h,011h,01eh,020h,081h,010h,01bh,06bh,016h,016h,016h,025h	; 6b22  ....... ...k...%
	defb 024h,016h,016h,016h,024h,022h,016h,016h,024h,025h,08dh,010h,002h,011h,0e3h,011h	; 6b32  $...$"..$%......
	defb 011h,020h,01eh,011h,011h,011h,01eh,01dh,011h,011h,01eh,020h,081h,010h,03fh,06bh	; 6b42  . ......... ..?k
	defb 025h,031h,024h,030h,023h,02fh,022h,02eh,021h,02dh,020h,02ch,01fh,02bh,01eh,02ah	; 6b52  %1$0#/".!- ,.+.*
	defb 01dh,029h,01ch,028h,01bh,027h,01ah,026h,019h,025h,018h,024h,080h,002h,06ah,0c7h	; 6b62  .).(.'.&.%.$..j.
	defb 0e5h,0c7h,0c5h,0c7h,0e3h,0c7h,0c7h,0e2h,0c7h,0c7h,0c7h,0e5h,0c5h,080h,071h,06bh	; 6b72  ..............qk
	defb 000h,0e2h,000h,0a5h,088h,002h,08dh,010h,002h,011h,0e3h,011h,011h,020h,01eh,011h	; 6b82  ............. ..
	defb 011h,011h,01eh,01dh,011h,011h,01eh,020h,081h,010h,08bh,06bh,016h,016h,016h,025h	; 6b92  ....... ...k...%
	defb 024h,016h,016h,016h,024h,022h,016h,016h,024h,025h,011h,011h,011h,020h,01eh,011h	; 6ba2  $...$"..$%... ..
	defb 011h,011h,01eh,01dh,011h,011h,01eh,020h,08dh,010h,002h,016h,0e3h,02eh,02ch,016h	; 6bb2  ....... ......,.
	defb 02ch,02ah,016h,02ah,029h,016h,029h,027h,016h,027h,081h,010h,0bdh,06bh,016h,022h	; 6bc2  ,*.*).)'.'...k."
	defb 018h,024h,019h,025h,01bh,027h,01dh,029h,02ah,029h,01dh,029h,02ah,029h,016h,022h	; 6bd2  .$.%.'.)*).)*)."
	defb 018h,024h,019h,025h,01bh,027h,01dh,029h,02ah,029h,01dh,029h,02ah,029h,022h,02eh	; 6be2  .$.%.'.)*).)*)".
	defb 021h,02dh,020h,02ch,01fh,02bh,01eh,02ah,02ch,02ah,01eh,02ah,02ch,02ah,022h,02eh	; 6bf2  !- ,.+.*,*.*,*".
	defb 021h,02dh,020h,02ch,01fh,02bh,01eh,02ah,02ch,02ah,01eh,02ah,02ch,02ah,011h,011h	; 6c02  !- ,.+.*,*.*,*..
	defb 01dh,01eh,011h,020h,011h,01eh,011h,011h,01dh,01eh,011h,020h,011h,01eh,01dh,01bh	; 6c12  ... ....... ....
	defb 019h,018h,08dh,010h,002h,011h,0e3h,011h,011h,025h,024h,011h,011h,011h,024h,023h	; 6c22  .........%$...$#
	defb 011h,011h,024h,025h,081h,010h,027h,06ch,022h,035h,022h,033h,031h,022h,035h,022h	; 6c32  ..$%..'l"5"31"5"
	defb 033h,031h,021h,02dh,022h,02eh,022h,036h,035h,022h,035h,033h,022h,033h,031h,022h	; 6c42  31!-"."65"53"31"
	defb 031h,030h,022h,022h,031h,030h,022h,030h,02eh,030h,022h,031h,033h,022h,036h,035h	; 6c52  10""10"0.0"13"65
	defb 022h,022h,036h,035h,022h,035h,033h,022h,033h,031h,022h,030h,02eh,030h,022h,022h	; 6c62  ""65"53"31"0.0""
	defb 031h,033h,036h,035h,033h,031h,022h,02eh,02dh,02eh,022h,022h,022h,02ch,022h,02ch	; 6c72  136531".-.""",",
	defb 020h,02ah,01eh,029h,01dh,027h,01bh,025h,019h,024h,018h,022h,016h,020h,014h,01eh	; 6c82   *.).'.%.$.". ..
	defb 012h,01dh,0e7h,011h,0e3h,011h,011h,01eh,020h,08dh,010h,002h,011h,0e3h,011h,011h	; 6c92  ........ .......
	defb 020h,01eh,011h,011h,011h,01eh,01dh,011h,011h,01eh,020h,081h,010h,09eh,06ch,016h	; 6ca2   ......... ...l.
	defb 016h,016h,025h,024h,016h,016h,016h,024h,022h,016h,016h,024h,025h,08dh,010h,002h	; 6cb2  ..%$...$"..$%...
	defb 011h,0e3h,011h,011h,020h,01eh,011h,011h,011h,01eh,01dh,011h,011h,01eh,020h,081h	; 6cc2  .... ......... .
	defb 010h,0c2h,06ch,025h,031h,024h,030h,023h,02fh,022h,02eh,021h,02dh,020h,02ch,01fh	; 6cd2  ..l%1$0#/".!- ,.
	defb 02bh,01eh,02ah,01dh,029h,01ch,028h,01bh,027h,01ah,026h,019h,025h,018h,024h,080h	; 6ce2  +.*.).(.'.&.%.$.
	defb 082h,06bh	; 6cf2

; ----------------------------------------------------------------------
; DATOS son_7: Musica 7: el final
;   0x6cf4..0x6efd  (521 bytes)
DATA_son_7:
	defb 088h,057h,06dh,000h,001h,00dh,000h,001h,000h,077h,000h,080h,06dh,009h,000h,001h	; 6cf4  .Wm......w..m...
	defb 001h,00ch,009h,001h,00ch,077h,001h,080h,06dh,007h,000h,002h,001h,00dh,000h,000h	; 6d04  .....w..m.......
	defb 000h,077h,002h,0ech,06dh,002h,000h,003h,001h,00bh,000h,001h,000h,077h,003h,0eah	; 6d14  .w..m........w..
	defb 06dh,002h,000h,007h,001h,00ch,002h,000h,000h,077h,007h,0ech,06dh,00bh,000h,004h	; 6d24  m........w..m...
	defb 001h,00dh,000h,000h,000h,077h,004h,060h,06eh,00eh,000h,006h,001h,00ch,002h,000h	; 6d34  .....w.`n.......
	defb 000h,077h,006h,060h,06eh,00bh,000h,005h,001h,00fh,004h,000h,000h,077h,005h,0d6h	; 6d44  .w.`n........w..
	defb 06eh,010h,000h,004h,000h,001h,00fh,009h,002h,000h,077h,000h,080h,06dh,001h,001h	; 6d54  n.........w..m..
	defb 00dh,009h,002h,000h,077h,001h,0ech,06dh,002h,001h,00fh,004h,002h,000h,077h,002h	; 6d64  ....w..m......w.
	defb 060h,06eh,003h,002h,00fh,004h,000h,000h,077h,001h,0d6h,06eh,000h,0e7h,029h,0e4h	; 6d74  `n......w..n..).
	defb 029h,029h,02eh,0edh,030h,0e5h,031h,0e4h,035h,031h,02eh,0e7h,02ch,0e9h,030h,0e7h	; 6d84  ))..0.1.51..,.0.
	defb 033h,02ah,0e3h,02ch,02ah,0e0h,012h,02eh,0e7h,033h,0e4h,035h,031h,030h,0efh,029h	; 6d94  3*.,*....3.510.)
	defb 0e4h,029h,029h,02eh,0edh,030h,0e5h,031h,0e4h,035h,031h,02eh,0e7h,02ch,0e9h,030h	; 6da4  .))..0.1.51..,.0
	defb 0e7h,033h,031h,0e4h,030h,02eh,0e0h,010h,030h,0e4h,02eh,02ch,0e0h,010h,02eh,0efh	; 6db4  .31.0...0..,....
	defb 02eh,0e4h,02eh,02eh,036h,0edh,038h,0e5h,03ah,0e7h,036h,035h,0efh,035h,0e4h,035h	; 6dc4  ....6.8.:.65.5.5
	defb 035h,033h,0edh,035h,0e5h,036h,0e6h,035h,0e4h,033h,0e6h,031h,0e4h,030h,0efh,029h	; 6dd4  53.5.6.5.3.1.0.)
	defb 0e4h,029h,029h,080h,086h,06dh,000h,0ech,000h,0e7h,025h,0e4h,025h,025h,029h,0e6h	; 6de4  .))..m....%.%%).
	defb 029h,0e4h,02eh,0e9h,031h,0e4h,035h,031h,027h,0e6h,027h,0e4h,02ch,0e9h,027h,0e4h	; 6df4  )...1.51'.'.,.'.
	defb 02ch,027h,025h,0e9h,02ah,029h,0e5h,02eh,030h,029h,02eh,030h,025h,0e4h,025h,025h	; 6e04  ,'%.*)..0).0%.%%
	defb 029h,0e6h,029h,0e4h,02eh,0e9h,031h,0e4h,035h,031h,027h,0e6h,027h,0e4h,02ch,0e9h	; 6e14  ).)...1.51'.'.,.
	defb 027h,0e4h,02ch,027h,02ah,0e7h,02eh,0e4h,02ch,02ah,029h,0e7h,02ch,0e4h,02ah,029h	; 6e24  '.,'*...,*).,.*)
	defb 029h,0e5h,025h,029h,02eh,029h,025h,029h,02eh,02eh,031h,02eh,031h,02eh,031h,02eh	; 6e34  ).%).)%)..1.1.1.
	defb 031h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ah,02fh,02ah,02fh,02ah,02fh,02ah	; 6e44  1,0,0,0,0*/*/*/*
	defb 02fh,02dh,030h,02dh,030h,02dh,030h,02dh,030h,080h,0f2h,06dh,000h,0e9h,016h,0e7h	; 6e54  /-0-0-0-0..m....
	defb 01dh,016h,0e5h,000h,016h,0e4h,01dh,016h,014h,0e7h,01bh,014h,0e5h,000h,014h,0e4h	; 6e64  ................
	defb 01bh,014h,012h,0e7h,019h,012h,0e5h,000h,012h,0e4h,019h,012h,011h,0e7h,018h,011h	; 6e74  ................
	defb 0e5h,000h,011h,0e4h,018h,011h,016h,0e7h,01dh,016h,0e5h,000h,016h,0e4h,01dh,016h	; 6e84  ................
	defb 014h,0e7h,01bh,014h,0e5h,000h,014h,0e4h,01bh,014h,012h,0e7h,019h,012h,0e5h,000h	; 6e94  ................
	defb 012h,0e4h,019h,012h,016h,0e7h,01dh,016h,0e5h,000h,016h,0e4h,01dh,016h,01eh,0e5h	; 6ea4  ................
	defb 01eh,01eh,019h,01eh,019h,019h,01eh,019h,019h,019h,014h,019h,014h,014h,019h,017h	; 6eb4  ................
	defb 017h,017h,012h,017h,012h,012h,017h,01dh,01dh,01dh,018h,01dh,018h,018h,01dh,080h	; 6ec4  ................
	defb 062h,06eh,0c5h,0e4h,0c5h,0c5h,0c5h,0e7h,0c5h,0c5h,0c5h,0e4h,0c5h,0c5h,0c5h,0e7h	; 6ed4  bn..............
	defb 0c5h,0c5h,0c5h,0e4h,0c5h,0c5h,0c5h,0e7h,0c5h,0c5h,0c5h,0e4h,0c5h,0c5h,0c5h,0e7h	; 6ee4  ................
	defb 0c5h,0c5h,0c5h,0e4h,0c5h,0c5h,080h,0dah,06eh	; 6ef4  ........n

; ----------------------------------------------------------------------
; DATOS son_8: Musica 8: Nesty Ruba
;   0x6efd..0x71d2  (725 bytes)
DATA_son_8:
	defb 088h,060h,06fh,000h,001h,00eh,009h,001h,000h,091h,000h,081h,06fh,007h,000h,001h	; 6efd  .`o.........o...
	defb 001h,00dh,009h,000h,00ch,091h,001h,081h,06fh,00bh,000h,007h,001h,00eh,009h,000h	; 6f0d  ........o.......
	defb 000h,091h,007h,07fh,06fh,002h,000h,002h,001h,00eh,009h,001h,000h,091h,002h,0abh	; 6f1d  ....o...........
	defb 070h,012h,000h,003h,001h,00bh,002h,001h,00ch,091h,003h,0abh,070h,012h,000h,004h	; 6f2d  p...........p...
	defb 001h,00eh,004h,000h,000h,091h,004h,0fch,070h,00eh,000h,006h,001h,00dh,002h,000h	; 6f3d  ........p.......
	defb 00ch,091h,006h,0fch,070h,00bh,000h,005h,001h,00fh,004h,000h,000h,091h,005h,057h	; 6f4d  ....p..........W
	defb 071h,010h,000h,003h,000h,001h,00eh,001h,000h,000h,091h,000h,081h,06fh,001h,001h	; 6f5d  q............o..
	defb 00fh,004h,000h,000h,091h,001h,0abh,070h,002h,001h,00fh,004h,000h,000h,091h,002h	; 6f6d  .......p........
	defb 0fch,070h,097h,008h,08ch,039h,0e5h,038h,0e7h,000h,0e5h,000h,038h,000h,000h,039h	; 6f7d  .p...9.8....8..9
	defb 038h,0e7h,000h,0e5h,000h,03ch,000h,037h,039h,038h,0e7h,000h,0e5h,000h,038h,000h	; 6f8d  8....<.798....8.
	defb 000h,039h,038h,0e7h,000h,0e5h,000h,000h,000h,000h,03bh,0e5h,03ah,0e7h,000h,0e5h	; 6f9d  .98.......;.:...
	defb 000h,03ah,000h,000h,03bh,03ah,0e7h,000h,0e5h,000h,03dh,000h,038h,03bh,03ah,0e7h	; 6fad  .:..;:....=.8;:.
	defb 000h,0e5h,000h,03ah,000h,000h,03bh,03ah,0e7h,000h,0e5h,000h,000h,000h,000h,033h	; 6fbd  ...:..;:.......3
	defb 0e2h,035h,036h,03ah,0e5h,039h,0efh,03ch,0e5h,03bh,035h,03ah,039h,0e9h,04ah,0e3h	; 6fcd  .56:.9.<.;5:9.J.
	defb 047h,044h,041h,047h,044h,041h,03eh,044h,041h,03eh,03bh,041h,03eh,03bh,038h,03eh	; 6fdd  GDAGDA>DA>;A>;8>
	defb 03bh,038h,035h,03bh,038h,035h,032h,038h,035h,032h,02fh,035h,032h,02fh,02ch,035h	; 6fed  ;85;852852/52/,5
	defb 0e2h,036h,038h,03ch,0e5h,03bh,0efh,036h,0e5h,03ch,039h,036h,03ah,039h,036h,039h	; 6ffd  .68<.;.6.<96:969
	defb 036h,035h,036h,034h,033h,02ah,0e3h,02dh,02ch,02fh,02eh,031h,030h,032h,031h,034h	; 700d  65643*.-,/.10214
	defb 033h,036h,035h,037h,036h,039h,03ch,03bh,0e0h,00fh,02eh,0e3h,02fh,031h,02eh,02fh	; 701d  365769<;..../1./
	defb 031h,02eh,02fh,031h,02eh,02fh,031h,02eh,02fh,031h,032h,031h,034h,033h,031h,034h	; 702d  1./1./1./1214314
	defb 033h,031h,034h,033h,031h,034h,033h,031h,034h,033h,031h,03bh,03ah,039h,038h,037h	; 703d  31431431431;:987
	defb 036h,035h,034h,033h,032h,031h,030h,02fh,02eh,02dh,02ch,02bh,02ah,02bh,02ch,02dh	; 704d  6543210/.-,+*+,-
	defb 02eh,02fh,030h,031h,032h,033h,034h,035h,036h,037h,038h,03ch,0e5h,03bh,0efh,000h	; 705d  ./012345678<.;..
	defb 0e5h,03bh,0e3h,03dh,03ch,03bh,038h,03bh,039h,036h,035h,036h,037h,038h,039h,03bh	; 706d  .;.=<;8;9656789;
	defb 03ah,03dh,03bh,03ah,039h,038h,037h,036h,035h,034h,033h,032h,031h,032h,033h,034h	; 707d  :=;:987654321234
	defb 035h,036h,037h,038h,039h,03ah,03bh,03ch,03dh,039h,03ch,03bh,03ah,03ch,03bh,03ah	; 708d  56789:;<=9<;:<;:
	defb 03ch,03bh,083h,001h,039h,0ebh,03ch,037h,038h,083h,000h,080h,0a7h,06fh,0a5h,088h	; 709d  <;..9.<78....o..
	defb 001h,083h,041h,02fh,0e5h,02eh,0e7h,000h,0e5h,000h,02eh,000h,000h,02fh,02eh,0e7h	; 70ad  ..A/........./..
	defb 000h,0e5h,000h,030h,000h,02bh,02fh,02eh,0e7h,000h,0e5h,000h,02eh,000h,000h,02fh	; 70bd  ...0.+/......../
	defb 02eh,0e7h,000h,0e5h,000h,000h,000h,000h,032h,031h,0e7h,000h,0e5h,000h,031h,000h	; 70cd  ........21....1.
	defb 000h,032h,031h,0e7h,000h,0e5h,000h,031h,000h,035h,032h,031h,0e7h,000h,0e5h,000h	; 70dd  .21....1.521....
	defb 031h,000h,000h,032h,031h,0e7h,000h,0e5h,000h,000h,000h,000h,080h,0abh,070h,0a5h	; 70ed  1..21.........p.
	defb 088h,004h,08dh,010h,004h,023h,0e5h,022h,0e7h,022h,0e5h,022h,022h,022h,022h,081h	; 70fd  .....#."."."""".
	defb 010h,002h,071h,08dh,010h,004h,026h,0e5h,025h,0e7h,025h,0e5h,025h,025h,025h,025h	; 710d  ..q...&.%.%.%%%%
	defb 081h,010h,013h,071h,0a5h,088h,002h,08dh,010h,004h,022h,0e3h,025h,023h,024h,022h	; 711d  ...q......".%#$"
	defb 025h,023h,024h,022h,025h,023h,024h,022h,025h,023h,024h,081h,010h,027h,071h,08dh	; 712d  %#$"%#$"%#$..'q.
	defb 010h,004h,025h,0e3h,028h,026h,027h,025h,028h,026h,027h,025h,028h,026h,027h,025h	; 713d  ..%.(&'%(&'%(&'%
	defb 028h,026h,027h,081h,010h,03fh,071h,080h,0fch,070h,0a5h,088h,004h,08dh,010h,004h	; 714d  (&'..?q..p......
	defb 015h,0e5h,014h,0e7h,014h,0e5h,014h,014h,014h,014h,081h,010h,05dh,071h,08dh,010h	; 715d  ............]q..
	defb 004h,019h,0e5h,018h,0e7h,018h,0e5h,018h,018h,018h,018h,081h,010h,06eh,071h,080h	; 716d  .............nq.
	defb 057h,071h,08dh,010h,003h,0c7h,0e3h,0c7h,0c7h,0c7h,0c5h,0c7h,0c7h,0c7h,0c7h,0c7h	; 717d  Wq..............
	defb 0c7h,0c7h,0c5h,0c7h,0c7h,0c7h,081h,010h,082h,071h,0c7h,0c7h,0c7h,0c7h,0c5h,0c7h	; 718d  .........q......
	defb 0c7h,0c7h,0c5h,0c5h,0c5h,0c5h,0c5h,0c5h,0c5h,0c5h,08dh,010h,003h,0c7h,0e3h,0c7h	; 719d  ................
	defb 0c7h,0c7h,0c5h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c5h,0c7h,0c7h,0c7h,081h,010h	; 71ad  ................
	defb 0aah,071h,0c7h,0c7h,0c7h,0c7h,0c5h,0c7h,0c7h,0c7h,0c5h,0c5h,0c5h,0c5h,0c5h,0c5h	; 71bd  .q..............
	defb 0c5h,0c5h,080h,07fh,071h	; 71cd

; ----------------------------------------------------------------------
; DATOS son_16: Ruido 16: el golpe al monstruo
;   0x71d2..0x7200  (46 bytes)
DATA_son_16:
	defb 081h,0e1h,071h,008h,003h,00fh,000h,000h,000h,000h,008h,0ech,071h,00bh,005h,001h	; 71d2  ..q.........q...
	defb 008h,001h,00fh,000h,000h,000h,000h,001h,0ech,071h,08fh,01fh,093h,080h,010h,094h	; 71e2  .........q......
	defb 048h,025h,0e3h,000h,0e3h,090h,003h,08eh,01ch,094h,0c4h,00dh,0e5h,082h	; 71f2  H%............

; ----------------------------------------------------------------------
; DATOS son_23: Ruido 23: el golpe al heroe
;   0x7200..0x722c  (44 bytes)
DATA_son_23:
	defb 081h,00fh,072h,008h,003h,00fh,000h,000h,000h,000h,008h,01ah,072h,00dh,005h,001h	; 7200  ..r.........r...
	defb 008h,003h,00fh,005h,000h,000h,000h,001h,01ah,072h,08fh,01fh,094h,0c4h,00dh,0e5h	; 7210  .........r......
	defb 08fh,008h,00dh,0e5h,082h,08fh,017h,08eh,002h,005h,0e6h,082h	; 7220  ............

; ----------------------------------------------------------------------
; DATOS son_17: Ruido 17: un hechizo
;   0x722c..0x7266  (58 bytes)
DATA_son_17:
	defb 081h,03bh,072h,008h,001h,00dh,000h,000h,004h,000h,008h,046h,072h,005h,000h,001h	; 722c  .;r........Fr...
	defb 008h,001h,00fh,000h,000h,000h,000h,001h,046h,072h,094h,0c3h,08dh,010h,008h,022h	; 723c  ........Fr....."
	defb 0e2h,01bh,0e4h,08ah,001h,089h,006h,081h,010h,04bh,072h,093h,080h,060h,08dh,010h	; 724c  .........Kr..`..
	defb 004h,022h,0e2h,01bh,0e4h,081h,010h,05dh,072h,082h	; 725c  .".....]r.

; ----------------------------------------------------------------------
; DATOS son_18: Ruido 18: un cofre o un pebetero
;   0x7266..0x7293  (45 bytes)
DATA_son_18:
	defb 081h,075h,072h,008h,001h,00fh,000h,000h,008h,000h,008h,08ah,072h,00ah,000h,002h	; 7266  .ur.........r...
	defb 007h,001h,00fh,000h,000h,000h,000h,001h,08ah,072h,008h,001h,00fh,000h,000h,0fdh	; 7276  .........r......
	defb 000h,002h,08ah,072h,094h,042h,01bh,0e3h,094h,0c3h,01bh,0e4h,082h	; 7286  ...r.B.......

; ----------------------------------------------------------------------
; DATOS son_19: Ruido 19: una puerta
;   0x7293..0x72d4  (65 bytes)
DATA_son_19:
	defb 081h,0a2h,072h,008h,001h,00fh,000h,000h,000h,000h,008h,0b7h,072h,00dh,000h,002h	; 7293  ..r.........r...
	defb 007h,001h,00fh,000h,000h,000h,000h,001h,0b7h,072h,008h,002h,00fh,000h,000h,000h	; 72a3  .........r......
	defb 000h,002h,0b7h,072h,094h,042h,093h,080h,010h,08fh,00ch,08eh,002h,022h,0e2h,022h	; 72b3  ...r.B......."."
	defb 0e3h,08eh,001h,094h,000h,08dh,010h,00ch,00dh,0e4h,089h,0ffh,081h,010h,0cbh,072h	; 72c3  ...............r
	defb 082h	; 72d3

; ----------------------------------------------------------------------
; DATOS son_20: Ruido 20: un fallo
;   0x72d4..0x72f9  (37 bytes)
DATA_son_20:
	defb 081h,0e3h,072h,008h,001h,00fh,000h,000h,000h,000h,008h,0eeh,072h,003h,000h,001h	; 72d4  ..r.........r...
	defb 008h,001h,00fh,000h,000h,000h,000h,001h,0eeh,072h,094h,041h,03dh,0e4h,025h,033h	; 72e4  .........r.A=.%3
	defb 01bh,031h,02ah,01dh,082h	; 72f4

; ----------------------------------------------------------------------
; DATOS son_21: Ruido 21: huir
;   0x72f9..0x7320  (39 bytes)
DATA_son_21:
	defb 081h,008h,073h,008h,003h,00fh,003h,000h,000h,000h,008h,013h,073h,010h,005h,001h	; 72f9  ..s.........s...
	defb 008h,003h,00fh,002h,000h,000h,000h,001h,013h,073h,08fh,01fh,016h,0e5h,0e5h,093h	; 7309  .........s......
	defb 080h,040h,0e5h,0e5h,0e5h,0e5h,082h	; 7319

; ----------------------------------------------------------------------
; DATOS son_22: Ruido 22: caerse
;   0x7320..0x7348  (40 bytes)
DATA_son_22:
	defb 081h,02fh,073h,008h,001h,00fh,000h,000h,000h,000h,008h,03ah,073h,005h,000h,001h	; 7320  ./s........:s...
	defb 008h,001h,00fh,000h,000h,000h,000h,001h,03bh,073h,099h,08dh,010h,00ch,060h,0e1h	; 7330  ........;s....`.
	defb 057h,089h,0feh,081h,010h,03eh,073h,082h	; 7340  W....>s.

; ----------------------------------------------------------------------
; DATOS son_24: Ruido 24: ataca el heroe
;   0x7348..0x7370  (40 bytes)
DATA_son_24:
	defb 081h,057h,073h,008h,001h,00fh,000h,000h,000h,000h,008h,062h,073h,005h,000h,001h	; 7348  .Ws........bs...
	defb 008h,001h,00fh,000h,000h,000h,000h,001h,062h,073h,094h,0c6h,08dh,010h,003h,033h	; 7358  ........bs.....3
	defb 0e4h,089h,007h,081h,010h,067h,073h,082h	; 7368  .....gs.

; ----------------------------------------------------------------------
; DATOS son_25: Ruido 25: ataca el monstruo
;   0x7370..0x7398  (40 bytes)
DATA_son_25:
	defb 081h,07fh,073h,008h,001h,00fh,000h,000h,000h,000h,008h,08ah,073h,005h,000h,001h	; 7370  ..s.........s...
	defb 008h,001h,00fh,000h,000h,000h,000h,001h,08ah,073h,094h,044h,08dh,010h,004h,057h	; 7380  .........s.D...W
	defb 0e3h,089h,0f9h,081h,010h,08fh,073h,082h	; 7390  ......s.

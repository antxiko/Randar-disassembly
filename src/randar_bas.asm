; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - RANDAR.BAS: el logotipo y la musica, 39 lineas
; Es el fichero RANDAR.BAS. El mismo programa, solo en texto: src/randar.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A     cuentas; el numero al azar; el dato que se lee
;   I     cuentas

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; Firma: 1989, KEMSX, "Randa no bouken"
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,020h,020h,020h,031h,039h,038h,039h,020h,02fh,020h,04bh,045h,04dh,053h,058h	;8005   '   1989 / KEMSX
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8018   20
	defb 03ah,08fh,0e6h,020h,020h,052h,041h,04eh,044h,041h,020h,04eh,04fh,020h,042h,04fh,055h,04bh,045h,04eh	;801c   '  RANDA NO BOUKEN
	defb 000h
l20_fin:

; FBB1 es BASROM: con un 1, CTRL+STOP ya no corta el programa
l30:	defw l30_fin,30		;8031   30
	defb 098h,020h,00ch,0b1h,0fbh,02ch,012h	;8035   POKE &HFBB1,1
	defb 000h
l30_fin:

; SCREEN 5 con sprites de 16 x 16; el canal 1 escribe letras en la pantalla grafica
l40:	defw l40_fin,40		;803d   40
	defb 0c5h,020h,016h,02ch,013h	;8041   SCREEN 5,2
	defb 000h
l40_fin:
l50:	defw l50_fin,50		;8047   50
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;804b   OPEN "GRP:" AS#1
	defb 000h
l50_fin:
l60:	defw l60_fin,60		;8059   60
	defb 0bdh,020h,00fh,00fh,02ch,011h,02ch,011h,03ah	;805d   COLOR 15,0,0:
	defb 09fh	;8066   CLS
	defb 000h
l60_fin:

; Limpia las cuatro paginas de la VRAM
l70:	defw l70_fin,70		;8068   70
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,014h	;806c   FOR I=1 TO 3
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;8076   80
	defb 0d2h,050h,041h,047h,045h,02ch,049h,03ah	;807a   SETPAGE,I:
	defb 09fh	;8082   CLS
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;8084   90
	defb 083h,03ah	;8088   NEXT:
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;808a   SETPAGE,0
	defb 000h
l90_fin:

; Carga el motor de musica: se instala en una ranura con memoria y aniade cuatro ordenes al BASIC (_SOUT, _MGSND, _PSGINT y _CLRSD). _PSGINT sin numero busca un chip de FM
l100:	defw l100_fin,100		;8092   100
	defb 0cfh,020h,022h,042h,053h,052h,041h,04eh,044h,02eh,04fh,042h,04ah,022h,02ch,052h	;8096   BLOAD "BSRAND.OBJ",R
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;80a7   110
	defb 05fh,050h,053h,047h,049h,04eh,054h	;80ab   _PSGINT
	defb 000h
l110_fin:

; _MGSND(7): cambia las letras de la BIOS por las del propio motor
l120:	defw l120_fin,120		;80b3   120
	defb 05fh,04dh,047h,053h,04eh,044h,028h,018h,029h	;80b7   _MGSND(7)
	defb 000h
l120_fin:

; Un momento por si se pulsa el boton: se salta el logotipo
l130:	defw l130_fin,130		;80c1   130
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,014h	;80c5   FOR I=1 TO 20
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;80d0   140
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;80d4   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,040h,001h	;80e5    320
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;80ea   150
	defb 083h	;80ee   NEXT
	defb 000h
l150_fin:

; El logotipo: cinco sprites que entran en espiral (SIN.BIN, con su camino en SIN.DAT)
l160:	defw l160_fin,160		;80f0   160
	defb 0cfh,022h,053h,049h,04eh,02eh,042h,049h,04eh,022h	;80f4   BLOAD"SIN.BIN"
	defb 000h
l160_fin:
l170:	defw l170_fin,170		;80ff   170
	defb 0cfh,022h,053h,049h,04eh,02eh,044h,041h,054h,022h	;8103   BLOAD"SIN.DAT"
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;810e   180
	defb 097h,0ddh,0efh,00ch,000h,0a0h	;8112   DEFUSR=&HA000
	defb 000h
l180_fin:
l190:	defw l190_fin,190		;8119   190
	defb 041h,0efh,0ddh,028h,011h,029h	;811d   A=USR(0)
	defb 000h
l190_fin:

; "PRESENTS" aparece poco a poco en amarillo y se queda un rato
l200:	defw l200_fin,200		;8124   200
	defb 0bdh,0efh,028h,00fh,00ah,02ch,011h,02ch,011h,02ch,011h,029h,03ah	;8128   COLOR=(10,0,0,0):
	defb 0bdh,020h,00fh,00ah	;8135   COLOR 10
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;813a   210
	defb 0c2h,028h,00fh,060h,02ch,00fh,073h,029h,03ah	;813e   PSET(96,115):
	defb 091h,023h,012h,02ch,022h,050h,052h,045h,053h,045h,04eh,054h,053h,022h	;8147   PRINT#1,"PRESENTS"
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;8156   220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;815a   FOR I=1 TO 7:
	defb 0bdh,0efh,028h,00fh,00ah,02ch,049h,02ch,049h,02ch,011h,029h,03ah	;8164   COLOR=(10,I,I,0):
	defb 083h	;8171   NEXT
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;8173   230
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;8177   FOR I=1 TO 500:
	defb 083h	;8183   NEXT
	defb 000h
l230_fin:

; Se apaga todo y se borra
l240:	defw l240_fin,240		;8185   240
	defb 082h,020h,049h,0efh,018h,020h,0d9h,020h,011h,020h,0dch,0f2h,012h	;8189   FOR I=7 TO 0 STEP-1
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;8197   250
	defb 0bdh,0efh,028h,00fh,00fh,02ch,049h,02ch,049h,02ch,049h,029h	;819b   COLOR=(15,I,I,I)
	defb 000h
l250_fin:
l260:	defw l260_fin,260		;81a8   260
	defb 0bdh,0efh,028h,00fh,00ah,02ch,049h,02ch,049h,02ch,011h,029h	;81ac   COLOR=(10,I,I,0)
	defb 000h
l260_fin:
l270:	defw l270_fin,270		;81b9   270
	defb 083h	;81bd   NEXT
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;81bf   280
	defb 09fh	;81c3   CLS
	defb 000h
l280_fin:

; Quita los seis sprites
l290:	defw l290_fin,290		;81c5   290
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;81c9   FOR I=0 TO 5
	defb 000h
l290_fin:
l300:	defw l300_fin,300		;81d3   300
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h	;81d7   PUTSPRITE I,(0,215)
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;81e3   310
	defb 083h	;81e7   NEXT
	defb 000h
l310_fin:

; Deja sitio para el mapa desde D000 y dos ficheros abiertos a la vez
l320:	defw l320_fin,320		;81e9   320
	defb 0bdh,020h,00fh,00fh	;81ed   COLOR 15
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;81f2   330
	defb 092h,020h,00fh,064h,02ch,00ch,000h,0d0h	;81f6   CLEAR 100,&HD000
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;81ff   340
	defb 0cdh,0b7h,0efh,013h	;8203   MAXFILES=2
	defb 000h
l340_fin:

; El disco en memoria de MSX2 (MEM:), de 1 KB: por ahi se pasan los datos de un programa a otro
l350:	defw l350_fin,350		;8208   350
	defb 05fh,04dh,045h,04dh,049h,04eh,049h,028h,01ch,0ffh,003h,029h	;820c   _MEMINI(1023)
	defb 000h
l350_fin:

; Las casillas del mapa, a la pagina 2 de la VRAM
l360:	defw l360_fin,360		;8219   360
	defb 0d6h,022h,04dh,041h,050h,02eh,044h,041h,054h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,013h	;821d   COPY"MAP.DAT" TO (0,0),2
	defb 000h
l360_fin:

; Con ESC apretado: _MGSND(5), sin musica en todo el juego
l370:	defw l370_fin,370		;8232   370
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,01bh,029h,020h,0dah	;8236   IF INKEY$=CHR$(27) THEN
	defb 020h,05fh,04dh,047h,053h,04eh,044h,028h,016h,029h	;8242    _MGSND(5)
	defb 000h
l370_fin:

; Con P apretada: _PSGINT(0), la musica sale por el PSG aunque haya chip de FM
l380:	defw l380_fin,380		;824d   380
	defb 08bh,020h,0ech,0efh,022h,050h,022h,020h,0f7h,020h,0ech,0efh,022h,070h,022h,020h,0dah	;8251   IF INKEY$="P" OR INKEY$="p" THEN
	defb 020h,05fh,050h,053h,047h,049h,04eh,054h,028h,011h,029h	;8262    _PSGINT(0)
	defb 000h
l380_fin:

; A la pantalla de titulo
l390:	defw l390_fin,390		;826e   390
	defb 08ah,020h,022h,054h,049h,054h,04ch,045h,02eh,042h,041h,053h,022h	;8272   RUN "TITLE.BAS"
	defb 000h
l390_fin:

; No hay mas lineas
	defw 00000h		;8280

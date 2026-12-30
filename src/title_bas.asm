; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - TITLE.BAS: el titulo y las partidas guardadas, 186 lineas
; Es el fichero TITLE.BAS. El mismo programa, solo en texto: src/title.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A     cuentas; el numero al azar; el dato que se lee
;   A$    el mensaje que se va a escribir, o el programa al que se va
;   AN$   el numero del fichero elegido
;   B     cuentas; lo que se resta a los MP
;   B$    una letra o un rotulo
;   C     cuentas; un color
;   GX    el ultimo pueblo donde se guardo: alli se aparece al morir
;   HP()  el heroe: 0 nivel, 1 HP, 2 MP, 3 fuerza, 4 rapidez, 5 ataque, 6 defensa, 7 y 8 maximos, 9 dinero, 10 experiencia, 11 espada, 12 armadura, 13 escudo
;   I     cuentas
;   IH    un cero que no lee nadie
;   IV()  la bolsa, diez huecos: 1 hierba, 2 pergamino, 3 perfume, 4 vino, 5 orbe, 6 emblema, 7 espejo
;   J     cuentas; el hueco de la bolsa
;   KK    la tecla, en numero
;   KK$   la tecla
;   MM$   el nombre que se teclea
;   MO    las joyas ganadas
;   MP    la casilla del mapa que se pinta
;   NA$   el nombre del jugador
;   NA$() los nombres de las cuatro partidas
;   NA()  1 si existe ese fichero
;   Q     la opcion elegida; en una pelea, que monstruo del renglon
;   S     el cursor o el mando; al azar, si se falla
;   W     cuantos hay en la lista; en el titulo, la opcion
;   X     donde se escribe o se pinta: columna
;   XY    la casilla del heroe: su direccion en el mapa, desde D000
;   Y     donde se escribe o se pinta: fila

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; Pantalla de titulo, partidas guardadas y pantalla de juego
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,0c0h,0b2h,0c4h,0d9h	;8005   '●●●●    タイトル
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8015   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h	;8019   '●●●●
	defb 000h
l20_fin:
l30:	defw l30_fin,30		;8021   30
	defb 03ah,08fh,0e6h,085h,085h,085h,085h	;8025   '●●●●
	defb 000h
l30_fin:
l40:	defw l40_fin,40		;802d   40
	defb 0b0h,022h,047h,052h,050h,03ah,022h,041h,053h,023h,012h	;8031   OPEN"GRP:"AS#1
	defb 000h
l40_fin:

; Mira cuales de los cuatro ficheros RPG1 a RPG4 existen: NA$() se queda el nombre y NA() un 1. Si falta uno, el error lleva a la 120
l50:	defw l50_fin,50		;803d   50
	defb 095h,020h,0a6h,020h,089h,020h,00eh,078h,000h	;8041   ON ERROR GOTO 120
	defb 000h
l50_fin:
l60:	defw l60_fin,60		;804b   60
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,015h	;804f   FOR I=1 TO 4
	defb 000h
l60_fin:
l70:	defw l70_fin,70		;8059   70
	defb 041h,024h,0efh,0ffh,083h,028h,0ffh,093h,028h,049h,029h,02ch,013h,02ch,012h,029h	;805d   A$=MID$(STR$(I),2,1)
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;806e   80
	defb 0b0h,020h,022h,052h,050h,047h,022h,0f1h,041h,024h,0f1h,022h,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h	;8072   OPEN "RPG"+A$+".DAT" FOR INPUT AS#2
	defb 023h,013h	;808a
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;808d   90
	defb 085h,023h,013h,02ch,04eh,041h,024h,028h,049h,029h	;8091   INPUT#2,NA$(I)
	defb 000h
l90_fin:
l100:	defw l100_fin,100		;809c   100
	defb 04eh,041h,028h,049h,029h,0efh,012h	;80a0   NA(I)=1
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;80a8   110
	defb 0b4h,023h,013h,03ah	;80ac   CLOSE#2:
	defb 083h,03ah	;80b0   NEXT:
	defb 089h,020h,00eh,082h,000h	;80b2   GOTO 130
	defb 000h
l110_fin:
l120:	defw l120_fin,120		;80b8   120
	defb 04eh,041h,028h,049h,029h,0efh,011h,03ah	;80bc   NA(I)=0:
	defb 0a7h,020h,00eh,06eh,000h	;80c4   RESUME 110
	defb 000h
l120_fin:

; Ya no recoge errores
l130:	defw l130_fin,130		;80ca   130
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h	;80ce   ON ERROR GOTO 0
	defb 000h
l130_fin:

; Los colores del titulo
l140:	defw l140_fin,140		;80d8   140
	defb 08ch,020h,00eh,0aeh,006h,03ah	;80dc   RESTORE 1710:
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,00fh,00eh,03ah	;80e2   FOR I=2 TO 14:
	defb 087h,020h,041h,02ch,042h,02ch,043h,03ah	;80ed   READ A,B,C:
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h,03ah	;80f5   COLOR=(I,A,B,C):
	defb 083h	;8101   NEXT
	defb 000h
l140_fin:

; Los cinco sprites: 0 el cursor, 1 el triangulo de "sigue", 2 la espada, 3 y 4 el heroe; los tres ultimos, con un color por linea
l150:	defw l150_fin,150		;8103   150
	defb 08ch,020h,00eh,0c2h,006h	;8107   RESTORE 1730
	defb 000h
l150_fin:
l160:	defw l160_fin,160		;810d   160
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,015h,03ah	;8111   FOR I=0 TO 4:
	defb 041h,024h,0efh,022h,022h,03ah	;811b   A$="":
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,020h,03ah	;8121   FOR J=1 TO 32:
	defb 087h,020h,042h,024h,03ah	;812c   READ B$:
	defb 041h,024h,0efh,041h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,042h,024h,029h,029h,03ah	;8131   A$=A$+CHR$(VAL("&H"+B$)):
	defb 083h,03ah	;8147   NEXT:
	defb 0c7h,024h,028h,049h,029h,0efh,041h,024h,03ah	;8149   SPRITE$(I)=A$:
	defb 083h	;8152   NEXT
	defb 000h
l160_fin:
l170:	defw l170_fin,170		;8154   170
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;8158   FOR I=2 TO 4:
	defb 041h,024h,0efh,022h,022h,03ah	;8162   A$="":
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,010h,03ah	;8168   FOR J=1 TO 16:
	defb 087h,020h,041h,03ah	;8173   READ A:
	defb 041h,024h,0efh,041h,024h,0f1h,0ffh,096h,028h,041h,029h,03ah	;8177   A$=A$+CHR$(A):
	defb 083h,03ah	;8183   NEXT:
	defb 0bdh,0c7h,024h,028h,049h,029h,0efh,041h,024h,03ah	;8185   COLORSPRITE$(I)=A$:
	defb 083h	;818f   NEXT
	defb 000h
l170_fin:

; HP() son los catorce numeros del jugador
l180:	defw l180_fin,180		;8191   180
	defb 086h,020h,048h,050h,028h,00fh,00dh,029h,03ah	;8195   DIM HP(13):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;819e   COLOR=(15,7,7,7):
	defb 049h,048h,0efh,011h	;81ab   IH=0
	defb 000h
l180_fin:

; Con la pantalla apagada carga el dibujo
l190:	defw l190_fin,190		;81b0   190
	defb 09fh,03ah	;81b4   CLS:
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f6h,020h,00ch,0bfh,000h	;81b6   VDP(1)=VDP(1) AND &HBF
	defb 000h
l190_fin:
l200:	defw l200_fin,200		;81c6   200
	defb 0cfh,022h,054h,049h,054h,04ch,045h,02eh,044h,041h,054h,022h,02ch,053h	;81ca   BLOAD"TITLE.DAT",S
	defb 000h
l200_fin:

; "PUSH SPACE KEY" y quien lo presenta: KEMSX, 1989
l210:	defw l210_fin,210		;81d9   210
	defb 0bdh,020h,00fh,00ch,03ah	;81dd   COLOR 12:
	defb 0c2h,028h,00fh,048h,02ch,00fh,0bbh,029h,03ah	;81e2   PSET(72,187):
	defb 091h,023h,012h,02ch,022h,050h,055h,053h,048h,020h,053h,050h,041h,043h,045h,020h,04bh,045h,059h,022h	;81eb   PRINT#1,"PUSH SPACE KEY"
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;8200   220
	defb 0bdh,020h,014h,03ah	;8204   COLOR 3:
	defb 0c2h,028h,00fh,020h,02ch,00fh,0c8h,029h,03ah	;8208   PSET(32,200):
	defb 091h,023h,012h,02ch,022h,031h,039h,038h,039h,020h,020h,050h,052h,045h,053h,045h,04eh,054h,045h,044h,020h,042h,059h,020h	;8211   PRINT#1,"1989  PRESENTED BY "
	defb 022h	;8229
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;822b   230
	defb 0bdh,020h,00fh,00eh,03ah	;822f   COLOR 14:
	defb 0c2h,028h,00fh,0b8h,02ch,00fh,0c8h,029h,03ah	;8234   PSET(184,200):
	defb 091h,023h,012h,02ch,022h,04bh,045h,04dh,053h,058h,022h,03ah	;823d   PRINT#1,"KEMSX":
	defb 0bdh,020h,00fh,00fh	;8249   COLOR 15
	defb 000h
l230_fin:

; En la pagina 1 dibuja el menu: START, CONTINUE y KILL
l240:	defw l240_fin,240		;824e   240
	defb 0d2h,050h,041h,047h,045h,02ch,012h,03ah	;8252   SETPAGE,1:
	defb 0afh,028h,011h,02ch,011h,029h,0f2h,028h,00fh,04fh,02ch,00fh,02ch,029h,02ch,00fh,00fh,02ch,042h	;825a   LINE(0,0)-(79,44),15,B
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;826e   250
	defb 0c2h,028h,00fh,00eh,02ch,015h,029h,03ah	;8272   PSET(14,4):
	defb 091h,023h,012h,02ch,022h,053h,054h,041h,052h,054h,022h,03ah	;827a   PRINT#1,"START":
	defb 0c2h,028h,00fh,00eh,02ch,00fh,013h,029h,03ah	;8286   PSET(14,19):
	defb 091h,023h,012h,02ch,022h,043h,04fh,04eh,054h,049h,04eh,055h,045h,022h	;828f   PRINT#1,"CONTINUE"
	defb 000h
l250_fin:
l260:	defw l260_fin,260		;829e   260
	defb 0c2h,028h,00fh,00eh,02ch,00fh,022h,029h,03ah	;82a2   PSET(14,34):
	defb 091h,023h,012h,02ch,022h,04bh,049h,04ch,04ch,022h	;82ab   PRINT#1,"KILL"
	defb 000h
l260_fin:

; Al lado, la lista de los cuatro ficheros con el nombre de cada partida
l270:	defw l270_fin,270		;82b6   270
	defb 0afh,028h,00fh,051h,02ch,011h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,03bh,029h,02ch,00fh,00fh,02ch,042h,03ah	;82ba   LINE(81,0)-(184,59),15,B:
	defb 059h,0efh,015h	;82cf   Y=4
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;82d3   280
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,015h,03ah	;82d7   FOR I=1 TO 4:
	defb 041h,024h,0efh,0ffh,083h,028h,0ffh,093h,028h,049h,029h,02ch,013h,02ch,012h,029h,03ah	;82e1   A$=MID$(STR$(I),2,1):
	defb 0c2h,028h,00fh,05fh,02ch,059h,029h,03ah	;82f2   PSET(95,Y):
	defb 091h,023h,012h,02ch,022h,046h,049h,04ch,045h,022h,0f1h,041h,024h,0f1h,022h,03ah,022h	;82fa   PRINT#1,"FILE"+A$+":"
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;830c   290
	defb 08bh,020h,04eh,041h,024h,028h,049h,029h,0efh,022h,022h,020h,0dah	;8310   IF NA$(I)="" THEN
	defb 020h,00eh,036h,001h	;831d    310
	defb 000h
l290_fin:
l300:	defw l300_fin,300		;8322   300
	defb 0bdh,020h,014h,03ah	;8326   COLOR 3:
	defb 0c2h,028h,00fh,08fh,02ch,059h,029h,03ah	;832a   PSET(143,Y):
	defb 091h,023h,012h,02ch,04eh,041h,024h,028h,049h,029h,03ah	;8332   PRINT#1,NA$(I):
	defb 059h,0efh,059h,0f1h,00fh,00fh,03ah	;833d   Y=Y+15:
	defb 0bdh,020h,00fh,00fh,03ah	;8344   COLOR 15:
	defb 083h,03ah	;8349   NEXT:
	defb 089h,020h,00eh,040h,001h	;834b   GOTO 320
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;8351   310
	defb 059h,0efh,059h,0f1h,00fh,00fh,03ah	;8355   Y=Y+15:
	defb 0bdh,020h,00fh,00fh,03ah	;835c   COLOR 15:
	defb 083h	;8361   NEXT
	defb 000h
l310_fin:

; Enciende la pantalla y toca la musica 1
l320:	defw l320_fin,320		;8363   320
	defb 0d2h,050h,041h,047h,045h,020h,02ch,011h	;8367   SETPAGE ,0
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;8370   330
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f7h,020h,00ch,040h,000h	;8374   VDP(1)=VDP(1) OR &H40
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;8384   340
	defb 05fh,053h,04fh,055h,054h,028h,012h,029h	;8388   _SOUT(1)
	defb 000h
l340_fin:

; "PUSH SPACE KEY" late en rojo hasta que se pulsa
l350:	defw l350_fin,350		;8391   350
	defb 082h,020h,049h,0efh,018h,020h,0d9h,020h,011h,020h,0dch,0f2h,012h,03ah	;8395   FOR I=7 TO 0 STEP-1:
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;83a3   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,072h,001h,020h	;83b4    370 
	defb 03ah,0a1h,020h,0bdh,0efh,028h,00fh,00ch,02ch,049h,02ch,011h,02ch,011h,029h,03ah	;83b9   ELSE COLOR=(12,I,0,0):
	defb 083h	;83c9   NEXT
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;83cb   360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,017h,03ah	;83cf   FOR I=1 TO 6:
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;83d9   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,072h,001h,020h	;83ea    370 
	defb 03ah,0a1h,020h,0bdh,0efh,028h,00fh,00ch,02ch,049h,02ch,011h,02ch,011h,029h,03ah	;83ef   ELSE COLOR=(12,I,0,0):
	defb 083h,03ah	;83ff   NEXT:
	defb 089h,020h,00eh,05eh,001h	;8401   GOTO 350
	defb 000h
l360_fin:

; Guarda lo que hay debajo y pone el menu
l370:	defw l370_fin,370		;8407   370
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;840b   IF INKEY$<>"" THEN
	defb 020h,00eh,072h,001h,020h	;8414    370 
	defb 03ah,0a1h,020h,0afh,028h,00fh,048h,02ch,00fh,0bbh,029h,0f2h,028h,00fh,0b8h,02ch,00fh,0c3h,029h,02ch,011h,02ch,042h,046h	;8419   ELSE LINE(72,187)-(184,195),0,BF
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;8432   380
	defb 0d6h,028h,00fh,051h,02ch,00fh,074h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,0afh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,051h	;8436   COPY(81,116)-(184,175),0 TO (81,116),1
	defb 02ch,00fh,074h,029h,02ch,012h	;844e
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;8455   390
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,04fh,02ch,00fh,02ch,029h,02ch,012h,020h,0d9h,020h,028h,00fh,051h,02ch,00fh	;8459   COPY(0,0)-(79,44),1 TO (81,116),0
	defb 074h,029h,02ch,011h	;8471
	defb 000h
l390_fin:
l400:	defw l400_fin,400		;8476   400
	defb 057h,0efh,012h,03ah	;847a   W=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,00fh,077h,029h,02ch,014h	;847e   PUTSPRITE 0,(86,119),3
	defb 000h
l400_fin:

; Elige: W = 1 START, 2 CONTINUE, 3 KILL
l410:	defw l410_fin,410		;848d   410
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;8491   FOR I=1 TO 50:
	defb 083h	;849c   NEXT
	defb 000h
l410_fin:
l420:	defw l420_fin,420		;849e   420
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;84a2   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;84b2   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;84b9    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0e0h,001h,020h	;84cb    480 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;84d0   ELSE IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0cch,001h,020h	;84e7    460 
	defb 03ah,0a1h,020h,00eh,0a4h,001h	;84ec   ELSE 420
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;84f3   430
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,057h,0eeh,012h,020h,0dah	;84f7   IF S=1 AND W>1 THEN
	defb 020h,057h,0efh,057h,0f2h,012h,03ah	;8504    W=W-1:
	defb 089h,020h,00eh,0c2h,001h	;850b   GOTO 450
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;8511   440
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,057h,0f0h,014h,020h,0dah	;8515   IF S=5 AND W<3 THEN
	defb 020h,057h,0efh,057h,0f1h,012h,020h	;8522    W=W+1 
	defb 03ah,0a1h,020h,00eh,0a4h,001h	;8529   ELSE 420
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;8530   450
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,014h,03ah	;8534   FOR J=1 TO 20:
	defb 083h,03ah	;853f   NEXT:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,00fh,077h,0f1h,028h,057h,0f2h,012h,029h,0f3h,00fh,00fh,029h,02ch,014h,03ah	;8541   PUTSPRITE 0,(86,119+(W-1)*15),3:
	defb 089h,020h,00eh,0a4h,001h	;8559   GOTO 420
	defb 000h
l450_fin:

; Con el segundo boton o RETURN, atras
l460:	defw l460_fin,460		;855f   460
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8563   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,051h,02ch,00fh,074h,029h,0f2h,028h,00fh,0a0h,02ch,00fh,0a0h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,051h	;856f   COPY(81,116)-(160,160),1 TO (81,116),0
	defb 02ch,00fh,074h,029h,02ch,011h	;8587
	defb 000h
l460_fin:
l470:	defw l470_fin,470		;858e   470
	defb 0bdh,020h,00fh,00ch,03ah	;8592   COLOR 12:
	defb 0c2h,028h,00fh,048h,02ch,00fh,0bbh,029h,03ah	;8597   PSET(72,187):
	defb 091h,023h,012h,02ch,022h,050h,055h,053h,048h,020h,053h,050h,041h,043h,045h,020h,04bh,045h,059h,022h,03ah	;85a0   PRINT#1,"PUSH SPACE KEY":
	defb 089h,020h,00eh,05eh,001h	;85b5   GOTO 350
	defb 000h
l470_fin:

; A elegir fichero
l480:	defw l480_fin,480		;85bb   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;85bf   PUTSPRITE 0,(0,215):
	defb 089h,020h,00eh,066h,003h	;85cb   GOTO 870
	defb 000h
l480_fin:

; Q = 1, partida nueva; Q = 2, seguir una
l490:	defw l490_fin,490		;85d1   490
	defb 09fh,03ah	;85d5   CLS:
	defb 0bdh,0efh,028h,00fh,00fh,02ch,011h,02ch,011h,02ch,011h,029h,03ah	;85d7   COLOR=(15,0,0,0):
	defb 095h,020h,051h,020h,089h,020h,00eh,0f4h,001h,02ch,00eh,02eh,004h	;85e4   ON Q GOTO 500,1070
	defb 000h
l490_fin:

; Pide el nombre
l500:	defw l500_fin,500		;85f2   500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,0b7h,0ach,0d7h	;85f6   '●●●●●●●●●●●●●●●●  キャラクタ トウロク
	defb 0b8h,0c0h,020h,0c4h,0b3h,0dbh,0b8h	;860e
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;8616   510
	defb 0bdh,020h,00fh,00fh	;861a   COLOR 15
	defb 000h
l510_fin:
l520:	defw l520_fin,520		;861f   520
	defb 0c2h,028h,00fh,04ch,02ch,00fh,01eh,029h,03ah	;8623   PSET(76,30):
	defb 091h,023h,012h,02ch,022h,0e5h,0efh,094h,086h,020h,092h,0fah,0e3h,098h,0e0h,0deh,09bh,092h,022h,03ah	;862c   PRINT#1,"なまえを いれてくた゛さい":
	defb 0c2h,028h,00fh,068h,02ch,00fh,05ah,029h,03ah	;8640   PSET(104,90):
	defb 091h,023h,012h,02ch,022h,001h,057h,001h,057h,001h,057h,001h,057h,001h,057h,022h,03ah	;8649   PRINT#1,"─────":
	defb 0c2h,028h,00fh,04ch,02ch,00fh,0a0h,029h,03ah	;865a   PSET(76,160):
	defb 091h,023h,012h,02ch,022h,0e5h,0efh,094h,086h,020h,092h,0fah,095h,0fch,08fh,0e0h,0f7h,020h,022h,03ah	;8663   PRINT#1,"なまえを いれおわったら ":
	defb 0c2h,028h,00fh,04ch,02ch,00fh,0ach,029h,03ah	;8677   PSET(76,172):
	defb 091h,023h,012h,02ch,022h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,022h	;8680   PRINT#1,"リターンキーを おしてくた゛さい"
	defb 000h
l520_fin:
;     Escribe tu nombre
;     Cuando hayas terminado,
;     pulsa RETURN
l530:	defw l530_fin,530		;8697   530
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,018h,03ah	;869b   FOR I=0 TO 7:
	defb 0bdh,020h,0efh,028h,00fh,00fh,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;86a5   COLOR =(15,I,I,I):
	defb 083h	;86b3   NEXT
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;86b5   540
	defb 03ah,08fh,0e6h	;86b9   '
	defb 000h
l540_fin:

; Lee el nombre tecla a tecla: hasta ocho, pero solo se ven y se guardan las cinco primeras
l550:	defw l550_fin,550		;86bd   550
	defb 04dh,04dh,024h,0efh,022h,022h	;86c1   MM$=""
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;86c8   560
	defb 04bh,04bh,024h,0efh,0ech,03ah	;86cc   KK$=INKEY$:
	defb 08bh,020h,04bh,04bh,024h,0efh,022h,022h,020h,0dah	;86d2   IF KK$="" THEN
	defb 020h,00eh,030h,002h	;86dc    560
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;86e1   570
	defb 04bh,04bh,0efh,0ffh,095h,028h,04bh,04bh,024h,029h,03ah	;86e5   KK=ASC(KK$):
	defb 08bh,020h,04bh,04bh,0efh,00fh,00dh,020h,0f6h,020h,04dh,04dh,024h,0f0h,0eeh,022h,022h,020h,0dah	;86f0   IF KK=13 AND MM$<>"" THEN
	defb 020h,00eh,076h,002h	;8703    630
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;8708   580
	defb 08bh,020h,04bh,04bh,0efh,019h,020h,0f6h,020h,0ffh,092h,028h,04dh,04dh,024h,029h,0eeh,011h,020h,0dah	;870c   IF KK=8 AND LEN(MM$)>0 THEN
	defb 020h,04dh,04dh,024h,0efh,0ffh,081h,028h,04dh,04dh,024h,02ch,0ffh,092h,028h,04dh,04dh,024h,029h,0f2h,012h,029h,03ah	;8720    MM$=LEFT$(MM$,LEN(MM$)-1):
	defb 089h,020h,00eh,058h,002h	;8737   GOTO 600
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;873d   590
	defb 08bh,020h,0ffh,092h,028h,04dh,04dh,024h,029h,0f0h,019h,020h,0f6h,020h,04bh,04bh,0eeh,00fh,020h,020h,0dah	;8741   IF LEN(MM$)<8 AND KK>32 THEN
	defb 020h,04dh,04dh,024h,0efh,04dh,04dh,024h,0f1h,04bh,04bh,024h	;8756    MM$=MM$+KK$
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;8763   600
	defb 04eh,041h,024h,0efh,0ffh,081h,028h,04dh,04dh,024h,0f1h,022h,020h,020h,020h,020h,020h,022h,02ch,016h,029h	;8767   NA$=LEFT$(MM$+"     ",5)
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;877d   610
	defb 0c2h,028h,00fh,068h,02ch,00fh,050h,029h,02ch,011h,03ah	;8781   PSET(104,80),0:
	defb 091h,020h,023h,012h,02ch,04eh,041h,024h	;878c   PRINT #1,NA$
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;8795   620
	defb 089h,020h,00eh,030h,002h	;8799   GOTO 560
	defb 000h
l620_fin:

; Quita los espacios del final y apaga el texto
l630:	defw l630_fin,630		;879f   630
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h,03ah	;87a3   FOR I=1 TO 5:
	defb 08bh,020h,0ffh,083h,028h,04eh,041h,024h,02ch,049h,02ch,012h,029h,0efh,022h,020h,022h,020h,0dah	;87ad   IF MID$(NA$,I,1)=" " THEN
	defb 020h,00eh,080h,002h,020h	;87c0    640 
	defb 03ah,0a1h,020h,083h,03ah	;87c5   ELSE NEXT:
	defb 089h,020h,00eh,08ah,002h	;87ca   GOTO 650
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;87d0   640
	defb 04eh,041h,024h,0efh,0ffh,083h,028h,04eh,041h,024h,02ch,012h,02ch,049h,0f2h,012h,029h	;87d4   NA$=MID$(NA$,1,I-1)
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;87e6   650
	defb 082h,020h,049h,0efh,018h,020h,0d9h,020h,011h,020h,0dch,0f2h,012h,03ah	;87ea   FOR I=7 TO 0 STEP-1:
	defb 0bdh,020h,0efh,028h,00fh,00fh,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;87f8   COLOR =(15,I,I,I):
	defb 083h,03ah	;8806   NEXT:
	defb 09fh	;8808   CLS
	defb 000h
l650_fin:

; Los numeros con los que se empieza: nivel 1, HP 16, MP 5, fuerza 7, rapidez 6, ataque 7, defensa 6 y 20 monedas
l660:	defw l660_fin,660		;880a   660
	defb 08ch,020h,00eh,012h,007h,03ah	;880e   RESTORE 1810:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00dh,03ah	;8814   FOR I=0 TO 13:
	defb 087h,020h,048h,050h,028h,049h,029h,03ah	;881f   READ HP(I):
	defb 083h	;8827   NEXT
	defb 000h
l660_fin:

; En la bolsa, una hierba. La casilla de salida es el pueblo 1 (D85E); MP no se usa
l670:	defw l670_fin,670		;8829   670
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h,03ah	;882d   FOR I=0 TO 3:
	defb 087h,020h,049h,056h,028h,049h,029h,03ah	;8837   READ IV(I):
	defb 083h,03ah	;883f   NEXT:
	defb 058h,059h,0efh,00ch,05eh,0d8h,03ah	;8841   XY=&HD85E:
	defb 04dh,050h,0efh,00ch,0c5h,0d7h,03ah	;8848   MP=&HD7C5:
	defb 047h,058h,0efh,00ch,05eh,0d8h	;884f   GX=&HD85E
	defb 000h
l670_fin:

; "Preparando", mientras calla la musica
l680:	defw l680_fin,680		;8856   680
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,030h,029h	;885a   _MGSND(4,128,48)
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;886a   690
	defb 09fh,03ah	;886e   CLS:
	defb 0c2h,028h,00fh,050h,02ch,00fh,050h,029h,03ah	;8870   PSET(80,80):
	defb 091h,023h,012h,02ch,022h,09ch,0deh,08dh,0fdh,0ebh,0deh,0e1h,08dh,093h,0e3h,0deh,09dh,022h	;8879   PRINT#1,"し゛ゅんひ゛ちゅうて゛す"
	defb 000h
l690_fin:
;     Preparando
l700:	defw l700_fin,700		;888c   700
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,018h,03ah	;8890   FOR I=0 TO 7:
	defb 0bdh,020h,0efh,028h,00fh,00fh,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;889a   COLOR =(15,I,I,I):
	defb 083h	;88a8   NEXT
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;88aa   710
	defb 08dh,020h,00eh,086h,006h	;88ae   GOSUB 1670
	defb 000h
l710_fin:

; Deja la partida en el disco en memoria
l720:	defw l720_fin,720		;88b4   720
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,044h,041h,054h	;88b8   '●●●●●●●●●●●●●●●●  DATA SAVE
	defb 041h,020h,053h,041h,056h,045h	;88d0
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;88d7   730
	defb 04dh,04fh,0efh,011h	;88db   MO=0
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;88e0   740
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,050h,047h,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;88e4   OPEN "MEM:RPG.DAT" FOR OUTPUT AS#2
	defb 013h	;88fc
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;88fe   750
	defb 091h,023h,013h,02ch,04eh,041h,024h	;8902   PRINT#2,NA$
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;890a   760
	defb 091h,023h,013h,02ch,048h,050h,028h,011h,029h,03bh,048h,050h,028h,012h,029h,03bh,048h,050h,028h,013h,029h,03bh,048h,050h	;890e   PRINT#2,HP(0);HP(1);HP(2);HP(3);HP(4);HP(5);HP(6);HP(7);HP(8);HP(9);HP(10);HP(11);HP(12);HP(13)
	defb 028h,014h,029h,03bh,048h,050h,028h,015h,029h,03bh,048h,050h,028h,016h,029h,03bh,048h,050h,028h,017h,029h,03bh,048h,050h	;8926
	defb 028h,018h,029h,03bh,048h,050h,028h,019h,029h,03bh,048h,050h,028h,01ah,029h,03bh,048h,050h,028h,00fh,00ah,029h,03bh,048h	;893e
	defb 050h,028h,00fh,00bh,029h,03bh,048h,050h,028h,00fh,00ch,029h,03bh,048h,050h,028h,00fh,00dh,029h	;8956
	defb 000h
l760_fin:
l770:	defw l770_fin,770		;896a   770
	defb 091h,023h,013h,02ch,049h,056h,028h,011h,029h,03bh,049h,056h,028h,012h,029h,03bh,049h,056h,028h,013h,029h,03bh,049h,056h	;896e   PRINT#2,IV(0);IV(1);IV(2);IV(3);IV(4);IV(5);IV(6);IV(7);IV(8);IV(9)
	defb 028h,014h,029h,03bh,049h,056h,028h,015h,029h,03bh,049h,056h,028h,016h,029h,03bh,049h,056h,028h,017h,029h,03bh,049h,056h	;8986
	defb 028h,018h,029h,03bh,049h,056h,028h,019h,029h,03bh,049h,056h,028h,01ah,029h	;899e
	defb 000h
l770_fin:
l780:	defw l780_fin,780		;89ae   780
	defb 091h,023h,013h,02ch,058h,059h,03bh,047h,058h,03bh,011h	;89b2   PRINT#2,XY;GX;0
	defb 000h
l780_fin:

; Y en el disquete, en el fichero elegido
l790:	defw l790_fin,790		;89be   790
	defb 0b4h,023h,013h,03ah	;89c2   CLOSE#2:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0dch,005h	;89c6   ON ERROR GOTO 1500
	defb 000h
l790_fin:
l800:	defw l800_fin,800		;89d0   800
	defb 0b0h,020h,022h,052h,050h,047h,022h,0f1h,041h,04eh,024h,0f1h,022h,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h	;89d4   OPEN "RPG"+AN$+".DAT" FOR OUTPUT AS#2
	defb 041h,053h,023h,013h	;89ec
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;89f1   810
	defb 091h,023h,013h,02ch,04eh,041h,024h	;89f5   PRINT#2,NA$
	defb 000h
l810_fin:
l820:	defw l820_fin,820		;89fd   820
	defb 091h,023h,013h,02ch,048h,050h,028h,011h,029h,03bh,048h,050h,028h,012h,029h,03bh,048h,050h,028h,013h,029h,03bh,048h,050h	;8a01   PRINT#2,HP(0);HP(1);HP(2);HP(3);HP(4);HP(5);HP(6);HP(7);HP(8);HP(9);HP(10);HP(11);HP(12);HP(13)
	defb 028h,014h,029h,03bh,048h,050h,028h,015h,029h,03bh,048h,050h,028h,016h,029h,03bh,048h,050h,028h,017h,029h,03bh,048h,050h	;8a19
	defb 028h,018h,029h,03bh,048h,050h,028h,019h,029h,03bh,048h,050h,028h,01ah,029h,03bh,048h,050h,028h,00fh,00ah,029h,03bh,048h	;8a31
	defb 050h,028h,00fh,00bh,029h,03bh,048h,050h,028h,00fh,00ch,029h,03bh,048h,050h,028h,00fh,00dh,029h	;8a49
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;8a5d   830
	defb 091h,023h,013h,02ch,049h,056h,028h,011h,029h,03bh,049h,056h,028h,012h,029h,03bh,049h,056h,028h,013h,029h,03bh,049h,056h	;8a61   PRINT#2,IV(0);IV(1);IV(2);IV(3);IV(4);IV(5);IV(6);IV(7);IV(8);IV(9)
	defb 028h,014h,029h,03bh,049h,056h,028h,015h,029h,03bh,049h,056h,028h,016h,029h,03bh,049h,056h,028h,017h,029h,03bh,049h,056h	;8a79
	defb 028h,018h,029h,03bh,049h,056h,028h,019h,029h,03bh,049h,056h,028h,01ah,029h	;8a91
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;8aa1   840
	defb 091h,023h,013h,02ch,058h,059h,03bh,047h,058h,03bh,011h	;8aa5   PRINT#2,XY;GX;0
	defb 000h
l840_fin:
l845:	defw l845_fin,845		;8ab1   845
	defb 0b4h,023h,013h,03ah	;8ab5   CLOSE#2:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,00eh,006h	;8ab9   ON ERROR GOTO 1550
	defb 000h
l845_fin:

; DA0A son las joyas ganadas: ninguna
l850:	defw l850_fin,850		;8ac3   850
	defb 098h,020h,00ch,00ah,0dah,02ch,011h,03ah	;8ac7   POKE &HDA0A,0:
	defb 089h,020h,00eh,0e2h,004h	;8acf   GOTO 1250
	defb 000h
l850_fin:

; Pone la lista de ficheros
l860:	defw l860_fin,860		;8ad5   860   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,043h,04fh,04eh	;8ad9   '●●●●●●●●●●●●●●●●  CONTINUE
	defb 054h,049h,04eh,055h,045h	;8af1
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;8af7   870
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8afb   IF INKEY$<>"" THEN
	defb 020h,00eh,066h,003h	;8b04    870
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;8b09   880
	defb 0d6h,028h,00fh,051h,02ch,011h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,03bh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,051h,02ch	;8b0d   COPY(81,0)-(184,59),1 TO (81,116),0
	defb 00fh,074h,029h,02ch,011h	;8b25
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;8b2b   890
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;8b2f   FOR I=1 TO 50:
	defb 083h	;8b3a   NEXT
	defb 000h
l890_fin:

; Elige fichero con el cursor
l900:	defw l900_fin,900		;8b3c   900
	defb 051h,0efh,011h,03ah	;8b40   Q=0:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,00fh,077h,029h,02ch,014h	;8b44   PUTSPRITE 0,(86,119),3
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;8b53   910
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;8b57   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;8b67   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8b6e    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0b6h,003h,020h	;8b80    950 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8b85   ELSE IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,024h,004h,020h	;8b9c    1060 
	defb 03ah,0a1h,020h,00eh,08eh,003h	;8ba1   ELSE 910
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;8ba8   920
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,011h,020h,0dah	;8bac   IF S=1 AND Q>0 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;8bb9    Q=Q-1:
	defb 089h,020h,00eh,0ach,003h	;8bc0   GOTO 940
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;8bc6   930
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,014h,020h,0dah	;8bca   IF S=5 AND Q<3 THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;8bd7    Q=Q+1:
	defb 089h,020h,00eh,0ach,003h,020h	;8bde   GOTO 940 
	defb 03ah,0a1h,020h,00eh,08eh,003h	;8be4   ELSE 910
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;8beb   940
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,014h,03ah	;8bef   FOR J=1 TO 20:
	defb 083h,03ah	;8bfa   NEXT:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,00fh,077h,0f1h,051h,0f3h,00fh,00fh,029h,02ch,014h,03ah	;8bfc   PUTSPRITE 0,(86,119+Q*15),3:
	defb 089h,020h,00eh,08eh,003h	;8c10   GOTO 910
	defb 000h
l940_fin:

; Segun lo que se venia a hacer: seguir y borrar piden un fichero ocupado, y empezar uno libre
l950:	defw l950_fin,950		;8c16   950
	defb 08bh,020h,057h,0efh,013h,020h,0dah	;8c1a   IF W=2 THEN
	defb 020h,08bh,020h,04eh,041h,028h,051h,0f1h,012h,029h,0efh,012h,020h,0dah	;8c21    IF NA(Q+1)=1 THEN
	defb 020h,0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8c2f    PUTSPRITE 0,(0,215):
	defb 041h,04eh,024h,0efh,0ffh,083h,028h,0ffh,093h,028h,051h,0f1h,012h,029h,02ch,013h,02ch,012h,029h,03ah	;8c3c   AN$=MID$(STR$(Q+1),2,1):
	defb 051h,0efh,013h,03ah	;8c50   Q=2:
	defb 089h,020h,00eh,0eah,001h	;8c54   GOTO 490
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;8c5a   960
	defb 08bh,020h,057h,0efh,012h,020h,0dah	;8c5e   IF W=1 THEN
	defb 020h,08bh,020h,04eh,041h,028h,051h,0f1h,012h,029h,0efh,011h,020h,0dah	;8c65    IF NA(Q+1)=0 THEN
	defb 020h,0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8c73    PUTSPRITE 0,(0,215):
	defb 041h,04eh,024h,0efh,0ffh,083h,028h,0ffh,093h,028h,051h,0f1h,012h,029h,02ch,013h,02ch,012h,029h,03ah	;8c80   AN$=MID$(STR$(Q+1),2,1):
	defb 051h,0efh,012h,03ah	;8c94   Q=1:
	defb 089h,020h,00eh,0eah,001h	;8c98   GOTO 490
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;8c9e   970
	defb 08bh,020h,057h,0efh,014h,020h,0dah	;8ca2   IF W=3 THEN
	defb 020h,08bh,020h,04eh,041h,028h,051h,0f1h,012h,029h,0efh,012h,020h,0dah	;8ca9    IF NA(Q+1)=1 THEN
	defb 020h,0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8cb7    PUTSPRITE 0,(0,215):
	defb 089h,020h,00eh,0deh,003h	;8cc4   GOTO 990
	defb 000h
l970_fin:
l980:	defw l980_fin,980		;8cca   980
	defb 089h,020h,00eh,08eh,003h	;8cce   GOTO 910
	defb 000h
l980_fin:

; "Seguro que KILL?": espera Y o N
l990:	defw l990_fin,990		;8cd4   990
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,030h,029h	;8cd8   _MGSND(4,128,48)
	defb 000h
l990_fin:
l1000:	defw l1000_fin,1000		;8ce8   1000
	defb 0c2h,028h,00fh,018h,02ch,00fh,0bbh,029h,03ah	;8cec   PSET(24,187):
	defb 091h,023h,012h,02ch,022h,046h,049h,04ch,045h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,051h,0f1h,012h,029h,02ch,013h,02ch	;8cf5   PRINT#1,"FILE"+MID$(STR$(Q+1),2,1)+"を KILLして いいて゛すか? (Y/N)"
	defb 012h,029h,0f1h,022h,086h,020h,04bh,049h,04ch,04ch,09ch,0e3h,020h,092h,092h,0e3h,0deh,09dh,096h,03fh,020h,028h,059h,02fh	;8d0d
	defb 04eh,029h,022h	;8d25
	defb 000h
l1000_fin:
;     Seguro que quieres borrarlo? (Y/N)
l1010:	defw l1010_fin,1010		;8d29   1010
	defb 08dh,020h,00eh,086h,006h	;8d2d   GOSUB 1670
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;8d33   1020
	defb 041h,024h,0efh,0ech,03ah	;8d37   A$=INKEY$:
	defb 08bh,020h,041h,024h,0efh,022h,04eh,022h,020h,0f7h,020h,041h,024h,0efh,022h,06eh,022h,020h,0dah	;8d3c   IF A$="N" OR A$="n" THEN
	defb 020h,00eh,01ah,004h,020h	;8d4f    1050 
	defb 03ah,0a1h,020h,08bh,020h,041h,024h,0efh,022h,059h,022h,020h,0f7h,020h,041h,024h,0efh,022h,079h,022h,020h,0dah	;8d54   ELSE IF A$="Y" OR A$="y" THEN
	defb 020h,00eh,006h,004h,020h	;8d6a    1030 
	defb 03ah,0a1h,020h,00eh,0fch,003h	;8d6f   ELSE 1020
	defb 000h
l1020_fin:

; Borra el fichero y su nombre de la lista
l1030:	defw l1030_fin,1030		;8d76   1030
	defb 0d4h,020h,022h,052h,050h,047h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,051h,0f1h,012h,029h,02ch,013h,02ch,012h,029h,0f1h	;8d7a   KILL "RPG"+MID$(STR$(Q+1),2,1)+".DAT":
	defb 022h,02eh,044h,041h,054h,022h,03ah	;8d92
	defb 04eh,041h,028h,051h,0f1h,012h,029h,0efh,011h,03ah	;8d99   NA(Q+1)=0:
	defb 04eh,041h,024h,028h,051h,0f1h,012h,029h,0efh,022h,022h	;8da3   NA$(Q+1)=""
	defb 000h
l1030_fin:
l1040:	defw l1040_fin,1040		;8daf   1040
	defb 0d2h,050h,041h,047h,045h,02ch,012h,03ah	;8db3   SETPAGE,1:
	defb 0afh,028h,00fh,08fh,02ch,051h,0f3h,00fh,00fh,0f1h,015h,029h,0f2h,028h,00fh,0b7h,02ch,051h,0f3h,00fh,00fh,0f1h,00fh,00ch	;8dbb   LINE(143,Q*15+4)-(183,Q*15+12),0,BF:
	defb 029h,02ch,011h,02ch,042h,046h,03ah	;8dd3
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;8dda   SETPAGE,0
	defb 000h
l1040_fin:

; Vuelve al menu
l1050:	defw l1050_fin,1050		;8de2   1050
	defb 05fh,053h,04fh,055h,054h,028h,012h,029h	;8de6   _SOUT(1)
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;8def   1060
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8df3   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,051h,02ch,00fh,074h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,0afh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,051h	;8dff   COPY(81,116)-(184,175),1 TO (81,116),0:
	defb 02ch,00fh,074h,029h,02ch,011h,03ah	;8e17
	defb 0afh,028h,00fh,018h,02ch,00fh,0bbh,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c3h,029h,02ch,011h,02ch,042h,046h,03ah	;8e1e   LINE(24,187)-(249,195),0,BF:
	defb 089h,020h,00eh,07ch,001h	;8e34   GOTO 380
	defb 000h
l1060_fin:

; "Preparando"
l1070:	defw l1070_fin,1070		;8e3a   1070
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,030h,029h	;8e3e   _MGSND(4,128,48)
	defb 000h
l1070_fin:
l1080:	defw l1080_fin,1080		;8e4e   1080
	defb 0bdh,020h,00fh,00fh	;8e52   COLOR 15
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;8e57   1090
	defb 09fh,03ah	;8e5b   CLS:
	defb 0c2h,028h,00fh,050h,02ch,00fh,050h,029h,03ah	;8e5d   PSET(80,80):
	defb 091h,023h,012h,02ch,022h,09ch,0deh,08dh,0fdh,0ebh,0deh,0e1h,08dh,093h,0e3h,0deh,09dh,022h	;8e66   PRINT#1,"し゛ゅんひ゛ちゅうて゛す"
	defb 000h
l1090_fin:
;     Preparando
l1100:	defw l1100_fin,1100		;8e79   1100
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,018h,03ah	;8e7d   FOR I=0 TO 7:
	defb 0bdh,0efh,028h,00fh,00fh,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;8e87   COLOR=(15,I,I,I):
	defb 083h	;8e94   NEXT
	defb 000h
l1100_fin:
l1110:	defw l1110_fin,1110		;8e96   1110
	defb 08dh,020h,00eh,086h,006h	;8e9a   GOSUB 1670
	defb 000h
l1110_fin:

; Lee la partida del disquete: nombre, 14 numeros, 10 objetos, pueblo y joyas
l1120:	defw l1120_fin,1120		;8ea0   1120
	defb 095h,020h,0a6h,020h,089h,020h,00eh,036h,006h	;8ea4   ON ERROR GOTO 1590
	defb 000h
l1120_fin:
l1130:	defw l1130_fin,1130		;8eae   1130
	defb 0b0h,020h,022h,052h,050h,047h,022h,0f1h,041h,04eh,024h,0f1h,022h,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h	;8eb2   OPEN "RPG"+AN$+".DAT" FOR INPUT AS#2
	defb 053h,023h,013h	;8eca
	defb 000h
l1130_fin:
l1140:	defw l1140_fin,1140		;8ece   1140
	defb 085h,023h,013h,02ch,04eh,041h,024h	;8ed2   INPUT#2,NA$
	defb 000h
l1140_fin:
l1150:	defw l1150_fin,1150		;8eda   1150
	defb 085h,023h,013h,02ch,048h,050h,028h,011h,029h,02ch,048h,050h,028h,012h,029h,02ch,048h,050h,028h,013h,029h,02ch,048h,050h	;8ede   INPUT#2,HP(0),HP(1),HP(2),HP(3),HP(4),HP(5),HP(6),HP(7),HP(8),HP(9),HP(10),HP(11),HP(12),HP(13)
	defb 028h,014h,029h,02ch,048h,050h,028h,015h,029h,02ch,048h,050h,028h,016h,029h,02ch,048h,050h,028h,017h,029h,02ch,048h,050h	;8ef6
	defb 028h,018h,029h,02ch,048h,050h,028h,019h,029h,02ch,048h,050h,028h,01ah,029h,02ch,048h,050h,028h,00fh,00ah,029h,02ch,048h	;8f0e
	defb 050h,028h,00fh,00bh,029h,02ch,048h,050h,028h,00fh,00ch,029h,02ch,048h,050h,028h,00fh,00dh,029h	;8f26
	defb 000h
l1150_fin:
l1160:	defw l1160_fin,1160		;8f3a   1160
	defb 085h,023h,013h,02ch,049h,056h,028h,011h,029h,02ch,049h,056h,028h,012h,029h,02ch,049h,056h,028h,013h,029h,02ch,049h,056h	;8f3e   INPUT#2,IV(0),IV(1),IV(2),IV(3),IV(4),IV(5),IV(6),IV(7),IV(8),IV(9)
	defb 028h,014h,029h,02ch,049h,056h,028h,015h,029h,02ch,049h,056h,028h,016h,029h,02ch,049h,056h,028h,017h,029h,02ch,049h,056h	;8f56
	defb 028h,018h,029h,02ch,049h,056h,028h,019h,029h,02ch,049h,056h,028h,01ah,029h	;8f6e
	defb 000h
l1160_fin:
l1170:	defw l1170_fin,1170		;8f7e   1170
	defb 085h,023h,013h,02ch,058h,059h,02ch,047h,058h,02ch,04dh,04fh	;8f82   INPUT#2,XY,GX,MO
	defb 000h
l1170_fin:
l1180:	defw l1180_fin,1180		;8f8f   1180
	defb 0b4h,023h,013h,03ah	;8f93   CLOSE#2:
	defb 098h,020h,00ch,00ah,0dah,02ch,04dh,04fh	;8f97   POKE &HDA0A,MO
	defb 000h
l1180_fin:

; La copia al disco en memoria
l1190:	defw l1190_fin,1190		;8fa0   1190
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,050h,047h,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;8fa4   OPEN "MEM:RPG.DAT" FOR OUTPUT AS#2
	defb 013h	;8fbc
	defb 000h
l1190_fin:
l1200:	defw l1200_fin,1200		;8fbe   1200
	defb 091h,023h,013h,02ch,04eh,041h,024h	;8fc2   PRINT#2,NA$
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;8fca   1210
	defb 091h,023h,013h,02ch,048h,050h,028h,011h,029h,03bh,048h,050h,028h,012h,029h,03bh,048h,050h,028h,013h,029h,03bh,048h,050h	;8fce   PRINT#2,HP(0);HP(1);HP(2);HP(3);HP(4);HP(5);HP(6);HP(7);HP(8);HP(9);HP(10);HP(11);HP(12);HP(13)
	defb 028h,014h,029h,03bh,048h,050h,028h,015h,029h,03bh,048h,050h,028h,016h,029h,03bh,048h,050h,028h,017h,029h,03bh,048h,050h	;8fe6
	defb 028h,018h,029h,03bh,048h,050h,028h,019h,029h,03bh,048h,050h,028h,01ah,029h,03bh,048h,050h,028h,00fh,00ah,029h,03bh,048h	;8ffe
	defb 050h,028h,00fh,00bh,029h,03bh,048h,050h,028h,00fh,00ch,029h,03bh,048h,050h,028h,00fh,00dh,029h	;9016
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;902a   1220
	defb 091h,023h,013h,02ch,049h,056h,028h,011h,029h,03bh,049h,056h,028h,012h,029h,03bh,049h,056h,028h,013h,029h,03bh,049h,056h	;902e   PRINT#2,IV(0);IV(1);IV(2);IV(3);IV(4);IV(5);IV(6);IV(7);IV(8);IV(9)
	defb 028h,014h,029h,03bh,049h,056h,028h,015h,029h,03bh,049h,056h,028h,016h,029h,03bh,049h,056h,028h,017h,029h,03bh,049h,056h	;9046
	defb 028h,018h,029h,03bh,049h,056h,028h,019h,029h,03bh,049h,056h,028h,01ah,029h	;905e
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;906e   1230
	defb 091h,023h,013h,02ch,058h,059h,03bh,047h,058h	;9072   PRINT#2,XY;GX
	defb 000h
l1230_fin:

; Cierra
l1240:	defw l1240_fin,1240		;907c   1240
	defb 0b4h,023h,013h,03ah	;9080   CLOSE#2:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,00eh,006h	;9084   ON ERROR GOTO 1550
	defb 000h
l1240_fin:

; Los monstruos del campo, a la pagina 3
l1250:	defw l1250_fin,1250		;908e   1250
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9092   SETPAGE,3:
	defb 0cfh,022h,04dh,04fh,04eh,053h,054h,045h,052h,031h,02eh,044h,041h,054h,022h,02ch,053h,03ah	;909a   BLOAD"MONSTER1.DAT",S:
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;90ac   SETPAGE,0
	defb 000h
l1250_fin:

; Los colores del juego
l1260:	defw l1260_fin,1260		;90b4   1260
	defb 08ch,020h,00eh,0b8h,006h,03ah	;90b8   RESTORE 1720:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;90be   FOR I=1 TO 14:
	defb 087h,020h,041h,02ch,042h,02ch,043h,03ah	;90c9   READ A,B,C:
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h,03ah	;90d1   COLOR=(I,A,B,C):
	defb 083h	;90dd   NEXT
	defb 000h
l1260_fin:
l1270:	defw l1270_fin,1270		;90df   1270
	defb 082h,020h,049h,0efh,018h,020h,0d9h,020h,011h,020h,0dch,0f2h,012h,03ah	;90e3   FOR I=7 TO 0 STEP-1:
	defb 0bdh,0efh,028h,00fh,00fh,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;90f1   COLOR=(15,I,I,I):
	defb 083h,03ah	;90fe   NEXT:
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f6h,020h,00ch,0bfh,000h,03ah	;9100   VDP(1)=VDP(1) AND &HBF:
	defb 09fh,03ah	;9110   CLS:
	defb 0bdh,020h,00fh,00fh	;9112   COLOR 15
	defb 000h
l1270_fin:

; El marco de la ventana del mapa, con casillas de la pagina 2
l1280:	defw l1280_fin,1280		;9117   1280
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,019h,03ah	;911b   FOR I=0 TO 8:
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,019h,03ah	;9125   FOR J=0 TO 8:
	defb 0d6h,028h,00fh,090h,02ch,00fh,010h,029h,0f2h,028h,00fh,09fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,04ah,0f3h	;912f   COPY(144,16)-(159,31),2 TO (J*16+10,I*16+10),0:
	defb 00fh,010h,0f1h,00fh,00ah,02ch,049h,0f3h,00fh,010h,0f1h,00fh,00ah,029h,02ch,011h,03ah	;9147
	defb 083h,020h,04ah,02ch,049h	;9158   NEXT J,I
	defb 000h
l1280_fin:
l1290:	defw l1290_fin,1290		;915e   1290
	defb 0afh,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,02ch,042h,046h	;9162   LINE(26,26)-(137,137),0,BF
	defb 000h
l1290_fin:

; Los marcos de los numeros y de los mensajes
l1300:	defw l1300_fin,1300		;9178   1300
	defb 0afh,028h,00fh,0a0h,02ch,00fh,00ah,029h,0f2h,028h,00fh,0fah,02ch,00fh,099h,029h,02ch,00fh,00fh,02ch,042h,03ah	;917c   LINE(160,10)-(250,153),15,B:
	defb 0afh,028h,00fh,00ah,02ch,00fh,0a0h,029h,0f2h,028h,00fh,0fah,02ch,00fh,0c8h,029h,02ch,00fh,00fh,02ch,042h	;9192   LINE(10,160)-(250,200),15,B
	defb 000h
l1300_fin:

; El nombre, centrado en su marco
l1310:	defw l1310_fin,1310		;91a8   1310
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h,03ah	;91ac   FOR I=1 TO 5:
	defb 08bh,020h,0ffh,083h,028h,04eh,041h,024h,02ch,049h,02ch,012h,029h,0efh,022h,022h,020h,0dah	;91b6   IF MID$(NA$,I,1)="" THEN
	defb 020h,00eh,028h,005h,020h	;91c8    1320 
	defb 03ah,0a1h,020h,083h	;91cd   ELSE NEXT
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;91d2   1320
	defb 058h,0efh,028h,028h,017h,0f2h,049h,029h,0f3h,015h,029h,0f1h,00fh,0bch	;91d6   X=((6-I)*4)+188
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;91e5   1330
	defb 0c2h,028h,058h,0f2h,013h,02ch,00fh,00ah,029h,02ch,011h,03ah	;91e9   PSET(X-2,10),0:
	defb 0c2h,028h,058h,0f2h,012h,02ch,00fh,00ah,029h,02ch,011h,03ah	;91f5   PSET(X-1,10),0:
	defb 0c2h,028h,058h,02ch,018h,029h,03ah	;9201   PSET(X,7):
	defb 091h,023h,012h,02ch,04eh,041h,024h	;9208   PRINT#1,NA$
	defb 000h
l1330_fin:

; Los once rotulos y sus numeros
l1340:	defw l1340_fin,1340		;9210   1340
	defb 08ch,020h,00eh,01ch,007h,03ah	;9214   RESTORE 1820:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00ah,03ah	;921a   FOR I=0 TO 10:
	defb 087h,020h,041h,024h,03ah	;9225   READ A$:
	defb 0c2h,028h,00fh,0a2h,02ch,049h,0f3h,01ah,0f1h,00fh,014h,029h,03ah	;922a   PSET(162,I*9+20):
	defb 091h,023h,012h,02ch,041h,024h,03ah	;9237   PRINT#1,A$:
	defb 083h	;923e   NEXT
	defb 000h
l1340_fin:
l1350:	defw l1350_fin,1350		;9240   1350
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00ah,03ah	;9244   FOR I=0 TO 10:
	defb 0c2h,028h,00fh,0d2h,02ch,049h,0f3h,01ah,0f1h,00fh,014h,029h,03ah	;924f   PSET(210,I*9+20):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,049h,029h,029h,02ch,013h,02ch,016h,029h,03ah	;925c   PRINT#1,MID$(STR$(HP(I)),2,5):
	defb 083h	;9272   NEXT
	defb 000h
l1350_fin:

; Como se llaman la espada, la armadura y el escudo que se llevan
l1360:	defw l1360_fin,1360		;9274   1360
	defb 08ch,020h,00eh,026h,007h,03ah	;9278   RESTORE 1830:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,00fh,00bh,029h,0f1h,012h,03ah	;927e   FOR I=1 TO HP(11)+1:
	defb 087h,020h,041h,024h,03ah	;928f   READ A$:
	defb 083h,03ah	;9294   NEXT:
	defb 0c2h,028h,00fh,0aah,02ch,00fh,077h,029h,03ah	;9296   PSET(170,119):
	defb 091h,023h,012h,02ch,041h,024h	;929f   PRINT#1,A$
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;92a6   1370
	defb 08ch,020h,00eh,030h,007h,03ah	;92aa   RESTORE 1840:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,00fh,00ch,029h,0f1h,012h,03ah	;92b0   FOR I=1 TO HP(12)+1:
	defb 087h,020h,041h,024h,03ah	;92c1   READ A$:
	defb 083h,03ah	;92c6   NEXT:
	defb 0c2h,028h,00fh,0aah,02ch,00fh,080h,029h,03ah	;92c8   PSET(170,128):
	defb 091h,023h,012h,02ch,041h,024h	;92d1   PRINT#1,A$
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;92d8   1380
	defb 08ch,020h,00eh,03ah,007h,03ah	;92dc   RESTORE 1850:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,00fh,00dh,029h,0f1h,012h,03ah	;92e2   FOR I=1 TO HP(13)+1:
	defb 087h,020h,041h,024h,03ah	;92f3   READ A$:
	defb 083h,03ah	;92f8   NEXT:
	defb 0c2h,028h,00fh,0aah,02ch,00fh,089h,029h,03ah	;92fa   PSET(170,137):
	defb 091h,023h,012h,02ch,041h,024h	;9303   PRINT#1,A$
	defb 000h
l1380_fin:

; La pantalla sube de negro a color
l1390:	defw l1390_fin,1390		;930a   1390
	defb 0bdh,0efh,028h,00fh,00ah,02ch,011h,02ch,011h,02ch,011h,029h,03ah	;930e   COLOR=(10,0,0,0):
	defb 0bdh,0efh,028h,019h,02ch,011h,02ch,011h,02ch,011h,029h	;931b   COLOR=(8,0,0,0)
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;9327   1400
	defb 0bdh,0efh,028h,00fh,00bh,02ch,011h,02ch,011h,02ch,011h,029h,03ah	;932b   COLOR=(11,0,0,0):
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f7h,020h,00ch,040h,000h	;9338   VDP(1)=VDP(1) OR &H40
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;9348   1410
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h,03ah	;934c   FOR I=0 TO 2:
	defb 0bdh,0efh,028h,00fh,00fh,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;9356   COLOR=(15,I,I,I):
	defb 0bdh,0efh,028h,00fh,00ah,02ch,049h,02ch,049h,02ch,011h,029h,03ah	;9363   COLOR=(10,I,I,0):
	defb 0bdh,0efh,028h,019h,02ch,049h,02ch,011h,02ch,011h,029h,03ah	;9370   COLOR=(8,I,0,0):
	defb 0bdh,0efh,028h,00fh,00bh,02ch,049h,02ch,049h,02ch,011h,029h,03ah	;937c   COLOR=(11,I,I,0):
	defb 083h	;9389   NEXT
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;938b   1420
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,015h,03ah	;938f   FOR I=3 TO 4:
	defb 0bdh,0efh,028h,00fh,00fh,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;9399   COLOR=(15,I,I,I):
	defb 0bdh,0efh,028h,00fh,00ah,02ch,049h,02ch,049h,02ch,011h,029h,03ah	;93a6   COLOR=(10,I,I,0):
	defb 0bdh,0efh,028h,019h,02ch,049h,02ch,011h,02ch,011h,029h,03ah	;93b3   COLOR=(8,I,0,0):
	defb 0bdh,0efh,028h,00fh,00bh,02ch,049h,02ch,049h,02ch,011h,029h,03ah	;93bf   COLOR=(11,I,I,0):
	defb 083h	;93cc   NEXT
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;93ce   1430
	defb 082h,020h,049h,0efh,016h,020h,0d9h,020h,018h,03ah	;93d2   FOR I=5 TO 7:
	defb 0bdh,0efh,028h,00fh,00fh,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;93dc   COLOR=(15,I,I,I):
	defb 0bdh,0efh,028h,00fh,00ah,02ch,049h,02ch,049h,02ch,011h,029h,03ah	;93e9   COLOR=(10,I,I,0):
	defb 0bdh,0efh,028h,019h,02ch,049h,02ch,011h,02ch,011h,029h,03ah	;93f6   COLOR=(8,I,0,0):
	defb 0bdh,0efh,028h,00fh,00bh,02ch,049h,02ch,015h,02ch,011h,029h,03ah	;9402   COLOR=(11,I,4,0):
	defb 083h	;940f   NEXT
	defb 000h
l1430_fin:

; Una joya dibujada por cada una ganada
l1440:	defw l1440_fin,1440		;9411   1440
	defb 08bh,020h,0ffh,097h,028h,00ch,00ah,0dah,029h,0efh,011h,020h,0dah	;9415   IF PEEK(&HDA0A)=0 THEN
	defb 020h,00eh,0b4h,005h,020h	;9422    1460 
	defb 03ah,0a1h,020h,041h,0efh,0ffh,097h,028h,00ch,00ah,0dah,029h	;9427   ELSE A=PEEK(&HDA0A)
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;9434   1450
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,041h,0f2h,012h,03ah	;9438   FOR I=0 TO A-1:
	defb 0d6h,028h,00fh,070h,0f1h,049h,0f3h,019h,02ch,00fh,010h,029h,0f2h,028h,00fh,077h,0f1h,049h,0f3h,019h,02ch,00fh,017h,029h	;9444   COPY(112+I*8,16)-(119+I*8,23),2 TO (170+I*8,145),0:
	defb 02ch,013h,020h,0d9h,020h,028h,00fh,0aah,0f1h,049h,0f3h,019h,02ch,00fh,091h,029h,02ch,011h,03ah	;945c
	defb 083h	;946f   NEXT
	defb 000h
l1450_fin:

; Al pueblo donde se guardo
l1460:	defw l1460_fin,1460		;9471   1460
	defb 095h,020h,0a6h,020h,089h,020h,00eh,054h,006h,03ah	;9475   ON ERROR GOTO 1620:
	defb 098h,020h,00ch,000h,0dah,02ch,011h	;947f   POKE &HDA00,0
	defb 000h
l1460_fin:
l1470:	defw l1470_fin,1470		;9487   1470
	defb 08bh,020h,058h,059h,0efh,00ch,05eh,0d8h,020h,0dah	;948b   IF XY=&HD85E THEN
	defb 020h,08ah,022h,04dh,041h,054h,049h,031h,02eh,042h,041h,053h,022h	;9495    RUN"MATI1.BAS"
	defb 000h
l1470_fin:
l1480:	defw l1480_fin,1480		;94a3   1480
	defb 08bh,020h,058h,059h,0efh,00ch,064h,0d4h,020h,0dah	;94a7   IF XY=&HD464 THEN
	defb 020h,08ah,022h,04dh,041h,054h,049h,032h,02eh,042h,041h,053h,022h	;94b1    RUN"MATI2.BAS"
	defb 000h
l1480_fin:
l1490:	defw l1490_fin,1490		;94bf   1490
	defb 08ah,022h,04dh,041h,054h,049h,033h,02eh,042h,041h,053h,022h	;94c3   RUN"MATI3.BAS"
	defb 000h
l1490_fin:

; No se puede escribir en el disco: pide el de datos y lo intenta otra vez
l1500:	defw l1500_fin,1500		;94d0   1500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,045h,052h,052h,04fh	;94d4   '●●●●●●●●●●●●●●●  ERROR
	defb 052h	;94ec
	defb 000h
l1500_fin:
l1510:	defw l1510_fin,1510		;94ee   1510
	defb 0bdh,020h,019h,03ah	;94f2   COLOR 8:
	defb 0c2h,028h,00fh,02ch,02ch,00fh,08ch,029h,03ah	;94f6   PSET(44,140):
	defb 091h,023h,012h,02ch,022h,09ah,0e9h,0c3h,0deh,0a8h,0bdh,0b8h,0e6h,0eah,020h,0beh,0b0h,0cch,0deh,020h,0e3h,0deh,097h,0efh	;94ff   PRINT#1,"このテ゛ィスクには セーフ゛ て゛きません":
	defb 09eh,0fdh,022h,03ah	;9517
	defb 0a7h,020h,00eh,0f0h,005h	;951b   RESUME 1520
	defb 000h
l1510_fin:
;     En este disco no se puede guardar
l1520:	defw l1520_fin,1520		;9521   1520
	defb 0c2h,028h,00fh,02ch,02ch,00fh,096h,029h,03ah	;9525   PSET(44,150):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0b0h,0c0h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,092h,0fah,0e3h,020h,0d8h,0c0h,0b0h,0ddh	;952e   PRINT#1,"テ゛ータテ゛ィスクを いれて リターンキーを":
	defb 0b7h,0b0h,086h,022h,03ah	;9546
	defb 0c2h,028h,00fh,02ch,02ch,00fh,0a0h,029h,03ah	;954b   PSET(44,160):
	defb 091h,023h,012h,02ch,022h,095h,09ch,0e3h,020h,098h,0e0h,0deh,09bh,092h,0a1h,022h,03ah	;9554   PRINT#1,"おして くた゛さい。":
	defb 0bdh,020h,00fh,00fh	;9565   COLOR 15
	defb 000h
l1520_fin:
;     Mete el disco de datos y pulsa
;     RETURN
l1530:	defw l1530_fin,1530		;956a   1530
	defb 041h,024h,0efh,0ech,03ah	;956e   A$=INKEY$:
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9573   IF A$=CHR$(13) THEN
	defb 020h,00eh,004h,006h,020h	;9580    1540 
	defb 03ah,0a1h,020h,00eh,0fah,005h	;9585   ELSE 1530
	defb 000h
l1530_fin:
l1540:	defw l1540_fin,1540		;958c   1540
	defb 0afh,028h,00fh,02ch,02ch,00fh,08ch,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0aah,029h,02ch,011h,02ch,042h,046h,03ah	;9590   LINE(44,140)-(255,170),0,BF:
	defb 0b4h,020h,023h,013h,03ah	;95a6   CLOSE #2:
	defb 089h,020h,00eh,016h,003h	;95ab   GOTO 790
	defb 000h
l1540_fin:

; Pide el disco del programa
l1550:	defw l1550_fin,1550		;95b1   1550
	defb 0bdh,020h,019h,03ah	;95b5   COLOR 8:
	defb 0c2h,028h,00fh,02ch,02ch,00fh,08ch,029h,03ah	;95b9   PSET(44,140):
	defb 091h,023h,012h,02ch,022h,0d2h,0b2h,0ddh,0cch,0dfh,0dbh,0b8h,0deh,0d7h,0d1h,0e9h,020h,0eah,092h,08fh,0e0h,0c3h,0deh,0a8h	;95c2   PRINT#1,"メインフ゜ロク゛ラムの はいったテ゛ィスクを":
	defb 0bdh,0b8h,086h,022h,03ah	;95da
	defb 03ah,08fh,0e6h,052h,045h,053h,055h,04dh,045h,020h,039h,031h,030h	;95df   'RESUME 910
	defb 000h
l1550_fin:
;     Mete el disco del programa
l1560:	defw l1560_fin,1560		;95ed   1560
	defb 0c2h,028h,00fh,02ch,02ch,00fh,096h,029h,03ah	;95f1   PSET(44,150):
	defb 091h,023h,012h,02ch,022h,092h,0fah,0e3h,020h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,020h,098h,0e0h,0deh	;95fa   PRINT#1,"いれて リターンキーを おして くた゛さい。":
	defb 09bh,092h,0a1h,022h,03ah	;9612
	defb 0bdh,020h,00fh,00fh	;9617   COLOR 15
	defb 000h
l1560_fin:
;     y pulsa RETURN
l1570:	defw l1570_fin,1570		;961c   1570
	defb 041h,024h,0efh,0ech,03ah	;9620   A$=INKEY$:
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9625   IF A$=CHR$(13) THEN
	defb 020h,00eh,02ch,006h,020h	;9632    1580 
	defb 03ah,0a1h,020h,00eh,022h,006h	;9637   ELSE 1570
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;963e   1580
	defb 0afh,028h,00fh,02ch,02ch,00fh,08ch,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0a0h,029h,02ch,011h,02ch,042h,046h,03ah	;9642   LINE(44,140)-(255,160),0,BF:
	defb 089h,020h,00eh,0e2h,004h	;9658   GOTO 1250
	defb 000h
l1580_fin:

; No se puede leer la partida: pide el disco de datos; con ESC, al titulo
l1590:	defw l1590_fin,1590		;965e   1590
	defb 0bdh,020h,019h,03ah	;9662   COLOR 8:
	defb 0c2h,028h,00fh,02ch,02ch,00fh,08ch,029h,03ah	;9666   PSET(44,140):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0b0h,0c0h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,092h,0fah,0e3h,020h,0d8h,0c0h,0b0h,0ddh	;966f   PRINT#1,"テ゛ータテ゛ィスクを いれて リターンキーを":
	defb 0b7h,0b0h,086h,022h,03ah	;9687
	defb 0c2h,028h,00fh,02ch,02ch,00fh,096h,029h,03ah	;968c   PSET(44,150):
	defb 091h,023h,012h,02ch,022h,095h,09ch,0e3h,020h,098h,0e0h,0deh,09bh,092h,0a1h,022h,03ah	;9695   PRINT#1,"おして くた゛さい。":
	defb 0bdh,020h,00fh,00fh,03ah	;96a6   COLOR 15:
	defb 0a7h,020h,00eh,040h,006h	;96ab   RESUME 1600
	defb 000h
l1590_fin:
;     Mete el disco de datos y pulsa
;     RETURN
l1600:	defw l1600_fin,1600		;96b1   1600
	defb 041h,024h,0efh,0ech,03ah	;96b5   A$=INKEY$:
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;96ba   IF A$=CHR$(13) THEN
	defb 020h,00eh,04ah,006h,020h	;96c7    1610 
	defb 03ah,0a1h,020h,08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,01bh,029h,020h,0dah	;96cc   ELSE IF A$=CHR$(27) THEN
	defb 020h,0bdh,0efh,028h,00fh,00ah,02ch,011h,02ch,011h,02ch,011h,029h,03ah	;96dc    COLOR=(10,0,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,011h,02ch,011h,02ch,011h,029h,03ah	;96ea   COLOR=(15,0,0,0):
	defb 089h,020h,00eh,0beh,000h,020h	;96f7   GOTO 190 
	defb 03ah,0a1h,020h,00eh,040h,006h	;96fd   ELSE 1600
	defb 000h
l1600_fin:
l1610:	defw l1610_fin,1610		;9704   1610
	defb 0afh,028h,00fh,02ch,02ch,00fh,08ch,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0a0h,029h,02ch,011h,02ch,042h,046h,03ah	;9708   LINE(44,140)-(255,160),0,BF:
	defb 0b4h,020h,023h,013h,03ah	;971e   CLOSE #2:
	defb 089h,020h,00eh,060h,004h	;9723   GOTO 1120
	defb 000h
l1610_fin:

; Pide el disco del programa antes de pasar al pueblo
l1620:	defw l1620_fin,1620		;9729   1620
	defb 0bdh,020h,019h,03ah	;972d   COLOR 8:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9731   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,0d2h,0b2h,0ddh,0cch,0dfh,0dbh,0b8h,0deh,0d7h,0d1h,0e9h,020h,0eah,092h,08fh,0e0h,0c3h,0deh,0a8h	;973a   PRINT#1,"メインフ゜ロク゛ラムの はいったテ゛ィスクを":
	defb 0bdh,0b8h,086h,022h,03ah	;9752
	defb 0a7h,020h,00eh,05eh,006h	;9757   RESUME 1630
	defb 000h
l1620_fin:
;     Mete el disco del programa
l1630:	defw l1630_fin,1630		;975d   1630
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9761   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,092h,0fah,0e3h,020h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,020h,098h,0e0h,0deh	;976a   PRINT#1,"いれて リターンキーを おして くた゛さい。":
	defb 09bh,092h,0a1h,022h,03ah	;9782
	defb 0bdh,020h,00fh,00fh	;9787   COLOR 15
	defb 000h
l1630_fin:
;     y pulsa RETURN
l1640:	defw l1640_fin,1640		;978c   1640
	defb 041h,024h,0efh,0ech,03ah	;9790   A$=INKEY$:
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9795   IF A$=CHR$(13) THEN
	defb 020h,00eh,072h,006h,020h	;97a2    1650 
	defb 03ah,0a1h,020h,00eh,068h,006h	;97a7   ELSE 1640
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;97ae   1650
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;97b2   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0b4h,005h	;97c8   GOTO 1460
	defb 000h
l1650_fin:
l1660:	defw l1660_fin,1660		;97ce   1660   (no se llega nunca)
	defb 089h,020h,00eh,07ch,006h	;97d2   GOTO 1660
	defb 000h
l1660_fin:

; La musica se va apagando y se para
l1670:	defw l1670_fin,1670		;97d8   1670
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,04dh,055h,053h,049h,043h	;97dc   '●●●●●●●●●●●●●●  MUSIC EFECT
	defb 020h,045h,046h,045h,043h,054h	;97f4
	defb 000h
l1670_fin:
l1680:	defw l1680_fin,1680		;97fb   1680
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,090h,001h,03ah	;97ff   FOR I=1 TO 400:
	defb 083h,03ah	;980b   NEXT:
	defb 05fh,043h,04ch,052h,053h,044h	;980d   _CLRSD
	defb 000h
l1680_fin:
l1690:	defw l1690_fin,1690		;9814   1690
	defb 08eh	;9818   RETURN
	defb 000h
l1690_fin:

; Los colores del titulo, tres numeros por color (rojo, verde y azul)
l1700:	defw l1700_fin,1700		;981a   1700   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,044h,041h,054h,041h,020h	;981e   '●●●●●●●●●●●●●●  DATA POOL
	defb 050h,04fh,04fh,04ch	;9836
	defb 000h
l1700_fin:
l1710:	defw l1710_fin,1710		;983b   1710
	defb 084h,020h,034h,02ch,034h,02ch,030h,02ch,020h,037h,02ch,037h,02ch,030h,02ch,020h,033h,02ch,033h,02ch,033h,020h,02ch,035h	;983f   DATA 4,4,0, 7,7,0, 3,3,3 ,5,5,5, 3,0,0, 0,6,7, 0,0,4, 0,0,6, 0,1,7, 0,2,7, 7,0,0, 5,0,0, 7,2,0
	defb 02ch,035h,02ch,035h,02ch,020h,033h,02ch,030h,02ch,030h,02ch,020h,030h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,030h,02ch	;9857
	defb 034h,02ch,020h,030h,02ch,030h,02ch,036h,02ch,020h,030h,02ch,031h,02ch,037h,02ch,020h,030h,02ch,032h,02ch,037h,02ch,020h	;986f
	defb 037h,02ch,030h,02ch,030h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,032h,02ch,030h	;9887
	defb 000h
l1710_fin:

; Los colores del juego
l1720:	defw l1720_fin,1720		;989b   1720
	defb 084h,020h,034h,02ch,034h,02ch,030h,02ch,020h,030h,02ch,036h,02ch,030h,02ch,020h,030h,02ch,033h,02ch,030h,02ch,020h,030h	;989f   DATA 4,4,0, 0,6,0, 0,3,0, 0,0,7, 0,3,7, 5,0,0, 2,6,7, 7,0,0,7,6,3, 7,7,0, 7,4,1, 0,2,0, 5,5,5, 3,3,3
	defb 02ch,030h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,032h,02ch,036h,02ch	;98b7
	defb 037h,02ch,020h,037h,02ch,030h,02ch,030h,02ch,037h,02ch,036h,02ch,033h,02ch,020h,037h,02ch,037h,02ch,030h,02ch,020h,037h	;98cf
	defb 02ch,034h,02ch,031h,02ch,020h,030h,02ch,032h,02ch,030h,02ch,020h,035h,02ch,035h,02ch,035h,02ch,020h,033h,02ch,033h,02ch	;98e7
	defb 033h	;98ff
	defb 000h
l1720_fin:

; Los dibujos de los cinco sprites, 32 bytes cada uno
l1730:	defw l1730_fin,1730		;9901   1730
	defb 084h,020h,038h,030h,02ch,043h,030h,02ch,045h,030h,02ch,046h,030h,02ch,046h,030h,02ch,045h,030h,02ch,043h,030h,02ch,038h	;9905   DATA 80,C0,E0,F0,F0,E0,C0,80,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch	;991d
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch	;9935
	defb 030h	;994d
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;994f   1740
	defb 084h,020h,046h,02ch,037h,02ch,033h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch	;9953   DATA F,7,3,1,0,0,0,0,0,0,0,0,0,0,0,0,F0,E0,C0,80,0,0,0,0,0,0,0,0,0,0,0,0
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,046h,030h,02ch,045h,030h,02ch,043h,030h,02ch,038h,030h,02ch,030h,02ch	;996b
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;9983
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;9999   1750
	defb 084h,020h,034h,030h,02ch,034h,030h,02ch,034h,030h,02ch,034h,030h,02ch,034h,030h,02ch,034h,030h,02ch,034h,030h,02ch,034h	;999d   DATA 40,40,40,40,40,40,40,40,40,40,40,E0,40,0,0,0,0,0,0,0,0,0,0,0,1E,3F,3F,3F,3F,1E,0,0
	defb 030h,02ch,034h,030h,02ch,034h,030h,02ch,034h,030h,02ch,045h,030h,02ch,034h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;99b5
	defb 02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,045h,02ch,033h,046h,02ch,033h,046h,02ch	;99cd
	defb 033h,046h,02ch,033h,046h,02ch,031h,045h,02ch,030h,02ch,030h	;99e5
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;99f2   1760
	defb 084h,020h,030h,02ch,033h,02ch,046h,02ch,031h,046h,02ch,033h,033h,02ch,032h,031h,02ch,036h,037h,02ch,036h,037h,02ch,036h	;99f6   DATA 0,3,F,1F,33,21,67,67,61,73,3F,38,1C,4E,33,18,0,C0,F0,F8,CC,84,E6,E6,86,CE,FC,1C,38,72,CC,18
	defb 031h,02ch,037h,033h,02ch,033h,046h,02ch,033h,038h,02ch,031h,043h,02ch,034h,045h,02ch,033h,033h,02ch,031h,038h,02ch,030h	;9a0e
	defb 02ch,043h,030h,02ch,046h,030h,02ch,046h,038h,02ch,043h,043h,02ch,038h,034h,02ch,045h,036h,02ch,045h,036h,02ch,038h,036h	;9a26
	defb 02ch,043h,045h,02ch,046h,043h,02ch,031h,043h,02ch,033h,038h,02ch,037h,032h,02ch,043h,043h,02ch,031h,038h	;9a3e
	defb 000h
l1760_fin:
l1770:	defw l1770_fin,1770		;9a54   1770
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,043h,02ch,031h,045h,02ch,031h,038h,02ch,031h,038h,02ch,031h,045h,02ch	;9a58   DATA 0,0,0,0,C,1E,18,18,1E,C,0,7,3,1,0,0,0,0,0,0,30,78,18,18,78,30,0,E0,C0,80,0,0
	defb 043h,02ch,030h,02ch,037h,02ch,033h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,033h,030h	;9a70
	defb 02ch,037h,038h,02ch,031h,038h,02ch,031h,038h,02ch,037h,038h,02ch,033h,030h,02ch,030h,02ch,045h,030h,02ch,043h,030h,02ch	;9a88
	defb 038h,030h,02ch,030h,02ch,030h	;9aa0
	defb 000h
l1770_fin:

; El color de cada linea de la espada y de los dos del heroe
l1780:	defw l1780_fin,1780		;9aa7   1780
	defb 084h,020h,031h,035h,02ch,031h,035h,02ch,031h,035h,02ch,031h,035h,02ch,031h,030h,02ch,031h,030h,02ch,031h,031h,02ch,031h	;9aab   DATA 15,15,15,15,10,10,11,11,9,9,11,11,10,10,0,0
	defb 031h,02ch,039h,02ch,039h,02ch,031h,031h,02ch,031h,031h,02ch,031h,030h,02ch,031h,030h,02ch,030h,02ch,030h	;9ac3
	defb 000h
l1780_fin:
l1790:	defw l1790_fin,1790		;9ad9   1790
	defb 084h,020h,034h,02ch,034h,02ch,034h,02ch,034h,02ch,034h,02ch,034h,02ch,034h,02ch,034h,02ch,034h,02ch,034h,02ch,034h,02ch	;9add   DATA 4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4
	defb 034h,02ch,034h,02ch,034h,02ch,034h,02ch,034h	;9af5
	defb 000h
l1790_fin:
l1800:	defw l1800_fin,1800		;9aff   1800
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,035h,02ch,031h,035h,02ch,031h,035h,02ch,031h,035h,02ch,031h,035h	;9b03   DATA 0,0,0,0,15,15,15,15,15,15,0,8,8,8,0,0
	defb 02ch,031h,035h,02ch,030h,02ch,038h,02ch,038h,02ch,038h,02ch,030h,02ch,030h	;9b1b
	defb 000h
l1800_fin:

; Los numeros de la partida nueva, y la bolsa
l1810:	defw l1810_fin,1810		;9b2b   1810
	defb 084h,020h,031h,02ch,031h,036h,02ch,035h,02ch,037h,02ch,036h,02ch,037h,02ch,036h,02ch,031h,036h,02ch,035h,02ch,032h,030h	;9b2f   DATA 1,16,5,7,6,7,6,16,5,20,0,0,0,0,1,0,0,0
	defb 02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,02ch,030h,02ch,030h,02ch,030h	;9b47
	defb 000h
l1810_fin:

; Los rotulos: nivel, HP, MP, fuerza, rapidez, ataque, defensa, HP y MP maximos, dinero (GL) y experiencia (EX)
l1820:	defw l1820_fin,1820		;9b58   1820
	defb 084h,020h,022h,020h,0dah,0cdh,0deh,0d9h,03ah,022h,02ch,022h,020h,020h,020h,048h,050h,03ah,022h,02ch,022h,020h,020h,020h	;9b5c   DATA " レヘ゛ル:","   HP:","   MP:","  ちから:","すは゛やさ:","こうけ゛き:"," しゅひ゛:","MAXHP:","MAXMP:","   GL:","   EX:"
	defb 04dh,050h,03ah,022h,02ch,022h,020h,020h,0e1h,096h,0f7h,03ah,022h,02ch,022h,09dh,0eah,0deh,0f4h,09bh,03ah,022h,02ch,022h	;9b74
	defb 09ah,093h,099h,0deh,097h,03ah,022h,02ch,022h,020h,09ch,08dh,0ebh,0deh,03ah,022h,02ch,022h,04dh,041h,058h,048h,050h,03ah	;9b8c
	defb 022h,02ch,022h,04dh,041h,058h,04dh,050h,03ah,022h,02ch,022h,020h,020h,020h,047h,04ch,03ah,022h,02ch,022h,020h,020h,020h	;9ba4
	defb 045h,058h,03ah,022h	;9bbc
	defb 000h
l1820_fin:
;     Nivel:
;     Fuerza:
;     Rapidez:
;     Ataque:
;     Defensa:

; Las cuatro espadas, las cuatro armaduras y los cuatro escudos
l1830:	defw l1830_fin,1830		;9bc1   1830
	defb 084h,020h,022h,0e5h,0e6h,0f3h,0e5h,092h,022h,02ch,022h,0e4h,0deh,093h,0e9h,0e2h,0f9h,097h,0deh,022h,02ch,022h,0eeh,0e9h	;9bc5   DATA "なにもない","と゛うのつるき゛","ほのおのつるき゛","クリスタルソート゛","エクスカリハ゛ー"
	defb 095h,0e9h,0e2h,0f9h,097h,0deh,022h,02ch,022h,0b8h,0d8h,0bdh,0c0h,0d9h,0bfh,0b0h,0c4h,0deh,022h,02ch,022h,0b4h,0b8h,0bdh	;9bdd
	defb 0b6h,0d8h,0cah,0deh,0b0h,022h	;9bf5
	defb 000h
l1830_fin:
;     Nada
;     Espada de cobre
;     Espada de fuego
;     Espada de cristal
;     Excalibur
l1840:	defw l1840_fin,1840		;9bfc   1840
	defb 084h,020h,022h,0e5h,0e6h,0f3h,0e5h,092h,022h,02ch,022h,0e7h,0e9h,0e9h,0ech,098h,022h,02ch,022h,098h,09bh,0f8h,096h,0e0h	;9c00   DATA "なにもない","ぬののふく","くさりかたひ゛ら","フ゜レートメイル","ト゛ラコ゛ンアーマー"
	defb 0ebh,0deh,0f7h,022h,02ch,022h,0cch,0dfh,0dah,0b0h,0c4h,0d2h,0b2h,0d9h,022h,02ch,022h,0c4h,0deh,0d7h,0bah,0deh,0ddh,0b1h	;9c18
	defb 0b0h,0cfh,0b0h,022h	;9c30
	defb 000h
l1840_fin:
;     Nada
;     Ropa de tela
;     Cota de malla
;     Armadura de placas
;     Armadura de dragon
l1850:	defw l1850_fin,1850		;9c35   1850
	defb 084h,020h,022h,0e5h,0e6h,0f3h,0e5h,092h,022h,02ch,022h,097h,0e9h,0e0h,0e3h,022h,02ch,022h,0eah,096h,0deh,0e8h,0e9h,0e0h	;9c39   DATA "なにもない","きのたて","はか゛ねのたて","サファイヤシールト゛","ハイハ゜ーシールト゛"
	defb 0e3h,022h,02ch,022h,0bbh,0cch,0a7h,0b2h,0d4h,0bch,0b0h,0d9h,0c4h,0deh,022h,02ch,022h,0cah,0b2h,0cah,0dfh,0b0h,0bch,0b0h	;9c51
	defb 0d9h,0c4h,0deh,022h	;9c69
	defb 000h
l1850_fin:
;     Nada
;     Escudo de madera
;     Escudo de acero
;     Escudo de zafiro
;     Hiperescudo

; No hay mas lineas
	defw 00000h		;9c6e

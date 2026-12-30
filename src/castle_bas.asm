; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - CASTLE.BAS: el castillo, 509 lineas
; Es el fichero CASTLE.BAS. El mismo programa, solo en texto: src/castle.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A     cuentas; el numero al azar; el dato que se lee
;   A$    el mensaje que se va a escribir, o el programa al que se va
;   A()   el monstruo: 1 HP, 2 ataque, 3 defensa, 4 rapidez, 5 % de huir, 6 % de aguantar, 7 hechizo, 8 dinero, 9 experiencia. Al subir de nivel, lo que sube
;   B     cuentas; lo que se resta a los MP
;   B$    una letra o un rotulo
;   B$()  los nombres de los siete objetos
;   BT    1 en una pelea
;   D     el danio
;   ES    1 si al heroe le han sellado los hechizos
;   GX    el ultimo pueblo donde se guardo: alli se aparece al morir
;   HP()  el heroe: 0 nivel, 1 HP, 2 MP, 3 fuerza, 4 rapidez, 5 ataque, 6 defensa, 7 y 8 maximos, 9 dinero, 10 experiencia, 11 espada, 12 armadura, 13 escudo
;   I     cuentas
;   IJ    1 si ya se ha usado el espejo contra Nesty Ruba
;   IV()  la bolsa, diez huecos: 1 hierba, 2 pergamino, 3 perfume, 4 vino, 5 orbe, 6 emblema, 7 espejo
;   J     cuentas; el hueco de la bolsa
;   K     cuentas; en el pueblo 2, 1 si se lleva el emblema
;   M$    el nombre del monstruo
;   MP    la casilla del mapa que se pinta
;   NA$   el nombre del jugador
;   Q     la opcion elegida; en una pelea, que monstruo del renglon
;   S     el cursor o el mando; al azar, si se falla
;   SE    1 si al monstruo le han sellado los hechizos
;   ST    el ataque del heroe en esta pelea
;   SW    1 si el monstruo duerme
;   TK    1 si el monstruo ya se ha reforzado
;   V     dibujo pequenio (1) o grande (0); en los pueblos no lo lee nadie
;   W     cuantos hay en la lista; en el titulo, la opcion
;   WS    1 si el heroe duerme
;   X     donde se escribe o se pinta: columna
;   XY    la casilla del heroe: su direccion en el mapa, desde D000
;   Y     donde se escribe o se pinta: fila

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; El castillo
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,0bch,0dbh	;8005   '●●●●     シロ
	defb 000h
l10_fin:

; El castillo (cuatro plantas): el espejo divino y Nesty Ruba
l20:	defw l20_fin,20		;8014   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h	;8018   '●●●●
	defb 000h
l20_fin:
l30:	defw l30_fin,30		;8020   30
	defb 03ah,08fh,0e6h,085h,085h,085h,085h	;8024   '●●●●
	defb 000h
l30_fin:
l40:	defw l40_fin,40		;802c   40
	defb 0cdh,0b7h,0efh,013h,03ah	;8030   MAXFILES=2:
	defb 0b0h,022h,047h,052h,050h,03ah,022h,041h,053h,023h,012h,03ah	;8035   OPEN"GRP:"AS#1:
	defb 086h,020h,048h,050h,028h,00fh,00dh,029h,03ah	;8041   DIM HP(13):
	defb 0bdh,020h,00fh,00fh	;804a   COLOR 15
	defb 000h
l40_fin:

; Recoge la partida del disco en memoria
l50:	defw l50_fin,50		;804f   50
	defb 0b0h,022h,04dh,045h,04dh,03ah,052h,050h,047h,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;8053   OPEN"MEM:RPG.DAT" FOR INPUT AS#2
	defb 000h
l50_fin:
l60:	defw l60_fin,60		;806b   60
	defb 085h,023h,013h,02ch,04eh,041h,024h	;806f   INPUT#2,NA$
	defb 000h
l60_fin:
l70:	defw l70_fin,70		;8077   70
	defb 085h,023h,013h,02ch,048h,050h,028h,011h,029h,02ch,048h,050h,028h,012h,029h,02ch,048h,050h,028h,013h,029h,02ch,048h,050h	;807b   INPUT#2,HP(0),HP(1),HP(2),HP(3),HP(4),HP(5),HP(6),HP(7),HP(8),HP(9),HP(10),HP(11),HP(12),HP(13)
	defb 028h,014h,029h,02ch,048h,050h,028h,015h,029h,02ch,048h,050h,028h,016h,029h,02ch,048h,050h,028h,017h,029h,02ch,048h,050h	;8093
	defb 028h,018h,029h,02ch,048h,050h,028h,019h,029h,02ch,048h,050h,028h,01ah,029h,02ch,048h,050h,028h,00fh,00ah,029h,02ch,048h	;80ab
	defb 050h,028h,00fh,00bh,029h,02ch,048h,050h,028h,00fh,00ch,029h,02ch,048h,050h,028h,00fh,00dh,029h	;80c3
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;80d7   80
	defb 085h,023h,013h,02ch,049h,056h,028h,011h,029h,02ch,049h,056h,028h,012h,029h,02ch,049h,056h,028h,013h,029h,02ch,049h,056h	;80db   INPUT#2,IV(0),IV(1),IV(2),IV(3),IV(4),IV(5),IV(6),IV(7),IV(8),IV(9)
	defb 028h,014h,029h,02ch,049h,056h,028h,015h,029h,02ch,049h,056h,028h,016h,029h,02ch,049h,056h,028h,017h,029h,02ch,049h,056h	;80f3
	defb 028h,018h,029h,02ch,049h,056h,028h,019h,029h,02ch,049h,056h,028h,01ah,029h	;810b
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;811b   90
	defb 085h,023h,013h,02ch,058h,059h,02ch,047h,058h	;811f   INPUT#2,XY,GX
	defb 000h
l90_fin:

; Si se vuelve de una pelea, la cueva ya estaba cargada
l100:	defw l100_fin,100		;8129   100
	defb 0b4h,023h,013h,03ah	;812d   CLOSE#2:
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;8131   A=RND(-TIME)
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;813a   110
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0f0h,0eeh,015h,020h,0dah	;813e   IF PEEK(&HDA00)<>4 THEN
	defb 020h,00eh,082h,000h	;814c    130
	defb 000h
l110_fin:

; Al volver de una pelea, la ventana estaba guardada en la pagina 1
l120:	defw l120_fin,120		;8151   120
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,01ah,02ch,00fh	;8155   COPY(0,0)-(111,111),1 TO (26,26),0:
	defb 01ah,029h,02ch,011h,03ah	;816d
	defb 042h,054h,0efh,011h,03ah	;8172   BT=0:
	defb 089h,020h,00eh,0f0h,000h	;8177   GOTO 240
	defb 000h
l120_fin:

; Ventana vacia, y los monstruos del castillo a la pagina 3
l130:	defw l130_fin,130		;817d   130
	defb 0afh,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,02ch,042h,046h	;8181   LINE(26,26)-(137,137),0,BF
	defb 000h
l130_fin:
l135:	defw l135_fin,135		;8197   135
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;819b   SETPAGE,3:
	defb 0cfh,022h,04dh,04fh,04eh,053h,054h,045h,052h,035h,02eh,044h,041h,054h,022h,02ch,053h,03ah	;81a3   BLOAD"MONSTER5.DAT",S:
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;81b5   SETPAGE,0
	defb 000h
l135_fin:

; La escalera de la entrada
l140:	defw l140_fin,140		;81bd   140
	defb 058h,059h,0efh,00ch,032h,0d2h	;81c1   XY=&HD232
	defb 000h
l140_fin:

; Con ESC apretado al entrar, se aparece en la cuarta planta, a un paso de la escalera del final
l150:	defw l150_fin,150		;81c8   150
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,01bh,029h,020h,0dah	;81cc   IF INKEY$=CHR$(27) THEN
	defb 020h,058h,059h,0efh,00ch,053h,0d9h	;81d8    XY=&HD953
	defb 000h
l150_fin:

; Prepara el marco de la bolsa y ensenia la ventana
l160:	defw l160_fin,160		;81e0   160
	defb 08dh,020h,00eh,04ch,009h	;81e4   GOSUB 2380
	defb 000h
l160_fin:

; Pinta las 7 x 7 casillas de alrededor
l170:	defw l170_fin,170		;81ea   170
	defb 058h,0efh,00fh,01ah,03ah	;81ee   X=26:
	defb 059h,0efh,00fh,030h,03ah	;81f3   Y=48:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,04eh	;81f8   MP=XY-78
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;8201   180
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,018h,03ah	;8205   FOR J=1 TO 7:
	defb 082h,020h,049h,0efh,04dh,050h,020h,0d9h,020h,04dh,050h,0f1h,017h,03ah	;820f   FOR I=MP TO MP+6:
	defb 041h,0efh,0ffh,097h,028h,049h,029h	;821d   A=PEEK(I)
	defb 000h
l180_fin:

; Pinta las casillas
l190:	defw l190_fin,190		;8225   190
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,020h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,02fh,029h	;8229   COPY (A*16,32)-(A*16+15,47),2 TO (X,Y),2:
	defb 02ch,013h,020h,0d9h,020h,028h,058h,02ch,059h,029h,02ch,013h,03ah	;8241
	defb 058h,0efh,058h,0f1h,00fh,010h	;824e   X=X+16
	defb 000h
l190_fin:
l200:	defw l200_fin,200		;8255   200
	defb 083h,03ah	;8259   NEXT:
	defb 04dh,050h,0efh,04dh,050h,0f1h,00fh,019h,03ah	;825b   MP=MP+25:
	defb 058h,0efh,00fh,01ah,03ah	;8264   X=26:
	defb 059h,0efh,059h,0f1h,00fh,010h,03ah	;8269   Y=Y+16:
	defb 083h	;8270   NEXT
	defb 000h
l200_fin:

; Prepara el marco de la bolsa y ensenia la ventana
l220:	defw l220_fin,220		;8272   220
	defb 0d6h,028h,00fh,01ah,02ch,00fh,030h,029h,0f2h,028h,00fh,089h,02ch,00fh,09fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,01ah	;8276   COPY(26,48)-(137,159),2 TO (26,26),0:
	defb 02ch,00fh,01ah,029h,02ch,011h,03ah	;828e
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;8295   A=RND(-TIME)
	defb 000h
l220_fin:

; Si se acaba de llegar, su musica: la 4 en las cuevas y la 5 en el castillo
l230:	defw l230_fin,230		;829e   230
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0f0h,0eeh,015h,020h,0dah	;82a2   IF PEEK(&HDA00)<>4 THEN
	defb 020h,05fh,053h,04fh,055h,054h,028h,016h,029h,03ah	;82b0    _SOUT(5):
	defb 098h,020h,00ch,000h,0dah,02ch,015h	;82ba   POKE &HDA00,4
	defb 000h
l230_fin:

; El heroe: dos sprites, y otro con la espada si se lleva alguna
l240:	defw l240_fin,240		;82c2   240
	defb 0b3h,0c7h,020h,014h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;82c6   PUTSPRITE 3,(74,72):
	defb 0b3h,0c7h,020h,015h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;82d3   PUTSPRITE 4,(74,72)
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;82e0   250
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0eeh,011h,020h,0dah	;82e4   IF HP(11)>0 THEN
	defb 020h,0b3h,0c7h,020h,013h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;82f0    PUTSPRITE 2,(74,72):
	defb 089h,020h,00eh,018h,001h,020h	;82fe   GOTO 280 
	defb 03ah,0a1h,020h,00eh,018h,001h	;8304   ELSE 280
	defb 000h
l250_fin:

; Con un numero de casilla de 7 en adelante se esta en una entrada
l260:	defw l260_fin,260		;830b   260
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,043h,052h,04fh,04fh,04ch	;830f   '●●●●●●●●●●●   SCROOL
	defb 000h
l260_fin:

; En una escalera
l270:	defw l270_fin,270		;8327   270
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,015h,020h,0f7h,020h,0ffh,097h,028h,058h,059h,029h,0efh,016h,020h,0dah	;832b   IF PEEK(XY)=4 OR PEEK(XY)=5 THEN
	defb 020h,00eh,0e0h,001h	;8342    480
	defb 000h
l270_fin:

; Espera un movimiento, o el boton para el menu
l280:	defw l280_fin,280		;8347   280
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;834b   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;835b   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8362    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,080h,002h,020h	;8374    640 
	defb 03ah,0a1h,020h,00eh,018h,001h	;8379   ELSE 280
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;8380   290
	defb 095h,020h,053h,020h,089h,020h,00eh,02ch,001h,02ch,00eh,018h,001h,02ch,00eh,054h,001h,02ch,00eh,018h,001h,02ch,00eh,07ch	;8384   ON S GOTO 300,280,340,280,380,280,420,280
	defb 001h,02ch,00eh,018h,001h,02ch,00eh,0a4h,001h,02ch,00eh,018h,001h	;839c
	defb 000h
l290_fin:

; Arriba: mira la casilla, corre la ventana un renglon en la pagina 2, pinta la fila nueva y la ensenia
l300:	defw l300_fin,300		;83aa   300
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,055h,050h	;83ae   '♦♦♦♦♦♦♦♦♦♦♦   UP
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;83c2   310
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,00fh,019h,029h,03ah	;83c6   A=PEEK(XY-25):
	defb 08dh,020h,00eh,0d6h,001h,03ah	;83d2   GOSUB 470:
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,079h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;83d8   COPY (26,26)-(137,121),0 TO (26,72),2
	defb 01ah,02ch,00fh,048h,029h,02ch,013h	;83f0
	defb 000h
l310_fin:

; La fila nueva por arriba
l320:	defw l320_fin,320		;83f8   320
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,067h,03ah	;83fc   MP=XY-103:
	defb 058h,0efh,00fh,01ah,03ah	;8405   X=26:
	defb 082h,020h,049h,0efh,04dh,050h,020h,0d9h,020h,04dh,050h,0f1h,017h,03ah	;840a   FOR I=MP TO MP+6:
	defb 041h,0efh,0ffh,097h,028h,049h,029h,03ah	;8418   A=PEEK(I):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,020h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,02fh,029h	;8420   COPY (A*16,32)-(A*16+15,47),2 TO (X,56),2:
	defb 02ch,013h,020h,0d9h,020h,028h,058h,02ch,00fh,038h,029h,02ch,013h,03ah	;8438
	defb 058h,0efh,058h,0f1h,00fh,010h,03ah	;8446   X=X+16:
	defb 083h,03ah	;844d   NEXT:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,019h	;844f   XY=XY-25
	defb 000h
l320_fin:

; Arriba: mira la casilla, corre la ventana un renglon en la pagina 2, pinta la fila nueva y la ensenia
l330:	defw l330_fin,330		;8458   330
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;845c   COPY (26,56)-(137,167),2 TO (26,26),0:
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h,03ah	;8474
	defb 089h,020h,00eh,03ah,002h	;847c   GOTO 570
	defb 000h
l330_fin:

; Derecha: lo mismo con la columna
l340:	defw l340_fin,340		;8482   340
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,052h,049h,047h,048h,054h	;8486   '♦♦♦♦♦♦♦♦♦♦♦   RIGHT
	defb 000h
l340_fin:
l350:	defw l350_fin,350		;849d   350
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,012h,029h,03ah	;84a1   A=PEEK(XY+1):
	defb 08dh,020h,00eh,0d6h,001h,03ah	;84ac   GOSUB 470:
	defb 0d6h,020h,028h,00fh,02ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;84b2   COPY (42,26)-(137,137),0 TO (26,56),2
	defb 01ah,02ch,00fh,038h,029h,02ch,013h	;84ca
	defb 000h
l350_fin:

; La columna nueva por la derecha
l360:	defw l360_fin,360		;84d2   360
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,047h,03ah	;84d6   MP=XY-71:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,017h,03ah	;84df   FOR I=0 TO 6:
	defb 041h,0efh,0ffh,097h,028h,04dh,050h,029h,03ah	;84e9   A=PEEK(MP):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,020h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,02fh,029h	;84f2   COPY (A*16,32)-(A*16+15,47),2 TO (122,I*16+56),2:
	defb 02ch,013h,020h,0d9h,020h,028h,00fh,07ah,02ch,049h,0f3h,00fh,010h,0f1h,00fh,038h,029h,02ch,013h,03ah	;850a
	defb 04dh,050h,0efh,04dh,050h,0f1h,00fh,019h,03ah	;851e   MP=MP+25:
	defb 083h,03ah	;8527   NEXT:
	defb 058h,059h,0efh,058h,059h,0f1h,012h	;8529   XY=XY+1
	defb 000h
l360_fin:

; Derecha: lo mismo con la columna
l370:	defw l370_fin,370		;8531   370
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;8535   COPY (26,56)-(137,167),2 TO (26,26),0:
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h,03ah	;854d
	defb 089h,020h,00eh,03ah,002h	;8555   GOTO 570
	defb 000h
l370_fin:

; Abajo
l380:	defw l380_fin,380		;855b   380
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,044h,04fh,057h,04eh	;855f   '♦♦♦♦♦♦♦♦♦♦♦   DOWN
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;8575   390
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,00fh,019h,029h,03ah	;8579   A=PEEK(XY+25):
	defb 08dh,020h,00eh,0d6h,001h,03ah	;8585   GOSUB 470:
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,02ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;858b   COPY (26,42)-(137,137),0 TO (26,56),2
	defb 01ah,02ch,00fh,038h,029h,02ch,013h	;85a3
	defb 000h
l390_fin:

; La fila nueva por abajo
l400:	defw l400_fin,400		;85ab   400
	defb 04dh,050h,0efh,058h,059h,0f1h,00fh,061h,03ah	;85af   MP=XY+97:
	defb 058h,0efh,00fh,01ah,03ah	;85b8   X=26:
	defb 082h,020h,049h,0efh,04dh,050h,020h,0d9h,020h,04dh,050h,0f1h,017h,03ah	;85bd   FOR I=MP TO MP+6:
	defb 041h,0efh,0ffh,097h,028h,049h,029h,03ah	;85cb   A=PEEK(I):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,020h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,02fh,029h	;85d3   COPY (A*16,32)-(A*16+15,47),2 TO (X,152),2:
	defb 02ch,013h,020h,0d9h,020h,028h,058h,02ch,00fh,098h,029h,02ch,013h,03ah	;85eb
	defb 058h,0efh,058h,0f1h,00fh,010h,03ah	;85f9   X=X+16:
	defb 083h,03ah	;8600   NEXT:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,019h	;8602   XY=XY+25
	defb 000h
l400_fin:

; Abajo
l410:	defw l410_fin,410		;860b   410
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;860f   COPY (26,56)-(137,167),2 TO (26,26),0:
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h,03ah	;8627
	defb 089h,020h,00eh,03ah,002h	;862f   GOTO 570
	defb 000h
l410_fin:

; Izquierda
l420:	defw l420_fin,420		;8635   420
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,04ch,045h,046h,054h	;8639   '♦♦♦♦♦♦♦♦♦♦♦   LEFT
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;864f   430
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,012h,029h,03ah	;8653   A=PEEK(XY-1):
	defb 08dh,020h,00eh,0d6h,001h,03ah	;865e   GOSUB 470:
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,079h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;8664   COPY (26,26)-(121,137),0 TO (42,56),2
	defb 02ah,02ch,00fh,038h,029h,02ch,013h	;867c
	defb 000h
l430_fin:

; La columna nueva por la izquierda
l440:	defw l440_fin,440		;8684   440
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,04fh,03ah	;8688   MP=XY-79:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,017h,03ah	;8691   FOR I=0 TO 6:
	defb 041h,0efh,0ffh,097h,028h,04dh,050h,029h,03ah	;869b   A=PEEK(MP):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,020h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,02fh,029h	;86a4   COPY (A*16,32)-(A*16+15,47),2 TO (26,I*16+56),2:
	defb 02ch,013h,020h,0d9h,020h,028h,00fh,01ah,02ch,049h,0f3h,00fh,010h,0f1h,00fh,038h,029h,02ch,013h,03ah	;86bc
	defb 04dh,050h,0efh,04dh,050h,0f1h,00fh,019h,03ah	;86d0   MP=MP+25:
	defb 083h,03ah	;86d9   NEXT:
	defb 058h,059h,0efh,058h,059h,0f2h,012h	;86db   XY=XY-1
	defb 000h
l440_fin:

; Izquierda
l450:	defw l450_fin,450		;86e3   450
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;86e7   COPY (26,56)-(137,167),2 TO (26,26),0:
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h,03ah	;86ff
	defb 089h,020h,00eh,03ah,002h	;8707   GOTO 570
	defb 000h
l450_fin:

; Por las paredes no se pasa
l460:	defw l460_fin,460		;870d   460   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0b2h,0c4h,0deh,0b3h,020h,0cah,0ddh	;8711   '●●●●●●●●●●●   イト゛ウ ハンテイ
	defb 0c3h,0b2h	;8729
	defb 000h
l460_fin:

; Por paredes, pebeteros y puertas (6 a 13) no se pasa
l470:	defw l470_fin,470		;872c   470
	defb 08bh,020h,041h,0eeh,016h,020h,0f6h,020h,041h,0f0h,00fh,00eh,020h,0dah	;8730   IF A>5 AND A<14 THEN
	defb 020h,08eh,020h,00eh,018h,001h,020h	;873e    RETURN 280 
	defb 03ah,0a1h,020h,08eh	;8745   ELSE RETURN
	defb 000h
l470_fin:

; Subir es sumar 625 (una planta) y bajar, restarlos
l480:	defw l480_fin,480		;874a   480
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,016h,020h,0dah	;874e   IF PEEK(XY)=5 THEN
	defb 020h,058h,059h,0efh,058h,059h,0f1h,01ch,071h,002h,03ah	;875a    XY=XY+625:
	defb 089h,020h,00eh,0feh,001h,020h	;8765   GOTO 510 
	defb 03ah,0a1h,020h,058h,059h,0efh,058h,059h,0f2h,01ch,071h,002h,03ah	;876b   ELSE XY=XY-625:
	defb 089h,020h,00eh,0feh,001h	;8778   GOTO 510
	defb 000h
l480_fin:

; Salir al vacio desde una planta alta es caerse fuera del castillo
l490:	defw l490_fin,490		;877e   490
	defb 08bh,020h,058h,059h,0eeh,00ch,04ch,0d2h,020h,0dah	;8782   IF XY>&HD24C THEN
	defb 020h,08dh,020h,00eh,00ah,00ah	;878c    GOSUB 2570
	defb 000h
l490_fin:

; Al campo, en la casilla del castillo
l500:	defw l500_fin,500		;8793   500
	defb 041h,024h,0efh,022h,04ch,041h,04eh,044h,022h,03ah	;8797   A$="LAND":
	defb 058h,059h,0efh,00ch,069h,0d1h,03ah	;87a1   XY=&HD169:
	defb 089h,020h,00eh,016h,008h	;87a8   GOTO 2070
	defb 000h
l500_fin:

; La ventana se cierra
l510:	defw l510_fin,510		;87ae   510
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;87b2   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;87bc   PUTSPRITE I,(0,215):
	defb 083h	;87c8   NEXT
	defb 000h
l510_fin:
l520:	defw l520_fin,520		;87ca   520
	defb 041h,0efh,00fh,01ah,03ah	;87ce   A=26:
	defb 042h,0efh,00fh,089h	;87d3   B=137
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;87d8   530
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,038h	;87dc   FOR I=1 TO 56
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;87e7   540
	defb 0afh,028h,00fh,01ah,02ch,041h,029h,0f2h,028h,00fh,089h,02ch,041h,029h,02ch,011h,03ah	;87eb   LINE(26,A)-(137,A),0:
	defb 0afh,028h,00fh,01ah,02ch,042h,029h,0f2h,028h,00fh,089h,02ch,042h,029h,02ch,011h	;87fc   LINE(26,B)-(137,B),0
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;880d   550
	defb 041h,0efh,041h,0f1h,013h,03ah	;8811   A=A+2:
	defb 042h,0efh,042h,0f2h,013h,03ah	;8817   B=B-2:
	defb 083h	;881d   NEXT
	defb 000h
l550_fin:

; Si se ha subido la escalera del final, a por Nesty Ruba
l560:	defw l560_fin,560		;881f   560
	defb 08bh,020h,058h,059h,0efh,00ch,0ddh,0dbh,020h,0dah	;8823   IF XY=&HDBDD THEN
	defb 020h,00eh,05ah,00ah,020h	;882d    2650 
	defb 03ah,0a1h,020h,00eh,0aah,000h	;8832   ELSE 170
	defb 000h
l560_fin:

; Un agujero (0): se cae a la planta de abajo
l570:	defw l570_fin,570		;8839   570
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,011h,020h,0dah	;883d   IF PEEK(XY)=0 THEN
	defb 020h,08dh,020h,00eh,00ah,00ah,03ah	;8849    GOSUB 2570:
	defb 058h,059h,0efh,058h,059h,0f2h,01ch,071h,002h,03ah	;8850   XY=XY-625:
	defb 089h,020h,00eh,0feh,001h	;885a   GOTO 510
	defb 000h
l570_fin:

; El 14 es lo de fuera
l580:	defw l580_fin,580		;8860   580
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,00eh,020h,0dah	;8864   IF PEEK(XY)=14 THEN
	defb 020h,00eh,0eah,001h	;8871    490
	defb 000h
l580_fin:

; Trampa de la cuarta planta: al salir del cuarto de la escalera se cierra la puerta detras
l590:	defw l590_fin,590		;8876   590
	defb 08bh,020h,058h,059h,0efh,00ch,007h,0d8h,020h,0f6h,020h,0ffh,097h,028h,00ch,0eeh,0d7h,029h,0efh,012h,020h,0dah	;887a   IF XY=&HD807 AND PEEK(&HD7EE)=1 THEN
	defb 020h,00eh,058h,002h,020h	;8890    600 
	defb 03ah,0a1h,020h,00eh,06ch,002h	;8895   ELSE 620
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;889c   600
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,020h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,02fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ah	;88a0   COPY(208,32)-(223,47),2 TO (74,58),0
	defb 02ch,00fh,03ah,029h,02ch,011h	;88b8
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;88bf   610
	defb 05fh,053h,04fh,055h,054h,028h,00fh,013h,029h,03ah	;88c3   _SOUT(19):
	defb 098h,020h,00ch,0eeh,0d7h,02ch,00fh,00dh	;88cd   POKE &HD7EE,13
	defb 000h
l610_fin:

; Una pelea de cada diez pasos
l620:	defw l620_fin,620		;88d6   620
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;88da   A=INT(RND(1)*10+1):
	defb 08bh,020h,041h,0efh,016h,020h,0dah	;88eb   IF A=5 THEN
	defb 020h,00eh,076h,002h,020h	;88f2    630 
	defb 03ah,0a1h,020h,00eh,004h,001h	;88f7   ELSE 260
	defb 000h
l620_fin:

; A pelear
l630:	defw l630_fin,630		;88fe   630
	defb 0d6h,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,011h,02ch	;8902   COPY(26,26)-(137,137),0 TO (0,0),1:
	defb 011h,029h,02ch,012h,03ah	;891a
	defb 051h,0efh,011h,03ah	;891f   Q=0:
	defb 089h,020h,00eh,0f4h,00bh	;8923   GOTO 3060
	defb 000h
l630_fin:

; El menu: hechizo, objeto y mirar
l640:	defw l640_fin,640		;8929   640
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bah,0cfh,0ddh,0c4h,0deh	;892d   '●●●●●●●●●●   コマント゛
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;8943   650
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8947   IF INKEY$<>"" THEN
	defb 020h,00eh,08ah,002h	;8950    650
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;8955   660
	defb 0d6h,028h,00fh,05ah,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,032h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;8959   COPY(90,7)-(153,50),0 TO (160,48),2
	defb 00fh,030h,029h,02ch,013h	;8971
	defb 000h
l660_fin:
l670:	defw l670_fin,670		;8977   670
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,02bh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,05ah,02ch	;897b   COPY(128,0)-(191,43),1 TO (90,7),0
	defb 018h,029h,02ch,011h	;8993
	defb 000h
l670_fin:
l680:	defw l680_fin,680		;8998   680
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,00fh,013h,029h,02ch,00fh,00ah,03ah	;899c   PUTSPRITE 0,(96,19),10:
	defb 059h,0efh,00fh,013h,03ah	;89ac   Y=19:
	defb 051h,0efh,012h	;89b1   Q=1
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;89b5   690
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;89b9   FOR I=1 TO 50:
	defb 083h	;89c4   NEXT
	defb 000h
l690_fin:

; Elige
l700:	defw l700_fin,700		;89c6   700
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;89ca   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;89da   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;89e1    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0e4h,002h,020h	;89f6    740 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;89fb   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,00ch,003h,020h	;8a0f    780 
	defb 03ah,0a1h,020h,00eh,0bch,002h	;8a14   ELSE 700
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;8a1b   710
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;8a1f   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;8a2c    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;8a33   Y=Y-9:
	defb 089h,020h,00eh,0dah,002h	;8a39   GOTO 730
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;8a3f   720
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,014h,020h,0dah	;8a43   IF S=5 AND Q<3 THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;8a50    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,020h	;8a57   Y=Y+9 
	defb 03ah,0a1h,020h,00eh,0bch,002h	;8a5d   ELSE 700
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;8a64   730
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,02ch,00fh,00ah,03ah	;8a68   PUTSPRITE 0,(96,Y),10:
	defb 08dh,020h,00eh,0ech,009h,03ah	;8a77   GOSUB 2540:
	defb 089h,020h,00eh,0bch,002h	;8a7d   GOTO 700
	defb 000h
l730_fin:

; Cierra el menu y sigue
l740:	defw l740_fin,740		;8a83   740
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8a87   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,05bh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;8a93   COPY(160,48)-(223,91),2 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;8aab
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8ab1   750
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8ab5   IF INKEY$<>"" THEN
	defb 020h,00eh,0eeh,002h,020h	;8abe    750 
	defb 03ah,0a1h,020h,00eh,0f0h,000h	;8ac3   ELSE 240
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;8aca   760
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;8ace   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh	;8ae6
	defb 00dh,029h,020h,0dah	;8afe
	defb 020h,00eh,002h,003h,020h	;8b02    770 
	defb 03ah,0a1h,020h,00eh,0f8h,002h	;8b07   ELSE 760
	defb 000h
l760_fin:
l770:	defw l770_fin,770		;8b0e   770
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8b12   PUTSPRITE 0,(0,215):
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;8b1e   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0eeh,002h	;8b34   GOTO 750
	defb 000h
l770_fin:

; A lo que se haya elegido
l780:	defw l780_fin,780		;8b3a   780
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8b3e   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,05bh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;8b4a   COPY(160,48)-(223,91),2 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;8b62
	defb 000h
l780_fin:
l790:	defw l790_fin,790		;8b68   790
	defb 095h,020h,051h,020h,089h,020h,00eh,02ah,003h,02ch,00eh,014h,005h,02ch,00eh,04eh,007h	;8b6c   ON Q GOTO 810,1300,1870
	defb 000h
l790_fin:
l800:	defw l800_fin,800		;8b7e   800
	defb 089h,020h,00eh,0e4h,002h	;8b82   GOTO 740
	defb 000h
l800_fin:

; Los hechizos: con nivel 1 no se sabe ninguno
l810:	defw l810_fin,810		;8b88   810
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh	;8b8c   '●●●●●●●●●●   シ゛ュモン
	defb 000h
l810_fin:

; Con nivel 1 no se sabe ninguno
l820:	defw l820_fin,820		;8ba2   820
	defb 08bh,020h,048h,050h,028h,011h,029h,0efh,012h,020h,0dah	;8ba6   IF HP(0)=1 THEN
	defb 020h,00eh,03eh,003h,020h	;8bb1    830 
	defb 03ah,0a1h,020h,00eh,052h,003h	;8bb6   ELSE 850
	defb 000h
l820_fin:

; Con nivel 1 no se sabe ningun hechizo. Aqui falta el PSET que coloca el texto
l830:	defw l830_fin,830		;8bbd   830
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,0e0h,0deh,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,095h,0eeh	;8bc1   PRINT#1,NA$+"は また゛ し゛ゅもんを おほ゛えていません。"
	defb 0deh,094h,0e3h,092h,0efh,09eh,0fdh,0a1h,022h	;8bd9
	defb 000h
l830_fin:
;     aun no ha aprendido ningun hechizo.

; Los hechizos: con nivel 1 no se sabe ninguno
l840:	defw l840_fin,840		;8be3   840
	defb 08bh,020h,042h,054h,020h,0dah	;8be7   IF BT THEN
	defb 020h,00eh,082h,005h,020h	;8bed    1410 
	defb 03ah,0a1h,020h,00eh,0f8h,002h	;8bf2   ELSE 760
	defb 000h
l840_fin:

; Abre la lista de los que se saben
l850:	defw l850_fin,850		;8bf9   850
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;8bfd   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8c07   PUTSPRITE I,(0,215):
	defb 083h	;8c13   NEXT
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;8c15   860
	defb 0d6h,028h,00fh,050h,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,05fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;8c19   COPY(80,7)-(153,95),0 TO (160,48),2:
	defb 00fh,030h,029h,02ch,013h,03ah	;8c31
	defb 08dh,020h,00eh,0deh,008h	;8c37   GOSUB 2270
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;8c3d   870
	defb 051h,0efh,012h,03ah	;8c41   Q=1:
	defb 059h,0efh,00fh,013h,03ah	;8c45   Y=19:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah	;8c4a   PUTSPRITE 0,(86,Y),10
	defb 000h
l870_fin:

; Elige hechizo
l880:	defw l880_fin,880		;8c59   880
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;8c5d   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;8c6d   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8c74    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0a2h,003h,020h	;8c89    930 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8c8e   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0c0h,003h,020h	;8ca2    960 
	defb 03ah,0a1h,020h,00eh,070h,003h	;8ca7   ELSE 880
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;8cae   890
	defb 095h,020h,053h,020h,089h,020h,00eh,084h,003h,02ch,00eh,070h,003h,02ch,00eh,070h,003h,02ch,00eh,070h,003h,02ch,00eh,08eh	;8cb2   ON S GOTO 900,880,880,880,910,880,880,880
	defb 003h,02ch,00eh,070h,003h,02ch,00eh,070h,003h,02ch,00eh,070h,003h	;8cca
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;8cd8   900
	defb 08bh,020h,051h,0efh,012h,020h,0dah	;8cdc   IF Q=1 THEN
	defb 020h,00eh,070h,003h,020h	;8ce3    880 
	defb 03ah,0a1h,020h,051h,0efh,051h,0f2h,012h,03ah	;8ce8   ELSE Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;8cf1   Y=Y-9:
	defb 089h,020h,00eh,098h,003h	;8cf7   GOTO 920
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;8cfd   910
	defb 08bh,020h,051h,0efh,057h,020h,0dah	;8d01   IF Q=W THEN
	defb 020h,00eh,070h,003h,020h	;8d08    880 
	defb 03ah,0a1h,020h,051h,0efh,051h,0f1h,012h,03ah	;8d0d   ELSE Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah	;8d16   Y=Y+9
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;8d1c   920
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah,03ah	;8d20   PUTSPRITE 0,(86,Y),10:
	defb 08dh,020h,00eh,0ech,009h,03ah	;8d2f   GOSUB 2540:
	defb 089h,020h,00eh,070h,003h	;8d35   GOTO 880
	defb 000h
l920_fin:

; Se deja
l930:	defw l930_fin,930		;8d3b   930
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8d3f   PUTSPRITE 0,(0,215)
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;8d4b   940
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,088h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;8d4f   COPY(160,48)-(233,136),2 TO (80,7),0
	defb 02ch,018h,029h,02ch,011h	;8d67
	defb 000h
l940_fin:

; Se deja; en una pelea, vuelve a su menu
l950:	defw l950_fin,950		;8d6d   950
	defb 08bh,020h,042h,054h,020h,0dah	;8d71   IF BT THEN
	defb 020h,00eh,0dah,00ch,020h	;8d77    3290 
	defb 03ah,0a1h,020h,00eh,0eeh,002h	;8d7c   ELSE 750
	defb 000h
l950_fin:

; Cierra la lista
l960:	defw l960_fin,960		;8d83   960
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0bch,0d6h	;8d87   '●●●●●●●●●●   シ゛ュモン シヨウ
	defb 0b3h	;8d9f
	defb 000h
l960_fin:

; Cierra la lista de hechizos
l970:	defw l970_fin,970		;8da1   970
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8da5   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,088h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;8db1   COPY(160,48)-(233,136),2 TO (80,7),0
	defb 02ch,018h,029h,02ch,011h	;8dc9
	defb 000h
l970_fin:
l980:	defw l980_fin,980		;8dcf   980
	defb 08bh,020h,042h,054h,020h,0dah	;8dd3   IF BT THEN
	defb 020h,00eh,0f2h,003h	;8dd9    1010
	defb 000h
l980_fin:

; Cierra la lista
l990:	defw l990_fin,990		;8dde   990
	defb 0b3h,0c7h,020h,014h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;8de2   PUTSPRITE 3,(74,72):
	defb 0b3h,0c7h,020h,015h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;8def   PUTSPRITE 4,(74,72)
	defb 000h
l990_fin:
l1000:	defw l1000_fin,1000		;8dfc   1000
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0eeh,011h,020h,0dah	;8e00   IF HP(11)>0 THEN
	defb 020h,0b3h,0c7h,020h,013h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;8e0c    PUTSPRITE 2,(74,72)
	defb 000h
l1000_fin:

; Con el orbe magico en la bolsa todo cuesta la mitad
l1010:	defw l1010_fin,1010		;8e1a   1010
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;8e1e   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,016h,020h,0dah	;8e28   IF IV(I)=5 THEN
	defb 020h,042h,0efh,013h,020h	;8e33    B=2 
	defb 03ah,0a1h,020h,042h,0efh,012h,03ah	;8e38   ELSE B=1:
	defb 083h	;8e3f   NEXT
	defb 000h
l1010_fin:

; Lo que cuesta, y si no llegan los MP
l1020:	defw l1020_fin,1020		;8e41   1020
	defb 08ch,020h,00eh,046h,00ah,03ah	;8e45   RESTORE 2630:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;8e4b   FOR I=1 TO Q:
	defb 087h,020h,041h,03ah	;8e55   READ A:
	defb 083h	;8e59   NEXT
	defb 000h
l1020_fin:

; No llegan los MP
l1030:	defw l1030_fin,1030		;8e5b   1030
	defb 08bh,020h,048h,050h,028h,013h,029h,0f2h,0ffh,085h,028h,041h,0f4h,042h,029h,0f0h,011h,020h,0dah	;8e5f   IF HP(2)-INT(A/B)<0 THEN
	defb 020h,00eh,010h,004h,020h	;8e72    1040 
	defb 03ah,0a1h,020h,00eh,01ah,004h	;8e77   ELSE 1050
	defb 000h
l1030_fin:
l1040:	defw l1040_fin,1040		;8e7e   1040
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8e82   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,04dh,050h,096h,0deh,020h,0e0h,0f8h,0e5h,092h,021h,022h,03ah	;8e8b   PRINT#1,"MPか゛ たりない!":
	defb 08bh,020h,042h,054h,020h,0dah	;8e9c   IF BT THEN
	defb 020h,00eh,082h,005h,020h	;8ea2    1410 
	defb 03ah,0a1h,020h,00eh,0f8h,002h	;8ea7   ELSE 760
	defb 000h
l1040_fin:
;     No hay MP bastantes!

; Lo cobra
l1050:	defw l1050_fin,1050		;8eae   1050
	defb 041h,0efh,0ffh,085h,028h,041h,0f4h,042h,029h	;8eb2   A=INT(A/B)
	defb 000h
l1050_fin:

; Cobra los MP
l1060:	defw l1060_fin,1060		;8ebc   1060
	defb 048h,050h,028h,013h,029h,0efh,048h,050h,028h,013h,029h,0f2h,041h	;8ec0   HP(2)=HP(2)-A
	defb 000h
l1060_fin:
l1070:	defw l1070_fin,1070		;8ece   1070
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,026h,029h,03ah	;8ed2   PSET(210,38):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,013h,029h	;8edb   PRINT#1,USING"&   &";MID$(STR$(HP(2)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;8ef3
	defb 000h
l1070_fin:

; Dice el hechizo y parpadea la pantalla; en una pelea, sigue alli
l1080:	defw l1080_fin,1080		;8efa   1080
	defb 08ch,020h,00eh,032h,00ah,03ah	;8efe   RESTORE 2610:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;8f04   FOR I=1 TO Q:
	defb 087h,020h,041h,024h,03ah	;8f0e   READ A$:
	defb 083h	;8f13   NEXT
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;8f15   1090
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8f19   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,022h,0f1h,041h,024h,0f1h,022h,086h,020h,0e4h,0e5h,094h,0e0h,021h	;8f22   PRINT#1,NA$+"は "+A$+"を となえた!"
	defb 022h	;8f3a
	defb 000h
l1090_fin:
;     (particula: el sujeto)
;     es el hechizo que lanza!
l1100:	defw l1100_fin,1100		;8f3c   1100
	defb 08dh,020h,00eh,074h,013h,03ah	;8f40   GOSUB 4980:
	defb 08bh,020h,042h,054h,020h,0dah	;8f46   IF BT THEN
	defb 020h,00eh,072h,010h	;8f4c    4210
	defb 000h
l1100_fin:

; Lo que hace cada uno fuera de las peleas
l1110:	defw l1110_fin,1110		;8f51   1110
	defb 095h,020h,051h,020h,08dh,020h,00eh,088h,004h,02ch,00eh,06ah,004h,02ch,00eh,06ah,004h,02ch,00eh,06ah,004h,02ch,00eh,0bah	;8f55   ON Q GOSUB 1160,1130,1130,1130,1210,1280,1130,1130
	defb 004h,02ch,00eh,000h,005h,02ch,00eh,06ah,004h,02ch,00eh,06ah,004h	;8f6d
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;8f7b   1120
	defb 089h,020h,00eh,0f8h,002h	;8f7f   GOTO 760
	defb 000h
l1120_fin:

; Los de ataque, nada
l1130:	defw l1130_fin,1130		;8f85   1130
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;8f89   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,095h,09ah,0f7h,0e5h,096h,08fh,0e0h,021h,022h,03ah	;8f92   PRINT#1,"しかし なにも おこらなかった!":
	defb 089h,020h,00eh,0f8h,002h	;8fa9   GOTO 760
	defb 000h
l1130_fin:
;     Pero no ha pasado nada!

; Bozam: aqui cura de 5 a 10 HP, menos que en el campo
l1140:	defw l1140_fin,1140		;8faf   1140   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0bah,0b3h	;8fb3   '●●●●●●●●●●   シ゛ュモン コウカ
	defb 0b6h	;8fcb
	defb 000h
l1140_fin:
l1150:	defw l1150_fin,1150		;8fcd   1150
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0ceh,0deh,0bbh,0deh,0d1h	;8fd1   '♦♦♦♦♦♦♦♦♦♦   ホ゛サ゛ム
	defb 000h
l1150_fin:

; Bozam: aqui cura de 5 a 10 HP
l1160:	defw l1160_fin,1160		;8fe7   1160
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,016h,029h,03ah	;8feb   A=INT(RND(1)*6+5):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h	;8ffb   HP(1)=HP(1)+A
	defb 000h
l1160_fin:

; Bozam: aqui cura de 5 a 10 HP, menos que en el campo
l1170:	defw l1170_fin,1170		;9009   1170
	defb 08bh,020h,048h,050h,028h,012h,029h,0eeh,048h,050h,028h,018h,029h,020h,0dah	;900d   IF HP(1)>HP(7) THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;901c    HP(1)=HP(7)
	defb 000h
l1170_fin:
l1180:	defw l1180_fin,1180		;9029   1180
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;902d   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h	;9036   PRINT#1,NA$+"の きす゛か゛ かいふくした!"
	defb 022h	;904e
	defb 000h
l1180_fin:
;     ha curado sus heridas.
l1190:	defw l1190_fin,1190		;9050   1190
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;9054   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;905d   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;9075
	defb 08eh	;907c   RETURN
	defb 000h
l1190_fin:

; Rering: la ventana se cierra por arriba y por abajo...
l1200:	defw l1200_fin,1200		;907e   1200   (no se llega nunca)
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0dah,0d8h,0ddh,0b8h,0deh	;9082   '♦♦♦♦♦♦♦♦♦♦   レリンク゛
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;9098   1210
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;909c   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;90a6   PUTSPRITE I,(0,215):
	defb 083h	;90b2   NEXT
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;90b4   1220
	defb 041h,0efh,00fh,01ah,03ah	;90b8   A=26:
	defb 042h,0efh,00fh,089h	;90bd   B=137
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;90c2   1230
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,038h	;90c6   FOR I=1 TO 56
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;90d1   1240
	defb 0afh,028h,00fh,01ah,02ch,041h,029h,0f2h,028h,00fh,089h,02ch,041h,029h,02ch,011h,03ah	;90d5   LINE(26,A)-(137,A),0:
	defb 0afh,028h,00fh,01ah,02ch,042h,029h,0f2h,028h,00fh,089h,02ch,042h,029h,02ch,011h	;90e6   LINE(26,B)-(137,B),0
	defb 000h
l1240_fin:
l1250:	defw l1250_fin,1250		;90f7   1250
	defb 041h,0efh,041h,0f1h,013h,03ah	;90fb   A=A+2:
	defb 042h,0efh,042h,0f2h,013h,03ah	;9101   B=B-2:
	defb 083h	;9107   NEXT
	defb 000h
l1250_fin:

; Rering lleva a la entrada de la cueva
l1260:	defw l1260_fin,1260		;9109   1260
	defb 058h,059h,0efh,00ch,032h,0d2h,03ah	;910d   XY=&HD232:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;9114   LINE(11,161)-(249,199),0,BF:
	defb 08eh,020h,00eh,0aah,000h	;912a   RETURN 170
	defb 000h
l1260_fin:

; Bozariam: cura de 70 a 85 HP
l1270:	defw l1270_fin,1270		;9130   1270
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0ceh,0deh,0bbh,0deh,0d8h,0b1h,0d1h	;9134   '♦♦♦♦♦♦♦♦♦♦   ホ゛サ゛リアム
	defb 000h
l1270_fin:
l1280:	defw l1280_fin,1280		;914c   1280
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,010h,0f1h,00fh,046h,029h,03ah	;9150   A=INT(RND(1)*16+70):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h	;9162   HP(1)=HP(1)+A
	defb 000h
l1280_fin:

; El resto, como en Bozam
l1290:	defw l1290_fin,1290		;9170   1290
	defb 089h,020h,00eh,092h,004h	;9174   GOTO 1170
	defb 000h
l1290_fin:

; Los objetos: si la bolsa esta vacia, lo dice
l1300:	defw l1300_fin,1300		;917a   1300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh	;917e   '●●●●●●●●●●   ト゛ウク゛
	defb 000h
l1300_fin:
l1310:	defw l1310_fin,1310		;9194   1310
	defb 041h,0efh,011h,03ah	;9198   A=0:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;919c   FOR I=0 TO 9:
	defb 041h,0efh,041h,0f1h,049h,056h,028h,049h,029h,03ah	;91a6   A=A+IV(I):
	defb 083h,03ah	;91b0   NEXT:
	defb 08bh,020h,041h,020h,0dah	;91b2   IF A THEN
	defb 020h,00eh,03ch,005h	;91b7    1340
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;91bc   1320
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;91c0   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,091h,0e5h,0e0h,0eah,020h,0e4h,0deh,093h,098h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh	;91c9   PRINT#1,"あなたは と゛うく゛を もっていません。"
	defb 0a1h,022h	;91e1
	defb 000h
l1320_fin:
;     No tienes ningun objeto.
l1330:	defw l1330_fin,1330		;91e4   1330
	defb 08bh,020h,042h,054h,020h,0dah	;91e8   IF BT THEN
	defb 020h,00eh,082h,005h,020h	;91ee    1410 
	defb 03ah,0a1h,020h,00eh,0f8h,002h	;91f3   ELSE 760
	defb 000h
l1330_fin:
l1340:	defw l1340_fin,1340		;91fa   1340
	defb 08bh,020h,042h,054h,0efh,011h,020h,0dah	;91fe   IF BT=0 THEN
	defb 020h,082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;9206    FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9211   PUTSPRITE I,(0,215):
	defb 083h	;921d   NEXT
	defb 000h
l1340_fin:

; Elige objeto
l1350:	defw l1350_fin,1350		;921f   1350
	defb 0d6h,028h,00fh,050h,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,071h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;9223   COPY(80,7)-(153,113),0 TO (160,48),2:
	defb 00fh,030h,029h,02ch,013h,03ah	;923b
	defb 08dh,020h,00eh,024h,009h	;9241   GOSUB 2340
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;9247   1360
	defb 051h,0efh,012h,03ah	;924b   Q=1:
	defb 059h,0efh,00fh,013h,03ah	;924f   Y=19:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah	;9254   PUTSPRITE 0,(86,Y),10
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;9263   1370
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;9267   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;9277   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;927e    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,08ch,005h,020h	;9293    1420 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9298   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0aah,005h,020h	;92ac    1450 
	defb 03ah,0a1h,020h,00eh,05ah,005h	;92b1   ELSE 1370
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;92b8   1380
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;92bc   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;92c9    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;92d0   Y=Y-9:
	defb 089h,020h,00eh,078h,005h	;92d6   GOTO 1400
	defb 000h
l1380_fin:
l1390:	defw l1390_fin,1390		;92dc   1390
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,057h,020h,0dah	;92e0   IF S=5 AND Q<W THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;92ed    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,020h	;92f4   Y=Y+9 
	defb 03ah,0a1h,020h,00eh,05ah,005h	;92fa   ELSE 1370
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;9301   1400
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah,03ah	;9305   PUTSPRITE 0,(86,Y),10:
	defb 08dh,020h,00eh,0ech,009h,03ah	;9314   GOSUB 2540:
	defb 089h,020h,00eh,05ah,005h	;931a   GOTO 1370
	defb 000h
l1400_fin:

; Una pausa, y le toca al enemigo
l1410:	defw l1410_fin,1410		;9320   1410
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0fah,03ah	;9324   FOR I=1 TO 250:
	defb 083h,03ah	;932f   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;9331   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,002h,00dh	;9347   GOTO 3330
	defb 000h
l1410_fin:

; Se deja
l1420:	defw l1420_fin,1420		;934d   1420
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;9351   PUTSPRITE 0,(0,215)
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;935d   1430
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,09ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;9361   COPY(160,48)-(233,154),2 TO (80,7),0
	defb 02ch,018h,029h,02ch,011h	;9379
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;937f   1440
	defb 08bh,020h,042h,054h,020h,0dah	;9383   IF BT THEN
	defb 020h,00eh,0dah,00ch,020h	;9389    3290 
	defb 03ah,0a1h,020h,00eh,0eeh,002h	;938e   ELSE 750
	defb 000h
l1440_fin:

; Cierra la lista
l1450:	defw l1450_fin,1450		;9395   1450
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh,020h,0bch,0d6h	;9399   '●●●●●●●●●●   ト゛ウク゛ シヨウ
	defb 0b3h	;93b1
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;93b3   1460
	defb 041h,0efh,049h,056h,028h,051h,0f2h,012h,029h,03ah	;93b7   A=IV(Q-1):
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;93c1   PUTSPRITE 0,(0,215)
	defb 000h
l1460_fin:
l1470:	defw l1470_fin,1470		;93cd   1470
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,09ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;93d1   COPY(160,48)-(233,154),2 TO (80,7),0:
	defb 02ch,018h,029h,02ch,011h,03ah	;93e9
	defb 08bh,020h,042h,054h,020h,0dah	;93ef   IF BT THEN
	defb 020h,00eh,0dch,005h	;93f5    1500
	defb 000h
l1470_fin:
l1480:	defw l1480_fin,1480		;93fa   1480
	defb 0b3h,0c7h,020h,014h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;93fe   PUTSPRITE 3,(74,72):
	defb 0b3h,0c7h,020h,015h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;940b   PUTSPRITE 4,(74,72)
	defb 000h
l1480_fin:
l1490:	defw l1490_fin,1490		;9418   1490
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0eeh,011h,020h,0dah	;941c   IF HP(11)>0 THEN
	defb 020h,0b3h,0c7h,020h,013h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;9428    PUTSPRITE 2,(74,72)
	defb 000h
l1490_fin:

; Lo que se gasta (1 a 4) sale de la bolsa: corre los demas y su dibujo
l1500:	defw l1500_fin,1500		;9436   1500
	defb 08bh,020h,041h,0eeh,015h,020h,0dah	;943a   IF A>4 THEN
	defb 020h,00eh,0fah,005h	;9441    1530
	defb 000h
l1500_fin:
l1510:	defw l1510_fin,1510		;9446   1510
	defb 082h,020h,049h,0efh,051h,0f2h,012h,020h,0d9h,020h,057h,0f2h,012h,03ah	;944a   FOR I=Q-1 TO W-1:
	defb 049h,056h,028h,049h,029h,0efh,049h,056h,028h,049h,0f1h,012h,029h,03ah	;9458   IV(I)=IV(I+1):
	defb 083h	;9466   NEXT
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;9468   1520
	defb 0d6h,028h,00fh,082h,02ch,028h,051h,0f1h,012h,029h,0f3h,01ah,0f1h,00fh,06bh,029h,0f2h,028h,00fh,0cbh,02ch,057h,0f3h,01ah	;946c   COPY(130,(Q+1)*9+107)-(203,W*9+120),3 TO (130,Q*9+107),3
	defb 0f1h,00fh,078h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,082h,02ch,051h,0f3h,01ah,0f1h,00fh,06bh,029h,02ch,014h	;9484
	defb 000h
l1520_fin:

; Lo que hace cada objeto
l1530:	defw l1530_fin,1530		;949b   1530
	defb 095h,020h,041h,020h,08dh,020h,00eh,00eh,006h,02ch,00eh,04ah,006h,02ch,00eh,008h,007h,02ch,00eh,01ch,007h,02ch,00eh,09ah	;949f   ON A GOSUB 1550,1610,1800,1820,1690,1720,1630
	defb 006h,02ch,00eh,0b8h,006h,02ch,00eh,05eh,006h	;94b7
	defb 000h
l1530_fin:
l1540:	defw l1540_fin,1540		;94c1   1540
	defb 08bh,020h,042h,054h,020h,0dah	;94c5   IF BT THEN
	defb 020h,00eh,0a4h,010h,020h	;94cb    4260 
	defb 03ah,0a1h,020h,00eh,0f8h,002h	;94d0   ELSE 760
	defb 000h
l1540_fin:

; Hierba: cura de 9 a 16 HP
l1550:	defw l1550_fin,1550		;94d7   1550
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0d4h,0b8h,0bfh,0b3h	;94db   '♦♦♦♦♦♦♦♦♦♦   ヤクソウ
	defb 000h
l1550_fin:
l1560:	defw l1560_fin,1560		;94f0   1560
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;94f4   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0f4h,098h,09fh,093h,086h,020h,0e2h,096h,08fh,0e0h,021h,022h	;94fd   PRINT#1,NA$+"は やくそうを つかった!"
	defb 000h
l1560_fin:
;     usa una hierba!
l1570:	defw l1570_fin,1570		;9515   1570
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,019h,0f1h,01ah,029h,03ah	;9519   A=INT(RND(1)*8+9):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h	;9529   HP(1)=HP(1)+A
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;9537   1580
	defb 08bh,020h,048h,050h,028h,012h,029h,0eeh,048h,050h,028h,018h,029h,020h,0dah	;953b   IF HP(1)>HP(7) THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;954a    HP(1)=HP(7)
	defb 000h
l1580_fin:
l1590:	defw l1590_fin,1590		;9557   1590
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;955b   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h	;9564   PRINT#1,NA$+"の きす゛か゛ かいふくした!"
	defb 022h	;957c
	defb 000h
l1590_fin:
;     ha curado sus heridas.
l1600:	defw l1600_fin,1600		;957e   1600
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;9582   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;958b   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;95a3
	defb 08eh	;95aa   RETURN
	defb 000h
l1600_fin:

; Pergamino: aqui dentro no hace nada, ni en una pelea
l1610:	defw l1610_fin,1610		;95ac   1610
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0cfh,0b7h,0d3h,0c9h	;95b0   '♦♦♦♦♦♦♦♦♦♦   マキモノ
	defb 000h
l1610_fin:
l1620:	defw l1620_fin,1620		;95c5   1620
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;95c9   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,097h,0f3h,0e9h,086h,020h,0e3h,0fdh,0e6h,020h,0e5h,099h,0deh	;95d2   PRINT#1,NA$+"は まきものを てんに なけ゛た!":
	defb 0e0h,021h,022h,03ah	;95ea
	defb 089h,020h,00eh,0feh,006h	;95ee   GOTO 1790
	defb 000h
l1620_fin:
;     lanza el pergamino al cielo!

; Espejo divino, fuera de la pelea final: solo se ve la cara de uno
l1630:	defw l1630_fin,1630		;95f4   1630
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0b6h,0d0h,0c9h,0b6h,0b6h,0deh,0d0h	;95f8   '♦♦♦♦♦♦♦♦♦♦   カミノカカ゛ミ
	defb 000h
l1630_fin:
l1640:	defw l1640_fin,1640		;9610   1640
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0efh,016h,020h,0dah	;9614   IF PEEK(&HDA00)=5 THEN
	defb 020h,00eh,07ch,006h	;9621    1660
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;9626   1650
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;962a   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,096h,0f0h,0e9h,096h,096h,0deh,0f0h,086h,020h,0e9h,09fh,0deh,097h	;9633   PRINT#1,NA$+"は かみのかか゛みを のそ゛きこんた゛!":
	defb 09ah,0fdh,0e0h,0deh,021h,022h,03ah	;964b
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9652   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,096h,095h,096h,0deh,020h,093h,0e2h,08fh,0e3h,092h,0f9h,0a1h,022h	;965b   PRINT#1,NA$+"の かおか゛ うつっている。":
	defb 03ah	;9673
	defb 08eh	;9674   RETURN
	defb 000h
l1650_fin:
;     se asoma al espejo divino!
;     su cara se refleja.

; Contra Nesty Ruba, la primera vez, la escena de la luz
l1660:	defw l1660_fin,1660		;9676   1660
	defb 08bh,020h,049h,04ah,0efh,012h,020h,0dah	;967a   IF IJ=1 THEN
	defb 020h,00eh,090h,006h,020h	;9682    1680 
	defb 03ah,0a1h,020h,0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9687   ELSE PSET(22,165):
	defb 091h,023h,012h,02ch,022h,096h,0f0h,0e9h,096h,096h,0deh,0f0h,086h,020h,022h,0f1h,04dh,024h,0f1h,022h,0e6h,020h,0f1h,099h	;9693   PRINT#1,"かみのかか゛みを "+M$+"に むけた!":
	defb 0e0h,021h,022h,03ah	;96ab
	defb 08dh,020h,00eh,04ah,00bh	;96af   GOSUB 2890
	defb 000h
l1660_fin:
;     El espejo divino, hacia
;     !

; Le deja la defensa en 39 y la rapidez en 33, y no se puede repetir (IJ)
l1670:	defw l1670_fin,1670		;96b5   1670
	defb 0afh,028h,00fh,016h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;96b9   LINE(22,161)-(249,199),0,BF:
	defb 041h,028h,014h,029h,0efh,0ffh,085h,028h,041h,028h,014h,029h,0f4h,01dh,041h,017h,000h,000h,029h,03ah	;96cf   A(3)=INT(A(3)/1.7):
	defb 041h,028h,015h,029h,0efh,0ffh,085h,028h,041h,028h,015h,029h,0f4h,01dh,041h,013h,000h,000h,029h,03ah	;96e3   A(4)=INT(A(4)/1.3):
	defb 049h,04ah,0efh,012h,03ah	;96f7   IJ=1:
	defb 08eh	;96fc   RETURN
	defb 000h
l1670_fin:

; La segunda vez: "se refleja la figura de Nesty Ruba"
l1680:	defw l1680_fin,1680		;96fe   1680
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9702   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,096h,0f0h,0e9h,096h,096h,0deh,0f0h,086h,020h,0e9h,09fh,0deh,097h	;970b   PRINT#1,NA$+"は かみのかか゛みを のそ゛きこんた゛!":
	defb 09ah,0fdh,0e0h,0deh,021h,022h,03ah	;9723
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;972a   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09dh,096h,0deh,0e0h,096h,0deh,020h,093h,0e2h,08fh,0e3h,092h,0f9h,0a1h	;9733   PRINT#1,M$+"の すか゛たか゛ うつっている。":
	defb 022h,03ah	;974b
	defb 08eh	;974d   RETURN
	defb 000h
l1680_fin:
;     se asoma al espejo divino!
;     su figura se refleja.

; Orbe magico: usarlo no hace nada, sirve llevarlo
l1690:	defw l1690_fin,1690		;974f   1690
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0cfh,0ceh,0b3h,0c9h,0c0h,0cfh	;9753   '♦♦♦♦♦♦♦♦♦♦   マホウノタマ
	defb 000h
l1690_fin:

; Orbe magico: usarlo no hace nada
l1700:	defw l1700_fin,1700		;976a   1700
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;976e   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,0eeh,093h,0e9h,0e0h,0efh,086h,020h,0e2h,096h,08fh,0e0h,021h	;9777   PRINT#1,NA$+"は まほうのたまを つかった!"
	defb 022h	;978f
	defb 000h
l1700_fin:
;     usa el orbe magico!
l1710:	defw l1710_fin,1710		;9791   1710
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9795   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,095h,09ah,0f7h,0e5h,096h,08fh,0e0h,0a1h,022h,03ah	;979e   PRINT#1,"しかし なにも おこらなかった。":
	defb 08eh	;97b5   RETURN
	defb 000h
l1710_fin:
;     Pero no ha pasado nada.

; El emblema real: cuantas joyas se han ganado
l1720:	defw l1720_fin,1720		;97b7   1720
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0b5h,0b3h,0b9h,0c9h,0d3h,0ddh,0bch,0aeh	;97bb   '♦♦♦♦♦♦♦♦♦♦   オウケノモンショウ
	defb 0b3h	;97d3
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;97d5   1730
	defb 041h,0efh,0ffh,097h,028h,00ch,00ah,0dah,029h	;97d9   A=PEEK(&HDA0A)
	defb 000h
l1730_fin:

; Delante del pebetero de abajo a la izquierda, con una joya: la azul
l1740:	defw l1740_fin,1740		;97e3   1740
	defb 08bh,020h,058h,059h,0efh,00ch,07fh,0d1h,020h,0f6h,020h,041h,0eeh,011h,020h,0f6h,020h,0ffh,097h,028h,058h,059h,0f1h,00fh	;97e7   IF XY=&HD17F AND A>0 AND PEEK(XY+25)=8 THEN
	defb 019h,029h,0efh,019h,020h,0dah	;97ff
	defb 020h,041h,024h,0efh,022h,091h,095h,022h,03ah	;9805    A$="あお":
	defb 041h,0efh,011h,03ah	;980e   A=0:
	defb 059h,0efh,00fh,05ah,03ah	;9812   Y=90:
	defb 098h,020h,058h,059h,0f1h,00fh,019h,02ch,01ah,03ah	;9817   POKE XY+25,9:
	defb 089h,020h,00eh,0d0h,007h	;9821   GOTO 2000
	defb 000h
l1740_fin:
;     azul

; Abajo a la derecha, con dos: la verde
l1750:	defw l1750_fin,1750		;9827   1750
	defb 08bh,020h,058h,059h,0efh,00ch,087h,0d1h,020h,0f6h,020h,041h,0eeh,012h,020h,0f6h,020h,0ffh,097h,028h,058h,059h,0f1h,00fh	;982b   IF XY=&HD187 AND A>1 AND PEEK(XY+25)=8 THEN
	defb 019h,029h,0efh,019h,020h,0dah	;9843
	defb 020h,041h,024h,0efh,022h,0f0h,0e4h,0deh,0f8h,022h,03ah	;9849    A$="みと゛り":
	defb 041h,0efh,012h,03ah	;9854   A=1:
	defb 059h,0efh,00fh,05ah,03ah	;9858   Y=90:
	defb 098h,020h,058h,059h,0f1h,00fh,019h,02ch,00fh,00ah,03ah	;985d   POKE XY+25,10:
	defb 089h,020h,00eh,0d0h,007h	;9868   GOTO 2000
	defb 000h
l1750_fin:
;     verde

; Arriba a la izquierda, con tres: la roja
l1760:	defw l1760_fin,1760		;986e   1760
	defb 08bh,020h,058h,059h,0efh,00ch,01bh,0d1h,020h,0f6h,020h,041h,0eeh,013h,020h,0f6h,020h,0ffh,097h,028h,058h,059h,0f2h,00fh	;9872   IF XY=&HD11B AND A>2 AND PEEK(XY-25)=8 THEN
	defb 019h,029h,0efh,019h,020h,0dah	;988a
	defb 020h,041h,024h,0efh,022h,091h,096h,022h,03ah	;9890    A$="あか":
	defb 041h,0efh,013h,03ah	;9899   A=2:
	defb 059h,0efh,00fh,03ah,03ah	;989d   Y=58:
	defb 098h,020h,058h,059h,0f2h,00fh,019h,02ch,00fh,00bh,03ah	;98a2   POKE XY-25,11:
	defb 089h,020h,00eh,0d0h,007h	;98ad   GOTO 2000
	defb 000h
l1760_fin:
;     rojo

; Arriba a la derecha, con las cuatro: la amarilla
l1770:	defw l1770_fin,1770		;98b3   1770
	defb 08bh,020h,058h,059h,0efh,00ch,023h,0d1h,020h,0f6h,020h,041h,0eeh,014h,020h,0f6h,020h,0ffh,097h,028h,058h,059h,0f2h,00fh	;98b7   IF XY=&HD123 AND A>3 AND PEEK(XY-25)=8 THEN
	defb 019h,029h,0efh,019h,020h,0dah	;98cf
	defb 020h,041h,024h,0efh,022h,097h,092h,0fbh,022h,03ah	;98d5    A$="きいろ":
	defb 041h,0efh,014h,03ah	;98df   A=3:
	defb 059h,0efh,00fh,03ah,03ah	;98e3   Y=58:
	defb 098h,020h,058h,059h,0f2h,00fh,019h,02ch,00fh,00ch,03ah	;98e8   POKE XY-25,12:
	defb 089h,020h,00eh,0d0h,007h	;98f3   GOTO 2000
	defb 000h
l1770_fin:
;     amarillo

; En otro sitio, nada
l1780:	defw l1780_fin,1780		;98f9   1780
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;98fd   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,095h,093h,099h,0e9h,0f3h,0fdh,09ch,08eh,093h,086h,020h,0e3h,0fdh	;9906   PRINT#1,NA$+"は おうけのもんしょうを てんに ささけ゛た!"
	defb 0e6h,020h,09bh,09bh,099h,0deh,0e0h,021h,022h	;991e
	defb 000h
l1780_fin:
;     alza el emblema real al cielo!
l1790:	defw l1790_fin,1790		;9928   1790
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;992c   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,095h,09ah,0f7h,0e5h,096h,08fh,0e0h,0a1h,022h,03ah	;9935   PRINT#1,"しかし なにも おこらなかった。":
	defb 08eh	;994c   RETURN
	defb 000h
l1790_fin:
;     Pero no ha pasado nada.

; Perfume: aqui dentro no hace nada
l1800:	defw l1800_fin,1800		;994e   1800
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0bah,0b3h,0bdh,0b2h	;9952   '♦♦♦♦♦♦♦♦♦♦   コウスイ
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;9967   1810
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;996b   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,09ah,093h,09dh,092h,086h,020h,0ech,0f8h,096h,099h,0e0h,021h,022h	;9974   PRINT#1,NA$+"は こうすいを ふりかけた!":
	defb 03ah	;998c
	defb 089h,020h,00eh,0feh,006h	;998d   GOTO 1790
	defb 000h
l1810_fin:
;     se echa perfume!

; Vino: llena los MP
l1820:	defw l1820_fin,1820		;9993   1820
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0dch,0b2h,0ddh	;9997   '♦♦♦♦♦♦♦♦♦♦   ワイン
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;99ab   1830
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;99af   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0dch,0b2h,0ddh,086h,020h,0e9h,0fdh,0e0h,0deh,021h,022h	;99b8   PRINT#1,NA$+"は ワインを のんた゛!"
	defb 000h
l1830_fin:
;     se bebe el vino!
l1840:	defw l1840_fin,1840		;99cf   1840
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;99d3   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,04dh,050h,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h,022h	;99dc   PRINT#1,NA$+"の MPか゛ かいふくした!"
	defb 000h
l1840_fin:
;     ha recuperado los MP!
l1850:	defw l1850_fin,1850		;99f5   1850
	defb 048h,050h,028h,013h,029h,0efh,048h,050h,028h,019h,029h,03ah	;99f9   HP(2)=HP(8):
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,026h,029h,03ah	;9a05   PSET(210,38):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,013h,029h	;9a0e   PRINT#1,USING"&   &";MID$(STR$(HP(2)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;9a26
	defb 000h
l1850_fin:
l1860:	defw l1860_fin,1860		;9a2d   1860
	defb 08eh	;9a31   RETURN
	defb 000h
l1860_fin:

; Mirar al suelo: abre el cofre si se esta encima de uno
l1870:	defw l1870_fin,1870		;9a33   1870
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0d7h,0cdh,0deh,0d9h	;9a37   '●●●●●●●●●●   シラヘ゛ル
	defb 000h
l1870_fin:

; El 2 es el cofre
l1880:	defw l1880_fin,1880		;9a4d   1880
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,013h,020h,0dah	;9a51   IF PEEK(XY)=2 THEN
	defb 020h,00eh,076h,007h	;9a5d    1910
	defb 000h
l1880_fin:

; Donde no hay cofre, nada
l1890:	defw l1890_fin,1890		;9a62   1890
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9a66   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,091h,09ch,0f3h,0e4h,086h,020h,09ch,0f7h,0edh,0deh,0e0h,0a1h,022h	;9a6f   PRINT#1,NA$+"は あしもとを しらへ゛た。"
	defb 000h
l1890_fin:
;     mira al suelo.
l1900:	defw l1900_fin,1900		;9a88   1900
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9a8c   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,0f0h,0e2h,096h,0f7h,0e5h,096h,08fh,0e0h,0a1h,022h,03ah	;9a95   PRINT#1,"しかし なにも みつからなかった。":
	defb 089h,020h,00eh,0f8h,002h	;9aad   GOTO 760
	defb 000h
l1900_fin:
;     Pero no encuentra nada.

; Lo abre
l1910:	defw l1910_fin,1910		;9ab3   1910
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9ab7   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e0h,096h,0f7h,0eah,0deh,09ah,086h,020h,091h,099h,0e0h,0a1h,022h	;9ac0   PRINT#1,NA$+"は たからは゛こを あけた。"
	defb 000h
l1910_fin:
;     abre el cofre.
l1920:	defw l1920_fin,1920		;9ad9   1920
	defb 05fh,053h,04fh,055h,054h,028h,00fh,012h,029h	;9add   _SOUT(18)
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;9ae7   1930
	defb 0d6h,028h,00fh,010h,02ch,00fh,020h,029h,0f2h,028h,00fh,01fh,02ch,00fh,02fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ah	;9aeb   COPY(16,32)-(31,47),2 TO (74,74),0:
	defb 02ch,00fh,04ah,029h,02ch,011h,03ah	;9b03
	defb 098h,028h,058h,059h,029h,02ch,012h	;9b0a   POKE(XY),1
	defb 000h
l1930_fin:

; FALLO: quiere mirar si ya se tiene el espejo, pero el ELSE se quedo sin nada detras, y con espejo o sin el pasa a la 1950
l1940:	defw l1940_fin,1940		;9b12   1940
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;9b16   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0f0h,0eeh,018h,020h,0dah	;9b20   IF IV(I)<>7 THEN
	defb 020h,083h,020h	;9b2c    NEXT 
	defb 03ah,0a1h	;9b2f   ELSE
	defb 000h
l1940_fin:

; "Que ven tus ojos! El espejo divino!"
l1950:	defw l1950_fin,1950		;9b32   1950
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9b36   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0e5h,0fdh,0e4h,021h,020h,096h,0f0h,0e9h,096h,096h,0deh,0f0h,086h,020h,0f0h,0e2h,099h,0e0h,021h	;9b3f   PRINT#1,"なんと! かみのかか゛みを みつけた!"
	defb 022h	;9b57
	defb 000h
l1950_fin:
;     Vaya! El espejo divino!

; Lo mete en un hueco de la bolsa, o encima de lo ultimo que se gaste
l1960:	defw l1960_fin,1960		;9b59   1960
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;9b5d   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,020h,0dah	;9b67   IF IV(I) THEN
	defb 020h,083h,020h	;9b70    NEXT 
	defb 03ah,0a1h,020h,049h,056h,028h,049h,029h,0efh,018h,03ah	;9b73   ELSE IV(I)=7:
	defb 089h,020h,00eh,0bch,007h	;9b7e   GOTO 1980
	defb 000h
l1960_fin:
l1970:	defw l1970_fin,1970		;9b84   1970
	defb 082h,020h,049h,0efh,01ah,020h,0d9h,020h,011h,020h,0dch,0f2h,012h,03ah	;9b88   FOR I=9 TO 0 STEP-1:
	defb 08bh,020h,049h,056h,028h,049h,029h,0f0h,016h,020h,0dah	;9b96   IF IV(I)<5 THEN
	defb 020h,049h,056h,028h,049h,029h,0efh,018h,020h	;9ba1    IV(I)=7 
	defb 03ah,0a1h,020h,083h	;9baa   ELSE NEXT
	defb 000h
l1970_fin:
l1980:	defw l1980_fin,1980		;9baf   1980
	defb 08dh,020h,00eh,04ch,009h,03ah	;9bb3   GOSUB 2380:
	defb 089h,020h,00eh,0f8h,002h	;9bb9   GOTO 760
	defb 000h
l1980_fin:

; "Pero estaba vacio": nadie llega a esta linea
l1990:	defw l1990_fin,1990		;9bbf   1990   (no se llega nunca)
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9bc3   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,096h,0eah,020h,096h,0f7h,08fh,0eeh,0dfh,0e0h,0deh,08fh,0e0h,021h,022h	;9bcc   PRINT#1,"しかし なかは からっほ゜た゛った!":
	defb 03ah	;9be4
	defb 089h,020h,00eh,0f8h,002h	;9be5   GOTO 760
	defb 000h
l1990_fin:
;     Pero esta vacio!

; "Pone el emblema (azul, verde, rojo o amarillo) en el pedestal", y se enciende
l2000:	defw l2000_fin,2000		;9beb   2000
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9bef   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,022h,0f1h,041h,024h,0f1h,022h,0e9h,0f3h,0fdh,09ch,08eh,093h,086h	;9bf8   PRINT#1,NA$+"は "+A$+"のもんしょうを た゛いに のせた。"
	defb 020h,0e0h,0deh,092h,0e6h,020h,0e9h,09eh,0e0h,0a1h,022h	;9c10
	defb 000h
l2000_fin:
;     (particula: el sujeto)
;     : pone el emblema en el pedestal.
l2010:	defw l2010_fin,2010		;9c1c   2010
	defb 0d6h,028h,00fh,090h,0f1h,041h,0f3h,00fh,010h,02ch,00fh,020h,029h,0f2h,028h,00fh,09fh,0f1h,041h,0f3h,00fh,010h,02ch,00fh	;9c20   COPY(144+A*16,32)-(159+A*16,47),2 TO (74,Y),0
	defb 02fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ah,02ch,059h,029h,02ch,011h	;9c38
	defb 000h
l2010_fin:
l2020:	defw l2020_fin,2020		;9c48   2020
	defb 05fh,053h,04fh,055h,054h,028h,00fh,012h,029h	;9c4c   _SOUT(18)
	defb 000h
l2020_fin:

; Con los cuatro encendidos, la puerta de D0A2 se vuelve suelo
l2030:	defw l2030_fin,2030		;9c56   2030
	defb 08bh,020h,0ffh,097h,028h,00ch,098h,0d1h,029h,0efh,01ah,020h,0f6h,020h,0ffh,097h,028h,00ch,0a0h,0d1h,029h,0efh,00fh,00ah	;9c5a   IF PEEK(&HD198)=9 AND PEEK(&HD1A0)=10 AND PEEK(&HD102)=11 AND PEEK(&HD10A)=12 THEN
	defb 020h,0f6h,020h,0ffh,097h,028h,00ch,002h,0d1h,029h,0efh,00fh,00bh,020h,0f6h,020h,0ffh,097h,028h,00ch,00ah,0d1h,029h,0efh	;9c72
	defb 00fh,00ch,020h,0dah	;9c8a
	defb 020h,098h,020h,00ch,0a2h,0d0h,02ch,012h,020h	;9c8e    POKE &HD0A2,1 
	defb 03ah,0a1h,020h,08eh	;9c97   ELSE RETURN
	defb 000h
l2030_fin:

; La puerta se abre, con su ruido
l2040:	defw l2040_fin,2040		;9c9c   2040
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9ca0   FOR J=1 TO 100:
	defb 083h	;9cab   NEXT
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;9cad   2050
	defb 05fh,053h,04fh,055h,054h,028h,00fh,013h,029h	;9cb1   _SOUT(19)
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;9cbb   2060
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,090h,001h,03ah	;9cbf   FOR I=1 TO 400:
	defb 083h,03ah	;9ccb   NEXT:
	defb 08eh	;9ccd   RETURN
	defb 000h
l2060_fin:

; Salir: deja la partida en el disco en memoria
l2070:	defw l2070_fin,2070		;9ccf   2070
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh	;9cd3   '●●●●●●●●●●   RAM DISK SAVE
	defb 020h,053h,041h,056h,045h	;9ceb
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;9cf1   2080
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;9cf5   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9cff   PUTSPRITE I,(0,215):
	defb 083h,03ah	;9d0b   NEXT:
	defb 0b4h,020h,023h,013h	;9d0d   CLOSE #2
	defb 000h
l2080_fin:
l2090:	defw l2090_fin,2090		;9d12   2090
	defb 08dh,020h,00eh,0f6h,009h	;9d16   GOSUB 2550
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;9d1c   2100
	defb 0b0h,022h,04dh,045h,04dh,03ah,052h,050h,047h,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h,013h	;9d20   OPEN"MEM:RPG.DAT" FOR OUTPUT AS#2
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;9d39   2110
	defb 091h,023h,013h,02ch,04eh,041h,024h	;9d3d   PRINT#2,NA$
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;9d45   2120
	defb 091h,023h,013h,02ch,048h,050h,028h,011h,029h,03bh,048h,050h,028h,012h,029h,03bh,048h,050h,028h,013h,029h,03bh,048h,050h	;9d49   PRINT#2,HP(0);HP(1);HP(2);HP(3);HP(4);HP(5);HP(6);HP(7);HP(8);HP(9);HP(10);HP(11);HP(12);HP(13)
	defb 028h,014h,029h,03bh,048h,050h,028h,015h,029h,03bh,048h,050h,028h,016h,029h,03bh,048h,050h,028h,017h,029h,03bh,048h,050h	;9d61
	defb 028h,018h,029h,03bh,048h,050h,028h,019h,029h,03bh,048h,050h,028h,01ah,029h,03bh,048h,050h,028h,00fh,00ah,029h,03bh,048h	;9d79
	defb 050h,028h,00fh,00bh,029h,03bh,048h,050h,028h,00fh,00ch,029h,03bh,048h,050h,028h,00fh,00dh,029h	;9d91
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;9da5   2130
	defb 091h,023h,013h,02ch,049h,056h,028h,011h,029h,03bh,049h,056h,028h,012h,029h,03bh,049h,056h,028h,013h,029h,03bh,049h,056h	;9da9   PRINT#2,IV(0);IV(1);IV(2);IV(3);IV(4);IV(5);IV(6);IV(7);IV(8);IV(9)
	defb 028h,014h,029h,03bh,049h,056h,028h,015h,029h,03bh,049h,056h,028h,016h,029h,03bh,049h,056h,028h,017h,029h,03bh,049h,056h	;9dc1
	defb 028h,018h,029h,03bh,049h,056h,028h,019h,029h,03bh,049h,056h,028h,01ah,029h	;9dd9
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;9de9   2140
	defb 091h,023h,013h,02ch,058h,059h,03bh,047h,058h	;9ded   PRINT#2,XY;GX
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;9df7   2150
	defb 0b4h,023h,013h	;9dfb   CLOSE#2
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;9dff   2160
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;9e03   LINE(11,161)-(249,199),0,BF:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,098h,008h	;9e19   ON ERROR GOTO 2200
	defb 000h
l2160_fin:

; Con Nesty Ruba muerto, el final
l2170:	defw l2170_fin,2170		;9e23   2170
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0efh,017h,020h,0dah	;9e27   IF PEEK(&HDA00)=6 THEN
	defb 020h,08ah,022h,045h,04eh,044h,02eh,042h,041h,053h,022h	;9e34    RUN"END.BAS"
	defb 000h
l2170_fin:

; Si se ha muerto, al pueblo
l2180:	defw l2180_fin,2180		;9e40   2180
	defb 08bh,020h,041h,024h,0efh,022h,04dh,041h,054h,049h,031h,022h,020h,0f7h,020h,041h,024h,0efh,022h,04dh,041h,054h,049h,032h	;9e44   IF A$="MATI1" OR A$="MATI2" OR A$="MATI3" THEN
	defb 022h,020h,0f7h,020h,041h,024h,0efh,022h,04dh,041h,054h,049h,033h,022h,020h,0dah	;9e5c
	defb 020h,08ah,020h,041h,024h,0f1h,022h,02eh,042h,041h,053h,022h	;9e6c    RUN A$+".BAS"
	defb 000h
l2180_fin:

; Las cuevas y el castillo traen ademas su mapa
l2190:	defw l2190_fin,2190		;9e79   2190
	defb 0cfh,020h,041h,024h,0f1h,022h,02eh,042h,049h,04eh,022h,03ah	;9e7d   BLOAD A$+".BIN":
	defb 08ah,020h,041h,024h,0f1h,022h,02eh,042h,041h,053h,022h	;9e89   RUN A$+".BAS"
	defb 000h
l2190_fin:

; Pide el disco del programa
l2200:	defw l2200_fin,2200		;9e95   2200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,045h,052h,052h,04fh,052h	;9e99   '●●●●●●●●●   ERROR
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;9eae   2210
	defb 0bdh,020h,019h,03ah	;9eb2   COLOR 8:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9eb6   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,0d2h,0b2h,0ddh,0cch,0dfh,0dbh,0b8h,0deh,0d7h,0d1h,0e9h,020h,0eah,092h,08fh,0e0h,020h,0c3h,0deh	;9ebf   PRINT#1,"メインフ゜ロク゛ラムの はいった テ゛ィスクを"
	defb 0a8h,0bdh,0b8h,086h,022h	;9ed7
	defb 000h
l2210_fin:
;     Mete el disco del programa,
l2220:	defw l2220_fin,2220		;9edd   2220
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9ee1   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,092h,0fah,0e3h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh	;9eea   PRINT#1,"いれて スヘ゜ースキーを おしてくた゛さい。"
	defb 09bh,092h,0a1h,022h	;9f02
	defb 000h
l2220_fin:
;     y pulsa la barra espaciadora.
l2230:	defw l2230_fin,2230		;9f07   2230
	defb 0bdh,020h,00fh,00fh,03ah	;9f0b   COLOR 15:
	defb 0a7h,020h,00eh,0c0h,008h	;9f10   RESUME 2240
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;9f16   2240
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9f1a   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,070h,008h,020h	;9f2b    2160 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9f30   ELSE IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0cah,008h,020h	;9f47    2250 
	defb 03ah,0a1h,020h,00eh,0c0h,008h	;9f4c   ELSE 2240
	defb 000h
l2240_fin:

; Se deja: vuelve a poner el heroe
l2250:	defw l2250_fin,2250		;9f53   2250
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;9f57   LINE(11,161)-(249,199),0,BF:
	defb 058h,059h,0efh,00ch,099h,0d0h,03ah	;9f6d   XY=&HD099:
	defb 089h,020h,00eh,0f0h,000h	;9f74   GOTO 240
	defb 000h
l2250_fin:

; Pinta los hechizos que se saben: uno mas en los niveles 2, 4, 6, 9, 14, 17, 21 y 25
l2260:	defw l2260_fin,2260		;9f7a   2260   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0a6h,020h,0b6h	;9f7e   '●●●●●●●●●   シ゛ュモン ヲ カク
	defb 0b8h	;9f96
	defb 000h
l2260_fin:
l2270:	defw l2270_fin,2270		;9f98   2270
	defb 08ch,020h,00eh,03ch,00ah,03ah	;9f9c   RESTORE 2620:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,018h,03ah	;9fa2   FOR I=0 TO 7:
	defb 087h,020h,041h	;9fac   READ A
	defb 000h
l2270_fin:
l2280:	defw l2280_fin,2280		;9fb0   2280
	defb 08bh,020h,048h,050h,028h,011h,029h,0eeh,041h,020h,0dah	;9fb4   IF HP(0)>A THEN
	defb 020h,057h,0efh,049h,0f1h,012h,03ah	;9fbf    W=I+1:
	defb 083h,020h	;9fc6   NEXT 
	defb 03ah,0a1h,020h,083h	;9fc8   ELSE NEXT
	defb 000h
l2280_fin:
l2290:	defw l2290_fin,2290		;9fcd   2290
	defb 0d6h,028h,00fh,080h,02ch,00fh,06eh,029h,0f2h,028h,00fh,0c9h,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,012h,020h,0d9h	;9fd1   COPY(128,110)-(201,W*9+120),1 TO (80,7),0
	defb 020h,028h,00fh,050h,02ch,018h,029h,02ch,011h	;9fe9
	defb 000h
l2290_fin:
l2300:	defw l2300_fin,2300		;9ff3   2300
	defb 0d6h,028h,00fh,080h,02ch,00fh,0c1h,029h,0f2h,028h,00fh,0c9h,02ch,00fh,0c6h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9ff7   COPY(128,193)-(201,198),1 TO (80,W*9+18),0
	defb 02ch,057h,0f3h,01ah,0f1h,00fh,012h,029h,02ch,011h	;a00f
	defb 000h
l2300_fin:
l2310:	defw l2310_fin,2310		;a01a   2310
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a01e   IF INKEY$<>"" THEN
	defb 020h,00eh,006h,009h	;a027    2310
	defb 000h
l2310_fin:
l2320:	defw l2320_fin,2320		;a02c   2320
	defb 08eh	;a030   RETURN
	defb 000h
l2320_fin:

; Pinta la bolsa, preparada en la pagina 3
l2330:	defw l2330_fin,2330		;a032   2330   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh,020h,0a6h,020h,0b6h	;a036   '●●●●●●●●●   ト゛ウク゛ ヲ カク 1
	defb 0b8h,020h,031h	;a04e
	defb 000h
l2330_fin:
l2340:	defw l2340_fin,2340		;a052   2340
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;a056   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,011h,020h,0dah	;a060   IF IV(I)=0 THEN
	defb 020h,00eh,02eh,009h,020h	;a06b    2350 
	defb 03ah,0a1h,020h,057h,0efh,049h,0f1h,012h,03ah	;a070   ELSE W=I+1:
	defb 083h	;a079   NEXT
	defb 000h
l2340_fin:
l2350:	defw l2350_fin,2350		;a07b   2350
	defb 0d6h,028h,00fh,082h,02ch,00fh,068h,029h,0f2h,028h,00fh,0cbh,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,014h,020h,0d9h	;a07f   COPY(130,104)-(203,W*9+120),3 TO (80,7),0
	defb 020h,028h,00fh,050h,02ch,018h,029h,02ch,011h	;a097
	defb 000h
l2350_fin:
l2360:	defw l2360_fin,2360		;a0a1   2360
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a0a5   IF INKEY$<>"" THEN
	defb 020h,00eh,038h,009h	;a0ae    2360
	defb 000h
l2360_fin:
l2370:	defw l2370_fin,2370		;a0b3   2370
	defb 08eh	;a0b7   RETURN
	defb 000h
l2370_fin:

; Prepara el marco de la bolsa con los nombres de lo que se lleva
l2380:	defw l2380_fin,2380		;a0b9   2380
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh,020h,0a6h,020h,0b6h	;a0bd   '●●●●●●●●●   ト゛ウク゛ ヲ カク 2
	defb 0b8h,020h,032h	;a0d5
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;a0d9   2390
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;a0dd   SETPAGE,3:
	defb 0afh,028h,00fh,082h,02ch,00fh,068h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,082h,029h,02ch,011h,02ch,042h,046h	;a0e5   LINE(130,104)-(255,130),0,BF
	defb 000h
l2390_fin:
l2400:	defw l2400_fin,2400		;a0fb   2400
	defb 08ch,020h,00eh,050h,00ah,03ah	;a0ff   RESTORE 2640:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;a105   FOR I=1 TO 7:
	defb 087h,020h,042h,024h,028h,049h,029h,03ah	;a10f   READ B$(I):
	defb 083h	;a117   NEXT
	defb 000h
l2400_fin:
l2410:	defw l2410_fin,2410		;a119   2410
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;a11d   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,011h,020h,0dah	;a127   IF IV(I)=0 THEN
	defb 020h,00eh,074h,009h,020h	;a132    2420 
	defb 03ah,0a1h,020h,057h,0efh,049h,0f1h,012h,03ah	;a137   ELSE W=I+1:
	defb 083h	;a140   NEXT
	defb 000h
l2410_fin:
l2420:	defw l2420_fin,2420		;a142   2420
	defb 0afh,028h,00fh,082h,02ch,00fh,06bh,029h,0f2h,028h,00fh,0cbh,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,011h,02ch,042h	;a146   LINE(130,107)-(203,W*9+120),0,BF:
	defb 046h,03ah	;a15e
	defb 0afh,028h,00fh,082h,02ch,00fh,06bh,029h,0f2h,028h,00fh,0cbh,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,00fh,00fh,02ch	;a160   LINE(130,107)-(203,W*9+120),15,B
	defb 042h	;a178
	defb 000h
l2420_fin:
l2430:	defw l2430_fin,2430		;a17a   2430
	defb 0afh,028h,00fh,093h,02ch,00fh,06bh,029h,0f2h,028h,00fh,094h,02ch,00fh,06bh,029h,02ch,011h,03ah	;a17e   LINE(147,107)-(148,107),0:
	defb 0c2h,028h,00fh,095h,02ch,00fh,068h,029h,03ah	;a191   PSET(149,104):
	defb 091h,023h,012h,02ch,022h,0e4h,0deh,093h,098h,0deh,022h	;a19a   PRINT#1,"と゛うく゛"
	defb 000h
l2430_fin:
;     Objetos
l2440:	defw l2440_fin,2440		;a1a6   2440
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,057h,0f2h,012h,03ah	;a1aa   FOR I=0 TO W-1:
	defb 0c2h,028h,00fh,091h,02ch,049h,0f3h,01ah,0f1h,00fh,075h,029h,03ah	;a1b6   PSET(145,I*9+117):
	defb 091h,023h,012h,02ch,042h,024h,028h,049h,056h,028h,049h,029h,029h,03ah	;a1c3   PRINT#1,B$(IV(I)):
	defb 083h	;a1d1   NEXT
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;a1d3   2450
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;a1d7   SETPAGE,0
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;a1df   2460
	defb 08eh	;a1e3   RETURN
	defb 000h
l2460_fin:

; El triangulo de "sigue": espera y sube el texto un renglon
l2470:	defw l2470_fin,2470		;a1e5   2470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0cch,0deh,0ddh,0bch,0aeh,0b3h,020h,0c9h,020h	;a1e9   '●●●●●●●●●   フ゛ンショウ ノ スクロール
	defb 0bdh,0b8h,0dbh,0b0h,0d9h	;a201
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;a207   2480
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a20b   IF INKEY$<>"" THEN
	defb 020h,00eh,0b0h,009h,020h	;a214    2480 
	defb 03ah,0a1h,020h,0b3h,0c7h,020h,012h,02ch,028h,00fh,079h,02ch,00fh,0c1h,029h,02ch,00fh,00ah	;a219   ELSE PUTSPRITE 1,(121,193),10
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;a22c   2490
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h	;a230   IF STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;a248
	defb 020h,00eh,0c4h,009h,020h	;a254    2500 
	defb 03ah,0a1h,020h,00eh,0bah,009h	;a259   ELSE 2490
	defb 000h
l2490_fin:

; Respiro y fuera el triangulo
l2500:	defw l2500_fin,2500		;a260   2500
	defb 08dh,020h,00eh,0ech,009h,03ah	;a264   GOSUB 2540:
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;a26a   PUTSPRITE 1,(0,215)
	defb 000h
l2500_fin:

; El triangulo de "sigue": espera y sube el texto un renglon
l2510:	defw l2510_fin,2510		;a276   2510
	defb 0d6h,028h,00fh,016h,02ch,00fh,0afh,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,016h	;a27a   COPY(22,175)-(249,199),0 TO (22,165),2
	defb 02ch,00fh,0a5h,029h,02ch,013h	;a292
	defb 000h
l2510_fin:
l2520:	defw l2520_fin,2520		;a299   2520
	defb 0d6h,028h,00fh,016h,02ch,00fh,0a5h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,016h	;a29d   COPY(22,165)-(249,199),2 TO (22,165),0:
	defb 02ch,00fh,0a5h,029h,02ch,011h,03ah	;a2b5
	defb 08eh	;a2bc   RETURN
	defb 000h
l2520_fin:

; Un respiro entre movimientos del cursor
l2530:	defw l2530_fin,2530		;a2be   2530   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,04fh,055h,04eh,044h	;a2c2   '●●●●●●●●●   SOUND
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;a2d7   2540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;a2db   FOR I=1 TO 15:
	defb 083h,03ah	;a2e6   NEXT:
	defb 08eh	;a2e8   RETURN
	defb 000h
l2540_fin:

; La musica se va apagando y se para
l2550:	defw l2550_fin,2550		;a2ea   2550
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,030h,029h	;a2ee   _MGSND(4,128,48)
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;a2fe   2560
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,090h,001h,03ah	;a302   FOR I=1 TO 400:
	defb 083h,03ah	;a30e   NEXT:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;a310   _CLRSD:
	defb 08eh	;a317   RETURN
	defb 000h
l2560_fin:

; Caerse: fuera el heroe, ruido 22 y una pausa
l2570:	defw l2570_fin,2570		;a319   2570
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;a31d   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;a327   PUTSPRITE I,(0,215):
	defb 083h	;a333   NEXT
	defb 000h
l2570_fin:
l2580:	defw l2580_fin,2580		;a335   2580
	defb 05fh,053h,04fh,055h,054h,028h,00fh,016h,029h	;a339   _SOUT(22)
	defb 000h
l2580_fin:
l2590:	defw l2590_fin,2590		;a343   2590
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,02ch,001h,03ah	;a347   FOR I=1 TO 300:
	defb 083h,03ah	;a353   NEXT:
	defb 08eh	;a355   RETURN
	defb 000h
l2590_fin:

; Los datos
l2600:	defw l2600_fin,2600		;a357   2600   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,044h,041h,054h,041h,020h,050h,04fh,04fh,04ch	;a35b   '●●●●●●●●●   DATA POOL
	defb 000h
l2600_fin:

; Los ocho hechizos
l2610:	defw l2610_fin,2610		;a374   2610
	defb 084h,020h,0ceh,0deh,0bbh,0deh,0d1h,02ch,0b9h,0deh,0dbh,0d1h,02ch,0cah,0dfh,0d7h,0d1h,0d8h,0b1h,02ch,0bbh,0d9h,0bdh,0c4h	;a378   DATA ホ゛サ゛ム,ケ゛ロム,ハ゜ラムリア,サルスト,レリンク゛,ホ゛サ゛リアム,ケ゛ロリアム,タキオミリア
	defb 02ch,0dah,0d8h,0ddh,0b8h,0deh,02ch,0ceh,0deh,0bbh,0deh,0d8h,0b1h,0d1h,02ch,0b9h,0deh,0dbh,0d8h,0b1h,0d1h,02ch,0c0h,0b7h	;a390
	defb 0b5h,0d0h,0d8h,0b1h	;a3a8
	defb 000h
l2610_fin:
;     Bozam
;     Gerom
;     Paramuria
;     Sarusuto
;     Rering
;     Bozariam
;     Geroriam
;     Takiomiria

; El nivel que hay que pasar para saber cada uno
l2620:	defw l2620_fin,2620		;a3ad   2620
	defb 084h,020h,031h,02ch,033h,02ch,035h,02ch,038h,02ch,031h,033h,02ch,031h,036h,02ch,032h,030h,02ch,032h,034h	;a3b1   DATA 1,3,5,8,13,16,20,24
	defb 000h
l2620_fin:

; Los MP que cuesta cada uno
l2630:	defw l2630_fin,2630		;a3c7   2630
	defb 084h,020h,033h,02ch,032h,02ch,034h,02ch,038h,02ch,031h,032h,02ch,031h,036h,02ch,031h,036h,02ch,031h,038h	;a3cb   DATA 3,2,4,8,12,16,16,18
	defb 000h
l2630_fin:

; Los siete objetos
l2640:	defw l2640_fin,2640		;a3e1   2640
	defb 084h,020h,0f4h,098h,09fh,093h,02ch,0efh,097h,0f3h,0e9h,02ch,09ah,093h,09dh,092h,02ch,0dch,0b2h,0ddh,02ch,0efh,0eeh,093h	;a3e5   DATA やくそう,まきもの,こうすい,ワイン,まほうのたま,もんしょう,かみのかか゛み
	defb 0e9h,0e0h,0efh,02ch,0f3h,0fdh,09ch,08eh,093h,02ch,096h,0f0h,0e9h,096h,096h,0deh,0f0h	;a3fd
	defb 000h
l2640_fin:
;     Hierba
;     Pergamino
;     Perfume
;     Vino
;     Orbe magico
;     Emblema
;     Espejo divino

; El cuarto de Nesty Ruba: suelo por todas partes y la escalera en el centro
l2650:	defw l2650_fin,2650		;a40f   2650
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0c8h,0bdh,0c3h,0a8h,0a5h,0d9h,0cah,0deh	;a413   '●●●●  ネスティ・ルハ゛
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;a425   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,017h,03ah	;a429   FOR I=0 TO 6:
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,017h	;a433   FOR J=0 TO 6
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;a43d   2670
	defb 0d6h,028h,00fh,010h,02ch,00fh,020h,029h,0f2h,028h,00fh,01fh,02ch,00fh,02fh,029h,02ch,013h,020h,0d9h,020h,028h,04ah,0f3h	;a441   COPY(16,32)-(31,47),2 TO (J*16,I*16),1:
	defb 00fh,010h,02ch,049h,0f3h,00fh,010h,029h,02ch,012h,03ah	;a459
	defb 083h,020h,04ah,02ch,049h	;a464   NEXT J,I
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;a46a   2680
	defb 0d6h,028h,00fh,040h,02ch,00fh,020h,029h,0f2h,028h,00fh,04fh,02ch,00fh,02fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,030h	;a46e   COPY(64,32)-(79,47),2 TO (48,48),1
	defb 02ch,00fh,030h,029h,02ch,012h	;a486
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;a48d   2690
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,01ah,02ch,00fh	;a491   COPY(0,0)-(111,111),1 TO (26,26),0
	defb 01ah,029h,02ch,011h	;a4a9
	defb 000h
l2690_fin:

; El heroe
l2700:	defw l2700_fin,2700		;a4ae   2700
	defb 0b3h,0c7h,020h,014h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;a4b2   PUTSPRITE 3,(74,72):
	defb 0b3h,0c7h,020h,015h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;a4bf   PUTSPRITE 4,(74,72)
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;a4cc   2710
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0eeh,011h,020h,0dah	;a4d0   IF HP(11)>0 THEN
	defb 020h,0b3h,0c7h,020h,013h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;a4dc    PUTSPRITE 2,(74,72):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,02ch,001h,03ah	;a4ea   FOR I=1 TO 300:
	defb 083h	;a4f6   NEXT
	defb 000h
l2710_fin:

; Nesty Ruba baja del techo de ocho en ocho puntos: es el dibujo del circulo con la estrella
l2720:	defw l2720_fin,2720		;a4f8   2720
	defb 082h,020h,049h,0efh,00fh,09ch,020h,0d9h,020h,00fh,034h,020h,020h,0dch,020h,0f2h,019h	;a4fc   FOR I=156 TO 52  STEP -8
	defb 000h
l2720_fin:
l2730:	defw l2730_fin,2730		;a50e   2730
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,081h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;a512   COPY (26,26)-(137,129),0 TO (26,64),2
	defb 01ah,02ch,00fh,040h,029h,02ch,013h	;a52a
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;a532   2740
	defb 0d6h,028h,011h,02ch,049h,029h,0f2h,028h,00fh,06fh,02ch,049h,0f1h,018h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,01ah,02ch	;a536   COPY(0,I)-(111,I+7),3 TO (26,56),2
	defb 00fh,038h,029h,02ch,013h	;a54e
	defb 000h
l2740_fin:
l2750:	defw l2750_fin,2750		;a554   2750
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;a558   COPY (26,56)-(137,167),2 TO (26,26),0
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h	;a570
	defb 000h
l2750_fin:
l2760:	defw l2760_fin,2760		;a578   2760
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,0fah,03ah	;a57c   FOR J=1 TO 250:
	defb 083h,020h,04ah,02ch,049h	;a587   NEXT J,I
	defb 000h
l2760_fin:

; Calla la musica y carga los dos dibujos grandes
l2770:	defw l2770_fin,2770		;a58d   2770
	defb 08dh,020h,00eh,0f6h,009h	;a591   GOSUB 2550
	defb 000h
l2770_fin:
l2780:	defw l2780_fin,2780		;a597   2780
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;a59b   SETPAGE,3:
	defb 0cfh,022h,052h,055h,042h,041h,02eh,044h,041h,054h,022h,02ch,053h,03ah	;a5a3   BLOAD"RUBA.DAT",S:
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;a5b1   SETPAGE,0
	defb 000h
l2780_fin:

; Su discurso, y a pelear (DA00 = 5: pelea final)
l2790:	defw l2790_fin,2790		;a5b9   2790
	defb 041h,024h,0efh,022h,0f6h,098h,020h,09ah,09ah,0efh,0e3h,0deh,09ah,0fah,0e0h,0e5h,0a1h,020h,0eeh,0f2h,0e3h,0f4h,0fbh,093h	;a5bd   A$="よく ここまて゛これたな。 ほめてやろう。@た゛か゛ きさまのいのちも ここまて゛た゛!@このわたしか゛ きさまのからた゛を ひきさいてくれるわ!^":
	defb 0a1h,040h,0e0h,0deh,096h,0deh,020h,097h,09bh,0efh,0e9h,092h,0e9h,0e1h,0f3h,020h,09ah,09ah,0efh,0e3h,0deh,0e0h,0deh,021h	;a5d5
	defb 040h,09ah,0e9h,0fch,0e0h,09ch,096h,0deh,020h,097h,09bh,0efh,0e9h,096h,0f7h,0e0h,0deh,086h,020h,0ebh,097h,09bh,092h,0e3h	;a5ed
	defb 098h,0fah,0f9h,0fch,021h,05eh,022h,03ah	;a605
	defb 059h,0efh,00fh,0a5h,03ah	;a60d   Y=165:
	defb 08dh,020h,00eh,0fah,00ah	;a612   GOSUB 2810
	defb 000h
l2790_fin:
;     Has llegado muy lejos. Te felicito. / Pero tu vida acaba aqui. / Yo mismo te hare pedazos!
l2800:	defw l2800_fin,2800		;a618   2800
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,020h,003h,03ah	;a61c   FOR I=1 TO 800:
	defb 083h,03ah	;a628   NEXT:
	defb 098h,020h,00ch,000h,0dah,02ch,016h,03ah	;a62a   POKE &HDA00,5:
	defb 089h,020h,00eh,0f4h,00bh	;a632   GOTO 3060
	defb 000h
l2800_fin:

; Escribe letra a letra, sin esperas
l2810:	defw l2810_fin,2810		;a638   2810
	defb 041h,0efh,012h,03ah	;a63c   A=1:
	defb 058h,0efh,00fh,016h	;a640   X=22
	defb 000h
l2810_fin:
l2820:	defw l2820_fin,2820		;a645   2820
	defb 042h,024h,0efh,0ffh,083h,028h,041h,024h,02ch,041h,02ch,012h,029h,03ah	;a649   B$=MID$(A$,A,1):
	defb 08bh,020h,042h,024h,0efh,022h,040h,022h,020h,0dah	;a657   IF B$="@" THEN
	defb 020h,058h,0efh,00fh,016h,03ah	;a661    X=22:
	defb 059h,0efh,059h,0f1h,00fh,00ah,03ah	;a667   Y=Y+10:
	defb 041h,0efh,041h,0f1h,012h,03ah	;a66e   A=A+1:
	defb 089h,020h,00eh,004h,00bh,020h	;a674   GOTO 2820 
	defb 03ah,0a1h,020h,08bh,020h,042h,024h,0efh,022h,05eh,022h,020h,0dah	;a67a   ELSE IF B$="^" THEN
	defb 020h,08eh	;a687    RETURN
	defb 000h
l2820_fin:
l2830:	defw l2830_fin,2830		;a68a   2830
	defb 0c2h,028h,058h,02ch,059h,029h,03ah	;a68e   PSET(X,Y):
	defb 091h,023h,012h,02ch,042h,024h,03ah	;a695   PRINT#1,B$:
	defb 058h,0efh,058h,0f1h,019h,03ah	;a69c   X=X+8:
	defb 041h,0efh,041h,0f1h,012h,03ah	;a6a2   A=A+1:
	defb 089h,020h,00eh,004h,00bh	;a6a8   GOTO 2820
	defb 000h
l2830_fin:

; Muerto: pantalla en negro, DA00 = 6 y al programa del final
l2840:	defw l2840_fin,2840		;a6ae   2840
	defb 03ah,08fh,0e6h,085h,085h,085h,020h,020h,046h,04fh,052h,020h,045h,04eh,044h,020h,044h,045h,04dh,04fh	;a6b2   '●●●  FOR END DEMO
	defb 000h
l2840_fin:
l2850:	defw l2850_fin,2850		;a6c7   2850
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0e8h,003h,03ah	;a6cb   FOR I=1 TO 1000:
	defb 083h	;a6d7   NEXT
	defb 000h
l2850_fin:
l2860:	defw l2860_fin,2860		;a6d9   2860
	defb 09fh	;a6dd   CLS
	defb 000h
l2860_fin:
l2870:	defw l2870_fin,2870		;a6df   2870
	defb 098h,020h,00ch,000h,0dah,02ch,017h	;a6e3   POKE &HDA00,6
	defb 000h
l2870_fin:
l2880:	defw l2880_fin,2880		;a6eb   2880
	defb 089h,020h,00eh,034h,008h	;a6ef   GOTO 2100
	defb 000h
l2880_fin:

; "Del espejo sale una luz sagrada que va encerrando el poder maligno"
l2890:	defw l2890_fin,2890		;a6f5   2890
	defb 03ah,08fh,0e6h,085h,085h,085h	;a6f9   '●●●
	defb 000h
l2890_fin:
l2900:	defw l2900_fin,2900		;a700   2900
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a704   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,096h,0f0h,0e9h,096h,096h,0deh,0f0h,096h,0f7h,020h,09eh,092h,0e5h,0f9h,0ebh,096h,0f8h,096h,0deh	;a70d   PRINT#1,"かみのかか゛みから せいなるひかりか゛ はっせられて"
	defb 020h,0eah,08fh,09eh,0f7h,0fah,0e3h,022h	;a725
	defb 000h
l2900_fin:
;     Del espejo divino sale una luz sagrada
l2910:	defw l2910_fin,2910		;a72e   2910
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;a732   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,09ch,0deh,08ch,091h,098h,0e5h,020h,0e1h,096h,0f7h,086h,020h,0ech,093h,09ch,0deh,09ah,0f2h,0e3h	;a73b   PRINT#1,"し゛ゃあくな ちからを ふうし゛こめてゆく。"
	defb 0f5h,098h,0a1h,022h	;a753
	defb 000h
l2910_fin:
;     que va encerrando el poder maligno.

; Los azules 4 y 5 suben y bajan diez veces
l2920:	defw l2920_fin,2920		;a758   2920
	defb 082h,020h,04bh,0efh,012h,020h,0d9h,020h,00fh,00ah	;a75c   FOR K=1 TO 10
	defb 000h
l2920_fin:
l2930:	defw l2930_fin,2930		;a767   2930
	defb 082h,020h,049h,0efh,017h,020h,0d9h,020h,014h,020h,0dch,0f2h,012h,03ah	;a76b   FOR I=6 TO 3 STEP-1:
	defb 0bdh,0efh,028h,015h,02ch,011h,02ch,011h,02ch,049h,029h,03ah	;a779   COLOR=(4,0,0,I):
	defb 0bdh,0efh,028h,016h,02ch,011h,02ch,014h,02ch,049h,029h,03ah	;a785   COLOR=(5,0,3,I):
	defb 083h	;a791   NEXT
	defb 000h
l2930_fin:
l2940:	defw l2940_fin,2940		;a793   2940
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,011h,020h,0dch,0f2h,012h,03ah	;a797   FOR I=2 TO 0 STEP-1:
	defb 0bdh,0efh,028h,015h,02ch,011h,02ch,011h,02ch,049h,029h,03ah	;a7a5   COLOR=(4,0,0,I):
	defb 0bdh,0efh,028h,016h,02ch,011h,02ch,049h,02ch,049h,029h,03ah	;a7b1   COLOR=(5,0,I,I):
	defb 083h	;a7bd   NEXT
	defb 000h
l2940_fin:
l2950:	defw l2950_fin,2950		;a7bf   2950
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,014h,03ah	;a7c3   FOR I=1 TO 3:
	defb 0bdh,0efh,028h,015h,02ch,011h,02ch,011h,02ch,049h,029h,03ah	;a7cd   COLOR=(4,0,0,I):
	defb 0bdh,0efh,028h,016h,02ch,011h,02ch,049h,02ch,049h,029h,03ah	;a7d9   COLOR=(5,0,I,I):
	defb 083h	;a7e5   NEXT
	defb 000h
l2950_fin:
l2960:	defw l2960_fin,2960		;a7e7   2960
	defb 082h,020h,049h,0efh,015h,020h,0d9h,020h,018h,03ah	;a7eb   FOR I=4 TO 7:
	defb 0bdh,0efh,028h,015h,02ch,011h,02ch,011h,02ch,049h,029h,03ah	;a7f5   COLOR=(4,0,0,I):
	defb 0bdh,0efh,028h,016h,02ch,011h,02ch,014h,02ch,049h,029h,03ah	;a801   COLOR=(5,0,3,I):
	defb 083h,020h,049h,02ch,04bh	;a80d   NEXT I,K
	defb 000h
l2960_fin:

; El segundo dibujo entra por lineas, las pares de arriba abajo y las impares de abajo arriba
l2970:	defw l2970_fin,2970		;a813   2970
	defb 041h,0efh,00fh,021h,03ah	;a817   A=33:
	defb 042h,0efh,00fh,084h,03ah	;a81c   B=132:
	defb 04ah,0efh,00fh,063h	;a821   J=99
	defb 000h
l2970_fin:
l2980:	defw l2980_fin,2980		;a826   2980
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,063h,020h,0dch,020h,013h	;a82a   FOR I=0 TO 99 STEP 2
	defb 000h
l2980_fin:
l2990:	defw l2990_fin,2990		;a839   2990
	defb 0d6h,028h,00fh,040h,02ch,049h,029h,0f2h,028h,00fh,07fh,02ch,049h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,032h,02ch,041h	;a83d   COPY(64,I)-(127,I),3 TO (50,A),0:
	defb 029h,02ch,011h,03ah	;a855
	defb 041h,0efh,041h,0f1h,013h	;a859   A=A+2
	defb 000h
l2990_fin:
l3000:	defw l3000_fin,3000		;a85f   3000
	defb 0d6h,028h,00fh,040h,02ch,04ah,029h,0f2h,028h,00fh,07fh,02ch,04ah,029h,02ch,014h,020h,0d9h,020h,028h,00fh,032h,02ch,042h	;a863   COPY(64,J)-(127,J),3 TO (50,B),0:
	defb 029h,02ch,011h,03ah	;a87b
	defb 042h,0efh,042h,0f2h,013h,03ah	;a87f   B=B-2:
	defb 04ah,0efh,04ah,0f2h,013h	;a885   J=J-2
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;a88b   3010
	defb 083h	;a88f   NEXT
	defb 000h
l3010_fin:

; "Ha mostrado su verdadera forma"
l3020:	defw l3020_fin,3020		;a891   3020
	defb 08dh,020h,00eh,0ceh,009h,03ah	;a895   GOSUB 2510:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;a89b   PSET(22,185):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,09ch,0fdh,0e9h,09dh,096h,0deh,0e0h,086h,020h,091h,0f7h,0fch,09ch,0e0h	;a8a4   PRINT#1,M$+"は しんのすか゛たを あらわした!"
	defb 021h,022h	;a8bc
	defb 000h
l3020_fin:
;     ha mostrado su verdadera forma!

; Sus numeros nuevos: ataque 86, defensa 67 y rapidez 44 (la 1670 aun los baja)
l3030:	defw l3030_fin,3030		;a8bf   3030
	defb 041h,028h,013h,029h,0efh,00fh,056h,03ah	;a8c3   A(2)=86:
	defb 041h,028h,014h,029h,0efh,00fh,043h,03ah	;a8cb   A(3)=67:
	defb 041h,028h,015h,029h,0efh,00fh,02ch	;a8d3   A(4)=44
	defb 000h
l3030_fin:

; Copia del dibujo nuevo para el parpadeo
l3040:	defw l3040_fin,3040		;a8db   3040
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,063h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,032h,02ch	;a8df   COPY(64,0)-(127,99),3 TO (50,48),2
	defb 00fh,030h,029h,02ch,013h	;a8f7
	defb 000h
l3040_fin:
l3050:	defw l3050_fin,3050		;a8fd   3050
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,090h,001h,03ah	;a901   FOR I=1 TO 400:
	defb 083h,03ah	;a90d   NEXT:
	defb 08eh	;a90f   RETURN
	defb 000h
l3050_fin:

; Empieza una pelea
l3060:	defw l3060_fin,3060		;a911   3060
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0cah,0deh,0c4h,0d9h,0d3h,0b0h,0c4h,0deh	;a915   '●●●●  ハ゛トルモート゛
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;a927   3070
	defb 042h,054h,0efh,012h,03ah	;a92b   BT=1:
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0efh,016h,020h,0dah	;a930   IF PEEK(&HDA00)=5 THEN
	defb 020h,00eh,012h,00ch	;a93d    3090
	defb 000h
l3070_fin:

; Si no es la final, calla la musica
l3080:	defw l3080_fin,3080		;a942   3080
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,030h,029h	;a946   _MGSND(4,128,48)
	defb 000h
l3080_fin:

; Destellos en los marcos
l3090:	defw l3090_fin,3090		;a956   3090
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;a95a   FOR I=1 TO 7:
	defb 0bdh,0efh,028h,00fh,00ah,02ch,018h,02ch,018h,02ch,018h,029h	;a964   COLOR=(10,7,7,7)
	defb 000h
l3090_fin:

; Destellos y fuera el heroe
l3100:	defw l3100_fin,3100		;a971   3100
	defb 0bdh,0efh,028h,00fh,00fh,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;a975   COLOR=(15,7,7,0):
	defb 0bdh,0efh,028h,00fh,00ah,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;a982   COLOR=(10,7,7,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,018h,02ch,018h,02ch,018h,029h	;a98f   COLOR=(15,7,7,7)
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;a99c   3110
	defb 083h,03ah	;a9a0   NEXT:
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;a9a2   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;a9ac   PUTSPRITE I,(0,215):
	defb 083h	;a9b8   NEXT
	defb 000h
l3110_fin:

; Ventana en negro
l3120:	defw l3120_fin,3120		;a9ba   3120
	defb 0afh,028h,00fh,015h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;a9be   LINE(21,161)-(249,199),0,BF:
	defb 0afh,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,02ch,042h,046h	;a9d4   LINE(26,26)-(137,137),0,BF
	defb 000h
l3120_fin:

; Al azar entre los cinco del castillo
l3130:	defw l3130_fin,3130		;a9ea   3130
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0c3h,0b7h,020h,0bch,0adh,0c2h,0b9h,0deh,0ddh	;a9ee   '●●●●  テキ シュツケ゛ン
	defb 000h
l3130_fin:

; Al azar entre los de la cueva
l3140:	defw l3140_fin,3140		;aa01   3140
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;aa05   A=RND(-TIME):
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,029h	;aa0e   A=INT(RND(1)*5+1)
	defb 000h
l3140_fin:
l3150:	defw l3150_fin,3150		;aa1e   3150
	defb 08ch,020h,00eh,0b0h,013h,03ah	;aa22   RESTORE 5040:
	defb 051h,0efh,041h	;aa28   Q=A
	defb 000h
l3150_fin:

; Nesty Ruba es el sexto, con dos colores cambiados
l3160:	defw l3160_fin,3160		;aa2c   3160
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0efh,016h,020h,0dah	;aa30   IF PEEK(&HDA00)=5 THEN
	defb 020h,051h,0efh,017h,03ah	;aa3d    Q=6:
	defb 0bdh,0efh,028h,00fh,00dh,02ch,018h,02ch,015h,02ch,018h,029h,03ah	;aa42   COLOR=(13,7,4,7):
	defb 0bdh,0efh,028h,018h,02ch,016h,02ch,018h,02ch,018h,029h	;aa4f   COLOR=(7,5,7,7)
	defb 000h
l3160_fin:

; Lee sus datos
l3170:	defw l3170_fin,3170		;aa5b   3170
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0c3h,0b7h,020h,0beh,0afh,0c4h,0b1h,0afh,0cch,0dfh	;aa5f   '●●●●  テキ セットアッフ゜
	defb 000h
l3170_fin:
l3180:	defw l3180_fin,3180		;aa73   3180
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;aa77   FOR I=1 TO Q:
	defb 087h,020h,058h,02ch,059h,02ch,056h,02ch,04dh,024h,02ch,041h,028h,012h,029h,02ch,041h,028h,013h,029h,02ch,041h,028h,014h	;aa81   READ X,Y,V,M$,A(1),A(2),A(3),A(4),A(5),A(6),A(7),A(8),A(9):
	defb 029h,02ch,041h,028h,015h,029h,02ch,041h,028h,016h,029h,02ch,041h,028h,017h,029h,02ch,041h,028h,018h,029h,02ch,041h,028h	;aa99
	defb 019h,029h,02ch,041h,028h,01ah,029h,03ah	;aab1
	defb 083h	;aab9   NEXT
	defb 000h
l3180_fin:

; Lo pinta: Nesty Ruba mide 64 x 100
l3190:	defw l3190_fin,3190		;aabb   3190
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0efh,016h,020h,0dah	;aabf   IF PEEK(&HDA00)=5 THEN
	defb 020h,0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,063h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,032h,02ch	;aacc    COPY(0,0)-(63,99),3 TO (50,33),0:
	defb 00fh,021h,029h,02ch,011h,03ah	;aae4
	defb 089h,020h,00eh,094h,00ch	;aaea   GOTO 3220
	defb 000h
l3190_fin:
l3200:	defw l3200_fin,3200		;aaf0   3200
	defb 08bh,020h,056h,0efh,012h,020h,0dah	;aaf4   IF V=1 THEN
	defb 020h,0d6h,028h,058h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,02fh,02ch,059h,0f1h,00fh,019h,029h,02ch,014h,020h,0d9h,020h	;aafb    COPY(X,Y)-(X+47,Y+25),3 TO (57,68),0:
	defb 028h,00fh,039h,02ch,00fh,044h,029h,02ch,011h,03ah	;ab13
	defb 089h,020h,00eh,094h,00ch	;ab1d   GOTO 3220
	defb 000h
l3200_fin:
l3210:	defw l3210_fin,3210		;ab23   3210
	defb 0d6h,028h,058h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,02fh,02ch,059h,0f1h,00fh,033h,029h,02ch,014h,020h,0d9h,020h,028h	;ab27   COPY(X,Y)-(X+47,Y+51),3 TO (57,55),0
	defb 00fh,039h,02ch,00fh,037h,029h,02ch,011h	;ab3f
	defb 000h
l3210_fin:
l3220:	defw l3220_fin,3220		;ab48   3220
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0efh,016h,020h,0dah	;ab4c   IF PEEK(&HDA00)=5 THEN
	defb 020h,0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,063h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,032h,02ch	;ab59    COPY(0,0)-(63,99),3 TO (50,48),2:
	defb 00fh,030h,029h,02ch,013h,03ah	;ab71
	defb 089h,020h,00eh,0a8h,00ch	;ab77   GOTO 3240
	defb 000h
l3220_fin:
l3230:	defw l3230_fin,3230		;ab7d   3230
	defb 0d6h,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,020h,0d9h,020h,028h,00fh,039h	;ab81   COPY(57,55)-(104,106),0 TO (57,55),2
	defb 02ch,00fh,037h,029h,02ch,013h	;ab99
	defb 000h
l3230_fin:

; Musica 8 para Nesty Ruba y 6 para los demas
l3240:	defw l3240_fin,3240		;aba0   3240
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0efh,016h,020h,0dah	;aba4   IF PEEK(&HDA00)=5 THEN
	defb 020h,05fh,053h,04fh,055h,054h,028h,019h,029h,03ah	;abb1    _SOUT(8):
	defb 089h,020h,00eh,0bch,00ch	;abbb   GOTO 3260
	defb 000h
l3240_fin:
l3250:	defw l3250_fin,3250		;abc1   3250
	defb 05fh,053h,04fh,055h,054h,028h,017h,029h	;abc5   _SOUT(6)
	defb 000h
l3250_fin:

; Musica 6, copia del dibujo en la pagina 2 y "ha aparecido"
l3260:	defw l3260_fin,3260		;abce   3260
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;abd2   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,096h,0deh,020h,091h,0f7h,0fch,0fah,0e0h,021h,022h	;abdb   PRINT#1,M$+"か゛ あらわれた!"
	defb 000h
l3260_fin:
;     ha aparecido!

; Nadie dormido (SW el, WS yo), nadie sellado (SE, ES), ataque normal (ST) y sin refuerzo (TK)
l3270:	defw l3270_fin,3270		;abee   3270
	defb 053h,057h,0efh,011h,03ah	;abf2   SW=0:
	defb 053h,045h,0efh,011h,03ah	;abf7   SE=0:
	defb 053h,054h,0efh,048h,050h,028h,016h,029h,03ah	;abfc   ST=HP(5):
	defb 057h,053h,0efh,011h,03ah	;ac05   WS=0:
	defb 045h,053h,0efh,011h,03ah	;ac0a   ES=0:
	defb 054h,04bh,0efh,011h	;ac0f   TK=0
	defb 000h
l3270_fin:
l3280:	defw l3280_fin,3280		;ac14   3280
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;ac18   FOR I=1 TO 200:
	defb 083h,03ah	;ac23   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0afh,029h,02ch,011h,02ch,042h,046h	;ac25   LINE(11,161)-(249,175),0,BF
	defb 000h
l3280_fin:

; Si el heroe duerme, cada turno despierta una vez de cada tres
l3290:	defw l3290_fin,3290		;ac3b   3290
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;ac3f   A=RND(-TIME):
	defb 08bh,020h,057h,053h,0efh,011h,020h,0dah	;ac48   IF WS=0 THEN
	defb 020h,00eh,002h,00dh	;ac50    3330
	defb 000h
l3290_fin:
l3300:	defw l3300_fin,3300		;ac55   3300
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;ac59   A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;ac69   IF A=2 THEN
	defb 020h,00eh,0eeh,00ch,020h	;ac70    3310 
	defb 03ah,0a1h,020h,00eh,0f8h,00ch	;ac75   ELSE 3320
	defb 000h
l3300_fin:
l3310:	defw l3310_fin,3310		;ac7c   3310
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;ac80   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0f2h,086h,020h,09bh,0efh,09ch,0e0h,021h,022h,03ah	;ac89   PRINT#1,NA$+"は めを さました!":
	defb 057h,053h,0efh,011h,03ah	;ac9e   WS=0:
	defb 089h,020h,00eh,088h,00eh	;aca3   GOTO 3720
	defb 000h
l3310_fin:
;     se ha despertado!
l3320:	defw l3320_fin,3320		;aca9   3320
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;acad   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;acb6   PRINT#1,NA$+"は ねむっている。":
	defb 089h,020h,00eh,088h,00eh	;acca   GOTO 3720
	defb 000h
l3320_fin:
;     esta durmiendo.

; El menu de pelea: luchar, hechizo, objeto y huir
l3330:	defw l3330_fin,3330		;acd0   3330
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;acd4   IF INKEY$<>"" THEN
	defb 020h,00eh,002h,00dh	;acdd    3330
	defb 000h
l3330_fin:
l3340:	defw l3340_fin,3340		;ace2   3340
	defb 0d6h,028h,00fh,05ah,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,03bh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;ace6   COPY(90,7)-(153,59),0 TO (160,48),2
	defb 00fh,030h,029h,02ch,013h	;acfe
	defb 000h
l3340_fin:
l3350:	defw l3350_fin,3350		;ad04   3350
	defb 0d6h,028h,00fh,080h,02ch,00fh,032h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,066h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,05ah	;ad08   COPY(128,50)-(191,102),1 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;ad20
	defb 000h
l3350_fin:

; Elige
l3360:	defw l3360_fin,3360		;ad26   3360
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,00fh,013h,029h,02ch,00fh,00ah,03ah	;ad2a   PUTSPRITE 0,(96,19),10:
	defb 059h,0efh,00fh,013h,03ah	;ad3a   Y=19:
	defb 051h,0efh,012h	;ad3f   Q=1
	defb 000h
l3360_fin:
l3370:	defw l3370_fin,3370		;ad43   3370
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;ad47   FOR I=1 TO 50:
	defb 083h	;ad52   NEXT
	defb 000h
l3370_fin:
l3380:	defw l3380_fin,3380		;ad54   3380
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;ad58   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;ad68   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;ad6f    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,066h,00dh,020h	;ad81    3430 
	defb 03ah,0a1h,020h,00eh,034h,00dh	;ad86   ELSE 3380
	defb 000h
l3380_fin:
l3390:	defw l3390_fin,3390		;ad8d   3390
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;ad91   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;ad9e    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;ada5   Y=Y-9:
	defb 089h,020h,00eh,05ch,00dh	;adab   GOTO 3420
	defb 000h
l3390_fin:
l3400:	defw l3400_fin,3400		;adb1   3400
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,015h,020h,0dah	;adb5   IF S=5 AND Q<4 THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;adc2    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,03ah	;adc9   Y=Y+9:
	defb 089h,020h,00eh,05ch,00dh	;adcf   GOTO 3420
	defb 000h
l3400_fin:
l3410:	defw l3410_fin,3410		;add5   3410
	defb 089h,020h,00eh,034h,00dh	;add9   GOTO 3380
	defb 000h
l3410_fin:
l3420:	defw l3420_fin,3420		;addf   3420
	defb 08dh,020h,00eh,06ah,013h,03ah	;ade3   GOSUB 4970:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,03ah	;ade9   PUTSPRITE 0,(96,Y):
	defb 089h,020h,00eh,034h,00dh	;adf5   GOTO 3380
	defb 000h
l3420_fin:

; A lo que se haya elegido
l3430:	defw l3430_fin,3430		;adfb   3430
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;adff   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,064h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;ae0b   COPY(160,48)-(223,100),2 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;ae23
	defb 000h
l3430_fin:
l3440:	defw l3440_fin,3440		;ae29   3440
	defb 095h,020h,051h,020h,089h,020h,00eh,038h,00eh,02ch,00eh,02ah,003h,02ch,00eh,014h,005h,02ch,00eh,07ah,00dh	;ae2d   ON Q GOTO 3640,810,1300,3450
	defb 000h
l3440_fin:

; Huir
l3450:	defw l3450_fin,3450		;ae43   3450
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c6h,0b9h,0deh,0d9h	;ae47   '●●●●●●●●●●●   ニケ゛ル
	defb 000h
l3450_fin:

; De Nesty Ruba no se huye
l3460:	defw l3460_fin,3460		;ae5d   3460
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0efh,016h,020h,0dah	;ae61   IF PEEK(&HDA00)=5 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;ae6e    PSET(22,165):
	defb 091h,023h,012h,02ch,022h,09ah,09ah,0e3h,0deh,0eah,020h,0e6h,099h,0deh,0f7h,0fah,0e5h,092h,021h,022h,03ah	;ae78   PRINT#1,"ここて゛は にけ゛られない!":
	defb 089h,020h,00eh,082h,005h	;ae8d   GOTO 1410
	defb 000h
l3460_fin:
;     Aqui no se puede huir!

; Huir. Con el enemigo dormido sale siempre
l3470:	defw l3470_fin,3470		;ae93   3470
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;ae97   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e6h,099h,0deh,0e0h,0deh,09ch,0e0h,021h,022h	;aea0   PRINT#1,NA$+"は にけ゛た゛した!"
	defb 000h
l3470_fin:
;     huye!
l3480:	defw l3480_fin,3480		;aeb5   3480
	defb 05fh,053h,04fh,055h,054h,028h,00fh,015h,029h	;aeb9   _SOUT(21)
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;aec3   3490
	defb 08bh,020h,053h,057h,020h,0dah	;aec7   IF SW THEN
	defb 020h,00eh,0d4h,00dh	;aecd    3540
	defb 000h
l3490_fin:

; Huir: hasta el nivel 24 falla la mitad de las veces; despues, una de cada cuatro
l3500:	defw l3500_fin,3500		;aed2   3500
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;aed6   A=RND(-TIME)
	defb 000h
l3500_fin:
l3510:	defw l3510_fin,3510		;aedf   3510
	defb 08bh,020h,048h,050h,028h,011h,029h,0eeh,00fh,018h,020h,0dah	;aee3   IF HP(0)>24 THEN
	defb 020h,00eh,0cah,00dh	;aeef    3530
	defb 000h
l3510_fin:
l3520:	defw l3520_fin,3520		;aef4   3520
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,013h,029h,03ah	;aef8   S=INT(RND(1)*2):
	defb 08bh,020h,053h,020h,0dah	;af06   IF S THEN
	defb 020h,00eh,0e8h,00dh,020h	;af0b    3560 
	defb 03ah,0a1h,020h,00eh,0d4h,00dh	;af10   ELSE 3540
	defb 000h
l3520_fin:
l3530:	defw l3530_fin,3530		;af17   3530
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,015h,0f1h,012h,029h,03ah	;af1b   S=INT(RND(1)*4+1):
	defb 08bh,020h,053h,0efh,013h,020h,0dah	;af2b   IF S=2 THEN
	defb 020h,00eh,0e8h,00dh	;af32    3560
	defb 000h
l3530_fin:

; Lo consigue
l3540:	defw l3540_fin,3540		;af37   3540
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h,03ah	;af3b   LINE(57,55)-(104,106),0,BF:
	defb 08dh,020h,00eh,0f6h,009h	;af51   GOSUB 2550
	defb 000h
l3540_fin:
l3550:	defw l3550_fin,3550		;af57   3550
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0afh,029h,02ch,011h,02ch,042h,046h,03ah	;af5b   LINE(11,161)-(249,175),0,BF:
	defb 05fh,053h,04fh,055h,054h,028h,016h,029h,03ah	;af71   _SOUT(5):
	defb 089h,020h,00eh,042h,013h	;af7a   GOTO 4930
	defb 000h
l3550_fin:

; "Pero te ha cerrado el paso"
l3560:	defw l3560_fin,3560		;af80   3560
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;af84   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0efh,0fch,0f8h,09ah,0efh,0fah,0e0h,021h,022h	;af8d   PRINT#1,"しかし まわりこまれた!"
	defb 000h
l3560_fin:
;     Pero le han cerrado el paso!
l3570:	defw l3570_fin,3570		;afa0   3570
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;afa4   FOR I=1 TO 200:
	defb 083h,03ah	;afaf   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;afb1   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0aeh,010h	;afc7   GOTO 4270
	defb 000h
l3570_fin:

; Gerom: de 8 a 19 de danio
l3580:	defw l3580_fin,3580		;afcd   3580   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0bah,0b3h	;afd1   '●●●●●●●●●●   シ゛ュモン コウカ
	defb 0b6h	;afe9
	defb 000h
l3580_fin:
l3590:	defw l3590_fin,3590		;afeb   3590
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ch,0f1h,019h,029h,03ah	;afef   D=INT(RND(1)*12+8):
	defb 08eh,020h,00eh,0a6h,00eh	;b000   RETURN 3750
	defb 000h
l3590_fin:

; Paramuria: lo duerme
l3600:	defw l3600_fin,3600		;b006   3600
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b00a   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,086h,020h,0e8h,0f1h,0f7h,09eh,0e0h,021h,022h,03ah	;b013   PRINT#1,M$+"を ねむらせた!":
	defb 053h,057h,0efh,012h,03ah	;b025   SW=1:
	defb 08eh	;b02a   RETURN
	defb 000h
l3600_fin:
;     se ha dormido!

; Sarusuto: le sella los hechizos
l3610:	defw l3610_fin,3610		;b02c   3610
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b030   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,0ech,093h,09ch,0deh,09ah,0f2h,0e0h	;b039   PRINT#1,M$+"の し゛ゅもんを ふうし゛こめた!":
	defb 021h,022h,03ah	;b051
	defb 053h,045h,0efh,012h,03ah	;b054   SE=1:
	defb 08eh	;b059   RETURN
	defb 000h
l3610_fin:
;     se ha quedado sin hechizos!

; Geroriam: de 41 a 68 de danio
l3620:	defw l3620_fin,3620		;b05b   3620
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01ch,0f1h,00fh,029h,029h,03ah	;b05f   D=INT(RND(1)*28+41):
	defb 08eh,020h,00eh,0a6h,00eh	;b071   RETURN 3750
	defb 000h
l3620_fin:

; Takiomiria: el ataque de uno por 1,2
l3630:	defw l3630_fin,3630		;b077   3630
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b07b   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0f8h,08eh,098h,096h,0deh,020h,091h,096h	;b084   PRINT#1,NA$+"の こうけ゛きりょくか゛ あか゛った!":
	defb 0deh,08fh,0e0h,021h,022h,03ah	;b09c
	defb 053h,054h,0efh,048h,050h,028h,016h,029h,0f3h,01dh,041h,012h,000h,000h,03ah	;b0a2   ST=HP(5)*1.2:
	defb 08eh	;b0b1   RETURN
	defb 000h
l3630_fin:
;     tiene mas fuerza de ataque!

; Luchar
l3640:	defw l3640_fin,3640		;b0b3   3640
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c0h,0c0h,0b6h,0b3h	;b0b7   '●●●●●●●●●●   タタカウ
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;b0cc   3650
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;b0d0   A=RND(-TIME):
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b0d9   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;b0e2   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3650_fin:
;     ataca!
l3660:	defw l3660_fin,3660		;b0f5   3660
	defb 05fh,053h,04fh,055h,054h,028h,00fh,018h,029h	;b0f9   _SOUT(24)
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;b103   3670
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;b107   FOR I=1 TO 100:
	defb 083h	;b112   NEXT
	defb 000h
l3670_fin:

; Falla una de cada veinte si se es mas rapido, y una de cada diez si no
l3680:	defw l3680_fin,3680		;b114   3680
	defb 08bh,020h,048h,050h,028h,015h,029h,0eeh,041h,028h,015h,029h,020h,0dah	;b118   IF HP(4)>A(4) THEN
	defb 020h,053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;b126    S=INT(RND(1)*20+1):
	defb 08bh,020h,053h,0efh,00fh,00ah,020h,0dah	;b138   IF S=10 THEN
	defb 020h,00eh,074h,00eh,020h	;b140    3700 
	defb 03ah,0a1h,020h,00eh,092h,00eh	;b145   ELSE 3730
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;b14c   3690
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;b150   S=INT(RND(1)*10+1):
	defb 08bh,020h,053h,0efh,016h,020h,0dah	;b161   IF S=5 THEN
	defb 020h,00eh,074h,00eh,020h	;b168    3700 
	defb 03ah,0a1h,020h,00eh,092h,00eh	;b16d   ELSE 3730
	defb 000h
l3690_fin:

; Fallo
l3700:	defw l3700_fin,3700		;b174   3700
	defb 05fh,053h,04fh,055h,054h,028h,00fh,014h,029h	;b178   _SOUT(20)
	defb 000h
l3700_fin:
l3710:	defw l3710_fin,3710		;b182   3710
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b186   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0d0h,0bdh,021h,022h,03ah	;b18f   PRINT#1,"ミス!":
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;b199   PSET(22,185):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0c0h,0deh,0d2h,0b0h,0bch,0deh,086h,020h,093h,099h,0e5h,092h,021h,022h	;b1a2   PRINT#1,M$+"は タ゛メーシ゛を うけない!"
	defb 000h
l3710_fin:
;     Falla!
;     no recibe danio!
l3720:	defw l3720_fin,3720		;b1bb   3720
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;b1bf   FOR I=1 TO 200:
	defb 083h,03ah	;b1ca   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;b1cc   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0aeh,010h	;b1e2   GOTO 4270
	defb 000h
l3720_fin:

; El danio, con la misma cuenta que en el campo
l3730:	defw l3730_fin,3730		;b1e8   3730
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,0f4h,00fh,00ah,03ah	;b1ec   A=INT(RND(1)*5+10)/10:
	defb 044h,0efh,0ffh,085h,028h,028h,028h,053h,054h,0f1h,048h,050h,028h,015h,029h,029h,0f4h,01dh,041h,015h,000h,000h,029h,0f4h	;b200   D=INT(((ST+HP(4))/1.5)/A-(A(3)+A(4)*1.4))
	defb 041h,0f2h,028h,041h,028h,014h,029h,0f1h,041h,028h,015h,029h,0f3h,01dh,041h,014h,000h,000h,029h,029h	;b218
	defb 000h
l3730_fin:

; El danio: (ataque + rapidez) / 1,5, entre 1,0 a 1,4 al azar, menos la defensa y 1,4 veces la rapidez del otro. Si no llega a 1, de 2 a nivel + 1
l3740:	defw l3740_fin,3740		;b22d   3740
	defb 08bh,020h,044h,0f0h,012h,020h,0dah	;b231   IF D<1 THEN
	defb 020h,044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,048h,050h,028h,011h,029h,0f1h,013h,029h	;b238    D=INT(RND(1)*HP(0)+2)
	defb 000h
l3740_fin:

; Lo dice y el monstruo parpadea cuatro veces
l3750:	defw l3750_fin,3750		;b24d   3750
	defb 05fh,053h,04fh,055h,054h,028h,00fh,010h,029h	;b251   _SOUT(16)
	defb 000h
l3750_fin:
l3760:	defw l3760_fin,3760		;b25b   3760
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b25f   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e6h,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,044h,029h,02ch,013h,02ch,014h	;b268   PRINT#1,M$+"に "+MID$(STR$(D),2,3)+"のタ゛メーシ゛!"
	defb 029h,0f1h,022h,0e9h,0c0h,0deh,0d2h,0b0h,0bch,0deh,021h,022h	;b280
	defb 000h
l3760_fin:
;     (particula: a)
;     de danio!

; Nesty Ruba parpadea aparte: es mas grande
l3770:	defw l3770_fin,3770		;b28d   3770
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0f0h,0eeh,016h,020h,0dah	;b291   IF PEEK(&HDA00)<>5 THEN
	defb 020h,00eh,0ech,00eh	;b29f    3820
	defb 000h
l3770_fin:

; Su parpadeo
l3780:	defw l3780_fin,3780		;b2a4   3780
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,015h,03ah	;b2a8   FOR I=1 TO 4:
	defb 0afh,028h,00fh,032h,02ch,00fh,021h,029h,0f2h,028h,00fh,071h,02ch,00fh,084h,029h,02ch,011h,02ch,042h,046h	;b2b2   LINE(50,33)-(113,132),0,BF
	defb 000h
l3780_fin:
l3790:	defw l3790_fin,3790		;b2c8   3790
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;b2cc   FOR J=1 TO 15:
	defb 083h,03ah	;b2d7   NEXT:
	defb 0d6h,028h,00fh,032h,02ch,00fh,030h,029h,0f2h,028h,00fh,071h,02ch,00fh,093h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,032h	;b2d9   COPY(50,48)-(113,147),2 TO (50,33),0
	defb 02ch,00fh,021h,029h,02ch,011h	;b2f1
	defb 000h
l3790_fin:
l3800:	defw l3800_fin,3800		;b2f8   3800
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;b2fc   FOR J=1 TO 15:
	defb 083h,020h,04ah,02ch,049h	;b307   NEXT J,I
	defb 000h
l3800_fin:
l3810:	defw l3810_fin,3810		;b30d   3810
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;b311   FOR I=1 TO 100:
	defb 083h,03ah	;b31c   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;b31e   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,014h,00fh	;b334   GOTO 3860
	defb 000h
l3810_fin:

; El monstruo parpadea cuatro veces
l3820:	defw l3820_fin,3820		;b33a   3820
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,015h,03ah	;b33e   FOR I=1 TO 4:
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h	;b348   LINE(57,55)-(104,106),0,BF
	defb 000h
l3820_fin:
l3830:	defw l3830_fin,3830		;b35e   3830
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;b362   FOR J=1 TO 15:
	defb 083h,03ah	;b36d   NEXT:
	defb 0d6h,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,039h	;b36f   COPY(57,55)-(104,106),2 TO (57,55),0
	defb 02ch,00fh,037h,029h,02ch,011h	;b387
	defb 000h
l3830_fin:
l3840:	defw l3840_fin,3840		;b38e   3840
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;b392   FOR J=1 TO 15:
	defb 083h,020h,04ah,02ch,049h	;b39d   NEXT J,I
	defb 000h
l3840_fin:

; Lo dice y el monstruo parpadea cuatro veces
l3850:	defw l3850_fin,3850		;b3a3   3850
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;b3a7   FOR I=1 TO 100:
	defb 083h,03ah	;b3b2   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;b3b4   LINE(11,161)-(249,199),0,BF
	defb 000h
l3850_fin:

; Le quita los HP
l3860:	defw l3860_fin,3860		;b3ca   3860
	defb 041h,028h,012h,029h,0efh,041h,028h,012h,029h,0f2h,044h,03ah	;b3ce   A(1)=A(1)-D:
	defb 08bh,020h,041h,028h,012h,029h,0f0h,012h,020h,0dah	;b3da   IF A(1)<1 THEN
	defb 020h,00eh,01eh,00fh,020h	;b3e4    3870 
	defb 03ah,0a1h,020h,00eh,0aeh,010h	;b3e9   ELSE 4270
	defb 000h
l3860_fin:

; Muerto: dice la experiencia y el dinero, que va entre 1 y 1,4 veces lo apuntado
l3870:	defw l3870_fin,3870		;b3f0   3870
	defb 0afh,028h,00fh,032h,02ch,00fh,021h,029h,0f2h,028h,00fh,071h,02ch,00fh,084h,029h,02ch,011h,02ch,042h,046h,03ah	;b3f4   LINE(50,33)-(113,132),0,BF:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b40a   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,086h,020h,0e0h,095h,09ch,0e0h,021h,022h	;b413   PRINT#1,M$+"を たおした!"
	defb 000h
l3870_fin:
;     vencido!

; Calla la musica
l3880:	defw l3880_fin,3880		;b424   3880
	defb 08dh,020h,00eh,0f6h,009h	;b428   GOSUB 2550
	defb 000h
l3880_fin:

; Si era Nesty Ruba, al final
l3890:	defw l3890_fin,3890		;b42e   3890
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0efh,016h,020h,0dah	;b432   IF PEEK(&HDA00)=5 THEN
	defb 020h,00eh,018h,00bh	;b43f    2840
	defb 000h
l3890_fin:

; Otra vez la musica 5
l3900:	defw l3900_fin,3900		;b444   3900
	defb 05fh,053h,04fh,055h,054h,028h,016h,029h	;b448   _SOUT(5)
	defb 000h
l3900_fin:

; FALLO: entre 10 y 14 sin dividir por 10, como hacen los demas programas. En el castillo se cobra diez veces mas dinero del que dicen los datos
l3905:	defw l3905_fin,3905		;b451   3905
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,03ah	;b455   A=INT(RND(1)*5+10):
	defb 041h,028h,019h,029h,0efh,0ffh,085h,028h,041h,028h,019h,029h,0f3h,041h,029h	;b466   A(8)=INT(A(8)*A)
	defb 000h
l3905_fin:

; Muerto: dice la experiencia y el dinero, que va entre 1 y 1,4 veces lo apuntado
l3910:	defw l3910_fin,3910		;b476   3910
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b47a   PSET(22,175):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,028h,01ah,029h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,0ceh,0dfh	;b483   PRINT#1,MID$(STR$(A(9)),2,3)+"ホ゜イント の けいけんちを かくとく!"
	defb 0b2h,0ddh,0c4h,020h,0e9h,020h,099h,092h,099h,0fdh,0e1h,086h,020h,096h,098h,0e4h,098h,021h,022h	;b49b
	defb 000h
l3910_fin:
;     puntos de experiencia ganados.
l3920:	defw l3920_fin,3920		;b4af   3920
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;b4b3   PSET(22,185):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,028h,019h,029h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,0bah,0deh	;b4bc   PRINT#1,MID$(STR$(A(8)),2,3)+"コ゛ールト゛を てにいれた!"
	defb 0b0h,0d9h,0c4h,0deh,086h,020h,0e3h,0e6h,092h,0fah,0e0h,021h,022h	;b4d4
	defb 000h
l3920_fin:
;     monedas ganadas.

; Los suma; con nivel 30 la experiencia ya no
l3930:	defw l3930_fin,3930		;b4e2   3930
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f1h,041h,028h,019h,029h	;b4e6   HP(9)=HP(9)+A(8)
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;b4f7   3940
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;b4fb   PSET(210,101):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h,029h,02ch,013h,02ch,016h,029h	;b504   PRINT#1,MID$(STR$(HP(9)),2,5)
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;b51a   3950
	defb 08bh,020h,048h,050h,028h,011h,029h,0efh,00fh,01eh,020h,0dah	;b51e   IF HP(0)=30 THEN
	defb 020h,00eh,0a0h,00fh	;b52a    4000
	defb 000h
l3950_fin:

; Suma la experiencia
l3960:	defw l3960_fin,3960		;b52f   3960
	defb 048h,050h,028h,00fh,00ah,029h,0efh,048h,050h,028h,00fh,00ah,029h,0f1h,041h,028h,01ah,029h	;b533   HP(10)=HP(10)+A(9)
	defb 000h
l3960_fin:

; Suma la experiencia, salvo con nivel 30
l3970:	defw l3970_fin,3970		;b546   3970
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,06eh,029h,03ah	;b54a   PSET(210,110):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,00fh,00ah,029h,029h,02ch,013h,02ch,016h,029h	;b553   PRINT#1,MID$(STR$(HP(10)),2,5)
	defb 000h
l3970_fin:

; La cuenta de subir de nivel es otra: 1,4 por el nivel al cuadrado mas 4. Aqui hace falta mas experiencia que en el resto del juego
l3980:	defw l3980_fin,3980		;b56a   3980
	defb 041h,0efh,011h,03ah	;b56e   A=0:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,011h,029h,03ah	;b572   FOR I=1 TO HP(0):
	defb 041h,0efh,0ffh,085h,028h,041h,0f1h,028h,049h,0f5h,013h,0f3h,01dh,041h,014h,000h,000h,0f1h,015h,029h,029h,03ah	;b580   A=INT(A+(I^2*1.4+4)):
	defb 083h	;b596   NEXT
	defb 000h
l3980_fin:

; Si no llega para subir de nivel, espera una tecla y al mapa
l3990:	defw l3990_fin,3990		;b598   3990
	defb 08bh,020h,048h,050h,028h,00fh,00ah,029h,0eeh,041h,0f2h,012h,020h,0dah	;b59c   IF HP(10)>A-1 THEN
	defb 020h,00eh,0aah,00fh	;b5aa    4010
	defb 000h
l3990_fin:

; Espera una tecla y al mapa
l4000:	defw l4000_fin,4000		;b5af   4000
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h	;b5b3   IF STICK(0) OR STICK(1) OR STRIG(1) OR STRIG(0) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,011h,029h,020h,0dah	;b5cb
	defb 020h,0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;b5d4    LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,042h,013h,020h	;b5eb   GOTO 4930 
	defb 03ah,0a1h,020h,00eh,0a0h,00fh	;b5f1   ELSE 4000
	defb 000h
l4000_fin:

; Sube de nivel, uno por pelea como mucho
l4010:	defw l4010_fin,4010		;b5f8   4010
	defb 08dh,020h,00eh,0ceh,009h	;b5fc   GOSUB 2510
	defb 000h
l4010_fin:

; Una musica de subir de nivel (la 9) que se quedo en comentario
l4020:	defw l4020_fin,4020		;b602   4020
	defb 03ah,08fh,0e6h,05fh,053h,04fh,055h,054h,028h,039h,029h	;b606   '_SOUT(9)
	defb 000h
l4020_fin:

; Sube de nivel, uno por pelea como mucho
l4030:	defw l4030_fin,4030		;b612   4030
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;b616   PSET(22,185):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,0dah,0cdh,0deh,0d9h,096h,0deh,020h,091h,096h,0deh,0f8h,0efh,09ch	;b61f   PRINT#1,NA$+"の レヘ゛ルか゛ あか゛りました。":
	defb 0e0h,0a1h,022h,03ah	;b637
	defb 08dh,020h,00eh,0a6h,009h,03ah	;b63b   GOSUB 2470:
	defb 048h,050h,028h,011h,029h,0efh,048h,050h,028h,011h,029h,0f1h,012h	;b641   HP(0)=HP(0)+1
	defb 000h
l4030_fin:
;     ha subido de nivel.

; Lee del renglon de su nivel cuanto sube cada cosa
l4040:	defw l4040_fin,4040		;b64f   4040
	defb 08ch,020h,00eh,0c4h,013h,03ah	;b653   RESTORE 5060:
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,048h,050h,028h,011h,029h,03ah	;b659   FOR I=2 TO HP(0):
	defb 087h,020h,041h,028h,012h,029h,02ch,041h,028h,013h,029h,02ch,041h,028h,014h,029h,02ch,041h,028h,015h,029h,02ch,041h,028h	;b667   READ A(1),A(2),A(3),A(4),A(5):
	defb 016h,029h,03ah	;b67f
	defb 083h	;b682   NEXT
	defb 000h
l4040_fin:

; Lo va diciendo
l4050:	defw l4050_fin,4050		;b684   4050
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;b688   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,04dh,041h,058h,048h,050h,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,012h	;b691   PRINT#1,"MAXHPか゛ "+MID$(STR$(A(1)),2,2)+"あか゛った!"
	defb 029h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;b6a9
	defb 000h
l4050_fin:
;     El MAXHP ha
;     subido!
l4060:	defw l4060_fin,4060		;b6ba   4060
	defb 048h,050h,028h,018h,029h,0efh,048h,050h,028h,018h,029h,0f1h,041h,028h,012h,029h,03ah	;b6be   HP(7)=HP(7)+A(1):
	defb 08dh,020h,00eh,0a6h,009h	;b6cf   GOSUB 2470
	defb 000h
l4060_fin:
l4070:	defw l4070_fin,4070		;b6d5   4070
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;b6d9   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,04dh,041h,058h,04dh,050h,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,013h	;b6e2   PRINT#1,"MAXMPか゛ "+MID$(STR$(A(2)),2,2)+"あか゛った!"
	defb 029h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;b6fa
	defb 000h
l4070_fin:
;     El MAXMP ha
;     subido!
l4080:	defw l4080_fin,4080		;b70b   4080
	defb 048h,050h,028h,019h,029h,0efh,048h,050h,028h,019h,029h,0f1h,041h,028h,013h,029h,03ah	;b70f   HP(8)=HP(8)+A(2):
	defb 08dh,020h,00eh,0a6h,009h	;b720   GOSUB 2470
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;b726   4090
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;b72a   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,0e1h,096h,0f7h,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,014h,029h,029h	;b733   PRINT#1,"ちからか゛ "+MID$(STR$(A(3)),2,2)+"あか゛った!":
	defb 02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h,03ah	;b74b
	defb 08dh,020h,00eh,0a6h,009h	;b75a   GOSUB 2470
	defb 000h
l4090_fin:
;     La fuerza ha
;     subido!
l4100:	defw l4100_fin,4100		;b760   4100
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;b764   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,09dh,0eah,0deh,0f4h,09bh,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,015h	;b76d   PRINT#1,"すは゛やさか゛ "+MID$(STR$(A(4)),2,2)+"あか゛った!"
	defb 029h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;b785
	defb 000h
l4100_fin:
;     La rapidez ha
;     subido!

; Y si toca hechizo nuevo. La experiencia se queda en 10.283
l4110:	defw l4110_fin,4110		;b796   4110
	defb 08bh,020h,041h,028h,016h,029h,0efh,011h,020h,0dah	;b79a   IF A(5)=0 THEN
	defb 020h,00eh,02ch,010h	;b7a4    4140
	defb 000h
l4110_fin:
l4120:	defw l4120_fin,4120		;b7a9   4120
	defb 08dh,020h,00eh,0a6h,009h,03ah	;b7ad   GOSUB 2470:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;b7b3   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,031h,0e2h,020h,095h,0eeh,0deh,094h,0e0h,021h,022h	;b7bc   PRINT#1,"し゛ゅもんを 1つ おほ゛えた!"
	defb 000h
l4120_fin:
;     Ha aprendido un hechizo!
l4130:	defw l4130_fin,4130		;b7d3   4130
	defb 08bh,020h,048h,050h,028h,00fh,00ah,029h,0eeh,01ch,02bh,028h,020h,0dah	;b7d7   IF HP(10)>10283 THEN
	defb 020h,048h,050h,028h,00fh,00ah,029h,0efh,01ch,02bh,028h	;b7e5    HP(10)=10283
	defb 000h
l4130_fin:

; El ataque y la defensa suben con la fuerza y la rapidez
l4140:	defw l4140_fin,4140		;b7f1   4140
	defb 042h,0efh,048h,050h,028h,016h,029h,0f2h,048h,050h,028h,014h,029h,03ah	;b7f5   B=HP(5)-HP(3):
	defb 048h,050h,028h,014h,029h,0efh,048h,050h,028h,014h,029h,0f1h,041h,028h,014h,029h	;b803   HP(3)=HP(3)+A(3)
	defb 000h
l4140_fin:
l4150:	defw l4150_fin,4150		;b814   4150
	defb 048h,050h,028h,016h,029h,0efh,048h,050h,028h,014h,029h,0f1h,042h,03ah	;b818   HP(5)=HP(3)+B:
	defb 042h,0efh,048h,050h,028h,017h,029h,0f2h,048h,050h,028h,015h,029h	;b826   B=HP(6)-HP(4)
	defb 000h
l4150_fin:
l4160:	defw l4160_fin,4160		;b834   4160
	defb 048h,050h,028h,015h,029h,0efh,048h,050h,028h,015h,029h,0f1h,041h,028h,015h,029h,03ah	;b838   HP(4)=HP(4)+A(4):
	defb 048h,050h,028h,017h,029h,0efh,048h,050h,028h,015h,029h,0f1h,042h	;b849   HP(6)=HP(4)+B
	defb 000h
l4160_fin:

; Repinta los numeros
l4170:	defw l4170_fin,4170		;b857   4170
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00ah	;b85b   FOR I=0 TO 10
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;b866   4180
	defb 0c2h,028h,00fh,0d2h,02ch,049h,0f3h,01ah,0f1h,00fh,014h,029h,03ah	;b86a   PSET(210,I*9+20):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,049h,029h,029h,02ch,013h,02ch,016h,029h	;b877   PRINT#1,MID$(STR$(HP(I)),2,5)
	defb 000h
l4180_fin:
l4190:	defw l4190_fin,4190		;b88d   4190
	defb 083h,03ah	;b891   NEXT:
	defb 089h,020h,00eh,0a0h,00fh	;b893   GOTO 4000
	defb 000h
l4190_fin:

; Un hechizo en la pelea: si esta sellado no sale; los de ataque los aguanta el monstruo segun su A(6)
l4200:	defw l4200_fin,4200		;b899   4200   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c0h,0c0h,0b6h,0b2h,020h,0c9h,020h,0bch	;b89d   '●●●●●●●●●●   タタカイ ノ シ゛ュモン
	defb 0deh,0adh,0d3h,0ddh	;b8b5
	defb 000h
l4200_fin:
l4210:	defw l4210_fin,4210		;b8ba   4210
	defb 08bh,020h,045h,053h,0efh,012h,020h,0dah	;b8be   IF ES=1 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b8c6    PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,0ech,093h,09ch,0deh,09ah,0f2h,0f7h,0fah	;b8d0   PRINT#1,"しかし し゛ゅもんは ふうし゛こめられている!":
	defb 0e3h,092h,0f9h,021h,022h,03ah	;b8e8
	defb 089h,020h,00eh,0a4h,010h	;b8ee   GOTO 4260
	defb 000h
l4210_fin:
;     Pero sus hechizos estan sellados!
l4220:	defw l4220_fin,4220		;b8f4   4220
	defb 08bh,020h,051h,0efh,012h,020h,0f7h,020h,051h,0efh,017h,020h,0f7h,020h,051h,0efh,019h,020h,0dah	;b8f8   IF Q=1 OR Q=6 OR Q=8 THEN
	defb 020h,00eh,09ah,010h	;b90b    4250
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;b910   4230
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;b914   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,028h,017h,029h,0f0h,041h,020h,0dah	;b925   IF A(6)<A THEN
	defb 020h,00eh,09ah,010h	;b92f    4250
	defb 000h
l4230_fin:
l4240:	defw l4240_fin,4240		;b934   4240
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b938   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,097h,096h,0e5h,096h,08fh,0e0h,021h,022h	;b941   PRINT#1,"しかし し゛ゅもんは きかなかった!":
	defb 03ah	;b959
	defb 089h,020h,00eh,0a4h,010h	;b95a   GOTO 4260
	defb 000h
l4240_fin:
;     Pero el hechizo no ha hecho efecto!
l4250:	defw l4250_fin,4250		;b960   4250
	defb 095h,020h,051h,020h,08dh,020h,00eh,07eh,004h,02ch,00eh,006h,00eh,02ch,00eh,010h,00eh,02ch,00eh,01ah,00eh,02ch,00eh,090h	;b964   ON Q GOSUB 1150,3590,3600,3610,4240,1270,3620,3630
	defb 010h,02ch,00eh,0f6h,004h,02ch,00eh,024h,00eh,02ch,00eh,02eh,00eh	;b97c
	defb 000h
l4250_fin:

; Pausa
l4260:	defw l4260_fin,4260		;b98a   4260
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;b98e   FOR I=1 TO 200:
	defb 083h,03ah	;b999   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;b99b   LINE(11,161)-(249,199),0,BF
	defb 000h
l4260_fin:

; Turno del monstruo: si duerme, despierta una vez de cada cinco
l4270:	defw l4270_fin,4270		;b9b1   4270
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0c0h,0c0h,0b6h,0b2h	;b9b5   '●●●●●●●●●●   テキ タタカイ
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;b9cd   4280
	defb 08bh,020h,053h,057h,0efh,011h,020h,0dah	;b9d1   IF SW=0 THEN
	defb 020h,00eh,0e0h,010h	;b9d9    4320
	defb 000h
l4280_fin:
l4290:	defw l4290_fin,4290		;b9de   4290
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,029h,03ah	;b9e2   A=INT(RND(1)*5+1):
	defb 08bh,020h,041h,0efh,014h,020h,0dah	;b9f2   IF A=3 THEN
	defb 020h,00eh,0cch,010h,020h	;b9f9    4300 
	defb 03ah,0a1h,020h,00eh,0d6h,010h	;b9fe   ELSE 4310
	defb 000h
l4290_fin:
l4300:	defw l4300_fin,4300		;ba05   4300
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;ba09   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0f2h,086h,020h,09bh,0efh,09ch,0e0h,021h,022h,03ah	;ba12   PRINT#1,M$+"は めを さました!":
	defb 053h,057h,0efh,011h,03ah	;ba26   SW=0:
	defb 089h,020h,00eh,058h,011h	;ba2b   GOTO 4440
	defb 000h
l4300_fin:
;     se ha despertado!
l4310:	defw l4310_fin,4310		;ba31   4310
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;ba35   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;ba3e   PRINT#1,M$+"は ねむっている。":
	defb 089h,020h,00eh,058h,011h	;ba51   GOTO 4440
	defb 000h
l4310_fin:
;     esta durmiendo.

; Si sabe un hechizo, lo usa una vez de cada tres
l4320:	defw l4320_fin,4320		;ba57   4320
	defb 08bh,020h,041h,028h,018h,029h,0eeh,011h,020h,0dah	;ba5b   IF A(7)>0 THEN
	defb 020h,041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;ba65    A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;ba76   IF A=2 THEN
	defb 020h,00eh,02ah,012h	;ba7d    4650
	defb 000h
l4320_fin:

; Puede escaparse, segun su A(5)
l4330:	defw l4330_fin,4330		;ba82   4330
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;ba86   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,028h,016h,029h,0f0h,041h,020h,0dah	;ba97   IF A(5)<A THEN
	defb 020h,00eh,012h,011h	;baa1    4370
	defb 000h
l4330_fin:
l4340:	defw l4340_fin,4340		;baa6   4340
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;baaa   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0e6h,099h,0deh,0e0h,0deh,09ch,0e0h,021h,021h,022h	;bab3   PRINT#1,M$+"は にけ゛た゛した!!"
	defb 000h
l4340_fin:
;     se ha escapado!
l4350:	defw l4350_fin,4350		;bac8   4350
	defb 05fh,053h,04fh,055h,054h,028h,00fh,015h,029h,03ah	;bacc   _SOUT(21):
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h	;bad6   LINE(57,55)-(104,106),0,BF
	defb 000h
l4350_fin:
l4360:	defw l4360_fin,4360		;baec   4360
	defb 08dh,020h,00eh,0f6h,009h,03ah	;baf0   GOSUB 2550:
	defb 05fh,053h,04fh,055h,054h,028h,016h,029h,03ah	;baf6   _SOUT(5):
	defb 089h,020h,00eh,0a0h,00fh	;baff   GOTO 4000
	defb 000h
l4360_fin:

; Ataca, y falla una vez de cada diez
l4370:	defw l4370_fin,4370		;bb05   4370
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;bb09   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;bb12   PRINT#1,M$+"の こうけ゛き!"
	defb 000h
l4370_fin:
;     ataca!
l4380:	defw l4380_fin,4380		;bb24   4380
	defb 05fh,053h,04fh,055h,054h,028h,00fh,019h,029h	;bb28   _SOUT(25)
	defb 000h
l4380_fin:
l4390:	defw l4390_fin,4390		;bb32   4390
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;bb36   FOR I=1 TO 100:
	defb 083h	;bb41   NEXT
	defb 000h
l4390_fin:

; Nesty Ruba no falla
l4400:	defw l4400_fin,4400		;bb43   4400
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0efh,016h,020h,0dah	;bb47   IF PEEK(&HDA00)=5 THEN
	defb 020h,00eh,062h,011h	;bb54    4450
	defb 000h
l4400_fin:

; Ataca, y falla una vez de cada diez
l4410:	defw l4410_fin,4410		;bb59   4410
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;bb5d   S=INT(RND(1)*10+1):
	defb 08bh,020h,053h,0efh,016h,020h,0dah	;bb6e   IF S=5 THEN
	defb 020h,00eh,044h,011h,020h	;bb75    4420 
	defb 03ah,0a1h,020h,00eh,062h,011h	;bb7a   ELSE 4450
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;bb81   4420
	defb 05fh,053h,04fh,055h,054h,028h,00fh,014h,029h	;bb85   _SOUT(20)
	defb 000h
l4420_fin:
l4430:	defw l4430_fin,4430		;bb8f   4430
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;bb93   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0d0h,0bdh,021h,022h,03ah	;bb9c   PRINT#1,"ミス!":
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;bba6   PSET(22,185):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0c0h,0deh,0d2h,0b0h,0bch,0deh,086h,020h,093h,099h,0e5h,092h,021h	;bbaf   PRINT#1,NA$+"は タ゛メーシ゛を うけない!"
	defb 022h	;bbc7
	defb 000h
l4430_fin:
;     Falla!
;     no recibe danio!
l4440:	defw l4440_fin,4440		;bbc9   4440
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;bbcd   FOR I=1 TO 200:
	defb 083h,03ah	;bbd8   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;bbda   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0dah,00ch	;bbf0   GOTO 3290
	defb 000h
l4440_fin:

; El danio del monstruo, con la misma cuenta que en el campo
l4450:	defw l4450_fin,4450		;bbf6   4450
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,0f4h,00fh,00ah,03ah	;bbfa   A=INT(RND(1)*5+10)/10:
	defb 044h,0efh,0ffh,085h,028h,028h,028h,041h,028h,013h,029h,0f1h,041h,028h,015h,029h,029h,0f4h,01dh,040h,060h,000h,000h,029h	;bc0e   D=INT(((A(2)+A(4))/.6)/A-(HP(6)+HP(4)*.8))
	defb 0f4h,041h,0f2h,028h,048h,050h,028h,017h,029h,0f1h,048h,050h,028h,015h,029h,0f3h,01dh,040h,080h,000h,000h,029h,029h	;bc26
	defb 000h
l4450_fin:

; El danio que hace: (ataque + rapidez) / 0,6, entre 1,0 a 1,4, menos la defensa y 0,8 veces la rapidez del heroe
l4460:	defw l4460_fin,4460		;bc3e   4460
	defb 08bh,020h,044h,0f0h,012h,020h,0dah	;bc42   IF D<1 THEN
	defb 020h,044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,041h,028h,015h,029h,0f1h,013h,029h	;bc49    D=INT(RND(1)*A(4)+2)
	defb 000h
l4460_fin:

; Lo dice y la pantalla tiembla (SET ADJUST)
l4470:	defw l4470_fin,4470		;bc5d   4470
	defb 05fh,053h,04fh,055h,054h,028h,00fh,017h,029h	;bc61   _SOUT(23)
	defb 000h
l4470_fin:
l4480:	defw l4480_fin,4480		;bc6b   4480
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;bc6f   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e6h,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,044h,029h,02ch,013h,02ch	;bc78   PRINT#1,NA$+"に "+MID$(STR$(D),2,3)+"のタ゛メーシ゛!"
	defb 014h,029h,0f1h,022h,0e9h,0c0h,0deh,0d2h,0b0h,0bch,0deh,021h,022h	;bc90
	defb 000h
l4480_fin:
;     (particula: a)
;     de danio!
l4490:	defw l4490_fin,4490		;bc9e   4490
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,015h,03ah	;bca2   FOR J=0 TO 4:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;bcac   SETADJUST(J,2):
	defb 083h	;bcb9   NEXT
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;bcbb   4500
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h,03ah	;bcbf   FOR I=0 TO 2:
	defb 082h,020h,04ah,0efh,015h,020h,0d9h,020h,0f2h,015h,020h,0dch,0f2h,012h,03ah	;bcc9   FOR J=4 TO -4 STEP-1:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;bcd8   SETADJUST(J,2):
	defb 083h	;bce5   NEXT
	defb 000h
l4500_fin:

; La pantalla vuelve a su sitio
l4510:	defw l4510_fin,4510		;bce7   4510
	defb 082h,020h,04ah,0efh,0f2h,015h,020h,0d9h,020h,011h,03ah	;bceb   FOR J=-4 TO 0:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;bcf6   SETADJUST(J,2):
	defb 083h,020h,04ah,02ch,049h	;bd03   NEXT J,I
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;bd09   4520
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;bd0d   LINE(11,161)-(249,199),0,BF
	defb 000h
l4520_fin:

; Quita los HP
l4530:	defw l4530_fin,4530		;bd23   4530
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f2h,044h,03ah	;bd27   HP(1)=HP(1)-D:
	defb 08bh,020h,048h,050h,028h,012h,029h,0f0h,012h,020h,0dah	;bd35   IF HP(1)<1 THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,011h	;bd40    HP(1)=0
	defb 000h
l4530_fin:
l4540:	defw l4540_fin,4540		;bd49   4540
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;bd4d   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;bd56   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;bd6e
	defb 000h
l4540_fin:
l4550:	defw l4550_fin,4550		;bd75   4550
	defb 08bh,020h,048h,050h,028h,012h,029h,0efh,011h,020h,0dah	;bd79   IF HP(1)=0 THEN
	defb 020h,00eh,0d0h,011h,020h	;bd84    4560 
	defb 03ah,0a1h,020h,00eh,0dah,00ch	;bd89   ELSE 3290
	defb 000h
l4550_fin:

; Muerto: se pierde la mitad del dinero y se recuperan los HP, no los MP
l4560:	defw l4560_fin,4560		;bd90   4560
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;bd94   LINE(11,161)-(249,199),0,BF:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;bdaa   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,09ch,0e6h,0efh,09ch,0e0h,0a1h,022h	;bdb3   PRINT#1,NA$+"は しにました。"
	defb 000h
l4560_fin:
;     ha muerto.
l4570:	defw l4570_fin,4570		;bdc6   4570
	defb 08dh,020h,00eh,0f6h,009h	;bdca   GOSUB 2550
	defb 000h
l4570_fin:
l4580:	defw l4580_fin,4580		;bdd0   4580
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;bdd4   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;bdec
	defb 020h,00eh,0eeh,011h,020h	;bdf5    4590 
	defb 03ah,0a1h,020h,00eh,0e4h,011h	;bdfa   ELSE 4580
	defb 000h
l4580_fin:
l4590:	defw l4590_fin,4590		;be01   4590
	defb 0afh,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,02ch,042h,046h	;be05   LINE(26,26)-(137,137),0,BF
	defb 000h
l4590_fin:
l4600:	defw l4600_fin,4600		;be1b   4600
	defb 048h,050h,028h,01ah,029h,0efh,0ffh,085h,028h,048h,050h,028h,01ah,029h,0f4h,013h,029h,03ah	;be1f   HP(9)=INT(HP(9)/2):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;be31   HP(1)=HP(7)
	defb 000h
l4600_fin:

; Repinta y lo lleva al ultimo pueblo donde se guardo
l4610:	defw l4610_fin,4610		;be3d   4610
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;be41   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;be4a   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;be62
	defb 000h
l4610_fin:
l4620:	defw l4620_fin,4620		;be69   4620
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;be6d   PSET(210,101):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h	;be76   PRINT#1,USING"&   &";MID$(STR$(HP(9)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;be8e
	defb 000h
l4620_fin:
l4630:	defw l4630_fin,4630		;be95   4630
	defb 08bh,020h,047h,058h,0efh,00ch,05eh,0d8h,020h,0dah	;be99   IF GX=&HD85E THEN
	defb 020h,042h,024h,0efh,022h,031h,022h,020h	;bea3    B$="1" 
	defb 03ah,0a1h,020h,08bh,020h,047h,058h,0efh,00ch,064h,0d4h,020h,0dah	;beab   ELSE IF GX=&HD464 THEN
	defb 020h,042h,024h,0efh,022h,032h,022h,020h	;beb8    B$="2" 
	defb 03ah,0a1h,020h,042h,024h,0efh,022h,033h,022h	;bec0   ELSE B$="3"
	defb 000h
l4630_fin:

; Vuelve los dos colores a su sitio y va al pueblo
l4640:	defw l4640_fin,4640		;beca   4640
	defb 041h,024h,0efh,022h,04dh,041h,054h,049h,022h,0f1h,042h,024h,03ah	;bece   A$="MATI"+B$:
	defb 0bdh,0efh,028h,00fh,00dh,02ch,016h,02ch,016h,02ch,016h,029h,03ah	;bedb   COLOR=(13,5,5,5):
	defb 0bdh,0efh,028h,018h,02ch,013h,02ch,017h,02ch,018h,029h,03ah	;bee8   COLOR=(7,2,6,7):
	defb 089h,020h,00eh,034h,008h	;bef4   GOTO 2100
	defb 000h
l4640_fin:

; El monstruo dice su hechizo (con un 8, uno cualquiera)
l4650:	defw l4650_fin,4650		;befa   4650
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0c0h,0c0h,0b6h,0b2h,020h	;befe   '●●●●●●●●●●   テキ タタカイ シ゛ュモン
	defb 0bch,0deh,0adh,0d3h,0ddh	;bf16
	defb 000h
l4650_fin:
l4660:	defw l4660_fin,4660		;bf1c   4660
	defb 08bh,020h,041h,028h,018h,029h,0efh,019h,020h,0dah	;bf20   IF A(7)=8 THEN
	defb 020h,041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,018h,0f1h,012h,029h,020h	;bf2a    A=INT(RND(1)*7+1) 
	defb 03ah,0a1h,020h,041h,0efh,041h,028h,018h,029h	;bf3b   ELSE A=A(7)
	defb 000h
l4660_fin:
l4670:	defw l4670_fin,4670		;bf45   4670
	defb 08ch,020h,00eh,0a6h,013h,03ah	;bf49   RESTORE 5030:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,041h,03ah	;bf4f   FOR I=1 TO A:
	defb 087h,020h,041h,024h,03ah	;bf59   READ A$:
	defb 083h	;bf5e   NEXT
	defb 000h
l4670_fin:
l4680:	defw l4680_fin,4680		;bf60   4680
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;bf64   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,022h,0f1h,041h,024h,0f1h,022h,086h,020h,0e4h,0e5h,094h,0e0h,021h,022h	;bf6d   PRINT#1,M$+"は "+A$+"を となえた!"
	defb 000h
l4680_fin:
;     (particula: el sujeto)
;     es el hechizo que lanza!
l4690:	defw l4690_fin,4690		;bf86   4690
	defb 08dh,020h,00eh,074h,013h	;bf8a   GOSUB 4980
	defb 000h
l4690_fin:

; Sellado no sale; y si no, falla una vez de cada tres
l4700:	defw l4700_fin,4700		;bf90   4700
	defb 08bh,020h,053h,045h,0efh,012h,020h,0dah	;bf94   IF SE=1 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;bf9c    PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,0ech,093h,09ch,0deh,09ah,0f2h,0f7h,0fah	;bfa6   PRINT#1,"しかし し゛ゅもんは ふうし゛こめられている!":
	defb 0e3h,092h,0f9h,021h,022h,03ah	;bfbe
	defb 089h,020h,00eh,058h,011h	;bfc4   GOTO 4440
	defb 000h
l4700_fin:
;     Pero sus hechizos estan sellados!

; Los hechizos de Nesty Ruba salen siempre; los de los demas fallan uno de cada tres
l4710:	defw l4710_fin,4710		;bfca   4710
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0f0h,0eeh,016h,020h,0dah	;bfce   IF PEEK(&HDA00)<>5 THEN
	defb 020h,042h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;bfdc    B=INT(RND(1)*3+1):
	defb 08bh,020h,042h,0efh,013h,020h,0dah	;bfed   IF B=2 THEN
	defb 020h,00eh,07ah,012h	;bff4    4730
	defb 000h
l4710_fin:

; Al efecto de cada uno; el octavo no tiene nombre ni lo usa nadie
l4720:	defw l4720_fin,4720		;bff9   4720
	defb 095h,020h,041h,020h,089h,020h,00eh,084h,012h,02ch,00eh,08eh,012h,02ch,00eh,098h,012h,02ch,00eh,0a2h,012h,02ch,00eh,0ach	;bffd   ON A GOTO 4740,4750,4760,4770,4780,4820,4830,4860,4870
	defb 012h,02ch,00eh,0d4h,012h,02ch,00eh,0deh,012h,02ch,00eh,0fch,012h,02ch,00eh,006h,013h	;c015
	defb 000h
l4720_fin:

; Sellado no sale; y si no, falla una vez de cada tres
l4730:	defw l4730_fin,4730		;c027   4730
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;c02b   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,097h,096h,0e5h,096h,08fh,0e0h,021h,022h	;c034   PRINT#1,"しかし し゛ゅもんは きかなかった!":
	defb 03ah	;c04c
	defb 089h,020h,00eh,058h,011h	;c04d   GOTO 4440
	defb 000h
l4730_fin:
;     Pero el hechizo no ha hecho efecto!

; Gerom: de 6 a 13 de danio
l4740:	defw l4740_fin,4740		;c053   4740
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,019h,0f1h,017h,029h,03ah	;c057   D=INT(RND(1)*8+6):
	defb 089h,020h,00eh,076h,011h	;c067   GOTO 4470
	defb 000h
l4740_fin:

; Paramuria: el heroe se duerme
l4750:	defw l4750_fin,4750		;c06d   4750
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;c071   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,020h,09ch,0efh,08fh,0e0h,021h,022h,03ah	;c07a   PRINT#1,NA$+"は ねむって しまった!":
	defb 057h,053h,0efh,012h,03ah	;c091   WS=1:
	defb 089h,020h,00eh,058h,011h	;c096   GOTO 4440
	defb 000h
l4750_fin:
;     se ha quedado dormido!

; Sarusuto: el heroe no puede usar hechizos en esta pelea
l4760:	defw l4760_fin,4760		;c09c   4760
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;c0a0   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,0ech,093h,09ch,0deh,09ah,0f2h	;c0a9   PRINT#1,NA$+"の し゛ゅもんを ふうし゛こめた!":
	defb 0e0h,021h,022h,03ah	;c0c1
	defb 045h,053h,0efh,012h,03ah	;c0c5   ES=1:
	defb 089h,020h,00eh,058h,011h	;c0ca   GOTO 4440
	defb 000h
l4760_fin:
;     se ha quedado sin hechizos!

; Geroriam: aqui de 31 a 75 de danio
l4770:	defw l4770_fin,4770		;c0d0   4770
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,02dh,0f1h,00fh,01fh,029h,03ah	;c0d4   D=INT(RND(1)*45+31):
	defb 089h,020h,00eh,076h,011h	;c0e6   GOTO 4470
	defb 000h
l4770_fin:

; Takiomiria: su ataque por 1,5, solo una vez
l4780:	defw l4780_fin,4780		;c0ec   4780
	defb 08bh,020h,054h,04bh,0efh,012h,020h,0dah	;c0f0   IF TK=1 THEN
	defb 020h,00eh,07ah,012h	;c0f8    4730
	defb 000h
l4780_fin:

; "Le ha subido el ataque"
l4790:	defw l4790_fin,4790		;c0fd   4790
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;c101   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0f8h,08eh,098h,096h,0deh,022h	;c10a   PRINT#1,M$+"の こうけ゛きりょくか゛"
	defb 000h
l4790_fin:
;     Su fuerza de ataque
l4800:	defw l4800_fin,4800		;c120   4800
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;c124   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;c12d   PRINT#1,"あか゛った!"
	defb 000h
l4800_fin:
;     subido!

; Takiomiria: su ataque por 1,5, solo una vez
l4810:	defw l4810_fin,4810		;c13a   4810
	defb 041h,028h,013h,029h,0efh,041h,028h,013h,029h,0f3h,01dh,041h,015h,000h,000h,03ah	;c13e   A(2)=A(2)*1.5:
	defb 054h,04bh,0efh,012h,03ah	;c14e   TK=1:
	defb 089h,020h,00eh,058h,011h	;c153   GOTO 4440
	defb 000h
l4810_fin:

; Fire: de 1 a 80 de danio
l4820:	defw l4820_fin,4820		;c159   4820
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;c15d   D=INT(RND(1)*80+1):
	defb 089h,020h,00eh,076h,011h	;c16e   GOTO 4470
	defb 000h
l4820_fin:

; Drain: quita de 1 a 50 monedas
l4830:	defw l4830_fin,4830		;c174   4830
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,032h,0f1h,012h,029h	;c178   A=INT(RND(1)*50+1)
	defb 000h
l4830_fin:
l4840:	defw l4840_fin,4840		;c189   4840
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;c18d   PSET(22,175):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,047h,04ch,096h,0deh,020h	;c196   PRINT#1,MID$(STR$(A),2,2)+"GLか゛ くた゛けちった!"
	defb 098h,0e0h,0deh,099h,0e1h,08fh,0e0h,021h,022h	;c1ae
	defb 000h
l4840_fin:
;     GL desaparecen.
l4850:	defw l4850_fin,4850		;c1b8   4850
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f2h,041h,03ah	;c1bc   HP(9)=HP(9)-A:
	defb 08bh,020h,048h,050h,028h,01ah,029h,0f0h,011h,020h,0dah	;c1ca   IF HP(9)<0 THEN
	defb 020h,048h,050h,028h,01ah,029h,0efh,011h	;c1d5    HP(9)=0
	defb 000h
l4850_fin:
l4860:	defw l4860_fin,4860		;c1de   4860
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;c1e2   PSET(210,101):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h	;c1eb   PRINT#1,USING"&   &";MID$(STR$(HP(9)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;c203
	defb 089h,020h,00eh,058h,011h	;c20a   GOTO 4440
	defb 000h
l4860_fin:

; Evil drive, el de Nesty Ruba: una de cada tres veces se cura
l4870:	defw l4870_fin,4870		;c210   4870
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;c214   A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;c224   IF A=2 THEN
	defb 020h,00eh,02eh,013h	;c22b    4910
	defb 000h
l4870_fin:

; La mitad del resto...
l4880:	defw l4880_fin,4880		;c230   4880
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,013h,029h,03ah	;c234   A=INT(RND(1)*2):
	defb 08bh,020h,041h,020h,0dah	;c242   IF A THEN
	defb 020h,00eh,024h,013h	;c247    4900
	defb 000h
l4880_fin:

; ...le quita al heroe el refuerzo de Takiomiria
l4890:	defw l4890_fin,4890		;c24c   4890
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;c250   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0c0h,0b7h,0b5h,0d0h,0d8h,0b1h,0e9h,020h,09ah,093h,096h,096h,0deh,020h,0e5h,098h,0e5h,08fh,0e0h	;c259   PRINT#1,"タキオミリアの こうかか゛ なくなった!":
	defb 021h,022h,03ah	;c271
	defb 053h,054h,0efh,048h,050h,028h,016h,029h,03ah	;c274   ST=HP(5):
	defb 089h,020h,00eh,058h,011h	;c27d   GOTO 4440
	defb 000h
l4890_fin:
;     Se ha perdido el efecto de Takiomiria!

; ...y la otra mitad hace de 48 a 72 de danio
l4900:	defw l4900_fin,4900		;c283   4900
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,019h,0f1h,00fh,030h,029h,03ah	;c287   D=INT(RND(1)*25+48):
	defb 089h,020h,00eh,076h,011h	;c299   GOTO 4470
	defb 000h
l4900_fin:

; Se cura de 40 a 64 HP, y puede pasar de sus 800 del principio
l4910:	defw l4910_fin,4910		;c29f   4910
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,019h,0f1h,00fh,028h,029h	;c2a3   D=INT(RND(1)*25+40)
	defb 000h
l4910_fin:
l4920:	defw l4920_fin,4920		;c2b5   4920
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;c2b9   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h,022h	;c2c2   PRINT#1,M$+"の きす゛か゛ かいふくした!":
	defb 03ah	;c2da
	defb 041h,028h,012h,029h,0efh,041h,028h,012h,029h,0f1h,044h,03ah	;c2db   A(1)=A(1)+D:
	defb 089h,020h,00eh,058h,011h	;c2e7   GOTO 4440
	defb 000h
l4920_fin:
;     ha curado sus heridas.

; Al mapa
l4930:	defw l4930_fin,4930		;c2ed   4930
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0d8h,0c0h,0b0h,0ddh,020h,0d2h,0b2h,0ddh	;c2f1   '●●●●●●●●●●   リターン メイン
	defb 000h
l4930_fin:
l4940:	defw l4940_fin,4940		;c30a   4940
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;c30e   FOR I=1 TO 50:
	defb 083h	;c319   NEXT
	defb 000h
l4940_fin:
l4950:	defw l4950_fin,4950		;c31b   4950
	defb 089h,020h,00eh,078h,000h	;c31f   GOTO 120
	defb 000h
l4950_fin:

; Un respiro entre movimientos del cursor
l4960:	defw l4960_fin,4960		;c325   4960   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,04fh,055h,04eh,044h	;c329   '●●●●●●●●●   SOUND
	defb 000h
l4960_fin:
l4970:	defw l4970_fin,4970		;c33e   4970
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;c342   FOR I=1 TO 15:
	defb 083h,03ah	;c34d   NEXT:
	defb 08eh	;c34f   RETURN
	defb 000h
l4970_fin:

; El destello de los hechizos: el fondo entre blanco y rojo
l4980:	defw l4980_fin,4980		;c351   4980
	defb 05fh,053h,04fh,055h,054h,028h,00fh,011h,029h	;c355   _SOUT(17)
	defb 000h
l4980_fin:
l4990:	defw l4990_fin,4990		;c35f   4990
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,014h	;c363   FOR I=1 TO 20
	defb 000h
l4990_fin:
l5000:	defw l5000_fin,5000		;c36e   5000
	defb 0bdh,0efh,028h,011h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;c372   COLOR=(0,7,7,7):
	defb 0bdh,0efh,028h,011h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;c37e   COLOR=(0,7,0,0):
	defb 083h,020h,049h,03ah	;c38a   NEXT I:
	defb 0bdh,0efh,028h,011h,02ch,011h,02ch,011h,02ch,011h,029h	;c38e   COLOR=(0,0,0,0)
	defb 000h
l5000_fin:
l5010:	defw l5010_fin,5010		;c39a   5010
	defb 08eh	;c39e   RETURN
	defb 000h
l5010_fin:

; Los datos
l5020:	defw l5020_fin,5020		;c3a0   5020   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,044h,041h,054h,041h,020h,050h,04fh,04fh,04ch	;c3a4   '●●●●●●●●●   DATA POOL
	defb 000h
l5020_fin:

; Los hechizos de los monstruos; el noveno es el de Nesty Ruba
l5030:	defw l5030_fin,5030		;c3bd   5030
	defb 084h,020h,0b9h,0deh,0dbh,0d1h,02ch,0cah,0dfh,0d7h,0d1h,0d8h,0b1h,02ch,0bbh,0d9h,0bdh,0c4h,02ch,0b9h,0deh,0dbh,0d8h,0b1h	;c3c1   DATA ケ゛ロム,ハ゜ラムリア,サルスト,ケ゛ロリアム,タキオミリア,ファイヤー,ト゛レイン,,イヒ゛ルト゛ライフ゛
	defb 0d1h,02ch,0c0h,0b7h,0b5h,0d0h,0d8h,0b1h,02ch,0cch,0a7h,0b2h,0d4h,0b0h,02ch,0c4h,0deh,0dah,0b2h,0ddh,02ch,02ch,0b2h,0cbh	;c3d9
	defb 0deh,0d9h,0c4h,0deh,0d7h,0b2h,0cch,0deh	;c3f1
	defb 000h
l5030_fin:
;     Gerom
;     Paramuria
;     Sarusuto
;     Geroriam
;     Takiomiria
;     Fire
;     Drain
;     Evil drive

; Asesino, orco gigante y life chimera
l5040:	defw l5040_fin,5040		;c3fa   5040
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,09bh,0e2h,09ch,0deh,0fdh,097h,02ch,031h,037h,035h,02ch,037h,030h,02ch,034h,032h	;c3fe   DATA 0,0,0,さつし゛んき,175,70,42,31,3,60,2,102,71, 48,0,0,オークシ゛ャイアント,186,72,40,28,1,20,7,16,76, 96,0,0,ライフ゛キメラ,226,70,41,30,0,40,8,135,87
	defb 02ch,033h,031h,02ch,033h,02ch,036h,030h,02ch,032h,02ch,031h,030h,032h,02ch,037h,031h,02ch,020h,034h,038h,02ch,030h,02ch	;c416
	defb 030h,02ch,0b5h,0b0h,0b8h,0bch,0deh,0ach,0b2h,0b1h,0ddh,0c4h,02ch,031h,038h,036h,02ch,037h,032h,02ch,034h,030h,02ch,032h	;c42e
	defb 038h,02ch,031h,02ch,032h,030h,02ch,037h,02ch,031h,036h,02ch,037h,036h,02ch,020h,039h,036h,02ch,030h,02ch,030h,02ch,0d7h	;c446
	defb 0b2h,0cch,0deh,0b7h,0d2h,0d7h,02ch,032h,032h,036h,02ch,037h,030h,02ch,034h,031h,02ch,033h,030h,02ch,030h,02ch,034h,030h	;c45e
	defb 02ch,038h,02ch,031h,033h,035h,02ch,038h,037h	;c476
	defb 000h
l5040_fin:
;     Asesino
;     Orco gigante
;     Life chimera

; Dark marm, poltergeist y Nesty Ruba (800 HP)
l5050:	defw l5050_fin,5050		;c480   5050
	defb 084h,020h,031h,034h,034h,02ch,030h,02ch,031h,02ch,0c0h,0deh,0b0h,0b8h,0cfh,0b0h,0d1h,02ch,032h,030h,032h,02ch,037h,032h	;c484   DATA 144,0,1,タ゛ークマーム,202,72,44,29,5,10,0,109,83, 144,26,1,ホ゜ルターカ゛イスト,130,49,46,26,0,100,5,3,92, 0,0,0,ネスティ・ルハ゛,800,88,68,45,0,98,9,0,0
	defb 02ch,034h,034h,02ch,032h,039h,02ch,035h,02ch,031h,030h,02ch,030h,02ch,031h,030h,039h,02ch,038h,033h,02ch,020h,031h,034h	;c49c
	defb 034h,02ch,032h,036h,02ch,031h,02ch,0ceh,0dfh,0d9h,0c0h,0b0h,0b6h,0deh,0b2h,0bdh,0c4h,02ch,031h,033h,030h,02ch,034h,039h	;c4b4
	defb 02ch,034h,036h,02ch,032h,036h,02ch,030h,02ch,031h,030h,030h,02ch,035h,02ch,033h,02ch,039h,032h,02ch,020h,030h,02ch,030h	;c4cc
	defb 02ch,030h,02ch,0c8h,0bdh,0c3h,0a8h,0a5h,0d9h,0cah,0deh,02ch,038h,030h,030h,02ch,038h,038h,02ch,036h,038h,02ch,034h,035h	;c4e4
	defb 02ch,030h,02ch,039h,038h,02ch,039h,02ch,030h,02ch,030h	;c4fc
	defb 000h
l5050_fin:
;     Dark marm
;     Poltergeist
;     Nesty Ruba

; Lo que sube en cada nivel, del 2 al 30: HP, MP, fuerza, rapidez y si se aprende hechizo
l5060:	defw l5060_fin,5060		;c508   5060
	defb 084h,020h,034h,02ch,034h,02ch,032h,02ch,032h,02ch,031h,02ch,020h,035h,02ch,035h,02ch,032h,02ch,031h,02ch,030h,02ch,020h	;c50c   DATA 4,4,2,2,1, 5,5,2,1,0, 4,6,1,2,1, 7,6,3,2,0, 12,4,4,1,1, 6,10,2,2,0, 8,4,3,3,0, 9,2,5,5,1, 3,4,7,1,0, 1,6,3,2,0, 5,4,4,4,0, 13,3,3,6,0, 7,1,2,3,1
	defb 034h,02ch,036h,02ch,031h,02ch,032h,02ch,031h,02ch,020h,037h,02ch,036h,02ch,033h,02ch,032h,02ch,030h,02ch,020h,031h,032h	;c524
	defb 02ch,034h,02ch,034h,02ch,031h,02ch,031h,02ch,020h,036h,02ch,031h,030h,02ch,032h,02ch,032h,02ch,030h,02ch,020h,038h,02ch	;c53c
	defb 034h,02ch,033h,02ch,033h,02ch,030h,02ch,020h,039h,02ch,032h,02ch,035h,02ch,035h,02ch,031h,02ch,020h,033h,02ch,034h,02ch	;c554
	defb 037h,02ch,031h,02ch,030h,02ch,020h,031h,02ch,036h,02ch,033h,02ch,032h,02ch,030h,02ch,020h,035h,02ch,034h,02ch,034h,02ch	;c56c
	defb 034h,02ch,030h,02ch,020h,031h,033h,02ch,033h,02ch,033h,02ch,036h,02ch,030h,02ch,020h,037h,02ch,031h,02ch,032h,02ch,033h	;c584
	defb 02ch,031h	;c59c
	defb 000h
l5060_fin:
l5070:	defw l5070_fin,5070		;c59f   5070
	defb 084h,020h,035h,02ch,035h,02ch,034h,02ch,037h,02ch,030h,02ch,020h,039h,02ch,037h,02ch,031h,02ch,031h,02ch,030h,02ch,020h	;c5a3   DATA 5,5,4,7,0, 9,7,1,1,0, 10,9,5,2,1, 20,5,7,1,0, 30,5,8,1,0, 1,13,2,4,0, 6,5,4,2,1, 10,1,1,3,0, 10,6,1,1,0, 20,9,1,3,0, 19,9,1,3,1, 3,5,1,1,0
	defb 031h,030h,02ch,039h,02ch,035h,02ch,032h,02ch,031h,02ch,020h,032h,030h,02ch,035h,02ch,037h,02ch,031h,02ch,030h,02ch,020h	;c5bb
	defb 033h,030h,02ch,035h,02ch,038h,02ch,031h,02ch,030h,02ch,020h,031h,02ch,031h,033h,02ch,032h,02ch,034h,02ch,030h,02ch,020h	;c5d3
	defb 036h,02ch,035h,02ch,034h,02ch,032h,02ch,031h,02ch,020h,031h,030h,02ch,031h,02ch,031h,02ch,033h,02ch,030h,02ch,020h,031h	;c5eb
	defb 030h,02ch,036h,02ch,031h,02ch,031h,02ch,030h,02ch,020h,032h,030h,02ch,039h,02ch,031h,02ch,033h,02ch,030h,02ch,020h,031h	;c603
	defb 039h,02ch,039h,02ch,031h,02ch,033h,02ch,031h,02ch,020h,033h,02ch,035h,02ch,031h,02ch,031h,02ch,030h	;c61b
	defb 000h
l5070_fin:
l5080:	defw l5080_fin,5080		;c630   5080
	defb 084h,020h,033h,02ch,036h,02ch,031h,02ch,031h,02ch,030h,02ch,020h,033h,02ch,037h,02ch,031h,02ch,031h,02ch,030h,02ch,020h	;c634   DATA 3,6,1,1,0, 3,7,1,1,0, 3,8,1,1,0, 3,9,1,1,0
	defb 033h,02ch,038h,02ch,031h,02ch,031h,02ch,030h,02ch,020h,033h,02ch,039h,02ch,031h,02ch,031h,02ch,030h	;c64c
	defb 000h
l5080_fin:

; No hay mas lineas
	defw 00000h		;c661

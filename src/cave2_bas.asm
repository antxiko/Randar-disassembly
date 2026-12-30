; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - CAVE2.BAS: la cueva del desierto, 431 lineas
; Es el fichero CAVE2.BAS. El mismo programa, solo en texto: src/cave2.bas. Generado por tools/programa.py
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
;   IV()  la bolsa, diez huecos: 1 hierba, 2 pergamino, 3 perfume, 4 vino, 5 orbe, 6 emblema, 7 espejo
;   J     cuentas; el hueco de la bolsa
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


; La cueva del desierto (tres plantas): Jason y el emblema real
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0c2h,020h,032h	;8005   '●●●●     ト゛ウクツ 2
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8019   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h	;801d   '●●●●
	defb 000h
l20_fin:
l30:	defw l30_fin,30		;8025   30
	defb 03ah,08fh,0e6h,085h,085h,085h,085h	;8029   '●●●●
	defb 000h
l30_fin:
l40:	defw l40_fin,40		;8031   40
	defb 0cdh,0b7h,0efh,013h,03ah	;8035   MAXFILES=2:
	defb 0b0h,022h,047h,052h,050h,03ah,022h,041h,053h,023h,012h,03ah	;803a   OPEN"GRP:"AS#1:
	defb 086h,020h,048h,050h,028h,00fh,00dh,029h,03ah	;8046   DIM HP(13):
	defb 0bdh,020h,00fh,00fh	;804f   COLOR 15
	defb 000h
l40_fin:

; Recoge la partida del disco en memoria
l50:	defw l50_fin,50		;8054   50
	defb 0b0h,022h,04dh,045h,04dh,03ah,052h,050h,047h,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;8058   OPEN"MEM:RPG.DAT" FOR INPUT AS#2
	defb 000h
l50_fin:
l60:	defw l60_fin,60		;8070   60
	defb 085h,023h,013h,02ch,04eh,041h,024h	;8074   INPUT#2,NA$
	defb 000h
l60_fin:
l70:	defw l70_fin,70		;807c   70
	defb 085h,023h,013h,02ch,048h,050h,028h,011h,029h,02ch,048h,050h,028h,012h,029h,02ch,048h,050h,028h,013h,029h,02ch,048h,050h	;8080   INPUT#2,HP(0),HP(1),HP(2),HP(3),HP(4),HP(5),HP(6),HP(7),HP(8),HP(9),HP(10),HP(11),HP(12),HP(13)
	defb 028h,014h,029h,02ch,048h,050h,028h,015h,029h,02ch,048h,050h,028h,016h,029h,02ch,048h,050h,028h,017h,029h,02ch,048h,050h	;8098
	defb 028h,018h,029h,02ch,048h,050h,028h,019h,029h,02ch,048h,050h,028h,01ah,029h,02ch,048h,050h,028h,00fh,00ah,029h,02ch,048h	;80b0
	defb 050h,028h,00fh,00bh,029h,02ch,048h,050h,028h,00fh,00ch,029h,02ch,048h,050h,028h,00fh,00dh,029h	;80c8
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;80dc   80
	defb 085h,023h,013h,02ch,049h,056h,028h,011h,029h,02ch,049h,056h,028h,012h,029h,02ch,049h,056h,028h,013h,029h,02ch,049h,056h	;80e0   INPUT#2,IV(0),IV(1),IV(2),IV(3),IV(4),IV(5),IV(6),IV(7),IV(8),IV(9)
	defb 028h,014h,029h,02ch,049h,056h,028h,015h,029h,02ch,049h,056h,028h,016h,029h,02ch,049h,056h,028h,017h,029h,02ch,049h,056h	;80f8
	defb 028h,018h,029h,02ch,049h,056h,028h,019h,029h,02ch,049h,056h,028h,01ah,029h	;8110
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;8120   90
	defb 085h,023h,013h,02ch,058h,059h,02ch,047h,058h	;8124   INPUT#2,XY,GX
	defb 000h
l90_fin:

; Cierra el fichero
l100:	defw l100_fin,100		;812e   100
	defb 0b4h,023h,013h	;8132   CLOSE#2
	defb 000h
l100_fin:

; Si se vuelve de una pelea, la cueva ya estaba cargada
l110:	defw l110_fin,110		;8136   110
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0f0h,0eeh,013h,020h,0dah	;813a   IF PEEK(&HDA00)<>2 THEN
	defb 020h,089h,020h,00eh,082h,000h	;8148    GOTO 130
	defb 000h
l110_fin:

; Al volver de una pelea, la ventana estaba guardada en la pagina 1
l120:	defw l120_fin,120		;814f   120
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,01ah,02ch,00fh	;8153   COPY(0,0)-(111,111),1 TO (26,26),0:
	defb 01ah,029h,02ch,011h,03ah	;816b
	defb 042h,054h,0efh,011h,03ah	;8170   BT=0:
	defb 089h,020h,00eh,0f0h,000h	;8175   GOTO 240
	defb 000h
l120_fin:

; La entrada
l130:	defw l130_fin,130		;817b   130
	defb 058h,059h,0efh,00ch,04eh,0d0h	;817f   XY=&HD04E
	defb 000h
l130_fin:

; Ventana vacia
l140:	defw l140_fin,140		;8186   140
	defb 0afh,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,02ch,042h,046h,03ah	;818a   LINE(26,26)-(137,137),0,BF:
	defb 042h,054h,0efh,011h	;81a0   BT=0
	defb 000h
l140_fin:

; Prepara el marco de la bolsa y ensenia la ventana
l145:	defw l145_fin,145		;81a5   145
	defb 08dh,020h,00eh,0ach,008h	;81a9   GOSUB 2220
	defb 000h
l145_fin:

; Con ESC apretado al entrar, se aparece en la segunda planta al lado del cofre del orbe
l150:	defw l150_fin,150		;81af   150
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,01bh,029h,020h,0dah	;81b3   IF INKEY$=CHR$(27) THEN
	defb 020h,058h,059h,0efh,00ch,0c4h,0d0h	;81bf    XY=&HD0C4
	defb 000h
l150_fin:

; Los monstruos de esta cueva a la pagina 3
l160:	defw l160_fin,160		;81c7   160
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;81cb   SETPAGE,3:
	defb 0cfh,022h,04dh,04fh,04eh,053h,054h,045h,052h,033h,02eh,044h,041h,054h,022h,02ch,053h,03ah	;81d3   BLOAD"MONSTER3.DAT",S:
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;81e5   SETPAGE,0
	defb 000h
l160_fin:

; Pinta las 7 x 7 casillas de alrededor
l170:	defw l170_fin,170		;81ed   170
	defb 058h,0efh,00fh,01ah,03ah	;81f1   X=26:
	defb 059h,0efh,00fh,030h,03ah	;81f6   Y=48:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,04eh	;81fb   MP=XY-78
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;8204   180
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,018h,03ah	;8208   FOR J=1 TO 7:
	defb 082h,020h,049h,0efh,04dh,050h,020h,0d9h,020h,04dh,050h,0f1h,017h,03ah	;8212   FOR I=MP TO MP+6:
	defb 041h,0efh,0ffh,097h,028h,049h,029h	;8220   A=PEEK(I)
	defb 000h
l180_fin:

; Pinta las casillas
l190:	defw l190_fin,190		;8228   190
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,01fh,029h	;822c   COPY (A*16,16)-(A*16+15,31),2 TO (X,Y),2:
	defb 02ch,013h,020h,0d9h,020h,028h,058h,02ch,059h,029h,02ch,013h,03ah	;8244
	defb 058h,0efh,058h,0f1h,00fh,010h	;8251   X=X+16
	defb 000h
l190_fin:
l200:	defw l200_fin,200		;8258   200
	defb 083h,03ah	;825c   NEXT:
	defb 04dh,050h,0efh,04dh,050h,0f1h,00fh,019h,03ah	;825e   MP=MP+25:
	defb 058h,0efh,00fh,01ah,03ah	;8267   X=26:
	defb 059h,0efh,059h,0f1h,00fh,010h,03ah	;826c   Y=Y+16:
	defb 083h	;8273   NEXT
	defb 000h
l200_fin:

; Prepara el marco de la bolsa y ensenia la ventana
l220:	defw l220_fin,220		;8275   220
	defb 0d6h,028h,00fh,01ah,02ch,00fh,030h,029h,0f2h,028h,00fh,089h,02ch,00fh,09fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,01ah	;8279   COPY(26,48)-(137,159),2 TO (26,26),0:
	defb 02ch,00fh,01ah,029h,02ch,011h,03ah	;8291
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;8298   A=RND(-TIME)
	defb 000h
l220_fin:

; Si se acaba de llegar, su musica: la 4 en las cuevas y la 5 en el castillo
l230:	defw l230_fin,230		;82a1   230
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0f0h,0eeh,013h,020h,0dah	;82a5   IF PEEK(&HDA00)<>2 THEN
	defb 020h,05fh,053h,04fh,055h,054h,028h,015h,029h,03ah	;82b3    _SOUT(4):
	defb 098h,020h,00ch,000h,0dah,02ch,013h	;82bd   POKE &HDA00,2
	defb 000h
l230_fin:

; El heroe: dos sprites, y otro con la espada si se lleva alguna
l240:	defw l240_fin,240		;82c5   240
	defb 0b3h,0c7h,020h,014h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;82c9   PUTSPRITE 3,(74,72):
	defb 0b3h,0c7h,020h,015h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;82d6   PUTSPRITE 4,(74,72)
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;82e3   250
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0eeh,011h,020h,0dah	;82e7   IF HP(11)>0 THEN
	defb 020h,0b3h,0c7h,020h,013h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;82f3    PUTSPRITE 2,(74,72):
	defb 089h,020h,00eh,018h,001h,020h	;8301   GOTO 280 
	defb 03ah,0a1h,020h,00eh,018h,001h	;8307   ELSE 280
	defb 000h
l250_fin:

; Con un numero de casilla de 7 en adelante se esta en una entrada
l260:	defw l260_fin,260		;830e   260
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,043h,052h,04fh,04fh,04ch	;8312   '●●●●●●●●●●●   SCROOL
	defb 000h
l260_fin:

; De 5 en adelante es una puerta
l270:	defw l270_fin,270		;832a   270
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0eeh,015h,020h,0dah	;832e   IF PEEK(XY)>4 THEN
	defb 020h,00eh,0e0h,001h	;833a    480
	defb 000h
l270_fin:

; Espera un movimiento, o el boton para el menu
l280:	defw l280_fin,280		;833f   280
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;8343   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;8353   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;835a    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,03ah,002h,020h	;836c    570 
	defb 03ah,0a1h,020h,00eh,018h,001h	;8371   ELSE 280
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;8378   290
	defb 095h,020h,053h,020h,089h,020h,00eh,02ch,001h,02ch,00eh,018h,001h,02ch,00eh,054h,001h,02ch,00eh,018h,001h,02ch,00eh,07ch	;837c   ON S GOTO 300,280,340,280,380,280,420,280
	defb 001h,02ch,00eh,018h,001h,02ch,00eh,0a4h,001h,02ch,00eh,018h,001h	;8394
	defb 000h
l290_fin:

; Arriba: mira la casilla, corre la ventana un renglon en la pagina 2, pinta la fila nueva y la ensenia
l300:	defw l300_fin,300		;83a2   300
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,055h,050h	;83a6   '♦♦♦♦♦♦♦♦♦♦♦   UP
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;83ba   310
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,00fh,019h,029h,03ah	;83be   A=PEEK(XY-25):
	defb 08dh,020h,00eh,0d6h,001h,03ah	;83ca   GOSUB 470:
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,079h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;83d0   COPY (26,26)-(137,121),0 TO (26,72),2
	defb 01ah,02ch,00fh,048h,029h,02ch,013h	;83e8
	defb 000h
l310_fin:

; La fila nueva por arriba
l320:	defw l320_fin,320		;83f0   320
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,067h,03ah	;83f4   MP=XY-103:
	defb 058h,0efh,00fh,01ah,03ah	;83fd   X=26:
	defb 082h,020h,049h,0efh,04dh,050h,020h,0d9h,020h,04dh,050h,0f1h,017h,03ah	;8402   FOR I=MP TO MP+6:
	defb 041h,0efh,0ffh,097h,028h,049h,029h,03ah	;8410   A=PEEK(I):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,01fh,029h	;8418   COPY (A*16,16)-(A*16+15,31),2 TO (X,56),2:
	defb 02ch,013h,020h,0d9h,020h,028h,058h,02ch,00fh,038h,029h,02ch,013h,03ah	;8430
	defb 058h,0efh,058h,0f1h,00fh,010h,03ah	;843e   X=X+16:
	defb 083h,03ah	;8445   NEXT:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,019h	;8447   XY=XY-25
	defb 000h
l320_fin:

; Arriba: mira la casilla, corre la ventana un renglon en la pagina 2, pinta la fila nueva y la ensenia
l330:	defw l330_fin,330		;8450   330
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;8454   COPY (26,56)-(137,167),2 TO (26,26),0:
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h,03ah	;846c
	defb 089h,020h,00eh,026h,002h	;8474   GOTO 550
	defb 000h
l330_fin:

; Derecha: lo mismo con la columna
l340:	defw l340_fin,340		;847a   340
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,052h,049h,047h,048h,054h	;847e   '♦♦♦♦♦♦♦♦♦♦♦   RIGHT
	defb 000h
l340_fin:
l350:	defw l350_fin,350		;8495   350
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,012h,029h,03ah	;8499   A=PEEK(XY+1):
	defb 08dh,020h,00eh,0d6h,001h,03ah	;84a4   GOSUB 470:
	defb 0d6h,020h,028h,00fh,02ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;84aa   COPY (42,26)-(137,137),0 TO (26,56),2
	defb 01ah,02ch,00fh,038h,029h,02ch,013h	;84c2
	defb 000h
l350_fin:

; La columna nueva por la derecha
l360:	defw l360_fin,360		;84ca   360
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,047h,03ah	;84ce   MP=XY-71:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,017h,03ah	;84d7   FOR I=0 TO 6:
	defb 041h,0efh,0ffh,097h,028h,04dh,050h,029h,03ah	;84e1   A=PEEK(MP):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,01fh,029h	;84ea   COPY (A*16,16)-(A*16+15,31),2 TO (122,I*16+56),2:
	defb 02ch,013h,020h,0d9h,020h,028h,00fh,07ah,02ch,049h,0f3h,00fh,010h,0f1h,00fh,038h,029h,02ch,013h,03ah	;8502
	defb 04dh,050h,0efh,04dh,050h,0f1h,00fh,019h,03ah	;8516   MP=MP+25:
	defb 083h,03ah	;851f   NEXT:
	defb 058h,059h,0efh,058h,059h,0f1h,012h	;8521   XY=XY+1
	defb 000h
l360_fin:

; Derecha: lo mismo con la columna
l370:	defw l370_fin,370		;8529   370
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;852d   COPY (26,56)-(137,167),2 TO (26,26),0:
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h,03ah	;8545
	defb 089h,020h,00eh,026h,002h	;854d   GOTO 550
	defb 000h
l370_fin:

; Abajo
l380:	defw l380_fin,380		;8553   380
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,044h,04fh,057h,04eh	;8557   '♦♦♦♦♦♦♦♦♦♦♦   DOWN
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;856d   390
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,00fh,019h,029h,03ah	;8571   A=PEEK(XY+25):
	defb 08dh,020h,00eh,0d6h,001h,03ah	;857d   GOSUB 470:
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,02ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;8583   COPY (26,42)-(137,137),0 TO (26,56),2
	defb 01ah,02ch,00fh,038h,029h,02ch,013h	;859b
	defb 000h
l390_fin:

; La fila nueva por abajo
l400:	defw l400_fin,400		;85a3   400
	defb 04dh,050h,0efh,058h,059h,0f1h,00fh,061h,03ah	;85a7   MP=XY+97:
	defb 058h,0efh,00fh,01ah,03ah	;85b0   X=26:
	defb 082h,020h,049h,0efh,04dh,050h,020h,0d9h,020h,04dh,050h,0f1h,017h,03ah	;85b5   FOR I=MP TO MP+6:
	defb 041h,0efh,0ffh,097h,028h,049h,029h,03ah	;85c3   A=PEEK(I):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,01fh,029h	;85cb   COPY (A*16,16)-(A*16+15,31),2 TO (X,152),2:
	defb 02ch,013h,020h,0d9h,020h,028h,058h,02ch,00fh,098h,029h,02ch,013h,03ah	;85e3
	defb 058h,0efh,058h,0f1h,00fh,010h,03ah	;85f1   X=X+16:
	defb 083h,03ah	;85f8   NEXT:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,019h	;85fa   XY=XY+25
	defb 000h
l400_fin:

; Abajo
l410:	defw l410_fin,410		;8603   410
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;8607   COPY (26,56)-(137,167),2 TO (26,26),0:
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h,03ah	;861f
	defb 089h,020h,00eh,026h,002h	;8627   GOTO 550
	defb 000h
l410_fin:

; Izquierda
l420:	defw l420_fin,420		;862d   420
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,04ch,045h,046h,054h	;8631   '♦♦♦♦♦♦♦♦♦♦♦   LEFT
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;8647   430
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,012h,029h,03ah	;864b   A=PEEK(XY-1):
	defb 08dh,020h,00eh,0d6h,001h,03ah	;8656   GOSUB 470:
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,079h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;865c   COPY (26,26)-(121,137),0 TO (42,56),2
	defb 02ah,02ch,00fh,038h,029h,02ch,013h	;8674
	defb 000h
l430_fin:

; La columna nueva por la izquierda
l440:	defw l440_fin,440		;867c   440
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,04fh,03ah	;8680   MP=XY-79:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,017h,03ah	;8689   FOR I=0 TO 6:
	defb 041h,0efh,0ffh,097h,028h,04dh,050h,029h,03ah	;8693   A=PEEK(MP):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,01fh,029h	;869c   COPY (A*16,16)-(A*16+15,31),2 TO (26,I*16+56),2:
	defb 02ch,013h,020h,0d9h,020h,028h,00fh,01ah,02ch,049h,0f3h,00fh,010h,0f1h,00fh,038h,029h,02ch,013h,03ah	;86b4
	defb 04dh,050h,0efh,04dh,050h,0f1h,00fh,019h,03ah	;86c8   MP=MP+25:
	defb 083h,03ah	;86d1   NEXT:
	defb 058h,059h,0efh,058h,059h,0f2h,012h	;86d3   XY=XY-1
	defb 000h
l440_fin:

; Izquierda
l450:	defw l450_fin,450		;86db   450
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;86df   COPY (26,56)-(137,167),2 TO (26,26),0:
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h,03ah	;86f7
	defb 089h,020h,00eh,026h,002h	;86ff   GOTO 550
	defb 000h
l450_fin:

; Por las paredes no se pasa
l460:	defw l460_fin,460		;8705   460   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0b2h,0c4h,0deh,0b3h,020h,0cah,0ddh	;8709   '●●●●●●●●●●●   イト゛ウ ハンテイ
	defb 0c3h,0b2h	;8721
	defb 000h
l460_fin:
l470:	defw l470_fin,470		;8724   470
	defb 08bh,020h,041h,0efh,013h,020h,0f7h,020h,041h,0efh,014h,020h,0dah	;8728   IF A=2 OR A=3 THEN
	defb 020h,08eh,020h,00eh,018h,001h,020h	;8735    RETURN 280 
	defb 03ah,0a1h,020h,08eh	;873c   ELSE RETURN
	defb 000h
l470_fin:

; El arco negro baja a la planta siguiente y el verde sube
l480:	defw l480_fin,480		;8741   480
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,017h,020h,0dah	;8745   IF PEEK(XY)=6 THEN
	defb 020h,058h,059h,0efh,058h,059h,0f1h,01ch,071h,002h,03ah	;8751    XY=XY+625:
	defb 089h,020h,00eh,0feh,001h	;875c   GOTO 510
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;8762   490
	defb 08bh,020h,058h,059h,0f0h,0eeh,00ch,04eh,0d0h,020h,0dah	;8766   IF XY<>&HD04E THEN
	defb 020h,058h,059h,0efh,058h,059h,0f2h,01ch,071h,002h,03ah	;8771    XY=XY-625:
	defb 089h,020h,00eh,0feh,001h	;877c   GOTO 510
	defb 000h
l490_fin:

; El arco negro (6) baja a la planta siguiente, que esta 625 bytes mas adelante; el verde (5) sube, y el de la entrada saca al campo
l500:	defw l500_fin,500		;8782   500
	defb 041h,024h,0efh,022h,04ch,041h,04eh,044h,022h,03ah	;8786   A$="LAND":
	defb 058h,059h,0efh,00ch,086h,0d1h,03ah	;8790   XY=&HD186:
	defb 089h,020h,00eh,080h,007h	;8797   GOTO 1920
	defb 000h
l500_fin:

; La ventana se cierra y se pinta la otra planta
l510:	defw l510_fin,510		;879d   510
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;87a1   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;87ab   PUTSPRITE I,(0,215):
	defb 083h	;87b7   NEXT
	defb 000h
l510_fin:
l520:	defw l520_fin,520		;87b9   520
	defb 041h,0efh,00fh,01ah,03ah	;87bd   A=26:
	defb 042h,0efh,00fh,089h	;87c2   B=137
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;87c7   530
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,038h,03ah	;87cb   FOR I=1 TO 56:
	defb 0afh,028h,00fh,01ah,02ch,041h,029h,0f2h,028h,00fh,089h,02ch,041h,029h,02ch,011h	;87d6   LINE(26,A)-(137,A),0
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;87e7   540
	defb 0afh,028h,00fh,01ah,02ch,042h,029h,0f2h,028h,00fh,089h,02ch,042h,029h,02ch,011h,03ah	;87eb   LINE(26,B)-(137,B),0:
	defb 041h,0efh,041h,0f1h,013h,03ah	;87fc   A=A+2:
	defb 042h,0efh,042h,0f2h,013h,03ah	;8802   B=B-2:
	defb 083h,03ah	;8808   NEXT:
	defb 089h,020h,00eh,0aah,000h	;880a   GOTO 170
	defb 000h
l540_fin:

; Una pelea de cada diez pasos
l550:	defw l550_fin,550		;8810   550
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;8814   A=INT(RND(1)*10+1):
	defb 08bh,020h,041h,0efh,016h,020h,0dah	;8825   IF A=5 THEN
	defb 020h,051h,0efh,011h,03ah	;882c    Q=0:
	defb 089h,020h,00eh,030h,002h,020h	;8831   GOTO 560 
	defb 03ah,0a1h,020h,00eh,004h,001h	;8837   ELSE 260
	defb 000h
l550_fin:

; Guarda la ventana y a pelear
l560:	defw l560_fin,560		;883e   560
	defb 0d6h,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,011h,02ch	;8842   COPY(26,26)-(137,137),0 TO (0,0),1:
	defb 011h,029h,02ch,012h,03ah	;885a
	defb 089h,020h,00eh,09ch,009h	;885f   GOTO 2460
	defb 000h
l560_fin:

; El menu: hechizo, objeto y mirar
l570:	defw l570_fin,570		;8865   570
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bah,0cfh,0ddh,0c4h,0deh	;8869   '●●●●●●●●●●   コマント゛
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;887f   580
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8883   IF INKEY$<>"" THEN
	defb 020h,00eh,044h,002h	;888c    580
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;8891   590
	defb 0d6h,028h,00fh,05ah,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,032h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;8895   COPY(90,7)-(153,50),0 TO (160,48),2
	defb 00fh,030h,029h,02ch,013h	;88ad
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;88b3   600
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,02bh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,05ah,02ch	;88b7   COPY(128,0)-(191,43),1 TO (90,7),0
	defb 018h,029h,02ch,011h	;88cf
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;88d4   610
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,00fh,013h,029h,02ch,00fh,00ah,03ah	;88d8   PUTSPRITE 0,(96,19),10:
	defb 059h,0efh,00fh,013h,03ah	;88e8   Y=19:
	defb 051h,0efh,012h	;88ed   Q=1
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;88f1   620
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;88f5   FOR I=1 TO 50:
	defb 083h	;8900   NEXT
	defb 000h
l620_fin:

; Elige
l630:	defw l630_fin,630		;8902   630
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;8906   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;8916   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;891d    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,09eh,002h,020h	;8932    670 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8937   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0c6h,002h,020h	;894b    710 
	defb 03ah,0a1h,020h,00eh,076h,002h	;8950   ELSE 630
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;8957   640
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;895b   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;8968    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;896f   Y=Y-9:
	defb 089h,020h,00eh,094h,002h	;8975   GOTO 660
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;897b   650
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,014h,020h,0dah	;897f   IF S=5 AND Q<3 THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;898c    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,020h	;8993   Y=Y+9 
	defb 03ah,0a1h,020h,00eh,076h,002h	;8999   ELSE 630
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;89a0   660
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,02ch,00fh,00ah,03ah	;89a4   PUTSPRITE 0,(96,Y),10:
	defb 08dh,020h,00eh,04ch,009h,03ah	;89b3   GOSUB 2380:
	defb 089h,020h,00eh,076h,002h	;89b9   GOTO 630
	defb 000h
l660_fin:

; Cierra el menu y sigue
l670:	defw l670_fin,670		;89bf   670
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;89c3   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,05bh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;89cf   COPY(160,48)-(223,91),2 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;89e7
	defb 000h
l670_fin:
l680:	defw l680_fin,680		;89ed   680
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;89f1   IF INKEY$<>"" THEN
	defb 020h,00eh,0a8h,002h,020h	;89fa    680 
	defb 03ah,0a1h,020h,00eh,0f0h,000h	;89ff   ELSE 240
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;8a06   690
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;8a0a   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh	;8a22
	defb 00dh,029h,020h,0dah	;8a3a
	defb 020h,00eh,0bch,002h,020h	;8a3e    700 
	defb 03ah,0a1h,020h,00eh,0b2h,002h	;8a43   ELSE 690
	defb 000h
l690_fin:
l700:	defw l700_fin,700		;8a4a   700
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8a4e   PUTSPRITE 0,(0,215):
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;8a5a   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0a8h,002h	;8a70   GOTO 680
	defb 000h
l700_fin:

; A lo que se haya elegido
l710:	defw l710_fin,710		;8a76   710
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8a7a   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,05bh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;8a86   COPY(160,48)-(223,91),2 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;8a9e
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;8aa4   720
	defb 095h,020h,051h,020h,089h,020h,00eh,0e4h,002h,02ch,00eh,0d8h,004h,02ch,00eh,0c2h,006h	;8aa8   ON Q GOTO 740,1240,1730
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;8aba   730
	defb 089h,020h,00eh,09eh,002h	;8abe   GOTO 670
	defb 000h
l730_fin:

; Los hechizos: con nivel 1 no se sabe ninguno
l740:	defw l740_fin,740		;8ac4   740
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh	;8ac8   '●●●●●●●●●●   シ゛ュモン
	defb 000h
l740_fin:

; Con nivel 1 no se sabe ninguno
l750:	defw l750_fin,750		;8ade   750
	defb 08bh,020h,048h,050h,028h,011h,029h,0efh,012h,020h,0dah	;8ae2   IF HP(0)=1 THEN
	defb 020h,00eh,0f8h,002h,020h	;8aed    760 
	defb 03ah,0a1h,020h,00eh,00ch,003h	;8af2   ELSE 780
	defb 000h
l750_fin:

; Los hechizos: con nivel 1 no se sabe ninguno
l760:	defw l760_fin,760		;8af9   760
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8afd   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,0e0h,0deh,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,095h,0eeh	;8b06   PRINT#1,NA$+"は また゛ し゛ゅもんを おほ゛えていません。"
	defb 0deh,094h,0e3h,092h,0efh,09eh,0fdh,0a1h,022h	;8b1e
	defb 000h
l760_fin:
;     aun no ha aprendido ningun hechizo.
l770:	defw l770_fin,770		;8b28   770
	defb 08bh,020h,042h,054h,020h,0dah	;8b2c   IF BT THEN
	defb 020h,00eh,046h,005h,020h	;8b32    1350 
	defb 03ah,0a1h,020h,00eh,0b2h,002h	;8b37   ELSE 690
	defb 000h
l770_fin:

; Abre la lista de los que se saben
l780:	defw l780_fin,780		;8b3e   780
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;8b42   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8b4c   PUTSPRITE I,(0,215):
	defb 083h	;8b58   NEXT
	defb 000h
l780_fin:
l790:	defw l790_fin,790		;8b5a   790
	defb 0d6h,028h,00fh,050h,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,05fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;8b5e   COPY(80,7)-(153,95),0 TO (160,48),2:
	defb 00fh,030h,029h,02ch,013h,03ah	;8b76
	defb 08dh,020h,00eh,03eh,008h	;8b7c   GOSUB 2110
	defb 000h
l790_fin:
l800:	defw l800_fin,800		;8b82   800
	defb 051h,0efh,012h,03ah	;8b86   Q=1:
	defb 059h,0efh,00fh,013h,03ah	;8b8a   Y=19:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah	;8b8f   PUTSPRITE 0,(86,Y),10
	defb 000h
l800_fin:

; Elige hechizo
l810:	defw l810_fin,810		;8b9e   810
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;8ba2   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;8bb2   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8bb9    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,05ch,003h,020h	;8bce    860 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8bd3   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,07ah,003h,020h	;8be7    890 
	defb 03ah,0a1h,020h,00eh,02ah,003h	;8bec   ELSE 810
	defb 000h
l810_fin:
l820:	defw l820_fin,820		;8bf3   820
	defb 095h,020h,053h,020h,089h,020h,00eh,03eh,003h,02ch,00eh,02ah,003h,02ch,00eh,02ah,003h,02ch,00eh,02ah,003h,02ch,00eh,048h	;8bf7   ON S GOTO 830,810,810,810,840,810,810,810
	defb 003h,02ch,00eh,02ah,003h,02ch,00eh,02ah,003h,02ch,00eh,02ah,003h	;8c0f
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;8c1d   830
	defb 08bh,020h,051h,0efh,012h,020h,0dah	;8c21   IF Q=1 THEN
	defb 020h,00eh,02ah,003h,020h	;8c28    810 
	defb 03ah,0a1h,020h,051h,0efh,051h,0f2h,012h,03ah	;8c2d   ELSE Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;8c36   Y=Y-9:
	defb 089h,020h,00eh,052h,003h	;8c3c   GOTO 850
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;8c42   840
	defb 08bh,020h,051h,0efh,057h,020h,0dah	;8c46   IF Q=W THEN
	defb 020h,00eh,02ah,003h,020h	;8c4d    810 
	defb 03ah,0a1h,020h,051h,0efh,051h,0f1h,012h,03ah	;8c52   ELSE Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah	;8c5b   Y=Y+9
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;8c61   850
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah,03ah	;8c65   PUTSPRITE 0,(86,Y),10:
	defb 08dh,020h,00eh,04ch,009h,03ah	;8c74   GOSUB 2380:
	defb 089h,020h,00eh,02ah,003h	;8c7a   GOTO 810
	defb 000h
l850_fin:

; Se deja
l860:	defw l860_fin,860		;8c80   860
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8c84   PUTSPRITE 0,(0,215)
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;8c90   870
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,088h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;8c94   COPY(160,48)-(233,136),2 TO (80,7),0
	defb 02ch,018h,029h,02ch,011h	;8cac
	defb 000h
l870_fin:

; Se deja; en una pelea, vuelve a su menu
l880:	defw l880_fin,880		;8cb2   880
	defb 08bh,020h,042h,054h,020h,0dah	;8cb6   IF BT THEN
	defb 020h,00eh,06eh,00ah,020h	;8cbc    2670 
	defb 03ah,0a1h,020h,00eh,0a8h,002h	;8cc1   ELSE 680
	defb 000h
l880_fin:

; Cierra la lista
l890:	defw l890_fin,890		;8cc8   890
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0bch,0d6h	;8ccc   '●●●●●●●●●●   シ゛ュモン シヨウ
	defb 0b3h	;8ce4
	defb 000h
l890_fin:

; Cierra la lista de hechizos
l900:	defw l900_fin,900		;8ce6   900
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8cea   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,088h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;8cf6   COPY(160,48)-(233,136),2 TO (80,7),0
	defb 02ch,018h,029h,02ch,011h	;8d0e
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;8d14   910
	defb 08bh,020h,042h,054h,020h,0dah	;8d18   IF BT THEN
	defb 020h,00eh,0ach,003h	;8d1e    940
	defb 000h
l910_fin:

; Cierra la lista
l920:	defw l920_fin,920		;8d23   920
	defb 0b3h,0c7h,020h,014h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;8d27   PUTSPRITE 3,(74,72):
	defb 0b3h,0c7h,020h,015h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;8d34   PUTSPRITE 4,(74,72)
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;8d41   930
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0eeh,011h,020h,0dah	;8d45   IF HP(11)>0 THEN
	defb 020h,0b3h,0c7h,020h,013h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;8d51    PUTSPRITE 2,(74,72)
	defb 000h
l930_fin:

; Con el orbe magico en la bolsa todo cuesta la mitad
l940:	defw l940_fin,940		;8d5f   940
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;8d63   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,016h,020h,0dah	;8d6d   IF IV(I)=5 THEN
	defb 020h,042h,0efh,013h,020h	;8d78    B=2 
	defb 03ah,0a1h,020h,042h,0efh,012h,03ah	;8d7d   ELSE B=1:
	defb 083h	;8d84   NEXT
	defb 000h
l940_fin:

; Lo que cuesta, y si no llegan los MP
l950:	defw l950_fin,950		;8d86   950
	defb 08ch,020h,00eh,088h,009h,03ah	;8d8a   RESTORE 2440:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;8d90   FOR I=1 TO Q:
	defb 087h,020h,041h,03ah	;8d9a   READ A:
	defb 083h	;8d9e   NEXT
	defb 000h
l950_fin:

; No llegan los MP
l960:	defw l960_fin,960		;8da0   960
	defb 08bh,020h,048h,050h,028h,013h,029h,0f2h,0ffh,085h,028h,041h,0f4h,042h,029h,0f0h,011h,020h,0dah	;8da4   IF HP(2)-INT(A/B)<0 THEN
	defb 020h,00eh,0cah,003h,020h	;8db7    970 
	defb 03ah,0a1h,020h,00eh,0deh,003h	;8dbc   ELSE 990
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;8dc3   970
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8dc7   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,04dh,050h,096h,0deh,020h,0e0h,0f8h,0e5h,092h,021h,022h	;8dd0   PRINT#1,"MPか゛ たりない!"
	defb 000h
l970_fin:
;     No hay MP bastantes!

; Lo que cuesta, y si no llegan los MP
l980:	defw l980_fin,980		;8de1   980
	defb 08bh,020h,042h,054h,020h,0dah	;8de5   IF BT THEN
	defb 020h,00eh,046h,005h,020h	;8deb    1350 
	defb 03ah,0a1h,020h,00eh,0b2h,002h	;8df0   ELSE 690
	defb 000h
l980_fin:

; Lo cobra
l990:	defw l990_fin,990		;8df7   990
	defb 041h,0efh,0ffh,085h,028h,041h,0f4h,042h,029h	;8dfb   A=INT(A/B)
	defb 000h
l990_fin:

; Cobra los MP
l1000:	defw l1000_fin,1000		;8e05   1000
	defb 048h,050h,028h,013h,029h,0efh,048h,050h,028h,013h,029h,0f2h,041h	;8e09   HP(2)=HP(2)-A
	defb 000h
l1000_fin:
l1010:	defw l1010_fin,1010		;8e17   1010
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,026h,029h,03ah	;8e1b   PSET(210,38):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,013h,029h	;8e24   PRINT#1,USING"&   &";MID$(STR$(HP(2)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;8e3c
	defb 000h
l1010_fin:

; Dice el hechizo y parpadea la pantalla; en una pelea, sigue alli
l1020:	defw l1020_fin,1020		;8e43   1020
	defb 08ch,020h,00eh,074h,009h,03ah	;8e47   RESTORE 2420:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;8e4d   FOR I=1 TO Q:
	defb 087h,020h,041h,024h,03ah	;8e57   READ A$:
	defb 083h	;8e5c   NEXT
	defb 000h
l1020_fin:
l1030:	defw l1030_fin,1030		;8e5e   1030
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8e62   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,022h,0f1h,041h,024h,0f1h,022h,086h,020h,0e4h,0e5h,094h,0e0h,021h	;8e6b   PRINT#1,NA$+"は "+A$+"を となえた!"
	defb 022h	;8e83
	defb 000h
l1030_fin:
;     (particula: el sujeto)
;     es el hechizo que lanza!
l1040:	defw l1040_fin,1040		;8e85   1040
	defb 08dh,020h,00eh,072h,010h,03ah	;8e89   GOSUB 4210:
	defb 08bh,020h,042h,054h,020h,0dah	;8e8f   IF BT THEN
	defb 020h,00eh,0c0h,00dh	;8e95    3520
	defb 000h
l1040_fin:

; Lo que hace cada uno fuera de las peleas
l1050:	defw l1050_fin,1050		;8e9a   1050
	defb 095h,020h,051h,020h,08dh,020h,00eh,04ch,004h,02ch,00eh,02eh,004h,02ch,00eh,02eh,004h,02ch,00eh,02eh,004h,02ch,00eh,07eh	;8e9e   ON Q GOSUB 1100,1070,1070,1070,1150,1220,1070,1070
	defb 004h,02ch,00eh,0c4h,004h,02ch,00eh,02eh,004h,02ch,00eh,02eh,004h	;8eb6
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;8ec4   1060
	defb 089h,020h,00eh,0b2h,002h	;8ec8   GOTO 690
	defb 000h
l1060_fin:

; Los de ataque, nada
l1070:	defw l1070_fin,1070		;8ece   1070
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;8ed2   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,095h,09ah,0f7h,0e5h,096h,08fh,0e0h,021h,022h,03ah	;8edb   PRINT#1,"しかし なにも おこらなかった!":
	defb 089h,020h,00eh,0b2h,002h	;8ef2   GOTO 690
	defb 000h
l1070_fin:
;     Pero no ha pasado nada!

; Bozam: aqui cura de 5 a 10 HP, menos que en el campo
l1080:	defw l1080_fin,1080		;8ef8   1080   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0bah,0b3h	;8efc   '●●●●●●●●●●   シ゛ュモン コウカ
	defb 0b6h	;8f14
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;8f16   1090
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0ceh,0deh,0bbh,0deh,0d1h	;8f1a   '♦♦♦♦♦♦♦♦♦♦   ホ゛サ゛ム
	defb 000h
l1090_fin:
l1100:	defw l1100_fin,1100		;8f30   1100
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,016h,029h,03ah	;8f34   A=INT(RND(1)*6+5):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h	;8f44   HP(1)=HP(1)+A
	defb 000h
l1100_fin:
l1110:	defw l1110_fin,1110		;8f52   1110
	defb 08bh,020h,048h,050h,028h,012h,029h,0eeh,048h,050h,028h,018h,029h,020h,0dah	;8f56   IF HP(1)>HP(7) THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;8f65    HP(1)=HP(7)
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;8f72   1120
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;8f76   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h	;8f7f   PRINT#1,NA$+"の きす゛か゛ かいふくした!"
	defb 022h	;8f97
	defb 000h
l1120_fin:
;     ha curado sus heridas.
l1130:	defw l1130_fin,1130		;8f99   1130
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;8f9d   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;8fa6   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;8fbe
	defb 08eh	;8fc5   RETURN
	defb 000h
l1130_fin:

; Rering: la ventana se cierra por arriba y por abajo...
l1140:	defw l1140_fin,1140		;8fc7   1140   (no se llega nunca)
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0dah,0d8h,0ddh,0b8h,0deh	;8fcb   '♦♦♦♦♦♦♦♦♦♦   レリンク゛
	defb 000h
l1140_fin:
l1150:	defw l1150_fin,1150		;8fe1   1150
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;8fe5   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8fef   PUTSPRITE I,(0,215):
	defb 083h	;8ffb   NEXT
	defb 000h
l1150_fin:
l1160:	defw l1160_fin,1160		;8ffd   1160
	defb 041h,0efh,00fh,01ah,03ah	;9001   A=26:
	defb 042h,0efh,00fh,089h	;9006   B=137
	defb 000h
l1160_fin:
l1170:	defw l1170_fin,1170		;900b   1170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,038h	;900f   FOR I=1 TO 56
	defb 000h
l1170_fin:
l1180:	defw l1180_fin,1180		;901a   1180
	defb 0afh,028h,00fh,01ah,02ch,041h,029h,0f2h,028h,00fh,089h,02ch,041h,029h,02ch,011h,03ah	;901e   LINE(26,A)-(137,A),0:
	defb 0afh,028h,00fh,01ah,02ch,042h,029h,0f2h,028h,00fh,089h,02ch,042h,029h,02ch,011h	;902f   LINE(26,B)-(137,B),0
	defb 000h
l1180_fin:
l1190:	defw l1190_fin,1190		;9040   1190
	defb 041h,0efh,041h,0f1h,013h,03ah	;9044   A=A+2:
	defb 042h,0efh,042h,0f2h,013h,03ah	;904a   B=B-2:
	defb 083h	;9050   NEXT
	defb 000h
l1190_fin:

; Rering lleva a la entrada de la cueva
l1200:	defw l1200_fin,1200		;9052   1200
	defb 058h,059h,0efh,00ch,067h,0d0h,03ah	;9056   XY=&HD067:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;905d   LINE(11,161)-(249,199),0,BF:
	defb 08eh,020h,00eh,0aah,000h	;9073   RETURN 170
	defb 000h
l1200_fin:

; Bozariam: cura de 70 a 85 HP
l1210:	defw l1210_fin,1210		;9079   1210
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0ceh,0deh,0bbh,0deh,0d8h,0b1h,0d1h	;907d   '♦♦♦♦♦♦♦♦♦♦   ホ゛サ゛リアム
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;9095   1220
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,010h,0f1h,00fh,046h,029h,03ah	;9099   A=INT(RND(1)*16+70):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h	;90ab   HP(1)=HP(1)+A
	defb 000h
l1220_fin:

; El resto, como en Bozam
l1230:	defw l1230_fin,1230		;90b9   1230
	defb 089h,020h,00eh,056h,004h	;90bd   GOTO 1110
	defb 000h
l1230_fin:

; Los objetos: si la bolsa esta vacia, lo dice
l1240:	defw l1240_fin,1240		;90c3   1240
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh	;90c7   '●●●●●●●●●●   ト゛ウク゛
	defb 000h
l1240_fin:
l1250:	defw l1250_fin,1250		;90dd   1250
	defb 041h,0efh,011h,03ah	;90e1   A=0:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;90e5   FOR I=0 TO 9:
	defb 041h,0efh,041h,0f1h,049h,056h,028h,049h,029h,03ah	;90ef   A=A+IV(I):
	defb 083h,03ah	;90f9   NEXT:
	defb 08bh,020h,041h,020h,0dah	;90fb   IF A THEN
	defb 020h,00eh,000h,005h	;9100    1280
	defb 000h
l1250_fin:
l1260:	defw l1260_fin,1260		;9105   1260
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9109   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,091h,0e5h,0e0h,0eah,020h,0e4h,0deh,093h,098h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh	;9112   PRINT#1,"あなたは と゛うく゛を もっていません。"
	defb 0a1h,022h	;912a
	defb 000h
l1260_fin:
;     No tienes ningun objeto.
l1270:	defw l1270_fin,1270		;912d   1270
	defb 08bh,020h,042h,054h,020h,0dah	;9131   IF BT THEN
	defb 020h,00eh,046h,005h,020h	;9137    1350 
	defb 03ah,0a1h,020h,00eh,0b2h,002h	;913c   ELSE 690
	defb 000h
l1270_fin:
l1280:	defw l1280_fin,1280		;9143   1280
	defb 08bh,020h,042h,054h,0efh,011h,020h,0dah	;9147   IF BT=0 THEN
	defb 020h,082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;914f    FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;915a   PUTSPRITE I,(0,215):
	defb 083h	;9166   NEXT
	defb 000h
l1280_fin:

; Elige objeto
l1290:	defw l1290_fin,1290		;9168   1290
	defb 0d6h,028h,00fh,050h,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,071h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;916c   COPY(80,7)-(153,113),0 TO (160,48),2:
	defb 00fh,030h,029h,02ch,013h,03ah	;9184
	defb 08dh,020h,00eh,084h,008h	;918a   GOSUB 2180
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;9190   1300
	defb 051h,0efh,012h,03ah	;9194   Q=1:
	defb 059h,0efh,00fh,013h,03ah	;9198   Y=19:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah	;919d   PUTSPRITE 0,(86,Y),10
	defb 000h
l1300_fin:
l1310:	defw l1310_fin,1310		;91ac   1310
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;91b0   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;91c0   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;91c7    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,050h,005h,020h	;91dc    1360 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;91e1   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,005h,020h	;91f5    1390 
	defb 03ah,0a1h,020h,00eh,01eh,005h	;91fa   ELSE 1310
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;9201   1320
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;9205   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;9212    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;9219   Y=Y-9:
	defb 089h,020h,00eh,03ch,005h	;921f   GOTO 1340
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;9225   1330
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,057h,020h,0dah	;9229   IF S=5 AND Q<W THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;9236    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,020h	;923d   Y=Y+9 
	defb 03ah,0a1h,020h,00eh,01eh,005h	;9243   ELSE 1310
	defb 000h
l1330_fin:
l1340:	defw l1340_fin,1340		;924a   1340
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah,03ah	;924e   PUTSPRITE 0,(86,Y),10:
	defb 08dh,020h,00eh,04ch,009h,03ah	;925d   GOSUB 2380:
	defb 089h,020h,00eh,01eh,005h	;9263   GOTO 1310
	defb 000h
l1340_fin:

; Una pausa, y le toca al enemigo
l1350:	defw l1350_fin,1350		;9269   1350
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0fah,03ah	;926d   FOR I=1 TO 250:
	defb 083h,03ah	;9278   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;927a   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,096h,00ah	;9290   GOTO 2710
	defb 000h
l1350_fin:

; Se deja
l1360:	defw l1360_fin,1360		;9296   1360
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;929a   PUTSPRITE 0,(0,215)
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;92a6   1370
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,09ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;92aa   COPY(160,48)-(233,154),2 TO (80,7),0
	defb 02ch,018h,029h,02ch,011h	;92c2
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;92c8   1380
	defb 08bh,020h,042h,054h,020h,0dah	;92cc   IF BT THEN
	defb 020h,00eh,06eh,00ah,020h	;92d2    2670 
	defb 03ah,0a1h,020h,00eh,0a8h,002h	;92d7   ELSE 680
	defb 000h
l1380_fin:

; Cierra la lista
l1390:	defw l1390_fin,1390		;92de   1390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh,020h,0bch,0d6h	;92e2   '●●●●●●●●●●   ト゛ウク゛ シヨウ
	defb 0b3h	;92fa
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;92fc   1400
	defb 041h,0efh,049h,056h,028h,051h,0f2h,012h,029h,03ah	;9300   A=IV(Q-1):
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;930a   PUTSPRITE 0,(0,215)
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;9316   1410
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,09ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;931a   COPY(160,48)-(233,154),2 TO (80,7),0:
	defb 02ch,018h,029h,02ch,011h,03ah	;9332
	defb 08bh,020h,042h,054h,020h,0dah	;9338   IF BT THEN
	defb 020h,00eh,0a0h,005h	;933e    1440
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;9343   1420
	defb 0b3h,0c7h,020h,014h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;9347   PUTSPRITE 3,(74,72):
	defb 0b3h,0c7h,020h,015h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;9354   PUTSPRITE 4,(74,72)
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;9361   1430
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0eeh,011h,020h,0dah	;9365   IF HP(11)>0 THEN
	defb 020h,0b3h,0c7h,020h,013h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;9371    PUTSPRITE 2,(74,72)
	defb 000h
l1430_fin:

; Lo que se gasta (1 a 4) sale de la bolsa: corre los demas y su dibujo
l1440:	defw l1440_fin,1440		;937f   1440
	defb 08bh,020h,041h,0eeh,015h,020h,0dah	;9383   IF A>4 THEN
	defb 020h,00eh,0beh,005h	;938a    1470
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;938f   1450
	defb 082h,020h,049h,0efh,051h,0f2h,012h,020h,0d9h,020h,057h,0f2h,012h,03ah	;9393   FOR I=Q-1 TO W-1:
	defb 049h,056h,028h,049h,029h,0efh,049h,056h,028h,049h,0f1h,012h,029h,03ah	;93a1   IV(I)=IV(I+1):
	defb 083h	;93af   NEXT
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;93b1   1460
	defb 0d6h,028h,00fh,064h,02ch,028h,051h,0f1h,012h,029h,0f3h,01ah,0f1h,00fh,06bh,029h,0f2h,028h,00fh,0adh,02ch,057h,0f3h,01ah	;93b5   COPY(100,(Q+1)*9+107)-(173,W*9+120),3 TO (100,Q*9+107),3
	defb 0f1h,00fh,078h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,064h,02ch,051h,0f3h,01ah,0f1h,00fh,06bh,029h,02ch,014h	;93cd
	defb 000h
l1460_fin:

; Lo que hace cada objeto
l1470:	defw l1470_fin,1470		;93e4   1470
	defb 095h,020h,041h,020h,08dh,020h,00eh,0d2h,005h,02ch,00eh,00eh,006h,02ch,00eh,07ch,006h,02ch,00eh,090h,006h,02ch,00eh,040h	;93e8   ON A GOSUB 1490,1550,1660,1680,1600,1630,1570
	defb 006h,02ch,00eh,05eh,006h,02ch,00eh,022h,006h	;9400
	defb 000h
l1470_fin:
l1480:	defw l1480_fin,1480		;940a   1480
	defb 08bh,020h,042h,054h,020h,0dah	;940e   IF BT THEN
	defb 020h,00eh,0f2h,00dh,020h	;9414    3570 
	defb 03ah,0a1h,020h,00eh,0b2h,002h	;9419   ELSE 690
	defb 000h
l1480_fin:

; Hierba: cura de 9 a 16 HP
l1490:	defw l1490_fin,1490		;9420   1490
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0d4h,0b8h,0bfh,0b3h	;9424   '♦♦♦♦♦♦♦♦♦♦   ヤクソウ
	defb 000h
l1490_fin:
l1500:	defw l1500_fin,1500		;9439   1500
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;943d   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0f4h,098h,09fh,093h,086h,020h,0e2h,096h,08fh,0e0h,021h,022h	;9446   PRINT#1,NA$+"は やくそうを つかった!"
	defb 000h
l1500_fin:
;     usa una hierba!
l1510:	defw l1510_fin,1510		;945e   1510
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,019h,0f1h,01ah,029h,03ah	;9462   A=INT(RND(1)*8+9):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h	;9472   HP(1)=HP(1)+A
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;9480   1520
	defb 08bh,020h,048h,050h,028h,012h,029h,0eeh,048h,050h,028h,018h,029h,020h,0dah	;9484   IF HP(1)>HP(7) THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;9493    HP(1)=HP(7)
	defb 000h
l1520_fin:
l1530:	defw l1530_fin,1530		;94a0   1530
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;94a4   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h	;94ad   PRINT#1,NA$+"の きす゛か゛ かいふくした!"
	defb 022h	;94c5
	defb 000h
l1530_fin:
;     ha curado sus heridas.
l1540:	defw l1540_fin,1540		;94c7   1540
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;94cb   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;94d4   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;94ec
	defb 08eh	;94f3   RETURN
	defb 000h
l1540_fin:

; Pergamino: aqui dentro no hace nada, ni en una pelea
l1550:	defw l1550_fin,1550		;94f5   1550
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0cfh,0b7h,0d3h,0c9h	;94f9   '♦♦♦♦♦♦♦♦♦♦   マキモノ
	defb 000h
l1550_fin:
l1560:	defw l1560_fin,1560		;950e   1560
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9512   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,097h,0f3h,0e9h,086h,020h,0e3h,0fdh,0e6h,020h,0e5h,099h,0deh	;951b   PRINT#1,NA$+"は まきものを てんに なけ゛た!":
	defb 0e0h,021h,022h,03ah	;9533
	defb 089h,020h,00eh,072h,006h	;9537   GOTO 1650
	defb 000h
l1560_fin:
;     lanza el pergamino al cielo!

; Espejo divino: solo se ve la cara de uno
l1570:	defw l1570_fin,1570		;953d   1570
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0b6h,0d0h,0c9h,0b6h,0b6h,0deh,0d0h	;9541   '♦♦♦♦♦♦♦♦♦♦   カミノカカ゛ミ
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;9559   1580
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;955d   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,096h,0f0h,0e9h,096h,096h,0deh,0f0h,086h,020h,0e9h,09fh,0deh,097h	;9566   PRINT#1,NA$+"は かみのかか゛みを のそ゛きこんた゛!"
	defb 09ah,0fdh,0e0h,0deh,021h,022h	;957e
	defb 000h
l1580_fin:
;     se asoma al espejo divino!
l1590:	defw l1590_fin,1590		;9585   1590
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9589   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,096h,095h,096h,0deh,020h,093h,0e2h,08fh,0e3h,092h,0f9h,0a1h,022h	;9592   PRINT#1,NA$+"の かおか゛ うつっている。":
	defb 03ah	;95aa
	defb 08eh	;95ab   RETURN
	defb 000h
l1590_fin:
;     su cara se refleja.

; Orbe magico: usarlo no hace nada, sirve llevarlo
l1600:	defw l1600_fin,1600		;95ad   1600
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0cfh,0ceh,0b3h,0c9h,0c0h,0cfh	;95b1   '♦♦♦♦♦♦♦♦♦♦   マホウノタマ
	defb 000h
l1600_fin:

; Orbe magico: usarlo no hace nada
l1610:	defw l1610_fin,1610		;95c8   1610
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;95cc   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,0eeh,093h,0e9h,0e0h,0efh,086h,020h,0e2h,096h,08fh,0e0h,021h	;95d5   PRINT#1,NA$+"は まほうのたまを つかった!"
	defb 022h	;95ed
	defb 000h
l1610_fin:
;     usa el orbe magico!
l1620:	defw l1620_fin,1620		;95ef   1620
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;95f3   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,095h,09ah,0f7h,0e5h,096h,08fh,0e0h,0a1h,022h,03ah	;95fc   PRINT#1,"しかし なにも おこらなかった。":
	defb 08eh	;9613   RETURN
	defb 000h
l1620_fin:
;     Pero no ha pasado nada.

; Emblema real: no hace nada
l1630:	defw l1630_fin,1630		;9615   1630
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0b5h,0b3h,0b9h,0c9h,0d3h,0ddh,0bch,0aeh	;9619   '♦♦♦♦♦♦♦♦♦♦   オウケノモンショウ
	defb 0b3h	;9631
	defb 000h
l1630_fin:
l1640:	defw l1640_fin,1640		;9633   1640
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9637   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,095h,093h,099h,0e9h,0f3h,0fdh,09ch,08eh,093h,086h,020h,0e3h,0fdh	;9640   PRINT#1,NA$+"は おうけのもんしょうを てんに ささけ゛た!"
	defb 0e6h,020h,09bh,09bh,099h,0deh,0e0h,021h,022h	;9658
	defb 000h
l1640_fin:
;     alza el emblema real al cielo!
l1650:	defw l1650_fin,1650		;9662   1650
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9666   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,095h,09ah,0f7h,0e5h,096h,08fh,0e0h,0a1h,022h,03ah	;966f   PRINT#1,"しかし なにも おこらなかった。":
	defb 08eh	;9686   RETURN
	defb 000h
l1650_fin:
;     Pero no ha pasado nada.

; Perfume: aqui dentro no hace nada
l1660:	defw l1660_fin,1660		;9688   1660
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0bah,0b3h,0bdh,0b2h	;968c   '♦♦♦♦♦♦♦♦♦♦   コウスイ
	defb 000h
l1660_fin:

; Perfume: aqui no hace nada
l1670:	defw l1670_fin,1670		;96a1   1670
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;96a5   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,09ah,093h,09dh,092h,086h,020h,0ech,0f8h,096h,099h,0e0h,021h,022h	;96ae   PRINT#1,NA$+"は こうすいを ふりかけた!":
	defb 03ah	;96c6
	defb 089h,020h,00eh,072h,006h	;96c7   GOTO 1650
	defb 000h
l1670_fin:
;     se echa perfume!

; Vino: llena los MP
l1680:	defw l1680_fin,1680		;96cd   1680
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0dch,0b2h,0ddh	;96d1   '♦♦♦♦♦♦♦♦♦♦   ワイン
	defb 000h
l1680_fin:
l1690:	defw l1690_fin,1690		;96e5   1690
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;96e9   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0dch,0b2h,0ddh,086h,020h,0e9h,0fdh,0e0h,0deh,021h,022h	;96f2   PRINT#1,NA$+"は ワインを のんた゛!"
	defb 000h
l1690_fin:
;     se bebe el vino!
l1700:	defw l1700_fin,1700		;9709   1700
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;970d   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,04dh,050h,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h,022h	;9716   PRINT#1,NA$+"の MPか゛ かいふくした!"
	defb 000h
l1700_fin:
;     ha recuperado los MP!
l1710:	defw l1710_fin,1710		;972f   1710
	defb 048h,050h,028h,013h,029h,0efh,048h,050h,028h,019h,029h,03ah	;9733   HP(2)=HP(8):
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,026h,029h,03ah	;973f   PSET(210,38):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,013h,029h	;9748   PRINT#1,USING"&   &";MID$(STR$(HP(2)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;9760
	defb 000h
l1710_fin:
l1720:	defw l1720_fin,1720		;9767   1720
	defb 08eh	;976b   RETURN
	defb 000h
l1720_fin:

; Mirar al suelo: abre el cofre si se esta encima de uno
l1730:	defw l1730_fin,1730		;976d   1730
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0d7h,0cdh,0deh,0d9h	;9771   '●●●●●●●●●●   シラヘ゛ル
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;9787   1740
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,015h,020h,0dah	;978b   IF PEEK(XY)=4 THEN
	defb 020h,00eh,0eah,006h	;9797    1770
	defb 000h
l1740_fin:

; Donde no hay cofre, nada
l1750:	defw l1750_fin,1750		;979c   1750
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;97a0   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,091h,09ch,0f3h,0e4h,086h,020h,09ch,0f7h,0edh,0deh,0e0h,0a1h,022h	;97a9   PRINT#1,NA$+"は あしもとを しらへ゛た。"
	defb 000h
l1750_fin:
;     mira al suelo.
l1760:	defw l1760_fin,1760		;97c2   1760
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;97c6   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,0f0h,0e2h,096h,0f7h,0e5h,096h,08fh,0e0h,0a1h,022h,03ah	;97cf   PRINT#1,"しかし なにも みつからなかった。":
	defb 089h,020h,00eh,0b2h,002h	;97e7   GOTO 690
	defb 000h
l1760_fin:
;     Pero no encuentra nada.

; Lo abre: el cofre se vuelve suelo mientras no se salga de la cueva
l1770:	defw l1770_fin,1770		;97ed   1770
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;97f1   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e0h,096h,0f7h,0eah,0deh,09ah,086h,020h,091h,099h,0e0h,0a1h,022h	;97fa   PRINT#1,NA$+"は たからは゛こを あけた。"
	defb 000h
l1770_fin:
;     abre el cofre.
l1780:	defw l1780_fin,1780		;9813   1780
	defb 05fh,053h,04fh,055h,054h,028h,00fh,012h,029h	;9817   _SOUT(18)
	defb 000h
l1780_fin:
l1790:	defw l1790_fin,1790		;9821   1790
	defb 0d6h,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ah	;9825   COPY(16,16)-(31,31),2 TO (74,74),0:
	defb 02ch,00fh,04ah,029h,02ch,011h,03ah	;983d
	defb 098h,028h,058h,059h,029h,02ch,012h	;9844   POKE(XY),1
	defb 000h
l1790_fin:

; En el cofre de D0DD esta Jason (Q = 5), salvo que ya se tenga el emblema
l1800:	defw l1800_fin,1800		;984c   1800
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;9850   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0f0h,0eeh,017h,020h,0dah	;985a   IF IV(I)<>6 THEN
	defb 020h,083h,03ah	;9866    NEXT:
	defb 089h,020h,00eh,01ch,007h	;9869   GOTO 1820
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;986f   1810
	defb 08bh,020h,058h,059h,0efh,00ch,0ddh,0d0h,020h,0dah	;9873   IF XY=&HD0DD THEN
	defb 020h,00eh,03ah,007h,020h	;987d    1850 
	defb 03ah,0a1h,020h,00eh,026h,007h	;9882   ELSE 1830
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;9889   1820
	defb 08bh,020h,058h,059h,0efh,00ch,0ddh,0d0h,020h,0dah	;988d   IF XY=&HD0DD THEN
	defb 020h,051h,0efh,016h,03ah	;9897    Q=5:
	defb 089h,020h,00eh,030h,002h	;989c   GOTO 560
	defb 000h
l1820_fin:

; En los demas cofres hay de 20 a 29 monedas
l1830:	defw l1830_fin,1830		;98a2   1830
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,00fh,014h,029h,03ah	;98a6   A=INT(RND(1)*10+20):
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;98b8   PSET(22,175):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,0bah,0deh,0b0h,0d9h,0c4h	;98c1   PRINT#1,MID$(STR$(A),2,2)+"コ゛ールト゛を てにいれた。"
	defb 0deh,086h,020h,0e3h,0e6h,092h,0fah,0e0h,0a1h,022h	;98d9
	defb 000h
l1830_fin:
;     monedas encontradas.
l1840:	defw l1840_fin,1840		;98e4   1840
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f1h,041h,03ah	;98e8   HP(9)=HP(9)+A:
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;98f6   PSET(210,101):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h,029h,02ch,013h,02ch,016h,029h,03ah	;98ff   PRINT#1,MID$(STR$(HP(9)),2,5):
	defb 089h,020h,00eh,0b2h,002h	;9915   GOTO 690
	defb 000h
l1840_fin:

; El de Jason, vacio la segunda vez
l1850:	defw l1850_fin,1850		;991b   1850
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;991f   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,096h,0eah,020h,096h,0f7h,08fh,0eeh,0dfh,0e0h,0deh,08fh,0e0h,021h,022h	;9928   PRINT#1,"しかし なかは からっほ゜た゛った!":
	defb 03ah	;9940
	defb 089h,020h,00eh,0b2h,002h	;9941   GOTO 690
	defb 000h
l1850_fin:
;     Pero esta vacio!

; "A los pies de Jason habia un emblema real"
l1860:	defw l1860_fin,1860		;9947   1860
	defb 08dh,020h,00eh,006h,009h,03ah	;994b   GOSUB 2310:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;9951   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,0bch,0deh,0aah,0b2h,0bfh,0ddh,0e9h,020h,091h,09ch,0f3h,0e4h,0e6h,020h,095h,093h,099h,0e9h,0f3h	;995a   PRINT#1,"シ゛ェイソンの あしもとに おうけのもんしょうか゛"
	defb 0fdh,09ch,08eh,093h,096h,0deh,022h	;9972
	defb 000h
l1860_fin:
;     A los pies de Jason habia
l1870:	defw l1870_fin,1870		;997a   1870
	defb 08dh,020h,00eh,02eh,009h,03ah	;997e   GOSUB 2350:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;9984   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,095h,0e1h,0e3h,092h,0e0h,0a1h,022h	;998d   PRINT#1,"おちていた。"
	defb 000h
l1870_fin:
;     un emblema real.

; Lo mete en un hueco de la bolsa, o encima de lo ultimo que se gaste
l1890:	defw l1890_fin,1890		;999a   1890
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;999e   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,020h,0dah	;99a8   IF IV(I) THEN
	defb 020h,083h,020h	;99b1    NEXT 
	defb 03ah,0a1h,020h,049h,056h,028h,049h,029h,0efh,017h,03ah	;99b4   ELSE IV(I)=6:
	defb 089h,020h,00eh,076h,007h	;99bf   GOTO 1910
	defb 000h
l1890_fin:
l1900:	defw l1900_fin,1900		;99c5   1900
	defb 082h,020h,049h,0efh,01ah,020h,0d9h,020h,011h,020h,0dch,0f2h,012h,03ah	;99c9   FOR I=9 TO 0 STEP-1:
	defb 08bh,020h,049h,056h,028h,049h,029h,0f0h,016h,020h,0dah	;99d7   IF IV(I)<5 THEN
	defb 020h,049h,056h,028h,049h,029h,0efh,017h,020h	;99e2    IV(I)=6 
	defb 03ah,0a1h,020h,083h	;99eb   ELSE NEXT
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;99f0   1910
	defb 08dh,020h,00eh,0ach,008h,03ah	;99f4   GOSUB 2220:
	defb 089h,020h,00eh,0bch,00ch	;99fa   GOTO 3260
	defb 000h
l1910_fin:

; Salir: deja la partida en el disco en memoria
l1920:	defw l1920_fin,1920		;9a00   1920
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh	;9a04   '●●●●●●●●●●   RAM DISK SAVE
	defb 020h,053h,041h,056h,045h	;9a1c
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;9a22   1930
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;9a26   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9a30   PUTSPRITE I,(0,215):
	defb 083h,03ah	;9a3c   NEXT:
	defb 0b4h,020h,023h,013h	;9a3e   CLOSE #2
	defb 000h
l1930_fin:
l1940:	defw l1940_fin,1940		;9a43   1940
	defb 08dh,020h,00eh,056h,009h	;9a47   GOSUB 2390
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;9a4d   1950
	defb 0b0h,022h,04dh,045h,04dh,03ah,052h,050h,047h,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h,013h	;9a51   OPEN"MEM:RPG.DAT" FOR OUTPUT AS#2
	defb 000h
l1950_fin:
l1960:	defw l1960_fin,1960		;9a6a   1960
	defb 091h,023h,013h,02ch,04eh,041h,024h	;9a6e   PRINT#2,NA$
	defb 000h
l1960_fin:
l1970:	defw l1970_fin,1970		;9a76   1970
	defb 091h,023h,013h,02ch,048h,050h,028h,011h,029h,03bh,048h,050h,028h,012h,029h,03bh,048h,050h,028h,013h,029h,03bh,048h,050h	;9a7a   PRINT#2,HP(0);HP(1);HP(2);HP(3);HP(4);HP(5);HP(6);HP(7);HP(8);HP(9);HP(10);HP(11);HP(12);HP(13)
	defb 028h,014h,029h,03bh,048h,050h,028h,015h,029h,03bh,048h,050h,028h,016h,029h,03bh,048h,050h,028h,017h,029h,03bh,048h,050h	;9a92
	defb 028h,018h,029h,03bh,048h,050h,028h,019h,029h,03bh,048h,050h,028h,01ah,029h,03bh,048h,050h,028h,00fh,00ah,029h,03bh,048h	;9aaa
	defb 050h,028h,00fh,00bh,029h,03bh,048h,050h,028h,00fh,00ch,029h,03bh,048h,050h,028h,00fh,00dh,029h	;9ac2
	defb 000h
l1970_fin:
l1980:	defw l1980_fin,1980		;9ad6   1980
	defb 091h,023h,013h,02ch,049h,056h,028h,011h,029h,03bh,049h,056h,028h,012h,029h,03bh,049h,056h,028h,013h,029h,03bh,049h,056h	;9ada   PRINT#2,IV(0);IV(1);IV(2);IV(3);IV(4);IV(5);IV(6);IV(7);IV(8);IV(9)
	defb 028h,014h,029h,03bh,049h,056h,028h,015h,029h,03bh,049h,056h,028h,016h,029h,03bh,049h,056h,028h,017h,029h,03bh,049h,056h	;9af2
	defb 028h,018h,029h,03bh,049h,056h,028h,019h,029h,03bh,049h,056h,028h,01ah,029h	;9b0a
	defb 000h
l1980_fin:
l1990:	defw l1990_fin,1990		;9b1a   1990
	defb 091h,023h,013h,02ch,058h,059h,03bh,047h,058h	;9b1e   PRINT#2,XY;GX
	defb 000h
l1990_fin:
l2000:	defw l2000_fin,2000		;9b28   2000
	defb 0b4h,023h,013h	;9b2c   CLOSE#2
	defb 000h
l2000_fin:
l2010:	defw l2010_fin,2010		;9b30   2010
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;9b34   LINE(11,161)-(249,199),0,BF:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0f8h,007h	;9b4a   ON ERROR GOTO 2040
	defb 000h
l2010_fin:

; Si se ha muerto, al pueblo
l2020:	defw l2020_fin,2020		;9b54   2020
	defb 08bh,020h,041h,024h,0efh,022h,04dh,041h,054h,049h,031h,022h,020h,0f7h,020h,041h,024h,0efh,022h,04dh,041h,054h,049h,032h	;9b58   IF A$="MATI1" OR A$="MATI2" OR A$="MATI3" THEN
	defb 022h,020h,0f7h,020h,041h,024h,0efh,022h,04dh,041h,054h,049h,033h,022h,020h,0dah	;9b70
	defb 020h,08ah,020h,041h,024h,0f1h,022h,02eh,042h,041h,053h,022h	;9b80    RUN A$+".BAS"
	defb 000h
l2020_fin:

; Las cuevas y el castillo traen ademas su mapa
l2030:	defw l2030_fin,2030		;9b8d   2030
	defb 0cfh,020h,041h,024h,0f1h,022h,02eh,042h,049h,04eh,022h,03ah	;9b91   BLOAD A$+".BIN":
	defb 08ah,020h,041h,024h,0f1h,022h,02eh,042h,041h,053h,022h	;9b9d   RUN A$+".BAS"
	defb 000h
l2030_fin:

; Pide el disco del programa
l2040:	defw l2040_fin,2040		;9ba9   2040
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,045h,052h,052h,04fh,052h	;9bad   '●●●●●●●●●   ERROR
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;9bc2   2050
	defb 0bdh,020h,019h,03ah	;9bc6   COLOR 8:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9bca   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,0d2h,0b2h,0ddh,0cch,0dfh,0dbh,0b8h,0deh,0d7h,0d1h,0e9h,020h,0eah,092h,08fh,0e0h,020h,0c3h,0deh	;9bd3   PRINT#1,"メインフ゜ロク゛ラムの はいった テ゛ィスクを"
	defb 0a8h,0bdh,0b8h,086h,022h	;9beb
	defb 000h
l2050_fin:
;     Mete el disco del programa,
l2060:	defw l2060_fin,2060		;9bf1   2060
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9bf5   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,092h,0fah,0e3h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh	;9bfe   PRINT#1,"いれて スヘ゜ースキーを おしてくた゛さい。"
	defb 09bh,092h,0a1h,022h	;9c16
	defb 000h
l2060_fin:
;     y pulsa la barra espaciadora.
l2070:	defw l2070_fin,2070		;9c1b   2070
	defb 0bdh,020h,00fh,00fh,03ah	;9c1f   COLOR 15:
	defb 0a7h,020h,00eh,020h,008h	;9c24   RESUME 2080
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;9c2a   2080
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9c2e   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0dah,007h,020h	;9c3f    2010 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9c44   ELSE IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,02ah,008h,020h	;9c5b    2090 
	defb 03ah,0a1h,020h,00eh,020h,008h	;9c60   ELSE 2080
	defb 000h
l2080_fin:

; Se deja: vuelve a poner el heroe
l2090:	defw l2090_fin,2090		;9c67   2090
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;9c6b   LINE(11,161)-(249,199),0,BF:
	defb 058h,059h,0efh,00ch,099h,0d0h,03ah	;9c81   XY=&HD099:
	defb 089h,020h,00eh,0f0h,000h	;9c88   GOTO 240
	defb 000h
l2090_fin:

; Pinta los hechizos que se saben: uno mas en los niveles 2, 4, 6, 9, 14, 17, 21 y 25
l2100:	defw l2100_fin,2100		;9c8e   2100   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0a6h,020h,0b6h	;9c92   '●●●●●●●●●   シ゛ュモン ヲ カク
	defb 0b8h	;9caa
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;9cac   2110
	defb 08ch,020h,00eh,07eh,009h,03ah	;9cb0   RESTORE 2430:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,018h,03ah	;9cb6   FOR I=0 TO 7:
	defb 087h,020h,041h	;9cc0   READ A
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;9cc4   2120
	defb 08bh,020h,048h,050h,028h,011h,029h,0eeh,041h,020h,0dah	;9cc8   IF HP(0)>A THEN
	defb 020h,057h,0efh,049h,0f1h,012h,03ah	;9cd3    W=I+1:
	defb 083h,020h	;9cda   NEXT 
	defb 03ah,0a1h,020h,083h	;9cdc   ELSE NEXT
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;9ce1   2130
	defb 0d6h,028h,00fh,080h,02ch,00fh,06eh,029h,0f2h,028h,00fh,0c9h,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,012h,020h,0d9h	;9ce5   COPY(128,110)-(201,W*9+120),1 TO (80,7),0
	defb 020h,028h,00fh,050h,02ch,018h,029h,02ch,011h	;9cfd
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;9d07   2140
	defb 0d6h,028h,00fh,080h,02ch,00fh,0c1h,029h,0f2h,028h,00fh,0c9h,02ch,00fh,0c6h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9d0b   COPY(128,193)-(201,198),1 TO (80,W*9+18),0
	defb 02ch,057h,0f3h,01ah,0f1h,00fh,012h,029h,02ch,011h	;9d23
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;9d2e   2150
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9d32   IF INKEY$<>"" THEN
	defb 020h,00eh,066h,008h	;9d3b    2150
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;9d40   2160
	defb 08eh	;9d44   RETURN
	defb 000h
l2160_fin:

; Pinta la bolsa, preparada en la pagina 3
l2170:	defw l2170_fin,2170		;9d46   2170   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh,020h,0a6h,020h,0b6h	;9d4a   '●●●●●●●●●   ト゛ウク゛ ヲ カク 1
	defb 0b8h,020h,031h	;9d62
	defb 000h
l2170_fin:
l2180:	defw l2180_fin,2180		;9d66   2180
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;9d6a   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,011h,020h,0dah	;9d74   IF IV(I)=0 THEN
	defb 020h,00eh,08eh,008h,020h	;9d7f    2190 
	defb 03ah,0a1h,020h,057h,0efh,049h,0f1h,012h,03ah	;9d84   ELSE W=I+1:
	defb 083h	;9d8d   NEXT
	defb 000h
l2180_fin:
l2190:	defw l2190_fin,2190		;9d8f   2190
	defb 0d6h,028h,00fh,064h,02ch,00fh,068h,029h,0f2h,028h,00fh,0adh,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,014h,020h,0d9h	;9d93   COPY(100,104)-(173,W*9+120),3 TO (80,7),0
	defb 020h,028h,00fh,050h,02ch,018h,029h,02ch,011h	;9dab
	defb 000h
l2190_fin:
l2200:	defw l2200_fin,2200		;9db5   2200
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9db9   IF INKEY$<>"" THEN
	defb 020h,00eh,098h,008h	;9dc2    2200
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;9dc7   2210
	defb 08eh	;9dcb   RETURN
	defb 000h
l2210_fin:

; Prepara el marco de la bolsa con los nombres de lo que se lleva
l2220:	defw l2220_fin,2220		;9dcd   2220
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh,020h,0a6h,020h,0b6h	;9dd1   '●●●●●●●●●   ト゛ウク゛ ヲ カク 2
	defb 0b8h,020h,032h	;9de9
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;9ded   2230
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9df1   SETPAGE,3:
	defb 0afh,028h,00fh,060h,02ch,00fh,068h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,082h,029h,02ch,011h,02ch,042h,046h	;9df9   LINE(96,104)-(255,130),0,BF
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;9e0f   2240
	defb 08ch,020h,00eh,092h,009h,03ah	;9e13   RESTORE 2450:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;9e19   FOR I=1 TO 7:
	defb 087h,020h,042h,024h,028h,049h,029h,03ah	;9e23   READ B$(I):
	defb 083h	;9e2b   NEXT
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;9e2d   2250
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;9e31   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,011h,020h,0dah	;9e3b   IF IV(I)=0 THEN
	defb 020h,00eh,0d4h,008h,020h	;9e46    2260 
	defb 03ah,0a1h,020h,057h,0efh,049h,0f1h,012h,03ah	;9e4b   ELSE W=I+1:
	defb 083h	;9e54   NEXT
	defb 000h
l2250_fin:
l2260:	defw l2260_fin,2260		;9e56   2260
	defb 0afh,028h,00fh,064h,02ch,00fh,06bh,029h,0f2h,028h,00fh,0adh,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,011h,02ch,042h	;9e5a   LINE(100,107)-(173,W*9+120),0,BF:
	defb 046h,03ah	;9e72
	defb 0afh,028h,00fh,064h,02ch,00fh,06bh,029h,0f2h,028h,00fh,0adh,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,00fh,00fh,02ch	;9e74   LINE(100,107)-(173,W*9+120),15,B
	defb 042h	;9e8c
	defb 000h
l2260_fin:
l2270:	defw l2270_fin,2270		;9e8e   2270
	defb 0afh,028h,00fh,075h,02ch,00fh,06bh,029h,0f2h,028h,00fh,076h,02ch,00fh,06bh,029h,02ch,011h,03ah	;9e92   LINE(117,107)-(118,107),0:
	defb 0c2h,028h,00fh,077h,02ch,00fh,068h,029h,03ah	;9ea5   PSET(119,104):
	defb 091h,023h,012h,02ch,022h,0e4h,0deh,093h,098h,0deh,022h	;9eae   PRINT#1,"と゛うく゛"
	defb 000h
l2270_fin:
;     Objetos
l2280:	defw l2280_fin,2280		;9eba   2280
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,057h,0f2h,012h,03ah	;9ebe   FOR I=0 TO W-1:
	defb 0c2h,028h,00fh,073h,02ch,049h,0f3h,01ah,0f1h,00fh,075h,029h,03ah	;9eca   PSET(115,I*9+117):
	defb 091h,023h,012h,02ch,042h,024h,028h,049h,056h,028h,049h,029h,029h,03ah	;9ed7   PRINT#1,B$(IV(I)):
	defb 083h	;9ee5   NEXT
	defb 000h
l2280_fin:
l2290:	defw l2290_fin,2290		;9ee7   2290
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;9eeb   SETPAGE,0
	defb 000h
l2290_fin:
l2300:	defw l2300_fin,2300		;9ef3   2300
	defb 08eh	;9ef7   RETURN
	defb 000h
l2300_fin:

; El triangulo de "sigue": espera y sube el texto un renglon
l2310:	defw l2310_fin,2310		;9ef9   2310
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0cch,0deh,0ddh,0bch,0aeh,0b3h,020h,0c9h,020h	;9efd   '●●●●●●●●●   フ゛ンショウ ノ スクロール
	defb 0bdh,0b8h,0dbh,0b0h,0d9h	;9f15
	defb 000h
l2310_fin:
l2320:	defw l2320_fin,2320		;9f1b   2320
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9f1f   IF INKEY$<>"" THEN
	defb 020h,00eh,010h,009h,020h	;9f28    2320 
	defb 03ah,0a1h,020h,0b3h,0c7h,020h,012h,02ch,028h,00fh,079h,02ch,00fh,0c1h,029h,02ch,00fh,00ah	;9f2d   ELSE PUTSPRITE 1,(121,193),10
	defb 000h
l2320_fin:
l2330:	defw l2330_fin,2330		;9f40   2330
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h	;9f44   IF STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9f5c
	defb 020h,00eh,024h,009h,020h	;9f68    2340 
	defb 03ah,0a1h,020h,00eh,01ah,009h	;9f6d   ELSE 2330
	defb 000h
l2330_fin:

; Respiro y fuera el triangulo
l2340:	defw l2340_fin,2340		;9f74   2340
	defb 08dh,020h,00eh,04ch,009h,03ah	;9f78   GOSUB 2380:
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;9f7e   PUTSPRITE 1,(0,215)
	defb 000h
l2340_fin:

; El triangulo de "sigue": espera y sube el texto un renglon
l2350:	defw l2350_fin,2350		;9f8a   2350
	defb 0d6h,028h,00fh,016h,02ch,00fh,0afh,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,016h	;9f8e   COPY(22,175)-(249,199),0 TO (22,165),2
	defb 02ch,00fh,0a5h,029h,02ch,013h	;9fa6
	defb 000h
l2350_fin:
l2360:	defw l2360_fin,2360		;9fad   2360
	defb 0d6h,028h,00fh,016h,02ch,00fh,0a5h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,016h	;9fb1   COPY(22,165)-(249,199),2 TO (22,165),0:
	defb 02ch,00fh,0a5h,029h,02ch,011h,03ah	;9fc9
	defb 08eh	;9fd0   RETURN
	defb 000h
l2360_fin:

; Un respiro entre movimientos del cursor
l2370:	defw l2370_fin,2370		;9fd2   2370   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,04fh,055h,04eh,044h	;9fd6   '●●●●●●●●●   SOUND
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;9feb   2380
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;9fef   FOR I=1 TO 15:
	defb 083h,03ah	;9ffa   NEXT:
	defb 08eh	;9ffc   RETURN
	defb 000h
l2380_fin:

; La musica se va apagando y se para
l2390:	defw l2390_fin,2390		;9ffe   2390
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,030h,029h	;a002   _MGSND(4,128,48)
	defb 000h
l2390_fin:
l2400:	defw l2400_fin,2400		;a012   2400
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,090h,001h,03ah	;a016   FOR I=1 TO 400:
	defb 083h,03ah	;a022   NEXT:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;a024   _CLRSD:
	defb 08eh	;a02b   RETURN
	defb 000h
l2400_fin:

; Los datos
l2410:	defw l2410_fin,2410		;a02d   2410   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,044h,041h,054h,041h,020h,050h,04fh,04fh,04ch	;a031   '●●●●●●●●●   DATA POOL
	defb 000h
l2410_fin:

; Los ocho hechizos
l2420:	defw l2420_fin,2420		;a04a   2420
	defb 084h,020h,0ceh,0deh,0bbh,0deh,0d1h,02ch,0b9h,0deh,0dbh,0d1h,02ch,0cah,0dfh,0d7h,0d1h,0d8h,0b1h,02ch,0bbh,0d9h,0bdh,0c4h	;a04e   DATA ホ゛サ゛ム,ケ゛ロム,ハ゜ラムリア,サルスト,レリンク゛,ホ゛サ゛リアム,ケ゛ロリアム,タキオミリア
	defb 02ch,0dah,0d8h,0ddh,0b8h,0deh,02ch,0ceh,0deh,0bbh,0deh,0d8h,0b1h,0d1h,02ch,0b9h,0deh,0dbh,0d8h,0b1h,0d1h,02ch,0c0h,0b7h	;a066
	defb 0b5h,0d0h,0d8h,0b1h	;a07e
	defb 000h
l2420_fin:
;     Bozam
;     Gerom
;     Paramuria
;     Sarusuto
;     Rering
;     Bozariam
;     Geroriam
;     Takiomiria

; El nivel que hay que pasar para saber cada uno
l2430:	defw l2430_fin,2430		;a083   2430
	defb 084h,020h,031h,02ch,033h,02ch,035h,02ch,038h,02ch,031h,033h,02ch,031h,036h,02ch,032h,030h,02ch,032h,034h	;a087   DATA 1,3,5,8,13,16,20,24
	defb 000h
l2430_fin:

; Los MP que cuesta cada uno
l2440:	defw l2440_fin,2440		;a09d   2440
	defb 084h,020h,033h,02ch,032h,02ch,034h,02ch,038h,02ch,031h,032h,02ch,031h,036h,02ch,031h,036h,02ch,031h,038h	;a0a1   DATA 3,2,4,8,12,16,16,18
	defb 000h
l2440_fin:

; Los siete objetos
l2450:	defw l2450_fin,2450		;a0b7   2450
	defb 084h,020h,0f4h,098h,09fh,093h,02ch,0efh,097h,0f3h,0e9h,02ch,09ah,093h,09dh,092h,02ch,0dch,0b2h,0ddh,02ch,0efh,0eeh,093h	;a0bb   DATA やくそう,まきもの,こうすい,ワイン,まほうのたま,もんしょう,かみのかか゛み
	defb 0e9h,0e0h,0efh,02ch,0f3h,0fdh,09ch,08eh,093h,02ch,096h,0f0h,0e9h,096h,096h,0deh,0f0h	;a0d3
	defb 000h
l2450_fin:
;     Hierba
;     Pergamino
;     Perfume
;     Vino
;     Orbe magico
;     Emblema
;     Espejo divino

; Empieza una pelea: calla la musica, destellos en los marcos y ventana en negro
l2460:	defw l2460_fin,2460		;a0e5   2460
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,0cah,0deh,0c4h,0d9h,0d3h,0b0h,0c4h,0deh	;a0e9   '●●●●     ハ゛トルモート゛
	defb 000h
l2460_fin:
l2470:	defw l2470_fin,2470		;a0fe   2470
	defb 042h,054h,0efh,012h	;a102   BT=1
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;a107   2480
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,030h,029h	;a10b   _MGSND(4,128,48)
	defb 000h
l2480_fin:

; Destellos en los marcos
l2490:	defw l2490_fin,2490		;a11b   2490
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;a11f   FOR I=1 TO 7:
	defb 0bdh,0efh,028h,00fh,00ah,02ch,018h,02ch,018h,02ch,018h,029h	;a129   COLOR=(10,7,7,7)
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;a136   2500
	defb 0bdh,0efh,028h,00fh,00fh,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;a13a   COLOR=(15,7,7,0):
	defb 0bdh,0efh,028h,00fh,00ah,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;a147   COLOR=(10,7,7,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;a154   COLOR=(15,7,7,7):
	defb 083h	;a161   NEXT
	defb 000h
l2500_fin:

; Empieza una pelea: calla la musica, destellos en los marcos y ventana en negro
l2510:	defw l2510_fin,2510		;a163   2510
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;a167   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;a171   PUTSPRITE I,(0,215):
	defb 083h	;a17d   NEXT
	defb 000h
l2510_fin:
l2520:	defw l2520_fin,2520		;a17f   2520
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;a183   LINE(11,161)-(249,199),0,BF
	defb 000h
l2520_fin:

; Ventana en negro
l2530:	defw l2530_fin,2530		;a199   2530
	defb 0afh,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,02ch,042h,046h	;a19d   LINE(26,26)-(137,137),0,BF
	defb 000h
l2530_fin:

; Si el que espera es Jason, no hay azar
l2540:	defw l2540_fin,2540		;a1b3   2540
	defb 08bh,020h,051h,0efh,016h,020h,0dah	;a1b7   IF Q=5 THEN
	defb 020h,08ch,020h,00eh,0aeh,010h,03ah	;a1be    RESTORE 4270:
	defb 089h,020h,00eh,014h,00ah	;a1c5   GOTO 2580
	defb 000h
l2540_fin:

; Al azar entre los de la cueva
l2550:	defw l2550_fin,2550		;a1cb   2550
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0bch,0adh,0c2h,0b9h	;a1cf   '●●●●●●●●●●●   テキ シュツケ゛ン
	defb 0deh,0ddh	;a1e7
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;a1ea   2560
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a1ee   A=RND(-TIME):
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,015h,0f1h,012h,029h	;a1f7   A=INT(RND(1)*4+1)
	defb 000h
l2560_fin:

; Los cuatro monstruos, por igual
l2570:	defw l2570_fin,2570		;a207   2570
	defb 08ch,020h,00eh,0aeh,010h,03ah	;a20b   RESTORE 4270:
	defb 051h,0efh,041h	;a211   Q=A
	defb 000h
l2570_fin:

; Los datos del monstruo: X, Y y tamanio del dibujo, nombre y A(1) a A(9): HP, ataque, defensa, rapidez, % de huir, % de aguantar un hechizo, hechizo, dinero y experiencia
l2580:	defw l2580_fin,2580		;a215   2580
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0beh,0afh,0c4h,0b1h	;a219   '●●●●●●●●●●●   テキ セットアッフ゜
	defb 0afh,0cch,0dfh	;a231
	defb 000h
l2580_fin:
l2590:	defw l2590_fin,2590		;a235   2590
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;a239   FOR I=1 TO Q:
	defb 087h,020h,058h,02ch,059h,02ch,056h,02ch,04dh,024h,02ch,041h,028h,012h,029h,02ch,041h,028h,013h,029h,02ch,041h,028h,014h	;a243   READ X,Y,V,M$,A(1),A(2),A(3),A(4),A(5),A(6),A(7),A(8),A(9):
	defb 029h,02ch,041h,028h,015h,029h,02ch,041h,028h,016h,029h,02ch,041h,028h,017h,029h,02ch,041h,028h,018h,029h,02ch,041h,028h	;a25b
	defb 019h,029h,02ch,041h,028h,01ah,029h,03ah	;a273
	defb 083h	;a27b   NEXT
	defb 000h
l2590_fin:

; Lo pinta: 48 x 26 puntos los pequenios y 48 x 52 los grandes
l2600:	defw l2600_fin,2600		;a27d   2600
	defb 08bh,020h,056h,0efh,012h,020h,0dah	;a281   IF V=1 THEN
	defb 020h,0d6h,028h,058h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,02fh,02ch,059h,0f1h,00fh,019h,029h,02ch,014h,020h,0d9h,020h	;a288    COPY(X,Y)-(X+47,Y+25),3 TO (57,68),0:
	defb 028h,00fh,039h,02ch,00fh,044h,029h,02ch,011h,03ah	;a2a0
	defb 089h,020h,00eh,03ch,00ah	;a2aa   GOTO 2620
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;a2b0   2610
	defb 0d6h,028h,058h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,02fh,02ch,059h,0f1h,00fh,033h,029h,02ch,014h,020h,0d9h,020h,028h	;a2b4   COPY(X,Y)-(X+47,Y+51),3 TO (57,55),0
	defb 00fh,039h,02ch,00fh,037h,029h,02ch,011h	;a2cc
	defb 000h
l2610_fin:

; Musica 6, copia del dibujo en la pagina 2 y "ha aparecido"
l2620:	defw l2620_fin,2620		;a2d5   2620
	defb 05fh,053h,04fh,055h,054h,028h,017h,029h	;a2d9   _SOUT(6)
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;a2e2   2630
	defb 0d6h,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,020h,0d9h,020h,028h,00fh,039h	;a2e6   COPY(57,55)-(104,106),0 TO (57,55),2
	defb 02ch,00fh,037h,029h,02ch,013h	;a2fe
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;a305   2640
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a309   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,096h,0deh,020h,091h,0f7h,0fch,0fah,0e0h,021h,022h	;a312   PRINT#1,M$+"か゛ あらわれた!"
	defb 000h
l2640_fin:
;     ha aparecido!

; Nadie dormido (SW el, WS yo), nadie sellado (SE, ES), ataque normal (ST) y sin refuerzo (TK)
l2650:	defw l2650_fin,2650		;a325   2650
	defb 053h,057h,0efh,011h,03ah	;a329   SW=0:
	defb 053h,045h,0efh,011h,03ah	;a32e   SE=0:
	defb 053h,054h,0efh,048h,050h,028h,016h,029h,03ah	;a333   ST=HP(5):
	defb 057h,053h,0efh,011h,03ah	;a33c   WS=0:
	defb 045h,053h,0efh,011h,03ah	;a341   ES=0:
	defb 054h,04bh,0efh,011h	;a346   TK=0
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;a34b   2660
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;a34f   FOR I=1 TO 200:
	defb 083h,03ah	;a35a   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0afh,029h,02ch,011h,02ch,042h,046h	;a35c   LINE(11,161)-(249,175),0,BF
	defb 000h
l2660_fin:

; Si el heroe duerme, cada turno despierta una vez de cada tres
l2670:	defw l2670_fin,2670		;a372   2670
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a376   A=RND(-TIME):
	defb 08bh,020h,057h,053h,0efh,011h,020h,0dah	;a37f   IF WS=0 THEN
	defb 020h,00eh,096h,00ah	;a387    2710
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;a38c   2680
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;a390   A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;a3a0   IF A=2 THEN
	defb 020h,00eh,082h,00ah,020h	;a3a7    2690 
	defb 03ah,0a1h,020h,00eh,08ch,00ah	;a3ac   ELSE 2700
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;a3b3   2690
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a3b7   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0f2h,086h,020h,09bh,0efh,09ch,0e0h,021h,022h,03ah	;a3c0   PRINT#1,NA$+"は めを さました!":
	defb 057h,053h,0efh,011h,03ah	;a3d5   WS=0:
	defb 089h,020h,00eh,008h,00ch	;a3da   GOTO 3080
	defb 000h
l2690_fin:
;     se ha despertado!
l2700:	defw l2700_fin,2700		;a3e0   2700
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a3e4   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;a3ed   PRINT#1,NA$+"は ねむっている。":
	defb 089h,020h,00eh,008h,00ch	;a401   GOTO 3080
	defb 000h
l2700_fin:
;     esta durmiendo.

; El menu de pelea: luchar, hechizo, objeto y huir
l2710:	defw l2710_fin,2710		;a407   2710
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a40b   IF INKEY$<>"" THEN
	defb 020h,00eh,096h,00ah	;a414    2710
	defb 000h
l2710_fin:
l2720:	defw l2720_fin,2720		;a419   2720
	defb 0d6h,028h,00fh,05ah,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,03bh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;a41d   COPY(90,7)-(153,59),0 TO (160,48),2
	defb 00fh,030h,029h,02ch,013h	;a435
	defb 000h
l2720_fin:
l2730:	defw l2730_fin,2730		;a43b   2730
	defb 0d6h,028h,00fh,080h,02ch,00fh,032h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,066h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,05ah	;a43f   COPY(128,50)-(191,102),1 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;a457
	defb 000h
l2730_fin:

; Elige
l2740:	defw l2740_fin,2740		;a45d   2740
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,00fh,013h,029h,02ch,00fh,00ah,03ah	;a461   PUTSPRITE 0,(96,19),10:
	defb 059h,0efh,00fh,013h,03ah	;a471   Y=19:
	defb 051h,0efh,012h	;a476   Q=1
	defb 000h
l2740_fin:
l2750:	defw l2750_fin,2750		;a47a   2750
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;a47e   FOR I=1 TO 50:
	defb 083h	;a489   NEXT
	defb 000h
l2750_fin:
l2760:	defw l2760_fin,2760		;a48b   2760
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;a48f   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;a49f   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;a4a6    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0fah,00ah,020h	;a4b8    2810 
	defb 03ah,0a1h,020h,00eh,0c8h,00ah	;a4bd   ELSE 2760
	defb 000h
l2760_fin:
l2770:	defw l2770_fin,2770		;a4c4   2770
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;a4c8   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;a4d5    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;a4dc   Y=Y-9:
	defb 089h,020h,00eh,0f0h,00ah	;a4e2   GOTO 2800
	defb 000h
l2770_fin:
l2780:	defw l2780_fin,2780		;a4e8   2780
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,015h,020h,0dah	;a4ec   IF S=5 AND Q<4 THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;a4f9    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,03ah	;a500   Y=Y+9:
	defb 089h,020h,00eh,0f0h,00ah	;a506   GOTO 2800
	defb 000h
l2780_fin:
l2790:	defw l2790_fin,2790		;a50c   2790
	defb 089h,020h,00eh,0c8h,00ah	;a510   GOTO 2760
	defb 000h
l2790_fin:
l2800:	defw l2800_fin,2800		;a516   2800
	defb 08dh,020h,00eh,068h,010h,03ah	;a51a   GOSUB 4200:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,03ah	;a520   PUTSPRITE 0,(96,Y):
	defb 089h,020h,00eh,0c8h,00ah	;a52c   GOTO 2760
	defb 000h
l2800_fin:

; A lo que se haya elegido
l2810:	defw l2810_fin,2810		;a532   2810
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;a536   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,064h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;a542   COPY(160,48)-(223,100),2 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;a55a
	defb 000h
l2810_fin:
l2820:	defw l2820_fin,2820		;a560   2820
	defb 095h,020h,051h,020h,089h,020h,00eh,0b8h,00bh,02ch,00eh,0e4h,002h,02ch,00eh,0d8h,004h,02ch,00eh,00eh,00bh	;a564   ON Q GOTO 3000,740,1240,2830
	defb 000h
l2820_fin:

; Huir. Con el enemigo dormido sale siempre
l2830:	defw l2830_fin,2830		;a57a   2830
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c6h,0b9h,0deh,0d9h	;a57e   '●●●●●●●●●●●   ニケ゛ル
	defb 000h
l2830_fin:
l2840:	defw l2840_fin,2840		;a594   2840
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a598   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e6h,099h,0deh,0e0h,0deh,09ch,0e0h,021h,022h	;a5a1   PRINT#1,NA$+"は にけ゛た゛した!"
	defb 000h
l2840_fin:
;     huye!
l2850:	defw l2850_fin,2850		;a5b6   2850
	defb 05fh,053h,04fh,055h,054h,028h,00fh,015h,029h	;a5ba   _SOUT(21)
	defb 000h
l2850_fin:
l2860:	defw l2860_fin,2860		;a5c4   2860
	defb 08bh,020h,053h,057h,020h,0dah	;a5c8   IF SW THEN
	defb 020h,00eh,054h,00bh	;a5ce    2900
	defb 000h
l2860_fin:

; Hasta el nivel 17 falla una de cada tres; despues, una de cada cuatro
l2870:	defw l2870_fin,2870		;a5d3   2870
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a5d7   A=RND(-TIME):
	defb 08bh,020h,048h,050h,028h,011h,029h,0eeh,00fh,011h,020h,0dah	;a5e0   IF HP(0)>17 THEN
	defb 020h,00eh,04ah,00bh	;a5ec    2890
	defb 000h
l2870_fin:
l2880:	defw l2880_fin,2880		;a5f1   2880
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;a5f5   S=INT(RND(1)*3+1):
	defb 08bh,020h,053h,0efh,013h,020h,0dah	;a605   IF S=2 THEN
	defb 020h,00eh,068h,00bh	;a60c    2920
	defb 000h
l2880_fin:
l2890:	defw l2890_fin,2890		;a611   2890
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,015h,0f1h,012h,029h,03ah	;a615   S=INT(RND(1)*4+1):
	defb 08bh,020h,053h,0efh,013h,020h,0dah	;a625   IF S=2 THEN
	defb 020h,00eh,068h,00bh	;a62c    2920
	defb 000h
l2890_fin:

; Lo consigue
l2900:	defw l2900_fin,2900		;a631   2900
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h,03ah	;a635   LINE(57,55)-(104,106),0,BF:
	defb 08dh,020h,00eh,056h,009h	;a64b   GOSUB 2390
	defb 000h
l2900_fin:
l2910:	defw l2910_fin,2910		;a651   2910
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0afh,029h,02ch,011h,02ch,042h,046h,03ah	;a655   LINE(11,161)-(249,175),0,BF:
	defb 05fh,053h,04fh,055h,054h,028h,015h,029h,03ah	;a66b   _SOUT(4):
	defb 089h,020h,00eh,040h,010h	;a674   GOTO 4160
	defb 000h
l2910_fin:

; "Pero te ha cerrado el paso"
l2920:	defw l2920_fin,2920		;a67a   2920
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a67e   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0efh,0fch,0f8h,09ah,0efh,0fah,0e0h,021h,022h	;a687   PRINT#1,"しかし まわりこまれた!"
	defb 000h
l2920_fin:
;     Pero le han cerrado el paso!
l2930:	defw l2930_fin,2930		;a69a   2930
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;a69e   FOR I=1 TO 200:
	defb 083h,03ah	;a6a9   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;a6ab   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0fch,00dh	;a6c1   GOTO 3580
	defb 000h
l2930_fin:

; Gerom: de 8 a 19 de danio
l2940:	defw l2940_fin,2940		;a6c7   2940   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0bah,0b3h	;a6cb   '●●●●●●●●●●   シ゛ュモン コウカ
	defb 0b6h	;a6e3
	defb 000h
l2940_fin:
l2950:	defw l2950_fin,2950		;a6e5   2950
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ch,0f1h,019h,029h,03ah	;a6e9   D=INT(RND(1)*12+8):
	defb 08eh,020h,00eh,030h,00ch	;a6fa   RETURN 3120
	defb 000h
l2950_fin:

; Paramuria: lo duerme
l2960:	defw l2960_fin,2960		;a700   2960
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a704   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,086h,020h,0e8h,0f1h,0f7h,09eh,0e0h,021h,022h,03ah	;a70d   PRINT#1,M$+"を ねむらせた!":
	defb 053h,057h,0efh,012h,03ah	;a71f   SW=1:
	defb 08eh	;a724   RETURN
	defb 000h
l2960_fin:
;     se ha dormido!

; Sarusuto: le sella los hechizos
l2970:	defw l2970_fin,2970		;a726   2970
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a72a   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,0ech,093h,09ch,0deh,09ah,0f2h,0e0h	;a733   PRINT#1,M$+"の し゛ゅもんを ふうし゛こめた!":
	defb 021h,022h,03ah	;a74b
	defb 053h,045h,0efh,012h,03ah	;a74e   SE=1:
	defb 08eh	;a753   RETURN
	defb 000h
l2970_fin:
;     se ha quedado sin hechizos!

; Geroriam: de 41 a 68 de danio
l2980:	defw l2980_fin,2980		;a755   2980
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01ch,0f1h,00fh,029h,029h,03ah	;a759   D=INT(RND(1)*28+41):
	defb 08eh,020h,00eh,030h,00ch	;a76b   RETURN 3120
	defb 000h
l2980_fin:

; Takiomiria: el ataque de uno por 1,2
l2990:	defw l2990_fin,2990		;a771   2990
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a775   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0f8h,08eh,098h,096h,0deh,020h,091h,096h	;a77e   PRINT#1,NA$+"の こうけ゛きりょくか゛ あか゛った!":
	defb 0deh,08fh,0e0h,021h,022h,03ah	;a796
	defb 053h,054h,0efh,048h,050h,028h,016h,029h,0f3h,01dh,041h,012h,000h,000h,03ah	;a79c   ST=HP(5)*1.2:
	defb 08eh	;a7ab   RETURN
	defb 000h
l2990_fin:
;     tiene mas fuerza de ataque!

; Luchar
l3000:	defw l3000_fin,3000		;a7ad   3000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c0h,0c0h,0b6h,0b3h	;a7b1   '●●●●●●●●●●   タタカウ
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;a7c6   3010
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a7ca   A=RND(-TIME):
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a7d3   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;a7dc   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3010_fin:
;     ataca!
l3020:	defw l3020_fin,3020		;a7ef   3020
	defb 05fh,053h,04fh,055h,054h,028h,00fh,018h,029h	;a7f3   _SOUT(24)
	defb 000h
l3020_fin:
l3030:	defw l3030_fin,3030		;a7fd   3030
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a801   FOR I=1 TO 100:
	defb 083h	;a80c   NEXT
	defb 000h
l3030_fin:

; Falla una de cada veinte si se es mas rapido, y una de cada diez si no
l3040:	defw l3040_fin,3040		;a80e   3040
	defb 08bh,020h,048h,050h,028h,015h,029h,0eeh,041h,028h,015h,029h,020h,0dah	;a812   IF HP(4)>A(4) THEN
	defb 020h,053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;a820    S=INT(RND(1)*20+1):
	defb 08bh,020h,053h,0efh,00fh,00ah,020h,0dah	;a832   IF S=10 THEN
	defb 020h,00eh,0f4h,00bh,020h	;a83a    3060 
	defb 03ah,0a1h,020h,00eh,012h,00ch	;a83f   ELSE 3090
	defb 000h
l3040_fin:
l3050:	defw l3050_fin,3050		;a846   3050
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;a84a   S=INT(RND(1)*10+1):
	defb 08bh,020h,053h,0efh,016h,020h,0dah	;a85b   IF S=5 THEN
	defb 020h,00eh,0f4h,00bh,020h	;a862    3060 
	defb 03ah,0a1h,020h,00eh,012h,00ch	;a867   ELSE 3090
	defb 000h
l3050_fin:

; Fallo
l3060:	defw l3060_fin,3060		;a86e   3060
	defb 05fh,053h,04fh,055h,054h,028h,00fh,014h,029h	;a872   _SOUT(20)
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;a87c   3070
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a880   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0d0h,0bdh,021h,022h,03ah	;a889   PRINT#1,"ミス!":
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;a893   PSET(22,185):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0c0h,0deh,0d2h,0b0h,0bch,0deh,086h,020h,093h,099h,0e5h,092h,021h,022h	;a89c   PRINT#1,M$+"は タ゛メーシ゛を うけない!"
	defb 000h
l3070_fin:
;     Falla!
;     no recibe danio!
l3080:	defw l3080_fin,3080		;a8b5   3080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;a8b9   FOR I=1 TO 200:
	defb 083h,03ah	;a8c4   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;a8c6   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0fch,00dh	;a8dc   GOTO 3580
	defb 000h
l3080_fin:

; El danio, con la misma cuenta que en el campo
l3090:	defw l3090_fin,3090		;a8e2   3090
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,0f4h,00fh,00ah,03ah	;a8e6   A=INT(RND(1)*5+10)/10:
	defb 044h,0efh,0ffh,085h,028h,028h,028h,053h,054h,0f1h,048h,050h,028h,015h,029h,029h,0f4h,01dh,041h,015h,000h,000h,029h,0f4h	;a8fa   D=INT(((ST+HP(4))/1.5)/A-(A(3)+A(4)*1.4))
	defb 041h,0f2h,028h,041h,028h,014h,029h,0f1h,041h,028h,015h,029h,0f3h,01dh,041h,014h,000h,000h,029h,029h	;a912
	defb 000h
l3090_fin:

; Un aniadido al danio segun el nivel que se quedo en comentario
l3100:	defw l3100_fin,3100		;a927   3100
	defb 03ah,08fh,0e6h,041h,03dh,049h,04eh,054h,028h,052h,04eh,044h,028h,031h,029h,02ah,048h,050h,028h,030h,029h,029h,03ah,044h	;a92b   'A=INT(RND(1)*HP(0)):D=D+A
	defb 03dh,044h,02bh,041h	;a943
	defb 000h
l3100_fin:

; El danio: (ataque + rapidez) / 1,5, entre 1,0 a 1,4 al azar, menos la defensa y 1,4 veces la rapidez del otro. Si no llega a 1, de 2 a nivel + 1
l3110:	defw l3110_fin,3110		;a948   3110
	defb 08bh,020h,044h,0f0h,012h,020h,0dah	;a94c   IF D<1 THEN
	defb 020h,044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,048h,050h,028h,011h,029h,0f1h,013h,029h	;a953    D=INT(RND(1)*HP(0)+2)
	defb 000h
l3110_fin:

; Lo dice y el monstruo parpadea cuatro veces
l3120:	defw l3120_fin,3120		;a968   3120
	defb 05fh,053h,04fh,055h,054h,028h,00fh,010h,029h	;a96c   _SOUT(16)
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;a976   3130
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a97a   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e6h,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,044h,029h,02ch,013h,02ch,014h	;a983   PRINT#1,M$+"に "+MID$(STR$(D),2,3)+"のタ゛メーシ゛!"
	defb 029h,0f1h,022h,0e9h,0c0h,0deh,0d2h,0b0h,0bch,0deh,021h,022h	;a99b
	defb 000h
l3130_fin:
;     (particula: a)
;     de danio!

; El monstruo parpadea cuatro veces
l3140:	defw l3140_fin,3140		;a9a8   3140
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,015h,03ah	;a9ac   FOR I=1 TO 4:
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h	;a9b6   LINE(57,55)-(104,106),0,BF
	defb 000h
l3140_fin:
l3150:	defw l3150_fin,3150		;a9cc   3150
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;a9d0   FOR J=1 TO 15:
	defb 083h,03ah	;a9db   NEXT:
	defb 0d6h,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,039h	;a9dd   COPY(57,55)-(104,106),2 TO (57,55),0
	defb 02ch,00fh,037h,029h,02ch,011h	;a9f5
	defb 000h
l3150_fin:
l3160:	defw l3160_fin,3160		;a9fc   3160
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;aa00   FOR J=1 TO 15:
	defb 083h,020h,04ah,02ch,049h	;aa0b   NEXT J,I
	defb 000h
l3160_fin:

; Lo dice y el monstruo parpadea cuatro veces
l3170:	defw l3170_fin,3170		;aa11   3170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;aa15   FOR I=1 TO 100:
	defb 083h,03ah	;aa20   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;aa22   LINE(11,161)-(249,199),0,BF
	defb 000h
l3170_fin:

; Le quita los HP
l3180:	defw l3180_fin,3180		;aa38   3180
	defb 041h,028h,012h,029h,0efh,041h,028h,012h,029h,0f2h,044h,03ah	;aa3c   A(1)=A(1)-D:
	defb 08bh,020h,041h,028h,012h,029h,0f0h,012h,020h,0dah	;aa48   IF A(1)<1 THEN
	defb 020h,00eh,076h,00ch,020h	;aa52    3190 
	defb 03ah,0a1h,020h,00eh,0fch,00dh	;aa57   ELSE 3580
	defb 000h
l3180_fin:

; Muerto: dice la experiencia y el dinero, que va entre 1 y 1,4 veces lo apuntado
l3190:	defw l3190_fin,3190		;aa5e   3190
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h,03ah	;aa62   LINE(57,55)-(104,106),0,BF:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;aa78   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,086h,020h,0e0h,095h,09ch,0e0h,021h,022h	;aa81   PRINT#1,M$+"を たおした!"
	defb 000h
l3190_fin:
;     vencido!
l3200:	defw l3200_fin,3200		;aa92   3200
	defb 08dh,020h,00eh,056h,009h,03ah	;aa96   GOSUB 2390:
	defb 05fh,053h,04fh,055h,054h,028h,015h,029h	;aa9c   _SOUT(4)
	defb 000h
l3200_fin:
l3205:	defw l3205_fin,3205		;aaa5   3205
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,0f4h,00fh,00ah,03ah	;aaa9   A=INT(RND(1)*5+10)/10:
	defb 041h,028h,019h,029h,0efh,0ffh,085h,028h,041h,028h,019h,029h,0f3h,041h,029h	;aabd   A(8)=INT(A(8)*A)
	defb 000h
l3205_fin:
l3210:	defw l3210_fin,3210		;aacd   3210
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;aad1   PSET(22,175):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,028h,01ah,029h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,0ceh,0dfh	;aada   PRINT#1,MID$(STR$(A(9)),2,3)+"ホ゜イント の けいけんちを かくとく!"
	defb 0b2h,0ddh,0c4h,020h,0e9h,020h,099h,092h,099h,0fdh,0e1h,086h,020h,096h,098h,0e4h,098h,021h,022h	;aaf2
	defb 000h
l3210_fin:
;     puntos de experiencia ganados.
l3220:	defw l3220_fin,3220		;ab06   3220
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;ab0a   PSET(22,185):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,028h,019h,029h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,0bah,0deh	;ab13   PRINT#1,MID$(STR$(A(8)),2,3)+"コ゛ールト゛を てにいれた!"
	defb 0b0h,0d9h,0c4h,0deh,086h,020h,0e3h,0e6h,092h,0fah,0e0h,021h,022h	;ab2b
	defb 000h
l3220_fin:
;     monedas ganadas.

; Los suma; con nivel 30 la experiencia ya no
l3230:	defw l3230_fin,3230		;ab39   3230
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f1h,041h,028h,019h,029h	;ab3d   HP(9)=HP(9)+A(8)
	defb 000h
l3230_fin:
l3240:	defw l3240_fin,3240		;ab4e   3240
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;ab52   PSET(210,101):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h,029h,02ch,013h,02ch,016h,029h	;ab5b   PRINT#1,MID$(STR$(HP(9)),2,5)
	defb 000h
l3240_fin:

; Jason, ademas, deja el emblema
l3250:	defw l3250_fin,3250		;ab71   3250
	defb 08bh,020h,04dh,024h,0efh,022h,0bch,0deh,0aah,0b2h,0bfh,0ddh,022h,020h,0dah	;ab75   IF M$="シ゛ェイソン" THEN
	defb 020h,00eh,044h,007h	;ab84    1860
	defb 000h
l3250_fin:
;     Jason

; Los suma; con nivel 30 la experiencia ya no
l3260:	defw l3260_fin,3260		;ab89   3260
	defb 08bh,020h,048h,050h,028h,011h,029h,0efh,00fh,01eh,020h,0dah	;ab8d   IF HP(0)=30 THEN
	defb 020h,00eh,0eeh,00ch	;ab99    3310
	defb 000h
l3260_fin:

; Suma la experiencia
l3270:	defw l3270_fin,3270		;ab9e   3270
	defb 048h,050h,028h,00fh,00ah,029h,0efh,048h,050h,028h,00fh,00ah,029h,0f1h,041h,028h,01ah,029h	;aba2   HP(10)=HP(10)+A(9)
	defb 000h
l3270_fin:

; Suma la experiencia, salvo con nivel 30
l3280:	defw l3280_fin,3280		;abb5   3280
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,06eh,029h,03ah	;abb9   PSET(210,110):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,00fh,00ah,029h,029h,02ch,013h,02ch,016h,029h	;abc2   PRINT#1,MID$(STR$(HP(10)),2,5)
	defb 000h
l3280_fin:

; Si no llega para subir de nivel, espera una tecla y al mapa
l3290:	defw l3290_fin,3290		;abd9   3290
	defb 041h,0efh,011h,03ah	;abdd   A=0:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,011h,029h,03ah	;abe1   FOR I=1 TO HP(0):
	defb 041h,0efh,0ffh,085h,028h,041h,0f1h,028h,049h,0f5h,013h,0f3h,01dh,041h,012h,000h,000h,0f1h,012h,029h,029h,03ah	;abef   A=INT(A+(I^2*1.2+1)):
	defb 083h	;ac05   NEXT
	defb 000h
l3290_fin:
l3300:	defw l3300_fin,3300		;ac07   3300
	defb 08bh,020h,048h,050h,028h,00fh,00ah,029h,0eeh,041h,0f2h,012h,020h,0dah	;ac0b   IF HP(10)>A-1 THEN
	defb 020h,00eh,0f8h,00ch	;ac19    3320
	defb 000h
l3300_fin:

; Espera una tecla y al mapa
l3310:	defw l3310_fin,3310		;ac1e   3310
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h	;ac22   IF STICK(0) OR STICK(1) OR STRIG(1) OR STRIG(0) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,011h,029h,020h,0dah	;ac3a
	defb 020h,0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;ac43    LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,040h,010h,020h	;ac5a   GOTO 4160 
	defb 03ah,0a1h,020h,00eh,0eeh,00ch	;ac60   ELSE 3310
	defb 000h
l3310_fin:

; Sube de nivel, uno por pelea como mucho
l3320:	defw l3320_fin,3320		;ac67   3320
	defb 08dh,020h,00eh,02eh,009h	;ac6b   GOSUB 2350
	defb 000h
l3320_fin:

; Una musica de subir de nivel (la 9) que se quedo en comentario
l3330:	defw l3330_fin,3330		;ac71   3330
	defb 03ah,08fh,0e6h,05fh,053h,04fh,055h,054h,028h,039h,029h	;ac75   '_SOUT(9)
	defb 000h
l3330_fin:

; Sube de nivel, uno por pelea como mucho
l3340:	defw l3340_fin,3340		;ac81   3340
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;ac85   PSET(22,185):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,0dah,0cdh,0deh,0d9h,096h,0deh,020h,091h,096h,0deh,0f8h,0efh,09ch	;ac8e   PRINT#1,NA$+"の レヘ゛ルか゛ あか゛りました。":
	defb 0e0h,0a1h,022h,03ah	;aca6
	defb 08dh,020h,00eh,006h,009h,03ah	;acaa   GOSUB 2310:
	defb 048h,050h,028h,011h,029h,0efh,048h,050h,028h,011h,029h,0f1h,012h	;acb0   HP(0)=HP(0)+1
	defb 000h
l3340_fin:
;     ha subido de nivel.

; Lee del renglon de su nivel cuanto sube cada cosa
l3350:	defw l3350_fin,3350		;acbe   3350
	defb 08ch,020h,00eh,0c2h,010h,03ah	;acc2   RESTORE 4290:
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,048h,050h,028h,011h,029h,03ah	;acc8   FOR I=2 TO HP(0):
	defb 087h,020h,041h,028h,012h,029h,02ch,041h,028h,013h,029h,02ch,041h,028h,014h,029h,02ch,041h,028h,015h,029h,02ch,041h,028h	;acd6   READ A(1),A(2),A(3),A(4),A(5):
	defb 016h,029h,03ah	;acee
	defb 083h	;acf1   NEXT
	defb 000h
l3350_fin:

; Lo va diciendo
l3360:	defw l3360_fin,3360		;acf3   3360
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;acf7   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,04dh,041h,058h,048h,050h,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,012h	;ad00   PRINT#1,"MAXHPか゛ "+MID$(STR$(A(1)),2,2)+"あか゛った!"
	defb 029h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;ad18
	defb 000h
l3360_fin:
;     El MAXHP ha
;     subido!
l3370:	defw l3370_fin,3370		;ad29   3370
	defb 048h,050h,028h,018h,029h,0efh,048h,050h,028h,018h,029h,0f1h,041h,028h,012h,029h,03ah	;ad2d   HP(7)=HP(7)+A(1):
	defb 08dh,020h,00eh,006h,009h	;ad3e   GOSUB 2310
	defb 000h
l3370_fin:
l3380:	defw l3380_fin,3380		;ad44   3380
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;ad48   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,04dh,041h,058h,04dh,050h,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,013h	;ad51   PRINT#1,"MAXMPか゛ "+MID$(STR$(A(2)),2,2)+"あか゛った!"
	defb 029h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;ad69
	defb 000h
l3380_fin:
;     El MAXMP ha
;     subido!
l3390:	defw l3390_fin,3390		;ad7a   3390
	defb 048h,050h,028h,019h,029h,0efh,048h,050h,028h,019h,029h,0f1h,041h,028h,013h,029h,03ah	;ad7e   HP(8)=HP(8)+A(2):
	defb 08dh,020h,00eh,006h,009h	;ad8f   GOSUB 2310
	defb 000h
l3390_fin:
l3400:	defw l3400_fin,3400		;ad95   3400
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;ad99   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,0e1h,096h,0f7h,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,014h,029h,029h	;ada2   PRINT#1,"ちからか゛ "+MID$(STR$(A(3)),2,2)+"あか゛った!":
	defb 02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h,03ah	;adba
	defb 08dh,020h,00eh,006h,009h	;adc9   GOSUB 2310
	defb 000h
l3400_fin:
;     La fuerza ha
;     subido!
l3410:	defw l3410_fin,3410		;adcf   3410
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;add3   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,09dh,0eah,0deh,0f4h,09bh,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,015h	;addc   PRINT#1,"すは゛やさか゛ "+MID$(STR$(A(4)),2,2)+"あか゛った!"
	defb 029h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;adf4
	defb 000h
l3410_fin:
;     La rapidez ha
;     subido!

; Y si toca hechizo nuevo. La experiencia se queda en 10.283
l3420:	defw l3420_fin,3420		;ae05   3420
	defb 08bh,020h,041h,028h,016h,029h,0efh,011h,020h,0dah	;ae09   IF A(5)=0 THEN
	defb 020h,00eh,07ah,00dh	;ae13    3450
	defb 000h
l3420_fin:
l3430:	defw l3430_fin,3430		;ae18   3430
	defb 08dh,020h,00eh,006h,009h,03ah	;ae1c   GOSUB 2310:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;ae22   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,031h,0e2h,020h,095h,0eeh,0deh,094h,0e0h,021h,022h	;ae2b   PRINT#1,"し゛ゅもんを 1つ おほ゛えた!"
	defb 000h
l3430_fin:
;     Ha aprendido un hechizo!
l3440:	defw l3440_fin,3440		;ae42   3440
	defb 08bh,020h,048h,050h,028h,00fh,00ah,029h,0eeh,01ch,02bh,028h,020h,0dah	;ae46   IF HP(10)>10283 THEN
	defb 020h,048h,050h,028h,00fh,00ah,029h,0efh,01ch,02bh,028h	;ae54    HP(10)=10283
	defb 000h
l3440_fin:

; El ataque y la defensa suben con la fuerza y la rapidez
l3450:	defw l3450_fin,3450		;ae60   3450
	defb 042h,0efh,048h,050h,028h,016h,029h,0f2h,048h,050h,028h,014h,029h,03ah	;ae64   B=HP(5)-HP(3):
	defb 048h,050h,028h,014h,029h,0efh,048h,050h,028h,014h,029h,0f1h,041h,028h,014h,029h	;ae72   HP(3)=HP(3)+A(3)
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;ae83   3460
	defb 048h,050h,028h,016h,029h,0efh,048h,050h,028h,014h,029h,0f1h,042h,03ah	;ae87   HP(5)=HP(3)+B:
	defb 042h,0efh,048h,050h,028h,017h,029h,0f2h,048h,050h,028h,015h,029h	;ae95   B=HP(6)-HP(4)
	defb 000h
l3460_fin:
l3470:	defw l3470_fin,3470		;aea3   3470
	defb 048h,050h,028h,015h,029h,0efh,048h,050h,028h,015h,029h,0f1h,041h,028h,015h,029h,03ah	;aea7   HP(4)=HP(4)+A(4):
	defb 048h,050h,028h,017h,029h,0efh,048h,050h,028h,015h,029h,0f1h,042h	;aeb8   HP(6)=HP(4)+B
	defb 000h
l3470_fin:

; Repinta los numeros
l3480:	defw l3480_fin,3480		;aec6   3480
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00ah	;aeca   FOR I=0 TO 10
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;aed5   3490
	defb 0c2h,028h,00fh,0d2h,02ch,049h,0f3h,01ah,0f1h,00fh,014h,029h,03ah	;aed9   PSET(210,I*9+20):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,049h,029h,029h,02ch,013h,02ch,016h,029h	;aee6   PRINT#1,MID$(STR$(HP(I)),2,5)
	defb 000h
l3490_fin:
l3500:	defw l3500_fin,3500		;aefc   3500
	defb 083h,03ah	;af00   NEXT:
	defb 089h,020h,00eh,0eeh,00ch	;af02   GOTO 3310
	defb 000h
l3500_fin:

; Un hechizo en la pelea: si esta sellado no sale; los de ataque los aguanta el monstruo segun su A(6)
l3510:	defw l3510_fin,3510		;af08   3510   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c0h,0c0h,0b6h,0b2h,020h,0c9h,020h,0bch	;af0c   '●●●●●●●●●●   タタカイ ノ シ゛ュモン
	defb 0deh,0adh,0d3h,0ddh	;af24
	defb 000h
l3510_fin:
l3520:	defw l3520_fin,3520		;af29   3520
	defb 08bh,020h,045h,053h,0efh,012h,020h,0dah	;af2d   IF ES=1 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;af35    PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,0ech,093h,09ch,0deh,09ah,0f2h,0f7h,0fah	;af3f   PRINT#1,"しかし し゛ゅもんは ふうし゛こめられている!":
	defb 0e3h,092h,0f9h,021h,022h,03ah	;af57
	defb 089h,020h,00eh,0f2h,00dh	;af5d   GOTO 3570
	defb 000h
l3520_fin:
;     Pero sus hechizos estan sellados!
l3530:	defw l3530_fin,3530		;af63   3530
	defb 08bh,020h,051h,0efh,012h,020h,0f7h,020h,051h,0efh,017h,020h,0f7h,020h,051h,0efh,019h,020h,0dah	;af67   IF Q=1 OR Q=6 OR Q=8 THEN
	defb 020h,00eh,0e8h,00dh	;af7a    3560
	defb 000h
l3530_fin:
l3540:	defw l3540_fin,3540		;af7f   3540
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;af83   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,028h,017h,029h,0f0h,041h,020h,0dah	;af94   IF A(6)<A THEN
	defb 020h,00eh,0e8h,00dh	;af9e    3560
	defb 000h
l3540_fin:
l3550:	defw l3550_fin,3550		;afa3   3550
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;afa7   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,097h,096h,0e5h,096h,08fh,0e0h,021h,022h	;afb0   PRINT#1,"しかし し゛ゅもんは きかなかった!":
	defb 03ah	;afc8
	defb 089h,020h,00eh,0f2h,00dh	;afc9   GOTO 3570
	defb 000h
l3550_fin:
;     Pero el hechizo no ha hecho efecto!
l3560:	defw l3560_fin,3560		;afcf   3560
	defb 095h,020h,051h,020h,08dh,020h,00eh,042h,004h,02ch,00eh,086h,00bh,02ch,00eh,090h,00bh,02ch,00eh,09ah,00bh,02ch,00eh,0deh	;afd3   ON Q GOSUB 1090,2950,2960,2970,3550,1210,2980,2990
	defb 00dh,02ch,00eh,0bah,004h,02ch,00eh,0a4h,00bh,02ch,00eh,0aeh,00bh	;afeb
	defb 000h
l3560_fin:
l3570:	defw l3570_fin,3570		;aff9   3570
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;affd   FOR I=1 TO 200:
	defb 083h,03ah	;b008   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;b00a   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0fch,00dh	;b020   GOTO 3580
	defb 000h
l3570_fin:

; Turno del monstruo: si duerme, despierta una vez de cada cinco
l3580:	defw l3580_fin,3580		;b026   3580
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0c0h,0c0h,0b6h,0b2h	;b02a   '●●●●●●●●●●   テキ タタカイ
	defb 000h
l3580_fin:
l3590:	defw l3590_fin,3590		;b042   3590
	defb 08bh,020h,053h,057h,0efh,011h,020h,0dah	;b046   IF SW=0 THEN
	defb 020h,00eh,02eh,00eh	;b04e    3630
	defb 000h
l3590_fin:
l3600:	defw l3600_fin,3600		;b053   3600
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,029h,03ah	;b057   A=INT(RND(1)*5+1):
	defb 08bh,020h,041h,0efh,014h,020h,0dah	;b067   IF A=3 THEN
	defb 020h,00eh,01ah,00eh,020h	;b06e    3610 
	defb 03ah,0a1h,020h,00eh,024h,00eh	;b073   ELSE 3620
	defb 000h
l3600_fin:
l3610:	defw l3610_fin,3610		;b07a   3610
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b07e   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0f2h,086h,020h,09bh,0efh,09ch,0e0h,021h,022h,03ah	;b087   PRINT#1,M$+"は めを さました!":
	defb 053h,057h,0efh,011h,03ah	;b09b   SW=0:
	defb 089h,020h,00eh,09ch,00eh	;b0a0   GOTO 3740
	defb 000h
l3610_fin:
;     se ha despertado!
l3620:	defw l3620_fin,3620		;b0a6   3620
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b0aa   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;b0b3   PRINT#1,M$+"は ねむっている。":
	defb 089h,020h,00eh,09ch,00eh	;b0c6   GOTO 3740
	defb 000h
l3620_fin:
;     esta durmiendo.

; Si sabe un hechizo, lo usa una vez de cada tres
l3630:	defw l3630_fin,3630		;b0cc   3630
	defb 08bh,020h,041h,028h,018h,029h,0eeh,011h,020h,0dah	;b0d0   IF A(7)>0 THEN
	defb 020h,041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;b0da    A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;b0eb   IF A=2 THEN
	defb 020h,00eh,06eh,00fh	;b0f2    3950
	defb 000h
l3630_fin:

; Puede escaparse, segun su A(5)
l3640:	defw l3640_fin,3640		;b0f7   3640
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;b0fb   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,028h,016h,029h,0f0h,041h,020h,0dah	;b10c   IF A(5)<A THEN
	defb 020h,00eh,060h,00eh	;b116    3680
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;b11b   3650
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b11f   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0e6h,099h,0deh,0e0h,0deh,09ch,0e0h,021h,021h,022h	;b128   PRINT#1,M$+"は にけ゛た゛した!!"
	defb 000h
l3650_fin:
;     se ha escapado!
l3660:	defw l3660_fin,3660		;b13d   3660
	defb 05fh,053h,04fh,055h,054h,028h,00fh,015h,029h,03ah	;b141   _SOUT(21):
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h	;b14b   LINE(57,55)-(104,106),0,BF
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;b161   3670
	defb 08dh,020h,00eh,056h,009h,03ah	;b165   GOSUB 2390:
	defb 05fh,053h,04fh,055h,054h,028h,015h,029h,03ah	;b16b   _SOUT(4):
	defb 089h,020h,00eh,0eeh,00ch	;b174   GOTO 3310
	defb 000h
l3670_fin:

; Ataca, y falla una vez de cada diez
l3680:	defw l3680_fin,3680		;b17a   3680
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b17e   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;b187   PRINT#1,M$+"の こうけ゛き!"
	defb 000h
l3680_fin:
;     ataca!
l3690:	defw l3690_fin,3690		;b199   3690
	defb 05fh,053h,04fh,055h,054h,028h,00fh,019h,029h	;b19d   _SOUT(25)
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;b1a7   3700
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;b1ab   FOR I=1 TO 100:
	defb 083h	;b1b6   NEXT
	defb 000h
l3700_fin:
l3710:	defw l3710_fin,3710		;b1b8   3710
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;b1bc   S=INT(RND(1)*10+1):
	defb 08bh,020h,053h,0efh,016h,020h,0dah	;b1cd   IF S=5 THEN
	defb 020h,00eh,088h,00eh,020h	;b1d4    3720 
	defb 03ah,0a1h,020h,00eh,0a6h,00eh	;b1d9   ELSE 3750
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;b1e0   3720
	defb 05fh,053h,04fh,055h,054h,028h,00fh,014h,029h	;b1e4   _SOUT(20)
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;b1ee   3730
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b1f2   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0d0h,0bdh,021h,022h,03ah	;b1fb   PRINT#1,"ミス!":
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;b205   PSET(22,185):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0c0h,0deh,0d2h,0b0h,0bch,0deh,086h,020h,093h,099h,0e5h,092h,021h	;b20e   PRINT#1,NA$+"は タ゛メーシ゛を うけない!"
	defb 022h	;b226
	defb 000h
l3730_fin:
;     Falla!
;     no recibe danio!
l3740:	defw l3740_fin,3740		;b228   3740
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;b22c   FOR I=1 TO 200:
	defb 083h,03ah	;b237   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;b239   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,06eh,00ah	;b24f   GOTO 2670
	defb 000h
l3740_fin:

; El danio del monstruo, con la misma cuenta que en el campo
l3750:	defw l3750_fin,3750		;b255   3750
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,0f4h,00fh,00ah,03ah	;b259   A=INT(RND(1)*5+10)/10:
	defb 044h,0efh,0ffh,085h,028h,028h,028h,041h,028h,013h,029h,0f1h,041h,028h,015h,029h,029h,0f4h,01dh,040h,060h,000h,000h,029h	;b26d   D=INT(((A(2)+A(4))/.6)/A-(HP(6)+HP(4)*.8))
	defb 0f4h,041h,0f2h,028h,048h,050h,028h,017h,029h,0f1h,048h,050h,028h,015h,029h,0f3h,01dh,040h,080h,000h,000h,029h,029h	;b285
	defb 000h
l3750_fin:

; El danio que hace: (ataque + rapidez) / 0,6, entre 1,0 a 1,4, menos la defensa y 0,8 veces la rapidez del heroe
l3760:	defw l3760_fin,3760		;b29d   3760
	defb 08bh,020h,044h,0f0h,012h,020h,0dah	;b2a1   IF D<1 THEN
	defb 020h,044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,041h,028h,015h,029h,0f1h,013h,029h	;b2a8    D=INT(RND(1)*A(4)+2)
	defb 000h
l3760_fin:

; Lo dice y la pantalla tiembla (SET ADJUST)
l3770:	defw l3770_fin,3770		;b2bc   3770
	defb 05fh,053h,04fh,055h,054h,028h,00fh,017h,029h	;b2c0   _SOUT(23)
	defb 000h
l3770_fin:
l3780:	defw l3780_fin,3780		;b2ca   3780
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b2ce   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e6h,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,044h,029h,02ch,013h,02ch	;b2d7   PRINT#1,NA$+"に "+MID$(STR$(D),2,3)+"のタ゛メーシ゛!"
	defb 014h,029h,0f1h,022h,0e9h,0c0h,0deh,0d2h,0b0h,0bch,0deh,021h,022h	;b2ef
	defb 000h
l3780_fin:
;     (particula: a)
;     de danio!
l3790:	defw l3790_fin,3790		;b2fd   3790
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,015h,03ah	;b301   FOR J=0 TO 4:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;b30b   SETADJUST(J,2):
	defb 083h	;b318   NEXT
	defb 000h
l3790_fin:
l3800:	defw l3800_fin,3800		;b31a   3800
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h,03ah	;b31e   FOR I=0 TO 2:
	defb 082h,020h,04ah,0efh,015h,020h,0d9h,020h,0f2h,015h,020h,0dch,0f2h,012h,03ah	;b328   FOR J=4 TO -4 STEP-1:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;b337   SETADJUST(J,2):
	defb 083h	;b344   NEXT
	defb 000h
l3800_fin:

; La pantalla vuelve a su sitio
l3810:	defw l3810_fin,3810		;b346   3810
	defb 082h,020h,04ah,0efh,0f2h,015h,020h,0d9h,020h,011h,03ah	;b34a   FOR J=-4 TO 0:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;b355   SETADJUST(J,2):
	defb 083h,020h,04ah,02ch,049h	;b362   NEXT J,I
	defb 000h
l3810_fin:
l3820:	defw l3820_fin,3820		;b368   3820
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;b36c   LINE(11,161)-(249,199),0,BF
	defb 000h
l3820_fin:

; Quita los HP
l3830:	defw l3830_fin,3830		;b382   3830
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f2h,044h,03ah	;b386   HP(1)=HP(1)-D:
	defb 08bh,020h,048h,050h,028h,012h,029h,0f0h,012h,020h,0dah	;b394   IF HP(1)<1 THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,011h	;b39f    HP(1)=0
	defb 000h
l3830_fin:
l3840:	defw l3840_fin,3840		;b3a8   3840
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;b3ac   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;b3b5   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;b3cd
	defb 000h
l3840_fin:
l3850:	defw l3850_fin,3850		;b3d4   3850
	defb 08bh,020h,048h,050h,028h,012h,029h,0efh,011h,020h,0dah	;b3d8   IF HP(1)=0 THEN
	defb 020h,00eh,014h,00fh,020h	;b3e3    3860 
	defb 03ah,0a1h,020h,00eh,06eh,00ah	;b3e8   ELSE 2670
	defb 000h
l3850_fin:

; Muerto: se pierde la mitad del dinero y se recuperan los HP, no los MP
l3860:	defw l3860_fin,3860		;b3ef   3860
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;b3f3   LINE(11,161)-(249,199),0,BF:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b409   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,09ch,0e6h,0efh,09ch,0e0h,0a1h,022h	;b412   PRINT#1,NA$+"は しにました。"
	defb 000h
l3860_fin:
;     ha muerto.
l3870:	defw l3870_fin,3870		;b425   3870
	defb 08dh,020h,00eh,056h,009h	;b429   GOSUB 2390
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;b42f   3880
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;b433   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;b44b
	defb 020h,00eh,032h,00fh,020h	;b454    3890 
	defb 03ah,0a1h,020h,00eh,028h,00fh	;b459   ELSE 3880
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;b460   3890
	defb 0afh,028h,00fh,037h,02ch,00fh,037h,029h,0f2h,028h,00fh,06ch,02ch,00fh,07ah,029h,02ch,011h,02ch,042h,046h	;b464   LINE(55,55)-(108,122),0,BF
	defb 000h
l3890_fin:
l3900:	defw l3900_fin,3900		;b47a   3900
	defb 048h,050h,028h,01ah,029h,0efh,0ffh,085h,028h,048h,050h,028h,01ah,029h,0f4h,013h,029h,03ah	;b47e   HP(9)=INT(HP(9)/2):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;b490   HP(1)=HP(7)
	defb 000h
l3900_fin:

; Repinta y lo lleva al ultimo pueblo donde se guardo
l3910:	defw l3910_fin,3910		;b49c   3910
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;b4a0   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;b4a9   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;b4c1
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;b4c8   3920
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;b4cc   PSET(210,101):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h	;b4d5   PRINT#1,USING"&   &";MID$(STR$(HP(9)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;b4ed
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;b4f4   3930
	defb 08bh,020h,047h,058h,0efh,00ch,05eh,0d8h,020h,0dah	;b4f8   IF GX=&HD85E THEN
	defb 020h,042h,024h,0efh,022h,031h,022h,020h	;b502    B$="1" 
	defb 03ah,0a1h,020h,08bh,020h,047h,058h,0efh,00ch,064h,0d4h,020h,0dah	;b50a   ELSE IF GX=&HD464 THEN
	defb 020h,042h,024h,0efh,022h,032h,022h,020h	;b517    B$="2" 
	defb 03ah,0a1h,020h,042h,024h,0efh,022h,033h,022h	;b51f   ELSE B$="3"
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;b529   3940
	defb 041h,024h,0efh,022h,04dh,041h,054h,049h,022h,0f1h,042h,024h,03ah	;b52d   A$="MATI"+B$:
	defb 089h,020h,00eh,09eh,007h	;b53a   GOTO 1950
	defb 000h
l3940_fin:

; El monstruo dice su hechizo (con un 8, uno cualquiera)
l3950:	defw l3950_fin,3950		;b540   3950
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0c0h,0c0h,0b6h,0b2h,020h	;b544   '●●●●●●●●●●   テキ タタカイ シ゛ュモン
	defb 0bch,0deh,0adh,0d3h,0ddh	;b55c
	defb 000h
l3950_fin:
l3960:	defw l3960_fin,3960		;b562   3960
	defb 08bh,020h,041h,028h,018h,029h,0efh,019h,020h,0dah	;b566   IF A(7)=8 THEN
	defb 020h,041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,018h,0f1h,012h,029h,020h	;b570    A=INT(RND(1)*7+1) 
	defb 03ah,0a1h,020h,041h,0efh,041h,028h,018h,029h	;b581   ELSE A=A(7)
	defb 000h
l3960_fin:
l3970:	defw l3970_fin,3970		;b58b   3970
	defb 08ch,020h,00eh,0a4h,010h,03ah	;b58f   RESTORE 4260:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,041h,03ah	;b595   FOR I=1 TO A:
	defb 087h,020h,041h,024h,03ah	;b59f   READ A$:
	defb 083h	;b5a4   NEXT
	defb 000h
l3970_fin:
l3980:	defw l3980_fin,3980		;b5a6   3980
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b5aa   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,022h,0f1h,041h,024h,0f1h,022h,086h,020h,0e4h,0e5h,094h,0e0h,021h,022h	;b5b3   PRINT#1,M$+"は "+A$+"を となえた!"
	defb 000h
l3980_fin:
;     (particula: el sujeto)
;     es el hechizo que lanza!
l3990:	defw l3990_fin,3990		;b5cc   3990
	defb 08dh,020h,00eh,072h,010h	;b5d0   GOSUB 4210
	defb 000h
l3990_fin:

; Sellado no sale; y si no, falla una vez de cada tres
l4000:	defw l4000_fin,4000		;b5d6   4000
	defb 08bh,020h,053h,045h,0efh,012h,020h,0dah	;b5da   IF SE=1 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b5e2    PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,0ech,093h,09ch,0deh,09ah,0f2h,0f7h,0fah	;b5ec   PRINT#1,"しかし し゛ゅもんは ふうし゛こめられている!":
	defb 0e3h,092h,0f9h,021h,022h,03ah	;b604
	defb 089h,020h,00eh,09ch,00eh	;b60a   GOTO 3740
	defb 000h
l4000_fin:
;     Pero sus hechizos estan sellados!
l4010:	defw l4010_fin,4010		;b610   4010
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;b614   A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;b624   IF A=2 THEN
	defb 020h,00eh,0beh,00fh	;b62b    4030
	defb 000h
l4010_fin:
l4020:	defw l4020_fin,4020		;b630   4020
	defb 095h,020h,041h,028h,018h,029h,020h,089h,020h,00eh,0c8h,00fh,02ch,00eh,0d2h,00fh,02ch,00eh,0dch,00fh,02ch,00eh,0e6h,00fh	;b634   ON A(7) GOTO 4040,4050,4060,4070,4080,4110,4120
	defb 02ch,00eh,0f0h,00fh,02ch,00eh,00eh,010h,02ch,00eh,018h,010h	;b64c
	defb 000h
l4020_fin:
l4030:	defw l4030_fin,4030		;b659   4030
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b65d   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,097h,096h,0e5h,096h,08fh,0e0h,021h,022h	;b666   PRINT#1,"しかし し゛ゅもんは きかなかった!":
	defb 03ah	;b67e
	defb 089h,020h,00eh,09ch,00eh	;b67f   GOTO 3740
	defb 000h
l4030_fin:
;     Pero el hechizo no ha hecho efecto!

; Gerom: de 6 a 13 de danio
l4040:	defw l4040_fin,4040		;b685   4040
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,019h,0f1h,017h,029h,03ah	;b689   D=INT(RND(1)*8+6):
	defb 089h,020h,00eh,0bah,00eh	;b699   GOTO 3770
	defb 000h
l4040_fin:

; Paramuria: el heroe se duerme
l4050:	defw l4050_fin,4050		;b69f   4050
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b6a3   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,020h,09ch,0efh,08fh,0e0h,021h,022h,03ah	;b6ac   PRINT#1,NA$+"は ねむって しまった!":
	defb 057h,053h,0efh,012h,03ah	;b6c3   WS=1:
	defb 089h,020h,00eh,09ch,00eh	;b6c8   GOTO 3740
	defb 000h
l4050_fin:
;     se ha quedado dormido!

; Sarusuto: el heroe no puede usar hechizos en esta pelea
l4060:	defw l4060_fin,4060		;b6ce   4060
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b6d2   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,0ech,093h,09ch,0deh,09ah,0f2h	;b6db   PRINT#1,NA$+"の し゛ゅもんを ふうし゛こめた!":
	defb 0e0h,021h,022h,03ah	;b6f3
	defb 045h,053h,0efh,012h,03ah	;b6f7   ES=1:
	defb 089h,020h,00eh,09ch,00eh	;b6fc   GOTO 3740
	defb 000h
l4060_fin:
;     se ha quedado sin hechizos!

; Geroriam: de 31 a 55 de danio
l4070:	defw l4070_fin,4070		;b702   4070
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,019h,0f1h,00fh,01fh,029h,03ah	;b706   D=INT(RND(1)*25+31):
	defb 089h,020h,00eh,0bah,00eh	;b718   GOTO 3770
	defb 000h
l4070_fin:

; Takiomiria: su ataque por 1,5, solo una vez
l4080:	defw l4080_fin,4080		;b71e   4080
	defb 08bh,020h,054h,04bh,0efh,012h,020h,0dah	;b722   IF TK=1 THEN
	defb 020h,00eh,0beh,00fh	;b72a    4030
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;b72f   4090
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b733   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0f8h,08eh,098h,096h,0deh,020h,091h,096h,0deh	;b73c   PRINT#1,M$+"の こうけ゛きりょくか゛ あか゛った!"
	defb 08fh,0e0h,021h,022h	;b754
	defb 000h
l4090_fin:
;     tiene mas fuerza de ataque!

; Takiomiria: por 2 el ataque del monstruo
l4100:	defw l4100_fin,4100		;b759   4100
	defb 041h,028h,013h,029h,0efh,041h,028h,013h,029h,0f3h,013h,03ah	;b75d   A(2)=A(2)*2:
	defb 054h,04bh,0efh,012h,03ah	;b769   TK=1:
	defb 089h,020h,00eh,09ch,00eh	;b76e   GOTO 3740
	defb 000h
l4100_fin:

; Fire: de 1 a 80 de danio
l4110:	defw l4110_fin,4110		;b774   4110
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;b778   D=INT(RND(1)*80+1):
	defb 089h,020h,00eh,0bah,00eh	;b789   GOTO 3770
	defb 000h
l4110_fin:

; Drain: quita de 1 a 50 monedas
l4120:	defw l4120_fin,4120		;b78f   4120
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,032h,0f1h,012h,029h	;b793   A=INT(RND(1)*50+1)
	defb 000h
l4120_fin:
l4130:	defw l4130_fin,4130		;b7a4   4130
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b7a8   PSET(22,175):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,047h,04ch,096h,0deh,020h	;b7b1   PRINT#1,MID$(STR$(A),2,2)+"GLか゛ くた゛けちった!"
	defb 098h,0e0h,0deh,099h,0e1h,08fh,0e0h,021h,022h	;b7c9
	defb 000h
l4130_fin:
;     GL desaparecen.
l4140:	defw l4140_fin,4140		;b7d3   4140
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f2h,041h,03ah	;b7d7   HP(9)=HP(9)-A:
	defb 08bh,020h,048h,050h,028h,01ah,029h,0f0h,011h,020h,0dah	;b7e5   IF HP(9)<0 THEN
	defb 020h,048h,050h,028h,01ah,029h,0efh,011h	;b7f0    HP(9)=0
	defb 000h
l4140_fin:
l4150:	defw l4150_fin,4150		;b7f9   4150
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;b7fd   PSET(210,101):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h	;b806   PRINT#1,USING"&   &";MID$(STR$(HP(9)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;b81e
	defb 089h,020h,00eh,09ch,00eh	;b825   GOTO 3740
	defb 000h
l4150_fin:

; Al mapa
l4160:	defw l4160_fin,4160		;b82b   4160
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0d8h,0c0h,0b0h,0ddh,020h,0d2h,0b2h,0ddh	;b82f   '●●●●●●●●●●   リターン メイン
	defb 000h
l4160_fin:
l4170:	defw l4170_fin,4170		;b848   4170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;b84c   FOR I=1 TO 50:
	defb 083h	;b857   NEXT
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;b859   4180
	defb 089h,020h,00eh,078h,000h	;b85d   GOTO 120
	defb 000h
l4180_fin:

; Un respiro entre movimientos del cursor
l4190:	defw l4190_fin,4190		;b863   4190   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,04fh,055h,04eh,044h	;b867   '●●●●●●●●●   SOUND
	defb 000h
l4190_fin:
l4200:	defw l4200_fin,4200		;b87c   4200
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;b880   FOR I=1 TO 15:
	defb 083h,03ah	;b88b   NEXT:
	defb 08eh	;b88d   RETURN
	defb 000h
l4200_fin:

; El destello de los hechizos: el fondo entre blanco y rojo
l4210:	defw l4210_fin,4210		;b88f   4210
	defb 05fh,053h,04fh,055h,054h,028h,00fh,011h,029h	;b893   _SOUT(17)
	defb 000h
l4210_fin:
l4220:	defw l4220_fin,4220		;b89d   4220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,014h	;b8a1   FOR I=1 TO 20
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;b8ac   4230
	defb 0bdh,0efh,028h,011h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;b8b0   COLOR=(0,7,7,7):
	defb 0bdh,0efh,028h,011h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;b8bc   COLOR=(0,7,0,0):
	defb 083h,020h,049h,03ah	;b8c8   NEXT I:
	defb 0bdh,0efh,028h,011h,02ch,011h,02ch,011h,02ch,011h,029h	;b8cc   COLOR=(0,0,0,0)
	defb 000h
l4230_fin:
l4240:	defw l4240_fin,4240		;b8d8   4240
	defb 08eh	;b8dc   RETURN
	defb 000h
l4240_fin:

; Los datos
l4250:	defw l4250_fin,4250		;b8de   4250   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,044h,041h,054h,041h,020h,050h,04fh,04fh,04ch	;b8e2   '●●●●●●●●●   DATA POOL
	defb 000h
l4250_fin:

; Los hechizos de los monstruos
l4260:	defw l4260_fin,4260		;b8fb   4260
	defb 084h,020h,0b9h,0deh,0dbh,0d1h,02ch,0cah,0dfh,0d7h,0d1h,0d8h,0b1h,02ch,0bbh,0d9h,0bdh,0c4h,02ch,0b9h,0deh,0dbh,0d8h,0b1h	;b8ff   DATA ケ゛ロム,ハ゜ラムリア,サルスト,ケ゛ロリアム,タキオミリア,ファイヤー,ト゛レイン
	defb 0d1h,02ch,0c0h,0b7h,0b5h,0d0h,0d8h,0b1h,02ch,0cch,0a7h,0b2h,0d4h,0b0h,02ch,0c4h,0deh,0dah,0b2h,0ddh	;b917
	defb 000h
l4260_fin:
;     Gerom
;     Paramuria
;     Sarusuto
;     Geroriam
;     Takiomiria
;     Fire
;     Drain

; Cave slime, Pluto, Mam y blue killer
l4270:	defw l4270_fin,4270		;b92c   4270
	defb 084h,020h,030h,02ch,030h,02ch,031h,02ch,0b9h,0b0h,0cch,0deh,0bdh,0d7h,0b2h,0d1h,02ch,036h,030h,02ch,034h,030h,02ch,032h	;b930   DATA 0,0,1,ケーフ゛スライム,60,40,20,22,4,40,2,48,22, 0,26,1,フ゜ルトー,66,42,21,23,1,30,6,53,24, 48,0,1,マーム,63,45,19,20,1,50,0,60,27, 48,26,1,フ゛ルーキラー,70,44,20,20,1,10,0,57,28
	defb 030h,02ch,032h,032h,02ch,034h,02ch,034h,030h,02ch,032h,02ch,034h,038h,02ch,032h,032h,02ch,020h,030h,02ch,032h,036h,02ch	;b948
	defb 031h,02ch,0cch,0dfh,0d9h,0c4h,0b0h,02ch,036h,036h,02ch,034h,032h,02ch,032h,031h,02ch,032h,033h,02ch,031h,02ch,033h,030h	;b960
	defb 02ch,036h,02ch,035h,033h,02ch,032h,034h,02ch,020h,034h,038h,02ch,030h,02ch,031h,02ch,0cfh,0b0h,0d1h,02ch,036h,033h,02ch	;b978
	defb 034h,035h,02ch,031h,039h,02ch,032h,030h,02ch,031h,02ch,035h,030h,02ch,030h,02ch,036h,030h,02ch,032h,037h,02ch,020h,034h	;b990
	defb 038h,02ch,032h,036h,02ch,031h,02ch,0cch,0deh,0d9h,0b0h,0b7h,0d7h,0b0h,02ch,037h,030h,02ch,034h,034h,02ch,032h,030h,02ch	;b9a8
	defb 032h,030h,02ch,031h,02ch,031h,030h,02ch,030h,02ch,035h,037h,02ch,032h,038h	;b9c0
	defb 000h
l4270_fin:
;     Limo de las cuevas
;     Pluton
;     Mam
;     Asesino azul

; Jason: 150 HP y el hechizo Geroriam
l4280:	defw l4280_fin,4280		;b9d0   4280
	defb 084h,020h,039h,036h,02ch,030h,02ch,030h,02ch,0bch,0deh,0aah,0b2h,0bfh,0ddh,02ch,031h,035h,030h,02ch,035h,034h,02ch,032h	;b9d4   DATA 96,0,0,シ゛ェイソン,150,54,22,23,0,85,4,128,49
	defb 032h,02ch,032h,033h,02ch,030h,02ch,038h,035h,02ch,034h,02ch,031h,032h,038h,02ch,034h,039h	;b9ec
	defb 000h
l4280_fin:
;     Jason

; Lo que sube en cada nivel, del 2 al 30: HP, MP, fuerza, rapidez y si se aprende hechizo
l4290:	defw l4290_fin,4290		;b9ff   4290
	defb 084h,020h,034h,02ch,034h,02ch,032h,02ch,032h,02ch,031h,02ch,020h,035h,02ch,035h,02ch,032h,02ch,031h,02ch,030h,02ch,020h	;ba03   DATA 4,4,2,2,1, 5,5,2,1,0, 4,6,1,2,1, 7,6,3,2,0, 12,4,4,1,1, 6,10,2,2,0, 8,4,3,3,0, 9,2,5,5,1, 3,4,7,1,0, 1,6,3,2,0, 5,4,4,4,0, 13,3,3,6,0, 7,1,2,3,1
	defb 034h,02ch,036h,02ch,031h,02ch,032h,02ch,031h,02ch,020h,037h,02ch,036h,02ch,033h,02ch,032h,02ch,030h,02ch,020h,031h,032h	;ba1b
	defb 02ch,034h,02ch,034h,02ch,031h,02ch,031h,02ch,020h,036h,02ch,031h,030h,02ch,032h,02ch,032h,02ch,030h,02ch,020h,038h,02ch	;ba33
	defb 034h,02ch,033h,02ch,033h,02ch,030h,02ch,020h,039h,02ch,032h,02ch,035h,02ch,035h,02ch,031h,02ch,020h,033h,02ch,034h,02ch	;ba4b
	defb 037h,02ch,031h,02ch,030h,02ch,020h,031h,02ch,036h,02ch,033h,02ch,032h,02ch,030h,02ch,020h,035h,02ch,034h,02ch,034h,02ch	;ba63
	defb 034h,02ch,030h,02ch,020h,031h,033h,02ch,033h,02ch,033h,02ch,036h,02ch,030h,02ch,020h,037h,02ch,031h,02ch,032h,02ch,033h	;ba7b
	defb 02ch,031h	;ba93
	defb 000h
l4290_fin:
l4300:	defw l4300_fin,4300		;ba96   4300
	defb 084h,020h,035h,02ch,035h,02ch,034h,02ch,037h,02ch,030h,02ch,020h,039h,02ch,037h,02ch,031h,02ch,031h,02ch,030h,02ch,020h	;ba9a   DATA 5,5,4,7,0, 9,7,1,1,0, 10,9,5,2,1, 20,5,7,1,0, 30,5,8,1,0, 1,13,2,4,0, 6,5,4,2,1, 10,1,1,3,0, 10,6,1,1,0, 20,9,1,3,0, 19,9,1,3,1, 3,5,1,1,0
	defb 031h,030h,02ch,039h,02ch,035h,02ch,032h,02ch,031h,02ch,020h,032h,030h,02ch,035h,02ch,037h,02ch,031h,02ch,030h,02ch,020h	;bab2
	defb 033h,030h,02ch,035h,02ch,038h,02ch,031h,02ch,030h,02ch,020h,031h,02ch,031h,033h,02ch,032h,02ch,034h,02ch,030h,02ch,020h	;baca
	defb 036h,02ch,035h,02ch,034h,02ch,032h,02ch,031h,02ch,020h,031h,030h,02ch,031h,02ch,031h,02ch,033h,02ch,030h,02ch,020h,031h	;bae2
	defb 030h,02ch,036h,02ch,031h,02ch,031h,02ch,030h,02ch,020h,032h,030h,02ch,039h,02ch,031h,02ch,033h,02ch,030h,02ch,020h,031h	;bafa
	defb 039h,02ch,039h,02ch,031h,02ch,033h,02ch,031h,02ch,020h,033h,02ch,035h,02ch,031h,02ch,031h,02ch,030h	;bb12
	defb 000h
l4300_fin:
l4310:	defw l4310_fin,4310		;bb27   4310
	defb 084h,020h,033h,02ch,036h,02ch,031h,02ch,031h,02ch,030h,02ch,020h,033h,02ch,037h,02ch,031h,02ch,031h,02ch,030h,02ch,020h	;bb2b   DATA 3,6,1,1,0, 3,7,1,1,0, 3,8,1,1,0, 3,9,1,1,0
	defb 033h,02ch,038h,02ch,031h,02ch,031h,02ch,030h,02ch,020h,033h,02ch,039h,02ch,031h,02ch,031h,02ch,030h	;bb43
	defb 000h
l4310_fin:

; No hay mas lineas
	defw 00000h		;bb58

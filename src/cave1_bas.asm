; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - CAVE1.BAS: la cueva del suroeste, 407 lineas
; Es el fichero CAVE1.BAS. El mismo programa, solo en texto: src/cave1.bas. Generado por tools/programa.py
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


; La cueva del suroeste (dos plantas): el orbe magico
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0c2h,020h,031h	;8005   '●●●●     ト゛ウクツ 1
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
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0f0h,0eeh,012h,020h,0dah	;813a   IF PEEK(&HDA00)<>1 THEN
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

; La entrada; y una pared de D184 que en el fichero viene de otra clase
l130:	defw l130_fin,130		;817b   130
	defb 058h,059h,0efh,00ch,04eh,0d0h,03ah	;817f   XY=&HD04E:
	defb 098h,020h,00ch,084h,0d1h,02ch,013h	;8186   POKE &HD184,2
	defb 000h
l130_fin:

; Ventana vacia
l140:	defw l140_fin,140		;818e   140
	defb 0afh,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,02ch,042h,046h,03ah	;8192   LINE(26,26)-(137,137),0,BF:
	defb 042h,054h,0efh,011h	;81a8   BT=0
	defb 000h
l140_fin:

; Prepara el marco de la bolsa y ensenia la ventana
l145:	defw l145_fin,145		;81ad   145
	defb 08dh,020h,00eh,0f8h,007h	;81b1   GOSUB 2040
	defb 000h
l145_fin:

; Con ESC apretado al entrar, se aparece en la segunda planta al lado del cofre del orbe
l150:	defw l150_fin,150		;81b7   150
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,01bh,029h,020h,0dah	;81bb   IF INKEY$=CHR$(27) THEN
	defb 020h,058h,059h,0efh,00ch,036h,0d4h	;81c7    XY=&HD436
	defb 000h
l150_fin:

; Los monstruos de esta cueva a la pagina 3
l160:	defw l160_fin,160		;81cf   160
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;81d3   SETPAGE,3:
	defb 0cfh,022h,04dh,04fh,04eh,053h,054h,045h,052h,032h,02eh,044h,041h,054h,022h,02ch,053h,03ah	;81db   BLOAD"MONSTER2.DAT",S:
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;81ed   SETPAGE,0
	defb 000h
l160_fin:

; Pinta las 7 x 7 casillas de alrededor
l170:	defw l170_fin,170		;81f5   170
	defb 058h,0efh,00fh,01ah,03ah	;81f9   X=26:
	defb 059h,0efh,00fh,030h,03ah	;81fe   Y=48:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,04eh	;8203   MP=XY-78
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;820c   180
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,018h,03ah	;8210   FOR J=1 TO 7:
	defb 082h,020h,049h,0efh,04dh,050h,020h,0d9h,020h,04dh,050h,0f1h,017h,03ah	;821a   FOR I=MP TO MP+6:
	defb 041h,0efh,0ffh,097h,028h,049h,029h	;8228   A=PEEK(I)
	defb 000h
l180_fin:
l190:	defw l190_fin,190		;8230   190
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,01fh,029h	;8234   COPY (A*16,16)-(A*16+15,31),2 TO (X,Y),2
	defb 02ch,013h,020h,0d9h,020h,028h,058h,02ch,059h,029h,02ch,013h	;824c
	defb 000h
l190_fin:
l200:	defw l200_fin,200		;8259   200
	defb 058h,0efh,058h,0f1h,00fh,010h,03ah	;825d   X=X+16:
	defb 083h,03ah	;8264   NEXT:
	defb 04dh,050h,0efh,04dh,050h,0f1h,00fh,019h,03ah	;8266   MP=MP+25:
	defb 058h,0efh,00fh,01ah,03ah	;826f   X=26:
	defb 059h,0efh,059h,0f1h,00fh,010h,03ah	;8274   Y=Y+16:
	defb 083h	;827b   NEXT
	defb 000h
l200_fin:

; Prepara el marco de la bolsa y ensenia la ventana
l220:	defw l220_fin,220		;827d   220
	defb 0d6h,028h,00fh,01ah,02ch,00fh,030h,029h,0f2h,028h,00fh,089h,02ch,00fh,09fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,01ah	;8281   COPY(26,48)-(137,159),2 TO (26,26),0:
	defb 02ch,00fh,01ah,029h,02ch,011h,03ah	;8299
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;82a0   A=RND(-TIME)
	defb 000h
l220_fin:

; Si se acaba de llegar, su musica: la 4 en las cuevas y la 5 en el castillo
l230:	defw l230_fin,230		;82a9   230
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0f0h,0eeh,012h,020h,0dah	;82ad   IF PEEK(&HDA00)<>1 THEN
	defb 020h,05fh,053h,04fh,055h,054h,028h,015h,029h,03ah	;82bb    _SOUT(4):
	defb 098h,020h,00ch,000h,0dah,02ch,012h	;82c5   POKE &HDA00,1
	defb 000h
l230_fin:

; El heroe: dos sprites, y otro con la espada si se lleva alguna
l240:	defw l240_fin,240		;82cd   240
	defb 0b3h,0c7h,020h,014h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;82d1   PUTSPRITE 3,(74,72):
	defb 0b3h,0c7h,020h,015h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;82de   PUTSPRITE 4,(74,72)
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;82eb   250
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0eeh,011h,020h,0dah	;82ef   IF HP(11)>0 THEN
	defb 020h,0b3h,0c7h,020h,013h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;82fb    PUTSPRITE 2,(74,72):
	defb 089h,020h,00eh,018h,001h,020h	;8309   GOTO 280 
	defb 03ah,0a1h,020h,00eh,018h,001h	;830f   ELSE 280
	defb 000h
l250_fin:

; Con un numero de casilla de 7 en adelante se esta en una entrada
l260:	defw l260_fin,260		;8316   260
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,043h,052h,04fh,04fh,04ch	;831a   '●●●●●●●●●●●   SCROOL
	defb 000h
l260_fin:

; De 5 en adelante es una puerta
l270:	defw l270_fin,270		;8332   270
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0eeh,015h,020h,0dah	;8336   IF PEEK(XY)>4 THEN
	defb 020h,00eh,0e0h,001h	;8342    480
	defb 000h
l270_fin:

; Espera un movimiento, o el boton para el menu
l280:	defw l280_fin,280		;8347   280
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;834b   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;835b   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8362    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,012h,002h,020h	;8374    530 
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
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,01fh,029h	;8420   COPY (A*16,16)-(A*16+15,31),2 TO (X,56),2:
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
	defb 089h,020h,00eh,0feh,001h	;847c   GOTO 510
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
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,01fh,029h	;84f2   COPY (A*16,16)-(A*16+15,31),2 TO (122,I*16+56),2:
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
	defb 089h,020h,00eh,0feh,001h	;8555   GOTO 510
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
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,01fh,029h	;85d3   COPY (A*16,16)-(A*16+15,31),2 TO (X,152),2:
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
	defb 089h,020h,00eh,0feh,001h	;862f   GOTO 510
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
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,01fh,029h	;86a4   COPY (A*16,16)-(A*16+15,31),2 TO (26,I*16+56),2:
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
	defb 089h,020h,00eh,0feh,001h	;8707   GOTO 510
	defb 000h
l450_fin:

; Por las paredes no se pasa
l460:	defw l460_fin,460		;870d   460   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0b2h,0c4h,0deh,0b3h,020h,0cah,0ddh	;8711   '●●●●●●●●●●●   イト゛ウ ハンテイ
	defb 0c3h,0b2h	;8729
	defb 000h
l460_fin:
l470:	defw l470_fin,470		;872c   470
	defb 08bh,020h,041h,0efh,013h,020h,0f7h,020h,041h,0efh,014h,020h,0dah	;8730   IF A=2 OR A=3 THEN
	defb 020h,08eh,020h,00eh,018h,001h,020h	;873d    RETURN 280 
	defb 03ah,0a1h,020h,08eh	;8744   ELSE RETURN
	defb 000h
l470_fin:

; El arco negro (6) baja a la planta siguiente, que esta 625 bytes mas adelante; el verde (5) sube, y el de la entrada saca al campo
l480:	defw l480_fin,480		;8749   480
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,017h,020h,0dah	;874d   IF PEEK(XY)=6 THEN
	defb 020h,058h,059h,0efh,058h,059h,0f1h,01ch,071h,002h,03ah	;8759    XY=XY+625:
	defb 089h,020h,00eh,0f4h,001h,020h	;8764   GOTO 500 
	defb 03ah,0a1h,020h,08bh,020h,058h,059h,0efh,00ch,014h,0d4h,020h,0dah	;876a   ELSE IF XY=&HD414 THEN
	defb 020h,058h,059h,0efh,058h,059h,0f2h,01ch,071h,002h,03ah	;8777    XY=XY-625:
	defb 089h,020h,00eh,0f4h,001h	;8782   GOTO 500
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;8788   490
	defb 041h,024h,0efh,022h,04ch,041h,04eh,044h,022h,03ah	;878c   A$="LAND":
	defb 058h,059h,0efh,00ch,008h,0d8h,03ah	;8796   XY=&HD808:
	defb 089h,020h,00eh,0cch,006h	;879d   GOTO 1740
	defb 000h
l490_fin:

; La ventana se cierra y se pinta la otra planta
l500:	defw l500_fin,500		;87a3   500
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;87a7   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;87b1   PUTSPRITE I,(0,215):
	defb 083h,03ah	;87bd   NEXT:
	defb 041h,0efh,00fh,01ah,03ah	;87bf   A=26:
	defb 042h,0efh,00fh,089h,03ah	;87c4   B=137:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,038h,03ah	;87c9   FOR I=1 TO 56:
	defb 0afh,028h,00fh,01ah,02ch,041h,029h,0f2h,028h,00fh,089h,02ch,041h,029h,02ch,011h,03ah	;87d4   LINE(26,A)-(137,A),0:
	defb 0afh,028h,00fh,01ah,02ch,042h,029h,0f2h,028h,00fh,089h,02ch,042h,029h,02ch,011h,03ah	;87e5   LINE(26,B)-(137,B),0:
	defb 041h,0efh,041h,0f1h,013h,03ah	;87f6   A=A+2:
	defb 042h,0efh,042h,0f2h,013h,03ah	;87fc   B=B-2:
	defb 083h,03ah	;8802   NEXT:
	defb 089h,020h,00eh,0aah,000h	;8804   GOTO 170
	defb 000h
l500_fin:

; Una pelea de cada diez pasos
l510:	defw l510_fin,510		;880a   510
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;880e   A=INT(RND(1)*10+1):
	defb 08bh,020h,041h,0efh,016h,020h,0dah	;881f   IF A=5 THEN
	defb 020h,00eh,008h,002h,020h	;8826    520 
	defb 03ah,0a1h,020h,00eh,004h,001h	;882b   ELSE 260
	defb 000h
l510_fin:

; Guarda la ventana y a pelear
l520:	defw l520_fin,520		;8832   520
	defb 0d6h,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,011h,02ch	;8836   COPY(26,26)-(137,137),0 TO (0,0),1:
	defb 011h,029h,02ch,012h,03ah	;884e
	defb 089h,020h,00eh,0e8h,008h	;8853   GOTO 2280
	defb 000h
l520_fin:

; El menu: hechizo, objeto y mirar
l530:	defw l530_fin,530		;8859   530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bah,0cfh,0ddh,0c4h,0deh	;885d   '●●●●●●●●●●   コマント゛
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;8873   540
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8877   IF INKEY$<>"" THEN
	defb 020h,00eh,01ch,002h	;8880    540
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;8885   550
	defb 0d6h,028h,00fh,05ah,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,032h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;8889   COPY(90,7)-(153,50),0 TO (160,48),2
	defb 00fh,030h,029h,02ch,013h	;88a1
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;88a7   560
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,02bh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,05ah,02ch	;88ab   COPY(128,0)-(191,43),1 TO (90,7),0
	defb 018h,029h,02ch,011h	;88c3
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;88c8   570
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,00fh,013h,029h,02ch,00fh,00ah,03ah	;88cc   PUTSPRITE 0,(96,19),10:
	defb 059h,0efh,00fh,013h,03ah	;88dc   Y=19:
	defb 051h,0efh,012h	;88e1   Q=1
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;88e5   580
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;88e9   FOR I=1 TO 50:
	defb 083h	;88f4   NEXT
	defb 000h
l580_fin:

; Elige
l590:	defw l590_fin,590		;88f6   590
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;88fa   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;890a   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8911    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,076h,002h,020h	;8926    630 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;892b   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,09eh,002h,020h	;893f    670 
	defb 03ah,0a1h,020h,00eh,04eh,002h	;8944   ELSE 590
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;894b   600
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;894f   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;895c    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;8963   Y=Y-9:
	defb 089h,020h,00eh,06ch,002h	;8969   GOTO 620
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;896f   610
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,014h,020h,0dah	;8973   IF S=5 AND Q<3 THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;8980    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,020h	;8987   Y=Y+9 
	defb 03ah,0a1h,020h,00eh,04eh,002h	;898d   ELSE 590
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;8994   620
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,02ch,00fh,00ah,03ah	;8998   PUTSPRITE 0,(96,Y),10:
	defb 08dh,020h,00eh,098h,008h,03ah	;89a7   GOSUB 2200:
	defb 089h,020h,00eh,04eh,002h	;89ad   GOTO 590
	defb 000h
l620_fin:

; Cierra el menu y sigue
l630:	defw l630_fin,630		;89b3   630
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;89b7   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,05bh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;89c3   COPY(160,48)-(223,91),2 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;89db
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;89e1   640
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;89e5   IF INKEY$<>"" THEN
	defb 020h,00eh,080h,002h,020h	;89ee    640 
	defb 03ah,0a1h,020h,00eh,0f0h,000h	;89f3   ELSE 240
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;89fa   650
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;89fe   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh	;8a16
	defb 00dh,029h,020h,0dah	;8a2e
	defb 020h,00eh,094h,002h,020h	;8a32    660 
	defb 03ah,0a1h,020h,00eh,08ah,002h	;8a37   ELSE 650
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;8a3e   660
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8a42   PUTSPRITE 0,(0,215):
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;8a4e   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,080h,002h	;8a64   GOTO 640
	defb 000h
l660_fin:

; A lo que se haya elegido
l670:	defw l670_fin,670		;8a6a   670
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8a6e   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,05bh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;8a7a   COPY(160,48)-(223,91),2 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;8a92
	defb 000h
l670_fin:
l680:	defw l680_fin,680		;8a98   680
	defb 095h,020h,051h,020h,089h,020h,00eh,0bch,002h,02ch,00eh,074h,004h,02ch,00eh,036h,006h	;8a9c   ON Q GOTO 700,1140,1590
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;8aae   690
	defb 089h,020h,00eh,076h,002h	;8ab2   GOTO 630
	defb 000h
l690_fin:

; Los hechizos: con nivel 1 no se sabe ninguno
l700:	defw l700_fin,700		;8ab8   700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh	;8abc   '●●●●●●●●●●   シ゛ュモン
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;8ad2   710
	defb 08bh,020h,048h,050h,028h,011h,029h,0eeh,012h,020h,0dah	;8ad6   IF HP(0)>1 THEN
	defb 020h,00eh,0e4h,002h	;8ae1    740
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;8ae6   720
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8aea   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,0e0h,0deh,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,095h,0eeh	;8af3   PRINT#1,NA$+"は また゛ し゛ゅもんを おほ゛えていません。"
	defb 0deh,094h,0e3h,092h,0efh,09eh,0fdh,0a1h,022h	;8b0b
	defb 000h
l720_fin:
;     aun no ha aprendido ningun hechizo.
l730:	defw l730_fin,730		;8b15   730
	defb 08bh,020h,042h,054h,020h,0dah	;8b19   IF BT THEN
	defb 020h,00eh,0d8h,004h,020h	;8b1f    1240 
	defb 03ah,0a1h,020h,00eh,08ah,002h	;8b24   ELSE 650
	defb 000h
l730_fin:

; Abre la lista de los que se saben
l740:	defw l740_fin,740		;8b2b   740
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;8b2f   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8b39   PUTSPRITE I,(0,215):
	defb 083h	;8b45   NEXT
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8b47   750
	defb 0d6h,028h,00fh,050h,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,05fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;8b4b   COPY(80,7)-(153,95),0 TO (160,48),2:
	defb 00fh,030h,029h,02ch,013h,03ah	;8b63
	defb 08dh,020h,00eh,08ah,007h	;8b69   GOSUB 1930
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;8b6f   760
	defb 051h,0efh,012h,03ah	;8b73   Q=1:
	defb 059h,0efh,00fh,013h,03ah	;8b77   Y=19:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah	;8b7c   PUTSPRITE 0,(86,Y),10
	defb 000h
l760_fin:

; Elige hechizo
l770:	defw l770_fin,770		;8b8b   770
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;8b8f   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;8b9f   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8ba6    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,034h,003h,020h	;8bbb    820 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8bc0   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,048h,003h,020h	;8bd4    840 
	defb 03ah,0a1h,020h,00eh,002h,003h	;8bd9   ELSE 770
	defb 000h
l770_fin:
l780:	defw l780_fin,780		;8be0   780
	defb 095h,020h,053h,020h,089h,020h,00eh,016h,003h,02ch,00eh,002h,003h,02ch,00eh,002h,003h,02ch,00eh,002h,003h,02ch,00eh,020h	;8be4   ON S GOTO 790,770,770,770,800,770,770,770
	defb 003h,02ch,00eh,002h,003h,02ch,00eh,002h,003h,02ch,00eh,002h,003h	;8bfc
	defb 000h
l780_fin:
l790:	defw l790_fin,790		;8c0a   790
	defb 08bh,020h,051h,0efh,012h,020h,0dah	;8c0e   IF Q=1 THEN
	defb 020h,00eh,002h,003h,020h	;8c15    770 
	defb 03ah,0a1h,020h,051h,0efh,051h,0f2h,012h,03ah	;8c1a   ELSE Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;8c23   Y=Y-9:
	defb 089h,020h,00eh,02ah,003h	;8c29   GOTO 810
	defb 000h
l790_fin:
l800:	defw l800_fin,800		;8c2f   800
	defb 08bh,020h,051h,0efh,057h,020h,0dah	;8c33   IF Q=W THEN
	defb 020h,00eh,002h,003h,020h	;8c3a    770 
	defb 03ah,0a1h,020h,051h,0efh,051h,0f1h,012h,03ah	;8c3f   ELSE Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah	;8c48   Y=Y+9
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;8c4e   810
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah,03ah	;8c52   PUTSPRITE 0,(86,Y),10:
	defb 08dh,020h,00eh,098h,008h,03ah	;8c61   GOSUB 2200:
	defb 089h,020h,00eh,002h,003h	;8c67   GOTO 770
	defb 000h
l810_fin:

; Se deja; en una pelea, vuelve a su menu
l820:	defw l820_fin,820		;8c6d   820
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8c71   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,088h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;8c7d   COPY(160,48)-(233,136),2 TO (80,7),0
	defb 02ch,018h,029h,02ch,011h	;8c95
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;8c9b   830
	defb 08bh,020h,042h,054h,020h,0dah	;8c9f   IF BT THEN
	defb 020h,00eh,0a6h,009h,020h	;8ca5    2470 
	defb 03ah,0a1h,020h,00eh,080h,002h	;8caa   ELSE 640
	defb 000h
l830_fin:

; Cierra la lista
l840:	defw l840_fin,840		;8cb1   840
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0bch,0d6h	;8cb5   '●●●●●●●●●●   シ゛ュモン シヨウ
	defb 0b3h	;8ccd
	defb 000h
l840_fin:

; Cierra la lista de hechizos y pone el heroe
l850:	defw l850_fin,850		;8ccf   850
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8cd3   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,088h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;8cdf   COPY(160,48)-(233,136),2 TO (80,7),0:
	defb 02ch,018h,029h,02ch,011h,03ah	;8cf7
	defb 08bh,020h,042h,054h,020h,0dah	;8cfd   IF BT THEN
	defb 020h,00eh,066h,003h	;8d03    870
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;8d08   860
	defb 0b3h,0c7h,020h,014h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;8d0c   PUTSPRITE 3,(74,72):
	defb 0b3h,0c7h,020h,015h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;8d19   PUTSPRITE 4,(74,72):
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0eeh,011h,020h,0dah	;8d26   IF HP(11)>0 THEN
	defb 020h,0b3h,0c7h,020h,013h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;8d32    PUTSPRITE 2,(74,72)
	defb 000h
l860_fin:

; Con el orbe magico en la bolsa todo cuesta la mitad
l870:	defw l870_fin,870		;8d40   870
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;8d44   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,016h,020h,0dah	;8d4e   IF IV(I)=5 THEN
	defb 020h,042h,0efh,013h,020h	;8d59    B=2 
	defb 03ah,0a1h,020h,042h,0efh,012h,03ah	;8d5e   ELSE B=1:
	defb 083h	;8d65   NEXT
	defb 000h
l870_fin:

; Lo que cuesta, y si no llegan los MP
l880:	defw l880_fin,880		;8d67   880
	defb 08ch,020h,00eh,0d4h,008h,03ah	;8d6b   RESTORE 2260:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;8d71   FOR I=1 TO Q:
	defb 087h,020h,041h,03ah	;8d7b   READ A:
	defb 083h	;8d7f   NEXT
	defb 000h
l880_fin:

; No llegan los MP
l890:	defw l890_fin,890		;8d81   890
	defb 08bh,020h,048h,050h,028h,013h,029h,0f2h,0ffh,085h,028h,041h,0f4h,042h,029h,0f0h,011h,020h,0dah	;8d85   IF HP(2)-INT(A/B)<0 THEN
	defb 020h,00eh,084h,003h,020h	;8d98    900 
	defb 03ah,0a1h,020h,00eh,08eh,003h	;8d9d   ELSE 910
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;8da4   900
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8da8   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,04dh,050h,096h,0deh,020h,0e0h,0f8h,0e5h,092h,021h,022h,03ah	;8db1   PRINT#1,"MPか゛ たりない!":
	defb 08bh,020h,042h,054h,020h,0dah	;8dc2   IF BT THEN
	defb 020h,00eh,0d8h,004h,020h	;8dc8    1240 
	defb 03ah,0a1h,020h,00eh,08ah,002h	;8dcd   ELSE 650
	defb 000h
l900_fin:
;     No hay MP bastantes!

; Lo cobra
l910:	defw l910_fin,910		;8dd4   910
	defb 041h,0efh,0ffh,085h,028h,041h,0f4h,042h,029h	;8dd8   A=INT(A/B)
	defb 000h
l910_fin:

; Cobra los MP
l920:	defw l920_fin,920		;8de2   920
	defb 048h,050h,028h,013h,029h,0efh,048h,050h,028h,013h,029h,0f2h,041h	;8de6   HP(2)=HP(2)-A
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;8df4   930
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,026h,029h,03ah	;8df8   PSET(210,38):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,013h,029h	;8e01   PRINT#1,USING"&   &";MID$(STR$(HP(2)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;8e19
	defb 000h
l930_fin:

; Dice el hechizo y parpadea la pantalla; en una pelea, sigue alli
l940:	defw l940_fin,940		;8e20   940
	defb 08ch,020h,00eh,0c0h,008h,03ah	;8e24   RESTORE 2240:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;8e2a   FOR I=1 TO Q:
	defb 087h,020h,041h,024h,03ah	;8e34   READ A$:
	defb 083h	;8e39   NEXT
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;8e3b   950
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8e3f   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,022h,0f1h,041h,024h,0f1h,022h,086h,020h,0e4h,0e5h,094h,0e0h,021h	;8e48   PRINT#1,NA$+"は "+A$+"を となえた!"
	defb 022h	;8e60
	defb 000h
l950_fin:
;     (particula: el sujeto)
;     es el hechizo que lanza!
l960:	defw l960_fin,960		;8e62   960
	defb 08dh,020h,00eh,08ch,00fh,03ah	;8e66   GOSUB 3980:
	defb 08bh,020h,042h,054h,020h,0dah	;8e6c   IF BT THEN
	defb 020h,00eh,0eeh,00ch	;8e72    3310
	defb 000h
l960_fin:

; Lo que hace cada uno fuera de las peleas
l970:	defw l970_fin,970		;8e77   970
	defb 095h,020h,051h,020h,08dh,020h,00eh,0fch,003h,02ch,00eh,0deh,003h,02ch,00eh,0deh,003h,02ch,00eh,0deh,003h,02ch,00eh,024h	;8e7b   ON Q GOSUB 1020,990,990,990,1060,1110,990,990
	defb 004h,02ch,00eh,056h,004h,02ch,00eh,0deh,003h,02ch,00eh,0deh,003h	;8e93
	defb 000h
l970_fin:
l980:	defw l980_fin,980		;8ea1   980
	defb 089h,020h,00eh,08ah,002h	;8ea5   GOTO 650
	defb 000h
l980_fin:

; Los de ataque, nada
l990:	defw l990_fin,990		;8eab   990
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;8eaf   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,095h,09ah,0f7h,0e5h,096h,08fh,0e0h,021h,022h,03ah	;8eb8   PRINT#1,"しかし なにも おこらなかった!":
	defb 089h,020h,00eh,08ah,002h	;8ecf   GOTO 650
	defb 000h
l990_fin:
;     Pero no ha pasado nada!

; Bozam: cura de 10 a 15 HP, sin pasar del maximo
l1000:	defw l1000_fin,1000		;8ed5   1000   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0bah,0b3h	;8ed9   '●●●●●●●●●●   シ゛ュモン コウカ
	defb 0b6h	;8ef1
	defb 000h
l1000_fin:
l1010:	defw l1010_fin,1010		;8ef3   1010
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0ceh,0deh,0bbh,0deh,0d1h	;8ef7   '♦♦♦♦♦♦♦♦♦♦   ホ゛サ゛ム
	defb 000h
l1010_fin:

; Bozam: aqui cura de 5 a 10 HP, menos que en el campo
l1020:	defw l1020_fin,1020		;8f0d   1020
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,016h,029h,03ah	;8f11   A=INT(RND(1)*6+5):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h,03ah	;8f21   HP(1)=HP(1)+A:
	defb 08bh,020h,048h,050h,028h,012h,029h,0eeh,048h,050h,028h,018h,029h,020h,0dah	;8f2f   IF HP(1)>HP(7) THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;8f3e    HP(1)=HP(7)
	defb 000h
l1020_fin:

; Bozam: cura de 10 a 15 HP, sin pasar del maximo
l1030:	defw l1030_fin,1030		;8f4b   1030
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;8f4f   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h	;8f58   PRINT#1,NA$+"の きす゛か゛ かいふくした!"
	defb 022h	;8f70
	defb 000h
l1030_fin:
;     ha curado sus heridas.
l1040:	defw l1040_fin,1040		;8f72   1040
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;8f76   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;8f7f   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;8f97
	defb 08eh	;8f9e   RETURN
	defb 000h
l1040_fin:

; Rering: la ventana se cierra por arriba y por abajo...
l1050:	defw l1050_fin,1050		;8fa0   1050   (no se llega nunca)
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0dah,0d8h,0ddh,0b8h,0deh	;8fa4   '♦♦♦♦♦♦♦♦♦♦   レリンク゛
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;8fba   1060
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;8fbe   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8fc8   PUTSPRITE I,(0,215):
	defb 083h	;8fd4   NEXT
	defb 000h
l1060_fin:
l1070:	defw l1070_fin,1070		;8fd6   1070
	defb 041h,0efh,00fh,01ah,03ah	;8fda   A=26:
	defb 042h,0efh,00fh,089h	;8fdf   B=137
	defb 000h
l1070_fin:

; Rering lleva a la entrada de la cueva
l1080:	defw l1080_fin,1080		;8fe4   1080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,038h,03ah	;8fe8   FOR I=1 TO 56:
	defb 0afh,028h,00fh,01ah,02ch,041h,029h,0f2h,028h,00fh,089h,02ch,041h,029h,02ch,011h,03ah	;8ff3   LINE(26,A)-(137,A),0:
	defb 0afh,028h,00fh,01ah,02ch,042h,029h,0f2h,028h,00fh,089h,02ch,042h,029h,02ch,011h,03ah	;9004   LINE(26,B)-(137,B),0:
	defb 041h,0efh,041h,0f1h,013h,03ah	;9015   A=A+2:
	defb 042h,0efh,042h,0f2h,013h,03ah	;901b   B=B-2:
	defb 083h	;9021   NEXT
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;9023   1090
	defb 058h,059h,0efh,00ch,04fh,0d0h,03ah	;9027   XY=&HD04F:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;902e   LINE(11,161)-(249,199),0,BF:
	defb 08eh,020h,00eh,0aah,000h	;9044   RETURN 170
	defb 000h
l1090_fin:

; Bozariam: cura de 70 a 85 HP
l1100:	defw l1100_fin,1100		;904a   1100
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0ceh,0deh,0bbh,0deh,0d8h,0b1h,0d1h	;904e   '♦♦♦♦♦♦♦♦♦♦   ホ゛サ゛リアム
	defb 000h
l1100_fin:
l1110:	defw l1110_fin,1110		;9066   1110
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,010h,0f1h,00fh,046h,029h,03ah	;906a   A=INT(RND(1)*16+70):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h,03ah	;907c   HP(1)=HP(1)+A:
	defb 08bh,020h,048h,050h,028h,012h,029h,0eeh,048h,050h,028h,018h,029h,020h,0dah	;908a   IF HP(1)>HP(7) THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;9099    HP(1)=HP(7)
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;90a6   1120
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;90aa   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h	;90b3   PRINT#1,NA$+"の きす゛か゛ かいふくした!"
	defb 022h	;90cb
	defb 000h
l1120_fin:
;     ha curado sus heridas.
l1130:	defw l1130_fin,1130		;90cd   1130
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;90d1   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;90da   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;90f2
	defb 08eh	;90f9   RETURN
	defb 000h
l1130_fin:

; Los objetos: si la bolsa esta vacia, lo dice
l1140:	defw l1140_fin,1140		;90fb   1140
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh	;90ff   '●●●●●●●●●●   ト゛ウク゛
	defb 000h
l1140_fin:
l1150:	defw l1150_fin,1150		;9115   1150
	defb 041h,0efh,011h,03ah	;9119   A=0:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;911d   FOR I=0 TO 9:
	defb 041h,0efh,041h,0f1h,049h,056h,028h,049h,029h,03ah	;9127   A=A+IV(I):
	defb 083h,03ah	;9131   NEXT:
	defb 08bh,020h,041h,020h,0dah	;9133   IF A THEN
	defb 020h,00eh,092h,004h	;9138    1170
	defb 000h
l1150_fin:

; La bolsa vacia
l1160:	defw l1160_fin,1160		;913d   1160
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9141   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,091h,0e5h,0e0h,0eah,020h,0e4h,0deh,093h,098h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh	;914a   PRINT#1,"あなたは と゛うく゛を もっていません。":
	defb 0a1h,022h,03ah	;9162
	defb 08bh,020h,042h,054h,020h,0dah	;9165   IF BT THEN
	defb 020h,00eh,0d8h,004h,020h	;916b    1240 
	defb 03ah,0a1h,020h,00eh,08ah,002h	;9170   ELSE 650
	defb 000h
l1160_fin:
;     No tienes ningun objeto.

; Los objetos: si la bolsa esta vacia, lo dice
l1170:	defw l1170_fin,1170		;9177   1170
	defb 08bh,020h,042h,054h,0efh,011h,020h,0dah	;917b   IF BT=0 THEN
	defb 020h,082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;9183    FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;918e   PUTSPRITE I,(0,215):
	defb 083h	;919a   NEXT
	defb 000h
l1170_fin:

; Elige objeto
l1180:	defw l1180_fin,1180		;919c   1180
	defb 0d6h,028h,00fh,050h,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,071h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;91a0   COPY(80,7)-(153,113),0 TO (160,48),2:
	defb 00fh,030h,029h,02ch,013h,03ah	;91b8
	defb 08dh,020h,00eh,0d0h,007h	;91be   GOSUB 2000
	defb 000h
l1180_fin:
l1190:	defw l1190_fin,1190		;91c4   1190
	defb 051h,0efh,012h,03ah	;91c8   Q=1:
	defb 059h,0efh,00fh,013h,03ah	;91cc   Y=19:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah	;91d1   PUTSPRITE 0,(86,Y),10
	defb 000h
l1190_fin:
l1200:	defw l1200_fin,1200		;91e0   1200
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;91e4   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;91f4   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;91fb    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0e2h,004h,020h	;9210    1250 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9215   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0f6h,004h,020h	;9229    1270 
	defb 03ah,0a1h,020h,00eh,0b0h,004h	;922e   ELSE 1200
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;9235   1210
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;9239   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;9246    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;924d   Y=Y-9:
	defb 089h,020h,00eh,0ceh,004h	;9253   GOTO 1230
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;9259   1220
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,057h,020h,0dah	;925d   IF S=5 AND Q<W THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;926a    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,020h	;9271   Y=Y+9 
	defb 03ah,0a1h,020h,00eh,0b0h,004h	;9277   ELSE 1200
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;927e   1230
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah,03ah	;9282   PUTSPRITE 0,(86,Y),10:
	defb 08dh,020h,00eh,098h,008h,03ah	;9291   GOSUB 2200:
	defb 089h,020h,00eh,0b0h,004h	;9297   GOTO 1200
	defb 000h
l1230_fin:

; Una pausa, y le toca al enemigo
l1240:	defw l1240_fin,1240		;929d   1240
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0fah,03ah	;92a1   FOR I=1 TO 250:
	defb 083h,03ah	;92ac   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;92ae   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0ceh,009h	;92c4   GOTO 2510
	defb 000h
l1240_fin:

; Se deja
l1250:	defw l1250_fin,1250		;92ca   1250
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;92ce   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,09ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;92da   COPY(160,48)-(233,154),2 TO (80,7),0
	defb 02ch,018h,029h,02ch,011h	;92f2
	defb 000h
l1250_fin:
l1260:	defw l1260_fin,1260		;92f8   1260
	defb 08bh,020h,042h,054h,020h,0dah	;92fc   IF BT THEN
	defb 020h,00eh,0a6h,009h,020h	;9302    2470 
	defb 03ah,0a1h,020h,00eh,080h,002h	;9307   ELSE 640
	defb 000h
l1260_fin:

; Cierra la lista
l1270:	defw l1270_fin,1270		;930e   1270
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh,020h,0bch,0d6h	;9312   '●●●●●●●●●●   ト゛ウク゛ シヨウ
	defb 0b3h	;932a
	defb 000h
l1270_fin:

; Cierra la lista de objetos
l1280:	defw l1280_fin,1280		;932c   1280
	defb 041h,0efh,049h,056h,028h,051h,0f2h,012h,029h,03ah	;9330   A=IV(Q-1):
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;933a   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,09ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;9346   COPY(160,48)-(233,154),2 TO (80,7),0
	defb 02ch,018h,029h,02ch,011h	;935e
	defb 000h
l1280_fin:
l1290:	defw l1290_fin,1290		;9364   1290
	defb 08bh,020h,042h,054h,020h,0dah	;9368   IF BT THEN
	defb 020h,00eh,028h,005h	;936e    1320
	defb 000h
l1290_fin:

; Cierra la lista
l1300:	defw l1300_fin,1300		;9373   1300
	defb 0b3h,0c7h,020h,014h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;9377   PUTSPRITE 3,(74,72):
	defb 0b3h,0c7h,020h,015h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;9384   PUTSPRITE 4,(74,72)
	defb 000h
l1300_fin:
l1310:	defw l1310_fin,1310		;9391   1310
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0eeh,011h,020h,0dah	;9395   IF HP(11)>0 THEN
	defb 020h,0b3h,0c7h,020h,013h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;93a1    PUTSPRITE 2,(74,72)
	defb 000h
l1310_fin:

; Lo que se gasta (1 a 4) sale de la bolsa: corre los demas y su dibujo
l1320:	defw l1320_fin,1320		;93af   1320
	defb 08bh,020h,041h,0eeh,015h,020h,0dah	;93b3   IF A>4 THEN
	defb 020h,00eh,046h,005h	;93ba    1350
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;93bf   1330
	defb 082h,020h,049h,0efh,051h,0f2h,012h,020h,0d9h,020h,057h,0f2h,012h,03ah	;93c3   FOR I=Q-1 TO W-1:
	defb 049h,056h,028h,049h,029h,0efh,049h,056h,028h,049h,0f1h,012h,029h,03ah	;93d1   IV(I)=IV(I+1):
	defb 083h	;93df   NEXT
	defb 000h
l1330_fin:
l1340:	defw l1340_fin,1340		;93e1   1340
	defb 0d6h,028h,00fh,064h,02ch,028h,051h,0f1h,012h,029h,0f3h,01ah,0f1h,00fh,06bh,029h,0f2h,028h,00fh,0adh,02ch,057h,0f3h,01ah	;93e5   COPY(100,(Q+1)*9+107)-(173,W*9+120),3 TO (100,Q*9+107),3
	defb 0f1h,00fh,078h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,064h,02ch,051h,0f3h,01ah,0f1h,00fh,06bh,029h,02ch,014h	;93fd
	defb 000h
l1340_fin:

; Lo que hace cada objeto
l1350:	defw l1350_fin,1350		;9414   1350
	defb 095h,020h,041h,020h,08dh,020h,00eh,05ah,005h,02ch,00eh,08ch,005h,02ch,00eh,0f0h,005h,02ch,00eh,004h,006h,02ch,00eh,0beh	;9418   ON A GOSUB 1370,1420,1520,1540,1470,1490,1440
	defb 005h,02ch,00eh,0d2h,005h,02ch,00eh,0a0h,005h	;9430
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;943a   1360
	defb 08bh,020h,042h,054h,020h,0dah	;943e   IF BT THEN
	defb 020h,00eh,020h,00dh,020h	;9444    3360 
	defb 03ah,0a1h,020h,00eh,08ah,002h	;9449   ELSE 650
	defb 000h
l1360_fin:

; Hierba: cura de 9 a 16 HP
l1370:	defw l1370_fin,1370		;9450   1370
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0d4h,0b8h,0bfh,0b3h	;9454   '♦♦♦♦♦♦♦♦♦♦   ヤクソウ
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;9469   1380
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;946d   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0f4h,098h,09fh,093h,086h,020h,0e2h,096h,08fh,0e0h,021h,022h	;9476   PRINT#1,NA$+"は やくそうを つかった!"
	defb 000h
l1380_fin:
;     usa una hierba!
l1390:	defw l1390_fin,1390		;948e   1390
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,019h,0f1h,01ah,029h,03ah	;9492   A=INT(RND(1)*8+9):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h,03ah	;94a2   HP(1)=HP(1)+A:
	defb 08bh,020h,048h,050h,028h,012h,029h,0eeh,048h,050h,028h,018h,029h,020h,0dah	;94b0   IF HP(1)>HP(7) THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;94bf    HP(1)=HP(7)
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;94cc   1400
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;94d0   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h	;94d9   PRINT#1,NA$+"の きす゛か゛ かいふくした!"
	defb 022h	;94f1
	defb 000h
l1400_fin:
;     ha curado sus heridas.
l1410:	defw l1410_fin,1410		;94f3   1410
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;94f7   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;9500   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;9518
	defb 08eh	;951f   RETURN
	defb 000h
l1410_fin:

; Pergamino: aqui dentro no hace nada, ni en una pelea
l1420:	defw l1420_fin,1420		;9521   1420
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0cfh,0b7h,0d3h,0c9h	;9525   '♦♦♦♦♦♦♦♦♦♦   マキモノ
	defb 000h
l1420_fin:

; Pergamino: aqui no hace nada
l1430:	defw l1430_fin,1430		;953a   1430
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;953e   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,097h,0f3h,0e9h,086h,020h,0e3h,0fdh,0e6h,020h,0e5h,099h,0deh	;9547   PRINT#1,NA$+"は まきものを てんに なけ゛た!":
	defb 0e0h,021h,022h,03ah	;955f
	defb 089h,020h,00eh,0e6h,005h	;9563   GOTO 1510
	defb 000h
l1430_fin:
;     lanza el pergamino al cielo!

; Espejo divino: solo se ve la cara de uno
l1440:	defw l1440_fin,1440		;9569   1440
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0b6h,0d0h,0c9h,0b6h,0b6h,0deh,0d0h	;956d   '♦♦♦♦♦♦♦♦♦♦   カミノカカ゛ミ
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;9585   1450
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9589   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,096h,0f0h,0e9h,096h,096h,0deh,0f0h,086h,020h,0e9h,09fh,0deh,097h	;9592   PRINT#1,NA$+"は かみのかか゛みを のそ゛きこんた゛!"
	defb 09ah,0fdh,0e0h,0deh,021h,022h	;95aa
	defb 000h
l1450_fin:
;     se asoma al espejo divino!

; "Se refleja su cara"
l1460:	defw l1460_fin,1460		;95b1   1460
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,096h,095h,096h,0deh,020h,093h,0e2h,08fh,0e3h,092h,0f9h,0a1h,022h	;95b5   PRINT#1,NA$+"の かおか゛ うつっている。":
	defb 03ah	;95cd
	defb 08eh	;95ce   RETURN
	defb 000h
l1460_fin:
;     su cara se refleja.

; Orbe magico: usarlo no hace nada, sirve llevarlo
l1470:	defw l1470_fin,1470		;95d0   1470
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0cfh,0ceh,0b3h,0c9h,0c0h,0cfh	;95d4   '♦♦♦♦♦♦♦♦♦♦   マホウノタマ
	defb 000h
l1470_fin:
l1480:	defw l1480_fin,1480		;95eb   1480
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;95ef   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,0eeh,093h,0e9h,0e0h,0efh,086h,020h,0e2h,096h,08fh,0e0h,021h	;95f8   PRINT#1,NA$+"は まほうのたまを つかった!":
	defb 022h,03ah	;9610
	defb 089h,020h,00eh,0e6h,005h	;9612   GOTO 1510
	defb 000h
l1480_fin:
;     usa el orbe magico!

; Emblema real: no hace nada
l1490:	defw l1490_fin,1490		;9618   1490
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0b5h,0b3h,0b9h,0c9h,0d3h,0ddh,0bch,0aeh	;961c   '♦♦♦♦♦♦♦♦♦♦   オウケノモンショウ
	defb 0b3h	;9634
	defb 000h
l1490_fin:
l1500:	defw l1500_fin,1500		;9636   1500
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;963a   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,095h,093h,099h,0e9h,0f3h,0fdh,09ch,08eh,093h,086h,020h,0e3h,0fdh	;9643   PRINT#1,NA$+"は おうけのもんしょうを てんに ささけ゛た!"
	defb 0e6h,020h,09bh,09bh,099h,0deh,0e0h,021h,022h	;965b
	defb 000h
l1500_fin:
;     alza el emblema real al cielo!
l1510:	defw l1510_fin,1510		;9665   1510
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9669   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,095h,09ah,0f7h,0e5h,096h,08fh,0e0h,0a1h,022h,03ah	;9672   PRINT#1,"しかし なにも おこらなかった。":
	defb 08eh	;9689   RETURN
	defb 000h
l1510_fin:
;     Pero no ha pasado nada.

; Perfume: aqui dentro no hace nada
l1520:	defw l1520_fin,1520		;968b   1520
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0bah,0b3h,0bdh,0b2h	;968f   '♦♦♦♦♦♦♦♦♦♦   コウスイ
	defb 000h
l1520_fin:

; Perfume: aqui no hace nada
l1530:	defw l1530_fin,1530		;96a4   1530
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;96a8   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,09ah,093h,09dh,092h,086h,020h,0ech,0f8h,096h,099h,0e0h,021h,022h	;96b1   PRINT#1,NA$+"は こうすいを ふりかけた!":
	defb 03ah	;96c9
	defb 089h,020h,00eh,0e6h,005h	;96ca   GOTO 1510
	defb 000h
l1530_fin:
;     se echa perfume!

; Vino: llena los MP
l1540:	defw l1540_fin,1540		;96d0   1540
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0dch,0b2h,0ddh	;96d4   '♦♦♦♦♦♦♦♦♦♦   ワイン
	defb 000h
l1540_fin:
l1550:	defw l1550_fin,1550		;96e8   1550
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;96ec   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0dch,0b2h,0ddh,086h,020h,0e9h,0fdh,0e0h,0deh,021h,022h	;96f5   PRINT#1,NA$+"は ワインを のんた゛!"
	defb 000h
l1550_fin:
;     se bebe el vino!
l1560:	defw l1560_fin,1560		;970c   1560
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9710   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,04dh,050h,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h,022h	;9719   PRINT#1,NA$+"の MPか゛ かいふくした!"
	defb 000h
l1560_fin:
;     ha recuperado los MP!
l1570:	defw l1570_fin,1570		;9732   1570
	defb 048h,050h,028h,013h,029h,0efh,048h,050h,028h,019h,029h,03ah	;9736   HP(2)=HP(8):
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,026h,029h,03ah	;9742   PSET(210,38):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,013h,029h	;974b   PRINT#1,USING"&   &";MID$(STR$(HP(2)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;9763
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;976a   1580
	defb 08eh	;976e   RETURN
	defb 000h
l1580_fin:

; Mirar al suelo: abre el cofre si se esta encima de uno
l1590:	defw l1590_fin,1590		;9770   1590
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0d7h,0cdh,0deh,0d9h	;9774   '●●●●●●●●●●   シラヘ゛ル
	defb 000h
l1590_fin:

; El 4 es un cofre
l1600:	defw l1600_fin,1600		;978a   1600
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,015h,020h,0dah	;978e   IF PEEK(XY)=4 THEN
	defb 020h,00eh,05eh,006h	;979a    1630
	defb 000h
l1600_fin:

; Donde no hay cofre, nada
l1610:	defw l1610_fin,1610		;979f   1610
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;97a3   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,091h,09ch,0f3h,0e4h,086h,020h,09ch,0f7h,0edh,0deh,0e0h,0a1h,022h	;97ac   PRINT#1,NA$+"は あしもとを しらへ゛た。"
	defb 000h
l1610_fin:
;     mira al suelo.
l1620:	defw l1620_fin,1620		;97c5   1620
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;97c9   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,0f0h,0e2h,096h,0f7h,0e5h,096h,08fh,0e0h,0a1h,022h,03ah	;97d2   PRINT#1,"しかし なにも みつからなかった。":
	defb 089h,020h,00eh,08ah,002h	;97ea   GOTO 650
	defb 000h
l1620_fin:
;     Pero no encuentra nada.

; Lo abre: el cofre se vuelve suelo mientras no se salga de la cueva
l1630:	defw l1630_fin,1630		;97f0   1630
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;97f4   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e0h,096h,0f7h,0eah,0deh,09ah,086h,020h,091h,099h,0e0h,0a1h,022h	;97fd   PRINT#1,NA$+"は たからは゛こを あけた。"
	defb 000h
l1630_fin:
;     abre el cofre.
l1640:	defw l1640_fin,1640		;9816   1640
	defb 05fh,053h,04fh,055h,054h,028h,00fh,012h,029h	;981a   _SOUT(18)
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;9824   1650
	defb 0d6h,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ah	;9828   COPY(16,16)-(31,31),2 TO (74,74),0:
	defb 02ch,00fh,04ah,029h,02ch,011h,03ah	;9840
	defb 098h,028h,058h,059h,029h,02ch,012h	;9847   POKE(XY),1
	defb 000h
l1650_fin:

; Solo el de D44F, en la segunda planta, tiene algo; y una vez
l1660:	defw l1660_fin,1660		;984f   1660
	defb 08bh,020h,058h,059h,0f0h,0eeh,00ch,04fh,0d4h,020h,0dah	;9853   IF XY<>&HD44F THEN
	defb 020h,00eh,0c2h,006h	;985e    1730
	defb 000h
l1660_fin:
l1670:	defw l1670_fin,1670		;9863   1670
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;9867   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0f0h,0eeh,016h,020h,0dah	;9871   IF IV(I)<>5 THEN
	defb 020h,083h,020h	;987d    NEXT 
	defb 03ah,0a1h,020h,00eh,0c2h,006h	;9880   ELSE 1730
	defb 000h
l1670_fin:

; El orbe magico!
l1680:	defw l1680_fin,1680		;9887   1680
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;988b   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0e5h,0fdh,0e4h,021h,020h,0efh,0eeh,093h,0e9h,0e0h,0efh,086h,020h,0f0h,0e2h,099h,0e0h,021h,022h	;9894   PRINT#1,"なんと! まほうのたまを みつけた!"
	defb 000h
l1680_fin:
;     Vaya! El orbe magico!

; Lo mete en un hueco de la bolsa, o encima de lo ultimo que se gaste
l1700:	defw l1700_fin,1700		;98ad   1700
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;98b1   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,020h,0dah	;98bb   IF IV(I) THEN
	defb 020h,083h,020h	;98c4    NEXT 
	defb 03ah,0a1h,020h,049h,056h,028h,049h,029h,0efh,016h,03ah	;98c7   ELSE IV(I)=5:
	defb 089h,020h,00eh,0b8h,006h	;98d2   GOTO 1720
	defb 000h
l1700_fin:
l1710:	defw l1710_fin,1710		;98d8   1710
	defb 082h,020h,049h,0efh,01ah,020h,0d9h,020h,011h,020h,0dch,0f2h,012h,03ah	;98dc   FOR I=9 TO 0 STEP-1:
	defb 08bh,020h,049h,056h,028h,049h,029h,0f0h,016h,020h,0dah	;98ea   IF IV(I)<5 THEN
	defb 020h,049h,056h,028h,049h,029h,0efh,016h,020h	;98f5    IV(I)=5 
	defb 03ah,0a1h,020h,083h	;98fe   ELSE NEXT
	defb 000h
l1710_fin:
l1720:	defw l1720_fin,1720		;9903   1720
	defb 08dh,020h,00eh,0f8h,007h,03ah	;9907   GOSUB 2040:
	defb 089h,020h,00eh,08ah,002h	;990d   GOTO 650
	defb 000h
l1720_fin:

; Los demas cofres estan vacios
l1730:	defw l1730_fin,1730		;9913   1730
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9917   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,096h,0eah,020h,096h,0f7h,08fh,0eeh,0dfh,0e0h,0deh,08fh,0e0h,021h,022h	;9920   PRINT#1,"しかし なかは からっほ゜た゛った!":
	defb 03ah	;9938
	defb 089h,020h,00eh,08ah,002h	;9939   GOTO 650
	defb 000h
l1730_fin:
;     Pero esta vacio!

; Salir: deja la partida en el disco en memoria
l1740:	defw l1740_fin,1740		;993f   1740
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh	;9943   '●●●●●●●●●●   RAM DISK SAVE
	defb 020h,053h,041h,056h,045h	;995b
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;9961   1750
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;9965   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;996f   PUTSPRITE I,(0,215):
	defb 083h,03ah	;997b   NEXT:
	defb 0b4h,020h,023h,013h	;997d   CLOSE #2
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;9982   1760
	defb 08dh,020h,00eh,0a2h,008h	;9986   GOSUB 2210
	defb 000h
l1760_fin:
l1770:	defw l1770_fin,1770		;998c   1770
	defb 0b0h,022h,04dh,045h,04dh,03ah,052h,050h,047h,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h,013h	;9990   OPEN"MEM:RPG.DAT" FOR OUTPUT AS#2
	defb 000h
l1770_fin:
l1780:	defw l1780_fin,1780		;99a9   1780
	defb 091h,023h,013h,02ch,04eh,041h,024h	;99ad   PRINT#2,NA$
	defb 000h
l1780_fin:
l1790:	defw l1790_fin,1790		;99b5   1790
	defb 091h,023h,013h,02ch,048h,050h,028h,011h,029h,03bh,048h,050h,028h,012h,029h,03bh,048h,050h,028h,013h,029h,03bh,048h,050h	;99b9   PRINT#2,HP(0);HP(1);HP(2);HP(3);HP(4);HP(5);HP(6);HP(7);HP(8);HP(9);HP(10);HP(11);HP(12);HP(13)
	defb 028h,014h,029h,03bh,048h,050h,028h,015h,029h,03bh,048h,050h,028h,016h,029h,03bh,048h,050h,028h,017h,029h,03bh,048h,050h	;99d1
	defb 028h,018h,029h,03bh,048h,050h,028h,019h,029h,03bh,048h,050h,028h,01ah,029h,03bh,048h,050h,028h,00fh,00ah,029h,03bh,048h	;99e9
	defb 050h,028h,00fh,00bh,029h,03bh,048h,050h,028h,00fh,00ch,029h,03bh,048h,050h,028h,00fh,00dh,029h	;9a01
	defb 000h
l1790_fin:
l1800:	defw l1800_fin,1800		;9a15   1800
	defb 091h,023h,013h,02ch,049h,056h,028h,011h,029h,03bh,049h,056h,028h,012h,029h,03bh,049h,056h,028h,013h,029h,03bh,049h,056h	;9a19   PRINT#2,IV(0);IV(1);IV(2);IV(3);IV(4);IV(5);IV(6);IV(7);IV(8);IV(9)
	defb 028h,014h,029h,03bh,049h,056h,028h,015h,029h,03bh,049h,056h,028h,016h,029h,03bh,049h,056h,028h,017h,029h,03bh,049h,056h	;9a31
	defb 028h,018h,029h,03bh,049h,056h,028h,019h,029h,03bh,049h,056h,028h,01ah,029h	;9a49
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;9a59   1810
	defb 091h,023h,013h,02ch,058h,059h,03bh,047h,058h	;9a5d   PRINT#2,XY;GX
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;9a67   1820
	defb 0b4h,023h,013h	;9a6b   CLOSE#2
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;9a6f   1830
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;9a73   LINE(11,161)-(249,199),0,BF:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,044h,007h	;9a89   ON ERROR GOTO 1860
	defb 000h
l1830_fin:

; Si se ha muerto, al pueblo
l1840:	defw l1840_fin,1840		;9a93   1840
	defb 08bh,020h,041h,024h,0efh,022h,04dh,041h,054h,049h,031h,022h,020h,0f7h,020h,041h,024h,0efh,022h,04dh,041h,054h,049h,032h	;9a97   IF A$="MATI1" OR A$="MATI2" OR A$="MATI3" THEN
	defb 022h,020h,0f7h,020h,041h,024h,0efh,022h,04dh,041h,054h,049h,033h,022h,020h,0dah	;9aaf
	defb 020h,08ah,020h,041h,024h,0f1h,022h,02eh,042h,041h,053h,022h	;9abf    RUN A$+".BAS"
	defb 000h
l1840_fin:

; Las cuevas y el castillo traen ademas su mapa
l1850:	defw l1850_fin,1850		;9acc   1850
	defb 0cfh,020h,041h,024h,0f1h,022h,02eh,042h,049h,04eh,022h,03ah	;9ad0   BLOAD A$+".BIN":
	defb 08ah,020h,041h,024h,0f1h,022h,02eh,042h,041h,053h,022h	;9adc   RUN A$+".BAS"
	defb 000h
l1850_fin:

; Pide el disco del programa
l1860:	defw l1860_fin,1860		;9ae8   1860
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,045h,052h,052h,04fh,052h	;9aec   '●●●●●●●●●   ERROR
	defb 000h
l1860_fin:
l1870:	defw l1870_fin,1870		;9b01   1870
	defb 0bdh,020h,019h,03ah	;9b05   COLOR 8:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9b09   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,0d2h,0b2h,0ddh,0cch,0dfh,0dbh,0b8h,0deh,0d7h,0d1h,0e9h,020h,0eah,092h,08fh,0e0h,020h,0c3h,0deh	;9b12   PRINT#1,"メインフ゜ロク゛ラムの はいった テ゛ィスクを"
	defb 0a8h,0bdh,0b8h,086h,022h	;9b2a
	defb 000h
l1870_fin:
;     Mete el disco del programa,
l1880:	defw l1880_fin,1880		;9b30   1880
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9b34   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,092h,0fah,0e3h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh	;9b3d   PRINT#1,"いれて スヘ゜ースキーを おしてくた゛さい。"
	defb 09bh,092h,0a1h,022h	;9b55
	defb 000h
l1880_fin:
;     y pulsa la barra espaciadora.
l1890:	defw l1890_fin,1890		;9b5a   1890
	defb 0bdh,020h,00fh,00fh,03ah	;9b5e   COLOR 15:
	defb 0a7h,020h,00eh,06ch,007h	;9b63   RESUME 1900
	defb 000h
l1890_fin:
l1900:	defw l1900_fin,1900		;9b69   1900
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9b6d   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,026h,007h,020h	;9b7e    1830 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9b83   ELSE IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,076h,007h,020h	;9b9a    1910 
	defb 03ah,0a1h,020h,00eh,06ch,007h	;9b9f   ELSE 1900
	defb 000h
l1900_fin:

; Se deja: vuelve a poner el heroe
l1910:	defw l1910_fin,1910		;9ba6   1910
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;9baa   LINE(11,161)-(249,199),0,BF:
	defb 058h,059h,0efh,00ch,099h,0d0h,03ah	;9bc0   XY=&HD099:
	defb 089h,020h,00eh,0f0h,000h	;9bc7   GOTO 240
	defb 000h
l1910_fin:

; Pinta los hechizos que se saben: uno mas en los niveles 2, 4, 6, 9, 14, 17, 21 y 25
l1920:	defw l1920_fin,1920		;9bcd   1920   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0a6h,020h,0b6h	;9bd1   '●●●●●●●●●   シ゛ュモン ヲ カク
	defb 0b8h	;9be9
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;9beb   1930
	defb 08ch,020h,00eh,0cah,008h,03ah	;9bef   RESTORE 2250:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,018h,03ah	;9bf5   FOR I=0 TO 7:
	defb 087h,020h,041h	;9bff   READ A
	defb 000h
l1930_fin:

; Cuantos hechizos se saben
l1940:	defw l1940_fin,1940		;9c03   1940
	defb 08bh,020h,048h,050h,028h,011h,029h,0eeh,041h,020h,0dah	;9c07   IF HP(0)>A THEN
	defb 020h,04ah,0efh,04ah,0f1h,012h,03ah	;9c12    J=J+1:
	defb 057h,0efh,049h,0f1h,012h,03ah	;9c19   W=I+1:
	defb 083h,020h	;9c1f   NEXT 
	defb 03ah,0a1h,020h,083h	;9c21   ELSE NEXT
	defb 000h
l1940_fin:

; Pinta los hechizos que se saben: uno mas en los niveles 2, 4, 6, 9, 14, 17, 21 y 25
l1950:	defw l1950_fin,1950		;9c26   1950
	defb 0d6h,028h,00fh,080h,02ch,00fh,06eh,029h,0f2h,028h,00fh,0c9h,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,012h,020h,0d9h	;9c2a   COPY(128,110)-(201,W*9+120),1 TO (80,7),0
	defb 020h,028h,00fh,050h,02ch,018h,029h,02ch,011h	;9c42
	defb 000h
l1950_fin:
l1960:	defw l1960_fin,1960		;9c4c   1960
	defb 0d6h,028h,00fh,080h,02ch,00fh,0c1h,029h,0f2h,028h,00fh,0c9h,02ch,00fh,0c6h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9c50   COPY(128,193)-(201,198),1 TO (80,W*9+18),0
	defb 02ch,057h,0f3h,01ah,0f1h,00fh,012h,029h,02ch,011h	;9c68
	defb 000h
l1960_fin:
l1970:	defw l1970_fin,1970		;9c73   1970
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9c77   IF INKEY$<>"" THEN
	defb 020h,00eh,0b2h,007h	;9c80    1970
	defb 000h
l1970_fin:
l1980:	defw l1980_fin,1980		;9c85   1980
	defb 08eh	;9c89   RETURN
	defb 000h
l1980_fin:

; Pinta la bolsa, preparada en la pagina 3
l1990:	defw l1990_fin,1990		;9c8b   1990   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh,020h,0a6h,020h,0b6h	;9c8f   '●●●●●●●●●   ト゛ウク゛ ヲ カク 1
	defb 0b8h,020h,031h	;9ca7
	defb 000h
l1990_fin:
l2000:	defw l2000_fin,2000		;9cab   2000
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;9caf   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,011h,020h,0dah	;9cb9   IF IV(I)=0 THEN
	defb 020h,00eh,0dah,007h,020h	;9cc4    2010 
	defb 03ah,0a1h,020h,057h,0efh,049h,0f1h,012h,03ah	;9cc9   ELSE W=I+1:
	defb 083h	;9cd2   NEXT
	defb 000h
l2000_fin:
l2010:	defw l2010_fin,2010		;9cd4   2010
	defb 0d6h,028h,00fh,064h,02ch,00fh,068h,029h,0f2h,028h,00fh,0adh,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,014h,020h,0d9h	;9cd8   COPY(100,104)-(173,W*9+120),3 TO (80,7),0
	defb 020h,028h,00fh,050h,02ch,018h,029h,02ch,011h	;9cf0
	defb 000h
l2010_fin:
l2020:	defw l2020_fin,2020		;9cfa   2020
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9cfe   IF INKEY$<>"" THEN
	defb 020h,00eh,0e4h,007h	;9d07    2020
	defb 000h
l2020_fin:
l2030:	defw l2030_fin,2030		;9d0c   2030
	defb 08eh	;9d10   RETURN
	defb 000h
l2030_fin:

; Prepara el marco de la bolsa con los nombres de lo que se lleva
l2040:	defw l2040_fin,2040		;9d12   2040
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh,020h,0a6h,020h,0b6h	;9d16   '●●●●●●●●●   ト゛ウク゛ ヲ カク 2
	defb 0b8h,020h,032h	;9d2e
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;9d32   2050
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9d36   SETPAGE,3:
	defb 0afh,028h,00fh,060h,02ch,00fh,068h,029h,0f2h,028h,00fh,0e1h,02ch,00fh,082h,029h,02ch,011h,02ch,042h,046h	;9d3e   LINE(96,104)-(225,130),0,BF
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;9d54   2060
	defb 08ch,020h,00eh,0deh,008h,03ah	;9d58   RESTORE 2270:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;9d5e   FOR I=1 TO 7:
	defb 087h,020h,042h,024h,028h,049h,029h,03ah	;9d68   READ B$(I):
	defb 083h	;9d70   NEXT
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;9d72   2070
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;9d76   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,011h,020h,0dah	;9d80   IF IV(I)=0 THEN
	defb 020h,00eh,020h,008h,020h	;9d8b    2080 
	defb 03ah,0a1h,020h,057h,0efh,049h,0f1h,012h,03ah	;9d90   ELSE W=I+1:
	defb 083h	;9d99   NEXT
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;9d9b   2080
	defb 0afh,028h,00fh,064h,02ch,00fh,06bh,029h,0f2h,028h,00fh,0adh,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,011h,02ch,042h	;9d9f   LINE(100,107)-(173,W*9+120),0,BF:
	defb 046h,03ah	;9db7
	defb 0afh,028h,00fh,064h,02ch,00fh,06bh,029h,0f2h,028h,00fh,0adh,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,00fh,00fh,02ch	;9db9   LINE(100,107)-(173,W*9+120),15,B
	defb 042h	;9dd1
	defb 000h
l2080_fin:
l2090:	defw l2090_fin,2090		;9dd3   2090
	defb 0afh,028h,00fh,075h,02ch,00fh,06bh,029h,0f2h,028h,00fh,076h,02ch,00fh,06bh,029h,02ch,011h,03ah	;9dd7   LINE(117,107)-(118,107),0:
	defb 0c2h,028h,00fh,077h,02ch,00fh,068h,029h,03ah	;9dea   PSET(119,104):
	defb 091h,023h,012h,02ch,022h,0e4h,0deh,093h,098h,0deh,022h	;9df3   PRINT#1,"と゛うく゛"
	defb 000h
l2090_fin:
;     Objetos
l2100:	defw l2100_fin,2100		;9dff   2100
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,057h,0f2h,012h,03ah	;9e03   FOR I=0 TO W-1:
	defb 0c2h,028h,00fh,073h,02ch,049h,0f3h,01ah,0f1h,00fh,075h,029h,03ah	;9e0f   PSET(115,I*9+117):
	defb 091h,023h,012h,02ch,042h,024h,028h,049h,056h,028h,049h,029h,029h,03ah	;9e1c   PRINT#1,B$(IV(I)):
	defb 083h	;9e2a   NEXT
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;9e2c   2110
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;9e30   SETPAGE,0
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;9e38   2120
	defb 08eh	;9e3c   RETURN
	defb 000h
l2120_fin:

; El triangulo de "sigue": espera y sube el texto un renglon
l2130:	defw l2130_fin,2130		;9e3e   2130
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0cch,0deh,0ddh,0bch,0aeh,0b3h,020h,0c9h,020h	;9e42   '●●●●●●●●●   フ゛ンショウ ノ スクロール
	defb 0bdh,0b8h,0dbh,0b0h,0d9h	;9e5a
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;9e60   2140
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9e64   IF INKEY$<>"" THEN
	defb 020h,00eh,05ch,008h,020h	;9e6d    2140 
	defb 03ah,0a1h,020h,0b3h,0c7h,020h,012h,02ch,028h,00fh,079h,02ch,00fh,0c1h,029h,02ch,00fh,00ah	;9e72   ELSE PUTSPRITE 1,(121,193),10
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;9e85   2150
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h	;9e89   IF STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9ea1
	defb 020h,00eh,070h,008h,020h	;9ead    2160 
	defb 03ah,0a1h,020h,00eh,066h,008h	;9eb2   ELSE 2150
	defb 000h
l2150_fin:

; Respiro y fuera el triangulo
l2160:	defw l2160_fin,2160		;9eb9   2160
	defb 08dh,020h,00eh,098h,008h,03ah	;9ebd   GOSUB 2200:
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;9ec3   PUTSPRITE 1,(0,215)
	defb 000h
l2160_fin:

; El triangulo de "sigue": espera y sube el texto un renglon
l2170:	defw l2170_fin,2170		;9ecf   2170
	defb 0d6h,028h,00fh,016h,02ch,00fh,0afh,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,016h	;9ed3   COPY(22,175)-(249,199),0 TO (22,165),2
	defb 02ch,00fh,0a5h,029h,02ch,013h	;9eeb
	defb 000h
l2170_fin:
l2180:	defw l2180_fin,2180		;9ef2   2180
	defb 0d6h,028h,00fh,016h,02ch,00fh,0a5h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,016h	;9ef6   COPY(22,165)-(249,199),2 TO (22,165),0:
	defb 02ch,00fh,0a5h,029h,02ch,011h,03ah	;9f0e
	defb 08eh	;9f15   RETURN
	defb 000h
l2180_fin:

; Un respiro entre movimientos del cursor
l2190:	defw l2190_fin,2190		;9f17   2190   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,04fh,055h,04eh,044h	;9f1b   '●●●●●●●●●   SOUND
	defb 000h
l2190_fin:
l2200:	defw l2200_fin,2200		;9f30   2200
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;9f34   FOR I=1 TO 15:
	defb 083h,03ah	;9f3f   NEXT:
	defb 08eh	;9f41   RETURN
	defb 000h
l2200_fin:

; La musica se va apagando y se para
l2210:	defw l2210_fin,2210		;9f43   2210
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,030h,029h	;9f47   _MGSND(4,128,48)
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;9f57   2220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,090h,001h,03ah	;9f5b   FOR I=1 TO 400:
	defb 083h,03ah	;9f67   NEXT:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;9f69   _CLRSD:
	defb 08eh	;9f70   RETURN
	defb 000h
l2220_fin:

; Los datos
l2230:	defw l2230_fin,2230		;9f72   2230   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,044h,041h,054h,041h,020h,050h,04fh,04fh,04ch	;9f76   '●●●●●●●●●   DATA POOL
	defb 000h
l2230_fin:

; Los ocho hechizos
l2240:	defw l2240_fin,2240		;9f8f   2240
	defb 084h,020h,0ceh,0deh,0bbh,0deh,0d1h,02ch,0b9h,0deh,0dbh,0d1h,02ch,0cah,0dfh,0d7h,0d1h,0d8h,0b1h,02ch,0bbh,0d9h,0bdh,0c4h	;9f93   DATA ホ゛サ゛ム,ケ゛ロム,ハ゜ラムリア,サルスト,レリンク゛,ホ゛サ゛リアム,ケ゛ロリアム,タキオミリア
	defb 02ch,0dah,0d8h,0ddh,0b8h,0deh,02ch,0ceh,0deh,0bbh,0deh,0d8h,0b1h,0d1h,02ch,0b9h,0deh,0dbh,0d8h,0b1h,0d1h,02ch,0c0h,0b7h	;9fab
	defb 0b5h,0d0h,0d8h,0b1h	;9fc3
	defb 000h
l2240_fin:
;     Bozam
;     Gerom
;     Paramuria
;     Sarusuto
;     Rering
;     Bozariam
;     Geroriam
;     Takiomiria

; El nivel que hay que pasar para saber cada uno
l2250:	defw l2250_fin,2250		;9fc8   2250
	defb 084h,020h,031h,02ch,033h,02ch,035h,02ch,038h,02ch,031h,033h,02ch,031h,036h,02ch,032h,030h,02ch,032h,034h	;9fcc   DATA 1,3,5,8,13,16,20,24
	defb 000h
l2250_fin:

; Los MP que cuesta cada uno
l2260:	defw l2260_fin,2260		;9fe2   2260
	defb 084h,020h,033h,02ch,032h,02ch,034h,02ch,038h,02ch,031h,032h,02ch,031h,036h,02ch,031h,036h,02ch,031h,038h	;9fe6   DATA 3,2,4,8,12,16,16,18
	defb 000h
l2260_fin:

; Los siete objetos
l2270:	defw l2270_fin,2270		;9ffc   2270
	defb 084h,020h,0f4h,098h,09fh,093h,02ch,0efh,097h,0f3h,0e9h,02ch,09ah,093h,09dh,092h,02ch,0dch,0b2h,0ddh,02ch,0efh,0eeh,093h	;a000   DATA やくそう,まきもの,こうすい,ワイン,まほうのたま,もんしょう,かみのかか゛み
	defb 0e9h,0e0h,0efh,02ch,0f3h,0fdh,09ch,08eh,093h,02ch,096h,0f0h,0e9h,096h,096h,0deh,0f0h	;a018
	defb 000h
l2270_fin:
;     Hierba
;     Pergamino
;     Perfume
;     Vino
;     Orbe magico
;     Emblema
;     Espejo divino

; Empieza una pelea: calla la musica, destellos en los marcos y ventana en negro
l2280:	defw l2280_fin,2280		;a02a   2280
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,0cah,0deh,0c4h,0d9h,0d3h,0b0h,0c4h,0deh	;a02e   '●●●●     ハ゛トルモート゛
	defb 000h
l2280_fin:
l2290:	defw l2290_fin,2290		;a043   2290
	defb 042h,054h,0efh,012h	;a047   BT=1
	defb 000h
l2290_fin:
l2300:	defw l2300_fin,2300		;a04c   2300
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,030h,029h	;a050   _MGSND(4,128,48)
	defb 000h
l2300_fin:
l2310:	defw l2310_fin,2310		;a060   2310
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;a064   FOR I=1 TO 7:
	defb 0bdh,0efh,028h,00fh,00ah,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;a06e   COLOR=(10,7,7,7):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,018h,02ch,018h,02ch,011h,029h	;a07b   COLOR=(15,7,7,0)
	defb 000h
l2310_fin:
l2320:	defw l2320_fin,2320		;a088   2320
	defb 0bdh,0efh,028h,00fh,00ah,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;a08c   COLOR=(10,7,7,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;a099   COLOR=(15,7,7,7):
	defb 083h	;a0a6   NEXT
	defb 000h
l2320_fin:
l2330:	defw l2330_fin,2330		;a0a8   2330
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;a0ac   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;a0b6   PUTSPRITE I,(0,215):
	defb 083h	;a0c2   NEXT
	defb 000h
l2330_fin:
l2340:	defw l2340_fin,2340		;a0c4   2340
	defb 0afh,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,02ch,042h,046h	;a0c8   LINE(26,26)-(137,137),0,BF
	defb 000h
l2340_fin:

; Al azar entre los de la cueva
l2350:	defw l2350_fin,2350		;a0de   2350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0bch,0adh,0c2h,0b9h	;a0e2   '●●●●●●●●●●●   テキ シュツケ゛ン
	defb 0deh,0ddh	;a0fa
	defb 000h
l2350_fin:
l2360:	defw l2360_fin,2360		;a0fd   2360
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a101   A=RND(-TIME):
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,015h,0f1h,012h,029h	;a10a   A=INT(RND(1)*4+1)
	defb 000h
l2360_fin:

; Los cuatro monstruos, por igual
l2370:	defw l2370_fin,2370		;a11a   2370
	defb 08ch,020h,00eh,0c8h,00fh,03ah	;a11e   RESTORE 4040:
	defb 051h,0efh,041h	;a124   Q=A
	defb 000h
l2370_fin:

; Los datos del monstruo: X, Y y tamanio del dibujo, nombre y A(1) a A(9): HP, ataque, defensa, rapidez, % de huir, % de aguantar un hechizo, hechizo, dinero y experiencia
l2380:	defw l2380_fin,2380		;a128   2380
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0beh,0afh,0c4h,0b1h	;a12c   '●●●●●●●●●●●   テキ セットアッフ゜
	defb 0afh,0cch,0dfh	;a144
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;a148   2390
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;a14c   FOR I=1 TO Q:
	defb 087h,020h,058h,02ch,059h,02ch,056h,02ch,04dh,024h,02ch,041h,028h,012h,029h,02ch,041h,028h,013h,029h,02ch,041h,028h,014h	;a156   READ X,Y,V,M$,A(1),A(2),A(3),A(4),A(5),A(6),A(7),A(8),A(9):
	defb 029h,02ch,041h,028h,015h,029h,02ch,041h,028h,016h,029h,02ch,041h,028h,017h,029h,02ch,041h,028h,018h,029h,02ch,041h,028h	;a16e
	defb 019h,029h,02ch,041h,028h,01ah,029h,03ah	;a186
	defb 083h	;a18e   NEXT
	defb 000h
l2390_fin:

; Lo pinta: 48 x 26 puntos los pequenios y 48 x 52 los grandes
l2400:	defw l2400_fin,2400		;a190   2400
	defb 08bh,020h,056h,0efh,012h,020h,0dah	;a194   IF V=1 THEN
	defb 020h,0d6h,028h,058h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,02fh,02ch,059h,0f1h,00fh,019h,029h,02ch,014h,020h,0d9h,020h	;a19b    COPY(X,Y)-(X+47,Y+25),3 TO (57,68),0:
	defb 028h,00fh,039h,02ch,00fh,044h,029h,02ch,011h,03ah	;a1b3
	defb 089h,020h,00eh,074h,009h	;a1bd   GOTO 2420
	defb 000h
l2400_fin:
l2410:	defw l2410_fin,2410		;a1c3   2410
	defb 0d6h,028h,058h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,02fh,02ch,059h,0f1h,00fh,033h,029h,02ch,014h,020h,0d9h,020h,028h	;a1c7   COPY(X,Y)-(X+47,Y+51),3 TO (57,55),0
	defb 00fh,039h,02ch,00fh,037h,029h,02ch,011h	;a1df
	defb 000h
l2410_fin:

; Musica 6, copia del dibujo en la pagina 2 y "ha aparecido"
l2420:	defw l2420_fin,2420		;a1e8   2420
	defb 05fh,053h,04fh,055h,054h,028h,017h,029h	;a1ec   _SOUT(6)
	defb 000h
l2420_fin:
l2430:	defw l2430_fin,2430		;a1f5   2430
	defb 0d6h,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,020h,0d9h,020h,028h,00fh,039h	;a1f9   COPY(57,55)-(104,106),0 TO (57,55),2
	defb 02ch,00fh,037h,029h,02ch,013h	;a211
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;a218   2440
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a21c   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,096h,0deh,020h,091h,0f7h,0fch,0fah,0e0h,021h,022h	;a225   PRINT#1,M$+"か゛ あらわれた!"
	defb 000h
l2440_fin:
;     ha aparecido!

; Nadie dormido (SW el, WS yo), nadie sellado (SE, ES), ataque normal (ST) y sin refuerzo (TK)
l2450:	defw l2450_fin,2450		;a238   2450
	defb 053h,057h,0efh,011h,03ah	;a23c   SW=0:
	defb 053h,045h,0efh,011h,03ah	;a241   SE=0:
	defb 053h,054h,0efh,048h,050h,028h,016h,029h,03ah	;a246   ST=HP(5):
	defb 057h,053h,0efh,011h,03ah	;a24f   WS=0:
	defb 045h,053h,0efh,011h,03ah	;a254   ES=0:
	defb 054h,04bh,0efh,011h	;a259   TK=0
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;a25e   2460
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;a262   FOR I=1 TO 200:
	defb 083h,03ah	;a26d   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0afh,029h,02ch,011h,02ch,042h,046h	;a26f   LINE(11,161)-(249,175),0,BF
	defb 000h
l2460_fin:

; Si el heroe duerme, cada turno despierta una vez de cada tres
l2470:	defw l2470_fin,2470		;a285   2470
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a289   A=RND(-TIME):
	defb 08bh,020h,057h,053h,0efh,011h,020h,0dah	;a292   IF WS=0 THEN
	defb 020h,00eh,0ceh,009h	;a29a    2510
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;a29f   2480
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;a2a3   A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;a2b3   IF A=2 THEN
	defb 020h,00eh,0bah,009h,020h	;a2ba    2490 
	defb 03ah,0a1h,020h,00eh,0c4h,009h	;a2bf   ELSE 2500
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;a2c6   2490
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a2ca   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0f2h,086h,020h,09bh,0efh,09ch,0e0h,021h,022h,03ah	;a2d3   PRINT#1,NA$+"は めを さました!":
	defb 057h,053h,0efh,011h,03ah	;a2e8   WS=0:
	defb 089h,020h,00eh,04ah,00bh	;a2ed   GOTO 2890
	defb 000h
l2490_fin:
;     se ha despertado!
l2500:	defw l2500_fin,2500		;a2f3   2500
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a2f7   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;a300   PRINT#1,NA$+"は ねむっている。":
	defb 089h,020h,00eh,04ah,00bh	;a314   GOTO 2890
	defb 000h
l2500_fin:
;     esta durmiendo.

; El menu de pelea: luchar, hechizo, objeto y huir
l2510:	defw l2510_fin,2510		;a31a   2510
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a31e   IF INKEY$<>"" THEN
	defb 020h,00eh,0ceh,009h	;a327    2510
	defb 000h
l2510_fin:
l2520:	defw l2520_fin,2520		;a32c   2520
	defb 0d6h,028h,00fh,05ah,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,03bh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;a330   COPY(90,7)-(153,59),0 TO (160,48),2
	defb 00fh,030h,029h,02ch,013h	;a348
	defb 000h
l2520_fin:
l2530:	defw l2530_fin,2530		;a34e   2530
	defb 0d6h,028h,00fh,080h,02ch,00fh,032h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,066h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,05ah	;a352   COPY(128,50)-(191,102),1 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;a36a
	defb 000h
l2530_fin:

; Elige
l2540:	defw l2540_fin,2540		;a370   2540
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,00fh,013h,029h,02ch,00fh,00ah,03ah	;a374   PUTSPRITE 0,(96,19),10:
	defb 059h,0efh,00fh,013h,03ah	;a384   Y=19:
	defb 051h,0efh,012h	;a389   Q=1
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;a38d   2550
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;a391   FOR I=1 TO 50:
	defb 083h	;a39c   NEXT
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;a39e   2560
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;a3a2   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;a3b2   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;a3b9    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,032h,00ah,020h	;a3cb    2610 
	defb 03ah,0a1h,020h,00eh,000h,00ah	;a3d0   ELSE 2560
	defb 000h
l2560_fin:
l2570:	defw l2570_fin,2570		;a3d7   2570
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;a3db   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;a3e8    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;a3ef   Y=Y-9:
	defb 089h,020h,00eh,028h,00ah	;a3f5   GOTO 2600
	defb 000h
l2570_fin:
l2580:	defw l2580_fin,2580		;a3fb   2580
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,015h,020h,0dah	;a3ff   IF S=5 AND Q<4 THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;a40c    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,03ah	;a413   Y=Y+9:
	defb 089h,020h,00eh,028h,00ah	;a419   GOTO 2600
	defb 000h
l2580_fin:
l2590:	defw l2590_fin,2590		;a41f   2590
	defb 089h,020h,00eh,000h,00ah	;a423   GOTO 2560
	defb 000h
l2590_fin:
l2600:	defw l2600_fin,2600		;a429   2600
	defb 08dh,020h,00eh,082h,00fh,03ah	;a42d   GOSUB 3970:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,03ah	;a433   PUTSPRITE 0,(96,Y):
	defb 089h,020h,00eh,000h,00ah	;a43f   GOTO 2560
	defb 000h
l2600_fin:

; A lo que se haya elegido
l2610:	defw l2610_fin,2610		;a445   2610
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;a449   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,064h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;a455   COPY(160,48)-(223,100),2 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;a46d
	defb 000h
l2610_fin:
l2620:	defw l2620_fin,2620		;a473   2620
	defb 095h,020h,051h,020h,089h,020h,00eh,0fah,00ah,02ch,00eh,0bch,002h,02ch,00eh,074h,004h,02ch,00eh,046h,00ah	;a477   ON Q GOTO 2810,700,1140,2630
	defb 000h
l2620_fin:

; Huir. Con el enemigo dormido sale siempre
l2630:	defw l2630_fin,2630		;a48d   2630
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c6h,0b9h,0deh,0d9h	;a491   '●●●●●●●●●●●   ニケ゛ル
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;a4a7   2640
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a4ab   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e6h,099h,0deh,0e0h,0deh,09ch,0e0h,021h,022h	;a4b4   PRINT#1,NA$+"は にけ゛た゛した!"
	defb 000h
l2640_fin:
;     huye!
l2650:	defw l2650_fin,2650		;a4c9   2650
	defb 05fh,053h,04fh,055h,054h,028h,00fh,015h,029h	;a4cd   _SOUT(21)
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;a4d7   2660
	defb 08bh,020h,053h,057h,020h,0dah	;a4db   IF SW THEN
	defb 020h,00eh,08ch,00ah	;a4e1    2700
	defb 000h
l2660_fin:

; Hasta el nivel 7 falla una de cada tres; despues, una de cada cuatro
l2670:	defw l2670_fin,2670		;a4e6   2670
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a4ea   A=RND(-TIME):
	defb 08bh,020h,048h,050h,028h,011h,029h,0eeh,018h,020h,0dah	;a4f3   IF HP(0)>7 THEN
	defb 020h,00eh,078h,00ah	;a4fe    2680
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;a503   2680
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;a507   S=INT(RND(1)*3+1):
	defb 08bh,020h,053h,0efh,013h,020h,0dah	;a517   IF S=2 THEN
	defb 020h,00eh,0a0h,00ah	;a51e    2720
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;a523   2690
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,015h,0f1h,012h,029h,03ah	;a527   S=INT(RND(1)*4+1):
	defb 08bh,020h,053h,0efh,013h,020h,0dah	;a537   IF S=2 THEN
	defb 020h,00eh,0a0h,00ah	;a53e    2720
	defb 000h
l2690_fin:

; Lo consigue
l2700:	defw l2700_fin,2700		;a543   2700
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h,03ah	;a547   LINE(57,55)-(104,106),0,BF:
	defb 08dh,020h,00eh,0a2h,008h	;a55d   GOSUB 2210
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;a563   2710
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;a567   LINE(11,161)-(249,199),0,BF:
	defb 05fh,053h,04fh,055h,054h,028h,015h,029h,03ah	;a57d   _SOUT(4):
	defb 089h,020h,00eh,05ah,00fh	;a586   GOTO 3930
	defb 000h
l2710_fin:

; "Pero te ha cerrado el paso"
l2720:	defw l2720_fin,2720		;a58c   2720
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a590   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0efh,0fch,0f8h,09ah,0efh,0fah,0e0h,021h,022h	;a599   PRINT#1,"しかし まわりこまれた!"
	defb 000h
l2720_fin:
;     Pero le han cerrado el paso!

; Pausa, y le toca al enemigo
l2730:	defw l2730_fin,2730		;a5ac   2730
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;a5b0   FOR I=1 TO 200:
	defb 083h	;a5bb   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;a5bd   2740
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;a5c1   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,02ah,00dh	;a5d7   GOTO 3370
	defb 000h
l2740_fin:

; Gerom: de 8 a 19 de danio
l2750:	defw l2750_fin,2750		;a5dd   2750   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0bah,0b3h	;a5e1   '●●●●●●●●●●   シ゛ュモン コウカ
	defb 0b6h	;a5f9
	defb 000h
l2750_fin:
l2760:	defw l2760_fin,2760		;a5fb   2760
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ch,0f1h,019h,029h,03ah	;a5ff   D=INT(RND(1)*12+8):
	defb 08eh,020h,00eh,072h,00bh	;a610   RETURN 2930
	defb 000h
l2760_fin:

; Paramuria: lo duerme
l2770:	defw l2770_fin,2770		;a616   2770
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a61a   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,086h,020h,0e8h,0f1h,0f7h,09eh,0e0h,021h,022h,03ah	;a623   PRINT#1,M$+"を ねむらせた!":
	defb 053h,057h,0efh,012h,03ah	;a635   SW=1:
	defb 08eh	;a63a   RETURN
	defb 000h
l2770_fin:
;     se ha dormido!

; Sarusuto: le sella los hechizos
l2780:	defw l2780_fin,2780		;a63c   2780
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a640   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,0ech,093h,09ch,0deh,09ah,0f2h,0e0h	;a649   PRINT#1,M$+"の し゛ゅもんを ふうし゛こめた!":
	defb 021h,022h,03ah	;a661
	defb 053h,045h,0efh,012h,03ah	;a664   SE=1:
	defb 08eh	;a669   RETURN
	defb 000h
l2780_fin:
;     se ha quedado sin hechizos!

; Geroriam: de 41 a 68 de danio
l2790:	defw l2790_fin,2790		;a66b   2790
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01ch,0f1h,00fh,029h,029h,03ah	;a66f   D=INT(RND(1)*28+41):
	defb 08eh,020h,00eh,072h,00bh	;a681   RETURN 2930
	defb 000h
l2790_fin:

; Takiomiria: el ataque de uno por 1,2
l2800:	defw l2800_fin,2800		;a687   2800
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a68b   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0f8h,08eh,098h,096h,0deh,020h,091h,096h	;a694   PRINT#1,NA$+"の こうけ゛きりょくか゛ あか゛った!":
	defb 0deh,08fh,0e0h,021h,022h,03ah	;a6ac
	defb 053h,054h,0efh,048h,050h,028h,016h,029h,0f3h,01dh,041h,012h,000h,000h,03ah	;a6b2   ST=HP(5)*1.2:
	defb 08eh	;a6c1   RETURN
	defb 000h
l2800_fin:
;     tiene mas fuerza de ataque!

; Luchar
l2810:	defw l2810_fin,2810		;a6c3   2810
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c0h,0c0h,0b6h,0b3h	;a6c7   '●●●●●●●●●●   タタカウ
	defb 000h
l2810_fin:
l2820:	defw l2820_fin,2820		;a6dc   2820
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a6e0   A=RND(-TIME):
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a6e9   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;a6f2   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2820_fin:
;     ataca!
l2830:	defw l2830_fin,2830		;a705   2830
	defb 05fh,053h,04fh,055h,054h,028h,00fh,018h,029h	;a709   _SOUT(24)
	defb 000h
l2830_fin:
l2840:	defw l2840_fin,2840		;a713   2840
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a717   FOR I=1 TO 100:
	defb 083h	;a722   NEXT
	defb 000h
l2840_fin:

; Falla una de cada veinte si se es mas rapido, y una de cada diez si no
l2850:	defw l2850_fin,2850		;a724   2850
	defb 08bh,020h,048h,050h,028h,015h,029h,0eeh,041h,028h,015h,029h,020h,0dah	;a728   IF HP(4)>A(4) THEN
	defb 020h,053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;a736    S=INT(RND(1)*20+1):
	defb 08bh,020h,053h,0efh,00fh,00ah,020h,0dah	;a748   IF S=10 THEN
	defb 020h,00eh,036h,00bh,020h	;a750    2870 
	defb 03ah,0a1h,020h,00eh,054h,00bh	;a755   ELSE 2900
	defb 000h
l2850_fin:
l2860:	defw l2860_fin,2860		;a75c   2860
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;a760   S=INT(RND(1)*10+1):
	defb 08bh,020h,053h,0efh,016h,020h,0dah	;a771   IF S=5 THEN
	defb 020h,00eh,036h,00bh,020h	;a778    2870 
	defb 03ah,0a1h,020h,00eh,054h,00bh	;a77d   ELSE 2900
	defb 000h
l2860_fin:

; Fallo
l2870:	defw l2870_fin,2870		;a784   2870
	defb 05fh,053h,04fh,055h,054h,028h,00fh,014h,029h	;a788   _SOUT(20)
	defb 000h
l2870_fin:
l2880:	defw l2880_fin,2880		;a792   2880
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a796   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0d0h,0bdh,021h,022h,03ah	;a79f   PRINT#1,"ミス!":
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;a7a9   PSET(22,185):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0c0h,0deh,0d2h,0b0h,0bch,0deh,086h,020h,093h,099h,0e5h,092h,021h,022h	;a7b2   PRINT#1,M$+"は タ゛メーシ゛を うけない!"
	defb 000h
l2880_fin:
;     Falla!
;     no recibe danio!
l2890:	defw l2890_fin,2890		;a7cb   2890
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;a7cf   FOR I=1 TO 200:
	defb 083h,03ah	;a7da   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;a7dc   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,02ah,00dh	;a7f2   GOTO 3370
	defb 000h
l2890_fin:

; El danio, con la misma cuenta que en el campo
l2900:	defw l2900_fin,2900		;a7f8   2900
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,0f4h,00fh,00ah,03ah	;a7fc   A=INT(RND(1)*5+10)/10:
	defb 044h,0efh,0ffh,085h,028h,028h,028h,053h,054h,0f1h,048h,050h,028h,015h,029h,029h,0f4h,01dh,041h,015h,000h,000h,029h,0f4h	;a810   D=INT(((ST+HP(4))/1.5)/A-(A(3)+A(4)*1.4))
	defb 041h,0f2h,028h,041h,028h,014h,029h,0f1h,041h,028h,015h,029h,0f3h,01dh,041h,014h,000h,000h,029h,029h	;a828
	defb 000h
l2900_fin:

; Un aniadido al danio segun el nivel que se quedo en comentario
l2910:	defw l2910_fin,2910		;a83d   2910
	defb 03ah,08fh,0e6h,041h,03dh,049h,04eh,054h,028h,052h,04eh,044h,028h,031h,029h,02ah,048h,050h,028h,030h,029h,029h,03ah,044h	;a841   'A=INT(RND(1)*HP(0)):D=D+A
	defb 03dh,044h,02bh,041h	;a859
	defb 000h
l2910_fin:

; El danio: (ataque + rapidez) / 1,5, entre 1,0 a 1,4 al azar, menos la defensa y 1,4 veces la rapidez del otro. Si no llega a 1, de 2 a nivel + 1
l2920:	defw l2920_fin,2920		;a85e   2920
	defb 08bh,020h,044h,0f0h,012h,020h,0dah	;a862   IF D<1 THEN
	defb 020h,044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,048h,050h,028h,011h,029h,0f1h,013h,029h	;a869    D=INT(RND(1)*HP(0)+2)
	defb 000h
l2920_fin:

; Lo dice y el monstruo parpadea cuatro veces
l2930:	defw l2930_fin,2930		;a87e   2930
	defb 05fh,053h,04fh,055h,054h,028h,00fh,010h,029h	;a882   _SOUT(16)
	defb 000h
l2930_fin:
l2940:	defw l2940_fin,2940		;a88c   2940
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a890   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e6h,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,044h,029h,02ch,013h,02ch,014h	;a899   PRINT#1,M$+"に "+MID$(STR$(D),2,3)+"のタ゛メーシ゛!"
	defb 029h,0f1h,022h,0e9h,0c0h,0deh,0d2h,0b0h,0bch,0deh,021h,022h	;a8b1
	defb 000h
l2940_fin:
;     (particula: a)
;     de danio!
l2950:	defw l2950_fin,2950		;a8be   2950
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,015h,03ah	;a8c2   FOR I=1 TO 4:
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h,03ah	;a8cc   LINE(57,55)-(104,106),0,BF:
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;a8e2   FOR J=1 TO 15:
	defb 083h	;a8ed   NEXT
	defb 000h
l2950_fin:
l2960:	defw l2960_fin,2960		;a8ef   2960
	defb 0d6h,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,039h	;a8f3   COPY(57,55)-(104,106),2 TO (57,55),0:
	defb 02ch,00fh,037h,029h,02ch,011h,03ah	;a90b
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;a912   FOR J=1 TO 15:
	defb 083h,020h,04ah,02ch,049h	;a91d   NEXT J,I
	defb 000h
l2960_fin:
l2970:	defw l2970_fin,2970		;a923   2970
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a927   FOR I=1 TO 100:
	defb 083h,03ah	;a932   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;a934   LINE(11,161)-(249,199),0,BF
	defb 000h
l2970_fin:

; Le quita los HP
l2980:	defw l2980_fin,2980		;a94a   2980
	defb 041h,028h,012h,029h,0efh,041h,028h,012h,029h,0f2h,044h,03ah	;a94e   A(1)=A(1)-D:
	defb 08bh,020h,041h,028h,012h,029h,0f0h,012h,020h,0dah	;a95a   IF A(1)<1 THEN
	defb 020h,00eh,0aeh,00bh,020h	;a964    2990 
	defb 03ah,0a1h,020h,00eh,02ah,00dh	;a969   ELSE 3370
	defb 000h
l2980_fin:

; Muerto: dice la experiencia y el dinero, que va entre 1 y 1,4 veces lo apuntado
l2990:	defw l2990_fin,2990		;a970   2990
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h,03ah	;a974   LINE(57,55)-(104,106),0,BF:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a98a   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,086h,020h,0e0h,095h,09ch,0e0h,021h,022h	;a993   PRINT#1,M$+"を たおした!"
	defb 000h
l2990_fin:
;     vencido!
l3000:	defw l3000_fin,3000		;a9a4   3000
	defb 08dh,020h,00eh,0a2h,008h,03ah	;a9a8   GOSUB 2210:
	defb 05fh,053h,04fh,055h,054h,028h,015h,029h	;a9ae   _SOUT(4)
	defb 000h
l3000_fin:
l3005:	defw l3005_fin,3005		;a9b7   3005
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,0f4h,00fh,00ah,03ah	;a9bb   A=INT(RND(1)*5+10)/10:
	defb 041h,028h,019h,029h,0efh,0ffh,085h,028h,041h,028h,019h,029h,0f3h,041h,029h	;a9cf   A(8)=INT(A(8)*A)
	defb 000h
l3005_fin:
l3010:	defw l3010_fin,3010		;a9df   3010
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a9e3   PSET(22,175):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,028h,01ah,029h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,0ceh,0dfh	;a9ec   PRINT#1,MID$(STR$(A(9)),2,3)+"ホ゜イント の けいけんちを かくとく!"
	defb 0b2h,0ddh,0c4h,020h,0e9h,020h,099h,092h,099h,0fdh,0e1h,086h,020h,096h,098h,0e4h,098h,021h,022h	;aa04
	defb 000h
l3010_fin:
;     puntos de experiencia ganados.
l3020:	defw l3020_fin,3020		;aa18   3020
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;aa1c   PSET(22,185):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,028h,019h,029h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,0bah,0deh	;aa25   PRINT#1,MID$(STR$(A(8)),2,3)+"コ゛ールト゛を てにいれた!"
	defb 0b0h,0d9h,0c4h,0deh,086h,020h,0e3h,0e6h,092h,0fah,0e0h,021h,022h	;aa3d
	defb 000h
l3020_fin:
;     monedas ganadas.

; Los suma; con nivel 30 la experiencia ya no
l3030:	defw l3030_fin,3030		;aa4b   3030
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f1h,041h,028h,019h,029h	;aa4f   HP(9)=HP(9)+A(8)
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;aa60   3040
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;aa64   PSET(210,101):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h,029h,02ch,013h,02ch,016h,029h	;aa6d   PRINT#1,MID$(STR$(HP(9)),2,5)
	defb 000h
l3040_fin:

; Suma la experiencia, salvo con nivel 30
l3050:	defw l3050_fin,3050		;aa83   3050
	defb 08bh,020h,048h,050h,028h,011h,029h,0efh,00fh,01eh,020h,0dah	;aa87   IF HP(0)=30 THEN
	defb 020h,00eh,012h,00ch,020h	;aa93    3090 
	defb 03ah,0a1h,020h,048h,050h,028h,00fh,00ah,029h,0efh,048h,050h,028h,00fh,00ah,029h,0f1h,041h,028h,01ah,029h	;aa98   ELSE HP(10)=HP(10)+A(9)
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;aaae   3060
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,06eh,029h,03ah	;aab2   PSET(210,110):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,00fh,00ah,029h,029h,02ch,013h,02ch,016h,029h	;aabb   PRINT#1,MID$(STR$(HP(10)),2,5)
	defb 000h
l3060_fin:

; Si no llega para subir de nivel, espera una tecla y al mapa
l3070:	defw l3070_fin,3070		;aad2   3070
	defb 041h,0efh,011h,03ah	;aad6   A=0:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,011h,029h,03ah	;aada   FOR I=1 TO HP(0):
	defb 041h,0efh,0ffh,085h,028h,041h,0f1h,028h,049h,0f5h,013h,0f3h,01dh,041h,012h,000h,000h,0f1h,012h,029h,029h,03ah	;aae8   A=INT(A+(I^2*1.2+1)):
	defb 083h	;aafe   NEXT
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;ab00   3080
	defb 08bh,020h,048h,050h,028h,00fh,00ah,029h,0eeh,041h,0f2h,012h,020h,0dah	;ab04   IF HP(10)>A-1 THEN
	defb 020h,00eh,026h,00ch	;ab12    3110
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;ab17   3090
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h	;ab1b   IF STICK(0) OR STICK(1) OR STRIG(1) OR STRIG(0) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,011h,029h,020h,0dah	;ab33
	defb 020h,00eh,01ch,00ch,020h	;ab3c    3100 
	defb 03ah,0a1h,020h,00eh,012h,00ch	;ab41   ELSE 3090
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;ab48   3100
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;ab4c   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,05ah,00fh	;ab62   GOTO 3930
	defb 000h
l3100_fin:

; Sube de nivel, uno por pelea como mucho
l3110:	defw l3110_fin,3110		;ab68   3110
	defb 08dh,020h,00eh,07ah,008h	;ab6c   GOSUB 2170
	defb 000h
l3110_fin:

; Una musica de subir de nivel (la 9) que se quedo en comentario
l3120:	defw l3120_fin,3120		;ab72   3120
	defb 03ah,08fh,0e6h,05fh,053h,04fh,055h,054h,028h,039h,029h	;ab76   '_SOUT(9)
	defb 000h
l3120_fin:

; Sube de nivel, uno por pelea como mucho
l3130:	defw l3130_fin,3130		;ab82   3130
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;ab86   PSET(22,185):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,0dah,0cdh,0deh,0d9h,096h,0deh,020h,091h,096h,0deh,0f8h,0efh,09ch	;ab8f   PRINT#1,NA$+"の レヘ゛ルか゛ あか゛りました。":
	defb 0e0h,0a1h,022h,03ah	;aba7
	defb 08dh,020h,00eh,052h,008h,03ah	;abab   GOSUB 2130:
	defb 048h,050h,028h,011h,029h,0efh,048h,050h,028h,011h,029h,0f1h,012h	;abb1   HP(0)=HP(0)+1
	defb 000h
l3130_fin:
;     ha subido de nivel.

; Lo que sube en este nivel
l3140:	defw l3140_fin,3140		;abbf   3140
	defb 08ch,020h,00eh,0d2h,00fh	;abc3   RESTORE 4050
	defb 000h
l3140_fin:
l3150:	defw l3150_fin,3150		;abc9   3150
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,048h,050h,028h,011h,029h,03ah	;abcd   FOR I=2 TO HP(0):
	defb 087h,020h,041h,028h,012h,029h,02ch,041h,028h,013h,029h,02ch,041h,028h,014h,029h,02ch,041h,028h,015h,029h,02ch,041h,028h	;abdb   READ A(1),A(2),A(3),A(4),A(5):
	defb 016h,029h,03ah	;abf3
	defb 083h	;abf6   NEXT
	defb 000h
l3150_fin:

; Lo va diciendo
l3160:	defw l3160_fin,3160		;abf8   3160
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;abfc   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,04dh,041h,058h,048h,050h,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,012h	;ac05   PRINT#1,"MAXHPか゛ "+MID$(STR$(A(1)),2,2)+"あか゛った!"
	defb 029h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;ac1d
	defb 000h
l3160_fin:
;     El MAXHP ha
;     subido!
l3170:	defw l3170_fin,3170		;ac2e   3170
	defb 048h,050h,028h,018h,029h,0efh,048h,050h,028h,018h,029h,0f1h,041h,028h,012h,029h,03ah	;ac32   HP(7)=HP(7)+A(1):
	defb 08dh,020h,00eh,052h,008h	;ac43   GOSUB 2130
	defb 000h
l3170_fin:
l3180:	defw l3180_fin,3180		;ac49   3180
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;ac4d   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,04dh,041h,058h,04dh,050h,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,013h	;ac56   PRINT#1,"MAXMPか゛ "+MID$(STR$(A(2)),2,2)+"あか゛った!"
	defb 029h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;ac6e
	defb 000h
l3180_fin:
;     El MAXMP ha
;     subido!
l3190:	defw l3190_fin,3190		;ac7f   3190
	defb 048h,050h,028h,019h,029h,0efh,048h,050h,028h,019h,029h,0f1h,041h,028h,013h,029h,03ah	;ac83   HP(8)=HP(8)+A(2):
	defb 08dh,020h,00eh,052h,008h	;ac94   GOSUB 2130
	defb 000h
l3190_fin:
l3200:	defw l3200_fin,3200		;ac9a   3200
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;ac9e   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,0e1h,096h,0f7h,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,014h,029h,029h	;aca7   PRINT#1,"ちからか゛ "+MID$(STR$(A(3)),2,2)+"あか゛った!":
	defb 02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h,03ah	;acbf
	defb 08dh,020h,00eh,052h,008h	;acce   GOSUB 2130
	defb 000h
l3200_fin:
;     La fuerza ha
;     subido!
l3210:	defw l3210_fin,3210		;acd4   3210
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;acd8   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,09dh,0eah,0deh,0f4h,09bh,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,015h	;ace1   PRINT#1,"すは゛やさか゛ "+MID$(STR$(A(4)),2,2)+"あか゛った!"
	defb 029h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;acf9
	defb 000h
l3210_fin:
;     La rapidez ha
;     subido!

; Y si toca hechizo nuevo. La experiencia se queda en 10.283
l3220:	defw l3220_fin,3220		;ad0a   3220
	defb 08bh,020h,041h,028h,016h,029h,0efh,011h,020h,0dah	;ad0e   IF A(5)=0 THEN
	defb 020h,00eh,0b2h,00ch	;ad18    3250
	defb 000h
l3220_fin:
l3230:	defw l3230_fin,3230		;ad1d   3230
	defb 08dh,020h,00eh,052h,008h,03ah	;ad21   GOSUB 2130:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;ad27   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,031h,0e2h,020h,095h,0eeh,0deh,094h,0e0h,021h,022h	;ad30   PRINT#1,"し゛ゅもんを 1つ おほ゛えた!"
	defb 000h
l3230_fin:
;     Ha aprendido un hechizo!
l3240:	defw l3240_fin,3240		;ad47   3240
	defb 08bh,020h,048h,050h,028h,00fh,00ah,029h,0eeh,01ch,02bh,028h,020h,0dah	;ad4b   IF HP(10)>10283 THEN
	defb 020h,048h,050h,028h,00fh,00ah,029h,0efh,01ch,02bh,028h	;ad59    HP(10)=10283
	defb 000h
l3240_fin:

; El ataque y la defensa suben con la fuerza y la rapidez
l3250:	defw l3250_fin,3250		;ad65   3250
	defb 042h,0efh,048h,050h,028h,016h,029h,0f2h,048h,050h,028h,014h,029h,03ah	;ad69   B=HP(5)-HP(3):
	defb 048h,050h,028h,014h,029h,0efh,048h,050h,028h,014h,029h,0f1h,041h,028h,014h,029h	;ad77   HP(3)=HP(3)+A(3)
	defb 000h
l3250_fin:
l3260:	defw l3260_fin,3260		;ad88   3260
	defb 048h,050h,028h,016h,029h,0efh,048h,050h,028h,014h,029h,0f1h,042h,03ah	;ad8c   HP(5)=HP(3)+B:
	defb 042h,0efh,048h,050h,028h,017h,029h,0f2h,048h,050h,028h,015h,029h	;ad9a   B=HP(6)-HP(4)
	defb 000h
l3260_fin:
l3270:	defw l3270_fin,3270		;ada8   3270
	defb 048h,050h,028h,015h,029h,0efh,048h,050h,028h,015h,029h,0f1h,041h,028h,015h,029h,03ah	;adac   HP(4)=HP(4)+A(4):
	defb 048h,050h,028h,017h,029h,0efh,048h,050h,028h,015h,029h,0f1h,042h	;adbd   HP(6)=HP(4)+B
	defb 000h
l3270_fin:

; Repinta los numeros
l3280:	defw l3280_fin,3280		;adcb   3280
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00ah	;adcf   FOR I=0 TO 10
	defb 000h
l3280_fin:
l3290:	defw l3290_fin,3290		;adda   3290
	defb 0c2h,028h,00fh,0d2h,02ch,049h,0f3h,01ah,0f1h,00fh,014h,029h,03ah	;adde   PSET(210,I*9+20):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,049h,029h,029h,02ch,013h,02ch,016h,029h,03ah	;adeb   PRINT#1,MID$(STR$(HP(I)),2,5):
	defb 083h,03ah	;ae01   NEXT:
	defb 089h,020h,00eh,012h,00ch	;ae03   GOTO 3090
	defb 000h
l3290_fin:

; Un hechizo en la pelea: si esta sellado no sale; los de ataque los aguanta el monstruo segun su A(6)
l3300:	defw l3300_fin,3300		;ae09   3300   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c0h,0c0h,0b6h,0b2h,020h,0c9h,020h,0bch	;ae0d   '●●●●●●●●●●   タタカイ ノ シ゛ュモン
	defb 0deh,0adh,0d3h,0ddh	;ae25
	defb 000h
l3300_fin:
l3310:	defw l3310_fin,3310		;ae2a   3310
	defb 08bh,020h,045h,053h,0efh,012h,020h,0dah	;ae2e   IF ES=1 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;ae36    PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,0ech,093h,09ch,0deh,09ah,0f2h,0f7h,0fah	;ae40   PRINT#1,"しかし し゛ゅもんは ふうし゛こめられている!":
	defb 0e3h,092h,0f9h,021h,022h,03ah	;ae58
	defb 089h,020h,00eh,020h,00dh	;ae5e   GOTO 3360
	defb 000h
l3310_fin:
;     Pero sus hechizos estan sellados!
l3320:	defw l3320_fin,3320		;ae64   3320
	defb 08bh,020h,051h,0efh,012h,020h,0f7h,020h,051h,0efh,017h,020h,0f7h,020h,051h,0efh,019h,020h,0dah	;ae68   IF Q=1 OR Q=6 OR Q=8 THEN
	defb 020h,00eh,016h,00dh	;ae7b    3350
	defb 000h
l3320_fin:
l3330:	defw l3330_fin,3330		;ae80   3330
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;ae84   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,028h,017h,029h,0f0h,041h,020h,0dah	;ae95   IF A(6)<A THEN
	defb 020h,00eh,016h,00dh	;ae9f    3350
	defb 000h
l3330_fin:
l3340:	defw l3340_fin,3340		;aea4   3340
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;aea8   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,097h,096h,0e5h,096h,08fh,0e0h,021h,022h	;aeb1   PRINT#1,"しかし し゛ゅもんは きかなかった!":
	defb 03ah	;aec9
	defb 089h,020h,00eh,020h,00dh	;aeca   GOTO 3360
	defb 000h
l3340_fin:
;     Pero el hechizo no ha hecho efecto!
l3350:	defw l3350_fin,3350		;aed0   3350
	defb 095h,020h,051h,020h,08dh,020h,00eh,0f2h,003h,02ch,00eh,0c8h,00ah,02ch,00eh,0d2h,00ah,02ch,00eh,0dch,00ah,02ch,00eh,00ch	;aed4   ON Q GOSUB 1010,2760,2770,2780,3340,1100,2790,2800
	defb 00dh,02ch,00eh,04ch,004h,02ch,00eh,0e6h,00ah,02ch,00eh,0f0h,00ah	;aeec
	defb 000h
l3350_fin:
l3360:	defw l3360_fin,3360		;aefa   3360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;aefe   FOR I=1 TO 200:
	defb 083h,03ah	;af09   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;af0b   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,02ah,00dh	;af21   GOTO 3370
	defb 000h
l3360_fin:

; Turno del monstruo: si duerme, despierta una vez de cada cinco
l3370:	defw l3370_fin,3370		;af27   3370
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0c0h,0c0h,0b6h,0b2h	;af2b   '●●●●●●●●●●   テキ タタカイ
	defb 000h
l3370_fin:
l3380:	defw l3380_fin,3380		;af43   3380
	defb 08bh,020h,053h,057h,0efh,011h,020h,0dah	;af47   IF SW=0 THEN
	defb 020h,00eh,05ch,00dh	;af4f    3420
	defb 000h
l3380_fin:
l3390:	defw l3390_fin,3390		;af54   3390
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,029h,03ah	;af58   A=INT(RND(1)*5+1):
	defb 08bh,020h,041h,0efh,014h,020h,0dah	;af68   IF A=3 THEN
	defb 020h,00eh,048h,00dh,020h	;af6f    3400 
	defb 03ah,0a1h,020h,00eh,052h,00dh	;af74   ELSE 3410
	defb 000h
l3390_fin:
l3400:	defw l3400_fin,3400		;af7b   3400
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;af7f   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0f2h,086h,020h,09bh,0efh,09ch,0e0h,021h,022h,03ah	;af88   PRINT#1,M$+"は めを さました!":
	defb 053h,057h,0efh,011h,03ah	;af9c   SW=0:
	defb 089h,020h,00eh,0cah,00dh	;afa1   GOTO 3530
	defb 000h
l3400_fin:
;     se ha despertado!
l3410:	defw l3410_fin,3410		;afa7   3410
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;afab   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;afb4   PRINT#1,M$+"は ねむっている。":
	defb 089h,020h,00eh,0cah,00dh	;afc7   GOTO 3530
	defb 000h
l3410_fin:
;     esta durmiendo.

; Si sabe un hechizo, lo usa una vez de cada tres
l3420:	defw l3420_fin,3420		;afcd   3420
	defb 08bh,020h,041h,028h,018h,029h,0eeh,011h,020h,0dah	;afd1   IF A(7)>0 THEN
	defb 020h,041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;afdb    A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;afec   IF A=2 THEN
	defb 020h,00eh,092h,00eh	;aff3    3730
	defb 000h
l3420_fin:

; Puede escaparse, segun su A(5)
l3430:	defw l3430_fin,3430		;aff8   3430
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;affc   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,028h,016h,029h,0f0h,041h,020h,0dah	;b00d   IF A(5)<A THEN
	defb 020h,00eh,08eh,00dh	;b017    3470
	defb 000h
l3430_fin:
l3440:	defw l3440_fin,3440		;b01c   3440
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b020   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0e6h,099h,0deh,0e0h,0deh,09ch,0e0h,021h,021h,022h	;b029   PRINT#1,M$+"は にけ゛た゛した!!"
	defb 000h
l3440_fin:
;     se ha escapado!
l3450:	defw l3450_fin,3450		;b03e   3450
	defb 05fh,053h,04fh,055h,054h,028h,00fh,015h,029h,03ah	;b042   _SOUT(21):
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h	;b04c   LINE(57,55)-(104,106),0,BF
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;b062   3460
	defb 08dh,020h,00eh,0a2h,008h,03ah	;b066   GOSUB 2210:
	defb 05fh,053h,04fh,055h,054h,028h,015h,029h,03ah	;b06c   _SOUT(4):
	defb 089h,020h,00eh,012h,00ch	;b075   GOTO 3090
	defb 000h
l3460_fin:

; Ataca, y falla una vez de cada diez
l3470:	defw l3470_fin,3470		;b07b   3470
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b07f   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;b088   PRINT#1,M$+"の こうけ゛き!"
	defb 000h
l3470_fin:
;     ataca!
l3480:	defw l3480_fin,3480		;b09a   3480
	defb 05fh,053h,04fh,055h,054h,028h,00fh,019h,029h	;b09e   _SOUT(25)
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;b0a8   3490
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;b0ac   FOR I=1 TO 100:
	defb 083h	;b0b7   NEXT
	defb 000h
l3490_fin:
l3500:	defw l3500_fin,3500		;b0b9   3500
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;b0bd   S=INT(RND(1)*10+1):
	defb 08bh,020h,053h,0efh,016h,020h,0dah	;b0ce   IF S=5 THEN
	defb 020h,00eh,0b6h,00dh,020h	;b0d5    3510 
	defb 03ah,0a1h,020h,00eh,0d4h,00dh	;b0da   ELSE 3540
	defb 000h
l3500_fin:
l3510:	defw l3510_fin,3510		;b0e1   3510
	defb 05fh,053h,04fh,055h,054h,028h,00fh,014h,029h	;b0e5   _SOUT(20)
	defb 000h
l3510_fin:
l3520:	defw l3520_fin,3520		;b0ef   3520
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b0f3   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0d0h,0bdh,021h,022h,03ah	;b0fc   PRINT#1,"ミス!":
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;b106   PSET(22,185):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0c0h,0deh,0d2h,0b0h,0bch,0deh,086h,020h,093h,099h,0e5h,092h,021h	;b10f   PRINT#1,NA$+"は タ゛メーシ゛を うけない!"
	defb 022h	;b127
	defb 000h
l3520_fin:
;     Falla!
;     no recibe danio!
l3530:	defw l3530_fin,3530		;b129   3530
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;b12d   FOR I=1 TO 200:
	defb 083h,03ah	;b138   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;b13a   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0a6h,009h	;b150   GOTO 2470
	defb 000h
l3530_fin:

; El danio del monstruo, con la misma cuenta que en el campo
l3540:	defw l3540_fin,3540		;b156   3540
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,0f4h,00fh,00ah,03ah	;b15a   A=INT(RND(1)*5+10)/10:
	defb 044h,0efh,0ffh,085h,028h,028h,028h,041h,028h,013h,029h,0f1h,041h,028h,015h,029h,029h,0f4h,01dh,040h,060h,000h,000h,029h	;b16e   D=INT(((A(2)+A(4))/.6)/A-(HP(6)+HP(4)*.8))
	defb 0f4h,041h,0f2h,028h,048h,050h,028h,017h,029h,0f1h,048h,050h,028h,015h,029h,0f3h,01dh,040h,080h,000h,000h,029h,029h	;b186
	defb 000h
l3540_fin:

; El danio que hace: (ataque + rapidez) / 0,6, entre 1,0 a 1,4, menos la defensa y 0,8 veces la rapidez del heroe
l3550:	defw l3550_fin,3550		;b19e   3550
	defb 08bh,020h,044h,0f0h,012h,020h,0dah	;b1a2   IF D<1 THEN
	defb 020h,044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,041h,028h,015h,029h,0f1h,013h,029h	;b1a9    D=INT(RND(1)*A(4)+2)
	defb 000h
l3550_fin:

; Lo dice y la pantalla tiembla (SET ADJUST)
l3560:	defw l3560_fin,3560		;b1bd   3560
	defb 05fh,053h,04fh,055h,054h,028h,00fh,017h,029h	;b1c1   _SOUT(23)
	defb 000h
l3560_fin:
l3570:	defw l3570_fin,3570		;b1cb   3570
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b1cf   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e6h,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,044h,029h,02ch,013h,02ch	;b1d8   PRINT#1,NA$+"に "+MID$(STR$(D),2,3)+"のタ゛メーシ゛!"
	defb 014h,029h,0f1h,022h,0e9h,0c0h,0deh,0d2h,0b0h,0bch,0deh,021h,022h	;b1f0
	defb 000h
l3570_fin:
;     (particula: a)
;     de danio!
l3580:	defw l3580_fin,3580		;b1fe   3580
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,015h,03ah	;b202   FOR J=0 TO 4:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;b20c   SETADJUST(J,2):
	defb 083h	;b219   NEXT
	defb 000h
l3580_fin:
l3590:	defw l3590_fin,3590		;b21b   3590
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h,03ah	;b21f   FOR I=0 TO 2:
	defb 082h,020h,04ah,0efh,015h,020h,0d9h,020h,0f2h,015h,020h,0dch,0f2h,012h,03ah	;b229   FOR J=4 TO -4 STEP-1:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;b238   SETADJUST(J,2):
	defb 083h	;b245   NEXT
	defb 000h
l3590_fin:
l3600:	defw l3600_fin,3600		;b247   3600
	defb 082h,020h,04ah,0efh,0f2h,015h,020h,0d9h,020h,011h,03ah	;b24b   FOR J=-4 TO 0:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;b256   SETADJUST(J,2):
	defb 083h,020h,04ah,02ch,049h,03ah	;b263   NEXT J,I:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;b269   LINE(11,161)-(249,199),0,BF
	defb 000h
l3600_fin:

; Quita los HP
l3610:	defw l3610_fin,3610		;b27f   3610
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f2h,044h,03ah	;b283   HP(1)=HP(1)-D:
	defb 08bh,020h,048h,050h,028h,012h,029h,0f0h,012h,020h,0dah	;b291   IF HP(1)<1 THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,011h	;b29c    HP(1)=0
	defb 000h
l3610_fin:
l3620:	defw l3620_fin,3620		;b2a5   3620
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;b2a9   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;b2b2   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;b2ca
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;b2d1   3630
	defb 08bh,020h,048h,050h,028h,012h,029h,0efh,011h,020h,0dah	;b2d5   IF HP(1)=0 THEN
	defb 020h,00eh,038h,00eh,020h	;b2e0    3640 
	defb 03ah,0a1h,020h,00eh,0a6h,009h	;b2e5   ELSE 2470
	defb 000h
l3630_fin:

; Muerto: se pierde la mitad del dinero y se recuperan los HP, no los MP
l3640:	defw l3640_fin,3640		;b2ec   3640
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;b2f0   LINE(11,161)-(249,199),0,BF:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b306   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,09ch,0e6h,0efh,09ch,0e0h,0a1h,022h	;b30f   PRINT#1,NA$+"は しにました。"
	defb 000h
l3640_fin:
;     ha muerto.
l3650:	defw l3650_fin,3650		;b322   3650
	defb 08dh,020h,00eh,0a2h,008h	;b326   GOSUB 2210
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;b32c   3660
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;b330   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;b348
	defb 020h,00eh,056h,00eh,020h	;b351    3670 
	defb 03ah,0a1h,020h,00eh,04ch,00eh	;b356   ELSE 3660
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;b35d   3670
	defb 0afh,028h,00fh,037h,02ch,00fh,037h,029h,0f2h,028h,00fh,06ch,02ch,00fh,07ah,029h,02ch,011h,02ch,042h,046h	;b361   LINE(55,55)-(108,122),0,BF
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;b377   3680
	defb 048h,050h,028h,01ah,029h,0efh,0ffh,085h,028h,048h,050h,028h,01ah,029h,0f4h,013h,029h,03ah	;b37b   HP(9)=INT(HP(9)/2):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;b38d   HP(1)=HP(7)
	defb 000h
l3680_fin:

; Repinta y lo lleva al ultimo pueblo donde se guardo
l3690:	defw l3690_fin,3690		;b399   3690
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;b39d   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;b3a6   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;b3be
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;b3c5   3700
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;b3c9   PSET(210,101):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h	;b3d2   PRINT#1,USING"&   &";MID$(STR$(HP(9)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;b3ea
	defb 000h
l3700_fin:
l3710:	defw l3710_fin,3710		;b3f1   3710
	defb 08bh,020h,047h,058h,0efh,00ch,05eh,0d8h,020h,0dah	;b3f5   IF GX=&HD85E THEN
	defb 020h,042h,024h,0efh,022h,031h,022h,020h	;b3ff    B$="1" 
	defb 03ah,0a1h,020h,08bh,020h,047h,058h,0efh,00ch,064h,0d4h,020h,0dah	;b407   ELSE IF GX=&HD464 THEN
	defb 020h,042h,024h,0efh,022h,032h,022h,020h	;b414    B$="2" 
	defb 03ah,0a1h,020h,042h,024h,0efh,022h,033h,022h	;b41c   ELSE B$="3"
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;b426   3720
	defb 041h,024h,0efh,022h,04dh,041h,054h,049h,022h,0f1h,042h,024h,03ah	;b42a   A$="MATI"+B$:
	defb 089h,020h,00eh,0eah,006h	;b437   GOTO 1770
	defb 000h
l3720_fin:

; El monstruo dice su hechizo (con un 8, uno cualquiera)
l3730:	defw l3730_fin,3730		;b43d   3730
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0c0h,0c0h,0b6h,0b2h,020h	;b441   '●●●●●●●●●●   テキ タタカイ シ゛ュモン
	defb 0bch,0deh,0adh,0d3h,0ddh	;b459
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;b45f   3740
	defb 08bh,020h,041h,028h,018h,029h,0efh,019h,020h,0dah	;b463   IF A(7)=8 THEN
	defb 020h,041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,018h,0f1h,012h,029h,020h	;b46d    A=INT(RND(1)*7+1) 
	defb 03ah,0a1h,020h,041h,0efh,041h,028h,018h,029h	;b47e   ELSE A=A(7)
	defb 000h
l3740_fin:
l3750:	defw l3750_fin,3750		;b488   3750
	defb 08ch,020h,00eh,0beh,00fh,03ah	;b48c   RESTORE 4030:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,041h,03ah	;b492   FOR I=1 TO A:
	defb 087h,020h,041h,024h,03ah	;b49c   READ A$:
	defb 083h	;b4a1   NEXT
	defb 000h
l3750_fin:
l3760:	defw l3760_fin,3760		;b4a3   3760
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b4a7   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,022h,0f1h,041h,024h,0f1h,022h,086h,020h,0e4h,0e5h,094h,0e0h,021h,022h	;b4b0   PRINT#1,M$+"は "+A$+"を となえた!"
	defb 000h
l3760_fin:
;     (particula: el sujeto)
;     es el hechizo que lanza!
l3770:	defw l3770_fin,3770		;b4c9   3770
	defb 08dh,020h,00eh,08ch,00fh	;b4cd   GOSUB 3980
	defb 000h
l3770_fin:

; Sellado no sale; y si no, falla una vez de cada tres
l3780:	defw l3780_fin,3780		;b4d3   3780
	defb 08bh,020h,053h,045h,0efh,012h,020h,0dah	;b4d7   IF SE=1 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b4df    PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,0ech,093h,09ch,0deh,09ah,0f2h,0f7h,0fah	;b4e9   PRINT#1,"しかし し゛ゅもんは ふうし゛こめられている!":
	defb 0e3h,092h,0f9h,021h,022h,03ah	;b501
	defb 089h,020h,00eh,0cah,00dh	;b507   GOTO 3530
	defb 000h
l3780_fin:
;     Pero sus hechizos estan sellados!
l3790:	defw l3790_fin,3790		;b50d   3790
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;b511   A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;b521   IF A=2 THEN
	defb 020h,00eh,0e2h,00eh	;b528    3810
	defb 000h
l3790_fin:
l3800:	defw l3800_fin,3800		;b52d   3800
	defb 095h,020h,041h,028h,018h,029h,020h,089h,020h,00eh,0ech,00eh,02ch,00eh,0f6h,00eh,02ch,00eh,000h,00fh,02ch,00eh,00ah,00fh	;b531   ON A(7) GOTO 3820,3830,3840,3850,3860,3880,3890
	defb 02ch,00eh,014h,00fh,02ch,00eh,028h,00fh,02ch,00eh,032h,00fh	;b549
	defb 000h
l3800_fin:
l3810:	defw l3810_fin,3810		;b556   3810
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b55a   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,097h,096h,0e5h,096h,08fh,0e0h,021h,022h	;b563   PRINT#1,"しかし し゛ゅもんは きかなかった!":
	defb 03ah	;b57b
	defb 089h,020h,00eh,0cah,00dh	;b57c   GOTO 3530
	defb 000h
l3810_fin:
;     Pero el hechizo no ha hecho efecto!

; Gerom: de 6 a 13 de danio
l3820:	defw l3820_fin,3820		;b582   3820
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,019h,0f1h,017h,029h,03ah	;b586   D=INT(RND(1)*8+6):
	defb 089h,020h,00eh,0e8h,00dh	;b596   GOTO 3560
	defb 000h
l3820_fin:

; Paramuria: el heroe se duerme
l3830:	defw l3830_fin,3830		;b59c   3830
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b5a0   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,020h,09ch,0efh,08fh,0e0h,021h,022h,03ah	;b5a9   PRINT#1,NA$+"は ねむって しまった!":
	defb 057h,053h,0efh,012h,03ah	;b5c0   WS=1:
	defb 089h,020h,00eh,0cah,00dh	;b5c5   GOTO 3530
	defb 000h
l3830_fin:
;     se ha quedado dormido!

; Sarusuto: el heroe no puede usar hechizos en esta pelea
l3840:	defw l3840_fin,3840		;b5cb   3840
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b5cf   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,0ech,093h,09ch,0deh,09ah,0f2h	;b5d8   PRINT#1,NA$+"の し゛ゅもんを ふうし゛こめた!":
	defb 0e0h,021h,022h,03ah	;b5f0
	defb 045h,053h,0efh,012h,03ah	;b5f4   ES=1:
	defb 089h,020h,00eh,0cah,00dh	;b5f9   GOTO 3530
	defb 000h
l3840_fin:
;     se ha quedado sin hechizos!

; Geroriam: de 31 a 55 de danio
l3850:	defw l3850_fin,3850		;b5ff   3850
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,019h,0f1h,00fh,01fh,029h,03ah	;b603   D=INT(RND(1)*25+31):
	defb 089h,020h,00eh,0e8h,00dh	;b615   GOTO 3560
	defb 000h
l3850_fin:

; Takiomiria: su ataque por 1,5, solo una vez
l3860:	defw l3860_fin,3860		;b61b   3860
	defb 08bh,020h,054h,04bh,0efh,012h,020h,0dah	;b61f   IF TK=1 THEN
	defb 020h,00eh,0e2h,00eh	;b627    3810
	defb 000h
l3860_fin:

; Takiomiria: aqui multiplica por 2 el ataque del monstruo
l3870:	defw l3870_fin,3870		;b62c   3870
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b630   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0f8h,08eh,098h,096h,0deh,020h,091h,096h,0deh	;b639   PRINT#1,M$+"の こうけ゛きりょくか゛ あか゛った!":
	defb 08fh,0e0h,021h,022h,03ah	;b651
	defb 041h,028h,013h,029h,0efh,041h,028h,013h,029h,0f3h,013h,03ah	;b656   A(2)=A(2)*2:
	defb 054h,04bh,0efh,012h,03ah	;b662   TK=1:
	defb 089h,020h,00eh,0cah,00dh	;b667   GOTO 3530
	defb 000h
l3870_fin:
;     tiene mas fuerza de ataque!

; Fire: de 1 a 80 de danio
l3880:	defw l3880_fin,3880		;b66d   3880
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;b671   D=INT(RND(1)*80+1):
	defb 089h,020h,00eh,0e8h,00dh	;b682   GOTO 3560
	defb 000h
l3880_fin:

; Drain: quita de 1 a 50 monedas
l3890:	defw l3890_fin,3890		;b688   3890
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,032h,0f1h,012h,029h	;b68c   A=INT(RND(1)*50+1)
	defb 000h
l3890_fin:
l3900:	defw l3900_fin,3900		;b69d   3900
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b6a1   PSET(22,175):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,047h,04ch,096h,0deh,020h	;b6aa   PRINT#1,MID$(STR$(A),2,2)+"GLか゛ くた゛けちった!"
	defb 098h,0e0h,0deh,099h,0e1h,08fh,0e0h,021h,022h	;b6c2
	defb 000h
l3900_fin:
;     GL desaparecen.
l3910:	defw l3910_fin,3910		;b6cc   3910
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f2h,041h,03ah	;b6d0   HP(9)=HP(9)-A:
	defb 08bh,020h,048h,050h,028h,01ah,029h,0f0h,011h,020h,0dah	;b6de   IF HP(9)<0 THEN
	defb 020h,048h,050h,028h,01ah,029h,0efh,011h	;b6e9    HP(9)=0
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;b6f2   3920
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;b6f6   PSET(210,101):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h	;b6ff   PRINT#1,USING"&   &";MID$(STR$(HP(9)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;b717
	defb 089h,020h,00eh,0cah,00dh	;b71e   GOTO 3530
	defb 000h
l3920_fin:

; Al mapa
l3930:	defw l3930_fin,3930		;b724   3930
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0d8h,0c0h,0b0h,0ddh,020h,0d2h,0b2h,0ddh	;b728   '●●●●●●●●●●   リターン メイン
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;b741   3940
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;b745   FOR I=1 TO 50:
	defb 083h	;b750   NEXT
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;b752   3950
	defb 089h,020h,00eh,078h,000h	;b756   GOTO 120
	defb 000h
l3950_fin:

; Un respiro entre movimientos del cursor
l3960:	defw l3960_fin,3960		;b75c   3960   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,04fh,055h,04eh,044h	;b760   '●●●●●●●●●   SOUND
	defb 000h
l3960_fin:
l3970:	defw l3970_fin,3970		;b775   3970
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;b779   FOR I=1 TO 15:
	defb 083h,03ah	;b784   NEXT:
	defb 08eh	;b786   RETURN
	defb 000h
l3970_fin:

; El destello de los hechizos: el fondo entre blanco y rojo
l3980:	defw l3980_fin,3980		;b788   3980
	defb 05fh,053h,04fh,055h,054h,028h,00fh,011h,029h	;b78c   _SOUT(17)
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;b796   3990
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,014h	;b79a   FOR I=1 TO 20
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;b7a5   4000
	defb 0bdh,0efh,028h,011h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;b7a9   COLOR=(0,7,7,7):
	defb 0bdh,0efh,028h,011h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;b7b5   COLOR=(0,7,0,0):
	defb 083h,020h,049h,03ah	;b7c1   NEXT I:
	defb 0bdh,0efh,028h,011h,02ch,011h,02ch,011h,02ch,011h,029h	;b7c5   COLOR=(0,0,0,0)
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;b7d1   4010
	defb 08eh	;b7d5   RETURN
	defb 000h
l4010_fin:

; Los datos
l4020:	defw l4020_fin,4020		;b7d7   4020   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,044h,041h,054h,041h,020h,050h,04fh,04fh,04ch	;b7db   '●●●●●●●●●   DATA POOL
	defb 000h
l4020_fin:

; Los hechizos de los monstruos
l4030:	defw l4030_fin,4030		;b7f4   4030
	defb 084h,020h,0b9h,0deh,0dbh,0d1h,02ch,0cah,0dfh,0d7h,0d1h,0d8h,0b1h,02ch,0bbh,0d9h,0bdh,0c4h,02ch,0b9h,0deh,0dbh,0d8h,0b1h	;b7f8   DATA ケ゛ロム,ハ゜ラムリア,サルスト,ケ゛ロリアム,タキオミリア,ファイヤー,ト゛レイン
	defb 0d1h,02ch,0c0h,0b7h,0b5h,0d0h,0d8h,0b1h,02ch,0cch,0a7h,0b2h,0d4h,0b0h,02ch,0c4h,0deh,0dah,0b2h,0ddh	;b810
	defb 000h
l4030_fin:
;     Gerom
;     Paramuria
;     Sarusuto
;     Geroriam
;     Takiomiria
;     Fire
;     Drain

; Bacterian, little eagle, spratter y mad face
l4040:	defw l4040_fin,4040		;b825   4040
	defb 084h,020h,030h,02ch,030h,02ch,031h,02ch,0cah,0deh,0b8h,0c3h,0d8h,0b1h,0ddh,02ch,032h,034h,02ch,039h,02ch,031h,033h,02ch	;b829   DATA 0,0,1,ハ゛クテリアン,24,9,13,15,2,40,0,10,7, 0,26,1,リトルイーク゛ル,18,9,5,20,0,30,0,8,6, 48,0,1,スフ゜ラッター,16,5,16,6,3,50,1,10,5, 48,26,1,マット゛フェイス,25,13,13,9,0,100,2,13,6
	defb 031h,035h,02ch,032h,02ch,034h,030h,02ch,030h,02ch,031h,030h,02ch,037h,02ch,020h,030h,02ch,032h,036h,02ch,031h,02ch,0d8h	;b841
	defb 0c4h,0d9h,0b2h,0b0h,0b8h,0deh,0d9h,02ch,031h,038h,02ch,039h,02ch,035h,02ch,032h,030h,02ch,030h,02ch,033h,030h,02ch,030h	;b859
	defb 02ch,038h,02ch,036h,02ch,020h,034h,038h,02ch,030h,02ch,031h,02ch,0bdh,0cch,0dfh,0d7h,0afh,0c0h,0b0h,02ch,031h,036h,02ch	;b871
	defb 035h,02ch,031h,036h,02ch,036h,02ch,033h,02ch,035h,030h,02ch,031h,02ch,031h,030h,02ch,035h,02ch,020h,034h,038h,02ch,032h	;b889
	defb 036h,02ch,031h,02ch,0cfh,0afh,0c4h,0deh,0cch,0aah,0b2h,0bdh,02ch,032h,035h,02ch,031h,033h,02ch,031h,033h,02ch,039h,02ch	;b8a1
	defb 030h,02ch,031h,030h,030h,02ch,032h,02ch,031h,033h,02ch,036h	;b8b9
	defb 000h
l4040_fin:
;     Bacterian
;     Aguilucho
;     Spratter
;     Cara loca

; Lo que sube en cada nivel, del 2 al 30: HP, MP, fuerza, rapidez y si se aprende hechizo
l4050:	defw l4050_fin,4050		;b8c6   4050
	defb 084h,020h,034h,02ch,034h,02ch,032h,02ch,032h,02ch,031h,02ch,020h,035h,02ch,035h,02ch,032h,02ch,031h,02ch,030h,02ch,020h	;b8ca   DATA 4,4,2,2,1, 5,5,2,1,0, 4,6,1,2,1, 7,6,3,2,0, 12,4,4,1,1, 6,10,2,2,0, 8,4,3,3,0, 9,2,5,5,1, 3,4,7,1,0, 1,6,3,2,0, 5,4,4,4,0, 13,3,3,6,0, 7,1,2,3,1
	defb 034h,02ch,036h,02ch,031h,02ch,032h,02ch,031h,02ch,020h,037h,02ch,036h,02ch,033h,02ch,032h,02ch,030h,02ch,020h,031h,032h	;b8e2
	defb 02ch,034h,02ch,034h,02ch,031h,02ch,031h,02ch,020h,036h,02ch,031h,030h,02ch,032h,02ch,032h,02ch,030h,02ch,020h,038h,02ch	;b8fa
	defb 034h,02ch,033h,02ch,033h,02ch,030h,02ch,020h,039h,02ch,032h,02ch,035h,02ch,035h,02ch,031h,02ch,020h,033h,02ch,034h,02ch	;b912
	defb 037h,02ch,031h,02ch,030h,02ch,020h,031h,02ch,036h,02ch,033h,02ch,032h,02ch,030h,02ch,020h,035h,02ch,034h,02ch,034h,02ch	;b92a
	defb 034h,02ch,030h,02ch,020h,031h,033h,02ch,033h,02ch,033h,02ch,036h,02ch,030h,02ch,020h,037h,02ch,031h,02ch,032h,02ch,033h	;b942
	defb 02ch,031h	;b95a
	defb 000h
l4050_fin:
l4060:	defw l4060_fin,4060		;b95d   4060
	defb 084h,020h,035h,02ch,035h,02ch,034h,02ch,037h,02ch,030h,02ch,020h,039h,02ch,037h,02ch,031h,02ch,031h,02ch,030h,02ch,020h	;b961   DATA 5,5,4,7,0, 9,7,1,1,0, 10,9,5,2,1, 20,5,7,1,0, 30,5,8,1,0, 1,13,2,4,0, 6,5,4,2,1, 10,1,1,3,0, 10,6,1,1,0, 20,9,1,3,0, 19,9,1,3,1, 3,5,1,1,0
	defb 031h,030h,02ch,039h,02ch,035h,02ch,032h,02ch,031h,02ch,020h,032h,030h,02ch,035h,02ch,037h,02ch,031h,02ch,030h,02ch,020h	;b979
	defb 033h,030h,02ch,035h,02ch,038h,02ch,031h,02ch,030h,02ch,020h,031h,02ch,031h,033h,02ch,032h,02ch,034h,02ch,030h,02ch,020h	;b991
	defb 036h,02ch,035h,02ch,034h,02ch,032h,02ch,031h,02ch,020h,031h,030h,02ch,031h,02ch,031h,02ch,033h,02ch,030h,02ch,020h,031h	;b9a9
	defb 030h,02ch,036h,02ch,031h,02ch,031h,02ch,030h,02ch,020h,032h,030h,02ch,039h,02ch,031h,02ch,033h,02ch,030h,02ch,020h,031h	;b9c1
	defb 039h,02ch,039h,02ch,031h,02ch,033h,02ch,031h,02ch,020h,033h,02ch,035h,02ch,031h,02ch,031h,02ch,030h	;b9d9
	defb 000h
l4060_fin:
l4070:	defw l4070_fin,4070		;b9ee   4070
	defb 084h,020h,033h,02ch,036h,02ch,031h,02ch,031h,02ch,030h,02ch,020h,033h,02ch,037h,02ch,031h,02ch,031h,02ch,030h,02ch,020h	;b9f2   DATA 3,6,1,1,0, 3,7,1,1,0, 3,8,1,1,0, 3,9,1,1,0
	defb 033h,02ch,038h,02ch,031h,02ch,031h,02ch,030h,02ch,020h,033h,02ch,039h,02ch,031h,02ch,031h,02ch,030h	;ba0a
	defb 000h
l4070_fin:

; No hay mas lineas
	defw 00000h		;ba1f

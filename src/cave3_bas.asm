; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - CAVE3.BAS: la cueva oscura, 446 lineas
; Es el fichero CAVE3.BAS. El mismo programa, solo en texto: src/cave3.bas. Generado por tools/programa.py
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
;   XG    a donde lleva Rering en esta cueva
;   XY    la casilla del heroe: su direccion en el mapa, desde D000
;   Y     donde se escribe o se pinta: fila

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; La cueva oscura (cuatro plantas): el paso a la isla del castillo
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0c2h,020h,033h	;8005   '●●●●     ト゛ウクツ 3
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

; Si se vuelve de una pelea, la cueva ya estaba cargada
l100:	defw l100_fin,100		;812e   100
	defb 0b4h,023h,013h,03ah	;8132   CLOSE#2:
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;8136   A=RND(-TIME)
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;813f   110
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0f0h,0eeh,014h,020h,0dah	;8143   IF PEEK(&HDA00)<>3 THEN
	defb 020h,00eh,082h,000h	;8151    130
	defb 000h
l110_fin:

; Al volver de una pelea, la ventana estaba guardada en la pagina 1
l120:	defw l120_fin,120		;8156   120
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,01ah,02ch,00fh	;815a   COPY(0,0)-(111,111),1 TO (26,26),0:
	defb 01ah,029h,02ch,011h,03ah	;8172
	defb 042h,054h,0efh,011h,03ah	;8177   BT=0:
	defb 089h,020h,00eh,04ah,001h	;817c   GOTO 330
	defb 000h
l120_fin:

; Ventana vacia
l130:	defw l130_fin,130		;8182   130
	defb 098h,020h,00ch,000h,0dah,02ch,014h,03ah	;8186   POKE &HDA00,3:
	defb 0afh,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,02ch,042h,046h	;818e   LINE(26,26)-(137,137),0,BF
	defb 000h
l130_fin:

; Prepara el marco de la bolsa y ensenia la ventana
l135:	defw l135_fin,135		;81a4   135
	defb 08dh,020h,00eh,04ch,009h	;81a8   GOSUB 2380
	defb 000h
l135_fin:

; Entrando por el oeste: el paso de la pared queda abierto
l140:	defw l140_fin,140		;81ae   140
	defb 08bh,020h,058h,059h,0efh,00ch,0d5h,0d1h,020h,0dah	;81b2   IF XY=&HD1D5 THEN
	defb 020h,058h,059h,0efh,00ch,05bh,0d0h,03ah	;81bc    XY=&HD05B:
	defb 058h,047h,0efh,00ch,05ch,0d0h,03ah	;81c4   XG=&HD05C:
	defb 082h,020h,049h,0efh,00ch,05ch,0d0h,020h,0d9h,020h,00ch,05eh,0d0h,03ah	;81cb   FOR I=&HD05C TO &HD05E:
	defb 098h,020h,049h,02ch,012h,03ah	;81d9   POKE I,1:
	defb 083h,03ah	;81df   NEXT:
	defb 089h,020h,00eh,0a0h,000h	;81e1   GOTO 160
	defb 000h
l140_fin:

; Entrando por el este: el paso sigue cerrado (en el fichero viene asi); solo cambia el dibujo de la pared de encima
l150:	defw l150_fin,150		;81e7   150
	defb 058h,059h,0efh,00ch,04eh,0d0h,03ah	;81eb   XY=&HD04E:
	defb 058h,047h,0efh,00ch,067h,0d0h,03ah	;81f2   XG=&HD067:
	defb 082h,020h,049h,0efh,00ch,043h,0d0h,020h,0d9h,020h,00ch,045h,0d0h,03ah	;81f9   FOR I=&HD043 TO &HD045:
	defb 098h,020h,049h,02ch,013h,03ah	;8207   POKE I,2:
	defb 083h	;820d   NEXT
	defb 000h
l150_fin:

; Con la Excalibur se ve
l160:	defw l160_fin,160		;820f   160
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0efh,015h,020h,0dah	;8213   IF HP(11)=4 THEN
	defb 020h,00eh,0d2h,000h	;821f    210
	defb 000h
l160_fin:

; Sin ella: "todo esta oscuro!", y devuelve al campo
l170:	defw l170_fin,170		;8224   170
	defb 05fh,053h,04fh,055h,054h,028h,015h,029h	;8228   _SOUT(4)
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;8231   180
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8235   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,0efh,08fh,098h,0f7h,0f4h,0f0h,0e0h,0deh,021h,021h,022h,03ah	;823e   PRINT#1,"まっくらやみた゛!!":
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,02ch,001h,03ah	;824f   FOR I=1 TO 300:
	defb 083h	;825b   NEXT
	defb 000h
l180_fin:
;     Todo esta oscuro!
l190:	defw l190_fin,190		;825d   190
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h	;8261   IF STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8279
	defb 020h,00eh,0c8h,000h,020h	;8285    200 
	defb 03ah,0a1h,020h,00eh,0beh,000h	;828a   ELSE 190
	defb 000h
l190_fin:
l200:	defw l200_fin,200		;8291   200
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;8295   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,04eh,002h	;82ab   GOTO 590
	defb 000h
l200_fin:

; Con ESC apretado al entrar, se aparece al final del camino: por el este, delante del paso; por el oeste, junto a la otra entrada
l210:	defw l210_fin,210		;82b1   210
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,01bh,029h,020h,0f6h,020h,058h,059h,0efh,00ch,04eh,0d0h,020h,0dah	;82b5   IF INKEY$=CHR$(27) AND XY=&HD04E THEN
	defb 020h,058h,059h,0efh,00ch,05fh,0d0h,03ah	;82ca    XY=&HD05F:
	defb 089h,020h,00eh,0e6h,000h	;82d2   GOTO 230
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;82d8   220
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,01bh,029h,020h,0f6h,020h,058h,059h,0efh,00ch,05bh,0d0h,020h,0dah	;82dc   IF INKEY$=CHR$(27) AND XY=&HD05B THEN
	defb 020h,058h,059h,0efh,00ch,067h,0d0h	;82f1    XY=&HD067
	defb 000h
l220_fin:

; Los monstruos y la musica 4
l230:	defw l230_fin,230		;82f9   230
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;82fd   SETPAGE,3:
	defb 0cfh,022h,04dh,04fh,04eh,053h,054h,045h,052h,034h,02eh,044h,041h,054h,022h,02ch,053h,03ah	;8305   BLOAD"MONSTER4.DAT",S:
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;8317   SETPAGE,0
	defb 000h
l230_fin:
l240:	defw l240_fin,240		;831f   240
	defb 05fh,053h,04fh,055h,054h,028h,015h,029h	;8323   _SOUT(4)
	defb 000h
l240_fin:

; "De la Excalibur sale luz y todo se va aclarando"
l250:	defw l250_fin,250		;832c   250
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8330   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,0b4h,0b8h,0bdh,0b6h,0d8h,0cah,0deh,0b0h,096h,0f7h,020h,0ebh,096h,0f8h,096h,0deh,020h,0eah,08fh	;8339   PRINT#1,"エクスカリハ゛ーから ひかりか゛ はっせられ"
	defb 09eh,0f7h,0fah,022h	;8351
	defb 000h
l250_fin:
;     De la Excalibur sale luz
l260:	defw l260_fin,260		;8356   260
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;835a   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,091h,096h,0f9h,098h,0e5h,08fh,0e3h,0f5h,098h,0a1h,022h	;8363   PRINT#1,"あかるくなってゆく。"
	defb 000h
l260_fin:
;     y todo se va aclarando.

; Pinta las 7 x 7 casillas de alrededor
l270:	defw l270_fin,270		;8374   270
	defb 058h,0efh,00fh,01ah,03ah	;8378   X=26:
	defb 059h,0efh,00fh,030h,03ah	;837d   Y=48:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,04eh	;8382   MP=XY-78
	defb 000h
l270_fin:

; Pinta las casillas de alrededor
l280:	defw l280_fin,280		;838b   280
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,018h,03ah	;838f   FOR J=1 TO 7:
	defb 082h,020h,049h,0efh,04dh,050h,020h,0d9h,020h,04dh,050h,0f1h,017h	;8399   FOR I=MP TO MP+6
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;83a7   290
	defb 041h,0efh,0ffh,097h,028h,049h,029h,03ah	;83ab   A=PEEK(I):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,01fh,029h	;83b3   COPY (A*16,16)-(A*16+15,31),2 TO (X,Y),2:
	defb 02ch,013h,020h,0d9h,020h,028h,058h,02ch,059h,029h,02ch,013h,03ah	;83cb
	defb 058h,0efh,058h,0f1h,00fh,010h	;83d8   X=X+16
	defb 000h
l290_fin:

; Pinta las casillas
l300:	defw l300_fin,300		;83df   300
	defb 083h,03ah	;83e3   NEXT:
	defb 04dh,050h,0efh,04dh,050h,0f1h,00fh,019h,03ah	;83e5   MP=MP+25:
	defb 058h,0efh,00fh,01ah,03ah	;83ee   X=26:
	defb 059h,0efh,059h,0f1h,00fh,010h,03ah	;83f3   Y=Y+16:
	defb 083h	;83fa   NEXT
	defb 000h
l300_fin:

; Ensenia la ventana y borra el mensaje
l320:	defw l320_fin,320		;83fc   320
	defb 0d6h,028h,00fh,01ah,02ch,00fh,030h,029h,0f2h,028h,00fh,089h,02ch,00fh,09fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,01ah	;8400   COPY(26,48)-(137,159),2 TO (26,26),0:
	defb 02ch,00fh,01ah,029h,02ch,011h,03ah	;8418
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;841f   LINE(11,161)-(249,199),0,BF
	defb 000h
l320_fin:

; El heroe: dos sprites, y otro con la espada si se lleva alguna
l330:	defw l330_fin,330		;8435   330
	defb 0b3h,0c7h,020h,014h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;8439   PUTSPRITE 3,(74,72):
	defb 0b3h,0c7h,020h,015h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;8446   PUTSPRITE 4,(74,72)
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;8453   340
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0eeh,011h,020h,0dah	;8457   IF HP(11)>0 THEN
	defb 020h,0b3h,0c7h,020h,013h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;8463    PUTSPRITE 2,(74,72):
	defb 089h,020h,00eh,072h,001h,020h	;8471   GOTO 370 
	defb 03ah,0a1h,020h,00eh,072h,001h	;8477   ELSE 370
	defb 000h
l340_fin:

; Con un numero de casilla de 7 en adelante se esta en una entrada
l350:	defw l350_fin,350		;847e   350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,043h,052h,04fh,04fh,04ch	;8482   '●●●●●●●●●●●   SCROOL
	defb 000h
l350_fin:

; De 5 en adelante es una puerta
l360:	defw l360_fin,360		;849a   360
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0eeh,015h,020h,0dah	;849e   IF PEEK(XY)>4 THEN
	defb 020h,00eh,03ah,002h	;84aa    570
	defb 000h
l360_fin:

; Espera un movimiento, o el boton para el menu
l370:	defw l370_fin,370		;84af   370
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;84b3   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;84c3   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;84ca    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0c6h,002h,020h	;84dc    710 
	defb 03ah,0a1h,020h,00eh,072h,001h	;84e1   ELSE 370
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;84e8   380
	defb 095h,020h,053h,020h,089h,020h,00eh,086h,001h,02ch,00eh,072h,001h,02ch,00eh,0aeh,001h,02ch,00eh,072h,001h,02ch,00eh,0d6h	;84ec   ON S GOTO 390,370,430,370,470,370,510,370
	defb 001h,02ch,00eh,072h,001h,02ch,00eh,0feh,001h,02ch,00eh,072h,001h	;8504
	defb 000h
l380_fin:

; Arriba: mira la casilla, corre la ventana un renglon en la pagina 2, pinta la fila nueva y la ensenia
l390:	defw l390_fin,390		;8512   390
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,055h,050h	;8516   '♦♦♦♦♦♦♦♦♦♦♦   UP
	defb 000h
l390_fin:
l400:	defw l400_fin,400		;852a   400
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,00fh,019h,029h,03ah	;852e   A=PEEK(XY-25):
	defb 08dh,020h,00eh,030h,002h,03ah	;853a   GOSUB 560:
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,079h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;8540   COPY (26,26)-(137,121),0 TO (26,72),2
	defb 01ah,02ch,00fh,048h,029h,02ch,013h	;8558
	defb 000h
l400_fin:

; La fila nueva por arriba
l410:	defw l410_fin,410		;8560   410
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,067h,03ah	;8564   MP=XY-103:
	defb 058h,0efh,00fh,01ah,03ah	;856d   X=26:
	defb 082h,020h,049h,0efh,04dh,050h,020h,0d9h,020h,04dh,050h,0f1h,017h,03ah	;8572   FOR I=MP TO MP+6:
	defb 041h,0efh,0ffh,097h,028h,049h,029h,03ah	;8580   A=PEEK(I):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,01fh,029h	;8588   COPY (A*16,16)-(A*16+15,31),2 TO (X,56),2:
	defb 02ch,013h,020h,0d9h,020h,028h,058h,02ch,00fh,038h,029h,02ch,013h,03ah	;85a0
	defb 058h,0efh,058h,0f1h,00fh,010h,03ah	;85ae   X=X+16:
	defb 083h,03ah	;85b5   NEXT:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,019h	;85b7   XY=XY-25
	defb 000h
l410_fin:

; Arriba: mira la casilla, corre la ventana un renglon en la pagina 2, pinta la fila nueva y la ensenia
l420:	defw l420_fin,420		;85c0   420
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;85c4   COPY (26,56)-(137,167),2 TO (26,26),0:
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h,03ah	;85dc
	defb 089h,020h,00eh,094h,002h	;85e4   GOTO 660
	defb 000h
l420_fin:

; Derecha: lo mismo con la columna
l430:	defw l430_fin,430		;85ea   430
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,052h,049h,047h,048h,054h	;85ee   '♦♦♦♦♦♦♦♦♦♦♦   RIGHT
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;8605   440
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,012h,029h,03ah	;8609   A=PEEK(XY+1):
	defb 08dh,020h,00eh,030h,002h,03ah	;8614   GOSUB 560:
	defb 0d6h,020h,028h,00fh,02ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;861a   COPY (42,26)-(137,137),0 TO (26,56),2
	defb 01ah,02ch,00fh,038h,029h,02ch,013h	;8632
	defb 000h
l440_fin:

; La columna nueva por la derecha
l450:	defw l450_fin,450		;863a   450
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,047h,03ah	;863e   MP=XY-71:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,017h,03ah	;8647   FOR I=0 TO 6:
	defb 041h,0efh,0ffh,097h,028h,04dh,050h,029h,03ah	;8651   A=PEEK(MP):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,01fh,029h	;865a   COPY (A*16,16)-(A*16+15,31),2 TO (122,I*16+56),2:
	defb 02ch,013h,020h,0d9h,020h,028h,00fh,07ah,02ch,049h,0f3h,00fh,010h,0f1h,00fh,038h,029h,02ch,013h,03ah	;8672
	defb 04dh,050h,0efh,04dh,050h,0f1h,00fh,019h,03ah	;8686   MP=MP+25:
	defb 083h,03ah	;868f   NEXT:
	defb 058h,059h,0efh,058h,059h,0f1h,012h	;8691   XY=XY+1
	defb 000h
l450_fin:

; Derecha: lo mismo con la columna
l460:	defw l460_fin,460		;8699   460
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;869d   COPY (26,56)-(137,167),2 TO (26,26),0:
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h,03ah	;86b5
	defb 089h,020h,00eh,094h,002h	;86bd   GOTO 660
	defb 000h
l460_fin:

; Abajo
l470:	defw l470_fin,470		;86c3   470
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,044h,04fh,057h,04eh	;86c7   '♦♦♦♦♦♦♦♦♦♦♦   DOWN
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;86dd   480
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,00fh,019h,029h,03ah	;86e1   A=PEEK(XY+25):
	defb 08dh,020h,00eh,030h,002h,03ah	;86ed   GOSUB 560:
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,02ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;86f3   COPY (26,42)-(137,137),0 TO (26,56),2
	defb 01ah,02ch,00fh,038h,029h,02ch,013h	;870b
	defb 000h
l480_fin:

; La fila nueva por abajo
l490:	defw l490_fin,490		;8713   490
	defb 04dh,050h,0efh,058h,059h,0f1h,00fh,061h,03ah	;8717   MP=XY+97:
	defb 058h,0efh,00fh,01ah,03ah	;8720   X=26:
	defb 082h,020h,049h,0efh,04dh,050h,020h,0d9h,020h,04dh,050h,0f1h,017h,03ah	;8725   FOR I=MP TO MP+6:
	defb 041h,0efh,0ffh,097h,028h,049h,029h,03ah	;8733   A=PEEK(I):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,01fh,029h	;873b   COPY (A*16,16)-(A*16+15,31),2 TO (X,152),2:
	defb 02ch,013h,020h,0d9h,020h,028h,058h,02ch,00fh,098h,029h,02ch,013h,03ah	;8753
	defb 058h,0efh,058h,0f1h,00fh,010h,03ah	;8761   X=X+16:
	defb 083h,03ah	;8768   NEXT:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,019h	;876a   XY=XY+25
	defb 000h
l490_fin:

; Abajo
l500:	defw l500_fin,500		;8773   500
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;8777   COPY (26,56)-(137,167),2 TO (26,26),0:
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h,03ah	;878f
	defb 089h,020h,00eh,094h,002h	;8797   GOTO 660
	defb 000h
l500_fin:

; Izquierda
l510:	defw l510_fin,510		;879d   510
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,04ch,045h,046h,054h	;87a1   '♦♦♦♦♦♦♦♦♦♦♦   LEFT
	defb 000h
l510_fin:
l520:	defw l520_fin,520		;87b7   520
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,012h,029h,03ah	;87bb   A=PEEK(XY-1):
	defb 08dh,020h,00eh,030h,002h,03ah	;87c6   GOSUB 560:
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,079h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;87cc   COPY (26,26)-(121,137),0 TO (42,56),2
	defb 02ah,02ch,00fh,038h,029h,02ch,013h	;87e4
	defb 000h
l520_fin:

; La columna nueva por la izquierda
l530:	defw l530_fin,530		;87ec   530
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,04fh,03ah	;87f0   MP=XY-79:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,017h,03ah	;87f9   FOR I=0 TO 6:
	defb 041h,0efh,0ffh,097h,028h,04dh,050h,029h,03ah	;8803   A=PEEK(MP):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,01fh,029h	;880c   COPY (A*16,16)-(A*16+15,31),2 TO (26,I*16+56),2:
	defb 02ch,013h,020h,0d9h,020h,028h,00fh,01ah,02ch,049h,0f3h,00fh,010h,0f1h,00fh,038h,029h,02ch,013h,03ah	;8824
	defb 04dh,050h,0efh,04dh,050h,0f1h,00fh,019h,03ah	;8838   MP=MP+25:
	defb 083h,03ah	;8841   NEXT:
	defb 058h,059h,0efh,058h,059h,0f2h,012h	;8843   XY=XY-1
	defb 000h
l530_fin:

; Izquierda
l540:	defw l540_fin,540		;884b   540
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;884f   COPY (26,56)-(137,167),2 TO (26,26),0:
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h,03ah	;8867
	defb 089h,020h,00eh,094h,002h	;886f   GOTO 660
	defb 000h
l540_fin:

; Por las paredes no se pasa
l550:	defw l550_fin,550		;8875   550   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0b2h,0c4h,0deh,0b3h,020h,0cah,0ddh	;8879   '●●●●●●●●●●●   イト゛ウ ハンテイ
	defb 0c3h,0b2h	;8891
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8894   560
	defb 08bh,020h,041h,0efh,013h,020h,0f7h,020h,041h,0efh,014h,020h,0dah	;8898   IF A=2 OR A=3 THEN
	defb 020h,08eh,020h,00eh,072h,001h,020h	;88a5    RETURN 370 
	defb 03ah,0a1h,020h,08eh	;88ac   ELSE RETURN
	defb 000h
l560_fin:

; El arco negro baja a la planta siguiente y el verde sube
l570:	defw l570_fin,570		;88b1   570
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,017h,020h,0dah	;88b5   IF PEEK(XY)=6 THEN
	defb 020h,058h,059h,0efh,058h,059h,0f1h,01ch,071h,002h,03ah	;88c1    XY=XY+625:
	defb 089h,020h,00eh,06ch,002h	;88cc   GOTO 620
	defb 000h
l570_fin:

; Las dos salidas: D04E da al este (columna 28 del mapa) y D05B al oeste (columna 20)
l580:	defw l580_fin,580		;88d2   580
	defb 08bh,020h,058h,059h,0f0h,0eeh,00ch,04eh,0d0h,020h,0f6h,020h,058h,059h,0f0h,0eeh,00ch,05bh,0d0h,020h,0dah	;88d6   IF XY<>&HD04E AND XY<>&HD05B THEN
	defb 020h,058h,059h,0efh,058h,059h,0f2h,01ch,071h,002h,03ah	;88eb    XY=XY-625:
	defb 089h,020h,00eh,06ch,002h	;88f6   GOTO 620
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;88fc   590
	defb 041h,024h,0efh,022h,04ch,041h,04eh,044h,022h	;8900   A$="LAND"
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;890a   600
	defb 08bh,020h,058h,059h,0efh,00ch,04eh,0d0h,020h,0dah	;890e   IF XY=&HD04E THEN
	defb 020h,058h,059h,0efh,00ch,0ddh,0d1h,03ah	;8918    XY=&HD1DD:
	defb 098h,020h,00ch,001h,0dah,02ch,00fh,01ch,03ah	;8920   POKE &HDA01,28:
	defb 098h,020h,00ch,002h,0dah,02ch,00fh,00ah,03ah	;8929   POKE &HDA02,10:
	defb 089h,020h,00eh,020h,008h	;8932   GOTO 2080
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;8938   610
	defb 058h,059h,0efh,00ch,0d5h,0d1h,03ah	;893c   XY=&HD1D5:
	defb 098h,020h,00ch,001h,0dah,02ch,00fh,014h,03ah	;8943   POKE &HDA01,20:
	defb 098h,020h,00ch,002h,0dah,02ch,00fh,00ah,03ah	;894c   POKE &HDA02,10:
	defb 089h,020h,00eh,020h,008h	;8955   GOTO 2080
	defb 000h
l610_fin:

; La ventana se cierra y se pinta la otra planta
l620:	defw l620_fin,620		;895b   620
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;895f   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8969   PUTSPRITE I,(0,215):
	defb 083h	;8975   NEXT
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;8977   630
	defb 041h,0efh,00fh,01ah,03ah	;897b   A=26:
	defb 042h,0efh,00fh,089h	;8980   B=137
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;8985   640
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,038h,03ah	;8989   FOR I=1 TO 56:
	defb 0afh,028h,00fh,01ah,02ch,041h,029h,0f2h,028h,00fh,089h,02ch,041h,029h,02ch,011h	;8994   LINE(26,A)-(137,A),0
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;89a5   650
	defb 0afh,028h,00fh,01ah,02ch,042h,029h,0f2h,028h,00fh,089h,02ch,042h,029h,02ch,011h,03ah	;89a9   LINE(26,B)-(137,B),0:
	defb 041h,0efh,041h,0f1h,013h,03ah	;89ba   A=A+2:
	defb 042h,0efh,042h,0f2h,013h,03ah	;89c0   B=B-2:
	defb 083h,03ah	;89c6   NEXT:
	defb 089h,020h,00eh,00eh,001h	;89c8   GOTO 270
	defb 000h
l650_fin:

; Una pelea de cada diez pasos
l660:	defw l660_fin,660		;89ce   660
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;89d2   A=INT(RND(1)*10+1):
	defb 08bh,020h,041h,0efh,016h,020h,0dah	;89e3   IF A=5 THEN
	defb 020h,00eh,0bch,002h	;89ea    700
	defb 000h
l660_fin:

; En D05F, con el paso cerrado: "no hay salida"
l670:	defw l670_fin,670		;89ef   670
	defb 08bh,020h,058h,059h,0efh,00ch,05fh,0d0h,020h,0f6h,020h,0ffh,097h,028h,00ch,05eh,0d0h,029h,0efh,013h,020h,0dah	;89f3   IF XY=&HD05F AND PEEK(&HD05E)=2 THEN
	defb 020h,00eh,0a8h,002h,020h	;8a09    680 
	defb 03ah,0a1h,020h,00eh,05eh,001h	;8a0e   ELSE 350
	defb 000h
l670_fin:
l680:	defw l680_fin,680		;8a15   680
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8a19   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,092h,097h,0e4h,0deh,0efh,0f8h,0e0h,0deh,0a1h,022h	;8a22   PRINT#1,"いきと゛まりた゛。"
	defb 000h
l680_fin:
;     No hay salida.
l690:	defw l690_fin,690		;8a32   690
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,02ch,001h,03ah	;8a36   FOR I=1 TO 300:
	defb 083h,03ah	;8a42   NEXT:
	defb 089h,020h,00eh,03eh,003h,020h	;8a44   GOTO 830 
	defb 03ah,0a1h,020h,00eh,05eh,001h	;8a4a   ELSE 350
	defb 000h
l690_fin:

; A pelear
l700:	defw l700_fin,700		;8a51   700
	defb 0d6h,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,011h,02ch	;8a55   COPY(26,26)-(137,137),0 TO (0,0),1:
	defb 011h,029h,02ch,012h,03ah	;8a6d
	defb 051h,0efh,011h,03ah	;8a72   Q=0:
	defb 089h,020h,00eh,03ch,00ah	;8a76   GOTO 2620
	defb 000h
l700_fin:

; El menu: hechizo, objeto y mirar
l710:	defw l710_fin,710		;8a7c   710
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bah,0cfh,0ddh,0c4h,0deh	;8a80   '●●●●●●●●●●   コマント゛
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;8a96   720
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8a9a   IF INKEY$<>"" THEN
	defb 020h,00eh,0d0h,002h	;8aa3    720
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;8aa8   730
	defb 0d6h,028h,00fh,05ah,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,032h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;8aac   COPY(90,7)-(153,50),0 TO (160,48),2
	defb 00fh,030h,029h,02ch,013h	;8ac4
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;8aca   740
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,02bh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,05ah,02ch	;8ace   COPY(128,0)-(191,43),1 TO (90,7),0
	defb 018h,029h,02ch,011h	;8ae6
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8aeb   750
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,00fh,013h,029h,02ch,00fh,00ah,03ah	;8aef   PUTSPRITE 0,(96,19),10:
	defb 059h,0efh,00fh,013h,03ah	;8aff   Y=19:
	defb 051h,0efh,012h	;8b04   Q=1
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;8b08   760
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;8b0c   FOR I=1 TO 50:
	defb 083h	;8b17   NEXT
	defb 000h
l760_fin:

; Elige
l770:	defw l770_fin,770		;8b19   770
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;8b1d   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;8b2d   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8b34    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,02ah,003h,020h	;8b49    810 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8b4e   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,052h,003h,020h	;8b62    850 
	defb 03ah,0a1h,020h,00eh,002h,003h	;8b67   ELSE 770
	defb 000h
l770_fin:
l780:	defw l780_fin,780		;8b6e   780
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;8b72   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;8b7f    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;8b86   Y=Y-9:
	defb 089h,020h,00eh,020h,003h	;8b8c   GOTO 800
	defb 000h
l780_fin:
l790:	defw l790_fin,790		;8b92   790
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,014h,020h,0dah	;8b96   IF S=5 AND Q<3 THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;8ba3    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,020h	;8baa   Y=Y+9 
	defb 03ah,0a1h,020h,00eh,002h,003h	;8bb0   ELSE 770
	defb 000h
l790_fin:
l800:	defw l800_fin,800		;8bb7   800
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,02ch,00fh,00ah,03ah	;8bbb   PUTSPRITE 0,(96,Y),10:
	defb 08dh,020h,00eh,0ech,009h,03ah	;8bca   GOSUB 2540:
	defb 089h,020h,00eh,002h,003h	;8bd0   GOTO 770
	defb 000h
l800_fin:

; Cierra el menu y sigue
l810:	defw l810_fin,810		;8bd6   810
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8bda   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,05bh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;8be6   COPY(160,48)-(223,91),2 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;8bfe
	defb 000h
l810_fin:
l820:	defw l820_fin,820		;8c04   820
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8c08   IF INKEY$<>"" THEN
	defb 020h,00eh,034h,003h,020h	;8c11    820 
	defb 03ah,0a1h,020h,00eh,04ah,001h	;8c16   ELSE 330
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;8c1d   830
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;8c21   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh	;8c39
	defb 00dh,029h,020h,0dah	;8c51
	defb 020h,00eh,048h,003h,020h	;8c55    840 
	defb 03ah,0a1h,020h,00eh,03eh,003h	;8c5a   ELSE 830
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;8c61   840
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8c65   PUTSPRITE 0,(0,215):
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;8c71   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,034h,003h	;8c87   GOTO 820
	defb 000h
l840_fin:

; A lo que se haya elegido
l850:	defw l850_fin,850		;8c8d   850
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8c91   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,05bh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;8c9d   COPY(160,48)-(223,91),2 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;8cb5
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;8cbb   860
	defb 095h,020h,051h,020h,089h,020h,00eh,070h,003h,02ch,00eh,03ch,005h,02ch,00eh,094h,007h	;8cbf   ON Q GOTO 880,1340,1940
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;8cd1   870
	defb 089h,020h,00eh,02ah,003h	;8cd5   GOTO 810
	defb 000h
l870_fin:

; Los hechizos: con nivel 1 no se sabe ninguno
l880:	defw l880_fin,880		;8cdb   880
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh	;8cdf   '●●●●●●●●●●   シ゛ュモン
	defb 000h
l880_fin:

; Con nivel 1 no se sabe ninguno
l890:	defw l890_fin,890		;8cf5   890
	defb 08bh,020h,048h,050h,028h,011h,029h,0efh,012h,020h,0dah	;8cf9   IF HP(0)=1 THEN
	defb 020h,00eh,084h,003h,020h	;8d04    900 
	defb 03ah,0a1h,020h,00eh,098h,003h	;8d09   ELSE 920
	defb 000h
l890_fin:

; Los hechizos: con nivel 1 no se sabe ninguno
l900:	defw l900_fin,900		;8d10   900
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8d14   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,0e0h,0deh,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,095h,0eeh	;8d1d   PRINT#1,NA$+"は また゛ し゛ゅもんを おほ゛えていません。"
	defb 0deh,094h,0e3h,092h,0efh,09eh,0fdh,0a1h,022h	;8d35
	defb 000h
l900_fin:
;     aun no ha aprendido ningun hechizo.
l910:	defw l910_fin,910		;8d3f   910
	defb 08bh,020h,042h,054h,020h,0dah	;8d43   IF BT THEN
	defb 020h,00eh,0aah,005h,020h	;8d49    1450 
	defb 03ah,0a1h,020h,00eh,03eh,003h	;8d4e   ELSE 830
	defb 000h
l910_fin:

; Abre la lista de los que se saben
l920:	defw l920_fin,920		;8d55   920
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;8d59   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8d63   PUTSPRITE I,(0,215):
	defb 083h	;8d6f   NEXT
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;8d71   930
	defb 0d6h,028h,00fh,050h,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,05fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;8d75   COPY(80,7)-(153,95),0 TO (160,48),2:
	defb 00fh,030h,029h,02ch,013h,03ah	;8d8d
	defb 08dh,020h,00eh,0deh,008h	;8d93   GOSUB 2270
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;8d99   940
	defb 051h,0efh,012h,03ah	;8d9d   Q=1:
	defb 059h,0efh,00fh,013h,03ah	;8da1   Y=19:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah	;8da6   PUTSPRITE 0,(86,Y),10
	defb 000h
l940_fin:

; Elige hechizo
l950:	defw l950_fin,950		;8db5   950
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;8db9   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;8dc9   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8dd0    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0e8h,003h,020h	;8de5    1000 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8dea   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,006h,004h,020h	;8dfe    1030 
	defb 03ah,0a1h,020h,00eh,0b6h,003h	;8e03   ELSE 950
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;8e0a   960
	defb 095h,020h,053h,020h,089h,020h,00eh,0cah,003h,02ch,00eh,0b6h,003h,02ch,00eh,0b6h,003h,02ch,00eh,0b6h,003h,02ch,00eh,0d4h	;8e0e   ON S GOTO 970,950,950,950,980,950,950,950
	defb 003h,02ch,00eh,0b6h,003h,02ch,00eh,0b6h,003h,02ch,00eh,0b6h,003h	;8e26
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;8e34   970
	defb 08bh,020h,051h,0efh,012h,020h,0dah	;8e38   IF Q=1 THEN
	defb 020h,00eh,0b6h,003h,020h	;8e3f    950 
	defb 03ah,0a1h,020h,051h,0efh,051h,0f2h,012h,03ah	;8e44   ELSE Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;8e4d   Y=Y-9:
	defb 089h,020h,00eh,0deh,003h	;8e53   GOTO 990
	defb 000h
l970_fin:
l980:	defw l980_fin,980		;8e59   980
	defb 08bh,020h,051h,0efh,057h,020h,0dah	;8e5d   IF Q=W THEN
	defb 020h,00eh,0b6h,003h,020h	;8e64    950 
	defb 03ah,0a1h,020h,051h,0efh,051h,0f1h,012h,03ah	;8e69   ELSE Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah	;8e72   Y=Y+9
	defb 000h
l980_fin:
l990:	defw l990_fin,990		;8e78   990
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah,03ah	;8e7c   PUTSPRITE 0,(86,Y),10:
	defb 08dh,020h,00eh,0ech,009h,03ah	;8e8b   GOSUB 2540:
	defb 089h,020h,00eh,0b6h,003h	;8e91   GOTO 950
	defb 000h
l990_fin:

; Se deja
l1000:	defw l1000_fin,1000		;8e97   1000
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8e9b   PUTSPRITE 0,(0,215)
	defb 000h
l1000_fin:
l1010:	defw l1010_fin,1010		;8ea7   1010
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,088h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;8eab   COPY(160,48)-(233,136),2 TO (80,7),0
	defb 02ch,018h,029h,02ch,011h	;8ec3
	defb 000h
l1010_fin:

; Se deja; en una pelea, vuelve a su menu
l1020:	defw l1020_fin,1020		;8ec9   1020
	defb 08bh,020h,042h,054h,020h,0dah	;8ecd   IF BT THEN
	defb 020h,00eh,0fah,00ah,020h	;8ed3    2810 
	defb 03ah,0a1h,020h,00eh,034h,003h	;8ed8   ELSE 820
	defb 000h
l1020_fin:

; Cierra la lista
l1030:	defw l1030_fin,1030		;8edf   1030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0bch,0d6h	;8ee3   '●●●●●●●●●●   シ゛ュモン シヨウ
	defb 0b3h	;8efb
	defb 000h
l1030_fin:

; Cierra la lista de hechizos
l1040:	defw l1040_fin,1040		;8efd   1040
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8f01   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,088h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;8f0d   COPY(160,48)-(233,136),2 TO (80,7),0
	defb 02ch,018h,029h,02ch,011h	;8f25
	defb 000h
l1040_fin:
l1050:	defw l1050_fin,1050		;8f2b   1050
	defb 08bh,020h,042h,054h,020h,0dah	;8f2f   IF BT THEN
	defb 020h,00eh,038h,004h	;8f35    1080
	defb 000h
l1050_fin:

; Cierra la lista
l1060:	defw l1060_fin,1060		;8f3a   1060
	defb 0b3h,0c7h,020h,014h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;8f3e   PUTSPRITE 3,(74,72):
	defb 0b3h,0c7h,020h,015h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;8f4b   PUTSPRITE 4,(74,72)
	defb 000h
l1060_fin:
l1070:	defw l1070_fin,1070		;8f58   1070
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0eeh,011h,020h,0dah	;8f5c   IF HP(11)>0 THEN
	defb 020h,0b3h,0c7h,020h,013h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;8f68    PUTSPRITE 2,(74,72)
	defb 000h
l1070_fin:

; Con el orbe magico en la bolsa todo cuesta la mitad
l1080:	defw l1080_fin,1080		;8f76   1080
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;8f7a   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,016h,020h,0dah	;8f84   IF IV(I)=5 THEN
	defb 020h,042h,0efh,013h,020h	;8f8f    B=2 
	defb 03ah,0a1h,020h,042h,0efh,012h,03ah	;8f94   ELSE B=1:
	defb 083h	;8f9b   NEXT
	defb 000h
l1080_fin:

; FALLO: lee el precio del hechizo elegido pero falta el NEXT, asi que se queda con el primero. En esta cueva todos cuestan 3 MP
l1090:	defw l1090_fin,1090		;8f9d   1090
	defb 08ch,020h,00eh,028h,00ah,03ah	;8fa1   RESTORE 2600:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;8fa7   FOR I=1 TO Q:
	defb 087h,020h,041h	;8fb1   READ A
	defb 000h
l1090_fin:

; No llegan los MP
l1100:	defw l1100_fin,1100		;8fb5   1100
	defb 08bh,020h,048h,050h,028h,013h,029h,0f2h,0ffh,085h,028h,041h,0f4h,042h,029h,0f0h,011h,020h,0dah	;8fb9   IF HP(2)-INT(A/B)<0 THEN
	defb 020h,00eh,056h,004h,020h	;8fcc    1110 
	defb 03ah,0a1h,020h,00eh,060h,004h	;8fd1   ELSE 1120
	defb 000h
l1100_fin:
l1110:	defw l1110_fin,1110		;8fd8   1110
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8fdc   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,04dh,050h,096h,0deh,020h,0e0h,0f8h,0e5h,092h,021h,022h,03ah	;8fe5   PRINT#1,"MPか゛ たりない!":
	defb 08bh,020h,042h,054h,020h,0dah	;8ff6   IF BT THEN
	defb 020h,00eh,0aah,005h,020h	;8ffc    1450 
	defb 03ah,0a1h,020h,00eh,03eh,003h	;9001   ELSE 830
	defb 000h
l1110_fin:
;     No hay MP bastantes!

; Lo cobra
l1120:	defw l1120_fin,1120		;9008   1120
	defb 041h,0efh,0ffh,085h,028h,041h,0f4h,042h,029h	;900c   A=INT(A/B)
	defb 000h
l1120_fin:
l1130:	defw l1130_fin,1130		;9016   1130
	defb 048h,050h,028h,013h,029h,0efh,048h,050h,028h,013h,029h,0f2h,041h,03ah	;901a   HP(2)=HP(2)-A:
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,026h,029h,03ah	;9028   PSET(210,38):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,013h,029h	;9031   PRINT#1,USING"&   &";MID$(STR$(HP(2)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;9049
	defb 000h
l1130_fin:

; Dice el hechizo y parpadea la pantalla; en una pelea, sigue alli
l1140:	defw l1140_fin,1140		;9050   1140
	defb 08ch,020h,00eh,014h,00ah,03ah	;9054   RESTORE 2580:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;905a   FOR I=1 TO Q:
	defb 087h,020h,041h,024h,03ah	;9064   READ A$:
	defb 083h	;9069   NEXT
	defb 000h
l1140_fin:
l1150:	defw l1150_fin,1150		;906b   1150
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;906f   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,022h,0f1h,041h,024h,0f1h,022h,086h,020h,0e4h,0e5h,094h,0e0h,021h	;9078   PRINT#1,NA$+"は "+A$+"を となえた!"
	defb 022h	;9090
	defb 000h
l1150_fin:
;     (particula: el sujeto)
;     es el hechizo que lanza!
l1160:	defw l1160_fin,1160		;9092   1160
	defb 08dh,020h,00eh,0feh,010h,03ah	;9096   GOSUB 4350:
	defb 08bh,020h,042h,054h,020h,0dah	;909c   IF BT THEN
	defb 020h,00eh,042h,00eh	;90a2    3650
	defb 000h
l1160_fin:

; Lo que hace cada uno fuera de las peleas
l1170:	defw l1170_fin,1170		;90a7   1170
	defb 095h,020h,051h,020h,08dh,020h,00eh,0c4h,004h,02ch,00eh,0a6h,004h,02ch,00eh,0a6h,004h,02ch,00eh,0a6h,004h,02ch,00eh,0f6h	;90ab   ON Q GOSUB 1220,1190,1190,1190,1270,1330,1190,1190
	defb 004h,02ch,00eh,032h,005h,02ch,00eh,0a6h,004h,02ch,00eh,0a6h,004h	;90c3
	defb 000h
l1170_fin:
l1180:	defw l1180_fin,1180		;90d1   1180
	defb 089h,020h,00eh,03eh,003h	;90d5   GOTO 830
	defb 000h
l1180_fin:

; Los de ataque, nada
l1190:	defw l1190_fin,1190		;90db   1190
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;90df   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,095h,09ah,0f7h,0e5h,096h,08fh,0e0h,021h,022h,03ah	;90e8   PRINT#1,"しかし なにも おこらなかった!":
	defb 089h,020h,00eh,03eh,003h	;90ff   GOTO 830
	defb 000h
l1190_fin:
;     Pero no ha pasado nada!

; Bozam: aqui cura de 5 a 10 HP, menos que en el campo
l1200:	defw l1200_fin,1200		;9105   1200   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0bah,0b3h	;9109   '●●●●●●●●●●   シ゛ュモン コウカ
	defb 0b6h	;9121
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;9123   1210
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0ceh,0deh,0bbh,0deh,0d1h	;9127   '♦♦♦♦♦♦♦♦♦♦   ホ゛サ゛ム
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;913d   1220
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,016h,029h,03ah	;9141   A=INT(RND(1)*6+5):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h	;9151   HP(1)=HP(1)+A
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;915f   1230
	defb 08bh,020h,048h,050h,028h,012h,029h,0eeh,048h,050h,028h,018h,029h,020h,0dah	;9163   IF HP(1)>HP(7) THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;9172    HP(1)=HP(7)
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;917f   1240
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9183   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h	;918c   PRINT#1,NA$+"の きす゛か゛ かいふくした!"
	defb 022h	;91a4
	defb 000h
l1240_fin:
;     ha curado sus heridas.
l1250:	defw l1250_fin,1250		;91a6   1250
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;91aa   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;91b3   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;91cb
	defb 08eh	;91d2   RETURN
	defb 000h
l1250_fin:

; Rering: la ventana se cierra por arriba y por abajo...
l1260:	defw l1260_fin,1260		;91d4   1260   (no se llega nunca)
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0dah,0d8h,0ddh,0b8h,0deh	;91d8   '♦♦♦♦♦♦♦♦♦♦   レリンク゛
	defb 000h
l1260_fin:
l1270:	defw l1270_fin,1270		;91ee   1270
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;91f2   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;91fc   PUTSPRITE I,(0,215):
	defb 083h	;9208   NEXT
	defb 000h
l1270_fin:
l1280:	defw l1280_fin,1280		;920a   1280
	defb 041h,0efh,00fh,01ah,03ah	;920e   A=26:
	defb 042h,0efh,00fh,089h	;9213   B=137
	defb 000h
l1280_fin:

; Rering lleva a la entrada por la que se vino
l1290:	defw l1290_fin,1290		;9218   1290
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,038h,03ah	;921c   FOR I=1 TO 56:
	defb 0afh,028h,00fh,01ah,02ch,041h,029h,0f2h,028h,00fh,089h,02ch,041h,029h,02ch,011h	;9227   LINE(26,A)-(137,A),0
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;9238   1300
	defb 0afh,028h,00fh,01ah,02ch,042h,029h,0f2h,028h,00fh,089h,02ch,042h,029h,02ch,011h,03ah	;923c   LINE(26,B)-(137,B),0:
	defb 041h,0efh,041h,0f1h,013h,03ah	;924d   A=A+2:
	defb 042h,0efh,042h,0f2h,013h,03ah	;9253   B=B-2:
	defb 083h	;9259   NEXT
	defb 000h
l1300_fin:
l1310:	defw l1310_fin,1310		;925b   1310
	defb 058h,059h,0efh,058h,047h,03ah	;925f   XY=XG:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;9265   LINE(11,161)-(249,199),0,BF:
	defb 08eh,020h,00eh,00eh,001h	;927b   RETURN 270
	defb 000h
l1310_fin:

; Bozariam: cura de 70 a 85 HP
l1320:	defw l1320_fin,1320		;9281   1320
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0ceh,0deh,0bbh,0deh,0d8h,0b1h,0d1h	;9285   '♦♦♦♦♦♦♦♦♦♦   ホ゛サ゛リアム
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;929d   1330
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,010h,0f1h,00fh,046h,029h,03ah	;92a1   A=INT(RND(1)*16+70):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h,03ah	;92b3   HP(1)=HP(1)+A:
	defb 089h,020h,00eh,0ceh,004h	;92c1   GOTO 1230
	defb 000h
l1330_fin:

; Los objetos: si la bolsa esta vacia, lo dice
l1340:	defw l1340_fin,1340		;92c7   1340
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh	;92cb   '●●●●●●●●●●   ト゛ウク゛
	defb 000h
l1340_fin:
l1350:	defw l1350_fin,1350		;92e1   1350
	defb 041h,0efh,011h,03ah	;92e5   A=0:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;92e9   FOR I=0 TO 9:
	defb 041h,0efh,041h,0f1h,049h,056h,028h,049h,029h,03ah	;92f3   A=A+IV(I):
	defb 083h,03ah	;92fd   NEXT:
	defb 08bh,020h,041h,020h,0dah	;92ff   IF A THEN
	defb 020h,00eh,064h,005h	;9304    1380
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;9309   1360
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;930d   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,091h,0e5h,0e0h,0eah,020h,0e4h,0deh,093h,098h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh	;9316   PRINT#1,"あなたは と゛うく゛を もっていません。"
	defb 0a1h,022h	;932e
	defb 000h
l1360_fin:
;     No tienes ningun objeto.
l1370:	defw l1370_fin,1370		;9331   1370
	defb 08bh,020h,042h,054h,020h,0dah	;9335   IF BT THEN
	defb 020h,00eh,0aah,005h,020h	;933b    1450 
	defb 03ah,0a1h,020h,00eh,03eh,003h	;9340   ELSE 830
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;9347   1380
	defb 08bh,020h,042h,054h,0efh,011h,020h,0dah	;934b   IF BT=0 THEN
	defb 020h,082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;9353    FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;935e   PUTSPRITE I,(0,215):
	defb 083h	;936a   NEXT
	defb 000h
l1380_fin:

; Elige objeto
l1390:	defw l1390_fin,1390		;936c   1390
	defb 0d6h,028h,00fh,050h,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,071h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;9370   COPY(80,7)-(153,113),0 TO (160,48),2:
	defb 00fh,030h,029h,02ch,013h,03ah	;9388
	defb 08dh,020h,00eh,024h,009h	;938e   GOSUB 2340
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;9394   1400
	defb 051h,0efh,012h,03ah	;9398   Q=1:
	defb 059h,0efh,00fh,013h,03ah	;939c   Y=19:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah	;93a1   PUTSPRITE 0,(86,Y),10
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;93b0   1410
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;93b4   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;93c4   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;93cb    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0b4h,005h,020h	;93e0    1460 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;93e5   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0d2h,005h,020h	;93f9    1490 
	defb 03ah,0a1h,020h,00eh,082h,005h	;93fe   ELSE 1410
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;9405   1420
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;9409   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;9416    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;941d   Y=Y-9:
	defb 089h,020h,00eh,0a0h,005h	;9423   GOTO 1440
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;9429   1430
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,057h,020h,0dah	;942d   IF S=5 AND Q<W THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;943a    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,020h	;9441   Y=Y+9 
	defb 03ah,0a1h,020h,00eh,082h,005h	;9447   ELSE 1410
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;944e   1440
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah,03ah	;9452   PUTSPRITE 0,(86,Y),10:
	defb 08dh,020h,00eh,0ech,009h,03ah	;9461   GOSUB 2540:
	defb 089h,020h,00eh,082h,005h	;9467   GOTO 1410
	defb 000h
l1440_fin:

; Una pausa, y le toca al enemigo
l1450:	defw l1450_fin,1450		;946d   1450
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0fah,03ah	;9471   FOR I=1 TO 250:
	defb 083h,03ah	;947c   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;947e   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,022h,00bh	;9494   GOTO 2850
	defb 000h
l1450_fin:

; Se deja
l1460:	defw l1460_fin,1460		;949a   1460
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;949e   PUTSPRITE 0,(0,215)
	defb 000h
l1460_fin:
l1470:	defw l1470_fin,1470		;94aa   1470
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,09ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;94ae   COPY(160,48)-(233,154),2 TO (80,7),0
	defb 02ch,018h,029h,02ch,011h	;94c6
	defb 000h
l1470_fin:
l1480:	defw l1480_fin,1480		;94cc   1480
	defb 08bh,020h,042h,054h,020h,0dah	;94d0   IF BT THEN
	defb 020h,00eh,0fah,00ah,020h	;94d6    2810 
	defb 03ah,0a1h,020h,00eh,034h,003h	;94db   ELSE 820
	defb 000h
l1480_fin:

; Cierra la lista
l1490:	defw l1490_fin,1490		;94e2   1490
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh,020h,0bch,0d6h	;94e6   '●●●●●●●●●●   ト゛ウク゛ シヨウ
	defb 0b3h	;94fe
	defb 000h
l1490_fin:
l1500:	defw l1500_fin,1500		;9500   1500
	defb 041h,0efh,049h,056h,028h,051h,0f2h,012h,029h,03ah	;9504   A=IV(Q-1):
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;950e   PUTSPRITE 0,(0,215)
	defb 000h
l1500_fin:
l1510:	defw l1510_fin,1510		;951a   1510
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,09ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;951e   COPY(160,48)-(233,154),2 TO (80,7),0:
	defb 02ch,018h,029h,02ch,011h,03ah	;9536
	defb 08bh,020h,042h,054h,020h,0dah	;953c   IF BT THEN
	defb 020h,00eh,004h,006h	;9542    1540
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;9547   1520
	defb 0b3h,0c7h,020h,014h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;954b   PUTSPRITE 3,(74,72):
	defb 0b3h,0c7h,020h,015h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;9558   PUTSPRITE 4,(74,72)
	defb 000h
l1520_fin:
l1530:	defw l1530_fin,1530		;9565   1530
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0eeh,011h,020h,0dah	;9569   IF HP(11)>0 THEN
	defb 020h,0b3h,0c7h,020h,013h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;9575    PUTSPRITE 2,(74,72)
	defb 000h
l1530_fin:

; Lo que se gasta (1 a 4) sale de la bolsa: corre los demas y su dibujo
l1540:	defw l1540_fin,1540		;9583   1540
	defb 08bh,020h,041h,0eeh,015h,020h,0dah	;9587   IF A>4 THEN
	defb 020h,00eh,022h,006h	;958e    1570
	defb 000h
l1540_fin:
l1550:	defw l1550_fin,1550		;9593   1550
	defb 082h,020h,049h,0efh,051h,0f2h,012h,020h,0d9h,020h,057h,0f2h,012h,03ah	;9597   FOR I=Q-1 TO W-1:
	defb 049h,056h,028h,049h,029h,0efh,049h,056h,028h,049h,0f1h,012h,029h,03ah	;95a5   IV(I)=IV(I+1):
	defb 083h	;95b3   NEXT
	defb 000h
l1550_fin:
l1560:	defw l1560_fin,1560		;95b5   1560
	defb 0d6h,028h,00fh,064h,02ch,028h,051h,0f1h,012h,029h,0f3h,01ah,0f1h,00fh,06bh,029h,0f2h,028h,00fh,0adh,02ch,057h,0f3h,01ah	;95b9   COPY(100,(Q+1)*9+107)-(173,W*9+120),3 TO (100,Q*9+107),3
	defb 0f1h,00fh,078h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,064h,02ch,051h,0f3h,01ah,0f1h,00fh,06bh,029h,02ch,014h	;95d1
	defb 000h
l1560_fin:

; Lo que hace cada objeto
l1570:	defw l1570_fin,1570		;95e8   1570
	defb 095h,020h,041h,020h,08dh,020h,00eh,036h,006h,02ch,00eh,072h,006h,02ch,00eh,04eh,007h,02ch,00eh,062h,007h,02ch,00eh,0a4h	;95ec   ON A GOSUB 1590,1650,1870,1890,1700,1730,1670
	defb 006h,02ch,00eh,0c2h,006h,02ch,00eh,086h,006h	;9604
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;960e   1580
	defb 08bh,020h,042h,054h,020h,0dah	;9612   IF BT THEN
	defb 020h,00eh,074h,00eh,020h	;9618    3700 
	defb 03ah,0a1h,020h,00eh,03eh,003h	;961d   ELSE 830
	defb 000h
l1580_fin:

; Hierba: cura de 9 a 16 HP
l1590:	defw l1590_fin,1590		;9624   1590
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0d4h,0b8h,0bfh,0b3h	;9628   '♦♦♦♦♦♦♦♦♦♦   ヤクソウ
	defb 000h
l1590_fin:
l1600:	defw l1600_fin,1600		;963d   1600
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9641   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0f4h,098h,09fh,093h,086h,020h,0e2h,096h,08fh,0e0h,021h,022h	;964a   PRINT#1,NA$+"は やくそうを つかった!"
	defb 000h
l1600_fin:
;     usa una hierba!
l1610:	defw l1610_fin,1610		;9662   1610
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,019h,0f1h,01ah,029h,03ah	;9666   A=INT(RND(1)*8+9):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h	;9676   HP(1)=HP(1)+A
	defb 000h
l1610_fin:
l1620:	defw l1620_fin,1620		;9684   1620
	defb 08bh,020h,048h,050h,028h,012h,029h,0eeh,048h,050h,028h,018h,029h,020h,0dah	;9688   IF HP(1)>HP(7) THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;9697    HP(1)=HP(7)
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;96a4   1630
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;96a8   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h	;96b1   PRINT#1,NA$+"の きす゛か゛ かいふくした!"
	defb 022h	;96c9
	defb 000h
l1630_fin:
;     ha curado sus heridas.
l1640:	defw l1640_fin,1640		;96cb   1640
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;96cf   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;96d8   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;96f0
	defb 08eh	;96f7   RETURN
	defb 000h
l1640_fin:

; Pergamino: aqui dentro no hace nada, ni en una pelea
l1650:	defw l1650_fin,1650		;96f9   1650
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0cfh,0b7h,0d3h,0c9h	;96fd   '♦♦♦♦♦♦♦♦♦♦   マキモノ
	defb 000h
l1650_fin:
l1660:	defw l1660_fin,1660		;9712   1660
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9716   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,097h,0f3h,0e9h,086h,020h,0e3h,0fdh,0e6h,020h,0e5h,099h,0deh	;971f   PRINT#1,NA$+"は まきものを てんに なけ゛た!":
	defb 0e0h,021h,022h,03ah	;9737
	defb 089h,020h,00eh,044h,007h	;973b   GOTO 1860
	defb 000h
l1660_fin:
;     lanza el pergamino al cielo!

; Espejo divino: solo se ve la cara de uno
l1670:	defw l1670_fin,1670		;9741   1670
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0b6h,0d0h,0c9h,0b6h,0b6h,0deh,0d0h	;9745   '♦♦♦♦♦♦♦♦♦♦   カミノカカ゛ミ
	defb 000h
l1670_fin:
l1680:	defw l1680_fin,1680		;975d   1680
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9761   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,096h,0f0h,0e9h,096h,096h,0deh,0f0h,086h,020h,0e9h,09fh,0deh,097h	;976a   PRINT#1,NA$+"は かみのかか゛みを のそ゛きこんた゛!"
	defb 09ah,0fdh,0e0h,0deh,021h,022h	;9782
	defb 000h
l1680_fin:
;     se asoma al espejo divino!
l1690:	defw l1690_fin,1690		;9789   1690
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;978d   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,096h,095h,096h,0deh,020h,093h,0e2h,08fh,0e3h,092h,0f9h,0a1h,022h	;9796   PRINT#1,NA$+"の かおか゛ うつっている。":
	defb 03ah	;97ae
	defb 08eh	;97af   RETURN
	defb 000h
l1690_fin:
;     su cara se refleja.

; Orbe magico: usarlo no hace nada, sirve llevarlo
l1700:	defw l1700_fin,1700		;97b1   1700
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0cfh,0ceh,0b3h,0c9h,0c0h,0cfh	;97b5   '♦♦♦♦♦♦♦♦♦♦   マホウノタマ
	defb 000h
l1700_fin:

; Orbe magico: usarlo no hace nada
l1710:	defw l1710_fin,1710		;97cc   1710
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;97d0   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,0eeh,093h,0e9h,0e0h,0efh,086h,020h,0e2h,096h,08fh,0e0h,021h	;97d9   PRINT#1,NA$+"は まほうのたまを つかった!"
	defb 022h	;97f1
	defb 000h
l1710_fin:
;     usa el orbe magico!
l1720:	defw l1720_fin,1720		;97f3   1720
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;97f7   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,095h,09ah,0f7h,0e5h,096h,08fh,0e0h,0a1h,022h,03ah	;9800   PRINT#1,"しかし なにも おこらなかった。":
	defb 08eh	;9817   RETURN
	defb 000h
l1720_fin:
;     Pero no ha pasado nada.

; Emblema real: no hace nada
l1730:	defw l1730_fin,1730		;9819   1730
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0b5h,0b3h,0b9h,0c9h,0d3h,0ddh,0bch,0aeh	;981d   '♦♦♦♦♦♦♦♦♦♦   オウケノモンショウ
	defb 0b3h	;9835
	defb 000h
l1730_fin:

; El emblema solo vale delante del paso cerrado
l1740:	defw l1740_fin,1740		;9837   1740
	defb 08bh,020h,042h,054h,020h,0dah	;983b   IF BT THEN
	defb 020h,00eh,03ah,007h	;9841    1850
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;9846   1750
	defb 08bh,020h,058h,059h,0efh,00ch,05fh,0d0h,020h,0f6h,020h,0ffh,097h,028h,00ch,05eh,0d0h,029h,0efh,013h,020h,0dah	;984a   IF XY=&HD05F AND PEEK(&HD05E)=2 THEN
	defb 020h,00eh,0e0h,006h,020h	;9860    1760 
	defb 03ah,0a1h,020h,00eh,03ah,007h	;9865   ELSE 1850
	defb 000h
l1750_fin:

; Lo encaja en el agujero: la pared se abre en tres veces y el paso queda libre
l1760:	defw l1760_fin,1760		;986c   1760
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9870   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,095h,093h,099h,0e9h,0f3h,0fdh,09ch,08eh,093h,086h,020h,091h,0e5h	;9879   PRINT#1,NA$+"は おうけのもんしょうを あなに はめた。"
	defb 0e6h,020h,0eah,0f2h,0e0h,0a1h,022h	;9891
	defb 000h
l1760_fin:
;     encaja el emblema real en el agujero.
l1770:	defw l1770_fin,1770		;9899   1770
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,011h,020h,0dch,0f2h,012h	;989d   FOR I=2 TO 0 STEP-1
	defb 000h
l1770_fin:
l1780:	defw l1780_fin,1780		;98ab   1780
	defb 0d6h,028h,00fh,030h,02ch,00fh,010h,029h,0f2h,028h,00fh,03fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,049h,0f3h	;98af   COPY(48,16)-(63,31),2 TO (I*16+26,58),0
	defb 00fh,010h,0f1h,00fh,01ah,02ch,00fh,03ah,029h,02ch,011h	;98c7
	defb 000h
l1780_fin:
l1790:	defw l1790_fin,1790		;98d3   1790
	defb 0d6h,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,049h,0f3h	;98d7   COPY(16,16)-(31,31),2 TO (I*16+26,74),0
	defb 00fh,010h,0f1h,00fh,01ah,02ch,00fh,04ah,029h,02ch,011h	;98ef
	defb 000h
l1790_fin:
l1800:	defw l1800_fin,1800		;98fb   1800
	defb 05fh,053h,04fh,055h,054h,028h,00fh,013h,029h	;98ff   _SOUT(19)
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;9909   1810
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,01ch,090h,001h	;990d   FOR J=1 TO 400
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;9919   1820
	defb 083h,020h,04ah,02ch,049h	;991d   NEXT J,I
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;9923   1830
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;9927   LINE(11,161)-(249,199),0,BF
	defb 000h
l1830_fin:
l1840:	defw l1840_fin,1840		;993d   1840
	defb 082h,020h,049h,0efh,00ch,05ch,0d0h,020h,0d9h,020h,00ch,05eh,0d0h,03ah	;9941   FOR I=&HD05C TO &HD05E:
	defb 098h,020h,049h,02ch,012h,03ah	;994f   POKE I,1:
	defb 083h,03ah	;9955   NEXT:
	defb 08eh,020h,00eh,05eh,001h	;9957   RETURN 350
	defb 000h
l1840_fin:

; Emblema real: no hace nada
l1850:	defw l1850_fin,1850		;995d   1850
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9961   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,095h,093h,099h,0e9h,0f3h,0fdh,09ch,08eh,093h,086h,020h,0e3h,0fdh	;996a   PRINT#1,NA$+"は おうけのもんしょうを てんに ささけ゛た!"
	defb 0e6h,020h,09bh,09bh,099h,0deh,0e0h,021h,022h	;9982
	defb 000h
l1850_fin:
;     alza el emblema real al cielo!
l1860:	defw l1860_fin,1860		;998c   1860
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9990   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,095h,09ah,0f7h,0e5h,096h,08fh,0e0h,0a1h,022h,03ah	;9999   PRINT#1,"しかし なにも おこらなかった。":
	defb 08eh	;99b0   RETURN
	defb 000h
l1860_fin:
;     Pero no ha pasado nada.

; Perfume: aqui dentro no hace nada
l1870:	defw l1870_fin,1870		;99b2   1870
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0bah,0b3h,0bdh,0b2h	;99b6   '♦♦♦♦♦♦♦♦♦♦   コウスイ
	defb 000h
l1870_fin:

; Perfume: aqui no hace nada
l1880:	defw l1880_fin,1880		;99cb   1880
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;99cf   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,09ah,093h,09dh,092h,086h,020h,0ech,0f8h,096h,099h,0e0h,021h,022h	;99d8   PRINT#1,NA$+"は こうすいを ふりかけた!":
	defb 03ah	;99f0
	defb 089h,020h,00eh,044h,007h	;99f1   GOTO 1860
	defb 000h
l1880_fin:
;     se echa perfume!

; Vino: llena los MP
l1890:	defw l1890_fin,1890		;99f7   1890
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0dch,0b2h,0ddh	;99fb   '♦♦♦♦♦♦♦♦♦♦   ワイン
	defb 000h
l1890_fin:
l1900:	defw l1900_fin,1900		;9a0f   1900
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9a13   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0dch,0b2h,0ddh,086h,020h,0e9h,0fdh,0e0h,0deh,021h,022h	;9a1c   PRINT#1,NA$+"は ワインを のんた゛!"
	defb 000h
l1900_fin:
;     se bebe el vino!
l1910:	defw l1910_fin,1910		;9a33   1910
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9a37   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,04dh,050h,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h,022h	;9a40   PRINT#1,NA$+"の MPか゛ かいふくした!"
	defb 000h
l1910_fin:
;     ha recuperado los MP!
l1920:	defw l1920_fin,1920		;9a59   1920
	defb 048h,050h,028h,013h,029h,0efh,048h,050h,028h,019h,029h,03ah	;9a5d   HP(2)=HP(8):
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,026h,029h,03ah	;9a69   PSET(210,38):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,013h,029h	;9a72   PRINT#1,USING"&   &";MID$(STR$(HP(2)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;9a8a
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;9a91   1930
	defb 08eh	;9a95   RETURN
	defb 000h
l1930_fin:

; Mirar al suelo: abre el cofre si se esta encima de uno
l1940:	defw l1940_fin,1940		;9a97   1940
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0d7h,0cdh,0deh,0d9h	;9a9b   '●●●●●●●●●●   シラヘ゛ル
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;9ab1   1950
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,015h,020h,0dah	;9ab5   IF PEEK(XY)=4 THEN
	defb 020h,00eh,0dah,007h	;9ac1    2010
	defb 000h
l1950_fin:

; Mirando al suelo alli: "hay un agujerito"
l1960:	defw l1960_fin,1960		;9ac6   1960
	defb 08bh,020h,058h,059h,0efh,00ch,05fh,0d0h,020h,0f6h,020h,0ffh,097h,028h,00ch,05eh,0d0h,029h,0efh,013h,020h,0dah	;9aca   IF XY=&HD05F AND PEEK(&HD05E)=2 THEN
	defb 020h,00eh,0b2h,007h,020h	;9ae0    1970 
	defb 03ah,0a1h,020h,00eh,0c6h,007h	;9ae5   ELSE 1990
	defb 000h
l1960_fin:
l1970:	defw l1970_fin,1970		;9aec   1970
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9af0   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,0e1h,092h,09bh,0e5h,091h,0e5h,096h,0deh,020h,091h,092h,0e3h,092h,0f9h,0a1h,022h	;9af9   PRINT#1,"ちいさなあなか゛ あいている。"
	defb 000h
l1970_fin:
;     Hay un agujerito.
l1980:	defw l1980_fin,1980		;9b0f   1980
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,02ch,001h,03ah	;9b13   FOR I=1 TO 300:
	defb 083h,03ah	;9b1f   NEXT:
	defb 089h,020h,00eh,03eh,003h	;9b21   GOTO 830
	defb 000h
l1980_fin:

; Donde no hay cofre, nada
l1990:	defw l1990_fin,1990		;9b27   1990
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9b2b   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,091h,09ch,0f3h,0e4h,086h,020h,09ch,0f7h,0edh,0deh,0e0h,0a1h,022h	;9b34   PRINT#1,NA$+"は あしもとを しらへ゛た。"
	defb 000h
l1990_fin:
;     mira al suelo.
l2000:	defw l2000_fin,2000		;9b4d   2000
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9b51   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,0f0h,0e2h,096h,0f7h,0e5h,096h,08fh,0e0h,0a1h,022h,03ah	;9b5a   PRINT#1,"しかし なにも みつからなかった。":
	defb 089h,020h,00eh,03eh,003h	;9b72   GOTO 830
	defb 000h
l2000_fin:
;     Pero no encuentra nada.

; Lo abre: el cofre se vuelve suelo mientras no se salga de la cueva
l2010:	defw l2010_fin,2010		;9b78   2010
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9b7c   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e0h,096h,0f7h,0eah,0deh,09ah,086h,020h,091h,099h,0e0h,0a1h,022h	;9b85   PRINT#1,NA$+"は たからは゛こを あけた。"
	defb 000h
l2010_fin:
;     abre el cofre.
l2020:	defw l2020_fin,2020		;9b9e   2020
	defb 05fh,053h,04fh,055h,054h,028h,00fh,012h,029h	;9ba2   _SOUT(18)
	defb 000h
l2020_fin:
l2030:	defw l2030_fin,2030		;9bac   2030
	defb 0d6h,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ah	;9bb0   COPY(16,16)-(31,31),2 TO (74,74),0:
	defb 02ch,00fh,04ah,029h,02ch,011h,03ah	;9bc8
	defb 098h,028h,058h,059h,029h,02ch,012h	;9bcf   POKE(XY),1
	defb 000h
l2030_fin:

; Cada cofre, de 100 a 138 monedas
l2040:	defw l2040_fin,2040		;9bd7   2040
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,027h,0f1h,00fh,064h,029h	;9bdb   A=INT(RND(1)*39+100)
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;9bed   2050
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9bf1   PSET(22,175):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,0bah,0deh,0b0h,0d9h,0c4h	;9bfa   PRINT#1,MID$(STR$(A),2,2)+"コ゛ールト゛を てにいれた。"
	defb 0deh,086h,020h,0e3h,0e6h,092h,0fah,0e0h,0a1h,022h	;9c12
	defb 000h
l2050_fin:
;     monedas encontradas.
l2060:	defw l2060_fin,2060		;9c1d   2060
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f1h,041h	;9c21   HP(9)=HP(9)+A
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;9c2f   2070
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;9c33   PSET(210,101):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h,029h,02ch,013h,02ch,016h,029h,03ah	;9c3c   PRINT#1,MID$(STR$(HP(9)),2,5):
	defb 089h,020h,00eh,03eh,003h	;9c52   GOTO 830
	defb 000h
l2070_fin:

; Salir: deja la partida en el disco en memoria
l2080:	defw l2080_fin,2080		;9c58   2080
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh	;9c5c   '●●●●●●●●●●   RAM DISK SAVE
	defb 020h,053h,041h,056h,045h	;9c74
	defb 000h
l2080_fin:
l2090:	defw l2090_fin,2090		;9c7a   2090
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;9c7e   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9c88   PUTSPRITE I,(0,215):
	defb 083h,03ah	;9c94   NEXT:
	defb 0b4h,020h,023h,013h	;9c96   CLOSE #2
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;9c9b   2100
	defb 08dh,020h,00eh,0f6h,009h	;9c9f   GOSUB 2550
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;9ca5   2110
	defb 0b0h,022h,04dh,045h,04dh,03ah,052h,050h,047h,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h,013h	;9ca9   OPEN"MEM:RPG.DAT" FOR OUTPUT AS#2
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;9cc2   2120
	defb 091h,023h,013h,02ch,04eh,041h,024h	;9cc6   PRINT#2,NA$
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;9cce   2130
	defb 091h,023h,013h,02ch,048h,050h,028h,011h,029h,03bh,048h,050h,028h,012h,029h,03bh,048h,050h,028h,013h,029h,03bh,048h,050h	;9cd2   PRINT#2,HP(0);HP(1);HP(2);HP(3);HP(4);HP(5);HP(6);HP(7);HP(8);HP(9);HP(10);HP(11);HP(12);HP(13)
	defb 028h,014h,029h,03bh,048h,050h,028h,015h,029h,03bh,048h,050h,028h,016h,029h,03bh,048h,050h,028h,017h,029h,03bh,048h,050h	;9cea
	defb 028h,018h,029h,03bh,048h,050h,028h,019h,029h,03bh,048h,050h,028h,01ah,029h,03bh,048h,050h,028h,00fh,00ah,029h,03bh,048h	;9d02
	defb 050h,028h,00fh,00bh,029h,03bh,048h,050h,028h,00fh,00ch,029h,03bh,048h,050h,028h,00fh,00dh,029h	;9d1a
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;9d2e   2140
	defb 091h,023h,013h,02ch,049h,056h,028h,011h,029h,03bh,049h,056h,028h,012h,029h,03bh,049h,056h,028h,013h,029h,03bh,049h,056h	;9d32   PRINT#2,IV(0);IV(1);IV(2);IV(3);IV(4);IV(5);IV(6);IV(7);IV(8);IV(9)
	defb 028h,014h,029h,03bh,049h,056h,028h,015h,029h,03bh,049h,056h,028h,016h,029h,03bh,049h,056h,028h,017h,029h,03bh,049h,056h	;9d4a
	defb 028h,018h,029h,03bh,049h,056h,028h,019h,029h,03bh,049h,056h,028h,01ah,029h	;9d62
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;9d72   2150
	defb 091h,023h,013h,02ch,058h,059h,03bh,047h,058h	;9d76   PRINT#2,XY;GX
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;9d80   2160
	defb 0b4h,023h,013h	;9d84   CLOSE#2
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;9d88   2170
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;9d8c   LINE(11,161)-(249,199),0,BF:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,098h,008h	;9da2   ON ERROR GOTO 2200
	defb 000h
l2170_fin:

; Si se ha muerto, al pueblo
l2180:	defw l2180_fin,2180		;9dac   2180
	defb 08bh,020h,041h,024h,0efh,022h,04dh,041h,054h,049h,031h,022h,020h,0f7h,020h,041h,024h,0efh,022h,04dh,041h,054h,049h,032h	;9db0   IF A$="MATI1" OR A$="MATI2" OR A$="MATI3" THEN
	defb 022h,020h,0f7h,020h,041h,024h,0efh,022h,04dh,041h,054h,049h,033h,022h,020h,0dah	;9dc8
	defb 020h,08ah,020h,041h,024h,0f1h,022h,02eh,042h,041h,053h,022h	;9dd8    RUN A$+".BAS"
	defb 000h
l2180_fin:

; Las cuevas y el castillo traen ademas su mapa
l2190:	defw l2190_fin,2190		;9de5   2190
	defb 0cfh,020h,041h,024h,0f1h,022h,02eh,042h,049h,04eh,022h,03ah	;9de9   BLOAD A$+".BIN":
	defb 08ah,020h,041h,024h,0f1h,022h,02eh,042h,041h,053h,022h	;9df5   RUN A$+".BAS"
	defb 000h
l2190_fin:

; Pide el disco del programa
l2200:	defw l2200_fin,2200		;9e01   2200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,045h,052h,052h,04fh,052h	;9e05   '●●●●●●●●●   ERROR
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;9e1a   2210
	defb 0bdh,020h,019h,03ah	;9e1e   COLOR 8:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9e22   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,0d2h,0b2h,0ddh,0cch,0dfh,0dbh,0b8h,0deh,0d7h,0d1h,0e9h,020h,0eah,092h,08fh,0e0h,020h,0c3h,0deh	;9e2b   PRINT#1,"メインフ゜ロク゛ラムの はいった テ゛ィスクを"
	defb 0a8h,0bdh,0b8h,086h,022h	;9e43
	defb 000h
l2210_fin:
;     Mete el disco del programa,
l2220:	defw l2220_fin,2220		;9e49   2220
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9e4d   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,092h,0fah,0e3h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh	;9e56   PRINT#1,"いれて スヘ゜ースキーを おしてくた゛さい。"
	defb 09bh,092h,0a1h,022h	;9e6e
	defb 000h
l2220_fin:
;     y pulsa la barra espaciadora.
l2230:	defw l2230_fin,2230		;9e73   2230
	defb 0bdh,020h,00fh,00fh,03ah	;9e77   COLOR 15:
	defb 0a7h,020h,00eh,0c0h,008h	;9e7c   RESUME 2240
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;9e82   2240
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9e86   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,07ah,008h,020h	;9e97    2170 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9e9c   ELSE IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0cah,008h,020h	;9eb3    2250 
	defb 03ah,0a1h,020h,00eh,0c0h,008h	;9eb8   ELSE 2240
	defb 000h
l2240_fin:

; Se deja: vuelve a poner el heroe
l2250:	defw l2250_fin,2250		;9ebf   2250
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;9ec3   LINE(11,161)-(249,199),0,BF:
	defb 058h,059h,0efh,00ch,099h,0d0h,03ah	;9ed9   XY=&HD099:
	defb 089h,020h,00eh,04ah,001h	;9ee0   GOTO 330
	defb 000h
l2250_fin:

; Pinta los hechizos que se saben: uno mas en los niveles 2, 4, 6, 9, 14, 17, 21 y 25
l2260:	defw l2260_fin,2260		;9ee6   2260   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0a6h,020h,0b6h	;9eea   '●●●●●●●●●   シ゛ュモン ヲ カク
	defb 0b8h	;9f02
	defb 000h
l2260_fin:
l2270:	defw l2270_fin,2270		;9f04   2270
	defb 08ch,020h,00eh,01eh,00ah,03ah	;9f08   RESTORE 2590:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,018h,03ah	;9f0e   FOR I=0 TO 7:
	defb 087h,020h,041h	;9f18   READ A
	defb 000h
l2270_fin:
l2280:	defw l2280_fin,2280		;9f1c   2280
	defb 08bh,020h,048h,050h,028h,011h,029h,0eeh,041h,020h,0dah	;9f20   IF HP(0)>A THEN
	defb 020h,057h,0efh,049h,0f1h,012h,03ah	;9f2b    W=I+1:
	defb 083h,020h	;9f32   NEXT 
	defb 03ah,0a1h,020h,083h	;9f34   ELSE NEXT
	defb 000h
l2280_fin:
l2290:	defw l2290_fin,2290		;9f39   2290
	defb 0d6h,028h,00fh,080h,02ch,00fh,06eh,029h,0f2h,028h,00fh,0c9h,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,012h,020h,0d9h	;9f3d   COPY(128,110)-(201,W*9+120),1 TO (80,7),0
	defb 020h,028h,00fh,050h,02ch,018h,029h,02ch,011h	;9f55
	defb 000h
l2290_fin:
l2300:	defw l2300_fin,2300		;9f5f   2300
	defb 0d6h,028h,00fh,080h,02ch,00fh,0c1h,029h,0f2h,028h,00fh,0c9h,02ch,00fh,0c6h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9f63   COPY(128,193)-(201,198),1 TO (80,W*9+18),0
	defb 02ch,057h,0f3h,01ah,0f1h,00fh,012h,029h,02ch,011h	;9f7b
	defb 000h
l2300_fin:
l2310:	defw l2310_fin,2310		;9f86   2310
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9f8a   IF INKEY$<>"" THEN
	defb 020h,00eh,006h,009h	;9f93    2310
	defb 000h
l2310_fin:
l2320:	defw l2320_fin,2320		;9f98   2320
	defb 08eh	;9f9c   RETURN
	defb 000h
l2320_fin:

; Pinta la bolsa, preparada en la pagina 3
l2330:	defw l2330_fin,2330		;9f9e   2330   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh,020h,0a6h,020h,0b6h	;9fa2   '●●●●●●●●●   ト゛ウク゛ ヲ カク 1
	defb 0b8h,020h,031h	;9fba
	defb 000h
l2330_fin:
l2340:	defw l2340_fin,2340		;9fbe   2340
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;9fc2   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,011h,020h,0dah	;9fcc   IF IV(I)=0 THEN
	defb 020h,00eh,02eh,009h,020h	;9fd7    2350 
	defb 03ah,0a1h,020h,057h,0efh,049h,0f1h,012h,03ah	;9fdc   ELSE W=I+1:
	defb 083h	;9fe5   NEXT
	defb 000h
l2340_fin:
l2350:	defw l2350_fin,2350		;9fe7   2350
	defb 0d6h,028h,00fh,064h,02ch,00fh,068h,029h,0f2h,028h,00fh,0adh,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,014h,020h,0d9h	;9feb   COPY(100,104)-(173,W*9+120),3 TO (80,7),0
	defb 020h,028h,00fh,050h,02ch,018h,029h,02ch,011h	;a003
	defb 000h
l2350_fin:
l2360:	defw l2360_fin,2360		;a00d   2360
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a011   IF INKEY$<>"" THEN
	defb 020h,00eh,038h,009h	;a01a    2360
	defb 000h
l2360_fin:
l2370:	defw l2370_fin,2370		;a01f   2370
	defb 08eh	;a023   RETURN
	defb 000h
l2370_fin:

; Prepara el marco de la bolsa con los nombres de lo que se lleva
l2380:	defw l2380_fin,2380		;a025   2380
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh,020h,0a6h,020h,0b6h	;a029   '●●●●●●●●●   ト゛ウク゛ ヲ カク 2
	defb 0b8h,020h,032h	;a041
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;a045   2390
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;a049   SETPAGE,3:
	defb 0afh,028h,00fh,060h,02ch,00fh,068h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,082h,029h,02ch,011h,02ch,042h,046h	;a051   LINE(96,104)-(255,130),0,BF
	defb 000h
l2390_fin:
l2400:	defw l2400_fin,2400		;a067   2400
	defb 08ch,020h,00eh,032h,00ah,03ah	;a06b   RESTORE 2610:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;a071   FOR I=1 TO 7:
	defb 087h,020h,042h,024h,028h,049h,029h,03ah	;a07b   READ B$(I):
	defb 083h	;a083   NEXT
	defb 000h
l2400_fin:
l2410:	defw l2410_fin,2410		;a085   2410
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;a089   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,011h,020h,0dah	;a093   IF IV(I)=0 THEN
	defb 020h,00eh,074h,009h,020h	;a09e    2420 
	defb 03ah,0a1h,020h,057h,0efh,049h,0f1h,012h,03ah	;a0a3   ELSE W=I+1:
	defb 083h	;a0ac   NEXT
	defb 000h
l2410_fin:
l2420:	defw l2420_fin,2420		;a0ae   2420
	defb 0afh,028h,00fh,064h,02ch,00fh,06bh,029h,0f2h,028h,00fh,0adh,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,011h,02ch,042h	;a0b2   LINE(100,107)-(173,W*9+120),0,BF:
	defb 046h,03ah	;a0ca
	defb 0afh,028h,00fh,064h,02ch,00fh,06bh,029h,0f2h,028h,00fh,0adh,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,00fh,00fh,02ch	;a0cc   LINE(100,107)-(173,W*9+120),15,B
	defb 042h	;a0e4
	defb 000h
l2420_fin:
l2430:	defw l2430_fin,2430		;a0e6   2430
	defb 0afh,028h,00fh,075h,02ch,00fh,06bh,029h,0f2h,028h,00fh,076h,02ch,00fh,06bh,029h,02ch,011h,03ah	;a0ea   LINE(117,107)-(118,107),0:
	defb 0c2h,028h,00fh,077h,02ch,00fh,068h,029h,03ah	;a0fd   PSET(119,104):
	defb 091h,023h,012h,02ch,022h,0e4h,0deh,093h,098h,0deh,022h	;a106   PRINT#1,"と゛うく゛"
	defb 000h
l2430_fin:
;     Objetos
l2440:	defw l2440_fin,2440		;a112   2440
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,057h,0f2h,012h,03ah	;a116   FOR I=0 TO W-1:
	defb 0c2h,028h,00fh,073h,02ch,049h,0f3h,01ah,0f1h,00fh,075h,029h,03ah	;a122   PSET(115,I*9+117):
	defb 091h,023h,012h,02ch,042h,024h,028h,049h,056h,028h,049h,029h,029h,03ah	;a12f   PRINT#1,B$(IV(I)):
	defb 083h	;a13d   NEXT
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;a13f   2450
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;a143   SETPAGE,0
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;a14b   2460
	defb 08eh	;a14f   RETURN
	defb 000h
l2460_fin:

; El triangulo de "sigue": espera y sube el texto un renglon
l2470:	defw l2470_fin,2470		;a151   2470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0cch,0deh,0ddh,0bch,0aeh,0b3h,020h,0c9h,020h	;a155   '●●●●●●●●●   フ゛ンショウ ノ スクロール
	defb 0bdh,0b8h,0dbh,0b0h,0d9h	;a16d
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;a173   2480
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a177   IF INKEY$<>"" THEN
	defb 020h,00eh,0b0h,009h,020h	;a180    2480 
	defb 03ah,0a1h,020h,0b3h,0c7h,020h,012h,02ch,028h,00fh,079h,02ch,00fh,0c1h,029h,02ch,00fh,00ah	;a185   ELSE PUTSPRITE 1,(121,193),10
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;a198   2490
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h	;a19c   IF STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;a1b4
	defb 020h,00eh,0c4h,009h,020h	;a1c0    2500 
	defb 03ah,0a1h,020h,00eh,0bah,009h	;a1c5   ELSE 2490
	defb 000h
l2490_fin:

; Respiro y fuera el triangulo
l2500:	defw l2500_fin,2500		;a1cc   2500
	defb 08dh,020h,00eh,0ech,009h,03ah	;a1d0   GOSUB 2540:
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;a1d6   PUTSPRITE 1,(0,215)
	defb 000h
l2500_fin:

; El triangulo de "sigue": espera y sube el texto un renglon
l2510:	defw l2510_fin,2510		;a1e2   2510
	defb 0d6h,028h,00fh,016h,02ch,00fh,0afh,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,016h	;a1e6   COPY(22,175)-(249,199),0 TO (22,165),2
	defb 02ch,00fh,0a5h,029h,02ch,013h	;a1fe
	defb 000h
l2510_fin:
l2520:	defw l2520_fin,2520		;a205   2520
	defb 0d6h,028h,00fh,016h,02ch,00fh,0a5h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,016h	;a209   COPY(22,165)-(249,199),2 TO (22,165),0:
	defb 02ch,00fh,0a5h,029h,02ch,011h,03ah	;a221
	defb 08eh	;a228   RETURN
	defb 000h
l2520_fin:

; Un respiro entre movimientos del cursor
l2530:	defw l2530_fin,2530		;a22a   2530   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,04fh,055h,04eh,044h	;a22e   '●●●●●●●●●   SOUND
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;a243   2540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;a247   FOR I=1 TO 15:
	defb 083h,03ah	;a252   NEXT:
	defb 08eh	;a254   RETURN
	defb 000h
l2540_fin:

; La musica se va apagando y se para
l2550:	defw l2550_fin,2550		;a256   2550
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,030h,029h	;a25a   _MGSND(4,128,48)
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;a26a   2560
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,090h,001h,03ah	;a26e   FOR I=1 TO 400:
	defb 083h,03ah	;a27a   NEXT:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;a27c   _CLRSD:
	defb 08eh	;a283   RETURN
	defb 000h
l2560_fin:

; Los datos
l2570:	defw l2570_fin,2570		;a285   2570   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,044h,041h,054h,041h,020h,050h,04fh,04fh,04ch	;a289   '●●●●●●●●●   DATA POOL
	defb 000h
l2570_fin:

; Los ocho hechizos
l2580:	defw l2580_fin,2580		;a2a2   2580
	defb 084h,020h,0ceh,0deh,0bbh,0deh,0d1h,02ch,0b9h,0deh,0dbh,0d1h,02ch,0cah,0dfh,0d7h,0d1h,0d8h,0b1h,02ch,0bbh,0d9h,0bdh,0c4h	;a2a6   DATA ホ゛サ゛ム,ケ゛ロム,ハ゜ラムリア,サルスト,レリンク゛,ホ゛サ゛リアム,ケ゛ロリアム,タキオミリア
	defb 02ch,0dah,0d8h,0ddh,0b8h,0deh,02ch,0ceh,0deh,0bbh,0deh,0d8h,0b1h,0d1h,02ch,0b9h,0deh,0dbh,0d8h,0b1h,0d1h,02ch,0c0h,0b7h	;a2be
	defb 0b5h,0d0h,0d8h,0b1h	;a2d6
	defb 000h
l2580_fin:
;     Bozam
;     Gerom
;     Paramuria
;     Sarusuto
;     Rering
;     Bozariam
;     Geroriam
;     Takiomiria

; El nivel que hay que pasar para saber cada uno
l2590:	defw l2590_fin,2590		;a2db   2590
	defb 084h,020h,031h,02ch,033h,02ch,035h,02ch,038h,02ch,031h,033h,02ch,031h,036h,02ch,032h,030h,02ch,032h,034h	;a2df   DATA 1,3,5,8,13,16,20,24
	defb 000h
l2590_fin:

; Los MP que cuesta cada uno
l2600:	defw l2600_fin,2600		;a2f5   2600
	defb 084h,020h,033h,02ch,032h,02ch,034h,02ch,038h,02ch,031h,032h,02ch,031h,036h,02ch,031h,036h,02ch,031h,038h	;a2f9   DATA 3,2,4,8,12,16,16,18
	defb 000h
l2600_fin:

; Los siete objetos
l2610:	defw l2610_fin,2610		;a30f   2610
	defb 084h,020h,0f4h,098h,09fh,093h,02ch,0efh,097h,0f3h,0e9h,02ch,09ah,093h,09dh,092h,02ch,0dch,0b2h,0ddh,02ch,0efh,0eeh,093h	;a313   DATA やくそう,まきもの,こうすい,ワイン,まほうのたま,もんしょう,かみのかか゛み
	defb 0e9h,0e0h,0efh,02ch,0f3h,0fdh,09ch,08eh,093h,02ch,096h,0f0h,0e9h,096h,096h,0deh,0f0h	;a32b
	defb 000h
l2610_fin:
;     Hierba
;     Pergamino
;     Perfume
;     Vino
;     Orbe magico
;     Emblema
;     Espejo divino

; Empieza una pelea: calla la musica, destellos en los marcos y ventana en negro
l2620:	defw l2620_fin,2620		;a33d   2620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,0cah,0deh,0c4h,0d9h,0d3h,0b0h,0c4h,0deh	;a341   '●●●●     ハ゛トルモート゛
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;a356   2630
	defb 042h,054h,0efh,012h	;a35a   BT=1
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;a35f   2640
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,030h,029h	;a363   _MGSND(4,128,48)
	defb 000h
l2640_fin:

; Destellos en los marcos
l2650:	defw l2650_fin,2650		;a373   2650
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;a377   FOR I=1 TO 7:
	defb 0bdh,0efh,028h,00fh,00ah,02ch,018h,02ch,018h,02ch,018h,029h	;a381   COLOR=(10,7,7,7)
	defb 000h
l2650_fin:

; Destellos y fuera el heroe
l2660:	defw l2660_fin,2660		;a38e   2660
	defb 0bdh,0efh,028h,00fh,00fh,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;a392   COLOR=(15,7,7,0):
	defb 0bdh,0efh,028h,00fh,00ah,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;a39f   COLOR=(10,7,7,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,018h,02ch,018h,02ch,018h,029h	;a3ac   COLOR=(15,7,7,7)
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;a3b9   2670
	defb 083h,03ah	;a3bd   NEXT:
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;a3bf   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;a3c9   PUTSPRITE I,(0,215):
	defb 083h	;a3d5   NEXT
	defb 000h
l2670_fin:

; Empieza una pelea: calla la musica, destellos en los marcos y ventana en negro
l2680:	defw l2680_fin,2680		;a3d7   2680
	defb 0afh,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,02ch,042h,046h	;a3db   LINE(26,26)-(137,137),0,BF
	defb 000h
l2680_fin:

; Al azar entre los de la cueva
l2690:	defw l2690_fin,2690		;a3f1   2690
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0bch,0adh,0c2h,0b9h	;a3f5   '●●●●●●●●●●●   テキ シュツケ゛ン
	defb 0deh,0ddh	;a40d
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;a410   2700
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a414   A=RND(-TIME):
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,029h	;a41d   A=INT(RND(1)*5+1)
	defb 000h
l2700_fin:

; Los cuatro monstruos, por igual
l2710:	defw l2710_fin,2710		;a42d   2710
	defb 08ch,020h,00eh,03ah,011h,03ah	;a431   RESTORE 4410:
	defb 051h,0efh,041h	;a437   Q=A
	defb 000h
l2710_fin:

; Los datos del monstruo: X, Y y tamanio del dibujo, nombre y A(1) a A(9): HP, ataque, defensa, rapidez, % de huir, % de aguantar un hechizo, hechizo, dinero y experiencia
l2720:	defw l2720_fin,2720		;a43b   2720
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0beh,0afh,0c4h,0b1h	;a43f   '●●●●●●●●●●●   テキ セットアッフ゜
	defb 0afh,0cch,0dfh	;a457
	defb 000h
l2720_fin:
l2730:	defw l2730_fin,2730		;a45b   2730
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;a45f   FOR I=1 TO Q:
	defb 087h,020h,058h,02ch,059h,02ch,056h,02ch,04dh,024h,02ch,041h,028h,012h,029h,02ch,041h,028h,013h,029h,02ch,041h,028h,014h	;a469   READ X,Y,V,M$,A(1),A(2),A(3),A(4),A(5),A(6),A(7),A(8),A(9):
	defb 029h,02ch,041h,028h,015h,029h,02ch,041h,028h,016h,029h,02ch,041h,028h,017h,029h,02ch,041h,028h,018h,029h,02ch,041h,028h	;a481
	defb 019h,029h,02ch,041h,028h,01ah,029h,03ah	;a499
	defb 083h	;a4a1   NEXT
	defb 000h
l2730_fin:

; Lo pinta: 48 x 26 puntos los pequenios y 48 x 52 los grandes
l2740:	defw l2740_fin,2740		;a4a3   2740
	defb 08bh,020h,056h,0efh,012h,020h,0dah	;a4a7   IF V=1 THEN
	defb 020h,0d6h,028h,058h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,02fh,02ch,059h,0f1h,00fh,019h,029h,02ch,014h,020h,0d9h,020h	;a4ae    COPY(X,Y)-(X+47,Y+25),3 TO (57,68),0:
	defb 028h,00fh,039h,02ch,00fh,044h,029h,02ch,011h,03ah	;a4c6
	defb 089h,020h,00eh,0c8h,00ah	;a4d0   GOTO 2760
	defb 000h
l2740_fin:
l2750:	defw l2750_fin,2750		;a4d6   2750
	defb 0d6h,028h,058h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,02fh,02ch,059h,0f1h,00fh,033h,029h,02ch,014h,020h,0d9h,020h,028h	;a4da   COPY(X,Y)-(X+47,Y+51),3 TO (57,55),0
	defb 00fh,039h,02ch,00fh,037h,029h,02ch,011h	;a4f2
	defb 000h
l2750_fin:

; Musica 6, copia del dibujo en la pagina 2 y "ha aparecido"
l2760:	defw l2760_fin,2760		;a4fb   2760
	defb 05fh,053h,04fh,055h,054h,028h,017h,029h	;a4ff   _SOUT(6)
	defb 000h
l2760_fin:

; Copia del dibujo en la pagina 2
l2770:	defw l2770_fin,2770		;a508   2770
	defb 0d6h,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,020h,0d9h,020h,028h,00fh,039h	;a50c   COPY(57,55)-(104,106),0 TO (57,55),2:
	defb 02ch,00fh,037h,029h,02ch,013h,03ah	;a524
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h	;a52b   PSET(22,165)
	defb 000h
l2770_fin:

; Musica 6, copia del dibujo en la pagina 2 y "ha aparecido"
l2780:	defw l2780_fin,2780		;a534   2780
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a538   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,096h,0deh,020h,091h,0f7h,0fch,0fah,0e0h,021h,022h	;a541   PRINT#1,M$+"か゛ あらわれた!"
	defb 000h
l2780_fin:
;     ha aparecido!

; Nadie dormido (SW el, WS yo), nadie sellado (SE, ES), ataque normal (ST) y sin refuerzo (TK)
l2790:	defw l2790_fin,2790		;a554   2790
	defb 053h,057h,0efh,011h,03ah	;a558   SW=0:
	defb 053h,045h,0efh,011h,03ah	;a55d   SE=0:
	defb 053h,054h,0efh,048h,050h,028h,016h,029h,03ah	;a562   ST=HP(5):
	defb 057h,053h,0efh,011h,03ah	;a56b   WS=0:
	defb 045h,053h,0efh,011h,03ah	;a570   ES=0:
	defb 054h,04bh,0efh,011h	;a575   TK=0
	defb 000h
l2790_fin:
l2800:	defw l2800_fin,2800		;a57a   2800
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;a57e   FOR I=1 TO 200:
	defb 083h,03ah	;a589   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0afh,029h,02ch,011h,02ch,042h,046h	;a58b   LINE(11,161)-(249,175),0,BF
	defb 000h
l2800_fin:

; Si el heroe duerme, cada turno despierta una vez de cada tres
l2810:	defw l2810_fin,2810		;a5a1   2810
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a5a5   A=RND(-TIME):
	defb 08bh,020h,057h,053h,0efh,011h,020h,0dah	;a5ae   IF WS=0 THEN
	defb 020h,00eh,022h,00bh	;a5b6    2850
	defb 000h
l2810_fin:
l2820:	defw l2820_fin,2820		;a5bb   2820
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;a5bf   A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;a5cf   IF A=2 THEN
	defb 020h,00eh,00eh,00bh,020h	;a5d6    2830 
	defb 03ah,0a1h,020h,00eh,018h,00bh	;a5db   ELSE 2840
	defb 000h
l2820_fin:
l2830:	defw l2830_fin,2830		;a5e2   2830
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a5e6   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0f2h,086h,020h,09bh,0efh,09ch,0e0h,021h,022h,03ah	;a5ef   PRINT#1,NA$+"は めを さました!":
	defb 057h,053h,0efh,011h,03ah	;a604   WS=0:
	defb 089h,020h,00eh,0a8h,00ch	;a609   GOTO 3240
	defb 000h
l2830_fin:
;     se ha despertado!
l2840:	defw l2840_fin,2840		;a60f   2840
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a613   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;a61c   PRINT#1,NA$+"は ねむっている。":
	defb 089h,020h,00eh,0a8h,00ch	;a630   GOTO 3240
	defb 000h
l2840_fin:
;     esta durmiendo.

; El menu de pelea: luchar, hechizo, objeto y huir
l2850:	defw l2850_fin,2850		;a636   2850
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a63a   IF INKEY$<>"" THEN
	defb 020h,00eh,022h,00bh	;a643    2850
	defb 000h
l2850_fin:
l2860:	defw l2860_fin,2860		;a648   2860
	defb 0d6h,028h,00fh,05ah,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,03bh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;a64c   COPY(90,7)-(153,59),0 TO (160,48),2
	defb 00fh,030h,029h,02ch,013h	;a664
	defb 000h
l2860_fin:
l2870:	defw l2870_fin,2870		;a66a   2870
	defb 0d6h,028h,00fh,080h,02ch,00fh,032h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,066h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,05ah	;a66e   COPY(128,50)-(191,102),1 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;a686
	defb 000h
l2870_fin:

; Elige
l2880:	defw l2880_fin,2880		;a68c   2880
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,00fh,013h,029h,02ch,00fh,00ah,03ah	;a690   PUTSPRITE 0,(96,19),10:
	defb 059h,0efh,00fh,013h,03ah	;a6a0   Y=19:
	defb 051h,0efh,012h	;a6a5   Q=1
	defb 000h
l2880_fin:
l2890:	defw l2890_fin,2890		;a6a9   2890
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;a6ad   FOR I=1 TO 50:
	defb 083h	;a6b8   NEXT
	defb 000h
l2890_fin:
l2900:	defw l2900_fin,2900		;a6ba   2900
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;a6be   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;a6ce   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;a6d5    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,086h,00bh,020h	;a6e7    2950 
	defb 03ah,0a1h,020h,00eh,054h,00bh	;a6ec   ELSE 2900
	defb 000h
l2900_fin:
l2910:	defw l2910_fin,2910		;a6f3   2910
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;a6f7   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;a704    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;a70b   Y=Y-9:
	defb 089h,020h,00eh,07ch,00bh	;a711   GOTO 2940
	defb 000h
l2910_fin:
l2920:	defw l2920_fin,2920		;a717   2920
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,015h,020h,0dah	;a71b   IF S=5 AND Q<4 THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;a728    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,03ah	;a72f   Y=Y+9:
	defb 089h,020h,00eh,07ch,00bh	;a735   GOTO 2940
	defb 000h
l2920_fin:
l2930:	defw l2930_fin,2930		;a73b   2930
	defb 089h,020h,00eh,054h,00bh	;a73f   GOTO 2900
	defb 000h
l2930_fin:
l2940:	defw l2940_fin,2940		;a745   2940
	defb 08dh,020h,00eh,0f4h,010h,03ah	;a749   GOSUB 4340:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,03ah	;a74f   PUTSPRITE 0,(96,Y):
	defb 089h,020h,00eh,054h,00bh	;a75b   GOTO 2900
	defb 000h
l2940_fin:

; A lo que se haya elegido
l2950:	defw l2950_fin,2950		;a761   2950
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;a765   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,064h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;a771   COPY(160,48)-(223,100),2 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;a789
	defb 000h
l2950_fin:
l2960:	defw l2960_fin,2960		;a78f   2960
	defb 095h,020h,051h,020h,089h,020h,00eh,04eh,00ch,02ch,00eh,070h,003h,02ch,00eh,03ch,005h,02ch,00eh,09ah,00bh	;a793   ON Q GOTO 3150,880,1340,2970
	defb 000h
l2960_fin:

; Huir. Con el enemigo dormido sale siempre
l2970:	defw l2970_fin,2970		;a7a9   2970
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c6h,0b9h,0deh,0d9h	;a7ad   '●●●●●●●●●●●   ニケ゛ル
	defb 000h
l2970_fin:
l2980:	defw l2980_fin,2980		;a7c3   2980
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a7c7   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e6h,099h,0deh,0e0h,0deh,09ch,0e0h,021h,022h	;a7d0   PRINT#1,NA$+"は にけ゛た゛した!"
	defb 000h
l2980_fin:
;     huye!
l2990:	defw l2990_fin,2990		;a7e5   2990
	defb 05fh,053h,04fh,055h,054h,028h,00fh,015h,029h	;a7e9   _SOUT(21)
	defb 000h
l2990_fin:
l3000:	defw l3000_fin,3000		;a7f3   3000
	defb 08bh,020h,053h,057h,020h,0dah	;a7f7   IF SW THEN
	defb 020h,00eh,0e0h,00bh	;a7fd    3040
	defb 000h
l3000_fin:

; Hasta el nivel 20 falla una de cada tres; despues, una de cada cuatro
l3010:	defw l3010_fin,3010		;a802   3010
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a806   A=RND(-TIME):
	defb 08bh,020h,048h,050h,028h,011h,029h,0eeh,00fh,014h,020h,0dah	;a80f   IF HP(0)>20 THEN
	defb 020h,00eh,0d6h,00bh	;a81b    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;a820   3020
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;a824   S=INT(RND(1)*3+1):
	defb 08bh,020h,053h,0efh,013h,020h,0dah	;a834   IF S=2 THEN
	defb 020h,00eh,0f4h,00bh	;a83b    3060
	defb 000h
l3020_fin:
l3030:	defw l3030_fin,3030		;a840   3030
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,015h,0f1h,012h,029h,03ah	;a844   S=INT(RND(1)*4+1):
	defb 08bh,020h,053h,0efh,013h,020h,0dah	;a854   IF S=2 THEN
	defb 020h,00eh,0f4h,00bh	;a85b    3060
	defb 000h
l3030_fin:

; Lo consigue
l3040:	defw l3040_fin,3040		;a860   3040
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h,03ah	;a864   LINE(57,55)-(104,106),0,BF:
	defb 08dh,020h,00eh,0f6h,009h	;a87a   GOSUB 2550
	defb 000h
l3040_fin:
l3050:	defw l3050_fin,3050		;a880   3050
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0afh,029h,02ch,011h,02ch,042h,046h,03ah	;a884   LINE(11,161)-(249,175),0,BF:
	defb 05fh,053h,04fh,055h,054h,028h,015h,029h,03ah	;a89a   _SOUT(4):
	defb 089h,020h,00eh,0cch,010h	;a8a3   GOTO 4300
	defb 000h
l3050_fin:

; "Pero te ha cerrado el paso"
l3060:	defw l3060_fin,3060		;a8a9   3060
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a8ad   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0efh,0fch,0f8h,09ah,0efh,0fah,0e0h,021h,022h	;a8b6   PRINT#1,"しかし まわりこまれた!"
	defb 000h
l3060_fin:
;     Pero le han cerrado el paso!

; Pausa, y le toca al enemigo
l3070:	defw l3070_fin,3070		;a8c9   3070
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;a8cd   FOR I=1 TO 200:
	defb 083h	;a8d8   NEXT
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;a8da   3080
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;a8de   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,07eh,00eh	;a8f4   GOTO 3710
	defb 000h
l3080_fin:

; Gerom: de 8 a 19 de danio
l3090:	defw l3090_fin,3090		;a8fa   3090   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0bah,0b3h	;a8fe   '●●●●●●●●●●   シ゛ュモン コウカ
	defb 0b6h	;a916
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;a918   3100
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ch,0f1h,019h,029h,03ah	;a91c   D=INT(RND(1)*12+8):
	defb 08eh,020h,00eh,0d0h,00ch	;a92d   RETURN 3280
	defb 000h
l3100_fin:

; Paramuria: lo duerme
l3110:	defw l3110_fin,3110		;a933   3110
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a937   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,086h,020h,0e8h,0f1h,0f7h,09eh,0e0h,021h,022h,03ah	;a940   PRINT#1,M$+"を ねむらせた!":
	defb 053h,057h,0efh,012h,03ah	;a952   SW=1:
	defb 08eh	;a957   RETURN
	defb 000h
l3110_fin:
;     se ha dormido!

; Sarusuto: le sella los hechizos
l3120:	defw l3120_fin,3120		;a959   3120
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a95d   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,0ech,093h,09ch,0deh,09ah,0f2h,0e0h	;a966   PRINT#1,M$+"の し゛ゅもんを ふうし゛こめた!":
	defb 021h,022h,03ah	;a97e
	defb 053h,045h,0efh,012h,03ah	;a981   SE=1:
	defb 08eh	;a986   RETURN
	defb 000h
l3120_fin:
;     se ha quedado sin hechizos!

; Geroriam: de 41 a 68 de danio
l3130:	defw l3130_fin,3130		;a988   3130
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01ch,0f1h,00fh,029h,029h,03ah	;a98c   D=INT(RND(1)*28+41):
	defb 08eh,020h,00eh,0d0h,00ch	;a99e   RETURN 3280
	defb 000h
l3130_fin:

; Takiomiria: el ataque de uno por 1,2
l3140:	defw l3140_fin,3140		;a9a4   3140
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a9a8   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0f8h,08eh,098h,096h,0deh,020h,091h,096h	;a9b1   PRINT#1,NA$+"の こうけ゛きりょくか゛ あか゛った!":
	defb 0deh,08fh,0e0h,021h,022h,03ah	;a9c9
	defb 053h,054h,0efh,048h,050h,028h,016h,029h,0f3h,01dh,041h,012h,000h,000h,03ah	;a9cf   ST=HP(5)*1.2:
	defb 08eh	;a9de   RETURN
	defb 000h
l3140_fin:
;     tiene mas fuerza de ataque!

; Luchar
l3150:	defw l3150_fin,3150		;a9e0   3150
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c0h,0c0h,0b6h,0b3h	;a9e4   '●●●●●●●●●●   タタカウ
	defb 000h
l3150_fin:
l3160:	defw l3160_fin,3160		;a9f9   3160
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a9fd   A=RND(-TIME):
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;aa06   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;aa0f   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3160_fin:
;     ataca!
l3170:	defw l3170_fin,3170		;aa22   3170
	defb 05fh,053h,04fh,055h,054h,028h,00fh,018h,029h	;aa26   _SOUT(24)
	defb 000h
l3170_fin:
l3180:	defw l3180_fin,3180		;aa30   3180
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;aa34   FOR I=1 TO 100:
	defb 083h	;aa3f   NEXT
	defb 000h
l3180_fin:

; Falla una de cada veinte si se es mas rapido, y una de cada diez si no
l3190:	defw l3190_fin,3190		;aa41   3190
	defb 08bh,020h,048h,050h,028h,015h,029h,0eeh,041h,028h,015h,029h,020h,0dah	;aa45   IF HP(4)>A(4) THEN
	defb 020h,053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;aa53    S=INT(RND(1)*20+1):
	defb 08bh,020h,053h,0efh,00fh,00ah,020h,0dah	;aa65   IF S=10 THEN
	defb 020h,00eh,08ah,00ch,020h	;aa6d    3210 
	defb 03ah,0a1h,020h,00eh,0b2h,00ch	;aa72   ELSE 3250
	defb 000h
l3190_fin:
l3200:	defw l3200_fin,3200		;aa79   3200
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;aa7d   S=INT(RND(1)*10+1):
	defb 08bh,020h,053h,0efh,016h,020h,0dah	;aa8e   IF S=5 THEN
	defb 020h,00eh,08ah,00ch,020h	;aa95    3210 
	defb 03ah,0a1h,020h,00eh,0b2h,00ch	;aa9a   ELSE 3250
	defb 000h
l3200_fin:

; Fallo
l3210:	defw l3210_fin,3210		;aaa1   3210
	defb 05fh,053h,04fh,055h,054h,028h,00fh,014h,029h	;aaa5   _SOUT(20)
	defb 000h
l3210_fin:
l3220:	defw l3220_fin,3220		;aaaf   3220
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;aab3   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0d0h,0bdh,021h,022h	;aabc   PRINT#1,"ミス!"
	defb 000h
l3220_fin:
;     Falla!
l3230:	defw l3230_fin,3230		;aac6   3230
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;aaca   PSET(22,185):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0c0h,0deh,0d2h,0b0h,0bch,0deh,086h,020h,093h,099h,0e5h,092h,021h,022h	;aad3   PRINT#1,M$+"は タ゛メーシ゛を うけない!"
	defb 000h
l3230_fin:
;     no recibe danio!
l3240:	defw l3240_fin,3240		;aaec   3240
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;aaf0   FOR I=1 TO 200:
	defb 083h,03ah	;aafb   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;aafd   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,07eh,00eh	;ab13   GOTO 3710
	defb 000h
l3240_fin:

; El danio, con la misma cuenta que en el campo
l3250:	defw l3250_fin,3250		;ab19   3250
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,0f4h,00fh,00ah,03ah	;ab1d   A=INT(RND(1)*5+10)/10:
	defb 044h,0efh,0ffh,085h,028h,028h,028h,053h,054h,0f1h,048h,050h,028h,015h,029h,029h,0f4h,01dh,041h,015h,000h,000h,029h,0f4h	;ab31   D=INT(((ST+HP(4))/1.5)/A-(A(3)+A(4)*1.4))
	defb 041h,0f2h,028h,041h,028h,014h,029h,0f1h,041h,028h,015h,029h,0f3h,01dh,041h,014h,000h,000h,029h,029h	;ab49
	defb 000h
l3250_fin:

; Un aniadido al danio segun el nivel que se quedo en comentario
l3260:	defw l3260_fin,3260		;ab5e   3260
	defb 03ah,08fh,0e6h,041h,03dh,049h,04eh,054h,028h,052h,04eh,044h,028h,031h,029h,02ah,048h,050h,028h,030h,029h,029h,03ah,044h	;ab62   'A=INT(RND(1)*HP(0)):D=D+A
	defb 03dh,044h,02bh,041h	;ab7a
	defb 000h
l3260_fin:

; El danio: (ataque + rapidez) / 1,5, entre 1,0 a 1,4 al azar, menos la defensa y 1,4 veces la rapidez del otro. Si no llega a 1, de 2 a nivel + 1
l3270:	defw l3270_fin,3270		;ab7f   3270
	defb 08bh,020h,044h,0f0h,012h,020h,0dah	;ab83   IF D<1 THEN
	defb 020h,044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,048h,050h,028h,011h,029h,0f1h,013h,029h	;ab8a    D=INT(RND(1)*HP(0)+2)
	defb 000h
l3270_fin:

; Lo dice y el monstruo parpadea cuatro veces
l3280:	defw l3280_fin,3280		;ab9f   3280
	defb 05fh,053h,04fh,055h,054h,028h,00fh,010h,029h	;aba3   _SOUT(16)
	defb 000h
l3280_fin:
l3290:	defw l3290_fin,3290		;abad   3290
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;abb1   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e6h,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,044h,029h,02ch,013h,02ch,014h	;abba   PRINT#1,M$+"に "+MID$(STR$(D),2,3)+"のタ゛メーシ゛!"
	defb 029h,0f1h,022h,0e9h,0c0h,0deh,0d2h,0b0h,0bch,0deh,021h,022h	;abd2
	defb 000h
l3290_fin:
;     (particula: a)
;     de danio!
l3300:	defw l3300_fin,3300		;abdf   3300
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,015h,03ah	;abe3   FOR I=1 TO 4:
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h,03ah	;abed   LINE(57,55)-(104,106),0,BF:
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;ac03   FOR J=1 TO 15:
	defb 083h	;ac0e   NEXT
	defb 000h
l3300_fin:
l3310:	defw l3310_fin,3310		;ac10   3310
	defb 0d6h,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,039h	;ac14   COPY(57,55)-(104,106),2 TO (57,55),0:
	defb 02ch,00fh,037h,029h,02ch,011h,03ah	;ac2c
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;ac33   FOR J=1 TO 15:
	defb 083h,020h,04ah,02ch,049h	;ac3e   NEXT J,I
	defb 000h
l3310_fin:
l3320:	defw l3320_fin,3320		;ac44   3320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;ac48   FOR I=1 TO 100:
	defb 083h,03ah	;ac53   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;ac55   LINE(11,161)-(249,199),0,BF
	defb 000h
l3320_fin:

; Le quita los HP
l3330:	defw l3330_fin,3330		;ac6b   3330
	defb 041h,028h,012h,029h,0efh,041h,028h,012h,029h,0f2h,044h,03ah	;ac6f   A(1)=A(1)-D:
	defb 08bh,020h,041h,028h,012h,029h,0f0h,012h,020h,0dah	;ac7b   IF A(1)<1 THEN
	defb 020h,00eh,00ch,00dh,020h	;ac85    3340 
	defb 03ah,0a1h,020h,00eh,07eh,00eh	;ac8a   ELSE 3710
	defb 000h
l3330_fin:

; Muerto: dice la experiencia y el dinero, que va entre 1 y 1,4 veces lo apuntado
l3340:	defw l3340_fin,3340		;ac91   3340
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h,03ah	;ac95   LINE(57,55)-(104,106),0,BF:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;acab   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,086h,020h,0e0h,095h,09ch,0e0h,021h,022h	;acb4   PRINT#1,M$+"を たおした!"
	defb 000h
l3340_fin:
;     vencido!
l3350:	defw l3350_fin,3350		;acc5   3350
	defb 08dh,020h,00eh,0f6h,009h,03ah	;acc9   GOSUB 2550:
	defb 05fh,053h,04fh,055h,054h,028h,015h,029h	;accf   _SOUT(4)
	defb 000h
l3350_fin:
l3355:	defw l3355_fin,3355		;acd8   3355
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,0f4h,00fh,00ah,03ah	;acdc   A=INT(RND(1)*5+10)/10:
	defb 041h,028h,019h,029h,0efh,0ffh,085h,028h,041h,028h,019h,029h,0f3h,041h,029h	;acf0   A(8)=INT(A(8)*A)
	defb 000h
l3355_fin:
l3360:	defw l3360_fin,3360		;ad00   3360
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;ad04   PSET(22,175):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,028h,01ah,029h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,0ceh,0dfh	;ad0d   PRINT#1,MID$(STR$(A(9)),2,3)+"ホ゜イント の けいけんちを かくとく!"
	defb 0b2h,0ddh,0c4h,020h,0e9h,020h,099h,092h,099h,0fdh,0e1h,086h,020h,096h,098h,0e4h,098h,021h,022h	;ad25
	defb 000h
l3360_fin:
;     puntos de experiencia ganados.
l3370:	defw l3370_fin,3370		;ad39   3370
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;ad3d   PSET(22,185):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,028h,019h,029h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,0bah,0deh	;ad46   PRINT#1,MID$(STR$(A(8)),2,3)+"コ゛ールト゛を てにいれた!"
	defb 0b0h,0d9h,0c4h,0deh,086h,020h,0e3h,0e6h,092h,0fah,0e0h,021h,022h	;ad5e
	defb 000h
l3370_fin:
;     monedas ganadas.

; Los suma; con nivel 30 la experiencia ya no
l3380:	defw l3380_fin,3380		;ad6c   3380
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f1h,041h,028h,019h,029h	;ad70   HP(9)=HP(9)+A(8)
	defb 000h
l3380_fin:
l3390:	defw l3390_fin,3390		;ad81   3390
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;ad85   PSET(210,101):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h,029h,02ch,013h,02ch,016h,029h	;ad8e   PRINT#1,MID$(STR$(HP(9)),2,5)
	defb 000h
l3390_fin:
l3400:	defw l3400_fin,3400		;ada4   3400
	defb 08bh,020h,048h,050h,028h,011h,029h,0efh,00fh,01eh,020h,0dah	;ada8   IF HP(0)=30 THEN
	defb 020h,00eh,070h,00dh	;adb4    3440
	defb 000h
l3400_fin:
l3410:	defw l3410_fin,3410		;adb9   3410
	defb 048h,050h,028h,00fh,00ah,029h,0efh,048h,050h,028h,00fh,00ah,029h,0f1h,041h,028h,01ah,029h,03ah	;adbd   HP(10)=HP(10)+A(9):
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,06eh,029h,03ah	;add0   PSET(210,110):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,00fh,00ah,029h,029h,02ch,013h,02ch,016h,029h	;add9   PRINT#1,MID$(STR$(HP(10)),2,5)
	defb 000h
l3410_fin:

; Si no llega para subir de nivel, espera una tecla y al mapa
l3420:	defw l3420_fin,3420		;adf0   3420
	defb 041h,0efh,011h,03ah	;adf4   A=0:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,011h,029h,03ah	;adf8   FOR I=1 TO HP(0):
	defb 041h,0efh,0ffh,085h,028h,041h,0f1h,028h,049h,0f5h,013h,0f3h,01dh,041h,012h,000h,000h,0f1h,012h,029h,029h,03ah	;ae06   A=INT(A+(I^2*1.2+1)):
	defb 083h	;ae1c   NEXT
	defb 000h
l3420_fin:
l3430:	defw l3430_fin,3430		;ae1e   3430
	defb 08bh,020h,048h,050h,028h,00fh,00ah,029h,0eeh,041h,0f2h,012h,020h,0dah	;ae22   IF HP(10)>A-1 THEN
	defb 020h,00eh,07ah,00dh	;ae30    3450
	defb 000h
l3430_fin:

; Espera una tecla y al mapa
l3440:	defw l3440_fin,3440		;ae35   3440
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h	;ae39   IF STICK(0) OR STICK(1) OR STRIG(1) OR STRIG(0) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,011h,029h,020h,0dah	;ae51
	defb 020h,0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;ae5a    LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0cch,010h,020h	;ae71   GOTO 4300 
	defb 03ah,0a1h,020h,00eh,070h,00dh	;ae77   ELSE 3440
	defb 000h
l3440_fin:

; Sube de nivel, uno por pelea como mucho
l3450:	defw l3450_fin,3450		;ae7e   3450
	defb 08dh,020h,00eh,0ceh,009h	;ae82   GOSUB 2510
	defb 000h
l3450_fin:

; Una musica de subir de nivel que se quedo sin poner
l3460:	defw l3460_fin,3460		;ae88   3460
	defb 03ah,08fh,0e6h,053h,04fh,055h,054h,028h,039h,029h	;ae8c   'SOUT(9)
	defb 000h
l3460_fin:

; Sube de nivel, uno por pelea como mucho
l3470:	defw l3470_fin,3470		;ae97   3470
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;ae9b   PSET(22,185):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,0dah,0cdh,0deh,0d9h,096h,0deh,020h,091h,096h,0deh,0f8h,0efh,09ch	;aea4   PRINT#1,NA$+"の レヘ゛ルか゛ あか゛りました。":
	defb 0e0h,0a1h,022h,03ah	;aebc
	defb 08dh,020h,00eh,0a6h,009h,03ah	;aec0   GOSUB 2470:
	defb 048h,050h,028h,011h,029h,0efh,048h,050h,028h,011h,029h,0f1h,012h	;aec6   HP(0)=HP(0)+1
	defb 000h
l3470_fin:
;     ha subido de nivel.

; Lee del renglon de su nivel cuanto sube cada cosa
l3480:	defw l3480_fin,3480		;aed4   3480
	defb 08ch,020h,00eh,04eh,011h,03ah	;aed8   RESTORE 4430:
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,048h,050h,028h,011h,029h,03ah	;aede   FOR I=2 TO HP(0):
	defb 087h,020h,041h,028h,012h,029h,02ch,041h,028h,013h,029h,02ch,041h,028h,014h,029h,02ch,041h,028h,015h,029h,02ch,041h,028h	;aeec   READ A(1),A(2),A(3),A(4),A(5):
	defb 016h,029h,03ah	;af04
	defb 083h	;af07   NEXT
	defb 000h
l3480_fin:

; Lo va diciendo
l3490:	defw l3490_fin,3490		;af09   3490
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;af0d   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,04dh,041h,058h,048h,050h,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,012h	;af16   PRINT#1,"MAXHPか゛ "+MID$(STR$(A(1)),2,2)+"あか゛った!"
	defb 029h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;af2e
	defb 000h
l3490_fin:
;     El MAXHP ha
;     subido!
l3500:	defw l3500_fin,3500		;af3f   3500
	defb 048h,050h,028h,018h,029h,0efh,048h,050h,028h,018h,029h,0f1h,041h,028h,012h,029h,03ah	;af43   HP(7)=HP(7)+A(1):
	defb 08dh,020h,00eh,0a6h,009h	;af54   GOSUB 2470
	defb 000h
l3500_fin:
l3510:	defw l3510_fin,3510		;af5a   3510
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;af5e   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,04dh,041h,058h,04dh,050h,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,013h	;af67   PRINT#1,"MAXMPか゛ "+MID$(STR$(A(2)),2,2)+"あか゛った!"
	defb 029h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;af7f
	defb 000h
l3510_fin:
;     El MAXMP ha
;     subido!
l3520:	defw l3520_fin,3520		;af90   3520
	defb 048h,050h,028h,019h,029h,0efh,048h,050h,028h,019h,029h,0f1h,041h,028h,013h,029h,03ah	;af94   HP(8)=HP(8)+A(2):
	defb 08dh,020h,00eh,0a6h,009h	;afa5   GOSUB 2470
	defb 000h
l3520_fin:
l3530:	defw l3530_fin,3530		;afab   3530
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;afaf   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,0e1h,096h,0f7h,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,014h,029h,029h	;afb8   PRINT#1,"ちからか゛ "+MID$(STR$(A(3)),2,2)+"あか゛った!":
	defb 02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h,03ah	;afd0
	defb 08dh,020h,00eh,0a6h,009h	;afdf   GOSUB 2470
	defb 000h
l3530_fin:
;     La fuerza ha
;     subido!
l3540:	defw l3540_fin,3540		;afe5   3540
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;afe9   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,09dh,0eah,0deh,0f4h,09bh,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,015h	;aff2   PRINT#1,"すは゛やさか゛ "+MID$(STR$(A(4)),2,2)+"あか゛った!"
	defb 029h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;b00a
	defb 000h
l3540_fin:
;     La rapidez ha
;     subido!

; Y si toca hechizo nuevo. La experiencia se queda en 10.283
l3550:	defw l3550_fin,3550		;b01b   3550
	defb 08bh,020h,041h,028h,016h,029h,0efh,011h,020h,0dah	;b01f   IF A(5)=0 THEN
	defb 020h,00eh,0fch,00dh	;b029    3580
	defb 000h
l3550_fin:
l3560:	defw l3560_fin,3560		;b02e   3560
	defb 08dh,020h,00eh,0a6h,009h,03ah	;b032   GOSUB 2470:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;b038   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,031h,0e2h,020h,095h,0eeh,0deh,094h,0e0h,021h,022h	;b041   PRINT#1,"し゛ゅもんを 1つ おほ゛えた!"
	defb 000h
l3560_fin:
;     Ha aprendido un hechizo!
l3570:	defw l3570_fin,3570		;b058   3570
	defb 08bh,020h,048h,050h,028h,00fh,00ah,029h,0eeh,01ch,02bh,028h,020h,0dah	;b05c   IF HP(10)>10283 THEN
	defb 020h,048h,050h,028h,00fh,00ah,029h,0efh,01ch,02bh,028h	;b06a    HP(10)=10283
	defb 000h
l3570_fin:

; El ataque y la defensa suben con la fuerza y la rapidez
l3580:	defw l3580_fin,3580		;b076   3580
	defb 042h,0efh,048h,050h,028h,016h,029h,0f2h,048h,050h,028h,014h,029h,03ah	;b07a   B=HP(5)-HP(3):
	defb 048h,050h,028h,014h,029h,0efh,048h,050h,028h,014h,029h,0f1h,041h,028h,014h,029h	;b088   HP(3)=HP(3)+A(3)
	defb 000h
l3580_fin:
l3590:	defw l3590_fin,3590		;b099   3590
	defb 048h,050h,028h,016h,029h,0efh,048h,050h,028h,014h,029h,0f1h,042h,03ah	;b09d   HP(5)=HP(3)+B:
	defb 042h,0efh,048h,050h,028h,017h,029h,0f2h,048h,050h,028h,015h,029h	;b0ab   B=HP(6)-HP(4)
	defb 000h
l3590_fin:
l3600:	defw l3600_fin,3600		;b0b9   3600
	defb 048h,050h,028h,015h,029h,0efh,048h,050h,028h,015h,029h,0f1h,041h,028h,015h,029h,03ah	;b0bd   HP(4)=HP(4)+A(4):
	defb 048h,050h,028h,017h,029h,0efh,048h,050h,028h,015h,029h,0f1h,042h	;b0ce   HP(6)=HP(4)+B
	defb 000h
l3600_fin:

; Repinta los numeros
l3610:	defw l3610_fin,3610		;b0dc   3610
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00ah	;b0e0   FOR I=0 TO 10
	defb 000h
l3610_fin:
l3620:	defw l3620_fin,3620		;b0eb   3620
	defb 0c2h,028h,00fh,0d2h,02ch,049h,0f3h,01ah,0f1h,00fh,014h,029h,03ah	;b0ef   PSET(210,I*9+20):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,049h,029h,029h,02ch,013h,02ch,016h,029h	;b0fc   PRINT#1,MID$(STR$(HP(I)),2,5)
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;b112   3630
	defb 083h,03ah	;b116   NEXT:
	defb 089h,020h,00eh,070h,00dh	;b118   GOTO 3440
	defb 000h
l3630_fin:

; Un hechizo en la pelea: si esta sellado no sale; los de ataque los aguanta el monstruo segun su A(6)
l3640:	defw l3640_fin,3640		;b11e   3640   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c0h,0c0h,0b6h,0b2h,020h,0c9h,020h,0bch	;b122   '●●●●●●●●●●   タタカイ ノ シ゛ュモン
	defb 0deh,0adh,0d3h,0ddh	;b13a
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;b13f   3650
	defb 08bh,020h,045h,053h,0efh,012h,020h,0dah	;b143   IF ES=1 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b14b    PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,0ech,093h,09ch,0deh,09ah,0f2h,0f7h,0fah	;b155   PRINT#1,"しかし し゛ゅもんは ふうし゛こめられている!":
	defb 0e3h,092h,0f9h,021h,022h,03ah	;b16d
	defb 089h,020h,00eh,074h,00eh	;b173   GOTO 3700
	defb 000h
l3650_fin:
;     Pero sus hechizos estan sellados!
l3660:	defw l3660_fin,3660		;b179   3660
	defb 08bh,020h,051h,0efh,012h,020h,0f7h,020h,051h,0efh,017h,020h,0f7h,020h,051h,0efh,019h,020h,0dah	;b17d   IF Q=1 OR Q=6 OR Q=8 THEN
	defb 020h,00eh,06ah,00eh	;b190    3690
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;b195   3670
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;b199   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,028h,017h,029h,0f0h,041h,020h,0dah	;b1aa   IF A(6)<A THEN
	defb 020h,00eh,06ah,00eh	;b1b4    3690
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;b1b9   3680
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b1bd   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,097h,096h,0e5h,096h,08fh,0e0h,021h,022h	;b1c6   PRINT#1,"しかし し゛ゅもんは きかなかった!":
	defb 03ah	;b1de
	defb 089h,020h,00eh,074h,00eh	;b1df   GOTO 3700
	defb 000h
l3680_fin:
;     Pero el hechizo no ha hecho efecto!
l3690:	defw l3690_fin,3690		;b1e5   3690
	defb 095h,020h,051h,020h,08dh,020h,00eh,0bah,004h,02ch,00eh,01ch,00ch,02ch,00eh,026h,00ch,02ch,00eh,030h,00ch,02ch,00eh,060h	;b1e9   ON Q GOSUB 1210,3100,3110,3120,3680,1320,3130,3140
	defb 00eh,02ch,00eh,028h,005h,02ch,00eh,03ah,00ch,02ch,00eh,044h,00ch	;b201
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;b20f   3700
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;b213   FOR I=1 TO 200:
	defb 083h,03ah	;b21e   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;b220   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,07eh,00eh	;b236   GOTO 3710
	defb 000h
l3700_fin:

; Turno del monstruo: si duerme, despierta una vez de cada cinco
l3710:	defw l3710_fin,3710		;b23c   3710
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0c0h,0c0h,0b6h,0b2h	;b240   '●●●●●●●●●●   テキ タタカイ
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;b258   3720
	defb 08bh,020h,053h,057h,0efh,011h,020h,0dah	;b25c   IF SW=0 THEN
	defb 020h,00eh,0b0h,00eh	;b264    3760
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;b269   3730
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,029h,03ah	;b26d   A=INT(RND(1)*5+1):
	defb 08bh,020h,041h,0efh,014h,020h,0dah	;b27d   IF A=3 THEN
	defb 020h,00eh,09ch,00eh,020h	;b284    3740 
	defb 03ah,0a1h,020h,00eh,0a6h,00eh	;b289   ELSE 3750
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;b290   3740
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b294   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0f2h,086h,020h,09bh,0efh,09ch,0e0h,021h,022h,03ah	;b29d   PRINT#1,M$+"は めを さました!":
	defb 053h,057h,0efh,011h,03ah	;b2b1   SW=0:
	defb 089h,020h,00eh,01eh,00fh	;b2b6   GOTO 3870
	defb 000h
l3740_fin:
;     se ha despertado!
l3750:	defw l3750_fin,3750		;b2bc   3750
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b2c0   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;b2c9   PRINT#1,M$+"は ねむっている。":
	defb 089h,020h,00eh,01eh,00fh	;b2dc   GOTO 3870
	defb 000h
l3750_fin:
;     esta durmiendo.

; Si sabe un hechizo, lo usa una vez de cada tres
l3760:	defw l3760_fin,3760		;b2e2   3760
	defb 08bh,020h,041h,028h,018h,029h,0eeh,011h,020h,0dah	;b2e6   IF A(7)>0 THEN
	defb 020h,041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;b2f0    A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;b301   IF A=2 THEN
	defb 020h,00eh,0f0h,00fh	;b308    4080
	defb 000h
l3760_fin:

; Puede escaparse, segun su A(5)
l3770:	defw l3770_fin,3770		;b30d   3770
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;b311   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,028h,016h,029h,0f0h,041h,020h,0dah	;b322   IF A(5)<A THEN
	defb 020h,00eh,0e2h,00eh	;b32c    3810
	defb 000h
l3770_fin:
l3780:	defw l3780_fin,3780		;b331   3780
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b335   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0e6h,099h,0deh,0e0h,0deh,09ch,0e0h,021h,021h,022h	;b33e   PRINT#1,M$+"は にけ゛た゛した!!"
	defb 000h
l3780_fin:
;     se ha escapado!
l3790:	defw l3790_fin,3790		;b353   3790
	defb 05fh,053h,04fh,055h,054h,028h,00fh,015h,029h,03ah	;b357   _SOUT(21):
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h	;b361   LINE(57,55)-(104,106),0,BF
	defb 000h
l3790_fin:
l3800:	defw l3800_fin,3800		;b377   3800
	defb 08dh,020h,00eh,0f6h,009h,03ah	;b37b   GOSUB 2550:
	defb 05fh,053h,04fh,055h,054h,028h,015h,029h,03ah	;b381   _SOUT(4):
	defb 089h,020h,00eh,070h,00dh	;b38a   GOTO 3440
	defb 000h
l3800_fin:

; Ataca, y falla una vez de cada diez
l3810:	defw l3810_fin,3810		;b390   3810
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b394   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;b39d   PRINT#1,M$+"の こうけ゛き!"
	defb 000h
l3810_fin:
;     ataca!
l3820:	defw l3820_fin,3820		;b3af   3820
	defb 05fh,053h,04fh,055h,054h,028h,00fh,019h,029h	;b3b3   _SOUT(25)
	defb 000h
l3820_fin:
l3830:	defw l3830_fin,3830		;b3bd   3830
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;b3c1   FOR I=1 TO 100:
	defb 083h	;b3cc   NEXT
	defb 000h
l3830_fin:
l3840:	defw l3840_fin,3840		;b3ce   3840
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;b3d2   S=INT(RND(1)*10+1):
	defb 08bh,020h,053h,0efh,016h,020h,0dah	;b3e3   IF S=5 THEN
	defb 020h,00eh,00ah,00fh,020h	;b3ea    3850 
	defb 03ah,0a1h,020h,00eh,028h,00fh	;b3ef   ELSE 3880
	defb 000h
l3840_fin:
l3850:	defw l3850_fin,3850		;b3f6   3850
	defb 05fh,053h,04fh,055h,054h,028h,00fh,014h,029h	;b3fa   _SOUT(20)
	defb 000h
l3850_fin:
l3860:	defw l3860_fin,3860		;b404   3860
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b408   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0d0h,0bdh,021h,022h,03ah	;b411   PRINT#1,"ミス!":
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;b41b   PSET(22,185):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0c0h,0deh,0d2h,0b0h,0bch,0deh,086h,020h,093h,099h,0e5h,092h,021h	;b424   PRINT#1,NA$+"は タ゛メーシ゛を うけない!"
	defb 022h	;b43c
	defb 000h
l3860_fin:
;     Falla!
;     no recibe danio!
l3870:	defw l3870_fin,3870		;b43e   3870
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;b442   FOR I=1 TO 200:
	defb 083h,03ah	;b44d   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;b44f   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0fah,00ah	;b465   GOTO 2810
	defb 000h
l3870_fin:

; El danio del monstruo, con la misma cuenta que en el campo
l3880:	defw l3880_fin,3880		;b46b   3880
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,0f4h,00fh,00ah,03ah	;b46f   A=INT(RND(1)*5+10)/10:
	defb 044h,0efh,0ffh,085h,028h,028h,028h,041h,028h,013h,029h,0f1h,041h,028h,015h,029h,029h,0f4h,01dh,040h,060h,000h,000h,029h	;b483   D=INT(((A(2)+A(4))/.6)/A-(HP(6)+HP(4)*.8))
	defb 0f4h,041h,0f2h,028h,048h,050h,028h,017h,029h,0f1h,048h,050h,028h,015h,029h,0f3h,01dh,040h,080h,000h,000h,029h,029h	;b49b
	defb 000h
l3880_fin:

; El danio que hace: (ataque + rapidez) / 0,6, entre 1,0 a 1,4, menos la defensa y 0,8 veces la rapidez del heroe
l3890:	defw l3890_fin,3890		;b4b3   3890
	defb 08bh,020h,044h,0f0h,012h,020h,0dah	;b4b7   IF D<1 THEN
	defb 020h,044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,041h,028h,015h,029h,0f1h,013h,029h	;b4be    D=INT(RND(1)*A(4)+2)
	defb 000h
l3890_fin:

; Lo dice y la pantalla tiembla (SET ADJUST)
l3900:	defw l3900_fin,3900		;b4d2   3900
	defb 05fh,053h,04fh,055h,054h,028h,00fh,017h,029h	;b4d6   _SOUT(23)
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;b4e0   3910
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b4e4   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e6h,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,044h,029h,02ch,013h,02ch	;b4ed   PRINT#1,NA$+"に "+MID$(STR$(D),2,3)+"のタ゛メーシ゛!"
	defb 014h,029h,0f1h,022h,0e9h,0c0h,0deh,0d2h,0b0h,0bch,0deh,021h,022h	;b505
	defb 000h
l3910_fin:
;     (particula: a)
;     de danio!
l3920:	defw l3920_fin,3920		;b513   3920
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,015h,03ah	;b517   FOR J=0 TO 4:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;b521   SETADJUST(J,2):
	defb 083h	;b52e   NEXT
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;b530   3930
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h,03ah	;b534   FOR I=0 TO 2:
	defb 082h,020h,04ah,0efh,015h,020h,0d9h,020h,0f2h,015h,020h,0dch,0f2h,012h,03ah	;b53e   FOR J=4 TO -4 STEP-1:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;b54d   SETADJUST(J,2):
	defb 083h	;b55a   NEXT
	defb 000h
l3930_fin:

; La pantalla vuelve a su sitio
l3940:	defw l3940_fin,3940		;b55c   3940
	defb 082h,020h,04ah,0efh,0f2h,015h,020h,0d9h,020h,011h,03ah	;b560   FOR J=-4 TO 0:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;b56b   SETADJUST(J,2):
	defb 083h,020h,04ah,02ch,049h	;b578   NEXT J,I
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;b57e   3950
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;b582   LINE(11,161)-(249,199),0,BF
	defb 000h
l3950_fin:

; Quita los HP
l3960:	defw l3960_fin,3960		;b598   3960
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f2h,044h,03ah	;b59c   HP(1)=HP(1)-D:
	defb 08bh,020h,048h,050h,028h,012h,029h,0f0h,012h,020h,0dah	;b5aa   IF HP(1)<1 THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,011h	;b5b5    HP(1)=0
	defb 000h
l3960_fin:
l3970:	defw l3970_fin,3970		;b5be   3970
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;b5c2   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;b5cb   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;b5e3
	defb 000h
l3970_fin:
l3980:	defw l3980_fin,3980		;b5ea   3980
	defb 08bh,020h,048h,050h,028h,012h,029h,0efh,011h,020h,0dah	;b5ee   IF HP(1)=0 THEN
	defb 020h,00eh,096h,00fh,020h	;b5f9    3990 
	defb 03ah,0a1h,020h,00eh,0fah,00ah	;b5fe   ELSE 2810
	defb 000h
l3980_fin:

; Muerto: se pierde la mitad del dinero y se recuperan los HP, no los MP
l3990:	defw l3990_fin,3990		;b605   3990
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;b609   LINE(11,161)-(249,199),0,BF:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b61f   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,09ch,0e6h,0efh,09ch,0e0h,0a1h,022h	;b628   PRINT#1,NA$+"は しにました。"
	defb 000h
l3990_fin:
;     ha muerto.
l4000:	defw l4000_fin,4000		;b63b   4000
	defb 08dh,020h,00eh,0f6h,009h	;b63f   GOSUB 2550
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;b645   4010
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;b649   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;b661
	defb 020h,00eh,0b4h,00fh,020h	;b66a    4020 
	defb 03ah,0a1h,020h,00eh,0aah,00fh	;b66f   ELSE 4010
	defb 000h
l4010_fin:
l4020:	defw l4020_fin,4020		;b676   4020
	defb 0afh,028h,00fh,037h,02ch,00fh,037h,029h,0f2h,028h,00fh,06ch,02ch,00fh,07ah,029h,02ch,011h,02ch,042h,046h	;b67a   LINE(55,55)-(108,122),0,BF
	defb 000h
l4020_fin:
l4030:	defw l4030_fin,4030		;b690   4030
	defb 048h,050h,028h,01ah,029h,0efh,0ffh,085h,028h,048h,050h,028h,01ah,029h,0f4h,013h,029h,03ah	;b694   HP(9)=INT(HP(9)/2):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;b6a6   HP(1)=HP(7)
	defb 000h
l4030_fin:

; Repinta y lo lleva al ultimo pueblo donde se guardo
l4040:	defw l4040_fin,4040		;b6b2   4040
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;b6b6   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;b6bf   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;b6d7
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;b6de   4050
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;b6e2   PSET(210,101):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h	;b6eb   PRINT#1,USING"&   &";MID$(STR$(HP(9)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;b703
	defb 000h
l4050_fin:
l4060:	defw l4060_fin,4060		;b70a   4060
	defb 08bh,020h,047h,058h,0efh,00ch,05eh,0d8h,020h,0dah	;b70e   IF GX=&HD85E THEN
	defb 020h,042h,024h,0efh,022h,031h,022h,020h	;b718    B$="1" 
	defb 03ah,0a1h,020h,08bh,020h,047h,058h,0efh,00ch,064h,0d4h,020h,0dah	;b720   ELSE IF GX=&HD464 THEN
	defb 020h,042h,024h,0efh,022h,032h,022h,020h	;b72d    B$="2" 
	defb 03ah,0a1h,020h,042h,024h,0efh,022h,033h,022h	;b735   ELSE B$="3"
	defb 000h
l4060_fin:
l4070:	defw l4070_fin,4070		;b73f   4070
	defb 041h,024h,0efh,022h,04dh,041h,054h,049h,022h,0f1h,042h,024h,03ah	;b743   A$="MATI"+B$:
	defb 089h,020h,00eh,03eh,008h	;b750   GOTO 2110
	defb 000h
l4070_fin:

; El monstruo dice su hechizo (con un 8, uno cualquiera)
l4080:	defw l4080_fin,4080		;b756   4080
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0c0h,0c0h,0b6h,0b2h,020h	;b75a   '●●●●●●●●●●   テキ タタカイ シ゛ュモン
	defb 0bch,0deh,0adh,0d3h,0ddh	;b772
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;b778   4090
	defb 08bh,020h,041h,028h,018h,029h,0efh,019h,020h,0dah	;b77c   IF A(7)=8 THEN
	defb 020h,041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,018h,0f1h,012h,029h,020h	;b786    A=INT(RND(1)*7+1) 
	defb 03ah,0a1h,020h,041h,0efh,041h,028h,018h,029h	;b797   ELSE A=A(7)
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;b7a1   4100
	defb 08ch,020h,00eh,030h,011h,03ah	;b7a5   RESTORE 4400:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,041h,03ah	;b7ab   FOR I=1 TO A:
	defb 087h,020h,041h,024h,03ah	;b7b5   READ A$:
	defb 083h	;b7ba   NEXT
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;b7bc   4110
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b7c0   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,022h,0f1h,041h,024h,0f1h,022h,086h,020h,0e4h,0e5h,094h,0e0h,021h,022h	;b7c9   PRINT#1,M$+"は "+A$+"を となえた!"
	defb 000h
l4110_fin:
;     (particula: el sujeto)
;     es el hechizo que lanza!
l4120:	defw l4120_fin,4120		;b7e2   4120
	defb 08dh,020h,00eh,0feh,010h	;b7e6   GOSUB 4350
	defb 000h
l4120_fin:

; Sellado no sale; y si no, falla una vez de cada tres
l4130:	defw l4130_fin,4130		;b7ec   4130
	defb 08bh,020h,053h,045h,0efh,012h,020h,0dah	;b7f0   IF SE=1 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b7f8    PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,0ech,093h,09ch,0deh,09ah,0f2h,0f7h,0fah	;b802   PRINT#1,"しかし し゛ゅもんは ふうし゛こめられている!":
	defb 0e3h,092h,0f9h,021h,022h,03ah	;b81a
	defb 089h,020h,00eh,01eh,00fh	;b820   GOTO 3870
	defb 000h
l4130_fin:
;     Pero sus hechizos estan sellados!

; Falla una vez de cada tres
l4140:	defw l4140_fin,4140		;b826   4140
	defb 042h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;b82a   B=INT(RND(1)*3+1):
	defb 08bh,020h,042h,0efh,013h,020h,0dah	;b83a   IF B=2 THEN
	defb 020h,00eh,040h,010h	;b841    4160
	defb 000h
l4140_fin:
l4150:	defw l4150_fin,4150		;b846   4150
	defb 095h,020h,041h,020h,089h,020h,00eh,04ah,010h,02ch,00eh,054h,010h,02ch,00eh,05eh,010h,02ch,00eh,068h,010h,02ch,00eh,072h	;b84a   ON A GOTO 4170,4180,4190,4200,4210,4250,4260
	defb 010h,02ch,00eh,09ah,010h,02ch,00eh,0a4h,010h	;b862
	defb 000h
l4150_fin:

; Sellado no sale; y si no, falla una vez de cada tres
l4160:	defw l4160_fin,4160		;b86c   4160
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b870   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,097h,096h,0e5h,096h,08fh,0e0h,021h,022h	;b879   PRINT#1,"しかし し゛ゅもんは きかなかった!":
	defb 03ah	;b891
	defb 089h,020h,00eh,01eh,00fh	;b892   GOTO 3870
	defb 000h
l4160_fin:
;     Pero el hechizo no ha hecho efecto!

; Gerom: de 6 a 13 de danio
l4170:	defw l4170_fin,4170		;b898   4170
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,019h,0f1h,017h,029h,03ah	;b89c   D=INT(RND(1)*8+6):
	defb 089h,020h,00eh,03ch,00fh	;b8ac   GOTO 3900
	defb 000h
l4170_fin:

; Paramuria: el heroe se duerme
l4180:	defw l4180_fin,4180		;b8b2   4180
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b8b6   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,020h,09ch,0efh,08fh,0e0h,021h,022h,03ah	;b8bf   PRINT#1,NA$+"は ねむって しまった!":
	defb 057h,053h,0efh,012h,03ah	;b8d6   WS=1:
	defb 089h,020h,00eh,01eh,00fh	;b8db   GOTO 3870
	defb 000h
l4180_fin:
;     se ha quedado dormido!

; Sarusuto: el heroe no puede usar hechizos en esta pelea
l4190:	defw l4190_fin,4190		;b8e1   4190
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b8e5   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,0ech,093h,09ch,0deh,09ah,0f2h	;b8ee   PRINT#1,NA$+"の し゛ゅもんを ふうし゛こめた!":
	defb 0e0h,021h,022h,03ah	;b906
	defb 045h,053h,0efh,012h,03ah	;b90a   ES=1:
	defb 089h,020h,00eh,01eh,00fh	;b90f   GOTO 3870
	defb 000h
l4190_fin:
;     se ha quedado sin hechizos!

; Geroriam: de 31 a 55 de danio
l4200:	defw l4200_fin,4200		;b915   4200
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,019h,0f1h,00fh,01fh,029h,03ah	;b919   D=INT(RND(1)*25+31):
	defb 089h,020h,00eh,03ch,00fh	;b92b   GOTO 3900
	defb 000h
l4200_fin:

; Takiomiria: su ataque por 1,5, solo una vez
l4210:	defw l4210_fin,4210		;b931   4210
	defb 08bh,020h,054h,04bh,0efh,012h,020h,0dah	;b935   IF TK=1 THEN
	defb 020h,00eh,040h,010h	;b93d    4160
	defb 000h
l4210_fin:

; "Le ha subido el ataque"
l4220:	defw l4220_fin,4220		;b942   4220
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b946   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0f8h,08eh,098h,096h,0deh,022h	;b94f   PRINT#1,M$+"の こうけ゛きりょくか゛"
	defb 000h
l4220_fin:
;     Su fuerza de ataque
l4230:	defw l4230_fin,4230		;b965   4230
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;b969   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;b972   PRINT#1,"あか゛った!"
	defb 000h
l4230_fin:
;     subido!

; Takiomiria: su ataque por 1,5, solo una vez
l4240:	defw l4240_fin,4240		;b97f   4240
	defb 041h,028h,013h,029h,0efh,041h,028h,013h,029h,0f3h,01dh,041h,015h,000h,000h,03ah	;b983   A(2)=A(2)*1.5:
	defb 054h,04bh,0efh,012h,03ah	;b993   TK=1:
	defb 089h,020h,00eh,01eh,00fh	;b998   GOTO 3870
	defb 000h
l4240_fin:

; Fire: de 1 a 80 de danio
l4250:	defw l4250_fin,4250		;b99e   4250
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;b9a2   D=INT(RND(1)*80+1):
	defb 089h,020h,00eh,03ch,00fh	;b9b3   GOTO 3900
	defb 000h
l4250_fin:

; Drain: quita de 1 a 50 monedas
l4260:	defw l4260_fin,4260		;b9b9   4260
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,032h,0f1h,012h,029h	;b9bd   A=INT(RND(1)*50+1)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;b9ce   4270
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b9d2   PSET(22,175):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,047h,04ch,096h,0deh,020h	;b9db   PRINT#1,MID$(STR$(A),2,2)+"GLか゛ くた゛けちった!"
	defb 098h,0e0h,0deh,099h,0e1h,08fh,0e0h,021h,022h	;b9f3
	defb 000h
l4270_fin:
;     GL desaparecen.
l4280:	defw l4280_fin,4280		;b9fd   4280
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f2h,041h,03ah	;ba01   HP(9)=HP(9)-A:
	defb 08bh,020h,048h,050h,028h,01ah,029h,0f0h,011h,020h,0dah	;ba0f   IF HP(9)<0 THEN
	defb 020h,048h,050h,028h,01ah,029h,0efh,011h	;ba1a    HP(9)=0
	defb 000h
l4280_fin:
l4290:	defw l4290_fin,4290		;ba23   4290
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;ba27   PSET(210,101):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h	;ba30   PRINT#1,USING"&   &";MID$(STR$(HP(9)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;ba48
	defb 089h,020h,00eh,01eh,00fh	;ba4f   GOTO 3870
	defb 000h
l4290_fin:

; Al mapa
l4300:	defw l4300_fin,4300		;ba55   4300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0d8h,0c0h,0b0h,0ddh,020h,0d2h,0b2h,0ddh	;ba59   '●●●●●●●●●●   リターン メイン
	defb 000h
l4300_fin:
l4310:	defw l4310_fin,4310		;ba72   4310
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;ba76   FOR I=1 TO 50:
	defb 083h	;ba81   NEXT
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;ba83   4320
	defb 089h,020h,00eh,078h,000h	;ba87   GOTO 120
	defb 000h
l4320_fin:

; Un respiro entre movimientos del cursor
l4330:	defw l4330_fin,4330		;ba8d   4330   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,04fh,055h,04eh,044h	;ba91   '●●●●●●●●●   SOUND
	defb 000h
l4330_fin:
l4340:	defw l4340_fin,4340		;baa6   4340
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;baaa   FOR I=1 TO 15:
	defb 083h,03ah	;bab5   NEXT:
	defb 08eh	;bab7   RETURN
	defb 000h
l4340_fin:

; El destello de los hechizos: el fondo entre blanco y rojo
l4350:	defw l4350_fin,4350		;bab9   4350
	defb 05fh,053h,04fh,055h,054h,028h,00fh,011h,029h	;babd   _SOUT(17)
	defb 000h
l4350_fin:
l4360:	defw l4360_fin,4360		;bac7   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,014h	;bacb   FOR I=1 TO 20
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;bad6   4370
	defb 0bdh,0efh,028h,011h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;bada   COLOR=(0,7,7,7):
	defb 0bdh,0efh,028h,011h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;bae6   COLOR=(0,7,0,0):
	defb 083h,020h,049h,03ah	;baf2   NEXT I:
	defb 0bdh,0efh,028h,011h,02ch,011h,02ch,011h,02ch,011h,029h	;baf6   COLOR=(0,0,0,0)
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;bb02   4380
	defb 08eh	;bb06   RETURN
	defb 000h
l4380_fin:

; Los datos
l4390:	defw l4390_fin,4390		;bb08   4390   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,044h,041h,054h,041h,020h,050h,04fh,04fh,04ch	;bb0c   '●●●●●●●●●   DATA POOL
	defb 000h
l4390_fin:

; Los hechizos de los monstruos
l4400:	defw l4400_fin,4400		;bb25   4400
	defb 084h,020h,0b9h,0deh,0dbh,0d1h,02ch,0cah,0dfh,0d7h,0d1h,0d8h,0b1h,02ch,0bbh,0d9h,0bdh,0c4h,02ch,0b9h,0deh,0dbh,0d8h,0b1h	;bb29   DATA ケ゛ロム,ハ゜ラムリア,サルスト,ケ゛ロリアム,タキオミリア,ファイヤー,ト゛レイン
	defb 0d1h,02ch,0c0h,0b7h,0b5h,0d0h,0d8h,0b1h,02ch,0cch,0a7h,0b2h,0d4h,0b0h,02ch,0c4h,0deh,0dah,0b2h,0ddh	;bb41
	defb 000h
l4400_fin:
;     Gerom
;     Paramuria
;     Sarusuto
;     Geroriam
;     Takiomiria
;     Fire
;     Drain

; Bacterium, ghost, small dragon, cave shark y zombie
l4410:	defw l4410_fin,4410		;bb56   4410
	defb 084h,020h,030h,02ch,030h,02ch,031h,02ch,0cah,0deh,0b8h,0c3h,0d8h,0b3h,0d1h,02ch,039h,030h,02ch,035h,034h,02ch,033h,036h	;bb5a   DATA 0,0,1,ハ゛クテリウム,90,54,36,25,1,85,0,62,31, 0,26,1,コ゛ースト,80,50,37,29,0,100,5,0,46, 48,0,0,スモールト゛ラコ゛ン,93,50,34,25,5,10,6,77,28, 96,0,0,ケーフ゛シャーク,114,35,35,27,1,48,5,12,35
	defb 02ch,032h,035h,02ch,031h,02ch,038h,035h,02ch,030h,02ch,036h,032h,02ch,033h,031h,02ch,020h,030h,02ch,032h,036h,02ch,031h	;bb72
	defb 02ch,0bah,0deh,0b0h,0bdh,0c4h,02ch,038h,030h,02ch,035h,030h,02ch,033h,037h,02ch,032h,039h,02ch,030h,02ch,031h,030h,030h	;bb8a
	defb 02ch,035h,02ch,030h,02ch,034h,036h,02ch,020h,034h,038h,02ch,030h,02ch,030h,02ch,0bdh,0d3h,0b0h,0d9h,0c4h,0deh,0d7h,0bah	;bba2
	defb 0deh,0ddh,02ch,039h,033h,02ch,035h,030h,02ch,033h,034h,02ch,032h,035h,02ch,035h,02ch,031h,030h,02ch,036h,02ch,037h,037h	;bbba
	defb 02ch,032h,038h,02ch,020h,039h,036h,02ch,030h,02ch,030h,02ch,0b9h,0b0h,0cch,0deh,0bch,0ach,0b0h,0b8h,02ch,031h,031h,034h	;bbd2
	defb 02ch,033h,035h,02ch,033h,035h,02ch,032h,037h,02ch,031h,02ch,034h,038h,02ch,035h,02ch,031h,032h,02ch,033h,035h	;bbea
	defb 000h
l4410_fin:
;     Bacterium
;     Fantasma
;     Dragon pequenio
;     Tiburon de las cuevas
l4420:	defw l4420_fin,4420		;bc01   4420
	defb 084h,020h,031h,034h,034h,02ch,030h,02ch,030h,02ch,0bfh,0deh,0ddh,0cbh,0deh,02ch,031h,032h,032h,02ch,035h,035h,02ch,033h	;bc05   DATA 144,0,0,ソ゛ンヒ゛,122,55,37,29,0,0,2,0,40
	defb 037h,02ch,032h,039h,02ch,030h,02ch,030h,02ch,032h,02ch,030h,02ch,034h,030h	;bc1d
	defb 000h
l4420_fin:
;     Zombi

; Lo que sube en cada nivel, del 2 al 30: HP, MP, fuerza, rapidez y si se aprende hechizo
l4430:	defw l4430_fin,4430		;bc2d   4430
	defb 084h,020h,034h,02ch,034h,02ch,032h,02ch,032h,02ch,031h,02ch,020h,035h,02ch,035h,02ch,032h,02ch,031h,02ch,030h,02ch,020h	;bc31   DATA 4,4,2,2,1, 5,5,2,1,0, 4,6,1,2,1, 7,6,3,2,0, 12,4,4,1,1, 6,10,2,2,0, 8,4,3,3,0, 9,2,5,5,1, 3,4,7,1,0, 1,6,3,2,0, 5,4,4,4,0, 13,3,3,6,0, 7,1,2,3,1
	defb 034h,02ch,036h,02ch,031h,02ch,032h,02ch,031h,02ch,020h,037h,02ch,036h,02ch,033h,02ch,032h,02ch,030h,02ch,020h,031h,032h	;bc49
	defb 02ch,034h,02ch,034h,02ch,031h,02ch,031h,02ch,020h,036h,02ch,031h,030h,02ch,032h,02ch,032h,02ch,030h,02ch,020h,038h,02ch	;bc61
	defb 034h,02ch,033h,02ch,033h,02ch,030h,02ch,020h,039h,02ch,032h,02ch,035h,02ch,035h,02ch,031h,02ch,020h,033h,02ch,034h,02ch	;bc79
	defb 037h,02ch,031h,02ch,030h,02ch,020h,031h,02ch,036h,02ch,033h,02ch,032h,02ch,030h,02ch,020h,035h,02ch,034h,02ch,034h,02ch	;bc91
	defb 034h,02ch,030h,02ch,020h,031h,033h,02ch,033h,02ch,033h,02ch,036h,02ch,030h,02ch,020h,037h,02ch,031h,02ch,032h,02ch,033h	;bca9
	defb 02ch,031h	;bcc1
	defb 000h
l4430_fin:
l4440:	defw l4440_fin,4440		;bcc4   4440
	defb 084h,020h,035h,02ch,035h,02ch,034h,02ch,037h,02ch,030h,02ch,020h,039h,02ch,037h,02ch,031h,02ch,031h,02ch,030h,02ch,020h	;bcc8   DATA 5,5,4,7,0, 9,7,1,1,0, 10,9,5,2,1, 20,5,7,1,0, 30,5,8,1,0, 1,13,2,4,0, 6,5,4,2,1, 10,1,1,3,0, 10,6,1,1,0, 20,9,1,3,0, 19,9,1,3,1, 3,5,1,1,0
	defb 031h,030h,02ch,039h,02ch,035h,02ch,032h,02ch,031h,02ch,020h,032h,030h,02ch,035h,02ch,037h,02ch,031h,02ch,030h,02ch,020h	;bce0
	defb 033h,030h,02ch,035h,02ch,038h,02ch,031h,02ch,030h,02ch,020h,031h,02ch,031h,033h,02ch,032h,02ch,034h,02ch,030h,02ch,020h	;bcf8
	defb 036h,02ch,035h,02ch,034h,02ch,032h,02ch,031h,02ch,020h,031h,030h,02ch,031h,02ch,031h,02ch,033h,02ch,030h,02ch,020h,031h	;bd10
	defb 030h,02ch,036h,02ch,031h,02ch,031h,02ch,030h,02ch,020h,032h,030h,02ch,039h,02ch,031h,02ch,033h,02ch,030h,02ch,020h,031h	;bd28
	defb 039h,02ch,039h,02ch,031h,02ch,033h,02ch,031h,02ch,020h,033h,02ch,035h,02ch,031h,02ch,031h,02ch,030h	;bd40
	defb 000h
l4440_fin:
l4450:	defw l4450_fin,4450		;bd55   4450
	defb 084h,020h,033h,02ch,036h,02ch,031h,02ch,031h,02ch,030h,02ch,020h,033h,02ch,037h,02ch,031h,02ch,031h,02ch,030h,02ch,020h	;bd59   DATA 3,6,1,1,0, 3,7,1,1,0, 3,8,1,1,0, 3,9,1,1,0
	defb 033h,02ch,038h,02ch,031h,02ch,031h,02ch,030h,02ch,020h,033h,02ch,039h,02ch,031h,02ch,031h,02ch,030h	;bd71
	defb 000h
l4450_fin:

; No hay mas lineas
	defw 00000h		;bd86

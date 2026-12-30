; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - LAND.BAS: el campo, 438 lineas
; Es el fichero LAND.BAS. El mismo programa, solo en texto: src/land.bas. Generado por tools/programa.py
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
;   M     la fila del mapa
;   M$    el nombre del monstruo
;   MP    la casilla del mapa que se pinta
;   N     la columna del mapa
;   NA$   el nombre del jugador
;   Q     la opcion elegida; en una pelea, que monstruo del renglon
;   S     el cursor o el mando; al azar, si se falla
;   SE    1 si al monstruo le han sellado los hechizos
;   ST    el ataque del heroe en esta pelea
;   SW    1 si el monstruo duerme
;   TK    1 si el monstruo ya se ha reforzado
;   UY    1 si dura el perfume
;   V     dibujo pequenio (1) o grande (0); en los pueblos no lo lee nadie
;   W     cuantos hay en la lista; en el titulo, la opcion
;   WS    1 si el heroe duerme
;   X     donde se escribe o se pinta: columna
;   XY    la casilla del heroe: su direccion en el mapa, desde D000
;   Y     donde se escribe o se pinta: fila
;   YU    los pasos que le quedan al perfume

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; El campo: andar por el mapa y pelear
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,0c1h,0bch,0deh,0aeh,0b3h	;8005   '●●●●     チシ゛ョウ
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8017   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h	;801b   '●●●●
	defb 000h
l20_fin:
l30:	defw l30_fin,30		;8023   30
	defb 03ah,08fh,0e6h,085h,085h,085h,085h	;8027   '●●●●
	defb 000h
l30_fin:
l40:	defw l40_fin,40		;802f   40
	defb 0cdh,0b7h,0efh,013h,03ah	;8033   MAXFILES=2:
	defb 0b0h,022h,047h,052h,050h,03ah,022h,041h,053h,023h,012h,03ah	;8038   OPEN"GRP:"AS#1:
	defb 086h,020h,048h,050h,028h,00fh,00dh,029h,03ah	;8044   DIM HP(13):
	defb 0bdh,020h,00fh,00fh	;804d   COLOR 15
	defb 000h
l40_fin:

; Recoge la partida del disco en memoria
l50:	defw l50_fin,50		;8052   50
	defb 0b0h,022h,04dh,045h,04dh,03ah,052h,050h,047h,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;8056   OPEN"MEM:RPG.DAT" FOR INPUT AS#2
	defb 000h
l50_fin:
l60:	defw l60_fin,60		;806e   60
	defb 085h,023h,013h,02ch,04eh,041h,024h	;8072   INPUT#2,NA$
	defb 000h
l60_fin:
l70:	defw l70_fin,70		;807a   70
	defb 085h,023h,013h,02ch,048h,050h,028h,011h,029h,02ch,048h,050h,028h,012h,029h,02ch,048h,050h,028h,013h,029h,02ch,048h,050h	;807e   INPUT#2,HP(0),HP(1),HP(2),HP(3),HP(4),HP(5),HP(6),HP(7),HP(8),HP(9),HP(10),HP(11),HP(12),HP(13)
	defb 028h,014h,029h,02ch,048h,050h,028h,015h,029h,02ch,048h,050h,028h,016h,029h,02ch,048h,050h,028h,017h,029h,02ch,048h,050h	;8096
	defb 028h,018h,029h,02ch,048h,050h,028h,019h,029h,02ch,048h,050h,028h,01ah,029h,02ch,048h,050h,028h,00fh,00ah,029h,02ch,048h	;80ae
	defb 050h,028h,00fh,00bh,029h,02ch,048h,050h,028h,00fh,00ch,029h,02ch,048h,050h,028h,00fh,00dh,029h	;80c6
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;80da   80
	defb 085h,023h,013h,02ch,049h,056h,028h,011h,029h,02ch,049h,056h,028h,012h,029h,02ch,049h,056h,028h,013h,029h,02ch,049h,056h	;80de   INPUT#2,IV(0),IV(1),IV(2),IV(3),IV(4),IV(5),IV(6),IV(7),IV(8),IV(9)
	defb 028h,014h,029h,02ch,049h,056h,028h,015h,029h,02ch,049h,056h,028h,016h,029h,02ch,049h,056h,028h,017h,029h,02ch,049h,056h	;80f6
	defb 028h,018h,029h,02ch,049h,056h,028h,019h,029h,02ch,049h,056h,028h,01ah,029h	;810e
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;811e   90
	defb 085h,023h,013h,02ch,058h,059h,02ch,047h,058h	;8122   INPUT#2,XY,GX
	defb 000h
l90_fin:

; Azar nuevo cada vez, ventana vacia y el color 9 a verde oscuro
l100:	defw l100_fin,100		;812c   100
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;8130   A=RND(-TIME)
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;8139   110
	defb 0afh,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,02ch,042h,046h,03ah	;813d   LINE(26,26)-(137,137),0,BF:
	defb 0bdh,0efh,028h,01ah,02ch,018h,02ch,013h,02ch,011h,029h	;8153   COLOR=(9,7,2,0)
	defb 000h
l110_fin:

; Si no se viene de un pueblo ni de una cueva, el campo ya estaba cargado
l120:	defw l120_fin,120		;815f   120
	defb 0b4h,023h,013h,03ah	;8163   CLOSE#2:
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0efh,011h,020h,0dah	;8167   IF PEEK(&HDA00)=0 THEN
	defb 020h,00eh,096h,000h	;8174    150
	defb 000h
l120_fin:
l130:	defw l130_fin,130		;8179   130
	defb 042h,054h,0efh,011h	;817d   BT=0
	defb 000h
l130_fin:

; N y M son la columna y la fila del mapa: solo sirven para saber en que zona se esta
l140:	defw l140_fin,140		;8182   140
	defb 04eh,0efh,0ffh,097h,028h,00ch,001h,0dah,029h,03ah	;8186   N=PEEK(&HDA01):
	defb 04dh,0efh,0ffh,097h,028h,00ch,002h,0dah,029h,03ah	;8190   M=PEEK(&HDA02):
	defb 089h,020h,00eh,0a0h,000h	;819a   GOTO 160
	defb 000h
l140_fin:

; Al volver de una pelea, la ventana estaba guardada en la pagina 1
l150:	defw l150_fin,150		;81a0   150
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,01ah,02ch,00fh	;81a4   COPY(0,0)-(111,111),1 TO (26,26),0:
	defb 01ah,029h,02ch,011h,03ah	;81bc
	defb 042h,054h,0efh,011h,03ah	;81c1   BT=0:
	defb 089h,020h,00eh,004h,001h	;81c6   GOTO 260
	defb 000h
l150_fin:

; Los monstruos a la pagina 3 y los marcos de los menus a la 1
l160:	defw l160_fin,160		;81cc   160
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;81d0   SETPAGE,3:
	defb 0cfh,022h,04dh,04fh,04eh,053h,054h,045h,052h,031h,02eh,044h,041h,054h,022h,02ch,053h,03ah	;81d8   BLOAD"MONSTER1.DAT",S:
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;81ea   SETPAGE,0
	defb 000h
l160_fin:
l170:	defw l170_fin,170		;81f2   170
	defb 0d6h,022h,043h,04fh,04dh,02eh,044h,041h,054h,022h,020h,0d9h,020h,028h,00fh,080h,02ch,011h,029h,02ch,012h	;81f6   COPY"COM.DAT" TO (128,0),1
	defb 000h
l170_fin:

; Pinta las 7 x 7 casillas de alrededor, en la pagina 2
l180:	defw l180_fin,180		;820c   180
	defb 058h,0efh,00fh,01ah,03ah	;8210   X=26:
	defb 059h,0efh,00fh,030h,03ah	;8215   Y=48:
	defb 055h,059h,0efh,011h	;821a   UY=0
	defb 000h
l180_fin:
l190:	defw l190_fin,190		;821f   190
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,099h	;8223   MP=XY-153
	defb 000h
l190_fin:
l200:	defw l200_fin,200		;822c   200
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,018h,03ah	;8230   FOR J=1 TO 7:
	defb 082h,020h,049h,0efh,04dh,050h,020h,0d9h,020h,04dh,050h,0f1h,017h	;823a   FOR I=MP TO MP+6
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;8248   210
	defb 041h,0efh,0ffh,097h,028h,049h,029h,03ah	;824c   A=PEEK(I):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch	;8254   COPY (A*16,0)-(A*16+15,15),2 TO (X,Y),2
	defb 013h,020h,0d9h,020h,028h,058h,02ch,059h,029h,02ch,013h	;826c
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;8278   220
	defb 058h,0efh,058h,0f1h,00fh,010h,03ah	;827c   X=X+16:
	defb 083h,03ah	;8283   NEXT:
	defb 04dh,050h,0efh,04dh,050h,0f1h,00fh,032h,03ah	;8285   MP=MP+50:
	defb 058h,0efh,00fh,01ah,03ah	;828e   X=26:
	defb 059h,0efh,059h,0f1h,00fh,010h,03ah	;8293   Y=Y+16:
	defb 083h	;829a   NEXT
	defb 000h
l220_fin:

; Prepara el marco de la bolsa y ensenia la ventana
l230:	defw l230_fin,230		;829c   230
	defb 08dh,020h,00eh,070h,008h	;82a0   GOSUB 2160
	defb 000h
l230_fin:
l240:	defw l240_fin,240		;82a6   240
	defb 0d6h,028h,00fh,01ah,02ch,00fh,030h,029h,0f2h,028h,00fh,089h,02ch,00fh,09fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,01ah	;82aa   COPY(26,48)-(137,159),2 TO (26,26),0:
	defb 02ch,00fh,01ah,029h,02ch,011h,03ah	;82c2
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;82c9   A=RND(-TIME)
	defb 000h
l240_fin:

; Si se acaba de llegar, la musica 3
l250:	defw l250_fin,250		;82d2   250
	defb 08bh,020h,0ffh,097h,028h,00ch,000h,0dah,029h,0f0h,0eeh,011h,020h,0dah	;82d6   IF PEEK(&HDA00)<>0 THEN
	defb 020h,05fh,053h,04fh,055h,054h,028h,014h,029h,03ah	;82e4    _SOUT(3):
	defb 098h,020h,00ch,000h,0dah,02ch,011h	;82ee   POKE &HDA00,0
	defb 000h
l250_fin:

; El heroe: dos sprites, y otro con la espada si se lleva alguna
l260:	defw l260_fin,260		;82f6   260
	defb 0b3h,0c7h,020h,014h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;82fa   PUTSPRITE 3,(74,72):
	defb 0b3h,0c7h,020h,015h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;8307   PUTSPRITE 4,(74,72)
	defb 000h
l260_fin:
l270:	defw l270_fin,270		;8314   270
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0eeh,011h,020h,0dah	;8318   IF HP(11)>0 THEN
	defb 020h,0b3h,0c7h,020h,013h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;8324    PUTSPRITE 2,(74,72):
	defb 089h,020h,00eh,07ch,001h,020h	;8332   GOTO 380 
	defb 03ah,0a1h,020h,00eh,07ch,001h	;8338   ELSE 380
	defb 000h
l270_fin:

; Con un numero de casilla de 7 en adelante se esta en una entrada
l280:	defw l280_fin,280		;833f   280   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,043h,052h,04fh,04fh,04ch	;8343   '●●●●●●●●●●●   SCROOL
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;835b   290
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0f0h,018h,020h,0dah	;835f   IF PEEK(XY)<7 THEN
	defb 020h,00eh,07ch,001h	;836b    380
	defb 000h
l290_fin:

; Que hay en cada entrada: los tres pueblos, las cuevas y el castillo
l300:	defw l300_fin,300		;8370   300
	defb 08bh,020h,058h,059h,0efh,00ch,05eh,0d8h,020h,0dah	;8374   IF XY=&HD85E THEN
	defb 020h,041h,024h,0efh,022h,04dh,041h,054h,049h,031h,022h,03ah	;837e    A$="MATI1":
	defb 089h,020h,00eh,03ah,007h	;838a   GOTO 1850
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;8390   310
	defb 08bh,020h,058h,059h,0efh,00ch,064h,0d4h,020h,0dah	;8394   IF XY=&HD464 THEN
	defb 020h,041h,024h,0efh,022h,04dh,041h,054h,049h,032h,022h,03ah	;839e    A$="MATI2":
	defb 089h,020h,00eh,03ah,007h	;83aa   GOTO 1850
	defb 000h
l310_fin:
l320:	defw l320_fin,320		;83b0   320
	defb 08bh,020h,058h,059h,0efh,00ch,029h,0d3h,020h,0dah	;83b4   IF XY=&HD329 THEN
	defb 020h,041h,024h,0efh,022h,04dh,041h,054h,049h,033h,022h,03ah	;83be    A$="MATI3":
	defb 089h,020h,00eh,03ah,007h	;83ca   GOTO 1850
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;83d0   330
	defb 08bh,020h,058h,059h,0efh,00ch,0d5h,0d1h,020h,0dah	;83d4   IF XY=&HD1D5 THEN
	defb 020h,041h,024h,0efh,022h,043h,041h,056h,045h,033h,022h,03ah	;83de    A$="CAVE3":
	defb 089h,020h,00eh,03ah,007h	;83ea   GOTO 1850
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;83f0   340
	defb 08bh,020h,058h,059h,0efh,00ch,008h,0d8h,020h,0dah	;83f4   IF XY=&HD808 THEN
	defb 020h,041h,024h,0efh,022h,043h,041h,056h,045h,031h,022h,03ah	;83fe    A$="CAVE1":
	defb 089h,020h,00eh,03ah,007h	;840a   GOTO 1850
	defb 000h
l340_fin:
l350:	defw l350_fin,350		;8410   350
	defb 08bh,020h,058h,059h,0efh,00ch,086h,0d1h,020h,0dah	;8414   IF XY=&HD186 THEN
	defb 020h,041h,024h,0efh,022h,043h,041h,056h,045h,032h,022h,03ah	;841e    A$="CAVE2":
	defb 089h,020h,00eh,03ah,007h	;842a   GOTO 1850
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;8430   360
	defb 08bh,020h,058h,059h,0efh,00ch,0ddh,0d1h,020h,0dah	;8434   IF XY=&HD1DD THEN
	defb 020h,041h,024h,0efh,022h,043h,041h,056h,045h,033h,022h,03ah	;843e    A$="CAVE3":
	defb 089h,020h,00eh,03ah,007h	;844a   GOTO 1850
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;8450   370
	defb 08bh,020h,058h,059h,0efh,00ch,069h,0d1h,020h,0dah	;8454   IF XY=&HD169 THEN
	defb 020h,041h,024h,0efh,022h,043h,041h,053h,054h,04ch,045h,022h,03ah	;845e    A$="CASTLE":
	defb 089h,020h,00eh,03ah,007h	;846b   GOTO 1850
	defb 000h
l370_fin:

; Espera un movimiento, o el boton para el menu
l380:	defw l380_fin,380		;8471   380
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;8475   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;8485   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;848c    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06ch,002h,020h	;849e    620 
	defb 03ah,0a1h,020h,00eh,07ch,001h	;84a3   ELSE 380
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;84aa   390
	defb 095h,020h,053h,020h,089h,020h,00eh,090h,001h,02ch,00eh,07ch,001h,02ch,00eh,0b8h,001h,02ch,00eh,07ch,001h,02ch,00eh,0e0h	;84ae   ON S GOTO 400,380,440,380,480,380,520,380
	defb 001h,02ch,00eh,07ch,001h,02ch,00eh,008h,002h,02ch,00eh,07ch,001h	;84c6
	defb 000h
l390_fin:

; Arriba: mira la casilla, corre la ventana un renglon en la pagina 2, pinta la fila nueva y la ensenia
l400:	defw l400_fin,400		;84d4   400
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,055h,050h	;84d8   '♦♦♦♦♦♦♦♦♦♦♦   UP
	defb 000h
l400_fin:
l410:	defw l410_fin,410		;84ec   410
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,00fh,032h,029h,03ah	;84f0   A=PEEK(XY-50):
	defb 08dh,020h,00eh,03ah,002h,03ah	;84fc   GOSUB 570:
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,079h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;8502   COPY (26,26)-(137,121),0 TO (26,72),2
	defb 01ah,02ch,00fh,048h,029h,02ch,013h	;851a
	defb 000h
l410_fin:
l420:	defw l420_fin,420		;8522   420
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;8526   MP=XY-203:
	defb 058h,0efh,00fh,01ah,03ah	;852f   X=26:
	defb 082h,020h,049h,0efh,04dh,050h,020h,0d9h,020h,04dh,050h,0f1h,017h,03ah	;8534   FOR I=MP TO MP+6:
	defb 041h,0efh,0ffh,097h,028h,049h,029h,03ah	;8542   A=PEEK(I):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch	;854a   COPY (A*16,0)-(A*16+15,15),2 TO (X,56),2:
	defb 013h,020h,0d9h,020h,028h,058h,02ch,00fh,038h,029h,02ch,013h,03ah	;8562
	defb 058h,0efh,058h,0f1h,00fh,010h,03ah	;856f   X=X+16:
	defb 083h,03ah	;8576   NEXT:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h,03ah	;8578   XY=XY-50:
	defb 04dh,0efh,04dh,0f2h,012h	;8581   M=M-1
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;8587   430
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;858b   COPY (26,56)-(137,167),2 TO (26,26),0:
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h,03ah	;85a3
	defb 089h,020h,00eh,044h,002h	;85ab   GOTO 580
	defb 000h
l430_fin:

; Derecha: lo mismo con la columna
l440:	defw l440_fin,440		;85b1   440
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,052h,049h,047h,048h,054h	;85b5   '♦♦♦♦♦♦♦♦♦♦♦   RIGHT
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;85cc   450
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,012h,029h,03ah	;85d0   A=PEEK(XY+1):
	defb 08dh,020h,00eh,03ah,002h,03ah	;85db   GOSUB 570:
	defb 0d6h,020h,028h,00fh,02ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;85e1   COPY (42,26)-(137,137),0 TO (26,56),2
	defb 01ah,02ch,00fh,038h,029h,02ch,013h	;85f9
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;8601   460
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,092h,03ah	;8605   MP=XY-146:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,017h,03ah	;860e   FOR I=0 TO 6:
	defb 041h,0efh,0ffh,097h,028h,04dh,050h,029h,03ah	;8618   A=PEEK(MP):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch	;8621   COPY (A*16,0)-(A*16+15,15),2 TO (122,I*16+56),2:
	defb 013h,020h,0d9h,020h,028h,00fh,07ah,02ch,049h,0f3h,00fh,010h,0f1h,00fh,038h,029h,02ch,013h,03ah	;8639
	defb 04dh,050h,0efh,04dh,050h,0f1h,00fh,032h,03ah	;864c   MP=MP+50:
	defb 083h,03ah	;8655   NEXT:
	defb 058h,059h,0efh,058h,059h,0f1h,012h,03ah	;8657   XY=XY+1:
	defb 04eh,0efh,04eh,0f1h,012h	;865f   N=N+1
	defb 000h
l460_fin:
l470:	defw l470_fin,470		;8665   470
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;8669   COPY (26,56)-(137,167),2 TO (26,26),0:
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h,03ah	;8681
	defb 089h,020h,00eh,044h,002h	;8689   GOTO 580
	defb 000h
l470_fin:

; Abajo
l480:	defw l480_fin,480		;868f   480
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,044h,04fh,057h,04eh	;8693   '♦♦♦♦♦♦♦♦♦♦♦   DOWN
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;86a9   490
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,00fh,032h,029h,03ah	;86ad   A=PEEK(XY+50):
	defb 08dh,020h,00eh,03ah,002h,03ah	;86b9   GOSUB 570:
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,02ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;86bf   COPY (26,42)-(137,137),0 TO (26,56),2
	defb 01ah,02ch,00fh,038h,029h,02ch,013h	;86d7
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;86df   500
	defb 04dh,050h,0efh,058h,059h,0f1h,00fh,0c5h,03ah	;86e3   MP=XY+197:
	defb 058h,0efh,00fh,01ah,03ah	;86ec   X=26:
	defb 082h,020h,049h,0efh,04dh,050h,020h,0d9h,020h,04dh,050h,0f1h,017h,03ah	;86f1   FOR I=MP TO MP+6:
	defb 041h,0efh,0ffh,097h,028h,049h,029h,03ah	;86ff   A=PEEK(I):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch	;8707   COPY (A*16,0)-(A*16+15,15),2 TO (X,152),2:
	defb 013h,020h,0d9h,020h,028h,058h,02ch,00fh,098h,029h,02ch,013h,03ah	;871f
	defb 058h,0efh,058h,0f1h,00fh,010h,03ah	;872c   X=X+16:
	defb 083h,03ah	;8733   NEXT:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h,03ah	;8735   XY=XY+50:
	defb 04dh,0efh,04dh,0f1h,012h	;873e   M=M+1
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;8744   510
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;8748   COPY (26,56)-(137,167),2 TO (26,26),0:
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h,03ah	;8760
	defb 089h,020h,00eh,044h,002h	;8768   GOTO 580
	defb 000h
l510_fin:

; Izquierda
l520:	defw l520_fin,520		;876e   520
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,04ch,045h,046h,054h	;8772   '♦♦♦♦♦♦♦♦♦♦♦   LEFT
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;8788   530
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,012h,029h,03ah	;878c   A=PEEK(XY-1):
	defb 08dh,020h,00eh,03ah,002h,03ah	;8797   GOSUB 570:
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,079h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh	;879d   COPY (26,26)-(121,137),0 TO (42,56),2
	defb 02ah,02ch,00fh,038h,029h,02ch,013h	;87b5
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;87bd   540
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,09ah,03ah	;87c1   MP=XY-154:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,017h,03ah	;87ca   FOR I=0 TO 6:
	defb 041h,0efh,0ffh,097h,028h,04dh,050h,029h,03ah	;87d4   A=PEEK(MP):
	defb 0d6h,020h,028h,041h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch	;87dd   COPY (A*16,0)-(A*16+15,15),2 TO (26,I*16+56),2:
	defb 013h,020h,0d9h,020h,028h,00fh,01ah,02ch,049h,0f3h,00fh,010h,0f1h,00fh,038h,029h,02ch,013h,03ah	;87f5
	defb 04dh,050h,0efh,04dh,050h,0f1h,00fh,032h,03ah	;8808   MP=MP+50:
	defb 083h,03ah	;8811   NEXT:
	defb 058h,059h,0efh,058h,059h,0f2h,012h,03ah	;8813   XY=XY-1:
	defb 04eh,0efh,04eh,0f2h,012h	;881b   N=N-1
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;8821   550
	defb 0d6h,020h,028h,00fh,01ah,02ch,00fh,038h,029h,0f2h,028h,00fh,089h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;8825   COPY (26,56)-(137,167),2 TO (26,26),0:
	defb 01ah,02ch,00fh,01ah,029h,02ch,011h,03ah	;883d
	defb 089h,020h,00eh,044h,002h	;8845   GOTO 580
	defb 000h
l550_fin:

; Por la montania (2) y el agua (4) no se pasa
l560:	defw l560_fin,560		;884b   560   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0b2h,0c4h,0deh,0b3h,020h,0cah,0ddh	;884f   '●●●●●●●●●●●   イト゛ウ ハンテイ
	defb 0c3h,0b2h	;8867
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;886a   570
	defb 08bh,020h,041h,0efh,013h,020h,0f7h,020h,041h,0efh,015h,020h,0dah	;886e   IF A=2 OR A=4 THEN
	defb 020h,08eh,020h,00eh,07ch,001h,020h	;887b    RETURN 380 
	defb 03ah,0a1h,020h,08eh	;8882   ELSE RETURN
	defb 000h
l570_fin:

; Una pelea de cada diez pasos, menos con el perfume puesto
l580:	defw l580_fin,580		;8887   580
	defb 08bh,020h,055h,059h,0efh,012h,020h,0dah	;888b   IF UY=1 THEN
	defb 020h,00eh,058h,002h,020h	;8893    600 
	defb 03ah,0a1h,020h,041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;8898   ELSE A=INT(RND(1)*10+1):
	defb 08bh,020h,041h,0efh,016h,020h,0dah	;88ac   IF A=5 THEN
	defb 020h,00eh,04eh,002h,020h	;88b3    590 
	defb 03ah,0a1h,020h,00eh,022h,001h	;88b8   ELSE 290
	defb 000h
l580_fin:

; Guarda la ventana y a pelear
l590:	defw l590_fin,590		;88bf   590
	defb 0d6h,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,011h,02ch	;88c3   COPY(26,26)-(137,137),0 TO (0,0),1:
	defb 011h,029h,02ch,012h,03ah	;88db
	defb 089h,020h,00eh,060h,009h	;88e0   GOTO 2400
	defb 000h
l590_fin:

; El perfume dura veinte pasos
l600:	defw l600_fin,600		;88e6   600
	defb 059h,055h,0efh,059h,055h,0f2h,012h,03ah	;88ea   YU=YU-1:
	defb 08bh,020h,059h,055h,0efh,011h,020h,0dah	;88f2   IF YU=0 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;88fa    PSET(22,165):
	defb 091h,023h,012h,02ch,022h,09ah,093h,09dh,092h,0e9h,020h,097h,097h,0f2h,096h,0deh,020h,097h,0fah,0e0h,0a1h,022h,03ah	;8904   PRINT#1,"こうすいの ききめか゛ きれた。":
	defb 055h,059h,0efh,011h,03ah	;891b   UY=0:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,02ch,001h,03ah	;8920   FOR I=1 TO 300:
	defb 083h,03ah	;892c   NEXT:
	defb 089h,020h,00eh,0e4h,002h	;892e   GOTO 740
	defb 000h
l600_fin:
;     Se ha pasado el efecto del perfume.
l610:	defw l610_fin,610		;8934   610
	defb 089h,020h,00eh,022h,001h	;8938   GOTO 290
	defb 000h
l610_fin:

; El menu: hechizo, objeto y mirar
l620:	defw l620_fin,620		;893e   620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bah,0cfh,0ddh,0c4h,0deh	;8942   '●●●●●●●●●●   コマント゛
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;8958   630
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;895c   IF INKEY$<>"" THEN
	defb 020h,00eh,076h,002h	;8965    630
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;896a   640
	defb 0d6h,028h,00fh,05ah,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,032h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;896e   COPY(90,7)-(153,50),0 TO (160,48),2
	defb 00fh,030h,029h,02ch,013h	;8986
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;898c   650
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,02bh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,05ah,02ch	;8990   COPY(128,0)-(191,43),1 TO (90,7),0
	defb 018h,029h,02ch,011h	;89a8
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;89ad   660
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,00fh,013h,029h,02ch,00fh,00ah,03ah	;89b1   PUTSPRITE 0,(96,19),10:
	defb 059h,0efh,00fh,013h,03ah	;89c1   Y=19:
	defb 051h,0efh,012h	;89c6   Q=1
	defb 000h
l660_fin:
l670:	defw l670_fin,670		;89ca   670
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;89ce   FOR I=1 TO 50:
	defb 083h	;89d9   NEXT
	defb 000h
l670_fin:

; Elige
l680:	defw l680_fin,680		;89db   680
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;89df   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;89ef   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;89f6    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0d0h,002h,020h	;8a0b    720 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8a10   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0f8h,002h,020h	;8a24    760 
	defb 03ah,0a1h,020h,00eh,0a8h,002h	;8a29   ELSE 680
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;8a30   690
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;8a34   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;8a41    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;8a48   Y=Y-9:
	defb 089h,020h,00eh,0c6h,002h	;8a4e   GOTO 710
	defb 000h
l690_fin:
l700:	defw l700_fin,700		;8a54   700
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,014h,020h,0dah	;8a58   IF S=5 AND Q<3 THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;8a65    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,020h	;8a6c   Y=Y+9 
	defb 03ah,0a1h,020h,00eh,0a8h,002h	;8a72   ELSE 680
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;8a79   710
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,02ch,00fh,00ah,03ah	;8a7d   PUTSPRITE 0,(96,Y),10:
	defb 08dh,020h,00eh,010h,009h,03ah	;8a8c   GOSUB 2320:
	defb 089h,020h,00eh,0a8h,002h	;8a92   GOTO 680
	defb 000h
l710_fin:

; Cierra el menu y sigue
l720:	defw l720_fin,720		;8a98   720
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8a9c   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,05bh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;8aa8   COPY(160,48)-(223,91),2 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;8ac0
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;8ac6   730
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8aca   IF INKEY$<>"" THEN
	defb 020h,00eh,0dah,002h,020h	;8ad3    730 
	defb 03ah,0a1h,020h,00eh,004h,001h	;8ad8   ELSE 260
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;8adf   740
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;8ae3   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh	;8afb
	defb 00dh,029h,020h,0dah	;8b13
	defb 020h,00eh,0eeh,002h,020h	;8b17    750 
	defb 03ah,0a1h,020h,00eh,0e4h,002h	;8b1c   ELSE 740
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8b23   750
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8b27   PUTSPRITE 0,(0,215):
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;8b33   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0dah,002h	;8b49   GOTO 730
	defb 000h
l750_fin:

; A lo que se haya elegido
l760:	defw l760_fin,760		;8b4f   760
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8b53   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,05bh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;8b5f   COPY(160,48)-(223,91),2 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;8b77
	defb 000h
l760_fin:
l770:	defw l770_fin,770		;8b7d   770
	defb 095h,020h,051h,020h,089h,020h,00eh,016h,003h,02ch,00eh,01eh,005h,02ch,00eh,01ch,007h	;8b81   ON Q GOTO 790,1310,1820
	defb 000h
l770_fin:
l780:	defw l780_fin,780		;8b93   780
	defb 089h,020h,00eh,0d0h,002h	;8b97   GOTO 720
	defb 000h
l780_fin:

; Los hechizos: con nivel 1 no se sabe ninguno
l790:	defw l790_fin,790		;8b9d   790
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh	;8ba1   '●●●●●●●●●●   シ゛ュモン
	defb 000h
l790_fin:
l800:	defw l800_fin,800		;8bb7   800
	defb 08bh,020h,048h,050h,028h,011h,029h,0eeh,012h,020h,0dah	;8bbb   IF HP(0)>1 THEN
	defb 020h,00eh,03eh,003h	;8bc6    830
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;8bcb   810
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8bcf   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,0e0h,0deh,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,095h,0eeh	;8bd8   PRINT#1,NA$+"は また゛ し゛ゅもんを おほ゛えていません。"
	defb 0deh,094h,0e3h,092h,0efh,09eh,0fdh,0a1h,022h	;8bf0
	defb 000h
l810_fin:
;     aun no ha aprendido ningun hechizo.
l820:	defw l820_fin,820		;8bfa   820
	defb 08bh,020h,042h,054h,020h,0dah	;8bfe   IF BT THEN
	defb 020h,00eh,08ch,005h,020h	;8c04    1420 
	defb 03ah,0a1h,020h,00eh,0e4h,002h	;8c09   ELSE 740
	defb 000h
l820_fin:

; Abre la lista de los que se saben
l830:	defw l830_fin,830		;8c10   830
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;8c14   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8c1e   PUTSPRITE I,(0,215):
	defb 083h	;8c2a   NEXT
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;8c2c   840
	defb 0d6h,028h,00fh,050h,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,05fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;8c30   COPY(80,7)-(153,95),0 TO (160,48),2:
	defb 00fh,030h,029h,02ch,013h,03ah	;8c48
	defb 08dh,020h,00eh,0f8h,007h	;8c4e   GOSUB 2040
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;8c54   850
	defb 051h,0efh,012h,03ah	;8c58   Q=1:
	defb 059h,0efh,00fh,013h,03ah	;8c5c   Y=19:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah	;8c61   PUTSPRITE 0,(86,Y),10
	defb 000h
l850_fin:

; Elige hechizo
l860:	defw l860_fin,860		;8c70   860
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;8c74   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;8c84   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8c8b    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,08eh,003h,020h	;8ca0    910 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8ca5   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0a2h,003h,020h	;8cb9    930 
	defb 03ah,0a1h,020h,00eh,05ch,003h	;8cbe   ELSE 860
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;8cc5   870
	defb 095h,020h,053h,020h,089h,020h,00eh,070h,003h,02ch,00eh,05ch,003h,02ch,00eh,05ch,003h,02ch,00eh,05ch,003h,02ch,00eh,07ah	;8cc9   ON S GOTO 880,860,860,860,890,860,860,860
	defb 003h,02ch,00eh,05ch,003h,02ch,00eh,05ch,003h,02ch,00eh,05ch,003h	;8ce1
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;8cef   880
	defb 08bh,020h,051h,0efh,012h,020h,0dah	;8cf3   IF Q=1 THEN
	defb 020h,00eh,05ch,003h,020h	;8cfa    860 
	defb 03ah,0a1h,020h,051h,0efh,051h,0f2h,012h,03ah	;8cff   ELSE Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;8d08   Y=Y-9:
	defb 089h,020h,00eh,084h,003h	;8d0e   GOTO 900
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;8d14   890
	defb 08bh,020h,051h,0efh,057h,020h,0dah	;8d18   IF Q=W THEN
	defb 020h,00eh,05ch,003h,020h	;8d1f    860 
	defb 03ah,0a1h,020h,051h,0efh,051h,0f1h,012h,03ah	;8d24   ELSE Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah	;8d2d   Y=Y+9
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;8d33   900
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah,03ah	;8d37   PUTSPRITE 0,(86,Y),10:
	defb 08dh,020h,00eh,010h,009h,03ah	;8d46   GOSUB 2320:
	defb 089h,020h,00eh,05ch,003h	;8d4c   GOTO 860
	defb 000h
l900_fin:

; Se deja; en una pelea, vuelve a su menu
l910:	defw l910_fin,910		;8d52   910
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8d56   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,088h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;8d62   COPY(160,48)-(233,136),2 TO (80,7),0
	defb 02ch,018h,029h,02ch,011h	;8d7a
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;8d80   920
	defb 08bh,020h,042h,054h,020h,0dah	;8d84   IF BT THEN
	defb 020h,00eh,0a0h,00ah,020h	;8d8a    2720 
	defb 03ah,0a1h,020h,00eh,0dah,002h	;8d8f   ELSE 730
	defb 000h
l920_fin:

; Cierra la lista
l930:	defw l930_fin,930		;8d96   930
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0bch,0d6h	;8d9a   '●●●●●●●●●●   シ゛ュモン シヨウ
	defb 0b3h	;8db2
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;8db4   940
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8db8   PUTSPRITE 0,(0,215)
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;8dc4   950
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,088h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;8dc8   COPY(160,48)-(233,136),2 TO (80,7),0:
	defb 02ch,018h,029h,02ch,011h,03ah	;8de0
	defb 08bh,020h,042h,054h,020h,0dah	;8de6   IF BT THEN
	defb 020h,00eh,0d4h,003h	;8dec    980
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;8df1   960
	defb 0b3h,0c7h,020h,014h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;8df5   PUTSPRITE 3,(74,72):
	defb 0b3h,0c7h,020h,015h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;8e02   PUTSPRITE 4,(74,72)
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;8e0f   970
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0eeh,011h,020h,0dah	;8e13   IF HP(11)>0 THEN
	defb 020h,0b3h,0c7h,020h,013h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;8e1f    PUTSPRITE 2,(74,72)
	defb 000h
l970_fin:

; Con el orbe magico en la bolsa todo cuesta la mitad
l980:	defw l980_fin,980		;8e2d   980
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;8e31   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,016h,020h,0dah	;8e3b   IF IV(I)=5 THEN
	defb 020h,042h,0efh,013h,020h	;8e46    B=2 
	defb 03ah,0a1h,020h,042h,0efh,012h,03ah	;8e4b   ELSE B=1:
	defb 083h	;8e52   NEXT
	defb 000h
l980_fin:

; Lo que cuesta, y si no llegan los MP
l990:	defw l990_fin,990		;8e54   990
	defb 08ch,020h,00eh,04ch,009h,03ah	;8e58   RESTORE 2380:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;8e5e   FOR I=1 TO Q:
	defb 087h,020h,041h,03ah	;8e68   READ A:
	defb 083h	;8e6c   NEXT
	defb 000h
l990_fin:
l1000:	defw l1000_fin,1000		;8e6e   1000
	defb 08bh,020h,048h,050h,028h,013h,029h,0f2h,0ffh,085h,028h,041h,0f4h,042h,029h,0f0h,011h,020h,0dah	;8e72   IF HP(2)-INT(A/B)<0 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8e85    PSET(22,165):
	defb 091h,023h,012h,02ch,022h,04dh,050h,096h,0deh,020h,0e0h,0f8h,0e5h,092h,021h,022h,020h	;8e8f   PRINT#1,"MPか゛ たりない!" 
	defb 03ah,0a1h,020h,00eh,0fch,003h	;8ea0   ELSE 1020
	defb 000h
l1000_fin:
;     No hay MP bastantes!
l1010:	defw l1010_fin,1010		;8ea7   1010
	defb 08bh,020h,042h,054h,020h,0dah	;8eab   IF BT THEN
	defb 020h,00eh,08ch,005h,020h	;8eb1    1420 
	defb 03ah,0a1h,020h,00eh,0e4h,002h	;8eb6   ELSE 740
	defb 000h
l1010_fin:

; Lo cobra
l1020:	defw l1020_fin,1020		;8ebd   1020
	defb 041h,0efh,0ffh,085h,028h,041h,0f4h,042h,029h	;8ec1   A=INT(A/B)
	defb 000h
l1020_fin:
l1030:	defw l1030_fin,1030		;8ecb   1030
	defb 048h,050h,028h,013h,029h,0efh,048h,050h,028h,013h,029h,0f2h,041h,03ah	;8ecf   HP(2)=HP(2)-A:
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,026h,029h,03ah	;8edd   PSET(210,38):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,013h,029h	;8ee6   PRINT#1,USING"&   &";MID$(STR$(HP(2)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;8efe
	defb 000h
l1030_fin:

; Dice el hechizo y parpadea la pantalla; en una pelea, sigue alli
l1040:	defw l1040_fin,1040		;8f05   1040
	defb 08ch,020h,00eh,038h,009h,03ah	;8f09   RESTORE 2360:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;8f0f   FOR I=1 TO Q:
	defb 087h,020h,041h,024h,03ah	;8f19   READ A$:
	defb 083h	;8f1e   NEXT
	defb 000h
l1040_fin:
l1050:	defw l1050_fin,1050		;8f20   1050
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8f24   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,022h,0f1h,041h,024h,0f1h,022h,086h,020h,0e4h,0e5h,094h,0e0h,021h	;8f2d   PRINT#1,NA$+"は "+A$+"を となえた!"
	defb 022h	;8f45
	defb 000h
l1050_fin:
;     (particula: el sujeto)
;     es el hechizo que lanza!
l1060:	defw l1060_fin,1060		;8f47   1060
	defb 08dh,020h,00eh,086h,010h,03ah	;8f4b   GOSUB 4230:
	defb 08bh,020h,042h,054h,020h,0dah	;8f51   IF BT THEN
	defb 020h,00eh,0d4h,00dh	;8f57    3540
	defb 000h
l1060_fin:

; Lo que hace cada uno fuera de las peleas
l1070:	defw l1070_fin,1070		;8f5c   1070
	defb 095h,020h,051h,020h,08dh,020h,00eh,060h,004h,02ch,00eh,042h,004h,02ch,00eh,042h,004h,02ch,00eh,042h,004h,02ch,00eh,092h	;8f60   ON Q GOSUB 1120,1090,1090,1090,1170,1270,1090,1090
	defb 004h,02ch,00eh,0f6h,004h,02ch,00eh,042h,004h,02ch,00eh,042h,004h	;8f78
	defb 000h
l1070_fin:
l1080:	defw l1080_fin,1080		;8f86   1080
	defb 089h,020h,00eh,0e4h,002h	;8f8a   GOTO 740
	defb 000h
l1080_fin:

; Los de ataque, nada
l1090:	defw l1090_fin,1090		;8f90   1090
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;8f94   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,095h,09ah,0f7h,0e5h,096h,08fh,0e0h,021h,022h,03ah	;8f9d   PRINT#1,"しかし なにも おこらなかった!":
	defb 089h,020h,00eh,0e4h,002h	;8fb4   GOTO 740
	defb 000h
l1090_fin:
;     Pero no ha pasado nada!

; Bozam: cura de 10 a 15 HP, sin pasar del maximo
l1100:	defw l1100_fin,1100		;8fba   1100   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0bah,0b3h	;8fbe   '●●●●●●●●●●   シ゛ュモン コウカ
	defb 0b6h	;8fd6
	defb 000h
l1100_fin:
l1110:	defw l1110_fin,1110		;8fd8   1110   (no se llega nunca)
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0ceh,0deh,0bbh,0deh,0d1h	;8fdc   '♦♦♦♦♦♦♦♦♦♦   ホ゛サ゛ム
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;8ff2   1120
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,00fh,00ah,029h,03ah	;8ff6   A=INT(RND(1)*6+10):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h	;9007   HP(1)=HP(1)+A
	defb 000h
l1120_fin:
l1130:	defw l1130_fin,1130		;9015   1130
	defb 08bh,020h,048h,050h,028h,012h,029h,0eeh,048h,050h,028h,018h,029h,020h,0dah	;9019   IF HP(1)>HP(7) THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;9028    HP(1)=HP(7)
	defb 000h
l1130_fin:
l1140:	defw l1140_fin,1140		;9035   1140
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9039   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h	;9042   PRINT#1,NA$+"の きす゛か゛ かいふくした!"
	defb 022h	;905a
	defb 000h
l1140_fin:
;     ha curado sus heridas.
l1150:	defw l1150_fin,1150		;905c   1150
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;9060   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;9069   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;9081
	defb 08eh	;9088   RETURN
	defb 000h
l1150_fin:

; Rering: la ventana se cierra por arriba y por abajo...
l1160:	defw l1160_fin,1160		;908a   1160
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0dah,0d8h,0ddh,0b8h,0deh	;908e   '♦♦♦♦♦♦♦♦♦♦   レリンク゛
	defb 000h
l1160_fin:
l1170:	defw l1170_fin,1170		;90a4   1170
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;90a8   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;90b2   PUTSPRITE I,(0,215):
	defb 083h	;90be   NEXT
	defb 000h
l1170_fin:
l1180:	defw l1180_fin,1180		;90c0   1180
	defb 041h,0efh,00fh,01ah,03ah	;90c4   A=26:
	defb 042h,0efh,00fh,089h	;90c9   B=137
	defb 000h
l1180_fin:
l1190:	defw l1190_fin,1190		;90ce   1190
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,038h	;90d2   FOR I=1 TO 56
	defb 000h
l1190_fin:
l1200:	defw l1200_fin,1200		;90dd   1200
	defb 0afh,028h,00fh,01ah,02ch,041h,029h,0f2h,028h,00fh,089h,02ch,041h,029h,02ch,011h,03ah	;90e1   LINE(26,A)-(137,A),0:
	defb 0afh,028h,00fh,01ah,02ch,042h,029h,0f2h,028h,00fh,089h,02ch,042h,029h,02ch,011h	;90f2   LINE(26,B)-(137,B),0
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;9103   1210
	defb 041h,0efh,041h,0f1h,013h,03ah	;9107   A=A+2:
	defb 042h,0efh,042h,0f2h,013h,03ah	;910d   B=B-2:
	defb 083h	;9113   NEXT
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;9115   1220
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;9119   LINE(11,161)-(249,199),0,BF
	defb 000h
l1220_fin:

; ...y se aparece junto al ultimo pueblo donde se guardo
l1230:	defw l1230_fin,1230		;912f   1230
	defb 058h,059h,0efh,047h,058h,0f1h,012h,03ah	;9133   XY=GX+1:
	defb 08bh,020h,047h,058h,0efh,00ch,05eh,0d8h,020h,0dah	;913b   IF GX=&HD85E THEN
	defb 020h,04eh,0efh,00fh,02bh,03ah	;9145    N=43:
	defb 04dh,0efh,00fh,02bh,03ah	;914b   M=43:
	defb 08eh,020h,00eh,0b4h,000h	;9150   RETURN 180
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;9156   1240
	defb 08bh,020h,047h,058h,0efh,00ch,064h,0d4h,020h,0dah	;915a   IF GX=&HD464 THEN
	defb 020h,04eh,0efh,00fh,019h,03ah	;9164    N=25:
	defb 04dh,0efh,00fh,017h,03ah	;916a   M=23:
	defb 08eh,020h,00eh,0b4h,000h	;916f   RETURN 180
	defb 000h
l1240_fin:
l1250:	defw l1250_fin,1250		;9175   1250
	defb 058h,059h,0efh,047h,058h,0f2h,00fh,032h,03ah	;9179   XY=GX-50:
	defb 08eh,020h,00eh,0b4h,000h	;9182   RETURN 180
	defb 000h
l1250_fin:

; Bozariam: cura de 70 a 85 HP
l1260:	defw l1260_fin,1260		;9188   1260   (no se llega nunca)
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0ceh,0deh,0bbh,0deh,0d8h,0b1h,0d1h	;918c   '♦♦♦♦♦♦♦♦♦♦   ホ゛サ゛リアム
	defb 000h
l1260_fin:
l1270:	defw l1270_fin,1270		;91a4   1270
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,010h,0f1h,00fh,046h,029h,03ah	;91a8   A=INT(RND(1)*16+70):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h	;91ba   HP(1)=HP(1)+A
	defb 000h
l1270_fin:
l1280:	defw l1280_fin,1280		;91c8   1280
	defb 08bh,020h,048h,050h,028h,012h,029h,0eeh,048h,050h,028h,018h,029h,020h,0dah	;91cc   IF HP(1)>HP(7) THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;91db    HP(1)=HP(7)
	defb 000h
l1280_fin:
l1290:	defw l1290_fin,1290		;91e8   1290
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;91ec   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h	;91f5   PRINT#1,NA$+"の きす゛か゛ かいふくした!"
	defb 022h	;920d
	defb 000h
l1290_fin:
;     ha curado sus heridas.
l1300:	defw l1300_fin,1300		;920f   1300
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;9213   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;921c   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;9234
	defb 08eh	;923b   RETURN
	defb 000h
l1300_fin:

; Los objetos: si la bolsa esta vacia, lo dice
l1310:	defw l1310_fin,1310		;923d   1310
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh	;9241   '●●●●●●●●●●   ト゛ウク゛
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;9257   1320
	defb 041h,0efh,011h,03ah	;925b   A=0:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;925f   FOR I=0 TO 9:
	defb 041h,0efh,041h,0f1h,049h,056h,028h,049h,029h,03ah	;9269   A=A+IV(I):
	defb 083h,03ah	;9273   NEXT:
	defb 08bh,020h,041h,020h,0dah	;9275   IF A THEN
	defb 020h,00eh,046h,005h	;927a    1350
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;927f   1330
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9283   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,091h,0e5h,0e0h,0eah,020h,0e4h,0deh,093h,098h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh	;928c   PRINT#1,"あなたは と゛うく゛を もっていません。"
	defb 0a1h,022h	;92a4
	defb 000h
l1330_fin:
;     No tienes ningun objeto.
l1340:	defw l1340_fin,1340		;92a7   1340
	defb 08bh,020h,042h,054h,020h,0dah	;92ab   IF BT THEN
	defb 020h,00eh,08ch,005h,020h	;92b1    1420 
	defb 03ah,0a1h,020h,00eh,0e4h,002h	;92b6   ELSE 740
	defb 000h
l1340_fin:
l1350:	defw l1350_fin,1350		;92bd   1350
	defb 08bh,020h,042h,054h,0efh,011h,020h,0dah	;92c1   IF BT=0 THEN
	defb 020h,082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;92c9    FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;92d4   PUTSPRITE I,(0,215):
	defb 083h	;92e0   NEXT
	defb 000h
l1350_fin:

; Elige objeto
l1360:	defw l1360_fin,1360		;92e2   1360
	defb 0d6h,028h,00fh,050h,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,071h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;92e6   COPY(80,7)-(153,113),0 TO (160,48),2:
	defb 00fh,030h,029h,02ch,013h,03ah	;92fe
	defb 08dh,020h,00eh,048h,008h	;9304   GOSUB 2120
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;930a   1370
	defb 051h,0efh,012h,03ah	;930e   Q=1:
	defb 059h,0efh,00fh,013h,03ah	;9312   Y=19:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah	;9317   PUTSPRITE 0,(86,Y),10
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;9326   1380
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;932a   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;933a   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9341    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,096h,005h,020h	;9356    1430 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;935b   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0aah,005h,020h	;936f    1450 
	defb 03ah,0a1h,020h,00eh,064h,005h	;9374   ELSE 1380
	defb 000h
l1380_fin:
l1390:	defw l1390_fin,1390		;937b   1390
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;937f   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;938c    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;9393   Y=Y-9:
	defb 089h,020h,00eh,082h,005h	;9399   GOTO 1410
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;939f   1400
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,057h,020h,0dah	;93a3   IF S=5 AND Q<W THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;93b0    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,020h	;93b7   Y=Y+9 
	defb 03ah,0a1h,020h,00eh,064h,005h	;93bd   ELSE 1380
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;93c4   1410
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah,03ah	;93c8   PUTSPRITE 0,(86,Y),10:
	defb 08dh,020h,00eh,010h,009h,03ah	;93d7   GOSUB 2320:
	defb 089h,020h,00eh,064h,005h	;93dd   GOTO 1380
	defb 000h
l1410_fin:

; Una pausa, y le toca al enemigo
l1420:	defw l1420_fin,1420		;93e3   1420
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0fah,03ah	;93e7   FOR I=1 TO 250:
	defb 083h,03ah	;93f2   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;93f4   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0c8h,00ah	;940a   GOTO 2760
	defb 000h
l1420_fin:

; Se deja
l1430:	defw l1430_fin,1430		;9410   1430
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9414   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,09ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;9420   COPY(160,48)-(233,154),2 TO (80,7),0
	defb 02ch,018h,029h,02ch,011h	;9438
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;943e   1440
	defb 08bh,020h,042h,054h,020h,0dah	;9442   IF BT THEN
	defb 020h,00eh,0a0h,00ah,020h	;9448    2720 
	defb 03ah,0a1h,020h,00eh,0dah,002h	;944d   ELSE 730
	defb 000h
l1440_fin:

; Cierra la lista
l1450:	defw l1450_fin,1450		;9454   1450
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh,020h,0bch,0d6h	;9458   '●●●●●●●●●●   ト゛ウク゛ シヨウ
	defb 0b3h	;9470
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;9472   1460
	defb 041h,0efh,049h,056h,028h,051h,0f2h,012h,029h,03ah	;9476   A=IV(Q-1):
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;9480   PUTSPRITE 0,(0,215)
	defb 000h
l1460_fin:
l1470:	defw l1470_fin,1470		;948c   1470
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,09ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;9490   COPY(160,48)-(233,154),2 TO (80,7),0:
	defb 02ch,018h,029h,02ch,011h,03ah	;94a8
	defb 08bh,020h,042h,054h,020h,0dah	;94ae   IF BT THEN
	defb 020h,00eh,0dch,005h	;94b4    1500
	defb 000h
l1470_fin:
l1480:	defw l1480_fin,1480		;94b9   1480
	defb 0b3h,0c7h,020h,014h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h,03ah	;94bd   PUTSPRITE 3,(74,72):
	defb 0b3h,0c7h,020h,015h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;94ca   PUTSPRITE 4,(74,72)
	defb 000h
l1480_fin:
l1490:	defw l1490_fin,1490		;94d7   1490
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0eeh,011h,020h,0dah	;94db   IF HP(11)>0 THEN
	defb 020h,0b3h,0c7h,020h,013h,02ch,028h,00fh,04ah,02ch,00fh,048h,029h	;94e7    PUTSPRITE 2,(74,72)
	defb 000h
l1490_fin:

; Lo que se gasta (1 a 4) sale de la bolsa: corre los demas y su dibujo
l1500:	defw l1500_fin,1500		;94f5   1500
	defb 08bh,020h,041h,0eeh,015h,020h,0dah	;94f9   IF A>4 THEN
	defb 020h,00eh,0fah,005h	;9500    1530
	defb 000h
l1500_fin:
l1510:	defw l1510_fin,1510		;9505   1510
	defb 082h,020h,049h,0efh,051h,0f2h,012h,020h,0d9h,020h,057h,0f2h,012h,03ah	;9509   FOR I=Q-1 TO W-1:
	defb 049h,056h,028h,049h,029h,0efh,049h,056h,028h,049h,0f1h,012h,029h,03ah	;9517   IV(I)=IV(I+1):
	defb 083h	;9525   NEXT
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;9527   1520
	defb 0d6h,028h,00fh,064h,02ch,028h,051h,0f1h,012h,029h,0f3h,01ah,0f1h,00fh,06bh,029h,0f2h,028h,00fh,0adh,02ch,057h,0f3h,01ah	;952b   COPY(100,(Q+1)*9+107)-(173,W*9+120),3 TO (100,Q*9+107),3
	defb 0f1h,00fh,078h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,064h,02ch,051h,0f3h,01ah,0f1h,00fh,06bh,029h,02ch,014h	;9543
	defb 000h
l1520_fin:

; Lo que hace cada objeto
l1530:	defw l1530_fin,1530		;955a   1530
	defb 095h,020h,041h,020h,08dh,020h,00eh,00eh,006h,02ch,00eh,04ah,006h,02ch,00eh,0b8h,006h,02ch,00eh,0eah,006h,02ch,00eh,086h	;955e   ON A GOSUB 1550,1610,1720,1770,1670,1690,1640
	defb 006h,02ch,00eh,09ah,006h,02ch,00eh,068h,006h	;9576
	defb 000h
l1530_fin:
l1540:	defw l1540_fin,1540		;9580   1540
	defb 08bh,020h,042h,054h,020h,0dah	;9584   IF BT THEN
	defb 020h,00eh,006h,00eh,020h	;958a    3590 
	defb 03ah,0a1h,020h,00eh,0e4h,002h	;958f   ELSE 740
	defb 000h
l1540_fin:

; Hierba: cura de 9 a 16 HP
l1550:	defw l1550_fin,1550		;9596   1550
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0d4h,0b8h,0bfh,0b3h	;959a   '♦♦♦♦♦♦♦♦♦♦   ヤクソウ
	defb 000h
l1550_fin:
l1560:	defw l1560_fin,1560		;95af   1560
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;95b3   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0f4h,098h,09fh,093h,086h,020h,0e2h,096h,08fh,0e0h,021h,022h	;95bc   PRINT#1,NA$+"は やくそうを つかった!"
	defb 000h
l1560_fin:
;     usa una hierba!
l1570:	defw l1570_fin,1570		;95d4   1570
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,019h,0f1h,01ah,029h,03ah	;95d8   A=INT(RND(1)*8+9):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h	;95e8   HP(1)=HP(1)+A
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;95f6   1580
	defb 08bh,020h,048h,050h,028h,012h,029h,0eeh,048h,050h,028h,018h,029h,020h,0dah	;95fa   IF HP(1)>HP(7) THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;9609    HP(1)=HP(7)
	defb 000h
l1580_fin:
l1590:	defw l1590_fin,1590		;9616   1590
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;961a   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h	;9623   PRINT#1,NA$+"の きす゛か゛ かいふくした!"
	defb 022h	;963b
	defb 000h
l1590_fin:
;     ha curado sus heridas.
l1600:	defw l1600_fin,1600		;963d   1600
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;9641   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;964a   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;9662
	defb 08eh	;9669   RETURN
	defb 000h
l1600_fin:

; Pergamino: en el campo lleva al ultimo pueblo guardado, como Rering; en una pelea no hace nada
l1610:	defw l1610_fin,1610		;966b   1610
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0cfh,0b7h,0d3h,0c9h	;966f   '♦♦♦♦♦♦♦♦♦♦   マキモノ
	defb 000h
l1610_fin:
l1620:	defw l1620_fin,1620		;9684   1620
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9688   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,097h,0f3h,0e9h,086h,020h,0e3h,0fdh,0e6h,020h,0e5h,099h,0deh	;9691   PRINT#1,NA$+"は まきものを てんに なけ゛た!"
	defb 0e0h,021h,022h	;96a9
	defb 000h
l1620_fin:
;     lanza el pergamino al cielo!
l1630:	defw l1630_fin,1630		;96ad   1630
	defb 08bh,020h,042h,054h,020h,0dah	;96b1   IF BT THEN
	defb 020h,00eh,0aeh,006h,020h	;96b7    1710 
	defb 03ah,0a1h,020h,00eh,088h,004h	;96bc   ELSE 1160
	defb 000h
l1630_fin:

; Espejo divino: solo se ve la cara de uno
l1640:	defw l1640_fin,1640		;96c3   1640
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0b6h,0d0h,0c9h,0b6h,0b6h,0deh,0d0h	;96c7   '♦♦♦♦♦♦♦♦♦♦   カミノカカ゛ミ
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;96df   1650
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;96e3   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,096h,0f0h,0e9h,096h,096h,0deh,0f0h,086h,020h,0e9h,09fh,0deh,097h	;96ec   PRINT#1,NA$+"は かみのかか゛みを のそ゛きこんた゛!"
	defb 09ah,0fdh,0e0h,0deh,021h,022h	;9704
	defb 000h
l1650_fin:
;     se asoma al espejo divino!
l1660:	defw l1660_fin,1660		;970b   1660
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;970f   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,096h,095h,096h,0deh,020h,093h,0e2h,08fh,0e3h,092h,0f9h,0a1h,022h	;9718   PRINT#1,NA$+"の かおか゛ うつっている。":
	defb 03ah	;9730
	defb 08eh	;9731   RETURN
	defb 000h
l1660_fin:
;     su cara se refleja.

; Orbe magico: usarlo no hace nada, sirve llevarlo
l1670:	defw l1670_fin,1670		;9733   1670
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0cfh,0ceh,0b3h,0c9h,0c0h,0cfh	;9737   '♦♦♦♦♦♦♦♦♦♦   マホウノタマ
	defb 000h
l1670_fin:
l1680:	defw l1680_fin,1680		;974e   1680
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9752   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,0eeh,093h,0e9h,0e0h,0efh,086h,020h,0e2h,096h,08fh,0e0h,021h	;975b   PRINT#1,NA$+"は まほうのたまを つかった!":
	defb 022h,03ah	;9773
	defb 089h,020h,00eh,0aeh,006h	;9775   GOTO 1710
	defb 000h
l1680_fin:
;     usa el orbe magico!

; Emblema real: no hace nada
l1690:	defw l1690_fin,1690		;977b   1690
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0b5h,0b3h,0b9h,0c9h,0d3h,0ddh,0bch,0aeh	;977f   '♦♦♦♦♦♦♦♦♦♦   オウケノモンショウ
	defb 0b3h	;9797
	defb 000h
l1690_fin:
l1700:	defw l1700_fin,1700		;9799   1700
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;979d   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,095h,093h,099h,0e9h,0f3h,0fdh,09ch,08eh,093h,086h,020h,0e3h,0fdh	;97a6   PRINT#1,NA$+"は おうけのもんしょうを てんに ささけ゛た!"
	defb 0e6h,020h,09bh,09bh,099h,0deh,0e0h,021h,022h	;97be
	defb 000h
l1700_fin:
;     alza el emblema real al cielo!
l1710:	defw l1710_fin,1710		;97c8   1710
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;97cc   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,095h,09ah,0f7h,0e5h,096h,08fh,0e0h,0a1h,022h,03ah	;97d5   PRINT#1,"しかし なにも おこらなかった。":
	defb 08eh	;97ec   RETURN
	defb 000h
l1710_fin:
;     Pero no ha pasado nada.

; Perfume: veinte pasos sin peleas
l1720:	defw l1720_fin,1720		;97ee   1720
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0bah,0b3h,0bdh,0b2h	;97f2   '♦♦♦♦♦♦♦♦♦♦   コウスイ
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;9807   1730
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;980b   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,09ah,093h,09dh,092h,086h,020h,0ech,0f8h,096h,099h,0e0h,021h,022h	;9814   PRINT#1,NA$+"は こうすいを ふりかけた!"
	defb 000h
l1730_fin:
;     se echa perfume!
l1740:	defw l1740_fin,1740		;982d   1740
	defb 08bh,020h,042h,054h,020h,0dah	;9831   IF BT THEN
	defb 020h,00eh,0aeh,006h	;9837    1710
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;983c   1750
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9840   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,0efh,0fch,0f8h,0e6h,020h,0f3h,0e9h,09dh,09ah,0deh,092h,020h,0e6h	;9849   PRINT#1,NA$+"の まわりに ものすこ゛い においか゛"
	defb 095h,092h,096h,0deh,022h	;9861
	defb 000h
l1750_fin:
;     Alrededor de el flota
l1760:	defw l1760_fin,1760		;9867   1760
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;986b   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,0e0h,0e0h,0deh,0f6h,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;9874   PRINT#1,"たた゛よっている。":
	defb 059h,055h,0efh,00fh,014h,03ah	;9884   YU=20:
	defb 055h,059h,0efh,012h,03ah	;988a   UY=1:
	defb 08eh	;988f   RETURN
	defb 000h
l1760_fin:
;     un olor tremendo.

; Vino: llena los MP
l1770:	defw l1770_fin,1770		;9891   1770
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,020h,020h,020h,0dch,0b2h,0ddh	;9895   '♦♦♦♦♦♦♦♦♦♦   ワイン
	defb 000h
l1770_fin:
l1780:	defw l1780_fin,1780		;98a9   1780
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;98ad   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0dch,0b2h,0ddh,086h,020h,0e9h,0fdh,0e0h,0deh,021h,022h	;98b6   PRINT#1,NA$+"は ワインを のんた゛!"
	defb 000h
l1780_fin:
;     se bebe el vino!
l1790:	defw l1790_fin,1790		;98cd   1790
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;98d1   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,04dh,050h,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h,022h	;98da   PRINT#1,NA$+"の MPか゛ かいふくした!"
	defb 000h
l1790_fin:
;     ha recuperado los MP!
l1800:	defw l1800_fin,1800		;98f3   1800
	defb 048h,050h,028h,013h,029h,0efh,048h,050h,028h,019h,029h,03ah	;98f7   HP(2)=HP(8):
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,026h,029h,03ah	;9903   PSET(210,38):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,013h,029h	;990c   PRINT#1,USING"&   &";MID$(STR$(HP(2)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;9924
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;992b   1810
	defb 08eh	;992f   RETURN
	defb 000h
l1810_fin:

; Mirar al suelo: en el campo nunca hay nada
l1820:	defw l1820_fin,1820		;9931   1820
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0d7h,0cdh,0deh,0d9h	;9935   '●●●●●●●●●●   シラヘ゛ル
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;994b   1830
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;994f   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,091h,09ch,0f3h,0e4h,086h,020h,09ch,0f7h,0edh,0deh,0e0h,0a1h,022h	;9958   PRINT#1,NA$+"は あしもとを しらへ゛た。"
	defb 000h
l1830_fin:
;     mira al suelo.
l1840:	defw l1840_fin,1840		;9971   1840
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9975   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,0f0h,0e2h,096h,0f7h,0e5h,096h,08fh,0e0h,0a1h,022h,03ah	;997e   PRINT#1,"しかし なにも みつからなかった。":
	defb 089h,020h,00eh,0e4h,002h	;9996   GOTO 740
	defb 000h
l1840_fin:
;     Pero no encuentra nada.

; Entrar en un sitio: deja la partida en el disco en memoria y la posicion en DA01 y DA02
l1850:	defw l1850_fin,1850		;999c   1850
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh	;99a0   '●●●●●●●●●●   RAM DISK SAVE
	defb 020h,053h,041h,056h,045h	;99b8
	defb 000h
l1850_fin:
l1860:	defw l1860_fin,1860		;99be   1860
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;99c2   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;99cc   PUTSPRITE I,(0,215):
	defb 083h,03ah	;99d8   NEXT:
	defb 0b4h,020h,023h,013h	;99da   CLOSE #2
	defb 000h
l1860_fin:
l1870:	defw l1870_fin,1870		;99df   1870
	defb 08dh,020h,00eh,01ah,009h	;99e3   GOSUB 2330
	defb 000h
l1870_fin:
l1880:	defw l1880_fin,1880		;99e9   1880
	defb 0b0h,022h,04dh,045h,04dh,03ah,052h,050h,047h,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h,013h	;99ed   OPEN"MEM:RPG.DAT" FOR OUTPUT AS#2
	defb 000h
l1880_fin:
l1890:	defw l1890_fin,1890		;9a06   1890
	defb 091h,023h,013h,02ch,04eh,041h,024h	;9a0a   PRINT#2,NA$
	defb 000h
l1890_fin:
l1900:	defw l1900_fin,1900		;9a12   1900
	defb 091h,023h,013h,02ch,048h,050h,028h,011h,029h,03bh,048h,050h,028h,012h,029h,03bh,048h,050h,028h,013h,029h,03bh,048h,050h	;9a16   PRINT#2,HP(0);HP(1);HP(2);HP(3);HP(4);HP(5);HP(6);HP(7);HP(8);HP(9);HP(10);HP(11);HP(12);HP(13)
	defb 028h,014h,029h,03bh,048h,050h,028h,015h,029h,03bh,048h,050h,028h,016h,029h,03bh,048h,050h,028h,017h,029h,03bh,048h,050h	;9a2e
	defb 028h,018h,029h,03bh,048h,050h,028h,019h,029h,03bh,048h,050h,028h,01ah,029h,03bh,048h,050h,028h,00fh,00ah,029h,03bh,048h	;9a46
	defb 050h,028h,00fh,00bh,029h,03bh,048h,050h,028h,00fh,00ch,029h,03bh,048h,050h,028h,00fh,00dh,029h	;9a5e
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;9a72   1910
	defb 091h,023h,013h,02ch,049h,056h,028h,011h,029h,03bh,049h,056h,028h,012h,029h,03bh,049h,056h,028h,013h,029h,03bh,049h,056h	;9a76   PRINT#2,IV(0);IV(1);IV(2);IV(3);IV(4);IV(5);IV(6);IV(7);IV(8);IV(9)
	defb 028h,014h,029h,03bh,049h,056h,028h,015h,029h,03bh,049h,056h,028h,016h,029h,03bh,049h,056h,028h,017h,029h,03bh,049h,056h	;9a8e
	defb 028h,018h,029h,03bh,049h,056h,028h,019h,029h,03bh,049h,056h,028h,01ah,029h	;9aa6
	defb 000h
l1910_fin:
l1920:	defw l1920_fin,1920		;9ab6   1920
	defb 091h,023h,013h,02ch,058h,059h,03bh,047h,058h	;9aba   PRINT#2,XY;GX
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;9ac4   1930
	defb 0b4h,023h,013h	;9ac8   CLOSE#2
	defb 000h
l1930_fin:
l1940:	defw l1940_fin,1940		;9acc   1940
	defb 098h,020h,00ch,001h,0dah,02ch,04eh,03ah	;9ad0   POKE &HDA01,N:
	defb 098h,020h,00ch,002h,0dah,02ch,04dh	;9ad8   POKE &HDA02,M
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;9ae0   1950
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;9ae4   LINE(11,161)-(249,199),0,BF:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0bch,007h	;9afa   ON ERROR GOTO 1980
	defb 000h
l1950_fin:

; Los pueblos son solo un programa
l1960:	defw l1960_fin,1960		;9b04   1960
	defb 0bdh,020h,00fh,00fh,03ah	;9b08   COLOR 15:
	defb 08bh,020h,041h,024h,0efh,022h,04dh,041h,054h,049h,031h,022h,020h,0f7h,020h,041h,024h,0efh,022h,04dh,041h,054h,049h,032h	;9b0d   IF A$="MATI1" OR A$="MATI2" OR A$="MATI3" THEN
	defb 022h,020h,0f7h,020h,041h,024h,0efh,022h,04dh,041h,054h,049h,033h,022h,020h,0dah	;9b25
	defb 020h,08ah,020h,041h,024h,0f1h,022h,02eh,042h,041h,053h,022h	;9b35    RUN A$+".BAS"
	defb 000h
l1960_fin:

; Las cuevas y el castillo traen ademas su mapa
l1970:	defw l1970_fin,1970		;9b42   1970
	defb 0cfh,020h,041h,024h,0f1h,022h,02eh,042h,049h,04eh,022h,03ah	;9b46   BLOAD A$+".BIN":
	defb 08ah,020h,041h,024h,0f1h,022h,02eh,042h,041h,053h,022h	;9b52   RUN A$+".BAS"
	defb 000h
l1970_fin:

; Pide el disco del programa
l1980:	defw l1980_fin,1980		;9b5e   1980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,045h,052h,052h,04fh,052h	;9b62   '●●●●●●●●●●   ERROR
	defb 000h
l1980_fin:
l1990:	defw l1990_fin,1990		;9b78   1990
	defb 0bdh,020h,019h,03ah	;9b7c   COLOR 8:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;9b80   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,0d2h,0b2h,0ddh,0cch,0dfh,0dbh,0b8h,0deh,0d7h,0d1h,0e9h,020h,0eah,092h,08fh,0e0h,020h,0c3h,0deh	;9b89   PRINT#1,"メインフ゜ロク゛ラムの はいった テ゛ィスクを"
	defb 0a8h,0bdh,0b8h,086h,022h	;9ba1
	defb 000h
l1990_fin:
;     Mete el disco del programa,
l2000:	defw l2000_fin,2000		;9ba7   2000
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;9bab   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,092h,0fah,0e3h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh	;9bb4   PRINT#1,"いれて スヘ゜ースキーを おしてくた゛さい。"
	defb 09bh,092h,0a1h,022h	;9bcc
	defb 000h
l2000_fin:
;     y pulsa la barra espaciadora.
l2010:	defw l2010_fin,2010		;9bd1   2010
	defb 0bdh,020h,00fh,00fh,03ah	;9bd5   COLOR 15:
	defb 0a7h,020h,00eh,0e4h,007h	;9bda   RESUME 2020
	defb 000h
l2010_fin:
l2020:	defw l2020_fin,2020		;9be0   2020
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9be4   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,09eh,007h,020h	;9bf5    1950 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9bfa   ELSE IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0eeh,007h,020h	;9c11    2030 
	defb 03ah,0a1h,020h,00eh,0e4h,007h	;9c16   ELSE 2020
	defb 000h
l2020_fin:
l2030:	defw l2030_fin,2030		;9c1d   2030
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;9c21   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0fah,000h	;9c37   GOTO 250
	defb 000h
l2030_fin:

; Pinta los hechizos que se saben: uno mas en los niveles 2, 4, 6, 9, 14, 17, 21 y 25
l2040:	defw l2040_fin,2040		;9c3d   2040
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0a6h,020h,0b6h	;9c41   '●●●●●●●●●   シ゛ュモン ヲ カク
	defb 0b8h	;9c59
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;9c5b   2050
	defb 08ch,020h,00eh,042h,009h,03ah	;9c5f   RESTORE 2370:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,018h,03ah	;9c65   FOR I=0 TO 7:
	defb 087h,020h,041h	;9c6f   READ A
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;9c73   2060
	defb 08bh,020h,048h,050h,028h,011h,029h,0eeh,041h,020h,0dah	;9c77   IF HP(0)>A THEN
	defb 020h,057h,0efh,049h,0f1h,012h,03ah	;9c82    W=I+1:
	defb 083h,020h	;9c89   NEXT 
	defb 03ah,0a1h,020h,083h	;9c8b   ELSE NEXT
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;9c90   2070
	defb 0d6h,028h,00fh,080h,02ch,00fh,06eh,029h,0f2h,028h,00fh,0c9h,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,012h,020h,0d9h	;9c94   COPY(128,110)-(201,W*9+120),1 TO (80,7),0
	defb 020h,028h,00fh,050h,02ch,018h,029h,02ch,011h	;9cac
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;9cb6   2080
	defb 0d6h,028h,00fh,080h,02ch,00fh,0c1h,029h,0f2h,028h,00fh,0c9h,02ch,00fh,0c6h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9cba   COPY(128,193)-(201,198),1 TO (80,W*9+18),0
	defb 02ch,057h,0f3h,01ah,0f1h,00fh,012h,029h,02ch,011h	;9cd2
	defb 000h
l2080_fin:
l2090:	defw l2090_fin,2090		;9cdd   2090
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9ce1   IF INKEY$<>"" THEN
	defb 020h,00eh,02ah,008h	;9cea    2090
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;9cef   2100
	defb 08eh	;9cf3   RETURN
	defb 000h
l2100_fin:

; Pinta la bolsa, preparada en la pagina 3
l2110:	defw l2110_fin,2110		;9cf5   2110   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh,020h,0a6h,020h,0b6h	;9cf9   '●●●●●●●●●   ト゛ウク゛ ヲ カク 1
	defb 0b8h,020h,031h	;9d11
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;9d15   2120
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;9d19   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,011h,020h,0dah	;9d23   IF IV(I)=0 THEN
	defb 020h,00eh,052h,008h,020h	;9d2e    2130 
	defb 03ah,0a1h,020h,057h,0efh,049h,0f1h,012h,03ah	;9d33   ELSE W=I+1:
	defb 083h	;9d3c   NEXT
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;9d3e   2130
	defb 0d6h,028h,00fh,064h,02ch,00fh,068h,029h,0f2h,028h,00fh,0adh,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,014h,020h,0d9h	;9d42   COPY(100,104)-(173,W*9+120),3 TO (80,7),0
	defb 020h,028h,00fh,050h,02ch,018h,029h,02ch,011h	;9d5a
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;9d64   2140
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9d68   IF INKEY$<>"" THEN
	defb 020h,00eh,05ch,008h	;9d71    2140
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;9d76   2150
	defb 08eh	;9d7a   RETURN
	defb 000h
l2150_fin:

; Prepara el marco de la bolsa con los nombres de lo que se lleva
l2160:	defw l2160_fin,2160		;9d7c   2160
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh,020h,0a6h,020h,0b6h	;9d80   '●●●●●●●●●   ト゛ウク゛ ヲ カク 2
	defb 0b8h,020h,032h	;9d98
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;9d9c   2170
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9da0   SETPAGE,3:
	defb 0afh,028h,00fh,060h,02ch,00fh,068h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,082h,029h,02ch,011h,02ch,042h,046h	;9da8   LINE(96,104)-(255,130),0,BF
	defb 000h
l2170_fin:
l2180:	defw l2180_fin,2180		;9dbe   2180
	defb 08ch,020h,00eh,056h,009h,03ah	;9dc2   RESTORE 2390:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;9dc8   FOR I=1 TO 7:
	defb 087h,020h,042h,024h,028h,049h,029h,03ah	;9dd2   READ B$(I):
	defb 083h	;9dda   NEXT
	defb 000h
l2180_fin:
l2190:	defw l2190_fin,2190		;9ddc   2190
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;9de0   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,011h,020h,0dah	;9dea   IF IV(I)=0 THEN
	defb 020h,00eh,098h,008h,020h	;9df5    2200 
	defb 03ah,0a1h,020h,057h,0efh,049h,0f1h,012h,03ah	;9dfa   ELSE W=I+1:
	defb 083h	;9e03   NEXT
	defb 000h
l2190_fin:
l2200:	defw l2200_fin,2200		;9e05   2200
	defb 0afh,028h,00fh,064h,02ch,00fh,06bh,029h,0f2h,028h,00fh,0adh,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,011h,02ch,042h	;9e09   LINE(100,107)-(173,W*9+120),0,BF:
	defb 046h,03ah	;9e21
	defb 0afh,028h,00fh,064h,02ch,00fh,06bh,029h,0f2h,028h,00fh,0adh,02ch,057h,0f3h,01ah,0f1h,00fh,078h,029h,02ch,00fh,00fh,02ch	;9e23   LINE(100,107)-(173,W*9+120),15,B
	defb 042h	;9e3b
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;9e3d   2210
	defb 0afh,028h,00fh,075h,02ch,00fh,06bh,029h,0f2h,028h,00fh,076h,02ch,00fh,06bh,029h,02ch,011h,03ah	;9e41   LINE(117,107)-(118,107),0:
	defb 0c2h,028h,00fh,077h,02ch,00fh,068h,029h,03ah	;9e54   PSET(119,104):
	defb 091h,023h,012h,02ch,022h,0e4h,0deh,093h,098h,0deh,022h	;9e5d   PRINT#1,"と゛うく゛"
	defb 000h
l2210_fin:
;     Objetos
l2220:	defw l2220_fin,2220		;9e69   2220
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,057h,0f2h,012h,03ah	;9e6d   FOR I=0 TO W-1:
	defb 0c2h,028h,00fh,073h,02ch,049h,0f3h,01ah,0f1h,00fh,075h,029h,03ah	;9e79   PSET(115,I*9+117):
	defb 091h,023h,012h,02ch,042h,024h,028h,049h,056h,028h,049h,029h,029h,03ah	;9e86   PRINT#1,B$(IV(I)):
	defb 083h	;9e94   NEXT
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;9e96   2230
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;9e9a   SETPAGE,0
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;9ea2   2240
	defb 08eh	;9ea6   RETURN
	defb 000h
l2240_fin:

; El triangulo de "sigue": espera y sube el texto un renglon
l2250:	defw l2250_fin,2250		;9ea8   2250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0cch,0deh,0ddh,0bch,0aeh,0b3h,020h,0c9h,020h	;9eac   '●●●●●●●●●   フ゛ンショウ ノ スクロール
	defb 0bdh,0b8h,0dbh,0b0h,0d9h	;9ec4
	defb 000h
l2250_fin:
l2260:	defw l2260_fin,2260		;9eca   2260
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9ece   IF INKEY$<>"" THEN
	defb 020h,00eh,0d4h,008h,020h	;9ed7    2260 
	defb 03ah,0a1h,020h,0b3h,0c7h,020h,012h,02ch,028h,00fh,079h,02ch,00fh,0c1h,029h,02ch,00fh,00ah	;9edc   ELSE PUTSPRITE 1,(121,193),10
	defb 000h
l2260_fin:
l2270:	defw l2270_fin,2270		;9eef   2270
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h	;9ef3   IF STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9f0b
	defb 020h,00eh,0e8h,008h,020h	;9f17    2280 
	defb 03ah,0a1h,020h,00eh,0deh,008h	;9f1c   ELSE 2270
	defb 000h
l2270_fin:
l2280:	defw l2280_fin,2280		;9f23   2280
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;9f27   PUTSPRITE 1,(0,215)
	defb 000h
l2280_fin:
l2290:	defw l2290_fin,2290		;9f33   2290
	defb 0d6h,028h,00fh,016h,02ch,00fh,0afh,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,016h	;9f37   COPY(22,175)-(249,199),0 TO (22,165),2
	defb 02ch,00fh,0a5h,029h,02ch,013h	;9f4f
	defb 000h
l2290_fin:
l2300:	defw l2300_fin,2300		;9f56   2300
	defb 0d6h,028h,00fh,016h,02ch,00fh,0a5h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,016h	;9f5a   COPY(22,165)-(249,199),2 TO (22,165),0:
	defb 02ch,00fh,0a5h,029h,02ch,011h,03ah	;9f72
	defb 08eh	;9f79   RETURN
	defb 000h
l2300_fin:

; Un respiro entre movimientos del cursor
l2310:	defw l2310_fin,2310		;9f7b   2310   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,04fh,055h,04eh,044h	;9f7f   '●●●●●●●●●   SOUND
	defb 000h
l2310_fin:
l2320:	defw l2320_fin,2320		;9f94   2320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;9f98   FOR I=1 TO 15:
	defb 083h,03ah	;9fa3   NEXT:
	defb 08eh	;9fa5   RETURN
	defb 000h
l2320_fin:

; La musica se va apagando y se para
l2330:	defw l2330_fin,2330		;9fa7   2330
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,030h,029h	;9fab   _MGSND(4,128,48)
	defb 000h
l2330_fin:
l2340:	defw l2340_fin,2340		;9fbb   2340
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,090h,001h,03ah	;9fbf   FOR I=1 TO 400:
	defb 083h,03ah	;9fcb   NEXT:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;9fcd   _CLRSD:
	defb 08eh	;9fd4   RETURN
	defb 000h
l2340_fin:

; Los ocho hechizos
l2350:	defw l2350_fin,2350		;9fd6   2350   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,044h,041h,054h,041h,020h,050h,04fh,04fh,04ch	;9fda   '●●●●●●●●●   DATA POOL 1
	defb 020h,031h	;9ff2
	defb 000h
l2350_fin:
l2360:	defw l2360_fin,2360		;9ff5   2360
	defb 084h,020h,0ceh,0deh,0bbh,0deh,0d1h,02ch,0b9h,0deh,0dbh,0d1h,02ch,0cah,0dfh,0d7h,0d1h,0d8h,0b1h,02ch,0bbh,0d9h,0bdh,0c4h	;9ff9   DATA ホ゛サ゛ム,ケ゛ロム,ハ゜ラムリア,サルスト,レリンク゛,ホ゛サ゛リアム,ケ゛ロリアム,タキオミリア
	defb 02ch,0dah,0d8h,0ddh,0b8h,0deh,02ch,0ceh,0deh,0bbh,0deh,0d8h,0b1h,0d1h,02ch,0b9h,0deh,0dbh,0d8h,0b1h,0d1h,02ch,0c0h,0b7h	;a011
	defb 0b5h,0d0h,0d8h,0b1h	;a029
	defb 000h
l2360_fin:
;     Bozam
;     Gerom
;     Paramuria
;     Sarusuto
;     Rering
;     Bozariam
;     Geroriam
;     Takiomiria

; El nivel que hay que pasar para saber cada uno
l2370:	defw l2370_fin,2370		;a02e   2370
	defb 084h,020h,031h,02ch,033h,02ch,035h,02ch,038h,02ch,031h,033h,02ch,031h,036h,02ch,032h,030h,02ch,032h,034h	;a032   DATA 1,3,5,8,13,16,20,24
	defb 000h
l2370_fin:

; Los MP que cuesta cada uno
l2380:	defw l2380_fin,2380		;a048   2380
	defb 084h,020h,033h,02ch,032h,02ch,034h,02ch,038h,02ch,031h,032h,02ch,031h,036h,02ch,031h,036h,02ch,031h,038h	;a04c   DATA 3,2,4,8,12,16,16,18
	defb 000h
l2380_fin:

; Los siete objetos
l2390:	defw l2390_fin,2390		;a062   2390
	defb 084h,020h,0f4h,098h,09fh,093h,02ch,0efh,097h,0f3h,0e9h,02ch,09ah,093h,09dh,092h,02ch,0dch,0b2h,0ddh,02ch,0efh,0eeh,093h	;a066   DATA やくそう,まきもの,こうすい,ワイン,まほうのたま,もんしょう,かみのかか゛み
	defb 0e9h,0e0h,0efh,02ch,0f3h,0fdh,09ch,08eh,093h,02ch,096h,0f0h,0e9h,096h,096h,0deh,0f0h	;a07e
	defb 000h
l2390_fin:
;     Hierba
;     Pergamino
;     Perfume
;     Vino
;     Orbe magico
;     Emblema
;     Espejo divino

; Empieza una pelea: calla la musica, destellos en los marcos y ventana en negro
l2400:	defw l2400_fin,2400		;a090   2400
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,0cah,0deh,0c4h,0d9h,0d3h,0b0h,0c4h,0deh	;a094   '●●●●     ハ゛トルモート゛
	defb 000h
l2400_fin:
l2410:	defw l2410_fin,2410		;a0a9   2410
	defb 042h,054h,0efh,012h	;a0ad   BT=1
	defb 000h
l2410_fin:
l2420:	defw l2420_fin,2420		;a0b2   2420
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,030h,029h	;a0b6   _MGSND(4,128,48)
	defb 000h
l2420_fin:
l2430:	defw l2430_fin,2430		;a0c6   2430
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;a0ca   FOR I=1 TO 7:
	defb 0bdh,0efh,028h,00fh,00ah,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;a0d4   COLOR=(10,7,7,7):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,018h,02ch,018h,02ch,011h,029h	;a0e1   COLOR=(15,7,7,0)
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;a0ee   2440
	defb 0bdh,0efh,028h,00fh,00ah,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;a0f2   COLOR=(10,7,7,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;a0ff   COLOR=(15,7,7,7):
	defb 083h	;a10c   NEXT
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;a10e   2450
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,015h,03ah	;a112   FOR I=2 TO 4:
	defb 0b3h,0c7h,020h,049h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;a11c   PUTSPRITE I,(0,215):
	defb 083h	;a128   NEXT
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;a12a   2460
	defb 0afh,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,02ch,042h,046h	;a12e   LINE(26,26)-(137,137),0,BF
	defb 000h
l2460_fin:

; La zona: tres franjas de arriba abajo, partidas en dos por la mitad del mapa
l2470:	defw l2470_fin,2470		;a144   2470
	defb 08bh,020h,04eh,0f0h,00fh,019h,020h,0dah	;a148   IF N<25 THEN
	defb 020h,041h,0efh,012h,020h	;a150    A=1 
	defb 03ah,0a1h,020h,041h,0efh,011h	;a155   ELSE A=0
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;a15c   2480
	defb 08bh,020h,04dh,0f0h,00fh,013h,020h,0dah	;a160   IF M<19 THEN
	defb 020h,051h,0efh,016h,0f1h,041h,03ah	;a168    Q=5+A:
	defb 089h,020h,00eh,0ceh,009h	;a16f   GOTO 2510
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;a175   2490
	defb 08bh,020h,04dh,0f0h,00fh,021h,020h,0dah	;a179   IF M<33 THEN
	defb 020h,051h,0efh,014h,0f1h,041h,03ah	;a181    Q=3+A:
	defb 089h,020h,00eh,0ceh,009h	;a188   GOTO 2510
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;a18e   2500
	defb 051h,0efh,012h,0f1h,041h	;a192   Q=1+A
	defb 000h
l2500_fin:

; Al azar, que monstruo de los de la zona
l2510:	defw l2510_fin,2510		;a198   2510
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0bch,0adh,0c2h,0b9h	;a19c   '●●●●●●●●●●●   テキ シュツケ゛ン
	defb 0deh,0ddh	;a1b4
	defb 000h
l2510_fin:
l2520:	defw l2520_fin,2520		;a1b7   2520
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a1bb   A=RND(-TIME):
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,015h,0f1h,012h,029h	;a1c4   A=INT(RND(1)*4+1)
	defb 000h
l2520_fin:
l2530:	defw l2530_fin,2530		;a1d4   2530
	defb 03ah,08fh,0e6h,083h,083h,083h,083h,020h,020h,04ch,041h,04eh,044h	;a1d8   '♦♦♦♦  LAND
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;a1e6   2540
	defb 095h,020h,051h,020h,089h,020h,00eh,0f6h,009h,02ch,00eh,000h,00ah,02ch,00eh,014h,00ah,02ch,00eh,01eh,00ah,02ch,00eh,032h	;a1ea   ON Q GOTO 2550,2560,2580,2590,2610,2620
	defb 00ah,02ch,00eh,03ch,00ah	;a202
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;a208   2550
	defb 08ch,020h,00eh,0c2h,010h,03ah	;a20c   RESTORE 4290:
	defb 08bh,020h,041h,0efh,012h,020h,0dah	;a212   IF A=1 THEN
	defb 020h,051h,0efh,013h,03ah	;a219    Q=2:
	defb 089h,020h,00eh,050h,00ah,020h	;a21e   GOTO 2640 
	defb 03ah,0a1h,020h,051h,0efh,012h,03ah	;a224   ELSE Q=1:
	defb 089h,020h,00eh,050h,00ah	;a22b   GOTO 2640
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;a231   2560
	defb 08ch,020h,00eh,0cch,010h,03ah	;a235   RESTORE 4300:
	defb 08bh,020h,041h,0efh,012h,020h,0f7h,020h,041h,0efh,014h,020h,0dah	;a23b   IF A=1 OR A=3 THEN
	defb 020h,051h,0efh,012h,03ah	;a248    Q=1:
	defb 089h,020h,00eh,050h,00ah	;a24d   GOTO 2640
	defb 000h
l2560_fin:
l2570:	defw l2570_fin,2570		;a253   2570
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;a257   IF A=2 THEN
	defb 020h,051h,0efh,013h,03ah	;a25e    Q=2:
	defb 089h,020h,00eh,050h,00ah,020h	;a263   GOTO 2640 
	defb 03ah,0a1h,020h,051h,0efh,014h,03ah	;a269   ELSE Q=3:
	defb 089h,020h,00eh,050h,00ah	;a270   GOTO 2640
	defb 000h
l2570_fin:

; Zona 3: los cuatro del renglon, por igual
l2580:	defw l2580_fin,2580		;a276   2580
	defb 08ch,020h,00eh,0d6h,010h,03ah	;a27a   RESTORE 4310:
	defb 051h,0efh,041h,03ah	;a280   Q=A:
	defb 089h,020h,00eh,050h,00ah	;a284   GOTO 2640
	defb 000h
l2580_fin:

; Zona 4: con agua al lado sale siempre el pez tigre
l2590:	defw l2590_fin,2590		;a28a   2590
	defb 08ch,020h,00eh,0e0h,010h,03ah	;a28e   RESTORE 4320:
	defb 08bh,020h,0ffh,097h,028h,058h,059h,0f1h,012h,029h,0efh,015h,020h,0f7h,020h,0ffh,097h,028h,058h,059h,0f2h,012h,029h,0efh	;a294   IF PEEK(XY+1)=4 OR PEEK(XY-1)=4 OR PEEK(XY-50)=4 OR PEEK(XY+50)=4 THEN
	defb 015h,020h,0f7h,020h,0ffh,097h,028h,058h,059h,0f2h,00fh,032h,029h,0efh,015h,020h,0f7h,020h,0ffh,097h,028h,058h,059h,0f1h	;a2ac
	defb 00fh,032h,029h,0efh,015h,020h,0dah	;a2c4
	defb 020h,051h,0efh,014h,03ah	;a2cb    Q=3:
	defb 089h,020h,00eh,050h,00ah	;a2d0   GOTO 2640
	defb 000h
l2590_fin:
l2600:	defw l2600_fin,2600		;a2d6   2600
	defb 08bh,020h,041h,0f0h,014h,020h,0dah	;a2da   IF A<3 THEN
	defb 020h,051h,0efh,012h,03ah	;a2e1    Q=1:
	defb 089h,020h,00eh,050h,00ah,020h	;a2e6   GOTO 2640 
	defb 03ah,0a1h,020h,051h,0efh,013h,03ah	;a2ec   ELSE Q=2:
	defb 089h,020h,00eh,050h,00ah	;a2f3   GOTO 2640
	defb 000h
l2600_fin:

; Zonas 5 y 6: los cuatro del renglon, por igual
l2610:	defw l2610_fin,2610		;a2f9   2610
	defb 08ch,020h,00eh,0eah,010h,03ah	;a2fd   RESTORE 4330:
	defb 051h,0efh,041h,03ah	;a303   Q=A:
	defb 089h,020h,00eh,050h,00ah	;a307   GOTO 2640
	defb 000h
l2610_fin:
l2620:	defw l2620_fin,2620		;a30d   2620
	defb 08ch,020h,00eh,0f4h,010h,03ah	;a311   RESTORE 4340:
	defb 051h,0efh,041h,03ah	;a317   Q=A:
	defb 089h,020h,00eh,050h,00ah	;a31b   GOTO 2640
	defb 000h
l2620_fin:

; Los datos del monstruo: X, Y y tamanio del dibujo, nombre y A(1) a A(9): HP, ataque, defensa, rapidez, % de huir, % de aguantar un hechizo, hechizo, dinero y experiencia
l2630:	defw l2630_fin,2630		;a321   2630   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0beh,0afh,0c4h,0b1h	;a325   '●●●●●●●●●●●   テキ セットアッフ゜
	defb 0afh,0cch,0dfh	;a33d
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;a341   2640
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;a345   FOR I=1 TO Q:
	defb 087h,020h,058h,02ch,059h,02ch,056h,02ch,04dh,024h,02ch,041h,028h,012h,029h,02ch,041h,028h,013h,029h,02ch,041h,028h,014h	;a34f   READ X,Y,V,M$,A(1),A(2),A(3),A(4),A(5),A(6),A(7),A(8),A(9):
	defb 029h,02ch,041h,028h,015h,029h,02ch,041h,028h,016h,029h,02ch,041h,028h,017h,029h,02ch,041h,028h,018h,029h,02ch,041h,028h	;a367
	defb 019h,029h,02ch,041h,028h,01ah,029h,03ah	;a37f
	defb 083h	;a387   NEXT
	defb 000h
l2640_fin:

; Lo pinta: 48 x 26 puntos los pequenios y 48 x 52 los grandes
l2650:	defw l2650_fin,2650		;a389   2650
	defb 08bh,020h,056h,0efh,012h,020h,0dah	;a38d   IF V=1 THEN
	defb 020h,0d6h,028h,058h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,02fh,02ch,059h,0f1h,00fh,019h,029h,02ch,014h,020h,0d9h,020h	;a394    COPY(X,Y)-(X+47,Y+25),3 TO (57,68),0:
	defb 028h,00fh,039h,02ch,00fh,044h,029h,02ch,011h,03ah	;a3ac
	defb 089h,020h,00eh,06eh,00ah	;a3b6   GOTO 2670
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;a3bc   2660
	defb 0d6h,028h,058h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,02fh,02ch,059h,0f1h,00fh,033h,029h,02ch,014h,020h,0d9h,020h,028h	;a3c0   COPY(X,Y)-(X+47,Y+51),3 TO (57,55),0
	defb 00fh,039h,02ch,00fh,037h,029h,02ch,011h	;a3d8
	defb 000h
l2660_fin:

; Musica 6, copia del dibujo en la pagina 2 y "ha aparecido"
l2670:	defw l2670_fin,2670		;a3e1   2670
	defb 05fh,053h,04fh,055h,054h,028h,017h,029h	;a3e5   _SOUT(6)
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;a3ee   2680
	defb 0d6h,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,020h,0d9h,020h,028h,00fh,039h	;a3f2   COPY(57,55)-(104,106),0 TO (57,55),2
	defb 02ch,00fh,037h,029h,02ch,013h	;a40a
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;a411   2690
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a415   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,096h,0deh,020h,091h,0f7h,0fch,0fah,0e0h,021h,022h	;a41e   PRINT#1,M$+"か゛ あらわれた!"
	defb 000h
l2690_fin:
;     ha aparecido!

; Nadie dormido (SW el, WS yo), nadie sellado (SE, ES), ataque normal (ST) y sin refuerzo (TK)
l2700:	defw l2700_fin,2700		;a431   2700
	defb 053h,057h,0efh,011h,03ah	;a435   SW=0:
	defb 053h,045h,0efh,011h,03ah	;a43a   SE=0:
	defb 053h,054h,0efh,048h,050h,028h,016h,029h,03ah	;a43f   ST=HP(5):
	defb 057h,053h,0efh,011h,03ah	;a448   WS=0:
	defb 045h,053h,0efh,011h,03ah	;a44d   ES=0:
	defb 054h,04bh,0efh,011h	;a452   TK=0
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;a457   2710
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;a45b   FOR I=1 TO 200:
	defb 083h,03ah	;a466   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0afh,029h,02ch,011h,02ch,042h,046h	;a468   LINE(11,161)-(249,175),0,BF
	defb 000h
l2710_fin:

; Si el heroe duerme, cada turno despierta una vez de cada tres
l2720:	defw l2720_fin,2720		;a47e   2720
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a482   A=RND(-TIME):
	defb 08bh,020h,057h,053h,0efh,011h,020h,0dah	;a48b   IF WS=0 THEN
	defb 020h,00eh,0c8h,00ah	;a493    2760
	defb 000h
l2720_fin:
l2730:	defw l2730_fin,2730		;a498   2730
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;a49c   A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;a4ac   IF A=2 THEN
	defb 020h,00eh,0b4h,00ah,020h	;a4b3    2740 
	defb 03ah,0a1h,020h,00eh,0beh,00ah	;a4b8   ELSE 2750
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;a4bf   2740
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a4c3   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0f2h,086h,020h,09bh,0efh,09ch,0e0h,021h,022h,03ah	;a4cc   PRINT#1,NA$+"は めを さました!":
	defb 057h,053h,0efh,011h,03ah	;a4e1   WS=0:
	defb 089h,020h,00eh,030h,00ch	;a4e6   GOTO 3120
	defb 000h
l2740_fin:
;     se ha despertado!
l2750:	defw l2750_fin,2750		;a4ec   2750
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a4f0   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;a4f9   PRINT#1,NA$+"は ねむっている。":
	defb 089h,020h,00eh,030h,00ch	;a50d   GOTO 3120
	defb 000h
l2750_fin:
;     esta durmiendo.

; El menu de pelea: luchar, hechizo, objeto y huir
l2760:	defw l2760_fin,2760		;a513   2760
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a517   IF INKEY$<>"" THEN
	defb 020h,00eh,0c8h,00ah	;a520    2760
	defb 000h
l2760_fin:
l2770:	defw l2770_fin,2770		;a525   2770
	defb 0d6h,028h,00fh,05ah,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,03bh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;a529   COPY(90,7)-(153,59),0 TO (160,48),2
	defb 00fh,030h,029h,02ch,013h	;a541
	defb 000h
l2770_fin:
l2780:	defw l2780_fin,2780		;a547   2780
	defb 0d6h,028h,00fh,080h,02ch,00fh,032h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,066h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,05ah	;a54b   COPY(128,50)-(191,102),1 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;a563
	defb 000h
l2780_fin:

; Elige
l2790:	defw l2790_fin,2790		;a569   2790
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,00fh,013h,029h,02ch,00fh,00ah,03ah	;a56d   PUTSPRITE 0,(96,19),10:
	defb 059h,0efh,00fh,013h,03ah	;a57d   Y=19:
	defb 051h,0efh,012h	;a582   Q=1
	defb 000h
l2790_fin:
l2800:	defw l2800_fin,2800		;a586   2800
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;a58a   FOR I=1 TO 50:
	defb 083h	;a595   NEXT
	defb 000h
l2800_fin:
l2810:	defw l2810_fin,2810		;a597   2810
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;a59b   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;a5ab   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;a5b2    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,02ch,00bh,020h	;a5c4    2860 
	defb 03ah,0a1h,020h,00eh,0fah,00ah	;a5c9   ELSE 2810
	defb 000h
l2810_fin:
l2820:	defw l2820_fin,2820		;a5d0   2820
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;a5d4   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;a5e1    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;a5e8   Y=Y-9:
	defb 089h,020h,00eh,022h,00bh	;a5ee   GOTO 2850
	defb 000h
l2820_fin:
l2830:	defw l2830_fin,2830		;a5f4   2830
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,015h,020h,0dah	;a5f8   IF S=5 AND Q<4 THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;a605    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,03ah	;a60c   Y=Y+9:
	defb 089h,020h,00eh,022h,00bh	;a612   GOTO 2850
	defb 000h
l2830_fin:
l2840:	defw l2840_fin,2840		;a618   2840
	defb 089h,020h,00eh,0fah,00ah	;a61c   GOTO 2810
	defb 000h
l2840_fin:
l2850:	defw l2850_fin,2850		;a622   2850
	defb 08dh,020h,00eh,010h,009h,03ah	;a626   GOSUB 2320:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,03ah	;a62c   PUTSPRITE 0,(96,Y):
	defb 089h,020h,00eh,0fah,00ah	;a638   GOTO 2810
	defb 000h
l2850_fin:

; A lo que se haya elegido
l2860:	defw l2860_fin,2860		;a63e   2860
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;a642   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,064h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;a64e   COPY(160,48)-(223,100),2 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;a666
	defb 000h
l2860_fin:
l2870:	defw l2870_fin,2870		;a66c   2870
	defb 095h,020h,051h,020h,089h,020h,00eh,0e0h,00bh,02ch,00eh,016h,003h,02ch,00eh,01eh,005h,02ch,00eh,040h,00bh	;a670   ON Q GOTO 3040,790,1310,2880
	defb 000h
l2870_fin:

; Huir: si el heroe es mas rapido falla una de cada cuatro; si no, dos de cada tres. Dormido el enemigo, sale siempre
l2880:	defw l2880_fin,2880		;a686   2880
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c6h,0b9h,0deh,0d9h	;a68a   '●●●●●●●●●●●   ニケ゛ル
	defb 000h
l2880_fin:
l2890:	defw l2890_fin,2890		;a6a0   2890
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a6a4   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e6h,099h,0deh,0e0h,0deh,09ch,0e0h,021h,022h	;a6ad   PRINT#1,NA$+"は にけ゛た゛した!"
	defb 000h
l2890_fin:
;     huye!
l2900:	defw l2900_fin,2900		;a6c2   2900
	defb 05fh,053h,04fh,055h,054h,028h,00fh,015h,029h	;a6c6   _SOUT(21)
	defb 000h
l2900_fin:
l2910:	defw l2910_fin,2910		;a6d0   2910
	defb 08bh,020h,053h,057h,020h,0dah	;a6d4   IF SW THEN
	defb 020h,00eh,07ch,00bh	;a6da    2940
	defb 000h
l2910_fin:
l2920:	defw l2920_fin,2920		;a6df   2920
	defb 08bh,020h,048h,050h,028h,015h,029h,0eeh,041h,028h,015h,029h,020h,0dah	;a6e3   IF HP(4)>A(4) THEN
	defb 020h,053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,015h,0f1h,012h,029h,03ah	;a6f1    S=INT(RND(1)*4+1):
	defb 08bh,020h,053h,0efh,013h,020h,0dah	;a702   IF S=2 THEN
	defb 020h,00eh,090h,00bh,020h	;a709    2960 
	defb 03ah,0a1h,020h,00eh,07ch,00bh	;a70e   ELSE 2940
	defb 000h
l2920_fin:
l2930:	defw l2930_fin,2930		;a715   2930
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;a719   S=INT(RND(1)*3+1):
	defb 08bh,020h,053h,0efh,013h,020h,0dah	;a729   IF S=2 THEN
	defb 020h,00eh,07ch,00bh,020h	;a730    2940 
	defb 03ah,0a1h,020h,00eh,090h,00bh	;a735   ELSE 2960
	defb 000h
l2930_fin:

; Lo consigue
l2940:	defw l2940_fin,2940		;a73c   2940
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h,03ah	;a740   LINE(57,55)-(104,106),0,BF:
	defb 08dh,020h,00eh,01ah,009h	;a756   GOSUB 2330
	defb 000h
l2940_fin:
l2950:	defw l2950_fin,2950		;a75c   2950
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;a760   LINE(11,161)-(249,199),0,BF:
	defb 05fh,053h,04fh,055h,054h,028h,014h,029h,03ah	;a776   _SOUT(3):
	defb 089h,020h,00eh,054h,010h	;a77f   GOTO 4180
	defb 000h
l2950_fin:

; "Pero te ha cerrado el paso"
l2960:	defw l2960_fin,2960		;a785   2960
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a789   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0efh,0fch,0f8h,09ah,0efh,0fah,0e0h,021h,022h	;a792   PRINT#1,"しかし まわりこまれた!"
	defb 000h
l2960_fin:
;     Pero le han cerrado el paso!
l2970:	defw l2970_fin,2970		;a7a5   2970
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;a7a9   FOR I=1 TO 200:
	defb 083h,03ah	;a7b4   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;a7b6   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,010h,00eh	;a7cc   GOTO 3600
	defb 000h
l2970_fin:

; Gerom: de 8 a 19 de danio
l2980:	defw l2980_fin,2980		;a7d2   2980   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0bah,0b3h	;a7d6   '●●●●●●●●●●   シ゛ュモン コウカ
	defb 0b6h	;a7ee
	defb 000h
l2980_fin:
l2990:	defw l2990_fin,2990		;a7f0   2990
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ch,0f1h,019h,029h,03ah	;a7f4   D=INT(RND(1)*12+8):
	defb 08eh,020h,00eh,062h,00ch	;a805   RETURN 3170
	defb 000h
l2990_fin:

; Paramuria: lo duerme
l3000:	defw l3000_fin,3000		;a80b   3000
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a80f   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,086h,020h,0e8h,0f1h,0f7h,09eh,0e0h,021h,022h,03ah	;a818   PRINT#1,M$+"を ねむらせた!":
	defb 053h,057h,0efh,012h,03ah	;a82a   SW=1:
	defb 08eh	;a82f   RETURN
	defb 000h
l3000_fin:
;     se ha dormido!

; Sarusuto: le sella los hechizos
l3010:	defw l3010_fin,3010		;a831   3010
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a835   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,0ech,093h,09ch,0deh,09ah,0f2h,0e0h	;a83e   PRINT#1,M$+"の し゛ゅもんを ふうし゛こめた!":
	defb 021h,022h,03ah	;a856
	defb 053h,045h,0efh,012h,03ah	;a859   SE=1:
	defb 08eh	;a85e   RETURN
	defb 000h
l3010_fin:
;     se ha quedado sin hechizos!

; Geroriam: de 41 a 68 de danio
l3020:	defw l3020_fin,3020		;a860   3020
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01ch,0f1h,00fh,029h,029h,03ah	;a864   D=INT(RND(1)*28+41):
	defb 08eh,020h,00eh,062h,00ch	;a876   RETURN 3170
	defb 000h
l3020_fin:

; Takiomiria: el ataque de uno por 1,2
l3030:	defw l3030_fin,3030		;a87c   3030
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a880   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0f8h,08eh,098h,096h,0deh,020h,091h,096h	;a889   PRINT#1,NA$+"の こうけ゛きりょくか゛ あか゛った!":
	defb 0deh,08fh,0e0h,021h,022h,03ah	;a8a1
	defb 053h,054h,0efh,048h,050h,028h,016h,029h,0f3h,01dh,041h,012h,000h,000h,03ah	;a8a7   ST=HP(5)*1.2:
	defb 08eh	;a8b6   RETURN
	defb 000h
l3030_fin:
;     tiene mas fuerza de ataque!

; Luchar
l3040:	defw l3040_fin,3040		;a8b8   3040
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c0h,0c0h,0b6h,0b3h	;a8bc   '●●●●●●●●●●   タタカウ
	defb 000h
l3040_fin:
l3050:	defw l3050_fin,3050		;a8d1   3050
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a8d5   A=RND(-TIME):
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a8de   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;a8e7   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3050_fin:
;     ataca!
l3060:	defw l3060_fin,3060		;a8fa   3060
	defb 05fh,053h,04fh,055h,054h,028h,00fh,018h,029h	;a8fe   _SOUT(24)
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;a908   3070
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a90c   FOR I=1 TO 100:
	defb 083h	;a917   NEXT
	defb 000h
l3070_fin:

; Falla una de cada veinte si se es mas rapido, y una de cada diez si no
l3080:	defw l3080_fin,3080		;a919   3080
	defb 08bh,020h,048h,050h,028h,015h,029h,0eeh,041h,028h,015h,029h,020h,0dah	;a91d   IF HP(4)>A(4) THEN
	defb 020h,053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;a92b    S=INT(RND(1)*20+1):
	defb 08bh,020h,053h,0efh,00fh,00ah,020h,0dah	;a93d   IF S=10 THEN
	defb 020h,00eh,01ch,00ch,020h	;a945    3100 
	defb 03ah,0a1h,020h,00eh,03ah,00ch	;a94a   ELSE 3130
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;a951   3090
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;a955   S=INT(RND(1)*10+1):
	defb 08bh,020h,053h,0efh,016h,020h,0dah	;a966   IF S=5 THEN
	defb 020h,00eh,01ch,00ch,020h	;a96d    3100 
	defb 03ah,0a1h,020h,00eh,03ah,00ch	;a972   ELSE 3130
	defb 000h
l3090_fin:

; Fallo
l3100:	defw l3100_fin,3100		;a979   3100
	defb 05fh,053h,04fh,055h,054h,028h,00fh,014h,029h	;a97d   _SOUT(20)
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;a987   3110
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;a98b   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0d0h,0bdh,021h,022h,03ah	;a994   PRINT#1,"ミス!":
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;a99e   PSET(22,185):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0c0h,0deh,0d2h,0b0h,0bch,0deh,086h,020h,093h,099h,0e5h,092h,021h,022h	;a9a7   PRINT#1,M$+"は タ゛メーシ゛を うけない!"
	defb 000h
l3110_fin:
;     Falla!
;     no recibe danio!
l3120:	defw l3120_fin,3120		;a9c0   3120
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;a9c4   FOR I=1 TO 200:
	defb 083h,03ah	;a9cf   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;a9d1   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,010h,00eh	;a9e7   GOTO 3600
	defb 000h
l3120_fin:

; El danio: (ataque + rapidez) / 1,5, entre 1,0 a 1,4 al azar, menos la defensa y 1,4 veces la rapidez del otro. Si no llega a 1, de 2 a nivel + 1
l3130:	defw l3130_fin,3130		;a9ed   3130
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,0f4h,00fh,00ah	;a9f1   A=INT(RND(1)*5+10)/10
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;aa05   3140
	defb 044h,0efh,0ffh,085h,028h,028h,028h,053h,054h,0f1h,048h,050h,028h,015h,029h,029h,0f4h,01dh,041h,015h,000h,000h,029h,0f4h	;aa09   D=INT(((ST+HP(4))/1.5)/A-(A(3)+A(4)*1.4))
	defb 041h,0f2h,028h,041h,028h,014h,029h,0f1h,041h,028h,015h,029h,0f3h,01dh,041h,014h,000h,000h,029h,029h	;aa21
	defb 000h
l3140_fin:

; Un aniadido al danio segun el nivel que se quedo en comentario
l3150:	defw l3150_fin,3150		;aa36   3150
	defb 03ah,08fh,0e6h,041h,03dh,049h,04eh,054h,028h,052h,04eh,044h,028h,031h,029h,02ah,048h,050h,028h,030h,029h,029h,03ah,044h	;aa3a   'A=INT(RND(1)*HP(0)):D=D+A
	defb 03dh,044h,02bh,041h	;aa52
	defb 000h
l3150_fin:

; El danio: (ataque + rapidez) / 1,5, entre 1,0 a 1,4 al azar, menos la defensa y 1,4 veces la rapidez del otro. Si no llega a 1, de 2 a nivel + 1
l3160:	defw l3160_fin,3160		;aa57   3160
	defb 08bh,020h,044h,0f0h,012h,020h,0dah	;aa5b   IF D<1 THEN
	defb 020h,044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,048h,050h,028h,011h,029h,0f1h,013h,029h	;aa62    D=INT(RND(1)*HP(0)+2)
	defb 000h
l3160_fin:

; Lo dice y el monstruo parpadea cuatro veces
l3170:	defw l3170_fin,3170		;aa77   3170
	defb 05fh,053h,04fh,055h,054h,028h,00fh,010h,029h	;aa7b   _SOUT(16)
	defb 000h
l3170_fin:
l3180:	defw l3180_fin,3180		;aa85   3180
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;aa89   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e6h,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,044h,029h,02ch,013h,02ch,014h	;aa92   PRINT#1,M$+"に "+MID$(STR$(D),2,3)+"のタ゛メーシ゛!"
	defb 029h,0f1h,022h,0e9h,0c0h,0deh,0d2h,0b0h,0bch,0deh,021h,022h	;aaaa
	defb 000h
l3180_fin:
;     (particula: a)
;     de danio!
l3190:	defw l3190_fin,3190		;aab7   3190
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,015h,03ah	;aabb   FOR I=1 TO 4:
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h,03ah	;aac5   LINE(57,55)-(104,106),0,BF:
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;aadb   FOR J=1 TO 15:
	defb 083h	;aae6   NEXT
	defb 000h
l3190_fin:
l3200:	defw l3200_fin,3200		;aae8   3200
	defb 0d6h,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,039h	;aaec   COPY(57,55)-(104,106),2 TO (57,55),0:
	defb 02ch,00fh,037h,029h,02ch,011h,03ah	;ab04
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;ab0b   FOR J=1 TO 15:
	defb 083h,020h,04ah,02ch,049h	;ab16   NEXT J,I
	defb 000h
l3200_fin:
l3210:	defw l3210_fin,3210		;ab1c   3210
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;ab20   FOR I=1 TO 100:
	defb 083h,03ah	;ab2b   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;ab2d   LINE(11,161)-(249,199),0,BF
	defb 000h
l3210_fin:

; Le quita los HP
l3220:	defw l3220_fin,3220		;ab43   3220
	defb 041h,028h,012h,029h,0efh,041h,028h,012h,029h,0f2h,044h,03ah	;ab47   A(1)=A(1)-D:
	defb 08bh,020h,041h,028h,012h,029h,0f0h,012h,020h,0dah	;ab53   IF A(1)<1 THEN
	defb 020h,00eh,09eh,00ch,020h	;ab5d    3230 
	defb 03ah,0a1h,020h,00eh,010h,00eh	;ab62   ELSE 3600
	defb 000h
l3220_fin:

; Muerto: dice la experiencia y el dinero, que va entre 1 y 1,4 veces lo apuntado
l3230:	defw l3230_fin,3230		;ab69   3230
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h,03ah	;ab6d   LINE(57,55)-(104,106),0,BF:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;ab83   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,086h,020h,0e0h,095h,09ch,0e0h,021h,022h	;ab8c   PRINT#1,M$+"を たおした!"
	defb 000h
l3230_fin:
;     vencido!
l3240:	defw l3240_fin,3240		;ab9d   3240
	defb 08dh,020h,00eh,01ah,009h,03ah	;aba1   GOSUB 2330:
	defb 05fh,053h,04fh,055h,054h,028h,014h,029h	;aba7   _SOUT(3)
	defb 000h
l3240_fin:
l3245:	defw l3245_fin,3245		;abb0   3245
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,0f4h,00fh,00ah,03ah	;abb4   A=INT(RND(1)*5+10)/10:
	defb 041h,028h,019h,029h,0efh,0ffh,085h,028h,041h,028h,019h,029h,0f3h,041h,029h	;abc8   A(8)=INT(A(8)*A)
	defb 000h
l3245_fin:
l3250:	defw l3250_fin,3250		;abd8   3250
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;abdc   PSET(22,175):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,028h,01ah,029h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,0ceh,0dfh	;abe5   PRINT#1,MID$(STR$(A(9)),2,3)+"ホ゜イント の けいけんちを かくとく!"
	defb 0b2h,0ddh,0c4h,020h,0e9h,020h,099h,092h,099h,0fdh,0e1h,086h,020h,096h,098h,0e4h,098h,021h,022h	;abfd
	defb 000h
l3250_fin:
;     puntos de experiencia ganados.
l3260:	defw l3260_fin,3260		;ac11   3260
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;ac15   PSET(22,185):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,028h,019h,029h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,0bah,0deh	;ac1e   PRINT#1,MID$(STR$(A(8)),2,3)+"コ゛ールト゛を てにいれた!"
	defb 0b0h,0d9h,0c4h,0deh,086h,020h,0e3h,0e6h,092h,0fah,0e0h,021h,022h	;ac36
	defb 000h
l3260_fin:
;     monedas ganadas.

; Los suma; con nivel 30 la experiencia ya no
l3270:	defw l3270_fin,3270		;ac44   3270
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f1h,041h,028h,019h,029h	;ac48   HP(9)=HP(9)+A(8)
	defb 000h
l3270_fin:
l3280:	defw l3280_fin,3280		;ac59   3280
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;ac5d   PSET(210,101):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h,029h,02ch,013h,02ch,016h,029h	;ac66   PRINT#1,MID$(STR$(HP(9)),2,5)
	defb 000h
l3280_fin:
l3290:	defw l3290_fin,3290		;ac7c   3290
	defb 08bh,020h,048h,050h,028h,011h,029h,0efh,00fh,01eh,020h,0dah	;ac80   IF HP(0)=30 THEN
	defb 020h,00eh,002h,00dh	;ac8c    3330
	defb 000h
l3290_fin:
l3300:	defw l3300_fin,3300		;ac91   3300
	defb 048h,050h,028h,00fh,00ah,029h,0efh,048h,050h,028h,00fh,00ah,029h,0f1h,041h,028h,01ah,029h,03ah	;ac95   HP(10)=HP(10)+A(9):
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,06eh,029h,03ah	;aca8   PSET(210,110):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,00fh,00ah,029h,029h,02ch,013h,02ch,016h,029h	;acb1   PRINT#1,MID$(STR$(HP(10)),2,5)
	defb 000h
l3300_fin:

; Si no llega para subir de nivel, espera una tecla y al mapa
l3310:	defw l3310_fin,3310		;acc8   3310
	defb 041h,0efh,011h,03ah	;accc   A=0:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,011h,029h,03ah	;acd0   FOR I=1 TO HP(0):
	defb 041h,0efh,0ffh,085h,028h,041h,0f1h,028h,049h,0f5h,013h,0f3h,01dh,041h,012h,000h,000h,0f1h,012h,029h,029h,03ah	;acde   A=INT(A+(I^2*1.2+1)):
	defb 083h	;acf4   NEXT
	defb 000h
l3310_fin:
l3320:	defw l3320_fin,3320		;acf6   3320
	defb 08bh,020h,048h,050h,028h,00fh,00ah,029h,0eeh,041h,0f2h,012h,020h,0dah	;acfa   IF HP(10)>A-1 THEN
	defb 020h,00eh,016h,00dh	;ad08    3350
	defb 000h
l3320_fin:
l3330:	defw l3330_fin,3330		;ad0d   3330
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h	;ad11   IF STICK(0) OR STICK(1) OR STRIG(1) OR STRIG(0) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,011h,029h,020h,0dah	;ad29
	defb 020h,00eh,00ch,00dh,020h	;ad32    3340 
	defb 03ah,0a1h,020h,00eh,002h,00dh	;ad37   ELSE 3330
	defb 000h
l3330_fin:
l3340:	defw l3340_fin,3340		;ad3e   3340
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;ad42   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,054h,010h	;ad58   GOTO 4180
	defb 000h
l3340_fin:

; Sube de nivel, uno por pelea como mucho
l3350:	defw l3350_fin,3350		;ad5e   3350
	defb 08dh,020h,00eh,0cah,008h	;ad62   GOSUB 2250
	defb 000h
l3350_fin:

; Una musica de subir de nivel (la 9) que se quedo en comentario
l3360:	defw l3360_fin,3360		;ad68   3360
	defb 03ah,08fh,0e6h,05fh,053h,04fh,055h,054h,028h,039h,029h	;ad6c   '_SOUT(9)
	defb 000h
l3360_fin:

; Sube de nivel, uno por pelea como mucho
l3370:	defw l3370_fin,3370		;ad78   3370
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;ad7c   PSET(22,185):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,0dah,0cdh,0deh,0d9h,096h,0deh,020h,091h,096h,0deh,0f8h,0efh,09ch	;ad85   PRINT#1,NA$+"の レヘ゛ルか゛ あか゛りました。":
	defb 0e0h,0a1h,022h,03ah	;ad9d
	defb 08dh,020h,00eh,0cah,008h,03ah	;ada1   GOSUB 2250:
	defb 048h,050h,028h,011h,029h,0efh,048h,050h,028h,011h,029h,0f1h,012h	;ada7   HP(0)=HP(0)+1
	defb 000h
l3370_fin:
;     ha subido de nivel.

; Lee del renglon de su nivel cuanto sube cada cosa
l3380:	defw l3380_fin,3380		;adb5   3380
	defb 08ch,020h,00eh,0feh,010h,03ah	;adb9   RESTORE 4350:
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,048h,050h,028h,011h,029h,03ah	;adbf   FOR I=2 TO HP(0):
	defb 087h,020h,041h,028h,012h,029h,02ch,041h,028h,013h,029h,02ch,041h,028h,014h,029h,02ch,041h,028h,015h,029h,02ch,041h,028h	;adcd   READ A(1),A(2),A(3),A(4),A(5):
	defb 016h,029h,03ah	;ade5
	defb 083h	;ade8   NEXT
	defb 000h
l3380_fin:

; Lo va diciendo
l3390:	defw l3390_fin,3390		;adea   3390
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;adee   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,04dh,041h,058h,048h,050h,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,012h	;adf7   PRINT#1,"MAXHPか゛ "+MID$(STR$(A(1)),2,2)+"あか゛った!"
	defb 029h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;ae0f
	defb 000h
l3390_fin:
;     El MAXHP ha
;     subido!
l3400:	defw l3400_fin,3400		;ae20   3400
	defb 048h,050h,028h,018h,029h,0efh,048h,050h,028h,018h,029h,0f1h,041h,028h,012h,029h,03ah	;ae24   HP(7)=HP(7)+A(1):
	defb 08dh,020h,00eh,0cah,008h	;ae35   GOSUB 2250
	defb 000h
l3400_fin:
l3410:	defw l3410_fin,3410		;ae3b   3410
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;ae3f   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,04dh,041h,058h,04dh,050h,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,013h	;ae48   PRINT#1,"MAXMPか゛ "+MID$(STR$(A(2)),2,2)+"あか゛った!"
	defb 029h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;ae60
	defb 000h
l3410_fin:
;     El MAXMP ha
;     subido!
l3420:	defw l3420_fin,3420		;ae71   3420
	defb 048h,050h,028h,019h,029h,0efh,048h,050h,028h,019h,029h,0f1h,041h,028h,013h,029h,03ah	;ae75   HP(8)=HP(8)+A(2):
	defb 08dh,020h,00eh,0cah,008h	;ae86   GOSUB 2250
	defb 000h
l3420_fin:
l3430:	defw l3430_fin,3430		;ae8c   3430
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;ae90   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,0e1h,096h,0f7h,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,014h,029h,029h	;ae99   PRINT#1,"ちからか゛ "+MID$(STR$(A(3)),2,2)+"あか゛った!":
	defb 02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h,03ah	;aeb1
	defb 08dh,020h,00eh,0cah,008h	;aec0   GOSUB 2250
	defb 000h
l3430_fin:
;     La fuerza ha
;     subido!
l3440:	defw l3440_fin,3440		;aec6   3440
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;aeca   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,09dh,0eah,0deh,0f4h,09bh,096h,0deh,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,041h,028h,015h	;aed3   PRINT#1,"すは゛やさか゛ "+MID$(STR$(A(4)),2,2)+"あか゛った!"
	defb 029h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,091h,096h,0deh,08fh,0e0h,021h,022h	;aeeb
	defb 000h
l3440_fin:
;     La rapidez ha
;     subido!

; Y si toca hechizo nuevo. La experiencia se queda en 10.283
l3450:	defw l3450_fin,3450		;aefc   3450
	defb 08bh,020h,041h,028h,016h,029h,0efh,011h,020h,0dah	;af00   IF A(5)=0 THEN
	defb 020h,00eh,098h,00dh	;af0a    3480
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;af0f   3460
	defb 08dh,020h,00eh,0cah,008h,03ah	;af13   GOSUB 2250:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;af19   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,031h,0e2h,020h,095h,0eeh,0deh,094h,0e0h,021h,022h	;af22   PRINT#1,"し゛ゅもんを 1つ おほ゛えた!"
	defb 000h
l3460_fin:
;     Ha aprendido un hechizo!
l3470:	defw l3470_fin,3470		;af39   3470
	defb 08bh,020h,048h,050h,028h,00fh,00ah,029h,0eeh,01ch,02bh,028h,020h,0dah	;af3d   IF HP(10)>10283 THEN
	defb 020h,048h,050h,028h,00fh,00ah,029h,0efh,01ch,02bh,028h	;af4b    HP(10)=10283
	defb 000h
l3470_fin:

; El ataque y la defensa suben con la fuerza y la rapidez
l3480:	defw l3480_fin,3480		;af57   3480
	defb 042h,0efh,048h,050h,028h,016h,029h,0f2h,048h,050h,028h,014h,029h,03ah	;af5b   B=HP(5)-HP(3):
	defb 048h,050h,028h,014h,029h,0efh,048h,050h,028h,014h,029h,0f1h,041h,028h,014h,029h	;af69   HP(3)=HP(3)+A(3)
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;af7a   3490
	defb 048h,050h,028h,016h,029h,0efh,048h,050h,028h,014h,029h,0f1h,042h,03ah	;af7e   HP(5)=HP(3)+B:
	defb 042h,0efh,048h,050h,028h,017h,029h,0f2h,048h,050h,028h,015h,029h	;af8c   B=HP(6)-HP(4)
	defb 000h
l3490_fin:
l3500:	defw l3500_fin,3500		;af9a   3500
	defb 048h,050h,028h,015h,029h,0efh,048h,050h,028h,015h,029h,0f1h,041h,028h,015h,029h,03ah	;af9e   HP(4)=HP(4)+A(4):
	defb 048h,050h,028h,017h,029h,0efh,048h,050h,028h,015h,029h,0f1h,042h	;afaf   HP(6)=HP(4)+B
	defb 000h
l3500_fin:

; Repinta los numeros
l3510:	defw l3510_fin,3510		;afbd   3510
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00ah,03ah	;afc1   FOR I=0 TO 10:
	defb 0c2h,028h,00fh,0d2h,02ch,049h,0f3h,01ah,0f1h,00fh,014h,029h,03ah	;afcc   PSET(210,I*9+20):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,049h,029h,029h,02ch,013h,02ch,016h,029h	;afd9   PRINT#1,MID$(STR$(HP(I)),2,5)
	defb 000h
l3510_fin:
l3520:	defw l3520_fin,3520		;afef   3520
	defb 083h,03ah	;aff3   NEXT:
	defb 089h,020h,00eh,002h,00dh	;aff5   GOTO 3330
	defb 000h
l3520_fin:

; Un hechizo en la pelea: si esta sellado no sale; los de ataque los aguanta el monstruo segun su A(6)
l3530:	defw l3530_fin,3530		;affb   3530   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c0h,0c0h,0b6h,0b2h,020h,0c9h,020h,0bch	;afff   '●●●●●●●●●●   タタカイ ノ シ゛ュモン
	defb 0deh,0adh,0d3h,0ddh	;b017
	defb 000h
l3530_fin:
l3540:	defw l3540_fin,3540		;b01c   3540
	defb 08bh,020h,045h,053h,0efh,012h,020h,0dah	;b020   IF ES=1 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b028    PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,0ech,093h,09ch,0deh,09ah,0f2h,0f7h,0fah	;b032   PRINT#1,"しかし し゛ゅもんは ふうし゛こめられている!":
	defb 0e3h,092h,0f9h,021h,022h,03ah	;b04a
	defb 089h,020h,00eh,006h,00eh	;b050   GOTO 3590
	defb 000h
l3540_fin:
;     Pero sus hechizos estan sellados!
l3550:	defw l3550_fin,3550		;b056   3550
	defb 08bh,020h,051h,0efh,012h,020h,0f7h,020h,051h,0efh,017h,020h,0f7h,020h,051h,0efh,019h,020h,0dah	;b05a   IF Q=1 OR Q=6 OR Q=8 THEN
	defb 020h,00eh,0fch,00dh	;b06d    3580
	defb 000h
l3550_fin:
l3560:	defw l3560_fin,3560		;b072   3560
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;b076   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,028h,017h,029h,0f0h,041h,020h,0dah	;b087   IF A(6)<A THEN
	defb 020h,00eh,0fch,00dh	;b091    3580
	defb 000h
l3560_fin:
l3570:	defw l3570_fin,3570		;b096   3570
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b09a   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,097h,096h,0e5h,096h,08fh,0e0h,021h,022h	;b0a3   PRINT#1,"しかし し゛ゅもんは きかなかった!":
	defb 03ah	;b0bb
	defb 089h,020h,00eh,006h,00eh	;b0bc   GOTO 3590
	defb 000h
l3570_fin:
;     Pero el hechizo no ha hecho efecto!
l3580:	defw l3580_fin,3580		;b0c2   3580
	defb 095h,020h,051h,020h,08dh,020h,00eh,060h,004h,02ch,00eh,0aeh,00bh,02ch,00eh,0b8h,00bh,02ch,00eh,0c2h,00bh,02ch,00eh,0f2h	;b0c6   ON Q GOSUB 1120,2990,3000,3010,3570,1270,3020,3030
	defb 00dh,02ch,00eh,0f6h,004h,02ch,00eh,0cch,00bh,02ch,00eh,0d6h,00bh	;b0de
	defb 000h
l3580_fin:
l3590:	defw l3590_fin,3590		;b0ec   3590
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;b0f0   FOR I=1 TO 200:
	defb 083h,03ah	;b0fb   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;b0fd   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,010h,00eh	;b113   GOTO 3600
	defb 000h
l3590_fin:

; Turno del monstruo: si duerme, despierta una vez de cada cinco
l3600:	defw l3600_fin,3600		;b119   3600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0c0h,0c0h,0b6h,0b2h	;b11d   '●●●●●●●●●●   テキ タタカイ
	defb 000h
l3600_fin:
l3610:	defw l3610_fin,3610		;b135   3610
	defb 08bh,020h,053h,057h,0efh,011h,020h,0dah	;b139   IF SW=0 THEN
	defb 020h,00eh,042h,00eh	;b141    3650
	defb 000h
l3610_fin:
l3620:	defw l3620_fin,3620		;b146   3620
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,029h,03ah	;b14a   A=INT(RND(1)*5+1):
	defb 08bh,020h,041h,0efh,014h,020h,0dah	;b15a   IF A=3 THEN
	defb 020h,00eh,02eh,00eh,020h	;b161    3630 
	defb 03ah,0a1h,020h,00eh,038h,00eh	;b166   ELSE 3640
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;b16d   3630
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b171   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0f2h,086h,020h,09bh,0efh,09ch,0e0h,021h,022h,03ah	;b17a   PRINT#1,M$+"は めを さました!":
	defb 053h,057h,0efh,011h,03ah	;b18e   SW=0:
	defb 089h,020h,00eh,0b0h,00eh	;b193   GOTO 3760
	defb 000h
l3630_fin:
;     se ha despertado!
l3640:	defw l3640_fin,3640		;b199   3640
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b19d   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;b1a6   PRINT#1,M$+"は ねむっている。":
	defb 089h,020h,00eh,0b0h,00eh	;b1b9   GOTO 3760
	defb 000h
l3640_fin:
;     esta durmiendo.

; Si sabe un hechizo, lo usa una vez de cada tres
l3650:	defw l3650_fin,3650		;b1bf   3650
	defb 08bh,020h,041h,028h,018h,029h,0eeh,011h,020h,0dah	;b1c3   IF A(7)>0 THEN
	defb 020h,041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;b1cd    A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;b1de   IF A=2 THEN
	defb 020h,00eh,082h,00fh	;b1e5    3970
	defb 000h
l3650_fin:

; Puede escaparse, segun su A(5)
l3660:	defw l3660_fin,3660		;b1ea   3660
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;b1ee   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,028h,016h,029h,0f0h,041h,020h,0dah	;b1ff   IF A(5)<A THEN
	defb 020h,00eh,074h,00eh	;b209    3700
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;b20e   3670
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b212   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0e6h,099h,0deh,0e0h,0deh,09ch,0e0h,021h,021h,022h	;b21b   PRINT#1,M$+"は にけ゛た゛した!!"
	defb 000h
l3670_fin:
;     se ha escapado!
l3680:	defw l3680_fin,3680		;b230   3680
	defb 05fh,053h,04fh,055h,054h,028h,00fh,015h,029h,03ah	;b234   _SOUT(21):
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h	;b23e   LINE(57,55)-(104,106),0,BF
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;b254   3690
	defb 08dh,020h,00eh,01ah,009h,03ah	;b258   GOSUB 2330:
	defb 05fh,053h,04fh,055h,054h,028h,014h,029h,03ah	;b25e   _SOUT(3):
	defb 089h,020h,00eh,002h,00dh	;b267   GOTO 3330
	defb 000h
l3690_fin:

; Ataca, y falla una vez de cada diez
l3700:	defw l3700_fin,3700		;b26d   3700
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b271   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;b27a   PRINT#1,M$+"の こうけ゛き!"
	defb 000h
l3700_fin:
;     ataca!
l3710:	defw l3710_fin,3710		;b28c   3710
	defb 05fh,053h,04fh,055h,054h,028h,00fh,019h,029h	;b290   _SOUT(25)
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;b29a   3720
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;b29e   FOR I=1 TO 100:
	defb 083h	;b2a9   NEXT
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;b2ab   3730
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;b2af   S=INT(RND(1)*10+1):
	defb 08bh,020h,053h,0efh,016h,020h,0dah	;b2c0   IF S=5 THEN
	defb 020h,00eh,09ch,00eh,020h	;b2c7    3740 
	defb 03ah,0a1h,020h,00eh,0bah,00eh	;b2cc   ELSE 3770
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;b2d3   3740
	defb 05fh,053h,04fh,055h,054h,028h,00fh,014h,029h	;b2d7   _SOUT(20)
	defb 000h
l3740_fin:
l3750:	defw l3750_fin,3750		;b2e1   3750
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b2e5   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0d0h,0bdh,021h,022h,03ah	;b2ee   PRINT#1,"ミス!":
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;b2f8   PSET(22,185):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0c0h,0deh,0d2h,0b0h,0bch,0deh,086h,020h,093h,099h,0e5h,092h,021h	;b301   PRINT#1,NA$+"は タ゛メーシ゛を うけない!"
	defb 022h	;b319
	defb 000h
l3750_fin:
;     Falla!
;     no recibe danio!
l3760:	defw l3760_fin,3760		;b31b   3760
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;b31f   FOR I=1 TO 200:
	defb 083h,03ah	;b32a   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;b32c   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0a0h,00ah	;b342   GOTO 2720
	defb 000h
l3760_fin:

; El danio que hace: (ataque + rapidez) / 0,6, entre 1,0 a 1,4, menos la defensa y 0,8 veces la rapidez del heroe
l3770:	defw l3770_fin,3770		;b348   3770
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,0f4h,00fh,00ah	;b34c   A=INT(RND(1)*5+10)/10
	defb 000h
l3770_fin:
l3780:	defw l3780_fin,3780		;b360   3780
	defb 044h,0efh,0ffh,085h,028h,028h,028h,041h,028h,013h,029h,0f1h,041h,028h,015h,029h,029h,0f4h,01dh,040h,060h,000h,000h,029h	;b364   D=INT(((A(2)+A(4))/.6)/A-(HP(6)+HP(4)*.8))
	defb 0f4h,041h,0f2h,028h,048h,050h,028h,017h,029h,0f1h,048h,050h,028h,015h,029h,0f3h,01dh,040h,080h,000h,000h,029h,029h	;b37c
	defb 000h
l3780_fin:
l3790:	defw l3790_fin,3790		;b394   3790
	defb 08bh,020h,044h,0f0h,012h,020h,0dah	;b398   IF D<1 THEN
	defb 020h,044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,041h,028h,015h,029h,0f1h,013h,029h	;b39f    D=INT(RND(1)*A(4)+2)
	defb 000h
l3790_fin:

; Lo dice y la pantalla tiembla (SET ADJUST)
l3800:	defw l3800_fin,3800		;b3b3   3800
	defb 05fh,053h,04fh,055h,054h,028h,00fh,017h,029h	;b3b7   _SOUT(23)
	defb 000h
l3800_fin:
l3810:	defw l3810_fin,3810		;b3c1   3810
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b3c5   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e6h,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,044h,029h,02ch,013h,02ch	;b3ce   PRINT#1,NA$+"に "+MID$(STR$(D),2,3)+"のタ゛メーシ゛!"
	defb 014h,029h,0f1h,022h,0e9h,0c0h,0deh,0d2h,0b0h,0bch,0deh,021h,022h	;b3e6
	defb 000h
l3810_fin:
;     (particula: a)
;     de danio!
l3820:	defw l3820_fin,3820		;b3f4   3820
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,015h,03ah	;b3f8   FOR J=0 TO 4:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;b402   SETADJUST(J,2):
	defb 083h	;b40f   NEXT
	defb 000h
l3820_fin:
l3830:	defw l3830_fin,3830		;b411   3830
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h,03ah	;b415   FOR I=0 TO 2:
	defb 082h,020h,04ah,0efh,015h,020h,0d9h,020h,0f2h,015h,020h,0dch,0f2h,012h,03ah	;b41f   FOR J=4 TO -4 STEP-1:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;b42e   SETADJUST(J,2):
	defb 083h	;b43b   NEXT
	defb 000h
l3830_fin:
l3840:	defw l3840_fin,3840		;b43d   3840
	defb 082h,020h,04ah,0efh,0f2h,015h,020h,0d9h,020h,011h,03ah	;b441   FOR J=-4 TO 0:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;b44c   SETADJUST(J,2):
	defb 083h,020h,04ah,02ch,049h,03ah	;b459   NEXT J,I:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;b45f   LINE(11,161)-(249,199),0,BF
	defb 000h
l3840_fin:

; Quita los HP
l3850:	defw l3850_fin,3850		;b475   3850
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f2h,044h,03ah	;b479   HP(1)=HP(1)-D:
	defb 08bh,020h,048h,050h,028h,012h,029h,0f0h,012h,020h,0dah	;b487   IF HP(1)<1 THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,011h	;b492    HP(1)=0
	defb 000h
l3850_fin:
l3860:	defw l3860_fin,3860		;b49b   3860
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;b49f   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;b4a8   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;b4c0
	defb 000h
l3860_fin:
l3870:	defw l3870_fin,3870		;b4c7   3870
	defb 08bh,020h,048h,050h,028h,012h,029h,0efh,011h,020h,0dah	;b4cb   IF HP(1)=0 THEN
	defb 020h,00eh,028h,00fh,020h	;b4d6    3880 
	defb 03ah,0a1h,020h,00eh,0a0h,00ah	;b4db   ELSE 2720
	defb 000h
l3870_fin:

; Muerto: se pierde la mitad del dinero y se recuperan los HP, no los MP
l3880:	defw l3880_fin,3880		;b4e2   3880
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;b4e6   LINE(11,161)-(249,199),0,BF:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b4fc   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,09ch,0e6h,0efh,09ch,0e0h,0a1h,022h	;b505   PRINT#1,NA$+"は しにました。"
	defb 000h
l3880_fin:
;     ha muerto.
l3890:	defw l3890_fin,3890		;b518   3890
	defb 08dh,020h,00eh,01ah,009h	;b51c   GOSUB 2330
	defb 000h
l3890_fin:
l3900:	defw l3900_fin,3900		;b522   3900
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;b526   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;b53e
	defb 020h,00eh,046h,00fh,020h	;b547    3910 
	defb 03ah,0a1h,020h,00eh,03ch,00fh	;b54c   ELSE 3900
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;b553   3910
	defb 0afh,028h,00fh,037h,02ch,00fh,037h,029h,0f2h,028h,00fh,06ch,02ch,00fh,07ah,029h,02ch,011h,02ch,042h,046h	;b557   LINE(55,55)-(108,122),0,BF
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;b56d   3920
	defb 048h,050h,028h,01ah,029h,0efh,0ffh,085h,028h,048h,050h,028h,01ah,029h,0f4h,013h,029h,03ah	;b571   HP(9)=INT(HP(9)/2):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;b583   HP(1)=HP(7)
	defb 000h
l3920_fin:

; Repinta y lo lleva al ultimo pueblo donde se guardo
l3930:	defw l3930_fin,3930		;b58f   3930
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;b593   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;b59c   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;b5b4
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;b5bb   3940
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;b5bf   PSET(210,101):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h	;b5c8   PRINT#1,USING"&   &";MID$(STR$(HP(9)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;b5e0
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;b5e7   3950
	defb 08bh,020h,047h,058h,0efh,00ch,05eh,0d8h,020h,0dah	;b5eb   IF GX=&HD85E THEN
	defb 020h,042h,024h,0efh,022h,031h,022h,020h	;b5f5    B$="1" 
	defb 03ah,0a1h,020h,08bh,020h,047h,058h,0efh,00ch,064h,0d4h,020h,0dah	;b5fd   ELSE IF GX=&HD464 THEN
	defb 020h,042h,024h,0efh,022h,032h,022h,020h	;b60a    B$="2" 
	defb 03ah,0a1h,020h,042h,024h,0efh,022h,033h,022h	;b612   ELSE B$="3"
	defb 000h
l3950_fin:
l3960:	defw l3960_fin,3960		;b61c   3960
	defb 041h,024h,0efh,022h,04dh,041h,054h,049h,022h,0f1h,042h,024h,03ah	;b620   A$="MATI"+B$:
	defb 089h,020h,00eh,058h,007h	;b62d   GOTO 1880
	defb 000h
l3960_fin:

; El monstruo dice su hechizo (con un 8, uno cualquiera)
l3970:	defw l3970_fin,3970		;b633   3970
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0c0h,0c0h,0b6h,0b2h,020h	;b637   '●●●●●●●●●●   テキ タタカイ シ゛ュモン
	defb 0bch,0deh,0adh,0d3h,0ddh	;b64f
	defb 000h
l3970_fin:
l3980:	defw l3980_fin,3980		;b655   3980
	defb 08bh,020h,041h,028h,018h,029h,0efh,019h,020h,0dah	;b659   IF A(7)=8 THEN
	defb 020h,041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,018h,0f1h,012h,029h,020h	;b663    A=INT(RND(1)*7+1) 
	defb 03ah,0a1h,020h,041h,0efh,041h,028h,018h,029h	;b674   ELSE A=A(7)
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;b67e   3990
	defb 08ch,020h,00eh,0b8h,010h,03ah	;b682   RESTORE 4280:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,041h,03ah	;b688   FOR I=1 TO A:
	defb 087h,020h,041h,024h,03ah	;b692   READ A$:
	defb 083h	;b697   NEXT
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;b699   4000
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b69d   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,022h,0f1h,041h,024h,0f1h,022h,086h,020h,0e4h,0e5h,094h,0e0h,021h,022h	;b6a6   PRINT#1,M$+"は "+A$+"を となえた!"
	defb 000h
l4000_fin:
;     (particula: el sujeto)
;     es el hechizo que lanza!
l4010:	defw l4010_fin,4010		;b6bf   4010
	defb 08dh,020h,00eh,086h,010h	;b6c3   GOSUB 4230
	defb 000h
l4010_fin:

; Sellado no sale; y si no, falla una vez de cada tres
l4020:	defw l4020_fin,4020		;b6c9   4020
	defb 08bh,020h,053h,045h,0efh,012h,020h,0dah	;b6cd   IF SE=1 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b6d5    PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,0ech,093h,09ch,0deh,09ah,0f2h,0f7h,0fah	;b6df   PRINT#1,"しかし し゛ゅもんは ふうし゛こめられている!":
	defb 0e3h,092h,0f9h,021h,022h,03ah	;b6f7
	defb 089h,020h,00eh,0b0h,00eh	;b6fd   GOTO 3760
	defb 000h
l4020_fin:
;     Pero sus hechizos estan sellados!
l4030:	defw l4030_fin,4030		;b703   4030
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;b707   A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;b717   IF A=2 THEN
	defb 020h,00eh,0d2h,00fh	;b71e    4050
	defb 000h
l4030_fin:
l4040:	defw l4040_fin,4040		;b723   4040
	defb 095h,020h,041h,028h,018h,029h,020h,089h,020h,00eh,0dch,00fh,02ch,00eh,0e6h,00fh,02ch,00eh,0f0h,00fh,02ch,00eh,0fah,00fh	;b727   ON A(7) GOTO 4060,4070,4080,4090,4100,4130,4140
	defb 02ch,00eh,004h,010h,02ch,00eh,022h,010h,02ch,00eh,02ch,010h	;b73f
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;b74c   4050
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b750   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,097h,096h,0e5h,096h,08fh,0e0h,021h,022h	;b759   PRINT#1,"しかし し゛ゅもんは きかなかった!":
	defb 03ah	;b771
	defb 089h,020h,00eh,0b0h,00eh	;b772   GOTO 3760
	defb 000h
l4050_fin:
;     Pero el hechizo no ha hecho efecto!

; Gerom: de 6 a 13 de danio
l4060:	defw l4060_fin,4060		;b778   4060
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,019h,0f1h,017h,029h,03ah	;b77c   D=INT(RND(1)*8+6):
	defb 089h,020h,00eh,0d8h,00eh	;b78c   GOTO 3800
	defb 000h
l4060_fin:

; Paramuria: el heroe se duerme
l4070:	defw l4070_fin,4070		;b792   4070
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b796   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,020h,09ch,0efh,08fh,0e0h,021h,022h,03ah	;b79f   PRINT#1,NA$+"は ねむって しまった!":
	defb 057h,053h,0efh,012h,03ah	;b7b6   WS=1:
	defb 089h,020h,00eh,0b0h,00eh	;b7bb   GOTO 3760
	defb 000h
l4070_fin:
;     se ha quedado dormido!

; Sarusuto: el heroe no puede usar hechizos en esta pelea
l4080:	defw l4080_fin,4080		;b7c1   4080
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b7c5   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,0ech,093h,09ch,0deh,09ah,0f2h	;b7ce   PRINT#1,NA$+"の し゛ゅもんを ふうし゛こめた!":
	defb 0e0h,021h,022h,03ah	;b7e6
	defb 045h,053h,0efh,012h,03ah	;b7ea   ES=1:
	defb 089h,020h,00eh,0b0h,00eh	;b7ef   GOTO 3760
	defb 000h
l4080_fin:
;     se ha quedado sin hechizos!

; Geroriam: de 31 a 55 de danio
l4090:	defw l4090_fin,4090		;b7f5   4090
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,019h,0f1h,00fh,01fh,029h,03ah	;b7f9   D=INT(RND(1)*25+31):
	defb 089h,020h,00eh,0d8h,00eh	;b80b   GOTO 3800
	defb 000h
l4090_fin:

; Takiomiria: su ataque por 1,5, solo una vez
l4100:	defw l4100_fin,4100		;b811   4100
	defb 08bh,020h,054h,04bh,0efh,012h,020h,0dah	;b815   IF TK=1 THEN
	defb 020h,00eh,0d2h,00fh	;b81d    4050
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;b822   4110
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b826   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0f8h,08eh,098h,096h,0deh,020h,091h,096h,0deh	;b82f   PRINT#1,M$+"の こうけ゛きりょくか゛ あか゛った!"
	defb 08fh,0e0h,021h,022h	;b847
	defb 000h
l4110_fin:
;     tiene mas fuerza de ataque!
l4120:	defw l4120_fin,4120		;b84c   4120
	defb 041h,028h,013h,029h,0efh,041h,028h,013h,029h,0f3h,01dh,041h,015h,000h,000h,03ah	;b850   A(2)=A(2)*1.5:
	defb 054h,04bh,0efh,012h,03ah	;b860   TK=1:
	defb 089h,020h,00eh,0b0h,00eh	;b865   GOTO 3760
	defb 000h
l4120_fin:

; Fire: de 1 a 80 de danio
l4130:	defw l4130_fin,4130		;b86b   4130
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;b86f   D=INT(RND(1)*80+1):
	defb 089h,020h,00eh,0d8h,00eh	;b880   GOTO 3800
	defb 000h
l4130_fin:

; Drain: quita de 1 a 50 monedas
l4140:	defw l4140_fin,4140		;b886   4140
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,032h,0f1h,012h,029h	;b88a   A=INT(RND(1)*50+1)
	defb 000h
l4140_fin:
l4150:	defw l4150_fin,4150		;b89b   4150
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b89f   PSET(22,175):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,047h,04ch,096h,0deh,020h	;b8a8   PRINT#1,MID$(STR$(A),2,2)+"GLか゛ くた゛けちった!"
	defb 098h,0e0h,0deh,099h,0e1h,08fh,0e0h,021h,022h	;b8c0
	defb 000h
l4150_fin:
;     GL desaparecen.
l4160:	defw l4160_fin,4160		;b8ca   4160
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f2h,041h,03ah	;b8ce   HP(9)=HP(9)-A:
	defb 08bh,020h,048h,050h,028h,01ah,029h,0f0h,011h,020h,0dah	;b8dc   IF HP(9)<0 THEN
	defb 020h,048h,050h,028h,01ah,029h,0efh,011h	;b8e7    HP(9)=0
	defb 000h
l4160_fin:
l4170:	defw l4170_fin,4170		;b8f0   4170
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;b8f4   PSET(210,101):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h	;b8fd   PRINT#1,USING"&   &";MID$(STR$(HP(9)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;b915
	defb 089h,020h,00eh,0b0h,00eh	;b91c   GOTO 3760
	defb 000h
l4170_fin:

; Al mapa
l4180:	defw l4180_fin,4180		;b922   4180
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0d8h,0c0h,0b0h,0ddh,020h,0d2h,0b2h,0ddh	;b926   '●●●●●●●●●●   リターン メイン
	defb 000h
l4180_fin:
l4190:	defw l4190_fin,4190		;b93f   4190
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;b943   FOR I=1 TO 50:
	defb 083h	;b94e   NEXT
	defb 000h
l4190_fin:
l4200:	defw l4200_fin,4200		;b950   4200
	defb 089h,020h,00eh,096h,000h	;b954   GOTO 150
	defb 000h
l4200_fin:

; Un respiro entre movimientos del cursor
l4210:	defw l4210_fin,4210		;b95a   4210   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,04fh,055h,04eh,044h	;b95e   '●●●●●●●●●   SOUND
	defb 000h
l4210_fin:
l4220:	defw l4220_fin,4220		;b973   4220   (no se llega nunca)
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;b977   FOR I=1 TO 15:
	defb 083h,03ah	;b982   NEXT:
	defb 08eh	;b984   RETURN
	defb 000h
l4220_fin:

; El destello de los hechizos: el fondo entre blanco y rojo
l4230:	defw l4230_fin,4230		;b986   4230
	defb 05fh,053h,04fh,055h,054h,028h,00fh,011h,029h	;b98a   _SOUT(17)
	defb 000h
l4230_fin:
l4240:	defw l4240_fin,4240		;b994   4240
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,014h	;b998   FOR I=1 TO 20
	defb 000h
l4240_fin:
l4250:	defw l4250_fin,4250		;b9a3   4250
	defb 0bdh,0efh,028h,011h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;b9a7   COLOR=(0,7,7,7):
	defb 0bdh,0efh,028h,011h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;b9b3   COLOR=(0,7,0,0):
	defb 083h,020h,049h,03ah	;b9bf   NEXT I:
	defb 0bdh,0efh,028h,011h,02ch,011h,02ch,011h,02ch,011h,029h	;b9c3   COLOR=(0,0,0,0)
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;b9cf   4260
	defb 08eh	;b9d3   RETURN
	defb 000h
l4260_fin:

; Los hechizos de los monstruos
l4270:	defw l4270_fin,4270		;b9d5   4270   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,044h,041h,054h,041h,020h,050h,04fh,04fh,04ch	;b9d9   '●●●●●●●●●   DATA POOL 2
	defb 020h,032h	;b9f1
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;b9f4   4280
	defb 084h,020h,0b9h,0deh,0dbh,0d1h,02ch,0cah,0dfh,0d7h,0d1h,0d8h,0b1h,02ch,0bbh,0d9h,0bdh,0c4h,02ch,0b9h,0deh,0dbh,0d8h,0b1h	;b9f8   DATA ケ゛ロム,ハ゜ラムリア,サルスト,ケ゛ロリアム,タキオミリア,ファイヤー,ト゛レイン
	defb 0d1h,02ch,0c0h,0b7h,0b5h,0d0h,0d8h,0b1h,02ch,0cch,0a7h,0b2h,0d4h,0b0h,02ch,0c4h,0deh,0dah,0b2h,0ddh	;ba10
	defb 000h
l4280_fin:
;     Gerom
;     Paramuria
;     Sarusuto
;     Geroriam
;     Takiomiria
;     Fire
;     Drain

; Zona 1: limo verde y limo rojo
l4290:	defw l4290_fin,4290		;ba25   4290
	defb 084h,020h,030h,02ch,030h,02ch,031h,02ch,0b8h,0deh,0d8h,0b0h,0ddh,0bdh,0d7h,0b2h,0d1h,02ch,035h,02ch,034h,02ch,035h,02ch	;ba29   DATA 0,0,1,ク゛リーンスライム,5,4,5,4,1,5,0,3,1, 0,26,1,レット゛スライム,10,5,6,4,1,10,0,5,2
	defb 034h,02ch,031h,02ch,035h,02ch,030h,02ch,033h,02ch,031h,02ch,020h,030h,02ch,032h,036h,02ch,031h,02ch,0dah,0afh,0c4h,0deh	;ba41
	defb 0bdh,0d7h,0b2h,0d1h,02ch,031h,030h,02ch,035h,02ch,036h,02ch,034h,02ch,031h,02ch,031h,030h,02ch,030h,02ch,035h,02ch,032h	;ba59
	defb 000h
l4290_fin:
;     Limo verde
;     Limo rojo

; Zona 2: bola de sangre, seta venenosa y abeja asesina
l4300:	defw l4300_fin,4300		;ba72   4300
	defb 084h,020h,034h,038h,02ch,030h,02ch,031h,02ch,0cch,0deh,0d7h,0afh,0c4h,0deh,0ceh,0deh,0b0h,0d9h,02ch,032h,030h,02ch,037h	;ba76   DATA 48,0,1,フ゛ラット゛ホ゛ール,20,7,7,6,2,10,0,7,3, 48,26,1,ト゛クキノコ,17,9,8,5,1,15,0,5,3, 96,0,1,キラーヒ゛ー,15,9,8,10,1,15,0,5,4
	defb 02ch,037h,02ch,036h,02ch,032h,02ch,031h,030h,02ch,030h,02ch,037h,02ch,033h,02ch,020h,034h,038h,02ch,032h,036h,02ch,031h	;ba8e
	defb 02ch,0c4h,0deh,0b8h,0b7h,0c9h,0bah,02ch,031h,037h,02ch,039h,02ch,038h,02ch,035h,02ch,031h,02ch,031h,035h,02ch,030h,02ch	;baa6
	defb 035h,02ch,033h,02ch,020h,039h,036h,02ch,030h,02ch,031h,02ch,0b7h,0d7h,0b0h,0cbh,0deh,0b0h,02ch,031h,035h,02ch,039h,02ch	;babe
	defb 038h,02ch,031h,030h,02ch,031h,02ch,031h,035h,02ch,030h,02ch,035h,02ch,034h	;bad6
	defb 000h
l4300_fin:
;     Bola de sangre
;     Seta venenosa
;     Abeja asesina

; Zona 3: ala de sangre, cobra real, cara de roca y casa del dragon
l4310:	defw l4310_fin,4310		;bae6   4310
	defb 084h,020h,039h,036h,02ch,032h,036h,02ch,031h,02ch,0cch,0deh,0d7h,0afh,0c4h,0deh,0b3h,0b2h,0ddh,0b8h,0deh,02ch,033h,033h	;baea   DATA 96,26,1,フ゛ラット゛ウインク゛,33,16,16,13,2,10,0,17,7, 144,0,1,キンク゛コフ゛ラ,41,16,13,13,2,60,0,20,8, 144,26,1,ロックフェイス,49,17,20,10,2,10,3,24,8, 192,0,1,ト゛ラコ゛ンハウス,52,20,18,11,0,33,0,25,9
	defb 02ch,031h,036h,02ch,031h,036h,02ch,031h,033h,02ch,032h,02ch,031h,030h,02ch,030h,02ch,031h,037h,02ch,037h,02ch,020h,031h	;bb02
	defb 034h,034h,02ch,030h,02ch,031h,02ch,0b7h,0ddh,0b8h,0deh,0bah,0cch,0deh,0d7h,02ch,034h,031h,02ch,031h,036h,02ch,031h,033h	;bb1a
	defb 02ch,031h,033h,02ch,032h,02ch,036h,030h,02ch,030h,02ch,032h,030h,02ch,038h,02ch,020h,031h,034h,034h,02ch,032h,036h,02ch	;bb32
	defb 031h,02ch,0dbh,0afh,0b8h,0cch,0aah,0b2h,0bdh,02ch,034h,039h,02ch,031h,037h,02ch,032h,030h,02ch,031h,030h,02ch,032h,02ch	;bb4a
	defb 031h,030h,02ch,033h,02ch,032h,034h,02ch,038h,02ch,020h,031h,039h,032h,02ch,030h,02ch,031h,02ch,0c4h,0deh,0d7h,0bah,0deh	;bb62
	defb 0ddh,0cah,0b3h,0bdh,02ch,035h,032h,02ch,032h,030h,02ch,031h,038h,02ch,031h,031h,02ch,030h,02ch,033h,033h,02ch,030h,02ch	;bb7a
	defb 032h,035h,02ch,039h	;bb92
	defb 000h
l4310_fin:
;     Ala de sangre
;     Cobra real
;     Cara de roca
;     Casa del dragon

; Zona 4: limo loco, matango y pez tigre
l4320:	defw l4320_fin,4320		;bb97   4320
	defb 084h,020h,031h,039h,032h,02ch,032h,036h,02ch,031h,02ch,0cfh,0afh,0c4h,0deh,0bdh,0d7h,0b2h,0d1h,02ch,034h,035h,02ch,030h	;bb9b   DATA 192,26,1,マット゛スライム,45,0,500,10,60,100,1,2,50, 0,52,1,マタンコ゛,55,24,18,14,2,10,7,30,11, 0,78,1,タイカ゛ーフイッシュ,57,23,15,15,5,5,0,0,12
	defb 02ch,035h,030h,030h,02ch,031h,030h,02ch,036h,030h,02ch,031h,030h,030h,02ch,031h,02ch,032h,02ch,035h,030h,02ch,020h,030h	;bbb3
	defb 02ch,035h,032h,02ch,031h,02ch,0cfh,0c0h,0ddh,0bah,0deh,02ch,035h,035h,02ch,032h,034h,02ch,031h,038h,02ch,031h,034h,02ch	;bbcb
	defb 032h,02ch,031h,030h,02ch,037h,02ch,033h,030h,02ch,031h,031h,02ch,020h,030h,02ch,037h,038h,02ch,031h,02ch,0c0h,0b2h,0b6h	;bbe3
	defb 0deh,0b0h,0cch,0b2h,0afh,0bch,0adh,02ch,035h,037h,02ch,032h,033h,02ch,031h,035h,02ch,031h,035h,02ch,035h,02ch,035h,02ch	;bbfb
	defb 030h,02ch,030h,02ch,031h,032h	;bc13
	defb 000h
l4320_fin:
;     Limo loco
;     Matango
;     Pez tigre

; Zona 5: devil poison, big horse, iron mask y escorpion rojo
l4330:	defw l4330_fin,4330		;bc1a   4330
	defb 084h,020h,034h,038h,02ch,035h,032h,02ch,031h,02ch,0c3h,0deh,0cbh,0deh,0d9h,0cah,0dfh,0b2h,0bfh,0ddh,02ch,036h,030h,02ch	;bc1e   DATA 48,52,1,テ゛ヒ゛ルハ゜イソン,60,26,18,19,2,10,0,36,14, 48,78,1,ヒ゛ック゛ホース,66,28,19,20,1,10,3,40,14, 96,52,0,アイアンマスク,76,30,18,21,2,30,1,33,17, 144,52,1,レット゛スコルヒ゜オン,55,37,15,19,1,15,0,25,19
	defb 032h,036h,02ch,031h,038h,02ch,031h,039h,02ch,032h,02ch,031h,030h,02ch,030h,02ch,033h,036h,02ch,031h,034h,02ch,020h,034h	;bc36
	defb 038h,02ch,037h,038h,02ch,031h,02ch,0cbh,0deh,0afh,0b8h,0deh,0ceh,0b0h,0bdh,02ch,036h,036h,02ch,032h,038h,02ch,031h,039h	;bc4e
	defb 02ch,032h,030h,02ch,031h,02ch,031h,030h,02ch,033h,02ch,034h,030h,02ch,031h,034h,02ch,020h,039h,036h,02ch,035h,032h,02ch	;bc66
	defb 030h,02ch,0b1h,0b2h,0b1h,0ddh,0cfh,0bdh,0b8h,02ch,037h,036h,02ch,033h,030h,02ch,031h,038h,02ch,032h,031h,02ch,032h,02ch	;bc7e
	defb 033h,030h,02ch,031h,02ch,033h,033h,02ch,031h,037h,02ch,020h,031h,034h,034h,02ch,035h,032h,02ch,031h,02ch,0dah,0afh,0c4h	;bc96
	defb 0deh,0bdh,0bah,0d9h,0cbh,0dfh,0b5h,0ddh,02ch,035h,035h,02ch,033h,037h,02ch,031h,035h,02ch,031h,039h,02ch,031h,02ch,031h	;bcae
	defb 035h,02ch,030h,02ch,032h,035h,02ch,031h,039h	;bcc6
	defb 000h
l4330_fin:
;     Piton del diablo
;     Caballo grande
;     Mascara de hierro
;     Escorpion rojo

; Zona 6: metal shark, dragon puppy, shark lizard y orco
l4340:	defw l4340_fin,4340		;bcd0   4340
	defb 084h,020h,031h,034h,034h,02ch,037h,038h,02ch,031h,02ch,0d2h,0c0h,0d9h,0bch,0ach,0b0h,0b8h,02ch,038h,030h,02ch,032h,02ch	;bcd4   DATA 144,78,1,メタルシャーク,80,2,500,29,65,95,4,32,200, 192,52,0,ト゛ラコ゛ンハ゜ヒ゜ー,130,60,40,30,2,10,6,80,53, 0,104,0,シャークリサ゛ート゛,153,53,41,32,0,5,4,98,59, 48,104,0,オーク,160,64,39,30,0,0,7,31,64
	defb 035h,030h,030h,02ch,032h,039h,02ch,036h,035h,02ch,039h,035h,02ch,034h,02ch,033h,032h,02ch,032h,030h,030h,02ch,020h,031h	;bcec
	defb 039h,032h,02ch,035h,032h,02ch,030h,02ch,0c4h,0deh,0d7h,0bah,0deh,0ddh,0cah,0dfh,0cbh,0dfh,0b0h,02ch,031h,033h,030h,02ch	;bd04
	defb 036h,030h,02ch,034h,030h,02ch,033h,030h,02ch,032h,02ch,031h,030h,02ch,036h,02ch,038h,030h,02ch,035h,033h,02ch,020h,030h	;bd1c
	defb 02ch,031h,030h,034h,02ch,030h,02ch,0bch,0ach,0b0h,0b8h,0d8h,0bbh,0deh,0b0h,0c4h,0deh,02ch,031h,035h,033h,02ch,035h,033h	;bd34
	defb 02ch,034h,031h,02ch,033h,032h,02ch,030h,02ch,035h,02ch,034h,02ch,039h,038h,02ch,035h,039h,02ch,020h,034h,038h,02ch,031h	;bd4c
	defb 030h,034h,02ch,030h,02ch,0b5h,0b0h,0b8h,02ch,031h,036h,030h,02ch,036h,034h,02ch,033h,039h,02ch,033h,030h,02ch,030h,02ch	;bd64
	defb 030h,02ch,037h,02ch,033h,031h,02ch,036h,034h	;bd7c
	defb 000h
l4340_fin:
;     Tiburon metalico
;     Cachorro de dragon
;     Lagarto tiburon
;     Orco

; Lo que sube en cada nivel, del 2 al 30: HP, MP, fuerza, rapidez y si se aprende hechizo
l4350:	defw l4350_fin,4350		;bd86   4350
	defb 084h,020h,034h,02ch,034h,02ch,032h,02ch,032h,02ch,031h,02ch,020h,035h,02ch,035h,02ch,032h,02ch,031h,02ch,030h,02ch,020h	;bd8a   DATA 4,4,2,2,1, 5,5,2,1,0, 4,6,1,2,1, 7,6,3,2,0, 12,4,4,1,1, 6,10,2,2,0, 8,4,3,3,0, 9,2,5,5,1, 3,4,7,1,0, 1,6,3,2,0, 5,4,4,4,0, 13,3,3,6,0, 7,1,2,3,1
	defb 034h,02ch,036h,02ch,031h,02ch,032h,02ch,031h,02ch,020h,037h,02ch,036h,02ch,033h,02ch,032h,02ch,030h,02ch,020h,031h,032h	;bda2
	defb 02ch,034h,02ch,034h,02ch,031h,02ch,031h,02ch,020h,036h,02ch,031h,030h,02ch,032h,02ch,032h,02ch,030h,02ch,020h,038h,02ch	;bdba
	defb 034h,02ch,033h,02ch,033h,02ch,030h,02ch,020h,039h,02ch,032h,02ch,035h,02ch,035h,02ch,031h,02ch,020h,033h,02ch,034h,02ch	;bdd2
	defb 037h,02ch,031h,02ch,030h,02ch,020h,031h,02ch,036h,02ch,033h,02ch,032h,02ch,030h,02ch,020h,035h,02ch,034h,02ch,034h,02ch	;bdea
	defb 034h,02ch,030h,02ch,020h,031h,033h,02ch,033h,02ch,033h,02ch,036h,02ch,030h,02ch,020h,037h,02ch,031h,02ch,032h,02ch,033h	;be02
	defb 02ch,031h	;be1a
	defb 000h
l4350_fin:
l4360:	defw l4360_fin,4360		;be1d   4360
	defb 084h,020h,035h,02ch,035h,02ch,034h,02ch,037h,02ch,030h,02ch,020h,039h,02ch,037h,02ch,031h,02ch,031h,02ch,030h,02ch,020h	;be21   DATA 5,5,4,7,0, 9,7,1,1,0, 10,9,5,2,1, 20,5,7,1,0, 30,5,8,1,0, 1,13,2,4,0, 6,5,4,2,1, 10,1,1,3,0, 10,6,1,1,0, 20,9,1,3,0, 19,9,1,3,1, 3,5,1,1,0
	defb 031h,030h,02ch,039h,02ch,035h,02ch,032h,02ch,031h,02ch,020h,032h,030h,02ch,035h,02ch,037h,02ch,031h,02ch,030h,02ch,020h	;be39
	defb 033h,030h,02ch,035h,02ch,038h,02ch,031h,02ch,030h,02ch,020h,031h,02ch,031h,033h,02ch,032h,02ch,034h,02ch,030h,02ch,020h	;be51
	defb 036h,02ch,035h,02ch,034h,02ch,032h,02ch,031h,02ch,020h,031h,030h,02ch,031h,02ch,031h,02ch,033h,02ch,030h,02ch,020h,031h	;be69
	defb 030h,02ch,036h,02ch,031h,02ch,031h,02ch,030h,02ch,020h,032h,030h,02ch,039h,02ch,031h,02ch,033h,02ch,030h,02ch,020h,031h	;be81
	defb 039h,02ch,039h,02ch,031h,02ch,033h,02ch,031h,02ch,020h,033h,02ch,035h,02ch,031h,02ch,031h,02ch,030h	;be99
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;beae   4370
	defb 084h,020h,033h,02ch,036h,02ch,031h,02ch,031h,02ch,030h,02ch,020h,033h,02ch,037h,02ch,031h,02ch,031h,02ch,030h,02ch,020h	;beb2   DATA 3,6,1,1,0, 3,7,1,1,0, 3,8,1,1,0, 3,9,1,1,0
	defb 033h,02ch,038h,02ch,031h,02ch,031h,02ch,030h,02ch,020h,033h,02ch,039h,02ch,031h,02ch,031h,02ch,030h	;beca
	defb 000h
l4370_fin:

; No hay mas lineas
	defw 00000h		;bedf

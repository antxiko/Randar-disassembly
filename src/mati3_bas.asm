; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - MATI3.BAS: el pueblo 3, con el templo, 433 lineas
; Es el fichero MATI3.BAS. El mismo programa, solo en texto: src/mati3.bas. Generado por tools/programa.py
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
;   D     el danio
;   ES    1 si al heroe le han sellado los hechizos
;   GX    el ultimo pueblo donde se guardo: alli se aparece al morir
;   H1    la mitad de los HP, por si se pierde con la sombra
;   H2    la mitad de los MP
;   H3    los HP de antes de la sombra
;   H4    los MP de antes de la sombra
;   HP()  el heroe: 0 nivel, 1 HP, 2 MP, 3 fuerza, 4 rapidez, 5 ataque, 6 defensa, 7 y 8 maximos, 9 dinero, 10 experiencia, 11 espada, 12 armadura, 13 escudo
;   I     cuentas
;   IV()  la bolsa, diez huecos: 1 hierba, 2 pergamino, 3 perfume, 4 vino, 5 orbe, 6 emblema, 7 espejo
;   J     cuentas; el hueco de la bolsa
;   M$    el nombre del monstruo
;   MA$   el nombre que hay en cada fichero
;   MA()  1 si el fichero es de este jugador
;   MO    las joyas ganadas
;   N$()  los nombres de lo que vende la tienda
;   N()   los precios
;   NA$   el nombre del jugador
;   PH    los HP del principio de la sombra
;   Q     la opcion elegida; en una pelea, que monstruo del renglon
;   Q$    el numero del fichero
;   S     el cursor o el mando; al azar, si se falla
;   SE    1 si al monstruo le han sellado los hechizos
;   ST    el ataque del heroe en esta pelea
;   SW    1 si el monstruo duerme
;   TS    el ataque de la sombra
;   V     dibujo pequenio (1) o grande (0); en los pueblos no lo lee nadie
;   W     cuantos hay en la lista; en el titulo, la opcion
;   WS    1 si el heroe duerme
;   X     donde se escribe o se pinta: columna
;   XY    la casilla del heroe: su direccion en el mapa, desde D000
;   Y     donde se escribe o se pinta: fila
;   Z     no la lee nadie

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; El pueblo. Abre la pantalla grafica y prepara los numeros del jugador
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,0cfh,0c1h,020h,033h	;8005   '●●●●     マチ 3
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8016   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h	;801a   '●●●●
	defb 000h
l20_fin:
l30:	defw l30_fin,30		;8022   30
	defb 03ah,08fh,0e6h	;8026   '
	defb 000h
l30_fin:
l40:	defw l40_fin,40		;802a   40
	defb 0cdh,0b7h,0efh,013h,03ah	;802e   MAXFILES=2:
	defb 0b0h,022h,047h,052h,050h,03ah,022h,041h,053h,023h,012h,03ah	;8033   OPEN"GRP:"AS#1:
	defb 086h,020h,048h,050h,028h,00fh,00dh,029h,03ah	;803f   DIM HP(13):
	defb 0bdh,020h,00fh,00fh	;8048   COLOR 15
	defb 000h
l40_fin:

; Recoge la partida del disco en memoria: nombre, numeros, objetos, casilla y ultimo pueblo guardado
l50:	defw l50_fin,50		;804d   50
	defb 0b0h,022h,04dh,045h,04dh,03ah,052h,050h,047h,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;8051   OPEN"MEM:RPG.DAT" FOR INPUT AS#2
	defb 000h
l50_fin:
l60:	defw l60_fin,60		;8069   60
	defb 085h,023h,013h,02ch,04eh,041h,024h	;806d   INPUT#2,NA$
	defb 000h
l60_fin:
l70:	defw l70_fin,70		;8075   70
	defb 085h,023h,013h,02ch,048h,050h,028h,011h,029h,02ch,048h,050h,028h,012h,029h,02ch,048h,050h,028h,013h,029h,02ch,048h,050h	;8079   INPUT#2,HP(0),HP(1),HP(2),HP(3),HP(4),HP(5),HP(6),HP(7),HP(8),HP(9),HP(10),HP(11),HP(12),HP(13)
	defb 028h,014h,029h,02ch,048h,050h,028h,015h,029h,02ch,048h,050h,028h,016h,029h,02ch,048h,050h,028h,017h,029h,02ch,048h,050h	;8091
	defb 028h,018h,029h,02ch,048h,050h,028h,019h,029h,02ch,048h,050h,028h,01ah,029h,02ch,048h,050h,028h,00fh,00ah,029h,02ch,048h	;80a9
	defb 050h,028h,00fh,00bh,029h,02ch,048h,050h,028h,00fh,00ch,029h,02ch,048h,050h,028h,00fh,00dh,029h	;80c1
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;80d5   80
	defb 085h,023h,013h,02ch,049h,056h,028h,011h,029h,02ch,049h,056h,028h,012h,029h,02ch,049h,056h,028h,013h,029h,02ch,049h,056h	;80d9   INPUT#2,IV(0),IV(1),IV(2),IV(3),IV(4),IV(5),IV(6),IV(7),IV(8),IV(9)
	defb 028h,014h,029h,02ch,049h,056h,028h,015h,029h,02ch,049h,056h,028h,016h,029h,02ch,049h,056h,028h,017h,029h,02ch,049h,056h	;80f1
	defb 028h,018h,029h,02ch,049h,056h,028h,019h,029h,02ch,049h,056h,028h,01ah,029h	;8109
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;8119   90
	defb 085h,023h,013h,02ch,058h,059h,02ch,047h,058h	;811d   INPUT#2,XY,GX
	defb 000h
l90_fin:

; DA00 dice de donde se viene (1, de un pueblo) y XY es la casilla de este pueblo en el mapa
l100:	defw l100_fin,100		;8127   100
	defb 0b4h,023h,013h,03ah	;812b   CLOSE#2:
	defb 098h,020h,00ch,000h,0dah,02ch,012h,03ah	;812f   POKE &HDA00,1:
	defb 058h,059h,0efh,00ch,029h,0d3h	;8137   XY=&HD329
	defb 000h
l100_fin:

; Vacia la ventana, pone el tono de piel en el color 9 y carga los dibujos del pueblo en la pagina 1
l110:	defw l110_fin,110		;813e   110
	defb 0afh,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,02ch,042h,046h,03ah	;8142   LINE(26,26)-(137,137),0,BF:
	defb 0bdh,0efh,028h,01ah,02ch,018h,02ch,017h,02ch,014h,029h	;8158   COLOR=(9,7,6,3)
	defb 000h
l110_fin:
l120:	defw l120_fin,120		;8164   120
	defb 0d2h,050h,041h,047h,045h,02ch,012h,03ah	;8168   SETPAGE,1:
	defb 0cfh,022h,04dh,041h,054h,049h,02eh,044h,041h,054h,022h,02ch,053h,03ah	;8170   BLOAD"MATI.DAT",S:
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;817e   SETPAGE,0
	defb 000h
l120_fin:

; Con las cuatro joyas ganadas ya no hay pelea: no carga nada mas
l130:	defw l130_fin,130		;8186   130
	defb 08bh,020h,0ffh,097h,028h,00ch,00ah,0dah,029h,0efh,015h,020h,0dah	;818a   IF PEEK(&HDA0A)=4 THEN
	defb 020h,00eh,0beh,000h	;8197    190
	defb 000h
l130_fin:

; Los marcos de los menus y los cinco dibujos del heroe a la pagina 3, para el templo
l140:	defw l140_fin,140		;819c   140
	defb 0d6h,020h,022h,043h,04fh,04dh,02eh,044h,041h,054h,022h,020h,0d9h,020h,028h,00fh,080h,02ch,011h,029h,02ch,014h	;81a0   COPY "COM.DAT" TO (128,0),3
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;81b7   150
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,066h,029h,02ch,014h,020h,0d9h,020h,028h,011h,02ch,00fh	;81bb   COPY(128,0)-(191,102),3 TO (0,60),3
	defb 03ch,029h,02ch,014h	;81d3
	defb 000h
l150_fin:
l160:	defw l160_fin,160		;81d8   160
	defb 0d6h,028h,00fh,080h,02ch,00fh,06eh,029h,0f2h,028h,00fh,0c9h,02ch,00fh,0c6h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,046h	;81dc   COPY(128,110)-(201,198),3 TO (70,60),3
	defb 02ch,00fh,03ch,029h,02ch,014h	;81f4
	defb 000h
l160_fin:
l170:	defw l170_fin,170		;81fb   170
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;81ff   SETPAGE,3:
	defb 0afh,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,03bh,029h,02ch,011h,02ch,042h,046h,03ah	;8207   LINE(0,0)-(255,59),0,BF:
	defb 0afh,028h,00fh,096h,02ch,00fh,03ch,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0d3h,029h,02ch,011h,02ch,042h,046h	;821b   LINE(150,60)-(255,211),0,BF
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;8231   180
	defb 0cfh,022h,052h,041h,04eh,044h,045h,052h,02eh,044h,041h,054h,022h,02ch,053h,03ah	;8235   BLOAD"RANDER.DAT",S:
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;8245   SETPAGE,0
	defb 000h
l180_fin:

; Empieza la musica 2
l190:	defw l190_fin,190		;824d   190
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0cfh,0c1h,020h,0c9h,020h,0beh,0afh,0c3h	;8251   '●●●●●●●●●●   マチ ノ セッテイ
	defb 0b2h	;8269
	defb 000h
l190_fin:
l200:	defw l200_fin,200		;826b   200
	defb 059h,0efh,00fh,01ah,03ah	;826f   Y=26:
	defb 056h,0efh,00fh,089h,03ah	;8274   V=137:
	defb 0afh,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,02ch,042h,046h,03ah	;8279   LINE(26,26)-(137,137),0,BF:
	defb 058h,0efh,00fh,0a8h,03ah	;828f   X=168:
	defb 05ah,0efh,00fh,089h	;8294   Z=137
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;8299   210
	defb 05fh,053h,04fh,055h,054h,028h,013h,029h	;829d   _SOUT(2)
	defb 000h
l210_fin:

; El dibujo de la calle
l220:	defw l220_fin,220		;82a6   220
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,037h,02ch,00fh,043h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h,02ch,00fh	;82aa   COPY(0,0)-(55,67),1 TO (53,47),0
	defb 02fh,029h,02ch,011h	;82c2
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;82c7   230
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;82cb   IF INKEY$<>"" THEN
	defb 020h,00eh,0e6h,000h,020h	;82d4    230 
	defb 03ah,0a1h,020h,0bdh,020h,00fh,00fh	;82d9   ELSE COLOR 15
	defb 000h
l230_fin:

; El menu: aqui hay ademas un templo
l240:	defw l240_fin,240		;82e1   240
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;82e5   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,0f4h,0e4h,0deh,0f4h,0e6h,0eah,092h,0f9h,020h,020h,020h,020h,020h,020h,09ch,0deh,092h,0fdh,0e6h	;82ee   PRINT#1,"やと゛やにはいる      し゛いんにいく"
	defb 092h,098h,022h	;8306
	defb 000h
l240_fin:
;     Ir a la posada / Ir al templo
l250:	defw l250_fin,250		;830a   250
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;830e   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0eah,0e5h,09ch,086h,09dh,0f9h,020h,020h,020h,020h,020h,020h,020h,020h,0efh,0e1h,096h,0f7h,0e3h	;8317   PRINT#1,"はなしをする        まちからて゛る"
	defb 0deh,0f9h,022h	;832f
	defb 000h
l250_fin:
;     Hablar / Salir del pueblo
l260:	defw l260_fin,260		;8333   260
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;8337   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,096h,092h,0f3h,0e9h,086h,09dh,0f9h,020h,020h,020h,020h,020h,020h,020h,097h,0fbh,098h,09dh,0f9h	;8340   PRINT#1,"かいものをする       きろくする  ":
	defb 020h,020h,022h,03ah	;8358
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,00fh,02ch,00fh,0a4h,029h,02ch,00fh,00ah,03ah	;835c   PUTSPRITE 0,(15,164),10:
	defb 058h,0efh,00fh,00fh,03ah	;836c   X=15:
	defb 059h,0efh,00fh,0a4h,03ah	;8371   Y=164:
	defb 051h,0efh,012h	;8376   Q=1
	defb 000h
l260_fin:
;     Comprar / Guardar

; Mueve el cursor
l270:	defw l270_fin,270		;837a   270
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;837e   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;838e   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8395    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,054h,001h,020h	;83a7    340 
	defb 03ah,0a1h,020h,00eh,00eh,001h	;83ac   ELSE 270
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;83b3   280
	defb 095h,020h,053h,020h,089h,020h,00eh,022h,001h,02ch,00eh,00eh,001h,02ch,00eh,02ch,001h,02ch,00eh,00eh,001h,02ch,00eh,036h	;83b7   ON S GOTO 290,270,300,270,310,270,320,270
	defb 001h,02ch,00eh,00eh,001h,02ch,00eh,040h,001h,02ch,00eh,00eh,001h	;83cf
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;83dd   290
	defb 08bh,020h,059h,0efh,00fh,0a4h,020h,0dah	;83e1   IF Y=164 THEN
	defb 020h,00eh,00eh,001h,020h	;83e9    270 
	defb 03ah,0a1h,020h,059h,0efh,059h,0f2h,00fh,00ah,03ah	;83ee   ELSE Y=Y-10:
	defb 051h,0efh,051h,0f2h,012h,03ah	;83f8   Q=Q-1:
	defb 089h,020h,00eh,04ah,001h	;83fe   GOTO 330
	defb 000h
l290_fin:
l300:	defw l300_fin,300		;8404   300
	defb 08bh,020h,058h,0efh,00fh,07fh,020h,0dah	;8408   IF X=127 THEN
	defb 020h,00eh,00eh,001h,020h	;8410    270 
	defb 03ah,0a1h,020h,058h,0efh,00fh,07fh,03ah	;8415   ELSE X=127:
	defb 051h,0efh,051h,0f1h,014h,03ah	;841d   Q=Q+3:
	defb 089h,020h,00eh,04ah,001h	;8423   GOTO 330
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;8429   310
	defb 08bh,020h,059h,0efh,00fh,0b8h,020h,0dah	;842d   IF Y=184 THEN
	defb 020h,00eh,00eh,001h,020h	;8435    270 
	defb 03ah,0a1h,020h,059h,0efh,059h,0f1h,00fh,00ah,03ah	;843a   ELSE Y=Y+10:
	defb 051h,0efh,051h,0f1h,012h,03ah	;8444   Q=Q+1:
	defb 089h,020h,00eh,04ah,001h	;844a   GOTO 330
	defb 000h
l310_fin:
l320:	defw l320_fin,320		;8450   320
	defb 08bh,020h,058h,0efh,00fh,00fh,020h,0dah	;8454   IF X=15 THEN
	defb 020h,00eh,00eh,001h,020h	;845c    270 
	defb 03ah,0a1h,020h,058h,0efh,00fh,00fh,03ah	;8461   ELSE X=15:
	defb 051h,0efh,051h,0f2h,014h,03ah	;8469   Q=Q-3:
	defb 089h,020h,00eh,04ah,001h	;846f   GOTO 330
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;8475   330
	defb 0b3h,0c7h,020h,011h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00ah,03ah	;8479   PUTSPRITE 0,(X,Y),10:
	defb 08dh,020h,00eh,04eh,007h,03ah	;8487   GOSUB 1870:
	defb 089h,020h,00eh,00eh,001h	;848d   GOTO 270
	defb 000h
l330_fin:

; A lo que se haya elegido
l340:	defw l340_fin,340		;8493   340
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8497   PUTSPRITE 0,(0,215):
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;84a3   LINE(11,161)-(249,199),0,BF
	defb 000h
l340_fin:
l350:	defw l350_fin,350		;84b9   350
	defb 095h,020h,051h,020h,089h,020h,00eh,068h,001h,02ch,00eh,008h,002h,02ch,00eh,016h,003h,02ch,00eh,0c6h,007h,02ch,00eh,0f0h	;84bd   ON Q GOTO 360,520,790,1990,1520,1130
	defb 005h,02ch,00eh,06ah,004h	;84d5
	defb 000h
l350_fin:

; La posada: dice el precio y pregunta
l360:	defw l360_fin,360		;84db   360
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0d4h,0c4h,0deh,0d4h	;84df   '●●●●●●●●●●   ヤト゛ヤ
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;84f4   370
	defb 0d6h,028h,00fh,0a8h,02ch,011h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,043h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h,02ch	;84f8   COPY(168,0)-(223,67),1 TO (53,47),0
	defb 00fh,02fh,029h,02ch,011h	;8510
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;8516   380
	defb 059h,0efh,00fh,0a5h,03ah	;851a   Y=165:
	defb 041h,024h,0efh,022h,092h,0f7h,08fh,09ch,08ch,092h,0efh,09eh,0a1h,040h,0ebh,0e4h,0eah,0deh,0fdh,020h,034h,030h,047h,04ch	;851f   A$="いらっしゃいませ。@ひとは゛ん 40GLて゛すか゛ おとまりになりますか?^":
	defb 0e3h,0deh,09dh,096h,0deh,020h,095h,0e4h,0efh,0f8h,0e6h,0e5h,0f8h,0efh,09dh,096h,03fh,05eh,022h,03ah	;8537
	defb 08dh,020h,00eh,0a4h,006h	;854b   GOSUB 1700
	defb 000h
l380_fin:
;     Bienvenido. / Una noche son 40 GL. Se queda?
l390:	defw l390_fin,390		;8551   390
	defb 08dh,020h,00eh,0cch,006h,03ah	;8555   GOSUB 1740:
	defb 08bh,020h,051h,0efh,012h,020h,0dah	;855b   IF Q=1 THEN
	defb 020h,00eh,09ah,001h	;8562    410
	defb 000h
l390_fin:

; "Vuelva cuando quiera"
l400:	defw l400_fin,400		;8567   400
	defb 059h,0efh,00fh,0b9h,03ah	;856b   Y=185:
	defb 041h,024h,0efh,022h,0efh,0e0h,020h,095h,0e0h,0e1h,0f6h,0f8h,098h,0e0h,0deh,09bh,092h,0a1h,05eh,022h,03ah	;8570   A$="また おたちよりくた゛さい。^":
	defb 08dh,020h,00eh,0a4h,006h,03ah	;8585   GOSUB 1700:
	defb 089h,020h,00eh,0f4h,001h	;858b   GOTO 500
	defb 000h
l400_fin:
;     Vuelva cuando quiera.

; No llega el dinero
l410:	defw l410_fin,410		;8591   410
	defb 08bh,020h,048h,050h,028h,01ah,029h,0f0h,00fh,028h,020h,0dah	;8595   IF HP(9)<40 THEN
	defb 020h,059h,0efh,00fh,0b9h,03ah	;85a1    Y=185:
	defb 041h,024h,0efh,022h,0f3h,093h,09ch,0fch,099h,091h,0f8h,0efh,09eh,0fdh,096h,0deh,020h,095h,096h,0e8h,096h,0deh,0e0h,0f8h	;85a7   A$="もうしわけありませんか゛ おかねか゛たりないようて゛す。@また おたちよりくた゛さい。^":
	defb 0e5h,092h,0f6h,093h,0e3h,0deh,09dh,0a1h,040h,0efh,0e0h,020h,095h,0e0h,0e1h,0f6h,0f8h,098h,0e0h,0deh,09bh,092h,0a1h,05eh	;85bf
	defb 022h,03ah	;85d7
	defb 08dh,020h,00eh,0a4h,006h,03ah	;85d9   GOSUB 1700:
	defb 089h,020h,00eh,090h,001h	;85df   GOTO 400
	defb 000h
l410_fin:
;     Lo siento mucho, pero no le llega el dinero. / Vuelva cuando quiera.

; Cobra y llena HP y MP
l420:	defw l420_fin,420		;85e5   420
	defb 059h,0efh,00fh,0b9h,03ah	;85e9   Y=185:
	defb 041h,024h,0efh,022h,0e3h,0deh,0eah,020h,09ah,0deh,0f5h,08fh,098h,0f8h,095h,0f4h,09dh,0f0h,098h,0e0h,0deh,09bh,092h,0a1h	;85ee   A$="て゛は こ゛ゆっくりおやすみくた゛さい。^":
	defb 05eh,022h,03ah	;8606
	defb 08dh,020h,00eh,0a4h,006h,03ah	;8609   GOSUB 1700:
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f2h,00fh,028h,03ah	;860f   HP(9)=HP(9)-40:
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h,03ah	;861e   HP(1)=HP(7):
	defb 048h,050h,028h,013h,029h,0efh,048h,050h,028h,019h,029h	;862a   HP(2)=HP(8)
	defb 000h
l420_fin:
;     Que descanse.

; Noche: apaga la pantalla, repinta los numeros y la enciende
l430:	defw l430_fin,430		;8636   430
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f6h,020h,00ch,0bfh,000h,03ah	;863a   VDP(1)=VDP(1) AND &HBF:
	defb 08dh,020h,00eh,058h,007h	;864a   GOSUB 1880
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;8650   440
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00ah	;8654   FOR I=0 TO 10
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;865f   450
	defb 0c2h,028h,00fh,0d2h,02ch,049h,0f3h,01ah,0f1h,00fh,014h,029h,03ah	;8663   PSET(210,I*9+20):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,049h,029h	;8670   PRINT#1,USING"&   &";MID$(STR$(HP(I)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;8688
	defb 083h	;868f   NEXT
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;8691   460
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;8695   LINE(11,161)-(249,199),0,BF
	defb 000h
l460_fin:
l470:	defw l470_fin,470		;86ab   470
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f7h,020h,00ch,040h,000h,03ah	;86af   VDP(1)=VDP(1) OR &H40:
	defb 05fh,053h,04fh,055h,054h,028h,013h,029h	;86bf   _SOUT(2)
	defb 000h
l470_fin:

; "Buenos dias", y cuanto falta para el nivel siguiente
l480:	defw l480_fin,480		;86c8   480
	defb 059h,0efh,00fh,0a5h,03ah	;86cc   Y=165:
	defb 041h,024h,0efh,022h,095h,0eah,0f6h,093h,020h,09ah,0deh,09bh,0deh,092h,0efh,09dh,0a1h,040h,0e3h,0deh,0eah,020h,095h,097h	;86d1   A$="おはよう こ゛さ゛います。@て゛は おきをつけて いってらっしゃいませ。^"
	defb 086h,0e2h,099h,0e3h,020h,092h,08fh,0e3h,0f7h,08fh,09ch,08ch,092h,0efh,09eh,0a1h,05eh,022h	;86e9
	defb 000h
l480_fin:
;     Buenos dias. / Tenga cuidado en el camino.
l490:	defw l490_fin,490		;86fc   490
	defb 08dh,020h,00eh,0a4h,006h,03ah	;8700   GOSUB 1700:
	defb 059h,0efh,00fh,0b9h,03ah	;8706   Y=185:
	defb 089h,020h,00eh,0aah,005h	;870b   GOTO 1450
	defb 000h
l490_fin:

; Espera una tecla y vuelve al menu
l500:	defw l500_fin,500		;8711   500
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;8715   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh	;872d
	defb 00dh,029h,020h,0dah	;8745
	defb 020h,0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;8749    LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0dch,000h,020h	;8760   GOTO 220 
	defb 03ah,0a1h,020h,00eh,0f4h,001h	;8766   ELSE 500
	defb 000h
l500_fin:

; Espera una tecla y vuelve a la lista de vecinos
l510:	defw l510_fin,510		;876d   510
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;8771   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh	;8789
	defb 00dh,029h,020h,0dah	;87a1
	defb 020h,0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;87a5    LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,008h,002h,020h	;87bc   GOTO 520 
	defb 03ah,0a1h,020h,00eh,0feh,001h	;87c2   ELSE 510
	defb 000h
l510_fin:

; Los vecinos con los que se puede hablar
l520:	defw l520_fin,520		;87c9   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0cah,0c5h,0bch	;87cd   '●●●●●●●●●●   ハナシ
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;87e1   530
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,037h,02ch,00fh,043h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h,02ch,00fh	;87e5   COPY(0,0)-(55,67),1 TO (53,47),0
	defb 02fh,029h,02ch,011h	;87fd
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;8802   540
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8806   IF INKEY$<>"" THEN
	defb 020h,00eh,01ch,002h	;880f    540
	defb 000h
l540_fin:

; Los vecinos: Chakirin, el viejo Tanji, Gonji, Rossam y el jefe del pueblo
l550:	defw l550_fin,550		;8814   550
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8818   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,0c1h,0ach,0b7h,0d8h,0ddh,020h,020h,020h,020h,020h,020h,020h,020h,020h,0dbh,0afh,0bbh,0d1h,022h	;8821   PRINT#1,"チャキリン         ロッサム"
	defb 000h
l550_fin:
;     Chakirin / Rossam
l560:	defw l560_fin,560		;883a   560
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;883e   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0c0h,0ddh,0bch,0deh,09ch,0deh,092h,020h,020h,020h,020h,020h,020h,020h,09fh,0fdh,0e1h,08eh,093h	;8847   PRINT#1,"タンシ゛し゛い       そんちょう"
	defb 022h	;885f
	defb 000h
l560_fin:
;     El viejo Tanji / El jefe del pueblo
l570:	defw l570_fin,570		;8861   570
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;8865   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,0bah,0deh,0ddh,0bch,0deh,020h,020h,020h,020h,020h,020h,020h,020h,020h,0bah,0cfh,0ddh,0c4h,0deh	;886e   PRINT#1,"コ゛ンシ゛         コマント゛にもと゛る"
	defb 0e6h,0f3h,0e4h,0deh,0f9h,022h	;8886
	defb 000h
l570_fin:
;     Gonji / Volver a las ordenes

; Elige vecino
l580:	defw l580_fin,580		;888d   580
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,00fh,02ch,00fh,0a4h,029h,02ch,00fh,00ah,03ah	;8891   PUTSPRITE 0,(15,164),10:
	defb 058h,0efh,00fh,00fh,03ah	;88a1   X=15:
	defb 059h,0efh,00fh,0a4h,03ah	;88a6   Y=164:
	defb 051h,0efh,012h	;88ab   Q=1
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;88af   590
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;88b3   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;88c3   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;88ca    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,094h,002h,020h	;88dc    660 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;88e1   ELSE IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0a8h,002h,020h	;88f8    680 
	defb 03ah,0a1h,020h,00eh,04eh,002h	;88fd   ELSE 590
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;8904   600
	defb 095h,020h,053h,020h,089h,020h,00eh,062h,002h,02ch,00eh,04eh,002h,02ch,00eh,06ch,002h,02ch,00eh,04eh,002h,02ch,00eh,076h	;8908   ON S GOTO 610,590,620,590,630,590,640,590
	defb 002h,02ch,00eh,04eh,002h,02ch,00eh,080h,002h,02ch,00eh,04eh,002h	;8920
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;892e   610
	defb 08bh,020h,059h,0efh,00fh,0a4h,020h,0dah	;8932   IF Y=164 THEN
	defb 020h,00eh,04eh,002h,020h	;893a    590 
	defb 03ah,0a1h,020h,059h,0efh,059h,0f2h,00fh,00ah,03ah	;893f   ELSE Y=Y-10:
	defb 051h,0efh,051h,0f2h,012h,03ah	;8949   Q=Q-1:
	defb 089h,020h,00eh,08ah,002h	;894f   GOTO 650
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;8955   620
	defb 08bh,020h,058h,0efh,00fh,07fh,020h,0dah	;8959   IF X=127 THEN
	defb 020h,00eh,04eh,002h,020h	;8961    590 
	defb 03ah,0a1h,020h,058h,0efh,00fh,07fh,03ah	;8966   ELSE X=127:
	defb 051h,0efh,051h,0f1h,014h,03ah	;896e   Q=Q+3:
	defb 089h,020h,00eh,08ah,002h	;8974   GOTO 650
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;897a   630
	defb 08bh,020h,059h,0efh,00fh,0b8h,020h,0dah	;897e   IF Y=184 THEN
	defb 020h,00eh,04eh,002h,020h	;8986    590 
	defb 03ah,0a1h,020h,059h,0efh,059h,0f1h,00fh,00ah,03ah	;898b   ELSE Y=Y+10:
	defb 051h,0efh,051h,0f1h,012h,03ah	;8995   Q=Q+1:
	defb 089h,020h,00eh,08ah,002h	;899b   GOTO 650
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;89a1   640
	defb 08bh,020h,058h,0efh,00fh,00fh,020h,0dah	;89a5   IF X=15 THEN
	defb 020h,00eh,04eh,002h,020h	;89ad    590 
	defb 03ah,0a1h,020h,058h,0efh,00fh,00fh,03ah	;89b2   ELSE X=15:
	defb 051h,0efh,051h,0f2h,014h,03ah	;89ba   Q=Q-3:
	defb 089h,020h,00eh,08ah,002h	;89c0   GOTO 650
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;89c6   650
	defb 0b3h,0c7h,020h,011h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00ah,03ah	;89ca   PUTSPRITE 0,(X,Y),10:
	defb 08dh,020h,00eh,04eh,007h,03ah	;89d8   GOSUB 1870:
	defb 089h,020h,00eh,04eh,002h	;89de   GOTO 590
	defb 000h
l650_fin:

; A lo que dice cada uno
l660:	defw l660_fin,660		;89e4   660
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;89e8   PUTSPRITE 0,(0,215):
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;89f4   LINE(11,161)-(249,199),0,BF
	defb 000h
l660_fin:
l670:	defw l670_fin,670		;8a0a   670
	defb 095h,020h,051h,020h,089h,020h,00eh,0b2h,002h,02ch,00eh,0c6h,002h,02ch,00eh,0dah,002h,02ch,00eh,0eeh,002h,02ch,00eh,002h	;8a0e   ON Q GOTO 690,710,730,750,770,680
	defb 003h,02ch,00eh,0a8h,002h	;8a26
	defb 000h
l670_fin:

; Vuelve al menu
l680:	defw l680_fin,680		;8a2c   680
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8a30   PUTSPRITE 0,(0,215):
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;8a3c   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0e6h,000h	;8a52   GOTO 230
	defb 000h
l680_fin:

; Lo que dice cada vecino, con su dibujo
l690:	defw l690_fin,690		;8a58   690
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,044h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h	;8a5c   COPY(168,68)-(223,135),1 TO (53,47),0
	defb 02ch,00fh,02fh,029h,02ch,011h	;8a74
	defb 000h
l690_fin:

; Chakirin: "vienes de la isla de al lado? Creia que ya no podia llegar nadie"
l700:	defw l700_fin,700		;8a7b   700
	defb 059h,0efh,00fh,0a5h,03ah	;8a7f   Y=165:
	defb 041h,024h,0efh,022h,02ah,0c1h,0ach,0b7h,0d8h,0ddh,040h,097h,0f0h,0eah,020h,0e4h,0e5h,0f8h,0e9h,09ch,0efh,096h,0f7h,097h	;8a84   A$="*チャキリン@きみは となりのしまからきたのかい?@もう た゛れもこれないと おもっていたよ。^":
	defb 0e0h,0e9h,096h,092h,03fh,040h,0f3h,093h,020h,0e0h,0deh,0fah,0f3h,09ah,0fah,0e5h,092h,0e4h,020h,095h,0f3h,08fh,0e3h,092h	;8a9c
	defb 0e0h,0f6h,0a1h,05eh,022h,03ah	;8ab4
	defb 08dh,020h,00eh,0a4h,006h,03ah	;8aba   GOSUB 1700:
	defb 089h,020h,00eh,0feh,001h	;8ac0   GOTO 510
	defb 000h
l700_fin:
;     *Chakirin / Vienes de la isla de al lado? / Creia que ya no podia llegar nadie.

; Lo que dice cada vecino, con su dibujo
l710:	defw l710_fin,710		;8ac6   710
	defb 0d6h,028h,011h,02ch,00fh,044h,029h,0f2h,028h,00fh,037h,02ch,00fh,087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h,02ch	;8aca   COPY(0,68)-(55,135),1 TO (53,47),0
	defb 00fh,02fh,029h,02ch,011h	;8ae2
	defb 000h
l710_fin:

; Tanji: "para entrar en el castillo hacen falta los cinco emblemas"
l720:	defw l720_fin,720		;8ae8   720
	defb 059h,0efh,00fh,0a5h,03ah	;8aec   Y=165:
	defb 041h,024h,0efh,022h,02ah,0c0h,0ddh,0bch,0deh,09ch,0deh,092h,040h,097h,0f0h,0eah,020h,035h,0e2h,0e9h,0f3h,0fdh,09ch,08eh	;8af1   A$="*タンシ゛し゛い@きみは 5つのもんしょうを しっているかい?@あの しろにはいるには 5つのもんしょうか゛ないと@た゛めた゛よ。^":
	defb 093h,086h,020h,09ch,08fh,0e3h,092h,0f9h,096h,092h,03fh,040h,091h,0e9h,020h,09ch,0fbh,0e6h,0eah,092h,0f9h,0e6h,0eah,020h	;8b09
	defb 035h,0e2h,0e9h,0f3h,0fdh,09ch,08eh,093h,096h,0deh,0e5h,092h,0e4h,040h,0e0h,0deh,0f2h,0e0h,0deh,0f6h,0a1h,05eh,022h,03ah	;8b21
	defb 08dh,020h,00eh,0a4h,006h,03ah	;8b39   GOSUB 1700:
	defb 089h,020h,00eh,0feh,001h	;8b3f   GOTO 510
	defb 000h
l720_fin:
;     *El viejo Tanji / Conoces los cinco emblemas? / Sin los cinco emblemas no se puede / entrar en el castillo.

; Lo que dice cada vecino, con su dibujo
l730:	defw l730_fin,730		;8b45   730
	defb 0d6h,028h,00fh,038h,02ch,00fh,044h,029h,0f2h,028h,00fh,06fh,02ch,00fh,087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h	;8b49   COPY(56,68)-(111,135),1 TO (53,47),0
	defb 02ch,00fh,02fh,029h,02ch,011h	;8b61
	defb 000h
l730_fin:

; Gonji: "en el templo, si vences a tu sombra, te dan una joya"
l740:	defw l740_fin,740		;8b68   740
	defb 059h,0efh,00fh,0a5h,03ah	;8b6c   Y=165:
	defb 041h,024h,0efh,022h,02ah,0bah,0deh,0ddh,0bch,0deh,040h,09ah,0e9h,0efh,0e1h,0e9h,020h,09ch,0deh,092h,0fdh,0e3h,0deh,020h	;8b71   A$="*コ゛ンシ゛@このまちの し゛いんて゛ し゛ふ゛んのかけ゛と@たたかってかつと ほうせきか゛もらえるんた゛。@きみも いってみなよ。^":
	defb 09ch,0deh,0ech,0deh,0fdh,0e9h,096h,099h,0deh,0e4h,040h,0e0h,0e0h,096h,08fh,0e3h,096h,0e2h,0e4h,020h,0eeh,093h,09eh,097h	;8b89
	defb 096h,0deh,0f3h,0f7h,094h,0f9h,0fdh,0e0h,0deh,0a1h,040h,097h,0f0h,0f3h,020h,092h,08fh,0e3h,0f0h,0e5h,0f6h,0a1h,05eh,022h	;8ba1
	defb 03ah	;8bb9
	defb 08dh,020h,00eh,0a4h,006h,03ah	;8bba   GOSUB 1700:
	defb 089h,020h,00eh,0feh,001h	;8bc0   GOTO 510
	defb 000h
l740_fin:
;     *Gonji / En el templo de este pueblo luchas / con tu propia sombra y, si ganas, te dan una joya. / Prueba tu tambien.

; Lo que dice cada vecino, con su dibujo
l750:	defw l750_fin,750		;8bc6   750
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,044h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h	;8bca   COPY(168,68)-(223,135),1 TO (53,47),0
	defb 02ch,00fh,02fh,029h,02ch,011h	;8be2
	defb 000h
l750_fin:

; Rossam: "el espejo divino puede encerrar el poder del mal"
l760:	defw l760_fin,760		;8be9   760
	defb 059h,0efh,00fh,0a5h,03ah	;8bed   Y=165:
	defb 041h,024h,0efh,022h,02ah,0dbh,0afh,0bbh,0d1h,040h,096h,0f0h,0e9h,096h,096h,0deh,0f0h,0eah,020h,091h,098h,0e9h,0e1h,096h	;8bf2   A$="*ロッサム@かみのかか゛みは あくのちからを ふうし゛こめる@ことか゛ て゛きるんた゛って。@ほ゛くの おやし゛か゛ そういってたなあ。^":
	defb 0f7h,086h,020h,0ech,093h,09ch,0deh,09ah,0f2h,0f9h,040h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0f9h,0fdh,0e0h,0deh,08fh	;8c0a
	defb 0e3h,0a1h,040h,0eeh,0deh,098h,0e9h,020h,095h,0f4h,09ch,0deh,096h,0deh,020h,09fh,093h,092h,08fh,0e3h,0e0h,0e5h,091h,0a1h	;8c22
	defb 05eh,022h,03ah	;8c3a
	defb 08dh,020h,00eh,0a4h,006h,03ah	;8c3d   GOSUB 1700:
	defb 089h,020h,00eh,0feh,001h	;8c43   GOTO 510
	defb 000h
l760_fin:
;     *Rossam / Dicen que el espejo divino / puede encerrar el poder del mal. / Me lo contaba mi padre.

; Lo que dice cada vecino, con su dibujo
l770:	defw l770_fin,770		;8c49   770
	defb 0d6h,028h,011h,02ch,00fh,044h,029h,0f2h,028h,00fh,037h,02ch,00fh,087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h,02ch	;8c4d   COPY(0,68)-(55,135),1 TO (53,47),0
	defb 00fh,02fh,029h,02ch,011h	;8c65
	defb 000h
l770_fin:

; El jefe: "no puedo hacer nada por ti, pero descansa"
l780:	defw l780_fin,780		;8c6b   780
	defb 059h,0efh,00fh,0a5h,03ah	;8c6f   Y=165:
	defb 041h,024h,0efh,022h,02ah,09fh,0fdh,0e1h,08eh,093h,040h,097h,0f0h,0e6h,0eah,020h,0e5h,0e6h,0f3h,09ch,0e3h,0f4h,0fah,0e5h	;8c74   A$="*そんちょう@きみには なにもしてやれないか゛ ゆっくりしていって@くた゛さい。^":
	defb 092h,096h,0deh,020h,0f5h,08fh,098h,0f8h,09ch,0e3h,092h,08fh,0e3h,040h,098h,0e0h,0deh,09bh,092h,0a1h,05eh,022h,03ah	;8c8c
	defb 08dh,020h,00eh,0a4h,006h,03ah	;8ca3   GOSUB 1700:
	defb 089h,020h,00eh,0feh,001h	;8ca9   GOTO 510
	defb 000h
l780_fin:
;     *El jefe del pueblo / No puedo hacer nada por ti, / pero quedate cuanto quieras.

; La tienda: pregunta si se quiere ver lo que hay
l790:	defw l790_fin,790		;8caf   790
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0b6h,0b2h,0d3h,0c9h	;8cb3   '●●●●●●●●●●   カイモノ
	defb 000h
l790_fin:
l800:	defw l800_fin,800		;8cc8   800
	defb 0d6h,028h,00fh,070h,02ch,011h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,043h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h,02ch	;8ccc   COPY(112,0)-(167,67),1 TO (53,47),0
	defb 00fh,02fh,029h,02ch,011h	;8ce4
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;8cea   810
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8cee   IF INKEY$<>"" THEN
	defb 020h,00eh,02ah,003h	;8cf7    810
	defb 000h
l810_fin:
l820:	defw l820_fin,820		;8cfc   820
	defb 059h,0efh,00fh,0a5h,03ah	;8d00   Y=165:
	defb 041h,024h,0efh,022h,02ah,0f0h,09eh,0e9h,09ch,08dh,09ch,0deh,0fdh,040h,09ah,09ah,0eah,020h,0e5h,0fdh,0e3h,0deh,0f3h,020h	;8d05   A$="*みせのしゅし゛ん@ここは なんて゛も うっている みせた゛。@うっているものを みるかい?^":
	defb 093h,08fh,0e3h,092h,0f9h,020h,0f0h,09eh,0e0h,0deh,0a1h,040h,093h,08fh,0e3h,092h,0f9h,0f3h,0e9h,086h,020h,0f0h,0f9h,096h	;8d1d
	defb 092h,03fh,05eh,022h,03ah	;8d35
	defb 08dh,020h,00eh,0a4h,006h,03ah	;8d3a   GOSUB 1700:
	defb 08dh,020h,00eh,0d6h,006h,03ah	;8d40   GOSUB 1750:
	defb 08dh,020h,00eh,03ah,007h	;8d46   GOSUB 1850
	defb 000h
l820_fin:
;     *El tendero / En esta tienda hay de todo. / Quieres ver lo que vendo?
l830:	defw l830_fin,830		;8d4c   830
	defb 08bh,020h,051h,0efh,013h,020h,0dah	;8d50   IF Q=2 THEN
	defb 020h,059h,0efh,00fh,0b9h,03ah	;8d57    Y=185:
	defb 041h,024h,0efh,022h,096h,092h,0e0h,098h,0e5h,08fh,0e0h,0f7h,020h,0efh,0e0h,097h,0e5h,0f6h,0a1h,05eh,022h,03ah	;8d5d   A$="かいたくなったら またきなよ。^":
	defb 08dh,020h,00eh,0a4h,006h,03ah	;8d73   GOSUB 1700:
	defb 089h,020h,00eh,0f4h,001h	;8d79   GOTO 500
	defb 000h
l830_fin:
;     Vuelve cuando quieras comprar.

; La lista con los precios
l840:	defw l840_fin,840		;8d7f   840
	defb 059h,0efh,00fh,0b9h,03ah	;8d83   Y=185:
	defb 041h,024h,0efh,022h,0e5h,0e6h,086h,020h,096h,093h,0fdh,0e0h,0deh,092h,03fh,05eh,022h,03ah	;8d88   A$="なにを かうんた゛い?^":
	defb 08dh,020h,00eh,0a4h,006h	;8d9a   GOSUB 1700
	defb 000h
l840_fin:
;     Que te llevas?

; La lista, de cinco articulos
l850:	defw l850_fin,850		;8da0   850
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,099h,02ch,00fh,086h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,00ah	;8da4   COPY(10,80)-(153,134),0 TO (10,80),2:
	defb 02ch,00fh,050h,029h,02ch,013h,03ah	;8dbc
	defb 0afh,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,099h,02ch,00fh,086h,029h,02ch,011h,02ch,042h,046h,03ah	;8dc3   LINE(10,80)-(153,134),0,BF:
	defb 0afh,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,099h,02ch,00fh,086h,029h,02ch,00fh,00fh,02ch,042h	;8dd9   LINE(10,80)-(153,134),15,B
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;8def   860
	defb 08ch,020h,00eh,094h,007h,03ah	;8df3   RESTORE 1940:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,015h,03ah	;8df9   FOR I=0 TO 4:
	defb 087h,020h,041h,024h,03ah	;8e03   READ A$:
	defb 0c2h,028h,00fh,019h,02ch,049h,0f3h,01ah,0f1h,00fh,056h,029h,03ah	;8e08   PSET(25,I*9+86):
	defb 091h,023h,012h,02ch,041h,024h,03ah	;8e15   PRINT#1,A$:
	defb 083h,03ah	;8e1c   NEXT:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h,03ah	;8e1e   FOR I=1 TO 5:
	defb 087h,020h,04eh,024h,028h,049h,029h,03ah	;8e28   READ N$(I):
	defb 083h,03ah	;8e30   NEXT:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h,03ah	;8e32   FOR I=1 TO 5:
	defb 087h,020h,04eh,028h,049h,029h,03ah	;8e3c   READ N(I):
	defb 083h	;8e43   NEXT
	defb 000h
l860_fin:

; Elige articulo
l870:	defw l870_fin,870		;8e45   870
	defb 059h,0efh,00fh,055h,03ah	;8e49   Y=85:
	defb 051h,0efh,012h,03ah	;8e4e   Q=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,010h,02ch,059h,029h,02ch,00fh,00ah	;8e52   PUTSPRITE 0,(16,Y),10
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;8e61   880
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;8e65   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;8e75   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8e7c    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0a2h,003h,020h	;8e91    930 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8e96   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0ach,003h,020h	;8eaa    940 
	defb 03ah,0a1h,020h,00eh,070h,003h	;8eaf   ELSE 880
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;8eb6   890
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;8eba   IF S=1 AND Q>1 THEN
	defb 020h,059h,0efh,059h,0f2h,01ah,03ah	;8ec7    Y=Y-9:
	defb 051h,0efh,051h,0f2h,012h,03ah	;8ece   Q=Q-1:
	defb 089h,020h,00eh,098h,003h	;8ed4   GOTO 920
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;8eda   900
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,016h,020h,0dah	;8ede   IF S=5 AND Q<5 THEN
	defb 020h,059h,0efh,059h,0f1h,01ah,03ah	;8eeb    Y=Y+9:
	defb 051h,0efh,051h,0f1h,012h,03ah	;8ef2   Q=Q+1:
	defb 089h,020h,00eh,098h,003h	;8ef8   GOTO 920
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;8efe   910
	defb 089h,020h,00eh,070h,003h	;8f02   GOTO 880
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;8f08   920
	defb 08dh,020h,00eh,04eh,007h,03ah	;8f0c   GOSUB 1870:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,010h,02ch,059h,029h,02ch,00fh,00ah,03ah	;8f12   PUTSPRITE 0,(16,Y),10:
	defb 089h,020h,00eh,070h,003h	;8f21   GOTO 880
	defb 000h
l920_fin:

; Se deja
l930:	defw l930_fin,930		;8f27   930
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8f2b   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,099h,02ch,00fh,086h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,00ah	;8f37   COPY(10,80)-(153,134),2 TO (10,80),0:
	defb 02ch,00fh,050h,029h,02ch,011h,03ah	;8f4f
	defb 08dh,020h,00eh,03ah,007h,03ah	;8f56   GOSUB 1850:
	defb 058h,0efh,00fh,016h,03ah	;8f5c   X=22:
	defb 051h,0efh,013h,03ah	;8f61   Q=2:
	defb 089h,020h,00eh,03eh,003h	;8f65   GOTO 830
	defb 000h
l930_fin:

; Mira si llega el dinero
l940:	defw l940_fin,940		;8f6b   940
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8f6f   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,099h,02ch,00fh,086h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,00ah	;8f7b   COPY(10,80)-(153,134),2 TO (10,80),0:
	defb 02ch,00fh,050h,029h,02ch,011h,03ah	;8f93
	defb 08dh,020h,00eh,03ah,007h,03ah	;8f9a   GOSUB 1850:
	defb 08bh,020h,048h,050h,028h,01ah,029h,0f2h,04eh,028h,051h,029h,0eeh,0f2h,012h,020h,0dah	;8fa0   IF HP(9)-N(Q)>-1 THEN
	defb 020h,00eh,0c0h,003h	;8fb1    960
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;8fb6   950
	defb 059h,0efh,00fh,0b9h,03ah	;8fba   Y=185:
	defb 041h,024h,0efh,022h,095h,097h,08ch,098h,09bh,0fdh,020h,095h,096h,0e8h,096h,0deh,0e0h,0f8h,0e5h,092h,0f6h,0a1h,040h,05eh	;8fbf   A$="おきゃくさん おかねか゛たりないよ。@^":
	defb 022h,03ah	;8fd7
	defb 08dh,020h,00eh,0a4h,006h,03ah	;8fd9   GOSUB 1700:
	defb 089h,020h,00eh,056h,004h	;8fdf   GOTO 1110
	defb 000h
l950_fin:
;     Senior, no le llega el dinero.

; Hierbas y demas van a la bolsa: busca un hueco de los diez
l960:	defw l960_fin,960		;8fe5   960
	defb 08bh,020h,051h,0f0h,013h,020h,0dah	;8fe9   IF Q<2 THEN
	defb 020h,00eh,0d4h,003h	;8ff0    980
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;8ff5   970
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,01ah,03ah	;8ff9   FOR J=0 TO 9:
	defb 08bh,020h,049h,056h,028h,04ah,029h,020h,0dah	;9003   IF IV(J) THEN
	defb 020h,083h,03ah	;900c    NEXT:
	defb 059h,0efh,00fh,0b9h,03ah	;900f   Y=185:
	defb 041h,024h,0efh,022h,095h,097h,08ch,098h,09bh,0fdh,0eah,020h,09ah,0fah,092h,09ch,0deh,08eh,093h,020h,0f3h,0e3h,0e5h,092h	;9014   A$="おきゃくさんは これいし゛ょう もてないようて゛す。@^":
	defb 0f6h,093h,0e3h,0deh,09dh,0a1h,040h,05eh,022h,03ah	;902c
	defb 08dh,020h,00eh,0a4h,006h,03ah	;9036   GOSUB 1700:
	defb 089h,020h,00eh,056h,004h	;903c   GOTO 1110
	defb 000h
l970_fin:
;     Senior, no puede llevar nada mas.

; Cobra
l980:	defw l980_fin,980		;9042   980
	defb 059h,0efh,00fh,0b9h,03ah	;9046   Y=185:
	defb 041h,024h,0efh,04eh,024h,028h,051h,029h,0f1h,022h,0e0h,0deh,0e8h,0a1h,040h,0e4h,0deh,093h,0f3h,020h,091h,0f8h,096h,0deh	;904b   A$=N$(Q)+"た゛ね。@と゛うも ありか゛とう。@^":
	defb 0e4h,093h,0a1h,040h,05eh,022h,03ah	;9063
	defb 08dh,020h,00eh,0a4h,006h	;906a   GOSUB 1700
	defb 000h
l980_fin:
;     , verdad? / Muchas gracias.
l990:	defw l990_fin,990		;9070   990
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f2h,04eh,028h,051h,029h	;9074   HP(9)=HP(9)-N(Q)
	defb 000h
l990_fin:

; Lo que cambia con cada articulo
l1000:	defw l1000_fin,1000		;9085   1000
	defb 095h,020h,051h,020h,089h,020h,00eh,0f2h,003h,02ch,00eh,0fch,003h,02ch,00eh,006h,004h,02ch,00eh,010h,004h,02ch,00eh,01ah	;9089   ON Q GOTO 1010,1020,1030,1040,1050
	defb 004h	;90a1
	defb 000h
l1000_fin:
l1010:	defw l1010_fin,1010		;90a3   1010
	defb 048h,050h,028h,00fh,00ch,029h,0efh,015h,03ah	;90a7   HP(12)=4:
	defb 089h,020h,00eh,024h,004h	;90b0   GOTO 1060
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;90b6   1020
	defb 049h,056h,028h,04ah,029h,0efh,012h,03ah	;90ba   IV(J)=1:
	defb 089h,020h,00eh,056h,004h	;90c2   GOTO 1110
	defb 000h
l1020_fin:
l1030:	defw l1030_fin,1030		;90c8   1030
	defb 049h,056h,028h,04ah,029h,0efh,013h,03ah	;90cc   IV(J)=2:
	defb 089h,020h,00eh,056h,004h	;90d4   GOTO 1110
	defb 000h
l1030_fin:
l1040:	defw l1040_fin,1040		;90da   1040
	defb 049h,056h,028h,04ah,029h,0efh,014h,03ah	;90de   IV(J)=3:
	defb 089h,020h,00eh,056h,004h	;90e6   GOTO 1110
	defb 000h
l1040_fin:
l1050:	defw l1050_fin,1050		;90ec   1050
	defb 049h,056h,028h,04ah,029h,0efh,015h,03ah	;90f0   IV(J)=4:
	defb 089h,020h,00eh,056h,004h	;90f8   GOTO 1110
	defb 000h
l1050_fin:

; La defensa: rapidez, mas lo de la armadura, mas lo del escudo
l1060:	defw l1060_fin,1060		;90fe   1060
	defb 08ch,020h,00eh,0b2h,007h,03ah	;9102   RESTORE 1970:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,048h,050h,028h,00fh,00ch,029h,03ah	;9108   FOR I=0 TO HP(12):
	defb 087h,020h,041h,03ah	;9117   READ A:
	defb 083h,03ah	;911b   NEXT:
	defb 08ch,020h,00eh,0bch,007h,03ah	;911d   RESTORE 1980:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,048h,050h,028h,00fh,00dh,029h,03ah	;9123   FOR I=0 TO HP(13):
	defb 087h,020h,042h,03ah	;9132   READ B:
	defb 083h,03ah	;9136   NEXT:
	defb 048h,050h,028h,017h,029h,0efh,048h,050h,028h,015h,029h,0f1h,041h,0f1h,042h	;9138   HP(6)=HP(4)+A+B
	defb 000h
l1060_fin:

; Repinta ataque, defensa y lo que se lleva puesto
l1070:	defw l1070_fin,1070		;9148   1070
	defb 082h,020h,049h,0efh,016h,020h,0d9h,020h,017h,03ah	;914c   FOR I=5 TO 6:
	defb 0c2h,028h,00fh,0d2h,02ch,049h,0f3h,01ah,0f1h,00fh,014h,029h,03ah	;9156   PSET(210,I*9+20):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,049h,029h	;9163   PRINT#1,USING"&   &";MID$(STR$(HP(I)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;917b
	defb 083h	;9182   NEXT
	defb 000h
l1070_fin:
l1080:	defw l1080_fin,1080		;9184   1080
	defb 08ch,020h,00eh,076h,007h,03ah	;9188   RESTORE 1910:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,00fh,00bh,029h,0f1h,012h,03ah	;918e   FOR I=1 TO HP(11)+1:
	defb 087h,020h,041h,024h,03ah	;919f   READ A$:
	defb 083h,03ah	;91a4   NEXT:
	defb 0c2h,028h,00fh,0aah,02ch,00fh,077h,029h,03ah	;91a6   PSET(170,119):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h	;91af   PRINT#1,USING"&        &";A$
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;91c4   1090
	defb 08ch,020h,00eh,080h,007h,03ah	;91c8   RESTORE 1920:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,00fh,00ch,029h,0f1h,012h,03ah	;91ce   FOR I=1 TO HP(12)+1:
	defb 087h,020h,041h,024h,03ah	;91df   READ A$:
	defb 083h,03ah	;91e4   NEXT:
	defb 0c2h,028h,00fh,0aah,02ch,00fh,080h,029h,03ah	;91e6   PSET(170,128):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h	;91ef   PRINT#1,USING"&        &";A$
	defb 000h
l1090_fin:
l1100:	defw l1100_fin,1100		;9204   1100
	defb 08ch,020h,00eh,08ah,007h,03ah	;9208   RESTORE 1930:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,00fh,00dh,029h,0f1h,012h,03ah	;920e   FOR I=1 TO HP(13)+1:
	defb 087h,020h,041h,024h,03ah	;921f   READ A$:
	defb 083h,03ah	;9224   NEXT:
	defb 0c2h,028h,00fh,0aah,02ch,00fh,089h,029h,03ah	;9226   PSET(170,137):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h	;922f   PRINT#1,USING"&        &";A$
	defb 000h
l1100_fin:

; Repinta el dinero y pregunta si quiere algo mas
l1110:	defw l1110_fin,1110		;9244   1110
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;9248   PSET(210,101):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h	;9251   PRINT#1,USING"&   &";MID$(STR$(HP(9)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;9269
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;9270   1120
	defb 058h,0efh,00fh,016h,03ah	;9274   X=22:
	defb 059h,0efh,00fh,0b9h,03ah	;9279   Y=185:
	defb 041h,024h,0efh,022h,0efh,0e0h,0deh,020h,0e5h,0e6h,096h,020h,096h,093h,096h,0e8h,03fh,05eh,022h,03ah	;927e   A$="また゛ なにか かうかね?^":
	defb 08dh,020h,00eh,0a4h,006h,03ah	;9292   GOSUB 1700:
	defb 08dh,020h,00eh,0d6h,006h,03ah	;9298   GOSUB 1750:
	defb 08dh,020h,00eh,03ah,007h,03ah	;929e   GOSUB 1850:
	defb 089h,020h,00eh,03eh,003h	;92a4   GOTO 830
	defb 000h
l1120_fin:
;     Algo mas?

; Guardar: abre el marco con los cuatro ficheros
l1130:	defw l1130_fin,1130		;92aa   1130
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0beh,0b0h,0cch,0deh	;92ae   '●●●●●●●●●●●   セーフ゛
	defb 000h
l1130_fin:
l1140:	defw l1140_fin,1140		;92c4   1140
	defb 08dh,020h,00eh,058h,007h	;92c8   GOSUB 1880
	defb 000h
l1140_fin:
l1150:	defw l1150_fin,1150		;92ce   1150
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,073h,02ch,00fh,079h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,00ah	;92d2   COPY(10,80)-(115,121),0 TO (10,80),2
	defb 02ch,00fh,050h,029h,02ch,013h	;92ea
	defb 000h
l1150_fin:
l1160:	defw l1160_fin,1160		;92f1   1160
	defb 0afh,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,072h,02ch,00fh,078h,029h,02ch,011h,02ch,042h,046h,03ah	;92f5   LINE(10,80)-(114,120),0,BF:
	defb 0afh,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,073h,02ch,00fh,079h,029h,02ch,00fh,00fh,02ch,042h	;930b   LINE(10,80)-(115,121),15,B
	defb 000h
l1160_fin:

; Lee el nombre de cada fichero; los que se llaman como el jugador salen en amarillo y son los unicos donde deja guardar
l1170:	defw l1170_fin,1170		;9321   1170
	defb 059h,0efh,00fh,054h,03ah	;9325   Y=84:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0ceh,004h	;932a   ON ERROR GOTO 1230
	defb 000h
l1170_fin:
l1180:	defw l1180_fin,1180		;9334   1180
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,015h,03ah	;9338   FOR I=1 TO 4:
	defb 041h,024h,0efh,0ffh,083h,028h,0ffh,093h,028h,049h,029h,02ch,013h,02ch,012h,029h,03ah	;9342   A$=MID$(STR$(I),2,1):
	defb 0c2h,028h,00fh,019h,02ch,059h,029h,03ah	;9353   PSET(25,Y):
	defb 091h,023h,012h,02ch,022h,046h,049h,04ch,045h,022h,0f1h,041h,024h,0f1h,022h,03ah,022h	;935b   PRINT#1,"FILE"+A$+":"
	defb 000h
l1180_fin:
l1190:	defw l1190_fin,1190		;936d   1190
	defb 0b0h,020h,022h,052h,050h,047h,022h,0f1h,041h,024h,0f1h,022h,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h	;9371   OPEN "RPG"+A$+".DAT" FOR INPUT AS#2:
	defb 023h,013h,03ah	;9389
	defb 085h,023h,013h,02ch,04dh,041h,024h	;938c   INPUT#2,MA$
	defb 000h
l1190_fin:
l1200:	defw l1200_fin,1200		;9394   1200
	defb 08bh,020h,04eh,041h,024h,0efh,04dh,041h,024h,020h,0dah	;9398   IF NA$=MA$ THEN
	defb 020h,0bdh,020h,00fh,00ah,03ah	;93a3    COLOR 10:
	defb 04dh,041h,028h,049h,029h,0efh,012h,020h	;93a9   MA(I)=1 
	defb 03ah,0a1h,020h,04dh,041h,028h,049h,029h,0efh,011h	;93b1   ELSE MA(I)=0
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;93bc   1210
	defb 0c2h,028h,00fh,049h,02ch,059h,029h,03ah	;93c0   PSET(73,Y):
	defb 091h,023h,012h,02ch,04dh,041h,024h	;93c8   PRINT#1,MA$
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;93d0   1220
	defb 0bdh,020h,00fh,00fh,03ah	;93d4   COLOR 15:
	defb 059h,0efh,059h,0f1h,01ah,03ah	;93d9   Y=Y+9:
	defb 0b4h,023h,013h,03ah	;93df   CLOSE#2:
	defb 083h,03ah	;93e3   NEXT:
	defb 089h,020h,00eh,0d8h,004h	;93e5   GOTO 1240
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;93eb   1230
	defb 04dh,041h,028h,049h,029h,0efh,011h,03ah	;93ef   MA(I)=0:
	defb 0a7h,020h,00eh,0c4h,004h	;93f7   RESUME 1220
	defb 000h
l1230_fin:

; Elige fichero
l1240:	defw l1240_fin,1240		;93fd   1240
	defb 051h,0efh,012h,03ah	;9401   Q=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,010h,02ch,00fh,053h,029h,02ch,00fh,00ah	;9405   PUTSPRITE 0,(16,83),10
	defb 000h
l1240_fin:
l1250:	defw l1250_fin,1250		;9415   1250
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;9419   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;9429   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9430    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,00ah,005h,020h	;9442    1290 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9447   ELSE IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,014h,005h,020h	;945e    1300 
	defb 03ah,0a1h,020h,00eh,0e2h,004h	;9463   ELSE 1250
	defb 000h
l1250_fin:
l1260:	defw l1260_fin,1260		;946a   1260
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0f0h,0eeh,012h,020h,0dah	;946e   IF S=1 AND Q<>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;947c    Q=Q-1:
	defb 089h,020h,00eh,000h,005h	;9483   GOTO 1280
	defb 000h
l1260_fin:
l1270:	defw l1270_fin,1270		;9489   1270
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,0eeh,015h,020h,0dah	;948d   IF S=5 AND Q<>4 THEN
	defb 020h,051h,0efh,051h,0f1h,012h,020h	;949b    Q=Q+1 
	defb 03ah,0a1h,020h,00eh,0e2h,004h	;94a2   ELSE 1250
	defb 000h
l1270_fin:
l1280:	defw l1280_fin,1280		;94a9   1280
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,010h,02ch,00fh,053h,0f1h,028h,051h,0f2h,012h,029h,0f3h,01ah,029h,02ch,00fh,00ah,03ah	;94ad   PUTSPRITE 0,(16,83+(Q-1)*9),10:
	defb 08dh,020h,00eh,04eh,007h,03ah	;94c5   GOSUB 1870:
	defb 089h,020h,00eh,0e2h,004h	;94cb   GOTO 1250
	defb 000h
l1280_fin:
l1290:	defw l1290_fin,1290		;94d1   1290
	defb 08bh,020h,04dh,041h,028h,051h,029h,0efh,011h,020h,0dah	;94d5   IF MA(Q)=0 THEN
	defb 020h,00eh,0e2h,004h,020h	;94e0    1250 
	defb 03ah,0a1h,020h,051h,024h,0efh,0ffh,083h,028h,0ffh,093h,028h,051h,029h,02ch,013h,02ch,012h,029h,03ah	;94e5   ELSE Q$=MID$(STR$(Q),2,1):
	defb 089h,020h,00eh,01eh,005h	;94f9   GOTO 1310
	defb 000h
l1290_fin:

; Se deja
l1300:	defw l1300_fin,1300		;94ff   1300
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9503   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,073h,02ch,00fh,079h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,00ah	;950f   COPY(10,80)-(115,121),2 TO (10,80),0:
	defb 02ch,00fh,050h,029h,02ch,011h,03ah	;9527
	defb 089h,020h,00eh,0d2h,000h	;952e   GOTO 210
	defb 000h
l1300_fin:

; Pide el disco de datos
l1310:	defw l1310_fin,1310		;9534   1310
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9538   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,073h,02ch,00fh,079h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,00ah	;9544   COPY(10,80)-(115,121),2 TO (10,80),0
	defb 02ch,00fh,050h,029h,02ch,011h	;955c
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;9563   1320
	defb 059h,0efh,00fh,0a5h,03ah	;9567   Y=165:
	defb 042h,0efh,047h,058h,03ah	;956c   B=GX:
	defb 047h,058h,0efh,058h,059h,03ah	;9571   GX=XY:
	defb 041h,024h,0efh,022h,02ah,04dh,053h,058h,032h,040h,0c3h,0deh,0b0h,0c0h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,092h,0fah,0e3h	;9577   A$="*MSX2@テ゛ータテ゛ィスクを いれて スヘ゜ースキーを@おしてくた゛さい。^":
	defb 020h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,040h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,05eh,022h,03ah	;958f
	defb 08dh,020h,00eh,0a4h,006h	;95a5   GOSUB 1700
	defb 000h
l1320_fin:
;     *MSX2 / Mete el disco de datos y pulsa / la barra espaciadora.
l1330:	defw l1330_fin,1330		;95ab   1330
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;95af   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,046h,005h,020h	;95c0    1350 
	defb 03ah,0a1h,020h,08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;95c5   ELSE IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,03ch,005h,020h	;95dc    1340 
	defb 03ah,0a1h,020h,00eh,032h,005h	;95e1   ELSE 1330
	defb 000h
l1330_fin:

; Se deja: el ultimo pueblo guardado sigue siendo el de antes
l1340:	defw l1340_fin,1340		;95e8   1340
	defb 0bdh,020h,00fh,00fh,03ah	;95ec   COLOR 15:
	defb 08dh,020h,00eh,03ah,007h,03ah	;95f1   GOSUB 1850:
	defb 041h,024h,0efh,022h,097h,0fbh,098h,086h,020h,0e1h,08dh,093h,09ch,020h,09ch,0efh,09dh,0a1h,05eh,022h,03ah	;95f7   A$="きろくを ちゅうし します。^":
	defb 047h,058h,0efh,042h,03ah	;960c   GX=B:
	defb 08dh,020h,00eh,0a4h,006h,03ah	;9611   GOSUB 1700:
	defb 05fh,053h,04fh,055h,054h,028h,013h,029h,03ah	;9617   _SOUT(2):
	defb 089h,020h,00eh,0e6h,005h	;9620   GOTO 1510
	defb 000h
l1340_fin:
;     No se guarda.

; Empieza a guardar
l1350:	defw l1350_fin,1350		;9626   1350
	defb 0bdh,020h,00fh,00fh,03ah	;962a   COLOR 15:
	defb 08dh,020h,00eh,03ah,007h,03ah	;962f   GOSUB 1850:
	defb 041h,024h,0efh,022h,097h,0fbh,098h,086h,020h,096h,092h,09ch,020h,09ch,0efh,09dh,0a1h,05eh,022h,03ah	;9635   A$="きろくを かいし します。^":
	defb 08dh,020h,00eh,0a4h,006h	;9649   GOSUB 1700
	defb 000h
l1350_fin:
;     Empiezo a guardar.
l1360:	defw l1360_fin,1360		;964f   1360
	defb 095h,020h,0a6h,020h,089h,020h,00eh,05eh,006h	;9653   ON ERROR GOTO 1630
	defb 000h
l1360_fin:

; Escribe la partida: nombre, 14 numeros, 10 objetos, este pueblo dos veces y las joyas
l1370:	defw l1370_fin,1370		;965d   1370
	defb 04dh,04fh,0efh,0ffh,097h,028h,00ch,00ah,0dah,029h	;9661   MO=PEEK(&HDA0A)
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;966c   1380
	defb 0b0h,022h,052h,050h,047h,022h,0f1h,051h,024h,0f1h,022h,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h	;9670   OPEN"RPG"+Q$+".DAT" FOR OUTPUT AS#2
	defb 023h,013h	;9688
	defb 000h
l1380_fin:
l1390:	defw l1390_fin,1390		;968b   1390
	defb 091h,023h,013h,02ch,04eh,041h,024h	;968f   PRINT#2,NA$
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;9697   1400
	defb 091h,023h,013h,02ch,048h,050h,028h,011h,029h,03bh,048h,050h,028h,012h,029h,03bh,048h,050h,028h,013h,029h,03bh,048h,050h	;969b   PRINT#2,HP(0);HP(1);HP(2);HP(3);HP(4);HP(5);HP(6);HP(7);HP(8);HP(9);HP(10);HP(11);HP(12);HP(13)
	defb 028h,014h,029h,03bh,048h,050h,028h,015h,029h,03bh,048h,050h,028h,016h,029h,03bh,048h,050h,028h,017h,029h,03bh,048h,050h	;96b3
	defb 028h,018h,029h,03bh,048h,050h,028h,019h,029h,03bh,048h,050h,028h,01ah,029h,03bh,048h,050h,028h,00fh,00ah,029h,03bh,048h	;96cb
	defb 050h,028h,00fh,00bh,029h,03bh,048h,050h,028h,00fh,00ch,029h,03bh,048h,050h,028h,00fh,00dh,029h	;96e3
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;96f7   1410
	defb 091h,023h,013h,02ch,049h,056h,028h,011h,029h,03bh,049h,056h,028h,012h,029h,03bh,049h,056h,028h,013h,029h,03bh,049h,056h	;96fb   PRINT#2,IV(0);IV(1);IV(2);IV(3);IV(4);IV(5);IV(6);IV(7);IV(8);IV(9)
	defb 028h,014h,029h,03bh,049h,056h,028h,015h,029h,03bh,049h,056h,028h,016h,029h,03bh,049h,056h,028h,017h,029h,03bh,049h,056h	;9713
	defb 028h,018h,029h,03bh,049h,056h,028h,019h,029h,03bh,049h,056h,028h,01ah,029h	;972b
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;973b   1420
	defb 091h,023h,013h,02ch,058h,059h,03bh,047h,058h,03bh,04dh,04fh	;973f   PRINT#2,XY;GX;MO
	defb 000h
l1420_fin:

; Guardado
l1430:	defw l1430_fin,1430		;974c   1430
	defb 0b4h,023h,013h,03ah	;9750   CLOSE#2:
	defb 08dh,020h,00eh,03ah,007h	;9754   GOSUB 1850
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;975a   1440
	defb 058h,0efh,00fh,016h,03ah	;975e   X=22:
	defb 059h,0efh,00fh,0b9h,03ah	;9763   Y=185:
	defb 041h,024h,0efh,022h,097h,0fbh,098h,0eah,020h,095h,0fch,0f8h,0efh,09ch,0e0h,0a1h,040h,05eh,022h,03ah	;9768   A$="きろくは おわりました。@^":
	defb 08dh,020h,00eh,0a4h,006h,03ah	;977c   GOSUB 1700:
	defb 05fh,053h,04fh,055h,054h,028h,013h,029h	;9782   _SOUT(2)
	defb 000h
l1440_fin:
;     Ya esta guardado.

; Dice cuanta experiencia falta para el nivel siguiente: la suma de 1,2 por el nivel al cuadrado mas 1, menos la que se lleva. Con nivel 30 ya no sube
l1450:	defw l1450_fin,1450		;978b   1450
	defb 08bh,020h,048h,050h,028h,011h,029h,0efh,00fh,01eh,020h,0dah	;978f   IF HP(0)=30 THEN
	defb 020h,00eh,0dch,005h	;979b    1500
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;97a0   1460
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h	;97a4   ON ERROR GOTO 0
	defb 000h
l1460_fin:
l1470:	defw l1470_fin,1470		;97ae   1470
	defb 041h,0efh,011h,03ah	;97b2   A=0:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,011h,029h,03ah	;97b6   FOR I=1 TO HP(0):
	defb 041h,0efh,0ffh,085h,028h,041h,0f1h,028h,049h,0f5h,013h,0f3h,01dh,041h,012h,000h,000h,0f1h,012h,029h,029h,03ah	;97c4   A=INT(A+(I^2*1.2+1)):
	defb 083h,03ah	;97da   NEXT:
	defb 042h,0efh,041h,0f2h,048h,050h,028h,00fh,00ah,029h	;97dc   B=A-HP(10)
	defb 000h
l1470_fin:
l1480:	defw l1480_fin,1480		;97e7   1480
	defb 041h,024h,0efh,04eh,041h,024h,0f1h,022h,09bh,0fdh,096h,0deh,020h,0e2h,097h,0deh,0e9h,020h,0dah,0cdh,0deh,0d9h,0e6h,0e5h	;97eb   A$=NA$+"さんか゛ つき゛の レヘ゛ルになるには@^":
	defb 0f9h,0e6h,0eah,040h,05eh,022h,03ah	;9803
	defb 08dh,020h,00eh,0a4h,006h	;980a   GOSUB 1700
	defb 000h
l1480_fin:
;     , para llegar al nivel siguiente
l1490:	defw l1490_fin,1490		;9810   1490
	defb 041h,024h,0efh,0ffh,083h,028h,0ffh,093h,028h,042h,029h,02ch,013h,02ch,016h,029h,0f1h,022h,0e9h,020h,099h,092h,099h,0fdh	;9814   A$=MID$(STR$(B),2,5)+"の けいけんか゛ ひつようて゛す。^":
	defb 096h,0deh,020h,0ebh,0e2h,0f6h,093h,0e3h,0deh,09dh,0a1h,05eh,022h,03ah	;982c
	defb 08dh,020h,00eh,0a4h,006h,03ah	;983a   GOSUB 1700:
	defb 089h,020h,00eh,0e6h,005h	;9840   GOTO 1510
	defb 000h
l1490_fin:
;     puntos de experiencia te faltan.
l1500:	defw l1500_fin,1500		;9846   1500
	defb 041h,024h,0efh,04eh,041h,024h,0f1h,022h,09bh,0fdh,0eah,020h,09ah,0fah,092h,09ch,0deh,08eh,093h,020h,0dah,0cdh,0deh,0d9h	;984a   A$=NA$+"さんは これいし゛ょう レヘ゛ルは@あか゛りません。^":
	defb 0eah,040h,091h,096h,0deh,0f8h,0efh,09eh,0fdh,0a1h,05eh,022h,03ah	;9862
	defb 08dh,020h,00eh,0a4h,006h	;986f   GOSUB 1700
	defb 000h
l1500_fin:
;     ya no puede subir / de nivel.
l1510:	defw l1510_fin,1510		;9875   1510
	defb 089h,020h,00eh,0f4h,001h	;9879   GOTO 500
	defb 000h
l1510_fin:

; Salir: deja la partida en el disco en memoria
l1520:	defw l1520_fin,1520		;987f   1520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,052h,045h,054h,055h,052h,04eh,020h	;9883   '●●●●●●●●●●●   RETURN MAIN
	defb 04dh,041h,049h,04eh	;989b
	defb 000h
l1520_fin:
l1530:	defw l1530_fin,1530		;98a0   1530
	defb 08dh,020h,00eh,058h,007h	;98a4   GOSUB 1880
	defb 000h
l1530_fin:
l1540:	defw l1540_fin,1540		;98aa   1540
	defb 0b0h,022h,04dh,045h,04dh,03ah,052h,050h,047h,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h,013h	;98ae   OPEN"MEM:RPG.DAT" FOR OUTPUT AS#2
	defb 000h
l1540_fin:
l1550:	defw l1550_fin,1550		;98c7   1550
	defb 091h,023h,013h,02ch,04eh,041h,024h	;98cb   PRINT#2,NA$
	defb 000h
l1550_fin:
l1560:	defw l1560_fin,1560		;98d3   1560
	defb 091h,023h,013h,02ch,048h,050h,028h,011h,029h,03bh,048h,050h,028h,012h,029h,03bh,048h,050h,028h,013h,029h,03bh,048h,050h	;98d7   PRINT#2,HP(0);HP(1);HP(2);HP(3);HP(4);HP(5);HP(6);HP(7);HP(8);HP(9);HP(10);HP(11);HP(12);HP(13)
	defb 028h,014h,029h,03bh,048h,050h,028h,015h,029h,03bh,048h,050h,028h,016h,029h,03bh,048h,050h,028h,017h,029h,03bh,048h,050h	;98ef
	defb 028h,018h,029h,03bh,048h,050h,028h,019h,029h,03bh,048h,050h,028h,01ah,029h,03bh,048h,050h,028h,00fh,00ah,029h,03bh,048h	;9907
	defb 050h,028h,00fh,00bh,029h,03bh,048h,050h,028h,00fh,00ch,029h,03bh,048h,050h,028h,00fh,00dh,029h	;991f
	defb 000h
l1560_fin:
l1570:	defw l1570_fin,1570		;9933   1570
	defb 091h,023h,013h,02ch,049h,056h,028h,011h,029h,03bh,049h,056h,028h,012h,029h,03bh,049h,056h,028h,013h,029h,03bh,049h,056h	;9937   PRINT#2,IV(0);IV(1);IV(2);IV(3);IV(4);IV(5);IV(6);IV(7);IV(8);IV(9)
	defb 028h,014h,029h,03bh,049h,056h,028h,015h,029h,03bh,049h,056h,028h,016h,029h,03bh,049h,056h,028h,017h,029h,03bh,049h,056h	;994f
	defb 028h,018h,029h,03bh,049h,056h,028h,019h,029h,03bh,049h,056h,028h,01ah,029h	;9967
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;9977   1580
	defb 091h,023h,013h,02ch,058h,059h,03bh,047h,058h	;997b   PRINT#2,XY;GX
	defb 000h
l1580_fin:
l1590:	defw l1590_fin,1590		;9985   1590
	defb 0b4h,023h,013h	;9989   CLOSE#2
	defb 000h
l1590_fin:

; Apunta la fila y la columna del pueblo y pasa al campo
l1600:	defw l1600_fin,1600		;998d   1600
	defb 098h,020h,00ch,001h,0dah,02ch,00fh,00ah,03ah	;9991   POKE &HDA01,10:
	defb 098h,020h,00ch,002h,0dah,02ch,00fh,011h	;999a   POKE &HDA02,17
	defb 000h
l1600_fin:
l1610:	defw l1610_fin,1610		;99a3   1610
	defb 095h,020h,0a6h,020h,089h,020h,00eh,086h,006h	;99a7   ON ERROR GOTO 1670
	defb 000h
l1610_fin:
l1620:	defw l1620_fin,1620		;99b1   1620
	defb 0cfh,022h,04ch,041h,04eh,044h,02eh,042h,049h,04eh,022h,03ah	;99b5   BLOAD"LAND.BIN":
	defb 08ah,022h,04ch,041h,04eh,044h,02eh,042h,041h,053h,022h	;99c1   RUN"LAND.BAS"
	defb 000h
l1620_fin:

; El disco no deja escribir: pide el de datos
l1630:	defw l1630_fin,1630		;99cd   1630
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,045h,052h,052h,04fh,052h	;99d1   '●●●●●●●●●●●   ERROR
	defb 000h
l1630_fin:
l1640:	defw l1640_fin,1640		;99e8   1640
	defb 0a7h,020h,00eh,072h,006h	;99ec   RESUME 1650
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;99f2   1650
	defb 0bdh,020h,019h,03ah	;99f6   COLOR 8:
	defb 08dh,020h,00eh,03ah,007h,03ah	;99fa   GOSUB 1850:
	defb 059h,0efh,00fh,0b9h,03ah	;9a00   Y=185:
	defb 041h,024h,0efh,022h,09ah,0e9h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0e6h,0eah,020h,097h,0fbh,098h,020h,0e3h,0deh,097h,0efh,09eh	;9a05   A$="この テ゛ィスクには きろく て゛きません。@テ゛ータテ゛ィスクを いれて スヘ゜ースキーを@おしてくた゛さい。^":
	defb 0fdh,0a1h,040h,0c3h,0deh,0b0h,0c0h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,092h,0fah,0e3h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h	;9a1d
	defb 0b0h,086h,040h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,05eh,022h,03ah	;9a35
	defb 08dh,020h,00eh,0a4h,006h	;9a44   GOSUB 1700
	defb 000h
l1650_fin:
;     En este disco no se puede guardar. / Mete el disco de datos y pulsa / la barra espaciadora.
l1660:	defw l1660_fin,1660		;9a4a   1660
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9a4e   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,046h,005h,020h	;9a5f    1350 
	defb 03ah,0a1h,020h,08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;9a64   ELSE IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,03ch,005h,020h	;9a7b    1340 
	defb 03ah,0a1h,020h,00eh,07ch,006h	;9a80   ELSE 1660
	defb 000h
l1660_fin:

; Pide el disco del programa
l1670:	defw l1670_fin,1670		;9a87   1670
	defb 0bdh,020h,019h,03ah	;9a8b   COLOR 8:
	defb 059h,0efh,00fh,0a5h,03ah	;9a8f   Y=165:
	defb 041h,024h,0efh,022h,0d2h,0b2h,0ddh,0cch,0dfh,0dbh,0b8h,0deh,0d7h,0d1h,0e9h,020h,0eah,092h,08fh,0e0h,020h,0c3h,0deh,0a8h	;9a94   A$="メインフ゜ロク゛ラムの はいった テ゛ィスクを@いれて スヘ゜ースキーを おしてくた゛さい。^":
	defb 0bdh,0b8h,086h,040h,092h,0fah,0e3h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh	;9aac
	defb 092h,0a1h,05eh,022h,03ah	;9ac4
	defb 08dh,020h,00eh,0a4h,006h,03ah	;9ac9   GOSUB 1700:
	defb 0a7h,020h,00eh,090h,006h,03ah	;9acf   RESUME 1680:
	defb 0bdh,020h,00fh,00fh	;9ad5   COLOR 15
	defb 000h
l1670_fin:
;     Mete el disco del programa / y pulsa la barra espaciadora.
l1680:	defw l1680_fin,1680		;9ada   1680
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9ade   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;9aef    LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,04ah,006h,020h	;9b06   GOTO 1610 
	defb 03ah,0a1h,020h,00eh,090h,006h	;9b0c   ELSE 1680
	defb 000h
l1680_fin:

; Escribe A$ letra a letra: "@" es linea nueva y "^" es el final
l1690:	defw l1690_fin,1690		;9b13   1690   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0cbh	;9b17   '●●●●●●●●●●   メッセーシ゛ ヒョウシ゛
	defb 0aeh,0b3h,0bch,0deh	;9b2f
	defb 000h
l1690_fin:
l1700:	defw l1700_fin,1700		;9b34   1700
	defb 058h,0efh,00fh,016h,03ah	;9b38   X=22:
	defb 041h,0efh,012h	;9b3d   A=1
	defb 000h
l1700_fin:
l1710:	defw l1710_fin,1710		;9b41   1710
	defb 08bh,020h,0ffh,083h,028h,041h,024h,02ch,041h,02ch,012h,029h,0efh,022h,040h,022h,020h,0dah	;9b45   IF MID$(A$,A,1)="@" THEN
	defb 020h,041h,0efh,041h,0f1h,012h,03ah	;9b57    A=A+1:
	defb 058h,0efh,00fh,016h,03ah	;9b5e   X=22:
	defb 059h,0efh,059h,0f1h,00fh,00ah,03ah	;9b63   Y=Y+10:
	defb 08bh,020h,059h,0efh,00fh,0c3h,020h,0dah	;9b6a   IF Y=195 THEN
	defb 020h,08dh,020h,00eh,03ah,007h,03ah	;9b72    GOSUB 1850:
	defb 059h,0efh,00fh,0b9h	;9b79   Y=185
	defb 000h
l1710_fin:
l1720:	defw l1720_fin,1720		;9b7e   1720
	defb 08bh,020h,0ffh,083h,028h,041h,024h,02ch,041h,02ch,012h,029h,0efh,022h,05eh,022h,020h,0dah	;9b82   IF MID$(A$,A,1)="^" THEN
	defb 020h,08eh	;9b94    RETURN
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;9b97   1730
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,011h,03ah	;9b9b   PSET(X,Y),0:
	defb 091h,023h,012h,02ch,0ffh,083h,028h,041h,024h,02ch,041h,02ch,012h,029h,03ah	;9ba4   PRINT#1,MID$(A$,A,1):
	defb 058h,0efh,058h,0f1h,019h,03ah	;9bb3   X=X+8:
	defb 041h,0efh,041h,0f1h,012h,03ah	;9bb9   A=A+1:
	defb 089h,020h,00eh,0aeh,006h	;9bbf   GOTO 1710
	defb 000h
l1730_fin:

; Pregunta si o no; Q = 1 si, 2 no
l1740:	defw l1740_fin,1740		;9bc5   1740
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0cah,0b2h,020h,02fh,020h,0b2h,0b2h,0b4h	;9bc9   '●●●●●●●●●●   ハイ / イイエ
	defb 000h
l1740_fin:

; Pregunta si o no
l1750:	defw l1750_fin,1750		;9be2   1750
	defb 0d6h,028h,00fh,05ah,02ch,00fh,080h,029h,0f2h,028h,00fh,084h,02ch,00fh,099h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h	;9be6   COPY(90,128)-(132,153),0 TO (160,48),2:
	defb 02ch,00fh,030h,029h,02ch,013h,03ah	;9bfe
	defb 0afh,028h,00fh,05ah,02ch,00fh,080h,029h,0f2h,028h,00fh,084h,02ch,00fh,099h,029h,02ch,011h,02ch,042h,046h,03ah	;9c05   LINE(90,128)-(132,153),0,BF:
	defb 0afh,028h,00fh,05ah,02ch,00fh,080h,029h,0f2h,028h,00fh,084h,02ch,00fh,099h,029h,02ch,00fh,00fh,02ch,042h,03ah	;9c1b   LINE(90,128)-(132,153),15,B:
	defb 0c2h,028h,00fh,069h,02ch,00fh,084h,029h,03ah	;9c31   PSET(105,132):
	defb 091h,023h,012h,02ch,022h,0eah,092h,022h,03ah	;9c3a   PRINT#1,"はい":
	defb 0c2h,028h,00fh,069h,02ch,00fh,08eh,029h,03ah	;9c43   PSET(105,142):
	defb 091h,023h,012h,02ch,022h,092h,092h,094h,022h	;9c4c   PRINT#1,"いいえ"
	defb 000h
l1750_fin:
;     Si
;     No

; Pregunta si o no; Q = 1 si, 2 no
l1760:	defw l1760_fin,1760		;9c56   1760
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9c5a   IF INKEY$<>"" THEN
	defb 020h,00eh,0e0h,006h,020h	;9c63    1760 
	defb 03ah,0a1h,020h,059h,0efh,00fh,083h,03ah	;9c68   ELSE Y=131:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,02ch,00fh,00ah,03ah	;9c70   PUTSPRITE 0,(96,Y),10:
	defb 051h,0efh,012h	;9c7f   Q=1
	defb 000h
l1760_fin:
l1770:	defw l1770_fin,1770		;9c83   1770
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;9c87   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;9c97   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9c9e    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,012h,007h,020h	;9cb0    1810 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9cb5   ELSE IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,051h,0efh,013h,03ah	;9ccc    Q=2:
	defb 089h,020h,00eh,012h,007h,020h	;9cd1   GOTO 1810 
	defb 03ah,0a1h,020h,00eh,0eah,006h	;9cd7   ELSE 1770
	defb 000h
l1770_fin:
l1780:	defw l1780_fin,1780		;9cde   1780
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,059h,0efh,00fh,08dh,020h,0dah	;9ce2   IF S=1 AND Y=141 THEN
	defb 020h,059h,0efh,00fh,083h,03ah	;9cf0    Y=131:
	defb 051h,0efh,012h,03ah	;9cf6   Q=1:
	defb 08dh,020h,00eh,04eh,007h,03ah	;9cfa   GOSUB 1870:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,02ch,00fh,00ah,03ah	;9d00   PUTSPRITE 0,(96,Y),10:
	defb 089h,020h,00eh,0eah,006h	;9d0f   GOTO 1770
	defb 000h
l1780_fin:
l1790:	defw l1790_fin,1790		;9d15   1790
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,059h,0efh,00fh,083h,020h,0dah	;9d19   IF S=5 AND Y=131 THEN
	defb 020h,059h,0efh,00fh,08dh,03ah	;9d27    Y=141:
	defb 051h,0efh,013h,03ah	;9d2d   Q=2:
	defb 08dh,020h,00eh,04eh,007h,03ah	;9d31   GOSUB 1870:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,02ch,00fh,00ah,03ah	;9d37   PUTSPRITE 0,(96,Y),10:
	defb 089h,020h,00eh,0eah,006h	;9d46   GOTO 1770
	defb 000h
l1790_fin:
l1800:	defw l1800_fin,1800		;9d4c   1800
	defb 089h,020h,00eh,0eah,006h	;9d50   GOTO 1770
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;9d56   1810
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9d5a   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cah,02ch,00fh,049h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;9d66   COPY(160,48)-(202,73),2 TO (90,128),0:
	defb 02ch,00fh,080h,029h,02ch,011h,03ah	;9d7e
	defb 08eh	;9d85   RETURN
	defb 000h
l1810_fin:

; Sube el texto un renglon; las dos primeras lineas, que esperaban una tecla, no las usa nadie aqui
l1820:	defw l1820_fin,1820		;9d87   1820
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0bdh	;9d8b   '●●●●●●●●●●   メッセーシ゛ スクロール
	defb 0b8h,0dbh,0b0h,0d9h	;9da3
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;9da8   1830
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9dac   IF INKEY$<>"" THEN
	defb 020h,00eh,026h,007h,020h	;9db5    1830 
	defb 03ah,0a1h,020h,0b3h,0c7h,020h,012h,02ch,028h,00fh,079h,02ch,00fh,0c1h,029h,02ch,00fh,00ah	;9dba   ELSE PUTSPRITE 1,(121,193),10
	defb 000h
l1830_fin:
l1840:	defw l1840_fin,1840		;9dcd   1840
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h	;9dd1   IF STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9de9
	defb 020h,00eh,03ah,007h,020h	;9df5    1850 
	defb 03ah,0a1h,020h,00eh,030h,007h	;9dfa   ELSE 1840
	defb 000h
l1840_fin:
l1850:	defw l1850_fin,1850		;9e01   1850
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9e05   PUTSPRITE 1,(0,215):
	defb 0d6h,028h,00fh,00bh,02ch,00fh,0afh,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,00bh	;9e11   COPY(11,175)-(249,199),0 TO (11,165),2:
	defb 02ch,00fh,0a5h,029h,02ch,013h,03ah	;9e29
	defb 0d6h,028h,00fh,00bh,02ch,00fh,0a5h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,00bh	;9e30   COPY(11,165)-(249,199),2 TO (11,165),0:
	defb 02ch,00fh,0a5h,029h,02ch,011h,03ah	;9e48
	defb 08eh	;9e4f   RETURN
	defb 000h
l1850_fin:

; Un respiro entre movimientos del cursor
l1860:	defw l1860_fin,1860		;9e51   1860   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,04fh,055h,04eh,044h	;9e55   '●●●●●●●●●   SOUND
	defb 000h
l1860_fin:
l1870:	defw l1870_fin,1870		;9e6a   1870
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;9e6e   FOR I=1 TO 15:
	defb 083h,03ah	;9e79   NEXT:
	defb 08eh	;9e7b   RETURN
	defb 000h
l1870_fin:

; La musica se va apagando y se para
l1880:	defw l1880_fin,1880		;9e7d   1880
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,030h,029h	;9e81   _MGSND(4,128,48)
	defb 000h
l1880_fin:
l1890:	defw l1890_fin,1890		;9e91   1890
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,090h,001h,03ah	;9e95   FOR I=1 TO 400:
	defb 083h,03ah	;9ea1   NEXT:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;9ea3   _CLRSD:
	defb 08eh	;9eaa   RETURN
	defb 000h
l1890_fin:

; Los nombres de espadas, armaduras y escudos, con espacios para tapar el anterior
l1900:	defw l1900_fin,1900		;9eac   1900   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,044h,041h,054h,041h,020h,050h,04fh,04fh,04ch	;9eb0   '●●●●●●●●●   DATA POOL
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;9ec9   1910
	defb 084h,020h,022h,0e5h,0e6h,0f3h,0e5h,092h,020h,020h,020h,020h,020h,022h,02ch,022h,0e4h,0deh,093h,0e9h,0e2h,0f9h,097h,0deh	;9ecd   DATA "なにもない     ","と゛うのつるき゛  ","ほのおのつるき゛  ","クリスタルソート゛ ","エクスカリハ゛ー  "
	defb 020h,020h,022h,02ch,022h,0eeh,0e9h,095h,0e9h,0e2h,0f9h,097h,0deh,020h,020h,022h,02ch,022h,0b8h,0d8h,0bdh,0c0h,0d9h,0bfh	;9ee5
	defb 0b0h,0c4h,0deh,020h,022h,02ch,022h,0b4h,0b8h,0bdh,0b6h,0d8h,0cah,0deh,0b0h,020h,020h,022h	;9efd
	defb 000h
l1910_fin:
;     Nada
;     Espada de cobre
;     Espada de fuego
;     Espada de cristal
;     Excalibur
l1920:	defw l1920_fin,1920		;9f10   1920
	defb 084h,020h,022h,0e5h,0e6h,0f3h,0e5h,092h,020h,020h,020h,020h,020h,022h,02ch,022h,0e7h,0e9h,0e9h,0ech,098h,020h,020h,020h	;9f14   DATA "なにもない     ","ぬののふく     ","くさりかたひ゛ら  ","フ゜レートメイル  ","ト゛ラコ゛ンアーマー"
	defb 020h,020h,022h,02ch,022h,098h,09bh,0f8h,096h,0e0h,0ebh,0deh,0f7h,020h,020h,022h,02ch,022h,0cch,0dfh,0dah,0b0h,0c4h,0d2h	;9f2c
	defb 0b2h,0d9h,020h,020h,022h,02ch,022h,0c4h,0deh,0d7h,0bah,0deh,0ddh,0b1h,0b0h,0cfh,0b0h,022h	;9f44
	defb 000h
l1920_fin:
;     Nada
;     Ropa de tela
;     Cota de malla
;     Armadura de placas
;     Armadura de dragon
l1930:	defw l1930_fin,1930		;9f57   1930
	defb 084h,020h,022h,0e5h,0e6h,0f3h,0e5h,092h,020h,020h,020h,020h,020h,022h,02ch,022h,097h,0e9h,0e0h,0e3h,020h,020h,020h,020h	;9f5b   DATA "なにもない     ","きのたて      ","はか゛ねのたて   ","サファイヤシールト゛","ハイハ゜ーシールト゛"
	defb 020h,020h,022h,02ch,022h,0eah,096h,0deh,0e8h,0e9h,0e0h,0e3h,020h,020h,020h,022h,02ch,022h,0bbh,0cch,0a7h,0b2h,0d4h,0bch	;9f73
	defb 0b0h,0d9h,0c4h,0deh,022h,02ch,022h,0cah,0b2h,0cah,0dfh,0b0h,0bch,0b0h,0d9h,0c4h,0deh,022h	;9f8b
	defb 000h
l1930_fin:
;     Nada
;     Escudo de madera
;     Escudo de acero
;     Escudo de zafiro
;     Hiperescudo

; La lista de la tienda, con precios y sin ellos
l1940:	defw l1940_fin,1940		;9f9e   1940
	defb 084h,020h,022h,0c4h,0deh,0d7h,0bah,0deh,0ddh,0b1h,0b0h,0cfh,0b0h,020h,020h,034h,030h,030h,030h,022h,02ch,022h,0f4h,098h	;9fa2   DATA "ト゛ラコ゛ンアーマー  4000","やくそう          10","まきもの          35","こうすい          60","ワイン          400"
	defb 09fh,093h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,031h,030h,022h,02ch,022h,0efh,097h,0f3h,0e9h,020h,020h,020h	;9fba
	defb 020h,020h,020h,020h,020h,020h,020h,033h,035h,022h,02ch,022h,09ah,093h,09dh,092h,020h,020h,020h,020h,020h,020h,020h,020h	;9fd2
	defb 020h,020h,036h,030h,022h,02ch,022h,0dch,0b2h,0ddh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,034h,030h,030h,022h	;9fea
	defb 000h
l1940_fin:
;     Armadura de dragon 4000
;     Hierba 10
;     Pergamino 35
;     Perfume 60
;     Vino 400
l1950:	defw l1950_fin,1950		;a003   1950
	defb 084h,020h,022h,0c4h,0deh,0d7h,0bah,0deh,0ddh,0b1h,0b0h,0cfh,0b0h,022h,02ch,022h,0f4h,098h,09fh,093h,022h,02ch,022h,0efh	;a007   DATA "ト゛ラコ゛ンアーマー","やくそう","まきもの","こうすい","ワイン"
	defb 097h,0f3h,0e9h,022h,02ch,022h,09ah,093h,09dh,092h,022h,02ch,022h,0dch,0b2h,0ddh,022h	;a01f
	defb 000h
l1950_fin:
;     Armadura de dragon
;     Hierba
;     Pergamino
;     Perfume
;     Vino

; Lo que suma cada armadura y cada escudo
l1960:	defw l1960_fin,1960		;a031   1960
	defb 084h,020h,034h,030h,030h,030h,02ch,031h,030h,02ch,033h,035h,02ch,036h,030h,02ch,034h,030h,030h	;a035   DATA 4000,10,35,60,400
	defb 000h
l1960_fin:
l1970:	defw l1970_fin,1970		;a049   1970
	defb 084h,020h,030h,02ch,034h,02ch,031h,032h,02ch,032h,031h,02ch,033h,032h	;a04d   DATA 0,4,12,21,32
	defb 000h
l1970_fin:

; Lo que suma cada escudo
l1980:	defw l1980_fin,1980		;a05c   1980
	defb 084h,020h,030h,02ch,034h,02ch,039h,02ch,031h,037h,02ch,032h,036h	;a060   DATA 0,4,9,17,26
	defb 000h
l1980_fin:

; El templo: con las cuatro joyas, el monje se despide
l1990:	defw l1990_fin,1990		;a06e   1990
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0b2h,0ddh	;a072   '●●●●●●●●●●   シ゛イン
	defb 000h
l1990_fin:
l2000:	defw l2000_fin,2000		;a087   2000
	defb 08bh,020h,0ffh,097h,028h,00ch,00ah,0dah,029h,0efh,015h,020h,0dah	;a08b   IF PEEK(&HDA0A)=4 THEN
	defb 020h,00eh,0b6h,008h	;a098    2230
	defb 000h
l2000_fin:

; "Tu tambien vienes por las joyas?" La respuesta buena es NO
l2010:	defw l2010_fin,2010		;a09d   2010
	defb 059h,0efh,00fh,0a5h,03ah	;a0a1   Y=165:
	defb 041h,024h,0efh,022h,02ah,09fh,093h,0f8h,08eh,040h,09ah,09ah,0eah,020h,09ch,0deh,092h,0fdh,0e0h,0deh,0a1h,040h,095h,0efh	;a0a6   A$="*そうりょ@ここは し゛いんた゛。@おまえも ほうせきめあてか?^":
	defb 094h,0f3h,020h,0eeh,093h,09eh,097h,0f2h,091h,0e3h,096h,03fh,05eh,022h,03ah	;a0be
	defb 08dh,020h,00eh,0a4h,006h,03ah	;a0cd   GOSUB 1700:
	defb 08dh,020h,00eh,0cch,006h	;a0d3   GOSUB 1740
	defb 000h
l2010_fin:
;     *El monje / Esto es un templo. / Tu tambien vienes por las joyas?
l2020:	defw l2020_fin,2020		;a0d9   2020
	defb 08bh,020h,051h,0efh,013h,020h,0dah	;a0dd   IF Q=2 THEN
	defb 020h,00eh,002h,008h	;a0e4    2050
	defb 000h
l2020_fin:

; Si: "entonces vete, no tengo tiempo para ti"
l2030:	defw l2030_fin,2030		;a0e9   2030
	defb 059h,0efh,00fh,0b9h,03ah	;a0ed   Y=185:
	defb 041h,024h,0efh,022h,09fh,0fah,0e5h,0f7h,020h,0e0h,0e1h,09bh,0f9h,096h,0deh,0f6h,092h,0a1h,040h,097h,09bh,0efh,0e6h,020h	;a0f2   A$="それなら たちさるか゛よい。@きさまに つきあっている ひまなと゛ない!^":
	defb 0e2h,097h,091h,08fh,0e3h,092h,0f9h,020h,0ebh,0efh,0e5h,0e4h,0deh,0e5h,092h,021h,05eh,022h,03ah	;a10a
	defb 08dh,020h,00eh,03ah,007h,03ah	;a11d   GOSUB 1850:
	defb 08dh,020h,00eh,0a4h,006h	;a123   GOSUB 1700
	defb 000h
l2030_fin:
;     Entonces, vete. / No tengo tiempo que perder contigo!
l2040:	defw l2040_fin,2040		;a129   2040
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;a12d   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh	;a145
	defb 00dh,029h,020h,0dah	;a15d
	defb 020h,0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;a161    LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0dch,000h,020h	;a178   GOTO 220 
	defb 03ah,0a1h,020h,00eh,0f8h,007h	;a17e   ELSE 2040
	defb 000h
l2040_fin:

; No: "no olvides ese espiritu"
l2050:	defw l2050_fin,2050		;a185   2050
	defb 059h,0efh,00fh,0b9h,03ah	;a189   Y=185:
	defb 041h,024h,0efh,022h,09fh,0e9h,020h,09ah,09ah,0fbh,020h,0fch,09dh,0fah,0f9h,0e3h,0deh,0e5h,092h,09fh,0deh,0a1h,05eh,022h	;a18e   A$="その こころ わすれるて゛ないそ゛。^":
	defb 03ah	;a1a6
	defb 08dh,020h,00eh,03ah,007h,03ah	;a1a7   GOSUB 1850:
	defb 08dh,020h,00eh,0a4h,006h	;a1ad   GOSUB 1700
	defb 000h
l2050_fin:
;     No olvides ese espiritu.

; "Te atreves con tu sombra de nivel 9 (17, 21 o 25)?"
l2060:	defw l2060_fin,2060		;a1b3   2060
	defb 08ch,020h,00eh,0f4h,010h,03ah	;a1b7   RESTORE 4340:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,0ffh,097h,028h,00ch,00ah,0dah,029h,03ah	;a1bd   FOR I=0 TO PEEK(&HDA0A):
	defb 087h,020h,042h,024h,03ah	;a1cd   READ B$:
	defb 083h	;a1d2   NEXT
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;a1d4   2070
	defb 059h,0efh,00fh,0b9h,03ah	;a1d8   Y=185:
	defb 041h,024h,0efh,04eh,041h,024h,0f1h,022h,0eah,020h,022h,0f1h,042h,024h,0f1h,022h,0e9h,020h,022h,0f1h,04eh,041h,024h,0f1h	;a1dd   A$=NA$+"は "+B$+"の "+NA$+"のかけ゛と@たたかうゆうきか゛ あるか?^":
	defb 022h,0e9h,096h,099h,0deh,0e4h,040h,0e0h,0e0h,096h,093h,0f5h,093h,097h,096h,0deh,020h,091h,0f9h,096h,03fh,05eh,022h,03ah	;a1f5
	defb 08dh,020h,00eh,03ah,007h,03ah	;a20d   GOSUB 1850:
	defb 08dh,020h,00eh,0a4h,006h	;a213   GOSUB 1700
	defb 000h
l2070_fin:
;     (particula: el sujeto)
;     (particula: de)
;     tienes valor para luchar con la sombra de ese nivel?
l2080:	defw l2080_fin,2080		;a219   2080
	defb 08dh,020h,00eh,0cch,006h,03ah	;a21d   GOSUB 1740:
	defb 08bh,020h,051h,0efh,012h,020h,0dah	;a223   IF Q=1 THEN
	defb 020h,00eh,034h,008h	;a22a    2100
	defb 000h
l2080_fin:

; "Cambias de idea? Que pena"
l2090:	defw l2090_fin,2090		;a22f   2090
	defb 059h,0efh,00fh,0b9h,03ah	;a233   Y=185:
	defb 041h,024h,0efh,022h,0e5h,0fdh,0e4h,021h,020h,0f3h,093h,020h,097h,096h,0deh,096h,0fch,08fh,0e0h,0e9h,096h,0a1h,040h,0e5h	;a238   A$="なんと! もう きか゛かわったのか。@なさけないのう。^":
	defb 09bh,099h,0e5h,092h,0e9h,093h,0a1h,05eh,022h,03ah	;a250
	defb 08dh,020h,00eh,03ah,007h,03ah	;a25a   GOSUB 1850:
	defb 08dh,020h,00eh,0a4h,006h,03ah	;a260   GOSUB 1700:
	defb 089h,020h,00eh,0f8h,007h	;a266   GOTO 2040
	defb 000h
l2090_fin:
;     Como? Ya has cambiado de idea? / Que verguenza.

; "Bien! Vamos alla!"
l2100:	defw l2100_fin,2100		;a26c   2100
	defb 059h,0efh,00fh,0b9h,03ah	;a270   Y=185:
	defb 041h,024h,0efh,022h,0f6h,09ch,021h,020h,09fh,0fah,0e3h,0deh,0eah,020h,092h,098h,09fh,0deh,021h,021h,05eh,022h,03ah	;a275   A$="よし! それて゛は いくそ゛!!^":
	defb 08dh,020h,00eh,03ah,007h,03ah	;a28c   GOSUB 1850:
	defb 08dh,020h,00eh,0a4h,006h	;a292   GOSUB 1700
	defb 000h
l2100_fin:
;     Bien! Pues vamos alla!
l2110:	defw l2110_fin,2110		;a298   2110
	defb 089h,020h,00eh,0c0h,008h	;a29c   GOTO 2240
	defb 000h
l2110_fin:

; Vencida: "tienes madera. Toma la joya"
l2120:	defw l2120_fin,2120		;a2a2   2120
	defb 059h,0efh,00fh,0afh,03ah	;a2a6   Y=175:
	defb 041h,024h,0efh,022h,0f6h,098h,0f4h,08fh,0e0h,021h,020h,095h,0efh,094h,0e6h,0eah,020h,0f0h,0e4h,0deh,09ah,0fbh,096h,0deh	;a2ab   A$="よくやった! おまえには みと゛ころか゛ある。@やくそくた゛ ほうせきを やろう。^":
	defb 091h,0f9h,0a1h,040h,0f4h,098h,09fh,098h,0e0h,0deh,020h,0eeh,093h,09eh,097h,086h,020h,0f4h,0fbh,093h,0a1h,05eh,022h,03ah	;a2c3
	defb 08dh,020h,00eh,0a4h,006h	;a2db   GOSUB 1700
	defb 000h
l2120_fin:
;     Bien hecho! Tienes madera. / Lo prometido: toma la joya.

; Una joya mas, y su dibujo
l2130:	defw l2130_fin,2130		;a2e1   2130
	defb 041h,0efh,0ffh,097h,028h,00ch,00ah,0dah,029h,03ah	;a2e5   A=PEEK(&HDA0A):
	defb 041h,0efh,041h,0f1h,012h,03ah	;a2ef   A=A+1:
	defb 098h,020h,00ch,00ah,0dah,02ch,041h	;a2f5   POKE &HDA0A,A
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;a2fd   2140
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,041h,0f2h,012h,03ah	;a301   FOR I=0 TO A-1:
	defb 0d6h,028h,00fh,070h,0f1h,049h,0f3h,019h,02ch,00fh,010h,029h,0f2h,028h,00fh,077h,0f1h,049h,0f3h,019h,02ch,00fh,017h,029h	;a30d   COPY(112+I*8,16)-(119+I*8,23),2 TO (170+I*8,145),0:
	defb 02ch,013h,020h,0d9h,020h,028h,00fh,0aah,0f1h,049h,0f3h,019h,02ch,00fh,091h,029h,02ch,011h,03ah	;a325
	defb 083h	;a338   NEXT
	defb 000h
l2140_fin:

; Los HP y MP vuelven a como estaban antes de la pelea
l2150:	defw l2150_fin,2150		;a33a   2150
	defb 048h,050h,028h,012h,029h,0efh,048h,033h,03ah	;a33e   HP(1)=H3:
	defb 048h,050h,028h,013h,029h,0efh,048h,034h	;a347   HP(2)=H4
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;a350   2160
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;a354   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;a35d   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;a375
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;a37c   2170
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,026h,029h,03ah	;a380   PSET(210,38):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,013h,029h	;a389   PRINT#1,USING"&   &";MID$(STR$(HP(2)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;a3a1
	defb 000h
l2170_fin:

; "Te falta experiencia. Hazte mas fuerte"
l2180:	defw l2180_fin,2180		;a3a8   2180
	defb 08bh,020h,0ffh,097h,028h,00ch,00ah,0dah,029h,0efh,015h,020h,0dah	;a3ac   IF PEEK(&HDA0A)=4 THEN
	defb 020h,00eh,098h,008h	;a3b9    2200
	defb 000h
l2180_fin:
l2190:	defw l2190_fin,2190		;a3be   2190
	defb 059h,0efh,00fh,0b9h,03ah	;a3c2   Y=185:
	defb 041h,024h,0efh,022h,0e0h,0deh,096h,0deh,020h,0efh,0e0h,0deh,0efh,0e0h,0deh,099h,092h,099h,0fdh,096h,0deh,020h,0e0h,0f8h	;a3c7   A$="た゛か゛ また゛また゛けいけんか゛ たりぬ。@もっと つよくなってこい。^":
	defb 0e7h,0a1h,040h,0f3h,08fh,0e4h,020h,0e2h,0f6h,098h,0e5h,08fh,0e3h,09ah,092h,0a1h,05eh,022h,03ah	;a3df
	defb 08dh,020h,00eh,03ah,007h,03ah	;a3f2   GOSUB 1850:
	defb 08dh,020h,00eh,0a4h,006h,03ah	;a3f8   GOSUB 1700:
	defb 089h,020h,00eh,0f8h,007h	;a3fe   GOTO 2040
	defb 000h
l2190_fin:
;     Pero aun te falta mucha experiencia. / Vuelve cuando seas mas fuerte.

; La cuarta: "estas joyas son los emblemas de este pais. Ponlos en los pedestales del castillo"
l2200:	defw l2200_fin,2200		;a404   2200
	defb 059h,0efh,00fh,0b9h,03ah	;a408   Y=185:
	defb 041h,024h,0efh,022h,0f6h,092h,096h,020h,022h,0f1h,04eh,041h,024h,0f1h,022h,0f6h,0a1h,040h,09ah,0e9h,0eeh,093h,09eh,097h	;a40d   A$="よいか "+NA$+"よ。@このほうせきは し゛つは ふるくからつたわる@このくにの もんしょうなのし゛ゃ。^":
	defb 0eah,020h,09ch,0deh,0e2h,0eah,020h,0ech,0f9h,098h,096h,0f7h,0e2h,0e0h,0fch,0f9h,040h,09ah,0e9h,098h,0e6h,0e9h,020h,0f3h	;a425
	defb 0fdh,09ch,08eh,093h,0e5h,0e9h,09ch,0deh,08ch,0a1h,05eh,022h,03ah	;a43d
	defb 08dh,020h,00eh,01ch,007h,03ah	;a44a   GOSUB 1820:
	defb 08dh,020h,00eh,0a4h,006h	;a450   GOSUB 1700
	defb 000h
l2200_fin:
;     Escucha,
;     . / Estas joyas son en realidad los emblemas / de este pais, que vienen de antiguo.
l2210:	defw l2210_fin,2210		;a456   2210
	defb 059h,0efh,00fh,0b9h,03ah	;a45a   Y=185:
	defb 041h,024h,0efh,022h,09ah,0e9h,020h,034h,0e2h,0e9h,0f3h,0fdh,09ch,08eh,093h,086h,020h,09ch,0fbh,0e6h,091h,0f9h,020h,0e0h	;a45f   A$="この 4つのもんしょうを しろにある た゛いさ゛に@のせるのし゛ゃ。@きっと みちか゛ ひらけるし゛ゃろう。^":
	defb 0deh,092h,09bh,0deh,0e6h,040h,0e9h,09eh,0f9h,0e9h,09ch,0deh,08ch,0a1h,040h,097h,08fh,0e4h,020h,0f0h,0e1h,096h,0deh,020h	;a477
	defb 0ebh,0f7h,099h,0f9h,09ch,0deh,08ch,0fbh,093h,0a1h,05eh,022h,03ah	;a48f
	defb 08dh,020h,00eh,01ch,007h,03ah	;a49c   GOSUB 1820:
	defb 08dh,020h,00eh,0a4h,006h,03ah	;a4a2   GOSUB 1700:
	defb 089h,020h,00eh,0f8h,007h	;a4a8   GOTO 2040
	defb 000h
l2210_fin:
;     Pon estos cuatro emblemas / en los pedestales del castillo. / Seguro que se abre el camino.

; Perdida: "todavia no. Vuelve con mas experiencia"
l2220:	defw l2220_fin,2220		;a4ae   2220
	defb 059h,0efh,00fh,0afh,03ah	;a4b2   Y=175:
	defb 041h,024h,0efh,022h,0efh,0e0h,0deh,0efh,0e0h,0deh,0e0h,0deh,0e5h,0a1h,040h,099h,092h,099h,0fdh,086h,0e2h,0fdh,0e3h,0deh	;a4b7   A$="また゛また゛た゛な。@けいけんをつんて゛ て゛なおしてこい!^":
	defb 020h,0e3h,0deh,0e5h,095h,09ch,0e3h,09ah,092h,021h,05eh,022h,03ah	;a4cf
	defb 08dh,020h,00eh,0a4h,006h,03ah	;a4dc   GOSUB 1700:
	defb 089h,020h,00eh,0f8h,007h	;a4e2   GOTO 2040
	defb 000h
l2220_fin:
;     Todavia no. / Gana experiencia y vuelve!

; "Ya no puedo hacer mas por ti. Ve"
l2230:	defw l2230_fin,2230		;a4e8   2230
	defb 059h,0efh,00fh,0a5h,03ah	;a4ec   Y=165:
	defb 041h,024h,0efh,04eh,041h,024h,0f1h,022h,0f6h,020h,095h,0efh,094h,0e6h,09ch,0e3h,0f4h,0fah,0f9h,09ah,0e4h,0eah,020h,09dh	;a4f1   A$=NA$+"よ おまえにしてやれることは すへ゛て@やったつもりた゛。@さあ ゆくか゛よい。^":
	defb 0edh,0deh,0e3h,040h,0f4h,08fh,0e0h,0e2h,0f3h,0f8h,0e0h,0deh,0a1h,040h,09bh,091h,020h,0f5h,098h,096h,0deh,0f6h,092h,0a1h	;a509
	defb 05eh,022h,03ah	;a521
	defb 08dh,020h,00eh,0a4h,006h,03ah	;a524   GOSUB 1700:
	defb 089h,020h,00eh,0f8h,007h	;a52a   GOTO 2040
	defb 000h
l2230_fin:
;     , ya no puedo hacer / nada mas por ti. / Anda, ve.

; La pelea con la sombra: se apunta como se estaba, y la mitad por si se pierde
l2240:	defw l2240_fin,2240		;a530   2240
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0cah,0deh,0c4h,0d9h,020h,0d3h,0b0h	;a534   '●●●●●●●●●●●   ハ゛トル モート゛
	defb 0c4h,0deh	;a54c
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;a54f   2250
	defb 048h,031h,0efh,0ffh,085h,028h,048h,050h,028h,012h,029h,0f4h,013h,029h,03ah	;a553   H1=INT(HP(1)/2):
	defb 048h,032h,0efh,0ffh,085h,028h,048h,050h,028h,013h,029h,0f4h,013h,029h,03ah	;a562   H2=INT(HP(2)/2):
	defb 048h,033h,0efh,048h,050h,028h,012h,029h,03ah	;a571   H3=HP(1):
	defb 048h,034h,0efh,048h,050h,028h,013h,029h	;a57a   H4=HP(2)
	defb 000h
l2250_fin:
l2260:	defw l2260_fin,2260		;a583   2260
	defb 051h,0efh,0ffh,097h,028h,00ch,00ah,0dah,029h,0f1h,012h,03ah	;a587   Q=PEEK(&HDA0A)+1:
	defb 04dh,024h,0efh,04eh,041h,024h,0f1h,022h,0e9h,096h,099h,0deh,022h	;a593   M$=NA$+"のかけ゛"
	defb 000h
l2260_fin:
;     La sombra de

; Prepara el marco de la bolsa
l2270:	defw l2270_fin,2270		;a5a1   2270
	defb 0d2h,050h,041h,047h,045h,02ch,014h	;a5a5   SETPAGE,3
	defb 000h
l2270_fin:
l2280:	defw l2280_fin,2280		;a5ad   2280
	defb 08ch,020h,00eh,0e0h,010h,03ah	;a5b1   RESTORE 4320:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;a5b7   FOR I=1 TO 7:
	defb 087h,020h,042h,024h,028h,049h,029h,03ah	;a5c1   READ B$(I):
	defb 083h	;a5c9   NEXT
	defb 000h
l2280_fin:
l2290:	defw l2290_fin,2290		;a5cb   2290
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;a5cf   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,011h,020h,0dah	;a5d9   IF IV(I)=0 THEN
	defb 020h,00eh,0fch,008h,020h	;a5e4    2300 
	defb 03ah,0a1h,020h,057h,0efh,049h,0f1h,012h,03ah	;a5e9   ELSE W=I+1:
	defb 083h	;a5f2   NEXT
	defb 000h
l2290_fin:
l2300:	defw l2300_fin,2300		;a5f4   2300
	defb 0afh,028h,00fh,096h,02ch,00fh,03fh,029h,0f2h,028h,00fh,0dfh,02ch,057h,0f3h,01ah,0f1h,00fh,04ch,029h,02ch,011h,02ch,042h	;a5f8   LINE(150,63)-(223,W*9+76),0,BF:
	defb 046h,03ah	;a610
	defb 0afh,028h,00fh,096h,02ch,00fh,03fh,029h,0f2h,028h,00fh,0dfh,02ch,057h,0f3h,01ah,0f1h,00fh,04ch,029h,02ch,00fh,00fh,02ch	;a612   LINE(150,63)-(223,W*9+76),15,B
	defb 042h	;a62a
	defb 000h
l2300_fin:
l2310:	defw l2310_fin,2310		;a62c   2310
	defb 0afh,028h,00fh,0a7h,02ch,00fh,03fh,029h,0f2h,028h,00fh,0a8h,02ch,00fh,03fh,029h,02ch,011h,03ah	;a630   LINE(167,63)-(168,63),0:
	defb 0c2h,028h,00fh,0a9h,02ch,00fh,03ch,029h,03ah	;a643   PSET(169,60):
	defb 091h,023h,012h,02ch,022h,0e4h,0deh,093h,098h,0deh,022h	;a64c   PRINT#1,"と゛うく゛"
	defb 000h
l2310_fin:
;     Objetos
l2320:	defw l2320_fin,2320		;a658   2320
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,057h,0f2h,012h,03ah	;a65c   FOR I=0 TO W-1:
	defb 0c2h,028h,00fh,0a5h,02ch,049h,0f3h,01ah,0f1h,00fh,049h,029h,03ah	;a668   PSET(165,I*9+73):
	defb 091h,023h,012h,02ch,042h,024h,028h,049h,056h,028h,049h,029h,029h,03ah	;a675   PRINT#1,B$(IV(I)):
	defb 083h	;a683   NEXT
	defb 000h
l2320_fin:
l2330:	defw l2330_fin,2330		;a685   2330
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;a689   SETPAGE,0
	defb 000h
l2330_fin:

; Los numeros de la sombra: HP, ataque, defensa, rapidez, cuantos hechizos sabe y lo que aguanta
l2340:	defw l2340_fin,2340		;a691   2340
	defb 03ah,08fh,0e6h,083h,083h,083h,020h,020h,020h,0c3h,0b7h,020h,0beh,0afh,0c4h,0b1h,0afh,0cch,0dfh	;a695   '♦♦♦   テキ セットアッフ゜
	defb 000h
l2340_fin:
l2350:	defw l2350_fin,2350		;a6a9   2350
	defb 08ch,020h,00eh,0feh,010h	;a6ad   RESTORE 4350
	defb 000h
l2350_fin:
l2360:	defw l2360_fin,2360		;a6b3   2360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;a6b7   FOR I=1 TO Q:
	defb 087h,020h,041h,028h,012h,029h,02ch,041h,028h,013h,029h,02ch,041h,028h,014h,029h,02ch,041h,028h,015h,029h,02ch,041h,028h	;a6c1   READ A(1),A(2),A(3),A(4),A(5),A(6):
	defb 016h,029h,02ch,041h,028h,017h,029h,03ah	;a6d9
	defb 083h	;a6e1   NEXT
	defb 000h
l2360_fin:

; Destellos, ventana en negro y la sombra: es el heroe
l2370:	defw l2370_fin,2370		;a6e3   2370
	defb 08dh,020h,00eh,058h,007h	;a6e7   GOSUB 1880
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;a6ed   2380
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;a6f1   FOR I=1 TO 7:
	defb 0bdh,0efh,028h,00fh,00ah,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;a6fb   COLOR=(10,7,7,7):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;a708   COLOR=(15,7,7,0):
	defb 0bdh,0efh,028h,00fh,00ah,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;a715   COLOR=(10,7,7,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;a722   COLOR=(15,7,7,7):
	defb 083h	;a72f   NEXT
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;a731   2390
	defb 0afh,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,02ch,042h,046h,03ah	;a735   LINE(26,26)-(137,137),0,BF:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;a74b   LINE(11,161)-(249,199),0,BF:
	defb 054h,053h,0efh,041h,028h,013h,029h,03ah	;a761   TS=A(2):
	defb 050h,048h,0efh,041h,028h,012h,029h	;a769   PH=A(1)
	defb 000h
l2390_fin:
l2400:	defw l2400_fin,2400		;a771   2400
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,02fh,02ch,00fh,033h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,039h,02ch,00fh	;a775   COPY(0,0)-(47,51),3 TO (57,55),0:
	defb 037h,029h,02ch,011h,03ah	;a78d
	defb 0d6h,028h,00fh,060h,02ch,011h,029h,0f2h,028h,00fh,08fh,02ch,00fh,033h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,039h,02ch	;a792   COPY(96,0)-(143,51),3 TO (57,55),2
	defb 00fh,037h,029h,02ch,013h	;a7aa
	defb 000h
l2400_fin:

; Musica 6 y "ha aparecido"
l2410:	defw l2410_fin,2410		;a7b0   2410
	defb 05fh,053h,04fh,055h,054h,028h,017h,029h	;a7b4   _SOUT(6)
	defb 000h
l2410_fin:
l2420:	defw l2420_fin,2420		;a7bd   2420
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a7c1   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,096h,0deh,020h,091h,0f7h,0fch,0fah,0e0h,021h,022h,03ah	;a7ca   PRINT#1,M$+"か゛ あらわれた!":
	defb 053h,057h,0efh,011h,03ah	;a7dd   SW=0:
	defb 053h,045h,0efh,011h,03ah	;a7e2   SE=0:
	defb 053h,054h,0efh,048h,050h,028h,016h,029h,03ah	;a7e7   ST=HP(5):
	defb 057h,053h,0efh,011h,03ah	;a7f0   WS=0:
	defb 045h,053h,0efh,011h	;a7f5   ES=0
	defb 000h
l2420_fin:
;     ha aparecido!
l2430:	defw l2430_fin,2430		;a7fa   2430
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;a7fe   FOR I=1 TO 200:
	defb 083h,03ah	;a809   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0afh,029h,02ch,011h,02ch,042h,046h	;a80b   LINE(11,161)-(249,175),0,BF
	defb 000h
l2430_fin:

; Si el heroe duerme, despierta una vez de cada tres
l2440:	defw l2440_fin,2440		;a821   2440
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a825   A=RND(-TIME):
	defb 08bh,020h,057h,053h,0efh,011h,020h,0dah	;a82e   IF WS=0 THEN
	defb 020h,00eh,0a6h,009h	;a836    2470
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;a83b   2450
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;a83f   A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;a84f   IF A=2 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a856    PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0f2h,086h,020h,09bh,0efh,09ch,0e0h,021h,022h,03ah	;a860   PRINT#1,NA$+"は めを さました!":
	defb 057h,053h,0efh,011h,03ah	;a875   WS=0:
	defb 089h,020h,00eh,0c2h,00bh	;a87a   GOTO 3010
	defb 000h
l2450_fin:
;     se ha despertado!
l2460:	defw l2460_fin,2460		;a880   2460
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;a884   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;a88d   PRINT#1,NA$+"は ねむっている。":
	defb 089h,020h,00eh,0c2h,00bh	;a8a1   GOTO 3010
	defb 000h
l2460_fin:
;     esta durmiendo.

; El menu de pelea
l2470:	defw l2470_fin,2470		;a8a7   2470
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a8ab   IF INKEY$<>"" THEN
	defb 020h,00eh,0a6h,009h	;a8b4    2470
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;a8b9   2480
	defb 0d6h,028h,00fh,05ah,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,03bh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;a8bd   COPY(90,7)-(153,59),0 TO (160,48),2
	defb 00fh,030h,029h,02ch,013h	;a8d5
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;a8db   2490
	defb 0d6h,028h,011h,02ch,00fh,06eh,029h,0f2h,028h,00fh,03fh,02ch,00fh,0a2h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,05ah,02ch	;a8df   COPY(0,110)-(63,162),3 TO (90,7),0
	defb 018h,029h,02ch,011h	;a8f7
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;a8fc   2500
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,00fh,013h,029h,02ch,00fh,00ah,03ah	;a900   PUTSPRITE 0,(96,19),10:
	defb 059h,0efh,00fh,013h,03ah	;a910   Y=19:
	defb 051h,0efh,012h	;a915   Q=1
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;a919   2510
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;a91d   FOR I=1 TO 50:
	defb 083h	;a928   NEXT
	defb 000h
l2510_fin:
l2520:	defw l2520_fin,2520		;a92a   2520
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;a92e   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;a93e   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;a945    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,00ah,00ah,020h	;a957    2570 
	defb 03ah,0a1h,020h,00eh,0d8h,009h	;a95c   ELSE 2520
	defb 000h
l2520_fin:
l2530:	defw l2530_fin,2530		;a963   2530
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;a967   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;a974    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;a97b   Y=Y-9:
	defb 089h,020h,00eh,000h,00ah	;a981   GOTO 2560
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;a987   2540
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,015h,020h,0dah	;a98b   IF S=5 AND Q<4 THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;a998    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,03ah	;a99f   Y=Y+9:
	defb 089h,020h,00eh,000h,00ah	;a9a5   GOTO 2560
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;a9ab   2550
	defb 089h,020h,00eh,0d8h,009h	;a9af   GOTO 2520
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;a9b5   2560
	defb 08dh,020h,00eh,086h,010h,03ah	;a9b9   GOSUB 4230:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,03ah	;a9bf   PUTSPRITE 0,(96,Y):
	defb 089h,020h,00eh,0d8h,009h	;a9cb   GOTO 2520
	defb 000h
l2560_fin:
l2570:	defw l2570_fin,2570		;a9d1   2570
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;a9d5   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,064h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;a9e1   COPY(160,48)-(223,100),2 TO (90,7),0
	defb 02ch,018h,029h,02ch,011h	;a9f9
	defb 000h
l2570_fin:
l2580:	defw l2580_fin,2580		;a9ff   2580
	defb 095h,020h,051h,020h,089h,020h,00eh,072h,00bh,02ch,00eh,058h,00ch,02ch,00eh,03eh,00dh,02ch,00eh,01eh,00ah	;aa03   ON Q GOTO 2930,3160,3390,2590
	defb 000h
l2580_fin:

; De aqui no se huye
l2590:	defw l2590_fin,2590		;aa19   2590
	defb 03ah,08fh,0e6h,085h,085h,085h,020h,020h,0c6h,0b9h,0deh,0d9h	;aa1d   '●●●  ニケ゛ル
	defb 000h
l2590_fin:
l2600:	defw l2600_fin,2600		;aa2a   2600
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;aa2e   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,09ah,09ah,0e3h,0deh,0eah,020h,0e6h,099h,0deh,0f7h,0fah,0e5h,092h,0a1h,022h	;aa37   PRINT#1,"ここて゛は にけ゛られない。"
	defb 000h
l2600_fin:
;     Aqui no se puede huir.
l2610:	defw l2610_fin,2610		;aa4c   2610
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0fah,03ah	;aa50   FOR I=1 TO 250:
	defb 083h,03ah	;aa5b   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;aa5d   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0e8h,00dh	;aa73   GOTO 3560
	defb 000h
l2610_fin:

; Bozam: cura de 10 a 15 HP
l2620:	defw l2620_fin,2620		;aa79   2620   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0bah,0b3h,0b6h	;aa7d   '●●●  シ゛ュモン コウカ
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;aa8f   2630   (no se llega nunca)
	defb 03ah,08fh,0e6h,083h,083h,083h,020h,020h,0ceh,0deh,0bbh,0deh,0d1h	;aa93   '♦♦♦  ホ゛サ゛ム
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;aaa1   2640
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,00fh,00ah,029h,03ah	;aaa5   A=INT(RND(1)*6+10):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h,03ah	;aab6   HP(1)=HP(1)+A:
	defb 08bh,020h,048h,050h,028h,012h,029h,0eeh,048h,050h,028h,018h,029h,020h,0dah	;aac4   IF HP(1)>HP(7) THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;aad3    HP(1)=HP(7)
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;aae0   2650
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;aae4   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h	;aaed   PRINT#1,NA$+"の きす゛か゛ かいふくした!":
	defb 022h,03ah	;ab05
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;ab07   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;ab10   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;ab28
	defb 08eh	;ab2f   RETURN
	defb 000h
l2650_fin:
;     ha curado sus heridas.

; Bozariam: cura de 70 a 85 HP
l2660:	defw l2660_fin,2660		;ab31   2660   (no se llega nunca)
	defb 03ah,08fh,0e6h,083h,083h,083h,020h,020h,0ceh,0deh,0bbh,0deh,0d8h,0b1h,0d1h	;ab35   '♦♦♦  ホ゛サ゛リアム
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;ab45   2670
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,010h,0f1h,00fh,046h,029h,03ah	;ab49   A=INT(RND(1)*16+70):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h,03ah	;ab5b   HP(1)=HP(1)+A:
	defb 08bh,020h,048h,050h,028h,012h,029h,0eeh,048h,050h,028h,018h,029h,020h,0dah	;ab69   IF HP(1)>HP(7) THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;ab78    HP(1)=HP(7)
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;ab85   2680
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;ab89   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h	;ab92   PRINT#1,NA$+"の きす゛か゛ かいふくした!":
	defb 022h,03ah	;abaa
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;abac   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;abb5   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;abcd
	defb 08eh	;abd4   RETURN
	defb 000h
l2680_fin:
;     ha curado sus heridas.

; Gerom: de 8 a 19 de danio
l2690:	defw l2690_fin,2690		;abd6   2690
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ch,0f1h,019h,029h,03ah	;abda   D=INT(RND(1)*12+8):
	defb 08eh,020h,00eh,0eah,00bh	;abeb   RETURN 3050
	defb 000h
l2690_fin:

; Paramuria: la sombra se duerme, con su dibujo
l2700:	defw l2700_fin,2700		;abf1   2700
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;abf5   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,086h,020h,0e8h,0f1h,0f7h,09eh,0e0h,021h,022h,03ah	;abfe   PRINT#1,M$+"を ねむらせた!":
	defb 053h,057h,0efh,012h,03ah	;ac10   SW=1:
	defb 0d6h,028h,00fh,0c0h,02ch,011h,029h,0f2h,028h,00fh,0efh,02ch,00fh,033h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,039h,02ch	;ac15   COPY(192,0)-(239,51),3 TO (57,55),0:
	defb 00fh,037h,029h,02ch,011h,03ah	;ac2d
	defb 0d6h,028h,00fh,0c0h,02ch,011h,029h,0f2h,028h,00fh,0efh,02ch,00fh,033h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,039h,02ch	;ac33   COPY(192,0)-(239,51),3 TO (57,55),2:
	defb 00fh,037h,029h,02ch,013h,03ah	;ac4b
	defb 08eh	;ac51   RETURN
	defb 000h
l2700_fin:
;     se ha dormido!

; Sarusuto: le sella los hechizos
l2710:	defw l2710_fin,2710		;ac53   2710
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;ac57   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,0ech,093h,09ch,0deh,09ah,0f2h,0e0h	;ac60   PRINT#1,M$+"の し゛ゅもんを ふうし゛こめた!":
	defb 021h,022h,03ah	;ac78
	defb 053h,045h,0efh,012h,03ah	;ac7b   SE=1:
	defb 08eh	;ac80   RETURN
	defb 000h
l2710_fin:
;     se ha quedado sin hechizos!

; Geroriam: de 41 a 68 de danio
l2720:	defw l2720_fin,2720		;ac82   2720
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01ch,0f1h,00fh,029h,029h,03ah	;ac86   D=INT(RND(1)*28+41):
	defb 08eh,020h,00eh,0eah,00bh	;ac98   RETURN 3050
	defb 000h
l2720_fin:

; Takiomiria: el ataque de uno por 1,2
l2730:	defw l2730_fin,2730		;ac9e   2730
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;aca2   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0f8h,08eh,098h,096h,0deh,020h,091h,096h	;acab   PRINT#1,NA$+"の こうけ゛きりょくか゛ あか゛った!":
	defb 0deh,08fh,0e0h,021h,022h,03ah	;acc3
	defb 053h,054h,0efh,048h,050h,028h,016h,029h,0f3h,01dh,041h,012h,000h,000h,03ah	;acc9   ST=HP(5)*1.2:
	defb 08eh	;acd8   RETURN
	defb 000h
l2730_fin:
;     tiene mas fuerza de ataque!

; Hierba: cura de 9 a 16 HP
l2740:	defw l2740_fin,2740		;acda   2740
	defb 03ah,08fh,0e6h,083h,083h,083h,020h,020h,0d4h,0b8h,0bfh,0b3h	;acde   '♦♦♦  ヤクソウ
	defb 000h
l2740_fin:
l2750:	defw l2750_fin,2750		;aceb   2750
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;acef   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0f4h,098h,09fh,093h,086h,020h,0e2h,096h,08fh,0e0h,021h,022h,03ah	;acf8   PRINT#1,NA$+"は やくそうを つかった!":
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,019h,0f1h,01ah,029h,03ah	;ad10   A=INT(RND(1)*8+9):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,041h,03ah	;ad20   HP(1)=HP(1)+A:
	defb 08bh,020h,048h,050h,028h,012h,029h,0eeh,048h,050h,028h,018h,029h,020h,0dah	;ad2e   IF HP(1)>HP(7) THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h	;ad3d    HP(1)=HP(7)
	defb 000h
l2750_fin:
;     usa una hierba!
l2760:	defw l2760_fin,2760		;ad4a   2760
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;ad4e   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h	;ad57   PRINT#1,NA$+"の きす゛か゛ かいふくした!":
	defb 022h,03ah	;ad6f
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;ad71   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;ad7a   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;ad92
	defb 08eh	;ad99   RETURN
	defb 000h
l2760_fin:
;     ha curado sus heridas.

; Pergamino y orbe: nada
l2770:	defw l2770_fin,2770		;ad9b   2770
	defb 03ah,08fh,0e6h,083h,083h,083h,020h,020h,0cfh,0b7h,0d3h,0c9h	;ad9f   '♦♦♦  マキモノ
	defb 000h
l2770_fin:
l2780:	defw l2780_fin,2780		;adac   2780
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;adb0   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,097h,0f3h,0e9h,086h,020h,0e3h,0fdh,0e6h,020h,0e5h,099h,0deh	;adb9   PRINT#1,NA$+"は まきものを てんに なけ゛た!":
	defb 0e0h,021h,022h,03ah	;add1
	defb 089h,020h,00eh,022h,00bh	;add5   GOTO 2850
	defb 000h
l2780_fin:
;     lanza el pergamino al cielo!
l2790:	defw l2790_fin,2790		;addb   2790
	defb 03ah,08fh,0e6h,083h,083h,083h,020h,020h,0cfh,0ceh,0b3h,0c9h,0c0h,0cfh	;addf   '♦♦♦  マホウノタマ
	defb 000h
l2790_fin:
l2800:	defw l2800_fin,2800		;adee   2800
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;adf2   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,0eeh,093h,0e9h,0e0h,0efh,086h,020h,0e2h,096h,08fh,0e0h,021h	;adfb   PRINT#1,NA$+"は まほうのたまを つかった!":
	defb 022h,03ah	;ae13
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;ae15   PSET(22,175):
	defb 089h,020h,00eh,022h,00bh	;ae1e   GOTO 2850
	defb 000h
l2800_fin:
;     usa el orbe magico!

; El espejo: "se refleja"
l2810:	defw l2810_fin,2810		;ae24   2810
	defb 03ah,08fh,0e6h,083h,083h,083h,020h,020h,0b6h,0d0h,0c9h,0b6h,0b6h,0deh,0d0h	;ae28   '♦♦♦  カミノカカ゛ミ
	defb 000h
l2810_fin:
l2820:	defw l2820_fin,2820		;ae38   2820
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;ae3c   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,096h,0f0h,0e9h,096h,096h,0deh,0f0h,086h,020h,0e9h,09fh,0deh,097h	;ae45   PRINT#1,NA$+"は かみのかか゛みを のそ゛きこんた゛!":
	defb 09ah,0fdh,0e0h,0deh,021h,022h,03ah	;ae5d
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;ae64   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,096h,0deh,020h,093h,0e2h,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;ae6d   PRINT#1,NA$+"か゛ うつっている。":
	defb 08eh	;ae82   RETURN
	defb 000h
l2820_fin:
;     se asoma al espejo divino!
;     se refleja.

; El emblema: nada
l2830:	defw l2830_fin,2830		;ae84   2830
	defb 03ah,08fh,0e6h,083h,083h,083h,020h,020h,0b5h,0b3h,0b9h,0c9h,0d3h,0ddh,0bch,0aeh,0b3h	;ae88   '♦♦♦  オウケノモンショウ
	defb 000h
l2830_fin:
l2840:	defw l2840_fin,2840		;ae9a   2840
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;ae9e   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,095h,093h,099h,0e9h,0f3h,0fdh,09ch,08eh,093h,086h,020h,0e3h,0fdh	;aea7   PRINT#1,NA$+"は おうけのもんしょうを てんに ささけ゛た!"
	defb 0e6h,020h,09bh,09bh,099h,0deh,0e0h,021h,022h	;aebf
	defb 000h
l2840_fin:
;     alza el emblema real al cielo!
l2850:	defw l2850_fin,2850		;aec9   2850
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;aecd   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,0e6h,0f3h,020h,095h,09ah,0f7h,0e5h,096h,08fh,0e0h,0a1h,022h,03ah	;aed6   PRINT#1,"しかし なにも おこらなかった。":
	defb 08eh	;aeed   RETURN
	defb 000h
l2850_fin:
;     Pero no ha pasado nada.

; Perfume: nada
l2860:	defw l2860_fin,2860		;aeef   2860
	defb 03ah,08fh,0e6h,083h,083h,083h,020h,020h,0bah,0b3h,0bdh,0b2h	;aef3   '♦♦♦  コウスイ
	defb 000h
l2860_fin:
l2870:	defw l2870_fin,2870		;af00   2870
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;af04   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,09ah,093h,09dh,092h,086h,020h,0ech,0f8h,096h,099h,0e0h,021h,022h	;af0d   PRINT#1,NA$+"は こうすいを ふりかけた!":
	defb 03ah	;af25
	defb 089h,020h,00eh,022h,00bh	;af26   GOTO 2850
	defb 000h
l2870_fin:
;     se echa perfume!

; Vino: llena los MP
l2880:	defw l2880_fin,2880		;af2c   2880
	defb 03ah,08fh,0e6h,083h,083h,083h,020h,020h,0dch,0b2h,0ddh	;af30   '♦♦♦  ワイン
	defb 000h
l2880_fin:
l2890:	defw l2890_fin,2890		;af3c   2890
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;af40   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0dch,0b2h,0ddh,086h,020h,0e9h,0fdh,0e0h,0deh,021h,022h	;af49   PRINT#1,NA$+"は ワインを のんた゛!"
	defb 000h
l2890_fin:
;     se bebe el vino!
l2900:	defw l2900_fin,2900		;af60   2900
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;af64   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,04dh,050h,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h,022h	;af6d   PRINT#1,NA$+"の MPか゛ かいふくした!"
	defb 000h
l2900_fin:
;     ha recuperado los MP!
l2910:	defw l2910_fin,2910		;af86   2910
	defb 048h,050h,028h,013h,029h,0efh,048h,050h,028h,019h,029h,03ah	;af8a   HP(2)=HP(8):
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,026h,029h,03ah	;af96   PSET(210,38):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,013h,029h	;af9f   PRINT#1,USING"&   &";MID$(STR$(HP(2)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;afb7
	defb 000h
l2910_fin:
l2920:	defw l2920_fin,2920		;afbe   2920
	defb 08eh	;afc2   RETURN
	defb 000h
l2920_fin:

; Luchar
l2930:	defw l2930_fin,2930		;afc4   2930
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c0h,0c0h,0b6h,0b3h	;afc8   '●●●●●●●●●●   タタカウ
	defb 000h
l2930_fin:
l2940:	defw l2940_fin,2940		;afdd   2940
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;afe1   A=RND(-TIME):
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;afea   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;aff3   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2940_fin:
;     ataca!
l2950:	defw l2950_fin,2950		;b006   2950
	defb 05fh,053h,04fh,055h,054h,028h,00fh,018h,029h	;b00a   _SOUT(24)
	defb 000h
l2950_fin:
l2960:	defw l2960_fin,2960		;b014   2960
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;b018   FOR I=1 TO 100:
	defb 083h	;b023   NEXT
	defb 000h
l2960_fin:

; Falla una de cada veinte si se es mas rapido, y una de cada diez si no
l2970:	defw l2970_fin,2970		;b025   2970
	defb 08bh,020h,048h,050h,028h,015h,029h,0eeh,041h,028h,015h,029h,020h,0dah	;b029   IF HP(4)>A(4) THEN
	defb 020h,053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;b037    S=INT(RND(1)*20+1):
	defb 08bh,020h,053h,0efh,00fh,00ah,020h,0dah	;b049   IF S=10 THEN
	defb 020h,00eh,0aeh,00bh,020h	;b051    2990 
	defb 03ah,0a1h,020h,00eh,0cch,00bh	;b056   ELSE 3020
	defb 000h
l2970_fin:
l2980:	defw l2980_fin,2980		;b05d   2980
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;b061   S=INT(RND(1)*10+1):
	defb 08bh,020h,053h,0efh,016h,020h,0dah	;b072   IF S=5 THEN
	defb 020h,00eh,0aeh,00bh,020h	;b079    2990 
	defb 03ah,0a1h,020h,00eh,0cch,00bh	;b07e   ELSE 3020
	defb 000h
l2980_fin:

; Fallo
l2990:	defw l2990_fin,2990		;b085   2990
	defb 05fh,053h,04fh,055h,054h,028h,00fh,014h,029h	;b089   _SOUT(20)
	defb 000h
l2990_fin:
l3000:	defw l3000_fin,3000		;b093   3000
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b097   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0d0h,0bdh,021h,022h,03ah	;b0a0   PRINT#1,"ミス!":
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;b0aa   PSET(22,185):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0c0h,0deh,0d2h,0b0h,0bch,0deh,086h,020h,093h,099h,0e5h,092h,021h,022h	;b0b3   PRINT#1,M$+"は タ゛メーシ゛を うけない!"
	defb 000h
l3000_fin:
;     Falla!
;     no recibe danio!
l3010:	defw l3010_fin,3010		;b0cc   3010
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;b0d0   FOR I=1 TO 200:
	defb 083h,03ah	;b0db   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;b0dd   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0e8h,00dh	;b0f3   GOTO 3560
	defb 000h
l3010_fin:

; El danio, con la misma cuenta que en el campo
l3020:	defw l3020_fin,3020		;b0f9   3020
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,0f4h,00fh,00ah,03ah	;b0fd   A=INT(RND(1)*5+10)/10:
	defb 044h,0efh,0ffh,085h,028h,028h,028h,053h,054h,0f1h,048h,050h,028h,015h,029h,029h,0f4h,01dh,041h,015h,000h,000h,029h,0f4h	;b111   D=INT(((ST+HP(4))/1.5)/A-(A(3)+A(4)*1.4))
	defb 041h,0f2h,028h,041h,028h,014h,029h,0f1h,041h,028h,015h,029h,0f3h,01dh,041h,014h,000h,000h,029h,029h	;b129
	defb 000h
l3020_fin:

; El danio: (ataque + rapidez) / 1,5, entre 1,0 a 1,4 al azar, menos la defensa y 1,4 veces la rapidez del otro. Si no llega a 1, de 2 a nivel + 1
l3030:	defw l3030_fin,3030		;b13e   3030
	defb 08bh,020h,044h,0f0h,012h,020h,0dah	;b142   IF D<1 THEN
	defb 020h,044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,048h,050h,028h,011h,029h,0f1h,013h,029h	;b149    D=INT(RND(1)*HP(0)+2)
	defb 000h
l3030_fin:

; Lo dice y el monstruo parpadea cuatro veces
l3050:	defw l3050_fin,3050		;b15e   3050
	defb 05fh,053h,04fh,055h,054h,028h,00fh,010h,029h	;b162   _SOUT(16)
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;b16c   3060
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b170   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e6h,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,044h,029h,02ch,013h,02ch,014h	;b179   PRINT#1,M$+"に "+MID$(STR$(D),2,3)+"のタ゛メーシ゛!"
	defb 029h,0f1h,022h,0e9h,0c0h,0deh,0d2h,0b0h,0bch,0deh,021h,022h	;b191
	defb 000h
l3060_fin:
;     (particula: a)
;     de danio!

; La sombra parpadea cuatro veces
l3070:	defw l3070_fin,3070		;b19e   3070
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,015h,03ah	;b1a2   FOR I=1 TO 4:
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h	;b1ac   LINE(57,55)-(104,106),0,BF
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;b1c2   3080
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;b1c6   FOR J=1 TO 15:
	defb 083h	;b1d1   NEXT
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;b1d3   3090
	defb 0d6h,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,039h	;b1d7   COPY(57,55)-(104,106),2 TO (57,55),0
	defb 02ch,00fh,037h,029h,02ch,011h	;b1ef
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;b1f6   3100
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;b1fa   FOR J=1 TO 15:
	defb 083h,020h,04ah,02ch,049h	;b205   NEXT J,I
	defb 000h
l3100_fin:

; Lo dice y el monstruo parpadea cuatro veces
l3110:	defw l3110_fin,3110		;b20b   3110
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;b20f   FOR I=1 TO 100:
	defb 083h,03ah	;b21a   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;b21c   LINE(11,161)-(249,199),0,BF
	defb 000h
l3110_fin:

; Le quita los HP
l3120:	defw l3120_fin,3120		;b232   3120
	defb 041h,028h,012h,029h,0efh,041h,028h,012h,029h,0f2h,044h,03ah	;b236   A(1)=A(1)-D:
	defb 08bh,020h,041h,028h,012h,029h,0f0h,012h,020h,0dah	;b242   IF A(1)<1 THEN
	defb 020h,00eh,03ah,00ch,020h	;b24c    3130 
	defb 03ah,0a1h,020h,00eh,0e8h,00dh	;b251   ELSE 3560
	defb 000h
l3120_fin:

; Muerto: dice la experiencia y el dinero, que va entre 1 y 1,4 veces lo apuntado
l3130:	defw l3130_fin,3130		;b258   3130
	defb 0afh,028h,00fh,039h,02ch,00fh,037h,029h,0f2h,028h,00fh,068h,02ch,00fh,06ah,029h,02ch,011h,02ch,042h,046h,03ah	;b25c   LINE(57,55)-(104,106),0,BF:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b272   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,086h,020h,0e0h,095h,09ch,0e0h,021h,022h	;b27b   PRINT#1,M$+"を たおした!"
	defb 000h
l3130_fin:
;     vencido!

; Sube de nivel, uno por pelea como mucho
l3140:	defw l3140_fin,3140		;b28c   3140
	defb 08dh,020h,00eh,058h,007h	;b290   GOSUB 1880
	defb 000h
l3140_fin:

; Vuelve la musica del pueblo, y al premio
l3150:	defw l3150_fin,3150		;b296   3150
	defb 05fh,053h,04fh,055h,054h,028h,013h,029h,03ah	;b29a   _SOUT(2):
	defb 089h,020h,00eh,048h,008h	;b2a3   GOTO 2120
	defb 000h
l3150_fin:

; Elige hechizo
l3160:	defw l3160_fin,3160		;b2a9   3160
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c0h,0c0h,0b6h,0b2h,020h,0c9h,020h,0bch	;b2ad   '●●●●●●●●●●   タタカイ ノ シ゛ュモン
	defb 0deh,0adh,0d3h,0ddh	;b2c5
	defb 000h
l3160_fin:
l3170:	defw l3170_fin,3170		;b2ca   3170
	defb 0d6h,028h,00fh,050h,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,05fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;b2ce   COPY(80,7)-(153,95),0 TO (160,48),2:
	defb 00fh,030h,029h,02ch,013h,03ah	;b2e6
	defb 08dh,020h,00eh,0d2h,00fh	;b2ec   GOSUB 4050
	defb 000h
l3170_fin:
l3180:	defw l3180_fin,3180		;b2f2   3180
	defb 051h,0efh,012h,03ah	;b2f6   Q=1:
	defb 059h,0efh,00fh,013h,03ah	;b2fa   Y=19:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h	;b2ff   PUTSPRITE 0,(86,Y)
	defb 000h
l3180_fin:
l3190:	defw l3190_fin,3190		;b30b   3190
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;b30f   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;b31f   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;b326    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,09eh,00ch,020h	;b33b    3230 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;b340   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0b2h,00ch,020h	;b354    3250 
	defb 03ah,0a1h,020h,00eh,076h,00ch	;b359   ELSE 3190
	defb 000h
l3190_fin:
l3200:	defw l3200_fin,3200		;b360   3200
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;b364   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;b371    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;b378   Y=Y-9:
	defb 089h,020h,00eh,094h,00ch	;b37e   GOTO 3220
	defb 000h
l3200_fin:
l3210:	defw l3210_fin,3210		;b384   3210
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,057h,020h,0dah	;b388   IF S=5 AND Q<W THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;b395    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,020h	;b39c   Y=Y+9 
	defb 03ah,0a1h,020h,00eh,076h,00ch	;b3a2   ELSE 3190
	defb 000h
l3210_fin:
l3220:	defw l3220_fin,3220		;b3a9   3220
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah,03ah	;b3ad   PUTSPRITE 0,(86,Y),10:
	defb 08dh,020h,00eh,086h,010h,03ah	;b3bc   GOSUB 4230:
	defb 089h,020h,00eh,076h,00ch	;b3c2   GOTO 3190
	defb 000h
l3220_fin:
l3230:	defw l3230_fin,3230		;b3c8   3230
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;b3cc   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,088h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;b3d8   COPY(160,48)-(233,136),2 TO (80,7),0:
	defb 02ch,018h,029h,02ch,011h,03ah	;b3f0
	defb 089h,020h,00eh,088h,009h	;b3f6   GOTO 2440
	defb 000h
l3230_fin:

; No llegan los MP: vuelve al menu sin perder el turno
l3240:	defw l3240_fin,3240		;b3fc   3240
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0fah,03ah	;b400   FOR I=1 TO 250:
	defb 083h,03ah	;b40b   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0afh,029h,02ch,011h,02ch,042h,046h,03ah	;b40d   LINE(11,161)-(249,175),0,BF:
	defb 089h,020h,00eh,088h,009h	;b423   GOTO 2440
	defb 000h
l3240_fin:

; Cobra los MP (la mitad con el orbe) y lo dice
l3250:	defw l3250_fin,3250		;b429   3250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c0h,0c0h,0b6h,0b2h,020h,0bch,0deh,0adh	;b42d   '●●●●●●●●●●   タタカイ シ゛ュモン シヨウ
	defb 0d3h,0ddh,020h,0bch,0d6h,0b3h	;b445
	defb 000h
l3250_fin:
l3260:	defw l3260_fin,3260		;b44c   3260
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;b450   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,088h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;b45c   COPY(160,48)-(233,136),2 TO (80,7),0
	defb 02ch,018h,029h,02ch,011h	;b474
	defb 000h
l3260_fin:
l3270:	defw l3270_fin,3270		;b47a   3270
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;b47e   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,016h,020h,0dah	;b488   IF IV(I)=5 THEN
	defb 020h,042h,0efh,013h,020h	;b493    B=2 
	defb 03ah,0a1h,020h,042h,0efh,012h,03ah	;b498   ELSE B=1:
	defb 083h	;b49f   NEXT
	defb 000h
l3270_fin:
l3280:	defw l3280_fin,3280		;b4a1   3280
	defb 08ch,020h,00eh,0d6h,010h,03ah	;b4a5   RESTORE 4310:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;b4ab   FOR I=1 TO Q:
	defb 087h,020h,041h,03ah	;b4b5   READ A:
	defb 083h,03ah	;b4b9   NEXT:
	defb 08bh,020h,048h,050h,028h,013h,029h,0f2h,0ffh,085h,028h,041h,0f4h,042h,029h,0f0h,011h,020h,0dah	;b4bb   IF HP(2)-INT(A/B)<0 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b4ce    PSET(22,165):
	defb 091h,023h,012h,02ch,022h,04dh,050h,096h,0deh,020h,0e0h,0f8h,0e5h,092h,021h,022h,03ah	;b4d8   PRINT#1,"MPか゛ たりない!":
	defb 089h,020h,00eh,0a8h,00ch	;b4e9   GOTO 3240
	defb 000h
l3280_fin:
;     No hay MP bastantes!
l3290:	defw l3290_fin,3290		;b4ef   3290
	defb 041h,0efh,0ffh,085h,028h,041h,0f4h,042h,029h	;b4f3   A=INT(A/B)
	defb 000h
l3290_fin:
l3300:	defw l3300_fin,3300		;b4fd   3300
	defb 048h,050h,028h,013h,029h,0efh,048h,050h,028h,013h,029h,0f2h,041h,03ah	;b501   HP(2)=HP(2)-A:
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,026h,029h,03ah	;b50f   PSET(210,38):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,013h,029h	;b518   PRINT#1,USING"&   &";MID$(STR$(HP(2)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;b530
	defb 000h
l3300_fin:
l3310:	defw l3310_fin,3310		;b537   3310
	defb 08ch,020h,00eh,0c2h,010h,03ah	;b53b   RESTORE 4290:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,051h,03ah	;b541   FOR I=1 TO Q:
	defb 087h,020h,041h,024h,03ah	;b54b   READ A$:
	defb 083h,03ah	;b550   NEXT:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b552   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,022h,0f1h,041h,024h,0f1h,022h,086h,020h,0e4h,0e5h,094h,0e0h,021h	;b55b   PRINT#1,NA$+"は "+A$+"を となえた!"
	defb 022h	;b573
	defb 000h
l3310_fin:
;     (particula: el sujeto)
;     es el hechizo que lanza!

; La sombra se encoge con el destello
l3320:	defw l3320_fin,3320		;b575   3320
	defb 08bh,020h,053h,057h,020h,0dah	;b579   IF SW THEN
	defb 020h,08dh,020h,00eh,090h,010h,020h	;b57f    GOSUB 4240 
	defb 03ah,0a1h,020h,0d6h,028h,00fh,090h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,033h,029h,02ch,014h,020h,0d9h,020h,028h	;b586   ELSE COPY(144,0)-(191,51),3 TO (57,55),0:
	defb 00fh,039h,02ch,00fh,037h,029h,02ch,011h,03ah	;b59e
	defb 08dh,020h,00eh,090h,010h	;b5a7   GOSUB 4240
	defb 000h
l3320_fin:

; Un hechizo en la pelea: si esta sellado no sale; los de ataque los aguanta el monstruo segun su A(6)
l3330:	defw l3330_fin,3330		;b5ad   3330
	defb 08bh,020h,045h,053h,0efh,012h,020h,0dah	;b5b1   IF ES=1 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b5b9    PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,0ech,093h,09ch,0deh,09ah,0f2h,0f7h,0fah	;b5c3   PRINT#1,"しかし し゛ゅもんは ふうし゛こめられている!":
	defb 0e3h,092h,0f9h,021h,022h,03ah	;b5db
	defb 089h,020h,00eh,034h,00dh	;b5e1   GOTO 3380
	defb 000h
l3330_fin:
;     Pero sus hechizos estan sellados!
l3340:	defw l3340_fin,3340		;b5e7   3340
	defb 08bh,020h,051h,0efh,012h,020h,0f7h,020h,051h,0efh,017h,020h,0f7h,020h,051h,0efh,019h,020h,0dah	;b5eb   IF Q=1 OR Q=6 OR Q=8 THEN
	defb 020h,00eh,02ah,00dh	;b5fe    3370
	defb 000h
l3340_fin:

; La sombra aguanta seis, siete, ocho o nueve de cada diez hechizos, segun su nivel
l3350:	defw l3350_fin,3350		;b603   3350
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;b607   A=INT(RND(1)*10+1):
	defb 08bh,020h,041h,0eeh,041h,028h,017h,029h,020h,0dah	;b618   IF A>A(6) THEN
	defb 020h,00eh,02ah,00dh	;b622    3370
	defb 000h
l3350_fin:

; Un hechizo en la pelea: si esta sellado no sale; los de ataque los aguanta el monstruo segun su A(6)
l3360:	defw l3360_fin,3360		;b627   3360
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;b62b   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,097h,096h,0e5h,096h,08fh,0e0h,021h,022h	;b634   PRINT#1,"しかし し゛ゅもんは きかなかった!":
	defb 03ah	;b64c
	defb 089h,020h,00eh,034h,00dh	;b64d   GOTO 3380
	defb 000h
l3360_fin:
;     Pero el hechizo no ha hecho efecto!
l3370:	defw l3370_fin,3370		;b653   3370
	defb 095h,020h,051h,020h,08dh,020h,00eh,050h,00ah,02ch,00eh,082h,00ah,02ch,00eh,08ch,00ah,02ch,00eh,096h,00ah,02ch,00eh,020h	;b657   ON Q GOSUB 2640,2690,2700,2710,3360,2670,2720,2730
	defb 00dh,02ch,00eh,06eh,00ah,02ch,00eh,0a0h,00ah,02ch,00eh,0aah,00ah	;b66f
	defb 000h
l3370_fin:
l3380:	defw l3380_fin,3380		;b67d   3380
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;b681   FOR I=1 TO 200:
	defb 083h,03ah	;b68c   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;b68e   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0e8h,00dh	;b6a4   GOTO 3560
	defb 000h
l3380_fin:

; La bolsa vacia
l3390:	defw l3390_fin,3390		;b6aa   3390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c0h,0c0h,0b6h,0b2h,020h,0c4h,0deh,0b3h	;b6ae   '●●●●●●●●●●   タタカイ ト゛ウク゛
	defb 0b8h,0deh	;b6c6
	defb 000h
l3390_fin:
l3400:	defw l3400_fin,3400		;b6c9   3400
	defb 041h,0efh,011h,03ah	;b6cd   A=0:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;b6d1   FOR I=0 TO 9:
	defb 041h,0efh,041h,0f1h,049h,056h,028h,049h,029h,03ah	;b6db   A=A+IV(I):
	defb 083h,03ah	;b6e5   NEXT:
	defb 08bh,020h,041h,020h,0dah	;b6e7   IF A THEN
	defb 020h,00eh,05ch,00dh	;b6ec    3420
	defb 000h
l3400_fin:
l3410:	defw l3410_fin,3410		;b6f1   3410
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b6f5   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,091h,0e5h,0e0h,0eah,020h,0e4h,0deh,093h,098h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh	;b6fe   PRINT#1,"あなたは と゛うく゛を もっていません。":
	defb 0a1h,022h,03ah	;b716
	defb 089h,020h,00eh,0a8h,00ch	;b719   GOTO 3240
	defb 000h
l3410_fin:
;     No tienes ningun objeto.

; Elige objeto
l3420:	defw l3420_fin,3420		;b71f   3420
	defb 0d6h,028h,00fh,050h,02ch,018h,029h,0f2h,028h,00fh,099h,02ch,00fh,071h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch	;b723   COPY(80,7)-(153,113),0 TO (160,48),2:
	defb 00fh,030h,029h,02ch,013h,03ah	;b73b
	defb 08dh,020h,00eh,018h,010h	;b741   GOSUB 4120
	defb 000h
l3420_fin:
l3430:	defw l3430_fin,3430		;b747   3430
	defb 051h,0efh,012h,03ah	;b74b   Q=1:
	defb 059h,0efh,00fh,013h,03ah	;b74f   Y=19:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah	;b754   PUTSPRITE 0,(86,Y),10
	defb 000h
l3430_fin:
l3440:	defw l3440_fin,3440		;b763   3440
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;b767   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;b777   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;b77e    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,098h,00dh,020h	;b793    3480 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;b798   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0a2h,00dh,020h	;b7ac    3490 
	defb 03ah,0a1h,020h,00eh,070h,00dh	;b7b1   ELSE 3440
	defb 000h
l3440_fin:
l3450:	defw l3450_fin,3450		;b7b8   3450
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;b7bc   IF S=1 AND Q>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;b7c9    Q=Q-1:
	defb 059h,0efh,059h,0f2h,01ah,03ah	;b7d0   Y=Y-9:
	defb 089h,020h,00eh,08eh,00dh	;b7d6   GOTO 3470
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;b7dc   3460
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,057h,020h,0dah	;b7e0   IF S=5 AND Q<W THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;b7ed    Q=Q+1:
	defb 059h,0efh,059h,0f1h,01ah,020h	;b7f4   Y=Y+9 
	defb 03ah,0a1h,020h,00eh,070h,00dh	;b7fa   ELSE 3440
	defb 000h
l3460_fin:
l3470:	defw l3470_fin,3470		;b801   3470
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,056h,02ch,059h,029h,02ch,00fh,00ah,03ah	;b805   PUTSPRITE 0,(86,Y),10:
	defb 08dh,020h,00eh,086h,010h,03ah	;b814   GOSUB 4230:
	defb 089h,020h,00eh,070h,00dh	;b81a   GOTO 3440
	defb 000h
l3470_fin:
l3480:	defw l3480_fin,3480		;b820   3480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;b824   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,09ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;b830   COPY(160,48)-(233,154),2 TO (80,7),0:
	defb 02ch,018h,029h,02ch,011h,03ah	;b848
	defb 089h,020h,00eh,088h,009h	;b84e   GOTO 2440
	defb 000h
l3480_fin:

; Lo gasta y hace lo suyo
l3490:	defw l3490_fin,3490		;b854   3490
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c0h,0c0h,0b6h,0b2h,020h,0c4h,0deh,0b3h	;b858   '●●●●●●●●●●   タタカイ ト゛ウク゛ シヨウ
	defb 0b8h,0deh,020h,0bch,0d6h,0b3h	;b870
	defb 000h
l3490_fin:
l3500:	defw l3500_fin,3500		;b877   3500
	defb 041h,0efh,049h,056h,028h,051h,0f2h,012h,029h,03ah	;b87b   A=IV(Q-1):
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;b885   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0e9h,02ch,00fh,09ah,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;b891   COPY(160,48)-(233,154),2 TO (80,7),0
	defb 02ch,018h,029h,02ch,011h	;b8a9
	defb 000h
l3500_fin:
l3510:	defw l3510_fin,3510		;b8af   3510
	defb 08bh,020h,041h,0eeh,015h,020h,0dah	;b8b3   IF A>4 THEN
	defb 020h,00eh,0d4h,00dh	;b8ba    3540
	defb 000h
l3510_fin:
l3520:	defw l3520_fin,3520		;b8bf   3520
	defb 082h,020h,049h,0efh,051h,0f2h,012h,020h,0d9h,020h,057h,0f2h,012h,03ah	;b8c3   FOR I=Q-1 TO W-1:
	defb 049h,056h,028h,049h,029h,0efh,049h,056h,028h,049h,0f1h,012h,029h,03ah	;b8d1   IV(I)=IV(I+1):
	defb 083h	;b8df   NEXT
	defb 000h
l3520_fin:
l3530:	defw l3530_fin,3530		;b8e1   3530
	defb 0d6h,028h,00fh,096h,02ch,028h,051h,0f1h,012h,029h,0f3h,01ah,0f1h,00fh,03fh,029h,0f2h,028h,00fh,0dfh,02ch,057h,0f3h,01ah	;b8e5   COPY(150,(Q+1)*9+63)-(223,W*9+76),3 TO (150,Q*9+63),3
	defb 0f1h,00fh,04ch,029h,02ch,014h,020h,0d9h,020h,028h,00fh,096h,02ch,051h,0f3h,01ah,0f1h,00fh,03fh,029h,02ch,014h	;b8fd
	defb 000h
l3530_fin:
l3540:	defw l3540_fin,3540		;b914   3540
	defb 095h,020h,041h,020h,08dh,020h,00eh,0b4h,00ah,02ch,00eh,0d2h,00ah,02ch,00eh,02ch,00bh,02ch,00eh,040h,00bh,02ch,00eh,0e6h	;b918   ON A GOSUB 2740,2770,2860,2880,2790,2830,2810
	defb 00ah,02ch,00eh,00eh,00bh,02ch,00eh,0fah,00ah	;b930
	defb 000h
l3540_fin:
l3550:	defw l3550_fin,3550		;b93a   3550
	defb 089h,020h,00eh,034h,00dh	;b93e   GOTO 3380
	defb 000h
l3550_fin:

; Turno del monstruo: si duerme, despierta una vez de cada cinco
l3560:	defw l3560_fin,3560		;b944   3560
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0c0h,0c0h,0b6h,0b2h	;b948   '●●●●●●●●●●   テキ タタカイ
	defb 000h
l3560_fin:
l3570:	defw l3570_fin,3570		;b960   3570
	defb 08bh,020h,053h,057h,0efh,011h,020h,0dah	;b964   IF SW=0 THEN
	defb 020h,00eh,010h,00eh	;b96c    3600
	defb 000h
l3570_fin:

; La sombra despierta una vez de cada cinco
l3580:	defw l3580_fin,3580		;b971   3580
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,029h,03ah	;b975   A=INT(RND(1)*5+1):
	defb 08bh,020h,041h,0efh,014h,020h,0dah	;b985   IF A=3 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b98c    PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0f2h,086h,020h,09bh,0efh,09ch,0e0h,021h,022h,03ah	;b996   PRINT#1,M$+"は めを さました!":
	defb 053h,057h,0efh,011h,03ah	;b9aa   SW=0:
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,02fh,02ch,00fh,033h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,039h,02ch,00fh	;b9af   COPY(0,0)-(47,51),3 TO (57,55),0:
	defb 037h,029h,02ch,011h,03ah	;b9c7
	defb 0d6h,028h,00fh,060h,02ch,011h,029h,0f2h,028h,00fh,08fh,02ch,00fh,033h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,039h,02ch	;b9cc   COPY(96,0)-(143,51),3 TO (57,55),2:
	defb 00fh,037h,029h,02ch,013h,03ah	;b9e4
	defb 089h,020h,00eh,060h,00eh	;b9ea   GOTO 3680
	defb 000h
l3580_fin:
;     se ha despertado!

; Turno del monstruo: si duerme, despierta una vez de cada cinco
l3590:	defw l3590_fin,3590		;b9f0   3590
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;b9f4   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;b9fd   PRINT#1,M$+"は ねむっている。":
	defb 089h,020h,00eh,060h,00eh	;ba10   GOTO 3680
	defb 000h
l3590_fin:
;     esta durmiendo.

; Usa un hechizo una vez de cada tres
l3600:	defw l3600_fin,3600		;ba16   3600
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;ba1a   A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;ba2a   IF A=2 THEN
	defb 020h,00eh,028h,00fh	;ba31    3880
	defb 000h
l3600_fin:

; Ataca, y falla una vez de cada diez
l3610:	defw l3610_fin,3610		;ba36   3610
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;ba3a   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;ba43   PRINT#1,M$+"の こうけ゛き!"
	defb 000h
l3610_fin:
;     ataca!
l3620:	defw l3620_fin,3620		;ba55   3620
	defb 05fh,053h,04fh,055h,054h,028h,00fh,019h,029h	;ba59   _SOUT(25)
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;ba63   3630
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;ba67   FOR I=1 TO 100:
	defb 083h	;ba72   NEXT
	defb 000h
l3630_fin:

; Su dibujo atacando
l3640:	defw l3640_fin,3640		;ba74   3640
	defb 0d6h,028h,00fh,030h,02ch,011h,029h,0f2h,028h,00fh,05fh,02ch,00fh,033h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,039h,02ch	;ba78   COPY(48,0)-(95,51),3 TO (57,55),0
	defb 00fh,037h,029h,02ch,011h	;ba90
	defb 000h
l3640_fin:

; Ataca, y falla una vez de cada diez
l3650:	defw l3650_fin,3650		;ba96   3650
	defb 053h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;ba9a   S=INT(RND(1)*10+1):
	defb 08bh,020h,053h,0efh,016h,020h,0dah	;baab   IF S=5 THEN
	defb 020h,00eh,04ch,00eh,020h	;bab2    3660 
	defb 03ah,0a1h,020h,00eh,074h,00eh	;bab7   ELSE 3700
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;babe   3660
	defb 05fh,053h,04fh,055h,054h,028h,00fh,014h,029h	;bac2   _SOUT(20)
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;bacc   3670
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;bad0   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0d0h,0bdh,021h,022h,03ah	;bad9   PRINT#1,"ミス!":
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;bae3   PSET(22,185):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0c0h,0deh,0d2h,0b0h,0bch,0deh,086h,020h,093h,099h,0e5h,092h,021h	;baec   PRINT#1,NA$+"は タ゛メーシ゛を うけない!"
	defb 022h	;bb04
	defb 000h
l3670_fin:
;     Falla!
;     no recibe danio!

; Pausa y vuelve a su postura
l3680:	defw l3680_fin,3680		;bb06   3680
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;bb0a   FOR I=1 TO 200:
	defb 083h,03ah	;bb15   NEXT:
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;bb17   LINE(11,161)-(249,199),0,BF:
	defb 08bh,020h,053h,057h,020h,0dah	;bb2d   IF SW THEN
	defb 020h,00eh,088h,009h	;bb33    2440
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;bb38   3690
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,02fh,02ch,00fh,033h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,039h,02ch,00fh	;bb3c   COPY(0,0)-(47,51),3 TO (57,55),0:
	defb 037h,029h,02ch,011h,03ah	;bb54
	defb 089h,020h,00eh,088h,009h	;bb59   GOTO 2440
	defb 000h
l3690_fin:

; El danio que hace, con la misma cuenta que en el campo
l3700:	defw l3700_fin,3700		;bb5f   3700
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,00fh,00ah,029h,0f4h,00fh,00ah,03ah	;bb63   A=INT(RND(1)*5+10)/10:
	defb 044h,0efh,0ffh,085h,028h,028h,028h,054h,053h,0f1h,041h,028h,015h,029h,029h,0f4h,01dh,040h,060h,000h,000h,029h,0f4h,041h	;bb77   D=INT(((TS+A(4))/.6)/A-(HP(6)+HP(4)*.8))
	defb 0f2h,028h,048h,050h,028h,017h,029h,0f1h,048h,050h,028h,015h,029h,0f3h,01dh,040h,080h,000h,000h,029h,029h	;bb8f
	defb 000h
l3700_fin:

; El danio que hace: (ataque + rapidez) / 0,6, entre 1,0 a 1,4, menos la defensa y 0,8 veces la rapidez del heroe
l3710:	defw l3710_fin,3710		;bba5   3710
	defb 08bh,020h,044h,0f0h,012h,020h,0dah	;bba9   IF D<1 THEN
	defb 020h,044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,041h,028h,015h,029h,0f1h,013h,029h	;bbb0    D=INT(RND(1)*A(4)+2)
	defb 000h
l3710_fin:

; Lo dice y la pantalla tiembla (SET ADJUST)
l3730:	defw l3730_fin,3730		;bbc4   3730
	defb 05fh,053h,04fh,055h,054h,028h,00fh,017h,029h	;bbc8   _SOUT(23)
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;bbd2   3740
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;bbd6   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e6h,020h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,044h,029h,02ch,013h,02ch	;bbdf   PRINT#1,NA$+"に "+MID$(STR$(D),2,3)+"のタ゛メーシ゛!"
	defb 014h,029h,0f1h,022h,0e9h,0c0h,0deh,0d2h,0b0h,0bch,0deh,021h,022h	;bbf7
	defb 000h
l3740_fin:
;     (particula: a)
;     de danio!
l3750:	defw l3750_fin,3750		;bc05   3750
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,015h,03ah	;bc09   FOR J=0 TO 4:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;bc13   SETADJUST(J,2):
	defb 083h	;bc20   NEXT
	defb 000h
l3750_fin:
l3760:	defw l3760_fin,3760		;bc22   3760
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h,03ah	;bc26   FOR I=0 TO 2:
	defb 082h,020h,04ah,0efh,015h,020h,0d9h,020h,0f2h,015h,020h,0dch,0f2h,012h,03ah	;bc30   FOR J=4 TO -4 STEP-1:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;bc3f   SETADJUST(J,2):
	defb 083h	;bc4c   NEXT
	defb 000h
l3760_fin:

; La pantalla vuelve a su sitio
l3770:	defw l3770_fin,3770		;bc4e   3770
	defb 082h,020h,04ah,0efh,0f2h,015h,020h,0d9h,020h,011h,03ah	;bc52   FOR J=-4 TO 0:
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,04ah,02ch,013h,029h,03ah	;bc5d   SETADJUST(J,2):
	defb 083h,020h,04ah,02ch,049h	;bc6a   NEXT J,I
	defb 000h
l3770_fin:

; Muerto: se pierde la mitad del dinero y se recuperan los HP, no los MP
l3780:	defw l3780_fin,3780		;bc70   3780
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;bc74   LINE(11,161)-(249,199),0,BF
	defb 000h
l3780_fin:

; Quita los HP
l3790:	defw l3790_fin,3790		;bc8a   3790
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f2h,044h,03ah	;bc8e   HP(1)=HP(1)-D:
	defb 08bh,020h,048h,050h,028h,012h,029h,0f0h,012h,020h,0dah	;bc9c   IF HP(1)<1 THEN
	defb 020h,048h,050h,028h,012h,029h,0efh,011h	;bca7    HP(1)=0
	defb 000h
l3790_fin:
l3800:	defw l3800_fin,3800		;bcb0   3800
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,02fh,02ch,00fh,033h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,039h,02ch,00fh	;bcb4   COPY(0,0)-(47,51),3 TO (57,55),0
	defb 037h,029h,02ch,011h	;bccc
	defb 000h
l3800_fin:
l3810:	defw l3810_fin,3810		;bcd1   3810
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;bcd5   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;bcde   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;bcf6
	defb 08bh,020h,048h,050h,028h,012h,029h,0efh,011h,020h,0dah	;bcfd   IF HP(1)=0 THEN
	defb 020h,00eh,0ech,00eh,020h	;bd08    3820 
	defb 03ah,0a1h,020h,00eh,088h,009h	;bd0d   ELSE 2440
	defb 000h
l3810_fin:

; Perdida: no se muere, pero se queda con la mitad de los HP y MP que tenia
l3820:	defw l3820_fin,3820		;bd14   3820
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;bd18   LINE(11,161)-(249,199),0,BF:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;bd2e   PSET(22,165):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0efh,099h,0efh,09ch,0e0h,0a1h,022h	;bd37   PRINT#1,NA$+"は まけました。"
	defb 000h
l3820_fin:
;     ha perdido.
l3830:	defw l3830_fin,3830		;bd4a   3830
	defb 08dh,020h,00eh,058h,007h	;bd4e   GOSUB 1880
	defb 000h
l3830_fin:
l3840:	defw l3840_fin,3840		;bd54   3840
	defb 0afh,028h,00fh,037h,02ch,00fh,037h,029h,0f2h,028h,00fh,06ch,02ch,00fh,07ah,029h,02ch,011h,02ch,042h,046h,03ah	;bd58   LINE(55,55)-(108,122),0,BF:
	defb 048h,050h,028h,012h,029h,0efh,048h,031h,03ah	;bd6e   HP(1)=H1:
	defb 048h,050h,028h,013h,029h,0efh,048h,032h	;bd77   HP(2)=H2
	defb 000h
l3840_fin:
l3850:	defw l3850_fin,3850		;bd80   3850
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,03ah	;bd84   PSET(210,29):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h	;bd8d   PRINT#1,USING"&   &";MID$(STR$(HP(1)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;bda5
	defb 000h
l3850_fin:
l3860:	defw l3860_fin,3860		;bdac   3860
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,026h,029h,03ah	;bdb0   PSET(210,38):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,013h,029h	;bdb9   PRINT#1,USING"&   &";MID$(STR$(HP(2)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;bdd1
	defb 000h
l3860_fin:
l3870:	defw l3870_fin,3870		;bdd8   3870
	defb 05fh,053h,04fh,055h,054h,028h,013h,029h,03ah	;bddc   _SOUT(2):
	defb 089h,020h,00eh,0ach,008h	;bde5   GOTO 2220
	defb 000h
l3870_fin:

; El monstruo dice su hechizo (con un 8, uno cualquiera)
l3880:	defw l3880_fin,3880		;bdeb   3880
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c3h,0b7h,020h,0c0h,0c0h,0b6h,0b2h,020h	;bdef   '●●●●●●●●●●   テキ タタカイ シ゛ュモン
	defb 0bch,0deh,0adh,0d3h,0ddh	;be07
	defb 000h
l3880_fin:

; La sombra usa uno de los hechizos que sabe
l3890:	defw l3890_fin,3890		;be0d   3890
	defb 042h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,041h,028h,016h,029h,0f1h,012h,029h	;be11   B=INT(RND(1)*A(5)+1)
	defb 000h
l3890_fin:
l3900:	defw l3900_fin,3900		;be24   3900
	defb 08ch,020h,00eh,0eah,010h,03ah	;be28   RESTORE 4330:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,042h,03ah	;be2e   FOR I=1 TO B:
	defb 087h,020h,041h,024h,03ah	;be38   READ A$:
	defb 083h,03ah	;be3d   NEXT:
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;be3f   PSET(22,165):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0eah,020h,022h,0f1h,041h,024h,0f1h,022h,086h,020h,0e4h,0e5h,094h,0e0h,021h,022h	;be48   PRINT#1,M$+"は "+A$+"を となえた!"
	defb 000h
l3900_fin:
;     (particula: el sujeto)
;     es el hechizo que lanza!
l3910:	defw l3910_fin,3910		;be61   3910
	defb 0d6h,028h,00fh,090h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,033h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,039h,02ch	;be65   COPY(144,0)-(191,51),3 TO (57,55),0:
	defb 00fh,037h,029h,02ch,011h,03ah	;be7d
	defb 08dh,020h,00eh,090h,010h	;be83   GOSUB 4240
	defb 000h
l3910_fin:

; Sellado no sale; y si no, falla una vez de cada tres
l3920:	defw l3920_fin,3920		;be89   3920
	defb 08bh,020h,053h,045h,0efh,012h,020h,0dah	;be8d   IF SE=1 THEN
	defb 020h,0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;be95    PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,0ech,093h,09ch,0deh,09ah,0f2h,0f7h,0fah	;be9f   PRINT#1,"しかし し゛ゅもんは ふうし゛こめられている!":
	defb 0e3h,092h,0f9h,021h,022h,03ah	;beb7
	defb 089h,020h,00eh,060h,00eh	;bebd   GOTO 3680
	defb 000h
l3920_fin:
;     Pero sus hechizos estan sellados!
l3930:	defw l3930_fin,3930		;bec3   3930
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;bec7   A=INT(RND(1)*3+1):
	defb 08bh,020h,041h,0efh,013h,020h,0dah	;bed7   IF A=2 THEN
	defb 020h,00eh,06eh,00fh	;bede    3950
	defb 000h
l3930_fin:

; Al efecto de cada uno
l3940:	defw l3940_fin,3940		;bee3   3940
	defb 095h,020h,042h,020h,089h,020h,00eh,078h,00fh,02ch,00eh,0a0h,00fh,02ch,00eh,0aah,00fh,02ch,00eh,0b4h,00fh,02ch,00eh,08ch	;bee7   ON B GOTO 3960,4000,4010,4020,3980,4030,4040
	defb 00fh,02ch,00eh,0beh,00fh,02ch,00eh,0c8h,00fh	;beff
	defb 000h
l3940_fin:

; Sellado no sale; y si no, falla una vez de cada tres
l3950:	defw l3950_fin,3950		;bf09   3950
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;bf0d   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,09ch,0deh,08dh,0f3h,0fdh,0eah,020h,097h,096h,0e5h,096h,08fh,0e0h,021h,022h	;bf16   PRINT#1,"しかし し゛ゅもんは きかなかった!":
	defb 03ah	;bf2e
	defb 089h,020h,00eh,060h,00eh	;bf2f   GOTO 3680
	defb 000h
l3950_fin:
;     Pero el hechizo no ha hecho efecto!

; Bozam: se cura de 10 a 15
l3960:	defw l3960_fin,3960		;bf35   3960
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,00fh,00ah,029h,03ah	;bf39   A=INT(RND(1)*6+10):
	defb 041h,028h,012h,029h,0efh,041h,028h,012h,029h,0f1h,041h,03ah	;bf4a   A(1)=A(1)+A:
	defb 08bh,020h,041h,028h,012h,029h,0eeh,050h,048h,020h,0dah	;bf56   IF A(1)>PH THEN
	defb 020h,041h,028h,012h,029h,0efh,050h,048h	;bf61    A(1)=PH
	defb 000h
l3960_fin:
l3970:	defw l3970_fin,3970		;bf6a   3970
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;bf6e   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,097h,09dh,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e0h,021h,022h	;bf77   PRINT#1,M$+"の きす゛か゛ かいふくした!":
	defb 03ah	;bf8f
	defb 089h,020h,00eh,060h,00eh	;bf90   GOTO 3680
	defb 000h
l3970_fin:
;     ha curado sus heridas.

; Bozariam: se cura de 50 a 65
l3980:	defw l3980_fin,3980		;bf96   3980
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,010h,0f1h,00fh,032h,029h,03ah	;bf9a   A=INT(RND(1)*16+50):
	defb 041h,028h,012h,029h,0efh,041h,028h,012h,029h,0f1h,041h	;bfac   A(1)=A(1)+A
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;bfb8   3990
	defb 08bh,020h,041h,028h,012h,029h,0eeh,050h,048h,020h,0dah	;bfbc   IF A(1)>PH THEN
	defb 020h,041h,028h,012h,029h,0efh,050h,048h,03ah	;bfc7    A(1)=PH:
	defb 089h,020h,00eh,082h,00fh,020h	;bfd0   GOTO 3970 
	defb 03ah,0a1h,020h,00eh,082h,00fh	;bfd6   ELSE 3970
	defb 000h
l3990_fin:

; Gerom: de 6 a 13 de danio
l4000:	defw l4000_fin,4000		;bfdd   4000
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,019h,0f1h,017h,029h,03ah	;bfe1   D=INT(RND(1)*8+6):
	defb 089h,020h,00eh,092h,00eh	;bff1   GOTO 3730
	defb 000h
l4000_fin:

; Paramuria: el heroe se duerme
l4010:	defw l4010_fin,4010		;bff7   4010
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;bffb   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,0e8h,0f1h,08fh,0e3h,020h,09ch,0efh,08fh,0e0h,021h,022h,03ah	;c004   PRINT#1,NA$+"は ねむって しまった!":
	defb 057h,053h,0efh,012h,03ah	;c01b   WS=1:
	defb 089h,020h,00eh,060h,00eh	;c020   GOTO 3680
	defb 000h
l4010_fin:
;     se ha quedado dormido!

; Sarusuto: el heroe no puede usar hechizos en esta pelea
l4020:	defw l4020_fin,4020		;c026   4020
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;c02a   PSET(22,175):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,0ech,093h,09ch,0deh,09ah,0f2h	;c033   PRINT#1,NA$+"の し゛ゅもんを ふうし゛こめた!":
	defb 0e0h,021h,022h,03ah	;c04b
	defb 045h,053h,0efh,012h,03ah	;c04f   ES=1:
	defb 089h,020h,00eh,060h,00eh	;c054   GOTO 3680
	defb 000h
l4020_fin:
;     se ha quedado sin hechizos!

; Geroriam: de 31 a 55 de danio
l4030:	defw l4030_fin,4030		;c05a   4030
	defb 044h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,019h,0f1h,00fh,01fh,029h,03ah	;c05e   D=INT(RND(1)*25+31):
	defb 089h,020h,00eh,092h,00eh	;c070   GOTO 3730
	defb 000h
l4030_fin:

; Takiomiria: su ataque por 1,5
l4040:	defw l4040_fin,4040		;c076   4040
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;c07a   PSET(22,175):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0f8h,08eh,098h,096h,0deh,020h,091h,096h,0deh	;c083   PRINT#1,M$+"の こうけ゛きりょくか゛ あか゛った!":
	defb 08fh,0e0h,021h,022h,03ah	;c09b
	defb 054h,053h,0efh,041h,028h,013h,029h,0f3h,01dh,041h,015h,000h,000h,03ah	;c0a0   TS=A(2)*1.5:
	defb 089h,020h,00eh,060h,00eh	;c0ae   GOTO 3680
	defb 000h
l4040_fin:
;     tiene mas fuerza de ataque!

; Pinta los hechizos que se saben
l4050:	defw l4050_fin,4050		;c0b4   4050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0bch,0deh,0adh,0d3h,0ddh,020h,0a6h,020h,0b6h	;c0b8   '●●●●●●●●●   シ゛ュモン ヲ カク
	defb 0b8h	;c0d0
	defb 000h
l4050_fin:
l4060:	defw l4060_fin,4060		;c0d2   4060
	defb 08ch,020h,00eh,0cch,010h,03ah	;c0d6   RESTORE 4300:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,018h,03ah	;c0dc   FOR I=0 TO 7:
	defb 087h,020h,041h	;c0e6   READ A
	defb 000h
l4060_fin:
l4070:	defw l4070_fin,4070		;c0ea   4070
	defb 08bh,020h,048h,050h,028h,011h,029h,0eeh,041h,020h,0dah	;c0ee   IF HP(0)>A THEN
	defb 020h,057h,0efh,049h,0f1h,012h,03ah	;c0f9    W=I+1:
	defb 083h,020h	;c100   NEXT 
	defb 03ah,0a1h,020h,083h	;c102   ELSE NEXT
	defb 000h
l4070_fin:
l4080:	defw l4080_fin,4080		;c107   4080
	defb 0d6h,028h,00fh,046h,02ch,00fh,03ch,029h,0f2h,028h,00fh,08fh,02ch,057h,0f3h,01ah,0f1h,00fh,046h,029h,02ch,014h,020h,0d9h	;c10b   COPY(70,60)-(143,W*9+70),3 TO (80,7),0
	defb 020h,028h,00fh,050h,02ch,018h,029h,02ch,011h	;c123
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;c12d   4090
	defb 0d6h,028h,00fh,046h,02ch,00fh,08fh,029h,0f2h,028h,00fh,08fh,02ch,00fh,094h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;c131   COPY(70,143)-(143,148),3 TO (80,W*9+18),0
	defb 02ch,057h,0f3h,01ah,0f1h,00fh,012h,029h,02ch,011h	;c149
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;c154   4100
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;c158   IF INKEY$<>"" THEN
	defb 020h,00eh,004h,010h	;c161    4100
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;c166   4110
	defb 08eh	;c16a   RETURN
	defb 000h
l4110_fin:

; Pinta la bolsa
l4120:	defw l4120_fin,4120		;c16c   4120
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0c4h,0deh,0b3h,0b8h,0deh,020h,0a6h,020h,0b6h	;c170   '●●●●●●●●●   ト゛ウク゛ ヲ カク
	defb 0b8h	;c188
	defb 000h
l4120_fin:
l4130:	defw l4130_fin,4130		;c18a   4130
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;c18e   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,011h,020h,0dah	;c198   IF IV(I)=0 THEN
	defb 020h,00eh,02ch,010h,020h	;c1a3    4140 
	defb 03ah,0a1h,020h,057h,0efh,049h,0f1h,012h,03ah	;c1a8   ELSE W=I+1:
	defb 083h	;c1b1   NEXT
	defb 000h
l4130_fin:
l4140:	defw l4140_fin,4140		;c1b3   4140
	defb 0d6h,028h,00fh,096h,02ch,00fh,03ch,029h,0f2h,028h,00fh,0dfh,02ch,057h,0f3h,01ah,0f1h,00fh,04ch,029h,02ch,014h,020h,0d9h	;c1b7   COPY(150,60)-(223,W*9+76),3 TO (80,7),0
	defb 020h,028h,00fh,050h,02ch,018h,029h,02ch,011h	;c1cf
	defb 000h
l4140_fin:
l4150:	defw l4150_fin,4150		;c1d9   4150
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;c1dd   IF INKEY$<>"" THEN
	defb 020h,00eh,036h,010h	;c1e6    4150
	defb 000h
l4150_fin:
l4160:	defw l4160_fin,4160		;c1eb   4160
	defb 08eh	;c1ef   RETURN
	defb 000h
l4160_fin:

; El triangulo de "sigue": espera y sube el texto; aqui nadie lo llama
l4170:	defw l4170_fin,4170		;c1f1   4170   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0cch,0deh,0ddh,0bch,0aeh,0b3h,020h,0c9h,020h	;c1f5   '●●●●●●●●●   フ゛ンショウ ノ スクロール
	defb 0bdh,0b8h,0dbh,0b0h,0d9h	;c20d
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;c213   4180   (no se llega nunca)
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;c217   IF INKEY$<>"" THEN
	defb 020h,00eh,054h,010h,020h	;c220    4180 
	defb 03ah,0a1h,020h,0b3h,0c7h,020h,012h,02ch,028h,00fh,079h,02ch,00fh,0c1h,029h,02ch,00fh,00ah	;c225   ELSE PUTSPRITE 1,(121,193),10
	defb 000h
l4180_fin:
l4190:	defw l4190_fin,4190		;c238   4190   (no se llega nunca)
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h	;c23c   IF STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;c254
	defb 020h,00eh,068h,010h,020h	;c260    4200 
	defb 03ah,0a1h,020h,00eh,05eh,010h	;c265   ELSE 4190
	defb 000h
l4190_fin:
l4200:	defw l4200_fin,4200		;c26c   4200   (no se llega nunca)
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;c270   PUTSPRITE 1,(0,215)
	defb 000h
l4200_fin:
l4210:	defw l4210_fin,4210		;c27c   4210   (no se llega nunca)
	defb 0d6h,028h,00fh,016h,02ch,00fh,0afh,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,016h	;c280   COPY(22,175)-(249,199),0 TO (22,165),2:
	defb 02ch,00fh,0a5h,029h,02ch,013h,03ah	;c298
	defb 0d6h,028h,00fh,016h,02ch,00fh,0a5h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,016h	;c29f   COPY(22,165)-(249,199),2 TO (22,165),0:
	defb 02ch,00fh,0a5h,029h,02ch,011h,03ah	;c2b7
	defb 08eh	;c2be   RETURN
	defb 000h
l4210_fin:

; Un respiro entre movimientos del cursor
l4220:	defw l4220_fin,4220		;c2c0   4220   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,04fh,055h,04eh,044h	;c2c4   '●●●●●●●●●   SOUND
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;c2d9   4230
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;c2dd   FOR I=1 TO 15:
	defb 083h,03ah	;c2e8   NEXT:
	defb 08eh	;c2ea   RETURN
	defb 000h
l4230_fin:

; El destello de los hechizos: el fondo entre blanco y rojo
l4240:	defw l4240_fin,4240		;c2ec   4240
	defb 05fh,053h,04fh,055h,054h,028h,00fh,011h,029h	;c2f0   _SOUT(17)
	defb 000h
l4240_fin:
l4250:	defw l4250_fin,4250		;c2fa   4250
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,014h	;c2fe   FOR I=1 TO 20
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;c309   4260
	defb 0bdh,0efh,028h,011h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;c30d   COLOR=(0,7,7,7):
	defb 0bdh,0efh,028h,011h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;c319   COLOR=(0,7,0,0):
	defb 083h,020h,049h,03ah	;c325   NEXT I:
	defb 0bdh,0efh,028h,011h,02ch,011h,02ch,011h,02ch,011h,029h	;c329   COLOR=(0,0,0,0)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;c335   4270
	defb 08eh	;c339   RETURN
	defb 000h
l4270_fin:

; Los ocho hechizos
l4280:	defw l4280_fin,4280		;c33b   4280   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,044h,041h,054h,041h,020h,050h,04fh,04fh,04ch	;c33f   '●●●●●●●●●   DATA POOL
	defb 000h
l4280_fin:
l4290:	defw l4290_fin,4290		;c358   4290
	defb 084h,020h,0ceh,0deh,0bbh,0deh,0d1h,02ch,0b9h,0deh,0dbh,0d1h,02ch,0cah,0dfh,0d7h,0d1h,0d8h,0b1h,02ch,0bbh,0d9h,0bdh,0c4h	;c35c   DATA ホ゛サ゛ム,ケ゛ロム,ハ゜ラムリア,サルスト,レリンク゛,ホ゛サ゛リアム,ケ゛ロリアム,タキオミリア
	defb 02ch,0dah,0d8h,0ddh,0b8h,0deh,02ch,0ceh,0deh,0bbh,0deh,0d8h,0b1h,0d1h,02ch,0b9h,0deh,0dbh,0d8h,0b1h,0d1h,02ch,0c0h,0b7h	;c374
	defb 0b5h,0d0h,0d8h,0b1h	;c38c
	defb 000h
l4290_fin:
;     Bozam
;     Gerom
;     Paramuria
;     Sarusuto
;     Rering
;     Bozariam
;     Geroriam
;     Takiomiria

; El nivel que hay que pasar para saber cada uno
l4300:	defw l4300_fin,4300		;c391   4300
	defb 084h,020h,031h,02ch,033h,02ch,035h,02ch,038h,02ch,031h,033h,02ch,031h,036h,02ch,032h,030h,02ch,032h,034h	;c395   DATA 1,3,5,8,13,16,20,24
	defb 000h
l4300_fin:

; Los MP que cuesta cada uno
l4310:	defw l4310_fin,4310		;c3ab   4310
	defb 084h,020h,033h,02ch,032h,02ch,034h,02ch,038h,02ch,031h,032h,02ch,031h,036h,02ch,031h,036h,02ch,031h,038h	;c3af   DATA 3,2,4,8,12,16,16,18
	defb 000h
l4310_fin:

; Los siete objetos
l4320:	defw l4320_fin,4320		;c3c5   4320
	defb 084h,020h,0f4h,098h,09fh,093h,02ch,0efh,097h,0f3h,0e9h,02ch,09ah,093h,09dh,092h,02ch,0dch,0b2h,0ddh,02ch,0efh,0eeh,093h	;c3c9   DATA やくそう,まきもの,こうすい,ワイン,まほうのたま,もんしょう,かみのかか゛み
	defb 0e9h,0e0h,0efh,02ch,0f3h,0fdh,09ch,08eh,093h,02ch,096h,0f0h,0e9h,096h,096h,0deh,0f0h	;c3e1
	defb 000h
l4320_fin:
;     Hierba
;     Pergamino
;     Perfume
;     Vino
;     Orbe magico
;     Emblema
;     Espejo divino

; Los siete hechizos de la sombra (no sabe Rering)
l4330:	defw l4330_fin,4330		;c3f3   4330
	defb 084h,020h,0ceh,0deh,0bbh,0deh,0d1h,02ch,0b9h,0deh,0dbh,0d1h,02ch,0cah,0dfh,0d7h,0d1h,0d8h,0b1h,02ch,0bbh,0d9h,0bdh,0c4h	;c3f7   DATA ホ゛サ゛ム,ケ゛ロム,ハ゜ラムリア,サルスト,ホ゛サ゛リアム,ケ゛ロリアム,タキオミリア
	defb 02ch,0ceh,0deh,0bbh,0deh,0d8h,0b1h,0d1h,02ch,0b9h,0deh,0dbh,0d8h,0b1h,0d1h,02ch,0c0h,0b7h,0b5h,0d0h,0d8h,0b1h	;c40f
	defb 000h
l4330_fin:
;     Bozam
;     Gerom
;     Paramuria
;     Sarusuto
;     Bozariam
;     Geroriam
;     Takiomiria

; Los rotulos de las cuatro sombras
l4340:	defw l4340_fin,4340		;c426   4340
	defb 084h,020h,0dah,0cdh,0deh,0d9h,039h,02ch,0dah,0cdh,0deh,0d9h,031h,037h,02ch,0dah,0cdh,0deh,0d9h,032h,031h,02ch,0dah,0cdh	;c42a   DATA レヘ゛ル9,レヘ゛ル17,レヘ゛ル21,レヘ゛ル25
	defb 0deh,0d9h,032h,035h	;c442
	defb 000h
l4340_fin:
;     nivel 9
;     nivel 17
;     nivel 21
;     nivel 25

; Los numeros de las cuatro sombras
l4350:	defw l4350_fin,4350		;c447   4350
	defb 084h,020h,031h,033h,030h,02ch,037h,030h,02ch,035h,035h,02ch,032h,036h,02ch,034h,02ch,036h,02ch,020h,031h,035h,036h,02ch	;c44b   DATA 130,70,55,26,4,6, 156,71,56,29,5,7, 189,73,58,30,6,8, 222,75,59,32,7,9
	defb 037h,031h,02ch,035h,036h,02ch,032h,039h,02ch,035h,02ch,037h,02ch,020h,031h,038h,039h,02ch,037h,033h,02ch,035h,038h,02ch	;c463
	defb 033h,030h,02ch,036h,02ch,038h,02ch,020h,032h,032h,032h,02ch,037h,035h,02ch,035h,039h,02ch,033h,032h,02ch,037h,02ch,039h	;c47b
	defb 000h
l4350_fin:

; No hay mas lineas
	defw 00000h		;c494

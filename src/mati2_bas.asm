; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - MATI2.BAS: el pueblo 2, 217 lineas
; Es el fichero MATI2.BAS. El mismo programa, solo en texto: src/mati2.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A     cuentas; el numero al azar; el dato que se lee
;   A$    el mensaje que se va a escribir, o el programa al que se va
;   B     cuentas; lo que se resta a los MP
;   GX    el ultimo pueblo donde se guardo: alli se aparece al morir
;   HP()  el heroe: 0 nivel, 1 HP, 2 MP, 3 fuerza, 4 rapidez, 5 ataque, 6 defensa, 7 y 8 maximos, 9 dinero, 10 experiencia, 11 espada, 12 armadura, 13 escudo
;   I     cuentas
;   IV()  la bolsa, diez huecos: 1 hierba, 2 pergamino, 3 perfume, 4 vino, 5 orbe, 6 emblema, 7 espejo
;   J     cuentas; el hueco de la bolsa
;   K     cuentas; en el pueblo 2, 1 si se lleva el emblema
;   MA$   el nombre que hay en cada fichero
;   MA()  1 si el fichero es de este jugador
;   MO    las joyas ganadas
;   N$()  los nombres de lo que vende la tienda
;   N()   los precios
;   NA$   el nombre del jugador
;   Q     la opcion elegida; en una pelea, que monstruo del renglon
;   Q$    el numero del fichero
;   S     el cursor o el mando; al azar, si se falla
;   V     dibujo pequenio (1) o grande (0); en los pueblos no lo lee nadie
;   X     donde se escribe o se pinta: columna
;   XY    la casilla del heroe: su direccion en el mapa, desde D000
;   Y     donde se escribe o se pinta: fila
;   Z     no la lee nadie

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; El pueblo. Abre la pantalla grafica y prepara los numeros del jugador
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,0cfh,0c1h,020h,032h	;8005   '●●●●     マチ 2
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
	defb 058h,059h,0efh,00ch,064h,0d4h	;8137   XY=&HD464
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

; Empieza la musica 2
l130:	defw l130_fin,130		;8186   130
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0cfh,0c1h,020h,0c9h,020h,0beh,0afh,0c3h	;818a   '●●●●●●●●●●   マチ ノ セッテイ
	defb 0b2h	;81a2
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;81a4   140
	defb 059h,0efh,00fh,01ah,03ah	;81a8   Y=26:
	defb 056h,0efh,00fh,089h,03ah	;81ad   V=137:
	defb 0afh,028h,00fh,01ah,02ch,00fh,01ah,029h,0f2h,028h,00fh,089h,02ch,00fh,089h,029h,02ch,011h,02ch,042h,046h,03ah	;81b2   LINE(26,26)-(137,137),0,BF:
	defb 058h,0efh,00fh,0a8h,03ah	;81c8   X=168:
	defb 05ah,0efh,00fh,089h	;81cd   Z=137
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;81d2   150
	defb 05fh,053h,04fh,055h,054h,028h,013h,029h	;81d6   _SOUT(2)
	defb 000h
l150_fin:

; El dibujo de la calle
l160:	defw l160_fin,160		;81df   160
	defb 0d6h,028h,00fh,038h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,043h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h,02ch	;81e3   COPY(56,0)-(111,67),1 TO (53,47),0
	defb 00fh,02fh,029h,02ch,011h	;81fb
	defb 000h
l160_fin:
l170:	defw l170_fin,170		;8201   170
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8205   IF INKEY$<>"" THEN
	defb 020h,00eh,0aah,000h,020h	;820e    170 
	defb 03ah,0a1h,020h,0bdh,020h,00fh,00fh	;8213   ELSE COLOR 15
	defb 000h
l170_fin:

; El menu: posada, hablar, comprar, salir y guardar
l180:	defw l180_fin,180		;821b   180
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;821f   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,0f4h,0e4h,0deh,0f4h,0e6h,0eah,092h,0f9h,020h,020h,020h,020h,020h,020h,0efh,0e1h,096h,0f7h,0e3h	;8228   PRINT#1,"やと゛やにはいる      まちからて゛る"
	defb 0deh,0f9h,022h	;8240
	defb 000h
l180_fin:
;     Ir a la posada / Salir del pueblo
l190:	defw l190_fin,190		;8244   190
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;8248   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0eah,0e5h,09ch,086h,09dh,0f9h,020h,020h,020h,020h,020h,020h,020h,020h,097h,0fbh,098h,09dh,0f9h	;8251   PRINT#1,"はなしをする        きろくする  "
	defb 020h,020h,022h	;8269
	defb 000h
l190_fin:
;     Hablar / Guardar
l200:	defw l200_fin,200		;826d   200
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;8271   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,096h,092h,0f3h,0e9h,086h,09dh,0f9h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;827a   PRINT#1,"かいものをする              ":
	defb 020h,020h,022h,03ah	;8292
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,00fh,02ch,00fh,0a4h,029h,02ch,00fh,00ah,03ah	;8296   PUTSPRITE 0,(15,164),10:
	defb 058h,0efh,00fh,00fh,03ah	;82a6   X=15:
	defb 059h,0efh,00fh,0a4h,03ah	;82ab   Y=164:
	defb 051h,0efh,012h	;82b0   Q=1
	defb 000h
l200_fin:
;     Comprar

; Mueve el cursor; Q es la opcion
l210:	defw l210_fin,210		;82b4   210
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;82b8   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;82c8   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;82cf    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,018h,001h,020h	;82e1    280 
	defb 03ah,0a1h,020h,00eh,0d2h,000h	;82e6   ELSE 210
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;82ed   220
	defb 095h,020h,053h,020h,089h,020h,00eh,0e6h,000h,02ch,00eh,0d2h,000h,02ch,00eh,0f0h,000h,02ch,00eh,0d2h,000h,02ch,00eh,0fah	;82f1   ON S GOTO 230,210,240,210,250,210,260,210
	defb 000h,02ch,00eh,0d2h,000h,02ch,00eh,004h,001h,02ch,00eh,0d2h,000h	;8309
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;8317   230
	defb 08bh,020h,059h,0efh,00fh,0a4h,020h,0dah	;831b   IF Y=164 THEN
	defb 020h,00eh,0d2h,000h,020h	;8323    210 
	defb 03ah,0a1h,020h,059h,0efh,059h,0f2h,00fh,00ah,03ah	;8328   ELSE Y=Y-10:
	defb 051h,0efh,051h,0f2h,012h,03ah	;8332   Q=Q-1:
	defb 089h,020h,00eh,00eh,001h	;8338   GOTO 270
	defb 000h
l230_fin:
l240:	defw l240_fin,240		;833e   240
	defb 08bh,020h,058h,0efh,00fh,07fh,020h,0f7h,020h,059h,0efh,00fh,0b8h,020h,0dah	;8342   IF X=127 OR Y=184 THEN
	defb 020h,00eh,0d2h,000h,020h	;8351    210 
	defb 03ah,0a1h,020h,058h,0efh,00fh,07fh,03ah	;8356   ELSE X=127:
	defb 051h,0efh,051h,0f1h,014h,03ah	;835e   Q=Q+3:
	defb 089h,020h,00eh,00eh,001h	;8364   GOTO 270
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;836a   250
	defb 08bh,020h,059h,0efh,00fh,0b8h,020h,0f7h,020h,059h,0efh,00fh,0aeh,020h,0f6h,020h,058h,0efh,00fh,07fh,020h,0dah	;836e   IF Y=184 OR Y=174 AND X=127 THEN
	defb 020h,00eh,0d2h,000h,020h	;8384    210 
	defb 03ah,0a1h,020h,059h,0efh,059h,0f1h,00fh,00ah,03ah	;8389   ELSE Y=Y+10:
	defb 051h,0efh,051h,0f1h,012h,03ah	;8393   Q=Q+1:
	defb 089h,020h,00eh,00eh,001h	;8399   GOTO 270
	defb 000h
l250_fin:
l260:	defw l260_fin,260		;839f   260
	defb 08bh,020h,058h,0efh,00fh,00fh,020h,0dah	;83a3   IF X=15 THEN
	defb 020h,00eh,0d2h,000h,020h	;83ab    210 
	defb 03ah,0a1h,020h,058h,0efh,00fh,00fh,03ah	;83b0   ELSE X=15:
	defb 051h,0efh,051h,0f2h,014h,03ah	;83b8   Q=Q-3:
	defb 089h,020h,00eh,00eh,001h	;83be   GOTO 270
	defb 000h
l260_fin:
l270:	defw l270_fin,270		;83c4   270
	defb 0b3h,0c7h,020h,011h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00ah,03ah	;83c8   PUTSPRITE 0,(X,Y),10:
	defb 08dh,020h,00eh,0f8h,007h,03ah	;83d6   GOSUB 2040:
	defb 089h,020h,00eh,0d2h,000h	;83dc   GOTO 210
	defb 000h
l270_fin:

; A lo que se haya elegido
l280:	defw l280_fin,280		;83e2   280
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;83e6   PUTSPRITE 0,(0,215):
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;83f2   LINE(11,161)-(249,199),0,BF:
	defb 095h,020h,051h,020h,089h,020h,00eh,022h,001h,02ch,00eh,0c2h,001h,02ch,00eh,070h,003h,02ch,00eh,090h,006h,02ch,00eh,01eh	;8408   ON Q GOTO 290,450,880,1680,1310
	defb 005h	;8420
	defb 000h
l280_fin:

; La posada: dice el precio y pregunta
l290:	defw l290_fin,290		;8422   290
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0d4h,0c4h,0deh,0d4h	;8426   '●●●●●●●●●●   ヤト゛ヤ
	defb 000h
l290_fin:
l300:	defw l300_fin,300		;843b   300
	defb 0d6h,028h,00fh,0a8h,02ch,011h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,043h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h,02ch	;843f   COPY(168,0)-(223,67),1 TO (53,47),0
	defb 00fh,02fh,029h,02ch,011h	;8457
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;845d   310
	defb 059h,0efh,00fh,0a5h,03ah	;8461   Y=165:
	defb 041h,024h,0efh,022h,092h,0f7h,08fh,09ch,08ch,092h,0efh,09eh,0a1h,040h,0ebh,0e4h,0eah,0deh,0fdh,020h,032h,030h,047h,04ch	;8466   A$="いらっしゃいませ。@ひとは゛ん 20GLて゛すか゛ おとまりになりますか?^":
	defb 0e3h,0deh,09dh,096h,0deh,020h,095h,0e4h,0efh,0f8h,0e6h,0e5h,0f8h,0efh,09dh,096h,03fh,05eh,022h,03ah	;847e
	defb 08dh,020h,00eh,044h,007h	;8492   GOSUB 1860
	defb 000h
l310_fin:
;     Bienvenido. / Una noche son 20 GL. Se queda?
l320:	defw l320_fin,320		;8498   320
	defb 08dh,020h,00eh,06ch,007h,03ah	;849c   GOSUB 1900:
	defb 08bh,020h,051h,0efh,012h,020h,0dah	;84a2   IF Q=1 THEN
	defb 020h,00eh,054h,001h	;84a9    340
	defb 000h
l320_fin:

; No llega el dinero
l330:	defw l330_fin,330		;84ae   330
	defb 059h,0efh,00fh,0b9h,03ah	;84b2   Y=185:
	defb 041h,024h,0efh,022h,0efh,0e0h,020h,095h,0e0h,0e1h,0f6h,0f8h,098h,0e0h,0deh,09bh,092h,0a1h,05eh,022h,03ah	;84b7   A$="また おたちよりくた゛さい。^":
	defb 08dh,020h,00eh,044h,007h,03ah	;84cc   GOSUB 1860:
	defb 089h,020h,00eh,0aeh,001h	;84d2   GOTO 430
	defb 000h
l330_fin:
;     Vuelva cuando quiera.
l340:	defw l340_fin,340		;84d8   340
	defb 08bh,020h,048h,050h,028h,01ah,029h,0f0h,00fh,014h,020h,0dah	;84dc   IF HP(9)<20 THEN
	defb 020h,041h,024h,0efh,022h,0f3h,093h,09ch,0fch,099h,091h,0f8h,0efh,09eh,0fdh,096h,0deh,020h,095h,096h,0e8h,096h,0deh,0e0h	;84e8    A$="もうしわけありませんか゛ おかねか゛たりないようて゛す。@^":
	defb 0f8h,0e5h,092h,0f6h,093h,0e3h,0deh,09dh,0a1h,040h,05eh,022h,03ah	;8500
	defb 059h,0efh,00fh,0b9h,03ah	;850d   Y=185:
	defb 08dh,020h,00eh,044h,007h,03ah	;8512   GOSUB 1860:
	defb 089h,020h,00eh,04ah,001h	;8518   GOTO 330
	defb 000h
l340_fin:
;     Lo siento mucho, pero no le llega el dinero.

; Cobra y llena HP y MP
l350:	defw l350_fin,350		;851e   350
	defb 059h,0efh,00fh,0b9h,03ah	;8522   Y=185:
	defb 041h,024h,0efh,022h,0e3h,0deh,0eah,020h,09ah,0deh,0f5h,08fh,098h,0f8h,095h,0f4h,09dh,0f0h,098h,0e0h,0deh,09bh,092h,0a1h	;8527   A$="て゛は こ゛ゆっくりおやすみくた゛さい。^":
	defb 05eh,022h,03ah	;853f
	defb 08dh,020h,00eh,044h,007h,03ah	;8542   GOSUB 1860:
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f2h,00fh,014h,03ah	;8548   HP(9)=HP(9)-20:
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h,03ah	;8557   HP(1)=HP(7):
	defb 048h,050h,028h,013h,029h,0efh,048h,050h,028h,019h,029h	;8563   HP(2)=HP(8)
	defb 000h
l350_fin:
;     Que descanse.

; Noche: apaga la pantalla, repinta los numeros y la enciende
l360:	defw l360_fin,360		;856f   360
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f6h,020h,00ch,0bfh,000h,03ah	;8573   VDP(1)=VDP(1) AND &HBF:
	defb 08dh,020h,00eh,002h,008h	;8583   GOSUB 2050
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;8589   370
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00ah	;858d   FOR I=0 TO 10
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;8598   380
	defb 0c2h,028h,00fh,0d2h,02ch,049h,0f3h,01ah,0f1h,00fh,014h,029h,03ah	;859c   PSET(210,I*9+20):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,049h,029h	;85a9   PRINT#1,USING"&   &";MID$(STR$(HP(I)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;85c1
	defb 083h	;85c8   NEXT
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;85ca   390
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;85ce   LINE(11,161)-(249,199),0,BF
	defb 000h
l390_fin:
l400:	defw l400_fin,400		;85e4   400
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f7h,020h,00ch,040h,000h,03ah	;85e8   VDP(1)=VDP(1) OR &H40:
	defb 05fh,053h,04fh,055h,054h,028h,013h,029h	;85f8   _SOUT(2)
	defb 000h
l400_fin:

; "Buenos dias", y cuanto falta para el nivel siguiente
l410:	defw l410_fin,410		;8601   410
	defb 059h,0efh,00fh,0a5h,03ah	;8605   Y=165:
	defb 041h,024h,0efh,022h,095h,0eah,0f6h,093h,020h,09ah,0deh,09bh,0deh,092h,0efh,09dh,0a1h,040h,0e3h,0deh,0eah,020h,095h,097h	;860a   A$="おはよう こ゛さ゛います。@て゛は おきをつけて いってらっしゃいませ。^"
	defb 086h,0e2h,099h,0e3h,020h,092h,08fh,0e3h,0f7h,08fh,09ch,08ch,092h,0efh,09eh,0a1h,05eh,022h	;8622
	defb 000h
l410_fin:
;     Buenos dias. / Tenga cuidado en el camino.
l420:	defw l420_fin,420		;8635   420
	defb 08dh,020h,00eh,044h,007h,03ah	;8639   GOSUB 1860:
	defb 059h,0efh,00fh,0b9h,03ah	;863f   Y=185:
	defb 089h,020h,00eh,04ah,006h	;8644   GOTO 1610
	defb 000h
l420_fin:

; Espera una tecla y vuelve al menu
l430:	defw l430_fin,430		;864a   430
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;864e   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh	;8666
	defb 00dh,029h,020h,0dah	;867e
	defb 020h,0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;8682    LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0a0h,000h,020h	;8699   GOTO 160 
	defb 03ah,0a1h,020h,00eh,0aeh,001h	;869f   ELSE 430
	defb 000h
l430_fin:

; Espera una tecla y vuelve a la lista de vecinos
l440:	defw l440_fin,440		;86a6   440
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;86aa   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh	;86c2
	defb 00dh,029h,020h,0dah	;86da
	defb 020h,0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;86de    LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0c2h,001h,020h	;86f5   GOTO 450 
	defb 03ah,0a1h,020h,00eh,0b8h,001h	;86fb   ELSE 440
	defb 000h
l440_fin:

; Los vecinos con los que se puede hablar
l450:	defw l450_fin,450		;8702   450
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0cah,0c5h,0bch	;8706   '●●●●●●●●●●   ハナシ
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;871a   460
	defb 0d6h,028h,00fh,038h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,043h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h,02ch	;871e   COPY(56,0)-(111,67),1 TO (53,47),0
	defb 00fh,02fh,029h,02ch,011h	;8736
	defb 000h
l460_fin:
l470:	defw l470_fin,470		;873c   470
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8740   IF INKEY$<>"" THEN
	defb 020h,00eh,0d6h,001h	;8749    470
	defb 000h
l470_fin:

; Los vecinos: Rasum, el anciano, el informador, Mapoi y Castro
l480:	defw l480_fin,480		;874e   480
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;8752   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,0d7h,0bdh,0b1h,0d1h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0cfh,0ceh,0dfh,0b2h,022h	;875b   PRINT#1,"ラスアム          マホ゜イ"
	defb 000h
l480_fin:
;     Rasum / Mapoi
l490:	defw l490_fin,490		;8774   490
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;8778   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0e1h,08eh,093h,0fbh,093h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0b6h,0bdh,0c4h,0dbh,022h	;8781   PRINT#1,"ちょうろう         カストロ"
	defb 000h
l490_fin:
;     El anciano / Castro
l500:	defw l500_fin,500		;879a   500
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;879e   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,09ch,0deh,08eh,093h,0eeh,093h,0f4h,020h,020h,020h,020h,020h,020h,020h,0bah,0cfh,0ddh,0c4h,0deh	;87a7   PRINT#1,"し゛ょうほうや       コマント゛にもと゛る"
	defb 0e6h,0f3h,0e4h,0deh,0f9h,022h	;87bf
	defb 000h
l500_fin:
;     El informador / Volver a las ordenes

; Elige vecino
l510:	defw l510_fin,510		;87c6   510
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,00fh,02ch,00fh,0a4h,029h,02ch,00fh,00ah,03ah	;87ca   PUTSPRITE 0,(15,164),10:
	defb 058h,0efh,00fh,00fh,03ah	;87da   X=15:
	defb 059h,0efh,00fh,0a4h,03ah	;87df   Y=164:
	defb 051h,0efh,012h	;87e4   Q=1
	defb 000h
l510_fin:
l520:	defw l520_fin,520		;87e8   520
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;87ec   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;87fc   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8803    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,04eh,002h,020h	;8815    590 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;881a   ELSE IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,062h,002h,020h	;8831    610 
	defb 03ah,0a1h,020h,00eh,008h,002h	;8836   ELSE 520
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;883d   530
	defb 095h,020h,053h,020h,089h,020h,00eh,01ch,002h,02ch,00eh,008h,002h,02ch,00eh,026h,002h,02ch,00eh,008h,002h,02ch,00eh,030h	;8841   ON S GOTO 540,520,550,520,560,520,570,520
	defb 002h,02ch,00eh,008h,002h,02ch,00eh,03ah,002h,02ch,00eh,008h,002h	;8859
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;8867   540
	defb 08bh,020h,059h,0efh,00fh,0a4h,020h,0dah	;886b   IF Y=164 THEN
	defb 020h,00eh,008h,002h,020h	;8873    520 
	defb 03ah,0a1h,020h,059h,0efh,059h,0f2h,00fh,00ah,03ah	;8878   ELSE Y=Y-10:
	defb 051h,0efh,051h,0f2h,012h,03ah	;8882   Q=Q-1:
	defb 089h,020h,00eh,044h,002h	;8888   GOTO 580
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;888e   550
	defb 08bh,020h,058h,0efh,00fh,07fh,020h,0dah	;8892   IF X=127 THEN
	defb 020h,00eh,008h,002h,020h	;889a    520 
	defb 03ah,0a1h,020h,058h,0efh,00fh,07fh,03ah	;889f   ELSE X=127:
	defb 051h,0efh,051h,0f1h,014h,03ah	;88a7   Q=Q+3:
	defb 089h,020h,00eh,044h,002h	;88ad   GOTO 580
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;88b3   560
	defb 08bh,020h,059h,0efh,00fh,0b8h,020h,0dah	;88b7   IF Y=184 THEN
	defb 020h,00eh,008h,002h,020h	;88bf    520 
	defb 03ah,0a1h,020h,059h,0efh,059h,0f1h,00fh,00ah,03ah	;88c4   ELSE Y=Y+10:
	defb 051h,0efh,051h,0f1h,012h,03ah	;88ce   Q=Q+1:
	defb 089h,020h,00eh,044h,002h	;88d4   GOTO 580
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;88da   570
	defb 08bh,020h,058h,0efh,00fh,00fh,020h,0dah	;88de   IF X=15 THEN
	defb 020h,00eh,008h,002h,020h	;88e6    520 
	defb 03ah,0a1h,020h,058h,0efh,00fh,00fh,03ah	;88eb   ELSE X=15:
	defb 051h,0efh,051h,0f2h,014h,03ah	;88f3   Q=Q-3:
	defb 089h,020h,00eh,044h,002h	;88f9   GOTO 580
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;88ff   580
	defb 0b3h,0c7h,020h,011h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00ah,03ah	;8903   PUTSPRITE 0,(X,Y),10:
	defb 08dh,020h,00eh,0f8h,007h,03ah	;8911   GOSUB 2040:
	defb 089h,020h,00eh,008h,002h	;8917   GOTO 520
	defb 000h
l580_fin:

; A lo que dice cada uno
l590:	defw l590_fin,590		;891d   590
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8921   PUTSPRITE 0,(0,215):
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;892d   LINE(11,161)-(249,199),0,BF
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;8943   600
	defb 095h,020h,051h,020h,089h,020h,00eh,06ch,002h,02ch,00eh,080h,002h,02ch,00eh,0eeh,002h,02ch,00eh,048h,003h,02ch,00eh,05ch	;8947   ON Q GOTO 620,640,750,840,860,610
	defb 003h,02ch,00eh,062h,002h	;895f
	defb 000h
l600_fin:

; Vuelve al menu
l610:	defw l610_fin,610		;8965   610
	defb 08dh,020h,00eh,0f8h,007h,03ah	;8969   GOSUB 2040:
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;896f   PUTSPRITE 0,(0,215):
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;897b   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0aah,000h	;8991   GOTO 170
	defb 000h
l610_fin:

; Lo que dice cada vecino, con su dibujo
l620:	defw l620_fin,620		;8997   620
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,044h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h	;899b   COPY(168,68)-(223,135),1 TO (53,47),0
	defb 02ch,00fh,02fh,029h,02ch,011h	;89b3
	defb 000h
l620_fin:

; Rasum: "dicen que para entrar en el castillo hace falta el emblema real"
l630:	defw l630_fin,630		;89ba   630
	defb 059h,0efh,00fh,0a5h,03ah	;89be   Y=165:
	defb 041h,024h,0efh,022h,02ah,0d7h,0bdh,0b1h,0d1h,040h,09ch,0fbh,0e6h,020h,0eah,092h,0f9h,0e6h,0eah,020h,095h,093h,099h,0e9h	;89c3   A$="*ラスアム@しろに はいるには おうけの もんしょうか゛@いるって うわさた゛せ゛。^":
	defb 020h,0f3h,0fdh,09ch,08eh,093h,096h,0deh,040h,092h,0f9h,08fh,0e3h,020h,093h,0fch,09bh,0e0h,0deh,09eh,0deh,0a1h,05eh,022h	;89db
	defb 03ah	;89f3
	defb 08dh,020h,00eh,044h,007h,03ah	;89f4   GOSUB 1860:
	defb 089h,020h,00eh,0b8h,001h	;89fa   GOTO 440
	defb 000h
l630_fin:
;     *Rasum / Corre el rumor de que para entrar / en el castillo hace falta el emblema real.

; Lo que dice cada vecino, con su dibujo
l640:	defw l640_fin,640		;8a00   640
	defb 0d6h,028h,011h,02ch,00fh,044h,029h,0f2h,028h,00fh,037h,02ch,00fh,087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h,02ch	;8a04   COPY(0,68)-(55,135),1 TO (53,47),0
	defb 00fh,02fh,029h,02ch,011h	;8a1c
	defb 000h
l640_fin:

; El anciano: si ya dio la espada, cura; si se trae el emblema, la da
l650:	defw l650_fin,650		;8a22   650
	defb 08bh,020h,048h,050h,028h,00fh,00bh,029h,0efh,015h,020h,0dah	;8a26   IF HP(11)=4 THEN
	defb 020h,00eh,0bch,002h,020h	;8a32    700 
	defb 03ah,0a1h,020h,082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;8a37   ELSE FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,017h,020h,0dah	;8a44   IF IV(I)=6 THEN
	defb 020h,00eh,0dah,002h,020h	;8a4f    730 
	defb 03ah,0a1h,020h,083h	;8a54   ELSE NEXT
	defb 000h
l650_fin:

; "Un hombre llamado Jason ataca a la gente. Te encargas?"
l660:	defw l660_fin,660		;8a59   660
	defb 059h,0efh,00fh,0a5h,03ah	;8a5d   Y=165:
	defb 041h,024h,0efh,022h,02ah,0e1h,08eh,093h,0fbh,093h,040h,09bh,092h,097h,0fdh,020h,0bch,0deh,0aah,0b2h,0bfh,0ddh,0e4h,092h	;8a62   A$="*ちょうろう@さいきん シ゛ェイソンという おとこか゛@むらひ゛とたちを おそっているのし゛ゃ。^":
	defb 093h,020h,095h,0e4h,09ah,096h,0deh,040h,0f1h,0f7h,0ebh,0deh,0e4h,0e0h,0e1h,086h,020h,095h,09fh,08fh,0e3h,092h,0f9h,0e9h	;8a7a
	defb 09ch,0deh,08ch,0a1h,05eh,022h,03ah	;8a92
	defb 08dh,020h,00eh,044h,007h,03ah	;8a99   GOSUB 1860:
	defb 08dh,020h,00eh,0d0h,007h	;8a9f   GOSUB 2000
	defb 000h
l660_fin:
;     *El anciano / Un hombre llamado Jason / lleva un tiempo atacando a la gente.
l670:	defw l670_fin,670		;8aa5   670
	defb 059h,0efh,00fh,0b9h,03ah	;8aa9   Y=185:
	defb 041h,024h,0efh,022h,0e4h,0deh,093h,0e0h,0deh,03fh,020h,0bch,0deh,0aah,0b2h,0bfh,0ddh,086h,020h,0f4h,08fh,0e2h,099h,0e3h	;8aae   A$="と゛うた゛? シ゛ェイソンを やっつけてくれんかね?^":
	defb 098h,0fah,0fdh,096h,0e8h,03fh,05eh,022h,03ah	;8ac6
	defb 08dh,020h,00eh,044h,007h,03ah	;8acf   GOSUB 1860:
	defb 08dh,020h,00eh,076h,007h	;8ad5   GOSUB 1910
	defb 000h
l670_fin:
;     Que me dices? Acabarias con Jason?

; Si: "esta en la cueva de arriba a la derecha"
l680:	defw l680_fin,680		;8adb   680
	defb 08bh,020h,051h,0efh,012h,020h,0dah	;8adf   IF Q=1 THEN
	defb 020h,08dh,020h,00eh,0e4h,007h,03ah	;8ae6    GOSUB 2020:
	defb 059h,0efh,00fh,0b9h,03ah	;8aed   Y=185:
	defb 041h,024h,0efh,022h,0bch,0deh,0aah,0b2h,0bfh,0ddh,0eah,020h,0f0h,097h,0deh,093h,094h,0e9h,020h,0e4h,0deh,093h,098h,0e2h	;8af2   A$="シ゛ェイソンは みき゛うえの と゛うくつにいる。@くれく゛れも きをつけてな。^":
	defb 0e6h,092h,0f9h,0a1h,040h,098h,0fah,098h,0deh,0fah,0f3h,020h,097h,086h,0e2h,099h,0e3h,0e5h,0a1h,05eh,022h,03ah	;8b0a
	defb 08dh,020h,00eh,044h,007h,03ah	;8b20   GOSUB 1860:
	defb 089h,020h,00eh,0b8h,001h	;8b26   GOTO 440
	defb 000h
l680_fin:
;     Jason esta en la cueva de arriba a la derecha. / Ten mucho cuidado.

; No: "me equivoque al pedirtelo a ti"
l690:	defw l690_fin,690		;8b2c   690
	defb 08dh,020h,00eh,0e4h,007h,03ah	;8b30   GOSUB 2020:
	defb 059h,0efh,00fh,0b9h,03ah	;8b36   Y=185:
	defb 041h,024h,0efh,022h,097h,0f0h,0e6h,020h,0e0h,0e9h,0fdh,0e0h,0deh,0e9h,096h,0deh,020h,0efh,0e1h,096h,0deh,092h,0e0h,0deh	;8b3b   A$="きみに たのんた゛のか゛ まちか゛いた゛ったよ。^":
	defb 08fh,0e0h,0f6h,0a1h,05eh,022h,03ah	;8b53
	defb 08dh,020h,00eh,044h,007h,03ah	;8b5a   GOSUB 1860:
	defb 089h,020h,00eh,0b8h,001h	;8b60   GOTO 440
	defb 000h
l690_fin:
;     Me equivoque al pedirtelo a ti.

; Con la Excalibur ya dada: "descansa", y sube los HP de uno en uno hasta el maximo
l700:	defw l700_fin,700		;8b66   700
	defb 059h,0efh,00fh,0a5h,03ah	;8b6a   Y=165:
	defb 041h,024h,0efh,022h,02ah,0e1h,08eh,093h,0fbh,093h,040h,097h,0f0h,0e6h,0eah,020h,0e0h,092h,0edh,0fdh,020h,095h,09eh,0fch	;8b6f   A$="*ちょうろう@きみには たいへん おせわになったね。@ゆっくり やすんて゛いきなさい。^":
	defb 0e6h,0e5h,08fh,0e0h,0e8h,0a1h,040h,0f5h,08fh,098h,0f8h,020h,0f4h,09dh,0fdh,0e3h,0deh,092h,097h,0e5h,09bh,092h,0a1h,05eh	;8b87
	defb 022h,03ah	;8b9f
	defb 08dh,020h,00eh,044h,007h,03ah	;8ba1   GOSUB 1860:
	defb 08dh,020h,00eh,0d0h,007h	;8ba7   GOSUB 2000
	defb 000h
l700_fin:
;     *El anciano / Te debemos mucho. / Descansa cuanto quieras.
l710:	defw l710_fin,710		;8bad   710
	defb 059h,0efh,00fh,0b9h,03ah	;8bb1   Y=185:
	defb 041h,024h,0efh,022h,048h,050h,096h,0deh,020h,096h,092h,0ech,098h,09ch,0e3h,0f5h,098h,0a1h,05eh,022h,03ah	;8bb6   A$="HPか゛ かいふくしてゆく。^":
	defb 08dh,020h,00eh,044h,007h,03ah	;8bcb   GOSUB 1860:
	defb 04ah,0efh,048h,050h,028h,018h,029h,0f2h,048h,050h,028h,012h,029h	;8bd1   J=HP(7)-HP(1)
	defb 000h
l710_fin:
;     Vas recuperando los HP.
l720:	defw l720_fin,720		;8bdf   720
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ah,03ah	;8be3   FOR I=0 TO J:
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,01dh,029h,02ch,011h,03ah	;8bed   PSET(210,29),0:
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,012h,029h,029h,02ch,013h,02ch,016h,029h,03ah	;8bf8   PRINT#1,MID$(STR$(HP(1)),2,5):
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f1h,012h,03ah	;8c0e   HP(1)=HP(1)+1:
	defb 083h,03ah	;8c1c   NEXT:
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,012h,029h,0f2h,012h,03ah	;8c1e   HP(1)=HP(1)-1:
	defb 089h,020h,00eh,0b8h,001h	;8c2c   GOTO 440
	defb 000h
l720_fin:

; Con el emblema: da la Excalibur, que suma 49 al ataque. El emblema no se gasta
l730:	defw l730_fin,730		;8c32   730
	defb 059h,0efh,00fh,0a5h,03ah	;8c36   Y=165:
	defb 041h,024h,0efh,022h,02ah,0e1h,08eh,093h,0fbh,093h,040h,095h,095h,021h,020h,09fh,0fah,0eah,020h,095h,093h,099h,0e9h,0f3h	;8c3b   A$="*ちょうろう@おお! それは おうけのもんしょうて゛はないか!@シ゛ェイソンを やっつけてくれたんた゛ね。^":
	defb 0fdh,09ch,08eh,093h,0e3h,0deh,0eah,0e5h,092h,096h,021h,040h,0bch,0deh,0aah,0b2h,0bfh,0ddh,086h,020h,0f4h,08fh,0e2h,099h	;8c53
	defb 0e3h,098h,0fah,0e0h,0fdh,0e0h,0deh,0e8h,0a1h,05eh,022h,03ah	;8c6b
	defb 08dh,020h,00eh,044h,007h,03ah	;8c77   GOSUB 1860:
	defb 08dh,020h,00eh,0d0h,007h	;8c7d   GOSUB 2000
	defb 000h
l730_fin:
;     *El anciano / Oh! No es ese el emblema real? / Has acabado con Jason.
l740:	defw l740_fin,740		;8c83   740
	defb 059h,0efh,00fh,0b9h,03ah	;8c87   Y=185:
	defb 041h,024h,0efh,022h,095h,0fah,092h,0e6h,020h,0fch,096h,0deh,0f4h,0e9h,096h,0eeh,093h,0e9h,020h,099h,0fdh,086h,020h,09bh	;8c8c   A$="おれいに わか゛やのかほうの けんを さしあけ゛よう。^":
	defb 09ch,091h,099h,0deh,0f6h,093h,0a1h,05eh,022h,03ah	;8ca4
	defb 08dh,020h,00eh,044h,007h,03ah	;8cae   GOSUB 1860:
	defb 048h,050h,028h,00fh,00bh,029h,0efh,015h,03ah	;8cb4   HP(11)=4:
	defb 048h,050h,028h,016h,029h,0efh,048h,050h,028h,014h,029h,0f1h,00fh,031h,03ah	;8cbd   HP(5)=HP(3)+49:
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,041h,029h,03ah	;8ccc   PSET(210,65):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,016h,029h,029h,02ch,013h,02ch,016h,029h,03ah	;8cd5   PRINT#1,MID$(STR$(HP(5)),2,5):
	defb 0c2h,028h,00fh,0aah,02ch,00fh,077h,029h,03ah	;8ceb   PSET(170,119):
	defb 091h,023h,012h,02ch,022h,0b4h,0b8h,0bdh,0b6h,0d8h,0cah,0deh,0b0h,020h,020h,022h,03ah	;8cf4   PRINT#1,"エクスカリハ゛ー  ":
	defb 089h,020h,00eh,0b8h,001h	;8d05   GOTO 440
	defb 000h
l740_fin:
;     En agradecimiento te doy la espada de mi familia.
;     Excalibur

; El informador: un secreto por 30 monedas
l750:	defw l750_fin,750		;8d0b   750
	defb 0d6h,028h,00fh,070h,02ch,00fh,044h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h	;8d0f   COPY(112,68)-(167,135),1 TO (53,47),0
	defb 02ch,00fh,02fh,029h,02ch,011h	;8d27
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;8d2e   760
	defb 059h,0efh,00fh,0a5h,03ah	;8d32   Y=165:
	defb 041h,024h,0efh,022h,02ah,09ch,0deh,08eh,093h,0eeh,093h,0f4h,040h,095h,0fch,096h,092h,0e9h,020h,0ebh,0f0h,0e2h,0e9h,09ch	;8d37   A$="*し゛ょうほうや@おわかいの ひみつのし゛ょうほうか゛ あるんし゛ゃか゛@30GLて゛ きかないかい?^":
	defb 0deh,08eh,093h,0eeh,093h,096h,0deh,020h,091h,0f9h,0fdh,09ch,0deh,08ch,096h,0deh,040h,033h,030h,047h,04ch,0e3h,0deh,020h	;8d4f
	defb 097h,096h,0e5h,092h,096h,092h,03fh,05eh,022h,03ah	;8d67
	defb 08dh,020h,00eh,044h,007h,03ah	;8d71   GOSUB 1860:
	defb 08dh,020h,00eh,076h,007h,03ah	;8d77   GOSUB 1910:
	defb 08dh,020h,00eh,0e4h,007h	;8d7d   GOSUB 2020
	defb 000h
l760_fin:
;     *El informador / Joven, tengo una informacion secreta. / La quieres por 30 GL?

; No se quiere o no llega
l770:	defw l770_fin,770		;8d83   770
	defb 08bh,020h,051h,0efh,013h,020h,0dah	;8d87   IF Q=2 THEN
	defb 020h,059h,0efh,00fh,0b9h,03ah	;8d8e    Y=185:
	defb 041h,024h,0efh,022h,097h,097h,0e0h,098h,0e5h,08fh,0e0h,0f7h,020h,0efh,0e0h,097h,0e5h,09bh,0fah,0a1h,05eh,022h,03ah	;8d94   A$="ききたくなったら またきなされ。^":
	defb 08dh,020h,00eh,044h,007h,03ah	;8dab   GOSUB 1860:
	defb 089h,020h,00eh,0b8h,001h	;8db1   GOTO 440
	defb 000h
l770_fin:
;     Vuelve cuando quieras oirla.
l780:	defw l780_fin,780		;8db7   780
	defb 08bh,020h,048h,050h,028h,01ah,029h,0f2h,00fh,01eh,0f0h,011h,020h,0dah	;8dbb   IF HP(9)-30<0 THEN
	defb 020h,059h,0efh,00fh,0b9h,03ah	;8dc9    Y=185:
	defb 041h,024h,0efh,022h,095h,0fch,096h,092h,0e9h,020h,095h,096h,0e8h,096h,0deh,0e0h,0f8h,0e5h,092h,0f6h,093h,09ch,0deh,08ch	;8dcf   A$="おわかいの おかねか゛たりないようし゛ゃ。@また て゛なおして きなされ。^":
	defb 0a1h,040h,0efh,0e0h,020h,0e3h,0deh,0e5h,095h,09ch,0e3h,020h,097h,0e5h,09bh,0fah,0a1h,05eh,022h,03ah	;8de7
	defb 08dh,020h,00eh,044h,007h,03ah	;8dfb   GOSUB 1860:
	defb 089h,020h,00eh,0b8h,001h	;8e01   GOTO 440
	defb 000h
l780_fin:
;     Joven, no te llega el dinero. / Vuelve mas tarde.

; Cobra y elige uno de cuatro al azar
l790:	defw l790_fin,790		;8e07   790
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f2h,00fh,01eh,03ah	;8e0b   HP(9)=HP(9)-30:
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;8e1a   PSET(210,101):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h	;8e23   PRINT#1,USING"&   &";MID$(STR$(HP(9)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;8e3b
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;8e42   A=RND(-TIME):
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,015h,0f1h,012h,029h,03ah	;8e4b   A=INT(RND(1)*4+1):
	defb 095h,020h,041h,020h,089h,020h,00eh,020h,003h,02ch,00eh,02ah,003h,02ch,00eh,034h,003h,02ch,00eh,03eh,003h	;8e5b   ON A GOTO 800,810,820,830
	defb 000h
l790_fin:

; El espejo magico refleja la verdadera forma de lo que se pone delante
l800:	defw l800_fin,800		;8e71   800
	defb 059h,0efh,00fh,0b9h,03ah	;8e75   Y=185:
	defb 041h,024h,0efh,022h,0efh,0eeh,093h,0e9h,096h,096h,0deh,0f0h,0eah,020h,093h,0e2h,08fh,0e0h,0f3h,0e9h,0e9h,020h,09ch,0fdh	;8e7a   A$="まほうのかか゛みは うつったものの しんのすか゛たを@うつした゛すことか゛ て゛きるそうし゛ゃ。^":
	defb 0e9h,09dh,096h,0deh,0e0h,086h,040h,093h,0e2h,09ch,0e0h,0deh,09dh,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0f9h,09fh,093h	;8e92
	defb 09ch,0deh,08ch,0a1h,05eh,022h,03ah	;8eaa
	defb 08dh,020h,00eh,044h,007h,03ah	;8eb1   GOSUB 1860:
	defb 089h,020h,00eh,0b8h,001h	;8eb7   GOTO 440
	defb 000h
l800_fin:
;     Dicen que el espejo magico muestra / la verdadera forma de lo que refleja.

; La mejor espada del mundo esta en algun sitio de este pueblo
l810:	defw l810_fin,810		;8ebd   810
	defb 059h,0efh,00fh,0b9h,03ah	;8ec1   Y=185:
	defb 041h,024h,0efh,022h,0e1h,09ch,0deh,08eh,093h,09bh,092h,097h,08eh,093h,0e9h,020h,099h,0fdh,096h,0deh,020h,09ah,0e9h,0efh	;8ec6   A$="ちし゛ょうさいきょうの けんか゛ このまちの@と゛こかに あるそうし゛ゃ。^":
	defb 0e1h,0e9h,040h,0e4h,0deh,09ah,096h,0e6h,020h,091h,0f9h,09fh,093h,09ch,0deh,08ch,0a1h,05eh,022h,03ah	;8ede
	defb 08dh,020h,00eh,044h,007h,03ah	;8ef2   GOSUB 1860:
	defb 089h,020h,00eh,0b8h,001h	;8ef8   GOTO 440
	defb 000h
l810_fin:
;     Dicen que la espada mas fuerte del mundo / esta en algun sitio de este pueblo.

; Alguien robo el emblema real del castillo
l820:	defw l820_fin,820		;8efe   820
	defb 059h,0efh,00fh,0b9h,03ah	;8f02   Y=185:
	defb 041h,024h,0efh,022h,095h,093h,099h,0e9h,0f3h,0fdh,09ch,08eh,093h,0eah,020h,0e5h,0e6h,0f3h,0e9h,096h,096h,0deh,020h,09ch	;8f07   A$="おうけのもんしょうは なにものかか゛ しろから@ぬすみた゛したそうし゛ゃ。^":
	defb 0fbh,096h,0f7h,040h,0e7h,09dh,0f0h,0e0h,0deh,09ch,0e0h,09fh,093h,09ch,0deh,08ch,0a1h,05eh,022h,03ah	;8f1f
	defb 08dh,020h,00eh,044h,007h,03ah	;8f33   GOSUB 1860:
	defb 089h,020h,00eh,0b8h,001h	;8f39   GOTO 440
	defb 000h
l820_fin:
;     Dicen que alguien robo / el emblema real del castillo.

; El castillo esta lleno de trampas
l830:	defw l830_fin,830		;8f3f   830
	defb 059h,0efh,00fh,0b9h,03ah	;8f43   Y=185:
	defb 041h,024h,0efh,022h,09ch,0fbh,0e6h,0eah,020h,09ch,0fdh,0e6h,08dh,093h,09ch,08ch,086h,020h,0efh,0e4h,0deh,0fch,09dh,020h	;8f48   A$="しろには しんにゅうしゃを まと゛わす わなか゛@たくさん あるそうし゛ゃ。^":
	defb 0fch,0e5h,096h,0deh,040h,0e0h,098h,09bh,0fdh,020h,091h,0f9h,09fh,093h,09ch,0deh,08ch,0a1h,05eh,022h,03ah	;8f60
	defb 08dh,020h,00eh,044h,007h,03ah	;8f75   GOSUB 1860:
	defb 089h,020h,00eh,0b8h,001h	;8f7b   GOTO 440
	defb 000h
l830_fin:
;     Dicen que en el castillo hay muchas trampas / para confundir a los intrusos.

; Mapoi: "la mejor espada brilla en la oscuridad"
l840:	defw l840_fin,840		;8f81   840
	defb 0d6h,028h,00fh,038h,02ch,00fh,044h,029h,0f2h,028h,00fh,06fh,02ch,00fh,087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h	;8f85   COPY(56,68)-(111,135),1 TO (53,47),0
	defb 02ch,00fh,02fh,029h,02ch,011h	;8f9d
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;8fa4   850
	defb 059h,0efh,00fh,0a5h,03ah	;8fa8   Y=165:
	defb 041h,024h,0efh,022h,02ah,0cfh,0ceh,0dfh,0b2h,040h,0e1h,09ch,0deh,08eh,093h,09bh,092h,097h,08eh,093h,0e9h,099h,0fdh,0eah	;8fad   A$="*マホ゜イ@ちし゛ょうさいきょうのけんは くらやみて゛@ものすこ゛い ひかりを はなつそうた゛。^":
	defb 020h,098h,0f7h,0f4h,0f0h,0e3h,0deh,040h,0f3h,0e9h,09dh,09ah,0deh,092h,020h,0ebh,096h,0f8h,086h,020h,0eah,0e5h,0e2h,09fh	;8fc5
	defb 093h,0e0h,0deh,0a1h,05eh,022h,03ah	;8fdd
	defb 08dh,020h,00eh,044h,007h,03ah	;8fe4   GOSUB 1860:
	defb 089h,020h,00eh,0b8h,001h	;8fea   GOTO 440
	defb 000h
l850_fin:
;     *Mapoi / Dicen que la espada mas fuerte del mundo / brilla muchisimo en la oscuridad.

; Castro: "Nesty Ruba sabe un hechizo terrible"
l860:	defw l860_fin,860		;8ff0   860
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,044h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h	;8ff4   COPY(168,68)-(223,135),1 TO (53,47),0
	defb 02ch,00fh,02fh,029h,02ch,011h	;900c
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;9013   870
	defb 059h,0efh,00fh,0a5h,03ah	;9017   Y=165:
	defb 041h,024h,0efh,022h,02ah,0b6h,0bdh,0c4h,0dbh,040h,0c8h,0bdh,0c3h,0a8h,0a5h,0d9h,0cah,0deh,0eah,020h,095h,09fh,0fbh,09ch	;901c   A$="*カストロ@ネスティ・ルハ゛は おそろしい し゛ゅもんを@しっているんた゛って。^":
	defb 092h,020h,09ch,0deh,08dh,0f3h,0fdh,086h,040h,09ch,08fh,0e3h,092h,0f9h,0fdh,0e0h,0deh,08fh,0e3h,0a1h,05eh,022h,03ah	;9034
	defb 08dh,020h,00eh,044h,007h,03ah	;904b   GOSUB 1860:
	defb 089h,020h,00eh,0b8h,001h	;9051   GOTO 440
	defb 000h
l870_fin:
;     *Castro / Dicen que Nesty Ruba sabe / un hechizo terrible.

; La tienda: pregunta si se quiere ver lo que hay
l880:	defw l880_fin,880		;9057   880
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0b6h,0b2h,0d3h,0c9h	;905b   '●●●●●●●●●●   カイモノ
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;9070   890
	defb 0d6h,028h,00fh,070h,02ch,011h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,043h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h,02ch	;9074   COPY(112,0)-(167,67),1 TO (53,47),0
	defb 00fh,02fh,029h,02ch,011h	;908c
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;9092   900
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9096   IF INKEY$<>"" THEN
	defb 020h,00eh,084h,003h	;909f    900
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;90a4   910
	defb 059h,0efh,00fh,0a5h,03ah	;90a8   Y=165:
	defb 041h,024h,0efh,022h,02ah,0f0h,09eh,0e9h,09ch,08dh,09ch,0deh,0fdh,040h,09ah,09ah,0eah,020h,0e5h,0fdh,0e3h,0deh,0f3h,020h	;90ad   A$="*みせのしゅし゛ん@ここは なんて゛も うっている みせた゛。@うっているものを みるかい?^":
	defb 093h,08fh,0e3h,092h,0f9h,020h,0f0h,09eh,0e0h,0deh,0a1h,040h,093h,08fh,0e3h,092h,0f9h,0f3h,0e9h,086h,020h,0f0h,0f9h,096h	;90c5
	defb 092h,03fh,05eh,022h,03ah	;90dd
	defb 08dh,020h,00eh,044h,007h,03ah	;90e2   GOSUB 1860:
	defb 08dh,020h,00eh,076h,007h,03ah	;90e8   GOSUB 1910:
	defb 08dh,020h,00eh,0e4h,007h	;90ee   GOSUB 2020
	defb 000h
l910_fin:
;     *El tendero / En esta tienda hay de todo. / Quieres ver lo que vendo?
l920:	defw l920_fin,920		;90f4   920
	defb 08bh,020h,051h,0efh,013h,020h,0dah	;90f8   IF Q=2 THEN
	defb 020h,059h,0efh,00fh,0b9h,03ah	;90ff    Y=185:
	defb 041h,024h,0efh,022h,096h,092h,0e0h,098h,0e5h,08fh,0e0h,0f7h,020h,0efh,0e0h,097h,0e5h,0f6h,0a1h,05eh,022h,03ah	;9105   A$="かいたくなったら またきなよ。^":
	defb 08dh,020h,00eh,044h,007h,03ah	;911b   GOSUB 1860:
	defb 089h,020h,00eh,0aeh,001h	;9121   GOTO 430
	defb 000h
l920_fin:
;     Vuelve cuando quieras comprar.

; La lista con los precios
l930:	defw l930_fin,930		;9127   930
	defb 059h,0efh,00fh,0b9h,03ah	;912b   Y=185:
	defb 041h,024h,0efh,022h,0e5h,0e6h,086h,020h,096h,093h,0fdh,0e0h,0deh,092h,03fh,05eh,022h,03ah	;9130   A$="なにを かうんた゛い?^":
	defb 08dh,020h,00eh,044h,007h	;9142   GOSUB 1860
	defb 000h
l930_fin:
;     Que te llevas?
l940:	defw l940_fin,940		;9148   940
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,099h,02ch,00fh,099h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,00ah	;914c   COPY(10,80)-(153,153),0 TO (10,80),2:
	defb 02ch,00fh,050h,029h,02ch,013h,03ah	;9164
	defb 0afh,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,099h,02ch,00fh,099h,029h,02ch,011h,02ch,042h,046h,03ah	;916b   LINE(10,80)-(153,153),0,BF:
	defb 0afh,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,099h,02ch,00fh,099h,029h,02ch,00fh,00fh,02ch,042h	;9181   LINE(10,80)-(153,153),15,B
	defb 000h
l940_fin:

; Si se lleva el emblema, el escudo mejor tiene nombre; si no, sale "? ? ? ? ?"
l950:	defw l950_fin,950		;9197   950
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah,03ah	;919b   FOR I=0 TO 9:
	defb 08bh,020h,049h,056h,028h,049h,029h,0efh,017h,020h,0dah	;91a5   IF IV(I)=6 THEN
	defb 020h,08ch,020h,00eh,048h,008h,03ah	;91b0    RESTORE 2120:
	defb 04bh,0efh,012h,020h	;91b7   K=1 
	defb 03ah,0a1h,020h,083h,03ah	;91bb   ELSE NEXT:
	defb 08ch,020h,00eh,03eh,008h,03ah	;91c0   RESTORE 2110:
	defb 04bh,0efh,011h	;91c6   K=0
	defb 000h
l950_fin:

; La lista y los precios
l960:	defw l960_fin,960		;91ca   960
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,017h,03ah	;91ce   FOR I=0 TO 6:
	defb 087h,020h,041h,024h,03ah	;91d8   READ A$:
	defb 0c2h,028h,00fh,019h,02ch,049h,0f3h,01ah,0f1h,00fh,056h,029h,03ah	;91dd   PSET(25,I*9+86):
	defb 091h,023h,012h,02ch,041h,024h,03ah	;91ea   PRINT#1,A$:
	defb 083h	;91f1   NEXT
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;91f3   970
	defb 08bh,020h,04bh,020h,0dah	;91f7   IF K THEN
	defb 020h,08ch,020h,00eh,05ch,008h,020h	;91fc    RESTORE 2140 
	defb 03ah,0a1h,020h,08ch,020h,00eh,052h,008h	;9203   ELSE RESTORE 2130
	defb 000h
l970_fin:
l980:	defw l980_fin,980		;920c   980
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;9210   FOR I=1 TO 7:
	defb 087h,020h,04eh,024h,028h,049h,029h,03ah	;921a   READ N$(I):
	defb 083h	;9222   NEXT
	defb 000h
l980_fin:
l990:	defw l990_fin,990		;9224   990
	defb 08ch,020h,00eh,066h,008h,03ah	;9228   RESTORE 2150:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;922e   FOR I=1 TO 7:
	defb 087h,020h,04eh,028h,049h,029h,03ah	;9238   READ N(I):
	defb 083h	;923f   NEXT
	defb 000h
l990_fin:

; Elige articulo
l1000:	defw l1000_fin,1000		;9241   1000
	defb 059h,0efh,00fh,055h,03ah	;9245   Y=85:
	defb 051h,0efh,012h,03ah	;924a   Q=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,010h,02ch,059h,029h,02ch,00fh,00ah	;924e   PUTSPRITE 0,(16,Y),10
	defb 000h
l1000_fin:
l1010:	defw l1010_fin,1010		;925d   1010
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;9261   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;9271   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9278    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,024h,004h,020h	;928d    1060 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9292   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,02eh,004h,020h	;92a6    1070 
	defb 03ah,0a1h,020h,00eh,0f2h,003h	;92ab   ELSE 1010
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;92b2   1020
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;92b6   IF S=1 AND Q>1 THEN
	defb 020h,059h,0efh,059h,0f2h,01ah,03ah	;92c3    Y=Y-9:
	defb 051h,0efh,051h,0f2h,012h,03ah	;92ca   Q=Q-1:
	defb 089h,020h,00eh,01ah,004h	;92d0   GOTO 1050
	defb 000h
l1020_fin:
l1030:	defw l1030_fin,1030		;92d6   1030
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,018h,020h,0dah	;92da   IF S=5 AND Q<7 THEN
	defb 020h,059h,0efh,059h,0f1h,01ah,03ah	;92e7    Y=Y+9:
	defb 051h,0efh,051h,0f1h,012h,03ah	;92ee   Q=Q+1:
	defb 089h,020h,00eh,01ah,004h	;92f4   GOTO 1050
	defb 000h
l1030_fin:
l1040:	defw l1040_fin,1040		;92fa   1040
	defb 089h,020h,00eh,0f2h,003h	;92fe   GOTO 1010
	defb 000h
l1040_fin:
l1050:	defw l1050_fin,1050		;9304   1050
	defb 08dh,020h,00eh,0f8h,007h,03ah	;9308   GOSUB 2040:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,010h,02ch,059h,029h,02ch,00fh,00ah,03ah	;930e   PUTSPRITE 0,(16,Y),10:
	defb 089h,020h,00eh,0f2h,003h	;931d   GOTO 1010
	defb 000h
l1050_fin:

; Se deja
l1060:	defw l1060_fin,1060		;9323   1060
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9327   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,099h,02ch,00fh,099h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,00ah	;9333   COPY(10,80)-(153,153),2 TO (10,80),0:
	defb 02ch,00fh,050h,029h,02ch,011h,03ah	;934b
	defb 08dh,020h,00eh,0e4h,007h,03ah	;9352   GOSUB 2020:
	defb 058h,0efh,00fh,016h,03ah	;9358   X=22:
	defb 051h,0efh,013h,03ah	;935d   Q=2:
	defb 089h,020h,00eh,098h,003h	;9361   GOTO 920
	defb 000h
l1060_fin:

; Mira si llega el dinero
l1070:	defw l1070_fin,1070		;9367   1070
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;936b   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,099h,02ch,00fh,099h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,00ah	;9377   COPY(10,80)-(153,153),2 TO (10,80),0:
	defb 02ch,00fh,050h,029h,02ch,011h,03ah	;938f
	defb 08dh,020h,00eh,0e4h,007h,03ah	;9396   GOSUB 2020:
	defb 08bh,020h,048h,050h,028h,01ah,029h,0f2h,04eh,028h,051h,029h,0eeh,0f2h,012h,020h,0dah	;939c   IF HP(9)-N(Q)>-1 THEN
	defb 020h,00eh,042h,004h	;93ad    1090
	defb 000h
l1070_fin:
l1080:	defw l1080_fin,1080		;93b2   1080
	defb 059h,0efh,00fh,0b9h,03ah	;93b6   Y=185:
	defb 041h,024h,0efh,022h,095h,097h,08ch,098h,09bh,0fdh,020h,095h,096h,0e8h,096h,0deh,0e0h,0f8h,0e5h,092h,0f6h,0a1h,040h,05eh	;93bb   A$="おきゃくさん おかねか゛たりないよ。@^":
	defb 022h,03ah	;93d3
	defb 08dh,020h,00eh,044h,007h,03ah	;93d5   GOSUB 1860:
	defb 089h,020h,00eh,00ah,005h	;93db   GOTO 1290
	defb 000h
l1080_fin:
;     Senior, no le llega el dinero.

; Sin el emblema: "a los forasteros no se lo vendo"
l1090:	defw l1090_fin,1090		;93e1   1090
	defb 08bh,020h,04eh,024h,028h,051h,029h,0f0h,0eeh,022h,03fh,020h,03fh,020h,03fh,020h,03fh,020h,03fh,020h,022h,020h,0dah	;93e5   IF N$(Q)<>"? ? ? ? ? " THEN
	defb 020h,00eh,056h,004h	;93fc    1110
	defb 000h
l1090_fin:
l1100:	defw l1100_fin,1100		;9401   1100
	defb 059h,0efh,00fh,0b9h,03ah	;9405   Y=185:
	defb 041h,024h,0efh,022h,0f6h,09fh,0f3h,0e9h,0e6h,0eah,020h,093h,0fah,0e5h,092h,0e8h,0a1h,040h,05eh,022h,03ah	;940a   A$="よそものには うれないね。@^":
	defb 08dh,020h,00eh,044h,007h,03ah	;941f   GOSUB 1860:
	defb 089h,020h,00eh,00ah,005h	;9425   GOTO 1290
	defb 000h
l1100_fin:
;     A los forasteros no se lo vendo.

; Hierbas y demas van a la bolsa: busca un hueco de los diez
l1110:	defw l1110_fin,1110		;942b   1110
	defb 08bh,020h,051h,0f0h,017h,020h,0dah	;942f   IF Q<6 THEN
	defb 020h,00eh,06ah,004h	;9436    1130
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;943b   1120
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,01ah,03ah	;943f   FOR J=0 TO 9:
	defb 08bh,020h,049h,056h,028h,04ah,029h,020h,0dah	;9449   IF IV(J) THEN
	defb 020h,083h,03ah	;9452    NEXT:
	defb 059h,0efh,00fh,0b9h,03ah	;9455   Y=185:
	defb 041h,024h,0efh,022h,095h,097h,08ch,098h,09bh,0fdh,0eah,020h,09ah,0fah,092h,09ch,0deh,08eh,093h,020h,0f3h,0e3h,0e5h,092h	;945a   A$="おきゃくさんは これいし゛ょう もてないようて゛す。@^":
	defb 0f6h,093h,0e3h,0deh,09dh,0a1h,040h,05eh,022h,03ah	;9472
	defb 08dh,020h,00eh,044h,007h,03ah	;947c   GOSUB 1860:
	defb 089h,020h,00eh,00ah,005h	;9482   GOTO 1290
	defb 000h
l1120_fin:
;     Senior, no puede llevar nada mas.

; Con la Excalibur no deja comprar la espada de cristal
l1130:	defw l1130_fin,1130		;9488   1130
	defb 08bh,020h,051h,0efh,012h,020h,0f6h,020h,048h,050h,028h,00fh,00bh,029h,0efh,015h,020h,0dah	;948c   IF Q=1 AND HP(11)=4 THEN
	defb 020h,059h,0efh,00fh,0b9h,03ah	;949e    Y=185:
	defb 041h,024h,0efh,022h,0b4h,0b8h,0bdh,0b6h,0d8h,0cah,0deh,0b0h,086h,020h,09dh,0e3h,0f9h,0e0h,0deh,0e5h,0fdh,0e3h,020h,0f3h	;94a4   A$="エクスカリハ゛ーを すてるた゛なんて もったいないよ。@^":
	defb 08fh,0e0h,092h,0e5h,092h,0f6h,0a1h,040h,05eh,022h,03ah	;94bc
	defb 08dh,020h,00eh,044h,007h,03ah	;94c7   GOSUB 1860:
	defb 089h,020h,00eh,00ah,005h	;94cd   GOTO 1290
	defb 000h
l1130_fin:
;     Seria una pena tirar la Excalibur.

; Cobra
l1140:	defw l1140_fin,1140		;94d3   1140
	defb 059h,0efh,00fh,0b9h,03ah	;94d7   Y=185:
	defb 041h,024h,0efh,04eh,024h,028h,051h,029h,0f1h,022h,0e0h,0deh,0e8h,0a1h,040h,0e4h,0deh,093h,0f3h,020h,091h,0f8h,096h,0deh	;94dc   A$=N$(Q)+"た゛ね。@と゛うも ありか゛とう。@^":
	defb 0e4h,093h,0a1h,040h,05eh,022h,03ah	;94f4
	defb 08dh,020h,00eh,044h,007h	;94fb   GOSUB 1860
	defb 000h
l1140_fin:
;     , verdad? / Muchas gracias.
l1150:	defw l1150_fin,1150		;9501   1150
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f2h,04eh,028h,051h,029h	;9505   HP(9)=HP(9)-N(Q)
	defb 000h
l1150_fin:

; Lo que cambia con cada articulo
l1160:	defw l1160_fin,1160		;9516   1160
	defb 095h,020h,051h,020h,089h,020h,00eh,092h,004h,02ch,00eh,09ch,004h,02ch,00eh,0a6h,004h,02ch,00eh,0b0h,004h,02ch,00eh,0bah	;951a   ON Q GOTO 1170,1180,1190,1200,1210,1220,1230
	defb 004h,02ch,00eh,0c4h,004h,02ch,00eh,0ceh,004h	;9532
	defb 000h
l1160_fin:
l1170:	defw l1170_fin,1170		;953c   1170
	defb 048h,050h,028h,00fh,00bh,029h,0efh,014h,03ah	;9540   HP(11)=3:
	defb 048h,050h,028h,016h,029h,0efh,048h,050h,028h,014h,029h,0f1h,00fh,01ch,03ah	;9549   HP(5)=HP(3)+28:
	defb 089h,020h,00eh,0e2h,004h	;9558   GOTO 1250
	defb 000h
l1170_fin:
l1180:	defw l1180_fin,1180		;955e   1180
	defb 048h,050h,028h,00fh,00dh,029h,0efh,014h,03ah	;9562   HP(13)=3:
	defb 089h,020h,00eh,0d8h,004h	;956b   GOTO 1240
	defb 000h
l1180_fin:
l1190:	defw l1190_fin,1190		;9571   1190
	defb 048h,050h,028h,00fh,00dh,029h,0efh,015h,03ah	;9575   HP(13)=4:
	defb 089h,020h,00eh,0d8h,004h	;957e   GOTO 1240
	defb 000h
l1190_fin:
l1200:	defw l1200_fin,1200		;9584   1200
	defb 048h,050h,028h,00fh,00ch,029h,0efh,013h,03ah	;9588   HP(12)=2:
	defb 089h,020h,00eh,0d8h,004h	;9591   GOTO 1240
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;9597   1210
	defb 048h,050h,028h,00fh,00ch,029h,0efh,014h,03ah	;959b   HP(12)=3:
	defb 089h,020h,00eh,0d8h,004h	;95a4   GOTO 1240
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;95aa   1220
	defb 049h,056h,028h,04ah,029h,0efh,014h,03ah	;95ae   IV(J)=3:
	defb 089h,020h,00eh,00ah,005h	;95b6   GOTO 1290
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;95bc   1230
	defb 049h,056h,028h,04ah,029h,0efh,015h,03ah	;95c0   IV(J)=4:
	defb 089h,020h,00eh,00ah,005h	;95c8   GOTO 1290
	defb 000h
l1230_fin:

; La defensa: rapidez, mas lo de la armadura, mas lo del escudo
l1240:	defw l1240_fin,1240		;95ce   1240
	defb 08ch,020h,00eh,070h,008h,03ah	;95d2   RESTORE 2160:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,048h,050h,028h,00fh,00ch,029h,03ah	;95d8   FOR I=0 TO HP(12):
	defb 087h,020h,041h,03ah	;95e7   READ A:
	defb 083h,03ah	;95eb   NEXT:
	defb 08ch,020h,00eh,07ah,008h,03ah	;95ed   RESTORE 2170:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,048h,050h,028h,00fh,00dh,029h,03ah	;95f3   FOR I=0 TO HP(13):
	defb 087h,020h,042h,03ah	;9602   READ B:
	defb 083h,03ah	;9606   NEXT:
	defb 048h,050h,028h,017h,029h,0efh,048h,050h,028h,015h,029h,0f1h,041h,0f1h,042h	;9608   HP(6)=HP(4)+A+B
	defb 000h
l1240_fin:

; Repinta ataque, defensa y lo que se lleva puesto
l1250:	defw l1250_fin,1250		;9618   1250
	defb 082h,020h,049h,0efh,016h,020h,0d9h,020h,017h,03ah	;961c   FOR I=5 TO 6:
	defb 0c2h,028h,00fh,0d2h,02ch,049h,0f3h,01ah,0f1h,00fh,014h,029h,03ah	;9626   PSET(210,I*9+20):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,049h,029h	;9633   PRINT#1,USING"&   &";MID$(STR$(HP(I)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;964b
	defb 083h	;9652   NEXT
	defb 000h
l1250_fin:
l1260:	defw l1260_fin,1260		;9654   1260
	defb 08ch,020h,00eh,020h,008h,03ah	;9658   RESTORE 2080:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,00fh,00bh,029h,0f1h,012h,03ah	;965e   FOR I=1 TO HP(11)+1:
	defb 087h,020h,041h,024h,03ah	;966f   READ A$:
	defb 083h,03ah	;9674   NEXT:
	defb 0c2h,028h,00fh,0aah,02ch,00fh,077h,029h,03ah	;9676   PSET(170,119):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h	;967f   PRINT#1,USING"&        &";A$
	defb 000h
l1260_fin:
l1270:	defw l1270_fin,1270		;9694   1270
	defb 08ch,020h,00eh,02ah,008h,03ah	;9698   RESTORE 2090:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,00fh,00ch,029h,0f1h,012h,03ah	;969e   FOR I=1 TO HP(12)+1:
	defb 087h,020h,041h,024h,03ah	;96af   READ A$:
	defb 083h,03ah	;96b4   NEXT:
	defb 0c2h,028h,00fh,0aah,02ch,00fh,080h,029h,03ah	;96b6   PSET(170,128):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h	;96bf   PRINT#1,USING"&        &";A$
	defb 000h
l1270_fin:
l1280:	defw l1280_fin,1280		;96d4   1280
	defb 08ch,020h,00eh,034h,008h,03ah	;96d8   RESTORE 2100:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,00fh,00dh,029h,0f1h,012h,03ah	;96de   FOR I=1 TO HP(13)+1:
	defb 087h,020h,041h,024h,03ah	;96ef   READ A$:
	defb 083h,03ah	;96f4   NEXT:
	defb 0c2h,028h,00fh,0aah,02ch,00fh,089h,029h,03ah	;96f6   PSET(170,137):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h	;96ff   PRINT#1,USING"&        &";A$
	defb 000h
l1280_fin:

; Repinta el dinero y pregunta si quiere algo mas
l1290:	defw l1290_fin,1290		;9714   1290
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;9718   PSET(210,101):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h	;9721   PRINT#1,USING"&   &";MID$(STR$(HP(9)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;9739
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;9740   1300
	defb 058h,0efh,00fh,016h,03ah	;9744   X=22:
	defb 059h,0efh,00fh,0b9h,03ah	;9749   Y=185:
	defb 041h,024h,0efh,022h,0efh,0e0h,0deh,020h,0e5h,0e6h,096h,020h,096h,093h,096h,0e8h,03fh,05eh,022h,03ah	;974e   A$="また゛ なにか かうかね?^":
	defb 08dh,020h,00eh,044h,007h,03ah	;9762   GOSUB 1860:
	defb 08dh,020h,00eh,076h,007h,03ah	;9768   GOSUB 1910:
	defb 08dh,020h,00eh,0e4h,007h,03ah	;976e   GOSUB 2020:
	defb 089h,020h,00eh,098h,003h	;9774   GOTO 920
	defb 000h
l1300_fin:
;     Algo mas?

; Guardar: abre el marco con los cuatro ficheros
l1310:	defw l1310_fin,1310		;977a   1310
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0beh,0b0h,0cch,0deh	;977e   '●●●●●●●●●●●   セーフ゛
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;9794   1320
	defb 08dh,020h,00eh,002h,008h	;9798   GOSUB 2050
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;979e   1330
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,073h,02ch,00fh,079h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,00ah	;97a2   COPY(10,80)-(115,121),0 TO (10,80),2
	defb 02ch,00fh,050h,029h,02ch,013h	;97ba
	defb 000h
l1330_fin:
l1340:	defw l1340_fin,1340		;97c1   1340
	defb 0afh,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,072h,02ch,00fh,078h,029h,02ch,011h,02ch,042h,046h,03ah	;97c5   LINE(10,80)-(114,120),0,BF:
	defb 0afh,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,073h,02ch,00fh,079h,029h,02ch,00fh,00fh,02ch,042h	;97db   LINE(10,80)-(115,121),15,B
	defb 000h
l1340_fin:

; Lee el nombre de cada fichero; los que se llaman como el jugador salen en amarillo y son los unicos donde deja guardar
l1350:	defw l1350_fin,1350		;97f1   1350
	defb 059h,0efh,00fh,054h,03ah	;97f5   Y=84:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,082h,005h	;97fa   ON ERROR GOTO 1410
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;9804   1360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,015h,03ah	;9808   FOR I=1 TO 4:
	defb 041h,024h,0efh,0ffh,083h,028h,0ffh,093h,028h,049h,029h,02ch,013h,02ch,012h,029h,03ah	;9812   A$=MID$(STR$(I),2,1):
	defb 0c2h,028h,00fh,019h,02ch,059h,029h,03ah	;9823   PSET(25,Y):
	defb 091h,023h,012h,02ch,022h,046h,049h,04ch,045h,022h,0f1h,041h,024h,0f1h,022h,03ah,022h	;982b   PRINT#1,"FILE"+A$+":"
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;983d   1370
	defb 0b0h,020h,022h,052h,050h,047h,022h,0f1h,041h,024h,0f1h,022h,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h	;9841   OPEN "RPG"+A$+".DAT" FOR INPUT AS#2:
	defb 023h,013h,03ah	;9859
	defb 085h,023h,013h,02ch,04dh,041h,024h	;985c   INPUT#2,MA$
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;9864   1380
	defb 08bh,020h,04eh,041h,024h,0efh,04dh,041h,024h,020h,0dah	;9868   IF NA$=MA$ THEN
	defb 020h,0bdh,020h,00fh,00ah,03ah	;9873    COLOR 10:
	defb 04dh,041h,028h,049h,029h,0efh,012h,020h	;9879   MA(I)=1 
	defb 03ah,0a1h,020h,04dh,041h,028h,049h,029h,0efh,011h	;9881   ELSE MA(I)=0
	defb 000h
l1380_fin:
l1390:	defw l1390_fin,1390		;988c   1390
	defb 0c2h,028h,00fh,049h,02ch,059h,029h,03ah	;9890   PSET(73,Y):
	defb 091h,023h,012h,02ch,04dh,041h,024h	;9898   PRINT#1,MA$
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;98a0   1400
	defb 0bdh,020h,00fh,00fh,03ah	;98a4   COLOR 15:
	defb 059h,0efh,059h,0f1h,01ah,03ah	;98a9   Y=Y+9:
	defb 0b4h,023h,013h,03ah	;98af   CLOSE#2:
	defb 083h,03ah	;98b3   NEXT:
	defb 089h,020h,00eh,08ch,005h	;98b5   GOTO 1420
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;98bb   1410
	defb 04dh,041h,028h,049h,029h,0efh,011h,03ah	;98bf   MA(I)=0:
	defb 0a7h,020h,00eh,078h,005h	;98c7   RESUME 1400
	defb 000h
l1410_fin:

; Elige fichero
l1420:	defw l1420_fin,1420		;98cd   1420
	defb 051h,0efh,012h,03ah	;98d1   Q=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,010h,02ch,00fh,053h,029h,02ch,00fh,00ah	;98d5   PUTSPRITE 0,(16,83),10
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;98e5   1430
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;98e9   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;98f9   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9900    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0beh,005h,020h	;9912    1470 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9917   ELSE IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0c8h,005h,020h	;992e    1480 
	defb 03ah,0a1h,020h,00eh,096h,005h	;9933   ELSE 1430
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;993a   1440
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0f0h,0eeh,012h,020h,0dah	;993e   IF S=1 AND Q<>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;994c    Q=Q-1:
	defb 089h,020h,00eh,0b4h,005h	;9953   GOTO 1460
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;9959   1450
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,0eeh,015h,020h,0dah	;995d   IF S=5 AND Q<>4 THEN
	defb 020h,051h,0efh,051h,0f1h,012h,020h	;996b    Q=Q+1 
	defb 03ah,0a1h,020h,00eh,096h,005h	;9972   ELSE 1430
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;9979   1460
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,010h,02ch,00fh,053h,0f1h,028h,051h,0f2h,012h,029h,0f3h,01ah,029h,02ch,00fh,00ah,03ah	;997d   PUTSPRITE 0,(16,83+(Q-1)*9),10:
	defb 08dh,020h,00eh,0f8h,007h,03ah	;9995   GOSUB 2040:
	defb 089h,020h,00eh,096h,005h	;999b   GOTO 1430
	defb 000h
l1460_fin:
l1470:	defw l1470_fin,1470		;99a1   1470
	defb 08bh,020h,04dh,041h,028h,051h,029h,0efh,011h,020h,0dah	;99a5   IF MA(Q)=0 THEN
	defb 020h,00eh,096h,005h,020h	;99b0    1430 
	defb 03ah,0a1h,020h,051h,024h,0efh,0ffh,083h,028h,0ffh,093h,028h,051h,029h,02ch,013h,02ch,012h,029h,03ah	;99b5   ELSE Q$=MID$(STR$(Q),2,1):
	defb 089h,020h,00eh,0d2h,005h	;99c9   GOTO 1490
	defb 000h
l1470_fin:

; Se deja
l1480:	defw l1480_fin,1480		;99cf   1480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;99d3   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,073h,02ch,00fh,079h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,00ah	;99df   COPY(10,80)-(115,121),2 TO (10,80),0:
	defb 02ch,00fh,050h,029h,02ch,011h,03ah	;99f7
	defb 089h,020h,00eh,096h,000h	;99fe   GOTO 150
	defb 000h
l1480_fin:

; Pide el disco de datos
l1490:	defw l1490_fin,1490		;9a04   1490
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9a08   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,073h,02ch,00fh,079h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,00ah	;9a14   COPY(10,80)-(115,121),2 TO (10,80),0
	defb 02ch,00fh,050h,029h,02ch,011h	;9a2c
	defb 000h
l1490_fin:
l1500:	defw l1500_fin,1500		;9a33   1500
	defb 059h,0efh,00fh,0a5h,03ah	;9a37   Y=165:
	defb 042h,0efh,047h,058h,03ah	;9a3c   B=GX:
	defb 047h,058h,0efh,058h,059h,03ah	;9a41   GX=XY:
	defb 041h,024h,0efh,022h,02ah,04dh,053h,058h,032h,040h,0c3h,0deh,0b0h,0c0h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,092h,0fah,0e3h	;9a47   A$="*MSX2@テ゛ータテ゛ィスクを いれて スヘ゜ースキーを@おしてくた゛さい。^":
	defb 020h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,040h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,05eh,022h,03ah	;9a5f
	defb 08dh,020h,00eh,044h,007h	;9a75   GOSUB 1860
	defb 000h
l1500_fin:
;     *MSX2 / Mete el disco de datos y pulsa / la barra espaciadora.
l1510:	defw l1510_fin,1510		;9a7b   1510
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9a7f   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0fah,005h,020h	;9a90    1530 
	defb 03ah,0a1h,020h,08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;9a95   ELSE IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,0f0h,005h,020h	;9aac    1520 
	defb 03ah,0a1h,020h,00eh,0e6h,005h	;9ab1   ELSE 1510
	defb 000h
l1510_fin:

; Se deja: el ultimo pueblo guardado sigue siendo el de antes
l1520:	defw l1520_fin,1520		;9ab8   1520
	defb 0bdh,020h,00fh,00fh,03ah	;9abc   COLOR 15:
	defb 08dh,020h,00eh,0e4h,007h,03ah	;9ac1   GOSUB 2020:
	defb 041h,024h,0efh,022h,097h,0fbh,098h,086h,020h,0e1h,08dh,093h,09ch,020h,09ch,0efh,09dh,0a1h,05eh,022h,03ah	;9ac7   A$="きろくを ちゅうし します。^":
	defb 047h,058h,0efh,042h,03ah	;9adc   GX=B:
	defb 08dh,020h,00eh,044h,007h,03ah	;9ae1   GOSUB 1860:
	defb 05fh,053h,04fh,055h,054h,028h,013h,029h,03ah	;9ae7   _SOUT(2):
	defb 089h,020h,00eh,086h,006h	;9af0   GOTO 1670
	defb 000h
l1520_fin:
;     No se guarda.

; Escribe la partida: nombre, 14 numeros, 10 objetos, este pueblo dos veces y las joyas
l1530:	defw l1530_fin,1530		;9af6   1530
	defb 0bdh,020h,00fh,00fh,03ah	;9afa   COLOR 15:
	defb 08dh,020h,00eh,0e4h,007h,03ah	;9aff   GOSUB 2020:
	defb 041h,024h,0efh,022h,097h,0fbh,098h,086h,020h,096h,092h,09ch,020h,09ch,0efh,09dh,0a1h,05eh,022h,03ah	;9b05   A$="きろくを かいし します。^":
	defb 08dh,020h,00eh,044h,007h,03ah	;9b19   GOSUB 1860:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0feh,006h	;9b1f   ON ERROR GOTO 1790
	defb 000h
l1530_fin:
;     Empiezo a guardar.
l1540:	defw l1540_fin,1540		;9b29   1540
	defb 04dh,04fh,0efh,0ffh,097h,028h,00ch,00ah,0dah,029h	;9b2d   MO=PEEK(&HDA0A)
	defb 000h
l1540_fin:
l1550:	defw l1550_fin,1550		;9b38   1550
	defb 0b0h,022h,052h,050h,047h,022h,0f1h,051h,024h,0f1h,022h,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h	;9b3c   OPEN"RPG"+Q$+".DAT" FOR OUTPUT AS#2
	defb 023h,013h	;9b54
	defb 000h
l1550_fin:
l1560:	defw l1560_fin,1560		;9b57   1560
	defb 091h,023h,013h,02ch,04eh,041h,024h	;9b5b   PRINT#2,NA$
	defb 000h
l1560_fin:
l1570:	defw l1570_fin,1570		;9b63   1570
	defb 091h,023h,013h,02ch,048h,050h,028h,011h,029h,03bh,048h,050h,028h,012h,029h,03bh,048h,050h,028h,013h,029h,03bh,048h,050h	;9b67   PRINT#2,HP(0);HP(1);HP(2);HP(3);HP(4);HP(5);HP(6);HP(7);HP(8);HP(9);HP(10);HP(11);HP(12);HP(13)
	defb 028h,014h,029h,03bh,048h,050h,028h,015h,029h,03bh,048h,050h,028h,016h,029h,03bh,048h,050h,028h,017h,029h,03bh,048h,050h	;9b7f
	defb 028h,018h,029h,03bh,048h,050h,028h,019h,029h,03bh,048h,050h,028h,01ah,029h,03bh,048h,050h,028h,00fh,00ah,029h,03bh,048h	;9b97
	defb 050h,028h,00fh,00bh,029h,03bh,048h,050h,028h,00fh,00ch,029h,03bh,048h,050h,028h,00fh,00dh,029h	;9baf
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;9bc3   1580
	defb 091h,023h,013h,02ch,049h,056h,028h,011h,029h,03bh,049h,056h,028h,012h,029h,03bh,049h,056h,028h,013h,029h,03bh,049h,056h	;9bc7   PRINT#2,IV(0);IV(1);IV(2);IV(3);IV(4);IV(5);IV(6);IV(7);IV(8);IV(9)
	defb 028h,014h,029h,03bh,049h,056h,028h,015h,029h,03bh,049h,056h,028h,016h,029h,03bh,049h,056h,028h,017h,029h,03bh,049h,056h	;9bdf
	defb 028h,018h,029h,03bh,049h,056h,028h,019h,029h,03bh,049h,056h,028h,01ah,029h	;9bf7
	defb 000h
l1580_fin:
l1590:	defw l1590_fin,1590		;9c07   1590
	defb 091h,023h,013h,02ch,058h,059h,03bh,047h,058h,03bh,04dh,04fh	;9c0b   PRINT#2,XY;GX;MO
	defb 000h
l1590_fin:

; Guardado
l1600:	defw l1600_fin,1600		;9c18   1600
	defb 0b4h,023h,013h,03ah	;9c1c   CLOSE#2:
	defb 08dh,020h,00eh,0e4h,007h,03ah	;9c20   GOSUB 2020:
	defb 059h,0efh,00fh,0b9h,03ah	;9c26   Y=185:
	defb 041h,024h,0efh,022h,097h,0fbh,098h,0eah,020h,095h,0fch,0f8h,0efh,09ch,0e0h,0a1h,040h,05eh,022h,03ah	;9c2b   A$="きろくは おわりました。@^":
	defb 08dh,020h,00eh,044h,007h,03ah	;9c3f   GOSUB 1860:
	defb 05fh,053h,04fh,055h,054h,028h,013h,029h	;9c45   _SOUT(2)
	defb 000h
l1600_fin:
;     Ya esta guardado.

; Dice cuanta experiencia falta para el nivel siguiente: la suma de 1,2 por el nivel al cuadrado mas 1, menos la que se lleva. Con nivel 30 ya no sube
l1610:	defw l1610_fin,1610		;9c4e   1610
	defb 08bh,020h,048h,050h,028h,011h,029h,0efh,00fh,01eh,020h,0dah	;9c52   IF HP(0)=30 THEN
	defb 020h,00eh,07ch,006h	;9c5e    1660
	defb 000h
l1610_fin:
l1620:	defw l1620_fin,1620		;9c63   1620
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h	;9c67   ON ERROR GOTO 0
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;9c71   1630
	defb 041h,0efh,011h,03ah	;9c75   A=0:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,011h,029h,03ah	;9c79   FOR I=1 TO HP(0):
	defb 041h,0efh,0ffh,085h,028h,041h,0f1h,028h,049h,0f5h,013h,0f3h,01dh,041h,012h,000h,000h,0f1h,012h,029h,029h,03ah	;9c87   A=INT(A+(I^2*1.2+1)):
	defb 083h,03ah	;9c9d   NEXT:
	defb 042h,0efh,041h,0f2h,048h,050h,028h,00fh,00ah,029h	;9c9f   B=A-HP(10)
	defb 000h
l1630_fin:
l1640:	defw l1640_fin,1640		;9caa   1640
	defb 041h,024h,0efh,04eh,041h,024h,0f1h,022h,09bh,0fdh,096h,0deh,020h,0e2h,097h,0deh,0e9h,020h,0dah,0cdh,0deh,0d9h,0e6h,0e5h	;9cae   A$=NA$+"さんか゛ つき゛の レヘ゛ルになるには@^":
	defb 0f9h,0e6h,0eah,040h,05eh,022h,03ah	;9cc6
	defb 08dh,020h,00eh,044h,007h	;9ccd   GOSUB 1860
	defb 000h
l1640_fin:
;     , para llegar al nivel siguiente
l1650:	defw l1650_fin,1650		;9cd3   1650
	defb 041h,024h,0efh,0ffh,083h,028h,0ffh,093h,028h,042h,029h,02ch,013h,02ch,016h,029h,0f1h,022h,0e9h,020h,099h,092h,099h,0fdh	;9cd7   A$=MID$(STR$(B),2,5)+"の けいけんか゛ ひつようて゛す。^":
	defb 096h,0deh,020h,0ebh,0e2h,0f6h,093h,0e3h,0deh,09dh,0a1h,05eh,022h,03ah	;9cef
	defb 08dh,020h,00eh,044h,007h,03ah	;9cfd   GOSUB 1860:
	defb 089h,020h,00eh,086h,006h	;9d03   GOTO 1670
	defb 000h
l1650_fin:
;     puntos de experiencia te faltan.
l1660:	defw l1660_fin,1660		;9d09   1660
	defb 041h,024h,0efh,04eh,041h,024h,0f1h,022h,09bh,0fdh,0eah,020h,09ah,0fah,092h,09ch,0deh,08eh,093h,020h,0dah,0cdh,0deh,0d9h	;9d0d   A$=NA$+"さんは これいし゛ょう レヘ゛ルは@あか゛りません。^":
	defb 0eah,040h,091h,096h,0deh,0f8h,0efh,09eh,0fdh,0a1h,05eh,022h,03ah	;9d25
	defb 08dh,020h,00eh,044h,007h	;9d32   GOSUB 1860
	defb 000h
l1660_fin:
;     ya no puede subir / de nivel.
l1670:	defw l1670_fin,1670		;9d38   1670
	defb 089h,020h,00eh,0aeh,001h	;9d3c   GOTO 430
	defb 000h
l1670_fin:

; Salir: deja la partida en el disco en memoria
l1680:	defw l1680_fin,1680		;9d42   1680
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,052h,045h,054h,055h,052h,04eh,020h	;9d46   '●●●●●●●●●●●   RETURN MAIN
	defb 04dh,041h,049h,04eh	;9d5e
	defb 000h
l1680_fin:
l1690:	defw l1690_fin,1690		;9d63   1690
	defb 08dh,020h,00eh,002h,008h	;9d67   GOSUB 2050
	defb 000h
l1690_fin:
l1700:	defw l1700_fin,1700		;9d6d   1700
	defb 0b0h,022h,04dh,045h,04dh,03ah,052h,050h,047h,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h,013h	;9d71   OPEN"MEM:RPG.DAT" FOR OUTPUT AS#2
	defb 000h
l1700_fin:
l1710:	defw l1710_fin,1710		;9d8a   1710
	defb 091h,023h,013h,02ch,04eh,041h,024h	;9d8e   PRINT#2,NA$
	defb 000h
l1710_fin:
l1720:	defw l1720_fin,1720		;9d96   1720
	defb 091h,023h,013h,02ch,048h,050h,028h,011h,029h,03bh,048h,050h,028h,012h,029h,03bh,048h,050h,028h,013h,029h,03bh,048h,050h	;9d9a   PRINT#2,HP(0);HP(1);HP(2);HP(3);HP(4);HP(5);HP(6);HP(7);HP(8);HP(9);HP(10);HP(11);HP(12);HP(13)
	defb 028h,014h,029h,03bh,048h,050h,028h,015h,029h,03bh,048h,050h,028h,016h,029h,03bh,048h,050h,028h,017h,029h,03bh,048h,050h	;9db2
	defb 028h,018h,029h,03bh,048h,050h,028h,019h,029h,03bh,048h,050h,028h,01ah,029h,03bh,048h,050h,028h,00fh,00ah,029h,03bh,048h	;9dca
	defb 050h,028h,00fh,00bh,029h,03bh,048h,050h,028h,00fh,00ch,029h,03bh,048h,050h,028h,00fh,00dh,029h	;9de2
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;9df6   1730
	defb 091h,023h,013h,02ch,049h,056h,028h,011h,029h,03bh,049h,056h,028h,012h,029h,03bh,049h,056h,028h,013h,029h,03bh,049h,056h	;9dfa   PRINT#2,IV(0);IV(1);IV(2);IV(3);IV(4);IV(5);IV(6);IV(7);IV(8);IV(9)
	defb 028h,014h,029h,03bh,049h,056h,028h,015h,029h,03bh,049h,056h,028h,016h,029h,03bh,049h,056h,028h,017h,029h,03bh,049h,056h	;9e12
	defb 028h,018h,029h,03bh,049h,056h,028h,019h,029h,03bh,049h,056h,028h,01ah,029h	;9e2a
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;9e3a   1740
	defb 091h,023h,013h,02ch,058h,059h,03bh,047h,058h	;9e3e   PRINT#2,XY;GX
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;9e48   1750
	defb 0b4h,023h,013h	;9e4c   CLOSE#2
	defb 000h
l1750_fin:

; Apunta la fila y la columna del pueblo y pasa al campo
l1760:	defw l1760_fin,1760		;9e50   1760
	defb 098h,020h,00ch,001h,0dah,02ch,00fh,019h,03ah	;9e54   POKE &HDA01,25:
	defb 098h,020h,00ch,002h,0dah,02ch,00fh,017h	;9e5d   POKE &HDA02,23
	defb 000h
l1760_fin:
l1770:	defw l1770_fin,1770		;9e66   1770
	defb 095h,020h,0a6h,020h,089h,020h,00eh,026h,007h	;9e6a   ON ERROR GOTO 1830
	defb 000h
l1770_fin:
l1780:	defw l1780_fin,1780		;9e74   1780
	defb 0cfh,022h,04ch,041h,04eh,044h,02eh,042h,049h,04eh,022h,03ah	;9e78   BLOAD"LAND.BIN":
	defb 08ah,022h,04ch,041h,04eh,044h,02eh,042h,041h,053h,022h	;9e84   RUN"LAND.BAS"
	defb 000h
l1780_fin:

; El disco no deja escribir: pide el de datos
l1790:	defw l1790_fin,1790		;9e90   1790
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,045h,052h,052h,04fh,052h	;9e94   '●●●●●●●●●●●   ERROR
	defb 000h
l1790_fin:
l1800:	defw l1800_fin,1800		;9eab   1800
	defb 0a7h,020h,00eh,012h,007h	;9eaf   RESUME 1810
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;9eb5   1810
	defb 0bdh,020h,019h,03ah	;9eb9   COLOR 8:
	defb 08dh,020h,00eh,0e4h,007h,03ah	;9ebd   GOSUB 2020:
	defb 059h,0efh,00fh,0b9h,03ah	;9ec3   Y=185:
	defb 041h,024h,0efh,022h,09ah,0e9h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0e6h,0eah,020h,097h,0fbh,098h,020h,0e3h,0deh,097h,0efh,09eh	;9ec8   A$="この テ゛ィスクには きろく て゛きません。@テ゛ータテ゛ィスクを いれて スヘ゜ースキーを@おしてくた゛さい。^":
	defb 0fdh,0a1h,040h,0c3h,0deh,0b0h,0c0h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,092h,0fah,0e3h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h	;9ee0
	defb 0b0h,086h,040h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,05eh,022h,03ah	;9ef8
	defb 08dh,020h,00eh,044h,007h	;9f07   GOSUB 1860
	defb 000h
l1810_fin:
;     En este disco no se puede guardar. / Mete el disco de datos y pulsa / la barra espaciadora.
l1820:	defw l1820_fin,1820		;9f0d   1820
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9f11   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0fah,005h,020h	;9f22    1530 
	defb 03ah,0a1h,020h,08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;9f27   ELSE IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,0f0h,005h,020h	;9f3e    1520 
	defb 03ah,0a1h,020h,00eh,01ch,007h	;9f43   ELSE 1820
	defb 000h
l1820_fin:

; Pide el disco del programa
l1830:	defw l1830_fin,1830		;9f4a   1830
	defb 0bdh,020h,019h,03ah	;9f4e   COLOR 8:
	defb 059h,0efh,00fh,0a5h,03ah	;9f52   Y=165:
	defb 041h,024h,0efh,022h,0d2h,0b2h,0ddh,0cch,0dfh,0dbh,0b8h,0deh,0d7h,0d1h,0e9h,020h,0eah,092h,08fh,0e0h,020h,0c3h,0deh,0a8h	;9f57   A$="メインフ゜ロク゛ラムの はいった テ゛ィスクを@いれて スヘ゜ースキーを おしてくた゛さい。^":
	defb 0bdh,0b8h,086h,040h,092h,0fah,0e3h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh	;9f6f
	defb 092h,0a1h,05eh,022h,03ah	;9f87
	defb 08dh,020h,00eh,044h,007h,03ah	;9f8c   GOSUB 1860:
	defb 0a7h,020h,00eh,030h,007h,03ah	;9f92   RESUME 1840:
	defb 0bdh,020h,00fh,00fh	;9f98   COLOR 15
	defb 000h
l1830_fin:
;     Mete el disco del programa / y pulsa la barra espaciadora.
l1840:	defw l1840_fin,1840		;9f9d   1840
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9fa1   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;9fb2    LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0eah,006h,020h	;9fc9   GOTO 1770 
	defb 03ah,0a1h,020h,00eh,030h,007h	;9fcf   ELSE 1840
	defb 000h
l1840_fin:

; Escribe A$ letra a letra: "@" es linea nueva y "^" es el final
l1850:	defw l1850_fin,1850		;9fd6   1850   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0cbh	;9fda   '●●●●●●●●●●   メッセーシ゛ ヒョウシ゛
	defb 0aeh,0b3h,0bch,0deh	;9ff2
	defb 000h
l1850_fin:
l1860:	defw l1860_fin,1860		;9ff7   1860
	defb 058h,0efh,00fh,016h,03ah	;9ffb   X=22:
	defb 041h,0efh,012h	;a000   A=1
	defb 000h
l1860_fin:
l1870:	defw l1870_fin,1870		;a004   1870
	defb 08bh,020h,0ffh,083h,028h,041h,024h,02ch,041h,02ch,012h,029h,0efh,022h,040h,022h,020h,0dah	;a008   IF MID$(A$,A,1)="@" THEN
	defb 020h,041h,0efh,041h,0f1h,012h,03ah	;a01a    A=A+1:
	defb 058h,0efh,00fh,016h,03ah	;a021   X=22:
	defb 059h,0efh,059h,0f1h,00fh,00ah,03ah	;a026   Y=Y+10:
	defb 08bh,020h,059h,0efh,00fh,0c3h,020h,0dah	;a02d   IF Y=195 THEN
	defb 020h,08dh,020h,00eh,0e4h,007h,03ah	;a035    GOSUB 2020:
	defb 059h,0efh,00fh,0b9h	;a03c   Y=185
	defb 000h
l1870_fin:
l1880:	defw l1880_fin,1880		;a041   1880
	defb 08bh,020h,0ffh,083h,028h,041h,024h,02ch,041h,02ch,012h,029h,0efh,022h,05eh,022h,020h,0dah	;a045   IF MID$(A$,A,1)="^" THEN
	defb 020h,08eh	;a057    RETURN
	defb 000h
l1880_fin:
l1890:	defw l1890_fin,1890		;a05a   1890
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,011h,03ah	;a05e   PSET(X,Y),0:
	defb 091h,023h,012h,02ch,0ffh,083h,028h,041h,024h,02ch,041h,02ch,012h,029h,03ah	;a067   PRINT#1,MID$(A$,A,1):
	defb 058h,0efh,058h,0f1h,019h,03ah	;a076   X=X+8:
	defb 041h,0efh,041h,0f1h,012h,03ah	;a07c   A=A+1:
	defb 089h,020h,00eh,04eh,007h	;a082   GOTO 1870
	defb 000h
l1890_fin:

; Pregunta si o no; Q = 1 si, 2 no
l1900:	defw l1900_fin,1900		;a088   1900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0cah,0b2h,020h,02fh,020h,0b2h,0b2h,0b4h	;a08c   '●●●●●●●●●●   ハイ / イイエ
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;a0a5   1910
	defb 0d6h,028h,00fh,05ah,02ch,00fh,080h,029h,0f2h,028h,00fh,084h,02ch,00fh,099h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h	;a0a9   COPY(90,128)-(132,153),0 TO (160,48),2:
	defb 02ch,00fh,030h,029h,02ch,013h,03ah	;a0c1
	defb 0afh,028h,00fh,05ah,02ch,00fh,080h,029h,0f2h,028h,00fh,084h,02ch,00fh,099h,029h,02ch,011h,02ch,042h,046h,03ah	;a0c8   LINE(90,128)-(132,153),0,BF:
	defb 0afh,028h,00fh,05ah,02ch,00fh,080h,029h,0f2h,028h,00fh,084h,02ch,00fh,099h,029h,02ch,00fh,00fh,02ch,042h	;a0de   LINE(90,128)-(132,153),15,B
	defb 000h
l1910_fin:
l1920:	defw l1920_fin,1920		;a0f4   1920
	defb 0c2h,028h,00fh,069h,02ch,00fh,084h,029h,03ah	;a0f8   PSET(105,132):
	defb 091h,023h,012h,02ch,022h,0eah,092h,022h,03ah	;a101   PRINT#1,"はい":
	defb 0c2h,028h,00fh,069h,02ch,00fh,08eh,029h,03ah	;a10a   PSET(105,142):
	defb 091h,023h,012h,02ch,022h,092h,092h,094h,022h	;a113   PRINT#1,"いいえ"
	defb 000h
l1920_fin:
;     Si
;     No
l1930:	defw l1930_fin,1930		;a11d   1930
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a121   IF INKEY$<>"" THEN
	defb 020h,00eh,08ah,007h,020h	;a12a    1930 
	defb 03ah,0a1h,020h,059h,0efh,00fh,083h,03ah	;a12f   ELSE Y=131:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,02ch,00fh,00ah,03ah	;a137   PUTSPRITE 0,(96,Y),10:
	defb 051h,0efh,012h	;a146   Q=1
	defb 000h
l1930_fin:
l1940:	defw l1940_fin,1940		;a14a   1940
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;a14e   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;a15e   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;a165    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0bch,007h,020h	;a177    1980 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;a17c   ELSE IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,051h,0efh,013h,03ah	;a193    Q=2:
	defb 089h,020h,00eh,0bch,007h,020h	;a198   GOTO 1980 
	defb 03ah,0a1h,020h,00eh,094h,007h	;a19e   ELSE 1940
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;a1a5   1950
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,059h,0efh,00fh,08dh,020h,0dah	;a1a9   IF S=1 AND Y=141 THEN
	defb 020h,059h,0efh,00fh,083h,03ah	;a1b7    Y=131:
	defb 051h,0efh,012h,03ah	;a1bd   Q=1:
	defb 08dh,020h,00eh,0f8h,007h,03ah	;a1c1   GOSUB 2040:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,02ch,00fh,00ah,03ah	;a1c7   PUTSPRITE 0,(96,Y),10:
	defb 089h,020h,00eh,094h,007h	;a1d6   GOTO 1940
	defb 000h
l1950_fin:
l1960:	defw l1960_fin,1960		;a1dc   1960
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,059h,0efh,00fh,083h,020h,0dah	;a1e0   IF S=5 AND Y=131 THEN
	defb 020h,059h,0efh,00fh,08dh,03ah	;a1ee    Y=141:
	defb 051h,0efh,013h,03ah	;a1f4   Q=2:
	defb 08dh,020h,00eh,0f8h,007h,03ah	;a1f8   GOSUB 2040:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,02ch,00fh,00ah,03ah	;a1fe   PUTSPRITE 0,(96,Y),10:
	defb 089h,020h,00eh,094h,007h	;a20d   GOTO 1940
	defb 000h
l1960_fin:
l1970:	defw l1970_fin,1970		;a213   1970
	defb 089h,020h,00eh,094h,007h	;a217   GOTO 1940
	defb 000h
l1970_fin:
l1980:	defw l1980_fin,1980		;a21d   1980
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;a221   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cah,02ch,00fh,049h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;a22d   COPY(160,48)-(202,73),2 TO (90,128),0:
	defb 02ch,00fh,080h,029h,02ch,011h,03ah	;a245
	defb 08eh	;a24c   RETURN
	defb 000h
l1980_fin:

; El triangulo de "sigue": espera y sube el texto un renglon
l1990:	defw l1990_fin,1990		;a24e   1990   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0bdh	;a252   '●●●●●●●●●●   メッセーシ゛ スクロール
	defb 0b8h,0dbh,0b0h,0d9h	;a26a
	defb 000h
l1990_fin:
l2000:	defw l2000_fin,2000		;a26f   2000
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a273   IF INKEY$<>"" THEN
	defb 020h,00eh,0d0h,007h,020h	;a27c    2000 
	defb 03ah,0a1h,020h,0b3h,0c7h,020h,012h,02ch,028h,00fh,079h,02ch,00fh,0c1h,029h,02ch,00fh,00ah	;a281   ELSE PUTSPRITE 1,(121,193),10
	defb 000h
l2000_fin:
l2010:	defw l2010_fin,2010		;a294   2010
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h	;a298   IF STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;a2b0
	defb 020h,08dh,020h,00eh,0f8h,007h,03ah	;a2bc    GOSUB 2040:
	defb 089h,020h,00eh,0e4h,007h,020h	;a2c3   GOTO 2020 
	defb 03ah,0a1h,020h,00eh,0dah,007h	;a2c9   ELSE 2010
	defb 000h
l2010_fin:
l2020:	defw l2020_fin,2020		;a2d0   2020
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;a2d4   PUTSPRITE 1,(0,215):
	defb 0d6h,028h,00fh,00bh,02ch,00fh,0afh,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,00bh	;a2e0   COPY(11,175)-(249,199),0 TO (11,165),2:
	defb 02ch,00fh,0a5h,029h,02ch,013h,03ah	;a2f8
	defb 0d6h,028h,00fh,00bh,02ch,00fh,0a5h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,00bh	;a2ff   COPY(11,165)-(249,199),2 TO (11,165),0:
	defb 02ch,00fh,0a5h,029h,02ch,011h,03ah	;a317
	defb 08eh	;a31e   RETURN
	defb 000h
l2020_fin:

; Un respiro entre movimientos del cursor
l2030:	defw l2030_fin,2030		;a320   2030   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,04fh,055h,04eh,044h	;a324   '●●●●●●●●●   SOUND
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;a339   2040
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;a33d   FOR I=1 TO 15:
	defb 083h,03ah	;a348   NEXT:
	defb 08eh	;a34a   RETURN
	defb 000h
l2040_fin:

; La musica se va apagando y se para
l2050:	defw l2050_fin,2050		;a34c   2050
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,030h,029h	;a350   _MGSND(4,128,48)
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;a360   2060
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,090h,001h,03ah	;a364   FOR I=1 TO 400:
	defb 083h,03ah	;a370   NEXT:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;a372   _CLRSD:
	defb 08eh	;a379   RETURN
	defb 000h
l2060_fin:

; Los nombres de espadas, armaduras y escudos, con espacios para tapar el anterior
l2070:	defw l2070_fin,2070		;a37b   2070   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,044h,041h,054h,041h,020h,050h,04fh,04fh,04ch	;a37f   '●●●●●●●●●   DATA POOL
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;a398   2080
	defb 084h,020h,022h,0e5h,0e6h,0f3h,0e5h,092h,020h,020h,020h,020h,020h,022h,02ch,022h,0e4h,0deh,093h,0e9h,0e2h,0f9h,097h,0deh	;a39c   DATA "なにもない     ","と゛うのつるき゛  ","ほのおのつるき゛  ","クリスタルソート゛ ","エクスカリハ゛ー  "
	defb 020h,020h,022h,02ch,022h,0eeh,0e9h,095h,0e9h,0e2h,0f9h,097h,0deh,020h,020h,022h,02ch,022h,0b8h,0d8h,0bdh,0c0h,0d9h,0bfh	;a3b4
	defb 0b0h,0c4h,0deh,020h,022h,02ch,022h,0b4h,0b8h,0bdh,0b6h,0d8h,0cah,0deh,0b0h,020h,020h,022h	;a3cc
	defb 000h
l2080_fin:
;     Nada
;     Espada de cobre
;     Espada de fuego
;     Espada de cristal
;     Excalibur
l2090:	defw l2090_fin,2090		;a3df   2090
	defb 084h,020h,022h,0e5h,0e6h,0f3h,0e5h,092h,020h,020h,020h,020h,020h,022h,02ch,022h,0e7h,0e9h,0e9h,0ech,098h,020h,020h,020h	;a3e3   DATA "なにもない     ","ぬののふく     ","くさりかたひ゛ら  ","フ゜レートメイル  ","ト゛ラコ゛ンアーマー"
	defb 020h,020h,022h,02ch,022h,098h,09bh,0f8h,096h,0e0h,0ebh,0deh,0f7h,020h,020h,022h,02ch,022h,0cch,0dfh,0dah,0b0h,0c4h,0d2h	;a3fb
	defb 0b2h,0d9h,020h,020h,022h,02ch,022h,0c4h,0deh,0d7h,0bah,0deh,0ddh,0b1h,0b0h,0cfh,0b0h,022h	;a413
	defb 000h
l2090_fin:
;     Nada
;     Ropa de tela
;     Cota de malla
;     Armadura de placas
;     Armadura de dragon
l2100:	defw l2100_fin,2100		;a426   2100
	defb 084h,020h,022h,0e5h,0e6h,0f3h,0e5h,092h,020h,020h,020h,020h,020h,022h,02ch,022h,097h,0e9h,0e0h,0e3h,020h,020h,020h,020h	;a42a   DATA "なにもない     ","きのたて      ","はか゛ねのたて   ","サファイヤシールト゛","ハイハ゜ーシールト゛"
	defb 020h,020h,022h,02ch,022h,0eah,096h,0deh,0e8h,0e9h,0e0h,0e3h,020h,020h,020h,022h,02ch,022h,0bbh,0cch,0a7h,0b2h,0d4h,0bch	;a442
	defb 0b0h,0d9h,0c4h,0deh,022h,02ch,022h,0cah,0b2h,0cah,0dfh,0b0h,0bch,0b0h,0d9h,0c4h,0deh,022h	;a45a
	defb 000h
l2100_fin:
;     Nada
;     Escudo de madera
;     Escudo de acero
;     Escudo de zafiro
;     Hiperescudo

; La lista sin el emblema
l2110:	defw l2110_fin,2110		;a46d   2110
	defb 084h,020h,022h,0b8h,0d8h,0bdh,0c0h,0d9h,0bfh,0b0h,0c4h,0deh,020h,020h,020h,020h,036h,032h,030h,022h,02ch,022h,0bbh,0cch	;a471   DATA "クリスタルソート゛    620","サファイヤシールト゛   400","? ? ? ? ?   2500","くさりかたひ゛ら      40","フ゜レートメイル     700","こうすい          60","ワイン          400"
	defb 0a7h,0b2h,0d4h,0bch,0b0h,0d9h,0c4h,0deh,020h,020h,020h,034h,030h,030h,022h,02ch,022h,03fh,020h,03fh,020h,03fh,020h,03fh	;a489
	defb 020h,03fh,020h,020h,020h,032h,035h,030h,030h,022h,02ch,022h,098h,09bh,0f8h,096h,0e0h,0ebh,0deh,0f7h,020h,020h,020h,020h	;a4a1
	defb 020h,020h,034h,030h,022h,02ch,022h,0cch,0dfh,0dah,0b0h,0c4h,0d2h,0b2h,0d9h,020h,020h,020h,020h,020h,037h,030h,030h,022h	;a4b9
	defb 02ch,022h,09ah,093h,09dh,092h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,036h,030h,022h,02ch,022h,0dch,0b2h,0ddh	;a4d1
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,034h,030h,030h,022h	;a4e9
	defb 000h
l2110_fin:
;     Espada de cristal 620
;     Escudo de zafiro 400
;     Cota de malla 40
;     Armadura de placas 700
;     Perfume 60
;     Vino 400

; La lista con el emblema
l2120:	defw l2120_fin,2120		;a4f8   2120
	defb 084h,020h,022h,0b8h,0d8h,0bdh,0c0h,0d9h,0bfh,0b0h,0c4h,0deh,020h,020h,020h,020h,036h,032h,030h,022h,02ch,022h,0bbh,0cch	;a4fc   DATA "クリスタルソート゛    620","サファイヤシールト゛   400","ハイハ゜ーシールト゛  2500","くさりかたひ゛ら      40","フ゜レートメイル     700","こうすい          60","ワイン          400"
	defb 0a7h,0b2h,0d4h,0bch,0b0h,0d9h,0c4h,0deh,020h,020h,020h,034h,030h,030h,022h,02ch,022h,0cah,0b2h,0cah,0dfh,0b0h,0bch,0b0h	;a514
	defb 0d9h,0c4h,0deh,020h,020h,032h,035h,030h,030h,022h,02ch,022h,098h,09bh,0f8h,096h,0e0h,0ebh,0deh,0f7h,020h,020h,020h,020h	;a52c
	defb 020h,020h,034h,030h,022h,02ch,022h,0cch,0dfh,0dah,0b0h,0c4h,0d2h,0b2h,0d9h,020h,020h,020h,020h,020h,037h,030h,030h,022h	;a544
	defb 02ch,022h,09ah,093h,09dh,092h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,036h,030h,022h,02ch,022h,0dch,0b2h,0ddh	;a55c
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,034h,030h,030h,022h	;a574
	defb 000h
l2120_fin:
;     Espada de cristal 620
;     Escudo de zafiro 400
;     Hiperescudo 2500
;     Cota de malla 40
;     Armadura de placas 700
;     Perfume 60
;     Vino 400

; Los nombres, sin y con el emblema
l2130:	defw l2130_fin,2130		;a583   2130
	defb 084h,020h,022h,0b8h,0d8h,0bdh,0c0h,0d9h,0bfh,0b0h,0c4h,0deh,022h,02ch,022h,0bbh,0cch,0a7h,0b2h,0d4h,0bch,0b0h,0d9h,0c4h	;a587   DATA "クリスタルソート゛","サファイヤシールト゛","? ? ? ? ? ","くさりかたひ゛ら","フ゜レートメイル","こうすい","ワイン"
	defb 0deh,022h,02ch,022h,03fh,020h,03fh,020h,03fh,020h,03fh,020h,03fh,020h,022h,02ch,022h,098h,09bh,0f8h,096h,0e0h,0ebh,0deh	;a59f
	defb 0f7h,022h,02ch,022h,0cch,0dfh,0dah,0b0h,0c4h,0d2h,0b2h,0d9h,022h,02ch,022h,09ah,093h,09dh,092h,022h,02ch,022h,0dch,0b2h	;a5b7
	defb 0ddh,022h	;a5cf
	defb 000h
l2130_fin:
;     Espada de cristal
;     Escudo de zafiro
;     Cota de malla
;     Armadura de placas
;     Perfume
;     Vino
l2140:	defw l2140_fin,2140		;a5d2   2140
	defb 084h,020h,022h,0b8h,0d8h,0bdh,0c0h,0d9h,0bfh,0b0h,0c4h,0deh,022h,02ch,022h,0bbh,0cch,0a7h,0b2h,0d4h,0bch,0b0h,0d9h,0c4h	;a5d6   DATA "クリスタルソート゛","サファイヤシールト゛","ハイハ゜ーシールト゛","くさりかたひ゛ら","フ゜レートメイル","こうすい","ワイン"
	defb 0deh,022h,02ch,022h,0cah,0b2h,0cah,0dfh,0b0h,0bch,0b0h,0d9h,0c4h,0deh,022h,02ch,022h,098h,09bh,0f8h,096h,0e0h,0ebh,0deh	;a5ee
	defb 0f7h,022h,02ch,022h,0cch,0dfh,0dah,0b0h,0c4h,0d2h,0b2h,0d9h,022h,02ch,022h,09ah,093h,09dh,092h,022h,02ch,022h,0dch,0b2h	;a606
	defb 0ddh,022h	;a61e
	defb 000h
l2140_fin:
;     Espada de cristal
;     Escudo de zafiro
;     Hiperescudo
;     Cota de malla
;     Armadura de placas
;     Perfume
;     Vino

; Los precios
l2150:	defw l2150_fin,2150		;a621   2150
	defb 084h,020h,036h,032h,030h,02ch,034h,030h,030h,02ch,032h,035h,030h,030h,02ch,034h,030h,02ch,037h,030h,030h,02ch,036h,030h	;a625   DATA 620,400,2500,40,700,60,400
	defb 02ch,034h,030h,030h	;a63d
	defb 000h
l2150_fin:

; Lo que suma cada armadura y cada escudo
l2160:	defw l2160_fin,2160		;a642   2160
	defb 084h,020h,030h,02ch,034h,02ch,031h,032h,02ch,032h,031h,02ch,033h,032h	;a646   DATA 0,4,12,21,32
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;a655   2170
	defb 084h,020h,030h,02ch,034h,02ch,039h,02ch,031h,037h,02ch,032h,036h	;a659   DATA 0,4,9,17,26
	defb 000h
l2170_fin:

; No hay mas lineas
	defw 00000h		;a667

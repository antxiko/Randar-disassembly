; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - MATI1.BAS: el pueblo 1, 195 lineas
; Es el fichero MATI1.BAS. El mismo programa, solo en texto: src/mati1.bas. Generado por tools/programa.py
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
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,0cfh,0c1h,020h,031h	;8005   '●●●●     マチ 1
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
	defb 058h,059h,0efh,00ch,05eh,0d8h	;8137   XY=&HD85E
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
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,037h,02ch,00fh,043h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h,02ch,00fh	;81e3   COPY(0,0)-(55,67),1 TO (53,47),0
	defb 02fh,029h,02ch,011h	;81fb
	defb 000h
l160_fin:
l170:	defw l170_fin,170		;8200   170
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8204   IF INKEY$<>"" THEN
	defb 020h,00eh,0aah,000h,020h	;820d    170 
	defb 03ah,0a1h,020h,0bdh,020h,00fh,00fh	;8212   ELSE COLOR 15
	defb 000h
l170_fin:

; El menu: posada, hablar, comprar, salir y guardar
l180:	defw l180_fin,180		;821a   180
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;821e   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,0f4h,0e4h,0deh,0f4h,0e6h,0eah,092h,0f9h,020h,020h,020h,020h,020h,020h,0efh,0e1h,096h,0f7h,0e3h	;8227   PRINT#1,"やと゛やにはいる      まちからて゛る"
	defb 0deh,0f9h,022h	;823f
	defb 000h
l180_fin:
;     Ir a la posada / Salir del pueblo
l190:	defw l190_fin,190		;8243   190
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;8247   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0eah,0e5h,09ch,086h,09dh,0f9h,020h,020h,020h,020h,020h,020h,020h,020h,097h,0fbh,098h,09dh,0f9h	;8250   PRINT#1,"はなしをする        きろくする  "
	defb 020h,020h,022h	;8268
	defb 000h
l190_fin:
;     Hablar / Guardar
l200:	defw l200_fin,200		;826c   200
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;8270   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,096h,092h,0f3h,0e9h,086h,09dh,0f9h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8279   PRINT#1,"かいものをする              ":
	defb 020h,020h,022h,03ah	;8291
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,00fh,02ch,00fh,0a4h,029h,02ch,00fh,00ah,03ah	;8295   PUTSPRITE 0,(15,164),10:
	defb 058h,0efh,00fh,00fh,03ah	;82a5   X=15:
	defb 059h,0efh,00fh,0a4h,03ah	;82aa   Y=164:
	defb 051h,0efh,012h	;82af   Q=1
	defb 000h
l200_fin:
;     Comprar

; Mueve el cursor; Q es la opcion
l210:	defw l210_fin,210		;82b3   210
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;82b7   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;82c7   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;82ce    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,018h,001h,020h	;82e0    280 
	defb 03ah,0a1h,020h,00eh,0d2h,000h	;82e5   ELSE 210
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;82ec   220
	defb 095h,020h,053h,020h,089h,020h,00eh,0e6h,000h,02ch,00eh,0d2h,000h,02ch,00eh,0f0h,000h,02ch,00eh,0d2h,000h,02ch,00eh,0fah	;82f0   ON S GOTO 230,210,240,210,250,210,260,210
	defb 000h,02ch,00eh,0d2h,000h,02ch,00eh,004h,001h,02ch,00eh,0d2h,000h	;8308
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;8316   230
	defb 08bh,020h,059h,0efh,00fh,0a4h,020h,0dah	;831a   IF Y=164 THEN
	defb 020h,00eh,0d2h,000h,020h	;8322    210 
	defb 03ah,0a1h,020h,059h,0efh,059h,0f2h,00fh,00ah,03ah	;8327   ELSE Y=Y-10:
	defb 051h,0efh,051h,0f2h,012h,03ah	;8331   Q=Q-1:
	defb 089h,020h,00eh,00eh,001h	;8337   GOTO 270
	defb 000h
l230_fin:
l240:	defw l240_fin,240		;833d   240
	defb 08bh,020h,058h,0efh,00fh,07fh,020h,0f7h,020h,059h,0efh,00fh,0b8h,020h,0dah	;8341   IF X=127 OR Y=184 THEN
	defb 020h,00eh,0d2h,000h,020h	;8350    210 
	defb 03ah,0a1h,020h,058h,0efh,00fh,07fh,03ah	;8355   ELSE X=127:
	defb 051h,0efh,051h,0f1h,014h,03ah	;835d   Q=Q+3:
	defb 089h,020h,00eh,00eh,001h	;8363   GOTO 270
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;8369   250
	defb 08bh,020h,059h,0efh,00fh,0b8h,020h,0f7h,020h,059h,0efh,00fh,0aeh,020h,0f6h,020h,058h,0efh,00fh,07fh,020h,0dah	;836d   IF Y=184 OR Y=174 AND X=127 THEN
	defb 020h,00eh,0d2h,000h,020h	;8383    210 
	defb 03ah,0a1h,020h,059h,0efh,059h,0f1h,00fh,00ah,03ah	;8388   ELSE Y=Y+10:
	defb 051h,0efh,051h,0f1h,012h,03ah	;8392   Q=Q+1:
	defb 089h,020h,00eh,00eh,001h	;8398   GOTO 270
	defb 000h
l250_fin:
l260:	defw l260_fin,260		;839e   260
	defb 08bh,020h,058h,0efh,00fh,00fh,020h,0dah	;83a2   IF X=15 THEN
	defb 020h,00eh,0d2h,000h,020h	;83aa    210 
	defb 03ah,0a1h,020h,058h,0efh,00fh,00fh,03ah	;83af   ELSE X=15:
	defb 051h,0efh,051h,0f2h,014h,03ah	;83b7   Q=Q-3:
	defb 089h,020h,00eh,00eh,001h	;83bd   GOTO 270
	defb 000h
l260_fin:
l270:	defw l270_fin,270		;83c3   270
	defb 0b3h,0c7h,020h,011h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00ah,03ah	;83c7   PUTSPRITE 0,(X,Y),10:
	defb 08dh,020h,00eh,026h,007h,03ah	;83d5   GOSUB 1830:
	defb 089h,020h,00eh,0d2h,000h	;83db   GOTO 210
	defb 000h
l270_fin:

; A lo que se haya elegido
l280:	defw l280_fin,280		;83e1   280
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;83e5   PUTSPRITE 0,(0,215):
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;83f1   LINE(11,161)-(249,199),0,BF:
	defb 095h,020h,051h,020h,089h,020h,00eh,022h,001h,02ch,00eh,0c2h,001h,02ch,00eh,0d0h,002h,02ch,00eh,0beh,005h,02ch,00eh,042h	;8407   ON Q GOTO 290,450,720,1470,1090
	defb 004h	;841f
	defb 000h
l280_fin:

; La posada: dice el precio y pregunta
l290:	defw l290_fin,290		;8421   290
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0d4h,0c4h,0deh,0d4h	;8425   '●●●●●●●●●●   ヤト゛ヤ
	defb 000h
l290_fin:
l300:	defw l300_fin,300		;843a   300
	defb 0d6h,028h,00fh,0a8h,02ch,011h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,043h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h,02ch	;843e   COPY(168,0)-(223,67),1 TO (53,47),0
	defb 00fh,02fh,029h,02ch,011h	;8456
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;845c   310
	defb 059h,0efh,00fh,0a5h,03ah	;8460   Y=165:
	defb 041h,024h,0efh,022h,092h,0f7h,08fh,09ch,08ch,092h,0efh,09eh,0a1h,040h,0ebh,0e4h,0eah,0deh,0fdh,020h,036h,047h,04ch,0e3h	;8465   A$="いらっしゃいませ。@ひとは゛ん 6GLて゛すか゛ おとまりになりますか?^":
	defb 0deh,09dh,096h,0deh,020h,095h,0e4h,0efh,0f8h,0e6h,0e5h,0f8h,0efh,09dh,096h,03fh,05eh,022h,03ah	;847d
	defb 08dh,020h,00eh,072h,006h	;8490   GOSUB 1650
	defb 000h
l310_fin:
;     Bienvenido. / Una noche son 6 GL. Se queda?
l320:	defw l320_fin,320		;8496   320
	defb 08dh,020h,00eh,09ah,006h,03ah	;849a   GOSUB 1690:
	defb 08bh,020h,051h,0efh,012h,020h,0dah	;84a0   IF Q=1 THEN
	defb 020h,00eh,054h,001h	;84a7    340
	defb 000h
l320_fin:

; "Vuelva cuando quiera"
l330:	defw l330_fin,330		;84ac   330
	defb 059h,0efh,00fh,0b9h,03ah	;84b0   Y=185:
	defb 041h,024h,0efh,022h,0efh,0e0h,020h,095h,0e0h,0e1h,0f6h,0f8h,098h,0e0h,0deh,09bh,092h,0a1h,05eh,022h,03ah	;84b5   A$="また おたちよりくた゛さい。^":
	defb 08dh,020h,00eh,072h,006h,03ah	;84ca   GOSUB 1650:
	defb 089h,020h,00eh,0aeh,001h	;84d0   GOTO 430
	defb 000h
l330_fin:
;     Vuelva cuando quiera.

; No llega el dinero
l340:	defw l340_fin,340		;84d6   340
	defb 08bh,020h,048h,050h,028h,01ah,029h,0f0h,017h,020h,0dah	;84da   IF HP(9)<6 THEN
	defb 020h,059h,0efh,00fh,0b9h,03ah	;84e5    Y=185:
	defb 041h,024h,0efh,022h,0f3h,093h,09ch,0fch,099h,091h,0f8h,0efh,09eh,0fdh,096h,0deh,020h,095h,096h,0e8h,096h,0deh,0e0h,0f8h	;84eb   A$="もうしわけありませんか゛ おかねか゛たりないようて゛す。@また おたちよりくた゛さい。^":
	defb 0e5h,092h,0f6h,093h,0e3h,0deh,09dh,0a1h,040h,0efh,0e0h,020h,095h,0e0h,0e1h,0f6h,0f8h,098h,0e0h,0deh,09bh,092h,0a1h,05eh	;8503
	defb 022h,03ah	;851b
	defb 08dh,020h,00eh,072h,006h,03ah	;851d   GOSUB 1650:
	defb 089h,020h,00eh,04ah,001h	;8523   GOTO 330
	defb 000h
l340_fin:
;     Lo siento mucho, pero no le llega el dinero. / Vuelva cuando quiera.

; Cobra y llena HP y MP
l350:	defw l350_fin,350		;8529   350
	defb 059h,0efh,00fh,0b9h,03ah	;852d   Y=185:
	defb 041h,024h,0efh,022h,0e3h,0deh,0eah,020h,09ah,0deh,0f5h,08fh,098h,0f8h,095h,0f4h,09dh,0f0h,098h,0e0h,0deh,09bh,092h,0a1h	;8532   A$="て゛は こ゛ゆっくりおやすみくた゛さい。^":
	defb 05eh,022h,03ah	;854a
	defb 08dh,020h,00eh,072h,006h,03ah	;854d   GOSUB 1650:
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f2h,017h,03ah	;8553   HP(9)=HP(9)-6:
	defb 048h,050h,028h,012h,029h,0efh,048h,050h,028h,018h,029h,03ah	;8561   HP(1)=HP(7):
	defb 048h,050h,028h,013h,029h,0efh,048h,050h,028h,019h,029h	;856d   HP(2)=HP(8)
	defb 000h
l350_fin:
;     Que descanse.

; Noche: apaga la pantalla, repinta los numeros y la enciende
l360:	defw l360_fin,360		;8579   360
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f6h,020h,00ch,0bfh,000h,03ah	;857d   VDP(1)=VDP(1) AND &HBF:
	defb 08dh,020h,00eh,030h,007h	;858d   GOSUB 1840
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;8593   370
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00ah	;8597   FOR I=0 TO 10
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;85a2   380
	defb 0c2h,028h,00fh,0d2h,02ch,049h,0f3h,01ah,0f1h,00fh,014h,029h,03ah	;85a6   PSET(210,I*9+20):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,049h,029h	;85b3   PRINT#1,USING"&   &";MID$(STR$(HP(I)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;85cb
	defb 083h	;85d2   NEXT
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;85d4   390
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;85d8   LINE(11,161)-(249,199),0,BF
	defb 000h
l390_fin:
l400:	defw l400_fin,400		;85ee   400
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f7h,020h,00ch,040h,000h,03ah	;85f2   VDP(1)=VDP(1) OR &H40:
	defb 05fh,053h,04fh,055h,054h,028h,013h,029h	;8602   _SOUT(2)
	defb 000h
l400_fin:

; "Buenos dias", y cuanto falta para el nivel siguiente
l410:	defw l410_fin,410		;860b   410
	defb 059h,0efh,00fh,0a5h,03ah	;860f   Y=165:
	defb 041h,024h,0efh,022h,095h,0eah,0f6h,093h,020h,09ah,0deh,09bh,0deh,092h,0efh,09dh,0a1h,040h,0e3h,0deh,0eah,020h,095h,097h	;8614   A$="おはよう こ゛さ゛います。@て゛は おきをつけて いってらっしゃいませ。^"
	defb 086h,0e2h,099h,0e3h,020h,092h,08fh,0e3h,0f7h,08fh,09ch,08ch,092h,0efh,09eh,0a1h,05eh,022h	;862c
	defb 000h
l410_fin:
;     Buenos dias. / Tenga cuidado en el camino.
l420:	defw l420_fin,420		;863f   420
	defb 08dh,020h,00eh,072h,006h,03ah	;8643   GOSUB 1650:
	defb 059h,0efh,00fh,0b9h,03ah	;8649   Y=185:
	defb 089h,020h,00eh,078h,005h	;864e   GOTO 1400
	defb 000h
l420_fin:

; Espera una tecla y vuelve al menu
l430:	defw l430_fin,430		;8654   430
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;8658   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh	;8670
	defb 00dh,029h,020h,0dah	;8688
	defb 020h,0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;868c    LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0a0h,000h,020h	;86a3   GOTO 160 
	defb 03ah,0a1h,020h,00eh,0aeh,001h	;86a9   ELSE 430
	defb 000h
l430_fin:

; Espera una tecla y vuelve a la lista de vecinos
l440:	defw l440_fin,440		;86b0   440
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,011h,029h,020h	;86b4   IF STICK(0) OR STICK(1) OR STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh	;86cc
	defb 00dh,029h,020h,0dah	;86e4
	defb 020h,0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;86e8    LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0c2h,001h,020h	;86ff   GOTO 450 
	defb 03ah,0a1h,020h,00eh,0b8h,001h	;8705   ELSE 440
	defb 000h
l440_fin:

; Los vecinos con los que se puede hablar
l450:	defw l450_fin,450		;870c   450
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0cah,0c5h,0bch	;8710   '●●●●●●●●●●   ハナシ
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;8724   460
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,037h,02ch,00fh,043h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h,02ch,00fh	;8728   COPY(0,0)-(55,67),1 TO (53,47),0
	defb 02fh,029h,02ch,011h	;8740
	defb 000h
l460_fin:
l470:	defw l470_fin,470		;8745   470
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8749   IF INKEY$<>"" THEN
	defb 020h,00eh,0d6h,001h	;8752    470
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;8757   480
	defb 0c2h,028h,00fh,016h,02ch,00fh,0a5h,029h,03ah	;875b   PSET(22,165):
	defb 091h,023h,012h,02ch,022h,0efh,0eeh,093h,095h,0eah,0deh,0eah,0deh,020h,020h,020h,020h,020h,020h,0c9h,0ceh,0deh,0d8h,022h	;8764   PRINT#1,"まほうおは゛は゛      ノホ゛リ"
	defb 000h
l480_fin:
;     La bruja / Nobori
l490:	defw l490_fin,490		;877d   490
	defb 0c2h,028h,00fh,016h,02ch,00fh,0afh,029h,03ah	;8781   PSET(22,175):
	defb 091h,023h,012h,02ch,022h,0b1h,0ddh,0b8h,09ch,0deh,092h,020h,020h,020h,020h,020h,020h,020h,020h,0b8h,0c6h,0b5h,0cah,0d7h	;878a   PRINT#1,"アンクし゛い        クニオハラ"
	defb 022h	;87a2
	defb 000h
l490_fin:
;     El abuelo Anku / Kuniohara
l500:	defw l500_fin,500		;87a4   500
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b9h,029h,03ah	;87a8   PSET(22,185):
	defb 091h,023h,012h,02ch,022h,0bah,0deh,0d8h,0bbh,0ddh,020h,020h,020h,020h,020h,020h,020h,020h,020h,0bah,0cfh,0ddh,0c4h,0deh	;87b1   PRINT#1,"コ゛リサン         コマント゛にもと゛る"
	defb 0e6h,0f3h,0e4h,0deh,0f9h,022h	;87c9
	defb 000h
l500_fin:
;     Gorisan / Volver a las ordenes

; Elige vecino
l510:	defw l510_fin,510		;87d0   510
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,00fh,02ch,00fh,0a4h,029h,02ch,00fh,00ah,03ah	;87d4   PUTSPRITE 0,(15,164),10:
	defb 058h,0efh,00fh,00fh,03ah	;87e4   X=15:
	defb 059h,0efh,00fh,0a4h,03ah	;87e9   Y=164:
	defb 051h,0efh,012h	;87ee   Q=1
	defb 000h
l510_fin:
l520:	defw l520_fin,520		;87f2   520
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;87f6   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;8806   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;880d    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,04eh,002h,020h	;881f    590 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8824   ELSE IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,062h,002h,020h	;883b    610 
	defb 03ah,0a1h,020h,00eh,008h,002h	;8840   ELSE 520
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;8847   530
	defb 095h,020h,053h,020h,089h,020h,00eh,01ch,002h,02ch,00eh,008h,002h,02ch,00eh,026h,002h,02ch,00eh,008h,002h,02ch,00eh,030h	;884b   ON S GOTO 540,520,550,520,560,520,570,520
	defb 002h,02ch,00eh,008h,002h,02ch,00eh,03ah,002h,02ch,00eh,008h,002h	;8863
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;8871   540
	defb 08bh,020h,059h,0efh,00fh,0a4h,020h,0dah	;8875   IF Y=164 THEN
	defb 020h,00eh,008h,002h,020h	;887d    520 
	defb 03ah,0a1h,020h,059h,0efh,059h,0f2h,00fh,00ah,03ah	;8882   ELSE Y=Y-10:
	defb 051h,0efh,051h,0f2h,012h,03ah	;888c   Q=Q-1:
	defb 089h,020h,00eh,044h,002h	;8892   GOTO 580
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;8898   550
	defb 08bh,020h,058h,0efh,00fh,07fh,020h,0dah	;889c   IF X=127 THEN
	defb 020h,00eh,008h,002h,020h	;88a4    520 
	defb 03ah,0a1h,020h,058h,0efh,00fh,07fh,03ah	;88a9   ELSE X=127:
	defb 051h,0efh,051h,0f1h,014h,03ah	;88b1   Q=Q+3:
	defb 089h,020h,00eh,044h,002h	;88b7   GOTO 580
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;88bd   560
	defb 08bh,020h,059h,0efh,00fh,0b8h,020h,0dah	;88c1   IF Y=184 THEN
	defb 020h,00eh,008h,002h,020h	;88c9    520 
	defb 03ah,0a1h,020h,059h,0efh,059h,0f1h,00fh,00ah,03ah	;88ce   ELSE Y=Y+10:
	defb 051h,0efh,051h,0f1h,012h,03ah	;88d8   Q=Q+1:
	defb 089h,020h,00eh,044h,002h	;88de   GOTO 580
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;88e4   570
	defb 08bh,020h,058h,0efh,00fh,00fh,020h,0dah	;88e8   IF X=15 THEN
	defb 020h,00eh,008h,002h,020h	;88f0    520 
	defb 03ah,0a1h,020h,058h,0efh,00fh,00fh,03ah	;88f5   ELSE X=15:
	defb 051h,0efh,051h,0f2h,014h,03ah	;88fd   Q=Q-3:
	defb 089h,020h,00eh,044h,002h	;8903   GOTO 580
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;8909   580
	defb 0b3h,0c7h,020h,011h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00ah,03ah	;890d   PUTSPRITE 0,(X,Y),10:
	defb 08dh,020h,00eh,026h,007h,03ah	;891b   GOSUB 1830:
	defb 089h,020h,00eh,008h,002h	;8921   GOTO 520
	defb 000h
l580_fin:

; A lo que dice cada uno
l590:	defw l590_fin,590		;8927   590
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;892b   PUTSPRITE 0,(0,215):
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h	;8937   LINE(11,161)-(249,199),0,BF
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;894d   600
	defb 095h,020h,051h,020h,089h,020h,00eh,06ch,002h,02ch,00eh,080h,002h,02ch,00eh,094h,002h,02ch,00eh,0a8h,002h,02ch,00eh,0bch	;8951   ON Q GOTO 620,640,660,680,700,610
	defb 002h,02ch,00eh,062h,002h	;8969
	defb 000h
l600_fin:

; Vuelve al menu
l610:	defw l610_fin,610		;896f   610
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8973   PUTSPRITE 0,(0,215):
	defb 0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;897f   LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,0aah,000h	;8995   GOTO 170
	defb 000h
l610_fin:

; Lo que dice cada vecino, con su dibujo
l620:	defw l620_fin,620		;899b   620
	defb 0d6h,028h,00fh,070h,02ch,00fh,044h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h	;899f   COPY(112,68)-(167,135),1 TO (53,47),0
	defb 02ch,00fh,02fh,029h,02ch,011h	;89b7
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;89be   630
	defb 059h,0efh,00fh,0a5h,03ah	;89c2   Y=165:
	defb 041h,024h,0efh,022h,02ah,0efh,0eeh,093h,095h,0eah,0deh,0eah,0deh,040h,0fch,09ch,0eah,020h,035h,0e2h,0e9h,0efh,0eeh,093h	;89c7   A$="*まほうおは゛は゛@わしは 5つのまほうを しっているか゛@しんのゆうしゃは 8つのまほうを つかいこなせる@そうし゛ゃ。^":
	defb 086h,020h,09ch,08fh,0e3h,092h,0f9h,096h,0deh,040h,09ch,0fdh,0e9h,0f5h,093h,09ch,08ch,0eah,020h,038h,0e2h,0e9h,0efh,0eeh	;89df
	defb 093h,086h,020h,0e2h,096h,092h,09ah,0e5h,09eh,0f9h,040h,09fh,093h,09ch,0deh,08ch,0a1h,05eh,022h,03ah	;89f7
	defb 08dh,020h,00eh,072h,006h,03ah	;8a0b   GOSUB 1650:
	defb 089h,020h,00eh,0b8h,001h	;8a11   GOTO 440
	defb 000h
l630_fin:
;     *La bruja / Yo se cinco hechizos, pero dicen / que el verdadero heroe / domina ocho.
l640:	defw l640_fin,640		;8a17   640
	defb 0d6h,028h,011h,02ch,00fh,044h,029h,0f2h,028h,00fh,037h,02ch,00fh,087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h,02ch	;8a1b   COPY(0,68)-(55,135),1 TO (53,47),0
	defb 00fh,02fh,029h,02ch,011h	;8a33
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;8a39   650
	defb 059h,0efh,00fh,0a5h,03ah	;8a3d   Y=165:
	defb 041h,024h,0efh,022h,02ah,0b1h,0ddh,0b8h,09ch,0deh,092h,040h,09ah,0e9h,098h,0e6h,0eah,020h,0c8h,0bdh,0c3h,0a8h,0a5h,0d9h	;8a42   A$="*アンクし゛い@このくには ネスティ・ルハ゛という まおうか゛@のっとって しまったのし゛ゃ。@はやく まおうを たおしておくれ。^":
	defb 0cah,0deh,0e4h,092h,093h,020h,0efh,095h,093h,096h,0deh,040h,0e9h,08fh,0e4h,08fh,0e3h,020h,09ch,0efh,08fh,0e0h,0e9h,09ch	;8a5a
	defb 0deh,08ch,0a1h,040h,0eah,0f4h,098h,020h,0efh,095h,093h,086h,020h,0e0h,095h,09ch,0e3h,095h,098h,0fah,0a1h,05eh,022h,03ah	;8a72
	defb 08dh,020h,00eh,072h,006h,03ah	;8a8a   GOSUB 1650:
	defb 089h,020h,00eh,0b8h,001h	;8a90   GOTO 440
	defb 000h
l650_fin:
;     *El abuelo Anku / Un rey demonio llamado Nesty Ruba / se ha apoderado de este pais. / Vencelo cuanto antes.
l660:	defw l660_fin,660		;8a96   660
	defb 0d6h,028h,00fh,038h,02ch,00fh,044h,029h,0f2h,028h,00fh,06eh,02ch,00fh,087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h	;8a9a   COPY(56,68)-(110,135),1 TO (53,47),0
	defb 02ch,00fh,02fh,029h,02ch,011h	;8ab2
	defb 000h
l660_fin:
l670:	defw l670_fin,670		;8ab9   670
	defb 059h,0efh,00fh,0a5h,03ah	;8abd   Y=165:
	defb 041h,024h,0efh,022h,02ah,0bah,0deh,0d8h,0bbh,0ddh,040h,0e4h,0deh,093h,098h,0e2h,0e6h,0eah,020h,093h,096h,0e2h,0e6h,020h	;8ac2   A$="*コ゛リサン@と゛うくつには うかつに はいらないほうか゛ いいせ゛。^":
	defb 0eah,092h,0f7h,0e5h,092h,0eeh,093h,096h,0deh,020h,092h,092h,09eh,0deh,0a1h,05eh,022h,03ah	;8ada
	defb 08dh,020h,00eh,072h,006h,03ah	;8aec   GOSUB 1650:
	defb 089h,020h,00eh,0b8h,001h	;8af2   GOTO 440
	defb 000h
l670_fin:
;     *Gorisan / Mas vale no meterse en las cuevas / a la ligera.
l680:	defw l680_fin,680		;8af8   680
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,044h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h	;8afc   COPY(168,68)-(223,135),1 TO (53,47),0
	defb 02ch,00fh,02fh,029h,02ch,011h	;8b14
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;8b1b   690
	defb 059h,0efh,00fh,0a5h,03ah	;8b1f   Y=165:
	defb 041h,024h,0efh,022h,02ah,0c9h,0ceh,0deh,0d8h,040h,09ah,0e9h,098h,0e6h,0eah,020h,033h,0e2h,0e9h,0efh,0e1h,020h,033h,0e2h	;8b24   A$="*ノホ゛リ@このくには 3つのまち 3つのと゛うくつ 1つのしろか゛@あるんた゛。^":
	defb 0e9h,0e4h,0deh,093h,098h,0e2h,020h,031h,0e2h,0e9h,09ch,0fbh,096h,0deh,040h,091h,0f9h,0fdh,0e0h,0deh,0a1h,05eh,022h,03ah	;8b3c
	defb 08dh,020h,00eh,072h,006h,03ah	;8b54   GOSUB 1650:
	defb 089h,020h,00eh,0b8h,001h	;8b5a   GOTO 440
	defb 000h
l690_fin:
;     *Nobori / En este pais hay tres pueblos, / tres cuevas y un castillo.
l700:	defw l700_fin,700		;8b60   700
	defb 0d6h,028h,00fh,038h,02ch,00fh,044h,029h,0f2h,028h,00fh,06eh,02ch,00fh,087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h	;8b64   COPY(56,68)-(110,135),1 TO (53,47),0
	defb 02ch,00fh,02fh,029h,02ch,011h	;8b7c
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;8b83   710
	defb 059h,0efh,00fh,0a5h,03ah	;8b87   Y=165:
	defb 041h,024h,0efh,022h,02ah,0b8h,0c6h,0b5h,0cah,0d7h,040h,0efh,0eeh,093h,0e9h,0e0h,0efh,086h,020h,0f3h,08fh,0e3h,092h,0f9h	;8b8c   A$="*クニオハラ@まほうのたまを もっていると MPか゛@へらなくなるんた゛って。^":
	defb 0e4h,020h,04dh,050h,096h,0deh,040h,0edh,0f7h,0e5h,098h,0e5h,0f9h,0fdh,0e0h,0deh,08fh,0e3h,0a1h,05eh,022h,03ah	;8ba4
	defb 08dh,020h,00eh,072h,006h,03ah	;8bba   GOSUB 1650:
	defb 089h,020h,00eh,0b8h,001h	;8bc0   GOTO 440
	defb 000h
l710_fin:
;     *Kuniohara / Dicen que con el orbe magico / los MP dejan de bajar.

; La tienda: pregunta si se quiere ver lo que hay
l720:	defw l720_fin,720		;8bc6   720
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0b6h,0b2h,0d3h,0c9h	;8bca   '●●●●●●●●●●   カイモノ
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;8bdf   730
	defb 0d6h,028h,00fh,070h,02ch,011h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,043h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,035h,02ch	;8be3   COPY(112,0)-(167,67),1 TO (53,47),0
	defb 00fh,02fh,029h,02ch,011h	;8bfb
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;8c01   740
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8c05   IF INKEY$<>"" THEN
	defb 020h,00eh,0e4h,002h	;8c0e    740
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8c13   750
	defb 059h,0efh,00fh,0a5h,03ah	;8c17   Y=165:
	defb 041h,024h,0efh,022h,02ah,0f0h,09eh,0e9h,09ch,08dh,09ch,0deh,0fdh,040h,09ah,09ah,0eah,020h,0e5h,0fdh,0e3h,0deh,0f3h,020h	;8c1c   A$="*みせのしゅし゛ん@ここは なんて゛も うっている みせた゛。@うっているものを みるかい?^":
	defb 093h,08fh,0e3h,092h,0f9h,020h,0f0h,09eh,0e0h,0deh,0a1h,040h,093h,08fh,0e3h,092h,0f9h,0f3h,0e9h,086h,020h,0f0h,0f9h,096h	;8c34
	defb 092h,03fh,05eh,022h,03ah	;8c4c
	defb 08dh,020h,00eh,072h,006h,03ah	;8c51   GOSUB 1650:
	defb 08dh,020h,00eh,0a4h,006h,03ah	;8c57   GOSUB 1700:
	defb 08dh,020h,00eh,012h,007h	;8c5d   GOSUB 1810
	defb 000h
l750_fin:
;     *El tendero / En esta tienda hay de todo. / Quieres ver lo que vendo?
l760:	defw l760_fin,760		;8c63   760
	defb 08bh,020h,051h,0efh,013h,020h,0dah	;8c67   IF Q=2 THEN
	defb 020h,059h,0efh,00fh,0b9h,03ah	;8c6e    Y=185:
	defb 041h,024h,0efh,022h,096h,092h,0e0h,098h,0e5h,08fh,0e0h,0f7h,020h,0efh,0e0h,097h,0e5h,0f6h,0a1h,05eh,022h,03ah	;8c74   A$="かいたくなったら またきなよ。^":
	defb 08dh,020h,00eh,072h,006h,03ah	;8c8a   GOSUB 1650:
	defb 089h,020h,00eh,0aeh,001h	;8c90   GOTO 430
	defb 000h
l760_fin:
;     Vuelve cuando quieras comprar.

; La lista con los precios
l770:	defw l770_fin,770		;8c96   770
	defb 059h,0efh,00fh,0b9h,03ah	;8c9a   Y=185:
	defb 041h,024h,0efh,022h,0e5h,0e6h,086h,020h,096h,093h,0fdh,0e0h,0deh,092h,03fh,05eh,022h,03ah	;8c9f   A$="なにを かうんた゛い?^":
	defb 08dh,020h,00eh,072h,006h	;8cb1   GOSUB 1650
	defb 000h
l770_fin:
;     Que te llevas?
l780:	defw l780_fin,780		;8cb7   780
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,099h,02ch,00fh,099h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,00ah	;8cbb   COPY(10,80)-(153,153),0 TO (10,80),2:
	defb 02ch,00fh,050h,029h,02ch,013h,03ah	;8cd3
	defb 0afh,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,099h,02ch,00fh,099h,029h,02ch,011h,02ch,042h,046h,03ah	;8cda   LINE(10,80)-(153,153),0,BF:
	defb 0afh,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,099h,02ch,00fh,099h,029h,02ch,00fh,00fh,02ch,042h	;8cf0   LINE(10,80)-(153,153),15,B
	defb 000h
l780_fin:
l790:	defw l790_fin,790		;8d06   790
	defb 08ch,020h,00eh,076h,007h,03ah	;8d0a   RESTORE 1910:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,017h,03ah	;8d10   FOR I=0 TO 6:
	defb 087h,020h,041h,024h,03ah	;8d1a   READ A$:
	defb 0c2h,028h,00fh,019h,02ch,049h,0f3h,01ah,0f1h,00fh,056h,029h,03ah	;8d1f   PSET(25,I*9+86):
	defb 091h,023h,012h,02ch,041h,024h,03ah	;8d2c   PRINT#1,A$:
	defb 083h,03ah	;8d33   NEXT:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;8d35   FOR I=1 TO 7:
	defb 087h,020h,04eh,024h,028h,049h,029h,03ah	;8d3f   READ N$(I):
	defb 083h,03ah	;8d47   NEXT:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;8d49   FOR I=1 TO 7:
	defb 087h,020h,04eh,028h,049h,029h,03ah	;8d53   READ N(I):
	defb 083h	;8d5a   NEXT
	defb 000h
l790_fin:

; Elige articulo
l800:	defw l800_fin,800		;8d5c   800
	defb 059h,0efh,00fh,055h,03ah	;8d60   Y=85:
	defb 051h,0efh,012h,03ah	;8d65   Q=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,010h,02ch,059h,029h,02ch,00fh,00ah	;8d69   PUTSPRITE 0,(16,Y),10
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;8d78   810
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;8d7c   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;8d8c   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8d93    IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,05ch,003h,020h	;8da8    860 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8dad   ELSE IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,066h,003h,020h	;8dc1    870 
	defb 03ah,0a1h,020h,00eh,02ah,003h	;8dc6   ELSE 810
	defb 000h
l810_fin:
l820:	defw l820_fin,820		;8dcd   820
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0eeh,012h,020h,0dah	;8dd1   IF S=1 AND Q>1 THEN
	defb 020h,059h,0efh,059h,0f2h,01ah,03ah	;8dde    Y=Y-9:
	defb 051h,0efh,051h,0f2h,012h,03ah	;8de5   Q=Q-1:
	defb 089h,020h,00eh,052h,003h	;8deb   GOTO 850
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;8df1   830
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,018h,020h,0dah	;8df5   IF S=5 AND Q<7 THEN
	defb 020h,059h,0efh,059h,0f1h,01ah,03ah	;8e02    Y=Y+9:
	defb 051h,0efh,051h,0f1h,012h,03ah	;8e09   Q=Q+1:
	defb 089h,020h,00eh,052h,003h	;8e0f   GOTO 850
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;8e15   840
	defb 089h,020h,00eh,02ah,003h	;8e19   GOTO 810
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;8e1f   850
	defb 08dh,020h,00eh,026h,007h,03ah	;8e23   GOSUB 1830:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,010h,02ch,059h,029h,02ch,00fh,00ah,03ah	;8e29   PUTSPRITE 0,(16,Y),10:
	defb 089h,020h,00eh,02ah,003h	;8e38   GOTO 810
	defb 000h
l850_fin:

; Se deja
l860:	defw l860_fin,860		;8e3e   860
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8e42   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,099h,02ch,00fh,099h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,00ah	;8e4e   COPY(10,80)-(153,153),2 TO (10,80),0:
	defb 02ch,00fh,050h,029h,02ch,011h,03ah	;8e66
	defb 08dh,020h,00eh,012h,007h,03ah	;8e6d   GOSUB 1810:
	defb 058h,0efh,00fh,016h,03ah	;8e73   X=22:
	defb 051h,0efh,013h,03ah	;8e78   Q=2:
	defb 089h,020h,00eh,0f8h,002h	;8e7c   GOTO 760
	defb 000h
l860_fin:

; Mira si llega el dinero
l870:	defw l870_fin,870		;8e82   870
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8e86   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,099h,02ch,00fh,099h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,00ah	;8e92   COPY(10,80)-(153,153),2 TO (10,80),0:
	defb 02ch,00fh,050h,029h,02ch,011h,03ah	;8eaa
	defb 08dh,020h,00eh,012h,007h,03ah	;8eb1   GOSUB 1810:
	defb 08bh,020h,048h,050h,028h,01ah,029h,0f2h,04eh,028h,051h,029h,0eeh,0f2h,012h,020h,0dah	;8eb7   IF HP(9)-N(Q)>-1 THEN
	defb 020h,00eh,07ah,003h	;8ec8    890
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;8ecd   880
	defb 059h,0efh,00fh,0b9h,03ah	;8ed1   Y=185:
	defb 041h,024h,0efh,022h,095h,097h,08ch,098h,09bh,0fdh,020h,095h,096h,0e8h,096h,0deh,0e0h,0f8h,0e5h,092h,0f6h,0a1h,040h,05eh	;8ed6   A$="おきゃくさん おかねか゛たりないよ。@^":
	defb 022h,03ah	;8eee
	defb 08dh,020h,00eh,072h,006h,03ah	;8ef0   GOSUB 1650:
	defb 089h,020h,00eh,02eh,004h	;8ef6   GOTO 1070
	defb 000h
l880_fin:
;     Senior, no le llega el dinero.

; Hierbas y demas van a la bolsa: busca un hueco de los diez
l890:	defw l890_fin,890		;8efc   890
	defb 08bh,020h,051h,0f0h,017h,020h,0dah	;8f00   IF Q<6 THEN
	defb 020h,00eh,08eh,003h	;8f07    910
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;8f0c   900
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,01ah,03ah	;8f10   FOR J=0 TO 9:
	defb 08bh,020h,049h,056h,028h,04ah,029h,020h,0dah	;8f1a   IF IV(J) THEN
	defb 020h,083h,03ah	;8f23    NEXT:
	defb 059h,0efh,00fh,0b9h,03ah	;8f26   Y=185:
	defb 041h,024h,0efh,022h,095h,097h,08ch,098h,09bh,0fdh,0eah,020h,09ah,0fah,092h,09ch,0deh,08eh,093h,020h,0f3h,0e3h,0e5h,092h	;8f2b   A$="おきゃくさんは これいし゛ょう もてないようて゛す。@^":
	defb 0f6h,093h,0e3h,0deh,09dh,0a1h,040h,05eh,022h,03ah	;8f43
	defb 08dh,020h,00eh,072h,006h,03ah	;8f4d   GOSUB 1650:
	defb 089h,020h,00eh,02eh,004h	;8f53   GOTO 1070
	defb 000h
l900_fin:
;     Senior, no puede llevar nada mas.

; Con la Excalibur no deja comprar otra espada: "seria una pena tirarla"
l910:	defw l910_fin,910		;8f59   910
	defb 08bh,020h,051h,0f0h,014h,020h,0f6h,020h,048h,050h,028h,00fh,00bh,029h,0efh,015h,020h,0dah	;8f5d   IF Q<3 AND HP(11)=4 THEN
	defb 020h,059h,0efh,00fh,0b9h,03ah	;8f6f    Y=185:
	defb 041h,024h,0efh,022h,0b4h,0b8h,0bdh,0b6h,0d8h,0cah,0deh,0b0h,086h,020h,09dh,0e3h,0f9h,0e0h,0deh,0e5h,0fdh,0e3h,020h,0f3h	;8f75   A$="エクスカリハ゛ーを すてるた゛なんて もったいないよ。@^":
	defb 08fh,0e0h,092h,0e5h,092h,0f6h,0a1h,040h,05eh,022h,03ah	;8f8d
	defb 08dh,020h,00eh,072h,006h,03ah	;8f98   GOSUB 1650:
	defb 089h,020h,00eh,02eh,004h	;8f9e   GOTO 1070
	defb 000h
l910_fin:
;     Seria una pena tirar la Excalibur.

; Cobra
l920:	defw l920_fin,920		;8fa4   920
	defb 059h,0efh,00fh,0b9h,03ah	;8fa8   Y=185:
	defb 041h,024h,0efh,04eh,024h,028h,051h,029h,0f1h,022h,0e0h,0deh,0e8h,0a1h,040h,0e4h,0deh,093h,0f3h,020h,091h,0f8h,096h,0deh	;8fad   A$=N$(Q)+"た゛ね。@と゛うも ありか゛とう。@^":
	defb 0e4h,093h,0a1h,040h,05eh,022h,03ah	;8fc5
	defb 08dh,020h,00eh,072h,006h	;8fcc   GOSUB 1650
	defb 000h
l920_fin:
;     , verdad? / Muchas gracias.
l930:	defw l930_fin,930		;8fd2   930
	defb 048h,050h,028h,01ah,029h,0efh,048h,050h,028h,01ah,029h,0f2h,04eh,028h,051h,029h	;8fd6   HP(9)=HP(9)-N(Q)
	defb 000h
l930_fin:

; Lo que cambia con cada articulo: la espada suma al ataque; armadura y escudo, a la defensa; lo demas entra en la bolsa
l940:	defw l940_fin,940		;8fe7   940
	defb 095h,020h,051h,020h,089h,020h,00eh,0b6h,003h,02ch,00eh,0c0h,003h,02ch,00eh,0cah,003h,02ch,00eh,0d4h,003h,02ch,00eh,0deh	;8feb   ON Q GOTO 950,960,970,980,990,1000,1010
	defb 003h,02ch,00eh,0e8h,003h,02ch,00eh,0f2h,003h	;9003
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;900d   950
	defb 048h,050h,028h,00fh,00bh,029h,0efh,012h,03ah	;9011   HP(11)=1:
	defb 048h,050h,028h,016h,029h,0efh,048h,050h,028h,014h,029h,0f1h,016h,03ah	;901a   HP(5)=HP(3)+5:
	defb 089h,020h,00eh,006h,004h	;9028   GOTO 1030
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;902e   960
	defb 048h,050h,028h,00fh,00bh,029h,0efh,013h,03ah	;9032   HP(11)=2:
	defb 048h,050h,028h,016h,029h,0efh,048h,050h,028h,014h,029h,0f1h,00fh,00eh,03ah	;903b   HP(5)=HP(3)+14:
	defb 089h,020h,00eh,006h,004h	;904a   GOTO 1030
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;9050   970
	defb 048h,050h,028h,00fh,00dh,029h,0efh,012h,03ah	;9054   HP(13)=1:
	defb 089h,020h,00eh,0fch,003h	;905d   GOTO 1020
	defb 000h
l970_fin:
l980:	defw l980_fin,980		;9063   980
	defb 048h,050h,028h,00fh,00dh,029h,0efh,013h,03ah	;9067   HP(13)=2:
	defb 089h,020h,00eh,0fch,003h	;9070   GOTO 1020
	defb 000h
l980_fin:
l990:	defw l990_fin,990		;9076   990
	defb 048h,050h,028h,00fh,00ch,029h,0efh,012h,03ah	;907a   HP(12)=1:
	defb 089h,020h,00eh,0fch,003h	;9083   GOTO 1020
	defb 000h
l990_fin:
l1000:	defw l1000_fin,1000		;9089   1000
	defb 049h,056h,028h,04ah,029h,0efh,012h,03ah	;908d   IV(J)=1:
	defb 089h,020h,00eh,02eh,004h	;9095   GOTO 1070
	defb 000h
l1000_fin:
l1010:	defw l1010_fin,1010		;909b   1010
	defb 049h,056h,028h,04ah,029h,0efh,013h,03ah	;909f   IV(J)=2:
	defb 089h,020h,00eh,02eh,004h	;90a7   GOTO 1070
	defb 000h
l1010_fin:

; La defensa: rapidez, mas lo de la armadura, mas lo del escudo
l1020:	defw l1020_fin,1020		;90ad   1020
	defb 08ch,020h,00eh,094h,007h,03ah	;90b1   RESTORE 1940:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,048h,050h,028h,00fh,00ch,029h,03ah	;90b7   FOR I=0 TO HP(12):
	defb 087h,020h,041h,03ah	;90c6   READ A:
	defb 083h,03ah	;90ca   NEXT:
	defb 08ch,020h,00eh,09eh,007h,03ah	;90cc   RESTORE 1950:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,048h,050h,028h,00fh,00dh,029h,03ah	;90d2   FOR I=0 TO HP(13):
	defb 087h,020h,042h,03ah	;90e1   READ B:
	defb 083h,03ah	;90e5   NEXT:
	defb 048h,050h,028h,017h,029h,0efh,048h,050h,028h,015h,029h,0f1h,041h,0f1h,042h	;90e7   HP(6)=HP(4)+A+B
	defb 000h
l1020_fin:

; Repinta ataque, defensa y lo que se lleva puesto
l1030:	defw l1030_fin,1030		;90f7   1030
	defb 082h,020h,049h,0efh,016h,020h,0d9h,020h,017h,03ah	;90fb   FOR I=5 TO 6:
	defb 0c2h,028h,00fh,0d2h,02ch,049h,0f3h,01ah,0f1h,00fh,014h,029h,03ah	;9105   PSET(210,I*9+20):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,049h,029h	;9112   PRINT#1,USING"&   &";MID$(STR$(HP(I)),2,5):
	defb 029h,02ch,013h,02ch,016h,029h,03ah	;912a
	defb 083h	;9131   NEXT
	defb 000h
l1030_fin:
l1040:	defw l1040_fin,1040		;9133   1040
	defb 08ch,020h,00eh,058h,007h,03ah	;9137   RESTORE 1880:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,00fh,00bh,029h,0f1h,012h,03ah	;913d   FOR I=1 TO HP(11)+1:
	defb 087h,020h,041h,024h,03ah	;914e   READ A$:
	defb 083h,03ah	;9153   NEXT:
	defb 0c2h,028h,00fh,0aah,02ch,00fh,077h,029h,03ah	;9155   PSET(170,119):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h	;915e   PRINT#1,USING"&        &";A$
	defb 000h
l1040_fin:
l1050:	defw l1050_fin,1050		;9173   1050
	defb 08ch,020h,00eh,062h,007h,03ah	;9177   RESTORE 1890:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,00fh,00ch,029h,0f1h,012h,03ah	;917d   FOR I=1 TO HP(12)+1:
	defb 087h,020h,041h,024h,03ah	;918e   READ A$:
	defb 083h,03ah	;9193   NEXT:
	defb 0c2h,028h,00fh,0aah,02ch,00fh,080h,029h,03ah	;9195   PSET(170,128):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h	;919e   PRINT#1,USING"&        &";A$
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;91b3   1060
	defb 08ch,020h,00eh,06ch,007h,03ah	;91b7   RESTORE 1900:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,00fh,00dh,029h,0f1h,012h,03ah	;91bd   FOR I=1 TO HP(13)+1:
	defb 087h,020h,041h,024h,03ah	;91ce   READ A$:
	defb 083h,03ah	;91d3   NEXT:
	defb 0c2h,028h,00fh,0aah,02ch,00fh,089h,029h,03ah	;91d5   PSET(170,137):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h	;91de   PRINT#1,USING"&        &";A$
	defb 000h
l1060_fin:

; Repinta el dinero y pregunta si quiere algo mas
l1070:	defw l1070_fin,1070		;91f3   1070
	defb 0c2h,028h,00fh,0d2h,02ch,00fh,065h,029h,03ah	;91f7   PSET(210,101):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,026h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,048h,050h,028h,01ah,029h	;9200   PRINT#1,USING"&   &";MID$(STR$(HP(9)),2,5)
	defb 029h,02ch,013h,02ch,016h,029h	;9218
	defb 000h
l1070_fin:
l1080:	defw l1080_fin,1080		;921f   1080
	defb 058h,0efh,00fh,016h,03ah	;9223   X=22:
	defb 059h,0efh,00fh,0b9h,03ah	;9228   Y=185:
	defb 041h,024h,0efh,022h,0efh,0e0h,0deh,020h,0e5h,0e6h,096h,020h,096h,093h,096h,0e8h,03fh,05eh,022h,03ah	;922d   A$="また゛ なにか かうかね?^":
	defb 08dh,020h,00eh,072h,006h,03ah	;9241   GOSUB 1650:
	defb 08dh,020h,00eh,0a4h,006h,03ah	;9247   GOSUB 1700:
	defb 08dh,020h,00eh,012h,007h,03ah	;924d   GOSUB 1810:
	defb 089h,020h,00eh,0f8h,002h	;9253   GOTO 760
	defb 000h
l1080_fin:
;     Algo mas?

; Guardar: abre el marco con los cuatro ficheros
l1090:	defw l1090_fin,1090		;9259   1090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0beh,0b0h,0cch,0deh	;925d   '●●●●●●●●●●●   セーフ゛
	defb 000h
l1090_fin:
l1100:	defw l1100_fin,1100		;9273   1100
	defb 08dh,020h,00eh,030h,007h	;9277   GOSUB 1840
	defb 000h
l1100_fin:
l1110:	defw l1110_fin,1110		;927d   1110
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,073h,02ch,00fh,079h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,00ah	;9281   COPY(10,80)-(115,121),0 TO (10,80),2
	defb 02ch,00fh,050h,029h,02ch,013h	;9299
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;92a0   1120
	defb 0afh,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,072h,02ch,00fh,078h,029h,02ch,011h,02ch,042h,046h,03ah	;92a4   LINE(10,80)-(114,120),0,BF:
	defb 0afh,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,073h,02ch,00fh,079h,029h,02ch,00fh,00fh,02ch,042h	;92ba   LINE(10,80)-(115,121),15,B
	defb 000h
l1120_fin:

; Lee el nombre de cada fichero; los que se llaman como el jugador salen en amarillo y son los unicos donde deja guardar
l1130:	defw l1130_fin,1130		;92d0   1130
	defb 059h,0efh,00fh,054h,03ah	;92d4   Y=84:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a6h,004h	;92d9   ON ERROR GOTO 1190
	defb 000h
l1130_fin:
l1140:	defw l1140_fin,1140		;92e3   1140
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,015h,03ah	;92e7   FOR I=1 TO 4:
	defb 041h,024h,0efh,0ffh,083h,028h,0ffh,093h,028h,049h,029h,02ch,013h,02ch,012h,029h,03ah	;92f1   A$=MID$(STR$(I),2,1):
	defb 0c2h,028h,00fh,019h,02ch,059h,029h,03ah	;9302   PSET(25,Y):
	defb 091h,023h,012h,02ch,022h,046h,049h,04ch,045h,022h,0f1h,041h,024h,0f1h,022h,03ah,022h	;930a   PRINT#1,"FILE"+A$+":"
	defb 000h
l1140_fin:
l1150:	defw l1150_fin,1150		;931c   1150
	defb 0b0h,020h,022h,052h,050h,047h,022h,0f1h,041h,024h,0f1h,022h,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h	;9320   OPEN "RPG"+A$+".DAT" FOR INPUT AS#2:
	defb 023h,013h,03ah	;9338
	defb 085h,023h,013h,02ch,04dh,041h,024h	;933b   INPUT#2,MA$
	defb 000h
l1150_fin:
l1160:	defw l1160_fin,1160		;9343   1160
	defb 08bh,020h,04eh,041h,024h,0efh,04dh,041h,024h,020h,0dah	;9347   IF NA$=MA$ THEN
	defb 020h,0bdh,020h,00fh,00ah,03ah	;9352    COLOR 10:
	defb 04dh,041h,028h,049h,029h,0efh,012h,020h	;9358   MA(I)=1 
	defb 03ah,0a1h,020h,04dh,041h,028h,049h,029h,0efh,011h	;9360   ELSE MA(I)=0
	defb 000h
l1160_fin:
l1170:	defw l1170_fin,1170		;936b   1170
	defb 0c2h,028h,00fh,049h,02ch,059h,029h,03ah	;936f   PSET(73,Y):
	defb 091h,023h,012h,02ch,04dh,041h,024h	;9377   PRINT#1,MA$
	defb 000h
l1170_fin:
l1180:	defw l1180_fin,1180		;937f   1180
	defb 0bdh,020h,00fh,00fh,03ah	;9383   COLOR 15:
	defb 059h,0efh,059h,0f1h,01ah,03ah	;9388   Y=Y+9:
	defb 0b4h,023h,013h,03ah	;938e   CLOSE#2:
	defb 083h,03ah	;9392   NEXT:
	defb 089h,020h,00eh,0b0h,004h	;9394   GOTO 1200
	defb 000h
l1180_fin:
l1190:	defw l1190_fin,1190		;939a   1190
	defb 04dh,041h,028h,049h,029h,0efh,011h,03ah	;939e   MA(I)=0:
	defb 0a7h,020h,00eh,09ch,004h	;93a6   RESUME 1180
	defb 000h
l1190_fin:

; Elige fichero
l1200:	defw l1200_fin,1200		;93ac   1200
	defb 051h,0efh,012h,03ah	;93b0   Q=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,010h,02ch,00fh,053h,029h,02ch,00fh,00ah	;93b4   PUTSPRITE 0,(16,83),10
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;93c4   1210
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;93c8   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;93d8   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;93df    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0e2h,004h,020h	;93f1    1250 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;93f6   ELSE IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0ech,004h,020h	;940d    1260 
	defb 03ah,0a1h,020h,00eh,0bah,004h	;9412   ELSE 1210
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;9419   1220
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,051h,0f0h,0eeh,012h,020h,0dah	;941d   IF S=1 AND Q<>1 THEN
	defb 020h,051h,0efh,051h,0f2h,012h,03ah	;942b    Q=Q-1:
	defb 089h,020h,00eh,0d8h,004h	;9432   GOTO 1240
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;9438   1230
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,051h,0f0h,0eeh,015h,020h,0dah	;943c   IF S=5 AND Q<>4 THEN
	defb 020h,051h,0efh,051h,0f1h,012h,020h	;944a    Q=Q+1 
	defb 03ah,0a1h,020h,00eh,0bah,004h	;9451   ELSE 1210
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;9458   1240
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,010h,02ch,00fh,053h,0f1h,028h,051h,0f2h,012h,029h,0f3h,01ah,029h,02ch,00fh,00ah,03ah	;945c   PUTSPRITE 0,(16,83+(Q-1)*9),10:
	defb 08dh,020h,00eh,026h,007h,03ah	;9474   GOSUB 1830:
	defb 089h,020h,00eh,0bah,004h	;947a   GOTO 1210
	defb 000h
l1240_fin:
l1250:	defw l1250_fin,1250		;9480   1250
	defb 08bh,020h,04dh,041h,028h,051h,029h,0efh,011h,020h,0dah	;9484   IF MA(Q)=0 THEN
	defb 020h,00eh,0bah,004h,020h	;948f    1210 
	defb 03ah,0a1h,020h,051h,024h,0efh,0ffh,083h,028h,0ffh,093h,028h,051h,029h,02ch,013h,02ch,012h,029h,03ah	;9494   ELSE Q$=MID$(STR$(Q),2,1):
	defb 089h,020h,00eh,0f6h,004h	;94a8   GOTO 1270
	defb 000h
l1250_fin:

; Se deja
l1260:	defw l1260_fin,1260		;94ae   1260
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;94b2   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,073h,02ch,00fh,079h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,00ah	;94be   COPY(10,80)-(115,121),2 TO (10,80),0:
	defb 02ch,00fh,050h,029h,02ch,011h,03ah	;94d6
	defb 089h,020h,00eh,096h,000h	;94dd   GOTO 150
	defb 000h
l1260_fin:

; Pide el disco de datos
l1270:	defw l1270_fin,1270		;94e3   1270
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;94e7   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,00ah,02ch,00fh,050h,029h,0f2h,028h,00fh,073h,02ch,00fh,079h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,00ah	;94f3   COPY(10,80)-(115,121),2 TO (10,80),0
	defb 02ch,00fh,050h,029h,02ch,011h	;950b
	defb 000h
l1270_fin:
l1280:	defw l1280_fin,1280		;9512   1280
	defb 059h,0efh,00fh,0a5h,03ah	;9516   Y=165:
	defb 042h,0efh,047h,058h,03ah	;951b   B=GX:
	defb 047h,058h,0efh,058h,059h,03ah	;9520   GX=XY:
	defb 041h,024h,0efh,022h,02ah,04dh,053h,058h,032h,040h,0c3h,0deh,0b0h,0c0h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,092h,0fah,0e3h	;9526   A$="*MSX2@テ゛ータテ゛ィスクを いれて スヘ゜ースキーを@おしてくた゛さい。^":
	defb 020h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,040h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,05eh,022h,03ah	;953e
	defb 08dh,020h,00eh,072h,006h	;9554   GOSUB 1650
	defb 000h
l1280_fin:
;     *MSX2 / Mete el disco de datos y pulsa / la barra espaciadora.
l1290:	defw l1290_fin,1290		;955a   1290
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;955e   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,01eh,005h,020h	;956f    1310 
	defb 03ah,0a1h,020h,08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;9574   ELSE IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,014h,005h,020h	;958b    1300 
	defb 03ah,0a1h,020h,00eh,00ah,005h	;9590   ELSE 1290
	defb 000h
l1290_fin:

; Se deja: el ultimo pueblo guardado sigue siendo el de antes
l1300:	defw l1300_fin,1300		;9597   1300
	defb 0bdh,020h,00fh,00fh,03ah	;959b   COLOR 15:
	defb 08dh,020h,00eh,012h,007h,03ah	;95a0   GOSUB 1810:
	defb 041h,024h,0efh,022h,097h,0fbh,098h,086h,020h,0e1h,08dh,093h,09ch,020h,09ch,0efh,09dh,0a1h,05eh,022h,03ah	;95a6   A$="きろくを ちゅうし します。^":
	defb 047h,058h,0efh,042h,03ah	;95bb   GX=B:
	defb 08dh,020h,00eh,072h,006h,03ah	;95c0   GOSUB 1650:
	defb 05fh,053h,04fh,055h,054h,028h,013h,029h,03ah	;95c6   _SOUT(2):
	defb 089h,020h,00eh,0b4h,005h	;95cf   GOTO 1460
	defb 000h
l1300_fin:
;     No se guarda.

; Escribe la partida: nombre, 14 numeros, 10 objetos, este pueblo dos veces y las joyas
l1310:	defw l1310_fin,1310		;95d5   1310
	defb 0bdh,020h,00fh,00fh,03ah	;95d9   COLOR 15:
	defb 08dh,020h,00eh,012h,007h,03ah	;95de   GOSUB 1810:
	defb 041h,024h,0efh,022h,097h,0fbh,098h,086h,020h,096h,092h,09ch,020h,09ch,0efh,09dh,0a1h,05eh,022h,03ah	;95e4   A$="きろくを かいし します。^":
	defb 08dh,020h,00eh,072h,006h,03ah	;95f8   GOSUB 1650:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,02ch,006h	;95fe   ON ERROR GOTO 1580
	defb 000h
l1310_fin:
;     Empiezo a guardar.
l1320:	defw l1320_fin,1320		;9608   1320
	defb 04dh,04fh,0efh,0ffh,097h,028h,00ch,00ah,0dah,029h	;960c   MO=PEEK(&HDA0A)
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;9617   1330
	defb 0b0h,022h,052h,050h,047h,022h,0f1h,051h,024h,0f1h,022h,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h	;961b   OPEN"RPG"+Q$+".DAT" FOR OUTPUT AS#2
	defb 023h,013h	;9633
	defb 000h
l1330_fin:
l1340:	defw l1340_fin,1340		;9636   1340
	defb 091h,023h,013h,02ch,04eh,041h,024h	;963a   PRINT#2,NA$
	defb 000h
l1340_fin:
l1350:	defw l1350_fin,1350		;9642   1350
	defb 091h,023h,013h,02ch,048h,050h,028h,011h,029h,03bh,048h,050h,028h,012h,029h,03bh,048h,050h,028h,013h,029h,03bh,048h,050h	;9646   PRINT#2,HP(0);HP(1);HP(2);HP(3);HP(4);HP(5);HP(6);HP(7);HP(8);HP(9);HP(10);HP(11);HP(12);HP(13)
	defb 028h,014h,029h,03bh,048h,050h,028h,015h,029h,03bh,048h,050h,028h,016h,029h,03bh,048h,050h,028h,017h,029h,03bh,048h,050h	;965e
	defb 028h,018h,029h,03bh,048h,050h,028h,019h,029h,03bh,048h,050h,028h,01ah,029h,03bh,048h,050h,028h,00fh,00ah,029h,03bh,048h	;9676
	defb 050h,028h,00fh,00bh,029h,03bh,048h,050h,028h,00fh,00ch,029h,03bh,048h,050h,028h,00fh,00dh,029h	;968e
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;96a2   1360
	defb 091h,023h,013h,02ch,049h,056h,028h,011h,029h,03bh,049h,056h,028h,012h,029h,03bh,049h,056h,028h,013h,029h,03bh,049h,056h	;96a6   PRINT#2,IV(0);IV(1);IV(2);IV(3);IV(4);IV(5);IV(6);IV(7);IV(8);IV(9)
	defb 028h,014h,029h,03bh,049h,056h,028h,015h,029h,03bh,049h,056h,028h,016h,029h,03bh,049h,056h,028h,017h,029h,03bh,049h,056h	;96be
	defb 028h,018h,029h,03bh,049h,056h,028h,019h,029h,03bh,049h,056h,028h,01ah,029h	;96d6
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;96e6   1370
	defb 091h,023h,013h,02ch,058h,059h,03bh,047h,058h,03bh,04dh,04fh	;96ea   PRINT#2,XY;GX;MO
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;96f7   1380
	defb 0b4h,023h,013h,03ah	;96fb   CLOSE#2:
	defb 08dh,020h,00eh,012h,007h,03ah	;96ff   GOSUB 1810:
	defb 058h,0efh,00fh,016h,03ah	;9705   X=22:
	defb 059h,0efh,00fh,0b9h,03ah	;970a   Y=185:
	defb 041h,024h,0efh,022h,097h,0fbh,098h,0eah,020h,095h,0fch,0f8h,0efh,09ch,0e0h,0a1h,040h,05eh,022h,03ah	;970f   A$="きろくは おわりました。@^":
	defb 08dh,020h,00eh,072h,006h	;9723   GOSUB 1650
	defb 000h
l1380_fin:
;     Ya esta guardado.

; Dice cuanta experiencia falta para el nivel siguiente: la suma de 1,2 por el nivel al cuadrado mas 1, menos la que se lleva. Con nivel 30 ya no sube
l1390:	defw l1390_fin,1390		;9729   1390
	defb 05fh,053h,04fh,055h,054h,028h,013h,029h	;972d   _SOUT(2)
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;9736   1400
	defb 08bh,020h,048h,050h,028h,011h,029h,0efh,00fh,01eh,020h,0dah	;973a   IF HP(0)=30 THEN
	defb 020h,00eh,0aah,005h	;9746    1450
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;974b   1410
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h	;974f   ON ERROR GOTO 0
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;9759   1420
	defb 041h,0efh,011h,03ah	;975d   A=0:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,050h,028h,011h,029h,03ah	;9761   FOR I=1 TO HP(0):
	defb 041h,0efh,0ffh,085h,028h,041h,0f1h,028h,049h,0f5h,013h,0f3h,01dh,041h,012h,000h,000h,0f1h,012h,029h,029h,03ah	;976f   A=INT(A+(I^2*1.2+1)):
	defb 083h,03ah	;9785   NEXT:
	defb 042h,0efh,041h,0f2h,048h,050h,028h,00fh,00ah,029h	;9787   B=A-HP(10)
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;9792   1430
	defb 041h,024h,0efh,04eh,041h,024h,0f1h,022h,09bh,0fdh,096h,0deh,020h,0e2h,097h,0deh,0e9h,020h,0dah,0cdh,0deh,0d9h,0e6h,0e5h	;9796   A$=NA$+"さんか゛ つき゛の レヘ゛ルになるには@^":
	defb 0f9h,0e6h,0eah,040h,05eh,022h,03ah	;97ae
	defb 08dh,020h,00eh,072h,006h	;97b5   GOSUB 1650
	defb 000h
l1430_fin:
;     , para llegar al nivel siguiente
l1440:	defw l1440_fin,1440		;97bb   1440
	defb 041h,024h,0efh,0ffh,083h,028h,0ffh,093h,028h,042h,029h,02ch,013h,02ch,016h,029h,0f1h,022h,0e9h,020h,099h,092h,099h,0fdh	;97bf   A$=MID$(STR$(B),2,5)+"の けいけんか゛ ひつようて゛す。^":
	defb 096h,0deh,020h,0ebh,0e2h,0f6h,093h,0e3h,0deh,09dh,0a1h,05eh,022h,03ah	;97d7
	defb 08dh,020h,00eh,072h,006h,03ah	;97e5   GOSUB 1650:
	defb 089h,020h,00eh,0b4h,005h	;97eb   GOTO 1460
	defb 000h
l1440_fin:
;     puntos de experiencia te faltan.
l1450:	defw l1450_fin,1450		;97f1   1450
	defb 041h,024h,0efh,04eh,041h,024h,0f1h,022h,09bh,0fdh,0eah,020h,09ah,0fah,092h,09ch,0deh,08eh,093h,020h,0dah,0cdh,0deh,0d9h	;97f5   A$=NA$+"さんは これいし゛ょう レヘ゛ルは@あか゛りません。^":
	defb 0eah,040h,091h,096h,0deh,0f8h,0efh,09eh,0fdh,0a1h,05eh,022h,03ah	;980d
	defb 08dh,020h,00eh,072h,006h	;981a   GOSUB 1650
	defb 000h
l1450_fin:
;     ya no puede subir / de nivel.
l1460:	defw l1460_fin,1460		;9820   1460
	defb 089h,020h,00eh,0aeh,001h	;9824   GOTO 430
	defb 000h
l1460_fin:

; Salir: deja la partida en el disco en memoria
l1470:	defw l1470_fin,1470		;982a   1470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,052h,045h,054h,055h,052h,04eh,020h	;982e   '●●●●●●●●●●●   RETURN MAIN
	defb 04dh,041h,049h,04eh	;9846
	defb 000h
l1470_fin:
l1480:	defw l1480_fin,1480		;984b   1480
	defb 08dh,020h,00eh,030h,007h	;984f   GOSUB 1840
	defb 000h
l1480_fin:
l1490:	defw l1490_fin,1490		;9855   1490
	defb 0b0h,022h,04dh,045h,04dh,03ah,052h,050h,047h,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h,013h	;9859   OPEN"MEM:RPG.DAT" FOR OUTPUT AS#2
	defb 000h
l1490_fin:
l1500:	defw l1500_fin,1500		;9872   1500
	defb 091h,023h,013h,02ch,04eh,041h,024h	;9876   PRINT#2,NA$
	defb 000h
l1500_fin:
l1510:	defw l1510_fin,1510		;987e   1510
	defb 091h,023h,013h,02ch,048h,050h,028h,011h,029h,03bh,048h,050h,028h,012h,029h,03bh,048h,050h,028h,013h,029h,03bh,048h,050h	;9882   PRINT#2,HP(0);HP(1);HP(2);HP(3);HP(4);HP(5);HP(6);HP(7);HP(8);HP(9);HP(10);HP(11);HP(12);HP(13)
	defb 028h,014h,029h,03bh,048h,050h,028h,015h,029h,03bh,048h,050h,028h,016h,029h,03bh,048h,050h,028h,017h,029h,03bh,048h,050h	;989a
	defb 028h,018h,029h,03bh,048h,050h,028h,019h,029h,03bh,048h,050h,028h,01ah,029h,03bh,048h,050h,028h,00fh,00ah,029h,03bh,048h	;98b2
	defb 050h,028h,00fh,00bh,029h,03bh,048h,050h,028h,00fh,00ch,029h,03bh,048h,050h,028h,00fh,00dh,029h	;98ca
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;98de   1520
	defb 091h,023h,013h,02ch,049h,056h,028h,011h,029h,03bh,049h,056h,028h,012h,029h,03bh,049h,056h,028h,013h,029h,03bh,049h,056h	;98e2   PRINT#2,IV(0);IV(1);IV(2);IV(3);IV(4);IV(5);IV(6);IV(7);IV(8);IV(9)
	defb 028h,014h,029h,03bh,049h,056h,028h,015h,029h,03bh,049h,056h,028h,016h,029h,03bh,049h,056h,028h,017h,029h,03bh,049h,056h	;98fa
	defb 028h,018h,029h,03bh,049h,056h,028h,019h,029h,03bh,049h,056h,028h,01ah,029h	;9912
	defb 000h
l1520_fin:
l1530:	defw l1530_fin,1530		;9922   1530
	defb 091h,023h,013h,02ch,058h,059h,03bh,047h,058h	;9926   PRINT#2,XY;GX
	defb 000h
l1530_fin:
l1540:	defw l1540_fin,1540		;9930   1540
	defb 0b4h,023h,013h	;9934   CLOSE#2
	defb 000h
l1540_fin:

; Apunta la fila y la columna del pueblo y pasa al campo
l1550:	defw l1550_fin,1550		;9938   1550
	defb 098h,020h,00ch,001h,0dah,02ch,00fh,02bh,03ah	;993c   POKE &HDA01,43:
	defb 098h,020h,00ch,002h,0dah,02ch,00fh,02bh	;9945   POKE &HDA02,43
	defb 000h
l1550_fin:
l1560:	defw l1560_fin,1560		;994e   1560
	defb 095h,020h,0a6h,020h,089h,020h,00eh,054h,006h	;9952   ON ERROR GOTO 1620
	defb 000h
l1560_fin:
l1570:	defw l1570_fin,1570		;995c   1570
	defb 0cfh,022h,04ch,041h,04eh,044h,02eh,042h,049h,04eh,022h,03ah	;9960   BLOAD"LAND.BIN":
	defb 08ah,022h,04ch,041h,04eh,044h,02eh,042h,041h,053h,022h	;996c   RUN"LAND.BAS"
	defb 000h
l1570_fin:

; El disco no deja escribir: pide el de datos
l1580:	defw l1580_fin,1580		;9978   1580
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,045h,052h,052h,04fh,052h	;997c   '●●●●●●●●●●●   ERROR
	defb 000h
l1580_fin:
l1590:	defw l1590_fin,1590		;9993   1590
	defb 0a7h,020h,00eh,040h,006h	;9997   RESUME 1600
	defb 000h
l1590_fin:
l1600:	defw l1600_fin,1600		;999d   1600
	defb 0bdh,020h,019h,03ah	;99a1   COLOR 8:
	defb 08dh,020h,00eh,012h,007h,03ah	;99a5   GOSUB 1810:
	defb 059h,0efh,00fh,0b9h,03ah	;99ab   Y=185:
	defb 041h,024h,0efh,022h,09ah,0e9h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0e6h,0eah,020h,097h,0fbh,098h,020h,0e3h,0deh,097h,0efh,09eh	;99b0   A$="この テ゛ィスクには きろく て゛きません。@テ゛ータテ゛ィスクを いれて スヘ゜ースキーを@おしてくた゛さい。^":
	defb 0fdh,0a1h,040h,0c3h,0deh,0b0h,0c0h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,092h,0fah,0e3h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h	;99c8
	defb 0b0h,086h,040h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,05eh,022h,03ah	;99e0
	defb 08dh,020h,00eh,072h,006h	;99ef   GOSUB 1650
	defb 000h
l1600_fin:
;     En este disco no se puede guardar. / Mete el disco de datos y pulsa / la barra espaciadora.
l1610:	defw l1610_fin,1610		;99f5   1610
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;99f9   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,01eh,005h,020h	;9a0a    1310 
	defb 03ah,0a1h,020h,08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;9a0f   ELSE IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,014h,005h,020h	;9a26    1300 
	defb 03ah,0a1h,020h,00eh,04ah,006h	;9a2b   ELSE 1610
	defb 000h
l1610_fin:

; Pide el disco del programa
l1620:	defw l1620_fin,1620		;9a32   1620
	defb 0bdh,020h,019h,03ah	;9a36   COLOR 8:
	defb 059h,0efh,00fh,0a5h,03ah	;9a3a   Y=165:
	defb 041h,024h,0efh,022h,0d2h,0b2h,0ddh,0cch,0dfh,0dbh,0b8h,0deh,0d7h,0d1h,0e9h,020h,0eah,092h,08fh,0e0h,020h,0c3h,0deh,0a8h	;9a3f   A$="メインフ゜ロク゛ラムの はいった テ゛ィスクを@いれて スヘ゜ースキーを おしてくた゛さい。^":
	defb 0bdh,0b8h,086h,040h,092h,0fah,0e3h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh	;9a57
	defb 092h,0a1h,05eh,022h,03ah	;9a6f
	defb 08dh,020h,00eh,072h,006h,03ah	;9a74   GOSUB 1650:
	defb 0a7h,020h,00eh,05eh,006h,03ah	;9a7a   RESUME 1630:
	defb 0bdh,020h,00fh,00fh	;9a80   COLOR 15
	defb 000h
l1620_fin:
;     Mete el disco del programa / y pulsa la barra espaciadora.
l1630:	defw l1630_fin,1630		;9a85   1630
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9a89   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,0afh,028h,00fh,00bh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;9a9a    LINE(11,161)-(249,199),0,BF:
	defb 089h,020h,00eh,018h,006h,020h	;9ab1   GOTO 1560 
	defb 03ah,0a1h,020h,00eh,05eh,006h	;9ab7   ELSE 1630
	defb 000h
l1630_fin:

; Escribe A$ letra a letra: "@" es linea nueva y "^" es el final
l1640:	defw l1640_fin,1640		;9abe   1640   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0cbh	;9ac2   '●●●●●●●●●●   メッセーシ゛ ヒョウシ゛
	defb 0aeh,0b3h,0bch,0deh	;9ada
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;9adf   1650
	defb 058h,0efh,00fh,016h,03ah	;9ae3   X=22:
	defb 041h,0efh,012h	;9ae8   A=1
	defb 000h
l1650_fin:
l1660:	defw l1660_fin,1660		;9aec   1660
	defb 08bh,020h,0ffh,083h,028h,041h,024h,02ch,041h,02ch,012h,029h,0efh,022h,040h,022h,020h,0dah	;9af0   IF MID$(A$,A,1)="@" THEN
	defb 020h,041h,0efh,041h,0f1h,012h,03ah	;9b02    A=A+1:
	defb 058h,0efh,00fh,016h,03ah	;9b09   X=22:
	defb 059h,0efh,059h,0f1h,00fh,00ah,03ah	;9b0e   Y=Y+10:
	defb 08bh,020h,059h,0efh,00fh,0c3h,020h,0dah	;9b15   IF Y=195 THEN
	defb 020h,08dh,020h,00eh,012h,007h,03ah	;9b1d    GOSUB 1810:
	defb 059h,0efh,00fh,0b9h	;9b24   Y=185
	defb 000h
l1660_fin:
l1670:	defw l1670_fin,1670		;9b29   1670
	defb 08bh,020h,0ffh,083h,028h,041h,024h,02ch,041h,02ch,012h,029h,0efh,022h,05eh,022h,020h,0dah	;9b2d   IF MID$(A$,A,1)="^" THEN
	defb 020h,08eh	;9b3f    RETURN
	defb 000h
l1670_fin:
l1680:	defw l1680_fin,1680		;9b42   1680
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,011h,03ah	;9b46   PSET(X,Y),0:
	defb 091h,023h,012h,02ch,0ffh,083h,028h,041h,024h,02ch,041h,02ch,012h,029h,03ah	;9b4f   PRINT#1,MID$(A$,A,1):
	defb 058h,0efh,058h,0f1h,019h,03ah	;9b5e   X=X+8:
	defb 041h,0efh,041h,0f1h,012h,03ah	;9b64   A=A+1:
	defb 089h,020h,00eh,07ch,006h	;9b6a   GOTO 1660
	defb 000h
l1680_fin:

; Pregunta si o no; Q = 1 si, 2 no
l1690:	defw l1690_fin,1690		;9b70   1690
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0cah,0b2h,020h,02fh,020h,0b2h,0b2h,0b4h	;9b74   '●●●●●●●●●●   ハイ / イイエ
	defb 000h
l1690_fin:
l1700:	defw l1700_fin,1700		;9b8d   1700
	defb 0d6h,028h,00fh,05ah,02ch,00fh,080h,029h,0f2h,028h,00fh,084h,02ch,00fh,099h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h	;9b91   COPY(90,128)-(132,153),0 TO (160,48),2:
	defb 02ch,00fh,030h,029h,02ch,013h,03ah	;9ba9
	defb 0afh,028h,00fh,05ah,02ch,00fh,080h,029h,0f2h,028h,00fh,084h,02ch,00fh,099h,029h,02ch,011h,02ch,042h,046h,03ah	;9bb0   LINE(90,128)-(132,153),0,BF:
	defb 0afh,028h,00fh,05ah,02ch,00fh,080h,029h,0f2h,028h,00fh,084h,02ch,00fh,099h,029h,02ch,00fh,00fh,02ch,042h	;9bc6   LINE(90,128)-(132,153),15,B
	defb 000h
l1700_fin:
l1710:	defw l1710_fin,1710		;9bdc   1710
	defb 0c2h,028h,00fh,069h,02ch,00fh,084h,029h,03ah	;9be0   PSET(105,132):
	defb 091h,023h,012h,02ch,022h,0eah,092h,022h,03ah	;9be9   PRINT#1,"はい":
	defb 0c2h,028h,00fh,069h,02ch,00fh,08eh,029h,03ah	;9bf2   PSET(105,142):
	defb 091h,023h,012h,02ch,022h,092h,092h,094h,022h	;9bfb   PRINT#1,"いいえ"
	defb 000h
l1710_fin:
;     Si
;     No
l1720:	defw l1720_fin,1720		;9c05   1720
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9c09   IF INKEY$<>"" THEN
	defb 020h,00eh,0b8h,006h,020h	;9c12    1720 
	defb 03ah,0a1h,020h,059h,0efh,00fh,083h,03ah	;9c17   ELSE Y=131:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,02ch,00fh,00ah,03ah	;9c1f   PUTSPRITE 0,(96,Y),10:
	defb 051h,0efh,012h	;9c2e   Q=1
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;9c32   1730
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,03ah	;9c36   S=STICK(0) OR STICK(1):
	defb 08bh,020h,053h,0efh,011h,020h,0dah	;9c46   IF S=0 THEN
	defb 020h,08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9c4d    IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0eah,006h,020h	;9c5f    1770 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9c64   ELSE IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,051h,0efh,013h,03ah	;9c7b    Q=2:
	defb 089h,020h,00eh,0eah,006h,020h	;9c80   GOTO 1770 
	defb 03ah,0a1h,020h,00eh,0c2h,006h	;9c86   ELSE 1730
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;9c8d   1740
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,059h,0efh,00fh,08dh,020h,0dah	;9c91   IF S=1 AND Y=141 THEN
	defb 020h,059h,0efh,00fh,083h,03ah	;9c9f    Y=131:
	defb 051h,0efh,012h,03ah	;9ca5   Q=1:
	defb 08dh,020h,00eh,026h,007h,03ah	;9ca9   GOSUB 1830:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,02ch,00fh,00ah,03ah	;9caf   PUTSPRITE 0,(96,Y),10:
	defb 089h,020h,00eh,0c2h,006h	;9cbe   GOTO 1730
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;9cc4   1750
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,059h,0efh,00fh,083h,020h,0dah	;9cc8   IF S=5 AND Y=131 THEN
	defb 020h,059h,0efh,00fh,08dh,03ah	;9cd6    Y=141:
	defb 051h,0efh,013h,03ah	;9cdc   Q=2:
	defb 08dh,020h,00eh,026h,007h,03ah	;9ce0   GOSUB 1830:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,060h,02ch,059h,029h,02ch,00fh,00ah,03ah	;9ce6   PUTSPRITE 0,(96,Y),10:
	defb 089h,020h,00eh,0c2h,006h	;9cf5   GOTO 1730
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;9cfb   1760
	defb 089h,020h,00eh,0c2h,006h	;9cff   GOTO 1730
	defb 000h
l1760_fin:
l1770:	defw l1770_fin,1770		;9d05   1770
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9d09   PUTSPRITE 0,(0,215):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cah,02ch,00fh,049h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,05ah	;9d15   COPY(160,48)-(202,73),2 TO (90,128),0:
	defb 02ch,00fh,080h,029h,02ch,011h,03ah	;9d2d
	defb 08eh	;9d34   RETURN
	defb 000h
l1770_fin:

; Sube el texto un renglon; las dos primeras lineas, que esperaban una tecla, no las usa nadie aqui
l1780:	defw l1780_fin,1780		;9d36   1780   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0bdh	;9d3a   '●●●●●●●●●●   メッセーシ゛ スクロール
	defb 0b8h,0dbh,0b0h,0d9h	;9d52
	defb 000h
l1780_fin:
l1790:	defw l1790_fin,1790		;9d57   1790   (no se llega nunca)
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9d5b   IF INKEY$<>"" THEN
	defb 020h,00eh,0feh,006h,020h	;9d64    1790 
	defb 03ah,0a1h,020h,0b3h,0c7h,020h,012h,02ch,028h,00fh,079h,02ch,00fh,0c1h,029h,02ch,00fh,00ah	;9d69   ELSE PUTSPRITE 1,(121,193),10
	defb 000h
l1790_fin:
l1800:	defw l1800_fin,1800		;9d7c   1800   (no se llega nunca)
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h	;9d80   IF STRIG(0) OR STRIG(1) OR STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9d98
	defb 020h,00eh,012h,007h,020h	;9da4    1810 
	defb 03ah,0a1h,020h,00eh,008h,007h	;9da9   ELSE 1800
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;9db0   1810
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9db4   PUTSPRITE 1,(0,215):
	defb 0d6h,028h,00fh,00bh,02ch,00fh,0afh,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,00bh	;9dc0   COPY(11,175)-(249,199),0 TO (11,165),2:
	defb 02ch,00fh,0a5h,029h,02ch,013h,03ah	;9dd8
	defb 0d6h,028h,00fh,00bh,02ch,00fh,0a5h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,00bh	;9ddf   COPY(11,165)-(249,199),2 TO (11,165),0:
	defb 02ch,00fh,0a5h,029h,02ch,011h,03ah	;9df7
	defb 08eh	;9dfe   RETURN
	defb 000h
l1810_fin:

; Un respiro entre movimientos del cursor
l1820:	defw l1820_fin,1820		;9e00   1820   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,053h,04fh,055h,04eh,044h	;9e04   '●●●●●●●●●   SOUND
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;9e19   1830
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;9e1d   FOR I=1 TO 15:
	defb 083h,03ah	;9e28   NEXT:
	defb 08eh	;9e2a   RETURN
	defb 000h
l1830_fin:

; La musica se va apagando y se para
l1840:	defw l1840_fin,1840		;9e2c   1840
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,030h,029h	;9e30   _MGSND(4,128,48)
	defb 000h
l1840_fin:
l1850:	defw l1850_fin,1850		;9e40   1850
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,090h,001h,03ah	;9e44   FOR I=1 TO 400:
	defb 083h,03ah	;9e50   NEXT:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;9e52   _CLRSD:
	defb 08eh	;9e59   RETURN
	defb 000h
l1850_fin:

; Un ruidito con SOUND que no llama nadie
l1860:	defw l1860_fin,1860		;9e5b   1860   (no se llega nunca)
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;9e5f   FOR I=1 TO 15:
	defb 0c4h,020h,015h,02ch,00fh,05ah,0f2h,049h,03ah	;9e6a   SOUND 4,90-I:
	defb 0c4h,020h,016h,02ch,011h,03ah	;9e73   SOUND 5,0:
	defb 0c4h,020h,00fh,00ah,02ch,00fh,00eh,03ah	;9e79   SOUND 10,14:
	defb 083h,03ah	;9e81   NEXT:
	defb 0c4h,020h,00fh,00ah,02ch,011h,03ah	;9e83   SOUND 10,0:
	defb 08eh	;9e8a   RETURN
	defb 000h
l1860_fin:

; Los nombres de espadas, armaduras y escudos, con espacios para tapar el anterior
l1870:	defw l1870_fin,1870		;9e8c   1870   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,044h,041h,054h,041h,020h,050h,04fh,04fh,04ch	;9e90   '●●●●●●●●●   DATA POOL
	defb 000h
l1870_fin:
l1880:	defw l1880_fin,1880		;9ea9   1880
	defb 084h,020h,022h,0e5h,0e6h,0f3h,0e5h,092h,020h,020h,020h,020h,020h,022h,02ch,022h,0e4h,0deh,093h,0e9h,0e2h,0f9h,097h,0deh	;9ead   DATA "なにもない     ","と゛うのつるき゛  ","ほのおのつるき゛  ","クリスタルソート゛ ","エクスカリハ゛ー  "
	defb 020h,020h,022h,02ch,022h,0eeh,0e9h,095h,0e9h,0e2h,0f9h,097h,0deh,020h,020h,022h,02ch,022h,0b8h,0d8h,0bdh,0c0h,0d9h,0bfh	;9ec5
	defb 0b0h,0c4h,0deh,020h,022h,02ch,022h,0b4h,0b8h,0bdh,0b6h,0d8h,0cah,0deh,0b0h,020h,020h,022h	;9edd
	defb 000h
l1880_fin:
;     Nada
;     Espada de cobre
;     Espada de fuego
;     Espada de cristal
;     Excalibur
l1890:	defw l1890_fin,1890		;9ef0   1890
	defb 084h,020h,022h,0e5h,0e6h,0f3h,0e5h,092h,020h,020h,020h,020h,020h,022h,02ch,022h,0e7h,0e9h,0e9h,0ech,098h,020h,020h,020h	;9ef4   DATA "なにもない     ","ぬののふく     ","くさりかたひ゛ら  ","フ゜レートメイル  ","ト゛ラコ゛ンアーマー"
	defb 020h,020h,022h,02ch,022h,098h,09bh,0f8h,096h,0e0h,0ebh,0deh,0f7h,020h,020h,022h,02ch,022h,0cch,0dfh,0dah,0b0h,0c4h,0d2h	;9f0c
	defb 0b2h,0d9h,020h,020h,022h,02ch,022h,0c4h,0deh,0d7h,0bah,0deh,0ddh,0b1h,0b0h,0cfh,0b0h,022h	;9f24
	defb 000h
l1890_fin:
;     Nada
;     Ropa de tela
;     Cota de malla
;     Armadura de placas
;     Armadura de dragon
l1900:	defw l1900_fin,1900		;9f37   1900
	defb 084h,020h,022h,0e5h,0e6h,0f3h,0e5h,092h,020h,020h,020h,020h,020h,022h,02ch,022h,097h,0e9h,0e0h,0e3h,020h,020h,020h,020h	;9f3b   DATA "なにもない     ","きのたて      ","はか゛ねのたて   ","サファイヤシールト゛","ハイハ゜ーシールト゛"
	defb 020h,020h,022h,02ch,022h,0eah,096h,0deh,0e8h,0e9h,0e0h,0e3h,020h,020h,020h,022h,02ch,022h,0bbh,0cch,0a7h,0b2h,0d4h,0bch	;9f53
	defb 0b0h,0d9h,0c4h,0deh,022h,02ch,022h,0cah,0b2h,0cah,0dfh,0b0h,0bch,0b0h,0d9h,0c4h,0deh,022h	;9f6b
	defb 000h
l1900_fin:
;     Nada
;     Escudo de madera
;     Escudo de acero
;     Escudo de zafiro
;     Hiperescudo

; La lista de la tienda, con precios
l1910:	defw l1910_fin,1910		;9f7e   1910
	defb 084h,020h,022h,0e4h,0deh,093h,0e9h,0e2h,0f9h,097h,0deh,020h,020h,020h,020h,020h,020h,031h,030h,022h,02ch,022h,0eeh,0e9h	;9f82   DATA "と゛うのつるき゛      10","ほのおのつるき゛      80","きのたて           8","はか゛ねのたて       50","ぬののふく          8","やくそう          10","まきもの          35"
	defb 095h,0e9h,0e2h,0f9h,097h,0deh,020h,020h,020h,020h,020h,020h,038h,030h,022h,02ch,022h,097h,0e9h,0e0h,0e3h,020h,020h,020h	;9f9a
	defb 020h,020h,020h,020h,020h,020h,020h,020h,038h,022h,02ch,022h,0eah,096h,0deh,0e8h,0e9h,0e0h,0e3h,020h,020h,020h,020h,020h	;9fb2
	defb 020h,020h,035h,030h,022h,02ch,022h,0e7h,0e9h,0e9h,0ech,098h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,038h,022h	;9fca
	defb 02ch,022h,0f4h,098h,09fh,093h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,031h,030h,022h,02ch,022h,0efh,097h,0f3h	;9fe2
	defb 0e9h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,033h,035h,022h	;9ffa
	defb 000h
l1910_fin:
;     Espada de cobre 10
;     Espada de fuego 80
;     Escudo de madera 8
;     Escudo de acero 50
;     Ropa de tela 8
;     Hierba 10
;     Pergamino 35

; Los nombres sin precio
l1920:	defw l1920_fin,1920		;a009   1920
	defb 084h,020h,022h,0e4h,0deh,093h,0e9h,0e2h,0f9h,097h,0deh,022h,02ch,022h,0eeh,0e9h,095h,0e9h,0e2h,0f9h,097h,0deh,022h,02ch	;a00d   DATA "と゛うのつるき゛","ほのおのつるき゛","きのたて","はか゛ねのたて","ぬののふく","やくそう","まきもの"
	defb 022h,097h,0e9h,0e0h,0e3h,022h,02ch,022h,0eah,096h,0deh,0e8h,0e9h,0e0h,0e3h,022h,02ch,022h,0e7h,0e9h,0e9h,0ech,098h,022h	;a025
	defb 02ch,022h,0f4h,098h,09fh,093h,022h,02ch,022h,0efh,097h,0f3h,0e9h,022h	;a03d
	defb 000h
l1920_fin:
;     Espada de cobre
;     Espada de fuego
;     Escudo de madera
;     Escudo de acero
;     Ropa de tela
;     Hierba
;     Pergamino

; Los precios
l1930:	defw l1930_fin,1930		;a04c   1930
	defb 084h,020h,031h,030h,02ch,038h,030h,02ch,038h,02ch,035h,030h,02ch,038h,02ch,031h,030h,02ch,033h,035h	;a050   DATA 10,80,8,50,8,10,35
	defb 000h
l1930_fin:

; Lo que suma cada armadura y cada escudo
l1940:	defw l1940_fin,1940		;a065   1940
	defb 084h,020h,030h,02ch,034h,02ch,031h,032h,02ch,032h,031h,02ch,033h,032h	;a069   DATA 0,4,12,21,32
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;a078   1950
	defb 084h,020h,030h,02ch,034h,02ch,039h,02ch,031h,037h,02ch,032h,036h	;a07c   DATA 0,4,9,17,26
	defb 000h
l1950_fin:

; No hay mas lineas
	defw 00000h		;a08a

; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - END.BAS: el final, 65 lineas
; Es el fichero END.BAS. El mismo programa, solo en texto: src/end.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A     cuentas; el numero al azar; el dato que se lee
;   A$    el mensaje que se va a escribir, o el programa al que se va
;   B     cuentas; lo que se resta a los MP
;   B$    una letra o un rotulo
;   C     cuentas; un color
;   GX    el ultimo pueblo donde se guardo: alli se aparece al morir
;   HP()  el heroe: 0 nivel, 1 HP, 2 MP, 3 fuerza, 4 rapidez, 5 ataque, 6 defensa, 7 y 8 maximos, 9 dinero, 10 experiencia, 11 espada, 12 armadura, 13 escudo
;   I     cuentas
;   IV()  la bolsa, diez huecos: 1 hierba, 2 pergamino, 3 perfume, 4 vino, 5 orbe, 6 emblema, 7 espejo
;   J     cuentas; el hueco de la bolsa
;   K     cuentas; en el pueblo 2, 1 si se lleva el emblema
;   NA$   el nombre del jugador
;   X     donde se escribe o se pinta: columna
;   XY    la casilla del heroe: su direccion en el mapa, desde D000
;   Y     donde se escribe o se pinta: fila

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; El final: recoge el nombre del jugador
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,0b4h,0ddh,0c3h,0deh,0a8h,0ddh,0b8h,0deh	;8005   '●●●●     エンテ゛ィンク゛
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;801a   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h	;801e   '●●●●
	defb 000h
l20_fin:
l30:	defw l30_fin,30		;8026   30
	defb 03ah,08fh,0e6h	;802a   '
	defb 000h
l30_fin:
l40:	defw l40_fin,40		;802e   40
	defb 0cdh,0b7h,0efh,013h,03ah	;8032   MAXFILES=2:
	defb 0b0h,022h,047h,052h,050h,03ah,022h,041h,053h,023h,012h,03ah	;8037   OPEN"GRP:"AS#1:
	defb 086h,020h,048h,050h,028h,00fh,00dh,029h,03ah	;8043   DIM HP(13):
	defb 0bdh,020h,00fh,00fh	;804c   COLOR 15
	defb 000h
l40_fin:
l50:	defw l50_fin,50		;8051   50
	defb 0b0h,022h,04dh,045h,04dh,03ah,052h,050h,047h,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;8055   OPEN"MEM:RPG.DAT" FOR INPUT AS#2
	defb 000h
l50_fin:
l60:	defw l60_fin,60		;806d   60
	defb 085h,023h,013h,02ch,04eh,041h,024h	;8071   INPUT#2,NA$
	defb 000h
l60_fin:
l70:	defw l70_fin,70		;8079   70
	defb 085h,023h,013h,02ch,048h,050h,028h,011h,029h,02ch,048h,050h,028h,012h,029h,02ch,048h,050h,028h,013h,029h,02ch,048h,050h	;807d   INPUT#2,HP(0),HP(1),HP(2),HP(3),HP(4),HP(5),HP(6),HP(7),HP(8),HP(9),HP(10),HP(11),HP(12),HP(13)
	defb 028h,014h,029h,02ch,048h,050h,028h,015h,029h,02ch,048h,050h,028h,016h,029h,02ch,048h,050h,028h,017h,029h,02ch,048h,050h	;8095
	defb 028h,018h,029h,02ch,048h,050h,028h,019h,029h,02ch,048h,050h,028h,01ah,029h,02ch,048h,050h,028h,00fh,00ah,029h,02ch,048h	;80ad
	defb 050h,028h,00fh,00bh,029h,02ch,048h,050h,028h,00fh,00ch,029h,02ch,048h,050h,028h,00fh,00dh,029h	;80c5
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;80d9   80
	defb 085h,023h,013h,02ch,049h,056h,028h,011h,029h,02ch,049h,056h,028h,012h,029h,02ch,049h,056h,028h,013h,029h,02ch,049h,056h	;80dd   INPUT#2,IV(0),IV(1),IV(2),IV(3),IV(4),IV(5),IV(6),IV(7),IV(8),IV(9)
	defb 028h,014h,029h,02ch,049h,056h,028h,015h,029h,02ch,049h,056h,028h,016h,029h,02ch,049h,056h,028h,017h,029h,02ch,049h,056h	;80f5
	defb 028h,018h,029h,02ch,049h,056h,028h,019h,029h,02ch,049h,056h,028h,01ah,029h	;810d
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;811d   90
	defb 085h,023h,013h,02ch,058h,059h,02ch,047h,058h	;8121   INPUT#2,XY,GX
	defb 000h
l90_fin:
l100:	defw l100_fin,100		;812b   100
	defb 0b4h,023h,013h	;812f   CLOSE#2
	defb 000h
l100_fin:

; Los colores del dibujo
l110:	defw l110_fin,110		;8133   110
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;8137   FOR I=1 TO 14:
	defb 087h,020h,041h,02ch,042h,02ch,043h	;8142   READ A,B,C
	defb 000h
l110_fin:
l120:	defw l120_fin,120		;814a   120
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h,03ah	;814e   COLOR=(I,A,B,C):
	defb 083h	;815a   NEXT
	defb 000h
l120_fin:

; Con la pantalla apagada carga el dibujo, toca la musica 7 y la enciende
l130:	defw l130_fin,130		;815c   130
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f6h,020h,00fh,0bfh	;8160   VDP(1)=VDP(1) AND 191
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;816f   140
	defb 0cfh,022h,045h,04eh,044h,02eh,044h,041h,054h,022h,02ch,053h	;8173   BLOAD"END.DAT",S
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;8180   150
	defb 05fh,053h,04fh,055h,054h,028h,018h,029h	;8184   _SOUT(7)
	defb 000h
l150_fin:
l160:	defw l160_fin,160		;818d   160
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f7h,020h,00fh,040h	;8191   VDP(1)=VDP(1) OR 64
	defb 000h
l160_fin:

; "La aventura ha terminado, Randar volvio con el corazon lleno y la paz con el a Mamorus"
l170:	defw l170_fin,170		;81a0   170
	defb 03ah,08fh,0e6h,085h,085h,085h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh	;81a4   '●●●  メッセーシ゛
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;81b3   180
	defb 041h,024h,0efh,022h,0d7h,0ddh,0c0h,0deh,0b0h,0a5h,022h,0f1h,04eh,041h,024h,0f1h,022h,0eah,020h,0ebh,0e4h,0e2h,0e9h,0eeh	;81b7   A$="ランタ゛ー・"+NA$+"は ひとつのほ゛うけんを おえた。^":
	defb 0deh,093h,099h,0fdh,086h,020h,095h,094h,0e0h,0a1h,05eh,022h,03ah	;81cf
	defb 059h,0efh,00fh,096h,03ah	;81dc   Y=150:
	defb 08dh,020h,00eh,09ah,001h	;81e1   GOSUB 410
	defb 000h
l180_fin:
;     Randar
;     ha terminado una aventura.
l190:	defw l190_fin,190		;81e7   190
	defb 041h,024h,0efh,022h,09fh,0e9h,020h,09ah,09ah,0fbh,0eah,020h,09ch,0deh,08dh,093h,09ch,0deh,0e2h,096h,0fdh,0e6h,020h,0f0h	;81eb   A$="その こころは し゛ゅうし゛つかんに みちあふれていた。^":
	defb 0e1h,091h,0ech,0fah,0e3h,092h,0e0h,0a1h,05eh,022h,03ah	;8203
	defb 059h,0efh,00fh,0a0h,03ah	;820e   Y=160:
	defb 08dh,020h,00eh,09ah,001h	;8213   GOSUB 410
	defb 000h
l190_fin:
;     Su corazon estaba lleno de satisfaccion.
l200:	defw l200_fin,200		;8219   200
	defb 041h,024h,0efh,022h,0d7h,0ddh,0c0h,0deh,0b0h,0a5h,022h,0f1h,04eh,041h,024h,0f1h,022h,0e9h,020h,096h,0e2h,0f4h,098h,0e3h	;821d   A$="ランタ゛ー・"+NA$+"の かつやくて゛ マモルスおうこくに@へいわか゛もと゛り まちのひとひ゛とも もとのせいかつに@もと゛っていった。^":
	defb 0deh,020h,0cfh,0d3h,0d9h,0bdh,095h,093h,09ah,098h,0e6h,040h,0edh,092h,0fch,096h,0deh,0f3h,0e4h,0deh,0f8h,020h,0efh,0e1h	;8235
	defb 0e9h,0ebh,0e4h,0ebh,0deh,0e4h,0f3h,020h,0f3h,0e4h,0e9h,09eh,092h,096h,0e2h,0e6h,040h,0f3h,0e4h,0deh,08fh,0e3h,092h,08fh	;824d
	defb 0e0h,0a1h,05eh,022h,03ah	;8265
	defb 059h,0efh,00fh,0aah,03ah	;826a   Y=170:
	defb 08dh,020h,00eh,09ah,001h	;826f   GOSUB 410
	defb 000h
l200_fin:
;     Randar
;     trajo la paz al reino de Mamorus, / y la gente de los pueblos / volvio a su vida de siempre.

; "El emblema real volvio al castillo, que tuvo rey nuevo, y la aventura se contara para siempre"
l210:	defw l210_fin,210		;8275   210
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;8279   FOR I=1 TO 500:
	defb 083h	;8285   NEXT
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;8287   220
	defb 0afh,028h,011h,02ch,00fh,096h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0d3h,029h,02ch,011h,02ch,042h,046h	;828b   LINE(0,150)-(255,211),0,BF
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;82a0   230
	defb 041h,024h,0efh,022h,095h,093h,099h,0e9h,0f3h,0fdh,09ch,08eh,093h,0eah,020h,09ch,0fbh,0e6h,0edh,0fdh,096h,0fdh,09bh,0fah	;82a4   A$="おうけのもんしょうは しろにへんかんされ あらたな おうを@むかえた。^":
	defb 020h,091h,0f7h,0e0h,0e5h,020h,095h,093h,086h,040h,0f1h,096h,094h,0e0h,0a1h,05eh,022h,03ah	;82bc
	defb 059h,0efh,00fh,096h,03ah	;82ce   Y=150:
	defb 08dh,020h,00eh,09ah,001h	;82d3   GOSUB 410
	defb 000h
l230_fin:
;     El emblema real volvio al castillo, / que recibio a un nuevo rey.
l240:	defw l240_fin,240		;82d9   240
	defb 041h,024h,0efh,022h,0d7h,0ddh,0c0h,0deh,0b0h,0a5h,022h,0f1h,04eh,041h,024h,0f1h,022h,0e9h,020h,0eeh,0deh,093h,099h,0fdh	;82dd   A$="ランタ゛ー・"+NA$+"の ほ゛うけんは マモルスおうこくの@て゛んせつとなり えいえんに かたりつか゛れるた゛ろう。^":
	defb 0eah,020h,0cfh,0d3h,0d9h,0bdh,095h,093h,09ah,098h,0e9h,040h,0e3h,0deh,0fdh,09eh,0e2h,0e4h,0e5h,0f8h,020h,094h,092h,094h	;82f5
	defb 0fdh,0e6h,020h,096h,0e0h,0f8h,0e2h,096h,0deh,0fah,0f9h,0e0h,0deh,0fbh,093h,0a1h,05eh,022h,03ah	;830d
	defb 059h,0efh,00fh,0aah,03ah	;8320   Y=170:
	defb 08dh,020h,00eh,09ah,001h	;8325   GOSUB 410
	defb 000h
l240_fin:
;     Randar
;     y su aventura seran leyenda en el reino / de Mamorus y se contaran para siempre.
l250:	defw l250_fin,250		;832b   250
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0bch,002h,03ah	;832f   FOR I=1 TO 700:
	defb 083h	;833b   NEXT
	defb 000h
l250_fin:

; Borra los textos y prepara los creditos
l260:	defw l260_fin,260		;833d   260
	defb 0afh,028h,011h,02ch,00fh,096h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0d3h,029h,02ch,011h,02ch,042h,046h	;8341   LINE(0,150)-(255,211),0,BF
	defb 000h
l260_fin:
l270:	defw l270_fin,270		;8356   270
	defb 0d2h,050h,041h,047h,045h,02ch,012h,03ah	;835a   SETPAGE,1:
	defb 09fh,03ah	;8362   CLS:
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;8364   SETPAGE,0
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;836c   280
	defb 08ch,020h,00eh,0feh,001h	;8370   RESTORE 510
	defb 000h
l280_fin:

; Noventa renglones: cada uno sube diez puntos, de dos en dos, por la pagina 1
l290:	defw l290_fin,290		;8376   290
	defb 082h,020h,04bh,0efh,012h,020h,0d9h,020h,00fh,05ah	;837a   FOR K=1 TO 90
	defb 000h
l290_fin:
l300:	defw l300_fin,300		;8385   300
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,017h	;8389   FOR I=1 TO 6
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;8393   310
	defb 0d6h,028h,00fh,050h,02ch,00fh,084h,029h,0f2h,028h,00fh,0c8h,02ch,00fh,0beh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;8397   COPY(80,132)-(200,190),1 TO (80,130),1
	defb 02ch,00fh,082h,029h,02ch,012h	;83af
	defb 000h
l310_fin:
l320:	defw l320_fin,320		;83b6   320
	defb 0d6h,028h,00fh,050h,02ch,00fh,082h,029h,0f2h,028h,00fh,0c8h,02ch,00fh,0b4h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;83ba   COPY(80,130)-(200,180),1 TO (80,130),0
	defb 02ch,00fh,082h,029h,02ch,011h	;83d2
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;83d9   330
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;83dd   FOR J=1 TO 50:
	defb 083h	;83e8   NEXT
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;83ea   340
	defb 083h,020h,049h	;83ee   NEXT I
	defb 000h
l340_fin:

; El renglon siguiente; si empieza por un numero, es su color
l350:	defw l350_fin,350		;83f2   350
	defb 087h,020h,041h,024h	;83f6   READ A$
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;83fb   360
	defb 042h,024h,0efh,0ffh,083h,028h,041h,024h,02ch,012h,02ch,013h,029h,03ah	;83ff   B$=MID$(A$,1,2):
	defb 043h,0efh,0ffh,094h,028h,042h,024h,029h	;840d   C=VAL(B$)
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;8416   370
	defb 08bh,020h,043h,0efh,011h,020h,0dah	;841a   IF C=0 THEN
	defb 020h,0bdh,020h,00fh,00fh,020h	;8421    COLOR 15 
	defb 03ah,0a1h,020h,0bdh,020h,043h,03ah	;8427   ELSE COLOR C:
	defb 041h,024h,0efh,0ffh,083h,028h,041h,024h,02ch,014h,02ch,00fh,00fh,029h	;842e   A$=MID$(A$,3,15)
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;843d   380
	defb 0d2h,050h,041h,047h,045h,02ch,012h,03ah	;8441   SETPAGE,1:
	defb 0c2h,028h,00fh,050h,02ch,00fh,0b4h,029h,02ch,011h,03ah	;8449   PSET(80,180),0:
	defb 091h,023h,012h,02ch,041h,024h	;8454   PRINT#1,A$
	defb 000h
l380_fin:

; Otro
l390:	defw l390_fin,390		;845b   390
	defb 083h,020h,04bh	;845f   NEXT K
	defb 000h
l390_fin:

; Se queda aqui: hay que apagar el ordenador
l400:	defw l400_fin,400		;8463   400
	defb 089h,020h,00eh,090h,001h	;8467   GOTO 400
	defb 000h
l400_fin:

; Escribe letra a letra: "@" es linea nueva y "^" es el final
l410:	defw l410_fin,410		;846d   410
	defb 03ah,08fh,0e6h,085h,085h,085h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0cbh,0aeh,0b3h,0bch,0deh	;8471   '●●●  メッセーシ゛ ヒョウシ゛
	defb 000h
l410_fin:
l420:	defw l420_fin,420		;8486   420
	defb 058h,0efh,00fh,00fh,03ah	;848a   X=15:
	defb 041h,0efh,012h	;848f   A=1
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;8493   430
	defb 08bh,020h,0ffh,083h,028h,041h,024h,02ch,041h,02ch,012h,029h,0efh,022h,040h,022h,020h,0dah	;8497   IF MID$(A$,A,1)="@" THEN
	defb 020h,041h,0efh,041h,0f1h,012h,03ah	;84a9    A=A+1:
	defb 058h,0efh,00fh,00fh,03ah	;84b0   X=15:
	defb 059h,0efh,059h,0f1h,00fh,00ah	;84b5   Y=Y+10
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;84bc   440
	defb 08bh,020h,0ffh,083h,028h,041h,024h,02ch,041h,02ch,012h,029h,0efh,022h,05eh,022h,020h,0dah	;84c0   IF MID$(A$,A,1)="^" THEN
	defb 020h,082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;84d2    FOR I=1 TO 500:
	defb 083h,03ah	;84df   NEXT:
	defb 08eh	;84e1   RETURN
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;84e3   450
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,011h,03ah	;84e7   PSET(X,Y),0:
	defb 091h,023h,012h,02ch,0ffh,083h,028h,041h,024h,02ch,041h,02ch,012h,029h,03ah	;84f0   PRINT#1,MID$(A$,A,1):
	defb 058h,0efh,058h,0f1h,019h,03ah	;84ff   X=X+8:
	defb 041h,0efh,041h,0f1h,012h	;8505   A=A+1
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;850b   460
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,028h,03ah	;850f   FOR I=1 TO 40:
	defb 083h,03ah	;851a   NEXT:
	defb 089h,020h,00eh,0aeh,001h	;851c   GOTO 430
	defb 000h
l460_fin:

; Subir el texto un renglon: aqui no lo usa nadie
l470:	defw l470_fin,470		;8522   470   (no se llega nunca)
	defb 0d6h,028h,00fh,00bh,02ch,00fh,0afh,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,00bh	;8526   COPY(11,175)-(249,199),0 TO (11,165),2
	defb 02ch,00fh,0a5h,029h,02ch,013h	;853e
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;8545   480   (no se llega nunca)
	defb 0d6h,028h,00fh,00bh,02ch,00fh,0a5h,029h,0f2h,028h,00fh,0f9h,02ch,00fh,0c7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,00bh	;8549   COPY(11,165)-(249,199),2 TO (11,165),0:
	defb 02ch,00fh,0a5h,029h,02ch,011h,03ah	;8561
	defb 08eh	;8568   RETURN
	defb 000h
l480_fin:

; Los colores del dibujo
l490:	defw l490_fin,490		;856a   490   (no se llega nunca)
	defb 03ah,08fh,0e6h	;856e   '
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;8572   500   (no se llega nunca)
	defb 084h,020h,034h,02ch,033h,02ch,030h,02ch,020h,034h,02ch,034h,02ch,030h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,033h	;8576   DATA 4,3,0, 4,4,0, 2,2,2, 3,3,3, 5,5,5, 3,0,0, 0,0,4, 0,0,5, 0,0,6, 0,6,7, 0,3,7, 7,2,0, 5,0,0, 7,3,0
	defb 02ch,033h,02ch,033h,02ch,020h,035h,02ch,035h,02ch,035h,02ch,020h,033h,02ch,030h,02ch,030h,02ch,020h,030h,02ch,030h,02ch	;858e
	defb 034h,02ch,020h,030h,02ch,030h,02ch,035h,02ch,020h,030h,02ch,030h,02ch,036h,02ch,020h,030h,02ch,036h,02ch,037h,02ch,020h	;85a6
	defb 030h,02ch,033h,02ch,037h,02ch,020h,037h,02ch,032h,02ch,030h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,033h	;85be
	defb 02ch,030h	;85d6
	defb 000h
l500_fin:

; El reparto: los monstruos, en ingles
l510:	defw l510_fin,510		;85d9   510
	defb 084h,020h,031h,033h,043h,041h,053h,054h,02ch,02ch,047h,052h,045h,045h,04eh,020h,053h,04ch,049h,04dh,045h,02ch,052h,045h	;85dd   DATA 13CAST,,GREEN SLIME,RED SLIME,BLOOD BALL,POISON MUSHROOM
	defb 044h,020h,053h,04ch,049h,04dh,045h,02ch,042h,04ch,04fh,04fh,044h,020h,042h,041h,04ch,04ch,02ch,050h,04fh,049h,053h,04fh	;85f5
	defb 04eh,020h,04dh,055h,053h,048h,052h,04fh,04fh,04dh	;860d
	defb 000h
l510_fin:
l520:	defw l520_fin,520		;8618   520
	defb 084h,020h,04bh,049h,04ch,04ch,045h,052h,020h,042h,045h,045h,02ch,042h,041h,043h,054h,045h,052h,049h,041h,04eh,02ch,04ch	;861c   DATA KILLER BEE,BACTERIAN,LITTLE EAGLE,SPRATTER,MAD FACE,BLOOD WING
	defb 049h,054h,054h,04ch,045h,020h,045h,041h,047h,04ch,045h,02ch,053h,050h,052h,041h,054h,054h,045h,052h,02ch,04dh,041h,044h	;8634
	defb 020h,046h,041h,043h,045h,02ch,042h,04ch,04fh,04fh,044h,020h,057h,049h,04eh,047h	;864c
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;865d   530
	defb 084h,020h,04bh,049h,04eh,047h,020h,043h,04fh,042h,04ch,041h,02ch,052h,04fh,043h,04bh,020h,046h,041h,043h,045h,02ch,044h	;8661   DATA KING COBLA,ROCK FACE,DRAGON HOUSE,MAD SLIME,MATANGO,TAGER FISH
	defb 052h,041h,047h,04fh,04eh,020h,048h,04fh,055h,053h,045h,02ch,04dh,041h,044h,020h,053h,04ch,049h,04dh,045h,02ch,04dh,041h	;8679
	defb 054h,041h,04eh,047h,04fh,02ch,054h,041h,047h,045h,052h,020h,046h,049h,053h,048h	;8691
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;86a2   540
	defb 084h,020h,044h,045h,056h,049h,04ch,020h,050h,041h,049h,053h,04fh,04eh,02ch,042h,049h,047h,020h,048h,04fh,052h,043h,045h	;86a6   DATA DEVIL PAISON,BIG HORCE,IRON MASK,RED SCORPION,CAVE SLIME
	defb 02ch,049h,052h,04fh,04eh,020h,04dh,041h,053h,04bh,02ch,052h,045h,044h,020h,053h,043h,04fh,052h,050h,049h,04fh,04eh,02ch	;86be
	defb 043h,041h,056h,045h,020h,053h,04ch,049h,04dh,045h	;86d6
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;86e1   550
	defb 084h,020h,050h,04ch,054h,04fh,048h,02ch,04dh,041h,052h,04dh,02ch,042h,04ch,055h,045h,020h,04bh,049h,04ch,04ch,045h,052h	;86e5   DATA PLTOH,MARM,BLUE KILLER,J.SON,BACTERIUM,SMALL DRAGON,CAVE SHARK
	defb 02ch,04ah,02eh,053h,04fh,04eh,02ch,042h,041h,043h,054h,045h,052h,049h,055h,04dh,02ch,053h,04dh,041h,04ch,04ch,020h,044h	;86fd
	defb 052h,041h,047h,04fh,04eh,02ch,043h,041h,056h,045h,020h,053h,048h,041h,052h,04bh	;8715
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8726   560
	defb 084h,020h,05ah,04fh,04dh,042h,049h,045h,02ch,047h,048h,04fh,053h,054h,02ch,044h,052h,041h,047h,04fh,04eh,020h,050h,055h	;872a   DATA ZOMBIE,GHOST,DRAGON PUPPY,SHARK LIZARD,ORC,METAL SHARK,MURDERER
	defb 050h,050h,059h,02ch,053h,048h,041h,052h,04bh,020h,04ch,049h,05ah,041h,052h,044h,02ch,04fh,052h,043h,02ch,04dh,045h,054h	;8742
	defb 041h,04ch,020h,053h,048h,041h,052h,04bh,02ch,04dh,055h,052h,044h,045h,052h,045h,052h	;875a
	defb 000h
l560_fin:

; ...y Nesty Ruba
l570:	defw l570_fin,570		;876c   570
	defb 084h,020h,04fh,052h,043h,020h,047h,049h,041h,04eh,054h,02ch,04ch,049h,056h,045h,020h,04bh,049h,04dh,045h,052h,041h,02ch	;8770   DATA ORC GIANT,LIVE KIMERA,DARK MARM,POLTOR GYST,,NESTY RUBA
	defb 044h,041h,052h,04bh,020h,04dh,041h,052h,04dh,02ch,050h,04fh,04ch,054h,04fh,052h,020h,047h,059h,053h,054h,02ch,02ch,04eh	;8788
	defb 045h,053h,054h,059h,020h,052h,055h,042h,041h	;87a0
	defb 000h
l570_fin:

; La gente de los tres pueblos
l580:	defw l580_fin,580		;87aa   580
	defb 084h,020h,02ch,02ch,02ch,031h,033h,054h,04fh,057h,04eh,053h,020h,050h,045h,04fh,050h,04ch,045h,02ch,02ch,04dh,041h,047h	;87ae   DATA ,,,13TOWNS PEOPLE,,MAGIC OLD WOMAN,ANC OLD MAN,GORISUN,NOBOLI,KUNIOHARA
	defb 049h,043h,020h,04fh,04ch,044h,020h,057h,04fh,04dh,041h,04eh,02ch,041h,04eh,043h,020h,04fh,04ch,044h,020h,04dh,041h,04eh	;87c6
	defb 02ch,047h,04fh,052h,049h,053h,055h,04eh,02ch,04eh,04fh,042h,04fh,04ch,049h,02ch,04bh,055h,04eh,049h,04fh,048h,041h,052h	;87de
	defb 041h	;87f6
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;87f8   590
	defb 084h,020h,052h,041h,053h,055h,04dh,02ch,04dh,04fh,053h,054h,020h,04fh,04ch,044h,020h,04dh,041h,04eh,02ch,049h,04eh,046h	;87fc   DATA RASUM,MOST OLD MAN,INFORMATION,MAPOY,CASTRO
	defb 04fh,052h,04dh,041h,054h,049h,04fh,04eh,02ch,04dh,041h,050h,04fh,059h,02ch,043h,041h,053h,054h,052h,04fh	;8814
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;882a   600
	defb 084h,020h,043h,048h,041h,04bh,049h,052h,049h,04eh,02ch,054h,041h,04eh,04ah,049h,020h,04fh,04ch,044h,020h,04dh,041h,04eh	;882e   DATA CHAKIRIN,TANJI OLD MAN,GONZ,ROSAM,VILLAGE HEADMAN
	defb 02ch,047h,04fh,04eh,05ah,02ch,052h,04fh,053h,041h,04dh,02ch,056h,049h,04ch,04ch,041h,047h,045h,020h,048h,045h,041h,044h	;8846
	defb 04dh,041h,04eh	;885e
	defb 000h
l600_fin:

; Quien hizo que: diseno y guion, KEMSX; programa, K. Hira; monstruos, D. Wakamiya; musica, Y. Simogouchi; y los agradecimientos
l610:	defw l610_fin,610		;8862   610
	defb 084h,020h,02ch,02ch,02ch,031h,033h,043h,052h,045h,044h,049h,054h,053h,02ch,02ch,031h,030h,047h,041h,04dh,045h,020h,044h	;8866   DATA ,,,13CREDITS,,10GAME DESIGN,KEMSX,10SCENARIO,KEMSX
	defb 045h,053h,049h,047h,04eh,02ch,04bh,045h,04dh,053h,058h,02ch,031h,030h,053h,043h,045h,04eh,041h,052h,049h,04fh,02ch,04bh	;887e
	defb 045h,04dh,053h,058h	;8896
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;889b   620
	defb 084h,020h,031h,030h,050h,052h,04fh,047h,052h,041h,04dh,02ch,04bh,02eh,048h,049h,052h,041h,02ch,031h,030h,04dh,04fh,04eh	;889f   DATA 10PROGRAM,K.HIRA,10MONSTER DESIGN,D.WAKAMIYA
	defb 053h,054h,045h,052h,020h,044h,045h,053h,049h,047h,04eh,02ch,044h,02eh,057h,041h,04bh,041h,04dh,049h,059h,041h	;88b7
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;88ce   630
	defb 084h,020h,031h,030h,04dh,055h,053h,049h,043h,02ch,059h,02eh,053h,049h,04dh,04fh,047h,04fh,055h,043h,048h,049h	;88d2   DATA 10MUSIC,Y.SIMOGOUCHI
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;88e9   640
	defb 084h,020h,031h,030h,053h,050h,045h,043h,049h,041h,04ch,020h,054h,048h,041h,04eh,04bh,053h,02ch,048h,02eh,04bh,055h,04eh	;88ed   DATA 10SPECIAL THANKS,H.KUNIKUBO,I.FURUMITU,H.KOMATU
	defb 049h,04bh,055h,042h,04fh,02ch,049h,02eh,046h,055h,052h,055h,04dh,049h,054h,055h,02ch,048h,02eh,04bh,04fh,04dh,041h,054h	;8905
	defb 055h	;891d
	defb 000h
l640_fin:

; Presentado por KEMSX, y fin
l650:	defw l650_fin,650		;891f   650
	defb 084h,020h,02ch,02ch,02ch,022h,031h,030h,050h,052h,045h,053h,045h,04eh,054h,045h,044h,020h,042h,059h,022h,02ch,022h,020h	;8923   DATA ,,,"10PRESENTED BY","   KEMSX",,"13  THE END",
	defb 020h,020h,04bh,045h,04dh,053h,058h,022h,02ch,02ch,022h,031h,033h,020h,020h,054h,048h,045h,020h,045h,04eh,044h,022h,02ch	;893b
	defb 000h
l650_fin:

; No hay mas lineas
	defw 00000h		;8954

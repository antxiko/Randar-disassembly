; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - DISASM.BAS: un desensamblador, de regalo, 196 lineas
; Es el fichero DISASM.BAS. El mismo programa, solo en texto: src/disasm.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A     cuentas; un byte
;   A$    la direccion o la orden; un byte en hexadecimal
;   AD    donde estan los bytes de la instruccion
;   B     cuentas; un byte
;   B$    el codigo que se compara; una tecla
;   BD    la direccion que se desensambla
;   BD$   la misma, con cuatro cifras
;   C     cuentas; una direccion
;   C$    la instruccion en texto
;   CH$   los bytes como letras
;   CS    1 si se graba en cinta
;   CZ    1 si aun no se ha abierto la cinta
;   E$    el primer byte, si es CB, DD, ED o FD
;   F$    CB, si lo lleva detras de DD o FD
;   G     donde se lee
;   GY    el numero de linea que se graba
;   GY$   el mismo, en texto
;   I     cuentas
;   J     cuentas
;   K     cuantos bytes tiene la instruccion
;   K9    cuantas letras se han escrito
;   MS    la ranura de la memoria
;   MS$   la misma, en texto
;   OF    lo que se suma a las direcciones escritas: nada
;   OJ$   los bytes, para la cinta
;   P     1 si va tambien a la impresora
;   Q     1 si la cinta lleva ademas los bytes
;   QQ    guarda K9
;   S2    de que ranura copiar
;   S3    a que ranura
;   S4    de donde, byte bajo
;   S5    de donde, byte alto
;   S6    a donde, byte bajo
;   S7    a donde, byte alto
;   S8    cuantos, byte bajo
;   S9    cuantos, byte alto
;   SL    la ranura que se mira
;   SL$   la misma, en texto
;   U     una letra
;   U$    el byte alto de un numero
;   V     AFFF: el final de la rutina de copia
;   V1    la direccion de paso, byte bajo
;   V2    la direccion de paso, byte alto
;   W     lo que devuelve USR
;   Z     un byte
;   Z$    el mismo, como letra

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; "Desensamblador sencillo, version 2.0", del 15 de febrero de 1988, por M. Miyamoto
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,020h,02ah,02ah,020h,0b6h,0ddh,0b2h,0a5h,0b7h,0deh,0ach,0b8h,0b1h,0beh,0ddh,0cch,0deh,0d7h,0b0h,020h,056h	;8005   ' ** カンイ・キ゛ャクアセンフ゛ラー Ver 2.0 **
	defb 065h,072h,020h,032h,02eh,030h,020h,02ah,02ah	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8027   20
	defb 03ah,08fh,0e6h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,031h,039h,038h,038h,02ch,030h,032h,02ch,031h,035h,020h	;802b   '          1988,02,15  by M.MIYAMOTO
	defb 020h,062h,079h,020h,04dh,02eh,04dh,049h,059h,041h,04dh,04fh,054h,04fh	;8043
	defb 000h
l20_fin:
l30:	defw l30_fin,30		;8052   30
	defb 03ah,08fh,0e6h	;8056   '
	defb 000h
l30_fin:

; Reserva sitio y mira en que ranura esta la memoria
l40:	defw l40_fin,40		;805a   40
	defb 03ah,08fh,0e6h,02ah,02ah,020h,0b2h,0c6h,0bch,0ach,0d7h,0b2h,0bdh,0deh	;805e   '** イニシャライス゛
	defb 000h
l40_fin:
l45:	defw l45_fin,45		;806d   45
	defb 092h,00fh,064h,02ch,00ch,09fh,0afh,03ah	;8071   CLEAR100,&HAF9F:
	defb 056h,0efh,0ffh,085h,028h,0ffh,090h,028h,00ch,0a8h,000h,029h,0f4h,00fh,010h,029h,0f6h,014h,03ah	;8079   V=INT(INP(&HA8)/16)AND3:
	defb 08bh,0ffh,097h,028h,00ch,0c1h,0fch,0f1h,056h,029h,0f6h,00ch,080h,000h,020h,0dah	;808c   IFPEEK(&HFCC1+V)AND&H80 THEN
	defb 053h,04ch,024h,0efh,0ffh,09bh,028h,056h,029h,0f1h,0ffh,09bh,028h,0ffh,085h,028h,0ffh,097h,028h,00ch,0c5h,0fch,0f1h,056h	;809c   SL$=HEX$(V)+HEX$(INT(PEEK(&HFCC5+V)/16)AND3) 
	defb 029h,0f4h,00fh,010h,029h,0f6h,014h,029h,020h	;80b4
	defb 03ah,0a1h,020h,053h,04ch,024h,0efh,0ffh,09bh,028h,056h,029h,0f1h,022h,020h,022h	;80bd   ELSE SL$=HEX$(V)+" "
	defb 000h
l45_fin:
l50:	defw l50_fin,50		;80ce   50
	defb 056h,0efh,00ch,0ffh,0afh,03ah	;80d2   V=&HAFFF:
	defb 043h,0efh,056h,0f2h,00ch,00fh,000h,03ah	;80d8   C=V-&HF:
	defb 08dh,00eh,06eh,000h,03ah	;80e0   GOSUB110:
	defb 056h,031h,0efh,041h,03ah	;80e5   V1=A:
	defb 056h,032h,0efh,042h,03ah	;80ea   V2=B:
	defb 097h,0deh,047h,024h,028h,047h,029h,0efh,0ffh,082h,028h,022h,030h,022h,0f1h,0ffh,09bh,028h,0ffh,097h,028h,047h,029h,029h	;80ef   DEFFNG$(G)=RIGHT$("0"+HEX$(PEEK(G)),2):
	defb 02ch,013h,029h,03ah	;8107
	defb 050h,0efh,011h,03ah	;810b   P=0:
	defb 047h,059h,0efh,01ch,0e8h,003h,03ah	;810f   GY=1000:
	defb 08dh,00eh,044h,007h,03ah	;8116   GOSUB1860:
	defb 04dh,053h,024h,0efh,053h,04ch,024h,03ah	;811b   MS$=SL$:
	defb 04dh,053h,0efh,053h,04ch,03ah	;8123   MS=SL:
	defb 053h,032h,0efh,053h,04ch,03ah	;8129   S2=SL:
	defb 08bh,020h,0ffh,097h,028h,056h,0f2h,00fh,05fh,029h,0f0h,0eeh,00ch,018h,000h,020h,0dah	;812f   IF PEEK(V-95)<>&H18 THEN
	defb 0c5h,011h	;8140   SCREEN0
	defb 000h
l50_fin:
l60:	defw l60_fin,60		;8143   60
	defb 04fh,046h,0efh,0f2h,00ch,000h,000h,020h,03ah,08fh,0e6h,02dh,02dh,02dh,0cch,0dfh,0d8h,0ddh,0c4h,0a5h,0b5h,0cch,0beh,0afh	;8147   OF=-&H0 '---フ゜リント・オフセットち
	defb 0c4h,0e1h	;815f
	defb 000h
l60_fin:

; Escribe en AFA0 una rutina que copia memoria de cualquier ranura, y le corrige las direcciones
l70:	defw l70_fin,70		;8162   70
	defb 08ch,00eh,0c2h,006h,03ah	;8166   RESTORE1730:
	defb 049h,0efh,056h,0f2h,00fh,05fh	;816b   I=V-95
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;8172   80
	defb 087h,020h,041h,024h,03ah	;8176   READ A$:
	defb 08bh,020h,041h,024h,0f0h,0eeh,022h,02ah,022h,020h,0dah	;817b   IF A$<>"*" THEN
	defb 020h,098h,049h,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,03ah	;8186    POKEI,VAL("&H"+A$):
	defb 049h,0efh,049h,0f1h,012h,03ah	;8196   I=I+1:
	defb 089h,00eh,050h,000h	;819c   GOTO80
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;81a1   90
	defb 043h,0efh,056h,0f2h,00fh,05bh,03ah	;81a5   C=V-91:
	defb 08dh,00eh,06eh,000h,03ah	;81ac   GOSUB110:
	defb 098h,056h,0f2h,00fh,054h,02ch,041h,03ah	;81b1   POKEV-84,A:
	defb 098h,056h,0f2h,00fh,053h,02ch,042h,03ah	;81b9   POKEV-83,B:
	defb 043h,0efh,056h,0f2h,00fh,059h,03ah	;81c1   C=V-89:
	defb 08dh,00eh,06eh,000h,03ah	;81c8   GOSUB110:
	defb 098h,056h,0f2h,00fh,050h,02ch,041h,03ah	;81cd   POKEV-80,A:
	defb 098h,056h,0f2h,00fh,04fh,02ch,042h,03ah	;81d5   POKEV-79,B:
	defb 043h,0efh,056h,0f2h,00fh,057h,03ah	;81dd   C=V-87:
	defb 08dh,00eh,06eh,000h,03ah	;81e4   GOSUB110:
	defb 098h,056h,0f2h,00fh,04ch,02ch,041h,03ah	;81e9   POKEV-76,A:
	defb 098h,056h,0f2h,00fh,04bh,02ch,042h,03ah	;81f1   POKEV-75,B:
	defb 043h,0efh,056h,0f2h,00fh,05dh,03ah	;81f9   C=V-93:
	defb 08dh,00eh,06eh,000h,03ah	;8200   GOSUB110:
	defb 098h,056h,0f2h,00fh,046h,02ch,041h,03ah	;8205   POKEV-70,A:
	defb 098h,056h,0f2h,00fh,045h,02ch,042h,03ah	;820d   POKEV-69,B:
	defb 043h,0efh,056h,0f2h,00fh,05ch	;8215   C=V-92
	defb 000h
l90_fin:
l100:	defw l100_fin,100		;821c   100
	defb 08dh,00eh,06eh,000h,03ah	;8220   GOSUB110:
	defb 098h,056h,0f2h,00fh,03ah,02ch,041h,03ah	;8225   POKEV-58,A:
	defb 098h,056h,0f2h,00fh,039h,02ch,042h,03ah	;822d   POKEV-57,B:
	defb 043h,0efh,056h,0f2h,00fh,04ah,03ah	;8235   C=V-74:
	defb 08dh,00eh,06eh,000h,03ah	;823c   GOSUB110:
	defb 098h,056h,0f2h,00fh,02bh,02ch,041h,03ah	;8241   POKEV-43,A:
	defb 098h,056h,0f2h,00fh,02ah,02ch,042h,03ah	;8249   POKEV-42,B:
	defb 091h,03ah	;8251   PRINT:
	defb 091h,03ah	;8253   PRINT:
	defb 089h,00eh,078h,000h	;8255   GOTO120
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;825a   110
	defb 041h,024h,0efh,0ffh,082h,028h,022h,030h,030h,030h,022h,0f1h,0ffh,09bh,028h,043h,029h,02ch,015h,029h,03ah	;825e   A$=RIGHT$("000"+HEX$(C),4):
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,082h,028h,041h,024h,02ch,013h,029h,029h,03ah	;8273   A=VAL("&H"+RIGHT$(A$,2)):
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,081h,028h,041h,024h,02ch,013h,029h,029h,03ah	;8287   B=VAL("&H"+LEFT$(A$,2)):
	defb 08eh	;829b   RETURN
	defb 000h
l110_fin:

; STOP lleva a la salida
l120:	defw l120_fin,120		;829d   120
	defb 095h,020h,090h,020h,08dh,00eh,0e8h,003h,03ah	;82a1   ON STOP GOSUB1000:
	defb 090h,020h,095h,03ah	;82aa   STOP ON:
	defb 03ah,08fh,0e6h,04fh,04eh,045h,052h,052h,04fh,052h,020h,047h,04fh,054h,04fh,034h,030h	;82ae   'ONERROR GOTO40
	defb 000h
l120_fin:

; Las teclas de funcion ensenian las ordenes
l130:	defw l130_fin,130		;82c0   130
	defb 03ah,08fh,0e6h	;82c4   '
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;82c8   140
	defb 03ah,08fh,0e6h,02ah,02ah,020h,04bh,045h,059h,020h,0b3h,0b9h,0c2h,0b9h	;82cc   '** KEY ウケツケ
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;82db   150
	defb 08dh,00eh,044h,007h,03ah	;82df   GOSUB1860:
	defb 08ch,00eh,0d0h,007h,03ah	;82e4   RESTORE2000:
	defb 082h,020h,04ah,0efh,013h,020h,0d9h,020h,016h,03ah	;82e9   FOR J=2 TO 5:
	defb 08dh,00eh,034h,008h,03ah	;82f3   GOSUB2100:
	defb 083h,03ah	;82f8   NEXT:
	defb 08bh,020h,050h,0efh,012h,020h,0dah	;82fa   IF P=1 THEN
	defb 020h,04ah,0efh,014h,03ah	;8301    J=3:
	defb 08dh,00eh,034h,008h	;8306   GOSUB2100
	defb 000h
l150_fin:
l160:	defw l160_fin,160		;830b   160
	defb 08ch,00eh,0dah,007h,03ah	;830f   RESTORE2010:
	defb 082h,04ah,0efh,017h,0d9h,00fh,00ah,03ah	;8314   FORJ=6TO10:
	defb 08dh,00eh,034h,008h,03ah	;831c   GOSUB2100:
	defb 083h,03ah	;8321   NEXT:
	defb 0cch,01ah,02ch,022h,022h,03ah	;8323   KEY9,"":
	defb 08bh,020h,043h,053h,0efh,012h,020h,0dah	;8329   IF CS=1 THEN
	defb 020h,04ah,0efh,016h,03ah	;8331    J=5:
	defb 08dh,00eh,034h,008h	;8336   GOSUB2100
	defb 000h
l160_fin:

; Pide una direccion o una orden: S copiar de una ranura, G saltar, C y CA a la cinta, M cambiar la memoria, P impresora
l170:	defw l170_fin,170		;833b   170
	defb 0d8h,011h,02ch,0e8h,0f2h,012h,03ah	;833f   LOCATE0,CSRLIN-1:
	defb 08dh,00eh,026h,007h,03ah	;8346   GOSUB1830:
	defb 08bh,020h,041h,024h,0efh,022h,053h,022h,020h,0f7h,020h,041h,024h,0efh,022h,073h,022h,020h,0dah	;834b   IF A$="S" OR A$="s" THEN
	defb 020h,089h,020h,00eh,07ch,006h	;835e    GOTO 1660
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;8365   180
	defb 08bh,020h,041h,024h,0efh,022h,047h,022h,020h,0f7h,020h,041h,024h,0efh,022h,067h,022h,020h,0dah	;8369   IF A$="G" OR A$="g" THEN
	defb 020h,00eh,06ch,007h	;837c    1900
	defb 000h
l180_fin:
l190:	defw l190_fin,190		;8381   190
	defb 08bh,020h,041h,024h,0efh,022h,043h,022h,020h,0f7h,020h,041h,024h,0efh,022h,063h,022h,020h,0dah	;8385   IF A$="C" OR A$="c" THEN
	defb 020h,043h,053h,0efh,012h,0f2h,043h,053h,03ah	;8398    CS=1-CS:
	defb 08bh,020h,043h,053h,0efh,011h,020h,0dah	;83a1   IF CS=0 THEN
	defb 020h,051h,0efh,011h,03ah	;83a9    Q=0:
	defb 0b4h,03ah	;83ae   CLOSE:
	defb 089h,00eh,096h,000h,020h	;83b0   GOTO150 
	defb 03ah,0a1h,020h,043h,05ah,0efh,012h,03ah	;83b5   ELSE CZ=1:
	defb 089h,00eh,096h,000h	;83bd   GOTO150
	defb 000h
l190_fin:
l200:	defw l200_fin,200		;83c2   200
	defb 08bh,020h,041h,024h,0efh,022h,043h,041h,022h,020h,0f7h,020h,041h,024h,0efh,022h,063h,061h,022h,020h,0dah	;83c6   IF A$="CA" OR A$="ca" THEN
	defb 020h,08bh,020h,043h,053h,0efh,012h,0f6h,051h,0efh,011h,020h,0dah	;83db    IF CS=1ANDQ=0 THEN
	defb 020h,051h,0efh,012h,03ah	;83e8    Q=1:
	defb 089h,00eh,096h,000h,020h	;83ed   GOTO150 
	defb 03ah,0a1h,020h,08bh,020h,043h,053h,0efh,011h,020h,0dah	;83f2   ELSE IF CS=0 THEN
	defb 020h,051h,0efh,012h,03ah	;83fd    Q=1:
	defb 043h,053h,0efh,012h,03ah	;8402   CS=1:
	defb 043h,05ah,0efh,012h,03ah	;8407   CZ=1:
	defb 089h,00eh,096h,000h,020h	;840c   GOTO150 
	defb 03ah,0a1h,020h,08bh,020h,043h,053h,0efh,012h,020h,0f6h,020h,051h,0efh,012h,020h,0dah	;8411   ELSE IF CS=1 AND Q=1 THEN
	defb 020h,0b4h,03ah	;8422    CLOSE:
	defb 043h,053h,0efh,011h,03ah	;8425   CS=0:
	defb 051h,0efh,011h,03ah	;842a   Q=0:
	defb 089h,00eh,096h,000h	;842e   GOTO150
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;8433   210
	defb 042h,044h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,081h,028h,041h,024h,02ch,015h,029h,029h	;8437   BD=VAL("&H"+LEFT$(A$,4))
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;844c   220
	defb 08bh,020h,041h,024h,0efh,022h,04dh,022h,020h,0f7h,020h,041h,024h,0efh,022h,06dh,022h,020h,0dah	;8450   IF A$="M" OR A$="m" THEN
	defb 020h,00eh,04ch,004h	;8463    1100
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;8468   230
	defb 08bh,020h,041h,024h,0efh,022h,050h,022h,020h,0f7h,020h,041h,024h,0efh,022h,070h,022h,020h,0dah	;846c   IF A$="P" OR A$="p" THEN
	defb 020h,050h,0efh,012h,0f2h,050h,020h,03ah	;847f    P=1-P :
	defb 089h,00eh,096h,000h,020h	;8487   GOTO150 
	defb 03ah,0a1h,020h,091h	;848c   ELSE PRINT
	defb 000h
l230_fin:

; Abre el fichero de la cinta
l240:	defw l240_fin,240		;8491   240
	defb 08bh,020h,043h,053h,0efh,012h,020h,0f6h,020h,043h,05ah,0efh,012h,020h,0dah	;8495   IF CS=1 AND CZ=1 THEN
	defb 020h,0b0h,022h,043h,041h,053h,03ah,0b8h,0dbh,0bdh,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h,012h,03ah	;84a4    OPEN"CAS:クロス" FOR OUTPUT AS#1:
	defb 043h,05ah,0efh,011h	;84ba   CZ=0
	defb 000h
l240_fin:
;     CAS: volcado
l250:	defw l250_fin,250		;84bf   250
	defb 08bh,020h,043h,053h,0efh,012h,020h,0dah	;84c3   IF CS=1 THEN
	defb 020h,091h,023h,012h,02ch,0ffh,093h,028h,047h,059h,029h,0f1h,022h,020h,027h,03bh,020h,02ah,02ah,022h,0f1h,0ffh,082h,028h	;84cb    PRINT#1,STR$(GY)+" '; **"+RIGHT$("000"+HEX$(BD),4)+"H":
	defb 022h,030h,030h,030h,022h,0f1h,0ffh,09bh,028h,042h,044h,029h,02ch,015h,029h,0f1h,022h,048h,022h,03ah	;84e3
	defb 047h,059h,0efh,047h,059h,0f1h,00fh,00ah	;84f7   GY=GY+10
	defb 000h
l250_fin:

; Un renglon: se trae los bytes de esa direccion
l260:	defw l260_fin,260		;8500   260
	defb 03ah,08fh,0e6h	;8504   '
	defb 000h
l260_fin:
l270:	defw l270_fin,270		;8508   270
	defb 03ah,08fh,0e6h,02ah,02ah,020h,0d2h,0b2h,0ddh,02dh,04ch,04fh,04fh,050h	;850c   '** メイン-LOOP
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;851b   280
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,01bh,029h,020h,0dah	;851f   IF INKEY$=CHR$(27) THEN
	defb 020h,041h,024h,0efh,0ffh,09bh,028h,042h,044h,029h,03ah	;852b    A$=HEX$(BD):
	defb 091h,03ah	;8536   PRINT:
	defb 091h,03ah	;8538   PRINT:
	defb 089h,00eh,096h,000h	;853a   GOTO150
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;853f   290
	defb 042h,044h,024h,0efh,0ffh,082h,028h,022h,030h,030h,030h,022h,0f1h,0ffh,09bh,028h,042h,044h,029h,02ch,015h,029h	;8543   BD$=RIGHT$("000"+HEX$(BD),4)
	defb 000h
l290_fin:
l300:	defw l300_fin,300		;855a   300
	defb 041h,044h,0efh,056h,0f2h,00ch,00fh,000h,03ah	;855e   AD=V-&HF:
	defb 053h,032h,0efh,053h,04ch,03ah	;8567   S2=SL:
	defb 053h,034h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,082h,028h,042h,044h,024h,02ch,013h,029h,029h,03ah	;856d   S4=VAL("&H"+RIGHT$(BD$,2)):
	defb 053h,035h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,081h,028h,042h,044h,024h,02ch,013h,029h,029h,03ah	;8583   S5=VAL("&H"+LEFT$(BD$,2)):
	defb 053h,036h,0efh,056h,031h,03ah	;8599   S6=V1:
	defb 053h,037h,0efh,056h,032h,03ah	;859f   S7=V2:
	defb 053h,033h,0efh,04dh,053h,03ah	;85a5   S3=MS:
	defb 053h,038h,0efh,015h,03ah	;85ab   S8=4:
	defb 053h,039h,0efh,011h,03ah	;85b0   S9=0:
	defb 08dh,00eh,0b8h,006h	;85b5   GOSUB1720
	defb 000h
l300_fin:

; Escribe la direccion
l310:	defw l310_fin,310		;85ba   310
	defb 091h,0ffh,082h,028h,022h,030h,030h,030h,022h,0f1h,0ffh,09bh,028h,042h,044h,0f1h,04fh,046h,029h,02ch,015h,029h,0f1h,022h	;85be   PRINTRIGHT$("000"+HEX$(BD+OF),4)+"  ";:
	defb 020h,020h,022h,03bh,03ah	;85d6
	defb 045h,024h,0efh,022h,022h,03ah	;85db   E$="":
	defb 046h,024h,0efh,022h,022h,03ah	;85e1   F$="":
	defb 043h,048h,024h,0efh,022h,022h,03ah	;85e7   CH$="":
	defb 08ch	;85ee   RESTORE
	defb 000h
l310_fin:
l320:	defw l320_fin,320		;85f0   320
	defb 08bh,020h,050h,0efh,012h,020h,0dah	;85f4   IF P=1 THEN
	defb 020h,09dh,0ffh,082h,028h,022h,030h,030h,030h,022h,0f1h,0ffh,09bh,028h,042h,044h,0f1h,04fh,046h,029h,02ch,015h,029h,0f1h	;85fb    LPRINTRIGHT$("000"+HEX$(BD+OF),4)+"  ";
	defb 022h,020h,020h,022h,03bh	;8613
	defb 000h
l320_fin:

; Mira si empieza por DD, FD, ED o CB
l330:	defw l330_fin,330		;8619   330
	defb 03ah,08fh,0e6h	;861d   '
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;8621   340
	defb 03ah,08fh,0e6h,02ah,02ah,020h,0d8h,0bdh,0c4h,0b1h,020h,0beh,0ddh,0c0h,0b8h	;8625   '** リストア センタク
	defb 000h
l340_fin:
l350:	defw l350_fin,350		;8635   350
	defb 047h,0efh,041h,044h,03ah	;8639   G=AD:
	defb 041h,024h,0efh,0deh,047h,024h,028h,047h,029h,03ah	;863e   A$=FNG$(G):
	defb 08bh,020h,041h,024h,0f0h,0eeh,022h,044h,044h,022h,020h,0f6h,020h,041h,024h,0f0h,0eeh,022h,046h,044h,022h,020h,0dah	;8648   IF A$<>"DD" AND A$<>"FD" THEN
	defb 020h,00eh,072h,001h,020h	;865f    370 
	defb 03ah,0a1h,020h,045h,024h,0efh,041h,024h,03ah	;8664   ELSE E$=A$:
	defb 041h,044h,0efh,041h,044h,0f1h,012h,03ah	;866d   AD=AD+1:
	defb 08ch,020h,00eh,018h,006h,03ah	;8675   RESTORE 1560:
	defb 047h,0efh,041h,044h,03ah	;867b   G=AD:
	defb 041h,024h,0efh,0deh,047h,024h,028h,047h,029h,03ah	;8680   A$=FNG$(G):
	defb 08bh,020h,0ffh,097h,028h,041h,044h,029h,0efh,00ch,0cbh,000h,020h,0dah	;868a   IF PEEK(AD)=&HCB THEN
	defb 020h,041h,044h,0efh,041h,044h,0f1h,012h,03ah	;8698    AD=AD+1:
	defb 046h,024h,0efh,022h,043h,042h,022h,03ah	;86a1   F$="CB":
	defb 08ch,020h,00eh,054h,006h,03ah	;86a9   RESTORE 1620:
	defb 047h,0efh,041h,044h,0f1h,012h,03ah	;86af   G=AD+1:
	defb 041h,024h,0efh,0deh,047h,024h,028h,047h,029h	;86b6   A$=FNG$(G)
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;86c0   360
	defb 089h,00eh,0eeh,002h	;86c4   GOTO750
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;86c9   370
	defb 08bh,020h,041h,024h,0efh,022h,045h,044h,022h,020h,0dah	;86cd   IF A$="ED" THEN
	defb 020h,045h,024h,0efh,041h,024h,03ah	;86d8    E$=A$:
	defb 041h,044h,0efh,041h,044h,0f1h,012h,03ah	;86df   AD=AD+1:
	defb 08ch,020h,00eh,036h,006h,03ah	;86e7   RESTORE 1590:
	defb 047h,0efh,041h,044h,03ah	;86ed   G=AD:
	defb 041h,024h,0efh,0deh,047h,024h,028h,047h,029h,03ah	;86f2   A$=FNG$(G):
	defb 089h,00eh,0eeh,002h	;86fc   GOTO750
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;8701   380
	defb 08bh,020h,041h,024h,0efh,022h,043h,042h,022h,020h,0dah	;8705   IF A$="CB" THEN
	defb 020h,045h,024h,0efh,022h,043h,042h,022h,03ah	;8710    E$="CB":
	defb 041h,044h,0efh,041h,044h,0f1h,012h,03ah	;8719   AD=AD+1:
	defb 047h,0efh,041h,044h,03ah	;8721   G=AD:
	defb 041h,024h,0efh,0deh,047h,024h,028h,047h,029h	;8726   A$=FNG$(G)
	defb 03ah,0a1h,00eh,030h,002h	;872f   ELSE560
	defb 000h
l380_fin:

; Busca el renglon de la tabla de los CB
l390:	defw l390_fin,390		;8735   390
	defb 095h,020h,0ffh,085h,028h,028h,0ffh,097h,028h,041h,044h,029h,0f1h,00fh,010h,029h,0f4h,00fh,010h,029h,089h,020h,00eh,090h	;8739   ON INT((PEEK(AD)+16)/16)GOTO 400,410,420,430,440,450,460,470,480,490,500,510,520,530,540,550
	defb 001h,02ch,00eh,09ah,001h,02ch,00eh,0a4h,001h,02ch,00eh,0aeh,001h,02ch,00eh,0b8h,001h,02ch,00eh,0c2h,001h,02ch,00eh,0cch	;8751
	defb 001h,02ch,00eh,0d6h,001h,02ch,00eh,0e0h,001h,02ch,00eh,0eah,001h,02ch,00eh,0f4h,001h,02ch,00eh,0feh,001h,02ch,00eh,008h	;8769
	defb 002h,02ch,00eh,012h,002h,02ch,00eh,01ch,002h,02ch,00eh,026h,002h	;8781
	defb 000h
l390_fin:
l400:	defw l400_fin,400		;878f   400
	defb 08ch,00eh,078h,005h,03ah	;8793   RESTORE1400:
	defb 089h,00eh,002h,003h	;8798   GOTO770
	defb 000h
l400_fin:
l410:	defw l410_fin,410		;879d   410
	defb 08ch,00eh,082h,005h,03ah	;87a1   RESTORE1410:
	defb 089h,00eh,002h,003h	;87a6   GOTO770
	defb 000h
l410_fin:
l420:	defw l420_fin,420		;87ab   420
	defb 08ch,00eh,08ch,005h,03ah	;87af   RESTORE1420:
	defb 089h,00eh,002h,003h	;87b4   GOTO770
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;87b9   430
	defb 08ch,00eh,096h,005h,03ah	;87bd   RESTORE1430:
	defb 089h,00eh,002h,003h	;87c2   GOTO770
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;87c7   440
	defb 08ch,00eh,0a0h,005h,03ah	;87cb   RESTORE1440:
	defb 089h,00eh,002h,003h	;87d0   GOTO770
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;87d5   450
	defb 08ch,00eh,0aah,005h,03ah	;87d9   RESTORE1450:
	defb 089h,00eh,002h,003h	;87de   GOTO770
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;87e3   460
	defb 08ch,00eh,0b4h,005h,03ah	;87e7   RESTORE1460:
	defb 089h,00eh,002h,003h	;87ec   GOTO770
	defb 000h
l460_fin:
l470:	defw l470_fin,470		;87f1   470
	defb 08ch,00eh,0beh,005h,03ah	;87f5   RESTORE1470:
	defb 089h,00eh,002h,003h	;87fa   GOTO770
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;87ff   480
	defb 08ch,00eh,0c8h,005h,03ah	;8803   RESTORE1480:
	defb 089h,00eh,002h,003h	;8808   GOTO770
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;880d   490
	defb 08ch,00eh,0d2h,005h,03ah	;8811   RESTORE1490:
	defb 089h,00eh,002h,003h	;8816   GOTO770
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;881b   500
	defb 08ch,00eh,0dch,005h,03ah	;881f   RESTORE1500:
	defb 089h,00eh,002h,003h	;8824   GOTO770
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;8829   510
	defb 08ch,00eh,0e6h,005h,03ah	;882d   RESTORE1510:
	defb 089h,00eh,002h,003h	;8832   GOTO770
	defb 000h
l510_fin:
l520:	defw l520_fin,520		;8837   520
	defb 08ch,00eh,0f0h,005h,03ah	;883b   RESTORE1520:
	defb 089h,00eh,002h,003h	;8840   GOTO770
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;8845   530
	defb 08ch,00eh,0fah,005h,03ah	;8849   RESTORE1530:
	defb 089h,00eh,002h,003h	;884e   GOTO770
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;8853   540
	defb 08ch,00eh,004h,006h,03ah	;8857   RESTORE1540:
	defb 089h,00eh,002h,003h	;885c   GOTO770
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;8861   550
	defb 08ch,00eh,00eh,006h,03ah	;8865   RESTORE1550:
	defb 089h,00eh,002h,003h	;886a   GOTO770
	defb 000h
l550_fin:

; Busca el renglon de la tabla de las instrucciones normales
l560:	defw l560_fin,560		;886f   560
	defb 095h,020h,0ffh,085h,028h,028h,0ffh,097h,028h,041h,044h,029h,0f1h,00fh,010h,029h,0f4h,00fh,010h,029h,089h,020h,00eh,03ah	;8873   ON INT((PEEK(AD)+16)/16)GOTO 570,580,590,600,610,620,630,640,650,660,670,680,690,700,710,720
	defb 002h,02ch,00eh,044h,002h,02ch,00eh,04eh,002h,02ch,00eh,058h,002h,02ch,00eh,062h,002h,02ch,00eh,06ch,002h,02ch,00eh,076h	;888b
	defb 002h,02ch,00eh,080h,002h,02ch,00eh,08ah,002h,02ch,00eh,094h,002h,02ch,00eh,09eh,002h,02ch,00eh,0a8h,002h,02ch,00eh,0b2h	;88a3
	defb 002h,02ch,00eh,0bch,002h,02ch,00eh,0c6h,002h,02ch,00eh,0d0h,002h	;88bb
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;88c9   570
	defb 08ch,00eh,0d8h,004h,03ah	;88cd   RESTORE1240:
	defb 089h,00eh,002h,003h	;88d2   GOTO770
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;88d7   580
	defb 08ch,00eh,0e2h,004h,03ah	;88db   RESTORE1250:
	defb 089h,00eh,002h,003h	;88e0   GOTO770
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;88e5   590
	defb 08ch,00eh,0ech,004h,03ah	;88e9   RESTORE1260:
	defb 089h,00eh,002h,003h	;88ee   GOTO770
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;88f3   600
	defb 08ch,00eh,0f6h,004h,03ah	;88f7   RESTORE1270:
	defb 089h,00eh,002h,003h	;88fc   GOTO770
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;8901   610
	defb 08ch,00eh,000h,005h,03ah	;8905   RESTORE1280:
	defb 089h,00eh,002h,003h	;890a   GOTO770
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;890f   620
	defb 08ch,00eh,00ah,005h,03ah	;8913   RESTORE1290:
	defb 089h,00eh,002h,003h	;8918   GOTO770
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;891d   630
	defb 08ch,00eh,014h,005h,03ah	;8921   RESTORE1300:
	defb 089h,00eh,002h,003h	;8926   GOTO770
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;892b   640
	defb 08ch,00eh,01eh,005h,03ah	;892f   RESTORE1310:
	defb 089h,00eh,002h,003h	;8934   GOTO770
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;8939   650
	defb 08ch,00eh,028h,005h,03ah	;893d   RESTORE1320:
	defb 089h,00eh,002h,003h	;8942   GOTO770
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;8947   660
	defb 08ch,00eh,032h,005h,03ah	;894b   RESTORE1330:
	defb 089h,00eh,002h,003h	;8950   GOTO770
	defb 000h
l660_fin:
l670:	defw l670_fin,670		;8955   670
	defb 08ch,00eh,03ch,005h,03ah	;8959   RESTORE1340:
	defb 089h,00eh,002h,003h	;895e   GOTO770
	defb 000h
l670_fin:
l680:	defw l680_fin,680		;8963   680
	defb 08ch,00eh,046h,005h,03ah	;8967   RESTORE1350:
	defb 089h,00eh,002h,003h	;896c   GOTO770
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;8971   690
	defb 08ch,00eh,050h,005h,03ah	;8975   RESTORE1360:
	defb 089h,00eh,002h,003h	;897a   GOTO770
	defb 000h
l690_fin:
l700:	defw l700_fin,700		;897f   700
	defb 08ch,00eh,05ah,005h,03ah	;8983   RESTORE1370:
	defb 089h,00eh,002h,003h	;8988   GOTO770
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;898d   710
	defb 08ch,00eh,064h,005h,03ah	;8991   RESTORE1380:
	defb 089h,00eh,002h,003h	;8996   GOTO770
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;899b   720
	defb 08ch,00eh,06eh,005h,03ah	;899f   RESTORE1390:
	defb 089h,00eh,002h,003h	;89a4   GOTO770
	defb 000h
l720_fin:

; Lee la instruccion de la tabla
l730:	defw l730_fin,730		;89a9   730   (no se llega nunca)
	defb 03ah,08fh,0e6h	;89ad   '
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;89b1   740   (no se llega nunca)
	defb 03ah,08fh,0e6h,02ah,02ah,020h,0c3h,0deh,0b0h,0c0h,0a5h,0d8h,0b0h,0c4h,0deh,031h	;89b5   '** テ゛ータ・リート゛1
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;89c6   750
	defb 087h,020h,042h,024h,02ch,043h,024h,03ah	;89ca   READ B$,C$:
	defb 08bh,020h,042h,024h,0efh,022h,022h,020h,0dah	;89d2   IF B$="" THEN
	defb 020h,00eh,020h,003h,020h	;89db    800 
	defb 03ah,0a1h,020h,08bh,020h,041h,024h,0efh,042h,024h,020h,0dah	;89e0   ELSE IF A$=B$ THEN
	defb 020h,00eh,02ah,003h,020h	;89ec    810 
	defb 03ah,0a1h,020h,00eh,0eeh,002h	;89f1   ELSE 750
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;89f8   760   (no se llega nunca)
	defb 03ah,08fh,0e6h,02ah,02ah,020h,0c3h,0deh,0b0h,0c0h,0a5h,0d8h,0b0h,0c4h,0deh,032h	;89fc   '** テ゛ータ・リート゛2
	defb 000h
l760_fin:
l770:	defw l770_fin,770		;8a0d   770
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,082h,028h,041h,024h,02ch,012h,029h,029h,03ah	;8a11   A=VAL("&H"+RIGHT$(A$,1)):
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,041h,03ah	;8a25   FOR I=0 TO A:
	defb 087h,020h,043h,024h,03ah	;8a2f   READ C$:
	defb 083h	;8a34   NEXT
	defb 000h
l770_fin:

; Monta el texto: la cifra del principio es la palabra (LD, SET, RES, BIT, ADD, INC, ADC, DEC, SBC o CALL)
l780:	defw l780_fin,780		;8a36   780
	defb 03ah,08fh,0e6h	;8a3a   '
	defb 000h
l780_fin:
l790:	defw l790_fin,790		;8a3e   790
	defb 03ah,08fh,0e6h,02ah,02ah,020h,0c3h,0deh,0b0h,0c0h,0a5h,0bch,0aeh,0d8h	;8a42   '** テ゛ータ・ショリ
	defb 000h
l790_fin:
l800:	defw l800_fin,800		;8a51   800
	defb 08bh,020h,043h,024h,0efh,022h,022h,020h,0dah	;8a55   IF C$="" THEN
	defb 020h,043h,024h,0efh,022h,03fh,022h,03ah	;8a5e    C$="?":
	defb 04bh,0efh,012h,03ah	;8a66   K=1:
	defb 08bh,020h,045h,024h,0efh,022h,022h,020h,0dah	;8a6a   IF E$="" THEN
	defb 020h,00eh,0a2h,003h,020h	;8a73    930 
	defb 03ah,0a1h,020h,045h,024h,0efh,022h,022h,03ah	;8a78   ELSE E$="":
	defb 08bh,020h,046h,024h,0efh,022h,022h,020h,0dah	;8a81   IF F$="" THEN
	defb 020h,041h,044h,0efh,041h,044h,0f2h,012h,03ah	;8a8a    AD=AD-1:
	defb 089h,00eh,0a2h,003h,020h	;8a93   GOTO930 
	defb 03ah,0a1h,020h,046h,024h,0efh,022h,022h,03ah	;8a98   ELSE F$="":
	defb 041h,044h,0efh,041h,044h,0f2h,013h,03ah	;8aa1   AD=AD-2:
	defb 089h,00eh,0a2h,003h	;8aa9   GOTO930
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;8aae   810
	defb 043h,0efh,0ffh,095h,028h,0ffh,081h,028h,043h,024h,02ch,012h,029h,029h,03ah	;8ab2   C=ASC(LEFT$(C$,1)):
	defb 08bh,020h,043h,0f0h,00ch,03ah,000h,020h,0f6h,020h,043h,0eeh,00ch,02fh,000h,020h,0dah	;8ac1   IF C<&H3A AND C>&H2F THEN
	defb 020h,08ch,00eh,068h,006h,03ah	;8ad2    RESTORE1640:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,0ffh,094h,028h,0ffh,081h,028h,043h,024h,02ch,012h,029h,029h,03ah	;8ad8   FOR I=0 TO VAL(LEFT$(C$,1)):
	defb 087h,020h,041h,024h,03ah	;8aed   READ A$:
	defb 083h,03ah	;8af2   NEXT:
	defb 043h,024h,0efh,041h,024h,0f1h,0ffh,082h,028h,043h,024h,02ch,0ffh,092h,028h,043h,024h,029h,0f2h,012h,029h	;8af4   C$=A$+RIGHT$(C$,LEN(C$)-1)
	defb 000h
l810_fin:
l820:	defw l820_fin,820		;8b0a   820
	defb 04bh,0efh,012h,03ah	;8b0e   K=1:
	defb 041h,0efh,0ffh,092h,028h,043h,024h,029h,03ah	;8b12   A=LEN(C$):
	defb 042h,0efh,011h,03ah	;8b1b   B=0:
	defb 042h,0efh,0e5h,028h,042h,0f1h,012h,02ch,043h,024h,02ch,022h,02eh,022h,029h	;8b1f   B=INSTR(B+1,C$,".")
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;8b2f   830
	defb 08bh,020h,042h,0f0h,0eeh,011h,020h,0dah	;8b33   IF B<>0 THEN
	defb 020h,043h,024h,0efh,0ffh,081h,028h,043h,024h,02ch,042h,0f2h,012h,029h,0f1h,022h,02ch,022h,0f1h,0ffh,082h,028h,043h,024h	;8b3b    C$=LEFT$(C$,B-1)+","+RIGHT$(C$,A-B)
	defb 02ch,041h,0f2h,042h,029h	;8b53
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;8b59   840
	defb 041h,0efh,0ffh,092h,028h,043h,024h,029h,03ah	;8b5d   A=LEN(C$):
	defb 042h,0efh,011h,03ah	;8b66   B=0:
	defb 042h,0efh,0e5h,028h,042h,0f1h,012h,02ch,043h,024h,02ch,022h,06ah,022h,029h	;8b6a   B=INSTR(B+1,C$,"j")
	defb 000h
l840_fin:

; Pone en su sitio los numeros: "jk" son dos bytes y "k", uno
l850:	defw l850_fin,850		;8b7a   850
	defb 08bh,020h,042h,0efh,011h,020h,0dah	;8b7e   IF B=0 THEN
	defb 020h,00eh,066h,003h,020h	;8b85    870 
	defb 03ah,0a1h,020h,047h,0efh,041h,044h,0f1h,013h,03ah	;8b8a   ELSE G=AD+2:
	defb 055h,024h,0efh,0deh,047h,024h,028h,047h,029h,03ah	;8b94   U$=FNG$(G):
	defb 055h,0efh,0ffh,095h,028h,0ffh,081h,028h,055h,024h,02ch,012h,029h,029h,03ah	;8b9e   U=ASC(LEFT$(U$,1)):
	defb 08bh,020h,055h,0eeh,00ch,040h,000h,020h,0f6h,020h,055h,0f0h,00ch,047h,000h,020h,0dah	;8bad   IF U>&H40 AND U<&H47 THEN
	defb 020h,055h,024h,0efh,022h,030h,022h,0f1h,055h,024h	;8bbe    U$="0"+U$
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;8bc9   860
	defb 043h,024h,0efh,0ffh,081h,028h,043h,024h,02ch,042h,0f2h,012h,029h,0f1h,055h,024h,0f1h,0ffh,082h,028h,043h,024h,02ch,041h	;8bcd   C$=LEFT$(C$,B-1)+U$+RIGHT$(C$,A-B):
	defb 0f2h,042h,029h,03ah	;8be5
	defb 04bh,0efh,04bh,0f1h,012h	;8be9   K=K+1
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;8bef   870
	defb 041h,0efh,0ffh,092h,028h,043h,024h,029h,03ah	;8bf3   A=LEN(C$):
	defb 042h,0efh,011h,03ah	;8bfc   B=0:
	defb 042h,0efh,0e5h,028h,042h,0f1h,012h,02ch,043h,024h,02ch,022h,06bh,022h,029h	;8c00   B=INSTR(B+1,C$,"k")
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;8c10   880
	defb 08bh,020h,042h,0f0h,0eeh,011h,020h,0dah	;8c14   IF B<>0 THEN
	defb 020h,047h,0efh,041h,044h,0f1h,012h,03ah	;8c1c    G=AD+1:
	defb 043h,024h,0efh,0ffh,081h,028h,043h,024h,02ch,042h,0f2h,012h,029h,0f1h,0deh,047h,024h,028h,047h,029h,0f1h,022h,048h,022h	;8c24   C$=LEFT$(C$,B-1)+FNG$(G)+"H"+RIGHT$(C$,A-B):
	defb 0f1h,0ffh,082h,028h,043h,024h,02ch,041h,0f2h,042h,029h,03ah	;8c3c
	defb 04bh,0efh,04bh,0f1h,012h	;8c48   K=K+1
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;8c4e   890
	defb 08bh,020h,042h,0f0h,0eeh,011h,020h,0f6h,020h,046h,024h,0efh,022h,043h,042h,022h,020h,0dah	;8c52   IF B<>0 AND F$="CB" THEN
	defb 020h,047h,0efh,041h,044h,03ah	;8c64    G=AD:
	defb 043h,024h,0efh,0ffh,081h,028h,043h,024h,02ch,042h,0f2h,012h,029h,0f1h,0deh,047h,024h,028h,047h,029h,0f1h,022h,048h,022h	;8c6a   C$=LEFT$(C$,B-1)+FNG$(G)+"H"+RIGHT$(C$,A-B)
	defb 0f1h,0ffh,082h,028h,043h,024h,02ch,041h,0f2h,042h,029h	;8c82
	defb 000h
l890_fin:

; Los saltos cortos, con la direccion a la que van
l900:	defw l900_fin,900		;8c8e   900
	defb 041h,0efh,0ffh,097h,028h,041h,044h,029h,03ah	;8c92   A=PEEK(AD):
	defb 08bh,020h,045h,024h,0efh,022h,022h,020h,0f6h,020h,041h,0f0h,00fh,039h,020h,0f6h,020h,041h,0eeh,00fh,00fh,020h,0f6h,020h	;8c9b   IF E$="" AND A<57 AND A>15 AND A/8-INT(A/8)=0 THEN
	defb 041h,0f4h,019h,0f2h,0ffh,085h,028h,041h,0f4h,019h,029h,0efh,011h,020h,0dah	;8cb3
	defb 020h,041h,0efh,0ffh,097h,028h,041h,044h,0f1h,012h,029h,03ah	;8cc2    A=PEEK(AD+1):
	defb 043h,024h,0efh,043h,024h,0f1h,022h,020h,03bh,022h,0f1h,0ffh,082h,028h,022h,030h,030h,030h,022h,0f1h,0ffh,09bh,028h,042h	;8cce   C$=C$+" ;"+RIGHT$("000"+HEX$(BD+OF+2+(A+(A>127)*256)),4)+"H"
	defb 044h,0f1h,04fh,046h,0f1h,013h,0f1h,028h,041h,0f1h,028h,041h,0eeh,00fh,07fh,029h,0f3h,01ch,000h,001h,029h,029h,02ch,015h	;8ce6
	defb 029h,0f1h,022h,048h,022h	;8cfe
	defb 000h
l900_fin:

; Con FD, donde pone X va Y
l910:	defw l910_fin,910		;8d04   910
	defb 08bh,020h,045h,024h,0f0h,0eeh,022h,046h,044h,022h,020h,0dah	;8d08   IF E$<>"FD" THEN
	defb 020h,00eh,0a2h,003h,020h	;8d14    930 
	defb 03ah,0a1h,020h,041h,0efh,0ffh,092h,028h,043h,024h,029h,03ah	;8d19   ELSE A=LEN(C$):
	defb 042h,0efh,011h,03ah	;8d25   B=0:
	defb 042h,0efh,0e5h,028h,042h,0f1h,012h,02ch,043h,024h,02ch,022h,058h,022h,029h	;8d29   B=INSTR(B+1,C$,"X")
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;8d39   920
	defb 08bh,020h,042h,0f0h,0eeh,011h,020h,0dah	;8d3d   IF B<>0 THEN
	defb 020h,043h,024h,0efh,0ffh,081h,028h,043h,024h,02ch,042h,0f2h,012h,029h,0f1h,022h,059h,022h,0f1h,0ffh,082h,028h,043h,024h	;8d45    C$=LEFT$(C$,B-1)+"Y"+RIGHT$(C$,A-B):
	defb 02ch,041h,0f2h,042h,029h,03ah	;8d5d
	defb 089h,020h,00eh,08eh,003h	;8d63   GOTO 910
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;8d69   930
	defb 08bh,020h,045h,024h,0f0h,0eeh,022h,022h,020h,0dah	;8d6d   IF E$<>"" THEN
	defb 05ah,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,045h,024h,029h,03ah	;8d77   Z=VAL("&H"+E$):
	defb 08dh,00eh,0f2h,003h,03ah	;8d85   GOSUB1010:
	defb 08bh,020h,046h,024h,0f0h,0eeh,022h,022h,020h,0dah	;8d8a   IF F$<>"" THEN
	defb 05ah,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,046h,024h,029h,03ah	;8d94   Z=VAL("&H"+F$):
	defb 08dh,00eh,0f2h,003h	;8da2   GOSUB1010
	defb 000h
l930_fin:

; Escribe el renglon, en la impresora tambien si se pidio, y pasa al siguiente
l940:	defw l940_fin,940		;8da7   940
	defb 03ah,08fh,0e6h	;8dab   '
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;8daf   950
	defb 03ah,08fh,0e6h,02ah,02ah,020h,0cch,0dfh,0d8h,0ddh,0c4h,020h,0b1h,0b3h,0c4h	;8db3   '** フ゜リント アウト
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;8dc3   960
	defb 091h,045h,024h,0f1h,046h,024h,03bh,03ah	;8dc7   PRINTE$+F$;:
	defb 04fh,04ah,024h,0efh,045h,024h,0f1h,046h,024h,03ah	;8dcf   OJ$=E$+F$:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04bh,0f2h,012h,03ah	;8dd9   FOR I=0 TO K-1:
	defb 047h,0efh,041h,044h,0f1h,049h,03ah	;8de5   G=AD+I:
	defb 041h,024h,0efh,0deh,047h,024h,028h,047h,029h,03ah	;8dec   A$=FNG$(G):
	defb 05ah,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,03ah	;8df6   Z=VAL("&H"+A$):
	defb 08dh,00eh,0f2h,003h,03ah	;8e04   GOSUB1010:
	defb 04fh,04ah,024h,0efh,04fh,04ah,024h,0f1h,041h,024h,03ah	;8e09   OJ$=OJ$+A$:
	defb 091h,020h,041h,024h,03bh,03ah	;8e14   PRINT A$;:
	defb 083h,03ah	;8e1a   NEXT:
	defb 091h,020h,0dbh,00fh,00fh,029h,03bh,043h,024h,03bh,0dbh,00fh,022h,029h,03bh,043h,048h,024h	;8e1c   PRINT TAB(15);C$;TAB(34);CH$
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;8e2f   970
	defb 08bh,020h,050h,0efh,012h,020h,0dah	;8e33   IF P=1 THEN
	defb 020h,09dh,045h,024h,0f1h,046h,024h,03bh,03ah	;8e3a    LPRINTE$+F$;:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04bh,0f2h,012h,03ah	;8e43   FOR I=0 TO K-1:
	defb 047h,0efh,041h,044h,0f1h,049h,03ah	;8e4f   G=AD+I:
	defb 09dh,020h,0deh,047h,024h,028h,047h,029h,03bh,03ah	;8e56   LPRINT FNG$(G);:
	defb 083h,03ah	;8e60   NEXT:
	defb 09dh,020h,0dbh,00fh,011h,029h,03bh,043h,024h,03bh,0dbh,00fh,028h,029h,03bh,043h,048h,024h	;8e62   LPRINT TAB(17);C$;TAB(40);CH$
	defb 000h
l970_fin:
l980:	defw l980_fin,980		;8e75   980
	defb 08bh,020h,043h,053h,0efh,012h,020h,0dah	;8e79   IF CS=1 THEN
	defb 020h,08dh,020h,00eh,01ah,004h	;8e81    GOSUB 1050
	defb 000h
l980_fin:
l990:	defw l990_fin,990		;8e88   990
	defb 041h,044h,0efh,041h,044h,0f1h,04bh,03ah	;8e8c   AD=AD+K:
	defb 042h,044h,0efh,042h,044h,0f1h,028h,041h,044h,0f2h,028h,056h,0f2h,00ch,00fh,000h,029h,029h,03ah	;8e94   BD=BD+(AD-(V-&HF)):
	defb 089h,020h,00eh,018h,001h	;8ea7   GOTO 280
	defb 000h
l990_fin:

; STOP: calla el teclado y acaba
l1000:	defw l1000_fin,1000		;8ead   1000
	defb 097h,0ddh,0efh,00ch,03eh,000h,03ah	;8eb1   DEFUSR=&H3E:
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;8eb8   A=USR(0):
	defb 0cch,020h,095h,03ah	;8ebf   KEY ON:
	defb 081h	;8ec3   END
	defb 000h
l1000_fin:

; Los bytes como letras
l1010:	defw l1010_fin,1010		;8ec5   1010
	defb 08bh,020h,05ah,0efh,0eeh,011h,020h,0f6h,020h,05ah,0f0h,00ch,020h,000h,020h,0f7h,020h,05ah,0efh,00ch,07fh,000h,020h,0f7h	;8ec9   IF Z=>0 AND Z<&H20 OR Z=&H7F OR Z=&HFF THEN
	defb 020h,05ah,0efh,00ch,0ffh,000h,020h,0dah	;8ee1
	defb 020h,05ah,024h,0efh,022h,0a5h,022h,020h	;8ee9    Z$="・" 
	defb 03ah,0a1h,020h,05ah,024h,0efh,0ffh,096h,028h,05ah,029h	;8ef1   ELSE Z$=CHR$(Z)
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;8efd   1020
	defb 043h,048h,024h,0efh,043h,048h,024h,0f1h,05ah,024h,03ah	;8f01   CH$=CH$+Z$:
	defb 08eh	;8f0c   RETURN
	defb 000h
l1020_fin:

; A la cinta, como lineas de BASIC
l1030:	defw l1030_fin,1030		;8f0e   1030   (no se llega nunca)
	defb 03ah,08fh,0e6h	;8f12   '
	defb 000h
l1030_fin:
l1040:	defw l1040_fin,1040		;8f16   1040   (no se llega nunca)
	defb 03ah,08fh,0e6h,02ah,02ah,020h,0b6h,0beh,0afh,0c4h,020h,0beh,0b0h,0cch,0deh	;8f1a   '** カセット セーフ゛
	defb 000h
l1040_fin:
l1050:	defw l1050_fin,1050		;8f2a   1050
	defb 041h,0efh,00fh,010h,0f2h,0ffh,092h,028h,043h,024h,029h,03ah	;8f2e   A=16-LEN(C$):
	defb 08bh,020h,041h,0f0h,011h,020h,0dah	;8f3a   IF A<0 THEN
	defb 020h,041h,0efh,011h	;8f41    A=0
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;8f46   1060
	defb 047h,059h,024h,0efh,0ffh,093h,028h,047h,059h,029h,0f1h,022h,020h,027h,020h,022h,03ah	;8f4a   GY$=STR$(GY)+" ' ":
	defb 047h,059h,0efh,047h,059h,0f1h,00fh,00ah,03ah	;8f5b   GY=GY+10:
	defb 091h,023h,012h,02ch,047h,059h,024h,0f1h,043h,024h,03bh,0dfh,041h,029h,03bh,022h,03bh,022h,0f1h,0ffh,09bh,028h,042h,044h	;8f64   PRINT#1,GY$+C$;SPC(A);";"+HEX$(BD);
	defb 029h,03bh	;8f7c
	defb 000h
l1060_fin:
l1070:	defw l1070_fin,1070		;8f7f   1070
	defb 08bh,020h,051h,0efh,012h,020h,0dah	;8f83   IF Q=1 THEN
	defb 020h,091h,023h,012h,02ch,022h,020h,022h,0f1h,04fh,04ah,024h,03ah	;8f8a    PRINT#1," "+OJ$:
	defb 08eh,020h	;8f97   RETURN 
	defb 03ah,0a1h,020h,091h,023h,012h,02ch,022h,022h,03ah	;8f99   ELSE PRINT#1,"":
	defb 08eh	;8fa3   RETURN
	defb 000h
l1070_fin:

; Cambiar la memoria, medio byte cada vez
l1080:	defw l1080_fin,1080		;8fa5   1080   (no se llega nunca)
	defb 03ah,08fh,0e6h	;8fa9   '
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;8fad   1090   (no se llega nunca)
	defb 03ah,08fh,0e6h,02ah,02ah,020h,0d2h,0d3h,0d8h,0a5h,0b6h,0b7h,0b6h,0b4h	;8fb1   '** メモリ・カキカエ
	defb 000h
l1090_fin:
l1100:	defw l1100_fin,1100		;8fc0   1100
	defb 0cch,015h,02ch,022h,0d3h,0c6h,0c0h,022h,0f1h,0ffh,096h,028h,00fh,015h,029h,03ah	;8fc4   KEY4,"モニタ"+CHR$(21):
	defb 0cch,016h,02ch,022h,04fh,04eh,022h,0f1h,0ffh,096h,028h,00fh,015h,029h,03ah	;8fd4   KEY5,"ON"+CHR$(21):
	defb 0cch,014h,02ch,022h,022h,03ah	;8fe3   KEY3,"":
	defb 0cch,013h,02ch,022h,022h,03ah	;8fe9   KEY2,"":
	defb 0cch,017h,02ch,022h,022h,03ah	;8fef   KEY6,"":
	defb 0cch,018h,02ch,022h,022h,03ah	;8ff5   KEY7,"":
	defb 0cch,019h,02ch,022h,022h,03ah	;8ffb   KEY8,"":
	defb 0cch,01ah,02ch,022h,022h,03ah	;9001   KEY9,"":
	defb 0cch,00fh,00ah,02ch,022h,022h	;9007   KEY10,""
	defb 000h
l1100_fin:
;     Monitor
l1110:	defw l1110_fin,1110		;900e   1110
	defb 0d8h,011h,02ch,0e8h,0f2h,013h,03ah	;9012   LOCATE0,CSRLIN-2:
	defb 091h,03ah	;9019   PRINT:
	defb 08dh,00eh,026h,007h	;901b   GOSUB1830
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;9020   1120
	defb 042h,044h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,081h,028h,041h,024h,02ch,015h,029h,029h,03ah	;9024   BD=VAL("&H"+LEFT$(A$,4)):
	defb 091h	;9039   PRINT
	defb 000h
l1120_fin:
l1130:	defw l1130_fin,1130		;903b   1130
	defb 042h,044h,024h,0efh,0ffh,082h,028h,022h,030h,030h,030h,022h,0f1h,0ffh,09bh,028h,042h,044h,029h,02ch,015h,029h,03ah	;903f   BD$=RIGHT$("000"+HEX$(BD),4):
	defb 047h,0efh,056h,0f2h,00ch,00fh,000h,03ah	;9056   G=V-&HF:
	defb 053h,038h,0efh,012h,03ah	;905e   S8=1:
	defb 053h,039h,0efh,011h,03ah	;9063   S9=0:
	defb 053h,032h,0efh,053h,04ch,03ah	;9068   S2=SL:
	defb 053h,033h,0efh,04dh,053h,03ah	;906e   S3=MS:
	defb 053h,034h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,082h,028h,042h,044h,024h,02ch,013h,029h,029h,03ah	;9074   S4=VAL("&H"+RIGHT$(BD$,2)):
	defb 053h,035h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,081h,028h,042h,044h,024h,02ch,013h,029h,029h,03ah	;908a   S5=VAL("&H"+LEFT$(BD$,2)):
	defb 053h,036h,0efh,056h,031h,03ah	;90a0   S6=V1:
	defb 053h,037h,0efh,056h,032h,03ah	;90a6   S7=V2:
	defb 08dh,00eh,0b8h,006h,03ah	;90ac   GOSUB1720:
	defb 091h,020h,0ffh,082h,028h,022h,030h,030h,030h,022h,0f1h,0ffh,09bh,028h,042h,044h,029h,02ch,015h,029h,0f1h,022h,020h,020h	;90b1   PRINT RIGHT$("000"+HEX$(BD),4)+"   "+FNG$(G)
	defb 020h,022h,0f1h,0deh,047h,024h,028h,047h,029h	;90c9
	defb 000h
l1130_fin:
l1140:	defw l1140_fin,1140		;90d3   1140
	defb 0d8h,018h,02ch,0e8h,0f2h,012h,03ah	;90d7   LOCATE7,CSRLIN-1:
	defb 042h,024h,0efh,085h,024h,028h,012h,029h	;90de   B$=INPUT$(1)
	defb 000h
l1140_fin:
l1150:	defw l1150_fin,1150		;90e7   1150
	defb 08bh,020h,042h,024h,0efh,0ffh,096h,028h,01ah,029h,020h,0dah	;90eb   IF B$=CHR$(9) THEN
	defb 020h,091h,03ah	;90f7    PRINT:
	defb 091h,03ah	;90fa   PRINT:
	defb 091h,03ah	;90fc   PRINT:
	defb 089h,00eh,056h,004h,020h	;90fe   GOTO1110 
	defb 03ah,0a1h,020h,08bh,020h,042h,024h,0efh,0ffh,096h,028h,00fh,01bh,029h,020h,0dah	;9103   ELSE IF B$=CHR$(27) THEN
	defb 020h,091h,03ah	;9113    PRINT:
	defb 091h,03ah	;9116   PRINT:
	defb 091h,03ah	;9118   PRINT:
	defb 089h,020h,00eh,096h,000h	;911a   GOTO 150
	defb 000h
l1150_fin:
l1160:	defw l1160_fin,1160		;9120   1160
	defb 08bh,020h,042h,024h,0efh,022h,020h,022h,020h,0f7h,020h,042h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,042h	;9124   IF B$=" " OR B$=CHR$(13) OR B$=CHR$(31) THEN
	defb 024h,0efh,0ffh,096h,028h,00fh,01fh,029h,020h,0dah	;913c
	defb 020h,091h,03ah	;9146    PRINT:
	defb 089h,00eh,0c4h,004h	;9149   GOTO1220
	defb 000h
l1160_fin:
l1170:	defw l1170_fin,1170		;914e   1170
	defb 08bh,020h,042h,024h,0efh,0ffh,096h,028h,00fh,01eh,029h,020h,0dah	;9152   IF B$=CHR$(30) THEN
	defb 020h,042h,044h,0efh,042h,044h,0f2h,013h,03ah	;915f    BD=BD-2:
	defb 091h,03ah	;9168   PRINT:
	defb 089h,00eh,0c4h,004h	;916a   GOTO1220
	defb 000h
l1170_fin:
l1180:	defw l1180_fin,1180		;916f   1180
	defb 042h,024h,0efh,0ffh,09bh,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,042h,024h,029h,029h,03ah	;9173   B$=HEX$(VAL("&H"+B$)):
	defb 0d8h,018h,02ch,0e8h,03ah	;9186   LOCATE7,CSRLIN:
	defb 091h,042h,024h	;918b   PRINTB$
	defb 000h
l1180_fin:
l1190:	defw l1190_fin,1190		;918f   1190
	defb 0d8h,019h,02ch,0e8h,0f2h,012h,03ah	;9193   LOCATE8,CSRLIN-1:
	defb 043h,024h,0efh,085h,024h,028h,012h,029h	;919a   C$=INPUT$(1)
	defb 000h
l1190_fin:
l1200:	defw l1200_fin,1200		;91a3   1200
	defb 043h,024h,0efh,0ffh,09bh,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,043h,024h,029h,029h,03ah	;91a7   C$=HEX$(VAL("&H"+C$)):
	defb 0d8h,019h,02ch,0e8h,03ah	;91ba   LOCATE8,CSRLIN:
	defb 091h,043h,024h	;91bf   PRINTC$
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;91c3   1210
	defb 098h,056h,0f2h,00ch,00fh,000h,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,042h,024h,0f1h,043h,024h,029h,03ah	;91c7   POKEV-&HF,VAL("&H"+B$+C$):
	defb 053h,038h,0efh,012h,03ah	;91dd   S8=1:
	defb 053h,039h,0efh,011h,03ah	;91e2   S9=0:
	defb 053h,032h,0efh,04dh,053h,03ah	;91e7   S2=MS:
	defb 053h,033h,0efh,053h,04ch,03ah	;91ed   S3=SL:
	defb 053h,034h,0efh,056h,031h,03ah	;91f3   S4=V1:
	defb 053h,035h,0efh,056h,032h,03ah	;91f9   S5=V2:
	defb 053h,036h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,082h,028h,042h,044h,024h,02ch,013h,029h,029h,03ah	;91ff   S6=VAL("&H"+RIGHT$(BD$,2)):
	defb 053h,037h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,081h,028h,042h,044h,024h,02ch,013h,029h,029h,03ah	;9215   S7=VAL("&H"+LEFT$(BD$,2)):
	defb 08dh,00eh,0b8h,006h	;922b   GOSUB1720
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;9230   1220
	defb 042h,044h,0efh,042h,044h,0f1h,012h,03ah	;9234   BD=BD+1:
	defb 089h,00eh,06ah,004h	;923c   GOTO1130
	defb 000h
l1220_fin:

; Las 256 instrucciones normales, de 16 en 16
l1230:	defw l1230_fin,1230		;9241   1230   (no se llega nunca)
	defb 03ah,08fh,0e6h	;9245   '
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;9249   1240
	defb 084h,04eh,04fh,050h,02ch,030h,042h,043h,02eh,06ah,06bh,02ch,030h,028h,042h,043h,029h,02eh,041h,02ch,035h,042h,043h,02ch	;924d   DATANOP,0BC.jk,0(BC).A,5BC,5B,7B,0B.k,RLCA,EX   AF.AF',4HL.BC,0A.(BC),7BC,5C,7C,0C.k,RRCA
	defb 035h,042h,02ch,037h,042h,02ch,030h,042h,02eh,06bh,02ch,052h,04ch,043h,041h,02ch,045h,058h,020h,020h,020h,041h,046h,02eh	;9265
	defb 041h,046h,027h,02ch,034h,048h,04ch,02eh,042h,043h,02ch,030h,041h,02eh,028h,042h,043h,029h,02ch,037h,042h,043h,02ch,035h	;927d
	defb 043h,02ch,037h,043h,02ch,030h,043h,02eh,06bh,02ch,052h,052h,043h,041h	;9295
	defb 000h
l1240_fin:
l1250:	defw l1250_fin,1250		;92a4   1250
	defb 084h,044h,04ah,04eh,05ah,020h,06bh,02ch,030h,044h,045h,02eh,06ah,06bh,02ch,030h,028h,044h,045h,029h,02eh,041h,02ch,035h	;92a8   DATADJNZ k,0DE.jk,0(DE).A,5DE,5D,7D,0D.k,RLA,JR   k,4HL.DE,0A.(DE),7DE,5E,7E,0E.k,RRA
	defb 044h,045h,02ch,035h,044h,02ch,037h,044h,02ch,030h,044h,02eh,06bh,02ch,052h,04ch,041h,02ch,04ah,052h,020h,020h,020h,06bh	;92c0
	defb 02ch,034h,048h,04ch,02eh,044h,045h,02ch,030h,041h,02eh,028h,044h,045h,029h,02ch,037h,044h,045h,02ch,035h,045h,02ch,037h	;92d8
	defb 045h,02ch,030h,045h,02eh,06bh,02ch,052h,052h,041h	;92f0
	defb 000h
l1250_fin:
l1260:	defw l1260_fin,1260		;92fb   1260
	defb 084h,04ah,052h,020h,020h,020h,04eh,05ah,02eh,06bh,02ch,030h,048h,04ch,02eh,06ah,06bh,02ch,030h,028h,06ah,06bh,029h,02eh	;92ff   DATAJR   NZ.k,0HL.jk,0(jk).HL,5HL,5H,7H,0H.k,DAA,JR   Z.k,4HL.HL,0HL.(jk),7HL,5L,7L,0L.k,CPL
	defb 048h,04ch,02ch,035h,048h,04ch,02ch,035h,048h,02ch,037h,048h,02ch,030h,048h,02eh,06bh,02ch,044h,041h,041h,02ch,04ah,052h	;9317
	defb 020h,020h,020h,05ah,02eh,06bh,02ch,034h,048h,04ch,02eh,048h,04ch,02ch,030h,048h,04ch,02eh,028h,06ah,06bh,029h,02ch,037h	;932f
	defb 048h,04ch,02ch,035h,04ch,02ch,037h,04ch,02ch,030h,04ch,02eh,06bh,02ch,043h,050h,04ch	;9347
	defb 000h
l1260_fin:
l1270:	defw l1270_fin,1270		;9359   1270
	defb 084h,04ah,052h,020h,020h,020h,04eh,043h,02eh,06bh,02ch,030h,053h,050h,02eh,06ah,06bh,02ch,030h,028h,06ah,06bh,029h,02eh	;935d   DATAJR   NC.k,0SP.jk,0(jk).A,5SP,5(HL),7(HL),0(HL).k,SCF,JR   C.k,4HL.SP,0A.(jk),7SP,5A,7A,0A.k,CCF
	defb 041h,02ch,035h,053h,050h,02ch,035h,028h,048h,04ch,029h,02ch,037h,028h,048h,04ch,029h,02ch,030h,028h,048h,04ch,029h,02eh	;9375
	defb 06bh,02ch,053h,043h,046h,02ch,04ah,052h,020h,020h,020h,043h,02eh,06bh,02ch,034h,048h,04ch,02eh,053h,050h,02ch,030h,041h	;938d
	defb 02eh,028h,06ah,06bh,029h,02ch,037h,053h,050h,02ch,035h,041h,02ch,037h,041h,02ch,030h,041h,02eh,06bh,02ch,043h,043h,046h	;93a5
	defb 000h
l1270_fin:
l1280:	defw l1280_fin,1280		;93be   1280
	defb 084h,030h,042h,02eh,042h,02ch,030h,042h,02eh,043h,02ch,030h,042h,02eh,044h,02ch,030h,042h,02eh,045h,02ch,030h,042h,02eh	;93c2   DATA0B.B,0B.C,0B.D,0B.E,0B.H,0B.L,0B.(HL),0B.A,0C.B,0C.C,0C.D,0C.E,0C.H,0C.L,0C.(HL),0C.A
	defb 048h,02ch,030h,042h,02eh,04ch,02ch,030h,042h,02eh,028h,048h,04ch,029h,02ch,030h,042h,02eh,041h,02ch,030h,043h,02eh,042h	;93da
	defb 02ch,030h,043h,02eh,043h,02ch,030h,043h,02eh,044h,02ch,030h,043h,02eh,045h,02ch,030h,043h,02eh,048h,02ch,030h,043h,02eh	;93f2
	defb 04ch,02ch,030h,043h,02eh,028h,048h,04ch,029h,02ch,030h,043h,02eh,041h	;940a
	defb 000h
l1280_fin:
l1290:	defw l1290_fin,1290		;9419   1290
	defb 084h,030h,044h,02eh,042h,02ch,030h,044h,02eh,043h,02ch,030h,044h,02eh,044h,02ch,030h,044h,02eh,045h,02ch,030h,044h,02eh	;941d   DATA0D.B,0D.C,0D.D,0D.E,0D.H,0D.L,0D.(HL),0D.A,0E.B,0E.C,0E.D,0E.E,0E.H,0E.L,0E.(HL),0E.A
	defb 048h,02ch,030h,044h,02eh,04ch,02ch,030h,044h,02eh,028h,048h,04ch,029h,02ch,030h,044h,02eh,041h,02ch,030h,045h,02eh,042h	;9435
	defb 02ch,030h,045h,02eh,043h,02ch,030h,045h,02eh,044h,02ch,030h,045h,02eh,045h,02ch,030h,045h,02eh,048h,02ch,030h,045h,02eh	;944d
	defb 04ch,02ch,030h,045h,02eh,028h,048h,04ch,029h,02ch,030h,045h,02eh,041h	;9465
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;9474   1300
	defb 084h,030h,048h,02eh,042h,02ch,030h,048h,02eh,043h,02ch,030h,048h,02eh,044h,02ch,030h,048h,02eh,045h,02ch,030h,048h,02eh	;9478   DATA0H.B,0H.C,0H.D,0H.E,0H.H,0H.L,0H.(HL),0H.A,0L.B,0L.C,0L.D,0L.E,0L.H,0L.L,0L.(HL),0L.A
	defb 048h,02ch,030h,048h,02eh,04ch,02ch,030h,048h,02eh,028h,048h,04ch,029h,02ch,030h,048h,02eh,041h,02ch,030h,04ch,02eh,042h	;9490
	defb 02ch,030h,04ch,02eh,043h,02ch,030h,04ch,02eh,044h,02ch,030h,04ch,02eh,045h,02ch,030h,04ch,02eh,048h,02ch,030h,04ch,02eh	;94a8
	defb 04ch,02ch,030h,04ch,02eh,028h,048h,04ch,029h,02ch,030h,04ch,02eh,041h	;94c0
	defb 000h
l1300_fin:
l1310:	defw l1310_fin,1310		;94cf   1310
	defb 084h,030h,028h,048h,04ch,029h,02eh,042h,02ch,030h,028h,048h,04ch,029h,02eh,043h,02ch,030h,028h,048h,04ch,029h,02eh,044h	;94d3   DATA0(HL).B,0(HL).C,0(HL).D,0(HL).E,0(HL).H,0(HL).L,HALT,0(HL).A,0A.B,0A.C,0A.D,0A.E,0A.H,0A.L,0A.(HL),0A.A
	defb 02ch,030h,028h,048h,04ch,029h,02eh,045h,02ch,030h,028h,048h,04ch,029h,02eh,048h,02ch,030h,028h,048h,04ch,029h,02eh,04ch	;94eb
	defb 02ch,048h,041h,04ch,054h,02ch,030h,028h,048h,04ch,029h,02eh,041h,02ch,030h,041h,02eh,042h,02ch,030h,041h,02eh,043h,02ch	;9503
	defb 030h,041h,02eh,044h,02ch,030h,041h,02eh,045h,02ch,030h,041h,02eh,048h,02ch,030h,041h,02eh,04ch,02ch,030h,041h,02eh,028h	;951b
	defb 048h,04ch,029h,02ch,030h,041h,02eh,041h	;9533
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;953c   1320
	defb 084h,034h,041h,02eh,042h,02ch,034h,041h,02eh,043h,02ch,034h,041h,02eh,044h,02ch,034h,041h,02eh,045h,02ch,034h,041h,02eh	;9540   DATA4A.B,4A.C,4A.D,4A.E,4A.H,4A.L,4A.(HL),4A.A,6A.B,6A.C,6A.D,6A.E,6A.H,6A.L,6A.(HL),6A.A
	defb 048h,02ch,034h,041h,02eh,04ch,02ch,034h,041h,02eh,028h,048h,04ch,029h,02ch,034h,041h,02eh,041h,02ch,036h,041h,02eh,042h	;9558
	defb 02ch,036h,041h,02eh,043h,02ch,036h,041h,02eh,044h,02ch,036h,041h,02eh,045h,02ch,036h,041h,02eh,048h,02ch,036h,041h,02eh	;9570
	defb 04ch,02ch,036h,041h,02eh,028h,048h,04ch,029h,02ch,036h,041h,02eh,041h	;9588
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;9597   1330
	defb 084h,053h,055h,042h,020h,020h,042h,02ch,053h,055h,042h,020h,020h,043h,02ch,053h,055h,042h,020h,020h,044h,02ch,053h,055h	;959b   DATASUB  B,SUB  C,SUB  D,SUB  E,SUB  H,SUB  L,SUB  (HL),SUB  A,8A.B,8A.C,8A.D,8A.E,8A.H,8A.L,8A.(HL),8A.A
	defb 042h,020h,020h,045h,02ch,053h,055h,042h,020h,020h,048h,02ch,053h,055h,042h,020h,020h,04ch,02ch,053h,055h,042h,020h,020h	;95b3
	defb 028h,048h,04ch,029h,02ch,053h,055h,042h,020h,020h,041h,02ch,038h,041h,02eh,042h,02ch,038h,041h,02eh,043h,02ch,038h,041h	;95cb
	defb 02eh,044h,02ch,038h,041h,02eh,045h,02ch,038h,041h,02eh,048h,02ch,038h,041h,02eh,04ch,02ch,038h,041h,02eh,028h,048h,04ch	;95e3
	defb 029h,02ch,038h,041h,02eh,041h	;95fb
	defb 000h
l1330_fin:
l1340:	defw l1340_fin,1340		;9602   1340
	defb 084h,041h,04eh,044h,020h,020h,042h,02ch,041h,04eh,044h,020h,020h,043h,02ch,041h,04eh,044h,020h,020h,044h,02ch,041h,04eh	;9606   DATAAND  B,AND  C,AND  D,AND  E,AND  H,AND  L,AND  (HL),AND  A,XOR  B,XOR  C,XOR  D,XOR  E,XOR  H,XOR  L,XOR  (HL),XOR  A
	defb 044h,020h,020h,045h,02ch,041h,04eh,044h,020h,020h,048h,02ch,041h,04eh,044h,020h,020h,04ch,02ch,041h,04eh,044h,020h,020h	;961e
	defb 028h,048h,04ch,029h,02ch,041h,04eh,044h,020h,020h,041h,02ch,058h,04fh,052h,020h,020h,042h,02ch,058h,04fh,052h,020h,020h	;9636
	defb 043h,02ch,058h,04fh,052h,020h,020h,044h,02ch,058h,04fh,052h,020h,020h,045h,02ch,058h,04fh,052h,020h,020h,048h,02ch,058h	;964e
	defb 04fh,052h,020h,020h,04ch,02ch,058h,04fh,052h,020h,020h,028h,048h,04ch,029h,02ch,058h,04fh,052h,020h,020h,041h	;9666
	defb 000h
l1340_fin:
l1350:	defw l1350_fin,1350		;967d   1350
	defb 084h,04fh,052h,020h,020h,020h,042h,02ch,04fh,052h,020h,020h,020h,043h,02ch,04fh,052h,020h,020h,020h,044h,02ch,04fh,052h	;9681   DATAOR   B,OR   C,OR   D,OR   E,OR   H,OR   L,OR   (HL),OR   A,CP   B,CP   C,CP   D,CP   E,CP   H,CP   L,CP   (HL),CP   A
	defb 020h,020h,020h,045h,02ch,04fh,052h,020h,020h,020h,048h,02ch,04fh,052h,020h,020h,020h,04ch,02ch,04fh,052h,020h,020h,020h	;9699
	defb 028h,048h,04ch,029h,02ch,04fh,052h,020h,020h,020h,041h,02ch,043h,050h,020h,020h,020h,042h,02ch,043h,050h,020h,020h,020h	;96b1
	defb 043h,02ch,043h,050h,020h,020h,020h,044h,02ch,043h,050h,020h,020h,020h,045h,02ch,043h,050h,020h,020h,020h,048h,02ch,043h	;96c9
	defb 050h,020h,020h,020h,04ch,02ch,043h,050h,020h,020h,020h,028h,048h,04ch,029h,02ch,043h,050h,020h,020h,020h,041h	;96e1
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;96f8   1360
	defb 084h,052h,045h,054h,020h,020h,04eh,05ah,02ch,050h,04fh,050h,020h,020h,042h,043h,02ch,04ah,050h,020h,020h,020h,04eh,05ah	;96fc   DATARET  NZ,POP  BC,JP   NZ.jk,JP   jk,9NZ.jk,PUSH BC,4A.k,RST  0H,RET  Z,RET,JP   Z.jk,,9Z.jk,9jk,6A.k,RST  8H
	defb 02eh,06ah,06bh,02ch,04ah,050h,020h,020h,020h,06ah,06bh,02ch,039h,04eh,05ah,02eh,06ah,06bh,02ch,050h,055h,053h,048h,020h	;9714
	defb 042h,043h,02ch,034h,041h,02eh,06bh,02ch,052h,053h,054h,020h,020h,030h,048h,02ch,052h,045h,054h,020h,020h,05ah,02ch,052h	;972c
	defb 045h,054h,02ch,04ah,050h,020h,020h,020h,05ah,02eh,06ah,06bh,02ch,02ch,039h,05ah,02eh,06ah,06bh,02ch,039h,06ah,06bh,02ch	;9744
	defb 036h,041h,02eh,06bh,02ch,052h,053h,054h,020h,020h,038h,048h	;975c
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;9769   1370
	defb 084h,052h,045h,054h,020h,020h,04eh,043h,02ch,050h,04fh,050h,020h,020h,044h,045h,02ch,04ah,050h,020h,020h,020h,04eh,043h	;976d   DATARET  NC,POP  DE,JP   NC.jk,OUT  (k).A,9NC.jk,PUSH DE,SUB  k,RST  10H,RET  C,EXX,JP   C.jk,IN   A.(k),9C.jk,,8A.k,RST  18H
	defb 02eh,06ah,06bh,02ch,04fh,055h,054h,020h,020h,028h,06bh,029h,02eh,041h,02ch,039h,04eh,043h,02eh,06ah,06bh,02ch,050h,055h	;9785
	defb 053h,048h,020h,044h,045h,02ch,053h,055h,042h,020h,020h,06bh,02ch,052h,053h,054h,020h,020h,031h,030h,048h,02ch,052h,045h	;979d
	defb 054h,020h,020h,043h,02ch,045h,058h,058h,02ch,04ah,050h,020h,020h,020h,043h,02eh,06ah,06bh,02ch,049h,04eh,020h,020h,020h	;97b5
	defb 041h,02eh,028h,06bh,029h,02ch,039h,043h,02eh,06ah,06bh,02ch,02ch,038h,041h,02eh,06bh,02ch,052h,053h,054h,020h,020h,031h	;97cd
	defb 038h,048h	;97e5
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;97e8   1380
	defb 084h,052h,045h,054h,020h,020h,050h,04fh,02ch,050h,04fh,050h,020h,020h,048h,04ch,02ch,04ah,050h,020h,020h,020h,050h,04fh	;97ec   DATARET  PO,POP  HL,JP   PO.jk,EX   (SP).HL,9PO.jk,PUSH HL,AND  k,RST  20H,RET  PE,JP   (HL),JP   PE.jk,EX   DE.HL,9PE.jk,,XOR  k,RST  28H
	defb 02eh,06ah,06bh,02ch,045h,058h,020h,020h,020h,028h,053h,050h,029h,02eh,048h,04ch,02ch,039h,050h,04fh,02eh,06ah,06bh,02ch	;9804
	defb 050h,055h,053h,048h,020h,048h,04ch,02ch,041h,04eh,044h,020h,020h,06bh,02ch,052h,053h,054h,020h,020h,032h,030h,048h,02ch	;981c
	defb 052h,045h,054h,020h,020h,050h,045h,02ch,04ah,050h,020h,020h,020h,028h,048h,04ch,029h,02ch,04ah,050h,020h,020h,020h,050h	;9834
	defb 045h,02eh,06ah,06bh,02ch,045h,058h,020h,020h,020h,044h,045h,02eh,048h,04ch,02ch,039h,050h,045h,02eh,06ah,06bh,02ch,02ch	;984c
	defb 058h,04fh,052h,020h,020h,06bh,02ch,052h,053h,054h,020h,020h,032h,038h,048h	;9864
	defb 000h
l1380_fin:
l1390:	defw l1390_fin,1390		;9874   1390
	defb 084h,052h,045h,054h,020h,020h,050h,02ch,050h,04fh,050h,020h,020h,041h,046h,02ch,04ah,050h,020h,020h,020h,050h,02eh,06ah	;9878   DATARET  P,POP  AF,JP   P.jk,DI,9P.jk,PUSH AF,OR   k,RST  30H,RET  M,0SP.HL,JP   M.jk,EI,9M.jk,,CP   k,RST  38H,,
	defb 06bh,02ch,044h,049h,02ch,039h,050h,02eh,06ah,06bh,02ch,050h,055h,053h,048h,020h,041h,046h,02ch,04fh,052h,020h,020h,020h	;9890
	defb 06bh,02ch,052h,053h,054h,020h,020h,033h,030h,048h,02ch,052h,045h,054h,020h,020h,04dh,02ch,030h,053h,050h,02eh,048h,04ch	;98a8
	defb 02ch,04ah,050h,020h,020h,020h,04dh,02eh,06ah,06bh,02ch,045h,049h,02ch,039h,04dh,02eh,06ah,06bh,02ch,02ch,043h,050h,020h	;98c0
	defb 020h,020h,06bh,02ch,052h,053h,054h,020h,020h,033h,038h,048h,02ch,02ch	;98d8
	defb 000h
l1390_fin:

; Las que van detras de CB
l1400:	defw l1400_fin,1400		;98e7   1400
	defb 084h,052h,04ch,043h,020h,020h,042h,02ch,052h,04ch,043h,020h,020h,043h,02ch,052h,04ch,043h,020h,020h,044h,02ch,052h,04ch	;98eb   DATARLC  B,RLC  C,RLC  D,RLC  E,RLC  H,RLC  L,RLC  (HL),RLC  A,RRC  B,RRC  C,RRC  D,RRC  E,RRC  H,RRC  L,RRC  (HL),RRC  A
	defb 043h,020h,020h,045h,02ch,052h,04ch,043h,020h,020h,048h,02ch,052h,04ch,043h,020h,020h,04ch,02ch,052h,04ch,043h,020h,020h	;9903
	defb 028h,048h,04ch,029h,02ch,052h,04ch,043h,020h,020h,041h,02ch,052h,052h,043h,020h,020h,042h,02ch,052h,052h,043h,020h,020h	;991b
	defb 043h,02ch,052h,052h,043h,020h,020h,044h,02ch,052h,052h,043h,020h,020h,045h,02ch,052h,052h,043h,020h,020h,048h,02ch,052h	;9933
	defb 052h,043h,020h,020h,04ch,02ch,052h,052h,043h,020h,020h,028h,048h,04ch,029h,02ch,052h,052h,043h,020h,020h,041h	;994b
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;9962   1410
	defb 084h,052h,04ch,020h,020h,020h,042h,02ch,052h,04ch,020h,020h,020h,043h,02ch,052h,04ch,020h,020h,020h,044h,02ch,052h,04ch	;9966   DATARL   B,RL   C,RL   D,RL   E,RL   H,RL   L,RL   (HL),RL   A,RR   B,RR   C,RR   D,RR   E,RR   H,RR   L,RR   (HL),RR   A
	defb 020h,020h,020h,045h,02ch,052h,04ch,020h,020h,020h,048h,02ch,052h,04ch,020h,020h,020h,04ch,02ch,052h,04ch,020h,020h,020h	;997e
	defb 028h,048h,04ch,029h,02ch,052h,04ch,020h,020h,020h,041h,02ch,052h,052h,020h,020h,020h,042h,02ch,052h,052h,020h,020h,020h	;9996
	defb 043h,02ch,052h,052h,020h,020h,020h,044h,02ch,052h,052h,020h,020h,020h,045h,02ch,052h,052h,020h,020h,020h,048h,02ch,052h	;99ae
	defb 052h,020h,020h,020h,04ch,02ch,052h,052h,020h,020h,020h,028h,048h,04ch,029h,02ch,052h,052h,020h,020h,020h,041h	;99c6
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;99dd   1420
	defb 084h,053h,04ch,041h,020h,020h,042h,02ch,053h,04ch,041h,020h,020h,043h,02ch,053h,04ch,041h,020h,020h,044h,02ch,053h,04ch	;99e1   DATASLA  B,SLA  C,SLA  D,SLA  E,SLA  H,SLA  L,SLA  (HL),SLA  A,SRA  B,SRA  C,SRA  D,SRA  E,SRA  H,SRA  L,SRA  (HL),SRA  A
	defb 041h,020h,020h,045h,02ch,053h,04ch,041h,020h,020h,048h,02ch,053h,04ch,041h,020h,020h,04ch,02ch,053h,04ch,041h,020h,020h	;99f9
	defb 028h,048h,04ch,029h,02ch,053h,04ch,041h,020h,020h,041h,02ch,053h,052h,041h,020h,020h,042h,02ch,053h,052h,041h,020h,020h	;9a11
	defb 043h,02ch,053h,052h,041h,020h,020h,044h,02ch,053h,052h,041h,020h,020h,045h,02ch,053h,052h,041h,020h,020h,048h,02ch,053h	;9a29
	defb 052h,041h,020h,020h,04ch,02ch,053h,052h,041h,020h,020h,028h,048h,04ch,029h,02ch,053h,052h,041h,020h,020h,041h	;9a41
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;9a58   1430
	defb 084h,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,053h,052h,04ch,020h,020h,042h,02ch,053h,052h,04ch,020h,020h,043h,02ch,053h	;9a5c   DATA,,,,,,,,SRL  B,SRL  C,SRL  D,SRL  E,SRL  H,SRL  L,SRL  (HL),SRL  A
	defb 052h,04ch,020h,020h,044h,02ch,053h,052h,04ch,020h,020h,045h,02ch,053h,052h,04ch,020h,020h,048h,02ch,053h,052h,04ch,020h	;9a74
	defb 020h,04ch,02ch,053h,052h,04ch,020h,020h,028h,048h,04ch,029h,02ch,053h,052h,04ch,020h,020h,041h	;9a8c
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;9aa0   1440
	defb 084h,033h,030h,02eh,042h,02ch,033h,030h,02eh,043h,02ch,033h,030h,02eh,044h,02ch,033h,030h,02eh,045h,02ch,033h,030h,02eh	;9aa4   DATA30.B,30.C,30.D,30.E,30.H,30.L,30.(HL),30.A,31.B,31.C,31.D,31.E,31.H,31.L,31.(HL),31.A
	defb 048h,02ch,033h,030h,02eh,04ch,02ch,033h,030h,02eh,028h,048h,04ch,029h,02ch,033h,030h,02eh,041h,02ch,033h,031h,02eh,042h	;9abc
	defb 02ch,033h,031h,02eh,043h,02ch,033h,031h,02eh,044h,02ch,033h,031h,02eh,045h,02ch,033h,031h,02eh,048h,02ch,033h,031h,02eh	;9ad4
	defb 04ch,02ch,033h,031h,02eh,028h,048h,04ch,029h,02ch,033h,031h,02eh,041h	;9aec
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;9afb   1450
	defb 084h,033h,032h,02eh,042h,02ch,033h,032h,02eh,043h,02ch,033h,032h,02eh,044h,02ch,033h,032h,02eh,045h,02ch,033h,032h,02eh	;9aff   DATA32.B,32.C,32.D,32.E,32.H,32.L,32.(HL),32.A,33.B,33.C,33.D,33.E,33.H,33.L,33.(HL),33.A
	defb 048h,02ch,033h,032h,02eh,04ch,02ch,033h,032h,02eh,028h,048h,04ch,029h,02ch,033h,032h,02eh,041h,02ch,033h,033h,02eh,042h	;9b17
	defb 02ch,033h,033h,02eh,043h,02ch,033h,033h,02eh,044h,02ch,033h,033h,02eh,045h,02ch,033h,033h,02eh,048h,02ch,033h,033h,02eh	;9b2f
	defb 04ch,02ch,033h,033h,02eh,028h,048h,04ch,029h,02ch,033h,033h,02eh,041h	;9b47
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;9b56   1460
	defb 084h,033h,034h,02eh,042h,02ch,033h,034h,02eh,043h,02ch,033h,034h,02eh,044h,02ch,033h,034h,02eh,045h,02ch,033h,034h,02eh	;9b5a   DATA34.B,34.C,34.D,34.E,34.H,34.L,34.(HL),34.A,35.B,35.C,35.D,35.E,35.H,35.L,35.(HL),35.A
	defb 048h,02ch,033h,034h,02eh,04ch,02ch,033h,034h,02eh,028h,048h,04ch,029h,02ch,033h,034h,02eh,041h,02ch,033h,035h,02eh,042h	;9b72
	defb 02ch,033h,035h,02eh,043h,02ch,033h,035h,02eh,044h,02ch,033h,035h,02eh,045h,02ch,033h,035h,02eh,048h,02ch,033h,035h,02eh	;9b8a
	defb 04ch,02ch,033h,035h,02eh,028h,048h,04ch,029h,02ch,033h,035h,02eh,041h	;9ba2
	defb 000h
l1460_fin:
l1470:	defw l1470_fin,1470		;9bb1   1470
	defb 084h,033h,036h,02eh,042h,02ch,033h,036h,02eh,043h,02ch,033h,036h,02eh,044h,02ch,033h,036h,02eh,045h,02ch,033h,036h,02eh	;9bb5   DATA36.B,36.C,36.D,36.E,36.H,36.L,36.(HL),36.A,37.B,37.C,37.D,37.E,37.H,37.L,37.(HL),37.A
	defb 048h,02ch,033h,036h,02eh,04ch,02ch,033h,036h,02eh,028h,048h,04ch,029h,02ch,033h,036h,02eh,041h,02ch,033h,037h,02eh,042h	;9bcd
	defb 02ch,033h,037h,02eh,043h,02ch,033h,037h,02eh,044h,02ch,033h,037h,02eh,045h,02ch,033h,037h,02eh,048h,02ch,033h,037h,02eh	;9be5
	defb 04ch,02ch,033h,037h,02eh,028h,048h,04ch,029h,02ch,033h,037h,02eh,041h	;9bfd
	defb 000h
l1470_fin:
l1480:	defw l1480_fin,1480		;9c0c   1480
	defb 084h,020h,032h,030h,02eh,042h,02ch,032h,030h,02eh,043h,02ch,032h,030h,02eh,044h,02ch,032h,030h,02eh,045h,02ch,032h,030h	;9c10   DATA 20.B,20.C,20.D,20.E,20.H,20.L,20.(HL),20.A,21.B,21.C,21.D,21.E,21.H,21.L,21.(HL),21.A
	defb 02eh,048h,02ch,032h,030h,02eh,04ch,02ch,032h,030h,02eh,028h,048h,04ch,029h,02ch,032h,030h,02eh,041h,02ch,032h,031h,02eh	;9c28
	defb 042h,02ch,032h,031h,02eh,043h,02ch,032h,031h,02eh,044h,02ch,032h,031h,02eh,045h,02ch,032h,031h,02eh,048h,02ch,032h,031h	;9c40
	defb 02eh,04ch,02ch,032h,031h,02eh,028h,048h,04ch,029h,02ch,032h,031h,02eh,041h	;9c58
	defb 000h
l1480_fin:
l1490:	defw l1490_fin,1490		;9c68   1490
	defb 084h,032h,032h,02eh,042h,02ch,032h,032h,02eh,043h,02ch,032h,032h,02eh,044h,02ch,032h,032h,02eh,045h,02ch,032h,032h,02eh	;9c6c   DATA22.B,22.C,22.D,22.E,22.H,22.L,22.(HL),22.A,23.B,23.C,23.D,23.E,23.H,23.L,23.(HL),23.A
	defb 048h,02ch,032h,032h,02eh,04ch,02ch,032h,032h,02eh,028h,048h,04ch,029h,02ch,032h,032h,02eh,041h,02ch,032h,033h,02eh,042h	;9c84
	defb 02ch,032h,033h,02eh,043h,02ch,032h,033h,02eh,044h,02ch,032h,033h,02eh,045h,02ch,032h,033h,02eh,048h,02ch,032h,033h,02eh	;9c9c
	defb 04ch,02ch,032h,033h,02eh,028h,048h,04ch,029h,02ch,032h,033h,02eh,041h	;9cb4
	defb 000h
l1490_fin:
l1500:	defw l1500_fin,1500		;9cc3   1500
	defb 084h,032h,034h,02eh,042h,02ch,032h,034h,02eh,043h,02ch,032h,034h,02eh,044h,02ch,032h,034h,02eh,045h,02ch,032h,034h,02eh	;9cc7   DATA24.B,24.C,24.D,24.E,24.H,24.L,24.(HL),24.A,25.B,25.C,25.D,25.E,25.H,25.L,25.(HL),25.A
	defb 048h,02ch,032h,034h,02eh,04ch,02ch,032h,034h,02eh,028h,048h,04ch,029h,02ch,032h,034h,02eh,041h,02ch,032h,035h,02eh,042h	;9cdf
	defb 02ch,032h,035h,02eh,043h,02ch,032h,035h,02eh,044h,02ch,032h,035h,02eh,045h,02ch,032h,035h,02eh,048h,02ch,032h,035h,02eh	;9cf7
	defb 04ch,02ch,032h,035h,02eh,028h,048h,04ch,029h,02ch,032h,035h,02eh,041h	;9d0f
	defb 000h
l1500_fin:
l1510:	defw l1510_fin,1510		;9d1e   1510
	defb 084h,032h,036h,02eh,042h,02ch,032h,036h,02eh,043h,02ch,032h,036h,02eh,044h,02ch,032h,036h,02eh,045h,02ch,032h,036h,02eh	;9d22   DATA26.B,26.C,26.D,26.E,26.H,26.L,26.(HL),26.A,27.B,27.C,27.D,27.E,27.H,27.L,27.(HL),27.A
	defb 048h,02ch,032h,036h,02eh,04ch,02ch,032h,036h,02eh,028h,048h,04ch,029h,02ch,032h,036h,02eh,041h,02ch,032h,037h,02eh,042h	;9d3a
	defb 02ch,032h,037h,02eh,043h,02ch,032h,037h,02eh,044h,02ch,032h,037h,02eh,045h,02ch,032h,037h,02eh,048h,02ch,032h,037h,02eh	;9d52
	defb 04ch,02ch,032h,037h,02eh,028h,048h,04ch,029h,02ch,032h,037h,02eh,041h	;9d6a
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;9d79   1520
	defb 084h,031h,030h,02eh,042h,02ch,031h,030h,02eh,043h,02ch,031h,030h,02eh,044h,02ch,031h,030h,02eh,045h,02ch,031h,030h,02eh	;9d7d   DATA10.B,10.C,10.D,10.E,10.H,10.L,10.(HL),10.A,11.B,11.C,11.D,11.E,11.H,11.L,11.(HL),11.A
	defb 048h,02ch,031h,030h,02eh,04ch,02ch,031h,030h,02eh,028h,048h,04ch,029h,02ch,031h,030h,02eh,041h,02ch,031h,031h,02eh,042h	;9d95
	defb 02ch,031h,031h,02eh,043h,02ch,031h,031h,02eh,044h,02ch,031h,031h,02eh,045h,02ch,031h,031h,02eh,048h,02ch,031h,031h,02eh	;9dad
	defb 04ch,02ch,031h,031h,02eh,028h,048h,04ch,029h,02ch,031h,031h,02eh,041h	;9dc5
	defb 000h
l1520_fin:
l1530:	defw l1530_fin,1530		;9dd4   1530
	defb 084h,031h,032h,02eh,042h,02ch,031h,032h,02eh,043h,02ch,031h,032h,02eh,044h,02ch,031h,032h,02eh,045h,02ch,031h,032h,02eh	;9dd8   DATA12.B,12.C,12.D,12.E,12.H,12.L,12.(HL),12.A,13.B,13.C,13.D,13.E,13.H,13.L,13.(HL),13.A
	defb 048h,02ch,031h,032h,02eh,04ch,02ch,031h,032h,02eh,028h,048h,04ch,029h,02ch,031h,032h,02eh,041h,02ch,031h,033h,02eh,042h	;9df0
	defb 02ch,031h,033h,02eh,043h,02ch,031h,033h,02eh,044h,02ch,031h,033h,02eh,045h,02ch,031h,033h,02eh,048h,02ch,031h,033h,02eh	;9e08
	defb 04ch,02ch,031h,033h,02eh,028h,048h,04ch,029h,02ch,031h,033h,02eh,041h	;9e20
	defb 000h
l1530_fin:
l1540:	defw l1540_fin,1540		;9e2f   1540
	defb 084h,031h,034h,02eh,042h,02ch,031h,034h,02eh,043h,02ch,031h,034h,02eh,044h,02ch,031h,034h,02eh,045h,02ch,031h,034h,02eh	;9e33   DATA14.B,14.C,14.D,14.E,14.H,14.L,14.(HL),14.A,15.B,15.C,15.D,15.E,15.H,15.L,15.(HL),15.A
	defb 048h,02ch,031h,034h,02eh,04ch,02ch,031h,034h,02eh,028h,048h,04ch,029h,02ch,031h,034h,02eh,041h,02ch,031h,035h,02eh,042h	;9e4b
	defb 02ch,031h,035h,02eh,043h,02ch,031h,035h,02eh,044h,02ch,031h,035h,02eh,045h,02ch,031h,035h,02eh,048h,02ch,031h,035h,02eh	;9e63
	defb 04ch,02ch,031h,035h,02eh,028h,048h,04ch,029h,02ch,031h,035h,02eh,041h	;9e7b
	defb 000h
l1540_fin:
l1550:	defw l1550_fin,1550		;9e8a   1550
	defb 084h,031h,036h,02eh,042h,02ch,031h,036h,02eh,043h,02ch,031h,036h,02eh,044h,02ch,031h,036h,02eh,045h,02ch,031h,036h,02eh	;9e8e   DATA16.B,16.C,16.D,16.E,16.H,16.L,16.(HL),16.A,17.B,17.C,17.D,17.E,17.H,17.L,17.(HL),17.A,,,
	defb 048h,02ch,031h,036h,02eh,04ch,02ch,031h,036h,02eh,028h,048h,04ch,029h,02ch,031h,036h,02eh,041h,02ch,031h,037h,02eh,042h	;9ea6
	defb 02ch,031h,037h,02eh,043h,02ch,031h,037h,02eh,044h,02ch,031h,037h,02eh,045h,02ch,031h,037h,02eh,048h,02ch,031h,037h,02eh	;9ebe
	defb 04ch,02ch,031h,037h,02eh,028h,048h,04ch,029h,02ch,031h,037h,02eh,041h,02ch,02ch,02ch	;9ed6
	defb 000h
l1550_fin:

; Las de DD y FD
l1560:	defw l1560_fin,1560		;9ee8   1560
	defb 084h,020h,030h,039h,02ch,034h,049h,058h,02eh,042h,043h,02ch,031h,039h,02ch,034h,049h,058h,02eh,044h,045h,02ch,032h,031h	;9eec   DATA 09,4IX.BC,19,4IX.DE,21,0IX.jk,22,0(jk).IX,23,5IX,29,4IX.IX,2A,0IX.(jk),2B,7IX,34,5(IX+k),35,7(IX+k),36,0(IX+k).j,39,4IX.SP,46,0B.(IX+k),4E,0C.(IX+k),56,0D.(IX+k),5E,0E.(IX+k),66,0H.(IX+k),6E,0L.(IX+k)
	defb 02ch,030h,049h,058h,02eh,06ah,06bh,02ch,032h,032h,02ch,030h,028h,06ah,06bh,029h,02eh,049h,058h,02ch,032h,033h,02ch,035h	;9f04
	defb 049h,058h,02ch,032h,039h,02ch,034h,049h,058h,02eh,049h,058h,02ch,032h,041h,02ch,030h,049h,058h,02eh,028h,06ah,06bh,029h	;9f1c
	defb 02ch,032h,042h,02ch,037h,049h,058h,02ch,033h,034h,02ch,035h,028h,049h,058h,02bh,06bh,029h,02ch,033h,035h,02ch,037h,028h	;9f34
	defb 049h,058h,02bh,06bh,029h,02ch,033h,036h,02ch,030h,028h,049h,058h,02bh,06bh,029h,02eh,06ah,02ch,033h,039h,02ch,034h,049h	;9f4c
	defb 058h,02eh,053h,050h,02ch,034h,036h,02ch,030h,042h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,034h,045h,02ch,030h,043h,02eh	;9f64
	defb 028h,049h,058h,02bh,06bh,029h,02ch,035h,036h,02ch,030h,044h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,035h,045h,02ch,030h	;9f7c
	defb 045h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,036h,036h,02ch,030h,048h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,036h,045h	;9f94
	defb 02ch,030h,04ch,02eh,028h,049h,058h,02bh,06bh,029h	;9fac
	defb 000h
l1560_fin:
l1570:	defw l1570_fin,1570		;9fb7   1570
	defb 084h,020h,037h,030h,02ch,030h,028h,049h,058h,02bh,06bh,029h,02eh,042h,02ch,037h,031h,02ch,030h,028h,049h,058h,02bh,06bh	;9fbb   DATA 70,0(IX+k).B,71,0(IX+k).C,72,0(IX+k).D,73,0(IX+k).E,74,0(IX+k).H,75,0(IX+k).L,77,0(IX+k).A,7E,0A.(IX+k),86,4A.(IX+k),8E,6A.(IX+k),96,SUB  (IX+k),9E,8A.(IX+k),A6,AND  (IX+k),AE,XOR  (IX+k)
	defb 029h,02eh,043h,02ch,037h,032h,02ch,030h,028h,049h,058h,02bh,06bh,029h,02eh,044h,02ch,037h,033h,02ch,030h,028h,049h,058h	;9fd3
	defb 02bh,06bh,029h,02eh,045h,02ch,037h,034h,02ch,030h,028h,049h,058h,02bh,06bh,029h,02eh,048h,02ch,037h,035h,02ch,030h,028h	;9feb
	defb 049h,058h,02bh,06bh,029h,02eh,04ch,02ch,037h,037h,02ch,030h,028h,049h,058h,02bh,06bh,029h,02eh,041h,02ch,037h,045h,02ch	;a003
	defb 030h,041h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,038h,036h,02ch,034h,041h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,038h	;a01b
	defb 045h,02ch,036h,041h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,039h,036h,02ch,053h,055h,042h,020h,020h,028h,049h,058h,02bh	;a033
	defb 06bh,029h,02ch,039h,045h,02ch,038h,041h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,041h,036h,02ch,041h,04eh,044h,020h,020h	;a04b
	defb 028h,049h,058h,02bh,06bh,029h,02ch,041h,045h,02ch,058h,04fh,052h,020h,020h,028h,049h,058h,02bh,06bh,029h	;a063
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;a079   1580
	defb 084h,020h,042h,036h,02ch,04fh,052h,020h,020h,020h,028h,049h,058h,02bh,06bh,029h,02ch,042h,045h,02ch,043h,050h,020h,020h	;a07d   DATA B6,OR   (IX+k),BE,CP   (IX+k),E1,POP  IX,E3,EX   (SP).IX,E5,PUSH IX,E9,JP   (IX),F9,0SP.IX,,,
	defb 020h,028h,049h,058h,02bh,06bh,029h,02ch,045h,031h,02ch,050h,04fh,050h,020h,020h,049h,058h,02ch,045h,033h,02ch,045h,058h	;a095
	defb 020h,020h,020h,028h,053h,050h,029h,02eh,049h,058h,02ch,045h,035h,02ch,050h,055h,053h,048h,020h,049h,058h,02ch,045h,039h	;a0ad
	defb 02ch,04ah,050h,020h,020h,020h,028h,049h,058h,029h,02ch,046h,039h,02ch,030h,053h,050h,02eh,049h,058h,02ch,02ch,02ch	;a0c5
	defb 000h
l1580_fin:

; Las de ED
l1590:	defw l1590_fin,1590		;a0dd   1590
	defb 084h,020h,034h,030h,02ch,049h,04eh,020h,020h,020h,042h,02eh,028h,043h,029h,02ch,034h,031h,02ch,04fh,055h,054h,020h,020h	;a0e1   DATA 40,IN   B.(C),41,OUT  (C).B,42,8HL.BC,43,0(jk).BC,44,NEG,45,RETN,46,IM   0,47,0I.A,48,IN   C.(C),49,OUT  (C).C,4A,6HL.BC,4B,0BC.(jk),4D,RETI,4F,0R.A,50,IN   D.(C),51,OUT  (C).D,52,8HL.DE,53,0(jk).DE,56,IM   1,57,0A.I,58,IN   E.(C)
	defb 028h,043h,029h,02eh,042h,02ch,034h,032h,02ch,038h,048h,04ch,02eh,042h,043h,02ch,034h,033h,02ch,030h,028h,06ah,06bh,029h	;a0f9
	defb 02eh,042h,043h,02ch,034h,034h,02ch,04eh,045h,047h,02ch,034h,035h,02ch,052h,045h,054h,04eh,02ch,034h,036h,02ch,049h,04dh	;a111
	defb 020h,020h,020h,030h,02ch,034h,037h,02ch,030h,049h,02eh,041h,02ch,034h,038h,02ch,049h,04eh,020h,020h,020h,043h,02eh,028h	;a129
	defb 043h,029h,02ch,034h,039h,02ch,04fh,055h,054h,020h,020h,028h,043h,029h,02eh,043h,02ch,034h,041h,02ch,036h,048h,04ch,02eh	;a141
	defb 042h,043h,02ch,034h,042h,02ch,030h,042h,043h,02eh,028h,06ah,06bh,029h,02ch,034h,044h,02ch,052h,045h,054h,049h,02ch,034h	;a159
	defb 046h,02ch,030h,052h,02eh,041h,02ch,035h,030h,02ch,049h,04eh,020h,020h,020h,044h,02eh,028h,043h,029h,02ch,035h,031h,02ch	;a171
	defb 04fh,055h,054h,020h,020h,028h,043h,029h,02eh,044h,02ch,035h,032h,02ch,038h,048h,04ch,02eh,044h,045h,02ch,035h,033h,02ch	;a189
	defb 030h,028h,06ah,06bh,029h,02eh,044h,045h,02ch,035h,036h,02ch,049h,04dh,020h,020h,020h,031h,02ch,035h,037h,02ch,030h,041h	;a1a1
	defb 02eh,049h,02ch,035h,038h,02ch,049h,04eh,020h,020h,020h,045h,02eh,028h,043h,029h	;a1b9
	defb 000h
l1590_fin:
l1600:	defw l1600_fin,1600		;a1ca   1600
	defb 084h,020h,035h,039h,02ch,04fh,055h,054h,020h,020h,028h,043h,029h,02eh,045h,02ch,035h,041h,02ch,036h,048h,04ch,02eh,044h	;a1ce   DATA 59,OUT  (C).E,5A,6HL.DE,5B,0DE.(jk),5E,IM   2,5F,0A.R,60,IN   H.(C),61,OUT  (C).H,62,8HL.HL,63,0(jk).HL,67,RRD,68,IN   L.(C),69,OUT  (C).L,6A,6HL.HL,6B,0HL.(jk),6F,RLD,72,8HL.SP,73,0(jk).SP
	defb 045h,02ch,035h,042h,02ch,030h,044h,045h,02eh,028h,06ah,06bh,029h,02ch,035h,045h,02ch,049h,04dh,020h,020h,020h,032h,02ch	;a1e6
	defb 035h,046h,02ch,030h,041h,02eh,052h,02ch,036h,030h,02ch,049h,04eh,020h,020h,020h,048h,02eh,028h,043h,029h,02ch,036h,031h	;a1fe
	defb 02ch,04fh,055h,054h,020h,020h,028h,043h,029h,02eh,048h,02ch,036h,032h,02ch,038h,048h,04ch,02eh,048h,04ch,02ch,036h,033h	;a216
	defb 02ch,030h,028h,06ah,06bh,029h,02eh,048h,04ch,02ch,036h,037h,02ch,052h,052h,044h,02ch,036h,038h,02ch,049h,04eh,020h,020h	;a22e
	defb 020h,04ch,02eh,028h,043h,029h,02ch,036h,039h,02ch,04fh,055h,054h,020h,020h,028h,043h,029h,02eh,04ch,02ch,036h,041h,02ch	;a246
	defb 036h,048h,04ch,02eh,048h,04ch,02ch,036h,042h,02ch,030h,048h,04ch,02eh,028h,06ah,06bh,029h,02ch,036h,046h,02ch,052h,04ch	;a25e
	defb 044h,02ch,037h,032h,02ch,038h,048h,04ch,02eh,053h,050h,02ch,037h,033h,02ch,030h,028h,06ah,06bh,029h,02eh,053h,050h	;a276
	defb 000h
l1600_fin:
l1610:	defw l1610_fin,1610		;a28e   1610
	defb 084h,020h,037h,038h,02ch,049h,04eh,020h,020h,020h,041h,02eh,028h,043h,029h,02ch,037h,039h,02ch,04fh,055h,054h,020h,020h	;a292   DATA 78,IN   A.(C),79,OUT  (C).A,7A,6HL.SP,7B,0SP.(jk),A0,LDI,A1,CPI,A2,INI,A3,OUTI,A8,LDD,A9,CPD,AA,IND,AB,OUTD,B0,LDIR,B1,CPIR,B2,INIR,B3,OTIR,B8,LDDR,B9,CPDR,BA,INDR,BB,OTDR,,,
	defb 028h,043h,029h,02eh,041h,02ch,037h,041h,02ch,036h,048h,04ch,02eh,053h,050h,02ch,037h,042h,02ch,030h,053h,050h,02eh,028h	;a2aa
	defb 06ah,06bh,029h,02ch,041h,030h,02ch,04ch,044h,049h,02ch,041h,031h,02ch,043h,050h,049h,02ch,041h,032h,02ch,049h,04eh,049h	;a2c2
	defb 02ch,041h,033h,02ch,04fh,055h,054h,049h,02ch,041h,038h,02ch,04ch,044h,044h,02ch,041h,039h,02ch,043h,050h,044h,02ch,041h	;a2da
	defb 041h,02ch,049h,04eh,044h,02ch,041h,042h,02ch,04fh,055h,054h,044h,02ch,042h,030h,02ch,04ch,044h,049h,052h,02ch,042h,031h	;a2f2
	defb 02ch,043h,050h,049h,052h,02ch,042h,032h,02ch,049h,04eh,049h,052h,02ch,042h,033h,02ch,04fh,054h,049h,052h,02ch,042h,038h	;a30a
	defb 02ch,04ch,044h,044h,052h,02ch,042h,039h,02ch,043h,050h,044h,052h,02ch,042h,041h,02ch,049h,04eh,044h,052h,02ch,042h,042h	;a322
	defb 02ch,04fh,054h,044h,052h,02ch,02ch,02ch	;a33a
	defb 000h
l1610_fin:

; Las de DD CB y FD CB
l1620:	defw l1620_fin,1620		;a343   1620
	defb 084h,020h,030h,036h,02ch,052h,04ch,043h,020h,020h,028h,049h,058h,02bh,06bh,029h,02ch,030h,045h,02ch,052h,052h,043h,020h	;a347   DATA 06,RLC  (IX+k),0E,RRC  (IX+k),16,RL   (IX+k),1E,RR   (IX+k),26,SLA  (IX+k),2E,SRA  (IX+k),3E,SRL  (IX+k),46,30.(IX+k),4E,31.(IX+k),56,32.(IX+k),5E,33.(IX+k),66,34.(IX+k),6E,35.(IX+k),76,36.(IX+k),7E,37.(IX+k)
	defb 020h,028h,049h,058h,02bh,06bh,029h,02ch,031h,036h,02ch,052h,04ch,020h,020h,020h,028h,049h,058h,02bh,06bh,029h,02ch,031h	;a35f
	defb 045h,02ch,052h,052h,020h,020h,020h,028h,049h,058h,02bh,06bh,029h,02ch,032h,036h,02ch,053h,04ch,041h,020h,020h,028h,049h	;a377
	defb 058h,02bh,06bh,029h,02ch,032h,045h,02ch,053h,052h,041h,020h,020h,028h,049h,058h,02bh,06bh,029h,02ch,033h,045h,02ch,053h	;a38f
	defb 052h,04ch,020h,020h,028h,049h,058h,02bh,06bh,029h,02ch,034h,036h,02ch,033h,030h,02eh,028h,049h,058h,02bh,06bh,029h,02ch	;a3a7
	defb 034h,045h,02ch,033h,031h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,035h,036h,02ch,033h,032h,02eh,028h,049h,058h,02bh,06bh	;a3bf
	defb 029h,02ch,035h,045h,02ch,033h,033h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,036h,036h,02ch,033h,034h,02eh,028h,049h,058h	;a3d7
	defb 02bh,06bh,029h,02ch,036h,045h,02ch,033h,035h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,037h,036h,02ch,033h,036h,02eh,028h	;a3ef
	defb 049h,058h,02bh,06bh,029h,02ch,037h,045h,02ch,033h,037h,02eh,028h,049h,058h,02bh,06bh,029h	;a407
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;a41a   1630
	defb 084h,038h,036h,02ch,032h,030h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,038h,045h,02ch,032h,031h,02eh,028h,049h,058h,02bh	;a41e   DATA86,20.(IX+k),8E,21.(IX+k),96,22.(IX+k),9E,23.(IX+k),A6,24.(IX+k),AE,25.(IX+k),B6,26.(IX+k),BE,27.(IX+k),C6,10.(IX+k),CE,11.(IX+k),D6,12.(IX+k),DE,13.(IX+k),E6,14.(IX+k),EE,15.(IX+k),F6,16.(IX+k),FE,17.(IX+k),,,
	defb 06bh,029h,02ch,039h,036h,02ch,032h,032h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,039h,045h,02ch,032h,033h,02eh,028h,049h	;a436
	defb 058h,02bh,06bh,029h,02ch,041h,036h,02ch,032h,034h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,041h,045h,02ch,032h,035h,02eh	;a44e
	defb 028h,049h,058h,02bh,06bh,029h,02ch,042h,036h,02ch,032h,036h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,042h,045h,02ch,032h	;a466
	defb 037h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,043h,036h,02ch,031h,030h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,043h,045h	;a47e
	defb 02ch,031h,031h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,044h,036h,02ch,031h,032h,02eh,028h,049h,058h,02bh,06bh,029h,02ch	;a496
	defb 044h,045h,02ch,031h,033h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,045h,036h,02ch,031h,034h,02eh,028h,049h,058h,02bh,06bh	;a4ae
	defb 029h,02ch,045h,045h,02ch,031h,035h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,046h,036h,02ch,031h,036h,02eh,028h,049h,058h	;a4c6
	defb 02bh,06bh,029h,02ch,046h,045h,02ch,031h,037h,02eh,028h,049h,058h,02bh,06bh,029h,02ch,02ch,02ch	;a4de
	defb 000h
l1630_fin:

; Las diez palabras que se abrevian con una cifra
l1640:	defw l1640_fin,1640		;a4f2   1640
	defb 084h,04ch,044h,020h,020h,020h,02ch,053h,045h,054h,020h,020h,02ch,052h,045h,053h,020h,020h,02ch,042h,049h,054h,020h,020h	;a4f6   DATALD   ,SET  ,RES  ,BIT  ,ADD  ,INC  ,ADC  ,DEC  ,SBC  ,CALL ,
	defb 02ch,041h,044h,044h,020h,020h,02ch,049h,04eh,043h,020h,020h,02ch,041h,044h,043h,020h,020h,02ch,044h,045h,043h,020h,020h	;a50e
	defb 02ch,053h,042h,043h,020h,020h,02ch,043h,041h,04ch,04ch,020h,02ch	;a526
	defb 000h
l1640_fin:

; Copiar un trozo de una ranura a otra
l1650:	defw l1650_fin,1650		;a534   1650
	defb 03ah,08fh,0e6h	;a538   '
	defb 000h
l1650_fin:
l1660:	defw l1660_fin,1660		;a53c   1660
	defb 03ah,08fh,0e6h	;a540   '
	defb 000h
l1660_fin:
l1670:	defw l1670_fin,1670		;a544   1670
	defb 091h,03ah	;a548   PRINT:
	defb 091h,022h,020h,020h,0bdh,0dbh,0afh,0c4h,0a5h,0c0h,0deh,0ddh,0cch,0dfh,020h,0c3h,0ddh,0bfh,0b3h,022h,03ah	;a54a   PRINT"  スロット・タ゛ンフ゜ テンソウ":
	defb 091h,03ah	;a55f   PRINT:
	defb 091h,022h,020h,020h,020h,022h,0f1h,04dh,053h,024h,0f1h,022h,02dh,042h,030h,030h,030h,02ch,045h,046h,046h,046h,020h,02dh	;a561   PRINT"   "+MS$+"-B000,EFFF -> 10-4000":
	defb 03eh,020h,031h,030h,02dh,034h,030h,030h,030h,022h,03ah	;a579
	defb 091h,03ah	;a584   PRINT:
	defb 091h,03ah	;a586   PRINT:
	defb 0d8h,014h,02ch,0e8h,0f2h,014h,03ah	;a588   LOCATE3,CSRLIN-3:
	defb 0afh,085h,022h,022h,03bh,041h,024h	;a58f   LINEINPUT"";A$
	defb 000h
l1670_fin:
;     Copia entre ranuras
l1680:	defw l1680_fin,1680		;a597   1680
	defb 053h,04ch,024h,0efh,0ffh,081h,028h,041h,024h,02ch,013h,029h,03ah	;a59b   SL$=LEFT$(A$,2):
	defb 08dh,00eh,0bdh,006h,03ah	;a5a8   GOSUB1725:
	defb 053h,032h,0efh,053h,04ch,03ah	;a5ad   S2=SL:
	defb 041h,024h,0efh,0ffh,082h,028h,041h,024h,02ch,00fh,014h,029h,03ah	;a5b3   A$=RIGHT$(A$,20):
	defb 053h,035h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,081h,028h,041h,024h,02ch,013h,029h,029h,03ah	;a5c0   S5=VAL("&H"+LEFT$(A$,2)):
	defb 041h,024h,0efh,0ffh,082h,028h,041h,024h,02ch,00fh,012h,029h,03ah	;a5d5   A$=RIGHT$(A$,18):
	defb 053h,034h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,081h,028h,041h,024h,02ch,013h,029h,029h,03ah	;a5e2   S4=VAL("&H"+LEFT$(A$,2)):
	defb 041h,024h,0efh,0ffh,082h,028h,041h,024h,02ch,00fh,00fh,029h	;a5f7   A$=RIGHT$(A$,15)
	defb 000h
l1680_fin:
l1690:	defw l1690_fin,1690		;a604   1690
	defb 043h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,081h,028h,041h,024h,02ch,015h,029h,029h,0f1h,012h,0f2h,0ffh,094h	;a608   C=VAL("&H"+LEFT$(A$,4))+1-VAL("&H"+HEX$(S5)+RIGHT$("0"+HEX$(S4),2)):
	defb 028h,022h,026h,048h,022h,0f1h,0ffh,09bh,028h,053h,035h,029h,0f1h,0ffh,082h,028h,022h,030h,022h,0f1h,0ffh,09bh,028h,053h	;a620
	defb 034h,029h,02ch,013h,029h,029h,03ah	;a638
	defb 053h,039h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,081h,028h,0ffh,082h,028h,022h,030h,030h,022h,0f1h,0ffh,09bh	;a63f   S9=VAL("&H"+LEFT$(RIGHT$("00"+HEX$(C),4),2)):
	defb 028h,043h,029h,02ch,015h,029h,02ch,013h,029h,029h,03ah	;a657
	defb 053h,038h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,082h,028h,0ffh,09bh,028h,043h,029h,02ch,013h,029h,029h	;a662   S8=VAL("&H"+RIGHT$(HEX$(C),2))
	defb 000h
l1690_fin:
l1700:	defw l1700_fin,1700		;a67a   1700
	defb 041h,024h,0efh,0ffh,082h,028h,041h,024h,02ch,018h,029h,03ah	;a67e   A$=RIGHT$(A$,7):
	defb 053h,04ch,024h,0efh,0ffh,081h,028h,041h,024h,02ch,013h,029h,03ah	;a68a   SL$=LEFT$(A$,2):
	defb 08dh,00eh,0bdh,006h,03ah	;a697   GOSUB1725:
	defb 053h,033h,0efh,053h,04ch,03ah	;a69c   S3=SL:
	defb 041h,024h,0efh,0ffh,082h,028h,041h,024h,02ch,015h,029h,03ah	;a6a2   A$=RIGHT$(A$,4):
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,03ah	;a6ae   B=VAL("&H"+A$):
	defb 053h,037h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,081h,028h,041h,024h,02ch,013h,029h,029h,03ah	;a6bc   S7=VAL("&H"+LEFT$(A$,2)):
	defb 053h,036h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,082h,028h,041h,024h,02ch,013h,029h,029h	;a6d1   S6=VAL("&H"+RIGHT$(A$,2))
	defb 000h
l1700_fin:
l1710:	defw l1710_fin,1710		;a6e6   1710
	defb 08dh,00eh,0b8h,006h,03ah	;a6ea   GOSUB1720:
	defb 0d8h,00fh,01bh,02ch,0e8h,0f2h,012h,03ah	;a6ef   LOCATE27,CSRLIN-1:
	defb 091h,022h,02ch,022h,0f1h,0ffh,09bh,028h,043h,0f1h,042h,0f2h,012h,029h,03ah	;a6f7   PRINT","+HEX$(C+B-1):
	defb 091h,03ah	;a706   PRINT:
	defb 091h,022h,04fh,04bh,020h,021h,021h,022h,03ah	;a708   PRINT"OK !!":
	defb 091h,03ah	;a711   PRINT:
	defb 091h,03ah	;a713   PRINT:
	defb 089h,00eh,096h,000h	;a715   GOTO150
	defb 000h
l1710_fin:

; Llama a la rutina de copia con el origen, el destino y el largo
l1720:	defw l1720_fin,1720		;a71a   1720
	defb 098h,056h,0f2h,00fh,05dh,02ch,053h,032h,03ah	;a71e   POKEV-93,S2:
	defb 098h,056h,0f2h,00fh,05ch,02ch,053h,033h,03ah	;a727   POKEV-92,S3:
	defb 098h,056h,0f2h,00fh,05bh,02ch,053h,034h,03ah	;a730   POKEV-91,S4:
	defb 098h,056h,0f2h,00fh,05ah,02ch,053h,035h,03ah	;a739   POKEV-90,S5:
	defb 098h,056h,0f2h,00fh,059h,02ch,053h,036h,03ah	;a742   POKEV-89,S6:
	defb 098h,056h,0f2h,00fh,058h,02ch,053h,037h,03ah	;a74b   POKEV-88,S7:
	defb 098h,056h,0f2h,00fh,057h,02ch,053h,038h,03ah	;a754   POKEV-87,S8:
	defb 098h,056h,0f2h,00fh,056h,02ch,053h,039h,03ah	;a75d   POKEV-86,S9:
	defb 097h,0ddh,0efh,056h,0f2h,00fh,05fh,03ah	;a766   DEFUSR=V-95:
	defb 057h,0efh,0ddh,028h,011h,029h,03ah	;a76e   W=USR(0):
	defb 08eh	;a775   RETURN
	defb 000h
l1720_fin:

; De letras a numero de ranura
l1725:	defw l1725_fin,1725		;a777   1725
	defb 051h,051h,0efh,04bh,039h,03ah	;a77b   QQ=K9:
	defb 08bh,020h,0ffh,082h,028h,053h,04ch,024h,02ch,012h,029h,0efh,022h,020h,022h,020h,0dah	;a781   IF RIGHT$(SL$,1)=" " THEN
	defb 020h,04bh,039h,0efh,019h,020h	;a792    K9=8 
	defb 03ah,0a1h,020h,04bh,039h,0efh,018h	;a798   ELSE K9=7
	defb 000h
l1725_fin:
l1726:	defw l1726_fin,1726		;a7a0   1726
	defb 08dh,00eh,044h,007h,03ah	;a7a4   GOSUB1860:
	defb 04bh,039h,0efh,051h,051h,03ah	;a7a9   K9=QQ:
	defb 08eh	;a7af   RETURN
	defb 000h
l1726_fin:

; La rutina de copia, en codigo maquina: lee con RDSLT, escribe con WRSLT y, para saltar a otra ranura, usa CALSLT
l1730:	defw l1730_fin,1730		;a7b1   1730
	defb 084h,020h,031h,038h,02ch,030h,038h,02ch,030h,031h,02ch,030h,030h,02ch,030h,030h,02ch,034h,030h,02ch,030h,030h,02ch,042h	;a7b5   DATA 18,08,01,00,00,40,00,B0
	defb 030h	;a7cd
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;a7cf   1740
	defb 084h,020h,030h,030h,02ch,034h,030h,02ch,032h,041h,02ch,030h,034h,02ch,041h,046h,02ch,045h,044h,02ch,035h,042h,02ch,030h	;a7d3   DATA 00,40,2A,04,AF,ED,5B,06
	defb 036h	;a7eb
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;a7ed   1750
	defb 084h,020h,041h,046h,02ch,045h,044h,02ch,034h,042h,02ch,030h,038h,02ch,041h,046h,02ch,043h,035h,02ch,045h,035h,02ch,044h	;a7f1   DATA AF,ED,4B,08,AF,C5,E5,D5
	defb 035h	;a809
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;a80b   1760
	defb 084h,020h,033h,041h,02ch,030h,032h,02ch,041h,046h,02ch,043h,044h,02ch,030h,043h,02ch,030h,030h,02ch,044h,031h,02ch,045h	;a80f   DATA 3A,02,AF,CD,0C,00,D1,E1
	defb 031h	;a827
	defb 000h
l1760_fin:
l1770:	defw l1770_fin,1770		;a829   1770
	defb 084h,020h,045h,042h,02ch,045h,035h,02ch,044h,035h,02ch,035h,046h,02ch,033h,041h,02ch,030h,033h,02ch,041h,046h,02ch,043h	;a82d   DATA EB,E5,D5,5F,3A,03,AF,CD
	defb 044h	;a845
	defb 000h
l1770_fin:
l1780:	defw l1780_fin,1780		;a847   1780
	defb 084h,020h,031h,034h,02ch,030h,030h,02ch,044h,031h,02ch,045h,031h,02ch,045h,042h,02ch,032h,033h,02ch,031h,033h,02ch,043h	;a84b   DATA 14,00,D1,E1,EB,23,13,C1
	defb 031h	;a863
	defb 000h
l1780_fin:
l1790:	defw l1790_fin,1790		;a865   1790
	defb 084h,020h,030h,042h,02ch,037h,038h,02ch,042h,031h,02ch,043h,032h,02ch,031h,035h,02ch,041h,046h,02ch,043h,039h	;a869   DATA 0B,78,B1,C2,15,AF,C9
	defb 000h
l1790_fin:
l1800:	defw l1800_fin,1800		;a880   1800
	defb 084h,020h,044h,044h,02ch,032h,031h,02ch,030h,033h,02ch,034h,030h,02ch,046h,044h,02ch,032h,031h,02ch,030h,030h,02ch,030h	;a884   DATA DD,21,03,40,FD,21,00,01,CD,1C,00,C9,*,
	defb 031h,02ch,043h,044h,02ch,031h,043h,02ch,030h,030h,02ch,043h,039h,02ch,02ah,02ch	;a89c
	defb 000h
l1800_fin:

; Pide la direccion, con su ranura
l1810:	defw l1810_fin,1810		;a8ad   1810
	defb 03ah,08fh,0e6h	;a8b1   '
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;a8b5   1820
	defb 03ah,08fh,0e6h,020h,046h,02dh,04bh,045h,059h,031h,020h,0bch,0aeh,0d8h	;a8b9   ' F-KEY1 ショリ
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;a8c8   1830
	defb 085h,022h,020h,0b1h,0c4h,0deh,0dah,0bdh,020h,026h,048h,020h,022h,03bh,041h,024h,03ah	;a8cc   INPUT" アト゛レス &H ";A$:
	defb 04bh,039h,0efh,0ffh,092h,028h,041h,024h,029h	;a8dd   K9=LEN(A$)
	defb 000h
l1830_fin:
;     Direccion &H
l1840:	defw l1840_fin,1840		;a8e7   1840
	defb 08bh,020h,04bh,039h,0efh,017h,020h,0dah	;a8eb   IF K9=6 THEN
	defb 020h,053h,04ch,024h,0efh,0ffh,082h,028h,041h,024h,02ch,012h,029h,0f1h,022h,020h,022h	;a8f3    SL$=RIGHT$(A$,1)+" "
	defb 000h
l1840_fin:
l1850:	defw l1850_fin,1850		;a905   1850
	defb 08bh,020h,04bh,039h,0efh,018h,020h,0dah	;a909   IF K9=7 THEN
	defb 020h,053h,04ch,024h,0efh,0ffh,082h,028h,041h,024h,02ch,013h,029h	;a911    SL$=RIGHT$(A$,2)
	defb 000h
l1850_fin:
l1860:	defw l1860_fin,1860		;a91f   1860
	defb 0cch,012h,02ch,022h,0bdh,0dbh,0afh,0c4h,022h,0f1h,053h,04ch,024h,0f1h,0ffh,096h,028h,00fh,015h,029h,03ah	;a923   KEY1,"スロット"+SL$+CHR$(21):
	defb 041h,0efh,0ffh,094h,028h,0ffh,082h,028h,053h,04ch,024h,02ch,012h,029h,029h,03ah	;a938   A=VAL(RIGHT$(SL$,1)):
	defb 042h,0efh,0ffh,094h,028h,0ffh,081h,028h,053h,04ch,024h,02ch,012h,029h,029h,03ah	;a948   B=VAL(LEFT$(SL$,1)):
	defb 08bh,020h,04bh,039h,0efh,018h,020h,0dah	;a958   IF K9=7 THEN
	defb 020h,053h,04ch,0efh,00fh,080h,0f1h,041h,0f3h,015h,0f1h,042h,020h	;a960    SL=128+A*4+B 
	defb 03ah,0a1h,020h,053h,04ch,0efh,042h	;a96d   ELSE SL=B
	defb 000h
l1860_fin:
;     Ranura
l1870:	defw l1870_fin,1870		;a975   1870
	defb 08eh	;a979   RETURN
	defb 000h
l1870_fin:

; Saltar a un programa en codigo maquina
l1880:	defw l1880_fin,1880		;a97b   1880   (no se llega nunca)
	defb 03ah,08fh,0e6h	;a97f   '
	defb 000h
l1880_fin:
l1890:	defw l1890_fin,1890		;a983   1890   (no se llega nunca)
	defb 03ah,08fh,0e6h,020h,0cfh,0bch,0ddh,0bah,0deh,0a5h,0bch,0deh,0ach,0ddh,0cch,0dfh	;a987   ' マシンコ゛・シ゛ャンフ゜
	defb 000h
l1890_fin:
l1900:	defw l1900_fin,1900		;a998   1900
	defb 0d8h,012h,02ch,0e8h,0f2h,012h,03ah	;a99c   LOCATE1,CSRLIN-1:
	defb 091h,022h,020h,0bch,0deh,0ach,0ddh,0cch,0dfh,022h,03bh,03ah	;a9a3   PRINT" シ゛ャンフ゜";:
	defb 08dh,00eh,026h,007h,03ah	;a9af   GOSUB1830:
	defb 042h,024h,0efh,0ffh,081h,028h,041h,024h,02ch,015h,029h,03ah	;a9b4   B$=LEFT$(A$,4):
	defb 098h,056h,0f2h,00fh,026h,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,082h,028h,042h,024h,02ch,013h,029h,029h,03ah	;a9c0   POKEV-38,VAL("&H"+RIGHT$(B$,2)):
	defb 098h,056h,0f2h,00fh,025h,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,081h,028h,042h,024h,02ch,013h,029h,029h,03ah	;a9d8   POKEV-37,VAL("&H"+LEFT$(B$,2)):
	defb 098h,056h,0f2h,00fh,021h,02ch,053h,04ch,03ah	;a9f0   POKEV-33,SL:
	defb 097h,0ddh,0efh,056h,0f2h,00fh,028h,03ah	;a9f9   DEFUSR=V-40:
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;aa01   A=USR(0):
	defb 091h,03ah	;aa08   PRINT:
	defb 091h,03ah	;aa0a   PRINT:
	defb 089h,00eh,096h,000h	;aa0c   GOTO150
	defb 000h
l1900_fin:
;     Saltar

; Las ordenes de las teclas de funcion
l2000:	defw l2000_fin,2000		;aa11   2000
	defb 084h,020h,02fh,0cch,0dfh,0d8h,0ddh,0c0h,02ch,050h,02ch,022h,03dh,04fh,046h,046h,020h,020h,022h,02ch,050h,02ch,02fh,020h	;aa15   DATA /フ゜リンタ,P,"=OFF  ",P,/ カセット,C,"=OFF  ",CA,"=ON   ",P
	defb 0b6h,0beh,0afh,0c4h,02ch,043h,02ch,022h,03dh,04fh,046h,046h,020h,020h,022h,02ch,043h,041h,02ch,022h,03dh,04fh,04eh,020h	;aa2d
	defb 020h,020h,022h,02ch,050h	;aa45
	defb 000h
l2000_fin:
;     /Impresora
;     / Cinta
l2010:	defw l2010_fin,2010		;aa4b   2010
	defb 084h,022h,0d3h,0c6h,0c0h,020h,020h,020h,022h,02ch,04dh,02ch,02fh,020h,0bdh,0dbh,0afh,0c4h,02ch,053h,02ch,0c3h,0ddh,0bfh	;aa4f   DATA"モニタ   ",M,/ スロット,S,テンソウ /,S,,,/   GO,G,"=ON   ",CA
	defb 0b3h,020h,02fh,02ch,053h,02ch,02ch,02ch,02fh,020h,020h,020h,047h,04fh,02ch,047h,02ch,022h,03dh,04fh,04eh,020h,020h,020h	;aa67
	defb 022h,02ch,043h,041h	;aa7f
	defb 000h
l2010_fin:
;     Monitor
;     / Ranura
;     Copiar /

; Pone una tecla de funcion
l2100:	defw l2100_fin,2100		;aa84   2100
	defb 087h,020h,041h,024h,02ch,042h,024h,03ah	;aa88   READ A$,B$:
	defb 0cch,020h,04ah,02ch,041h,024h,0f1h,0ffh,096h,028h,00fh,015h,029h,0f1h,042h,024h,0f1h,0ffh,096h,028h,00fh,00dh,029h,03ah	;aa90   KEY J,A$+CHR$(21)+B$+CHR$(13):
	defb 08eh	;aaa8   RETURN
	defb 000h
l2100_fin:

; No hay mas lineas
	defw 00000h		;aaaa

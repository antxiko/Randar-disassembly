; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - SPEM2.BAS: un editor de sprites de MSX2, de regalo, 146 lineas
; Es el fichero SPEM2.BAS. El mismo programa, solo en texto: src/spem2.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   AD    donde esta el dibujo en la VRAM
;   BC    cuantos bytes copiar
;   BF    1 si el fichero no existe
;   BR$   las teclas del menu
;   DE    a donde copiar
;   DM    si el nombre lleva extension; en el de MSX1, cinta o disco
;   ER    1 si la cinta no coincide
;   FI$   el nombre del fichero
;   HL    de donde copiar
;   I     la tecla o el numero pedido
;   I$    la tecla
;   I0$   las teclas de los colores
;   J     cuentas; lo que devuelve USR
;   J$    las teclas de mover
;   J0    cuentas; el principio del trozo
;   J1    cuentas; el final del trozo
;   J2    cuentas; el destino
;   J3    cuentas; un byte
;   JB    cuantas letras se meten en el teclado
;   JF    donde acaban
;   MD    lo que hace el codigo en cada cuadro: 1 editar, 2 animar
;   ME$   lo que se mete en el teclado
;   RQ    donde estan las variables del codigo: D800
;   S     la fila que se borra
;   SA    donde empieza la ventana en la VRAM
;   SD    la ventana: ultima fila
;   SL    la ventana: primera columna
;   SN    que sprite se anima (8, todos)
;   SO    lo que se corre el ancho del BASIC
;   SR    la ventana: ultima columna
;   SU    la ventana: primera fila
;   SW    la ventana: ancho
;   TM    que se hace: guardar, cargar o comparar
;   W1    lo que habia en RQ
;   W2    el color de las letras
;   W3    que tecla de funcion
;   W4    donde esta el color en la VRAM
;   W5    cuanto vale

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; Editor de sprites para MSX2, con un color por linea
l5:	defw l5_fin,5		;8001   5
	defb 0c5h,020h,011h	;8005   SCREEN 0
	defb 000h
l5_fin:

; Reserva sitio y carga su codigo maquina (SPEM2.OBJ) en D000
l10:	defw l10_fin,10		;8009   10
	defb 0bdh,020h,00fh,00fh,02ch,015h,02ch,011h,03ah	;800d   COLOR 15,4,0:
	defb 092h,01ch,02ch,001h,02ch,00ch,0ffh,0b7h,03ah	;8016   CLEAR300,&HB7FF:
	defb 0cdh,0b7h,0efh,012h,03ah	;801f   MAXFILES=1:
	defb 0ach,041h,0f2h,05ah,03ah	;8024   DEFINTA-Z:
	defb 08fh,020h,044h,030h,030h,030h,02dh,044h,037h,035h,032h	;8029   REM D000-D752
	defb 000h
l10_fin:
l15:	defw l15_fin,15		;8035   15
	defb 0cfh,020h,022h,073h,070h,065h,06dh,032h,02eh,06fh,062h,06ah,022h	;8039   BLOAD "spem2.obj"
	defb 000h
l15_fin:

; Comprueba que esta el codigo; si no, se escribe a si mismo la orden de cargarlo
l20:	defw l20_fin,20		;8047   20
	defb 08bh,0ffh,097h,028h,00ch,000h,0d0h,029h,0efh,00ch,05ch,000h,020h,0f6h,0ffh,097h,028h,00ch,044h,0d7h,029h,0efh,012h,0dah	;804b   IFPEEK(&HD000)=&H5C ANDPEEK(&HD744)=1THEN
	defb 097h,0ddh,0efh,00ch,05ch,0d0h,020h	;8063   DEFUSR=&HD05C 
	defb 03ah,0a1h,091h,022h,04dh,045h,04dh,04fh,052h,059h,03fh,022h,03ah	;806a   ELSEPRINT"MEMORY?":
	defb 04dh,045h,024h,0efh,022h,042h,04ch,04fh,041h,044h,022h,0f1h,0ffh,096h,028h,00fh,022h,029h,0f1h,022h,053h,050h,045h,04dh	;8077   ME$="BLOAD"+CHR$(34)+"SPEM2.OBJ"+CHR$(34)+":run"+CHR$(2):
	defb 032h,02eh,04fh,042h,04ah,022h,0f1h,0ffh,096h,028h,00fh,022h,029h,0f1h,022h,03ah,072h,075h,06eh,022h,0f1h,0ffh,096h,028h	;808f
	defb 013h,029h,03ah	;80a7
	defb 08dh,00eh,048h,0eeh,03ah	;80aa   GOSUB61000:
	defb 081h	;80af   END
	defb 000h
l20_fin:

; Las cinco rutinas del codigo (USR1 a USR4) y donde estan sus variables (RQ)
l30:	defw l30_fin,30		;80b1   30
	defb 04dh,044h,0efh,012h,03ah	;80b5   MD=1:
	defb 052h,051h,0efh,0ddh,028h,00ch,006h,0d0h,029h,03ah	;80ba   RQ=USR(&HD006):
	defb 098h,052h,051h,0f1h,00fh,00ah,02ch,00ch,0fch,000h,03ah	;80c4   POKERQ+10,&HFC:
	defb 098h,052h,051h,0f1h,00fh,010h,02ch,015h,03ah	;80cf   POKERQ+16,4:
	defb 08bh,020h,0ffh,097h,028h,00ch,0afh,0fch,029h,0f0h,0eeh,012h,020h,0f7h,028h,0c8h,028h,012h,029h,0f6h,013h,029h,0efh,011h	;80d8   IF PEEK(&HFCAF)<>1 OR(VDP(1)AND2)=0 OR PEEK(&HF3B0)<>32 THEN
	defb 020h,0f7h,020h,0ffh,097h,028h,00ch,0b0h,0f3h,029h,0f0h,0eeh,00fh,020h,020h,0dah	;80f0
	defb 020h,0c5h,020h,012h,02ch,013h,03ah	;8100    SCREEN 1,2:
	defb 0a0h,00fh,020h	;8107   WIDTH32
	defb 000h
l30_fin:
l40:	defw l40_fin,40		;810b   40
	defb 097h,0ddh,012h,0efh,0ddh,028h,00ch,002h,0d0h,029h,03ah	;810f   DEFUSR1=USR(&HD002):
	defb 097h,0ddh,013h,0efh,0ddh,028h,00ch,004h,0d0h,029h,03ah	;811a   DEFUSR2=USR(&HD004):
	defb 052h,051h,0efh,0ddh,028h,00ch,006h,0d0h,029h,03ah	;8125   RQ=USR(&HD006):
	defb 097h,0ddh,014h,0efh,0ddh,028h,00ch,008h,0d0h,029h,03ah	;812f   DEFUSR3=USR(&HD008):
	defb 097h,0ddh,015h,0efh,0ddh,028h,00ch,00ah,0d0h,029h	;813a   DEFUSR4=USR(&HD00A)
	defb 000h
l40_fin:

; Coloca las tablas de la VRAM como en el modo de los sprites de MSX2
l50:	defw l50_fin,50		;8145   50
	defb 08bh,020h,028h,0c8h,028h,011h,029h,0f6h,015h,029h,0efh,011h,020h,0dah	;8149   IF (VDP(0)AND4)=0 THEN
	defb 020h,00eh,03ch,000h,020h	;8157    60 
	defb 03ah,0a1h,020h,00eh,064h,000h	;815c   ELSE 100
	defb 000h
l50_fin:
l60:	defw l60_fin,60		;8163   60
	defb 0c9h,028h,016h,029h,0efh,00ch,000h,018h,03ah	;8167   BASE(5)=&H1800:
	defb 0c9h,028h,017h,029h,0efh,00ch,080h,01fh,03ah	;8170   BASE(6)=&H1F80:
	defb 0c9h,028h,018h,029h,0efh,011h,03ah	;8179   BASE(7)=0:
	defb 0c9h,028h,019h,029h,0efh,00ch,000h,01eh,03ah	;8180   BASE(8)=&H1E00:
	defb 0c9h,028h,01ah,029h,0efh,00ch,000h,008h,03ah	;8189   BASE(9)=&H800:
	defb 0c5h,012h,02ch,013h,03ah	;8192   SCREEN1,2:
	defb 0a0h,00fh,020h,03ah	;8197   WIDTH32:
	defb 0cch,020h,0ebh,03ah	;819b   KEY OFF:
	defb 082h,04ah,0efh,052h,051h,0f1h,012h,0d9h,052h,051h,0f1h,016h,03ah	;819f   FORJ=RQ+1TORQ+5:
	defb 098h,04ah,02ch,011h,03ah	;81ac   POKEJ,0:
	defb 083h,03ah	;81b1   NEXT:
	defb 053h,055h,0efh,011h,03ah	;81b3   SU=0:
	defb 053h,044h,0efh,00fh,017h,03ah	;81b8   SD=23:
	defb 053h,04ch,0efh,011h,03ah	;81be   SL=0:
	defb 053h,052h,0efh,00fh,01fh,03ah	;81c3   SR=31:
	defb 08dh,00eh,000h,0fah	;81c9   GOSUB64000
	defb 000h
l60_fin:

; Copia las letras a las tres partes de la pantalla y da color a todo
l70:	defw l70_fin,70		;81ce   70
	defb 0c9h,028h,00fh,00ah,029h,0efh,00ch,000h,018h,03ah	;81d2   BASE(10)=&H1800:
	defb 0c9h,028h,00fh,00bh,029h,0efh,00ch,000h,020h,03ah	;81dc   BASE(11)=&H2000:
	defb 0c9h,028h,00fh,00ch,029h,0efh,011h,03ah	;81e6   BASE(12)=0:
	defb 0c9h,028h,00fh,00dh,029h,0efh,00ch,000h,01eh,03ah	;81ee   BASE(13)=&H1E00:
	defb 0c9h,028h,00fh,00eh,029h,0efh,00ch,000h,038h,03ah	;81f8   BASE(14)=&H3800:
	defb 097h,0ddh,016h,0efh,00ch,07eh,000h,03ah	;8202   DEFUSR5=&H7E:
	defb 04ah,0efh,0ddh,016h,028h,011h,029h	;820a   J=USR5(0)
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;8212   80
	defb 04ah,0efh,0ddh,012h,028h,011h,029h,03ah	;8216   J=USR1(0):
	defb 042h,043h,0efh,00ch,000h,008h,03ah	;821e   BC=&H800:
	defb 044h,045h,0efh,00ch,000h,008h,03ah	;8225   DE=&H800:
	defb 048h,04ch,0efh,00ch,000h,000h,03ah	;822c   HL=&H0:
	defb 04ah,0efh,00ch,010h,0d0h,03ah	;8233   J=&HD010:
	defb 08dh,00eh,04ch,004h,03ah	;8239   GOSUB1100:
	defb 044h,045h,0efh,00ch,000h,010h,03ah	;823e   DE=&H1000:
	defb 04ah,0efh,00ch,010h,0d0h,03ah	;8245   J=&HD010:
	defb 08dh,00eh,04ch,004h,03ah	;824b   GOSUB1100:
	defb 048h,04ch,0efh,00ch,000h,020h,03ah	;8250   HL=&H2000:
	defb 042h,043h,0efh,00ch,000h,018h,03ah	;8257   BC=&H1800:
	defb 098h,052h,051h,0f1h,00fh,0ceh,02ch,0ffh,098h,028h,00ch,080h,01fh,029h,03ah	;825e   POKERQ+206,VPEEK(&H1F80):
	defb 04ah,0efh,00ch,012h,0d0h,03ah	;826d   J=&HD012:
	defb 08dh,00eh,04ch,004h,03ah	;8273   GOSUB1100:
	defb 042h,043h,0efh,00ch,000h,002h,03ah	;8278   BC=&H200:
	defb 048h,04ch,0efh,00ch,000h,01ch,03ah	;827f   HL=&H1C00:
	defb 098h,052h,051h,0f1h,00fh,0ceh,02ch,00fh,00fh,03ah	;8286   POKERQ+206,15:
	defb 04ah,0efh,00ch,012h,0d0h,03ah	;8290   J=&HD012:
	defb 08dh,00eh,04ch,004h	;8296   GOSUB1100
	defb 000h
l80_fin:

; Los dieciseis colores
l90:	defw l90_fin,90		;829b   90
	defb 082h,04ah,0efh,00ch,090h,01ch,0d9h,00ch,09fh,01ch,03ah	;829f   FORJ=&H1C90TO&H1C9F:
	defb 0c6h,04ah,02ch,012h,03ah	;82aa   VPOKEJ,1:
	defb 083h,03ah	;82af   NEXT:
	defb 0c8h,028h,011h,029h,0efh,028h,0c8h,028h,011h,029h,0f6h,00ch,0fdh,000h,029h,0f7h,00ch,004h,000h,03ah	;82b1   VDP(0)=(VDP(0)AND&HFD)OR&H4:
	defb 0c8h,028h,016h,029h,0efh,026h,042h,031h,031h,031h,031h,031h,031h,03ah	;82c5   VDP(5)=&B111111:
	defb 098h,00ch,025h,0f9h,02ch,019h	;82d3   POKE&HF925,8
	defb 000h
l90_fin:
l95:	defw l95_fin,95		;82da   95
	defb 08ch,00eh,020h,0cbh,03ah	;82de   RESTORE52000:
	defb 082h,04ah,0efh,011h,0d9h,00fh,02fh,03ah	;82e3   FORJ=0TO47:
	defb 087h,04ah,030h,03ah	;82eb   READJ0:
	defb 0c6h,00ch,000h,01fh,0f1h,04ah,02ch,04ah,030h,03ah	;82ef   VPOKE&H1F00+J,J0:
	defb 083h	;82f9   NEXT
	defb 000h
l95_fin:

; La pantalla y las teclas de funcion, que cambian los colores
l100:	defw l100_fin,100		;82fb   100
	defb 09fh,03ah	;82ff   CLS:
	defb 08dh,00eh,008h,0cfh,03ah	;8301   GOSUB53000:
	defb 095h,020h,0cch,020h,08dh,00eh,050h,0c3h,02ch,00eh,05ah,0c3h,02ch,00eh,064h,0c3h,02ch,00eh,06eh,0c3h,02ch,00eh,078h,0c3h	;8306   ON KEY GOSUB50000,50010,50020,50030,50040,50050,50060,50070,50080,50090:
	defb 02ch,00eh,082h,0c3h,02ch,00eh,08ch,0c3h,02ch,00eh,096h,0c3h,02ch,00eh,0a0h,0c3h,02ch,00eh,0aah,0c3h,03ah	;831e
	defb 082h,04ah,0efh,012h,0d9h,00fh,00ah,03ah	;8333   FORJ=1TO10:
	defb 0cch,028h,04ah,029h,020h,095h,03ah	;833b   KEY(J) ON:
	defb 083h	;8342   NEXT
	defb 000h
l100_fin:

; La pantalla: numeros, lupa y tablas
l110:	defw l110_fin,110		;8344   110
	defb 082h,04ah,0efh,011h,0d9h,018h,03ah	;8348   FORJ=0TO7:
	defb 0d8h,00fh,016h,02ch,012h,0f1h,04ah,03ah	;834f   LOCATE22,1+J:
	defb 091h,0ffh,09bh,028h,04ah,029h,03bh,03ah	;8357   PRINTHEX$(J);:
	defb 083h,03ah	;835f   NEXT:
	defb 0d8h,012h,02ch,011h,03ah	;8361   LOCATE1,0:
	defb 091h,022h,04eh,04fh,02eh,020h,020h,048h,022h,03bh,0dbh,00fh,00dh,029h,03bh,022h,030h,020h,034h,020h,038h,020h,043h,022h	;8366   PRINT"NO.  H";TAB(13);"0 4 8 C";TAB(25);"X Y PC";
	defb 03bh,0dbh,00fh,019h,029h,03bh,022h,058h,020h,059h,020h,050h,043h,022h,03bh	;837e
	defb 000h
l110_fin:
l120:	defw l120_fin,120		;838e   120
	defb 04ah,0efh,0ddh,012h,028h,011h,029h,03ah	;8392   J=USR1(0):
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;839a   J=USR3(0):
	defb 04ah,0efh,0ddh,015h,028h,011h,029h	;83a2   J=USR4(0)
	defb 000h
l120_fin:
l140:	defw l140_fin,140		;83aa   140
	defb 08dh,00eh,010h,027h	;83ae   GOSUB10000
	defb 000h
l140_fin:

; STOP y los errores de disco
l150:	defw l150_fin,150		;83b3   150
	defb 095h,020h,090h,020h,08dh,020h,00eh,030h,0f2h,03ah	;83b7   ON STOP GOSUB 62000:
	defb 090h,020h,095h	;83c1   STOP ON
	defb 000h
l150_fin:
l160:	defw l160_fin,160		;83c5   160
	defb 095h,020h,0a6h,020h,089h,020h,00eh,024h,0f4h	;83c9   ON ERROR GOTO 62500
	defb 000h
l160_fin:

; Las teclas del menu
l170:	defw l170_fin,170		;83d3   170
	defb 042h,052h,024h,0efh,022h,031h,032h,033h,034h,035h,036h,037h,038h,039h,030h,022h,0f1h,0ffh,096h,028h,00fh,00ch,029h,0f1h	;83d7   BR$="1234567890"+CHR$(12)+"PM"
	defb 022h,050h,04dh,022h	;83ef
	defb 000h
l170_fin:

; El menu, de diez ordenes
l200:	defw l200_fin,200		;83f4   200
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;83f8   LOCATE12,10:
	defb 091h,022h,031h,02eh,02eh,045h,044h,049h,054h,020h,043h,048h,041h,04eh,047h,045h,022h,03ah	;83ff   PRINT"1..EDIT CHANGE":
	defb 0d8h,00fh,00ch,02ch,00fh,00bh,03ah	;8411   LOCATE12,11:
	defb 091h,022h,032h,02eh,02eh,044h,055h,04dh,050h,020h,043h,048h,041h,04eh,047h,045h,022h,03ah	;8418   PRINT"2..DUMP CHANGE":
	defb 0d8h,00fh,00ch,02ch,00fh,00ch,03ah	;842a   LOCATE12,12:
	defb 091h,022h,033h,02eh,02eh,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h,022h,03bh,03ah	;8431   PRINT"3..SPRITE SET";:
	defb 0d8h,00fh,00ch,02ch,00fh,00dh,03ah	;8443   LOCATE12,13:
	defb 091h,022h,034h,02eh,02eh,04dh,04fh,056h,049h,04eh,047h,022h	;844a   PRINT"4..MOVING"
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;8457   210
	defb 0d8h,00fh,00ch,02ch,00fh,00eh,03ah	;845b   LOCATE12,14:
	defb 091h,022h,035h,02eh,02eh,04dh,041h,047h,020h,04fh,04eh,02dh,04fh,046h,046h,022h,03ah	;8462   PRINT"5..MAG ON-OFF":
	defb 0d8h,00fh,00ch,02ch,00fh,00fh,03ah	;8473   LOCATE12,15:
	defb 091h,022h,036h,02eh,02eh,053h,041h,056h,045h,02ch,04ch,04fh,041h,044h,02ch,056h,045h,052h,049h,046h,059h,022h,03bh,03ah	;847a   PRINT"6..SAVE,LOAD,VERIFY";:
	defb 0d8h,00fh,00ch,02ch,00fh,010h,03ah	;8492   LOCATE12,16:
	defb 091h,022h,037h,02eh,02eh,050h,041h,054h,02eh,020h,043h,04fh,050h,059h,022h,03bh,03ah	;8499   PRINT"7..PAT. COPY";:
	defb 0d8h,00fh,00ch,02ch,00fh,011h,03ah	;84aa   LOCATE12,17:
	defb 091h,022h,038h,02eh,02eh,053h,048h,049h,046h,054h,02ch,04eh,045h,047h,02ch,052h,045h,056h,022h,03bh	;84b1   PRINT"8..SHIFT,NEG,REV";
	defb 000h
l210_fin:

; El menu
l220:	defw l220_fin,220		;84c6   220
	defb 0d8h,00fh,00ch,02ch,00fh,012h,03ah	;84ca   LOCATE12,18:
	defb 091h,022h,039h,02eh,02eh,044h,041h,054h,041h,020h,050h,055h,053h,048h,02ch,050h,04fh,050h,022h,03bh,03ah	;84d1   PRINT"9..DATA PUSH,POP";:
	defb 0d8h,00fh,00ch,02ch,00fh,013h,03ah	;84e6   LOCATE12,19:
	defb 091h,022h,030h,02eh,02eh,053h,043h,052h,045h,045h,04eh,020h,041h,047h,041h,049h,04eh,022h,03ah	;84ed   PRINT"0..SCREEN AGAIN":
	defb 03ah,08fh,0e6h,04ch,04fh,043h,041h,054h,045h,031h,032h,02ch,032h,030h,03ah,050h,052h,049h,04eh,054h,022h,050h,02eh,02eh	;8500   'LOCATE12,20:PRINT"P..PIXEL DATA IN":LOCATE12,21:PRINT"M..PIXEL DATA MAKE"
	defb 050h,049h,058h,045h,04ch,020h,044h,041h,054h,041h,020h,049h,04eh,022h,03ah,04ch,04fh,043h,041h,054h,045h,031h,032h,02ch	;8518
	defb 032h,031h,03ah,050h,052h,049h,04eh,054h,022h,04dh,02eh,02eh,050h,049h,058h,045h,04ch,020h,044h,041h,054h,041h,020h,04dh	;8530
	defb 041h,04bh,045h,022h	;8548
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;854d   230
	defb 0d8h,00fh,00dh,02ch,00fh,017h,03ah	;8551   LOCATE13,23:
	defb 091h,022h,050h,04ch,045h,041h,053h,045h,020h,04bh,045h,059h,020h,049h,04eh,020h,022h,03bh	;8558   PRINT"PLEASE KEY IN ";
	defb 000h
l230_fin:

; Espera una tecla y va a su orden
l290:	defw l290_fin,290		;856b   290
	defb 098h,052h,051h,02ch,04dh,044h	;856f   POKERQ,MD
	defb 000h
l290_fin:
l300:	defw l300_fin,300		;8576   300
	defb 049h,024h,0efh,0ech,03ah	;857a   I$=INKEY$:
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;857f   IFI$=""THEN
	defb 00eh,02ch,001h,020h	;8586   300 
	defb 03ah,0a1h,020h,049h,0efh,0e5h,028h,042h,052h,024h,02ch,049h,024h,029h,03ah	;858a   ELSE I=INSTR(BR$,I$):
	defb 08bh,049h,0efh,011h,0dah	;8599   IFI=0THEN
	defb 00eh,02ch,001h	;859e   300
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;85a2   310
	defb 098h,052h,051h,02ch,011h	;85a6   POKERQ,0
	defb 000h
l310_fin:

; A su orden
l320:	defw l320_fin,320		;85ac   320
	defb 095h,020h,049h,020h,089h,020h,00eh,0c2h,001h,02ch,00eh,0f4h,001h,02ch,00eh,026h,002h,02ch,00eh,08ah,002h,02ch,00eh,090h	;85b0   ON I GOTO 450,500,550,650,400,800,2000,1200,1400,100,420,1500,1600
	defb 001h,02ch,00eh,020h,003h,02ch,00eh,0d0h,007h,02ch,00eh,0b0h,004h,02ch,00eh,078h,005h,02ch,00eh,064h,000h,02ch,00eh,0a4h	;85c8
	defb 001h,02ch,00eh,0dch,005h,02ch,00eh,040h,006h	;85e0
	defb 000h
l320_fin:

; Borra el trozo del menu y vuelve
l350:	defw l350_fin,350		;85ea   350
	defb 08dh,00eh,0e8h,003h,03ah	;85ee   GOSUB1000:
	defb 089h,00eh,0c8h,000h	;85f3   GOTO200
	defb 000h
l350_fin:

; 5: sprites al doble; y borrar el dibujo que se edita
l400:	defw l400_fin,400		;85f8   400
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f8h,020h,012h,03ah	;85fc   VDP(1)=VDP(1)XOR 1:
	defb 04ah,0efh,013h,0f5h,028h,028h,0c8h,028h,012h,029h,0f6h,012h,029h,0f3h,013h,029h	;8609   J=2^((VDP(1)AND1)*2)
	defb 000h
l400_fin:
l410:	defw l410_fin,410		;861a   410
	defb 082h,04ah,030h,0efh,012h,0d9h,018h,03ah	;861e   FORJ0=1TO7:
	defb 04ah,031h,0efh,00ch,000h,01eh,0f1h,04ah,030h,0f3h,015h,03ah	;8626   J1=&H1E00+J0*4:
	defb 0c6h,04ah,031h,02ch,028h,0ffh,098h,028h,00ch,000h,01eh,029h,0f1h,028h,0ffh,098h,028h,04ah,031h,029h,0f2h,0ffh,098h,028h	;8632   VPOKEJ1,(VPEEK(&H1E00)+(VPEEK(J1)-VPEEK(&H1E00))*J/2)AND255:
	defb 00ch,000h,01eh,029h,029h,0f3h,04ah,0f4h,013h,029h,0f6h,00fh,0ffh,03ah	;864a
	defb 0c6h,04ah,031h,0f1h,012h,02ch,028h,0ffh,098h,028h,00ch,001h,01eh,029h,0f1h,028h,0ffh,098h,028h,04ah,031h,0f1h,012h,029h	;8658   VPOKEJ1+1,(VPEEK(&H1E01)+(VPEEK(J1+1)-VPEEK(&H1E01))*J/2)AND255:
	defb 0f2h,0ffh,098h,028h,00ch,001h,01eh,029h,029h,0f3h,04ah,0f4h,013h,029h,0f6h,00fh,0ffh,03ah	;8670
	defb 083h,03ah	;8682   NEXT:
	defb 04ah,0efh,0ddh,012h,028h,011h,029h,03ah	;8684   J=USR1(0):
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;868c   J=USR3(0):
	defb 089h,00eh,0c8h,000h	;8694   GOTO200
	defb 000h
l410_fin:
l420:	defw l420_fin,420		;8699   420
	defb 042h,043h,0efh,00ch,020h,000h,03ah	;869d   BC=&H20:
	defb 048h,04ch,0efh,0ffh,097h,028h,052h,051h,0f1h,012h,029h,0f3h,019h,0f1h,00ch,000h,038h,03ah	;86a4   HL=PEEK(RQ+1)*8+&H3800:
	defb 098h,052h,051h,0f1h,00fh,0ceh,02ch,011h,03ah	;86b6   POKERQ+206,0:
	defb 04ah,0efh,00ch,012h,0d0h,03ah	;86bf   J=&HD012:
	defb 08dh,00eh,04ch,004h,03ah	;86c5   GOSUB1100:
	defb 04ah,0efh,0ddh,012h,028h,011h,029h,03ah	;86ca   J=USR1(0):
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;86d2   J=USR3(0):
	defb 04ah,0efh,0ddh,015h,028h,011h,029h,03ah	;86da   J=USR4(0):
	defb 089h,00eh,0c8h,000h	;86e2   GOTO200
	defb 000h
l420_fin:

; 1: que dibujo se edita
l450:	defw l450_fin,450		;86e7   450
	defb 08dh,00eh,0e8h,003h,03ah	;86eb   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;86f0   LOCATE12,10:
	defb 049h,024h,0efh,022h,022h,03ah	;86f7   I$="":
	defb 085h,022h,04eh,045h,057h,020h,04eh,04fh,02eh,022h,03bh,049h,024h,03ah	;86fd   INPUT"NEW NO.";I$:
	defb 049h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,049h,024h,029h,03ah	;870b   I=VAL("&H"+I$):
	defb 08bh,020h,049h,024h,0efh,022h,022h,0dah	;8719   IF I$=""THEN
	defb 020h,049h,0efh,0ffh,097h,028h,052h,051h,0f1h,012h,029h	;8721    I=PEEK(RQ+1)
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;872d   460
	defb 049h,0efh,049h,020h,0f6h,020h,00ch,0fch,000h,03ah	;8731   I=I AND &HFC:
	defb 098h,020h,052h,051h,0f1h,012h,02ch,049h,03ah	;873b   POKE RQ+1,I:
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;8744   J=USR3(0):
	defb 089h,00eh,05eh,001h	;874c   GOTO350
	defb 000h
l460_fin:

; 2: que dibujos se ven en la tabla, con los cursores
l500:	defw l500_fin,500		;8751   500
	defb 08dh,00eh,0e8h,003h,03ah	;8755   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;875a   LOCATE12,10:
	defb 091h,022h,050h,04ch,045h,041h,053h,045h,020h,043h,055h,052h,053h,04fh,052h,020h,04bh,045h,059h,022h,03bh	;8761   PRINT"PLEASE CURSOR KEY";
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;8777   510
	defb 049h,024h,0efh,0ech,03ah	;877b   I$=INKEY$:
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;8780   IFI$=""THEN
	defb 00eh,0feh,001h	;8787   510
	defb 03ah,0a1h,08bh,049h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,0dah	;878a   ELSEIFI$=CHR$(13)THEN
	defb 00eh,05eh,001h	;8797   350
	defb 03ah,0a1h,08bh,049h,024h,0efh,0ffh,096h,028h,00fh,01eh,029h,0dah	;879a   ELSEIFI$=CHR$(30)THEN
	defb 098h,052h,051h,0f1h,013h,02ch,028h,0ffh,097h,028h,052h,051h,0f1h,013h,029h,0f2h,00fh,010h,029h,0f6h,00fh,0ffh,03ah	;87a7   POKERQ+2,(PEEK(RQ+2)-16)AND255:
	defb 04ah,0efh,0ddh,015h,028h,011h,029h,03ah	;87be   J=USR4(0):
	defb 089h,00eh,0feh,001h	;87c6   GOTO510
	defb 03ah,0a1h,08bh,049h,024h,0efh,0ffh,096h,028h,00fh,01fh,029h,0dah	;87ca   ELSEIFI$=CHR$(31)THEN
	defb 098h,052h,051h,0f1h,013h,02ch,028h,0ffh,097h,028h,052h,051h,0f1h,013h,029h,0f1h,00fh,010h,029h,0f6h,00fh,0ffh,03ah	;87d7   POKERQ+2,(PEEK(RQ+2)+16)AND255:
	defb 04ah,0efh,0ddh,015h,028h,011h,029h,03ah	;87ee   J=USR4(0):
	defb 089h,00eh,0feh,001h	;87f6   GOTO510
	defb 03ah,0a1h,00eh,0feh,001h	;87fa   ELSE510
	defb 000h
l510_fin:

; 3: pone un dibujo y un color a uno de los ocho sprites
l550:	defw l550_fin,550		;8800   550
	defb 08dh,00eh,0e8h,003h,03ah	;8804   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;8809   LOCATE12,10:
	defb 091h,022h,053h,045h,054h,020h,04eh,04fh,02eh,028h,030h,02dh,037h,029h,03fh,022h,03bh,03ah	;8810   PRINT"SET NO.(0-7)?";:
	defb 08dh,00eh,080h,002h,03ah	;8822   GOSUB640:
	defb 08bh,020h,049h,0efh,00fh,00ah,020h,0dah	;8827   IF I=10 THEN
	defb 020h,04ah,0efh,0ffh,097h,028h,052h,051h,0f1h,014h,029h,020h	;882f    J=PEEK(RQ+3) 
	defb 03ah,0a1h,020h,08bh,020h,049h,0eeh,018h,0dah	;883b   ELSE IF I>7THEN
	defb 00eh,05eh,001h,020h	;8844   350 
	defb 03ah,0a1h,020h,098h,052h,051h,0f1h,014h,02ch,049h,03ah	;8848   ELSE POKERQ+3,I:
	defb 04ah,0efh,049h,03ah	;8853   J=I:
	defb 08dh,00eh,010h,027h	;8857   GOSUB10000
	defb 000h
l550_fin:

; 3: pone un dibujo a un sprite y edita en la pantalla sus dieciseis colores de linea
l560:	defw l560_fin,560		;885c   560
	defb 0d8h,00fh,00ch,02ch,00fh,00bh,03ah	;8860   LOCATE12,11:
	defb 049h,024h,0efh,022h,022h,03ah	;8867   I$="":
	defb 085h,022h,050h,041h,054h,02eh,04eh,04fh,02eh,022h,03bh,049h,024h,03ah	;886d   INPUT"PAT.NO.";I$:
	defb 049h,0efh,0ffh,094h,028h,022h,026h,068h,022h,0f1h,049h,024h,029h,03ah	;887b   I=VAL("&h"+I$):
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;8889   IFI$=""THEN
	defb 00eh,03ah,002h,020h	;8890   570 
	defb 03ah,0a1h,020h,049h,0efh,049h,020h,0f6h,020h,00ch,0fch,000h,03ah	;8894   ELSE I=I AND &HFC:
	defb 0c6h,020h,0c9h,028h,019h,029h,0f1h,04ah,0f3h,015h,0f1h,013h,02ch,049h,03ah	;88a1   VPOKE BASE(8)+J*4+2,I:
	defb 0d8h,00fh,01ch,02ch,012h,0f1h,04ah,03ah	;88b0   LOCATE28,1+J:
	defb 091h,0ffh,082h,028h,022h,030h,022h,0f1h,0ffh,09bh,028h,049h,029h,02ch,013h,029h,03bh	;88b8   PRINTRIGHT$("0"+HEX$(I),2);
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;88ca   570
	defb 08dh,00eh,0e8h,003h,03ah	;88ce   GOSUB1000:
	defb 082h,04ah,030h,0efh,011h,0d9h,014h,03ah	;88d3   FORJ0=0TO3:
	defb 0d8h,00fh,00ch,02ch,01ah,0f1h,04ah,030h,03ah	;88db   LOCATE12,9+J0:
	defb 082h,04ah,031h,0efh,011h,0d9h,014h,03ah	;88e4   FORJ1=0TO3:
	defb 091h,0ffh,082h,028h,022h,030h,022h,0f1h,0ffh,09bh,028h,0ffh,098h,028h,00ch,000h,01ch,0f1h,04ah,0f3h,00fh,010h,0f1h,04ah	;88ec   PRINTRIGHT$("0"+HEX$(VPEEK(&H1C00+J*16+J0*4+J1)),2);" ";:
	defb 030h,0f3h,015h,0f1h,04ah,031h,029h,029h,02ch,013h,029h,03bh,022h,020h,022h,03bh,03ah	;8904
	defb 083h,03ah	;8915   NEXT:
	defb 083h,03ah	;8917   NEXT:
	defb 0d8h,020h,00fh,00dh,02ch,00fh,00eh,03ah	;8919   LOCATE 13,14:
	defb 091h,022h,052h,045h,054h,055h,052h,04eh,020h,043h,04fh,04ch,04fh,052h,020h,053h,045h,054h,022h,03bh,03ah	;8921   PRINT"RETURN COLOR SET";:
	defb 0d8h,00fh,00ch,02ch,01ah	;8936   LOCATE12,9
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;893c   580
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;8940   I$=INPUT$(1):
	defb 049h,0efh,0ffh,095h,028h,049h,024h,029h,03ah	;8949   I=ASC(I$):
	defb 08bh,049h,0f0h,00fh,01ch,0dah	;8952   IFI<28THEN
	defb 08bh,049h,0efh,00fh,00dh,0dah	;8958   IFI=13THEN
	defb 00eh,04eh,002h	;895e   590
	defb 03ah,0a1h,00eh,044h,002h,020h	;8961   ELSE580 
	defb 03ah,0a1h,020h,091h,049h,024h,03bh,03ah	;8967   ELSE PRINTI$;:
	defb 04ah,030h,0efh,0ffh,091h,028h,011h,029h,0f2h,01ah,03ah	;896f   J0=POS(0)-9:
	defb 04ah,031h,0efh,0e8h,0f2h,01ah,03ah	;897a   J1=CSRLIN-9:
	defb 04ah,032h,0efh,028h,04ah,030h,0fbh,014h,029h,03ah	;8981   J2=(J0MOD3):
	defb 08bh,04ah,032h,0efh,012h,0f6h,049h,0efh,00fh,01ch,0dah	;898b   IFJ2=1ANDI=28THEN
	defb 04ah,030h,0efh,04ah,030h,0f1h,013h,03ah	;8996   J0=J0+2:
	defb 089h,00eh,046h,002h	;899e   GOTO582
	defb 03ah,0a1h,08bh,04ah,032h,0efh,013h,0dah	;89a2   ELSEIFJ2=2THEN
	defb 08bh,049h,0efh,00fh,01dh,0dah	;89aa   IFI=29THEN
	defb 04ah,030h,0efh,04ah,030h,0f2h,013h,03ah	;89b0   J0=J0-2:
	defb 08bh,04ah,030h,0f0h,014h,0dah	;89b8   IFJ0<3THEN
	defb 04ah,030h,0efh,00fh,00dh,03ah	;89be   J0=13:
	defb 04ah,031h,0efh,04ah,031h,0f2h,012h,0f2h,028h,04ah,031h,0f0h,012h,029h	;89c4   J1=J1-1-(J1<1)
	defb 03ah,0a1h,00eh,048h,002h	;89d2   ELSE584
	defb 03ah,0a1h,04ah,030h,0efh,04ah,030h,0f1h,012h,03ah	;89d7   ELSEJ0=J0+1:
	defb 089h,00eh,046h,002h	;89e1   GOTO582
	defb 03ah,0a1h,00eh,044h,002h	;89e5   ELSE580
	defb 000h
l580_fin:

; Guarda los colores
l582:	defw l582_fin,582		;89eb   582
	defb 08bh,04ah,030h,0eeh,00fh,00dh,0dah	;89ef   IFJ0>13THEN
	defb 04ah,030h,0efh,014h,03ah	;89f6   J0=3:
	defb 04ah,031h,0efh,04ah,031h,0f1h,012h,0f1h,028h,04ah,031h,0eeh,013h,029h	;89fb   J1=J1+1+(J1>2)
	defb 000h
l582_fin:
l584:	defw l584_fin,584		;8a0a   584
	defb 0d8h,04ah,030h,0f1h,01ah,02ch,04ah,031h,0f1h,01ah,03ah	;8a0e   LOCATEJ0+9,J1+9:
	defb 089h,00eh,044h,002h	;8a19   GOTO580
	defb 000h
l584_fin:
l590:	defw l590_fin,590		;8a1e   590
	defb 082h,04ah,030h,0efh,011h,0d9h,014h,03ah	;8a22   FORJ0=0TO3:
	defb 04ah,032h,0efh,0c9h,028h,016h,029h,0f1h,028h,01ah,0f1h,04ah,030h,029h,0f3h,00fh,020h,0f1h,00fh,00ch,03ah	;8a2a   J2=BASE(5)+(9+J0)*32+12:
	defb 082h,04ah,031h,0efh,011h,0d9h,014h,03ah	;8a3f   FORJ1=0TO3:
	defb 04ah,033h,0efh,04ah,032h,0f1h,04ah,031h,0f3h,014h,03ah	;8a47   J3=J2+J1*3:
	defb 0c6h,04ah,033h,0f1h,013h,02ch,0ffh,095h,028h,022h,02ah,022h,029h,03ah	;8a52   VPOKEJ3+2,ASC("*"):
	defb 04ah,033h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,096h,028h,0ffh,098h,028h,04ah,033h,029h,029h,0f1h,0ffh,096h	;8a60   J3=VAL("&H"+CHR$(VPEEK(J3))+CHR$(VPEEK(J3+1)))
	defb 028h,0ffh,098h,028h,04ah,033h,0f1h,012h,029h,029h,029h	;8a78
	defb 000h
l590_fin:
l595:	defw l595_fin,595		;8a84   595
	defb 0c6h,00ch,000h,01ch,0f1h,04ah,0f3h,00fh,010h,0f1h,04ah,030h,0f3h,015h,0f1h,04ah,031h,02ch,04ah,033h,03ah	;8a88   VPOKE&H1C00+J*16+J0*4+J1,J3:
	defb 083h,03ah	;8a9d   NEXT:
	defb 083h	;8a9f   NEXT
	defb 000h
l595_fin:
l600:	defw l600_fin,600		;8aa1   600
	defb 08dh,00eh,0e8h,003h,03ah	;8aa5   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00dh,03ah	;8aaa   LOCATE12,13:
	defb 091h,022h,052h,045h,054h,055h,052h,04eh,020h,054h,048h,045h,04eh,020h,045h,04eh,044h,022h,03ah	;8ab1   PRINT"RETURN THEN END":
	defb 098h,052h,051h,02ch,015h,0f1h,028h,04dh,044h,0f6h,013h,029h,03ah	;8ac4   POKERQ,4+(MDAND2):
	defb 049h,030h,024h,0efh,022h,031h,032h,033h,034h,035h,036h,037h,038h,039h,041h,042h,043h,044h,045h,046h,022h,0f1h,0ffh,096h	;8ad1   I0$="123456789ABCDEF"+CHR$(24)+CHR$(27)+CHR$(13)
	defb 028h,00fh,018h,029h,0f1h,0ffh,096h,028h,00fh,01bh,029h,0f1h,0ffh,096h,028h,00fh,00dh,029h	;8ae9
	defb 000h
l600_fin:

; Las teclas 1 a F, sobre la lupa
l610:	defw l610_fin,610		;8afc   610
	defb 049h,024h,0efh,0ech,03ah	;8b00   I$=INKEY$:
	defb 049h,0efh,0e5h,028h,049h,030h,024h,02ch,049h,024h,029h,03ah	;8b05   I=INSTR(I0$,I$):
	defb 08bh,049h,0efh,011h,0f7h,049h,024h,0efh,022h,022h,0dah	;8b11   IFI=0ORI$=""THEN
	defb 00eh,062h,002h	;8b1c   610
	defb 03ah,0a1h,08bh,049h,0efh,00fh,010h,0dah	;8b1f   ELSEIFI=16THEN
	defb 098h,052h,051h,0f1h,014h,02ch,0ffh,097h,028h,052h,051h,0f1h,014h,029h,0f1h,012h,0f6h,018h,03ah	;8b27   POKERQ+3,PEEK(RQ+3)+1AND7:
	defb 08dh,00eh,010h,027h,03ah	;8b3a   GOSUB10000:
	defb 089h,00eh,062h,002h	;8b3f   GOTO610
	defb 03ah,0a1h,08bh,049h,0efh,00fh,011h,0dah	;8b43   ELSEIFI=17THEN
	defb 098h,052h,051h,02ch,011h,03ah	;8b4b   POKERQ,0:
	defb 04ah,0efh,0ffh,097h,028h,052h,051h,0f1h,014h,029h,03ah	;8b51   J=PEEK(RQ+3):
	defb 089h,00eh,03ah,002h	;8b5c   GOTO570
	defb 03ah,0a1h,08bh,049h,0f0h,00fh,010h,0dah	;8b60   ELSEIFI<16THEN
	defb 0bdh,02ch,02ch,049h,03ah	;8b68   COLOR,,I:
	defb 089h,00eh,062h,002h	;8b6d   GOTO610
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;8b72   620
	defb 098h,052h,051h,02ch,011h,03ah	;8b76   POKERQ,0:
	defb 089h,00eh,05eh,001h	;8b7c   GOTO350
	defb 000h
l620_fin:

; Lee una cifra
l640:	defw l640_fin,640		;8b81   640
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;8b85   I$=INPUT$(1):
	defb 049h,0efh,0e5h,028h,022h,030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,022h,0f1h,0ffh,096h,028h,00fh,00dh,029h,02ch	;8b8e   I=INSTR("0123456789"+CHR$(13),I$):
	defb 049h,024h,029h,03ah	;8ba6
	defb 08bh,049h,0efh,011h,0dah	;8baa   IFI=0THEN
	defb 00eh,080h,002h,020h	;8baf   640 
	defb 03ah,0a1h,020h,091h,049h,024h,03bh,03ah	;8bb3   ELSE PRINTI$;:
	defb 049h,0efh,049h,0f2h,012h,03ah	;8bbb   I=I-1:
	defb 08eh	;8bc1   RETURN
	defb 000h
l640_fin:

; 4: los sprites en movimiento; se pueden guardar en MOVING.TAB
l650:	defw l650_fin,650		;8bc3   650
	defb 08dh,00eh,0e8h,003h,03ah	;8bc7   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;8bcc   LOCATE12,10:
	defb 091h,022h,04dh,04fh,056h,049h,04eh,047h,020h,022h,03bh,03ah	;8bd3   PRINT"MOVING ";:
	defb 08dh,00eh,0deh,003h,03ah	;8bdf   GOSUB990:
	defb 08bh,049h,0efh,011h,0dah	;8be4   IFI=0THEN
	defb 04ah,0efh,0e5h,028h,022h,053h,073h,04ch,06ch,022h,02ch,049h,024h,029h,03ah	;8be9   J=INSTR("SsLl",I$):
	defb 08bh,04ah,0efh,011h,0dah	;8bf8   IFJ=0THEN
	defb 00eh,094h,002h,020h	;8bfd   660 
	defb 03ah,0a1h,020h,091h,049h,024h,03bh,03ah	;8c01   ELSE PRINTI$;:
	defb 08bh,04ah,0f0h,014h,0dah	;8c09   IFJ<3THEN
	defb 08dh,00eh,01ah,004h,03ah	;8c0e   GOSUB1050:
	defb 0d0h,020h,022h,04dh,04fh,056h,049h,04eh,047h,02eh,054h,041h,042h,022h,02ch,00ch,000h,0c8h,02ch,00ch,02fh,0cah,03ah	;8c13   BSAVE "MOVING.TAB",&HC800,&HCA2F:
	defb 089h,00eh,05eh,001h,020h	;8c2a   GOTO350 
	defb 03ah,0a1h,020h,08dh,00eh,02eh,004h,03ah	;8c2f   ELSE GOSUB1070:
	defb 0cfh,022h,04dh,04fh,056h,049h,04eh,047h,02eh,054h,041h,042h,022h,03ah	;8c37   BLOAD"MOVING.TAB":
	defb 08dh,00eh,024h,004h,03ah	;8c45   GOSUB1060:
	defb 089h,00eh,0e4h,002h	;8c4a   GOTO740
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;8c4f   660
	defb 08bh,049h,0eeh,013h,020h,0dah	;8c53   IFI>2 THEN
	defb 020h,04dh,044h,0efh,04dh,044h,020h,0f7h,020h,013h,020h	;8c59    MD=MD OR 2 
	defb 03ah,0a1h,08bh,049h,0eeh,011h,0dah	;8c64   ELSEIFI>0THEN
	defb 020h,04dh,044h,0efh,04dh,044h,020h,0f6h,020h,00ch,0fdh,000h,03ah	;8c6b    MD=MD AND &HFD:
	defb 089h,00eh,05eh,001h	;8c78   GOTO350
	defb 000h
l660_fin:

; La lista de dibujos por los que pasa cada sprite, y a que velocidad
l670:	defw l670_fin,670		;8c7d   670
	defb 0d8h,00fh,00ch,02ch,00fh,00bh,03ah	;8c81   LOCATE12,11:
	defb 091h,022h,053h,045h,054h,020h,04eh,04fh,02eh,028h,030h,02dh,038h,029h,03fh,022h,03bh,03ah	;8c88   PRINT"SET NO.(0-8)?";:
	defb 0d8h,00fh,00dh,02ch,00fh,00ch,03ah	;8c9a   LOCATE13,12:
	defb 091h,022h,028h,038h,020h,054h,048h,045h,04eh,020h,041h,04ch,04ch,029h,022h,03bh,03ah	;8ca1   PRINT"(8 THEN ALL)";:
	defb 08dh,00eh,080h,002h,03ah	;8cb2   GOSUB640:
	defb 053h,04eh,0efh,049h,03ah	;8cb7   SN=I:
	defb 08bh,020h,049h,0efh,019h,020h,0f7h,020h,049h,0efh,00fh,00ah,020h,0dah	;8cbc   IF I=8 OR I=10 THEN
	defb 020h,04ah,0efh,0ffh,097h,028h,052h,051h,0f1h,014h,029h,020h	;8cca    J=PEEK(RQ+3) 
	defb 03ah,0a1h,020h,08bh,020h,049h,0eeh,019h,020h,0dah	;8cd6   ELSE IF I>8 THEN
	defb 00eh,0e4h,002h,020h	;8ce0   740 
	defb 03ah,0a1h,020h,098h,052h,051h,0f1h,014h,02ch,049h,03ah	;8ce4   ELSE POKERQ+3,I:
	defb 04ah,0efh,049h,03ah	;8cef   J=I:
	defb 08dh,00eh,010h,027h	;8cf3   GOSUB10000
	defb 000h
l670_fin:
l680:	defw l680_fin,680		;8cf8   680
	defb 0d8h,00fh,00ch,02ch,00fh,00dh,03ah	;8cfc   LOCATE12,13:
	defb 091h,022h,053h,050h,045h,045h,044h,020h,028h,030h,02dh,046h,046h,029h,022h,03bh,03ah	;8d03   PRINT"SPEED (0-FF)";:
	defb 0d8h,00fh,00dh,02ch,00fh,00eh,03ah	;8d14   LOCATE13,14:
	defb 091h,022h,028h,04eh,04fh,057h,020h,022h,03bh,0ffh,082h,028h,022h,030h,022h,0f1h,0ffh,09bh,028h,0ffh,097h,028h,052h,051h	;8d1b   PRINT"(NOW ";RIGHT$("0"+HEX$(PEEK(RQ+160+J)),2);")";:
	defb 0f1h,00fh,0a0h,0f1h,04ah,029h,029h,02ch,013h,029h,03bh,022h,029h,022h,03bh,03ah	;8d33
	defb 049h,024h,0efh,022h,022h,03ah	;8d43   I$="":
	defb 085h,049h,024h,03ah	;8d49   INPUTI$:
	defb 049h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,049h,024h,029h,03ah	;8d4d   I=VAL("&H"+I$):
	defb 08bh,049h,024h,0eeh,022h,022h,0dah	;8d5b   IFI$>""THEN
	defb 020h,08bh,020h,053h,04eh,0f0h,0eeh,019h,0dah	;8d62    IF SN<>8THEN
	defb 020h,098h,020h,052h,051h,0f1h,00fh,0a0h,0f1h,04ah,02ch,049h,020h	;8d6b    POKE RQ+160+J,I 
	defb 03ah,0a1h,020h,082h,04ah,0efh,011h,0d9h,018h,03ah	;8d78   ELSE FORJ=0TO7:
	defb 098h,052h,051h,0f1h,00fh,0a0h,0f1h,04ah,02ch,049h,03ah	;8d82   POKERQ+160+J,I:
	defb 083h	;8d8d   NEXT
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;8d8f   690
	defb 08bh,020h,053h,04eh,0efh,019h,0dah	;8d93   IF SN=8THEN
	defb 00eh,0e4h,002h,020h	;8d9a   740 
	defb 03ah,0a1h,020h,08dh,00eh,0e8h,003h,03ah	;8d9e   ELSE GOSUB1000:
	defb 082h,04ah,030h,0efh,011h,0d9h,014h,03ah	;8da6   FORJ0=0TO3:
	defb 0d8h,00fh,00ch,02ch,01ah,0f1h,04ah,030h,03ah	;8dae   LOCATE12,9+J0:
	defb 082h,04ah,031h,0efh,011h,0d9h,014h,03ah	;8db7   FORJ1=0TO3:
	defb 091h,0ffh,082h,028h,022h,030h,022h,0f1h,0ffh,09bh,028h,0ffh,097h,028h,052h,051h,0f1h,00fh,020h,0f1h,04ah,0f3h,00fh,010h	;8dbf   PRINTRIGHT$("0"+HEX$(PEEK(RQ+32+J*16+J0*4+J1)),2);" ";:
	defb 0f1h,04ah,030h,0f3h,015h,0f1h,04ah,031h,029h,029h,02ch,013h,029h,03bh,022h,020h,022h,03bh,03ah	;8dd7
	defb 083h,03ah	;8dea   NEXT:
	defb 083h	;8dec   NEXT
	defb 000h
l690_fin:
l700:	defw l700_fin,700		;8dee   700
	defb 0d8h,020h,00fh,00dh,02ch,00fh,00eh,03ah	;8df2   LOCATE 13,14:
	defb 091h,022h,052h,045h,054h,055h,052h,04eh,020h,054h,048h,045h,04eh,020h,045h,04eh,044h,022h,03bh,03ah	;8dfa   PRINT"RETURN THEN END";:
	defb 0d8h,00fh,00ch,02ch,01ah	;8e0e   LOCATE12,9
	defb 000h
l700_fin:

; Edita la lista en la pantalla y la guarda en las variables del codigo
l710:	defw l710_fin,710		;8e14   710
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;8e18   I$=INPUT$(1):
	defb 049h,0efh,0ffh,095h,028h,049h,024h,029h,03ah	;8e21   I=ASC(I$):
	defb 08bh,049h,0f0h,00fh,01ch,0dah	;8e2a   IFI<28THEN
	defb 08bh,049h,0efh,00fh,00dh,0dah	;8e30   IFI=13THEN
	defb 00eh,0d0h,002h	;8e36   720
	defb 03ah,0a1h,00eh,0c6h,002h,020h	;8e39   ELSE710 
	defb 03ah,0a1h,020h,091h,049h,024h,03bh,03ah	;8e3f   ELSE PRINTI$;:
	defb 04ah,030h,0efh,0ffh,091h,028h,011h,029h,0f2h,01ah,03ah	;8e47   J0=POS(0)-9:
	defb 04ah,031h,0efh,0e8h,0f2h,01ah,03ah	;8e52   J1=CSRLIN-9:
	defb 04ah,032h,0efh,028h,04ah,030h,0fbh,014h,029h,03ah	;8e59   J2=(J0MOD3):
	defb 08bh,04ah,032h,0efh,012h,0f6h,049h,0efh,00fh,01ch,0dah	;8e63   IFJ2=1ANDI=28THEN
	defb 04ah,030h,0efh,04ah,030h,0f1h,013h,03ah	;8e6e   J0=J0+2:
	defb 089h,00eh,0c8h,002h	;8e76   GOTO712
	defb 03ah,0a1h,08bh,04ah,032h,0efh,013h,0dah	;8e7a   ELSEIFJ2=2THEN
	defb 08bh,049h,0efh,00fh,01dh,0dah	;8e82   IFI=29THEN
	defb 04ah,030h,0efh,04ah,030h,0f2h,013h,03ah	;8e88   J0=J0-2:
	defb 08bh,04ah,030h,0f0h,014h,0dah	;8e90   IFJ0<3THEN
	defb 04ah,030h,0efh,00fh,00dh,03ah	;8e96   J0=13:
	defb 04ah,031h,0efh,04ah,031h,0f2h,012h,0f2h,028h,04ah,031h,0f0h,012h,029h	;8e9c   J1=J1-1-(J1<1)
	defb 03ah,0a1h,00eh,0cch,002h	;8eaa   ELSE716
	defb 03ah,0a1h,04ah,030h,0efh,04ah,030h,0f1h,012h,03ah	;8eaf   ELSEJ0=J0+1:
	defb 089h,00eh,0c8h,002h	;8eb9   GOTO712
	defb 03ah,0a1h,00eh,0c6h,002h	;8ebd   ELSE710
	defb 000h
l710_fin:
l712:	defw l712_fin,712		;8ec3   712
	defb 08bh,04ah,030h,0eeh,00fh,00dh,0dah	;8ec7   IFJ0>13THEN
	defb 04ah,030h,0efh,014h,03ah	;8ece   J0=3:
	defb 04ah,031h,0efh,04ah,031h,0f1h,012h,0f1h,028h,04ah,031h,0eeh,013h,029h	;8ed3   J1=J1+1+(J1>2)
	defb 000h
l712_fin:
l716:	defw l716_fin,716		;8ee2   716
	defb 0d8h,04ah,030h,0f1h,01ah,02ch,04ah,031h,0f1h,01ah,03ah	;8ee6   LOCATEJ0+9,J1+9:
	defb 089h,00eh,0c6h,002h	;8ef1   GOTO710
	defb 000h
l716_fin:
l720:	defw l720_fin,720		;8ef6   720
	defb 082h,04ah,030h,0efh,011h,0d9h,014h,03ah	;8efa   FORJ0=0TO3:
	defb 04ah,032h,0efh,0c9h,028h,016h,029h,0f1h,028h,01ah,0f1h,04ah,030h,029h,0f3h,00fh,020h,0f1h,00fh,00ch,03ah	;8f02   J2=BASE(5)+(9+J0)*32+12:
	defb 082h,04ah,031h,0efh,011h,0d9h,014h,03ah	;8f17   FORJ1=0TO3:
	defb 04ah,033h,0efh,04ah,032h,0f1h,04ah,031h,0f3h,014h,03ah	;8f1f   J3=J2+J1*3:
	defb 0c6h,04ah,033h,0f1h,013h,02ch,0ffh,095h,028h,022h,02ah,022h,029h,03ah	;8f2a   VPOKEJ3+2,ASC("*"):
	defb 04ah,033h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,096h,028h,0ffh,098h,028h,04ah,033h,029h,029h,0f1h,0ffh,096h	;8f38   J3=VAL("&H"+CHR$(VPEEK(J3))+CHR$(VPEEK(J3+1))):
	defb 028h,0ffh,098h,028h,04ah,033h,0f1h,012h,029h,029h,029h,03ah	;8f50
	defb 08bh,04ah,033h,0f0h,0eeh,00fh,0ffh,0dah	;8f5c   IFJ3<>255THEN
	defb 04ah,033h,0efh,04ah,033h,0f6h,00ch,0fch,000h	;8f64   J3=J3AND&HFC
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;8f6e   730
	defb 098h,052h,051h,0f1h,00fh,020h,0f1h,04ah,0f3h,00fh,010h,0f1h,04ah,030h,0f3h,015h,0f1h,04ah,031h,02ch,04ah,033h,03ah	;8f72   POKERQ+32+J*16+J0*4+J1,J3:
	defb 083h,03ah	;8f89   NEXT:
	defb 083h	;8f8b   NEXT
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;8f8d   740
	defb 082h,04ah,0efh,011h,0d9h,018h,03ah	;8f91   FORJ=0TO7:
	defb 098h,052h,051h,0f1h,00fh,0a8h,0f1h,04ah,02ch,011h,03ah	;8f98   POKERQ+168+J,0:
	defb 098h,052h,051h,0f1h,00fh,0b0h,0f1h,04ah,02ch,00fh,0ffh,03ah	;8fa3   POKERQ+176+J,255:
	defb 083h,03ah	;8faf   NEXT:
	defb 089h,00eh,05eh,001h	;8fb1   GOTO350
	defb 000h
l740_fin:

; 6: guardar, cargar, comparar o directorio
l800:	defw l800_fin,800		;8fb6   800
	defb 08dh,00eh,0e8h,003h,03ah	;8fba   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah	;8fbf   LOCATE12,10
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;8fc6   810
	defb 0d8h,00fh,00ch,02ch,00fh,00ch,03ah	;8fca   LOCATE12,12:
	defb 091h,022h,053h,041h,056h,045h,03ah,04ch,04fh,041h,044h,022h,03bh,03ah	;8fd1   PRINT"SAVE:LOAD";:
	defb 0d8h,00fh,00ch,02ch,00fh,00bh,03ah	;8fdf   LOCATE12,11:
	defb 091h,022h,044h,049h,052h,020h,028h,041h,02fh,042h,029h,022h,03bh	;8fe6   PRINT"DIR (A/B)";
	defb 000h
l810_fin:
l820:	defw l820_fin,820		;8ff4   820
	defb 0d8h,00fh,00ch,02ch,00fh,00dh,03ah	;8ff8   LOCATE12,13:
	defb 091h,022h,056h,045h,052h,049h,046h,059h,020h,028h,053h,02fh,04ch,02fh,056h,029h,022h,03bh,03ah	;8fff   PRINT"VERIFY (S/L/V)";:
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;9012   I$=INPUT$(1):
	defb 049h,0efh,0e5h,028h,022h,053h,073h,04ch,06ch,056h,076h,041h,061h,042h,062h,022h,02ch,049h,024h,029h,03ah	;901b   I=INSTR("SsLlVvAaBb",I$):
	defb 08bh,049h,0efh,011h,0dah	;9030   IFI=0THEN
	defb 00eh,05eh,001h,020h	;9035   350 
	defb 03ah,0a1h,020h,091h,049h,024h,03bh,03ah	;9039   ELSE PRINTI$;:
	defb 054h,04dh,0efh,0ffh,085h,028h,028h,049h,0f1h,012h,029h,0f4h,013h,029h,03ah	;9041   TM=INT((I+1)/2):
	defb 095h,020h,054h,04dh,020h,089h,020h,00eh,052h,003h,02ch,00eh,084h,003h,02ch,00eh,084h,003h	;9050   ON TM GOTO 850,900,900
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;9063   830
	defb 08dh,00eh,0e8h,003h,03ah	;9067   GOSUB1000:
	defb 053h,055h,0efh,01ah,03ah	;906c   SU=9:
	defb 053h,04ch,0efh,00fh,00ch,03ah	;9071   SL=12:
	defb 053h,044h,0efh,00fh,017h,03ah	;9077   SD=23:
	defb 053h,052h,0efh,00fh,01eh,03ah	;907d   SR=30:
	defb 08dh,00eh,000h,0fah,03ah	;9083   GOSUB64000:
	defb 0b7h,020h,049h,024h,0f1h,022h,03ah,02ah,02eh,041h,054h,052h,022h,03ah	;9088   FILES I$+":*.ATR":
	defb 091h,0ffh,0a6h,028h,054h,04dh,0f2h,015h,029h,03bh,022h,046h,052h,045h,045h,022h,03ah	;9096   PRINTDSKF(TM-4);"FREE":
	defb 091h,022h,041h,04eh,059h,020h,04bh,045h,059h,020h,054h,048h,045h,04eh,020h,045h,04eh,044h,022h,03bh	;90a7   PRINT"ANY KEY THEN END";
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;90bc   840
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;90c0   I$=INPUT$(1):
	defb 053h,055h,0efh,011h,03ah	;90c9   SU=0:
	defb 053h,044h,0efh,00fh,017h,03ah	;90ce   SD=23:
	defb 053h,04ch,0efh,011h,03ah	;90d4   SL=0:
	defb 053h,052h,0efh,00fh,01fh,03ah	;90d9   SR=31:
	defb 08dh,00eh,000h,0fah,03ah	;90df   GOSUB64000:
	defb 089h,00eh,05eh,001h	;90e4   GOTO350
	defb 000h
l840_fin:

; Guarda los dibujos en un .SPR y lo demas en un .ATR
l850:	defw l850_fin,850		;90e9   850
	defb 042h,043h,0efh,00ch,000h,008h,03ah	;90ed   BC=&H800:
	defb 044h,045h,0efh,00ch,000h,0c8h,03ah	;90f4   DE=&HC800:
	defb 048h,04ch,0efh,00ch,000h,038h,03ah	;90fb   HL=&H3800:
	defb 04ah,0efh,00ch,00eh,0d0h,03ah	;9102   J=&HD00E:
	defb 08dh,00eh,04ch,004h	;9108   GOSUB1100
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;910d   860
	defb 0d8h,00fh,00ch,02ch,00fh,00eh,03ah	;9111   LOCATE12,14:
	defb 091h,022h,046h,049h,04ch,045h,020h,04eh,041h,04dh,045h,020h,028h,04dh,041h,058h,020h,038h,029h,022h,03bh,03ah	;9118   PRINT"FILE NAME (MAX 8)";:
	defb 0d8h,00fh,00ch,02ch,00fh,00fh,03ah	;912e   LOCATE12,15:
	defb 046h,049h,024h,0efh,022h,022h,03ah	;9135   FI$="":
	defb 085h,020h,046h,049h,024h,03ah	;913c   INPUT FI$:
	defb 08bh,046h,049h,024h,0efh,022h,022h,0dah	;9142   IFFI$=""THEN
	defb 00eh,05eh,001h	;914a   350
	defb 03ah,0a1h,044h,04dh,0efh,0e5h,028h,046h,049h,024h,02ch,022h,02eh,041h,022h,029h,03ah	;914d   ELSEDM=INSTR(FI$,".A"):
	defb 08bh,044h,04dh,0eeh,011h,0dah	;915e   IFDM>0THEN
	defb 046h,049h,024h,0efh,0ffh,081h,028h,046h,049h,024h,02ch,044h,04dh,0f2h,012h,029h	;9164   FI$=LEFT$(FI$,DM-1)
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;9175   870
	defb 0d8h,00fh,00ch,02ch,00fh,010h,03ah	;9179   LOCATE12,16:
	defb 08dh,00eh,0d4h,003h,03ah	;9180   GOSUB980:
	defb 0d8h,00fh,00ch,02ch,00fh,011h,03ah	;9185   LOCATE12,17:
	defb 08dh,00eh,0deh,003h,03ah	;918c   GOSUB990:
	defb 08bh,049h,0f0h,014h,0dah	;9191   IFI<3THEN
	defb 00eh,05eh,001h,020h	;9196   350 
	defb 03ah,0a1h,020h,08bh,044h,04dh,0efh,011h,0dah	;919a   ELSE IFDM=0THEN
	defb 020h,0d0h,020h,046h,049h,024h,0f1h,022h,02eh,053h,050h,052h,022h,02ch,00ch,000h,0c8h,02ch,00ch,0ffh,0cfh	;91a3    BSAVE FI$+".SPR",&HC800,&HCFFF
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;91b9   880
	defb 08dh,00eh,01ah,004h,03ah	;91bd   GOSUB1050:
	defb 0d0h,020h,046h,049h,024h,0f1h,022h,02eh,041h,054h,052h,022h,02ch,00ch,000h,0c8h,02ch,00ch,02fh,0cah,03ah	;91c2   BSAVE FI$+".ATR",&HC800,&HCA2F:
	defb 0d8h,00fh,00ch,02ch,00fh,012h,03ah	;91d7   LOCATE12,18:
	defb 091h,022h,043h,04fh,04dh,050h,04ch,045h,054h,045h,022h	;91de   PRINT"COMPLETE"
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;91ea   890
	defb 0d8h,00fh,00ch,02ch,00fh,013h,03ah	;91ee   LOCATE12,19:
	defb 091h,022h,041h,04eh,059h,020h,04bh,045h,059h,020h,054h,048h,045h,04eh,020h,045h,04eh,044h,022h,03bh,03ah	;91f5   PRINT"ANY KEY THEN END";:
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;920a   I$=INPUT$(1):
	defb 089h,00eh,05eh,001h	;9213   GOTO350
	defb 000h
l890_fin:

; Carga o compara
l900:	defw l900_fin,900		;9218   900
	defb 0d8h,00fh,00ch,02ch,00fh,00eh,03ah	;921c   LOCATE12,14:
	defb 091h,022h,046h,049h,04ch,045h,020h,04eh,041h,04dh,045h,020h,028h,04dh,041h,058h,020h,038h,029h,022h,03bh,03ah	;9223   PRINT"FILE NAME (MAX 8)";:
	defb 046h,049h,024h,0efh,022h,022h,03ah	;9239   FI$="":
	defb 0d8h,00fh,00ch,02ch,00fh,00fh,03ah	;9240   LOCATE12,15:
	defb 085h,020h,046h,049h,024h,03ah	;9247   INPUT FI$:
	defb 08bh,046h,049h,024h,0efh,022h,022h,0dah	;924d   IFFI$=""THEN
	defb 00eh,05eh,001h	;9255   350
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;9259   910
	defb 044h,04dh,0efh,0e5h,028h,046h,049h,024h,02ch,022h,02eh,041h,022h,029h,03ah	;925d   DM=INSTR(FI$,".A"):
	defb 08bh,044h,04dh,0eeh,011h,0dah	;926c   IFDM>0THEN
	defb 046h,049h,024h,0efh,0ffh,081h,028h,046h,049h,024h,02ch,044h,04dh,0f2h,012h,029h	;9272   FI$=LEFT$(FI$,DM-1)
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;9283   920
	defb 0d8h,00fh,00ch,02ch,00fh,010h,03ah	;9287   LOCATE12,16:
	defb 08dh,00eh,0d4h,003h,03ah	;928e   GOSUB980:
	defb 08bh,020h,042h,046h,0efh,012h,0dah	;9293   IF BF=1THEN
	defb 00eh,07ah,003h,020h	;929a   890 
	defb 03ah,0a1h,020h,0d8h,00fh,00ch,02ch,00fh,011h,03ah	;929e   ELSE LOCATE12,17:
	defb 08dh,00eh,0deh,003h,03ah	;92a8   GOSUB990:
	defb 08bh,049h,0f0h,014h,0dah	;92ad   IFI<3THEN
	defb 00eh,05eh,001h,020h	;92b2   350 
	defb 03ah,0a1h,08bh,044h,04dh,0efh,011h,0dah	;92b6   ELSEIFDM=0THEN
	defb 0cfh,020h,046h,049h,024h,0f1h,022h,02eh,053h,050h,052h,022h,03ah	;92be   BLOAD FI$+".SPR":
	defb 0d8h,00fh,00ch,02ch,00fh,012h,03ah	;92cb   LOCATE12,18:
	defb 08bh,020h,054h,04dh,0efh,014h,020h,0dah	;92d2   IF TM=3 THEN
	defb 00eh,0b6h,003h,020h	;92da   950 
	defb 03ah,0a1h,020h,042h,043h,0efh,00ch,000h,008h,03ah	;92de   ELSE BC=&H800:
	defb 044h,045h,0efh,00ch,000h,038h,03ah	;92e8   DE=&H3800:
	defb 048h,04ch,0efh,00ch,000h,0c8h,03ah	;92ef   HL=&HC800:
	defb 04ah,0efh,00ch,00ch,0d0h,03ah	;92f6   J=&HD00C:
	defb 08dh,00eh,04ch,004h	;92fc   GOSUB1100
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;9301   930
	defb 042h,046h,0efh,011h,03ah	;9305   BF=0:
	defb 08dh,00eh,02eh,004h,03ah	;930a   GOSUB1070:
	defb 0cfh,020h,046h,049h,024h,0f1h,022h,02eh,041h,054h,052h,022h,03ah	;930f   BLOAD FI$+".ATR":
	defb 08bh,042h,046h,0efh,011h,0dah	;931c   IFBF=0THEN
	defb 020h,08dh,00eh,024h,004h	;9322    GOSUB1060
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;9328   940
	defb 082h,04ah,0efh,011h,0d9h,00fh,00fh,03ah	;932c   FORJ=0TO15:
	defb 0bdh,0efh,028h,04ah,02ch,0ffh,098h,028h,00ch,000h,01fh,0f1h,04ah,0f3h,014h,029h,02ch,0ffh,098h,028h,00ch,001h,01fh,0f1h	;9334   COLOR=(J,VPEEK(&H1F00+J*3),VPEEK(&H1F01+J*3),VPEEK(&H1F02+J*3)):
	defb 04ah,0f3h,014h,029h,02ch,0ffh,098h,028h,00ch,002h,01fh,0f1h,04ah,0f3h,014h,029h,029h,03ah	;934c
	defb 083h,03ah	;935e   NEXT:
	defb 08dh,00eh,008h,0cfh,03ah	;9360   GOSUB53000:
	defb 04ah,0efh,0ddh,012h,028h,011h,029h,03ah	;9365   J=USR1(0):
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;936d   J=USR3(0):
	defb 04ah,0efh,0ddh,015h,028h,011h,029h,03ah	;9375   J=USR4(0):
	defb 089h,00eh,07ah,003h	;937d   GOTO890
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;9382   950
	defb 042h,043h,0efh,00ch,000h,008h,03ah	;9386   BC=&H800:
	defb 044h,045h,0efh,00ch,000h,0c8h,03ah	;938d   DE=&HC800:
	defb 048h,04ch,0efh,00ch,000h,038h,03ah	;9394   HL=&H3800:
	defb 04ah,0efh,00ch,014h,0d0h,03ah	;939b   J=&HD014:
	defb 08dh,00eh,04ch,004h	;93a1   GOSUB1100
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;93a6   960
	defb 0d8h,00fh,00ch,02ch,00fh,012h,03ah	;93aa   LOCATE12,18:
	defb 08bh,020h,0ffh,097h,028h,052h,051h,0f1h,00fh,0cfh,029h,0eeh,011h,0dah	;93b1   IF PEEK(RQ+207)>0THEN
	defb 091h,022h,056h,045h,052h,049h,046h,059h,020h,045h,052h,052h,04fh,052h,022h,020h	;93bf   PRINT"VERIFY ERROR" 
	defb 03ah,0a1h,020h,091h,022h,056h,045h,052h,049h,046h,059h,020h,04fh,04bh,022h,03bh	;93cf   ELSE PRINT"VERIFY OK";
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;93e0   970
	defb 089h,00eh,07ah,003h	;93e4   GOTO890
	defb 000h
l970_fin:

; Mira si el fichero ya existe
l980:	defw l980_fin,980		;93e9   980
	defb 042h,046h,0efh,011h,03ah	;93ed   BF=0:
	defb 0b0h,020h,046h,049h,024h,0f1h,022h,02eh,041h,054h,052h,022h,020h,082h,020h,085h,020h,041h,053h,023h,012h,03ah	;93f2   OPEN FI$+".ATR" FOR INPUT AS#1:
	defb 0b4h,03ah	;9408   CLOSE:
	defb 08bh,042h,046h,0efh,011h,0dah	;940a   IFBF=0THEN
	defb 091h,022h,046h,049h,04ch,045h,020h,04eh,041h,04dh,045h,020h,046h,04fh,055h,04eh,044h,022h,03bh,03ah	;9410   PRINT"FILE NAME FOUND";:
	defb 08eh,020h	;9424   RETURN 
	defb 03ah,0a1h,020h,091h,022h,04eh,045h,057h,020h,046h,049h,04ch,045h,020h,04eh,041h,04dh,045h,022h,03bh,03ah	;9426   ELSE PRINT"NEW FILE NAME";:
	defb 08eh	;943b   RETURN
	defb 000h
l980_fin:

; Pregunta si o no
l990:	defw l990_fin,990		;943d   990
	defb 091h,022h,04fh,04bh,03fh,020h,028h,059h,02fh,04eh,029h,022h,03bh,03ah	;9441   PRINT"OK? (Y/N)";:
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;944f   I$=INPUT$(1):
	defb 049h,0efh,0e5h,028h,022h,04eh,06eh,059h,079h,022h,02ch,049h,024h,029h,03ah	;9458   I=INSTR("NnYy",I$):
	defb 08bh,049h,0efh,011h,0dah	;9467   IFI=0THEN
	defb 091h,022h,03fh,022h,03bh,03ah	;946c   PRINT"?";:
	defb 08eh,020h	;9472   RETURN 
	defb 03ah,0a1h,020h,091h,049h,024h,03bh,03ah	;9474   ELSE PRINTI$;:
	defb 08eh	;947c   RETURN
	defb 000h
l990_fin:

; Borra el trozo del menu
l1000:	defw l1000_fin,1000		;947e   1000
	defb 082h,020h,053h,0efh,01ah,0d9h,00fh,017h,03ah	;9482   FOR S=9TO23:
	defb 0d8h,00fh,00ch,02ch,053h,03ah	;948b   LOCATE12,S:
	defb 091h,0dbh,00fh,01fh,029h,03bh,03ah	;9491   PRINTTAB(31);:
	defb 083h,03ah	;9498   NEXT:
	defb 08eh	;949a   RETURN
	defb 000h
l1000_fin:

; Lo que va al .ATR: posiciones, listas, colores de linea y paleta
l1050:	defw l1050_fin,1050		;949c   1050
	defb 042h,043h,0efh,00fh,080h,03ah	;94a0   BC=128:
	defb 044h,045h,0efh,00ch,000h,0c8h,03ah	;94a6   DE=&HC800:
	defb 048h,04ch,0efh,00ch,000h,01eh,03ah	;94ad   HL=&H1E00:
	defb 04ah,0efh,00ch,00eh,0d0h,03ah	;94b4   J=&HD00E:
	defb 08dh,00eh,04ch,004h,03ah	;94ba   GOSUB1100:
	defb 082h,04ah,0efh,052h,051h,0f1h,00fh,020h,0d9h,052h,051h,0f1h,00fh,0b7h,03ah	;94bf   FORJ=RQ+32TORQ+183:
	defb 098h,00ch,080h,0c8h,0f1h,04ah,0f2h,052h,051h,0f1h,00fh,020h,02ch,0ffh,097h,028h,04ah,029h,03ah	;94ce   POKE&HC880+J-RQ+32,PEEK(J):
	defb 083h,03ah	;94e1   NEXT:
	defb 042h,043h,0efh,00ch,080h,000h,03ah	;94e3   BC=&H80:
	defb 044h,045h,0efh,00ch,080h,0c9h,03ah	;94ea   DE=&HC980:
	defb 048h,04ch,0efh,00ch,000h,01ch,03ah	;94f1   HL=&H1C00:
	defb 04ah,0efh,00ch,00eh,0d0h,03ah	;94f8   J=&HD00E:
	defb 08dh,00eh,04ch,004h,03ah	;94fe   GOSUB1100:
	defb 042h,043h,0efh,00fh,030h,03ah	;9503   BC=48:
	defb 044h,045h,0efh,00ch,000h,0cah,03ah	;9509   DE=&HCA00:
	defb 048h,04ch,0efh,00ch,000h,01fh,03ah	;9510   HL=&H1F00:
	defb 04ah,0efh,00ch,00eh,0d0h,03ah	;9517   J=&HD00E:
	defb 08dh,00eh,04ch,004h,03ah	;951d   GOSUB1100:
	defb 08eh	;9522   RETURN
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;9524   1060
	defb 042h,043h,0efh,00fh,080h,03ah	;9528   BC=128:
	defb 044h,045h,0efh,00ch,000h,01eh,03ah	;952e   DE=&H1E00:
	defb 048h,04ch,0efh,00ch,000h,0c8h,03ah	;9535   HL=&HC800:
	defb 04ah,0efh,00ch,00ch,0d0h,03ah	;953c   J=&HD00C:
	defb 08dh,00eh,04ch,004h,03ah	;9542   GOSUB1100:
	defb 082h,04ah,0efh,052h,051h,0f1h,00fh,020h,020h,0d9h,020h,052h,051h,0f1h,00fh,0b7h,03ah	;9547   FORJ=RQ+32 TO RQ+183:
	defb 098h,04ah,02ch,0ffh,097h,028h,00ch,080h,0c8h,0f1h,04ah,0f2h,052h,051h,0f1h,00fh,020h,029h,03ah	;9558   POKEJ,PEEK(&HC880+J-RQ+32):
	defb 083h,03ah	;956b   NEXT:
	defb 08bh,0ffh,097h,028h,00ch,0ffh,0c9h,029h,0f0h,00fh,0ffh,0dah	;956d   IFPEEK(&HC9FF)<255THEN
	defb 042h,043h,0efh,00ch,080h,000h,03ah	;9579   BC=&H80:
	defb 044h,045h,0efh,00ch,000h,01ch,03ah	;9580   DE=&H1C00:
	defb 048h,04ch,0efh,00ch,080h,0c9h,03ah	;9587   HL=&HC980:
	defb 04ah,0efh,00ch,00ch,0d0h,03ah	;958e   J=&HD00C:
	defb 08dh,00eh,04ch,004h,03ah	;9594   GOSUB1100:
	defb 042h,043h,0efh,00fh,030h,03ah	;9599   BC=48:
	defb 044h,045h,0efh,00ch,000h,01fh,03ah	;959f   DE=&H1F00:
	defb 048h,04ch,0efh,00ch,000h,0cah,03ah	;95a6   HL=&HCA00:
	defb 04ah,0efh,00ch,00ch,0d0h,03ah	;95ad   J=&HD00C:
	defb 08dh,00eh,04ch,004h,03ah	;95b3   GOSUB1100:
	defb 08eh	;95b8   RETURN
	defb 000h
l1060_fin:
l1065:	defw l1065_fin,1065		;95ba   1065
	defb 082h,04ah,0efh,011h,0d9h,018h,03ah	;95be   FORJ=0TO7:
	defb 04ah,030h,0efh,0ffh,098h,028h,00ch,000h,01eh,0f1h,04ah,0f3h,015h,0f1h,014h,029h,03ah	;95c5   J0=VPEEK(&H1E00+J*4+3):
	defb 082h,04ah,031h,0efh,011h,0d9h,00fh,00fh,03ah	;95d6   FORJ1=0TO15:
	defb 0c6h,00ch,000h,01ch,0f1h,04ah,0f3h,00fh,010h,0f1h,04ah,031h,02ch,04ah,030h,03ah	;95df   VPOKE&H1C00+J*16+J1,J0:
	defb 083h,03ah	;95ef   NEXT:
	defb 083h,03ah	;95f1   NEXT:
	defb 08ch,00eh,020h,0cbh,03ah	;95f3   RESTORE52000:
	defb 082h,04ah,0efh,011h,0d9h,00fh,02fh,03ah	;95f8   FORJ=0TO47:
	defb 087h,04ah,030h,03ah	;9600   READJ0:
	defb 0c6h,00ch,000h,01fh,0f1h,04ah,02ch,04ah,030h,03ah	;9604   VPOKE&H1F00+J,J0:
	defb 083h,03ah	;960e   NEXT:
	defb 08eh	;9610   RETURN
	defb 000h
l1065_fin:
l1070:	defw l1070_fin,1070		;9612   1070
	defb 098h,00ch,0ffh,0c9h,02ch,00fh,0ffh,03ah	;9616   POKE&HC9FF,255:
	defb 08eh	;961e   RETURN
	defb 000h
l1070_fin:

; Llama a una rutina de copia: le deja BC, DE y HL en sus variables
l1100:	defw l1100_fin,1100		;9620   1100
	defb 098h,052h,051h,0f1h,00fh,0c8h,02ch,042h,043h,0f6h,00fh,0ffh,03ah	;9624   POKERQ+200,BCAND255:
	defb 098h,052h,051h,0f1h,00fh,0c9h,02ch,0ffh,085h,028h,042h,043h,0f4h,01ch,000h,001h,029h,0f6h,00fh,0ffh,03ah	;9631   POKERQ+201,INT(BC/256)AND255:
	defb 098h,052h,051h,0f1h,00fh,0cah,02ch,044h,045h,0f6h,00fh,0ffh,03ah	;9646   POKERQ+202,DEAND255:
	defb 098h,052h,051h,0f1h,00fh,0cbh,02ch,0ffh,085h,028h,044h,045h,0f4h,01ch,000h,001h,029h,0f6h,00fh,0ffh,03ah	;9653   POKERQ+203,INT(DE/256)AND255:
	defb 098h,052h,051h,0f1h,00fh,0cch,02ch,048h,04ch,0f6h,00fh,0ffh,03ah	;9668   POKERQ+204,HLAND255:
	defb 098h,052h,051h,0f1h,00fh,0cdh,02ch,0ffh,085h,028h,048h,04ch,0f4h,01ch,000h,001h,029h,0f6h,00fh,0ffh,03ah	;9675   POKERQ+205,INT(HL/256)AND255:
	defb 097h,0ddh,016h,0efh,0ddh,028h,04ah,029h,03ah	;968a   DEFUSR5=USR(J):
	defb 04ah,0efh,0ddh,016h,028h,011h,029h,03ah	;9693   J=USR5(0):
	defb 08eh	;969b   RETURN
	defb 000h
l1100_fin:

; 8: mover, invertir o dar la vuelta al dibujo
l1200:	defw l1200_fin,1200		;969d   1200
	defb 08dh,00eh,0e8h,003h,03ah	;96a1   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;96a6   LOCATE12,10:
	defb 091h,022h,050h,04ch,045h,041h,053h,045h,020h,043h,055h,052h,053h,04fh,052h,022h,03bh,03ah	;96ad   PRINT"PLEASE CURSOR";:
	defb 0d8h,00fh,00dh,02ch,00fh,00ch,03ah	;96bf   LOCATE13,12:
	defb 091h,022h,04eh,02dh,02dh,04eh,045h,047h,022h,03bh,03ah	;96c6   PRINT"N--NEG";:
	defb 0d8h,00fh,00dh,02ch,00fh,00dh,03ah	;96d1   LOCATE13,13:
	defb 091h,022h,048h,02dh,02dh,048h,020h,046h,04ch,049h,050h,022h,03bh,03ah	;96d8   PRINT"H--H FLIP";:
	defb 0d8h,00fh,00dh,02ch,00fh,00eh,03ah	;96e6   LOCATE13,14:
	defb 091h,022h,056h,02dh,02dh,056h,020h,046h,04ch,049h,050h,022h,03bh,03ah	;96ed   PRINT"V--V FLIP";:
	defb 041h,044h,0efh,00ch,000h,038h,0f1h,0ffh,097h,028h,052h,051h,0f1h,012h,029h,0f3h,019h,03ah	;96fb   AD=&H3800+PEEK(RQ+1)*8:
	defb 04ah,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,0f1h,022h,04eh,048h,056h,022h,0f1h,0ffh,096h,028h,00fh,01ch,029h,0f1h,0ffh	;970d   J$=CHR$(13)+"NHV"+CHR$(28)+CHR$(29)+CHR$(30)+CHR$(31)
	defb 096h,028h,00fh,01dh,029h,0f1h,0ffh,096h,028h,00fh,01eh,029h,0f1h,0ffh,096h,028h,00fh,01fh,029h	;9725
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;9739   1210
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;973d   I$=INPUT$(1):
	defb 049h,0efh,0e5h,028h,04ah,024h,02ch,049h,024h,029h,03ah	;9746   I=INSTR(J$,I$):
	defb 08bh,049h,0efh,011h,0dah	;9751   IFI=0THEN
	defb 00eh,0bah,004h,020h	;9756   1210 
	defb 03ah,0a1h,020h,08bh,049h,0efh,012h,0dah	;975a   ELSE IFI=1THEN
	defb 04ah,0efh,0ddh,012h,028h,011h,029h,03ah	;9762   J=USR1(0):
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;976a   J=USR3(0):
	defb 04ah,0efh,0ddh,015h,028h,011h,029h,03ah	;9772   J=USR4(0):
	defb 089h,00eh,05eh,001h	;977a   GOTO350
	defb 03ah,0a1h,020h,095h,049h,0f2h,012h,020h,08dh,00eh,014h,005h,02ch,00eh,028h,005h,02ch,00eh,03ch,005h,02ch,00eh,0c4h,004h	;977e   ELSE ONI-1 GOSUB1300,1320,1340,1220,1240,1260,1280:
	defb 02ch,00eh,0d8h,004h,02ch,00eh,0ech,004h,02ch,00eh,000h,005h,03ah	;9796
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;97a3   J=USR3(0):
	defb 089h,00eh,0bah,004h	;97ab   GOTO1210
	defb 000h
l1210_fin:

; Mueve el dibujo un punto en cada direccion
l1220:	defw l1220_fin,1220		;97b0   1220
	defb 082h,04ah,0efh,011h,0d9h,00fh,00fh,03ah	;97b4   FORJ=0TO15:
	defb 04ah,030h,0efh,0ffh,098h,028h,041h,044h,0f1h,04ah,029h,03ah	;97bc   J0=VPEEK(AD+J):
	defb 04ah,031h,0efh,0ffh,098h,028h,041h,044h,0f1h,04ah,0f1h,00fh,010h,029h,03ah	;97c8   J1=VPEEK(AD+J+16):
	defb 04ah,032h,0efh,04ah,030h,0f6h,012h,03ah	;97d7   J2=J0AND1:
	defb 04ah,030h,0efh,04ah,030h,0f4h,013h,0f1h,028h,04ah,031h,0f6h,012h,029h,0f3h,00fh,080h,03ah	;97df   J0=J0/2+(J1AND1)*128:
	defb 04ah,031h,0efh,04ah,031h,0f4h,013h,0f1h,04ah,032h,0f3h,00fh,080h,03ah	;97f1   J1=J1/2+J2*128:
	defb 0c6h,041h,044h,0f1h,04ah,02ch,04ah,030h,03ah	;97ff   VPOKEAD+J,J0:
	defb 0c6h,041h,044h,0f1h,04ah,0f1h,00fh,010h,02ch,04ah,031h,03ah	;9808   VPOKEAD+J+16,J1:
	defb 083h,03ah	;9814   NEXT:
	defb 08eh	;9816   RETURN
	defb 000h
l1220_fin:
l1240:	defw l1240_fin,1240		;9818   1240
	defb 082h,04ah,0efh,011h,0d9h,00fh,00fh,03ah	;981c   FORJ=0TO15:
	defb 04ah,030h,0efh,0ffh,098h,028h,041h,044h,0f1h,04ah,029h,03ah	;9824   J0=VPEEK(AD+J):
	defb 04ah,031h,0efh,0ffh,098h,028h,041h,044h,0f1h,04ah,0f1h,00fh,010h,029h,03ah	;9830   J1=VPEEK(AD+J+16):
	defb 04ah,032h,0efh,0ffh,084h,028h,04ah,030h,0f6h,00fh,080h,029h,03ah	;983f   J2=SGN(J0AND128):
	defb 04ah,030h,0efh,028h,04ah,030h,0f3h,013h,0f1h,0ffh,084h,028h,04ah,031h,0f6h,00fh,080h,029h,029h,0f6h,00fh,0ffh,03ah	;984c   J0=(J0*2+SGN(J1AND128))AND255:
	defb 04ah,031h,0efh,028h,04ah,031h,0f3h,013h,0f1h,04ah,032h,029h,0f6h,00fh,0ffh,03ah	;9863   J1=(J1*2+J2)AND255:
	defb 0c6h,041h,044h,0f1h,04ah,02ch,04ah,030h,03ah	;9873   VPOKEAD+J,J0:
	defb 0c6h,041h,044h,0f1h,04ah,0f1h,00fh,010h,02ch,04ah,031h,03ah	;987c   VPOKEAD+J+16,J1:
	defb 083h,03ah	;9888   NEXT:
	defb 08eh	;988a   RETURN
	defb 000h
l1240_fin:
l1260:	defw l1260_fin,1260		;988c   1260
	defb 082h,04ah,0efh,011h,0d9h,00fh,010h,0dch,00fh,010h,03ah	;9890   FORJ=0TO16STEP16:
	defb 04ah,030h,0efh,0ffh,098h,028h,041h,044h,0f1h,04ah,029h,03ah	;989b   J0=VPEEK(AD+J):
	defb 082h,04ah,031h,0efh,012h,0d9h,00fh,00fh,03ah	;98a7   FORJ1=1TO15:
	defb 0c6h,041h,044h,0f1h,04ah,0f1h,04ah,031h,0f2h,012h,02ch,0ffh,098h,028h,041h,044h,0f1h,04ah,0f1h,04ah,031h,029h,03ah	;98b0   VPOKEAD+J+J1-1,VPEEK(AD+J+J1):
	defb 083h,03ah	;98c7   NEXT:
	defb 0c6h,041h,044h,0f1h,04ah,0f1h,00fh,00fh,02ch,04ah,030h,03ah	;98c9   VPOKEAD+J+15,J0:
	defb 083h,03ah	;98d5   NEXT:
	defb 08eh	;98d7   RETURN
	defb 000h
l1260_fin:
l1280:	defw l1280_fin,1280		;98d9   1280
	defb 082h,04ah,0efh,011h,0d9h,00fh,010h,0dch,00fh,010h,03ah	;98dd   FORJ=0TO16STEP16:
	defb 04ah,030h,0efh,0ffh,098h,028h,041h,044h,0f1h,04ah,0f1h,00fh,00fh,029h,03ah	;98e8   J0=VPEEK(AD+J+15):
	defb 082h,04ah,031h,0efh,00fh,00fh,0d9h,012h,0dch,0f2h,012h,03ah	;98f7   FORJ1=15TO1STEP-1:
	defb 0c6h,041h,044h,0f1h,04ah,0f1h,04ah,031h,02ch,0ffh,098h,028h,041h,044h,0f1h,04ah,0f1h,04ah,031h,0f2h,012h,029h,03ah	;9903   VPOKEAD+J+J1,VPEEK(AD+J+J1-1):
	defb 083h,03ah	;991a   NEXT:
	defb 0c6h,041h,044h,0f1h,04ah,02ch,04ah,030h,03ah	;991c   VPOKEAD+J,J0:
	defb 083h,03ah	;9925   NEXT:
	defb 08eh	;9927   RETURN
	defb 000h
l1280_fin:

; Lo pone en negativo
l1300:	defw l1300_fin,1300		;9929   1300
	defb 082h,04ah,0efh,011h,0d9h,00fh,01fh,03ah	;992d   FORJ=0TO31:
	defb 0c6h,041h,044h,0f1h,04ah,02ch,028h,0f2h,0ffh,098h,028h,041h,044h,0f1h,04ah,029h,0f2h,012h,029h,0f6h,00fh,0ffh,03ah	;9935   VPOKEAD+J,(-VPEEK(AD+J)-1)AND255:
	defb 083h,03ah	;994c   NEXT:
	defb 08eh	;994e   RETURN
	defb 000h
l1300_fin:

; Le da la vuelta de lado y de arriba abajo
l1320:	defw l1320_fin,1320		;9950   1320
	defb 097h,0ddh,016h,0efh,00ch,045h,0d7h,03ah	;9954   DEFUSR5=&HD745:
	defb 082h,04ah,0efh,011h,0d9h,00fh,00fh,03ah	;995c   FORJ=0TO15:
	defb 04ah,030h,0efh,0ffh,098h,028h,041h,044h,0f1h,04ah,029h,03ah	;9964   J0=VPEEK(AD+J):
	defb 0c6h,041h,044h,0f1h,04ah,02ch,0ddh,016h,028h,0ffh,098h,028h,041h,044h,0f1h,04ah,0f1h,00fh,010h,029h,029h,03ah	;9970   VPOKEAD+J,USR5(VPEEK(AD+J+16)):
	defb 0c6h,041h,044h,0f1h,04ah,0f1h,00fh,010h,02ch,0ddh,016h,028h,04ah,030h,029h,03ah	;9986   VPOKEAD+J+16,USR5(J0):
	defb 083h,03ah	;9996   NEXT:
	defb 08eh	;9998   RETURN
	defb 000h
l1320_fin:
l1340:	defw l1340_fin,1340		;999a   1340
	defb 082h,04ah,0efh,011h,0d9h,00fh,010h,0dch,00fh,010h,03ah	;999e   FORJ=0TO16STEP16:
	defb 082h,04ah,030h,0efh,011h,0d9h,018h,03ah	;99a9   FORJ0=0TO7:
	defb 04ah,031h,0efh,0ffh,098h,028h,041h,044h,0f1h,04ah,0f1h,04ah,030h,029h,03ah	;99b1   J1=VPEEK(AD+J+J0):
	defb 0c6h,041h,044h,0f1h,04ah,0f1h,04ah,030h,02ch,0ffh,098h,028h,041h,044h,0f1h,04ah,0f1h,00fh,00fh,0f2h,04ah,030h,029h,03ah	;99c0   VPOKEAD+J+J0,VPEEK(AD+J+15-J0):
	defb 0c6h,041h,044h,0f1h,04ah,0f1h,00fh,00fh,0f2h,04ah,030h,02ch,04ah,031h,03ah	;99d8   VPOKEAD+J+15-J0,J1:
	defb 083h,03ah	;99e7   NEXT:
	defb 083h,03ah	;99e9   NEXT:
	defb 04ah,033h,0efh,0ddh,014h,028h,011h,029h,03ah	;99eb   J3=USR3(0):
	defb 08eh	;99f4   RETURN
	defb 000h
l1340_fin:

; 9: guarda y repone dibujos en la memoria
l1400:	defw l1400_fin,1400		;99f6   1400
	defb 08dh,00eh,0e8h,003h,03ah	;99fa   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;99ff   LOCATE12,10:
	defb 091h,022h,050h,055h,053h,048h,028h,031h,029h,020h,050h,04fh,050h,028h,032h,029h,022h,03bh,03ah	;9a06   PRINT"PUSH(1) POP(2)";:
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;9a19   I$=INPUT$(1):
	defb 049h,0efh,0e5h,028h,022h,031h,032h,022h,02ch,049h,024h,029h,03ah	;9a22   I=INSTR("12",I$):
	defb 08bh,049h,0efh,011h,0dah	;9a2f   IFI=0THEN
	defb 00eh,05eh,001h	;9a34   350
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;9a38   1410
	defb 0d8h,00fh,00ch,02ch,00fh,00ch,03ah	;9a3c   LOCATE12,12:
	defb 091h,0ffh,083h,028h,022h,050h,055h,053h,048h,050h,04fh,050h,020h,022h,02ch,049h,0f3h,015h,0f2h,014h,02ch,015h,029h,03bh	;9a43   PRINTMID$("PUSHPOP ",I*4-3,4);:
	defb 03ah	;9a5b
	defb 0d8h,00fh,00ch,02ch,00fh,00dh,03ah	;9a5c   LOCATE12,13:
	defb 049h,024h,0efh,022h,022h,03ah	;9a63   I$="":
	defb 085h,022h,044h,041h,054h,041h,020h,053h,054h,041h,052h,054h,022h,03bh,049h,024h,03ah	;9a69   INPUT"DATA START";I$:
	defb 04ah,030h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,049h,024h,029h,03ah	;9a7a   J0=VAL("&H"+I$):
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;9a89   IFI$=""THEN
	defb 00eh,05eh,001h	;9a90   350
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;9a94   1420
	defb 0d8h,00fh,00ch,02ch,00fh,00eh,03ah	;9a98   LOCATE12,14:
	defb 049h,024h,0efh,022h,022h,03ah	;9a9f   I$="":
	defb 085h,022h,044h,041h,054h,041h,020h,045h,04eh,044h,020h,020h,022h,03bh,049h,024h,03ah	;9aa5   INPUT"DATA END  ";I$:
	defb 04ah,031h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,049h,024h,029h,03ah	;9ab6   J1=VAL("&H"+I$):
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;9ac5   IFI$=""THEN
	defb 00eh,05eh,001h	;9acc   350
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;9ad0   1430
	defb 08bh,049h,0efh,013h,0dah	;9ad4   IFI=2THEN
	defb 0d8h,00fh,00ch,02ch,00fh,00fh,03ah	;9ad9   LOCATE12,15:
	defb 049h,024h,0efh,022h,022h,03ah	;9ae0   I$="":
	defb 085h,022h,050h,04fh,050h,020h,020h,04eh,04fh,02eh,020h,020h,022h,03bh,049h,024h,03ah	;9ae6   INPUT"POP  NO.  ";I$:
	defb 04ah,032h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,049h,024h,029h,03ah	;9af7   J2=VAL("&H"+I$):
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;9b06   IFI$=""THEN
	defb 00eh,05eh,001h	;9b0d   350
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;9b11   1440
	defb 04ah,030h,0efh,04ah,030h,0f3h,019h,03ah	;9b15   J0=J0*8:
	defb 04ah,031h,0efh,04ah,031h,0f3h,019h,0f1h,018h,03ah	;9b1d   J1=J1*8+7:
	defb 04ah,032h,0efh,04ah,032h,0f3h,019h,03ah	;9b27   J2=J2*8:
	defb 042h,043h,0efh,04ah,031h,0f2h,04ah,030h,0f1h,012h,03ah	;9b2f   BC=J1-J0+1:
	defb 0d8h,00fh,00ch,02ch,00fh,00dh,03ah	;9b3a   LOCATE12,13:
	defb 08bh,049h,0efh,013h,020h,0f6h,028h,042h,043h,0f0h,0efh,011h,020h,0f7h,028h,04ah,032h,0f1h,042h,043h,029h,0eeh,00ch,0ffh	;9b41   IFI=2 AND(BC<=0 OR(J2+BC)>&H7FF)THEN
	defb 007h,029h,0dah	;9b59
	defb 020h,091h,022h,045h,052h,052h,04fh,052h,022h,03ah	;9b5c    PRINT"ERROR":
	defb 089h,00eh,07ah,003h	;9b66   GOTO890
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;9b6b   1450
	defb 08bh,020h,049h,0efh,012h,0dah	;9b6f   IF I=1THEN
	defb 020h,044h,045h,0efh,04ah,030h,0f1h,00ch,000h,0b8h,03ah	;9b75    DE=J0+&HB800:
	defb 048h,04ch,0efh,04ah,030h,0f1h,00ch,000h,038h,03ah	;9b80   HL=J0+&H3800:
	defb 04ah,0efh,00ch,00eh,0d0h,03ah	;9b8a   J=&HD00E:
	defb 08dh,00eh,04ch,004h,03ah	;9b90   GOSUB1100:
	defb 089h,00eh,05eh,001h	;9b95   GOTO350
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;9b9a   1460
	defb 044h,045h,0efh,04ah,032h,0f1h,00ch,000h,038h,03ah	;9b9e   DE=J2+&H3800:
	defb 048h,04ch,0efh,04ah,030h,0f1h,00ch,000h,0b8h,03ah	;9ba8   HL=J0+&HB800:
	defb 04ah,0efh,00ch,00ch,0d0h,03ah	;9bb2   J=&HD00C:
	defb 08dh,00eh,04ch,004h,03ah	;9bb8   GOSUB1100:
	defb 04ah,0efh,0ddh,012h,028h,011h,029h,03ah	;9bbd   J=USR1(0):
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;9bc5   J=USR3(0):
	defb 04ah,0efh,0ddh,015h,028h,011h,029h,03ah	;9bcd   J=USR4(0):
	defb 089h,00eh,05eh,001h	;9bd5   GOTO350
	defb 000h
l1460_fin:

; P, que no sale en el menu: carga un .SE, con dibujos, colores de linea y paleta juntos
l1500:	defw l1500_fin,1500		;9bda   1500
	defb 08dh,00eh,0e8h,003h,03ah	;9bde   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;9be3   LOCATE12,10:
	defb 091h,022h,046h,049h,04ch,045h,020h,04eh,041h,04dh,045h,022h,03ah	;9bea   PRINT"FILE NAME":
	defb 0d8h,00fh,00ch,02ch,00fh,00bh,03ah	;9bf7   LOCATE12,11:
	defb 085h,046h,049h,024h,03ah	;9bfe   INPUTFI$:
	defb 0cfh,020h,046h,049h,024h,0f1h,022h,02eh,053h,045h,022h,03ah	;9c03   BLOAD FI$+".SE":
	defb 042h,043h,0efh,00ch,000h,004h,03ah	;9c0f   BC=&H400:
	defb 044h,045h,0efh,00ch,000h,038h,03ah	;9c16   DE=&H3800:
	defb 048h,04ch,0efh,00ch,000h,0c0h,03ah	;9c1d   HL=&HC000:
	defb 04ah,0efh,00ch,00ch,0d0h,03ah	;9c24   J=&HD00C:
	defb 08dh,00eh,04ch,004h,03ah	;9c2a   GOSUB1100:
	defb 042h,043h,0efh,00ch,080h,000h,03ah	;9c2f   BC=&H80:
	defb 044h,045h,0efh,00ch,000h,01ch,03ah	;9c36   DE=&H1C00:
	defb 048h,04ch,0efh,00ch,000h,0c4h,03ah	;9c3d   HL=&HC400:
	defb 04ah,0efh,00ch,00ch,0d0h,03ah	;9c44   J=&HD00C:
	defb 08dh,00eh,04ch,004h	;9c4a   GOSUB1100
	defb 000h
l1500_fin:
l1510:	defw l1510_fin,1510		;9c4f   1510
	defb 082h,04ah,0efh,011h,0d9h,00fh,02ch,03ah	;9c53   FORJ=0TO44:
	defb 0c6h,00ch,003h,01fh,0f1h,04ah,02ch,0ffh,097h,028h,00ch,0d0h,0bfh,0f1h,04ah,029h,03ah	;9c5b   VPOKE&H1F03+J,PEEK(&HBFD0+J):
	defb 083h	;9c6c   NEXT
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;9c6e   1520
	defb 089h,00eh,0ach,003h	;9c72   GOTO940
	defb 000h
l1520_fin:

; M, que tampoco sale: lo guarda
l1600:	defw l1600_fin,1600		;9c77   1600
	defb 08dh,00eh,0e8h,003h,03ah	;9c7b   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;9c80   LOCATE12,10:
	defb 091h,022h,046h,049h,04ch,045h,020h,04eh,041h,04dh,045h,022h,03bh,03ah	;9c87   PRINT"FILE NAME";:
	defb 0d8h,00fh,00ch,02ch,00fh,00bh,03ah	;9c95   LOCATE12,11:
	defb 085h,046h,049h,024h	;9c9c   INPUTFI$
	defb 000h
l1600_fin:
l1610:	defw l1610_fin,1610		;9ca1   1610
	defb 082h,04ah,0efh,011h,0d9h,00fh,02ch,03ah	;9ca5   FORJ=0TO44:
	defb 098h,00ch,0d0h,0bfh,0f1h,04ah,02ch,0ffh,098h,028h,00ch,003h,01fh,0f1h,04ah,029h,03ah	;9cad   POKE&HBFD0+J,VPEEK(&H1F03+J):
	defb 083h,03ah	;9cbe   NEXT:
	defb 042h,043h,0efh,00ch,000h,004h,03ah	;9cc0   BC=&H400:
	defb 044h,045h,0efh,00ch,000h,0c0h,03ah	;9cc7   DE=&HC000:
	defb 048h,04ch,0efh,00ch,000h,038h,03ah	;9cce   HL=&H3800:
	defb 04ah,0efh,00ch,00eh,0d0h,03ah	;9cd5   J=&HD00E:
	defb 08dh,00eh,04ch,004h,03ah	;9cdb   GOSUB1100:
	defb 042h,043h,0efh,00ch,000h,002h,03ah	;9ce0   BC=&H200:
	defb 044h,045h,0efh,00ch,000h,0c4h,03ah	;9ce7   DE=&HC400:
	defb 048h,04ch,0efh,00ch,000h,01ch,03ah	;9cee   HL=&H1C00:
	defb 04ah,0efh,00ch,00eh,0d0h,03ah	;9cf5   J=&HD00E:
	defb 08dh,00eh,04ch,004h	;9cfb   GOSUB1100
	defb 000h
l1610_fin:
l1620:	defw l1620_fin,1620		;9d00   1620
	defb 0d0h,020h,046h,049h,024h,0f1h,022h,02eh,053h,045h,022h,02ch,00ch,0d0h,0bfh,02ch,00ch,0ffh,0c5h,03ah	;9d04   BSAVE FI$+".SE",&HBFD0,&HC5FF:
	defb 089h,00eh,05eh,001h	;9d18   GOTO350
	defb 000h
l1620_fin:

; 7: copia un trozo de la tabla a otro sitio
l2000:	defw l2000_fin,2000		;9d1d   2000
	defb 08dh,00eh,0e8h,003h,03ah	;9d21   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,01ah,03ah	;9d26   LOCATE12,9:
	defb 091h,022h,04dh,04fh,056h,045h,022h,03bh,03ah	;9d2c   PRINT"MOVE";:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;9d35   LOCATE12,10:
	defb 049h,024h,0efh,022h,022h,03ah	;9d3c   I$="":
	defb 085h,022h,053h,054h,041h,052h,054h,022h,03bh,049h,024h,03ah	;9d42   INPUT"START";I$:
	defb 04ah,030h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,049h,024h,029h,03ah	;9d4e   J0=VAL("&H"+I$):
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;9d5d   IFI$=""THEN
	defb 00eh,05eh,001h	;9d64   350
	defb 000h
l2000_fin:
l2010:	defw l2010_fin,2010		;9d68   2010
	defb 0d8h,00fh,00ch,02ch,00fh,00bh,03ah	;9d6c   LOCATE12,11:
	defb 049h,024h,0efh,022h,022h,03ah	;9d73   I$="":
	defb 085h,022h,045h,04eh,044h,020h,020h,022h,03bh,049h,024h,03ah	;9d79   INPUT"END  ";I$:
	defb 04ah,031h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,049h,024h,029h,03ah	;9d85   J1=VAL("&H"+I$):
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;9d94   IFI$=""THEN
	defb 00eh,05eh,001h	;9d9b   350
	defb 000h
l2010_fin:
l2020:	defw l2020_fin,2020		;9d9f   2020
	defb 0d8h,00fh,00ch,02ch,00fh,00ch,03ah	;9da3   LOCATE12,12:
	defb 049h,024h,0efh,022h,022h,03ah	;9daa   I$="":
	defb 085h,022h,043h,04fh,050h,059h,020h,022h,03bh,049h,024h,03ah	;9db0   INPUT"COPY ";I$:
	defb 04ah,032h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,049h,024h,029h,03ah	;9dbc   J2=VAL("&H"+I$):
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;9dcb   IFI$=""THEN
	defb 00eh,05eh,001h	;9dd2   350
	defb 000h
l2020_fin:
l2030:	defw l2030_fin,2030		;9dd6   2030
	defb 04ah,030h,0efh,04ah,030h,0f3h,019h,03ah	;9dda   J0=J0*8:
	defb 04ah,031h,0efh,04ah,031h,0f3h,019h,0f1h,018h,03ah	;9de2   J1=J1*8+7:
	defb 04ah,032h,0efh,04ah,032h,0f3h,019h,03ah	;9dec   J2=J2*8:
	defb 042h,043h,0efh,04ah,031h,0f2h,04ah,030h,0f1h,012h,03ah	;9df4   BC=J1-J0+1:
	defb 0d8h,00fh,00ch,02ch,00fh,00dh,03ah	;9dff   LOCATE12,13:
	defb 08bh,042h,043h,0f0h,0efh,011h,020h,0f7h,028h,04ah,032h,0f1h,042h,043h,029h,0eeh,00ch,0ffh,007h,020h,0dah	;9e06   IFBC<=0 OR(J2+BC)>&H7FF THEN
	defb 020h,091h,022h,045h,052h,052h,04fh,052h,022h,03ah	;9e1b    PRINT"ERROR":
	defb 089h,00eh,07ah,003h	;9e25   GOTO890
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;9e2a   2040
	defb 044h,045h,0efh,04ah,030h,0f1h,00ch,000h,0c8h,03ah	;9e2e   DE=J0+&HC800:
	defb 048h,04ch,0efh,04ah,030h,0f1h,00ch,000h,038h,03ah	;9e38   HL=J0+&H3800:
	defb 04ah,0efh,00ch,00eh,0d0h,03ah	;9e42   J=&HD00E:
	defb 08dh,00eh,04ch,004h,03ah	;9e48   GOSUB1100:
	defb 04ah,0efh,0ddh,012h,028h,011h,029h	;9e4d   J=USR1(0)
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;9e55   2050
	defb 044h,045h,0efh,04ah,032h,0f1h,00ch,000h,038h,03ah	;9e59   DE=J2+&H3800:
	defb 048h,04ch,0efh,04ah,030h,0f1h,00ch,000h,0c8h,03ah	;9e63   HL=J0+&HC800:
	defb 04ah,0efh,00ch,00ch,0d0h,03ah	;9e6d   J=&HD00C:
	defb 08dh,00eh,04ch,004h,03ah	;9e73   GOSUB1100:
	defb 04ah,0efh,0ddh,012h,028h,011h,029h,03ah	;9e78   J=USR1(0):
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;9e80   J=USR3(0):
	defb 04ah,0efh,0ddh,015h,028h,011h,029h,03ah	;9e88   J=USR4(0):
	defb 089h,00eh,05eh,001h	;9e90   GOTO350
	defb 000h
l2050_fin:

; Marca con "=" el sprite que se edita
l10000:	defw l10000_fin,10000		;9e95   10000
	defb 082h,053h,0efh,011h,0d9h,018h,03ah	;9e99   FORS=0TO7:
	defb 0d8h,00fh,017h,02ch,053h,0f1h,012h,03ah	;9ea0   LOCATE23,S+1:
	defb 091h,022h,020h,022h,03bh,03ah	;9ea8   PRINT" ";:
	defb 083h,03ah	;9eae   NEXT:
	defb 0d8h,00fh,017h,02ch,0ffh,097h,028h,052h,051h,0f1h,014h,029h,0f1h,012h,03ah	;9eb0   LOCATE23,PEEK(RQ+3)+1:
	defb 091h,022h,03dh,022h,03bh,03ah	;9ebf   PRINT"=";:
	defb 08eh	;9ec5   RETURN
	defb 000h
l10000_fin:

; F1 a F10: subir y bajar rojo, verde y azul, y cambiar de color
l50000:	defw l50000_fin,50000		;9ec7   50000
	defb 057h,033h,0efh,011h,03ah	;9ecb   W3=0:
	defb 089h,00eh,038h,0c7h	;9ed0   GOTO51000
	defb 000h
l50000_fin:
l50010:	defw l50010_fin,50010		;9ed5   50010
	defb 057h,033h,0efh,012h,03ah	;9ed9   W3=1:
	defb 089h,00eh,038h,0c7h	;9ede   GOTO51000
	defb 000h
l50010_fin:
l50020:	defw l50020_fin,50020		;9ee3   50020
	defb 057h,033h,0efh,013h,03ah	;9ee7   W3=2:
	defb 089h,00eh,038h,0c7h	;9eec   GOTO51000
	defb 000h
l50020_fin:
l50030:	defw l50030_fin,50030		;9ef1   50030
	defb 057h,033h,0efh,017h,03ah	;9ef5   W3=6:
	defb 089h,00eh,038h,0c7h	;9efa   GOTO51000
	defb 000h
l50030_fin:
l50040:	defw l50040_fin,50040		;9eff   50040
	defb 057h,033h,0efh,018h,03ah	;9f03   W3=7:
	defb 089h,00eh,038h,0c7h	;9f08   GOTO51000
	defb 000h
l50040_fin:
l50050:	defw l50050_fin,50050		;9f0d   50050
	defb 057h,033h,0efh,014h,03ah	;9f11   W3=3:
	defb 089h,00eh,038h,0c7h	;9f16   GOTO51000
	defb 000h
l50050_fin:
l50060:	defw l50060_fin,50060		;9f1b   50060
	defb 057h,033h,0efh,015h,03ah	;9f1f   W3=4:
	defb 089h,00eh,038h,0c7h	;9f24   GOTO51000
	defb 000h
l50060_fin:
l50070:	defw l50070_fin,50070		;9f29   50070
	defb 057h,033h,0efh,016h,03ah	;9f2d   W3=5:
	defb 089h,00eh,038h,0c7h	;9f32   GOTO51000
	defb 000h
l50070_fin:
l50080:	defw l50080_fin,50080		;9f37   50080
	defb 057h,033h,0efh,018h,03ah	;9f3b   W3=7:
	defb 089h,00eh,038h,0c7h	;9f40   GOTO51000
	defb 000h
l50080_fin:
l50090:	defw l50090_fin,50090		;9f45   50090
	defb 057h,033h,0efh,017h	;9f49   W3=6
	defb 000h
l50090_fin:

; Cambia un componente del color
l51000:	defw l51000_fin,51000		;9f4e   51000
	defb 057h,031h,0efh,0ffh,097h,028h,052h,051h,029h,03ah	;9f52   W1=PEEK(RQ):
	defb 098h,052h,051h,02ch,011h,03ah	;9f5c   POKERQ,0:
	defb 057h,032h,0efh,0ffh,098h,028h,00ch,000h,020h,029h,0f6h,00fh,00fh,03ah	;9f62   W2=VPEEK(&H2000)AND15:
	defb 08bh,057h,033h,0eeh,016h,0dah	;9f70   IFW3>5THEN
	defb 00eh,02ch,0c9h	;9f76   51500
	defb 000h
l51000_fin:
l51010:	defw l51010_fin,51010		;9f7a   51010
	defb 057h,034h,0efh,00ch,000h,01fh,0f1h,028h,057h,033h,0fbh,014h,029h,0f1h,057h,032h,0f3h,014h,03ah	;9f7e   W4=&H1F00+(W3MOD3)+W2*3:
	defb 057h,035h,0efh,0ffh,098h,028h,057h,034h,029h,03ah	;9f91   W5=VPEEK(W4):
	defb 08bh,057h,033h,0f0h,014h,0dah	;9f9b   IFW3<3THEN
	defb 057h,035h,0efh,057h,035h,0f1h,012h,0f1h,028h,057h,035h,0efh,018h,029h	;9fa1   W5=W5+1+(W5=7)
	defb 03ah,0a1h,057h,035h,0efh,057h,035h,0f2h,012h,0f2h,028h,057h,035h,0efh,011h,029h	;9faf   ELSEW5=W5-1-(W5=0)
	defb 000h
l51010_fin:
l51020:	defw l51020_fin,51020		;9fc0   51020
	defb 0c6h,057h,034h,02ch,057h,035h,03ah	;9fc4   VPOKEW4,W5:
	defb 057h,034h,0efh,00ch,000h,01fh,0f1h,057h,032h,0f3h,014h,03ah	;9fcb   W4=&H1F00+W2*3:
	defb 0bdh,0efh,028h,057h,032h,02ch,0ffh,098h,028h,057h,034h,029h,02ch,0ffh,098h,028h,057h,034h,0f1h,012h,029h,02ch,0ffh,098h	;9fd7   COLOR=(W2,VPEEK(W4),VPEEK(W4+1),VPEEK(W4+2)):
	defb 028h,057h,034h,0f1h,013h,029h,029h,03ah	;9fef
	defb 08dh,00eh,008h,0cfh,03ah	;9ff7   GOSUB53000:
	defb 089h,00eh,0bch,0cah	;9ffc   GOTO51900
	defb 000h
l51020_fin:
l51100:	defw l51100_fin,51100		;a001   51100   (no se llega nunca)
	defb 098h,052h,051h,02ch,04ah,03ah	;a005   POKERQ,J:
	defb 08eh	;a00b   RETURN
	defb 000h
l51100_fin:

; Cambia el color de las letras
l51500:	defw l51500_fin,51500		;a00d   51500
	defb 08bh,057h,033h,0efh,017h,0dah	;a011   IFW3=6THEN
	defb 057h,032h,0efh,057h,032h,0f1h,012h,0f1h,028h,057h,032h,0efh,00fh,00fh,029h	;a017   W2=W2+1+(W2=15)
	defb 03ah,0a1h,057h,032h,0efh,057h,032h,0f2h,012h,0f2h,028h,057h,032h,0efh,011h,029h	;a026   ELSEW2=W2-1-(W2=0)
	defb 000h
l51500_fin:
l51510:	defw l51510_fin,51510		;a037   51510
	defb 057h,032h,0efh,057h,032h,0f6h,00fh,00fh,03ah	;a03b   W2=W2AND15:
	defb 057h,032h,0efh,028h,0ffh,098h,028h,00ch,000h,020h,029h,0f6h,00ch,0f0h,000h,029h,0f1h,057h,032h,03ah	;a044   W2=(VPEEK(&H2000)AND&HF0)+W2:
	defb 08bh,057h,032h,0efh,00ch,0ffh,000h,0dah	;a058   IFW2=&HFFTHEN
	defb 057h,032h,0efh,00ch,01fh,000h,020h	;a060   W2=&H1F 
	defb 03ah,0a1h,08bh,057h,032h,0efh,00ch,011h,000h,0dah	;a067   ELSEIFW2=&H11THEN
	defb 057h,032h,0efh,00ch,0f1h,000h	;a071   W2=&HF1
	defb 000h
l51510_fin:
l51520:	defw l51520_fin,51520		;a078   51520
	defb 098h,052h,051h,0f1h,00fh,0ceh,02ch,057h,032h,03ah	;a07c   POKERQ+206,W2:
	defb 042h,043h,0efh,00ch,000h,018h,03ah	;a086   BC=&H1800:
	defb 048h,04ch,0efh,00ch,000h,020h,03ah	;a08d   HL=&H2000:
	defb 04ah,0efh,00ch,012h,0d0h,03ah	;a094   J=&HD012:
	defb 08dh,00eh,04ch,004h,03ah	;a09a   GOSUB1100:
	defb 08dh,00eh,008h,0cfh	;a09f   GOSUB53000
	defb 000h
l51520_fin:
l51900:	defw l51900_fin,51900		;a0a4   51900
	defb 098h,052h,051h,02ch,057h,031h,03ah	;a0a8   POKERQ,W1:
	defb 08eh	;a0af   RETURN
	defb 000h
l51900_fin:

; La paleta del principio
l52000:	defw l52000_fin,52000		;a0b1   52000
	defb 084h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,02ch,036h,02ch,031h,02ch,033h,02ch,037h,02ch,033h	;a0b5   DATA0,0,0,0,0,0,1,6,1,3,7,3,1,1,7,2,3,7,5,1,1,2,6,7,7,1,1,7,3,3,6,6,1,6,6,4,1,4,1,6,2,5,5,5,5,7,7,7
	defb 02ch,031h,02ch,031h,02ch,037h,02ch,032h,02ch,033h,02ch,037h,02ch,035h,02ch,031h,02ch,031h,02ch,032h,02ch,036h,02ch,037h	;a0cd
	defb 02ch,037h,02ch,031h,02ch,031h,02ch,037h,02ch,033h,02ch,033h,02ch,036h,02ch,036h,02ch,031h,02ch,036h,02ch,036h,02ch,034h	;a0e5
	defb 02ch,031h,02ch,034h,02ch,031h,02ch,036h,02ch,032h,02ch,035h,02ch,035h,02ch,035h,02ch,035h,02ch,037h,02ch,037h,02ch,037h	;a0fd
	defb 000h
l52000_fin:

; Escribe el color y sus tres numeros
l53000:	defw l53000_fin,53000		;a116   53000
	defb 0d8h,00fh,00bh,02ch,019h,03ah	;a11a   LOCATE11,8:
	defb 057h,032h,0efh,0ffh,098h,028h,00ch,000h,020h,029h,0f6h,00fh,00fh,03ah	;a120   W2=VPEEK(&H2000)AND15:
	defb 091h,022h,043h,03dh,022h,03bh,0ffh,09bh,028h,057h,032h,029h,03bh,022h,03ah,022h,03bh,03ah	;a12e   PRINT"C=";HEX$(W2);":";:
	defb 082h,057h,034h,0efh,011h,0d9h,013h,03ah	;a140   FORW4=0TO2:
	defb 091h,0ffh,09bh,028h,0ffh,098h,028h,00ch,000h,01fh,0f1h,057h,032h,0f3h,014h,0f1h,057h,034h,029h,029h,03bh,022h,020h,022h	;a148   PRINTHEX$(VPEEK(&H1F00+W2*3+W4));" ";:
	defb 03bh,03ah	;a160
	defb 083h,03ah	;a162   NEXT:
	defb 08eh	;a164   RETURN
	defb 000h
l53000_fin:

; Mete letras en la cola del teclado, como si se tecleasen
l61000:	defw l61000_fin,61000		;a166   61000
	defb 04ah,042h,0efh,0ffh,092h,028h,04dh,045h,024h,029h,03ah	;a16a   JB=LEN(ME$):
	defb 08bh,04ah,042h,0efh,011h,0f7h,04ah,042h,0eeh,00fh,027h,0dah	;a175   IFJB=0ORJB>39THEN
	defb 08eh	;a181   RETURN
	defb 03ah,0a1h,098h,00ch,0fah,0f3h,02ch,00fh,0f0h,03ah	;a182   ELSEPOKE&HF3FA,240:
	defb 098h,00ch,0fbh,0f3h,02ch,00ch,0fbh,000h,03ah	;a18c   POKE&HF3FB,&HFB:
	defb 04ah,046h,0efh,04ah,042h,0f1h,00ch,0f0h,0fbh,03ah	;a195   JF=JB+&HFBF0:
	defb 098h,00ch,0f8h,0f3h,02ch,04ah,046h,0f6h,00fh,0ffh,03ah	;a19f   POKE&HF3F8,JFAND255:
	defb 098h,00ch,0f9h,0f3h,02ch,0ffh,085h,028h,04ah,046h,0f4h,01ch,000h,001h,029h,0f6h,00fh,0ffh,03ah	;a1aa   POKE&HF3F9,INT(JF/256)AND255:
	defb 082h,04ah,046h,0efh,012h,0d9h,04ah,042h,03ah	;a1bd   FORJF=1TOJB:
	defb 098h,00ch,0efh,0fbh,0f1h,04ah,046h,02ch,0ffh,095h,028h,0ffh,083h,028h,04dh,045h,024h,02ch,04ah,046h,02ch,012h,029h,029h	;a1c6   POKE&HFBEF+JF,ASC(MID$(ME$,JF,1)):
	defb 03ah	;a1de
	defb 083h,03ah	;a1df   NEXT:
	defb 08eh	;a1e1   RETURN
	defb 000h
l61000_fin:

; STOP: quita el gancho del codigo
l62000:	defw l62000_fin,62000		;a1e3   62000
	defb 04ah,0efh,0ddh,013h,028h,011h,029h,03ah	;a1e7   J=USR2(0):
	defb 090h,03ah	;a1ef   STOP:
	defb 081h	;a1f1   END
	defb 000h
l62000_fin:
l62001:	defw l62001_fin,62001		;a1f3   62001   (no se llega nunca)
	defb 04ah,0efh,0ddh,013h,028h,011h,029h,03ah	;a1f7   J=USR2(0):
	defb 097h,0ddh,016h,0efh,00ch,07bh,000h,03ah	;a1ff   DEFUSR5=&H7B:
	defb 04ah,0efh,0ddh,016h,028h,011h,029h,03ah	;a207   J=USR5(0):
	defb 098h,00ch,025h,0f9h,02ch,011h,03ah	;a20f   POKE&HF925,0:
	defb 090h,03ah	;a216   STOP:
	defb 081h	;a218   END
	defb 000h
l62001_fin:

; Errores de disco
l62500:	defw l62500_fin,62500		;a21a   62500
	defb 08bh,020h,0e2h,0efh,00fh,013h,020h,0dah	;a21e   IF ERR=19 THEN
	defb 020h,045h,052h,0efh,012h,03ah	;a226    ER=1:
	defb 0a7h,020h,083h	;a22c   RESUME NEXT
	defb 000h
l62500_fin:
l62510:	defw l62510_fin,62510		;a230   62510
	defb 08bh,020h,0e2h,0efh,00fh,035h,020h,0dah	;a234   IF ERR=53 THEN
	defb 020h,042h,046h,0efh,012h,03ah	;a23c    BF=1:
	defb 0a7h,020h,083h,020h	;a242   RESUME NEXT 
	defb 03ah,0a1h,020h,08bh,020h,0e2h,0efh,00fh,03eh,020h,0dah	;a246   ELSE IF ERR=62 THEN
	defb 020h,091h,022h,042h,041h,044h,020h,044h,052h,049h,056h,045h,020h,04eh,041h,04dh,045h,022h,03ah	;a251    PRINT"BAD DRIVE NAME":
	defb 0a7h,020h,083h,020h	;a264   RESUME NEXT 
	defb 03ah,0a1h,020h,095h,020h,0a6h,020h,089h,020h,00eh,000h,000h	;a268   ELSE ON ERROR GOTO 0
	defb 000h
l62510_fin:

; Una ventana de texto: cambia el ancho y el alto que cree tener el BASIC
l64000:	defw l64000_fin,64000		;a275   64000
	defb 053h,057h,0efh,053h,052h,0f2h,053h,04ch,0f1h,012h,03ah	;a279   SW=SR-SL+1:
	defb 053h,04fh,0efh,0ffh,085h,028h,028h,028h,00fh,020h,0f2h,053h,057h,029h,0f4h,013h,029h,0f1h,01dh,040h,090h,000h,000h,029h	;a284   SO=INT(((32-SW)/2)+.9)
	defb 000h
l64000_fin:
l64010:	defw l64010_fin,64010		;a29d   64010
	defb 098h,00ch,0b0h,0f3h,02ch,053h,057h	;a2a1   POKE&HF3B0,SW
	defb 000h
l64010_fin:
l64020:	defw l64020_fin,64020		;a2a9   64020
	defb 098h,00ch,0b1h,0f3h,02ch,053h,044h,0f2h,053h,055h,0f1h,012h	;a2ad   POKE&HF3B1,SD-SU+1
	defb 000h
l64020_fin:
l64030:	defw l64030_fin,64030		;a2ba   64030
	defb 053h,041h,0efh,0c9h,028h,016h,029h,0f1h,053h,055h,0f3h,00fh,020h,0f1h,053h,04ch,0f2h,053h,04fh	;a2be   SA=BASE(5)+SU*32+SL-SO
	defb 000h
l64030_fin:
l64040:	defw l64040_fin,64040		;a2d2   64040
	defb 098h,00ch,022h,0f9h,02ch,053h,041h,020h,0f6h,00fh,0ffh	;a2d6   POKE&HF922,SA AND255
	defb 000h
l64040_fin:
l64050:	defw l64050_fin,64050		;a2e2   64050
	defb 098h,00ch,023h,0f9h,02ch,0ffh,085h,028h,053h,041h,0f4h,01ch,000h,001h,029h,0f6h,00fh,0ffh	;a2e6   POKE&HF923,INT(SA/256)AND255
	defb 000h
l64050_fin:
l64060:	defw l64060_fin,64060		;a2f9   64060
	defb 091h,0ffh,096h,028h,00fh,00bh,029h,03bh,03ah	;a2fd   PRINTCHR$(11);:
	defb 08eh	;a306   RETURN
	defb 000h
l64060_fin:

; No hay mas lineas
	defw 00000h		;a308

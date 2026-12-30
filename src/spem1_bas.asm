; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - SPEM1.BAS: un editor de sprites de MSX1, de regalo, 111 lineas
; Es el fichero SPEM1.BAS. El mismo programa, solo en texto: src/spem1.bas. Generado por tools/programa.py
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

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; Editor de sprites de MSX1. Reserva sitio y carga su codigo maquina (SPEM1.OBJ) en D000
l10:	defw l10_fin,10		;8001   10
	defb 0bdh,020h,00fh,00fh,02ch,015h,02ch,012h,03ah	;8005   COLOR 15,4,1:
	defb 092h,01ch,02ch,001h,02ch,00ch,0ffh,0b7h,03ah	;800e   CLEAR300,&HB7FF:
	defb 0cdh,0b7h,0efh,012h,03ah	;8017   MAXFILES=1:
	defb 0ach,041h,0f2h,05ah,03ah	;801c   DEFINTA-Z:
	defb 08fh,020h,044h,030h,030h,030h,02dh,044h,037h,035h,032h	;8021   REM D000-D752
	defb 000h
l10_fin:
l15:	defw l15_fin,15		;802d   15
	defb 0cfh,020h,022h,073h,070h,065h,06dh,031h,02eh,06fh,062h,06ah,022h	;8031   BLOAD "spem1.obj"
	defb 000h
l15_fin:

; Comprueba que esta el codigo; si no, se escribe a si mismo la orden de cargarlo
l20:	defw l20_fin,20		;803f   20
	defb 08bh,0ffh,097h,028h,00ch,000h,0d0h,029h,0efh,00ch,05ch,000h,020h,0f6h,0ffh,097h,028h,00ch,044h,0d7h,029h,0efh,012h,0dah	;8043   IFPEEK(&HD000)=&H5C ANDPEEK(&HD744)=1THEN
	defb 097h,0ddh,0efh,00ch,05ch,0d0h,020h	;805b   DEFUSR=&HD05C 
	defb 03ah,0a1h,091h,022h,04dh,045h,04dh,04fh,052h,059h,03fh,022h,03ah	;8062   ELSEPRINT"MEMORY?":
	defb 04dh,045h,024h,0efh,022h,042h,04ch,04fh,041h,044h,022h,0f1h,0ffh,096h,028h,00fh,022h,029h,0f1h,022h,053h,050h,045h,04dh	;806f   ME$="BLOAD"+CHR$(34)+"SPEM1.OBJ"+CHR$(34)+":run"+CHR$(2):
	defb 031h,02eh,04fh,042h,04ah,022h,0f1h,0ffh,096h,028h,00fh,022h,029h,0f1h,022h,03ah,072h,075h,06eh,022h,0f1h,0ffh,096h,028h	;8087
	defb 013h,029h,03ah	;809f
	defb 08dh,00eh,048h,0eeh,03ah	;80a2   GOSUB61000:
	defb 081h	;80a7   END
	defb 000h
l20_fin:

; Las cinco rutinas del codigo (USR1 a USR4) y donde estan sus variables (RQ)
l30:	defw l30_fin,30		;80a9   30
	defb 04dh,044h,0efh,012h,03ah	;80ad   MD=1:
	defb 052h,051h,0efh,0ddh,028h,00ch,006h,0d0h,029h,03ah	;80b2   RQ=USR(&HD006):
	defb 098h,052h,051h,0f1h,00fh,00ah,02ch,00ch,0fch,000h,03ah	;80bc   POKERQ+10,&HFC:
	defb 098h,052h,051h,0f1h,00fh,010h,02ch,015h,03ah	;80c7   POKERQ+16,4:
	defb 08bh,020h,0ffh,097h,028h,00ch,0afh,0fch,029h,0f0h,0eeh,012h,020h,0f7h,028h,0c8h,028h,012h,029h,0f6h,013h,029h,0efh,011h	;80d0   IF PEEK(&HFCAF)<>1 OR(VDP(1)AND2)=0 OR PEEK(&HF3B0)<>32 THEN
	defb 020h,0f7h,020h,0ffh,097h,028h,00ch,0b0h,0f3h,029h,0f0h,0eeh,00fh,020h,020h,0dah	;80e8
	defb 020h,0c5h,020h,012h,02ch,013h,03ah	;80f8    SCREEN 1,2:
	defb 0a0h,00fh,020h	;80ff   WIDTH32
	defb 000h
l30_fin:
l40:	defw l40_fin,40		;8103   40
	defb 097h,0ddh,012h,0efh,0ddh,028h,00ch,002h,0d0h,029h,03ah	;8107   DEFUSR1=USR(&HD002):
	defb 097h,0ddh,013h,0efh,0ddh,028h,00ch,004h,0d0h,029h,03ah	;8112   DEFUSR2=USR(&HD004):
	defb 052h,051h,0efh,0ddh,028h,00ch,006h,0d0h,029h,03ah	;811d   RQ=USR(&HD006):
	defb 097h,0ddh,014h,0efh,0ddh,028h,00ch,008h,0d0h,029h,03ah	;8127   DEFUSR3=USR(&HD008):
	defb 097h,0ddh,015h,0efh,0ddh,028h,00ch,00ah,0d0h,029h	;8132   DEFUSR4=USR(&HD00A)
	defb 000h
l40_fin:

; Coloca las tablas de la VRAM en SCREEN 1, con sprites de 16 x 16
l50:	defw l50_fin,50		;813d   50
	defb 08bh,020h,028h,0c8h,028h,012h,029h,0f6h,013h,029h,0efh,011h,020h,0f7h,020h,0c9h,028h,016h,029h,0f0h,0eeh,00ch,000h,01ch	;8141   IF (VDP(1)AND2)=0 OR BASE(5)<>&H1C00 OR BASE(6)<>&H1F80 OR BASE(7)>0 OR BASE(8)<>&H1F00 OR BASE(9)<>&H800 THEN
	defb 020h,0f7h,020h,0c9h,028h,017h,029h,0f0h,0eeh,00ch,080h,01fh,020h,0f7h,020h,0c9h,028h,018h,029h,0eeh,011h,020h,0f7h,020h	;8159
	defb 0c9h,028h,019h,029h,0f0h,0eeh,00ch,000h,01fh,020h,0f7h,020h,0c9h,028h,01ah,029h,0f0h,0eeh,00ch,000h,008h,020h,0dah	;8171
	defb 020h,00eh,03ch,000h,020h	;8188    60 
	defb 03ah,0a1h,020h,00eh,064h,000h	;818d   ELSE 100
	defb 000h
l50_fin:
l60:	defw l60_fin,60		;8194   60
	defb 0c9h,028h,016h,029h,0efh,00ch,000h,01ch,03ah	;8198   BASE(5)=&H1C00:
	defb 0c9h,028h,017h,029h,0efh,00ch,080h,01fh,03ah	;81a1   BASE(6)=&H1F80:
	defb 0c9h,028h,018h,029h,0efh,011h,03ah	;81aa   BASE(7)=0:
	defb 0c9h,028h,019h,029h,0efh,00ch,000h,01fh,03ah	;81b1   BASE(8)=&H1F00:
	defb 0c9h,028h,01ah,029h,0efh,00ch,000h,008h,03ah	;81ba   BASE(9)=&H800:
	defb 0c5h,012h,02ch,013h,03ah	;81c3   SCREEN1,2:
	defb 0a0h,00fh,020h,03ah	;81c8   WIDTH32:
	defb 0cch,020h,0ebh,03ah	;81cc   KEY OFF:
	defb 082h,04ah,0efh,052h,051h,0f1h,012h,0d9h,052h,051h,0f1h,016h,03ah	;81d0   FORJ=RQ+1TORQ+5:
	defb 098h,04ah,02ch,011h,03ah	;81dd   POKEJ,0:
	defb 083h,03ah	;81e2   NEXT:
	defb 053h,055h,0efh,011h,03ah	;81e4   SU=0:
	defb 053h,044h,0efh,00fh,017h,03ah	;81e9   SD=23:
	defb 053h,04ch,0efh,011h,03ah	;81ef   SL=0:
	defb 053h,052h,0efh,00fh,01fh,03ah	;81f4   SR=31:
	defb 08dh,00eh,000h,0fah	;81fa   GOSUB64000
	defb 000h
l60_fin:

; Copia los 256 dibujos del juego de letras a donde van los sprites
l70:	defw l70_fin,70		;81ff   70
	defb 042h,043h,0efh,00ch,000h,008h,03ah	;8203   BC=&H800:
	defb 044h,045h,0efh,00ch,000h,010h,03ah	;820a   DE=&H1000:
	defb 048h,04ch,0efh,011h,03ah	;8211   HL=0:
	defb 04ah,0efh,00ch,010h,0d0h,03ah	;8216   J=&HD010:
	defb 08dh,00eh,04ch,004h	;821c   GOSUB1100
	defb 000h
l70_fin:

; La pantalla: numeros, lupa y tablas
l100:	defw l100_fin,100		;8221   100
	defb 09fh	;8225   CLS
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;8227   110
	defb 082h,04ah,0efh,011h,0d9h,018h,03ah	;822b   FORJ=0TO7:
	defb 0d8h,00fh,016h,02ch,012h,0f1h,04ah,03ah	;8232   LOCATE22,1+J:
	defb 091h,0ffh,09bh,028h,04ah,029h,03bh,03ah	;823a   PRINTHEX$(J);:
	defb 083h,03ah	;8242   NEXT:
	defb 0d8h,012h,02ch,011h,03ah	;8244   LOCATE1,0:
	defb 091h,022h,04eh,04fh,02eh,020h,020h,048h,022h,03bh,0dbh,00fh,00dh,029h,03bh,022h,030h,020h,034h,020h,038h,020h,043h,022h	;8249   PRINT"NO.  H";TAB(13);"0 4 8 C";TAB(25);"X Y PC";
	defb 03bh,0dbh,00fh,019h,029h,03bh,022h,058h,020h,059h,020h,050h,043h,022h,03bh	;8261
	defb 000h
l110_fin:
l120:	defw l120_fin,120		;8271   120
	defb 04ah,0efh,0ddh,012h,028h,011h,029h,03ah	;8275   J=USR1(0):
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;827d   J=USR3(0):
	defb 04ah,0efh,0ddh,015h,028h,011h,029h	;8285   J=USR4(0)
	defb 000h
l120_fin:
l140:	defw l140_fin,140		;828d   140
	defb 08dh,00eh,010h,027h	;8291   GOSUB10000
	defb 000h
l140_fin:

; STOP y los errores de disco
l150:	defw l150_fin,150		;8296   150
	defb 095h,020h,090h,020h,08dh,020h,00eh,030h,0f2h,03ah	;829a   ON STOP GOSUB 62000:
	defb 090h,020h,095h	;82a4   STOP ON
	defb 000h
l150_fin:
l160:	defw l160_fin,160		;82a8   160
	defb 095h,020h,0a6h,020h,089h,020h,00eh,024h,0f4h	;82ac   ON ERROR GOTO 62500
	defb 000h
l160_fin:

; Las teclas del menu
l170:	defw l170_fin,170		;82b6   170
	defb 042h,052h,024h,0efh,022h,031h,032h,033h,034h,035h,036h,037h,038h,039h,030h,022h,0f1h,0ffh,096h,028h,00fh,00ch,029h	;82ba   BR$="1234567890"+CHR$(12)
	defb 000h
l170_fin:

; El menu, de diez ordenes
l200:	defw l200_fin,200		;82d2   200
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;82d6   LOCATE12,10:
	defb 091h,022h,031h,02eh,02eh,045h,044h,049h,054h,020h,043h,048h,041h,04eh,047h,045h,022h,03ah	;82dd   PRINT"1..EDIT CHANGE":
	defb 0d8h,00fh,00ch,02ch,00fh,00bh,03ah	;82ef   LOCATE12,11:
	defb 091h,022h,032h,02eh,02eh,044h,055h,04dh,050h,020h,043h,048h,041h,04eh,047h,045h,022h,03ah	;82f6   PRINT"2..DUMP CHANGE":
	defb 0d8h,00fh,00ch,02ch,00fh,00ch,03ah	;8308   LOCATE12,12:
	defb 091h,022h,033h,02eh,02eh,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h,022h,03bh,03ah	;830f   PRINT"3..SPRITE SET";:
	defb 0d8h,00fh,00ch,02ch,00fh,00dh,03ah	;8321   LOCATE12,13:
	defb 091h,022h,034h,02eh,02eh,04dh,04fh,056h,049h,04eh,047h,022h	;8328   PRINT"4..MOVING"
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;8335   210
	defb 0d8h,00fh,00ch,02ch,00fh,00eh,03ah	;8339   LOCATE12,14:
	defb 091h,022h,035h,02eh,02eh,04dh,041h,047h,020h,04fh,04eh,02dh,04fh,046h,046h,022h,03ah	;8340   PRINT"5..MAG ON-OFF":
	defb 0d8h,00fh,00ch,02ch,00fh,00fh,03ah	;8351   LOCATE12,15:
	defb 091h,022h,036h,02eh,02eh,053h,041h,056h,045h,02ch,04ch,04fh,041h,044h,02ch,056h,045h,052h,049h,046h,059h,022h,03bh,03ah	;8358   PRINT"6..SAVE,LOAD,VERIFY";:
	defb 0d8h,00fh,00ch,02ch,00fh,010h,03ah	;8370   LOCATE12,16:
	defb 091h,022h,037h,02eh,02eh,050h,041h,054h,02eh,020h,043h,04fh,050h,059h,022h,03bh,03ah	;8377   PRINT"7..PAT. COPY";:
	defb 0d8h,00fh,00ch,02ch,00fh,011h,03ah	;8388   LOCATE12,17:
	defb 091h,022h,038h,02eh,02eh,053h,048h,049h,046h,054h,02ch,04eh,045h,047h,02ch,052h,045h,056h,022h,03bh	;838f   PRINT"8..SHIFT,NEG,REV";
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;83a4   220
	defb 0d8h,00fh,00ch,02ch,00fh,012h,03ah	;83a8   LOCATE12,18:
	defb 091h,022h,039h,02eh,02eh,044h,041h,054h,041h,020h,050h,055h,053h,048h,02ch,050h,04fh,050h,022h,03bh,03ah	;83af   PRINT"9..DATA PUSH,POP";:
	defb 0d8h,00fh,00ch,02ch,00fh,013h,03ah	;83c4   LOCATE12,19:
	defb 091h,022h,030h,02eh,02eh,053h,043h,052h,045h,045h,04eh,020h,041h,047h,041h,049h,04eh,022h,03bh	;83cb   PRINT"0..SCREEN AGAIN";
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;83df   230
	defb 0d8h,00fh,00dh,02ch,00fh,017h,03ah	;83e3   LOCATE13,23:
	defb 091h,022h,050h,04ch,045h,041h,053h,045h,020h,04bh,045h,059h,020h,049h,04eh,020h,022h,03bh	;83ea   PRINT"PLEASE KEY IN ";
	defb 000h
l230_fin:

; Espera una tecla y va a su orden
l290:	defw l290_fin,290		;83fd   290
	defb 098h,052h,051h,02ch,04dh,044h	;8401   POKERQ,MD
	defb 000h
l290_fin:
l300:	defw l300_fin,300		;8408   300
	defb 049h,024h,0efh,0ech,03ah	;840c   I$=INKEY$:
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;8411   IFI$=""THEN
	defb 00eh,02ch,001h,020h	;8418   300 
	defb 03ah,0a1h,020h,049h,0efh,0e5h,028h,042h,052h,024h,02ch,049h,024h,029h,03ah	;841c   ELSE I=INSTR(BR$,I$):
	defb 08bh,049h,0efh,011h,0dah	;842b   IFI=0THEN
	defb 00eh,02ch,001h	;8430   300
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;8434   310
	defb 098h,052h,051h,02ch,011h	;8438   POKERQ,0
	defb 000h
l310_fin:
l320:	defw l320_fin,320		;843e   320
	defb 095h,020h,049h,020h,089h,020h,00eh,0c2h,001h,02ch,00eh,0f4h,001h,02ch,00eh,026h,002h,02ch,00eh,08ah,002h,02ch,00eh,090h	;8442   ON I GOTO 450,500,550,650,400,800,2000,1200,1400,100,420
	defb 001h,02ch,00eh,020h,003h,02ch,00eh,0d0h,007h,02ch,00eh,0b0h,004h,02ch,00eh,078h,005h,02ch,00eh,064h,000h,02ch,00eh,0a4h	;845a
	defb 001h	;8472
	defb 000h
l320_fin:

; Borra el trozo del menu y vuelve
l350:	defw l350_fin,350		;8474   350
	defb 08dh,00eh,0e8h,003h,03ah	;8478   GOSUB1000:
	defb 089h,00eh,0c8h,000h	;847d   GOTO200
	defb 000h
l350_fin:

; 5: sprites al doble, y separa sus sitios
l400:	defw l400_fin,400		;8482   400
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f8h,020h,012h,03ah	;8486   VDP(1)=VDP(1)XOR 1:
	defb 04ah,0efh,013h,0f5h,028h,028h,0c8h,028h,012h,029h,0f6h,012h,029h,0f3h,013h,029h	;8493   J=2^((VDP(1)AND1)*2)
	defb 000h
l400_fin:
l410:	defw l410_fin,410		;84a4   410
	defb 082h,04ah,030h,0efh,012h,0d9h,018h,03ah	;84a8   FORJ0=1TO7:
	defb 04ah,031h,0efh,00ch,000h,01fh,0f1h,04ah,030h,0f3h,015h,03ah	;84b0   J1=&H1F00+J0*4:
	defb 0c6h,04ah,031h,02ch,028h,0ffh,098h,028h,00ch,000h,01fh,029h,0f1h,028h,0ffh,098h,028h,04ah,031h,029h,0f2h,0ffh,098h,028h	;84bc   VPOKEJ1,(VPEEK(&H1F00)+(VPEEK(J1)-VPEEK(&H1F00))*J/2)AND255:
	defb 00ch,000h,01fh,029h,029h,0f3h,04ah,0f4h,013h,029h,0f6h,00fh,0ffh,03ah	;84d4
	defb 0c6h,04ah,031h,0f1h,012h,02ch,028h,0ffh,098h,028h,00ch,001h,01fh,029h,0f1h,028h,0ffh,098h,028h,04ah,031h,0f1h,012h,029h	;84e2   VPOKEJ1+1,(VPEEK(&H1F01)+(VPEEK(J1+1)-VPEEK(&H1F01))*J/2)AND255:
	defb 0f2h,0ffh,098h,028h,00ch,001h,01fh,029h,029h,0f3h,04ah,0f4h,013h,029h,0f6h,00fh,0ffh,03ah	;84fa
	defb 083h,03ah	;850c   NEXT:
	defb 04ah,0efh,0ddh,012h,028h,011h,029h,03ah	;850e   J=USR1(0):
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;8516   J=USR3(0):
	defb 089h,00eh,0c8h,000h	;851e   GOTO200
	defb 000h
l410_fin:

; CLS: borra el dibujo que se esta editando
l420:	defw l420_fin,420		;8523   420
	defb 042h,043h,0efh,00ch,020h,000h,03ah	;8527   BC=&H20:
	defb 048h,04ch,0efh,0ffh,097h,028h,052h,051h,0f1h,012h,029h,0f3h,019h,0f1h,00ch,000h,010h,03ah	;852e   HL=PEEK(RQ+1)*8+&H1000:
	defb 098h,052h,051h,0f1h,00fh,0ceh,02ch,011h,03ah	;8540   POKERQ+206,0:
	defb 04ah,0efh,00ch,012h,0d0h,03ah	;8549   J=&HD012:
	defb 08dh,00eh,04ch,004h,03ah	;854f   GOSUB1100:
	defb 04ah,0efh,0ddh,012h,028h,011h,029h,03ah	;8554   J=USR1(0):
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;855c   J=USR3(0):
	defb 04ah,0efh,0ddh,015h,028h,011h,029h,03ah	;8564   J=USR4(0):
	defb 089h,00eh,0c8h,000h	;856c   GOTO200
	defb 000h
l420_fin:

; 1: que dibujo se edita
l450:	defw l450_fin,450		;8571   450
	defb 08dh,00eh,0e8h,003h,03ah	;8575   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;857a   LOCATE12,10:
	defb 049h,024h,0efh,022h,022h,03ah	;8581   I$="":
	defb 085h,022h,04eh,045h,057h,020h,04eh,04fh,02eh,022h,03bh,049h,024h,03ah	;8587   INPUT"NEW NO.";I$:
	defb 049h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,049h,024h,029h,03ah	;8595   I=VAL("&H"+I$):
	defb 08bh,020h,049h,024h,0efh,022h,022h,0dah	;85a3   IF I$=""THEN
	defb 020h,049h,0efh,0ffh,097h,028h,052h,051h,0f1h,012h,029h	;85ab    I=PEEK(RQ+1)
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;85b7   460
	defb 049h,0efh,049h,020h,0f6h,020h,00ch,0fch,000h,03ah	;85bb   I=I AND &HFC:
	defb 098h,020h,052h,051h,0f1h,012h,02ch,049h,03ah	;85c5   POKE RQ+1,I:
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;85ce   J=USR3(0):
	defb 089h,00eh,05eh,001h	;85d6   GOTO350
	defb 000h
l460_fin:

; 2: que dibujos se ven en la tabla, con los cursores
l500:	defw l500_fin,500		;85db   500
	defb 08dh,00eh,0e8h,003h,03ah	;85df   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;85e4   LOCATE12,10:
	defb 091h,022h,050h,04ch,045h,041h,053h,045h,020h,043h,055h,052h,053h,04fh,052h,020h,04bh,045h,059h,022h,03bh	;85eb   PRINT"PLEASE CURSOR KEY";
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;8601   510
	defb 049h,024h,0efh,0ech,03ah	;8605   I$=INKEY$:
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;860a   IFI$=""THEN
	defb 00eh,0feh,001h	;8611   510
	defb 03ah,0a1h,08bh,049h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,0dah	;8614   ELSEIFI$=CHR$(13)THEN
	defb 00eh,05eh,001h	;8621   350
	defb 03ah,0a1h,08bh,049h,024h,0efh,0ffh,096h,028h,00fh,01eh,029h,0dah	;8624   ELSEIFI$=CHR$(30)THEN
	defb 098h,052h,051h,0f1h,013h,02ch,028h,0ffh,097h,028h,052h,051h,0f1h,013h,029h,0f2h,00fh,010h,029h,0f6h,00fh,0ffh,03ah	;8631   POKERQ+2,(PEEK(RQ+2)-16)AND255:
	defb 04ah,0efh,0ddh,015h,028h,011h,029h,03ah	;8648   J=USR4(0):
	defb 089h,00eh,0feh,001h	;8650   GOTO510
	defb 03ah,0a1h,08bh,049h,024h,0efh,0ffh,096h,028h,00fh,01fh,029h,0dah	;8654   ELSEIFI$=CHR$(31)THEN
	defb 098h,052h,051h,0f1h,013h,02ch,028h,0ffh,097h,028h,052h,051h,0f1h,013h,029h,0f1h,00fh,010h,029h,0f6h,00fh,0ffh,03ah	;8661   POKERQ+2,(PEEK(RQ+2)+16)AND255:
	defb 04ah,0efh,0ddh,015h,028h,011h,029h,03ah	;8678   J=USR4(0):
	defb 089h,00eh,0feh,001h	;8680   GOTO510
	defb 03ah,0a1h,00eh,0feh,001h	;8684   ELSE510
	defb 000h
l510_fin:

; 3: pone un dibujo y un color a uno de los ocho sprites
l550:	defw l550_fin,550		;868a   550
	defb 08dh,00eh,0e8h,003h,03ah	;868e   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;8693   LOCATE12,10:
	defb 091h,022h,053h,045h,054h,020h,04eh,04fh,02eh,028h,030h,02dh,037h,029h,03fh,022h,03bh,03ah	;869a   PRINT"SET NO.(0-7)?";:
	defb 08dh,00eh,080h,002h,03ah	;86ac   GOSUB640:
	defb 08bh,020h,049h,0efh,00fh,00ah,020h,0dah	;86b1   IF I=10 THEN
	defb 020h,04ah,0efh,0ffh,097h,028h,052h,051h,0f1h,014h,029h,020h	;86b9    J=PEEK(RQ+3) 
	defb 03ah,0a1h,020h,08bh,020h,049h,0eeh,018h,0dah	;86c5   ELSE IF I>7THEN
	defb 00eh,05eh,001h,020h	;86ce   350 
	defb 03ah,0a1h,020h,098h,052h,051h,0f1h,014h,02ch,049h,03ah	;86d2   ELSE POKERQ+3,I:
	defb 04ah,0efh,049h,03ah	;86dd   J=I:
	defb 08dh,00eh,010h,027h	;86e1   GOSUB10000
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;86e6   560
	defb 0d8h,00fh,00ch,02ch,00fh,00bh,03ah	;86ea   LOCATE12,11:
	defb 049h,024h,0efh,022h,022h,03ah	;86f1   I$="":
	defb 085h,022h,050h,041h,054h,02eh,04eh,04fh,02eh,022h,03bh,049h,024h,03ah	;86f7   INPUT"PAT.NO.";I$:
	defb 049h,0efh,0ffh,094h,028h,022h,026h,068h,022h,0f1h,049h,024h,029h,03ah	;8705   I=VAL("&h"+I$):
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;8713   IFI$=""THEN
	defb 00eh,03ah,002h,020h	;871a   570 
	defb 03ah,0a1h,020h,049h,0efh,049h,020h,0f6h,020h,00ch,0fch,000h,03ah	;871e   ELSE I=I AND &HFC:
	defb 0c6h,020h,0c9h,028h,019h,029h,0f1h,04ah,0f3h,015h,0f1h,013h,02ch,049h,03ah	;872b   VPOKE BASE(8)+J*4+2,I:
	defb 0d8h,00fh,01ch,02ch,012h,0f1h,04ah,03ah	;873a   LOCATE28,1+J:
	defb 091h,0ffh,082h,028h,022h,030h,022h,0f1h,0ffh,09bh,028h,049h,029h,02ch,013h,029h,03bh	;8742   PRINTRIGHT$("0"+HEX$(I),2);
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;8754   570
	defb 0d8h,00fh,00ch,02ch,00fh,00ch,03ah	;8758   LOCATE12,12:
	defb 049h,024h,0efh,022h,022h,03ah	;875f   I$="":
	defb 085h,022h,043h,04fh,04ch,04fh,052h,03dh,022h,03bh,049h,024h,03ah	;8765   INPUT"COLOR=";I$:
	defb 049h,0efh,0ffh,094h,028h,022h,026h,068h,022h,0f1h,049h,024h,029h,03ah	;8772   I=VAL("&h"+I$):
	defb 049h,0efh,049h,0f6h,00fh,00fh,03ah	;8780   I=IAND15:
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;8787   IFI$=""THEN
	defb 00eh,044h,002h,020h	;878e   580 
	defb 03ah,0a1h,020h,0c6h,020h,0c9h,028h,019h,029h,0f1h,04ah,0f3h,015h,0f1h,014h,02ch,049h,03ah	;8792   ELSE VPOKE BASE(8)+J*4+3,I:
	defb 0d8h,00fh,01eh,02ch,012h,0f1h,04ah,03ah	;87a4   LOCATE30,1+J:
	defb 091h,0ffh,09bh,028h,049h,029h,03bh	;87ac   PRINTHEX$(I);
	defb 000h
l570_fin:

; Lo ensenia en su color, con los numeros y las teclas 1 a F
l580:	defw l580_fin,580		;87b4   580
	defb 042h,043h,0efh,00ch,000h,010h,03ah	;87b8   BC=&H1000:
	defb 044h,045h,0efh,00ch,000h,0b8h,03ah	;87bf   DE=&HB800:
	defb 048h,04ch,0efh,00ch,000h,010h,03ah	;87c6   HL=&H1000:
	defb 04ah,0efh,00ch,00eh,0d0h,03ah	;87cd   J=&HD00E:
	defb 08dh,00eh,04ch,004h	;87d3   GOSUB1100
	defb 000h
l580_fin:
l585:	defw l585_fin,585		;87d8   585
	defb 0d8h,00fh,00ch,02ch,00fh,00dh,03ah	;87dc   LOCATE12,13:
	defb 091h,022h,052h,045h,054h,055h,052h,04eh,020h,054h,048h,045h,04eh,020h,04fh,04bh,022h,03ah	;87e3   PRINT"RETURN THEN OK":
	defb 098h,052h,051h,02ch,015h,0f1h,028h,04dh,044h,0f6h,013h,029h	;87f5   POKERQ,4+(MDAND2)
	defb 000h
l585_fin:
l590:	defw l590_fin,590		;8802   590
	defb 049h,024h,0efh,0ech,03ah	;8806   I$=INKEY$:
	defb 08bh,049h,024h,0efh,0ffh,096h,028h,00fh,018h,029h,0dah	;880b   IFI$=CHR$(24)THEN
	defb 098h,052h,051h,0f1h,014h,02ch,0ffh,097h,028h,052h,051h,0f1h,014h,029h,0f1h,012h,0f6h,018h,03ah	;8816   POKERQ+3,PEEK(RQ+3)+1AND7:
	defb 095h,0f2h,028h,0ffh,097h,028h,00ch,0afh,0fch,029h,0efh,012h,029h,08dh,00eh,010h,027h,03ah	;8829   ON-(PEEK(&HFCAF)=1)GOSUB10000:
	defb 089h,00eh,04eh,002h	;883b   GOTO590
	defb 03ah,0a1h,08bh,049h,024h,0f0h,0eeh,0ffh,096h,028h,00fh,00dh,029h,0dah	;883f   ELSEIFI$<>CHR$(13)THEN
	defb 049h,0efh,0e5h,028h,022h,031h,032h,033h,034h,035h,036h,037h,038h,039h,041h,042h,043h,044h,045h,046h,022h,02ch,049h,024h	;884d   I=INSTR("123456789ABCDEF",I$):
	defb 029h,03ah	;8865
	defb 08bh,049h,0efh,011h,0f7h,049h,024h,0efh,022h,022h,0dah	;8867   IFI=0ORI$=""THEN
	defb 00eh,04eh,002h	;8872   590
	defb 03ah,0a1h,0bdh,02ch,02ch,049h,03ah	;8875   ELSECOLOR,,I:
	defb 089h,00eh,04eh,002h	;887c   GOTO590
	defb 000h
l590_fin:
l591:	defw l591_fin,591		;8881   591
	defb 098h,052h,051h,02ch,011h,03ah	;8885   POKERQ,0:
	defb 08bh,0ffh,097h,028h,00ch,0afh,0fch,029h,0efh,012h,0dah	;888b   IFPEEK(&HFCAF)=1THEN
	defb 00eh,05eh,001h	;8896   350
	defb 03ah,0a1h,042h,043h,0efh,00ch,080h,000h,03ah	;8899   ELSEBC=&H80:
	defb 044h,045h,0efh,00ch,000h,0c7h,03ah	;88a2   DE=&HC700:
	defb 048h,04ch,0efh,00ch,000h,01fh,03ah	;88a9   HL=&H1F00:
	defb 04ah,0efh,00ch,00eh,0d0h,03ah	;88b0   J=&HD00E:
	defb 08dh,00eh,04ch,004h,03ah	;88b6   GOSUB1100:
	defb 0c5h,012h,03ah	;88bb   SCREEN1:
	defb 042h,043h,0efh,00ch,000h,010h,03ah	;88be   BC=&H1000:
	defb 044h,045h,0efh,00ch,000h,010h,03ah	;88c5   DE=&H1000:
	defb 048h,04ch,0efh,00ch,000h,0b8h,03ah	;88cc   HL=&HB800:
	defb 04ah,0efh,00ch,00ch,0d0h,03ah	;88d3   J=&HD00C:
	defb 08dh,00eh,04ch,004h,03ah	;88d9   GOSUB1100:
	defb 089h,00eh,064h,000h	;88de   GOTO100
	defb 000h
l591_fin:

; Lee una cifra
l640:	defw l640_fin,640		;88e3   640
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;88e7   I$=INPUT$(1):
	defb 049h,0efh,0e5h,028h,022h,030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,022h,0f1h,0ffh,096h,028h,00fh,00dh,029h,02ch	;88f0   I=INSTR("0123456789"+CHR$(13),I$):
	defb 049h,024h,029h,03ah	;8908
	defb 08bh,049h,0efh,011h,0dah	;890c   IFI=0THEN
	defb 00eh,080h,002h,020h	;8911   640 
	defb 03ah,0a1h,020h,091h,049h,024h,03bh,03ah	;8915   ELSE PRINTI$;:
	defb 049h,0efh,049h,0f2h,012h,03ah	;891d   I=I-1:
	defb 08eh	;8923   RETURN
	defb 000h
l640_fin:

; 4: los sprites en movimiento; se pueden guardar en MOVING.TAB
l650:	defw l650_fin,650		;8925   650
	defb 08dh,00eh,0e8h,003h,03ah	;8929   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;892e   LOCATE12,10:
	defb 091h,022h,04dh,04fh,056h,049h,04eh,047h,020h,022h,03bh,03ah	;8935   PRINT"MOVING ";:
	defb 08dh,00eh,0deh,003h,03ah	;8941   GOSUB990:
	defb 08bh,049h,0efh,011h,0dah	;8946   IFI=0THEN
	defb 04ah,0efh,0e5h,028h,022h,053h,073h,04ch,06ch,022h,02ch,049h,024h,029h,03ah	;894b   J=INSTR("SsLl",I$):
	defb 08bh,04ah,0efh,011h,0dah	;895a   IFJ=0THEN
	defb 00eh,094h,002h,020h	;895f   660 
	defb 03ah,0a1h,020h,091h,049h,024h,03bh,03ah	;8963   ELSE PRINTI$;:
	defb 08bh,04ah,0f0h,014h,0dah	;896b   IFJ<3THEN
	defb 08dh,00eh,01ah,004h,03ah	;8970   GOSUB1050:
	defb 0d0h,020h,022h,04dh,04fh,056h,049h,04eh,047h,02eh,054h,041h,042h,022h,02ch,00ch,000h,0c8h,02ch,00ch,07fh,0c9h,03ah	;8975   BSAVE "MOVING.TAB",&HC800,&HC97F:
	defb 089h,00eh,05eh,001h,020h	;898c   GOTO350 
	defb 03ah,0a1h,020h,0cfh,022h,04dh,04fh,056h,049h,04eh,047h,02eh,054h,041h,042h,022h,03ah	;8991   ELSE BLOAD"MOVING.TAB":
	defb 08dh,00eh,024h,004h,03ah	;89a2   GOSUB1060:
	defb 089h,00eh,0e4h,002h	;89a7   GOTO740
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;89ac   660
	defb 08bh,049h,0eeh,013h,020h,0dah	;89b0   IFI>2 THEN
	defb 020h,04dh,044h,0efh,04dh,044h,020h,0f7h,020h,013h,020h	;89b6    MD=MD OR 2 
	defb 03ah,0a1h,08bh,049h,0eeh,011h,0dah	;89c1   ELSEIFI>0THEN
	defb 020h,04dh,044h,0efh,04dh,044h,020h,0f6h,020h,00ch,0fdh,000h,03ah	;89c8    MD=MD AND &HFD:
	defb 089h,00eh,05eh,001h	;89d5   GOTO350
	defb 000h
l660_fin:

; La lista de dibujos por los que pasa cada sprite, y a que velocidad
l670:	defw l670_fin,670		;89da   670
	defb 0d8h,00fh,00ch,02ch,00fh,00bh,03ah	;89de   LOCATE12,11:
	defb 091h,022h,053h,045h,054h,020h,04eh,04fh,02eh,028h,030h,02dh,038h,029h,03fh,022h,03bh,03ah	;89e5   PRINT"SET NO.(0-8)?";:
	defb 0d8h,00fh,00dh,02ch,00fh,00ch,03ah	;89f7   LOCATE13,12:
	defb 091h,022h,028h,038h,020h,054h,048h,045h,04eh,020h,041h,04ch,04ch,029h,022h,03bh,03ah	;89fe   PRINT"(8 THEN ALL)";:
	defb 08dh,00eh,080h,002h,03ah	;8a0f   GOSUB640:
	defb 053h,04eh,0efh,049h,03ah	;8a14   SN=I:
	defb 08bh,020h,049h,0efh,019h,020h,0f7h,020h,049h,0efh,00fh,00ah,020h,0dah	;8a19   IF I=8 OR I=10 THEN
	defb 020h,04ah,0efh,0ffh,097h,028h,052h,051h,0f1h,014h,029h,020h	;8a27    J=PEEK(RQ+3) 
	defb 03ah,0a1h,020h,08bh,020h,049h,0eeh,019h,020h,0dah	;8a33   ELSE IF I>8 THEN
	defb 00eh,0e4h,002h,020h	;8a3d   740 
	defb 03ah,0a1h,020h,098h,052h,051h,0f1h,014h,02ch,049h,03ah	;8a41   ELSE POKERQ+3,I:
	defb 04ah,0efh,049h,03ah	;8a4c   J=I:
	defb 08dh,00eh,010h,027h	;8a50   GOSUB10000
	defb 000h
l670_fin:
l680:	defw l680_fin,680		;8a55   680
	defb 0d8h,00fh,00ch,02ch,00fh,00dh,03ah	;8a59   LOCATE12,13:
	defb 091h,022h,053h,050h,045h,045h,044h,020h,028h,030h,02dh,046h,046h,029h,022h,03bh,03ah	;8a60   PRINT"SPEED (0-FF)";:
	defb 0d8h,00fh,00dh,02ch,00fh,00eh,03ah	;8a71   LOCATE13,14:
	defb 091h,022h,028h,04eh,04fh,057h,020h,022h,03bh,0ffh,082h,028h,022h,030h,022h,0f1h,0ffh,09bh,028h,0ffh,097h,028h,052h,051h	;8a78   PRINT"(NOW ";RIGHT$("0"+HEX$(PEEK(RQ+160+J)),2);")";:
	defb 0f1h,00fh,0a0h,0f1h,04ah,029h,029h,02ch,013h,029h,03bh,022h,029h,022h,03bh,03ah	;8a90
	defb 049h,024h,0efh,022h,022h,03ah	;8aa0   I$="":
	defb 085h,049h,024h,03ah	;8aa6   INPUTI$:
	defb 049h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,049h,024h,029h,03ah	;8aaa   I=VAL("&H"+I$):
	defb 08bh,049h,024h,0eeh,022h,022h,0dah	;8ab8   IFI$>""THEN
	defb 020h,08bh,020h,053h,04eh,0f0h,0eeh,019h,0dah	;8abf    IF SN<>8THEN
	defb 020h,098h,020h,052h,051h,0f1h,00fh,0a0h,0f1h,04ah,02ch,049h,020h	;8ac8    POKE RQ+160+J,I 
	defb 03ah,0a1h,020h,082h,04ah,0efh,011h,0d9h,018h,03ah	;8ad5   ELSE FORJ=0TO7:
	defb 098h,052h,051h,0f1h,00fh,0a0h,0f1h,04ah,02ch,049h,03ah	;8adf   POKERQ+160+J,I:
	defb 083h	;8aea   NEXT
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;8aec   690
	defb 08bh,020h,053h,04eh,0efh,019h,0dah	;8af0   IF SN=8THEN
	defb 00eh,0e4h,002h,020h	;8af7   740 
	defb 03ah,0a1h,020h,08dh,00eh,0e8h,003h,03ah	;8afb   ELSE GOSUB1000:
	defb 082h,04ah,030h,0efh,011h,0d9h,014h,03ah	;8b03   FORJ0=0TO3:
	defb 0d8h,00fh,00ch,02ch,01ah,0f1h,04ah,030h,03ah	;8b0b   LOCATE12,9+J0:
	defb 082h,04ah,031h,0efh,011h,0d9h,014h,03ah	;8b14   FORJ1=0TO3:
	defb 091h,0ffh,082h,028h,022h,030h,022h,0f1h,0ffh,09bh,028h,0ffh,097h,028h,052h,051h,0f1h,00fh,020h,0f1h,04ah,0f3h,00fh,010h	;8b1c   PRINTRIGHT$("0"+HEX$(PEEK(RQ+32+J*16+J0*4+J1)),2);" ";:
	defb 0f1h,04ah,030h,0f3h,015h,0f1h,04ah,031h,029h,029h,02ch,013h,029h,03bh,022h,020h,022h,03bh,03ah	;8b34
	defb 083h,03ah	;8b47   NEXT:
	defb 083h	;8b49   NEXT
	defb 000h
l690_fin:
l700:	defw l700_fin,700		;8b4b   700
	defb 0d8h,020h,00fh,00dh,02ch,00fh,00eh,03ah	;8b4f   LOCATE 13,14:
	defb 091h,022h,052h,045h,054h,055h,052h,04eh,020h,054h,048h,045h,04eh,020h,045h,04eh,044h,022h,03bh,03ah	;8b57   PRINT"RETURN THEN END";:
	defb 0d8h,00fh,00ch,02ch,01ah	;8b6b   LOCATE12,9
	defb 000h
l700_fin:

; Edita la lista en la pantalla y la guarda en las variables del codigo
l710:	defw l710_fin,710		;8b71   710
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;8b75   I$=INPUT$(1):
	defb 049h,0efh,0ffh,095h,028h,049h,024h,029h,03ah	;8b7e   I=ASC(I$):
	defb 08bh,049h,0f0h,00fh,01ch,0dah	;8b87   IFI<28THEN
	defb 08bh,049h,0efh,00fh,00dh,0dah	;8b8d   IFI=13THEN
	defb 00eh,0d0h,002h	;8b93   720
	defb 03ah,0a1h,00eh,0c6h,002h,020h	;8b96   ELSE710 
	defb 03ah,0a1h,020h,091h,049h,024h,03bh,03ah	;8b9c   ELSE PRINTI$;:
	defb 04ah,030h,0efh,0ffh,091h,028h,011h,029h,0f2h,01ah,03ah	;8ba4   J0=POS(0)-9:
	defb 04ah,031h,0efh,0e8h,0f2h,01ah,03ah	;8baf   J1=CSRLIN-9:
	defb 04ah,032h,0efh,028h,04ah,030h,0fbh,014h,029h,03ah	;8bb6   J2=(J0MOD3):
	defb 08bh,04ah,032h,0efh,012h,0f6h,049h,0efh,00fh,01ch,0dah	;8bc0   IFJ2=1ANDI=28THEN
	defb 04ah,030h,0efh,04ah,030h,0f1h,013h,03ah	;8bcb   J0=J0+2:
	defb 089h,00eh,0c8h,002h	;8bd3   GOTO712
	defb 03ah,0a1h,08bh,04ah,032h,0efh,013h,0dah	;8bd7   ELSEIFJ2=2THEN
	defb 08bh,049h,0efh,00fh,01dh,0dah	;8bdf   IFI=29THEN
	defb 04ah,030h,0efh,04ah,030h,0f2h,013h,03ah	;8be5   J0=J0-2:
	defb 08bh,04ah,030h,0f0h,014h,0dah	;8bed   IFJ0<3THEN
	defb 04ah,030h,0efh,00fh,00dh,03ah	;8bf3   J0=13:
	defb 04ah,031h,0efh,04ah,031h,0f2h,012h,0f2h,028h,04ah,031h,0f0h,012h,029h	;8bf9   J1=J1-1-(J1<1)
	defb 03ah,0a1h,00eh,0cch,002h	;8c07   ELSE716
	defb 03ah,0a1h,04ah,030h,0efh,04ah,030h,0f1h,012h,03ah	;8c0c   ELSEJ0=J0+1:
	defb 089h,00eh,0c8h,002h	;8c16   GOTO712
	defb 03ah,0a1h,00eh,0c6h,002h	;8c1a   ELSE710
	defb 000h
l710_fin:
l712:	defw l712_fin,712		;8c20   712
	defb 08bh,04ah,030h,0eeh,00fh,00dh,0dah	;8c24   IFJ0>13THEN
	defb 04ah,030h,0efh,014h,03ah	;8c2b   J0=3:
	defb 04ah,031h,0efh,04ah,031h,0f1h,012h,0f1h,028h,04ah,031h,0eeh,013h,029h	;8c30   J1=J1+1+(J1>2)
	defb 000h
l712_fin:
l716:	defw l716_fin,716		;8c3f   716
	defb 0d8h,04ah,030h,0f1h,01ah,02ch,04ah,031h,0f1h,01ah,03ah	;8c43   LOCATEJ0+9,J1+9:
	defb 089h,00eh,0c6h,002h	;8c4e   GOTO710
	defb 000h
l716_fin:
l720:	defw l720_fin,720		;8c53   720
	defb 082h,04ah,030h,0efh,011h,0d9h,014h,03ah	;8c57   FORJ0=0TO3:
	defb 04ah,032h,0efh,0c9h,028h,016h,029h,0f1h,028h,01ah,0f1h,04ah,030h,029h,0f3h,00fh,020h,0f1h,00fh,00ch,03ah	;8c5f   J2=BASE(5)+(9+J0)*32+12:
	defb 082h,04ah,031h,0efh,011h,0d9h,014h,03ah	;8c74   FORJ1=0TO3:
	defb 04ah,033h,0efh,04ah,032h,0f1h,04ah,031h,0f3h,014h,03ah	;8c7c   J3=J2+J1*3:
	defb 0c6h,04ah,033h,0f1h,013h,02ch,0ffh,095h,028h,022h,02ah,022h,029h,03ah	;8c87   VPOKEJ3+2,ASC("*"):
	defb 04ah,033h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,096h,028h,0ffh,098h,028h,04ah,033h,029h,029h,0f1h,0ffh,096h	;8c95   J3=VAL("&H"+CHR$(VPEEK(J3))+CHR$(VPEEK(J3+1))):
	defb 028h,0ffh,098h,028h,04ah,033h,0f1h,012h,029h,029h,029h,03ah	;8cad
	defb 08bh,04ah,033h,0f0h,0eeh,00fh,0ffh,0dah	;8cb9   IFJ3<>255THEN
	defb 04ah,033h,0efh,04ah,033h,0f6h,00ch,0fch,000h	;8cc1   J3=J3AND&HFC
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;8ccb   730
	defb 098h,052h,051h,0f1h,00fh,020h,0f1h,04ah,0f3h,00fh,010h,0f1h,04ah,030h,0f3h,015h,0f1h,04ah,031h,02ch,04ah,033h,03ah	;8ccf   POKERQ+32+J*16+J0*4+J1,J3:
	defb 083h,03ah	;8ce6   NEXT:
	defb 083h	;8ce8   NEXT
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;8cea   740
	defb 082h,04ah,0efh,011h,0d9h,018h,03ah	;8cee   FORJ=0TO7:
	defb 098h,052h,051h,0f1h,00fh,0a8h,0f1h,04ah,02ch,011h,03ah	;8cf5   POKERQ+168+J,0:
	defb 098h,052h,051h,0f1h,00fh,0b0h,0f1h,04ah,02ch,00fh,0ffh,03ah	;8d00   POKERQ+176+J,255:
	defb 083h,03ah	;8d0c   NEXT:
	defb 089h,00eh,05eh,001h	;8d0e   GOTO350
	defb 000h
l740_fin:

; 6: cinta o disco, guardar, cargar o comparar, y el directorio
l800:	defw l800_fin,800		;8d13   800
	defb 08dh,00eh,0e8h,003h,03ah	;8d17   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;8d1c   LOCATE12,10:
	defb 091h,022h,054h,041h,050h,045h,03ah,044h,049h,053h,04bh,020h,028h,054h,02fh,044h,029h,022h,03bh,03ah	;8d23   PRINT"TAPE:DISK (T/D)";:
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;8d37   I$=INPUT$(1):
	defb 049h,0efh,0e5h,028h,022h,054h,074h,044h,064h,022h,02ch,049h,024h,029h,03ah	;8d40   I=INSTR("TtDd",I$):
	defb 08bh,049h,0efh,011h,0dah	;8d4f   IFI=0THEN
	defb 00eh,05eh,001h,020h	;8d54   350 
	defb 03ah,0a1h,020h,091h,049h,024h,03bh,03ah	;8d58   ELSE PRINTI$;:
	defb 044h,04dh,0efh,0ffh,085h,028h,028h,049h,0f1h,012h,029h,0f4h,013h,029h	;8d60   DM=INT((I+1)/2)
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;8d6f   810
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,0f1h,044h,04dh,03ah	;8d73   LOCATE12,10+DM:
	defb 091h,022h,053h,041h,056h,045h,03ah,04ch,04fh,041h,044h,022h,03bh,03ah	;8d7d   PRINT"SAVE:LOAD";:
	defb 08bh,044h,04dh,0efh,013h,0dah	;8d8b   IFDM=2THEN
	defb 0d8h,00fh,00ch,02ch,00fh,00bh,03ah	;8d91   LOCATE12,11:
	defb 091h,022h,044h,049h,052h,020h,028h,041h,02fh,042h,029h,022h,03bh	;8d98   PRINT"DIR (A/B)";
	defb 000h
l810_fin:
l820:	defw l820_fin,820		;8da6   820
	defb 0d8h,00fh,00ch,02ch,00fh,00bh,0f1h,044h,04dh,03ah	;8daa   LOCATE12,11+DM:
	defb 091h,022h,056h,045h,052h,049h,046h,059h,020h,028h,053h,02fh,04ch,02fh,056h,029h,022h,03bh,03ah	;8db4   PRINT"VERIFY (S/L/V)";:
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;8dc7   I$=INPUT$(1):
	defb 049h,0efh,0e5h,028h,022h,053h,073h,04ch,06ch,056h,076h,041h,061h,042h,062h,022h,02ch,049h,024h,029h,03ah	;8dd0   I=INSTR("SsLlVvAaBb",I$):
	defb 08bh,049h,0efh,011h,0dah	;8de5   IFI=0THEN
	defb 00eh,05eh,001h,020h	;8dea   350 
	defb 03ah,0a1h,020h,091h,049h,024h,03bh,03ah	;8dee   ELSE PRINTI$;:
	defb 054h,04dh,0efh,0ffh,085h,028h,028h,049h,0f1h,012h,029h,0f4h,013h,029h,03ah	;8df6   TM=INT((I+1)/2):
	defb 095h,020h,054h,04dh,020h,089h,020h,00eh,052h,003h,02ch,00eh,084h,003h,02ch,00eh,084h,003h	;8e05   ON TM GOTO 850,900,900
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;8e18   830
	defb 08bh,020h,044h,04dh,0efh,012h,020h,0dah	;8e1c   IF DM=1 THEN
	defb 00eh,05eh,001h,020h	;8e24   350 
	defb 03ah,0a1h,020h,08dh,00eh,0e8h,003h,03ah	;8e28   ELSE GOSUB1000:
	defb 053h,055h,0efh,01ah,03ah	;8e30   SU=9:
	defb 053h,04ch,0efh,00fh,00ch,03ah	;8e35   SL=12:
	defb 053h,044h,0efh,00fh,017h,03ah	;8e3b   SD=23:
	defb 053h,052h,0efh,00fh,01eh,03ah	;8e41   SR=30:
	defb 08dh,00eh,000h,0fah,03ah	;8e47   GOSUB64000:
	defb 0b7h,020h,049h,024h,0f1h,022h,03ah,02ah,02eh,053h,050h,052h,022h,03ah	;8e4c   FILES I$+":*.SPR":
	defb 091h,0ffh,0a6h,028h,054h,04dh,0f2h,015h,029h,03bh,022h,046h,052h,045h,045h,022h,03ah	;8e5a   PRINTDSKF(TM-4);"FREE":
	defb 091h,022h,041h,04eh,059h,020h,04bh,045h,059h,020h,054h,048h,045h,04eh,020h,045h,04eh,044h,022h,03bh	;8e6b   PRINT"ANY KEY THEN END";
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;8e80   840
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;8e84   I$=INPUT$(1):
	defb 053h,055h,0efh,011h,03ah	;8e8d   SU=0:
	defb 053h,044h,0efh,00fh,017h,03ah	;8e92   SD=23:
	defb 053h,04ch,0efh,011h,03ah	;8e98   SL=0:
	defb 053h,052h,0efh,00fh,01fh,03ah	;8e9d   SR=31:
	defb 08dh,00eh,000h,0fah,03ah	;8ea3   GOSUB64000:
	defb 089h,00eh,05eh,001h	;8ea8   GOTO350
	defb 000h
l840_fin:

; Guarda los dibujos en un .SPR y lo demas en un .ATR
l850:	defw l850_fin,850		;8ead   850
	defb 042h,043h,0efh,00ch,000h,008h,03ah	;8eb1   BC=&H800:
	defb 044h,045h,0efh,00ch,000h,0c8h,03ah	;8eb8   DE=&HC800:
	defb 048h,04ch,0efh,00ch,000h,010h,03ah	;8ebf   HL=&H1000:
	defb 04ah,0efh,00ch,00eh,0d0h,03ah	;8ec6   J=&HD00E:
	defb 08dh,00eh,04ch,004h	;8ecc   GOSUB1100
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;8ed1   860
	defb 0d8h,00fh,00ch,02ch,00fh,00eh,03ah	;8ed5   LOCATE12,14:
	defb 091h,022h,046h,049h,04ch,045h,020h,04eh,041h,04dh,045h,020h,028h,04dh,041h,058h,020h,036h,029h,022h,03bh,03ah	;8edc   PRINT"FILE NAME (MAX 6)";:
	defb 0d8h,00fh,00ch,02ch,00fh,00fh,03ah	;8ef2   LOCATE12,15:
	defb 046h,049h,024h,0efh,022h,022h,03ah	;8ef9   FI$="":
	defb 085h,020h,046h,049h,024h,03ah	;8f00   INPUT FI$:
	defb 08bh,046h,049h,024h,0efh,022h,022h,0dah	;8f06   IFFI$=""THEN
	defb 00eh,05ch,003h	;8f0e   860
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;8f12   870
	defb 08bh,020h,044h,04dh,0efh,012h,0dah	;8f16   IF DM=1THEN
	defb 020h,0d8h,00fh,00ch,02ch,00fh,010h,03ah	;8f1d    LOCATE12,16:
	defb 08dh,00eh,0deh,003h,03ah	;8f25   GOSUB990:
	defb 08bh,049h,0f0h,014h,0dah	;8f2a   IFI<3THEN
	defb 00eh,05eh,001h,020h	;8f2f   350 
	defb 03ah,0a1h,020h,0d8h,00fh,00ch,02ch,00fh,011h,03ah	;8f33   ELSE LOCATE12,17:
	defb 091h,022h,053h,041h,056h,049h,04eh,047h,02eh,02eh,022h,03bh,03ah	;8f3d   PRINT"SAVING..";:
	defb 0d0h,020h,022h,043h,041h,053h,03ah,022h,0f1h,046h,049h,024h,02ch,00ch,000h,0c8h,02ch,00ch,0ffh,0cfh,03ah	;8f4a   BSAVE "CAS:"+FI$,&HC800,&HCFFF:
	defb 0d8h,00fh,00ch,02ch,00fh,011h,03ah	;8f5f   LOCATE12,17:
	defb 091h,022h,043h,04fh,04dh,050h,04ch,045h,054h,045h,022h,03ah	;8f66   PRINT"COMPLETE":
	defb 089h,00eh,07ah,003h	;8f72   GOTO890
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;8f77   880
	defb 0d8h,00fh,00ch,02ch,00fh,010h,03ah	;8f7b   LOCATE12,16:
	defb 08dh,00eh,0d4h,003h,03ah	;8f82   GOSUB980:
	defb 0d8h,00fh,00ch,02ch,00fh,011h,03ah	;8f87   LOCATE12,17:
	defb 08dh,00eh,0deh,003h,03ah	;8f8e   GOSUB990:
	defb 08bh,049h,0f0h,014h,0dah	;8f93   IFI<3THEN
	defb 00eh,05eh,001h,020h	;8f98   350 
	defb 03ah,0a1h,020h,0d0h,020h,046h,049h,024h,0f1h,022h,02eh,053h,050h,052h,022h,02ch,00ch,000h,0c8h,02ch,00ch,0ffh,0cfh	;8f9c   ELSE BSAVE FI$+".SPR",&HC800,&HCFFF
	defb 000h
l880_fin:
l882:	defw l882_fin,882		;8fb4   882
	defb 08dh,00eh,01ah,004h,03ah	;8fb8   GOSUB1050:
	defb 0d0h,020h,046h,049h,024h,0f1h,022h,02eh,041h,054h,052h,022h,02ch,00ch,000h,0c8h,02ch,00ch,07fh,0c9h,03ah	;8fbd   BSAVE FI$+".ATR",&HC800,&HC97F:
	defb 0d8h,00fh,00ch,02ch,00fh,012h,03ah	;8fd2   LOCATE12,18:
	defb 091h,022h,043h,04fh,04dh,050h,04ch,045h,054h,045h,022h	;8fd9   PRINT"COMPLETE"
	defb 000h
l882_fin:
l890:	defw l890_fin,890		;8fe5   890
	defb 0d8h,00fh,00ch,02ch,00fh,013h,03ah	;8fe9   LOCATE12,19:
	defb 091h,022h,041h,04eh,059h,020h,04bh,045h,059h,020h,054h,048h,045h,04eh,020h,045h,04eh,044h,022h,03bh,03ah	;8ff0   PRINT"ANY KEY THEN END";:
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;9005   I$=INPUT$(1):
	defb 089h,00eh,05eh,001h	;900e   GOTO350
	defb 000h
l890_fin:

; Carga o compara
l900:	defw l900_fin,900		;9013   900
	defb 0d8h,00fh,00ch,02ch,00fh,00eh,03ah	;9017   LOCATE12,14:
	defb 091h,022h,046h,049h,04ch,045h,020h,04eh,041h,04dh,045h,020h,028h,04dh,041h,058h,020h,036h,029h,022h,03bh,03ah	;901e   PRINT"FILE NAME (MAX 6)";:
	defb 046h,049h,024h,0efh,022h,022h,03ah	;9034   FI$="":
	defb 0d8h,00fh,00ch,02ch,00fh,00fh,03ah	;903b   LOCATE12,15:
	defb 085h,020h,046h,049h,024h	;9042   INPUT FI$
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;9048   910
	defb 08bh,020h,044h,04dh,0efh,012h,0dah	;904c   IF DM=1THEN
	defb 020h,0d8h,00fh,00ch,02ch,00fh,010h,03ah	;9053    LOCATE12,16:
	defb 08dh,00eh,0deh,003h,03ah	;905b   GOSUB990:
	defb 08bh,049h,0f0h,014h,0dah	;9060   IFI<3THEN
	defb 00eh,05eh,001h,020h	;9065   350 
	defb 03ah,0a1h,020h,0d8h,00fh,00ch,02ch,00fh,011h,03ah	;9069   ELSE LOCATE12,17:
	defb 091h,022h,04ch,04fh,041h,044h,049h,04eh,047h,02eh,02eh,022h,03bh,03ah	;9073   PRINT"LOADING..";:
	defb 045h,052h,0efh,011h,03ah	;9081   ER=0:
	defb 0cfh,020h,022h,043h,041h,053h,03ah,022h,0f1h,046h,049h,024h,03ah	;9086   BLOAD "CAS:"+FI$:
	defb 0d8h,00fh,00ch,02ch,00fh,012h,03ah	;9093   LOCATE12,18:
	defb 08bh,045h,052h,0efh,012h,0dah	;909a   IFER=1THEN
	defb 091h,022h,04ch,04fh,041h,044h,020h,045h,052h,052h,04fh,052h,022h,03ah	;90a0   PRINT"LOAD ERROR":
	defb 089h,00eh,07ah,003h,020h	;90ae   GOTO890 
	defb 03ah,0a1h,020h,00eh,0a2h,003h	;90b3   ELSE 930
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;90ba   920
	defb 0d8h,00fh,00ch,02ch,00fh,010h,03ah	;90be   LOCATE12,16:
	defb 08dh,00eh,0d4h,003h,03ah	;90c5   GOSUB980:
	defb 08bh,020h,042h,046h,0efh,012h,0dah	;90ca   IF BF=1THEN
	defb 00eh,07ah,003h,020h	;90d1   890 
	defb 03ah,0a1h,020h,0d8h,00fh,00ch,02ch,00fh,011h,03ah	;90d5   ELSE LOCATE12,17:
	defb 08dh,00eh,0deh,003h,03ah	;90df   GOSUB990:
	defb 08bh,049h,0f0h,014h,0dah	;90e4   IFI<3THEN
	defb 00eh,05eh,001h,020h	;90e9   350 
	defb 03ah,0a1h,020h,0cfh,020h,046h,049h,024h,0f1h,022h,02eh,053h,050h,052h,022h,03ah	;90ed   ELSE BLOAD FI$+".SPR":
	defb 0d8h,00fh,00ch,02ch,00fh,012h	;90fd   LOCATE12,18
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;9104   930
	defb 08bh,020h,054h,04dh,0efh,014h,020h,0dah	;9108   IF TM=3 THEN
	defb 020h,00eh,0b6h,003h,020h	;9110    950 
	defb 03ah,0a1h,020h,042h,043h,0efh,00ch,000h,008h,03ah	;9115   ELSE BC=&H800:
	defb 044h,045h,0efh,00ch,000h,010h,03ah	;911f   DE=&H1000:
	defb 048h,04ch,0efh,00ch,000h,0c8h,03ah	;9126   HL=&HC800:
	defb 04ah,0efh,00ch,00ch,0d0h,03ah	;912d   J=&HD00C:
	defb 08dh,00eh,04ch,004h	;9133   GOSUB1100
	defb 000h
l930_fin:
l932:	defw l932_fin,932		;9138   932
	defb 08bh,020h,044h,04dh,0efh,013h,0dah	;913c   IF DM=2THEN
	defb 020h,042h,046h,0efh,011h,03ah	;9143    BF=0:
	defb 0cfh,020h,046h,049h,024h,0f1h,022h,02eh,041h,054h,052h,022h,03ah	;9149   BLOAD FI$+".ATR":
	defb 08bh,042h,046h,0efh,011h,0dah	;9156   IFBF=0THEN
	defb 020h,08dh,00eh,024h,004h	;915c    GOSUB1060
	defb 000h
l932_fin:
l940:	defw l940_fin,940		;9162   940
	defb 04ah,0efh,0ddh,012h,028h,011h,029h,03ah	;9166   J=USR1(0):
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;916e   J=USR3(0):
	defb 04ah,0efh,0ddh,015h,028h,011h,029h,03ah	;9176   J=USR4(0):
	defb 089h,00eh,07ah,003h	;917e   GOTO890
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;9183   950
	defb 042h,043h,0efh,00ch,000h,008h,03ah	;9187   BC=&H800:
	defb 044h,045h,0efh,00ch,000h,0c8h,03ah	;918e   DE=&HC800:
	defb 048h,04ch,0efh,00ch,000h,010h,03ah	;9195   HL=&H1000:
	defb 04ah,0efh,00ch,014h,0d0h,03ah	;919c   J=&HD014:
	defb 08dh,00eh,04ch,004h	;91a2   GOSUB1100
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;91a7   960
	defb 0d8h,00fh,00ch,02ch,00fh,012h,03ah	;91ab   LOCATE12,18:
	defb 08bh,020h,0ffh,097h,028h,052h,051h,0f1h,00fh,0cfh,029h,0eeh,011h,0dah	;91b2   IF PEEK(RQ+207)>0THEN
	defb 091h,022h,056h,045h,052h,049h,046h,059h,020h,045h,052h,052h,04fh,052h,022h,020h	;91c0   PRINT"VERIFY ERROR" 
	defb 03ah,0a1h,020h,091h,022h,056h,045h,052h,049h,046h,059h,020h,04fh,04bh,022h,03bh	;91d0   ELSE PRINT"VERIFY OK";
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;91e1   970
	defb 089h,00eh,07ah,003h	;91e5   GOTO890
	defb 000h
l970_fin:

; Mira si el fichero ya existe
l980:	defw l980_fin,980		;91ea   980
	defb 042h,046h,0efh,011h,03ah	;91ee   BF=0:
	defb 0b0h,020h,046h,049h,024h,0f1h,022h,02eh,053h,050h,052h,022h,020h,082h,020h,085h,020h,041h,053h,023h,012h,03ah	;91f3   OPEN FI$+".SPR" FOR INPUT AS#1:
	defb 0b4h,03ah	;9209   CLOSE:
	defb 08bh,042h,046h,0efh,011h,0dah	;920b   IFBF=0THEN
	defb 091h,022h,046h,049h,04ch,045h,020h,04eh,041h,04dh,045h,020h,046h,04fh,055h,04eh,044h,022h,03bh,03ah	;9211   PRINT"FILE NAME FOUND";:
	defb 08eh,020h	;9225   RETURN 
	defb 03ah,0a1h,020h,091h,022h,04eh,045h,057h,020h,046h,049h,04ch,045h,020h,04eh,041h,04dh,045h,022h,03bh,03ah	;9227   ELSE PRINT"NEW FILE NAME";:
	defb 08eh	;923c   RETURN
	defb 000h
l980_fin:

; Pregunta si o no
l990:	defw l990_fin,990		;923e   990
	defb 091h,022h,04fh,04bh,03fh,020h,028h,059h,02fh,04eh,029h,022h,03bh,03ah	;9242   PRINT"OK? (Y/N)";:
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;9250   I$=INPUT$(1):
	defb 049h,0efh,0e5h,028h,022h,04eh,06eh,059h,079h,022h,02ch,049h,024h,029h,03ah	;9259   I=INSTR("NnYy",I$):
	defb 08bh,049h,0efh,011h,0dah	;9268   IFI=0THEN
	defb 091h,022h,03fh,022h,03bh,03ah	;926d   PRINT"?";:
	defb 08eh,020h	;9273   RETURN 
	defb 03ah,0a1h,020h,091h,049h,024h,03bh,03ah	;9275   ELSE PRINTI$;:
	defb 08eh	;927d   RETURN
	defb 000h
l990_fin:

; Borra el trozo del menu
l1000:	defw l1000_fin,1000		;927f   1000
	defb 082h,020h,053h,0efh,01ah,0d9h,00fh,017h,03ah	;9283   FOR S=9TO23:
	defb 0d8h,00fh,00ch,02ch,053h,03ah	;928c   LOCATE12,S:
	defb 091h,0dbh,00fh,01fh,029h,03bh,03ah	;9292   PRINTTAB(31);:
	defb 083h,03ah	;9299   NEXT:
	defb 08eh	;929b   RETURN
	defb 000h
l1000_fin:

; Prepara lo que va al .ATR: posiciones de los sprites y sus listas
l1050:	defw l1050_fin,1050		;929d   1050
	defb 042h,043h,0efh,00fh,080h,03ah	;92a1   BC=128:
	defb 044h,045h,0efh,00ch,000h,0c8h,03ah	;92a7   DE=&HC800:
	defb 048h,04ch,0efh,00ch,000h,01fh,03ah	;92ae   HL=&H1F00:
	defb 04ah,0efh,00ch,00eh,0d0h,03ah	;92b5   J=&HD00E:
	defb 08dh,00eh,04ch,004h,03ah	;92bb   GOSUB1100:
	defb 082h,04ah,0efh,052h,051h,0f1h,00fh,020h,0d9h,052h,051h,0f1h,00fh,0b7h,03ah	;92c0   FORJ=RQ+32TORQ+183:
	defb 098h,00ch,080h,0c8h,0f1h,04ah,0f2h,052h,051h,0f1h,00fh,020h,02ch,0ffh,097h,028h,04ah,029h,03ah	;92cf   POKE&HC880+J-RQ+32,PEEK(J):
	defb 083h,03ah	;92e2   NEXT:
	defb 08eh	;92e4   RETURN
	defb 000h
l1050_fin:

; Lo repone al cargar
l1060:	defw l1060_fin,1060		;92e6   1060
	defb 042h,043h,0efh,00fh,080h,03ah	;92ea   BC=128:
	defb 044h,045h,0efh,00ch,000h,01fh,03ah	;92f0   DE=&H1F00:
	defb 048h,04ch,0efh,00ch,000h,0c8h,03ah	;92f7   HL=&HC800:
	defb 04ah,0efh,00ch,00ch,0d0h,03ah	;92fe   J=&HD00C:
	defb 08dh,00eh,04ch,004h,03ah	;9304   GOSUB1100:
	defb 082h,04ah,0efh,052h,051h,0f1h,00fh,020h,020h,0d9h,020h,052h,051h,0f1h,00fh,0b7h,03ah	;9309   FORJ=RQ+32 TO RQ+183:
	defb 098h,04ah,02ch,0ffh,097h,028h,00ch,080h,0c8h,0f1h,04ah,0f2h,052h,051h,0f1h,00fh,020h,029h,03ah	;931a   POKEJ,PEEK(&HC880+J-RQ+32):
	defb 083h,03ah	;932d   NEXT:
	defb 08eh	;932f   RETURN
	defb 000h
l1060_fin:

; Llama a una rutina de copia: le deja BC, DE y HL en sus variables
l1100:	defw l1100_fin,1100		;9331   1100
	defb 098h,052h,051h,0f1h,00fh,0c8h,02ch,042h,043h,0f6h,00fh,0ffh,03ah	;9335   POKERQ+200,BCAND255:
	defb 098h,052h,051h,0f1h,00fh,0c9h,02ch,0ffh,085h,028h,042h,043h,0f4h,01ch,000h,001h,029h,0f6h,00fh,0ffh,03ah	;9342   POKERQ+201,INT(BC/256)AND255:
	defb 098h,052h,051h,0f1h,00fh,0cah,02ch,044h,045h,0f6h,00fh,0ffh,03ah	;9357   POKERQ+202,DEAND255:
	defb 098h,052h,051h,0f1h,00fh,0cbh,02ch,0ffh,085h,028h,044h,045h,0f4h,01ch,000h,001h,029h,0f6h,00fh,0ffh,03ah	;9364   POKERQ+203,INT(DE/256)AND255:
	defb 098h,052h,051h,0f1h,00fh,0cch,02ch,048h,04ch,0f6h,00fh,0ffh,03ah	;9379   POKERQ+204,HLAND255:
	defb 098h,052h,051h,0f1h,00fh,0cdh,02ch,0ffh,085h,028h,048h,04ch,0f4h,01ch,000h,001h,029h,0f6h,00fh,0ffh,03ah	;9386   POKERQ+205,INT(HL/256)AND255:
	defb 097h,0ddh,016h,0efh,0ddh,028h,04ah,029h,03ah	;939b   DEFUSR5=USR(J):
	defb 04ah,0efh,0ddh,016h,028h,011h,029h,03ah	;93a4   J=USR5(0):
	defb 08eh	;93ac   RETURN
	defb 000h
l1100_fin:

; 8: mover, invertir o dar la vuelta al dibujo
l1200:	defw l1200_fin,1200		;93ae   1200
	defb 08dh,00eh,0e8h,003h,03ah	;93b2   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;93b7   LOCATE12,10:
	defb 091h,022h,050h,04ch,045h,041h,053h,045h,020h,043h,055h,052h,053h,04fh,052h,022h,03bh,03ah	;93be   PRINT"PLEASE CURSOR";:
	defb 0d8h,00fh,00dh,02ch,00fh,00ch,03ah	;93d0   LOCATE13,12:
	defb 091h,022h,04eh,02dh,02dh,04eh,045h,047h,022h,03bh,03ah	;93d7   PRINT"N--NEG";:
	defb 0d8h,00fh,00dh,02ch,00fh,00dh,03ah	;93e2   LOCATE13,13:
	defb 091h,022h,048h,02dh,02dh,048h,020h,046h,04ch,049h,050h,022h,03bh,03ah	;93e9   PRINT"H--H FLIP";:
	defb 0d8h,00fh,00dh,02ch,00fh,00eh,03ah	;93f7   LOCATE13,14:
	defb 091h,022h,056h,02dh,02dh,056h,020h,046h,04ch,049h,050h,022h,03bh,03ah	;93fe   PRINT"V--V FLIP";:
	defb 041h,044h,0efh,00ch,000h,010h,0f1h,0ffh,097h,028h,052h,051h,0f1h,012h,029h,0f3h,019h,03ah	;940c   AD=&H1000+PEEK(RQ+1)*8:
	defb 04ah,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,0f1h,022h,04eh,048h,056h,022h,0f1h,0ffh,096h,028h,00fh,01ch,029h,0f1h,0ffh	;941e   J$=CHR$(13)+"NHV"+CHR$(28)+CHR$(29)+CHR$(30)+CHR$(31)
	defb 096h,028h,00fh,01dh,029h,0f1h,0ffh,096h,028h,00fh,01eh,029h,0f1h,0ffh,096h,028h,00fh,01fh,029h	;9436
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;944a   1210
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;944e   I$=INPUT$(1):
	defb 049h,0efh,0e5h,028h,04ah,024h,02ch,049h,024h,029h,03ah	;9457   I=INSTR(J$,I$):
	defb 08bh,049h,0efh,011h,0dah	;9462   IFI=0THEN
	defb 00eh,0bah,004h,020h	;9467   1210 
	defb 03ah,0a1h,020h,08bh,049h,0efh,012h,0dah	;946b   ELSE IFI=1THEN
	defb 04ah,0efh,0ddh,012h,028h,011h,029h,03ah	;9473   J=USR1(0):
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;947b   J=USR3(0):
	defb 04ah,0efh,0ddh,015h,028h,011h,029h,03ah	;9483   J=USR4(0):
	defb 089h,00eh,05eh,001h	;948b   GOTO350
	defb 03ah,0a1h,020h,095h,049h,0f2h,012h,020h,08dh,00eh,014h,005h,02ch,00eh,028h,005h,02ch,00eh,03ch,005h,02ch,00eh,0c4h,004h	;948f   ELSE ONI-1 GOSUB1300,1320,1340,1220,1240,1260,1280:
	defb 02ch,00eh,0d8h,004h,02ch,00eh,0ech,004h,02ch,00eh,000h,005h,03ah	;94a7
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;94b4   J=USR3(0):
	defb 089h,00eh,0bah,004h	;94bc   GOTO1210
	defb 000h
l1210_fin:

; Mueve el dibujo un punto en cada direccion
l1220:	defw l1220_fin,1220		;94c1   1220
	defb 082h,04ah,0efh,011h,0d9h,00fh,00fh,03ah	;94c5   FORJ=0TO15:
	defb 04ah,030h,0efh,0ffh,098h,028h,041h,044h,0f1h,04ah,029h,03ah	;94cd   J0=VPEEK(AD+J):
	defb 04ah,031h,0efh,0ffh,098h,028h,041h,044h,0f1h,04ah,0f1h,00fh,010h,029h,03ah	;94d9   J1=VPEEK(AD+J+16):
	defb 04ah,032h,0efh,04ah,030h,0f6h,012h,03ah	;94e8   J2=J0AND1:
	defb 04ah,030h,0efh,04ah,030h,0f4h,013h,0f1h,028h,04ah,031h,0f6h,012h,029h,0f3h,00fh,080h,03ah	;94f0   J0=J0/2+(J1AND1)*128:
	defb 04ah,031h,0efh,04ah,031h,0f4h,013h,0f1h,04ah,032h,0f3h,00fh,080h,03ah	;9502   J1=J1/2+J2*128:
	defb 0c6h,041h,044h,0f1h,04ah,02ch,04ah,030h,03ah	;9510   VPOKEAD+J,J0:
	defb 0c6h,041h,044h,0f1h,04ah,0f1h,00fh,010h,02ch,04ah,031h,03ah	;9519   VPOKEAD+J+16,J1:
	defb 083h,03ah	;9525   NEXT:
	defb 08eh	;9527   RETURN
	defb 000h
l1220_fin:
l1240:	defw l1240_fin,1240		;9529   1240
	defb 082h,04ah,0efh,011h,0d9h,00fh,00fh,03ah	;952d   FORJ=0TO15:
	defb 04ah,030h,0efh,0ffh,098h,028h,041h,044h,0f1h,04ah,029h,03ah	;9535   J0=VPEEK(AD+J):
	defb 04ah,031h,0efh,0ffh,098h,028h,041h,044h,0f1h,04ah,0f1h,00fh,010h,029h,03ah	;9541   J1=VPEEK(AD+J+16):
	defb 04ah,032h,0efh,0ffh,084h,028h,04ah,030h,0f6h,00fh,080h,029h,03ah	;9550   J2=SGN(J0AND128):
	defb 04ah,030h,0efh,028h,04ah,030h,0f3h,013h,0f1h,0ffh,084h,028h,04ah,031h,0f6h,00fh,080h,029h,029h,0f6h,00fh,0ffh,03ah	;955d   J0=(J0*2+SGN(J1AND128))AND255:
	defb 04ah,031h,0efh,028h,04ah,031h,0f3h,013h,0f1h,04ah,032h,029h,0f6h,00fh,0ffh,03ah	;9574   J1=(J1*2+J2)AND255:
	defb 0c6h,041h,044h,0f1h,04ah,02ch,04ah,030h,03ah	;9584   VPOKEAD+J,J0:
	defb 0c6h,041h,044h,0f1h,04ah,0f1h,00fh,010h,02ch,04ah,031h,03ah	;958d   VPOKEAD+J+16,J1:
	defb 083h,03ah	;9599   NEXT:
	defb 08eh	;959b   RETURN
	defb 000h
l1240_fin:
l1260:	defw l1260_fin,1260		;959d   1260
	defb 082h,04ah,0efh,011h,0d9h,00fh,010h,0dch,00fh,010h,03ah	;95a1   FORJ=0TO16STEP16:
	defb 04ah,030h,0efh,0ffh,098h,028h,041h,044h,0f1h,04ah,029h,03ah	;95ac   J0=VPEEK(AD+J):
	defb 082h,04ah,031h,0efh,012h,0d9h,00fh,00fh,03ah	;95b8   FORJ1=1TO15:
	defb 0c6h,041h,044h,0f1h,04ah,0f1h,04ah,031h,0f2h,012h,02ch,0ffh,098h,028h,041h,044h,0f1h,04ah,0f1h,04ah,031h,029h,03ah	;95c1   VPOKEAD+J+J1-1,VPEEK(AD+J+J1):
	defb 083h,03ah	;95d8   NEXT:
	defb 0c6h,041h,044h,0f1h,04ah,0f1h,00fh,00fh,02ch,04ah,030h,03ah	;95da   VPOKEAD+J+15,J0:
	defb 083h,03ah	;95e6   NEXT:
	defb 08eh	;95e8   RETURN
	defb 000h
l1260_fin:
l1280:	defw l1280_fin,1280		;95ea   1280
	defb 082h,04ah,0efh,011h,0d9h,00fh,010h,0dch,00fh,010h,03ah	;95ee   FORJ=0TO16STEP16:
	defb 04ah,030h,0efh,0ffh,098h,028h,041h,044h,0f1h,04ah,0f1h,00fh,00fh,029h,03ah	;95f9   J0=VPEEK(AD+J+15):
	defb 082h,04ah,031h,0efh,00fh,00fh,0d9h,012h,0dch,0f2h,012h,03ah	;9608   FORJ1=15TO1STEP-1:
	defb 0c6h,041h,044h,0f1h,04ah,0f1h,04ah,031h,02ch,0ffh,098h,028h,041h,044h,0f1h,04ah,0f1h,04ah,031h,0f2h,012h,029h,03ah	;9614   VPOKEAD+J+J1,VPEEK(AD+J+J1-1):
	defb 083h,03ah	;962b   NEXT:
	defb 0c6h,041h,044h,0f1h,04ah,02ch,04ah,030h,03ah	;962d   VPOKEAD+J,J0:
	defb 083h,03ah	;9636   NEXT:
	defb 08eh	;9638   RETURN
	defb 000h
l1280_fin:

; Lo pone en negativo
l1300:	defw l1300_fin,1300		;963a   1300
	defb 082h,04ah,0efh,011h,0d9h,00fh,01fh,03ah	;963e   FORJ=0TO31:
	defb 0c6h,041h,044h,0f1h,04ah,02ch,028h,0f2h,0ffh,098h,028h,041h,044h,0f1h,04ah,029h,0f2h,012h,029h,0f6h,00fh,0ffh,03ah	;9646   VPOKEAD+J,(-VPEEK(AD+J)-1)AND255:
	defb 083h,03ah	;965d   NEXT:
	defb 08eh	;965f   RETURN
	defb 000h
l1300_fin:

; Le da la vuelta de lado y de arriba abajo
l1320:	defw l1320_fin,1320		;9661   1320
	defb 097h,0ddh,016h,0efh,00ch,045h,0d7h,03ah	;9665   DEFUSR5=&HD745:
	defb 082h,04ah,0efh,011h,0d9h,00fh,00fh,03ah	;966d   FORJ=0TO15:
	defb 04ah,030h,0efh,0ffh,098h,028h,041h,044h,0f1h,04ah,029h,03ah	;9675   J0=VPEEK(AD+J):
	defb 0c6h,041h,044h,0f1h,04ah,02ch,0ddh,016h,028h,0ffh,098h,028h,041h,044h,0f1h,04ah,0f1h,00fh,010h,029h,029h,03ah	;9681   VPOKEAD+J,USR5(VPEEK(AD+J+16)):
	defb 0c6h,041h,044h,0f1h,04ah,0f1h,00fh,010h,02ch,0ddh,016h,028h,04ah,030h,029h,03ah	;9697   VPOKEAD+J+16,USR5(J0):
	defb 083h,03ah	;96a7   NEXT:
	defb 08eh	;96a9   RETURN
	defb 000h
l1320_fin:
l1340:	defw l1340_fin,1340		;96ab   1340
	defb 082h,04ah,0efh,011h,0d9h,00fh,010h,0dch,00fh,010h,03ah	;96af   FORJ=0TO16STEP16:
	defb 082h,04ah,030h,0efh,011h,0d9h,018h,03ah	;96ba   FORJ0=0TO7:
	defb 04ah,031h,0efh,0ffh,098h,028h,041h,044h,0f1h,04ah,0f1h,04ah,030h,029h,03ah	;96c2   J1=VPEEK(AD+J+J0):
	defb 0c6h,041h,044h,0f1h,04ah,0f1h,04ah,030h,02ch,0ffh,098h,028h,041h,044h,0f1h,04ah,0f1h,00fh,00fh,0f2h,04ah,030h,029h,03ah	;96d1   VPOKEAD+J+J0,VPEEK(AD+J+15-J0):
	defb 0c6h,041h,044h,0f1h,04ah,0f1h,00fh,00fh,0f2h,04ah,030h,02ch,04ah,031h,03ah	;96e9   VPOKEAD+J+15-J0,J1:
	defb 083h,03ah	;96f8   NEXT:
	defb 083h,03ah	;96fa   NEXT:
	defb 04ah,033h,0efh,0ddh,014h,028h,011h,029h,03ah	;96fc   J3=USR3(0):
	defb 08eh	;9705   RETURN
	defb 000h
l1340_fin:

; 9: guarda y repone dibujos en la memoria
l1400:	defw l1400_fin,1400		;9707   1400
	defb 08dh,00eh,0e8h,003h,03ah	;970b   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;9710   LOCATE12,10:
	defb 091h,022h,050h,055h,053h,048h,028h,031h,029h,020h,050h,04fh,050h,028h,032h,029h,022h,03bh,03ah	;9717   PRINT"PUSH(1) POP(2)";:
	defb 049h,024h,0efh,085h,024h,028h,012h,029h,03ah	;972a   I$=INPUT$(1):
	defb 049h,0efh,0e5h,028h,022h,031h,032h,022h,02ch,049h,024h,029h,03ah	;9733   I=INSTR("12",I$):
	defb 08bh,049h,0efh,011h,0dah	;9740   IFI=0THEN
	defb 00eh,05eh,001h	;9745   350
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;9749   1410
	defb 0d8h,00fh,00ch,02ch,00fh,00ch,03ah	;974d   LOCATE12,12:
	defb 091h,0ffh,083h,028h,022h,050h,055h,053h,048h,050h,04fh,050h,020h,022h,02ch,049h,0f3h,015h,0f2h,014h,02ch,015h,029h,03bh	;9754   PRINTMID$("PUSHPOP ",I*4-3,4);:
	defb 03ah	;976c
	defb 0d8h,00fh,00ch,02ch,00fh,00dh,03ah	;976d   LOCATE12,13:
	defb 049h,024h,0efh,022h,022h,03ah	;9774   I$="":
	defb 085h,022h,044h,041h,054h,041h,020h,053h,054h,041h,052h,054h,022h,03bh,049h,024h,03ah	;977a   INPUT"DATA START";I$:
	defb 04ah,030h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,049h,024h,029h,03ah	;978b   J0=VAL("&H"+I$):
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;979a   IFI$=""THEN
	defb 00eh,05eh,001h	;97a1   350
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;97a5   1420
	defb 0d8h,00fh,00ch,02ch,00fh,00eh,03ah	;97a9   LOCATE12,14:
	defb 049h,024h,0efh,022h,022h,03ah	;97b0   I$="":
	defb 085h,022h,044h,041h,054h,041h,020h,045h,04eh,044h,020h,020h,022h,03bh,049h,024h,03ah	;97b6   INPUT"DATA END  ";I$:
	defb 04ah,031h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,049h,024h,029h,03ah	;97c7   J1=VAL("&H"+I$):
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;97d6   IFI$=""THEN
	defb 00eh,05eh,001h	;97dd   350
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;97e1   1430
	defb 08bh,049h,0efh,013h,0dah	;97e5   IFI=2THEN
	defb 0d8h,00fh,00ch,02ch,00fh,00fh,03ah	;97ea   LOCATE12,15:
	defb 049h,024h,0efh,022h,022h,03ah	;97f1   I$="":
	defb 085h,022h,050h,04fh,050h,020h,020h,04eh,04fh,02eh,020h,020h,022h,03bh,049h,024h,03ah	;97f7   INPUT"POP  NO.  ";I$:
	defb 04ah,032h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,049h,024h,029h,03ah	;9808   J2=VAL("&H"+I$):
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;9817   IFI$=""THEN
	defb 00eh,05eh,001h	;981e   350
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;9822   1440
	defb 04ah,030h,0efh,04ah,030h,0f3h,019h,0f1h,00ch,000h,010h,03ah	;9826   J0=J0*8+&H1000:
	defb 04ah,031h,0efh,04ah,031h,0f3h,019h,0f1h,00ch,000h,010h,0f1h,018h,03ah	;9832   J1=J1*8+&H1000+7:
	defb 04ah,032h,0efh,04ah,032h,0f3h,019h,0f1h,00ch,000h,010h,03ah	;9840   J2=J2*8+&H1000:
	defb 042h,043h,0efh,04ah,031h,0f2h,04ah,030h,0f1h,012h,03ah	;984c   BC=J1-J0+1:
	defb 0d8h,00fh,00ch,02ch,00fh,00dh,03ah	;9857   LOCATE12,13:
	defb 08bh,049h,0efh,013h,020h,0f6h,028h,042h,043h,0f0h,0efh,011h,020h,0f7h,028h,04ah,032h,0f1h,042h,043h,029h,0eeh,00ch,000h	;985e   IFI=2 AND(BC<=0 OR(J2+BC)>&H1800)THEN
	defb 018h,029h,0dah	;9876
	defb 020h,091h,022h,045h,052h,052h,04fh,052h,022h,03ah	;9879    PRINT"ERROR":
	defb 089h,00eh,07ah,003h	;9883   GOTO890
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;9888   1450
	defb 08bh,020h,049h,0efh,012h,0dah	;988c   IF I=1THEN
	defb 020h,044h,045h,0efh,04ah,030h,0f1h,00ch,000h,010h,03ah	;9892    DE=J0+&H1000:
	defb 048h,04ch,0efh,04ah,030h,03ah	;989d   HL=J0:
	defb 04ah,0efh,00ch,010h,0d0h,03ah	;98a3   J=&HD010:
	defb 08dh,00eh,04ch,004h,03ah	;98a9   GOSUB1100:
	defb 089h,00eh,05eh,001h	;98ae   GOTO350
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;98b3   1460
	defb 044h,045h,0efh,04ah,032h,03ah	;98b7   DE=J2:
	defb 048h,04ch,0efh,04ah,030h,0f1h,00ch,000h,010h,03ah	;98bd   HL=J0+&H1000:
	defb 04ah,0efh,00ch,010h,0d0h,03ah	;98c7   J=&HD010:
	defb 08dh,00eh,04ch,004h,03ah	;98cd   GOSUB1100:
	defb 04ah,0efh,0ddh,012h,028h,011h,029h,03ah	;98d2   J=USR1(0):
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;98da   J=USR3(0):
	defb 04ah,0efh,0ddh,015h,028h,011h,029h,03ah	;98e2   J=USR4(0):
	defb 089h,00eh,05eh,001h	;98ea   GOTO350
	defb 000h
l1460_fin:

; 7: copia un trozo de la tabla a otro sitio
l2000:	defw l2000_fin,2000		;98ef   2000
	defb 08dh,00eh,0e8h,003h,03ah	;98f3   GOSUB1000:
	defb 0d8h,00fh,00ch,02ch,01ah,03ah	;98f8   LOCATE12,9:
	defb 091h,022h,04dh,04fh,056h,045h,022h,03bh,03ah	;98fe   PRINT"MOVE";:
	defb 0d8h,00fh,00ch,02ch,00fh,00ah,03ah	;9907   LOCATE12,10:
	defb 049h,024h,0efh,022h,022h,03ah	;990e   I$="":
	defb 085h,022h,053h,054h,041h,052h,054h,022h,03bh,049h,024h,03ah	;9914   INPUT"START";I$:
	defb 04ah,030h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,049h,024h,029h,03ah	;9920   J0=VAL("&H"+I$):
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;992f   IFI$=""THEN
	defb 00eh,05eh,001h	;9936   350
	defb 000h
l2000_fin:
l2010:	defw l2010_fin,2010		;993a   2010
	defb 0d8h,00fh,00ch,02ch,00fh,00bh,03ah	;993e   LOCATE12,11:
	defb 049h,024h,0efh,022h,022h,03ah	;9945   I$="":
	defb 085h,022h,045h,04eh,044h,020h,020h,022h,03bh,049h,024h,03ah	;994b   INPUT"END  ";I$:
	defb 04ah,031h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,049h,024h,029h,03ah	;9957   J1=VAL("&H"+I$):
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;9966   IFI$=""THEN
	defb 00eh,05eh,001h	;996d   350
	defb 000h
l2010_fin:
l2020:	defw l2020_fin,2020		;9971   2020
	defb 0d8h,00fh,00ch,02ch,00fh,00ch,03ah	;9975   LOCATE12,12:
	defb 049h,024h,0efh,022h,022h,03ah	;997c   I$="":
	defb 085h,022h,043h,04fh,050h,059h,020h,022h,03bh,049h,024h,03ah	;9982   INPUT"COPY ";I$:
	defb 04ah,032h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,049h,024h,029h,03ah	;998e   J2=VAL("&H"+I$):
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;999d   IFI$=""THEN
	defb 00eh,05eh,001h	;99a4   350
	defb 000h
l2020_fin:
l2030:	defw l2030_fin,2030		;99a8   2030
	defb 04ah,030h,0efh,04ah,030h,0f3h,019h,0f1h,00ch,000h,010h,03ah	;99ac   J0=J0*8+&H1000:
	defb 04ah,031h,0efh,04ah,031h,0f3h,019h,0f1h,00ch,000h,010h,0f1h,018h,03ah	;99b8   J1=J1*8+&H1000+7:
	defb 04ah,032h,0efh,04ah,032h,0f3h,019h,0f1h,00ch,000h,010h,03ah	;99c6   J2=J2*8+&H1000:
	defb 042h,043h,0efh,04ah,031h,0f2h,04ah,030h,0f1h,012h,03ah	;99d2   BC=J1-J0+1:
	defb 0d8h,00fh,00ch,02ch,00fh,00dh,03ah	;99dd   LOCATE12,13:
	defb 08bh,042h,043h,0f0h,0efh,011h,020h,0f7h,028h,04ah,032h,0f1h,042h,043h,029h,0eeh,00ch,000h,018h,020h,0dah	;99e4   IFBC<=0 OR(J2+BC)>&H1800 THEN
	defb 020h,091h,022h,045h,052h,052h,04fh,052h,022h,03ah	;99f9    PRINT"ERROR":
	defb 089h,00eh,07ah,003h	;9a03   GOTO890
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;9a08   2040
	defb 044h,045h,0efh,04ah,030h,0f1h,00ch,000h,0b8h,03ah	;9a0c   DE=J0+&HB800:
	defb 048h,04ch,0efh,04ah,030h,03ah	;9a16   HL=J0:
	defb 04ah,0efh,00ch,00eh,0d0h,03ah	;9a1c   J=&HD00E:
	defb 08dh,00eh,04ch,004h,03ah	;9a22   GOSUB1100:
	defb 04ah,0efh,0ddh,012h,028h,011h,029h	;9a27   J=USR1(0)
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;9a2f   2050
	defb 044h,045h,0efh,04ah,032h,03ah	;9a33   DE=J2:
	defb 048h,04ch,0efh,04ah,030h,0f1h,00ch,000h,0b8h,03ah	;9a39   HL=J0+&HB800:
	defb 04ah,0efh,00ch,00ch,0d0h,03ah	;9a43   J=&HD00C:
	defb 08dh,00eh,04ch,004h,03ah	;9a49   GOSUB1100:
	defb 04ah,0efh,0ddh,012h,028h,011h,029h,03ah	;9a4e   J=USR1(0):
	defb 04ah,0efh,0ddh,014h,028h,011h,029h,03ah	;9a56   J=USR3(0):
	defb 04ah,0efh,0ddh,015h,028h,011h,029h,03ah	;9a5e   J=USR4(0):
	defb 089h,00eh,05eh,001h	;9a66   GOTO350
	defb 000h
l2050_fin:

; Marca con "=" el sprite que se edita
l10000:	defw l10000_fin,10000		;9a6b   10000
	defb 082h,053h,0efh,011h,0d9h,018h,03ah	;9a6f   FORS=0TO7:
	defb 0d8h,00fh,017h,02ch,053h,0f1h,012h,03ah	;9a76   LOCATE23,S+1:
	defb 091h,022h,020h,022h,03bh,03ah	;9a7e   PRINT" ";:
	defb 083h,03ah	;9a84   NEXT:
	defb 0d8h,00fh,017h,02ch,0ffh,097h,028h,052h,051h,0f1h,014h,029h,0f1h,012h,03ah	;9a86   LOCATE23,PEEK(RQ+3)+1:
	defb 091h,022h,03dh,022h,03bh,03ah	;9a95   PRINT"=";:
	defb 08eh	;9a9b   RETURN
	defb 000h
l10000_fin:

; Mete letras en la cola del teclado, como si se tecleasen
l61000:	defw l61000_fin,61000		;9a9d   61000
	defb 04ah,042h,0efh,0ffh,092h,028h,04dh,045h,024h,029h,03ah	;9aa1   JB=LEN(ME$):
	defb 08bh,04ah,042h,0efh,011h,0f7h,04ah,042h,0eeh,00fh,027h,0dah	;9aac   IFJB=0ORJB>39THEN
	defb 08eh	;9ab8   RETURN
	defb 03ah,0a1h,098h,00ch,0fah,0f3h,02ch,00fh,0f0h,03ah	;9ab9   ELSEPOKE&HF3FA,240:
	defb 098h,00ch,0fbh,0f3h,02ch,00ch,0fbh,000h,03ah	;9ac3   POKE&HF3FB,&HFB:
	defb 04ah,046h,0efh,04ah,042h,0f1h,00ch,0f0h,0fbh,03ah	;9acc   JF=JB+&HFBF0:
	defb 098h,00ch,0f8h,0f3h,02ch,04ah,046h,0f6h,00fh,0ffh,03ah	;9ad6   POKE&HF3F8,JFAND255:
	defb 098h,00ch,0f9h,0f3h,02ch,0ffh,085h,028h,04ah,046h,0f4h,01ch,000h,001h,029h,0f6h,00fh,0ffh,03ah	;9ae1   POKE&HF3F9,INT(JF/256)AND255:
	defb 082h,04ah,046h,0efh,012h,0d9h,04ah,042h,03ah	;9af4   FORJF=1TOJB:
	defb 098h,00ch,0efh,0fbh,0f1h,04ah,046h,02ch,0ffh,095h,028h,0ffh,083h,028h,04dh,045h,024h,02ch,04ah,046h,02ch,012h,029h,029h	;9afd   POKE&HFBEF+JF,ASC(MID$(ME$,JF,1)):
	defb 03ah	;9b15
	defb 083h,03ah	;9b16   NEXT:
	defb 08eh	;9b18   RETURN
	defb 000h
l61000_fin:

; STOP: quita el gancho del codigo
l62000:	defw l62000_fin,62000		;9b1a   62000
	defb 04ah,0efh,0ddh,013h,028h,011h,029h,03ah	;9b1e   J=USR2(0):
	defb 090h,03ah	;9b26   STOP:
	defb 081h	;9b28   END
	defb 000h
l62000_fin:

; Errores de disco
l62500:	defw l62500_fin,62500		;9b2a   62500
	defb 08bh,020h,0e2h,0efh,00fh,013h,020h,0dah	;9b2e   IF ERR=19 THEN
	defb 020h,045h,052h,0efh,012h,03ah	;9b36    ER=1:
	defb 0a7h,020h,083h	;9b3c   RESUME NEXT
	defb 000h
l62500_fin:
l62510:	defw l62510_fin,62510		;9b40   62510
	defb 08bh,020h,0e2h,0efh,00fh,035h,020h,0dah	;9b44   IF ERR=53 THEN
	defb 020h,042h,046h,0efh,012h,03ah	;9b4c    BF=1:
	defb 0a7h,020h,083h,020h	;9b52   RESUME NEXT 
	defb 03ah,0a1h,020h,08bh,020h,0e2h,0efh,00fh,03eh,020h,0dah	;9b56   ELSE IF ERR=62 THEN
	defb 020h,091h,022h,042h,041h,044h,020h,044h,052h,049h,056h,045h,020h,04eh,041h,04dh,045h,022h,03ah	;9b61    PRINT"BAD DRIVE NAME":
	defb 0a7h,020h,083h,020h	;9b74   RESUME NEXT 
	defb 03ah,0a1h,020h,095h,020h,0a6h,020h,089h,020h,00eh,000h,000h	;9b78   ELSE ON ERROR GOTO 0
	defb 000h
l62510_fin:

; Una ventana de texto: cambia el ancho y el alto que cree tener el BASIC
l64000:	defw l64000_fin,64000		;9b85   64000
	defb 053h,057h,0efh,053h,052h,0f2h,053h,04ch,0f1h,012h,03ah	;9b89   SW=SR-SL+1:
	defb 053h,04fh,0efh,0ffh,085h,028h,028h,028h,00fh,020h,0f2h,053h,057h,029h,0f4h,013h,029h,0f1h,01dh,040h,090h,000h,000h,029h	;9b94   SO=INT(((32-SW)/2)+.9)
	defb 000h
l64000_fin:
l64010:	defw l64010_fin,64010		;9bad   64010
	defb 098h,00ch,0b0h,0f3h,02ch,053h,057h	;9bb1   POKE&HF3B0,SW
	defb 000h
l64010_fin:
l64020:	defw l64020_fin,64020		;9bb9   64020
	defb 098h,00ch,0b1h,0f3h,02ch,053h,044h,0f2h,053h,055h,0f1h,012h	;9bbd   POKE&HF3B1,SD-SU+1
	defb 000h
l64020_fin:
l64030:	defw l64030_fin,64030		;9bca   64030
	defb 053h,041h,0efh,0c9h,028h,016h,029h,0f1h,053h,055h,0f3h,00fh,020h,0f1h,053h,04ch,0f2h,053h,04fh	;9bce   SA=BASE(5)+SU*32+SL-SO
	defb 000h
l64030_fin:
l64040:	defw l64040_fin,64040		;9be2   64040
	defb 098h,00ch,022h,0f9h,02ch,053h,041h,020h,0f6h,00fh,0ffh	;9be6   POKE&HF922,SA AND255
	defb 000h
l64040_fin:
l64050:	defw l64050_fin,64050		;9bf2   64050
	defb 098h,00ch,023h,0f9h,02ch,0ffh,085h,028h,053h,041h,0f4h,01ch,000h,001h,029h,0f6h,00fh,0ffh	;9bf6   POKE&HF923,INT(SA/256)AND255
	defb 000h
l64050_fin:
l64060:	defw l64060_fin,64060		;9c09   64060
	defb 091h,0ffh,096h,028h,00fh,00bh,029h,03bh,03ah	;9c0d   PRINTCHR$(11);:
	defb 08eh	;9c16   RETURN
	defb 000h
l64060_fin:

; No hay mas lineas
	defw 00000h		;9c18

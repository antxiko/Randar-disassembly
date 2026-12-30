; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - AUTOEXEC.BAS: lo que arranca el disco, 1 lineas
; Es el fichero AUTOEXEC.BAS. El mismo programa, solo en texto: src/autoexec.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; Lo que arranca el disco: salta al cargador. En el disco de la revista (Disc Station Special 1) aqui habia un menu con el juego y los tres regalos
l10:	defw l10_fin,10		;8001   10
	defb 08ah,022h,052h,041h,04eh,044h,041h,052h,02eh,042h,041h,053h,022h	;8005   RUN"RANDAR.BAS"
	defb 000h
l10_fin:

; No hay mas lineas
	defw 00000h		;8013

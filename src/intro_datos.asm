; ==========================================================================
; RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - SIN.DAT: el camino de los sprites y sus dibujos
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d100


; ----------------------------------------------------------------------
; DATOS camino: 150 pasos: X e Y
;   0xd100..0xd22c  (300 bytes)

; ----------------------------------------------------------------------
; ===== EL CAMINO DEL LOGOTIPO =====
; ----------------------------------------------------------------------
DATA_camino:
	defb 076h,0c2h,083h,0c0h,090h,0bch,09dh,0b6h,0a8h,0afh,0b3h,0a6h,0bch,09bh,0c3h,08fh	; d100  v...............
	defb 0c9h,083h,0cdh,075h,0cfh,067h,0cfh,05ah,0ceh,04ch,0cah,03fh,0c5h,032h,0bfh,027h	; d110  ...u.g.Z.L.?.2.'
	defb 0b7h,01dh,0aeh,014h,0a4h,00ch,099h,007h,08dh,003h,081h,001h,076h,001h,06ah,002h	; d120  ............v.j.
	defb 05fh,006h,054h,00bh,04ah,011h,042h,019h,03ah,022h,034h,02ch,02fh,037h,02ch,042h	; d130  _.T.J.B.:"4,/7,B
	defb 02ah,04eh,02ah,059h,02ch,065h,02eh,070h,033h,07ah,038h,084h,03fh,08ch,047h,094h	; d140  *N*Y,e.p3z8.?.G.
	defb 04fh,09ah,058h,09eh,062h,0a1h,06ch,0a3h,076h,0a3h,07fh,0a2h,088h,09fh,091h,09ah	; d150  O.X.b.l.v.......
	defb 099h,095h,0a0h,08eh,0a6h,087h,0abh,07fh,0afh,076h,0b1h,06ch,0b3h,063h,0b3h,05ah	; d160  .........v.l.c.Z
	defb 0b1h,050h,0afh,047h,0abh,03fh,0a7h,037h,0a1h,031h,09bh,02bh,094h,026h,08dh,023h	; d170  .P.G.?.7.1.+.&.#
	defb 085h,020h,07dh,01fh,076h,01fh,06eh,021h,067h,023h,060h,027h,05ah,02bh,054h,030h	; d180  . }.v.n!g#`'Z+T0
	defb 050h,036h,04ch,03dh,049h,044h,047h,04bh,047h,052h,047h,059h,048h,061h,04ah,067h	; d190  P6L=IDGKGRGYHaJg
	defb 04dh,06eh,050h,073h,055h,078h,059h,07ch,05fh,080h,064h,082h,06ah,084h,070h,084h	; d1a0  MnPsUxY|_.d.j.p.
	defb 076h,084h,07bh,083h,080h,081h,085h,07eh,08ah,07bh,08dh,077h,091h,073h,093h,06eh	; d1b0  v.{....~.{.w.s.n
	defb 095h,069h,096h,064h,096h,05fh,096h,05ah,095h,055h,093h,050h,091h,04ch,08fh,048h	; d1c0  .i.d._.Z.U.P.L.H
	defb 08ch,045h,088h,042h,085h,040h,081h,03fh,07dh,03eh,079h,03eh,076h,03eh,072h,03fh	; d1d0  .E.B.@.?}>y>v>r?
	defb 06fh,041h,06ch,043h,069h,045h,067h,048h,065h,04ah,064h,04dh,063h,050h,063h,054h	; d1e0  oAlCiEgHeJdMcPcT
	defb 063h,057h,063h,059h,064h,05ch,065h,05fh,067h,061h,068h,063h,06ah,064h,06ch,065h	; d1f0  cWcYd\e_gahcjdle
	defb 06eh,066h,070h,066h,072h,066h,074h,066h,076h,065h,077h,065h,078h,064h,079h,062h	; d200  nfpfrftfvewexdyb
	defb 07ah,061h,07bh,060h,07bh,05fh,07bh,05dh,07bh,05ch,07ah,05bh,07ah,05ah,079h,05ah	; d210  za{`{_{]{\z[zZyZ
	defb 079h,059h,078h,059h,077h,059h,077h,059h,076h,059h,076h,05ah	; d220  yYxYwYwYvYvZ

; ----------------------------------------------------------------------
; DATOS camino_fin: Cuatro ceros
;   0xd22c..0xd230  (4 bytes)
DATA_camino_fin:
	defb 000h,000h,000h,000h	; d22c

; ----------------------------------------------------------------------
; DATOS letras_kemsx: K, E, M, S y X: cinco dibujos de 16 x 16
;   0xd230..0xd2d0  (160 bytes)
DATA_letras_kemsx:
	defb 0fch,084h,084h,085h,086h,084h,080h,080h,0ffh,0ffh,0ffh,0ffh,0fdh,0fch,0fch,0fch	; d230  ................
	defb 007h,018h,060h,080h,007h,018h,060h,080h,080h,0e0h,0f8h,0ffh,0ffh,07fh,01fh,007h	; d240  ..`...`.........
	defb 0ffh,000h,000h,00fh,088h,088h,08fh,080h,0ffh,0ffh,0f0h,0f0h,0ffh,0ffh,0ffh,0ffh	; d250  ................
	defb 0ffh,001h,001h,0ffh,000h,000h,0ffh,001h,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh	; d260  ................
	defb 00eh,012h,011h,011h,021h,020h,020h,020h,07fh,07fh,07fh,0fbh,0fbh,0f1h,0f1h,0f1h	; d270  ....!   ........
	defb 070h,048h,088h,088h,084h,004h,004h,004h,0feh,0feh,0feh,0dfh,0dfh,08fh,08fh,08fh	; d280  pH..............
	defb 03fh,040h,040h,087h,088h,088h,087h,040h,07fh,03fh,000h,000h,0ffh,0ffh,0ffh,0ffh	; d290  ?@@....@.?......
	defb 0ffh,000h,000h,0ffh,000h,000h,0fch,002h,0feh,0ffh,01fh,01fh,0ffh,0feh,0feh,0fch	; d2a0  ................
	defb 0f0h,008h,004h,082h,041h,020h,010h,008h,00fh,01fh,03fh,07fh,0feh,0fch,0f8h,0f0h	; d2b0  ....A ....?.....
	defb 00fh,011h,021h,041h,082h,004h,008h,010h,0f0h,0f8h,0fch,0feh,07fh,03fh,01fh,00fh	; d2c0  ..!A.........?..

; ----------------------------------------------------------------------
; DATOS fichas_sprites: Las cinco fichas: Y, X, dibujo y color. En SCREEN 5 el
;   color va en otra tabla
;   0xd2d0..0xd2e4  (20 bytes)
DATA_fichas_sprites:
	defb 059h,057h,000h,000h	; d2d0
	defb 059h,067h,004h,000h	; d2d4
	defb 059h,077h,008h,000h	; d2d8
	defb 059h,087h,00ch,000h	; d2dc
	defb 059h,097h,010h,000h	; d2e0

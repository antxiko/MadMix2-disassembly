; ==========================================================================
; MAD MIX 2 - MSX (Topo Soft) - el juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x01060


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l5919h:	equ 0x05919

; ======================================================================
; CODIGO 0x1060..0x1063  (3 bytes)
; ======================================================================


entrada:		; Salta al principio
	jp empieza_el_programa		;1060   ; musica, pantalla y marco

; ----------------------------------------------------------------------
; DATOS suelto_1063: Dos ceros
;   0x1063..0x1065  (2 bytes)
DATA_suelto_1063:
	defb 000h,000h	; 1063

; ----------------------------------------------------------------------
; DATOS dibujos: Mascara y dibujo, tres bytes por linea
;   0x1065..0x3765  (9984 bytes)
DATA_dibujos:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1065  ................
	defb 0ffh,000h,0ffh,000h,007h,000h,0ffh,000h,0fch,000h,0fbh,0f8h,0ffh,000h,0fbh,003h	; 1075  ................
	defb 087h,086h,0ffh,000h,0f6h,006h,001h,001h,0ffh,000h,0ech,00ch,000h,000h,0bfh,080h	; 1085  ................
	defb 0d8h,018h,000h,000h,05fh,040h,0b0h,030h,000h,000h,02fh,020h,0b0h,030h,000h,000h	; 1095  ...._@.0../ .0..
	defb 02fh,020h,060h,060h,000h,000h,017h,010h,060h,060h,000h,000h,017h,010h,060h,060h	; 10a5  / ``....``....``
	defb 000h,000h,037h,030h,060h,060h,000h,000h,057h,050h,061h,061h,081h,081h,097h,090h	; 10b5  ..70``..WPaa....
	defb 0b0h,030h,07eh,07eh,02fh,020h,0b0h,030h,000h,000h,02fh,020h,0d8h,018h,000h,000h	; 10c5  .0~~/ .0../ ....
	defb 05fh,040h,0ech,00ch,000h,000h,0bfh,080h,0f6h,006h,001h,001h,07fh,000h,0fbh,003h	; 10d5  _@..............
	defb 086h,086h,0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0ffh,000h,007h,000h,0ffh,000h	; 10e5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 10f5  ................
	defb 0ffh,000h,0ffh,000h,007h,000h,0ffh,000h,0fch,000h,0fbh,0f8h,0ffh,000h,0fbh,003h	; 1105  ................
	defb 007h,006h,0ffh,000h,0f6h,006h,001h,001h,0ffh,000h,0ech,00ch,000h,000h,0bfh,080h	; 1115  ................
	defb 0d8h,018h,000h,000h,05fh,040h,0b0h,030h,000h,000h,02fh,020h,0b0h,030h,000h,000h	; 1125  ...._@.0../ .0..
	defb 02fh,020h,060h,060h,000h,000h,05fh,040h,060h,060h,001h,001h,0bfh,080h,060h,060h	; 1135  / ``.._@``....``
	defb 006h,006h,05fh,040h,060h,060h,078h,078h,02fh,020h,063h,063h,080h,080h,02fh,020h	; 1145  .._@``xx/ cc../ 
	defb 0b1h,031h,000h,000h,02fh,020h,0b0h,030h,0c0h,0c0h,02fh,020h,0d8h,018h,030h,030h	; 1155  .1../ .0../ ..00
	defb 05fh,040h,0ech,00ch,00fh,00fh,0bfh,080h,0f6h,006h,001h,001h,07fh,000h,0fbh,003h	; 1165  _@..............
	defb 086h,086h,0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0ffh,000h,007h,000h,0ffh,000h	; 1175  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,087h,000h	; 1185  ................
	defb 0ffh,000h,0feh,000h,07fh,07ch,0ffh,000h,0fdh,001h,0c7h,0c6h,0ffh,000h,0fbh,003h	; 1195  .....|..........
	defb 001h,001h,07fh,000h,0f6h,006h,000h,000h,0bfh,080h,0ech,00ch,000h,000h,05fh,040h	; 11a5  .............._@
	defb 0d8h,018h,000h,000h,05fh,040h,0b0h,030h,003h,003h,0bfh,080h,0b0h,030h,00dh,00dh	; 11b5  ...._@.0.....0..
	defb 07fh,000h,060h,060h,012h,012h,0ffh,000h,060h,060h,021h,021h,07fh,000h,060h,060h	; 11c5  ..``....``!!..``
	defb 040h,040h,0bfh,080h,060h,060h,080h,080h,0bfh,080h,063h,063h,000h,000h,05fh,040h	; 11d5  @@..``....cc.._@
	defb 0b1h,031h,000h,000h,05fh,040h,0b0h,030h,080h,080h,05fh,040h,0d8h,018h,040h,040h	; 11e5  .1.._@.0.._@..@@
	defb 0bfh,080h,0ech,00ch,030h,030h,0bfh,080h,0f6h,006h,00fh,00fh,07fh,000h,0fbh,003h	; 11f5  ....00..........
	defb 086h,086h,0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0ffh,000h,007h,000h,0ffh,000h	; 1205  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1215  ................
	defb 0ffh,000h,0ffh,000h,087h,000h,0ffh,000h,0ffh,000h,0f9h,078h,0ffh,000h,0fbh,003h	; 1225  ...........x....
	defb 086h,086h,0ffh,000h,0f6h,006h,001h,001h,07fh,000h,0ech,00ch,000h,000h,0bfh,080h	; 1235  ................
	defb 0d8h,018h,000h,000h,05fh,040h,0b0h,030h,000h,000h,02fh,020h,0b0h,030h,000h,000h	; 1245  ...._@.0../ .0..
	defb 02fh,020h,060h,060h,000h,000h,017h,010h,060h,060h,000h,000h,017h,010h,060h,060h	; 1255  / ``....``....``
	defb 000h,000h,037h,030h,060h,060h,000h,000h,057h,050h,060h,060h,003h,003h,097h,090h	; 1265  ..70``..WP``....
	defb 0b0h,030h,000h,000h,02fh,020h,0b0h,030h,000h,000h,02fh,020h,0d8h,018h,000h,000h	; 1275  .0../ .0../ ....
	defb 05fh,040h,0ech,00ch,000h,000h,0bfh,080h,0f6h,006h,001h,001h,07fh,000h,0fbh,003h	; 1285  _@..............
	defb 086h,086h,0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0ffh,000h,007h,000h,0ffh,000h	; 1295  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 12a5  ................
	defb 0ffh,000h,0ffh,000h,087h,000h,0ffh,000h,0fbh,000h,0f9h,078h,0ffh,000h,0fbh,003h	; 12b5  ...........x....
	defb 086h,086h,0ffh,000h,0f6h,006h,001h,001h,07fh,000h,0ech,00ch,000h,000h,0bfh,080h	; 12c5  ................
	defb 0d8h,018h,000h,000h,05fh,040h,0b0h,030h,000h,000h,02fh,020h,0b0h,030h,000h,000h	; 12d5  ...._@.0../ .0..
	defb 02fh,020h,060h,060h,000h,000h,02fh,020h,060h,060h,000h,000h,05fh,040h,060h,060h	; 12e5  / ``../ ``.._@``
	defb 000h,000h,0bfh,080h,060h,060h,001h,001h,07fh,000h,060h,060h,006h,006h,0ffh,000h	; 12f5  ....``....``....
	defb 0b0h,030h,003h,003h,03fh,000h,0b0h,030h,000h,000h,0dfh,0c0h,0d8h,018h,000h,000h	; 1305  .0..?..0........
	defb 05fh,040h,0ech,00ch,000h,000h,0bfh,080h,0f6h,006h,001h,001h,07fh,000h,0fbh,003h	; 1315  _@..............
	defb 086h,086h,0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0ffh,000h,007h,000h,0ffh,000h	; 1325  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0bfh,000h	; 1335  ................
	defb 0ffh,000h,0fbh,000h,0c9h,000h,0ffh,000h,0fbh,000h,0f6h,078h,0ffh,000h,0fbh,003h	; 1345  ...........x....
	defb 08fh,086h,07fh,000h,0f6h,006h,003h,001h,07fh,000h,0ech,00ch,001h,000h,0bfh,080h	; 1355  ................
	defb 0d8h,018h,000h,000h,0bfh,040h,0b0h,030h,000h,000h,05fh,040h,0b0h,030h,000h,000h	; 1365  .....@.0.._@.0..
	defb 05fh,040h,060h,060h,000h,000h,0bfh,080h,060h,060h,000h,000h,0bfh,080h,060h,060h	; 1375  _@``....``....``
	defb 001h,001h,07fh,000h,060h,060h,002h,002h,0ffh,000h,060h,060h,005h,004h,0ffh,000h	; 1385  ....``....``....
	defb 0b0h,030h,002h,002h,0ffh,000h,0b0h,030h,002h,002h,0ffh,000h,0d8h,018h,001h,001h	; 1395  .0.....0........
	defb 07fh,000h,0ech,00ch,001h,001h,07fh,000h,0f6h,006h,001h,001h,07fh,000h,0fbh,003h	; 13a5  ................
	defb 086h,086h,0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0ffh,000h,007h,000h,0ffh,000h	; 13b5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,07fh,000h,0ffh,000h,0fdh,001h	; 13c5  ................
	defb 09fh,080h,0ffh,000h,0fah,002h,05fh,040h,0ffh,000h,0feh,002h,0dfh,0c0h,0ffh,000h	; 13d5  ......_@........
	defb 0feh,002h,0dfh,0c0h,0ffh,000h,0ffh,001h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 13e5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,060h	; 13f5  ...............`
	defb 0ffh,000h,0ffh,000h,097h,090h,0ffh,000h,0feh,000h,0b7h,0b0h,0ffh,000h,0feh,000h	; 1405  ................
	defb 0b7h,0b0h,0ffh,000h,0ffh,000h,06fh,060h,0ffh,000h,0ffh,000h,09fh,000h,0ffh,000h	; 1415  ......o`........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,07fh,000h,0ffh,000h,0fdh,001h,0ffh,080h	; 1425  ................
	defb 0ffh,000h,0feh,002h,07fh,040h,0ffh,000h,0feh,002h,0ffh,0c0h,0ffh,000h,0feh,002h	; 1435  .....@..........
	defb 0ffh,0c0h,0ffh,000h,0ffh,001h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1445  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f9h,000h,0ffh,000h,0ffh,000h,0f6h,006h	; 1455  ................
	defb 0ffh,000h,0ffh,000h,0f9h,009h,0ffh,000h,0ffh,000h,0fbh,00bh,0ffh,000h,0ffh,000h	; 1465  ................
	defb 0fbh,00bh,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1475  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,07fh,000h,0ffh,000h,0fdh,001h	; 1485  ................
	defb 0bfh,080h,0ffh,000h,0fah,002h,05fh,040h,0ffh,000h,0ffh,003h,0dfh,0c0h,0ffh,000h	; 1495  ......_@........
	defb 0feh,002h,0dfh,0c0h,0ffh,000h,0ffh,001h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 14a5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,060h	; 14b5  ...............`
	defb 0ffh,000h,0ffh,000h,097h,090h,0ffh,000h,0feh,000h,0f7h,0f0h,0ffh,000h,0feh,000h	; 14c5  ................
	defb 0b7h,0b0h,0ffh,000h,0ffh,000h,06fh,060h,0ffh,000h,0ffh,000h,09fh,000h,0ffh,000h	; 14d5  ......o`........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,07fh,000h,0ffh,000h,0fdh,001h,0ffh,080h	; 14e5  ................
	defb 0ffh,000h,0feh,002h,07fh,040h,0ffh,000h,0ffh,003h,0ffh,0c0h,0ffh,000h,0feh,002h	; 14f5  .....@..........
	defb 0ffh,0c0h,0ffh,000h,0ffh,001h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1505  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f9h,000h,0ffh,000h,0ffh,000h,0f6h,006h	; 1515  ................
	defb 0ffh,000h,0ffh,000h,0f9h,009h,0ffh,000h,0ffh,000h,0ffh,00fh,0ffh,000h,0ffh,000h	; 1525  ................
	defb 0fbh,00bh,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1535  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,07fh,000h,0ffh,000h,0fdh,001h	; 1545  ................
	defb 0bfh,080h,0ffh,000h,0fah,002h,05fh,040h,0ffh,000h,0feh,002h,05fh,040h,0ffh,000h	; 1555  ......_@...._@..
	defb 0feh,002h,05fh,040h,0ffh,000h,0ffh,001h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 1565  .._@............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,060h	; 1575  ...............`
	defb 0ffh,000h,0ffh,000h,097h,090h,0ffh,000h,0feh,000h,097h,090h,0ffh,000h,0feh,000h	; 1585  ................
	defb 097h,090h,0ffh,000h,0ffh,000h,06fh,060h,0ffh,000h,0ffh,000h,09fh,000h,0ffh,000h	; 1595  ......o`........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,07fh,000h,0ffh,000h,0fdh,001h,0ffh,080h	; 15a5  ................
	defb 0ffh,000h,0feh,002h,07fh,040h,0ffh,000h,0feh,002h,07fh,040h,0ffh,000h,0feh,002h	; 15b5  .....@.....@....
	defb 07fh,040h,0ffh,000h,0ffh,001h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 15c5  .@..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f9h,000h,0ffh,000h,0ffh,000h,0f6h,006h	; 15d5  ................
	defb 0ffh,000h,0ffh,000h,0f9h,009h,0ffh,000h,0ffh,000h,0f9h,009h,0ffh,000h,0ffh,000h	; 15e5  ................
	defb 0f9h,009h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 15f5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,02ah	; 1605  ...............*
	defb 0ffh,000h,0ffh,000h,0ffh,055h,0ffh,000h,0ffh,000h,0ffh,02ah,0ffh,000h,0ffh,000h	; 1615  .....U.....*....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1625  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,015h	; 1635  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0aah,0ffh,080h,0ffh,000h,0ffh,055h,0ffh,040h,0ffh,000h	; 1645  ...........U.@..
	defb 0ffh,02ah,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1655  .*..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,02ah,0ffh,000h,0ffh,001h,0ffh,055h	; 1665  .........*.....U
	defb 0ffh,040h,0ffh,002h,0ffh,0aah,0ffh,0a0h,0ffh,005h,0ffh,055h,0ffh,050h,0ffh,002h	; 1675  .@.........U.P..
	defb 0ffh,0aah,0ffh,0a0h,0ffh,000h,0ffh,055h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1685  .......U........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0ffh,000h,0ffh,000h,0fdh,001h	; 1695  ................
	defb 07fh,000h,0ffh,000h,0fbh,003h,0bfh,080h,0ffh,000h,0feh,002h,0dfh,0c0h,0ffh,000h	; 16a5  ................
	defb 0feh,002h,0ffh,0e0h,0ffh,000h,0ffh,001h,0ffh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h	; 16b5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,040h	; 16c5  ...............@
	defb 0ffh,000h,0ffh,000h,0efh,0e0h,0ffh,000h,0feh,000h,0b7h,0b0h,0ffh,000h,0feh,000h	; 16d5  ................
	defb 0bbh,0b8h,0ffh,000h,0ffh,000h,077h,070h,0ffh,000h,0ffh,000h,08fh,000h,0ffh,000h	; 16e5  ......wp........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0ffh,000h,0ffh,000h,0fdh,001h,07fh,000h	; 16f5  ................
	defb 0ffh,000h,0ffh,003h,0bfh,080h,0ffh,000h,0feh,002h,0ffh,0c0h,0ffh,000h,0feh,002h	; 1705  ................
	defb 0ffh,0e0h,0ffh,000h,0ffh,001h,0ffh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1715  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,000h,0ffh,000h,0ffh,000h,0f5h,004h	; 1725  ................
	defb 0ffh,000h,0ffh,000h,0ffh,00eh,0ffh,000h,0ffh,000h,0fbh,00bh,0ffh,000h,0ffh,000h	; 1735  ................
	defb 0fbh,00bh,0ffh,080h,0ffh,000h,0ffh,007h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1745  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1755  ................
	defb 0ffh,000h,0ffh,000h,007h,000h,0ffh,000h,0fch,000h,0fbh,0f8h,0ffh,000h,0fbh,003h	; 1765  ................
	defb 007h,006h,0ffh,000h,0f6h,006h,001h,001h,0ffh,000h,0ech,00ch,000h,000h,0bfh,080h	; 1775  ................
	defb 0d8h,018h,000h,000h,05fh,040h,0b0h,030h,000h,000h,02fh,020h,0b0h,030h,000h,000h	; 1785  ...._@.0../ .0..
	defb 02fh,020h,060h,060h,000h,000h,05fh,040h,060h,060h,001h,001h,0bfh,080h,060h,060h	; 1795  / ``.._@``....``
	defb 006h,006h,05fh,040h,060h,060h,07ah,07ah,02fh,020h,063h,063h,0a2h,0a2h,02fh,020h	; 17a5  .._@``zz/ cc../ 
	defb 0b1h,031h,036h,036h,02fh,020h,0b0h,030h,0dch,0dch,02fh,020h,0d8h,018h,030h,030h	; 17b5  .166/ .0../ ..00
	defb 05fh,040h,0ech,00ch,00fh,00fh,0bfh,080h,0f6h,006h,001h,001h,07fh,000h,0fbh,003h	; 17c5  _@..............
	defb 086h,086h,0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0ffh,000h,007h,000h,0ffh,000h	; 17d5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,087h,000h	; 17e5  ................
	defb 0ffh,000h,0feh,000h,07fh,07ch,0ffh,000h,0fdh,001h,0c7h,086h,0ffh,000h,0fbh,003h	; 17f5  .....|..........
	defb 001h,001h,07fh,000h,0f6h,006h,000h,000h,0bfh,080h,0ech,00ch,000h,000h,05fh,040h	; 1805  .............._@
	defb 0d8h,018h,000h,000h,05fh,040h,0b0h,030h,003h,003h,0bfh,080h,0b0h,030h,00dh,00dh	; 1815  ...._@.0.....0..
	defb 07fh,000h,060h,060h,012h,012h,0ffh,000h,060h,060h,021h,021h,03fh,000h,060h,060h	; 1825  ..``....``!!?.``
	defb 041h,043h,0dfh,080h,060h,060h,083h,086h,02fh,040h,063h,063h,006h,00ch,057h,0a0h	; 1835  AC..``../@cc..W.
	defb 0b1h,031h,006h,00ch,057h,0a0h,0b0h,030h,086h,08ch,017h,020h,0d8h,018h,043h,046h	; 1845  .1..W..0... ..CF
	defb 02fh,040h,0ech,00ch,031h,033h,0dfh,080h,0f6h,006h,00fh,00fh,03fh,000h,0fbh,003h	; 1855  /@..13......?...
	defb 086h,086h,0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0ffh,000h,007h,000h,0ffh,000h	; 1865  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1875  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1885  ................
	defb 0fch,000h,0ffh,000h,0ffh,000h,0f3h,003h,0ffh,000h,0ffh,000h,0cch,00ch,0ffh,000h	; 1895  ................
	defb 0ffh,000h,03ch,03ch,0ffh,000h,0feh,000h,0c2h,0c2h,0ffh,000h,0fdh,001h,080h,080h	; 18a5  ..<<............
	defb 0ffh,000h,0fdh,001h,000h,000h,0ffh,000h,0fah,002h,000h,000h,0ffh,000h,0fah,002h	; 18b5  ................
	defb 000h,000h,0ffh,000h,0fah,002h,018h,018h,0ffh,000h,0fah,002h,0f4h,0f4h,0ffh,000h	; 18c5  ................
	defb 0fdh,001h,01ch,01ch,0ffh,000h,0fah,002h,018h,018h,0ffh,000h,0fbh,003h,030h,030h	; 18d5  ..............00
	defb 0ffh,000h,0fdh,001h,0f0h,0f0h,0ffh,000h,0feh,000h,060h,060h,0ffh,000h,0ffh,000h	; 18e5  ..........``....
	defb 0b0h,030h,0ffh,000h,0ffh,000h,0cfh,00fh,0ffh,000h,0ffh,000h,0f0h,000h,0ffh,000h	; 18f5  .0..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,0ffh,000h	; 1905  ................
	defb 0ffh,000h,0cfh,00fh,03fh,000h,0ffh,000h,030h,030h,0d3h,0c0h,0ffh,000h,0c0h,0c0h	; 1915  ....?...00......
	defb 02dh,02ch,0ffh,000h,000h,000h,016h,016h,0ffh,000h,000h,000h,00ah,00ah,0ffh,000h	; 1925  -,..............
	defb 000h,000h,00eh,00eh,0ffh,000h,000h,000h,005h,004h,0ffh,000h,080h,080h,005h,004h	; 1935  ................
	defb 0ffh,000h,040h,040h,005h,004h,0ffh,000h,000h,000h,005h,004h,0ffh,000h,020h,020h	; 1945  ..@@..........  
	defb 005h,004h,0ffh,000h,010h,010h,02bh,028h,0ffh,000h,010h,010h,05bh,058h,0ffh,000h	; 1955  ......+(....[X..
	defb 012h,012h,0b7h,0b0h,0ffh,000h,015h,015h,0cfh,0c0h,0ffh,000h,01bh,01bh,03fh,000h	; 1965  ..............?.
	defb 0ffh,000h,02ch,02ch,0ffh,000h,0ffh,000h,033h,030h,0ffh,000h,0ffh,000h,0cfh,0c0h	; 1975  ..,,....30......
	defb 0ffh,000h,0ffh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1985  ....?...........
	defb 0feh,000h,007h,000h,0ffh,000h,0f9h,001h,0f9h,0f8h,0ffh,000h,0f7h,007h,0a6h,0a6h	; 1995  ................
	defb 0ffh,000h,0efh,00fh,0f1h,0f1h,07fh,000h,0ddh,01dh,0c0h,0c0h,0bfh,080h,0bch,03ch	; 19a5  ...............<
	defb 0d2h,0d2h,05fh,040h,0bfh,03fh,0efh,0efh,05fh,040h,07fh,07fh,0ffh,0ffh,02fh,020h	; 19b5  .._@.?.._@..../ 
	defb 07fh,07fh,0ffh,0ffh,0afh,0a0h,07fh,07fh,0ffh,0ffh,0afh,0a0h,07fh,07fh,0ffh,0ffh	; 19c5  ................
	defb 0efh,0e0h,07fh,07fh,0ffh,0ffh,0afh,0a0h,07fh,07fh,0ffh,0ffh,0afh,0a0h,07fh,07fh	; 19d5  ................
	defb 0ffh,0ffh,0efh,0e0h,0bfh,03fh,0ffh,0ffh,0dfh,0c0h,0bfh,03fh,0ffh,0ffh,05fh,040h	; 19e5  .....?.....?.._@
	defb 0dfh,01fh,0ffh,0ffh,0bfh,080h,0efh,02fh,0ffh,0ffh,07fh,000h,0f7h,077h,0feh,0feh	; 19f5  ......./.....w..
	defb 0ffh,0c0h,0ffh,07dh,0f9h,0fdh,0ffh,0a0h,0ffh,03fh,0cfh,0e7h,0ffh,0a0h,0ffh,009h	; 1a05  ...}.....?......
	defb 0ffh,0ffh,0ffh,000h,0ffh,003h,0ffh,098h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1a15  ................
	defb 0feh,000h,007h,000h,0ffh,000h,0f9h,001h,0f9h,0f8h,0ffh,000h,0f7h,007h,046h,046h	; 1a25  ..............FF
	defb 0ffh,000h,0efh,00fh,0f1h,0f1h,07fh,000h,0dfh,01fh,0e0h,0e0h,0bfh,080h,0bfh,03fh	; 1a35  ...............?
	defb 0f2h,0f2h,05fh,040h,0bfh,03fh,0ffh,0ffh,05fh,040h,07fh,07fh,0ffh,0ffh,02fh,020h	; 1a45  .._@.?.._@..../ 
	defb 07fh,07fh,0ffh,0ffh,0afh,0a0h,07bh,07bh,0ffh,0ffh,0afh,0a0h,077h,077h,0ffh,0ffh	; 1a55  ......{{....ww..
	defb 0efh,0e0h,073h,073h,0ffh,0ffh,0afh,0a0h,07fh,07fh,0ffh,0ffh,0afh,0a0h,05eh,05eh	; 1a65  ..ss..........^^
	defb 0ffh,0ffh,0efh,0e0h,08dh,00dh,0ffh,0ffh,0dfh,0c0h,0bch,03ch,0ffh,0ffh,05fh,040h	; 1a75  ...........<.._@
	defb 0dfh,01fh,0ffh,0ffh,0bfh,080h,0efh,02fh,0ffh,0ffh,07fh,000h,0f7h,077h,0feh,0feh	; 1a85  ......./.....w..
	defb 0ffh,0c0h,0ffh,07dh,0f9h,0fdh,0ffh,0a0h,0ffh,03fh,0cfh,0e7h,0ffh,0a0h,0ffh,009h	; 1a95  ...}.....?......
	defb 0ffh,0ffh,0ffh,000h,0ffh,003h,0ffh,098h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1aa5  ................
	defb 0feh,000h,007h,000h,0ffh,000h,0f9h,001h,0f9h,0f8h,0ffh,000h,0f7h,007h,046h,046h	; 1ab5  ..............FF
	defb 0ffh,000h,0efh,00fh,0f1h,0f1h,07fh,000h,0dfh,01fh,0e0h,0e0h,0bfh,080h,0bfh,03fh	; 1ac5  ...............?
	defb 0f2h,0f2h,05fh,040h,0bfh,03fh,0ffh,0ffh,05fh,040h,07fh,07fh,0ffh,0ffh,02fh,020h	; 1ad5  .._@.?.._@..../ 
	defb 07fh,07fh,0ffh,0ffh,0afh,0a0h,07fh,07fh,0ffh,0ffh,0afh,0a0h,07fh,07fh,0ffh,0ffh	; 1ae5  ................
	defb 0efh,0e0h,07fh,07fh,0ffh,0ffh,0afh,0a0h,07fh,07fh,0ffh,0ffh,0afh,0a0h,07fh,07fh	; 1af5  ................
	defb 0ffh,0ffh,0efh,0e0h,0bfh,03fh,0ffh,0ffh,0dfh,0c0h,0beh,03eh,0ffh,0ffh,05fh,040h	; 1b05  .....?.....>.._@
	defb 0ddh,01dh,0ffh,0ffh,0bfh,080h,0ech,02ch,0ffh,0ffh,07fh,000h,0f7h,077h,0feh,0feh	; 1b15  .......,.....w..
	defb 0ffh,0c0h,0ffh,07dh,0f9h,0fdh,0ffh,0a0h,0ffh,03fh,0cfh,0e7h,0ffh,0a0h,0ffh,009h	; 1b25  ...}.....?......
	defb 0ffh,0ffh,0ffh,000h,0ffh,003h,0ffh,098h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1b35  ................
	defb 0feh,000h,007h,000h,0ffh,000h,0f9h,001h,0f9h,0f8h,0ffh,000h,0f7h,007h,046h,046h	; 1b45  ..............FF
	defb 0ffh,000h,0efh,00fh,0f1h,0f1h,07fh,000h,0dfh,01fh,0e0h,0e0h,0bfh,080h,0bfh,03fh	; 1b55  ...............?
	defb 0f2h,0f2h,05fh,040h,0bfh,03fh,0ffh,0ffh,05fh,040h,07fh,07fh,0ffh,0ffh,02fh,020h	; 1b65  .._@.?.._@..../ 
	defb 07fh,07fh,0ffh,0ffh,0afh,0a0h,07fh,07fh,0ffh,0ffh,0afh,0a0h,07fh,07fh,0ffh,0ffh	; 1b75  ................
	defb 0efh,0e0h,07fh,07fh,0ffh,0ffh,0afh,0a0h,07fh,07fh,0ffh,0ffh,0afh,0a0h,07fh,07fh	; 1b85  ................
	defb 0ffh,0ffh,0efh,0e0h,0bfh,03fh,0ffh,0ffh,0dfh,0c0h,0bfh,03fh,0ffh,0ffh,05fh,040h	; 1b95  .....?.....?.._@
	defb 0dfh,01fh,0ffh,0ffh,0bfh,080h,0efh,02fh,0ffh,0ffh,07fh,000h,0f7h,077h,0feh,0feh	; 1ba5  ......./.....w..
	defb 0ffh,0c0h,0ffh,07dh,0f9h,0fdh,0ffh,0a0h,0ffh,03fh,0cfh,0e7h,0ffh,0a0h,0ffh,009h	; 1bb5  ...}.....?......
	defb 0ffh,0ffh,0ffh,000h,0ffh,003h,0ffh,098h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1bc5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,00fh,000h,0ffh,000h,0f9h,001h,0e3h,0e0h	; 1bd5  ................
	defb 0ffh,000h,0f6h,006h,00dh,00ch,0ffh,000h,0eah,008h,0fah,0fah,0ffh,000h,0d5h,014h	; 1be5  ................
	defb 07dh,03dh,07fh,000h,0aah,028h,0b2h,012h,07fh,000h,0b5h,020h,053h,003h,0bfh,080h	; 1bf5  }=...(..... S...
	defb 04ah,040h,0afh,007h,03fh,000h,055h,040h,055h,001h,05fh,040h,04ah,040h,0a9h,001h	; 1c05  J@..?.U@U._@J@..
	defb 05fh,040h,055h,040h,055h,001h,05fh,040h,04ah,040h,0a9h,001h,05fh,040h,055h,040h	; 1c15  _@U@U._@J@.._@U@
	defb 054h,000h,05fh,040h,0aah,020h,0aah,002h,0bfh,080h,0a5h,020h,052h,002h,0bfh,080h	; 1c25  T._@. ..... R...
	defb 0d2h,010h,0a5h,005h,07fh,000h,0e8h,008h,052h,002h,0ffh,000h,0feh,016h,00dh,00dh	; 1c35  ........R.......
	defb 0ffh,000h,0ffh,021h,0ffh,0f2h,0ffh,080h,0ffh,000h,0ffh,003h,0ffh,000h,0ffh,040h	; 1c45  ...!...........@
	defb 0ffh,001h,0ffh,000h,0ffh,000h,0ffh,001h,0ffh,040h,0ffh,040h,0ffh,000h,0ffh,000h	; 1c55  .........@.@....
	defb 0fdh,000h,07dh,000h,0ffh,000h,0f6h,000h,09ah,082h,0ffh,000h,0eah,008h,0e9h,0e0h	; 1c65  ..}.............
	defb 0dfh,000h,0b7h,004h,05ch,00ch,0afh,020h,04dh,048h,0eah,002h,05fh,040h,087h,000h	; 1c75  ....\.. MH.._@..
	defb 0b5h,005h,03fh,000h,0aeh,020h,0eeh,002h,0dfh,000h,0afh,020h,0fdh,001h,02fh,020h	; 1c85  ..?.. ..... ../ 
	defb 08bh,000h,0fah,002h,0bfh,000h,05fh,040h,0ffh,001h,05fh,040h,05fh,040h,0feh,000h	; 1c95  ......_@.._@_@..
	defb 04bh,040h,0bfh,000h,0ffh,001h,055h,044h,05fh,040h,0ffh,001h,05bh,040h,05fh,040h	; 1ca5  K@....UD_@..[@_@
	defb 0fdh,000h,0afh,020h,0bfh,000h,0feh,002h,0dfh,080h,0ffh,000h,0feh,002h,0ffh,040h	; 1cb5  ... ...........@
	defb 0ffh,000h,0ffh,005h,07fh,000h,0ffh,008h,0ffh,002h,0ffh,000h,0ffh,000h,0fdh,004h	; 1cc5  ................
	defb 0ffh,000h,0ffh,021h,0fbh,060h,0ffh,080h,0ffh,000h,0ffh,002h,0ffh,000h,0ffh,000h	; 1cd5  ...!.`..........
	defb 0ffh,000h,0ffh,040h,0ffh,040h,0ffh,001h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1ce5  ...@.@..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1cf5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1d05  ................
	defb 0fch,000h,0ffh,000h,0ffh,000h,0f3h,003h,0ffh,000h,0ffh,000h,0cch,00ch,0ffh,000h	; 1d15  ................
	defb 0ffh,000h,03ch,03ch,0ffh,000h,0feh,000h,0c1h,0c1h,0ffh,000h,0fdh,001h,080h,080h	; 1d25  ..<<............
	defb 0ffh,000h,0fdh,001h,000h,000h,0ffh,000h,0fah,002h,000h,000h,0ffh,000h,0fah,002h	; 1d35  ................
	defb 000h,000h,0ffh,000h,0fah,002h,018h,018h,0ffh,000h,0fah,002h,0e4h,0e4h,0ffh,000h	; 1d45  ................
	defb 0fdh,001h,01ch,01ch,0ffh,000h,0fah,002h,098h,098h,0ffh,000h,0fbh,003h,030h,030h	; 1d55  ..............00
	defb 0ffh,000h,0fdh,001h,0f0h,0f0h,0ffh,000h,0feh,000h,060h,060h,0ffh,000h,0ffh,000h	; 1d65  ..........``....
	defb 0b0h,030h,0ffh,000h,0ffh,000h,0cfh,00fh,0ffh,000h,0ffh,000h,0f0h,000h,0ffh,000h	; 1d75  .0..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,0ffh,000h	; 1d85  ................
	defb 0ffh,000h,0cfh,00fh,03fh,000h,0ffh,000h,030h,030h,0c3h,0c0h,0ffh,000h,0c0h,0c0h	; 1d95  ....?...00......
	defb 03dh,03ch,0ffh,000h,000h,000h,016h,016h,0ffh,000h,000h,000h,00ah,00ah,0ffh,000h	; 1da5  =<..............
	defb 000h,000h,00ah,00ah,0ffh,000h,000h,000h,005h,004h,0ffh,000h,000h,000h,005h,004h	; 1db5  ................
	defb 0ffh,000h,040h,040h,005h,004h,0ffh,000h,020h,020h,005h,004h,0ffh,000h,020h,020h	; 1dc5  ..@@....  ....  
	defb 005h,004h,0ffh,000h,000h,000h,01bh,018h,0ffh,000h,010h,010h,0abh,0a8h,0ffh,000h	; 1dd5  ................
	defb 015h,015h,077h,070h,0ffh,000h,01bh,01bh,0cfh,0c0h,0ffh,000h,017h,017h,03fh,000h	; 1de5  ..wp..........?.
	defb 0ffh,000h,03ch,03ch,0ffh,000h,0ffh,000h,033h,030h,0ffh,000h,0ffh,000h,0cfh,0c0h	; 1df5  ..<<....30......
	defb 0ffh,000h,0ffh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1e05  ....?...........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,01fh,000h	; 1e15  ................
	defb 0ffh,000h,0fdh,001h,0efh,0e0h,0ffh,000h,0fbh,003h,017h,010h,0ffh,000h,0f4h,004h	; 1e25  ................
	defb 04bh,048h,0ffh,000h,0f6h,006h,00bh,008h,0ffh,000h,0f5h,005h,08bh,088h,0ffh,000h	; 1e35  KH..............
	defb 0f4h,004h,00bh,008h,0ffh,000h,0fah,002h,017h,010h,0ffh,000h,0fdh,001h,0efh,0e0h	; 1e45  ................
	defb 0ffh,000h,0feh,000h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1e55  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1e65  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,01fh,000h	; 1e75  ................
	defb 0ffh,000h,0fdh,001h,0efh,0e0h,0ffh,000h,0fah,002h,037h,030h,0ffh,000h,0f4h,004h	; 1e85  ..........70....
	defb 00bh,008h,0ffh,000h,0f4h,004h,04bh,048h,0ffh,000h,0f4h,004h,03bh,038h,0ffh,000h	; 1e95  ......KH....;8..
	defb 0f4h,004h,00bh,008h,0ffh,000h,0fah,002h,017h,010h,0ffh,000h,0fdh,001h,0efh,0e0h	; 1ea5  ................
	defb 0ffh,000h,0feh,000h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1eb5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1ec5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fch,000h,07fh,000h,0ffh,000h,0fbh,003h,0bfh,080h	; 1ed5  ................
	defb 0ffh,000h,0f4h,004h,05fh,040h,0ffh,000h,0e9h,009h,06fh,060h,0ffh,000h,0e8h,008h	; 1ee5  ...._@....o`....
	defb 02fh,020h,0ffh,000h,0e8h,008h,0afh,0a0h,0ffh,000h,0f5h,005h,05fh,040h,0ffh,000h	; 1ef5  / .........._@..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fch,000h,07fh,000h,0ffh,000h,0fbh,003h,0bfh,080h	; 1f05  ................
	defb 0ffh,000h,0f4h,004h,05fh,040h,0ffh,000h,0e8h,008h,0afh,0a0h,0ffh,000h,0e8h,008h	; 1f15  ...._@..........
	defb 02fh,020h,0ffh,000h,0e8h,008h,06fh,060h,0ffh,000h,0f4h,004h,05fh,040h,0ffh,000h	; 1f25  / ....o`...._@..
	defb 0e3h,003h,0bfh,080h,0ffh,000h,0dah,01ah,0dfh,0c0h,0ffh,000h,0d6h,016h,05fh,040h	; 1f35  .............._@
	defb 0ffh,000h,0e9h,000h,05fh,040h,0ffh,000h,0ffh,000h,06fh,060h,0ffh,000h,0ffh,000h	; 1f45  ...._@....o`....
	defb 09fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1f55  ................
	defb 0fbh,003h,0bfh,080h,0ffh,000h,0f3h,003h,0dfh,0c0h,0ffh,000h,0eeh,00eh,05fh,040h	; 1f65  .............._@
	defb 0ffh,000h,0e8h,008h,0bfh,080h,0ffh,000h,0f6h,000h,0dfh,0c0h,0ffh,000h,0ffh,000h	; 1f75  ................
	defb 03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1f85  ?...............
	defb 0fbh,003h,0bfh,080h,0ffh,000h,0fdh,001h,05fh,040h,0ffh,000h,0fbh,003h,0bfh,080h	; 1f95  ........_@......
	defb 0ffh,000h,0fbh,003h,07fh,000h,0ffh,000h,0fdh,001h,0bfh,080h,0ffh,000h,0feh,000h	; 1fa5  ................
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1fb5  ................
	defb 0fbh,003h,0bfh,080h,0ffh,000h,0fdh,001h,0dfh,0c0h,0ffh,000h,0f9h,001h,05fh,040h	; 1fc5  .............._@
	defb 0ffh,000h,0f6h,006h,0bfh,080h,0ffh,000h,0f4h,004h,0dfh,0c0h,0ffh,000h,0fbh,000h	; 1fd5  ................
	defb 03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1fe5  ?...............
	defb 0fbh,003h,0bfh,080h,0ffh,000h,0e2h,002h,0dfh,0c0h,0ffh,000h,0deh,01eh,02fh,020h	; 1ff5  ............../ 
	defb 0ffh,000h,0d1h,010h,0b7h,030h,0ffh,000h,0efh,000h,0cfh,000h,0ffh,000h,0ffh,000h	; 2005  .....0..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2015  ................
	defb 0f8h,000h,001h,000h,0ffh,000h,0e7h,007h,0feh,0feh,07fh,000h,0dch,01ch,04bh,04bh	; 2025  ..............KK
	defb 0bfh,080h,0a8h,028h,00ch,00ch,05fh,040h,051h,051h,040h,040h,0afh,0a0h,048h,048h	; 2035  ...(.._@QQ@@..HH
	defb 0a1h,0a1h,02fh,020h,060h,060h,048h,048h,06fh,060h,07ah,07ah,007h,007h,0afh,0a0h	; 2045  ../ ``HHo`zz....
	defb 077h,077h,0f5h,0f5h,02fh,020h,0bah,03ah,0a2h,0a2h,05fh,040h,0bdh,03dh,010h,010h	; 2055  ww../ .:.._@.=..
	defb 0dfh,0c0h,0bah,03ah,0a8h,0a8h,05fh,040h,0bdh,03dh,003h,003h,05fh,040h,0deh,01eh	; 2065  ...:.._@.=.._@..
	defb 031h,031h,0bfh,080h,0ddh,01dh,06ah,06ah,0bfh,080h,0deh,01eh,090h,090h,0bfh,080h	; 2075  11....jj........
	defb 0dbh,01bh,002h,002h,0bfh,080h,0eeh,00eh,0a5h,0a5h,07fh,000h,0edh,00dh,067h,067h	; 2085  ..............gg
	defb 07fh,000h,0efh,00fh,091h,091h,07fh,000h,0f7h,007h,052h,052h,0ffh,000h,0fbh,003h	; 2095  ..........RR....
	defb 0adh,0ach,0ffh,000h,0fch,000h,0f3h,0f0h,0ffh,000h,0ffh,000h,00fh,000h,0ffh,000h	; 20a5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 20b5  ................
	defb 0cfh,040h,0ffh,080h,0ffh,000h,0cfh,040h,07fh,040h,0ffh,000h,08fh,080h,03fh,030h	; 20c5  .@.....@.@....?0
	defb 0ffh,003h,02fh,020h,04fh,04eh,0fch,01ch,09fh,090h,091h,091h,0e2h,0e2h,07fh,070h	; 20d5  ../ ON.........p
	defb 0e4h,0e4h,009h,009h,09fh,090h,0f9h,0f9h,026h,026h,02fh,020h,00eh,00eh,0d9h,0d9h	; 20e5  ........&&/ ....
	defb 04fh,010h,023h,003h,0e2h,0e0h,0afh,000h,008h,000h,0d4h,0c4h,05fh,010h,094h,080h	; 20f5  O.#........._...
	defb 0a8h,080h,0afh,000h,0cah,0c0h,095h,080h,01fh,010h,030h,030h,0aah,080h,06fh,060h	; 2105  ..........00..o`
	defb 084h,080h,0d1h,0d1h,08fh,080h,021h,021h,046h,046h,05fh,000h,088h,088h,018h,018h	; 2115  ......!!FF_.....
	defb 0afh,000h,063h,063h,065h,060h,07fh,020h,019h,019h,0cah,0c0h,0efh,040h,084h,084h	; 2125  ..cce`. .....@..
	defb 0a5h,081h,05fh,000h,0a2h,0a2h,08bh,083h,0afh,000h,0aah,0aah,097h,086h,04fh,000h	; 2135  .._...........O.
	defb 0b2h,0b2h,0aeh,08ch,09fh,010h,02ah,02ah,09dh,098h,05fh,090h,08ah,08ah,0aah,081h	; 2145  ......**.._.....
	defb 09fh,010h,062h,062h,095h,082h,05fh,030h,01ah,01ah,08ah,080h,01fh,050h,0c6h,0c6h	; 2155  ..bb.._0.....P..
	defb 0a1h,091h,0bfh,0b0h,071h,071h,0c7h,0c7h,0dfh,0d0h,01fh,01fh,07ch,07ch,0afh,0a0h	; 2165  ....qq......||..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,087h,000h,0ffh,000h,0feh,000h,079h,078h	; 2175  ..............yx
	defb 0ffh,000h,0fdh,001h,0a6h,0a6h,0ffh,000h,0fbh,003h,001h,001h,07fh,000h,0f6h,006h	; 2185  ................
	defb 080h,080h,0bfh,080h,0ech,00ch,000h,000h,0bfh,080h,0eah,00ah,001h,001h,0dfh,0c0h	; 2195  ................
	defb 0dch,01ch,002h,002h,06fh,060h,0d8h,018h,000h,000h,02fh,020h,0d4h,014h,004h,004h	; 21a5  ....o`..../ ....
	defb 02fh,020h,0b8h,038h,000h,000h,02fh,020h,0b4h,034h,000h,000h,05fh,040h,0a8h,028h	; 21b5  / .8../ .4.._@.(
	defb 004h,004h,05fh,040h,0b4h,034h,000h,000h,0bfh,080h,0b9h,039h,003h,003h,07fh,000h	; 21c5  .._@.4.....9....
	defb 0b4h,034h,004h,004h,0ffh,000h,0dah,01ah,00bh,008h,0ffh,000h,0bch,03ch,037h,030h	; 21d5  .4...........<70
	defb 0ffh,000h,076h,076h,0efh,0e0h,0ffh,000h,068h,068h,02fh,020h,0ffh,000h,0b5h,035h	; 21e5  ..vv....hh/ ...5
	defb 02fh,020h,0ffh,000h,0deh,01eh,02fh,020h,0ffh,000h,0d3h,01bh,0dfh,0c0h,0ffh,000h	; 21f5  / ..../ ........
	defb 0eeh,00eh,0ffh,000h,0ffh,000h,0d1h,011h,07fh,000h,0ffh,000h,0eeh,00eh,0ffh,000h	; 2205  ................
	defb 0ffh,000h,0d1h,011h,07fh,000h,0ffh,000h,0eeh,00eh,0ffh,000h,0ffh,000h,0d1h,011h	; 2215  ................
	defb 07fh,000h,0ffh,000h,0eeh,00eh,0ffh,000h,0ffh,000h,0d1h,011h,07fh,000h,0ffh,000h	; 2225  ................
	defb 0beh,03eh,01fh,01fh,017h,010h,0deh,01eh,004h,004h,017h,010h,0deh,01eh,000h,000h	; 2235  .>..............
	defb 02fh,020h,0deh,01eh,000h,000h,05fh,040h,0efh,00fh,000h,000h,0bfh,080h,0edh,00dh	; 2245  / ...._@........
	defb 0c3h,0c3h,07fh,000h,0f6h,006h,07ch,07ch,0ffh,000h,0f9h,000h,083h,000h,0ffh,000h	; 2255  ......||........
	defb 0bfh,03fh,01fh,01fh,017h,010h,0beh,03eh,004h,004h,017h,010h,0deh,01eh,000h,000h	; 2265  .?.....>........
	defb 02fh,020h,0deh,01eh,000h,000h,05fh,040h,0dfh,01fh,000h,000h,0bfh,080h,0d9h,019h	; 2275  / ...._@........
	defb 0c3h,0c3h,07fh,000h,0a6h,020h,07ch,07ch,0ffh,000h,0dfh,000h,083h,000h,0ffh,000h	; 2285  ..... ||........
	defb 0beh,03eh,01fh,01fh,017h,010h,0beh,03eh,004h,004h,017h,010h,07ch,07ch,000h,000h	; 2295  .>.....>....||..
	defb 02fh,020h,07ch,07ch,000h,000h,05fh,040h,067h,067h,000h,000h,0bfh,080h,0abh,023h	; 22a5  / ||.._@gg.....#
	defb 0c3h,0c3h,07fh,000h,0dch,000h,07ch,07ch,0ffh,000h,0ffh,000h,083h,000h,0ffh,000h	; 22b5  ......||........
	defb 0bfh,03fh,0f0h,0f0h,02fh,020h,0bfh,03fh,0f0h,0f0h,05fh,040h,0bfh,03fh,0f0h,0f0h	; 22c5  .?../ .?.._@.?..
	defb 0bfh,080h,0dfh,01fh,0f1h,0f1h,07fh,000h,0dfh,01fh,0e6h,0e6h,0ffh,000h,0efh,00fh	; 22d5  ................
	defb 0f9h,0f8h,0ffh,000h,0f6h,006h,0c7h,0c0h,0ffh,000h,0f9h,000h,03fh,000h,0ffh,000h	; 22e5  ............?...
	defb 0bfh,03fh,0f0h,0f0h,02fh,020h,0bfh,03fh,0f0h,0f0h,05fh,040h,0bfh,03fh,0e0h,0e0h	; 22f5  .?../ .?.._@.?..
	defb 0bfh,080h,0bfh,03fh,0e1h,0e1h,07fh,000h,0dfh,01fh,0c6h,0c6h,0ffh,000h,0dfh,01fh	; 2305  ...?............
	defb 0f9h,0f8h,0ffh,000h,0b6h,036h,007h,000h,0ffh,000h,0c9h,000h,0ffh,000h,0ffh,000h	; 2315  .....6..........
	defb 0bfh,03fh,0f0h,0f0h,02fh,020h,0bfh,03fh,0e0h,0e0h,05fh,040h,0bfh,03fh,0e0h,0e0h	; 2325  .?../ .?.._@.?..
	defb 0bfh,080h,0bfh,03fh,0c1h,0c1h,07fh,000h,03fh,03fh,086h,086h,0ffh,000h,0ffh,0ffh	; 2335  ...?....??......
	defb 0f9h,0f8h,0ffh,000h,06eh,06eh,007h,000h,0ffh,000h,089h,008h,0ffh,000h,0ffh,000h	; 2345  ....nn..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2355  ................
	defb 0ffh,000h,0ffh,000h,083h,000h,03fh,000h,0feh,000h,07ch,07ch,0dfh,0c0h,0fdh,001h	; 2365  ......?...||....
	defb 0ffh,0ffh,0afh,0a0h,0fbh,003h,0c6h,0c6h,0afh,0a0h,0f7h,007h,031h,031h,06fh,060h	; 2375  ............11o`
	defb 0eeh,00eh,078h,078h,02fh,020h,0deh,01eh,05ch,05ch,017h,010h,0deh,01eh,054h,054h	; 2385  ..xx/ ..\\....TT
	defb 017h,010h,0afh,02fh,038h,038h,00bh,008h,0bbh,03bh,080h,080h,00bh,008h,0bch,03ch	; 2395  .../88...;.....<
	defb 000h,000h,01bh,018h,0bfh,03fh,000h,000h,02bh,028h,0bfh,03fh,0a0h,0a0h,0cbh,0c8h	; 23a5  .....?..+(.?....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,007h,000h	; 23b5  ................
	defb 0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0fbh,003h,016h,016h,0ffh,000h,0f4h,004h	; 23c5  ................
	defb 07fh,07fh,07fh,000h,0ebh,00bh,079h,079h,0bfh,080h,0d7h,017h,0f3h,0f3h,0dfh,0c0h	; 23d5  ......yy........
	defb 0bfh,03fh,0f2h,0f2h,0efh,0e0h,0bfh,03fh,0f2h,0f2h,0afh,0a0h,05fh,05fh,0f9h,0f9h	; 23e5  .?.....?....__..
	defb 0d7h,0d0h,06fh,06fh,0fch,0fch,017h,010h,079h,079h,0feh,0feh,017h,010h,07fh,07fh	; 23f5  ..oo....yy......
	defb 000h,000h,017h,010h,07fh,07fh,0fdh,0fdh,037h,030h,07fh,07fh,0f8h,0f8h,0efh,0e0h	; 2405  ........70......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2415  ................
	defb 0ffh,000h,0ffh,000h,083h,000h,0ffh,000h,0fch,000h,07ch,07ch,0ffh,000h,0f3h,003h	; 2425  ..........||....
	defb 0f3h,0f3h,0ffh,000h,0efh,00fh,0c6h,0c6h,0ffh,000h,0dfh,01fh,09fh,09fh,0ffh,000h	; 2435  ................
	defb 0bfh,03fh,08bh,08bh,0ffh,000h,0b8h,038h,0c6h,0c6h,0ffh,000h,071h,071h,000h,000h	; 2445  .?.....8....qq..
	defb 0ffh,000h,063h,063h,000h,000h,0ffh,000h,066h,066h,080h,080h,0ffh,000h,077h,077h	; 2455  ..cc....ff....ww
	defb 081h,081h,0ffh,000h,0b3h,033h,006h,006h,0ffh,000h,0b8h,038h,008h,008h,0ffh,000h	; 2465  .....3.....8....
	defb 0deh,01eh,00ch,00ch,0ffh,000h,0ech,00ch,010h,010h,0ffh,000h,0f3h,003h,083h,083h	; 2475  ................
	defb 0ffh,000h,0fch,000h,07ch,07ch,0ffh,000h,0ffh,000h,083h,000h,0ffh,000h,0ffh,000h	; 2485  ....||..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2495  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 24a5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h,0ffh,000h,09fh,080h	; 24b5  ................
	defb 0ffh,000h,0ffh,000h,06fh,0e0h,0ffh,000h,0ffh,000h,017h,070h,0ffh,000h,0ffh,000h	; 24c5  ....o......p....
	defb 00bh,048h,0ffh,000h,0ffh,000h,005h,004h,0ffh,000h,0ffh,000h,005h,004h,0ffh,000h	; 24d5  .H..............
	defb 0ffh,000h,002h,012h,0ffh,000h,0ffh,000h,0c2h,0e2h,0ffh,000h,0ffh,000h,025h,044h	; 24e5  ..............%D
	defb 0ffh,000h,0ffh,000h,005h,004h,0ffh,000h,0ffh,000h,00bh,008h,0ffh,000h,0ffh,000h	; 24f5  ................
	defb 017h,010h,0ffh,000h,0ffh,000h,06fh,060h,0ffh,000h,0ffh,000h,09fh,080h,0ffh,000h	; 2505  ......o`........
	defb 0ffh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2515  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2525  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2535  ................
	defb 0ffh,000h,0ffh,000h,083h,000h,0ffh,000h,0fch,000h,07ch,07ch,0ffh,000h,0f3h,003h	; 2545  ..........||....
	defb 083h,083h,0ffh,000h,0ech,00ch,03ch,03ch,0ffh,000h,0d0h,010h,046h,046h,0ffh,000h	; 2555  ......<<....FF..
	defb 0a0h,020h,02eh,02eh,0ffh,000h,0a4h,024h,01ch,01ch,0ffh,000h,04ah,04ah,000h,000h	; 2565  . .....$....JJ..
	defb 0ffh,000h,049h,049h,000h,000h,0ffh,000h,04bh,04bh,000h,000h,0ffh,000h,04fh,04fh	; 2575  ..II....KK....OO
	defb 001h,001h,0ffh,000h,0a6h,026h,00eh,00eh,0ffh,000h,0a0h,020h,010h,010h,0ffh,000h	; 2585  .....&..... ....
	defb 0d0h,010h,010h,010h,0ffh,000h,0ech,00ch,000h,000h,0ffh,000h,0f3h,003h,083h,083h	; 2595  ................
	defb 0ffh,000h,0fch,000h,07ch,07ch,0ffh,000h,0ffh,000h,083h,000h,0ffh,000h,0ffh,000h	; 25a5  ....||..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 25b5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 25c5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h,0ffh,000h,09fh,080h	; 25d5  ................
	defb 0ffh,000h,0ffh,000h,06fh,060h,0ffh,000h,0ffh,000h,017h,010h,0ffh,000h,0ffh,000h	; 25e5  ....o`..........
	defb 00bh,008h,0ffh,000h,0ffh,000h,005h,004h,0ffh,000h,0ffh,000h,005h,004h,0ffh,000h	; 25f5  ................
	defb 0ffh,000h,002h,002h,0ffh,000h,0ffh,000h,0c2h,0c2h,0ffh,000h,0ffh,000h,025h,024h	; 2605  ..............%$
	defb 0ffh,000h,0ffh,000h,005h,004h,0ffh,000h,0ffh,000h,00bh,008h,0ffh,000h,0ffh,000h	; 2615  ................
	defb 017h,010h,0ffh,000h,0ffh,000h,06fh,060h,0ffh,000h,0ffh,000h,09fh,080h,0ffh,000h	; 2625  ......o`........
	defb 0ffh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2635  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2645  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c0h,000h,0ffh,000h,0ffh,000h,03fh,03fh	; 2655  ..............??
	defb 07fh,000h,0feh,000h,0e1h,0e1h,0bfh,080h,0fdh,001h,09ah,080h,05fh,040h,0fdh,001h	; 2665  ............_@..
	defb 023h,000h,05fh,040h,0fbh,003h,048h,008h,06fh,060h,0fah,002h,0d4h,014h,0afh,0a0h	; 2675  #._@..H.o`......
	defb 0fah,002h,052h,012h,0efh,0e0h,0fah,002h,0d6h,016h,06fh,060h,0fah,002h,04ch,00ch	; 2685  ..R.......o`..L.
	defb 0afh,020h,0fah,002h,0e1h,000h,0afh,020h,0f5h,004h,0e8h,008h,05fh,040h,0f4h,004h	; 2695  . ..... ...._@..
	defb 0e7h,007h,0dfh,0c0h,0f5h,004h,0f0h,000h,05fh,040h,0ech,00ch,0feh,000h,05fh,040h	; 26a5  ........_@...._@
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c0h,000h,0ffh,000h,0ffh,000h,03fh,03fh	; 26b5  ..............??
	defb 07fh,000h,0feh,000h,0e1h,0e1h,0bfh,080h,0fdh,001h,094h,080h,05fh,040h,0fdh,001h	; 26c5  ............_@..
	defb 03eh,000h,05fh,040h,0fbh,003h,07ch,000h,0afh,0a0h,0fah,002h,0fdh,001h,06fh,060h	; 26d5  >._@..|.......o`
	defb 0fah,002h,07dh,001h,02fh,020h,0fah,002h,0fdh,001h,06fh,060h,0fah,002h,07eh,000h	; 26e5  ..}./ ....o`..~.
	defb 0efh,0e0h,0fah,002h,0f8h,000h,02fh,020h,0f5h,004h,07ah,002h,05fh,040h,0f4h,004h	; 26f5  ....../ ..z._@..
	defb 0f9h,001h,0dfh,0c0h,0f5h,004h,0fch,000h,05fh,040h,0ech,00ch,0ffh,000h,05fh,040h	; 2705  ........_@...._@
	defb 0d9h,018h,0ffh,040h,05fh,040h,0a3h,020h,0ffh,004h,06fh,060h,055h,054h,073h,000h	; 2715  ...@_@. ..o`UTs.
	defb 0afh,020h,06ch,06ch,0a4h,084h,06fh,060h,093h,003h,08bh,08bh,0dfh,0c0h,0fch,000h	; 2725  . ll..o`........
	defb 07ch,07ch,03fh,000h,0ffh,000h,083h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2735  ||?.............
	defb 099h,018h,0fch,000h,05fh,040h,06ah,068h,0f6h,000h,0dfh,0c0h,0b0h,030h,068h,008h	; 2745  ...._@jh.....0h.
	defb 05fh,040h,0cch,00ch,0ach,08ch,0afh,0a0h,0f7h,007h,097h,097h,0efh,0e0h,0f8h,000h	; 2755  _@..............
	defb 068h,060h,01fh,000h,0ffh,000h,09fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2765  h`..............
	defb 0b9h,038h,0ffh,000h,05fh,040h,0a8h,028h,0bah,008h,05fh,040h,0d1h,011h,051h,000h	; 2775  .8.._@.(.._@..Q.
	defb 05fh,040h,0eah,00ah,004h,004h,05fh,040h,0f7h,007h,09eh,09eh,02fh,020h,0f8h,000h	; 2785  _@...._@..../ ..
	defb 0f3h,0f3h,0afh,0a0h,0ffh,000h,00ch,000h,06fh,060h,0ffh,000h,0ffh,000h,09fh,000h	; 2795  ........o`......
	defb 0ffh,000h,0e1h,000h,0ffh,000h,0ffh,000h,0deh,01eh,0ffh,000h,0ffh,000h,0a1h,021h	; 27a5  ...............!
	defb 07fh,000h,0ffh,000h,040h,040h,0bfh,080h,0ffh,000h,045h,045h,0bfh,080h,0feh,000h	; 27b5  ....@@....EE....
	defb 088h,088h,0bfh,080h,0feh,000h,085h,085h,0bfh,080h,0feh,000h,080h,080h,0bfh,080h	; 27c5  ................
	defb 0fdh,001h,009h,009h,07fh,000h,0f1h,001h,017h,017h,07fh,000h,0eeh,00eh,001h,001h	; 27d5  ................
	defb 07fh,000h,0e9h,009h,001h,001h,07fh,000h,0f6h,006h,000h,000h,0bfh,080h,0f9h,001h	; 27e5  ................
	defb 045h,045h,0bfh,080h,0feh,000h,0fah,0fah,07fh,000h,0ffh,000h,005h,000h,0ffh,000h	; 27f5  EE..............
	defb 0ffh,000h,0f8h,000h,07fh,000h,0ffh,000h,0f7h,007h,0bfh,080h,0ffh,000h,0e8h,008h	; 2805  ................
	defb 05fh,040h,0ffh,000h,0d0h,010h,02fh,020h,0ffh,000h,0d1h,011h,06fh,060h,0ffh,000h	; 2815  _@..../ ....o`..
	defb 0a2h,022h,02fh,020h,0ffh,000h,0a1h,021h,06fh,060h,0ffh,000h,0a0h,020h,02fh,020h	; 2825  ."/ ...!o`... / 
	defb 0ffh,000h,042h,042h,05fh,040h,0ffh,000h,045h,045h,0dfh,0c0h,0feh,000h,040h,040h	; 2835  ..BB_@..EE....@@
	defb 05fh,040h,0fdh,001h,080h,080h,05fh,040h,0fbh,003h,010h,010h,05fh,040h,0fdh,001h	; 2845  _@...._@...._@..
	defb 0e1h,0e1h,02fh,020h,0feh,000h,032h,032h,0efh,0e0h,0ffh,000h,0cdh,00ch,01fh,000h	; 2855  ../ ..22........
	defb 0ffh,000h,0e1h,000h,0ffh,000h,0ffh,000h,0deh,01eh,0ffh,000h,0ffh,000h,0a1h,021h	; 2865  ...............!
	defb 07fh,000h,0ffh,000h,040h,040h,0bfh,080h,0ffh,000h,045h,045h,0bfh,080h,0feh,000h	; 2875  ....@@....EE....
	defb 088h,088h,0bfh,080h,0feh,000h,085h,085h,0bfh,080h,0feh,000h,080h,080h,0bfh,080h	; 2885  ................
	defb 0feh,000h,089h,089h,07fh,000h,0fdh,001h,017h,017h,07fh,000h,0fbh,003h,001h,001h	; 2895  ................
	defb 07fh,000h,0f6h,006h,001h,001h,07fh,000h,0e9h,009h,002h,002h,0ffh,000h,0efh,00fh	; 28a5  ................
	defb 089h,089h,07fh,000h,0f0h,000h,0f7h,0f7h,07fh,000h,0ffh,000h,008h,000h,0ffh,000h	; 28b5  ................
	defb 0ffh,000h,0e1h,000h,0ffh,000h,0ffh,000h,0deh,01eh,0ffh,000h,0ffh,000h,0a1h,021h	; 28c5  ...............!
	defb 07fh,000h,0ffh,000h,040h,040h,0bfh,080h,0ffh,000h,041h,041h,0bfh,080h,0feh,000h	; 28d5  ....@@....AA....
	defb 082h,082h,0bfh,080h,0feh,000h,081h,081h,0bfh,080h,0feh,000h,080h,080h,0bfh,080h	; 28e5  ................
	defb 0fdh,001h,005h,005h,07fh,000h,0f1h,001h,00bh,00bh,07fh,000h,0eeh,00eh,001h,001h	; 28f5  ................
	defb 07fh,000h,0e9h,009h,001h,001h,07fh,000h,0f6h,006h,000h,000h,0bfh,080h,0f9h,001h	; 2905  ................
	defb 045h,045h,0bfh,080h,0feh,000h,0fah,0fah,07fh,000h,0ffh,000h,005h,000h,0ffh,000h	; 2915  EE..............
	defb 0ffh,000h,0f8h,000h,07fh,000h,0ffh,000h,0f7h,007h,0bfh,080h,0ffh,000h,0e8h,008h	; 2925  ................
	defb 05fh,040h,0ffh,000h,0d0h,010h,02fh,020h,0ffh,000h,0d0h,010h,06fh,060h,0ffh,000h	; 2935  _@..../ ....o`..
	defb 0a0h,020h,0afh,0a0h,0ffh,000h,0a0h,020h,06fh,060h,0ffh,000h,0a0h,020h,02fh,020h	; 2945  . ..... o`... / 
	defb 0ffh,000h,041h,041h,05fh,040h,0ffh,000h,042h,042h,0dfh,0c0h,0feh,000h,040h,040h	; 2955  ..AA_@..BB....@@
	defb 05fh,040h,0fdh,001h,080h,080h,05fh,040h,0fbh,003h,010h,010h,05fh,040h,0fdh,001h	; 2965  _@...._@...._@..
	defb 0e1h,0e1h,02fh,020h,0feh,000h,032h,032h,0efh,0e0h,0ffh,000h,0cdh,00ch,01fh,000h	; 2975  ../ ..22........
	defb 0ffh,000h,0e1h,000h,0ffh,000h,0ffh,000h,0deh,01eh,0ffh,000h,0ffh,000h,0a1h,021h	; 2985  ...............!
	defb 07fh,000h,0ffh,000h,040h,040h,0bfh,080h,0ffh,000h,041h,041h,0bfh,080h,0feh,000h	; 2995  ....@@....AA....
	defb 082h,082h,0bfh,080h,0feh,000h,081h,081h,0bfh,080h,0feh,000h,080h,080h,0bfh,080h	; 29a5  ................
	defb 0feh,000h,085h,085h,07fh,000h,0fdh,001h,00bh,00bh,07fh,000h,0fbh,003h,001h,001h	; 29b5  ................
	defb 07fh,000h,0f6h,006h,001h,001h,07fh,000h,0e9h,009h,002h,002h,0ffh,000h,0efh,00fh	; 29c5  ................
	defb 089h,089h,07fh,000h,0f0h,000h,0f7h,0f7h,07fh,000h,0ffh,000h,008h,000h,0ffh,000h	; 29d5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e1h,000h	; 29e5  ................
	defb 0ffh,000h,0ffh,000h,09eh,01eh,0ffh,000h,0ffh,000h,071h,071h,07fh,000h,0feh,000h	; 29f5  ..........qq....
	defb 0cah,0c0h,0bfh,080h,0feh,000h,091h,080h,05fh,040h,0fdh,001h,0a4h,084h,05fh,040h	; 2a05  ........_@...._@
	defb 0fdh,001h,04ah,00ah,0dfh,0c0h,0fdh,001h,016h,016h,0dfh,0c0h,0fdh,001h,04ch,00ch	; 2a15  ..J...........L.
	defb 05fh,040h,0fbh,003h,020h,000h,05fh,040h,0fah,002h,087h,007h,0bfh,080h,0fah,002h	; 2a25  _@.. ._@........
	defb 058h,018h,0bfh,080h,0e6h,006h,082h,000h,0bfh,080h,09ch,01ch,054h,000h,0bfh,080h	; 2a35  X...........T...
	defb 068h,068h,0a8h,020h,0bfh,080h,0b2h,032h,014h,000h,05fh,040h,0deh,01eh,041h,041h	; 2a45  hh. ...2.._@..AA
	defb 05fh,040h,0e1h,001h,0e7h,0e7h,0bfh,080h,0feh,000h,038h,038h,07fh,000h,0ffh,000h	; 2a55  _@........88....
	defb 0c7h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2a65  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e1h,000h	; 2a75  ................
	defb 0ffh,000h,0ffh,000h,09eh,01eh,0ffh,000h,0ffh,000h,071h,071h,07fh,000h,0feh,000h	; 2a85  ..........qq....
	defb 0c8h,0c0h,0bfh,080h,0feh,000h,094h,080h,05fh,040h,0fdh,001h,0a9h,081h,05fh,040h	; 2a95  ........_@...._@
	defb 0fdh,001h,052h,002h,0dfh,0c0h,0fdh,001h,025h,005h,0dfh,0c0h,0fdh,001h,053h,003h	; 2aa5  ..R.....%.....S.
	defb 05fh,040h,0fbh,003h,028h,000h,05fh,040h,0fah,002h,053h,003h,0bfh,080h,0fah,002h	; 2ab5  _@..(._@..S.....
	defb 0a4h,004h,0bfh,080h,0e6h,006h,050h,000h,0bfh,080h,09ch,01ch,08ah,000h,0bfh,080h	; 2ac5  ......P.........
	defb 068h,068h,024h,020h,0bfh,080h,0b2h,032h,008h,000h,05fh,040h,0deh,01eh,041h,041h	; 2ad5  hh$ ...2.._@..AA
	defb 05fh,040h,0e1h,001h,0e6h,0e6h,0dfh,0c0h,0feh,000h,039h,038h,03fh,000h,0ffh,000h	; 2ae5  _@........98?...
	defb 0c7h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2af5  ................
	defb 0ffh,000h,0f8h,000h,07fh,000h,0ffh,000h,0c7h,007h,0bfh,080h,0feh,000h,038h,038h	; 2b05  ..............88
	defb 05fh,040h,0f1h,001h,0d0h,0d0h,02fh,020h,0ceh,00eh,028h,028h,02fh,020h,0b0h,030h	; 2b15  _@..../ ..((/ .0
	defb 012h,012h,02fh,020h,063h,063h,005h,005h,05fh,040h,040h,040h,082h,082h,05fh,040h	; 2b25  ../ cc.._@@@.._@
	defb 040h,040h,040h,040h,0bfh,080h,064h,064h,041h,041h,07fh,000h,098h,018h,006h,006h	; 2b35  @@@@..ddAA......
	defb 0ffh,000h,0e8h,008h,009h,008h,0ffh,000h,0f6h,006h,097h,090h,0ffh,000h,0f9h,001h	; 2b45  ................
	defb 0afh,0a0h,0ffh,000h,0feh,000h,05fh,040h,0ffh,000h,0ffh,000h,0bfh,000h,0ffh,000h	; 2b55  ......_@........
	defb 0fch,000h,007h,000h,0ffh,000h,0f3h,003h,0f9h,0f8h,0ffh,000h,0ech,00ch,006h,006h	; 2b65  ................
	defb 0ffh,000h,0d0h,010h,001h,001h,07fh,000h,0a0h,020h,000h,000h,0bfh,080h,0a0h,020h	; 2b75  ......... ..... 
	defb 000h,000h,0bfh,080h,040h,040h,061h,061h,0dfh,0c0h,044h,044h,092h,092h,05fh,040h	; 2b85  ....@@aa..DD.._@
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fch,000h,00fh,000h,0ffh,000h,0f3h,003h,0f3h,0f0h	; 2b95  ................
	defb 0ffh,000h,0ech,00ch,00dh,00ch,0ffh,000h,0d0h,010h,002h,002h,0ffh,000h,0a0h,020h	; 2ba5  ............... 
	defb 001h,001h,07fh,000h,0a0h,020h,001h,001h,07fh,000h,040h,040h,001h,001h,0bfh,080h	; 2bb5  ..... ....@@....
	defb 040h,040h,0b2h,0b2h,0dfh,0c0h,044h,044h,061h,061h,0dfh,0c0h,0a4h,024h,00ah,00ah	; 2bc5  @@....DDaa...$..
	defb 05fh,040h,0dah,01ah,01bh,01bh,0bfh,080h,0e7h,007h,091h,091h,07fh,000h,0f5h,005h	; 2bd5  _@..............
	defb 001h,001h,07fh,000h,0fah,002h,0d5h,0d5h,07fh,000h,0fdh,001h,02bh,02bh,0ffh,000h	; 2be5  ............++..
	defb 0fdh,001h,082h,082h,0ffh,000h,0feh,000h,0c2h,0c2h,0ffh,000h,0ffh,000h,03dh,03ch	; 2bf5  ..............=<
	defb 0ffh,000h,0ffh,000h,0c3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2c05  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2c15  ................
	defb 040h,040h,0b2h,0b2h,0dfh,0c0h,044h,044h,061h,061h,0dfh,0c0h,0a4h,024h,00ah,00ah	; 2c25  @@....DDaa...$..
	defb 05fh,040h,0dah,01ah,01ah,01ah,0bfh,080h,0e7h,007h,091h,091h,07fh,000h,0f6h,006h	; 2c35  _@..............
	defb 001h,001h,07fh,000h,0f5h,005h,0d5h,0d5h,07fh,000h,0fbh,003h,0feh,0feh,0ffh,000h	; 2c45  ................
	defb 0fah,002h,0ffh,0ffh,07fh,000h,0fdh,001h,055h,055h,07fh,000h,0feh,000h,082h,082h	; 2c55  ........UU......
	defb 0ffh,000h,0ffh,000h,042h,042h,0ffh,000h,0ffh,000h,0bdh,03ch,0ffh,000h,0ffh,000h	; 2c65  ....BB.....<....
	defb 0c3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2c75  ................
	defb 040h,040h,0b2h,0b2h,0dfh,0c0h,044h,044h,061h,061h,0dfh,0c0h,0a4h,024h,00ah,00ah	; 2c85  @@....DDaa...$..
	defb 05fh,040h,0dah,01ah,01bh,01bh,0bfh,080h,0e7h,007h,091h,091h,07fh,000h,0f7h,007h	; 2c95  _@..............
	defb 001h,001h,07fh,000h,0f5h,005h,0d5h,0d5h,07fh,000h,0f7h,007h,0feh,0feh,0ffh,000h	; 2ca5  ................
	defb 0fah,002h,0fdh,0fch,0ffh,000h,0fah,002h,0fah,0fah,0ffh,000h,0fah,002h,07eh,07eh	; 2cb5  ..............~~
	defb 0ffh,000h,0fdh,001h,02ah,02ah,0ffh,000h,0fdh,001h,005h,004h,0ffh,000h,0fdh,001h	; 2cc5  ....**..........
	defb 08dh,08ch,0ffh,000h,0feh,000h,0fbh,0f8h,0ffh,000h,0ffh,000h,007h,000h,0ffh,000h	; 2cd5  ................
	defb 040h,040h,00ah,00ah,0dfh,0c0h,040h,040h,001h,001h,0bfh,080h,0a0h,020h,008h,008h	; 2ce5  @@....@@..... ..
	defb 05fh,040h,0a0h,020h,00ch,00ch,05fh,040h,0d0h,010h,016h,016h,0dfh,0c0h,0ech,00ch	; 2cf5  _@. .._@........
	defb 06ch,06ch,0bfh,080h,0f3h,003h,0b6h,0b6h,0dfh,0c0h,0fch,000h,051h,051h,05fh,040h	; 2d05  ll..........QQ_@
	defb 0ffh,000h,048h,048h,05fh,040h,0ffh,000h,0bch,03ch,0dfh,0c0h,0ffh,000h,0c7h,007h	; 2d15  ..HH_@...<......
	defb 03fh,000h,0ffh,000h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2d25  ?...............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2d35  ................
	defb 040h,040h,00ah,00ah,0dfh,0c0h,040h,040h,001h,001h,0bfh,080h,0a0h,020h,008h,008h	; 2d45  @@....@@..... ..
	defb 05fh,040h,0a0h,020h,00ch,00ch,05fh,040h,0d0h,010h,016h,016h,0dfh,0c0h,0ech,00ch	; 2d55  _@. .._@........
	defb 068h,068h,0bfh,080h,0f3h,003h,0aeh,0aeh,0bfh,080h,0fch,000h,065h,065h,0bfh,080h	; 2d65  hh..........ee..
	defb 0ffh,000h,076h,076h,07fh,000h,0ffh,000h,051h,051h,0bfh,080h,0ffh,000h,0b0h,030h	; 2d75  ..vv....QQ.....0
	defb 0bfh,080h,0ffh,000h,0d8h,018h,0bfh,080h,0ffh,000h,0e7h,007h,0bfh,080h,0ffh,000h	; 2d85  ................
	defb 0f8h,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2d95  ................
	defb 040h,040h,00ah,00ah,0dfh,0c0h,040h,040h,001h,001h,0bfh,080h,0a0h,020h,008h,008h	; 2da5  @@....@@..... ..
	defb 05fh,040h,0a0h,020h,00ch,00ch,05fh,040h,0d0h,010h,016h,016h,0dfh,0c0h,0ech,00ch	; 2db5  _@. .._@........
	defb 068h,068h,0bfh,080h,0f3h,003h,0aah,0aah,0bfh,080h,0fdh,001h,0ddh,0ddh,0bfh,080h	; 2dc5  hh..............
	defb 0fdh,001h,05ah,058h,07fh,000h,0fdh,001h,04ch,04ch,0ffh,000h,0feh,000h,0c3h,0c3h	; 2dd5  ..ZX....LL......
	defb 07fh,000h,0feh,000h,0a1h,0a1h,07fh,000h,0ffh,000h,071h,071h,07fh,000h,0ffh,000h	; 2de5  ..........qq....
	defb 0beh,03eh,0ffh,000h,0ffh,000h,0c1h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2df5  .>..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2e05  ................
	defb 0ffh,000h,0ffh,000h,003h,000h,0ffh,000h,0fch,001h,0fch,0f8h,0ffh,000h,0f3h,006h	; 2e15  ................
	defb 003h,006h,07fh,000h,0ech,008h,018h,031h,0bfh,000h,0d0h,010h,026h,04ch,05fh,080h	; 2e25  .......1....&L_.
	defb 0a0h,020h,02ah,055h,0efh,0c0h,043h,046h,01ch,038h,02fh,040h,042h,045h,080h,000h	; 2e35  . *U..CF.8/@BE..
	defb 02fh,040h,045h,04bh,08ch,019h,0efh,0c0h,044h,049h,0b6h,06ch,05fh,080h,0a3h,026h	; 2e45  /@EK....DI.l_..&
	defb 018h,030h,02fh,040h,0a0h,020h,001h,003h,0f7h,0e0h,0d9h,01bh,0b3h,066h,017h,020h	; 2e55  .0/@. .......f. 
	defb 0e7h,007h,0feh,0fch,02fh,040h,0f8h,000h,00ch,019h,0dfh,080h,0ffh,000h,0f3h,006h	; 2e65  ..../@..........
	defb 03fh,000h,0ffh,000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2e75  ?...............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2e85  ................
	defb 0f8h,000h,000h,000h,0ffh,000h,0e7h,007h,0ffh,0ffh,03fh,000h,0dfh,01fh,0ffh,0ffh	; 2e95  ..........?.....
	defb 0dfh,0c0h,0afh,02fh,0ffh,0ffh,0efh,0e0h,0a7h,027h,0ffh,0ffh,0afh,0a0h,0a8h,028h	; 2ea5  .../.....'.....(
	defb 0feh,0feh,06fh,060h,0b5h,035h,05bh,05bh,0efh,0e0h,0beh,03eh,0b5h,0b5h,05fh,040h	; 2eb5  ..o`.5[[...>.._@
	defb 05ch,05ch,009h,009h,0afh,0a0h,04ah,04ah,062h,062h,06fh,060h,05eh,05eh,093h,093h	; 2ec5  \\....JJbbo`^^..
	defb 0efh,0e0h,0b0h,030h,0f2h,0f2h,0efh,0e0h,0a0h,020h,0b1h,0b1h,0afh,0a0h,0b0h,030h	; 2ed5  ...0..... .....0
	defb 060h,060h,0afh,0a0h,0b2h,032h,008h,008h,05fh,040h,0d2h,012h,010h,010h,05fh,040h	; 2ee5  ``...2.._@...._@
	defb 0d1h,011h,098h,098h,0dfh,0c0h,0d0h,010h,08fh,08fh,05fh,040h,0d0h,010h,080h,080h	; 2ef5  .........._@....
	defb 05fh,040h,0e8h,008h,000h,000h,05fh,040h,0e8h,008h,011h,011h,05fh,040h,0f4h,004h	; 2f05  _@...._@...._@..
	defb 00eh,00eh,05fh,040h,0fah,002h,080h,080h,05fh,040h,0fdh,001h,080h,080h,0bfh,080h	; 2f15  .._@...._@......
	defb 0feh,000h,0c0h,0c0h,0bfh,080h,0ffh,000h,03fh,03fh,07fh,000h,0ffh,000h,0c0h,000h	; 2f25  ........??......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2f35  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2f45  ................
	defb 0f0h,000h,007h,000h,0ffh,000h,0cfh,00fh,0f9h,0f8h,0ffh,000h,0b7h,037h,0f6h,0f6h	; 2f55  .............7..
	defb 0ffh,000h,06fh,06fh,0ffh,0ffh,07fh,000h,04dh,04dh,0fdh,0fdh,07fh,000h,052h,052h	; 2f65  ..oo....MM....RR
	defb 0d3h,0d3h,07fh,000h,058h,058h,03fh,03fh,07fh,000h,07fh,07fh,07dh,07dh,07fh,000h	; 2f75  ....XX??....}}..
	defb 057h,057h,0efh,0efh,07fh,000h,05fh,05fh,0c9h,0c9h,07fh,000h,07fh,07fh,0afh,0afh	; 2f85  WW....__........
	defb 07fh,000h,07fh,07fh,01ah,01ah,0bfh,080h,07fh,07fh,04ch,04ch,05fh,040h,07fh,07fh	; 2f95  ..........LL_@..
	defb 040h,040h,02fh,020h,06fh,06fh,090h,090h,02fh,020h,07fh,07fh,0cdh,0cdh,02fh,020h	; 2fa5  @@/ oo../ ..../ 
	defb 0bfh,03fh,0c4h,0c4h,0dfh,0c0h,0b7h,037h,0c0h,0c0h,05fh,040h,0dbh,01bh,040h,040h	; 2fb5  .?.....7.._@..@@
	defb 05fh,040h,0d0h,010h,082h,082h,05fh,040h,0d0h,010h,001h,001h,0dfh,0c0h,0d0h,010h	; 2fc5  _@...._@........
	defb 008h,008h,05fh,040h,0e8h,008h,000h,000h,05fh,040h,0f6h,006h,004h,004h,0dfh,0c0h	; 2fd5  .._@...._@......
	defb 0f9h,001h,0c3h,0c3h,0bfh,080h,0feh,000h,03ch,03ch,07fh,000h,0ffh,000h,0c3h,000h	; 2fe5  ........<<......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2ff5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3005  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3015  ................
	defb 0ffh,000h,0ffh,000h,007h,000h,0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0fbh,003h	; 3025  ................
	defb 086h,086h,0ffh,000h,0f6h,006h,001h,001h,07fh,000h,0ech,00ch,000h,000h,0bfh,080h	; 3035  ................
	defb 0d8h,018h,000h,000h,05fh,040h,0d8h,018h,000h,000h,05fh,040h,0b0h,030h,000h,000h	; 3045  ...._@...._@.0..
	defb 02fh,020h,0b0h,030h,000h,000h,02fh,020h,0b0h,030h,01fh,01fh,02fh,020h,0b0h,030h	; 3055  / .0../ .0../ .0
	defb 060h,060h,0efh,0e0h,0b0h,030h,080h,080h,02fh,020h,0d8h,018h,000h,000h,05fh,040h	; 3065  ``...0../ ...._@
	defb 0d8h,018h,000h,000h,05fh,040h,0ech,00ch,000h,000h,0bfh,080h,0f6h,006h,001h,001h	; 3075  ...._@..........
	defb 07fh,000h,0fbh,003h,086h,086h,0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0ffh,000h	; 3085  ................
	defb 007h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3095  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 30a5  ................
	defb 0ffh,000h,0ffh,000h,007h,000h,0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0fbh,003h	; 30b5  ................
	defb 086h,086h,0ffh,000h,0f6h,006h,001h,001h,07fh,000h,0ech,00ch,000h,000h,0bfh,080h	; 30c5  ................
	defb 0d8h,018h,000h,000h,05fh,040h,0d8h,018h,000h,000h,05fh,040h,0b0h,030h,000h,000h	; 30d5  ...._@...._@.0..
	defb 02fh,020h,0b0h,030h,000h,000h,02fh,020h,0b0h,030h,000h,000h,0efh,0e0h,0b0h,030h	; 30e5  / .0../ .0.....0
	defb 001h,001h,02fh,020h,0b0h,030h,000h,000h,02fh,020h,0d8h,018h,000h,000h,05fh,040h	; 30f5  ../ .0../ ...._@
	defb 0d8h,018h,000h,000h,05fh,040h,0ech,00ch,000h,000h,0bfh,080h,0f6h,006h,001h,001h	; 3105  ...._@..........
	defb 07fh,000h,0fbh,003h,086h,086h,0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0ffh,000h	; 3115  ................
	defb 007h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3125  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3135  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3145  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c7h,000h,0ffh,000h	; 3155  ................
	defb 0ffh,000h,039h,038h,0ffh,000h,0feh,000h,0e6h,0e6h,0ffh,000h,0fdh,001h,081h,081h	; 3165  ..98............
	defb 07fh,000h,0fbh,003h,000h,000h,0bfh,080h,0fbh,003h,000h,000h,0bfh,080h,0f6h,006h	; 3175  ................
	defb 000h,000h,05fh,040h,0f6h,006h,00eh,00eh,05fh,040h,0f6h,006h,011h,011h,05fh,040h	; 3185  .._@...._@...._@
	defb 0fah,002h,020h,020h,0bfh,080h,0fbh,003h,000h,000h,0bfh,080h,0fdh,001h,081h,081h	; 3195  ..  ............
	defb 07fh,000h,0feh,000h,0e6h,0e6h,0ffh,000h,0ffh,000h,039h,038h,0ffh,000h,0ffh,000h	; 31a5  ..........98....
	defb 0c7h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 31b5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 31c5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 31d5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c7h,000h,0ffh,000h	; 31e5  ................
	defb 0ffh,000h,039h,038h,0ffh,000h,0feh,000h,0e6h,0e6h,0ffh,000h,0fdh,001h,081h,081h	; 31f5  ..98............
	defb 07fh,000h,0fbh,003h,000h,000h,0bfh,080h,0fbh,003h,000h,000h,0bfh,080h,0f6h,006h	; 3205  ................
	defb 000h,000h,05fh,040h,0f6h,006h,001h,001h,0dfh,0c0h,0f6h,006h,002h,002h,05fh,040h	; 3215  .._@.........._@
	defb 0fah,002h,000h,000h,0bfh,080h,0fbh,003h,000h,000h,0bfh,080h,0fdh,001h,081h,081h	; 3225  ................
	defb 07fh,000h,0feh,000h,0e6h,0e6h,0ffh,000h,0ffh,000h,039h,038h,0ffh,000h,0ffh,000h	; 3235  ..........98....
	defb 0c7h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3245  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3255  ................
	defb 0ffh,000h,0f0h,000h,087h,000h,0ffh,000h,0efh,00fh,07bh,078h,0ffh,000h,0d8h,018h	; 3265  ..........{x....
	defb 085h,084h,0ffh,000h,0d5h,015h,012h,012h,07fh,000h,0d1h,011h,023h,023h,0bfh,080h	; 3275  ............##..
	defb 0d9h,019h,004h,004h,05fh,040h,0d8h,018h,088h,088h,02fh,020h,0b4h,034h,008h,008h	; 3285  ...._@..../ .4..
	defb 02fh,020h,061h,061h,008h,008h,05fh,050h,041h,041h,044h,044h,09fh,090h,061h,061h	; 3295  / aa.._PAADD..aa
	defb 084h,084h,01fh,010h,0b6h,036h,0c8h,0c8h,01fh,010h,0d8h,018h,073h,073h,02fh,020h	; 32a5  .....6......ss/ 
	defb 0b0h,030h,001h,001h,0dfh,0c0h,0a8h,028h,008h,008h,0afh,0a0h,0b2h,032h,040h,040h	; 32b5  .0.....(.....2@@
	defb 02fh,020h,0d8h,018h,0d9h,0d9h,02fh,020h,0efh,00fh,08ch,08ch,05fh,040h,0f3h,003h	; 32c5  / ..../ ...._@..
	defb 05fh,05fh,0bfh,080h,0fdh,001h,0f0h,0f0h,07fh,000h,0feh,000h,00fh,000h,0ffh,000h	; 32d5  __..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 32e5  ................
	defb 0ffh,000h,0ffh,000h,007h,000h,0ffh,000h,0feh,000h,0f8h,0f8h,0ffh,000h,0fdh,001h	; 32f5  ................
	defb 087h,087h,07fh,000h,0f3h,003h,028h,028h,0bfh,080h,0efh,00fh,000h,000h,05fh,040h	; 3305  ......((......_@
	defb 0d8h,018h,080h,080h,05fh,040h,0d4h,014h,004h,004h,0afh,0a0h,0b1h,031h,022h,022h	; 3315  ...._@.......1""
	defb 02fh,020h,0a0h,020h,091h,091h,01fh,010h,0a8h,028h,081h,081h,01fh,010h,0a7h,027h	; 3325  / . .....(.....'
	defb 0a2h,0a2h,0dfh,0d0h,0adh,02dh,07dh,07dh,0afh,0a0h,0b7h,037h,0a9h,0a9h,0dfh,0c0h	; 3335  .....-}}...7....
	defb 0ddh,01dh,053h,053h,03fh,000h,0e1h,001h,0e2h,0e2h,0ffh,000h,0feh,000h,0ceh,0ceh	; 3345  ..SS?...........
	defb 0ffh,000h,0feh,000h,0e5h,0e4h,0ffh,000h,0ffh,000h,04dh,04ch,0ffh,000h,0ffh,000h	; 3355  ..........ML....
	defb 06bh,068h,0ffh,000h,0ffh,000h,0bbh,038h,0ffh,000h,0ffh,000h,0c7h,000h,0ffh,000h	; 3365  kh.....8........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3375  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3385  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3395  ................
	defb 0ffh,000h,0c3h,000h,0ffh,000h,0fch,000h,03dh,03ch,0ffh,000h,0fbh,003h,0e2h,0e2h	; 33a5  ........=<......
	defb 0ffh,000h,0f6h,006h,041h,041h,07fh,000h,0f4h,004h,085h,085h,07fh,000h,0f5h,005h	; 33b5  ....AA..........
	defb 011h,011h,07fh,000h,0f5h,005h,009h,009h,07fh,000h,0f6h,006h,08bh,08bh,07fh,000h	; 33c5  ................
	defb 0fbh,003h,0f6h,0f6h,0ffh,000h,0fdh,001h,0ddh,0dch,0ffh,000h,0feh,000h,06bh,068h	; 33d5  ..............kh
	defb 0ffh,000h,0ffh,000h,05bh,058h,0ffh,000h,0ffh,000h,06bh,068h,0ffh,000h,0ffh,000h	; 33e5  ....[X....kh....
	defb 0abh,028h,0ffh,000h,0ffh,000h,0b7h,030h,0ffh,000h,0ffh,000h,0cfh,000h,0ffh,000h	; 33f5  .(.....0........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3405  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3415  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3425  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3435  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,08fh,000h,0ffh,000h,0ffh,000h	; 3445  ................
	defb 073h,070h,0ffh,000h,0feh,000h,0cbh,0c8h,0ffh,000h,0feh,000h,08bh,088h,0ffh,000h	; 3455  sp..............
	defb 0feh,000h,0fbh,0f8h,0ffh,000h,0feh,000h,0abh,0a8h,0ffh,000h,0feh,000h,0d7h,0d0h	; 3465  ................
	defb 0ffh,000h,0ffh,000h,077h,070h,0ffh,000h,0ffh,000h,057h,050h,0ffh,000h,0ffh,000h	; 3475  ....wp....WP....
	defb 067h,060h,0ffh,000h,0ffh,000h,09fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3485  g`..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3495  ................
	defb 0ffh,000h,0ffh,000h,007h,000h,0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0fbh,003h	; 34a5  ................
	defb 086h,086h,0ffh,000h,0f6h,006h,001h,001h,07fh,000h,0ech,00ch,000h,000h,0bfh,080h	; 34b5  ................
	defb 0d8h,018h,000h,000h,05fh,040h,0b0h,030h,000h,000h,02fh,020h,0b0h,030h,000h,000h	; 34c5  ...._@.0../ .0..
	defb 02fh,020h,060h,060h,000h,000h,017h,010h,060h,060h,000h,000h,017h,010h,060h,060h	; 34d5  / ``....``....``
	defb 000h,000h,017h,010h,060h,060h,003h,003h,097h,090h,060h,060h,00ch,00ch,077h,070h	; 34e5  ....``....``..wp
	defb 0b0h,030h,010h,010h,02fh,020h,0b0h,030h,000h,000h,02fh,020h,0d8h,018h,000h,000h	; 34f5  .0../ .0../ ....
	defb 05fh,040h,0ech,00ch,000h,000h,0bfh,080h,0f6h,006h,001h,001h,07fh,000h,0fbh,003h	; 3505  _@..............
	defb 086h,086h,0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0ffh,000h,007h,000h,0ffh,000h	; 3515  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3525  ................
	defb 0ffh,000h,0ffh,000h,007h,000h,0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0fbh,003h	; 3535  ................
	defb 086h,086h,0ffh,000h,0f6h,006h,001h,001h,07fh,000h,0ech,00ch,000h,000h,0bfh,080h	; 3545  ................
	defb 0d8h,018h,000h,000h,05fh,040h,0b0h,030h,000h,000h,02fh,020h,0b0h,030h,000h,000h	; 3555  ...._@.0../ .0..
	defb 02fh,020h,060h,060h,000h,000h,017h,010h,060h,060h,000h,000h,017h,010h,060h,060h	; 3565  / ``....``....``
	defb 000h,000h,017h,010h,060h,060h,000h,000h,017h,010h,060h,060h,000h,000h,017h,010h	; 3575  ....``....``....
	defb 0b0h,030h,000h,000h,02fh,020h,0b0h,030h,000h,000h,02fh,020h,0d9h,019h,000h,000h	; 3585  .0../ .0../ ....
	defb 05fh,040h,0eeh,00eh,010h,010h,0bfh,080h,0f6h,006h,011h,011h,07fh,000h,0fbh,003h	; 3595  _@..............
	defb 026h,026h,0ffh,000h,0fch,001h,0f9h,0f8h,0ffh,000h,0ffh,000h,007h,000h,0ffh,000h	; 35a5  &&..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 35b5  ................
	defb 0ffh,000h,0ffh,000h,087h,000h,0ffh,000h,0fch,000h,079h,078h,0ffh,000h,0fbh,003h	; 35c5  ..........yx....
	defb 086h,086h,0ffh,000h,0f6h,006h,001h,001h,07fh,000h,0ech,00ch,000h,000h,0bfh,080h	; 35d5  ................
	defb 0d8h,018h,000h,000h,05fh,040h,0b0h,030h,000h,000h,02fh,020h,0b0h,030h,000h,000h	; 35e5  ...._@.0../ .0..
	defb 02fh,020h,060h,060h,000h,000h,017h,010h,060h,060h,000h,000h,017h,010h,060h,060h	; 35f5  / ``....``....``
	defb 000h,000h,077h,070h,060h,060h,000h,000h,097h,090h,060h,060h,000h,000h,017h,010h	; 3605  ..wp``....``....
	defb 0b0h,030h,000h,000h,02fh,020h,0b0h,030h,000h,000h,02fh,020h,0d8h,018h,000h,000h	; 3615  .0../ .0../ ....
	defb 05fh,040h,0ech,00ch,000h,000h,0bfh,080h,0f6h,006h,001h,001h,07fh,000h,0fbh,003h	; 3625  _@..............
	defb 086h,086h,0ffh,000h,0fch,000h,0f9h,0f8h,0ffh,000h,0ffh,000h,007h,000h,0ffh,000h	; 3635  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3645  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,007h,000h,0ffh,000h,0f9h,001h	; 3655  ................
	defb 0f9h,0f8h,0ffh,000h,0f7h,007h,08eh,08eh,0ffh,000h,0eeh,00eh,0f1h,0f1h,07fh,000h	; 3665  ................
	defb 0d8h,018h,002h,002h,0bfh,080h,0bfh,03fh,0c7h,0c7h,0dfh,0c0h,0b1h,031h,031h,031h	; 3675  .......?.....111
	defb 05fh,040h,072h,072h,020h,020h,0efh,0e0h,06fh,06fh,0e0h,0e0h,0afh,0a0h,062h,062h	; 3685  _@rr  ..oo....bb
	defb 060h,060h,0afh,0a0h,061h,061h,0c9h,0c9h,0efh,0e0h,07ch,07ch,007h,007h,02fh,020h	; 3695  ``..aa....||../ 
	defb 063h,063h,0f0h,0f0h,02fh,020h,0b0h,030h,001h,001h,0dfh,0c0h,0bch,03ch,007h,007h	; 36a5  cc../ .0.....<..
	defb 05fh,040h,0dbh,01bh,0e8h,0e8h,0bfh,080h,0eeh,00eh,001h,001h,07fh,000h,0f7h,007h	; 36b5  _@..............
	defb 086h,086h,0ffh,000h,0f9h,001h,0f9h,0f8h,0ffh,000h,0feh,000h,007h,000h,0ffh,000h	; 36c5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 36d5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,007h,000h,0ffh,000h,0f9h,001h	; 36e5  ................
	defb 0f9h,0f8h,0ffh,000h,0f7h,007h,08eh,08eh,0ffh,000h,0eeh,00eh,0f1h,0f1h,07fh,000h	; 36f5  ................
	defb 0d8h,018h,000h,000h,09fh,080h,0b7h,037h,007h,007h,06fh,060h,0b0h,030h,0fch,0fch	; 3705  .......7..o`.0..
	defb 0bfh,0b0h,070h,070h,008h,008h,09fh,090h,06eh,06eh,00fh,00fh,09fh,090h,061h,061h	; 3715  ..pp....nn....aa
	defb 0f9h,0f9h,09fh,090h,060h,060h,007h,007h,07fh,070h,07ch,07ch,003h,003h,0afh,0a0h	; 3725  ....``...p||....
	defb 063h,063h,0f8h,0f8h,02fh,020h,0b0h,030h,000h,000h,05fh,040h,0bch,03ch,001h,001h	; 3735  cc../ .0.._@.<..
	defb 0dfh,0c0h,0dbh,01bh,0fah,0fah,0bfh,080h,0ech,00ch,001h,001h,07fh,000h,0f7h,007h	; 3745  ................
	defb 086h,086h,0ffh,000h,0f9h,001h,0f9h,0f8h,0ffh,000h,0feh,000h,007h,000h,0ffh,000h	; 3755  ................

; ----------------------------------------------------------------------
; DATOS cara_de_las_vidas: Tres por tres casillas
;   0x3765..0x37ad  (72 bytes)
DATA_cara_de_las_vidas:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,082h,0dfh,0feh,07dh,02fh,0fdh	; 3765  ........?....}/.
	defb 0c3h,06fh,0fbh,060h,0efh,0f6h,090h,05fh,0ech,0b0h,02fh,0d8h,0b0h,017h,0d8h,060h	; 3775  .o.`..._../....`
	defb 017h,0b0h,000h,00bh,0b0h,000h,00bh,0b0h,000h,01bh,0b0h,000h,02bh,0b0h,0c0h,0cbh	; 3785  ............+...
	defb 0d8h,03fh,017h,0d8h,000h,017h,0ech,000h,02fh,0f6h,000h,05fh,0fbh,000h,0bfh,0fdh	; 3795  .?....../.._....
	defb 0c3h,07fh,0feh,07ch,0ffh,0ffh,083h,0ffh	; 37a5  ...|....

; ----------------------------------------------------------------------
; DATOS colores_de_las_vidas: Del Spectrum
;   0x37ad..0x37b6  (9 bytes)
DATA_colores_de_las_vidas:
	defb 030h,070h,070h,030h,070h,070h,030h,030h,030h	; 37ad  0pp0pp000

; ----------------------------------------------------------------------
; DATOS colores_del_logotipo: Quince por tres casillas, encima del marco
;   0x37b6..0x37e3  (45 bytes)
DATA_colores_del_logotipo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37b6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37c6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37d6  .............

; ======================================================================
; CODIGO 0x37e3..0x3aec  (777 bytes)
; ======================================================================


empieza_el_programa:		; Musica, pantalla y marco
	ld sp,00fffh		;37e3   ; la pila, justo debajo de lo que dejo el menu
	call pon_la_interrupcion		;37e6   ; un jp a la nuestra en 0x0038
	call prepara_la_pantalla		;37e9   ; SCREEN 2, con la VRAM limpia
	call pinta_el_marco		;37ec   ; las torres, columna a columna
partida_nueva:		; Cuenta las partidas: el poder dura mas cuantas mas se juegan
	ld hl,067cah		;37ef   ; las partidas jugadas
	ld a,(hl)			;37f2   ; lee las partidas jugadas
	cp 014h		;37f3   ; hasta 20 partidas, de una en una
	jr c,suma_una_partida		;37f5   ; si: Y de ahi, lo que se alarga el poder
	ld a,03ch		;37f7   ; de la 21 en adelante, como si fueran 60
suma_una_partida:		; Y de ahi, lo que se alarga el poder
	inc (hl)			;37f9   ; las partidas jugadas + 1
	ld l,a			;37fa   ; las partidas jugadas, a L
	res 0,a		;37fb   ; quita el bit 0 de las partidas jugadas
	ld h,000h		;37fd   ; H a cero, para multiplicar solo L
	add hl,hl			;37ff   ; HL x 2, y quedan 2
	add hl,hl			;3800   ; HL x 2, y quedan 1
	add hl,hl			;3801   ; HL x 2, y ya esta
	ld (067c8h),hl		;3802   ; ocho vueltas mas de poder por partida
	call borra_la_pantalla		;3805   ; los colores, en negro
	ld ix,06750h		;3808   ; columna, linea, color y letras
	call escribe_los_textos		;380c   ; columna, linea y texto, hasta un 0xFF
espera_el_fuego:		; Con PRESS FIRE TO START
	call espera_que_pulse		;380f   ; que suelte y que apriete algo
	call lee_el_mando		;3812   ; E
	bit 4,e		;3815   ; fuego
	jr z,espera_el_fuego		;3817   ; si: con PRESS FIRE TO START
	ld a,(03e89h)		;3819   ; el nivel por el que se empieza: el 1, si no se ha tocado 0x1001
	ld (03e8ah),a		;381c   ; guarda el nivel
	xor a			;381f   ; A a cero, para la cuenta de la maceta
	ld (052ach),a		;3820   ; guarda la cuenta de la maceta
	ld hl,00000h		;3823
	ld (03e87h),hl		;3826   ; guarda los puntos
	ld a,003h		;3829   ; tres vidas de repuesto
	ld (03e78h),a		;382b   ; guarda las vidas
empieza_un_nivel:		; Su ficha, su laberinto y sus bolas
	ld sp,00fffh		;382e
	call corre_las_losetas		;3831   ; copia de las 56 corrida cuatro puntos, para ir de medio byte en medio byte
	ld a,(0a790h)		;3834   ; si la musica esta quitada
	and a			;3837   ; es cero? (si la musica esta quitada)
	call z,empieza_la_musica		;3838   ; sus tres voces
	ld hl,00000h		;383b
	ld (03e8bh),hl		;383e   ; guarda las bolas comidas
	and a			;3841   ; es cero? (si la musica esta quitada)
	call pon_la_ficha_del_nivel		;3842   ; sin acarreo: la ficha entera
	call letrero_del_nivel		;3845   ; STAGE y su numero
	call monta_el_laberinto		;3848   ; cada bloque son cuatro casillas
empieza_una_vida:		; Todos a su sitio, y READY
	call cuenta_las_bolas		;384b   ; las sueltas y las enterradas
	ld hl,(03e8bh)		;384e   ; las bolas comidas
	add hl,de			;3851   ; las bolas comidas + DE
	ld (03e8dh),hl		;3852   ; guarda las bolas que hay que comer
	call tabla_de_bytes_girados		;3855   ; 256, en 0xCA00
	scf			;3858   ; con acarreo: vuelve a poner los bichos, pero no los pozos, los rodillos ni las macetas
	call pon_la_ficha_del_nivel		;3859   ; con acarreo deja como estan los rodillos, las bolas de piedra y las macetas
	call losetas_en_orden		;385c   ; cada una, ella misma
	call mueve_y_pinta		;385f   ; los bichos, el laberinto, y de atras adelante
	call colorea_el_marco		;3862   ; cuantas casillas y que color
	ld a,001h		;3865   ; 1, para si hay que volver a dar los colores
	ld (05c7bh),a		;3867   ; guarda si hay que volver a dar los colores
	call ensenia_la_ventana		;386a   ; en la interrupcion no
	call pinta_las_vidas		;386d   ; hasta cuatro caras, abajo
	xor a			;3870   ; A a cero, para A decenas
	call suma_puntos		;3871   ; A decenas
	ld ix,06769h		;3874   ; tres lineas
	call escribe_los_textos		;3878   ; columna, linea y texto, hasta un 0xFF
	call espera_que_pulse		;387b   ; que suelte y que apriete algo
	call espera_que_suelte		;387e   ; todo
	ld a,001h		;3881   ; 1, para si hay que volver a dar los colores
	ld (05c7bh),a		;3883   ; guarda si hay que volver a dar los colores
una_vuelta_de_la_partida:		; Mover y pintar
	call mueve_a_mad_mix		;3886   ; el mando, el salto, los empujones y lo que pisa
	call mueve_y_pinta		;3889   ; los bichos, el laberinto, y de atras adelante
	jp una_vuelta_de_la_partida		;388c   ; mover y pintar
mueve_y_pinta:		; Los bichos, el laberinto, y de atras adelante
	call mueve_las_rayas		;388f   ; las de dos clases, al reves una de otra
	call pinta_el_laberinto		;3892   ; en el bufer, y corrido cuatro puntos si hace falta
	call pinta_las_estrellas		;3895   ; sesenta, donde solo hay negro
	call mueve_los_fantasmas		;3898   ; dos pasos por vuelta
	call mueve_los_vampiros		;389b   ; los que plantan bolas malas
	call mueve_las_calaveras		;389e   ; las que empujan
	call mueve_las_momias		;38a1   ; las bolas vendadas
	call mueve_los_monstruos		;38a4   ; los que entierran bolas a pisotones
	call mueve_al_de_la_prisa		;38a7   ; el que sale cada tantas bolas
	call mueve_los_rodillos		;38aa   ; los que tapan un paso
	call mueve_las_bolas_de_piedra		;38ad   ; las que se empujan
	call mueve_las_macetas		;38b0   ; con una encima del pozo no sale nadie
	call mueve_la_vida_extra		;38b3   ; la pompa con patas
	call pinta_el_guante		;38b6   ; Y el muelle
	call pinta_los_que_revientan		;38b9   ; seis a la vez, cada uno con su lista
	call mira_la_v		;38bc   ; quita y pone la musica
	ld a,(03f93h)		;38bf   ; lo que pisa Mad Mix, segun su altura
	neg		;38c2   ; la altura de Mad Mix, con el signo cambiado
	add a,052h		;38c4   ; la altura de Mad Mix + 0x52
	ld c,a			;38c6   ; la altura de Mad Mix, a C
	call anima_la_muerte		;38c7   ; lo que esta por detras de esa linea se pinta antes que el
	call pinta_las_apuntadas		;38ca   ; solo las que estan por encima de la linea C
	call pinta_a_mad_mix		;38cd   ; y ahora lo de delante
	ld c,0c8h		;38d0
	call pinta_las_apuntadas		;38d2   ; 200: todo lo que quede
	call pinta_el_pozo		;38d5   ; el que este mas cerca de la vista
	call ensenia_la_ventana		;38d8   ; en la interrupcion no
	call mira_si_ha_acabado		;38db   ; todas las bolas
	ei			;38de   ; vuelven las interrupciones, y con ellas la musica
	xor a			;38df   ; A a cero, para cuantas figuras hay apuntadas
	ld (03fb8h),a		;38e0   ; guarda cuantas figuras hay apuntadas
	ret			;38e3   ; fin de mueve_y_pinta
mueve_a_mad_mix:		; El mando, el salto, los empujones y lo que pisa
	ld a,(03fafh)		;38e4   ; si muere al llegar al suelo
	and a			;38e7   ; es cero? (si muere al llegar al suelo)
	jr nz,mueve_a_mad_mix_1		;38e8   ; no: adelante, a 0x38EF: altura
	ld a,(03faeh)		;38ea   ; de que muere
	and a			;38ed   ; es cero? (de que muere)
	ret nz			;38ee   ; sale de mueve_a_mad_mix si no es cero: de que muere
mueve_a_mad_mix_1:
	ld hl,03d65h		;38ef   ; altura, sombra, bolas enterradas y sonido, linea a linea
	ld (0416bh),hl		;38f2   ; guarda el salto que toca
	ld hl,03fa4h		;38f5   ; si el cepo esta cerrado
	ld a,(hl)			;38f8   ; lee si el cepo esta cerrado
	and a			;38f9   ; mira si A es cero
	ld a,02ah		;38fa   ; 0x2A, para el cepo
	jr z,mira_la_pausa		;38fc   ; si: Y si le estan empujando no manda el jugador
	dec (hl)			;38fe   ; si el cepo esta cerrado - 1
	ld a,037h		;38ff   ; 0x37, para el cepo
mira_la_pausa:		; Y si le estan empujando no manda el jugador
	ld (0cb2ah),a		;3901   ; guarda el cepo
	call gasta_el_poder		;3904   ; con el poder descuenta
	ld hl,03f9ah		;3907   ; cuantas vueltas lo empujan
	ld a,(hl)			;390a   ; lee cuantas vueltas lo empujan
	and a			;390b   ; mira si A es cero
	jr z,mira_la_pausa_1		;390c   ; si: adelante, a 0x3915: E
	dec (hl)			;390e   ; cuantas vueltas lo empujan - 1
	ld a,(03f99h)		;390f   ; hacia donde lo empujan
	ld e,a			;3912   ; hacia donde lo empujan, a E
	jr mira_el_fuego		;3913   ; si le empujan, manda la direccion del empujon
mira_la_pausa_1:
	call lee_el_mando		;3915   ; E
	bit 5,e		;3918   ; la H: hasta que se pulse otra cosa
	call nz,espera_que_pulse		;391a   ; que suelte y que apriete algo
mira_el_fuego:		; Solo cuenta el momento de apretarlo
	ld a,e			;391d   ; hacia donde lo empujan, a A
	push af			;391e   ; guarda A y banderas mientras llama a filtra_la_direccion
	ld hl,03f9fh		;391f   ; si el fuego ya estaba apretado
	ld (03fa0h),a		;3922   ; guarda el mando de esta vuelta
	and 010h		;3925   ; el fuego
	jr nz,mira_el_fuego_1		;3927   ; no: adelante, a 0x392C
	ld (hl),a			;3929   ; lo guarda en si el fuego ya estaba apretado
	jr elige_el_rumbo_de_mad_mix		;392a   ; la direccion pedida, si por ahi hay paso
mira_el_fuego_1:
	ld a,(hl)			;392c   ; lee si el fuego ya estaba apretado
	and a			;392d   ; mira si A es cero
	ld a,000h		;392e   ; 0, para guardarlo en si el fuego ya estaba apretado
	jr nz,elige_el_rumbo_de_mad_mix		;3930   ; no: la direccion pedida, si por ahi hay paso
	ld a,001h		;3932   ; 1, para guardarlo en si el fuego ya estaba apretado
	ld (hl),a			;3934   ; lo guarda en si el fuego ya estaba apretado
elige_el_rumbo_de_mad_mix:		; La direccion pedida, si por ahi hay paso; si no, la que llevaba
	ld (03f9eh),a		;3935   ; guarda si acaba de apretar el fuego
	call filtra_la_direccion		;3938   ; quita las que dan a una pared
	ld a,d			;393b
	pop af			;393c   ; A y banderas otra vez: hacia donde va Mad Mix
	ld hl,03f92h		;393d   ; hacia donde va Mad Mix
	and d			;3940
	jr nz,elige_el_rumbo_de_mad_mix_1		;3941   ; no: adelante, a 0x3944: lo que queda de lo pedido
	ld a,(hl)			;3943   ; lee hacia donde va Mad Mix
elige_el_rumbo_de_mad_mix_1:
	ld b,a			;3944   ; hacia donde va Mad Mix, a B
	push hl			;3945   ; guarda HL: hace falta para otra cosa (lo que queda de lo pedido)
	ld hl,03d55h		;3946   ; lo que queda de lo pedido
	add a,l			;3949   ; HL + A, sin tocar otros registros: lo que queda de lo pedido
	ld l,a			;394a   ; L, ya sumado
	adc a,h			;394b   ; el acarreo pasa a H
	sub l			;394c   ; sin contar L dos veces
	ld h,a			;394d   ; H, ya sumado: HL listo
	ld a,(hl)			;394e   ; lee el byte que toca
	pop hl			;394f   ; HL otra vez, como en 0x3945
	and a			;3950   ; mira si A es cero
	ld a,b			;3951   ; hacia donde va Mad Mix, a A
	jr nz,se_queda_con_el_rumbo		;3952   ; no: Y si estaba parado tambien vale
	ld a,(hl)			;3954   ; lee el byte que toca
se_queda_con_el_rumbo:		; Y si estaba parado tambien vale
	ld (hl),a			;3955   ; lo guarda donde apunta HL
	ld a,(03f8ch)		;3956   ; por donde hay paso
	and a			;3959   ; es cero? (por donde hay paso)
	jr nz,anda_mad_mix		;395a   ; no: dos pasos por vuelta
	ld a,(hl)			;395c   ; lee el byte que toca
	push hl			;395d   ; guarda HL: hace falta para otra cosa (lo que queda de lo pedido)
	ld hl,03d55h		;395e   ; lo que queda de lo pedido
	add a,l			;3961   ; HL + A, sin tocar otros registros: lo que queda de lo pedido
	ld l,a			;3962   ; L, ya sumado
	adc a,h			;3963   ; el acarreo pasa a H
	sub l			;3964   ; sin contar L dos veces
	ld h,a			;3965   ; H, ya sumado: HL listo
	ld a,(hl)			;3966   ; lee el byte que toca: por donde hay paso
	ld (03f8ch),a		;3967   ; guarda por donde hay paso
	pop hl			;396a   ; HL otra vez: la ultima direccion
anda_mad_mix:		; Dos pasos por vuelta; con prisa, ocho
	ld a,(hl)			;396b   ; lee el byte que toca: la ultima direccion
	ld hl,03f98h		;396c   ; la ultima direccion
	and a			;396f   ; mira si A es cero
	jr z,anda_mad_mix_1		;3970   ; si: adelante, a 0x3973: la X de Mad Mix
	ld (hl),a			;3972   ; lo guarda en la ultima direccion
anda_mad_mix_1:
	ld de,(03e93h)		;3973   ; la X de Mad Mix
	ld hl,(03e95h)		;3977   ; la Y de Mad Mix
	ld bc,(03f8eh)		;397a   ; los pasos de esta vuelta
	push af			;397e   ; guarda A y banderas: hace falta para otra cosa (lo que queda de prisa)
	ld a,(03fa7h)		;397f   ; lo que queda de prisa
	and a			;3982   ; es cero? (lo que queda de prisa)
	jr z,anda_mad_mix_2		;3983   ; si: adelante, a 0x398C: B pasos hacia las direcciones de A
	dec a			;3985
	ld (03fa7h),a		;3986   ; guarda lo que queda de prisa
	ld bc,00008h		;3989   ; con prisa, ocho pasos en vez de dos
anda_mad_mix_2:
	pop af			;398c   ; A y banderas otra vez: B pasos hacia las direcciones de A
	call anda		;398d   ; B pasos hacia las direcciones de A
	ld hl,00002h		;3990
	ld (03f8eh),hl		;3993   ; guarda los pasos de esta vuelta
	exx			;3996   ; cambia al otro juego de registros: solo en el centro, y segun su clase
	call pisa_la_casilla		;3997   ; solo en el centro, y segun su clase
	exx			;399a   ; vuelve a los de antes: la X de Mad Mix
	ld (03e93h),de		;399b   ; guarda la X de Mad Mix
	ld (03e95h),bc		;399f   ; guarda la Y de Mad Mix
	ld hl,(03fa1h)		;39a3   ; por donde va el salto
	ld a,h			;39a6   ; por donde va el salto, byte alto, a A
	and a			;39a7   ; mira si A es cero
	jp nz,sigue_el_salto		;39a8   ; no: una linea de la lista
	ld a,(03fb4h)		;39ab   ; lo que queda de veneno
	and a			;39ae   ; es cero? (lo que queda de veneno)
	ld hl,(0416bh)		;39af   ; el salto que toca
	jr z,anda_mad_mix_3		;39b2   ; envenenado no puede dar el salto bueno
	ld hl,03ddah		;39b4   ; Y el del empujon de la calavera
anda_mad_mix_3:
	ld a,(03f9eh)		;39b7   ; si acaba de apretar el fuego
	and a			;39ba   ; es cero? (si acaba de apretar el fuego)
	jp nz,sigue_el_salto		;39bb   ; no: una linea de la lista
	ret			;39be   ; fin de anda_mad_mix
sigue_el_salto:		; Una linea de la lista: altura, sombra, bolas enterradas y sonido
	ld a,(hl)			;39bf   ; lee el byte que toca: el final de la lista
	cp 080h		;39c0   ; el final de la lista
	jr nz,paso_del_salto		;39c2   ; no: suma a la altura y al dibujo
	ld a,(03fafh)		;39c4   ; si muere al llegar al suelo
	and a			;39c7   ; es cero? (si muere al llegar al suelo)
	call nz,empieza_a_morir		;39c8   ; estaba muerto y ha caido
	xor a			;39cb   ; A a cero, para si muere al llegar al suelo
	ld (03fafh),a		;39cc   ; guarda si muere al llegar al suelo
	ld h,a			;39cf
	jr guarda_por_donde_va_el_salto		;39d0   ; en cero, no esta saltando
paso_del_salto:		; Suma a la altura y al dibujo
	ld a,(03f93h)		;39d2   ; la altura de Mad Mix
	add a,(hl)			;39d5   ; la altura de Mad Mix + por donde va el salto
	ld (03f93h),a		;39d6   ; guarda la altura de Mad Mix
	inc hl			;39d9   ; HL al byte siguiente, que es el que toca
	ld a,(03f8dh)		;39da   ; la linea en que se pinta el cuerpo
	add a,(hl)			;39dd   ; la linea en que se pinta el cuerpo + por donde va el salto
	ld (03f8dh),a		;39de   ; guarda la linea en que se pinta el cuerpo
	inc hl			;39e1   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;39e2   ; lee el byte que toca: la sombra
	ld (03fa3h),a		;39e3   ; guarda la sombra
	inc hl			;39e6   ; que dibujo de bola enterrada se ve: al caer, asoman
	ld a,(hl)			;39e7   ; lee el byte que toca: la bola enterrada
	ld (0cb22h),a		;39e8   ; guarda la bola enterrada
	ld (0cb23h),a		;39eb   ; guarda la que asoma
	ld (0cb24h),a		;39ee   ; guarda la que asoma mas
	inc hl			;39f1   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;39f2   ; lee el byte que toca
	and a			;39f3   ; mira si A es cero
	jr z,paso_del_salto_1		;39f4   ; si: adelante, a 0x39F9: por donde va el salto
	ld (0a7ddh),a		;39f6   ; guarda el sonido pedido
paso_del_salto_1:
	inc hl			;39f9   ; HL al byte siguiente, para la proxima
guarda_por_donde_va_el_salto:		; En cero, no esta saltando
	ld (03fa1h),hl		;39fa   ; guarda por donde va el salto
	ret			;39fd   ; fin de guarda_por_donde_va_el_salto
gasta_el_poder:		; Con el poder descuenta; al final parpadea el color
	xor a			;39fe   ; A a cero, para la sombra
	ld (03fa3h),a		;39ff   ; guarda la sombra
	ld hl,03fb4h		;3a02   ; lo que queda de veneno
	ld a,(hl)			;3a05   ; lee lo que queda de veneno
	and a			;3a06   ; mira si A es cero
	jr z,gasta_uno		;3a07   ; si: uno por vuelta
	dec (hl)			;3a09   ; lo que queda de veneno - 1
	ld a,004h		;3a0a   ; cara de asco
gasta_uno:		; Uno por vuelta
	ld (03faah),a		;3a0c   ; guarda la cara que pone
	ld hl,(03fa5h)		;3a0f   ; lo que queda de poder
	ld a,l			;3a12   ; lo que queda de poder, byte bajo, a A
	or h			;3a13   ; lo que queda de poder, byte bajo, junto con lo que queda de poder, byte alto
	ret z			;3a14   ; sale de gasta_uno si es cero
	ld bc,00001h		;3a15   ; 1: para restarlo
gasta_uno_1:
	and a			;3a18   ; quita el acarreo antes de restar
	sbc hl,bc		;3a19   ; lo que queda de poder - 1: para restarlo
	jr z,parpadea_el_color		;3a1b   ; si: en las ultimas treinta vueltas
	ld a,l			;3a1d   ; lo que queda de poder, byte bajo, a A
	and a			;3a1e   ; mira si A es cero
	jr z,gasta_uno_1		;3a1f   ; si: atras, a 0x3A18
parpadea_el_color:		; En las ultimas treinta vueltas
	ld (03fa5h),hl		;3a21   ; guarda lo que queda de poder
	ld a,001h		;3a24   ; 1, para la cara que pone
	ld (03faah),a		;3a26   ; guarda la cara que pone
	ld hl,03fa6h		;3a29   ; el poder, byte alto
	ld a,(hl)			;3a2c   ; lee el poder, byte alto
	and a			;3a2d   ; mira si A es cero
	jr nz,parpadea_el_color_2		;3a2e   ; no: adelante, a 0x3A4A
	dec hl			;3a30   ; HL, al byte de antes del poder, byte alto
	and a			;3a31   ; mira si A es cero
	ld a,(hl)			;3a32   ; lee el poder, byte alto
	and a			;3a33   ; mira si A es cero
	ld a,(03e8fh)		;3a34   ; el color del laberinto
	jr z,parpadea_el_color_1		;3a37   ; si: adelante, a 0x3A47: el color del laberinto
	ld a,(hl)			;3a39   ; lee el poder, byte alto
	cp 01eh		;3a3a   ; quedan menos de treinta
	ld a,(03e8fh)		;3a3c   ; el color del laberinto
	jr nc,parpadea_el_color_1		;3a3f   ; no: adelante, a 0x3A47: el color del laberinto
	bit 0,(hl)		;3a41   ; bit 0 del poder, byte alto?
	jr nz,parpadea_el_color_1		;3a43   ; si: adelante, a 0x3A47: el color del laberinto
	xor 040h		;3a45   ; parpadea el brillo: el papel, claro y oscuro
parpadea_el_color_1:
	ld (03e8fh),a		;3a47   ; guarda el color del laberinto
parpadea_el_color_2:
	ret			;3a4a   ; fin de parpadea_el_color
anda:		; B pasos hacia las direcciones de A: 1 arriba a la derecha, 2 abajo a la izquierda, 4 abajo a la derecha, 8 arriba a la izquierda
	ld b,c			;3a4b
un_paso:		; Y mira por donde hay paso
	push bc			;3a4c   ; guarda BC mientras llama a salidas_del_cruce
	ld bc,00001h		;3a4d
	bit 0,a		;3a50   ; bit 0 de A?
	jr z,un_paso_1		;3a52   ; no: adelante, a 0x3A56
	inc de			;3a54   ; DE al byte siguiente, para la proxima
	dec hl			;3a55   ; HL, al byte de antes
un_paso_1:
	bit 1,a		;3a56   ; bit 1 de A?
	jr z,un_paso_2		;3a58   ; no: adelante, a 0x3A5C
	dec de			;3a5a   ; DE, al byte de antes
	inc hl			;3a5b   ; HL al byte siguiente, para la proxima
un_paso_2:
	bit 2,a		;3a5c   ; bit 2 de A?
	jr z,un_paso_3		;3a5e   ; no: adelante, a 0x3A62
	inc de			;3a60   ; DE al byte siguiente, para la proxima
	inc hl			;3a61   ; HL al byte siguiente, para la proxima
un_paso_3:
	bit 3,a		;3a62   ; bit 3 de A?
	jr z,un_paso_4		;3a64   ; no: adelante, a 0x3A68: las cuatro casillas que se juntan ahi
	dec hl			;3a66   ; HL, al byte de antes
	dec de			;3a67   ; DE, al byte de antes
un_paso_4:
	ld c,l			;3a68
	ld b,h			;3a69
	push hl			;3a6a   ; guarda HL mientras llama a salidas_del_cruce
	push af			;3a6b   ; guarda A y banderas mientras llama a salidas_del_cruce
	call salidas_del_cruce		;3a6c   ; las cuatro casillas que se juntan ahi, un bit cada una
	pop af			;3a6f   ; A y banderas otra vez, como en 0x3A6B
	and h			;3a70
	pop hl			;3a71   ; HL otra vez, como en 0x3A6A
	pop bc			;3a72   ; BC otra vez, como en 0x3A4C
	djnz un_paso		;3a73   ; repite desde 0x3A4C, B vueltas
	ld c,l			;3a75
	ld b,h			;3a76
	ret			;3a77   ; fin de un_paso
filtra_la_direccion:		; Quita las que dan a una pared
	ld bc,(03e95h)		;3a78   ; la Y de Mad Mix
	ld de,(03e93h)		;3a7c   ; la X de Mad Mix
	call salidas_del_cruce		;3a80   ; las cuatro casillas que se juntan ahi, un bit cada una
	jr nc,con_las_de_antes		;3a83   ; no: entre casilla y casilla valen las del ultimo cruce
	ld d,h			;3a85
	xor a			;3a86   ; A a cero, para por donde hay paso
	ld (03f8ch),a		;3a87   ; guarda por donde hay paso
	ld a,(03f92h)		;3a8a   ; hacia donde va Mad Mix
	and d			;3a8d   ; hacia donde va Mad Mix, solo lo comun con D
	ld (03f92h),a		;3a8e   ; guarda hacia donde va Mad Mix
	ret			;3a91   ; fin de filtra_la_direccion
con_las_de_antes:		; Entre casilla y casilla valen las del ultimo cruce
	ld a,(03f8ch)		;3a92   ; por donde hay paso
	ld d,a			;3a95   ; por donde hay paso, a D
	ret			;3a96   ; fin de con_las_de_antes
salidas_del_cruce:		; Las cuatro casillas que se juntan ahi, un bit cada una
	ld h,00fh		;3a97
	ld a,c			;3a99
	or e			;3a9a
	and 00fh		;3a9b   ; A: solo los bits de 0x0F
	ret nz			;3a9d   ; sale de salidas_del_cruce si no es cero
	ld h,000h		;3a9e
	call se_puede_pisar		;3aa0   ; A, su clase
	and a			;3aa3   ; es cero? (A, su clase)
	jr z,salidas_del_cruce_1		;3aa4   ; si: adelante, a 0x3AA8: A, su clase
	set 2,h		;3aa6   ; pone el bit 2 de H
salidas_del_cruce_1:
	dec bc			;3aa8   ; BC, al byte de antes
	call se_puede_pisar		;3aa9   ; A, su clase
	and a			;3aac   ; es cero? (A, su clase)
	jr z,salidas_del_cruce_2		;3aad   ; si: adelante, a 0x3AB1: A, su clase
	set 0,h		;3aaf   ; pone el bit 0 de H
salidas_del_cruce_2:
	dec de			;3ab1   ; DE, al byte de antes
	call se_puede_pisar		;3ab2   ; A, su clase
	and a			;3ab5   ; es cero? (A, su clase)
	jr z,salidas_del_cruce_3		;3ab6   ; si: adelante, a 0x3ABA: A, su clase
	set 3,h		;3ab8   ; pone el bit 3 de H
salidas_del_cruce_3:
	inc bc			;3aba   ; BC, uno mas
	call se_puede_pisar		;3abb   ; A, su clase
	inc de			;3abe   ; DE al byte siguiente, para la proxima
	and a			;3abf   ; es cero? (A, su clase)
	jr z,salidas_del_cruce_4		;3ac0   ; si: adelante, a 0x3AC4
	set 1,h		;3ac2   ; pone el bit 1 de H
salidas_del_cruce_4:
	scf			;3ac4   ; acarreo: salidas_del_cruce dice que no
	ret			;3ac5   ; sale con acarreo de salidas_del_cruce
se_puede_pisar:		; A, su clase; por el rodillo, solo si lo esta empujando
	call clase_de_la_casilla		;3ac6   ; de 0, pared, a 10
	cp 008h		;3ac9   ; 8?
	jr z,se_puede_pisar_1		;3acb   ; si: adelante, a 0x3ACF: si el rodillo abre el paso
	and a			;3acd   ; sale sin acarreo, y con Z si A es cero
	ret			;3ace   ; solo el rodillo tiene dos respuestas
se_puede_pisar_1:
	ld a,(03fa8h)		;3acf   ; si el rodillo abre el paso
	and a			;3ad2   ; es cero? (si el rodillo abre el paso)
	ld a,008h		;3ad3
	ret z			;3ad5   ; sale de se_puede_pisar si es cero
	xor a			;3ad6   ; A a cero y Z
	ret			;3ad7   ; sale con A a cero y Z de se_puede_pisar
clase_de_la_casilla:		; De 0, pared, a 10
	push hl			;3ad8   ; guarda HL mientras llama a casilla_del_sitio
	push de			;3ad9   ; guarda DE mientras llama a casilla_del_sitio
	push bc			;3ada   ; guarda BC mientras llama a casilla_del_sitio
	call casilla_del_sitio		;3adb   ; HL, la de DE, BC
	ld a,(hl)			;3ade   ; lee el byte que toca: 0 pared
	ld hl,03aech		;3adf   ; 0 pared, 1 suelo, 2 bola, 3 bola gorda, 4 bola mala, 5 enterrada, 6 y 7 rayas, 8 rodillo, 9 cepo, 10 guante
	add a,l			;3ae2   ; HL + A, sin tocar otros registros: 0 pared
	ld l,a			;3ae3   ; L, ya sumado
	adc a,h			;3ae4   ; el acarreo pasa a H
	sub l			;3ae5   ; sin contar L dos veces
	ld h,a			;3ae6   ; H, ya sumado: HL listo
	ld a,(hl)			;3ae7   ; lee el byte que toca
	pop bc			;3ae8   ; BC otra vez, como en 0x3ADA
	pop de			;3ae9   ; DE otra vez, como en 0x3AD9
	pop hl			;3aea   ; HL otra vez, como en 0x3AD8
	ret			;3aeb   ; fin de clase_de_la_casilla

; ----------------------------------------------------------------------
; DATOS clase_de_cada_loseta: 0 pared, 1 suelo, 2 bola, 3 bola gorda, 4 bola
;   mala, 5 enterrada, 6 y 7 rayas, 8 rodillo, 9 cepo, 10 guante
;   0x3aec..0x3b22  (54 bytes)
DATA_clase_de_cada_loseta:
	defb 001h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3aec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3afc  ................
	defb 003h,004h,005h,005h,005h,005h,006h,006h,006h,007h,009h,001h,008h,001h,001h,000h	; 3b0c  ................
	defb 000h,000h,000h,000h,000h,00ah	; 3b1c

; ======================================================================
; CODIGO 0x3b22..0x3c2b  (265 bytes)
; ======================================================================


salidas_para_un_bicho:		; Las cuatro casillas del cruce; entre cruces, la que lleva
	ld a,c			;3b22
	and 00fh		;3b23   ; A: solo los bits de 0x0F
	jr nz,salidas_para_un_bicho_5		;3b25   ; no: adelante, a 0x3B55: hacia donde va
	ld a,e			;3b27
	and 00fh		;3b28   ; A: solo los bits de 0x0F
	jr nz,salidas_para_un_bicho_5		;3b2a   ; no: adelante, a 0x3B55: hacia donde va
	push hl			;3b2c   ; guarda HL mientras llama a clase_de_la_casilla
	ld h,000h		;3b2d
	call clase_de_la_casilla		;3b2f   ; de 0, pared, a 10
	and a			;3b32   ; es cero? (de 0, pared, a 10)
	jr z,salidas_para_un_bicho_1		;3b33   ; si: adelante, a 0x3B37: de 0, pared, a 10
	set 2,h		;3b35   ; pone el bit 2 de H
salidas_para_un_bicho_1:
	dec bc			;3b37   ; BC, al byte de antes
	call clase_de_la_casilla		;3b38   ; de 0, pared, a 10
	and a			;3b3b   ; es cero? (de 0, pared, a 10)
	jr z,salidas_para_un_bicho_2		;3b3c   ; si: adelante, a 0x3B40: de 0, pared, a 10
	set 0,h		;3b3e   ; pone el bit 0 de H
salidas_para_un_bicho_2:
	dec de			;3b40   ; DE, al byte de antes
	call clase_de_la_casilla		;3b41   ; de 0, pared, a 10
	and a			;3b44   ; es cero? (de 0, pared, a 10)
	jr z,salidas_para_un_bicho_3		;3b45   ; si: adelante, a 0x3B49: de 0, pared, a 10
	set 3,h		;3b47   ; pone el bit 3 de H
salidas_para_un_bicho_3:
	inc bc			;3b49   ; BC, uno mas
	call clase_de_la_casilla		;3b4a   ; de 0, pared, a 10
	and a			;3b4d   ; es cero? (de 0, pared, a 10)
	jr z,salidas_para_un_bicho_4		;3b4e   ; si: adelante, a 0x3B52
	set 1,h		;3b50   ; pone el bit 1 de H
salidas_para_un_bicho_4:
	ld a,h			;3b52
	pop hl			;3b53   ; HL otra vez, como en 0x3B2C
	ret			;3b54   ; fin de salidas_para_un_bicho
salidas_para_un_bicho_5:
	ld a,(ix+006h)		;3b55   ; hacia donde va
	ret			;3b58   ; fin de salidas_para_un_bicho
pinta_a_mad_mix:		; La sombra, el cuerpo y el pie
	call pinta_la_sombra		;3b59   ; mas pequenia cuanto mas alto
	call elige_el_gesto		;3b5c   ; con el poder no parpadea
	ld a,(03fafh)		;3b5f   ; si muere al llegar al suelo
	and a			;3b62   ; es cero? (si muere al llegar al suelo)
	jr nz,anima_a_mad_mix		;3b63   ; no: cuatro dibujos por direccion
	ld a,(03faeh)		;3b65   ; de que muere
	and a			;3b68   ; es cero? (de que muere)
	ret nz			;3b69   ; sale de pinta_a_mad_mix si no es cero: de que muere
anima_a_mad_mix:		; Cuatro dibujos por direccion
	ld hl,03f91h		;3b6a   ; el paso de la animacion
	ld a,(hl)			;3b6d   ; lee el paso de la animacion
	inc (hl)			;3b6e   ; el paso de la animacion + 1
	and 003h		;3b6f   ; el paso de la animacion: solo los bits de 3
	ld d,a			;3b71   ; el paso de la animacion, a D
	cp 003h		;3b72   ; el paso de la animacion: 3?
	jr nz,anima_a_mad_mix_1		;3b74   ; no: adelante, a 0x3B78: lo que queda de muerte
	ld a,001h		;3b76   ; 1, para que dibujo del cuerpo toca
anima_a_mad_mix_1:
	ld l,a			;3b78   ; 1, para que dibujo del cuerpo toca, a L
	ld a,(03fadh)		;3b79   ; lo que queda de muerte
	and a			;3b7c   ; es cero? (lo que queda de muerte)
	jr nz,anima_a_mad_mix_2		;3b7d   ; no: adelante, a 0x3B83: la ultima direccion
	ld a,l			;3b7f   ; 1, para que dibujo del cuerpo toca, a A
	ld (03f9dh),a		;3b80   ; guarda que dibujo del cuerpo toca
anima_a_mad_mix_2:
	ld a,(03f98h)		;3b83   ; la ultima direccion
	ld hl,03c35h		;3b86   ; seis gestos, cuatro direcciones, tres partes y cuatro pasos
	bit 0,a		;3b89   ; bit 0 de la ultima direccion?
	jr nz,dibujo_con_su_gesto		;3b8b   ; si: contento, con poder, con la boca abierta
	ld hl,03c41h		;3b8d
	bit 1,a		;3b90   ; bit 1 de la ultima direccion?
	jr nz,dibujo_con_su_gesto		;3b92   ; si: contento, con poder, con la boca abierta
	ld hl,03c4dh		;3b94
	bit 2,a		;3b97   ; bit 2 de la ultima direccion?
	jr nz,dibujo_con_su_gesto		;3b99   ; si: contento, con poder, con la boca abierta
	ld hl,03c59h		;3b9b
dibujo_con_su_gesto:		; Contento, con poder, con la boca abierta
	ld a,d			;3b9e   ; el paso de la animacion, a A
	add a,l			;3b9f   ; HL + A, sin tocar otros registros
	ld l,a			;3ba0   ; L, ya sumado
	adc a,h			;3ba1   ; el acarreo pasa a H
	sub l			;3ba2   ; sin contar L dos veces
	ld h,a			;3ba3   ; H, ya sumado: HL listo
	ld a,(03faah)		;3ba4   ; la cara que pone
	and a			;3ba7   ; es cero? (la cara que pone)
	jr z,dibujo_con_su_gesto_2		;3ba8   ; si: adelante, a 0x3BB2: lo que queda de veneno
	ld bc,00030h		;3baa   ; 48: para sumarlo
dibujo_con_su_gesto_1:
	add hl,bc			;3bad   ; HL + 48
	dec a			;3bae
	jp nz,dibujo_con_su_gesto_1		;3baf   ; no: atras, a 0x3BAD: lo que queda de veneno
dibujo_con_su_gesto_2:
	ld bc,00004h		;3bb2
pinta_las_tres_partes:		; Cada una a su altura
	ld a,(03fb4h)		;3bb5   ; lo que queda de veneno
	and a			;3bb8   ; es cero? (lo que queda de veneno)
	ld a,(03f9dh)		;3bb9   ; que dibujo del cuerpo toca
	jr z,pinta_las_tres_partes_1		;3bbc   ; si: adelante, a 0x3BBF: la linea en que se pinta el cuerpo
	xor a			;3bbe   ; A a cero, y sin acarreo
pinta_las_tres_partes_1:
	ld d,a			;3bbf
	ld a,(03f8dh)		;3bc0   ; la linea en que se pinta el cuerpo
	sub d			;3bc3   ; la linea en que se pinta el cuerpo - D
	ld d,a			;3bc4
	ld a,(03f9bh)		;3bc5   ; el gesto
	add a,(hl)			;3bc8   ; el gesto + .
	ld e,074h		;3bc9
	push de			;3bcb   ; guarda DE mientras llama a pinta_una_figura
	push hl			;3bcc   ; guarda HL mientras llama a pinta_una_figura
	push bc			;3bcd   ; guarda BC mientras llama a pinta_una_figura
	call pinta_una_figura		;3bce   ; con su mascara
	pop bc			;3bd1   ; BC otra vez: la linea en que se pinta el pie
	pop hl			;3bd2   ; HL otra vez: la linea en que se pinta el pie
	add hl,bc			;3bd3   ; HL + BC
	push hl			;3bd4   ; guarda HL mientras llama a pinta_una_figura
	ld a,(03f90h)		;3bd5   ; la linea en que se pinta el pie
	ld d,a			;3bd8   ; la linea en que se pinta el pie, a D
	ld a,(hl)			;3bd9   ; lee el byte que toca
	ld e,074h		;3bda
	push bc			;3bdc   ; guarda BC mientras llama a pinta_una_figura
	call pinta_una_figura		;3bdd   ; con su mascara
	pop bc			;3be0   ; BC otra vez, como en 0x3BDC
	pop hl			;3be1   ; HL otra vez, como en 0x3BD4
	pop de			;3be2   ; DE otra vez: el gesto
	add hl,bc			;3be3   ; HL + BC
	inc d			;3be4
	inc d			;3be5
	ld a,(03f9bh)		;3be6   ; el gesto
	add a,(hl)			;3be9   ; el gesto + .
	jp pinta_una_figura		;3bea   ; con su mascara
pinta_la_sombra:		; Mas pequenia cuanto mas alto
	ld a,(03fa3h)		;3bed   ; la sombra
	and a			;3bf0   ; es cero? (la sombra)
	ret z			;3bf1   ; sale de pinta_la_sombra si es cero: la sombra
	push af			;3bf2   ; guarda A y banderas: hace falta para otra cosa (la altura de Mad Mix)
	ld a,(03f93h)		;3bf3   ; la altura de Mad Mix
	neg		;3bf6   ; la altura de Mad Mix, con el signo cambiado
	add a,04ah		;3bf8   ; la altura de Mad Mix + 0x4A
	ld d,a			;3bfa   ; la altura de Mad Mix, a D
	pop af			;3bfb   ; A y banderas otra vez, como en 0x3BF2
	ld e,074h		;3bfc
	jp pinta_una_figura		;3bfe   ; con su mascara
elige_el_gesto:		; Con el poder no parpadea
	ld a,(03faah)		;3c01   ; la cara que pone
	and a			;3c04   ; es cero? (la cara que pone)
	ld a,000h		;3c05
	jr nz,elige_el_gesto_2		;3c07   ; no: adelante, a 0x3C24: la cuenta del pestanieo
	ld hl,03f9ch		;3c09   ; la cuenta del pestanieo
	ld a,(hl)			;3c0c   ; lee la cuenta del pestanieo
	and a			;3c0d   ; mira si A es cero
	jr nz,elige_el_gesto_1		;3c0e   ; no: adelante, a 0x3C16: que gesto toca
	call numero_al_azar		;3c10   ; con el registro R y el de antes
	and 03fh		;3c13   ; una de cada 64 veces, pestaniea
	ret nz			;3c15   ; sale de elige_el_gesto si no es cero: una de cada 64 veces, pestaniea
elige_el_gesto_1:
	ld a,(hl)			;3c16   ; lee el byte que toca
	inc (hl)			;3c17
	ld hl,03c2bh		;3c18   ; que gesto toca
	add a,l			;3c1b   ; HL + A, sin tocar otros registros: que gesto toca
	ld l,a			;3c1c   ; L, ya sumado
	adc a,h			;3c1d   ; el acarreo pasa a H
	sub l			;3c1e   ; sin contar L dos veces
	ld h,a			;3c1f   ; H, ya sumado: HL listo
	ld a,(hl)			;3c20   ; lee el byte que toca
	and a			;3c21   ; mira si A es cero
	jr nz,elige_el_gesto_3		;3c22   ; no: adelante, a 0x3C27: el gesto
elige_el_gesto_2:
	ld (03f9ch),a		;3c24   ; guarda la cuenta del pestanieo
elige_el_gesto_3:
	ld (03f9bh),a		;3c27   ; guarda el gesto
	ret			;3c2a   ; fin de elige_el_gesto

; ----------------------------------------------------------------------
; DATOS pestanieo: Que gesto toca
;   0x3c2b..0x3c35  (10 bytes)
DATA_pestanieo:
	defb 004h,004h,004h,008h,008h,008h,004h,004h,004h,000h	; 3c2b  ..........

; ----------------------------------------------------------------------
; DATOS dibujos_de_mad_mix: Seis gestos, cuatro direcciones, tres partes y
;   cuatro pasos
;   0x3c35..0x3d55  (288 bytes)
DATA_dibujos_de_mad_mix:
	defb 008h,008h,008h,008h,003h,004h,005h,004h,009h,009h,009h,009h,086h,086h,086h,086h	; 3c35  ................
	defb 080h,081h,082h,081h,087h,087h,087h,087h,006h,006h,006h,006h,000h,001h,002h,001h	; 3c45  ................
	defb 007h,007h,007h,007h,088h,088h,088h,088h,083h,084h,085h,084h,089h,089h,089h,089h	; 3c55  ................
	defb 017h,017h,017h,017h,003h,004h,005h,004h,018h,018h,018h,018h,095h,095h,095h,095h	; 3c65  ................
	defb 080h,081h,082h,081h,096h,096h,096h,096h,015h,015h,015h,015h,000h,001h,002h,001h	; 3c75  ................
	defb 016h,016h,016h,016h,097h,097h,097h,097h,083h,084h,085h,084h,098h,098h,098h,098h	; 3c85  ................
	defb 008h,008h,008h,008h,003h,004h,005h,004h,009h,009h,009h,009h,086h,086h,086h,086h	; 3c95  ................
	defb 080h,099h,09ah,099h,087h,087h,087h,087h,006h,006h,006h,006h,000h,019h,01ah,019h	; 3ca5  ................
	defb 007h,007h,007h,007h,088h,088h,088h,088h,083h,084h,085h,084h,089h,089h,089h,089h	; 3cb5  ................
	defb 017h,017h,017h,017h,003h,004h,005h,004h,018h,018h,018h,018h,095h,095h,095h,095h	; 3cc5  ................
	defb 080h,099h,09ah,099h,096h,096h,096h,096h,015h,015h,015h,015h,000h,019h,01ah,019h	; 3cd5  ................
	defb 016h,016h,016h,016h,097h,097h,097h,097h,083h,084h,085h,084h,098h,098h,098h,098h	; 3ce5  ................
	defb 00ch,00ch,00ch,00ch,066h,066h,066h,066h,00dh,00dh,00dh,00dh,08ah,08ah,08ah,08ah	; 3cf5  ....ffff........
	defb 0e4h,0e4h,0e4h,0e4h,08bh,08bh,08bh,08bh,00ah,00ah,00ah,00ah,064h,064h,064h,064h	; 3d05  ............dddd
	defb 00bh,00bh,00bh,00bh,08ch,08ch,08ch,08ch,0e6h,0e6h,0e6h,0e6h,00ch,00ch,00ch,00ch	; 3d15  ................
	defb 00ch,00ch,00ch,00ch,065h,065h,065h,065h,00dh,00dh,00dh,00dh,08ah,08ah,08ah,08ah	; 3d25  ....eeee........
	defb 0e4h,0e4h,0e4h,0e4h,08bh,08bh,08bh,08bh,00ah,00ah,00ah,00ah,064h,064h,064h,064h	; 3d35  ............dddd
	defb 00bh,00bh,00bh,00bh,08ch,08ch,08ch,08ch,0e5h,0e5h,0e5h,0e5h,00ch,00ch,00ch,00ch	; 3d45  ................

; ----------------------------------------------------------------------
; DATOS una_sola_direccion: Lo que queda de lo pedido
;   0x3d55..0x3d65  (16 bytes)
DATA_una_sola_direccion:
	defb 000h,003h,003h,000h,00ch,000h,000h,000h,00ch,000h,000h,000h,000h,000h,000h,000h	; 3d55  ................

; ----------------------------------------------------------------------
; DATOS salto_normal: Altura, sombra, bolas enterradas y sonido, linea a linea
;   0x3d65..0x3dca  (101 bytes)
DATA_salto_normal:
	defb 0f4h,000h,014h,022h,009h,0f8h,000h,013h,022h,000h,0fch,000h,013h,022h,000h,0feh	; 3d65  ..."...."...."..
	defb 000h,013h,022h,000h,0ffh,000h,012h,022h,000h,000h,000h,012h,022h,000h,001h,0ffh	; 3d75  .."...."...."...
	defb 012h,022h,000h,002h,0ffh,013h,022h,000h,004h,0feh,013h,022h,000h,008h,0feh,013h	; 3d85  ."...."...."....
	defb 022h,000h,00ch,0fch,014h,022h,000h,0fbh,0fch,014h,022h,009h,0feh,002h,013h,023h	; 3d95  "...."...."....#
	defb 000h,0ffh,004h,013h,024h,000h,001h,008h,013h,024h,000h,002h,0ffh,013h,025h,000h	; 3da5  ....$....$....%.
	defb 005h,0feh,014h,025h,000h,0feh,002h,014h,024h,009h,000h,001h,014h,023h,000h,002h	; 3db5  ...%....$....#..
	defb 000h,014h,022h,000h,080h	; 3dc5

; ----------------------------------------------------------------------
; DATOS saltito: El del cepo, el de las rayas y el del guante
;   0x3dca..0x3dda  (16 bytes)
DATA_saltito:
	defb 0fch,000h,014h,023h,000h,000h,001h,014h,023h,000h,004h,0ffh,014h,022h,000h,080h	; 3dca  ...#....#...."..

; ----------------------------------------------------------------------
; DATOS salto_envenenado: Y el del empujon de la calavera
;   0x3dda..0x3e08  (46 bytes)
DATA_salto_envenenado:
	defb 0fbh,000h,014h,022h,009h,0feh,000h,013h,022h,000h,0ffh,000h,013h,022h,000h,001h	; 3dda  ..."...."...."..
	defb 000h,013h,022h,000h,002h,000h,013h,022h,000h,005h,000h,014h,022h,000h,0feh,000h	; 3dea  .."...."...."...
	defb 014h,023h,009h,000h,000h,014h,022h,000h,002h,000h,014h,022h,000h,080h	; 3dfa  .#...."...."..

; ======================================================================
; CODIGO 0x3e08..0x3e64  (92 bytes)
; ======================================================================


pisa_la_casilla:		; Solo en el centro, y segun su clase
	exx			;3e08   ; cambia al otro juego de registros
	push de			;3e09   ; guarda DE: hace falta para otra cosa (de 0, pared, a 10)
	push bc			;3e0a   ; guarda BC: hace falta para otra cosa (de 0, pared, a 10)
	exx			;3e0b   ; vuelve a los de antes: de 0, pared, a 10
	pop bc			;3e0c   ; BC otra vez: de 0, pared, a 10
	pop de			;3e0d   ; DE otra vez: de 0, pared, a 10
	call clase_de_la_casilla		;3e0e   ; de 0, pared, a 10
	sub 001h		;3e11   ; A - 1
	jr c,abre_la_boca_1		;3e13   ; 0: una pared, no hace nada
	cp 008h		;3e15   ; el cepo vale en toda la casilla
	jr z,salta_a_su_rutina		;3e17   ; si: con HL en la casilla
	ex af,af'			;3e19   ; lo demas, solo en el centro justo
	ld a,c			;3e1a
	and 00fh		;3e1b   ; A: solo los bits de 0x0F
	cp 008h		;3e1d   ; 8?
	jr nz,abre_la_boca		;3e1f   ; no: si lo que viene se come
	ld a,e			;3e21
	and 00fh		;3e22   ; A: solo los bits de 0x0F
	cp 008h		;3e24   ; 8?
	jr nz,abre_la_boca_1		;3e26   ; no: adelante, a 0x3E63: lo que queda de veneno
	ex af,af'			;3e28   ; recupera el A guardado: diez rutinas
salta_a_su_rutina:		; Con HL en la casilla
	add a,a			;3e29   ; de doble en doble, hasta por 2
	ld hl,03e64h		;3e2a   ; diez rutinas
	add a,l			;3e2d   ; HL + A, sin tocar otros registros: diez rutinas
	ld l,a			;3e2e   ; L, ya sumado
	adc a,h			;3e2f   ; el acarreo pasa a H
	sub l			;3e30   ; sin contar L dos veces
	ld h,a			;3e31   ; H, ya sumado: HL listo
	ld a,(hl)			;3e32   ; lee el byte que toca
	inc hl			;3e33   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;3e34
	ld l,a			;3e35
	push hl			;3e36   ; guarda HL: se saca mas adelante, en otra parte
	jp casilla_del_sitio		;3e37   ; HL, la de DE, BC
abre_la_boca:		; Si lo que viene se come
	cp 006h		;3e3a   ; 6?
	jr nz,abre_la_boca_1		;3e3c   ; no: adelante, a 0x3E63: lo que queda de veneno
	ld a,(03f93h)		;3e3e   ; la altura de Mad Mix
	dec a			;3e41   ; la altura de Mad Mix - 1
	cp 0f7h		;3e42   ; la altura de Mad Mix: 0xF7?
	jr c,abre_la_boca_1		;3e44   ; si va por el aire no abre la boca
	inc c			;3e46
	inc c			;3e47
	call clase_de_la_casilla		;3e48   ; de 0, pared, a 10
	sub 002h		;3e4b   ; A - 2
	cp 003h		;3e4d   ; 3?
	jp nc,abre_la_boca_1		;3e4f   ; no: adelante, a 0x3E63: lo que queda de veneno
	ld a,(03faah)		;3e52   ; la cara que pone
	cp 002h		;3e55   ; la cara que pone: 2?
	jr nc,abre_la_boca_1		;3e57   ; no: adelante, a 0x3E63: lo que queda de veneno
	add a,002h		;3e59   ; la cara que pone + 2
	ld (03faah),a		;3e5b   ; guarda la cara que pone
	ld a,002h		;3e5e   ; 2, para el paso de la animacion
	ld (03f91h),a		;3e60   ; guarda el paso de la animacion
abre_la_boca_1:
	ret			;3e63   ; fin de abre_la_boca

; ----------------------------------------------------------------------
; DATOS que_hace_cada_clase: Diez rutinas
;   0x3e64..0x3e78  (20 bytes)
DATA_que_hace_cada_clase:
	defb 0deh,03fh,006h,040h,06bh,040h,0a4h,040h,0b6h,040h,0d5h,040h,0fdh,040h,015h,041h	; 3e64  .?.@k@.@.@.@.@.A
	defb 051h,041h,02bh,041h	; 3e74

; ----------------------------------------------------------------------
; DATOS var_3E78: Las vidas
;   0x3e78..0x3e79  (1 bytes)
DATA_var_3E78:
	defb 000h	; 3e78

; ----------------------------------------------------------------------
; DATOS mensaje_escondido: Una flecha y AQUI PILLIN, justo detras del contador
;   de vidas
;   0x3e79..0x3e87  (14 bytes)
DATA_mensaje_escondido:
	defb 03ch,03dh,041h,051h,055h,049h,020h,050h,049h,04ch,04ch,049h,04eh,020h	; 3e79  <=AQUI PILLIN 

; ----------------------------------------------------------------------
; DATOS variables_3E87: los puntos; el nivel por el que se empieza; el nivel;
;   las bolas comidas; las bolas que hay que comer
;   0x3e87..0x3e8f  (8 bytes)
DATA_variables_3E87:
	defb 000h,000h,000h,000h,000h,000h,0e8h,003h	; 3e87  ........

; ----------------------------------------------------------------------
; DATOS ficha_del_nivel: Donde se copia la del nivel; lo que trae la cinta es
;   de un nivel que no esta
;   0x3e8f..0x3f8c  (253 bytes)
DATA_ficha_del_nivel:
	defb 000h,01eh,0cbh,075h,080h,001h,050h,000h,000h,000h,096h,064h,000h,002h,0c0h,001h	; 3e8f  ...u..P....d....
	defb 010h,003h,000h,000h,001h,01eh,0c0h,001h,010h,003h,000h,000h,001h,050h,0c0h,001h	; 3e9f  .............P..
	defb 010h,003h,000h,000h,001h,0fah,0c0h,001h,010h,003h,032h,000h,000h,000h,003h,0c0h	; 3eaf  ..........2.....
	defb 001h,010h,003h,000h,000h,001h,00ah,0c0h,001h,010h,003h,000h,000h,001h,032h,0c0h	; 3ebf  ..............2.
	defb 001h,010h,003h,000h,000h,001h,0fah,0c0h,001h,010h,003h,032h,000h,000h,000h,002h	; 3ecf  ...........2....
	defb 0c0h,001h,010h,003h,000h,000h,001h,015h,0c0h,001h,010h,003h,000h,000h,001h,03ah	; 3edf  ...............:
	defb 0c0h,001h,010h,003h,000h,000h,001h,0fah,0c0h,001h,010h,003h,032h,000h,000h,000h	; 3eef  ............2...
	defb 002h,0c0h,001h,010h,003h,000h,000h,001h,01eh,0c0h,001h,010h,003h,000h,000h,001h	; 3eff  ................
	defb 050h,0c0h,001h,010h,003h,000h,000h,001h,0fch,002h,0c0h,001h,010h,003h,000h,000h	; 3f0f  P...............
	defb 001h,00ah,000h,0c0h,001h,010h,003h,000h,000h,001h,032h,000h,001h,080h,001h,090h	; 3f1f  ..........2.....
	defb 000h,090h,001h,000h,0c0h,001h,010h,003h,000h,000h,000h,000h,002h,0aah,001h,07ah	; 3f2f  ...............z
	defb 000h,060h,001h,0b0h,002h,000h,000h,002h,050h,001h,080h,001h,000h,000h,000h,01dh	; 3f3f  .`......P.......
	defb 080h,002h,010h,002h,000h,000h,000h,01dh,080h,002h,010h,002h,000h,000h,000h,01dh	; 3f4f  ................
	defb 080h,002h,010h,002h,000h,000h,000h,01dh,002h,060h,001h,090h,001h,000h,000h,000h	; 3f5f  .........`......
	defb 000h,0c0h,001h,0d0h,000h,000h,000h,000h,000h,0c0h,001h,0d0h,000h,000h,000h,000h	; 3f6f  ................
	defb 000h,0c0h,001h,0d0h,000h,000h,000h,000h,000h,007h,03ch,082h,000h	; 3f7f  ..........<..

; ----------------------------------------------------------------------
; DATOS variables_3F8C: por donde hay paso; la linea en que se pinta el
;   cuerpo; los pasos de esta vuelta; la linea en que se pinta el pie; el paso
;   de la animacion;
;   0x3f8c..0x3fde  (82 bytes)
DATA_variables_3F8C:
	defb 00ch,03ch,002h,000h,03ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f8c  .<..:...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,028h,039h,03ah,0f6h	; 3fbc  ............(9:.
	defb 034h,0a7h,028h,01ch,0feh,005h,02eh,014h,03ah,0aah,03fh,0a7h,0c8h,03ah,089h,03fh	; 3fcc  4.(.....:.?..:.?
	defb 03dh,0feh	; 3fdc

; ======================================================================
; CODIGO 0x3fde..0x4116  (312 bytes)
; ======================================================================


pisa_suelo_vacio:		; Envenenado, va dejando bolas y se descuentan
	ld a,(03fb4h)		;3fde   ; lo que queda de veneno
	and a			;3fe1   ; es cero? (lo que queda de veneno)
	ret z			;3fe2   ; sale de pisa_suelo_vacio si es cero: lo que queda de veneno
	ld a,(03f93h)		;3fe3   ; la altura de Mad Mix
	dec a			;3fe6   ; la altura de Mad Mix - 1
	cp 0f7h		;3fe7   ; por el aire no las suelta
	ret c			;3fe9   ; sale de pisa_suelo_vacio si es menor (por el aire no las suelta)
	ld a,(hl)			;3fea   ; lee el byte que toca
	and a			;3feb   ; mira si A es cero
	ret nz			;3fec   ; sale de pisa_suelo_vacio si no es cero
	ld a,005h		;3fed   ; 5, para la cara que pone
	ld (03faah),a		;3fef   ; guarda la cara que pone
	ld a,003h		;3ff2   ; 3, para el paso de la animacion
	ld (03f91h),a		;3ff4   ; guarda el paso de la animacion
	ld (hl),001h		;3ff7   ; vuelve a haber una bola
	ld hl,(03e8bh)		;3ff9   ; las bolas comidas
	dec hl			;3ffc   ; y se descuenta de las comidas
	ld (03e8bh),hl		;3ffd   ; guarda las bolas comidas
	ld a,007h		;4000   ; 7, para el sonido pedido
	ld (0a7ddh),a		;4002   ; guarda el sonido pedido
	ret			;4005   ; fin de pisa_suelo_vacio
come_una_bola:		; Diez puntos; y si ya son tantas, sale el de la prisa
	ld a,(03fb4h)		;4006   ; envenenado, no come
	and a			;4009   ; es cero? (envenenado, no come)
	ret nz			;400a   ; sale de come_una_bola si no es cero: envenenado, no come
	ld a,(03f93h)		;400b   ; la altura de Mad Mix
	dec a			;400e   ; la altura de Mad Mix - 1
	cp 0f7h		;400f   ; por el aire, tampoco
	ret c			;4011   ; sale de come_una_bola si es menor (por el aire, tampoco)
	ld (hl),000h		;4012   ; suelo vacio
	call una_bola_mas		;4014   ; una bola mas
	call mira_si_sale_el_de_la_prisa		;4017   ; en cuatro cuentas de bolas comidas
	ret z			;401a   ; sale de come_una_bola si mira_si_sale_el_de_la_prisa vuelve con Z
	ld a,001h		;401b   ; una decena
suma_y_suena:		; A puntos
	call suma_puntos		;401d   ; A decenas
	ld a,001h		;4020   ; 1, para el sonido pedido
	ld (0a7ddh),a		;4022   ; guarda el sonido pedido
traga:		; Le pone la cara de comer
	ld a,(03fb4h)		;4025   ; lo que queda de veneno
	and a			;4028   ; es cero? (lo que queda de veneno)
	ret nz			;4029   ; sale de traga si no es cero: lo que queda de veneno
	ld a,(03f93h)		;402a   ; la altura de Mad Mix
	and a			;402d   ; es cero? (la altura de Mad Mix)
	jr nz,traga_1		;402e   ; no: adelante, a 0x4041
	ld a,(03faah)		;4030   ; la cara que pone
	cp 002h		;4033   ; la cara que pone: 2?
	jr nc,traga_1		;4035   ; no: adelante, a 0x4041
	add a,002h		;4037   ; la cara que pone + 2
	ld (03faah),a		;4039   ; guarda la cara que pone
	ld a,003h		;403c   ; 3, para el paso de la animacion
	ld (03f91h),a		;403e   ; guarda el paso de la animacion
traga_1:
	ret			;4041   ; fin de traga
mira_si_sale_el_de_la_prisa:		; En cuatro cuentas de bolas comidas
	ld a,h			;4042
	and a			;4043   ; mira si A es cero
	ret nz			;4044   ; sale de mira_si_sale_el_de_la_prisa si no es cero
	ld a,l			;4045
	ld b,004h		;4046   ; 4 vueltas
	ld hl,03f88h		;4048   ; las cuentas en que sale el de la prisa
mira_si_sale_el_de_la_prisa_1:
	cp (hl)			;404b   ; A, contra las cuentas en que sale el de la prisa
	jr z,mira_si_sale_el_de_la_prisa_2		;404c   ; si: adelante, a 0x4052: el estado del de la prisa
	inc hl			;404e   ; HL al byte siguiente de las cuentas en que sale el de la prisa
	djnz mira_si_sale_el_de_la_prisa_1		;404f   ; repite desde 0x404B, 4 vueltas
	ret nz			;4051   ; sale de mira_si_sale_el_de_la_prisa si no es cero
mira_si_sale_el_de_la_prisa_2:
	ld hl,03fb5h		;4052   ; el estado del de la prisa
	ld a,(hl)			;4055   ; lee el estado del de la prisa
	and a			;4056   ; mira si A es cero
	ret nz			;4057   ; sale de mira_si_sale_el_de_la_prisa si no es cero
	ld (hl),001h		;4058   ; 1, en el estado del de la prisa
	ld a,(03f92h)		;405a   ; hacia donde va Mad Mix
	ld (051a8h),a		;405d   ; guarda hacia donde va el de la prisa
	xor a			;4060   ; A a cero, para si el de la prisa ha pasado justo por debajo
	ld (0509ch),a		;4061   ; guarda si el de la prisa ha pasado justo por debajo
	ld a,006h		;4064   ; 6, para el sonido pedido
	ld (0a7ddh),a		;4066   ; guarda el sonido pedido
	xor a			;4069   ; A a cero y Z
	ret			;406a   ; sale con A a cero y Z de mira_si_sale_el_de_la_prisa
come_la_bola_gorda:		; El poder, cuarenta puntos
	ld a,(03f93h)		;406b   ; la altura de Mad Mix
	dec a			;406e   ; la altura de Mad Mix - 1
	cp 0f3h		;406f   ; la altura de Mad Mix: 0xF3?
	ret c			;4071   ; sale de come_la_bola_gorda si es menor
	ld a,(03fb4h)		;4072   ; lo que queda de veneno
	and a			;4075   ; es cero? (lo que queda de veneno)
	ret nz			;4076   ; sale de come_la_bola_gorda si no es cero: lo que queda de veneno
	ld (hl),000h		;4077
	ld a,004h		;4079   ; cuatro decenas
	call suma_puntos		;407b   ; A decenas
	ld a,004h		;407e   ; 4, para el sonido pedido
	ld (0a7ddh),a		;4080   ; guarda el sonido pedido
	ld a,(03e99h)		;4083   ; lo que dura en este nivel
	ld hl,(067c8h)		;4086   ; mas ocho por cada partida jugada
	add a,l			;4089   ; HL + A, sin tocar otros registros: lo que se alarga el poder
	ld l,a			;408a   ; L, ya sumado
	adc a,h			;408b   ; el acarreo pasa a H
	sub l			;408c   ; sin contar L dos veces
	ld h,a			;408d   ; H, ya sumado: HL listo
	ld (03fa5h),hl		;408e   ; guarda lo que queda de poder
	ld a,(03faah)		;4091   ; la cara que pone
	cp 001h		;4094   ; la cara que pone: 1?
	jr z,come_la_bola_gorda_1		;4096   ; si: adelante, a 0x40A1: le pone la cara de comer
	ld a,002h		;4098   ; 2, para la cara que pone
	ld (03faah),a		;409a   ; guarda la cara que pone
	inc a			;409d   ; 2, para la cara que pone + 1
	ld (03f91h),a		;409e   ; guarda el paso de la animacion
come_la_bola_gorda_1:
	jp traga		;40a1   ; le pone la cara de comer
come_la_bola_mala:		; Cien vueltas sin poder comer, saltando poco y soltando bolas
	ld a,(03f93h)		;40a4   ; la altura de Mad Mix
	dec a			;40a7   ; la altura de Mad Mix - 1
	cp 0f7h		;40a8   ; la altura de Mad Mix: 0xF7?
	ret c			;40aa   ; sale de come_la_bola_mala si es menor
	ld (hl),000h		;40ab
	call traga		;40ad   ; le pone la cara de comer
	ld a,064h		;40b0   ; cien vueltas
	ld (03fb4h),a		;40b2   ; guarda lo que queda de veneno
	ret			;40b5   ; fin de come_la_bola_mala
come_la_enterrada:		; Solo si acaba de caer de un salto y la ha hecho asomar
	ld a,(03fb4h)		;40b6   ; lo que queda de veneno
	and a			;40b9   ; es cero? (lo que queda de veneno)
	ret nz			;40ba   ; sale de come_la_enterrada si no es cero: lo que queda de veneno
	ld a,(0cb22h)		;40bb   ; la bola enterrada
	res 0,a		;40be   ; quita el bit 0 de la bola enterrada
	cp 024h		;40c0   ; solo en los dos dibujos del medio de los cuatro, los que asoman
	ret nz			;40c2   ; sale de come_la_enterrada si no es igual (solo en los dos dibujos del medio)
	ld (hl),02bh		;40c3   ; un agujero vacio
	call una_bola_mas		;40c5   ; una bola mas
	ld a,005h		;40c8   ; cinco decenas
	jp suma_y_suena		;40ca   ; A puntos
una_bola_mas:		; Una bola mas
	ld hl,(03e8bh)		;40cd   ; las bolas comidas
	inc hl			;40d0   ; HL al byte siguiente de las bolas comidas
	ld (03e8bh),hl		;40d1   ; guarda las bolas comidas
	ret			;40d4   ; fin de una_bola_mas
resbala_arriba:		; Las rayas que echan hacia arriba a la derecha
	ld a,(03fa2h)		;40d5   ; si esta en el aire
	and a			;40d8   ; es cero? (si esta en el aire)
	ret nz			;40d9   ; sale de resbala_arriba si no es cero: si esta en el aire
	ld a,(03f92h)		;40da   ; hacia donde va Mad Mix
	and 003h		;40dd   ; hacia donde va Mad Mix: solo los bits de 3
	cp 002h		;40df   ; cruzandolas de lado, un empujon mas flojo
	ld hl,00006h		;40e1
	jr z,resbala_arriba_1		;40e4   ; si: adelante, a 0x40E9: hacia donde lo empujan
	ld hl,00008h		;40e6   ; si venia de cara, seis pasos; si no, ocho
resbala_arriba_1:
	ld a,001h		;40e9   ; 1, para hacia donde lo empujan
lanza_por_las_rayas:		; Cuatro vueltas sin mandar
	ld (03f99h),a		;40eb   ; guarda hacia donde lo empujan
	ld a,004h		;40ee   ; 4, para cuantas vueltas lo empujan
	ld (03f9ah),a		;40f0   ; guarda cuantas vueltas lo empujan
	ld (03f8eh),hl		;40f3   ; guarda los pasos de esta vuelta
	ld hl,03dcah		;40f6   ; el del cepo, el de las rayas y el del guante
	ld (03fa1h),hl		;40f9   ; guarda por donde va el salto
	ret			;40fc   ; fin de lanza_por_las_rayas
resbala_abajo:		; Las rayas que echan hacia abajo a la izquierda
	ld a,(03fa2h)		;40fd   ; si esta en el aire
	and a			;4100   ; es cero? (si esta en el aire)
	ret nz			;4101   ; sale de resbala_abajo si no es cero: si esta en el aire
	ld a,(03f92h)		;4102   ; hacia donde va Mad Mix
	and 003h		;4105   ; hacia donde va Mad Mix: solo los bits de 3
	cp 001h		;4107   ; hacia donde va Mad Mix: 1?
	ld hl,00006h		;4109
	jr z,resbala_abajo_1		;410c   ; si: adelante, a 0x4111
	ld hl,00008h		;410e
resbala_abajo_1:
	ld a,002h		;4111
	jr lanza_por_las_rayas		;4113   ; cuatro vueltas sin mandar
pisa_el_paso_del_rodillo:		; Nada
	ret			;4115   ; aqui se corta: lo que sigue le daba la vuelta a Mad Mix

; ----------------------------------------------------------------------
; DATOS suelto_4116: Nadie lo usa
;   0x4116..0x4117  (1 bytes)
DATA_suelto_4116:
	defb 03ah	; 4116

; ======================================================================
; CODIGO 0x4117..0x416b  (84 bytes)
; ======================================================================


da_la_vuelta_de_antes:		; Le hacia dar la vuelta; delante hay un ret y nadie llega
	sub d			;4117
	ccf			;4118   ; el acarreo, del reves: ahora avisa de lo contrario
	cpl			;4119
	ld (03f8ch),a		;411a   ; guarda por donde hay paso
	xor a			;411d   ; A a cero, para hacia donde va Mad Mix
	ld (03f92h),a		;411e   ; guarda hacia donde va Mad Mix
	ld de,(03e93h)		;4121   ; la X de Mad Mix
	ld bc,(03e95h)		;4125   ; la Y de Mad Mix
	exx			;4129   ; cambia al otro juego de registros
	ret			;412a   ; fin de da_la_vuelta_de_antes
sale_el_guante:		; Un punietazo con muelle, si no va por el aire
	ld a,(03f93h)		;412b   ; la altura de Mad Mix
	neg		;412e   ; la altura de Mad Mix, con el signo cambiado
	cp 008h		;4130   ; a poca altura si le da
	ret nc			;4132   ; sale de sale_el_guante si es mayor o igual (a poca altura si le da)
	ld hl,03fach		;4133   ; lo que queda de guante
	ld a,(hl)			;4136   ; lee lo que queda de guante
	and a			;4137   ; mira si A es cero
	ret nz			;4138   ; sale de sale_el_guante si no es cero
	ld (hl),014h		;4139   ; veinte vueltas de muelle
	ld a,036h		;413b   ; el muelle, fuera
	ld (0cb35h),a		;413d   ; guarda la trampa del guante
	ld c,000h		;4140
	call muere		;4142   ; C, de que
	ld hl,03dcah		;4145   ; el del cepo, el de las rayas y el del guante
	ld (03fa1h),hl		;4148   ; guarda por donde va el salto
	ld a,00ah		;414b   ; 0x0A, para el sonido pedido
	ld (0a7ddh),a		;414d   ; guarda el sonido pedido
	ret			;4150   ; fin de sale_el_guante
pisa_el_cepo:		; Ahi solo se da un saltito
	ld hl,03dcah		;4151   ; el salto que toca, si aprieta, es el corto
	ld (0416bh),hl		;4154   ; guarda el salto que toca
	ld a,(03f9eh)		;4157   ; si acaba de apretar el fuego
	and a			;415a   ; es cero? (si acaba de apretar el fuego)
	ret z			;415b   ; sale de pisa_el_cepo si es cero: si acaba de apretar el fuego
	ld hl,03fa4h		;415c   ; si el cepo esta cerrado
	ld a,(hl)			;415f   ; lee si el cepo esta cerrado
	and a			;4160   ; mira si A es cero
	ret nz			;4161   ; sale de pisa_el_cepo si no es cero
	ld a,001h		;4162   ; 1, para guardarlo en si el cepo esta cerrado
	ld (hl),a			;4164   ; lo guarda en si el cepo esta cerrado
	ld a,002h		;4165   ; 2, para el sonido pedido
	ld (0a7ddh),a		;4167   ; guarda el sonido pedido
	ret			;416a   ; fin de pisa_el_cepo

; ----------------------------------------------------------------------
; DATOS var_416B: El salto que toca
;   0x416b..0x416d  (2 bytes)
DATA_var_416B:
	defb 000h,000h	; 416b

; ======================================================================
; CODIGO 0x416d..0x41b3  (70 bytes)
; ======================================================================


pinta_las_vidas:		; Hasta cuatro caras, abajo
	ld ix,067a4h		;416d   ; y el marcador
	call escribe_los_textos		;4171   ; columna, linea y texto, hasta un 0xFF
	ld hl,037b6h		;4174   ; quince por tres casillas, encima del marco
	ld c,068h		;4177
	ld b,0a8h		;4179   ; 168 vueltas
	ld de,0030fh		;417b
	call colores_de_un_dibujo		;417e   ; los del Spectrum, pasados a los del MSX
	ld a,(03e78h)		;4181   ; las vidas
	and a			;4184   ; es cero? (las vidas)
	ret z			;4185   ; sale de pinta_las_vidas si es cero: las vidas
	cp 005h		;4186   ; aunque tenga mas, cuatro
	jr c,pinta_las_vidas_1		;4188   ; si: adelante, a 0x418C: columna y linea, en puntos
	ld a,004h		;418a
pinta_las_vidas_1:
	ld ix,041b3h		;418c   ; columna y linea, en puntos
	ld b,a			;4190
pinta_las_vidas_2:
	push bc			;4191   ; guarda BC mientras llama a ensenia_un_dibujo y colores_de_un_dibujo
	ld hl,03765h		;4192   ; tres por tres casillas
	ld c,(ix+000h)		;4195   ; la columna de esta vida
	ld b,(ix+001h)		;4198   ; la linea de esta vida
	ld de,00303h		;419b
	push bc			;419e   ; guarda BC mientras llama a ensenia_un_dibujo
	push de			;419f   ; guarda DE mientras llama a ensenia_un_dibujo
	call ensenia_un_dibujo		;41a0   ; D filas de E casillas, de la memoria a la VRAM
	pop de			;41a3   ; DE otra vez: del Spectrum
	pop bc			;41a4   ; BC otra vez: del Spectrum
	ld hl,037adh		;41a5   ; del Spectrum
	call colores_de_un_dibujo		;41a8   ; los del Spectrum, pasados a los del MSX
	inc ix		;41ab   ; IX al byte siguiente
	inc ix		;41ad   ; IX al byte siguiente
	pop bc			;41af   ; BC otra vez, como en 0x4191
	djnz pinta_las_vidas_2		;41b0   ; repite desde 0x4191, B vueltas: tres por tres casillas
	ret			;41b2   ; fin de pinta_las_vidas

; ----------------------------------------------------------------------
; DATOS donde_va_cada_vida: Columna y linea, en puntos
;   0x41b3..0x41bb  (8 bytes)
DATA_donde_va_cada_vida:
	defb 068h,0a8h,088h,0a8h,0a8h,0a8h,0c8h,0a8h	; 41b3  h.......

; ======================================================================
; CODIGO 0x41bb..0x41d6  (27 bytes)
; ======================================================================


mueve_las_rayas:		; Las de dos clases, al reves una de otra
	ld hl,041d6h		;41bb   ; el paso de las rayas
	ld a,(hl)			;41be   ; lee el paso de las rayas
	inc (hl)			;41bf   ; el paso de las rayas + 1
	cp 003h		;41c0   ; el paso de las rayas: 3?
	jr c,mueve_las_rayas_1		;41c2   ; si: adelante, a 0x41C6: las rayas al reves
	ld (hl),000h		;41c4   ; 0, en el paso de las rayas
mueve_las_rayas_1:
	push af			;41c6   ; guarda A y banderas, que saldra en DE
	add a,026h		;41c7   ; el paso de las rayas + 0x26
	ld hl,0cb29h		;41c9   ; las rayas al reves
	ld (hl),a			;41cc   ; lo guarda en las rayas al reves
	pop de			;41cd   ; DE, con lo que habia en A y banderas
	ld a,029h		;41ce   ; 0x29 menos D
	sub d			;41d0   ; 0x29 menos D - D
	ld hl,0cb26h		;41d1   ; las rayas
	ld (hl),a			;41d4   ; lo guarda en las rayas
	ret			;41d5   ; fin de mueve_las_rayas

; ----------------------------------------------------------------------
; DATOS var_41D6: El paso de las rayas
;   0x41d6..0x41d7  (1 bytes)
DATA_var_41D6:
	defb 000h	; 41d6

; ======================================================================
; CODIGO 0x41d7..0x42e1  (266 bytes)
; ======================================================================


monta_el_laberinto:		; Cada bloque son cuatro casillas
	ld hl,(03e91h)		;41d7   ; el laberinto comprimido
	call descomprime_el_laberinto		;41da   ; un cero y N son N ceros
	ld ix,0b700h		;41dd   ; el bufer de la ventana
	ld a,(03e90h)		;41e1   ; cuantas filas de bloques
	ld iy,0a900h		;41e4   ; las casillas del laberinto
	ld b,a			;41e8   ; cuantas filas de bloques, a B
fila_de_bloques:		; Treinta y dos
	push bc			;41e9   ; guarda BC: el bucle lo gasta
	push iy		;41ea   ; guarda IY: el bucle lo gasta
	ld b,020h		;41ec   ; 32 vueltas
un_bloque_del_laberinto:		; Sus cuatro losetas
	ld l,(ix+000h)		;41ee   ; que bloque
	ld h,000h		;41f1   ; H a cero, para multiplicar solo L
	add hl,hl			;41f3   ; cuatro bytes por bloque
	add hl,hl			;41f4   ; x 4: cuatro bytes por bloque
	ld de,(067c4h)		;41f5   ; los bloques de estos tres niveles
	add hl,de			;41f9   ; HL + los bloques de estos tres niveles
	ld a,(hl)			;41fa   ; lee el byte que toca: su loseta de arriba a la izquierda
	ld (iy+000h),a		;41fb   ; guarda su loseta de arriba a la izquierda
	inc hl			;41fe   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;41ff   ; lee el byte que toca: la de arriba a la derecha
	ld (iy+001h),a		;4200   ; guarda la de arriba a la derecha
	inc hl			;4203   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;4204   ; lee el byte que toca: la de abajo a la izquierda
	ld (iy+040h),a		;4205   ; guarda la de abajo a la izquierda
	inc hl			;4208   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;4209   ; lee el byte que toca: la de abajo a la derecha
	ld (iy+041h),a		;420a   ; guarda la de abajo a la derecha
	inc iy		;420d   ; IY al byte siguiente
	inc iy		;420f   ; IY al byte siguiente
	inc ix		;4211   ; IX al byte siguiente
	djnz un_bloque_del_laberinto		;4213   ; repite desde 0x41EE, 32 vueltas: que bloque
	pop iy		;4215   ; IY otra vez, como en 0x41EA
	ld bc,00080h		;4217   ; 128: para sumarlo
	add iy,bc		;421a   ; IY, 128 mas: a lo que sigue
	pop bc			;421c   ; BC otra vez, como en 0x41E9
	djnz fila_de_bloques		;421d   ; repite desde 0x41E9, B vueltas: 32 vueltas
	ret			;421f   ; fin de un_bloque_del_laberinto
cuenta_las_bolas:		; Las sueltas y las enterradas
	ld de,00000h		;4220
	ld a,(03e90h)		;4223   ; cuantas filas de bloques
	ld l,a			;4226   ; cuantas filas de bloques, a L
	ld h,000h		;4227   ; H a cero, para multiplicar solo L
	add hl,hl			;4229   ; x 128: cuantas filas de bloques
	add hl,hl			;422a   ; x 128: cuantas filas de bloques
	add hl,hl			;422b   ; x 128: cuantas filas de bloques
	add hl,hl			;422c   ; x 128: cuantas filas de bloques
	add hl,hl			;422d   ; HL x 2, y quedan 2
	add hl,hl			;422e   ; HL x 2, y quedan 1
	add hl,hl			;422f   ; HL x 2, y ya esta
	ld c,l			;4230   ; cuantas filas de bloques, a C
	ld b,h			;4231   ; H a cero, para multiplicar solo L, a B
	ld hl,0a900h		;4232   ; las casillas del laberinto
cuenta_las_bolas_1:
	ld a,(hl)			;4235   ; lee las casillas del laberinto
	exx			;4236   ; cambia al otro juego de registros: 0 pared
	ld hl,03aech		;4237   ; 0 pared, 1 suelo, 2 bola, 3 bola gorda, 4 bola mala, 5 enterrada, 6 y 7 rayas, 8 rodillo, 9 cepo, 10 guante
	add a,l			;423a   ; HL + A, sin tocar otros registros: 0 pared
	ld l,a			;423b   ; L, ya sumado
	adc a,h			;423c   ; el acarreo pasa a H
	sub l			;423d   ; sin contar L dos veces
	ld h,a			;423e   ; H, ya sumado: HL listo
	ld a,(hl)			;423f   ; lee el byte que toca
	exx			;4240   ; vuelve a los de antes: una bola suelta
	cp 002h		;4241   ; una bola suelta
	jr z,cuenta_las_bolas_2		;4243   ; si: adelante, a 0x4249
	cp 005h		;4245   ; o enterrada
	jr nz,cuenta_las_bolas_3		;4247   ; no: adelante, a 0x424A
cuenta_las_bolas_2:
	inc de			;4249   ; DE al byte siguiente, para la proxima
cuenta_las_bolas_3:
	inc hl			;424a   ; HL al byte siguiente, para la proxima
	dec bc			;424b   ; BC, una vuelta menos
	ld a,b			;424c   ; queda algo en BC?
	or c			;424d   ; cero si los dos bytes de BC lo son
	jr nz,cuenta_las_bolas_1		;424e   ; no: atras, a 0x4235: 0 pared
	ret			;4250   ; fin de cuenta_las_bolas
a_puntos_de_la_pantalla:		; La X vale por dos, y la altura se resta
	ld l,a			;4251
	ld h,000h		;4252
	and a			;4254   ; mira si A es cero
	jp p,a_puntos_de_la_pantalla_1		;4255   ; segun el signo, adelante
	ld h,0ffh		;4258
a_puntos_de_la_pantalla_1:
	add hl,bc			;425a   ; HL + BC
	ld c,l			;425b
	ld b,h			;425c
	ex de,hl			;425d   ; HL pasa a DE, y al reves
	add hl,hl			;425e   ; HL x 2, y ya esta
	ex de,hl			;425f   ; HL pasa a DE, y al reves
	ret			;4260   ; fin de a_puntos_de_la_pantalla
coloca_la_ventana:		; Siempre con Mad Mix en el centro
	ld de,(03e93h)		;4261   ; la X de Mad Mix
	ld bc,(03e95h)		;4265   ; la Y de Mad Mix
	ld a,(03f93h)		;4269   ; la altura de Mad Mix
	call a_puntos_de_la_pantalla		;426c   ; la X vale por dos, y la altura se resta
	ex de,hl			;426f   ; HL pasa a DE: la X vale por dos, y la altura se resta
	ld de,0ffa0h		;4270   ; 0x60: la mitad de la ventana, 96 puntos
	add hl,de			;4273   ; HL + 0x60: la mitad de la ventana, 96 puntos
	ex de,hl			;4274   ; HL pasa a DE: 0x60: la mitad de la ventana, 96 puntos
	ld l,c			;4275
	ld h,b			;4276
	ld bc,0ffb4h		;4277   ; y 76 lineas por encima
	add hl,bc			;427a   ; HL + y 76 lineas por encima
	ld c,l			;427b   ; y 76 lineas por encima, byte bajo, a C
	ld b,h			;427c   ; y 76 lineas por encima, byte alto, a B
	ld (03f96h),hl		;427d   ; guarda la Y de la ventana
	res 0,e		;4280   ; de cuatro en cuatro puntos
	res 1,e		;4282   ; quita el bit 1 de 0x60: la mitad de la ventana, 96 puntos, byte bajo
	ld (03f94h),de		;4284   ; guarda la X de la ventana
	ret			;4288   ; fin de coloca_la_ventana
donde_se_ve:		; De sitio del mundo a sitio de la ventana; con acarreo, no se ve
	call a_puntos_de_la_pantalla		;4289   ; la X vale por dos, y la altura se resta
	ex de,hl			;428c   ; HL pasa a DE: la X vale por dos, y la altura se resta
	ld de,00038h		;428d   ; 56: para sumarlo
	add hl,de			;4290   ; HL + 56
	ex de,hl			;4291   ; HL pasa a DE, y al reves
	ld l,c			;4292
	ld h,b			;4293
	ld bc,0fff0h		;4294   ; 16 menos, al sumarlo
	add hl,bc			;4297   ; HL + 16 menos, al sumarlo
	ld c,l			;4298   ; 16 menos, al sumarlo, byte bajo, a C
	ld b,h			;4299   ; 16 menos, al sumarlo, byte alto, a B
	push bc			;429a   ; guarda BC, que saldra en DE
	ld hl,(03f94h)		;429b   ; la X de la ventana
	push hl			;429e   ; guarda HL: hace falta para otra cosa
	push de			;429f   ; guarda DE: hace falta para otra cosa
	ld bc,00020h		;42a0   ; 32: para sumarlo
	add hl,bc			;42a3   ; la X de la ventana + 32
	ex de,hl			;42a4   ; HL pasa a DE: la X de la ventana
	add hl,bc			;42a5   ; 56 + 32
	and a			;42a6   ; quita el acarreo antes de restar
	sbc hl,de		;42a7   ; 56 - la X de la ventana
	ld a,l			;42a9   ; 56, byte bajo, a A
	pop de			;42aa   ; DE otra vez, como en 0x429F
	pop hl			;42ab   ; HL otra vez, como en 0x429E
	jr c,no_se_ve_por_un_lado		;42ac   ; si: con acarreo
	ld bc,000f8h		;42ae   ; 248: para sumarlo
	add hl,bc			;42b1   ; HL + 248
	and a			;42b2   ; quita el acarreo antes de restar
	sbc hl,de		;42b3   ; 248 - DE
	jr c,no_se_ve_por_un_lado		;42b5   ; si: con acarreo
	pop de			;42b7   ; DE, con lo que habia en BC
	sub 020h		;42b8   ; A - 0x20
	ex af,af'			;42ba   ; guarda A en el otro juego: la Y de la ventana
	ld hl,(03f96h)		;42bb   ; la Y de la ventana
	inc d			;42be
	inc h			;42bf   ; la Y de la ventana, byte alto + 1
	push hl			;42c0   ; guarda HL: hace falta para otra cosa
	ld bc,00018h		;42c1   ; 24: para restarlo
	and a			;42c4   ; quita el acarreo antes de restar
	sbc hl,bc		;42c5   ; la Y de la ventana - 24: para restarlo
	push de			;42c7   ; guarda DE: hace falta para otra cosa
	ex de,hl			;42c8   ; HL pasa a DE: la Y de la ventana
	and a			;42c9   ; quita el acarreo antes de restar
	sbc hl,de		;42ca   ; HL - la Y de la ventana
	ld a,l			;42cc
	pop de			;42cd   ; DE otra vez, como en 0x42C7
	pop hl			;42ce   ; HL otra vez, como en 0x42C0
	ret c			;42cf   ; sale de donde_se_ve si hay acarreo
	sub 020h		;42d0   ; A - 0x20
	ld bc,00090h		;42d2   ; 144: para sumarlo
	add hl,bc			;42d5   ; HL + 144
	and a			;42d6   ; quita el acarreo antes de restar
	sbc hl,de		;42d7   ; 144 - DE
	ret c			;42d9   ; sale de donde_se_ve si hay acarreo
	and a			;42da   ; mira si A es cero
	ld d,a			;42db
	ex af,af'			;42dc   ; recupera el A guardado
	ld e,a			;42dd
	ret			;42de   ; fin de donde_se_ve
no_se_ve_por_un_lado:		; Con acarreo
	pop bc			;42df   ; saca BC, que se guardo antes de llegar aqui
	ret			;42e0   ; fin de no_se_ve_por_un_lado

; ----------------------------------------------------------------------
; DATOS sitio_de_cada_estrella: Sesenta: columna y linea
;   0x42e1..0x4359  (120 bytes)
DATA_sitio_de_cada_estrella:
	defb 091h,070h,090h,082h,067h,075h,0c2h,040h,0cah,069h,07ch,07eh,03ah,006h,0d3h,027h	; 42e1  .p..gu.@.i|~:..'
	defb 088h,08bh,02ch,013h,085h,051h,046h,089h,0d3h,049h,073h,081h,02eh,031h,0abh,04ch	; 42f1  ..,..QF..Is..1.L
	defb 075h,074h,022h,02eh,09bh,00bh,0b1h,07ch,029h,02ch,07eh,01ah,084h,06fh,0c8h,07fh	; 4301  ut"....|),~..o..
	defb 09ah,06dh,056h,051h,03eh,05fh,024h,02bh,098h,00dh,063h,076h,045h,03ch,065h,002h	; 4311  .mVQ>_$+..cvE<e.
	defb 094h,08bh,082h,079h,098h,063h,05ch,053h,040h,025h,07ah,005h,072h,023h,098h,05fh	; 4321  ...y.c\S@%z.r#._
	defb 055h,041h,052h,02eh,0d8h,083h,07ch,023h,050h,025h,023h,07ah,037h,055h,089h,000h	; 4331  UAR...|#P%#z7U..
	defb 082h,065h,08fh,076h,02bh,054h,07dh,02fh,028h,04ah,070h,02ah,08dh,006h,023h,007h	; 4341  .e.v+T}/(Jp*..#.
	defb 0c8h,015h,0e2h,018h,0d1h,002h,0dch,009h	; 4351  ........

; ======================================================================
; CODIGO 0x4359..0x43a3  (74 bytes)
; ======================================================================


losetas_en_orden:		; Cada una, ella misma
	ld hl,0cb00h		;4359   ; que loseta se ve por cada una
	xor a			;435c   ; A a cero, y sin acarreo
losetas_en_orden_1:
	ld (hl),a			;435d   ; lo guarda en que loseta se ve por cada
	inc a			;435e
	inc hl			;435f   ; HL al byte siguiente de que loseta se ve por cada
	cp 039h		;4360   ; 0x39?
	jr nz,losetas_en_orden_1		;4362   ; no: atras, a 0x435D
	ret			;4364   ; fin de losetas_en_orden
pon_la_ficha_del_nivel:		; Con acarreo deja como estan los rodillos, las bolas de piedra y las macetas
	push af			;4365   ; guarda A y banderas: el bucle lo gasta
	ld hl,03f91h		;4366   ; el paso de la animacion
	ld de,03f92h		;4369   ; hacia donde va Mad Mix
	ld bc,0004ch		;436c   ; 76 bytes
	ld (hl),000h		;436f   ; 0, en el paso de la animacion
	ldir		;4371   ; copia el paso de la animacion en: hacia donde va Mad Mix
	ld hl,043adh		;4373   ; paso, cuerpo, pasos, y pie
	ld de,03f8ch		;4376   ; por donde hay paso
	ld bc,00005h		;4379   ; 5 bytes
	ldir		;437c   ; copia paso, cuerpo, pasos, y pie en: por donde hay paso
	ld a,(03e8ah)		;437e   ; el nivel
	ld hl,043a3h		;4381   ; dentro de los tres de su grupo
	add a,l			;4384   ; HL + A, sin tocar otros registros: dentro de los tres de su grupo
	ld l,a			;4385   ; L, ya sumado
	adc a,h			;4386   ; el acarreo pasa a H
	sub l			;4387   ; sin contar L dos veces
	ld h,a			;4388   ; H, ya sumado: HL listo
	ld a,(hl)			;4389   ; lee el byte que toca: el color del laberinto
	ld de,03e8fh		;438a   ; el color del laberinto
	ld hl,(067c2h)		;438d   ; las fichas de estos tres niveles
	ld bc,000fdh		;4390   ; 253: para sumarlo
	and a			;4393   ; mira si A es cero
	jr z,pon_la_ficha_del_nivel_2		;4394   ; si: adelante, a 0x439A
pon_la_ficha_del_nivel_1:
	add hl,bc			;4396   ; las fichas de estos tres niveles + 253
	dec a			;4397
	jr nz,pon_la_ficha_del_nivel_1		;4398   ; no: atras, a 0x4396
pon_la_ficha_del_nivel_2:
	pop af			;439a   ; A y banderas otra vez, como en 0x4365
	jr nc,pon_la_ficha_del_nivel_3		;439b   ; no: adelante, a 0x43A0
	ld bc,000a4h		;439d   ; 164 bytes
pon_la_ficha_del_nivel_3:
	ldir		;43a0   ; copia las fichas de estos tres niveles en: el color del laberinto
	ret			;43a2   ; fin de pon_la_ficha_del_nivel

; ----------------------------------------------------------------------
; DATOS laberinto_de_cada_nivel: Dentro de los tres de su grupo
;   0x43a3..0x43ac  (9 bytes)
DATA_laberinto_de_cada_nivel:
	defb 000h,001h,002h,000h,001h,002h,000h,001h,002h	; 43a3  .........

; ----------------------------------------------------------------------
; DATOS un_nivel_mas: Un decimo valor que no se usa
;   0x43ac..0x43ad  (1 bytes)
DATA_un_nivel_mas:
	defb 003h	; 43ac

; ----------------------------------------------------------------------
; DATOS mad_mix_al_empezar: Paso, cuerpo, pasos, y pie
;   0x43ad..0x43b2  (5 bytes)
DATA_mad_mix_al_empezar:
	defb 00ch,03ch,002h,000h,03ah	; 43ad

; ======================================================================
; CODIGO 0x43b2..0x4465  (179 bytes)
; ======================================================================


letrero_del_nivel:		; STAGE y su numero
	ld a,(03e8ah)		;43b2   ; el nivel
	add a,031h		;43b5   ; el nivel + 0x31
	ld (067bfh),a		;43b7
	call borra_la_pantalla		;43ba   ; los colores, en negro
	ld ix,067b6h		;43bd   ; Y el numero
	call escribe_los_textos		;43c1   ; columna, linea y texto, hasta un 0xFF
	jp espera_que_pulse		;43c4   ; que suelte y que apriete algo
espera_que_pulse:		; Que suelte y que apriete algo
	call espera_que_suelte		;43c7   ; todo
	jp espera_que_apriete		;43ca   ; fuego, una direccion o una tecla cualquiera
pinta_los_que_revientan:		; Seis a la vez, cada uno con su lista
	ld b,006h		;43cd   ; 6 vueltas
	ld ix,03fbah		;43cf   ; los que revientan
uno_que_revienta:		; Y al final sus puntos
	push bc			;43d3   ; guarda BC mientras llama a suma_puntos y donde_se_ve
	ld a,(ix+005h)		;43d4   ; su lista, byte alto; 0, libre
	and a			;43d7   ; es cero? (su lista, byte alto; 0, libre)
	jr z,uno_que_revienta_2		;43d8   ; si: adelante, a 0x440D
	ld l,(ix+004h)		;43da   ; por donde va su lista
	ld h,a			;43dd
	ld a,(hl)			;43de   ; lee el byte que toca
	and a			;43df   ; mira si A es cero
	jr nz,uno_que_revienta_1		;43e0   ; no: adelante, a 0x43EC: por donde va su lista
	ld (ix+005h),a		;43e2   ; guarda su lista, byte alto; 0, libre
	inc hl			;43e5   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;43e6   ; lee el byte que toca: A decenas
	call suma_puntos		;43e7   ; A decenas
	jr uno_que_revienta_2		;43ea   ; adelante, a 0x440D
uno_que_revienta_1:
	inc hl			;43ec   ; HL al byte siguiente, para la proxima
	ld (ix+004h),l		;43ed   ; guarda por donde va su lista
	ld (ix+005h),h		;43f0   ; guarda su lista, byte alto; 0, libre
	push af			;43f3   ; guarda A y banderas, que saldra en BC
	xor a			;43f4   ; A a cero, para de sitio del mundo a sitio de la ventana
	ld e,(ix+000h)		;43f5   ; la X del que revienta
	ld d,(ix+001h)		;43f8   ; la X, byte alto
	ld c,(ix+002h)		;43fb   ; la Y del que revienta
	ld b,(ix+003h)		;43fe   ; la Y, byte alto
	call donde_se_ve		;4401   ; de sitio del mundo a sitio de la ventana
	pop bc			;4404   ; BC, con lo que habia en A y banderas
	jr c,uno_que_revienta_2		;4405   ; si: adelante, a 0x440D
	ld c,001h		;4407
	ld a,b			;4409
	call apunta_una_figura		;440a   ; en la lista, por orden de fondo
uno_que_revienta_2:
	ld bc,00006h		;440d   ; 6: para sumarlo
	add ix,bc		;4410   ; IX, 6 mas: a lo que sigue
	pop bc			;4412   ; BC otra vez, como en 0x43D3
	djnz uno_que_revienta		;4413   ; repite desde 0x43D3, 6 vueltas: su lista, byte alto; 0, libre
	ret			;4415   ; fin de uno_que_revienta
revienta:		; El que esta en IX, con la lista A
	ld e,(ix+000h)		;4416   ; la X del que revienta
	ld d,(ix+001h)		;4419   ; la X, byte alto
	ld c,(ix+002h)		;441c   ; la Y del que revienta
	ld b,(ix+003h)		;441f   ; la Y, byte alto
	push ix		;4422   ; guarda IX: hace falta para otra cosa (seis, una por clase de bicho)
	add a,a			;4424   ; de doble en doble, hasta por 2
	ld hl,04465h		;4425   ; seis, una por clase de bicho
	add a,l			;4428   ; HL + A, sin tocar otros registros: seis, una por clase de bicho
	ld l,a			;4429   ; L, ya sumado
	adc a,h			;442a   ; el acarreo pasa a H
	sub l			;442b   ; sin contar L dos veces
	ld h,a			;442c   ; H, ya sumado: HL listo
	ld a,(hl)			;442d   ; lee el byte que toca
	inc hl			;442e   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;442f
	ld l,a			;4430
	ld a,006h		;4431
	ld ix,03fbah		;4433   ; los que revientan
busca_hueco_para_reventar:		; En seis
	ex af,af'			;4437   ; guarda A en el otro juego: su lista, byte alto; 0, libre
	ld a,(ix+005h)		;4438   ; su lista, byte alto; 0, libre
	and a			;443b   ; es cero? (su lista, byte alto; 0, libre)
	jr nz,busca_hueco_para_reventar_1		;443c   ; no: adelante, a 0x4457
	ld (ix+000h),e		;443e   ; guarda la X del que revienta
	ld (ix+001h),d		;4441   ; guarda la X, byte alto
	ld (ix+002h),c		;4444   ; guarda la Y del que revienta
	ld (ix+003h),b		;4447   ; guarda la Y, byte alto
	ld (ix+004h),l		;444a   ; guarda por donde va su lista
	ld (ix+005h),h		;444d   ; guarda su lista, byte alto; 0, libre
	ld a,008h		;4450   ; 8, para el sonido pedido
	ld (0a7ddh),a		;4452   ; guarda el sonido pedido
	jr busca_hueco_para_reventar_2		;4455   ; adelante, a 0x4462
busca_hueco_para_reventar_1:
	ex af,af'			;4457   ; recupera el A guardado
	push bc			;4458   ; guarda BC: hace falta para otra cosa
	ld bc,00006h		;4459   ; 6: para sumarlo
	add ix,bc		;445c   ; IX, 6 mas: a lo que sigue
	pop bc			;445e   ; BC otra vez, como en 0x4458
	dec a			;445f
	jr nz,busca_hueco_para_reventar		;4460   ; no: en seis
busca_hueco_para_reventar_2:
	pop ix		;4462   ; IX otra vez, como en 0x4422
	ret			;4464   ; fin de busca_hueco_para_reventar

; ----------------------------------------------------------------------
; DATOS listas_de_reventar: Seis, una por clase de bicho
;   0x4465..0x4471  (12 bytes)
DATA_listas_de_reventar:
	defb 071h,044h,07ah,044h,082h,044h,08bh,044h,094h,044h,071h,044h	; 4465  qDzD.D.D.DqD

; ----------------------------------------------------------------------
; DATOS reventones: Dibujo a dibujo, un cero y los puntos en decenas
;   0x4471..0x449d  (44 bytes)
DATA_reventones:
	defb 061h,061h,060h,060h,061h,062h,063h,000h,000h,060h,060h,0e0h,061h,062h,063h,000h	; 4471  aa``abc..``.abc.
	defb 000h,061h,061h,060h,060h,061h,062h,063h,000h,004h,061h,061h,060h,060h,061h,062h	; 4481  .aa``abc..aa``ab
	defb 063h,000h,008h,061h,061h,060h,060h,061h,062h,063h,000h,002h	; 4491  c..aa``abc..

; ======================================================================
; CODIGO 0x449d..0x450d  (112 bytes)
; ======================================================================


suma_puntos:		; A decenas; el marcador lleva un cero pintado detras
	push hl			;449d   ; guarda HL mientras llama a numero_a_letras y escribe_los_textos
	push de			;449e   ; guarda DE mientras llama a numero_a_letras y escribe_los_textos
	push bc			;449f   ; guarda BC mientras llama a numero_a_letras y escribe_los_textos
	exx			;44a0   ; cambia al otro juego de registros
	push de			;44a1   ; guarda DE mientras llama a numero_a_letras y escribe_los_textos
	push bc			;44a2   ; guarda BC mientras llama a numero_a_letras y escribe_los_textos
	exx			;44a3   ; vuelve a los de antes: los puntos
	push ix		;44a4   ; guarda IX mientras llama a numero_a_letras y escribe_los_textos
	ld e,a			;44a6
	ld d,000h		;44a7   ; D a cero: solo cuenta E
	ld hl,(03e87h)		;44a9   ; los puntos
	add hl,de			;44ac   ; los puntos + DE
	ld (03e87h),hl		;44ad   ; guarda los puntos
	ld a,h			;44b0   ; los puntos, byte alto, a A
	ld de,02710h		;44b1   ; 10000: para restarlo
	sbc hl,de		;44b4   ; los puntos - 10000: para restarlo
	add hl,de			;44b6   ; los puntos + 10000: para restarlo
	ld de,067afh		;44b7
	call numero_a_letras		;44ba   ; cinco cifras, por restas
	ld ix,067afh		;44bd
	ld b,018h		;44c1
	ld c,008h		;44c3
	ld ix,067ach		;44c5   ; seis cifras
	call escribe_los_textos		;44c9   ; columna, linea y texto, hasta un 0xFF
	pop ix		;44cc   ; IX otra vez, como en 0x44A4
	exx			;44ce   ; cambia al otro juego de registros
	pop bc			;44cf   ; BC otra vez, como en 0x44A2
	pop de			;44d0   ; DE otra vez, como en 0x44A1
	exx			;44d1   ; vuelve a los de antes
	pop bc			;44d2   ; BC otra vez, como en 0x449F
	pop de			;44d3   ; DE otra vez, como en 0x449E
	pop hl			;44d4   ; HL otra vez, como en 0x449D
	ret			;44d5   ; fin de suma_puntos
numero_a_letras:		; Cinco cifras, por restas
	push de			;44d6   ; guarda DE: hace falta para otra cosa (10)
	exx			;44d7   ; cambia al otro juego de registros: 10
	pop de			;44d8   ; DE otra vez: 10
	exx			;44d9   ; vuelve a los de antes: 10
	ld ix,0450dh		;44da   ; 10
	ld de,00000h		;44de
una_cifra:		; La potencia de diez de IX
	xor a			;44e1   ; A a cero, y sin acarreo
	ld c,(ix+000h)		;44e2   ; la potencia de diez
	ld b,(ix+001h)		;44e5   ; la potencia de diez, byte alto
	inc ix		;44e8   ; IX al byte siguiente
	inc ix		;44ea   ; IX al byte siguiente
una_cifra_1:
	inc a			;44ec
	sbc hl,bc		;44ed   ; HL - BC
	jr nc,una_cifra_1		;44ef   ; no: atras, a 0x44EC: en el texto
	dec a			;44f1
	call pon_una_cifra		;44f2   ; en el texto
	add hl,bc			;44f5   ; HL + BC
	ld a,b			;44f6   ; BC es cero? (en el texto)
	or c			;44f7   ; cero si los dos bytes de BC lo son
	cp 00ah		;44f8   ; 0x0A?
	jr nz,una_cifra		;44fa   ; no: la potencia de diez de IX
	ld a,l			;44fc
	call pon_una_cifra		;44fd   ; en el texto
	ret			;4500   ; fin de una_cifra
pon_una_cifra:		; En el texto
	push hl			;4501   ; guarda HL: hace falta para otra cosa
	exx			;4502   ; cambia al otro juego de registros
	push de			;4503   ; guarda DE, que saldra en HL
	exx			;4504   ; vuelve a los de antes
	pop hl			;4505   ; HL, con lo que habia en DE
	add hl,de			;4506   ; HL + DE
	add a,030h		;4507   ; A + 0x30
	ld (hl),a			;4509   ; lo guarda donde apunta HL
	pop hl			;450a   ; HL otra vez, como en 0x4501
	inc e			;450b
	ret			;450c   ; fin de pon_una_cifra

; ----------------------------------------------------------------------
; DATOS potencias_de_diez: 10.000, 1.000, 100 y 10
;   0x450d..0x4515  (8 bytes)
DATA_potencias_de_diez:
	defb 010h,027h,0e8h,003h,064h,000h,00ah,000h	; 450d  .'..d...

; ======================================================================
; CODIGO 0x4515..0x4619  (260 bytes)
; ======================================================================


mueve_los_fantasmas:		; Dos pasos por vuelta; con el poder, uno
	ld hl,04b85h		;4515   ; la cuenta de la animacion
	ld a,(hl)			;4518   ; lee la cuenta de la animacion
	inc (hl)			;4519   ; la cuenta de la animacion + 1
	and 006h		;451a   ; la cuenta de la animacion: solo los bits de 6
	rrca			;451c   ; la cuenta de la animacion: gira a la derecha
	ld hl,04b87h		;451d   ; cuatro pasos
	add a,l			;4520   ; HL + A, sin tocar otros registros: cuatro pasos
	ld l,a			;4521   ; L, ya sumado
	adc a,h			;4522   ; el acarreo pasa a H
	sub l			;4523   ; sin contar L dos veces
	ld h,a			;4524   ; H, ya sumado: HL listo
	ld a,(hl)			;4525   ; lee el byte que toca: el paso de los pies
	ld (04b86h),a		;4526   ; guarda el paso de los pies
	ld a,003h		;4529   ; 3, para que clase de bicho se mira
	ld (03fb9h),a		;452b   ; guarda que clase de bicho se mira
	ld ix,03e9dh		;452e   ; los fantasmas
	ld a,(03e9ch)		;4532   ; cuantos fantasmas
	and a			;4535   ; es cero? (cuantos fantasmas)
	ret z			;4536   ; sale de mueve_los_fantasmas si es cero: cuantos fantasmas
	ld b,a			;4537
un_fantasma:		; Se mueve, mira si toca, y se pinta en dos partes
	push bc			;4538   ; guarda BC: se saca mas adelante, en otra parte
	ld a,(03fa5h)		;4539   ; lo que queda de poder
	and a			;453c   ; es cero? (lo que queda de poder)
	ld a,002h		;453d   ; dos pasos
	jr z,un_fantasma_1		;453f   ; con poder, un paso
	ld a,001h		;4541
un_fantasma_1:
	call mueve_un_bicho		;4543   ; lo que le falta por salir, o un paso
	jp c,fantasma_siguiente		;4546   ; si: fantasma siguiente
	jr nz,un_fantasma_2		;4549   ; no: adelante, a 0x4559: de sitio del mundo a sitio de la ventana
	ld a,(04b85h)		;454b   ; la cuenta de la animacion
	and 00fh		;454e   ; la cuenta de la animacion: solo los bits de 0x0F
	ld hl,04637h		;4550   ; balanceo del fantasma
	add a,l			;4553   ; HL + A, sin tocar otros registros: balanceo del fantasma
	ld l,a			;4554   ; L, ya sumado
	adc a,h			;4555   ; el acarreo pasa a H
	sub l			;4556   ; sin contar L dos veces
	ld h,a			;4557   ; H, ya sumado: HL listo
	ld a,(hl)			;4558   ; lee el byte que toca
un_fantasma_2:
	push bc			;4559   ; guarda BC mientras llama a donde_se_ve
	push de			;455a   ; guarda DE, que saldra en HL
	call donde_se_ve		;455b   ; de sitio del mundo a sitio de la ventana
	pop hl			;455e   ; HL, con lo que habia en DE
	pop bc			;455f   ; BC otra vez: mad Mix y ese sitio, con acarreo
	jr c,fantasma_siguiente		;4560   ; si: fantasma siguiente
	push de			;4562   ; guarda DE mientras llama a se_tocan y toca_a_uno_malo
	ex de,hl			;4563   ; HL pasa a DE, y al reves
	call se_tocan		;4564   ; mad Mix y ese sitio, con acarreo
	ld c,a			;4567
	jr nc,un_fantasma_3		;4568   ; no: adelante, a 0x4579: hacia donde va
	ld a,(03f93h)		;456a   ; la altura de Mad Mix
	neg		;456d   ; la altura de Mad Mix, con el signo cambiado
	cp 008h		;456f   ; la altura de Mad Mix: 8?
	jr nc,un_fantasma_3		;4571   ; no: adelante, a 0x4579: hacia donde va
	ld a,001h		;4573
	ex af,af'			;4575   ; guarda A en el otro juego: con el poder es el quien revienta
	call toca_a_uno_malo		;4576   ; con el poder es el quien revienta
un_fantasma_3:
	pop de			;4579   ; DE otra vez: hacia donde va
	ld a,(ix+006h)		;457a   ; hacia donde va
	ld b,a			;457d   ; hacia donde va, a B
	and 006h		;457e   ; hacia donde va: solo los bits de 6
	ld hl,04619h		;4580   ; de frente, de espaldas y asustado
	jr nz,un_fantasma_4		;4583   ; no: adelante, a 0x4588
	ld hl,0461eh		;4585
un_fantasma_4:
	ld a,b			;4588   ; hacia donde va, a A
	and 00ah		;4589   ; hacia donde va: solo los bits de 0x0A
	ld b,000h		;458b
	jr z,un_fantasma_5		;458d   ; si: adelante, a 0x4591: lo que le queda de aplastado
	ld b,080h		;458f
un_fantasma_5:
	ld a,(ix+005h)		;4591   ; lo que le queda de aplastado
	and a			;4594   ; es cero? (lo que le queda de aplastado)
	jr z,pinta_el_fantasma		;4595   ; si: de frente o de espaldas
	push de			;4597   ; guarda DE mientras llama a apunta_una_figura
	ld c,002h		;4598
	ld d,c			;459a
	ld a,0ffh		;459b
	call apunta_una_figura		;459d   ; en la lista, por orden de fondo
	pop de			;45a0   ; DE otra vez, como en 0x4597
	ld a,d			;45a1
	add a,00ch		;45a2   ; A + 0x0C
	ld d,a			;45a4
	ld a,0ceh		;45a5
	xor b			;45a7
	call apunta_otra_parte		;45a8   ; de la misma figura
	jr fantasma_siguiente		;45ab   ; fantasma siguiente
pinta_el_fantasma:		; De frente o de espaldas
	ld a,(03fa5h)		;45ad   ; lo que queda de poder
	and a			;45b0   ; es cero? (lo que queda de poder)
	jr nz,fantasma_asustado		;45b1   ; no: encogido
	ld a,(hl)			;45b3   ; lee el byte que toca
	cp 0ffh		;45b4   ; es 0xFF?
	jr z,pinta_el_fantasma_1		;45b6   ; si: adelante, a 0x45C0: el paso de los pies
	xor b			;45b8
	push hl			;45b9   ; guarda HL mientras llama a apunta_una_figura
	ld c,002h		;45ba
	call apunta_una_figura		;45bc   ; en la lista, por orden de fondo
	pop hl			;45bf   ; HL otra vez, como en 0x45B9
pinta_el_fantasma_1:
	inc hl			;45c0   ; HL al byte siguiente, para la proxima
	ld a,d			;45c1
	add a,010h		;45c2   ; A + 0x10
	ld d,a			;45c4
	ld a,(04b86h)		;45c5   ; el paso de los pies
	add a,l			;45c8   ; HL + A, sin tocar otros registros
	ld l,a			;45c9   ; L, ya sumado
	adc a,h			;45ca   ; el acarreo pasa a H
	sub l			;45cb   ; sin contar L dos veces
	ld h,a			;45cc   ; H, ya sumado: HL listo
	ld a,(hl)			;45cd   ; lee el byte que toca
	xor b			;45ce
	call apunta_otra_parte		;45cf   ; de la misma figura
fantasma_siguiente:		; Fantasma siguiente
	ld bc,00008h		;45d2   ; 8: para sumarlo
	add ix,bc		;45d5   ; IX, 8 mas: a lo que sigue
	pop bc			;45d7   ; saca BC, que se guardo antes de llegar aqui
	dec b			;45d8
	jp nz,un_fantasma		;45d9   ; no: se mueve, mira si toca, y se pinta en dos partes
	ret			;45dc   ; fin de fantasma_siguiente
fantasma_asustado:		; Encogido
	push bc			;45dd   ; guarda BC: hace falta para otra cosa (lo que dura el poder en este nivel)
	cp 006h		;45de   ; 6?
	jr c,fantasma_asustado_1		;45e0   ; si: adelante, a 0x45F0
	ld b,a			;45e2
	ld a,(03e99h)		;45e3   ; lo que dura el poder en este nivel
	sub 006h		;45e6   ; lo que dura el poder en este nivel - 6
	cp b			;45e8   ; lo que dura el poder en este nivel, contra B
	ld bc,00014h		;45e9   ; 20: para sumarlo
	ld a,0f0h		;45ec
	jr nc,fantasma_asustado_2		;45ee   ; no: adelante, a 0x45F5: la X del bicho
fantasma_asustado_1:
	ld bc,0000ah		;45f0   ; 10: para sumarlo
	ld a,0f2h		;45f3
fantasma_asustado_2:
	add hl,bc			;45f5   ; HL + 10
	add a,d			;45f6
	ld d,a			;45f7
	ld a,(ix+000h)		;45f8   ; la X del bicho
	pop bc			;45fb   ; BC otra vez, como en 0x45DD
	bit 7,b		;45fc   ; bit 7 de B?
	jr z,fantasma_asustado_3		;45fe   ; no: adelante, a 0x4602
	xor 001h		;4600   ; la X del bicho, con los bits de 1 del reves
fantasma_asustado_3:
	and 003h		;4602   ; la X del bicho: solo los bits de 3
	inc hl			;4604   ; HL al byte siguiente, para la proxima
	ld c,a			;4605   ; la X del bicho, a C
	ld a,d			;4606
	add a,012h		;4607   ; A + 0x12
	ld d,a			;4609
	ld a,c			;460a   ; la X del bicho, a A
	add a,l			;460b   ; HL + A, sin tocar otros registros
	ld l,a			;460c   ; L, ya sumado
	adc a,h			;460d   ; el acarreo pasa a H
	sub l			;460e   ; sin contar L dos veces
	ld h,a			;460f   ; H, ya sumado: HL listo
	ld a,(hl)			;4610   ; lee el byte que toca
	xor b			;4611
	ld c,001h		;4612
	call apunta_una_figura		;4614   ; en la lista, por orden de fondo
	jr fantasma_siguiente		;4617   ; fantasma siguiente

; ----------------------------------------------------------------------
; DATOS dibujos_del_fantasma: De frente, de espaldas y asustado
;   0x4619..0x4637  (30 bytes)
DATA_dibujos_del_fantasma:
	defb 03eh,040h,041h,042h,041h,03fh,043h,044h,045h,044h,0ffh,04ch,04ch,04ch,04ch,0ffh	; 4619  >@ABA?CDED.LLLL.
	defb 04dh,04dh,04dh,04ch,0ffh,046h,047h,048h,047h,0ffh,049h,04ah,04bh,04ah	; 4629  MMML.FGHG.IJKJ

; ----------------------------------------------------------------------
; DATOS balanceo_del_fantasma: Balanceo del fantasma
;   0x4637..0x4647  (16 bytes)
DATA_balanceo_del_fantasma:
	defb 003h,005h,006h,005h,003h,001h,000h,001h,003h,005h,006h,005h,003h,001h,000h,001h	; 4637  ................

; ======================================================================
; CODIGO 0x4647..0x4766  (287 bytes)
; ======================================================================


mueve_los_vampiros:		; Los que plantan bolas malas
	ld a,001h		;4647   ; 1, para que clase de bicho se mira
	ld (03fb9h),a		;4649   ; guarda que clase de bicho se mira
	ld ix,03ebeh		;464c   ; los vampiros
	ld a,(03ebdh)		;4650   ; cuantos vampiros
	and a			;4653   ; es cero? (cuantos vampiros)
	ret z			;4654   ; sale de mueve_los_vampiros si es cero: cuantos vampiros
	ld b,a			;4655
un_vampiro:		; Mientras planta no anda
	push bc			;4656   ; guarda BC: se saca mas adelante, en otra parte
	ld a,(ix+004h)		;4657   ; si esta dejando o enterrando una bola
	and a			;465a   ; es cero? (si esta dejando o enterrando una bola)
	ld a,002h		;465b
	jr z,un_vampiro_1		;465d   ; si: adelante, a 0x4660: lo que le falta por salir, o un paso
	xor a			;465f   ; A a cero, para lo que le falta por salir, o un paso
un_vampiro_1:
	call mueve_un_bicho		;4660   ; lo que le falta por salir, o un paso
	call crece_la_bola_mala		;4663   ; un dibujo cada ocho vueltas
	jp c,vampiro_siguiente		;4666   ; si: vampiro siguiente
	jr nz,un_vampiro_2		;4669   ; no: adelante, a 0x4679
	ld a,(04b85h)		;466b   ; la cuenta de la animacion
	and 00fh		;466e   ; la cuenta de la animacion: solo los bits de 0x0F
	ld hl,04778h		;4670   ; balanceo del vampiro
	add a,l			;4673   ; HL + A, sin tocar otros registros: balanceo del vampiro
	ld l,a			;4674   ; L, ya sumado
	adc a,h			;4675   ; el acarreo pasa a H
	sub l			;4676   ; sin contar L dos veces
	ld h,a			;4677   ; H, ya sumado: HL listo
	ld a,(hl)			;4678   ; lee el byte que toca
un_vampiro_2:
	exx			;4679   ; cambia al otro juego de registros
	ld c,a			;467a
	exx			;467b   ; vuelve a los de antes: de sitio del mundo a sitio de la ventana
	push bc			;467c   ; guarda BC mientras llama a donde_se_ve
	push de			;467d   ; guarda DE, que saldra en HL
	call donde_se_ve		;467e   ; de sitio del mundo a sitio de la ventana
	pop hl			;4681   ; HL, con lo que habia en DE
	pop bc			;4682   ; BC otra vez: en suelo ya comido, y al azar
	jp c,vampiro_siguiente		;4683   ; si: vampiro siguiente
	push de			;4686   ; guarda DE mientras llama a mira_si_planta y se_tocan
	ex de,hl			;4687   ; HL pasa a DE, y al reves
	call mira_si_planta		;4688   ; en suelo ya comido, y al azar
	call se_tocan		;468b   ; mad Mix y ese sitio, con acarreo
	ld c,a			;468e
	jr nc,un_vampiro_3		;468f   ; no: adelante, a 0x46A0: hacia donde va
	ld a,(03f93h)		;4691   ; la altura de Mad Mix
	neg		;4694   ; la altura de Mad Mix, con el signo cambiado
	cp 008h		;4696   ; la altura de Mad Mix: 8?
	jr nc,un_vampiro_3		;4698   ; no: adelante, a 0x46A0: hacia donde va
	ld a,002h		;469a
	ex af,af'			;469c   ; guarda A en el otro juego: con el poder es el quien revienta
	call toca_a_uno_malo		;469d   ; con el poder es el quien revienta
un_vampiro_3:
	pop de			;46a0   ; DE otra vez: hacia donde va
	ld a,(ix+006h)		;46a1   ; hacia donde va
	ld b,a			;46a4   ; hacia donde va, a B
	and 006h		;46a5   ; hacia donde va: solo los bits de 6
	ld hl,0476eh		;46a7   ; de frente y de espaldas
	jr nz,un_vampiro_4		;46aa   ; no: adelante, a 0x46AF
	ld hl,04773h		;46ac
un_vampiro_4:
	ld a,b			;46af   ; hacia donde va, a A
	and 00ah		;46b0   ; hacia donde va: solo los bits de 0x0A
	ld b,000h		;46b2
	jr z,un_vampiro_5		;46b4   ; si: adelante, a 0x46B8: lo que le queda de aplastado
	ld b,080h		;46b6
un_vampiro_5:
	ld a,(ix+005h)		;46b8   ; lo que le queda de aplastado
	and a			;46bb   ; es cero? (lo que le queda de aplastado)
	jr z,pinta_al_vampiro		;46bc   ; si: la capa y la cabeza
	push de			;46be   ; guarda DE mientras llama a apunta_una_figura
	ld c,003h		;46bf
	ld d,c			;46c1
	ld a,0ffh		;46c2
	call apunta_una_figura		;46c4   ; en la lista, por orden de fondo
	pop de			;46c7   ; DE otra vez, como en 0x46BE
	ld a,e			;46c8
	sub 004h		;46c9   ; A - 4
	ld e,a			;46cb
	ld a,d			;46cc
	add a,007h		;46cd   ; A + 7
	ld d,a			;46cf
	ld a,03ah		;46d0
	call apunta_otra_parte		;46d2   ; de la misma figura
	ld a,e			;46d5
	add a,010h		;46d6   ; A + 0x10
	ld e,a			;46d8
	ld a,03bh		;46d9
	call apunta_otra_parte		;46db   ; de la misma figura
	jr vampiro_siguiente		;46de   ; vampiro siguiente
pinta_al_vampiro:		; La capa y la cabeza
	ld a,(ix+007h)		;46e0   ; lo que le falta para salir del pozo
	and a			;46e3   ; es cero? (lo que le falta para salir del pozo)
	ld c,003h		;46e4
	jr z,pinta_al_vampiro_1		;46e6   ; si: adelante, a 0x46E9: en la lista, por orden de fondo
	dec c			;46e8
pinta_al_vampiro_1:
	ld a,(hl)			;46e9   ; lee el byte que toca
	xor b			;46ea
	push hl			;46eb   ; guarda HL mientras llama a apunta_una_figura y apunta_otra_parte
	call apunta_una_figura		;46ec   ; en la lista, por orden de fondo
	push de			;46ef   ; guarda DE mientras llama a apunta_otra_parte
	ld a,d			;46f0
	exx			;46f1   ; cambia al otro juego de registros
	sub c			;46f2
	exx			;46f3   ; vuelve a los de antes: lo que le falta para salir del pozo
	add a,014h		;46f4   ; A + 0x14
	ld d,a			;46f6
	ld a,(ix+007h)		;46f7   ; lo que le falta para salir del pozo
	and a			;46fa   ; es cero? (lo que le falta para salir del pozo)
	ld a,014h		;46fb
	call z,apunta_otra_parte		;46fd   ; de la misma figura
	pop de			;4700   ; DE otra vez, como en 0x46EF
	pop hl			;4701   ; HL otra vez, como en 0x46EB
	inc hl			;4702   ; HL al byte siguiente, para la proxima
	ld a,d			;4703
	add a,010h		;4704   ; A + 0x10
	ld d,a			;4706
	ld a,(04b86h)		;4707   ; el paso de los pies
	add a,l			;470a   ; HL + A, sin tocar otros registros
	ld l,a			;470b   ; L, ya sumado
	adc a,h			;470c   ; el acarreo pasa a H
	sub l			;470d   ; sin contar L dos veces
	ld h,a			;470e   ; H, ya sumado: HL listo
	ld a,(hl)			;470f   ; lee el byte que toca
	xor b			;4710
	call apunta_otra_parte		;4711   ; de la misma figura
vampiro_siguiente:		; Vampiro siguiente
	ld bc,00008h		;4714   ; 8: para sumarlo
	add ix,bc		;4717   ; IX, 8 mas: a lo que sigue
	pop bc			;4719   ; saca BC, que se guardo antes de llegar aqui
	dec b			;471a
	jp nz,un_vampiro		;471b   ; no: mientras planta no anda
	ret			;471e   ; fin de vampiro_siguiente
crece_la_bola_mala:		; Un dibujo cada ocho vueltas
	push af			;471f   ; guarda A y banderas mientras llama a casilla_del_sitio
	ld a,(ix+004h)		;4720   ; si esta dejando o enterrando una bola
	and a			;4723   ; es cero? (si esta dejando o enterrando una bola)
	jr z,crece_la_bola_mala_1		;4724   ; si: adelante, a 0x4745
	ld a,(04b85h)		;4726   ; la cuenta de la animacion
	and 007h		;4729   ; la cuenta de la animacion: solo los bits de 7
	jr nz,crece_la_bola_mala_1		;472b   ; no: adelante, a 0x4745
	dec (ix+004h)		;472d   ; si esta dejando o enterrando una bola, uno menos
	jr z,crece_la_bola_mala_1		;4730   ; si: adelante, a 0x4745
	call casilla_del_sitio		;4732   ; HL, la de DE, BC
	push de			;4735   ; guarda DE: hace falta para otra cosa (si esta dejando o enterrando una bola)
	ex de,hl			;4736   ; HL pasa a DE: HL, la de DE, BC
	ld a,(ix+004h)		;4737   ; si esta dejando o enterrando una bola
	ld hl,04766h		;473a   ; la misma ocho veces
	add a,l			;473d   ; HL + A, sin tocar otros registros: la misma ocho veces
	ld l,a			;473e   ; L, ya sumado
	adc a,h			;473f   ; el acarreo pasa a H
	sub l			;4740   ; sin contar L dos veces
	ld h,a			;4741   ; H, ya sumado: HL listo
	ldi		;4742   ; la loseta de ese paso, en su sitio
	pop de			;4744   ; DE otra vez, como en 0x4735
crece_la_bola_mala_1:
	pop af			;4745   ; A y banderas otra vez, como en 0x471F
	ret			;4746   ; fin de crece_la_bola_mala
mira_si_planta:		; En suelo ya comido, y al azar
	ld a,(ix+004h)		;4747   ; si esta dejando o enterrando una bola
	and a			;474a   ; es cero? (si esta dejando o enterrando una bola)
	ret nz			;474b   ; sale de mira_si_planta si no es cero: si esta dejando o enterrando una bola
	ld a,c			;474c
	or e			;474d
	and 00fh		;474e   ; A: solo los bits de 0x0F
	cp 008h		;4750   ; 8?
	ret nz			;4752   ; sale de mira_si_planta si no es igual
	ld a,(03e9bh)		;4753   ; cada cuanto plantan o entierran
	ld l,a			;4756   ; cada cuanto plantan o entierran, a L
	ld a,r		;4757   ; un numero al azar: el registro R
	and l			;4759   ; un numero al azar, solo lo comun con cada cuanto plantan o entierran
	ret nz			;475a   ; sale de mira_si_planta si no es cero
	call casilla_del_sitio		;475b   ; HL, la de DE, BC
	ld a,(hl)			;475e   ; lee el byte que toca: solo si no hay nada en el suelo
	and a			;475f   ; solo si no hay nada en el suelo
	ret nz			;4760   ; sale de mira_si_planta si no es cero: solo si no hay nada en el suelo
	ld (ix+004h),005h		;4761   ; si esta dejando o enterrando una bola: 5
	ret			;4765   ; fin de mira_si_planta

; ----------------------------------------------------------------------
; DATOS losetas_de_la_bola_mala: La misma ocho veces
;   0x4766..0x476e  (8 bytes)
DATA_losetas_de_la_bola_mala:
	defb 021h,021h,021h,021h,021h,021h,021h,021h	; 4766  !!!!!!!!

; ----------------------------------------------------------------------
; DATOS dibujos_del_vampiro: De frente y de espaldas
;   0x476e..0x4778  (10 bytes)
DATA_dibujos_del_vampiro:
	defb 038h,032h,033h,034h,033h,039h,035h,036h,037h,036h	; 476e  8234395676

; ----------------------------------------------------------------------
; DATOS balanceo_del_vampiro: Balanceo del vampiro
;   0x4778..0x4788  (16 bytes)
DATA_balanceo_del_vampiro:
	defb 001h,003h,004h,004h,004h,003h,001h,0feh,0fbh,0f9h,0f8h,0f8h,0f8h,0f9h,0fbh,0feh	; 4778  ................

; ======================================================================
; CODIGO 0x4788..0x4876  (238 bytes)
; ======================================================================


mueve_las_calaveras:		; Las que empujan
	ld a,002h		;4788   ; 2, para que clase de bicho se mira
	ld (03fb9h),a		;478a   ; guarda que clase de bicho se mira
	ld ix,03edfh		;478d   ; las calaveras
	ld a,(03edeh)		;4791   ; cuantas calaveras
	and a			;4794   ; es cero? (cuantas calaveras)
	ret z			;4795   ; sale de mueve_las_calaveras si es cero: cuantas calaveras
	ld b,a			;4796
una_calavera:		; No mata: empuja y hace saltar
	push bc			;4797   ; guarda BC: se saca mas adelante, en otra parte
	ld a,002h		;4798
	exx			;479a   ; cambia al otro juego de registros: lo que le falta por salir, o un paso
	ld h,002h		;479b
	exx			;479d   ; vuelve a los de antes: lo que le falta por salir, o un paso
	call mueve_un_bicho		;479e   ; lo que le falta por salir, o un paso
	jp c,calavera_siguiente		;47a1   ; si: calavera siguiente
	jr nz,una_calavera_1		;47a4   ; no: adelante, a 0x47B5: de sitio del mundo a sitio de la ventana
	ld a,(04b85h)		;47a6   ; la cuenta de la animacion
	rrca			;47a9   ; entre 2: la cuenta de la animacion
	and 003h		;47aa   ; la cuenta de la animacion: solo los bits de 3
	ld hl,04886h		;47ac   ; balanceo de la calavera
	add a,l			;47af   ; HL + A, sin tocar otros registros: balanceo de la calavera
	ld l,a			;47b0   ; L, ya sumado
	adc a,h			;47b1   ; el acarreo pasa a H
	sub l			;47b2   ; sin contar L dos veces
	ld h,a			;47b3   ; H, ya sumado: HL listo
	ld a,(hl)			;47b4   ; lee el byte que toca
una_calavera_1:
	push bc			;47b5   ; guarda BC mientras llama a donde_se_ve
	push de			;47b6   ; guarda DE, que saldra en HL
	call donde_se_ve		;47b7   ; de sitio del mundo a sitio de la ventana
	pop hl			;47ba   ; HL, con lo que habia en DE
	pop bc			;47bb   ; BC otra vez: mad Mix y ese sitio, con acarreo
	jp c,calavera_siguiente		;47bc   ; si: calavera siguiente
	push de			;47bf   ; guarda DE: se saca mas adelante, en otra parte
	ex de,hl			;47c0   ; HL pasa a DE, y al reves
	call se_tocan		;47c1   ; mad Mix y ese sitio, con acarreo
	ld c,a			;47c4
	jr nc,pinta_la_calavera		;47c5   ; no: las dos partes, abriendo la boca
	ld a,(03f93h)		;47c7   ; la altura de Mad Mix
	neg		;47ca   ; la altura de Mad Mix, con el signo cambiado
	cp 008h		;47cc   ; la altura de Mad Mix: 8?
	jr nc,pinta_la_calavera		;47ce   ; no: las dos partes, abriendo la boca
	ld a,(03fa5h)		;47d0   ; lo que queda de poder
	and a			;47d3   ; es cero? (lo que queda de poder)
	jr z,empuja_la_calavera		;47d4   ; si: catorce vueltas en su direccion
	ld a,003h		;47d6
	ex af,af'			;47d8   ; guarda A en el otro juego: revienta, y volvera a salir de uno de los dos
	call devuelve_al_pozo		;47d9   ; revienta, y volvera a salir de uno de los dos
	jr pinta_la_calavera		;47dc   ; las dos partes, abriendo la boca
empuja_la_calavera:		; Catorce vueltas en su direccion
	ld hl,03fb1h		;47de   ; lo que queda del empujon de la calavera
	ld a,(hl)			;47e1   ; lee lo que queda del empujon de la calavera
	and a			;47e2   ; mira si A es cero
	jr nz,pinta_la_calavera		;47e3   ; no: las dos partes, abriendo la boca
	ld (hl),00fh		;47e5   ; quince vueltas de empujon
	ld a,(ix+006h)		;47e7   ; hacia donde va
	ld (03f99h),a		;47ea   ; guarda hacia donde lo empujan
	ld a,00eh		;47ed   ; 0x0E, para cuantas vueltas lo empujan
	ld (03f9ah),a		;47ef   ; guarda cuantas vueltas lo empujan
	ld a,00bh		;47f2   ; el golpe
	ld (0a7ddh),a		;47f4   ; guarda el sonido pedido
	ld a,(03fa2h)		;47f7   ; si esta en el aire
	and a			;47fa   ; es cero? (si esta en el aire)
	jr nz,pinta_la_calavera		;47fb   ; no: las dos partes, abriendo la boca
	ld hl,03ddah		;47fd   ; y un salto, si no iba ya por el aire
	ld (03fa1h),hl		;4800   ; guarda por donde va el salto
pinta_la_calavera:		; Las dos partes, abriendo la boca
	pop de			;4803   ; saca DE, que se guardo antes de llegar aqui
	ld a,d			;4804
	add a,008h		;4805   ; A + 8
	ld d,a			;4807
	ld a,(ix+006h)		;4808   ; hacia donde va
	ld b,a			;480b   ; hacia donde va, a B
	and 006h		;480c   ; hacia donde va: solo los bits de 6
	ld hl,0488ah		;480e   ; de frente y de espaldas
	jr nz,pinta_la_calavera_1		;4811   ; no: adelante, a 0x4816
	ld hl,0488fh		;4813
pinta_la_calavera_1:
	ld a,b			;4816   ; hacia donde va, a A
	and 00ah		;4817   ; hacia donde va: solo los bits de 0x0A
	ld b,000h		;4819
	jr z,pinta_la_calavera_2		;481b   ; si: adelante, a 0x481F: lo que le queda de aplastado
	ld b,080h		;481d
pinta_la_calavera_2:
	ld a,(ix+005h)		;481f   ; lo que le queda de aplastado
	and a			;4822   ; es cero? (lo que le queda de aplastado)
	jr z,pinta_la_calavera_3		;4823   ; si: adelante, a 0x483B: en la lista, por orden de fondo
	push de			;4825   ; guarda DE mientras llama a apunta_una_figura
	ld c,002h		;4826
	ld d,c			;4828
	ld a,0ffh		;4829
	call apunta_una_figura		;482b   ; en la lista, por orden de fondo
	pop de			;482e   ; DE otra vez, como en 0x4825
	ld a,d			;482f
	add a,002h		;4830   ; A + 2
	ld d,a			;4832
	ld a,0d7h		;4833
	xor b			;4835
	call apunta_otra_parte		;4836   ; de la misma figura
	jr calavera_siguiente		;4839   ; calavera siguiente
pinta_la_calavera_3:
	ld a,(hl)			;483b   ; lee el byte que toca
	xor b			;483c
	push hl			;483d   ; guarda HL mientras llama a apunta_una_figura
	ld c,002h		;483e
	call apunta_una_figura		;4840   ; en la lista, por orden de fondo
	pop hl			;4843   ; HL otra vez, como en 0x483D
	inc hl			;4844   ; HL al byte siguiente, para la proxima
	ld a,d			;4845
	add a,008h		;4846   ; A + 8
	ld d,a			;4848
	ld a,(04b86h)		;4849   ; el paso de los pies
	add a,l			;484c   ; HL + A, sin tocar otros registros
	ld l,a			;484d   ; L, ya sumado
	adc a,h			;484e   ; el acarreo pasa a H
	sub l			;484f   ; sin contar L dos veces
	ld h,a			;4850   ; H, ya sumado: HL listo
	ld a,(hl)			;4851   ; lee el byte que toca
	xor b			;4852
	call apunta_otra_parte		;4853   ; de la misma figura
calavera_siguiente:		; Calavera siguiente
	ld bc,00008h		;4856   ; 8: para sumarlo
	add ix,bc		;4859   ; IX, 8 mas: a lo que sigue
	pop bc			;485b   ; saca BC, que se guardo antes de llegar aqui
	dec b			;485c
	jp nz,una_calavera		;485d   ; no: no mata
	ld hl,03fb1h		;4860   ; lo que queda del empujon de la calavera
	ld a,(hl)			;4863   ; lee lo que queda del empujon de la calavera
	and a			;4864   ; mira si A es cero
	ret z			;4865   ; sale de calavera_siguiente si es cero
	dec (hl)			;4866   ; lo que queda del empujon de la calavera - 1
	xor 00fh		;4867   ; A, con los bits de 0x0F del reves
	ld hl,04876h		;4869   ; pasos por vuelta
	add a,l			;486c   ; HL + A, sin tocar otros registros: pasos por vuelta
	ld l,a			;486d   ; L, ya sumado
	adc a,h			;486e   ; el acarreo pasa a H
	sub l			;486f   ; sin contar L dos veces
	ld h,a			;4870   ; H, ya sumado: HL listo
	ld a,(hl)			;4871   ; lee el byte que toca: los pasos de esta vuelta
	ld (03f8eh),a		;4872   ; guarda los pasos de esta vuelta
	ret			;4875   ; fin de calavera_siguiente

; ----------------------------------------------------------------------
; DATOS fuerza_del_empujon: Pasos por vuelta
;   0x4876..0x4886  (16 bytes)
DATA_fuerza_del_empujon:
	defb 008h,008h,006h,006h,006h,004h,004h,004h,004h,002h,004h,002h,004h,002h,002h,002h	; 4876  ................

; ----------------------------------------------------------------------
; DATOS balanceo_de_la_calavera: Balanceo de la calavera
;   0x4886..0x488a  (4 bytes)
DATA_balanceo_de_la_calavera:
	defb 0fbh,0fch,0fdh,0fch	; 4886

; ----------------------------------------------------------------------
; DATOS dibujos_de_la_calavera: De frente y de espaldas
;   0x488a..0x4894  (10 bytes)
DATA_dibujos_de_la_calavera:
	defb 04fh,051h,052h,053h,052h,050h,054h,055h,056h,055h	; 488a  OQRSRPTUVU

; ======================================================================
; CODIGO 0x4894..0x49be  (298 bytes)
; ======================================================================


mueve_los_monstruos:		; Los que entierran bolas a pisotones
	ld a,000h		;4894   ; 0, para que clase de bicho se mira
	ld (03fb9h),a		;4896   ; guarda que clase de bicho se mira
	ld ix,03f19h		;4899   ; los monstruos
	ld a,(03f18h)		;489d   ; cuantos monstruos
	and a			;48a0   ; es cero? (cuantos monstruos)
	ret z			;48a1   ; sale de mueve_los_monstruos si es cero: cuantos monstruos
	ld b,a			;48a2
un_monstruo:		; Anda a saltos
	push bc			;48a3   ; guarda BC mientras llama a mueve_un_bicho y entierra_la_bola
	ld a,(ix+004h)		;48a4   ; si esta dejando o enterrando una bola
	and a			;48a7   ; es cero? (si esta dejando o enterrando una bola)
	ld a,002h		;48a8
	jr z,un_monstruo_1		;48aa   ; si: adelante, a 0x48AD: lo que le falta por salir, o un paso
	xor a			;48ac   ; A a cero, para lo que le falta por salir, o un paso
un_monstruo_1:
	exx			;48ad   ; cambia al otro juego de registros: lo que le falta por salir, o un paso
	ld h,000h		;48ae
	exx			;48b0   ; vuelve a los de antes: lo que le falta por salir, o un paso
	call mueve_un_bicho		;48b1   ; lo que le falta por salir, o un paso
	call entierra_la_bola		;48b4   ; cae encima, y se hunde
	jp c,monstruo_siguiente		;48b7   ; si: monstruo siguiente
	jr nz,un_monstruo_6		;48ba   ; no: adelante, a 0x48E4
	ld a,(ix+008h)		;48bc   ; el salto por encima del rodillo
	and a			;48bf   ; es cero? (el salto por encima del rodillo)
	jr z,un_monstruo_3		;48c0   ; si: adelante, a 0x48D6: la cuenta de la animacion
	dec a			;48c2
	ld (ix+008h),a		;48c3   ; guarda el salto por encima del rodillo
	jr nz,un_monstruo_2		;48c6   ; no: adelante, a 0x48CD: la altura en cada paso
	ld (04b85h),a		;48c8   ; guarda la cuenta de la animacion
	jr un_monstruo_4		;48cb   ; adelante, a 0x48D9: la altura en cada paso
un_monstruo_2:
	ld l,a			;48cd
	ld a,008h		;48ce   ; 8 menos L
	sub l			;48d0   ; 8 menos L - L
	ld hl,049d6h		;48d1   ; la altura en cada paso
	jr un_monstruo_5		;48d4   ; adelante, a 0x48DE
un_monstruo_3:
	ld a,(04b85h)		;48d6   ; la cuenta de la animacion
un_monstruo_4:
	and 007h		;48d9   ; la cuenta de la animacion: solo los bits de 7
	ld hl,049ceh		;48db   ; la altura en cada paso
un_monstruo_5:
	add a,l			;48de   ; HL + A, sin tocar otros registros: la altura en cada paso
	ld l,a			;48df   ; L, ya sumado
	adc a,h			;48e0   ; el acarreo pasa a H
	sub l			;48e1   ; sin contar L dos veces
	ld h,a			;48e2   ; H, ya sumado: HL listo
	ld a,(hl)			;48e3   ; lee el byte que toca
un_monstruo_6:
	exx			;48e4   ; cambia al otro juego de registros
	ld c,a			;48e5
	exx			;48e6   ; vuelve a los de antes: de sitio del mundo a sitio de la ventana
	push bc			;48e7   ; guarda BC mientras llama a donde_se_ve
	push de			;48e8   ; guarda DE, que saldra en HL
	call donde_se_ve		;48e9   ; de sitio del mundo a sitio de la ventana
	pop hl			;48ec   ; HL, con lo que habia en DE
	pop bc			;48ed   ; BC otra vez: mad Mix y ese sitio, con acarreo
	jr c,monstruo_siguiente		;48ee   ; si: monstruo siguiente
	push de			;48f0   ; guarda DE mientras llama a se_tocan y muere
	ex de,hl			;48f1   ; HL pasa a DE, y al reves
	call se_tocan		;48f2   ; mad Mix y ese sitio, con acarreo
	jr nc,mira_si_te_pisa_1		;48f5   ; no: adelante, a 0x4914
	ld a,(03f93h)		;48f7   ; la altura de Mad Mix
	ld c,a			;48fa   ; la altura de Mad Mix, a C
	exx			;48fb   ; cambia al otro juego de registros
	ld a,c			;48fc   ; la altura de Mad Mix, a A
	exx			;48fd   ; vuelve a los de antes
	neg		;48fe   ; la altura de Mad Mix, con el signo cambiado
	add a,c			;4900   ; la altura de Mad Mix + la altura de Mad Mix
	cp 012h		;4901   ; la altura de Mad Mix + la altura de Mad Mix: 0x12?
	jr c,mira_si_te_pisa		;4903   ; si: solo por debajo de cierta altura
	cp 0f2h		;4905   ; la altura de Mad Mix + la altura de Mad Mix: 0xF2?
	jr c,mira_si_te_pisa_1		;4907   ; si: adelante, a 0x4914
mira_si_te_pisa:		; Solo por debajo de cierta altura
	ld a,(03fa5h)		;4909   ; lo que queda de poder
	and a			;490c   ; es cero? (lo que queda de poder)
	jr nz,mira_si_te_pisa_1		;490d   ; no: adelante, a 0x4914
	ld c,002h		;490f
	call muere		;4911   ; C, de que
mira_si_te_pisa_1:
	exx			;4914   ; cambia al otro juego de registros
	ld a,c			;4915
	exx			;4916   ; vuelve a los de antes: el sonido pedido
	cp 0feh		;4917   ; 0xFE?
	jr nz,pinta_al_monstruo		;4919   ; no: el cuerpo y el pelo
	ld a,002h		;491b   ; 2, para el sonido pedido
	ld (0a7ddh),a		;491d   ; guarda el sonido pedido
pinta_al_monstruo:		; El cuerpo y el pelo
	pop de			;4920   ; DE otra vez: hacia donde va
	ld a,(ix+006h)		;4921   ; hacia donde va
	ld b,a			;4924   ; hacia donde va, a B
	and 006h		;4925   ; hacia donde va: solo los bits de 6
	ld hl,049c4h		;4927   ; de frente y de espaldas
	jr nz,pinta_al_monstruo_1		;492a   ; no: adelante, a 0x492F
	ld hl,049c9h		;492c
pinta_al_monstruo_1:
	ld a,b			;492f   ; hacia donde va, a A
	and 00ah		;4930   ; hacia donde va: solo los bits de 0x0A
	ld b,000h		;4932
	jr z,pinta_al_monstruo_2		;4934   ; si: adelante, a 0x4938: lo que le falta para salir del pozo
	ld b,080h		;4936
pinta_al_monstruo_2:
	ld a,(ix+007h)		;4938   ; lo que le falta para salir del pozo
	and a			;493b   ; es cero? (lo que le falta para salir del pozo)
	ld c,003h		;493c
	jr z,pinta_al_monstruo_3		;493e   ; si: adelante, a 0x4941
	dec c			;4940
pinta_al_monstruo_3:
	push hl			;4941   ; guarda HL mientras llama a apunta_una_figura y apunta_otra_parte
	push de			;4942   ; guarda DE mientras llama a apunta_una_figura
	ld a,d			;4943
	add a,008h		;4944   ; A + 8
	ld d,a			;4946
	ld a,(hl)			;4947   ; lee el byte que toca
	xor b			;4948
	call apunta_una_figura		;4949   ; en la lista, por orden de fondo
	pop de			;494c   ; DE otra vez, como en 0x4942
	push de			;494d   ; guarda DE mientras llama a apunta_otra_parte
	ld a,d			;494e
	exx			;494f   ; cambia al otro juego de registros
	sub c			;4950
	exx			;4951   ; vuelve a los de antes: lo que le falta para salir del pozo
	add a,014h		;4952   ; A + 0x14
	ld d,a			;4954
	ld a,(ix+007h)		;4955   ; lo que le falta para salir del pozo
	and a			;4958   ; es cero? (lo que le falta para salir del pozo)
	ld a,014h		;4959
	call z,apunta_otra_parte		;495b   ; de la misma figura
	pop de			;495e   ; DE otra vez: el paso de los pies
	pop hl			;495f   ; HL otra vez: el paso de los pies
	inc hl			;4960   ; HL al byte siguiente, para la proxima
	ld a,(04b86h)		;4961   ; el paso de los pies
	add a,l			;4964   ; HL + A, sin tocar otros registros
	ld l,a			;4965   ; L, ya sumado
	adc a,h			;4966   ; el acarreo pasa a H
	sub l			;4967   ; sin contar L dos veces
	ld h,a			;4968   ; H, ya sumado: HL listo
	ld a,(hl)			;4969   ; lee el byte que toca
	xor b			;496a
	call apunta_otra_parte		;496b   ; de la misma figura
monstruo_siguiente:		; Monstruo siguiente
	ld bc,00009h		;496e   ; 9: para sumarlo
	add ix,bc		;4971   ; IX, 9 mas: a lo que sigue
	pop bc			;4973   ; BC otra vez, como en 0x48A3
	dec b			;4974
	jp nz,un_monstruo		;4975   ; no: anda a saltos
	ret			;4978   ; fin de monstruo_siguiente
entierra_la_bola:		; Cae encima, y se hunde
	push af			;4979   ; guarda A y banderas mientras llama a casilla_del_sitio
	ld a,(ix+004h)		;497a   ; si esta dejando o enterrando una bola
	and a			;497d   ; es cero? (si esta dejando o enterrando una bola)
	jr nz,entierra_la_bola_1		;497e   ; no: adelante, a 0x499D: la cuenta de la animacion
	ld a,c			;4980
	or e			;4981
	and 00fh		;4982   ; A: solo los bits de 0x0F
	cp 008h		;4984   ; 8?
	jr nz,ya_esta_enterrada		;4986   ; no: ya esta enterrada
	call casilla_del_sitio		;4988   ; HL, la de DE, BC
	ld a,(hl)			;498b   ; lee el byte que toca: solo si es una bola suelta
	cp 001h		;498c   ; solo si es una bola suelta
	jr nz,ya_esta_enterrada		;498e   ; no: ya esta enterrada
	ld a,(03e9bh)		;4990   ; si se fija poco, entierra menos
	ld l,a			;4993   ; cada cuanto plantan o entierran, a L
	ld a,r		;4994   ; un numero al azar: el registro R
	and l			;4996   ; un numero al azar, solo lo comun con cada cuanto plantan o entierran
	jr nz,ya_esta_enterrada		;4997   ; no: ya esta enterrada
	ld (ix+004h),005h		;4999   ; si esta dejando o enterrando una bola: 5
entierra_la_bola_1:
	ld a,(04b85h)		;499d   ; la cuenta de la animacion
	and 007h		;49a0   ; la cuenta de la animacion: solo los bits de 7
	jr nz,ya_esta_enterrada		;49a2   ; no: ya esta enterrada
	dec (ix+004h)		;49a4   ; si esta dejando o enterrando una bola, uno menos
	jr z,ya_esta_enterrada		;49a7   ; si: ya esta enterrada
	call casilla_del_sitio		;49a9   ; HL, la de DE, BC
	push de			;49ac   ; guarda DE: hace falta para otra cosa (si esta dejando o enterrando una bola)
	ex de,hl			;49ad   ; HL pasa a DE: HL, la de DE, BC
	ld a,(ix+004h)		;49ae   ; si esta dejando o enterrando una bola
	ld hl,049beh		;49b1   ; losetas de la bola que se hunde
	add a,l			;49b4   ; HL + A, sin tocar otros registros: losetas de la bola que se hunde
	ld l,a			;49b5   ; L, ya sumado
	adc a,h			;49b6   ; el acarreo pasa a H
	sub l			;49b7   ; sin contar L dos veces
	ld h,a			;49b8   ; H, ya sumado: HL listo
	ldi		;49b9   ; copia un byte
	pop de			;49bb   ; DE otra vez, como en 0x49AC
ya_esta_enterrada:		; Ya esta enterrada
	pop af			;49bc   ; A y banderas otra vez, como en 0x4979
	ret			;49bd   ; fin de ya_esta_enterrada

; ----------------------------------------------------------------------
; DATOS losetas_de_la_bola_que_se_hunde: Losetas de la bola que se hunde
;   0x49be..0x49c4  (6 bytes)
DATA_losetas_de_la_bola_que_se_hunde:
	defb 02fh,022h,022h,023h,024h,024h	; 49be

; ----------------------------------------------------------------------
; DATOS dibujos_del_monstruo: De frente y de espaldas
;   0x49c4..0x49ce  (10 bytes)
DATA_dibujos_del_monstruo:
	defb 058h,059h,059h,059h,059h,05ah,05bh,05bh,05bh,05bh	; 49c4  XYYYYZ[[[[

; ----------------------------------------------------------------------
; DATOS saltos_del_monstruo: La altura en cada paso
;   0x49ce..0x49d6  (8 bytes)
DATA_saltos_del_monstruo:
	defb 0feh,0f8h,0f5h,0f4h,0f3h,0f4h,0f5h,0f8h	; 49ce  ........

; ----------------------------------------------------------------------
; DATOS salto_por_encima_del_rodillo: La altura en cada paso
;   0x49d6..0x49df  (9 bytes)
DATA_salto_por_encima_del_rodillo:
	defb 0f2h,0eah,0e6h,0e4h,0e4h,0e6h,0eah,0f2h,0feh	; 49d6  .........

; ======================================================================
; CODIGO 0x49df..0x4ae7  (264 bytes)
; ======================================================================


mueve_un_bicho:		; Lo que le falta por salir, o un paso; con acarreo, no se ve
	push af			;49df   ; guarda A y banderas: hace falta para otra cosa (la X del bicho)
	ld e,(ix+000h)		;49e0   ; la X del bicho
	ld d,(ix+001h)		;49e3   ; la X, byte alto
	ld c,(ix+002h)		;49e6   ; la Y del bicho
	ld b,(ix+003h)		;49e9   ; la Y, byte alto
	ld a,(ix+005h)		;49ec   ; lo que le queda de aplastado
	and a			;49ef   ; es cero? (lo que le queda de aplastado)
	jr nz,bicho_aplastado		;49f0   ; no: se queda un momento, y revienta
	ld a,(ix+007h)		;49f2   ; lo que le falta para salir del pozo
	and a			;49f5   ; es cero? (lo que le falta para salir del pozo)
	jr z,bicho_en_marcha		;49f6   ; si: las bolas de piedra, los rodillos y el paso
	dec a			;49f8
	ld (ix+007h),a		;49f9   ; guarda lo que le falta para salir del pozo
	ld l,a			;49fc
	cp 01ah		;49fd   ; 0x1A?
	jr nc,bicho_saliendo		;49ff   ; no: asoma del pozo
	ld a,(03fb0h)		;4a01   ; hay una maceta encima
	and a			;4a04   ; es cero? (hay una maceta encima)
	ld a,l			;4a05
	jr z,bicho_saliendo		;4a06   ; si: asoma del pozo
	ld a,(03e9ah)		;4a08   ; lo que tarda en volver un bicho
	ld (ix+007h),a		;4a0b   ; guarda lo que le falta para salir del pozo
	pop af			;4a0e   ; A y banderas otra vez, como en 0x49DF
	scf			;4a0f   ; acarreo: mueve_un_bicho dice que no
	ret			;4a10   ; sale con acarreo de mueve_un_bicho
bicho_saliendo:		; Asoma del pozo
	ld l,a			;4a11
	pop af			;4a12   ; saca A y banderas, que se guardo antes de llegar aqui
	ld a,018h		;4a13   ; 0x18 menos L
	sub l			;4a15   ; 0x18 menos L - L
	ret c			;4a16   ; sale de bicho_saliendo si hay acarreo
	ld hl,04b8bh		;4a17   ; altura al salir del pozo
	add a,l			;4a1a   ; HL + A, sin tocar otros registros: altura al salir del pozo
	ld l,a			;4a1b   ; L, ya sumado
	adc a,h			;4a1c   ; el acarreo pasa a H
	sub l			;4a1d   ; sin contar L dos veces
	ld h,a			;4a1e   ; H, ya sumado: HL listo
	ld a,(hl)			;4a1f   ; lee el byte que toca
	and a			;4a20   ; sale sin acarreo, y con Z si A es cero
	ret			;4a21   ; sale con Z si A es cero, y sin acarreo de bicho_saliendo
bicho_en_marcha:		; Las bolas de piedra, los rodillos y el paso
	push de			;4a22   ; guarda DE mientras llama a choca_con_las_bolas_de_piedra y choca_con_los_rodillos
	push bc			;4a23   ; guarda BC mientras llama a choca_con_las_bolas_de_piedra y choca_con_los_rodillos
	call choca_con_las_bolas_de_piedra		;4a24   ; si rueda, lo aplasta
	call choca_con_los_rodillos		;4a27   ; si lo estan empujando, lo aplasta
	pop bc			;4a2a   ; BC otra vez: B pasos, eligiendo en cada cruce
	pop de			;4a2b   ; DE otra vez: B pasos, eligiendo en cada cruce
	pop af			;4a2c   ; saca A y banderas, que se guardo antes de llegar aqui
	call anda_un_bicho		;4a2d   ; B pasos, eligiendo en cada cruce
	xor a			;4a30   ; A a cero y Z
	ret			;4a31   ; sale con A a cero y Z de bicho_en_marcha
bicho_aplastado:		; Se queda un momento, y revienta
	pop af			;4a32   ; saca A y banderas, que se guardo antes de llegar aqui
	dec (ix+005h)		;4a33   ; lo que le queda de aplastado, uno menos
	ret nz			;4a36   ; sale de bicho_aplastado si no es cero: lo que le queda de aplastado, uno menos
	xor a			;4a37   ; A a cero, para el que esta en IX, con la lista A
	ex af,af'			;4a38   ; guarda A en el otro juego: el que esta en IX, con la lista A
devuelve_al_pozo:		; Revienta, y volvera a salir de uno de los dos
	ex af,af'			;4a39   ; guarda A en el otro juego: el que esta en IX, con la lista A
	call revienta		;4a3a   ; el que esta en IX, con la lista A
	ld de,(03f37h)		;4a3d   ; la X del segundo pozo
	ld bc,(03f39h)		;4a41   ; la Y del segundo pozo
	ld a,e			;4a45   ; la X del segundo pozo, byte bajo, a A
	and a			;4a46   ; mira si A es cero
	jr z,devuelve_al_pozo_1		;4a47   ; si: adelante, a 0x4A4F: la X del primer pozo
	ld a,r		;4a49   ; un numero al azar: el registro R
	and 001h		;4a4b   ; un numero al azar: solo los bits de 1
	jr z,a_su_pozo		;4a4d   ; si: A esperar otra vez
devuelve_al_pozo_1:
	ld de,(03f33h)		;4a4f   ; la X del primer pozo
	ld bc,(03f35h)		;4a53   ; la Y del primer pozo
a_su_pozo:		; A esperar otra vez
	ld (ix+000h),e		;4a57   ; guarda la X del bicho
	ld (ix+001h),d		;4a5a   ; guarda la X, byte alto
	ld (ix+002h),c		;4a5d   ; uno de los dos pozos, al azar
	ld (ix+003h),b		;4a60   ; guarda la Y, byte alto
	ld (ix+004h),000h		;4a63   ; si esta dejando o enterrando una bola, a cero
	ld a,(03e9ah)		;4a67   ; lo que tarda en volver un bicho
	ld (ix+007h),a		;4a6a   ; guarda lo que le falta para salir del pozo
	scf			;4a6d   ; acarreo: a_su_pozo dice que no
	ret			;4a6e   ; sale con acarreo de a_su_pozo
choca_con_las_bolas_de_piedra:		; Si rueda, lo aplasta; si no, da la vuelta
	ld hl,0fff6h		;4a6f   ; 0xFFF6: a lo que se suma
	add hl,de			;4a72   ; 0xFFF6: a lo que se suma + DE
	ex de,hl			;4a73   ; HL pasa a DE, y al reves
	ld hl,00014h		;4a74   ; 0x0014: a lo que se suma
	add hl,de			;4a77   ; 0x0014: a lo que se suma + 0xFFF6: a lo que se suma
	push hl			;4a78   ; guarda HL, que saldra en DE
	ld hl,0fff6h		;4a79   ; 0xFFF6: a lo que se suma
	add hl,bc			;4a7c   ; 0xFFF6: a lo que se suma + BC
	ld c,l			;4a7d   ; 0xFFF6: a lo que se suma, byte bajo, a C
	ld b,h			;4a7e   ; 0xFFF6: a lo que se suma, byte alto, a B
	ld hl,00014h		;4a7f   ; 0x0014: a lo que se suma
	add hl,bc			;4a82   ; 0x0014: a lo que se suma + BC
	push hl			;4a83   ; guarda HL, que saldra en BC
	exx			;4a84   ; cambia al otro juego de registros: las bolas de piedra
	pop bc			;4a85   ; BC, con lo que habia en HL
	pop de			;4a86   ; DE, con lo que habia en HL
	exx			;4a87   ; vuelve a los de antes: las bolas de piedra
	ld iy,03f47h		;4a88   ; las bolas de piedra
	ld a,(03f46h)		;4a8c   ; cuantas bolas de piedra
	and a			;4a8f   ; es cero? (cuantas bolas de piedra)
	ret z			;4a90   ; sale de choca_con_las_bolas_de_piedra si es cero: cuantas bolas de piedra
choca_con_las_bolas_de_piedra_1:
	ex af,af'			;4a91   ; guarda A en el otro juego: acarreo, si el sitio cae dentro
	call esta_en_el_cuadro		;4a92   ; acarreo, si el sitio cae dentro
	jr nc,$+83		;4a95   ; no: bola de piedra siguiente
	ld a,(iy+006h)		;4a97   ; hacia donde rueda; 0, parada
	and a			;4a9a   ; es cero? (hacia donde rueda; 0, parada)
	jr z,da_la_vuelta_ante_la_bola		;4a9b   ; si: da la vuelta ante la bola
	ld a,(03fb9h)		;4a9d   ; que clase de bicho se mira
	and a			;4aa0   ; es cero? (que clase de bicho se mira)
	jr z,rompe_la_bola_de_piedra		;4aa1   ; si: el monstruo puede con ella
	cp 005h		;4aa3   ; 5?
	ld l,014h		;4aa5   ; 0x14, para lo que le queda de aplastado
	jr nz,choca_con_las_bolas_de_piedra_2		;4aa7   ; no: adelante, a 0x4AAB: lo que le queda de aplastado
	ld l,001h		;4aa9   ; 1, para lo que le queda de aplastado
choca_con_las_bolas_de_piedra_2:
	ld (ix+005h),l		;4aab   ; guarda lo que le queda de aplastado
	cp 002h		;4aae   ; las decenas: 5 la calavera, 8 el vampiro, 10 el fantasma y la momia
	ld a,005h		;4ab0
	jr z,choca_con_las_bolas_de_piedra_3		;4ab2   ; si: adelante, a 0x4ABA: A decenas
	ld a,008h		;4ab4
	jr c,choca_con_las_bolas_de_piedra_3		;4ab6   ; si: adelante, a 0x4ABA: A decenas
	ld a,00ah		;4ab8
choca_con_las_bolas_de_piedra_3:
	call suma_puntos		;4aba   ; A decenas
	jr $+43		;4abd   ; bola de piedra siguiente
rompe_la_bola_de_piedra:		; El monstruo puede con ella
	ex (sp),ix		;4abf   ; el monstruo: la bola es la que se rompe
	ex (sp),iy		;4ac1
	ex (sp),ix		;4ac3
	ld a,005h		;4ac5
	call revienta		;4ac7   ; el que esta en IX, con la lista A
	ex (sp),ix		;4aca
	ex (sp),iy		;4acc
	ex (sp),ix		;4ace
	ld (iy+003h),0e1h		;4ad0   ; la Y, byte alto: 0xE1
	jr $+20		;4ad4   ; bola de piedra siguiente
da_la_vuelta_ante_la_bola:		; Da la vuelta ante la bola
	ld a,(ix+006h)		;4ad6   ; hacia donde va
	ld hl,04b75h		;4ad9   ; direccion contraria
	add a,l			;4adc   ; HL + A, sin tocar otros registros: direccion contraria
	ld l,a			;4add   ; L, ya sumado
	adc a,h			;4ade   ; el acarreo pasa a H
	sub l			;4adf   ; sin contar L dos veces
	ld h,a			;4ae0   ; H, ya sumado: HL listo
	ld a,(hl)			;4ae1   ; lee el byte que toca: hacia donde va
	ld (ix+006h),a		;4ae2   ; guarda hacia donde va
	jr $+3		;4ae5   ; bola de piedra siguiente

; ----------------------------------------------------------------------
; DATOS suelto_4AE7: Un exx al que no se llega
;   0x4ae7..0x4ae8  (1 bytes)
DATA_suelto_4AE7:
	defb 0d9h	; 4ae7

; ======================================================================
; CODIGO 0x4ae8..0x4b3c  (84 bytes)
; ======================================================================


bola_de_piedra_siguiente:		; Bola de piedra siguiente
	push bc			;4ae8   ; guarda BC: hace falta para otra cosa
	ld bc,00008h		;4ae9   ; 8: para sumarlo
	add iy,bc		;4aec   ; IY, 8 mas: a lo que sigue
	pop bc			;4aee   ; BC otra vez, como en 0x4AE8
	ex af,af'			;4aef   ; guarda A en el otro juego
	dec a			;4af0
	jr nz,$-96		;4af1   ; no: atras, a 0x4A91: acarreo, si el sitio cae dentro
	ret			;4af3   ; fin de bola_de_piedra_siguiente
choca_con_los_rodillos:		; Si lo estan empujando, lo aplasta; el monstruo salta por encima
	ld iy,03f3ch		;4af4   ; los rodillos
	ld a,(03f3bh)		;4af8   ; cuantos rodillos
	and a			;4afb   ; es cero? (cuantos rodillos)
	ret z			;4afc   ; sale de choca_con_los_rodillos si es cero: cuantos rodillos
choca_con_los_rodillos_1:
	ex af,af'			;4afd   ; guarda A en el otro juego: acarreo, si el sitio cae dentro
	call esta_en_el_cuadro		;4afe   ; acarreo, si el sitio cae dentro
	jr nc,$+60		;4b01   ; no: rodillo siguiente
	ld a,(03fb9h)		;4b03   ; que clase de bicho se mira
	ld l,a			;4b06   ; que clase de bicho se mira, a L
	and a			;4b07   ; es cero? (que clase de bicho se mira)
	jr z,salta_el_rodillo		;4b08   ; si: salta el rodillo
	ld a,(03fa9h)		;4b0a   ; si esta empujando un rodillo
	and a			;4b0d   ; es cero? (si esta empujando un rodillo)
	jr z,da_la_vuelta_ante_el_rodillo		;4b0e   ; si: da la vuelta ante el rodillo
	ld a,l			;4b10   ; que clase de bicho se mira, a A
	ld a,l			;4b11   ; que clase de bicho se mira, a A
	ld l,014h		;4b12   ; 0x14, para lo que le queda de aplastado
	cp 005h		;4b14   ; que clase de bicho se mira: 5?
	jr nz,choca_con_los_rodillos_2		;4b16   ; no: adelante, a 0x4B1A: lo que le queda de aplastado
	ld l,001h		;4b18   ; 1, para lo que le queda de aplastado
choca_con_los_rodillos_2:
	ld (ix+005h),l		;4b1a   ; guarda lo que le queda de aplastado
	jr $+32		;4b1d   ; rodillo siguiente
salta_el_rodillo:		; Salta el rodillo
	ld a,(ix+008h)		;4b1f   ; el salto por encima del rodillo
	and a			;4b22   ; es cero? (el salto por encima del rodillo)
	jr nz,$+26		;4b23   ; no: rodillo siguiente
	ld (ix+008h),008h		;4b25   ; ocho pasos de salto
	jr $+20		;4b29   ; rodillo siguiente
da_la_vuelta_ante_el_rodillo:		; Da la vuelta ante el rodillo
	ld a,(ix+006h)		;4b2b   ; hacia donde va
	ld hl,04b75h		;4b2e   ; direccion contraria
	add a,l			;4b31   ; HL + A, sin tocar otros registros: direccion contraria
	ld l,a			;4b32   ; L, ya sumado
	adc a,h			;4b33   ; el acarreo pasa a H
	sub l			;4b34   ; sin contar L dos veces
	ld h,a			;4b35   ; H, ya sumado: HL listo
	ld a,(hl)			;4b36   ; lee el byte que toca: hacia donde va
	ld (ix+006h),a		;4b37   ; guarda hacia donde va
	jr $+3		;4b3a   ; rodillo siguiente

; ----------------------------------------------------------------------
; DATOS suelto_4B3C: Un exx al que no se llega
;   0x4b3c..0x4b3d  (1 bytes)
DATA_suelto_4B3C:
	defb 0d9h	; 4b3c

; ======================================================================
; CODIGO 0x4b3d..0x4b75  (56 bytes)
; ======================================================================


rodillo_siguiente:		; Rodillo siguiente
	push bc			;4b3d   ; guarda BC: hace falta para otra cosa
	ld bc,00004h		;4b3e   ; 4: para sumarlo
	add iy,bc		;4b41   ; IY, 4 mas: a lo que sigue
	pop bc			;4b43   ; BC otra vez, como en 0x4B3D
	ex af,af'			;4b44   ; guarda A en el otro juego
	dec a			;4b45
	jr nz,$-73		;4b46   ; no: atras, a 0x4AFD: acarreo, si el sitio cae dentro
	ret			;4b48   ; fin de rodillo_siguiente
esta_en_el_cuadro:		; Acarreo, si el sitio cae dentro
	ld l,(iy+000h)		;4b49   ; la X
	ld h,(iy+001h)		;4b4c   ; la X, byte alto
	and a			;4b4f   ; mira si A es cero
	push hl			;4b50   ; guarda HL: hace falta para otra cosa
	sbc hl,de		;4b51   ; HL - DE
	exx			;4b53   ; cambia al otro juego de registros
	pop hl			;4b54   ; HL otra vez, como en 0x4B50
	jr c,no_esta_en_el_cuadro		;4b55   ; si: no esta en el cuadro
	and a			;4b57   ; quita el acarreo antes de restar
	sbc hl,de		;4b58   ; HL - DE
	exx			;4b5a   ; vuelve a los de antes: la Y
	jr nc,no_esta_en_el_cuadro_1		;4b5b   ; no: adelante, a 0x4B73
	ld l,(iy+002h)		;4b5d   ; la Y
	ld h,(iy+003h)		;4b60   ; la Y, byte alto
	push hl			;4b63   ; guarda HL: hace falta para otra cosa
	sbc hl,bc		;4b64   ; HL - BC
	exx			;4b66   ; cambia al otro juego de registros
	pop hl			;4b67   ; HL otra vez, como en 0x4B63
	jr c,no_esta_en_el_cuadro		;4b68   ; si: no esta en el cuadro
	and a			;4b6a   ; quita el acarreo antes de restar
	sbc hl,bc		;4b6b   ; HL - BC
	exx			;4b6d   ; vuelve a los de antes
	jr nc,no_esta_en_el_cuadro_1		;4b6e   ; no: adelante, a 0x4B73
	scf			;4b70   ; acarreo: esta_en_el_cuadro dice que no
	ret			;4b71   ; sale con acarreo de esta_en_el_cuadro
no_esta_en_el_cuadro:		; No esta en el cuadro
	exx			;4b72   ; cambia al otro juego de registros
no_esta_en_el_cuadro_1:
	and a			;4b73   ; sale sin acarreo, y con Z si A es cero
	ret			;4b74   ; sale con Z si A es cero, y sin acarreo de no_esta_en_el_cuadro

; ----------------------------------------------------------------------
; DATOS direccion_contraria: Direccion contraria
;   0x4b75..0x4b85  (16 bytes)
DATA_direccion_contraria:
	defb 000h,002h,001h,001h,008h,004h,008h,002h,004h,004h,001h,004h,004h,002h,001h,008h	; 4b75  ................

; ----------------------------------------------------------------------
; DATOS variables_4B85: la cuenta de la animacion; el paso de los pies
;   0x4b85..0x4b87  (2 bytes)
DATA_variables_4B85:
	defb 000h,000h	; 4b85

; ----------------------------------------------------------------------
; DATOS pies: Cuatro pasos
;   0x4b87..0x4b8b  (4 bytes)
DATA_pies:
	defb 000h,001h,002h,001h	; 4b87

; ----------------------------------------------------------------------
; DATOS altura_al_salir_del_pozo: Altura al salir del pozo
;   0x4b8b..0x4ba4  (25 bytes)
DATA_altura_al_salir_del_pozo:
	defb 01bh,01ah,018h,016h,015h,014h,017h,016h,015h,014h,014h,013h,012h,010h,00eh,00dh	; 4b8b  ................
	defb 00ch,00bh,009h,007h,004h,000h,0fch,0feh,0fdh	; 4b9b  .........

; ======================================================================
; CODIGO 0x4ba4..0x4c9f  (251 bytes)
; ======================================================================


mueve_los_rodillos:		; Los que tapan un paso
	xor a			;4ba4   ; A a cero, para si esta empujando un rodillo
	ld (03fa9h),a		;4ba5   ; guarda si esta empujando un rodillo
	ld (03fa8h),a		;4ba8   ; guarda si el rodillo abre el paso
	ld hl,(03e93h)		;4bab   ; la X de Mad Mix
	ld bc,0fffch		;4bae   ; 4 menos, al sumarlo
	add hl,bc			;4bb1   ; la X de Mad Mix + 4 menos, al sumarlo
	ld (04c9fh),hl		;4bb2   ; guarda la X del rodillo que abre
	ld hl,(03e95h)		;4bb5   ; la Y de Mad Mix
	add hl,bc			;4bb8   ; la Y de Mad Mix + 4 menos, al sumarlo
	ld (04ca1h),hl		;4bb9   ; guarda la Y del rodillo que abre
	ld ix,03f3ch		;4bbc   ; los rodillos
	ld a,(03f3bh)		;4bc0   ; cuantos rodillos
	and a			;4bc3   ; es cero? (cuantos rodillos)
	ret z			;4bc4   ; sale de mueve_los_rodillos si es cero: cuantos rodillos
	ld b,a			;4bc5
mueve_los_rodillos_1:
	push bc			;4bc6   ; guarda BC mientras llama a empuja_el_rodillo y donde_se_ve
	call empuja_el_rodillo		;4bc7   ; lo pasa al otro lado de Mad Mix
	ld a,003h		;4bca
	push bc			;4bcc   ; guarda BC mientras llama a donde_se_ve
	push de			;4bcd   ; guarda DE, que saldra en HL
	call donde_se_ve		;4bce   ; de sitio del mundo a sitio de la ventana
	pop hl			;4bd1   ; HL, con lo que habia en DE
	pop bc			;4bd2   ; BC otra vez: mad Mix y ese sitio, con acarreo
	jr c,mueve_los_rodillos_3		;4bd3   ; si: adelante, a 0x4C06
	push de			;4bd5   ; guarda DE mientras llama a se_tocan
	ex de,hl			;4bd6   ; HL pasa a DE, y al reves
	call se_tocan		;4bd7   ; mad Mix y ese sitio, con acarreo
	pop de			;4bda   ; DE otra vez: si esta empujando un rodillo
	ld a,(03fa9h)		;4bdb   ; si esta empujando un rodillo
	and a			;4bde   ; es cero? (si esta empujando un rodillo)
	ld b,000h		;4bdf
	jr z,mueve_los_rodillos_2		;4be1   ; si: adelante, a 0x4BEC
	ld a,(03f91h)		;4be3   ; el paso de la animacion
	and 001h		;4be6   ; el paso de la animacion: solo los bits de 1
	jr z,mueve_los_rodillos_2		;4be8   ; si: adelante, a 0x4BEC
	ld b,008h		;4bea
mueve_los_rodillos_2:
	ld a,e			;4bec
	sub 008h		;4bed   ; A - 8
	ld e,a			;4bef
	ld a,d			;4bf0
	add a,006h		;4bf1   ; A + 6
	ld d,a			;4bf3
	ld a,01bh		;4bf4
	add a,b			;4bf6
	ld c,002h		;4bf7
	call apunta_una_figura		;4bf9   ; en la lista, por orden de fondo
	ld a,010h		;4bfc
	add a,e			;4bfe
	ld e,a			;4bff
	ld a,01ch		;4c00
	add a,b			;4c02
	call apunta_otra_parte		;4c03   ; de la misma figura
mueve_los_rodillos_3:
	ld bc,00004h		;4c06   ; 4: para sumarlo
	add ix,bc		;4c09   ; IX, 4 mas: a lo que sigue
	pop bc			;4c0b   ; BC otra vez, como en 0x4BC6
	djnz mueve_los_rodillos_1		;4c0c   ; repite desde 0x4BC6, B vueltas: lo pasa al otro lado de Mad Mix
	ret			;4c0e   ; fin de mueve_los_rodillos
empuja_el_rodillo:		; Lo pasa al otro lado de Mad Mix
	ld e,(ix+000h)		;4c0f   ; la X del rodillo
	ld d,(ix+001h)		;4c12   ; la X, byte alto
	ld c,(ix+002h)		;4c15   ; la Y del rodillo
	ld b,(ix+003h)		;4c18   ; la Y, byte alto
	ld a,(03f93h)		;4c1b   ; la altura de Mad Mix
	neg		;4c1e   ; la altura de Mad Mix, con el signo cambiado
	cp 00eh		;4c20   ; la altura de Mad Mix: 0x0E?
	ret nc			;4c22   ; sale de empuja_el_rodillo si es mayor o igual (la altura de Mad Mix)
	ld hl,(03e93h)		;4c23   ; la X de Mad Mix
	and a			;4c26   ; quita el acarreo antes de restar
	sbc hl,de		;4c27   ; la X de Mad Mix - DE
	jr nz,empuja_el_rodillo_1		;4c29   ; no: adelante, a 0x4C42: la X del rodillo que abre
	ld hl,(03e95h)		;4c2b   ; la Y de Mad Mix
	sbc hl,bc		;4c2e   ; la Y de Mad Mix - BC
	jr nz,empuja_el_rodillo_1		;4c30   ; no: adelante, a 0x4C42: la X del rodillo que abre
	ld hl,(03e93h)		;4c32   ; la X de Mad Mix
	ld bc,00002h		;4c35   ; 2: para sumarlo
	add hl,bc			;4c38   ; la X de Mad Mix + 2
	ex de,hl			;4c39   ; HL pasa a DE: la X de Mad Mix
	ld hl,(03e95h)		;4c3a   ; la Y de Mad Mix
	add hl,bc			;4c3d   ; la Y de Mad Mix + 2
	ld c,l			;4c3e   ; la Y de Mad Mix, byte bajo, a C
	ld b,h			;4c3f   ; la Y de Mad Mix, byte alto, a B
	jr rodillo_a_su_sitio_nuevo		;4c40   ; rodillo a su sitio nuevo
empuja_el_rodillo_1:
	ld hl,(04c9fh)		;4c42   ; la X del rodillo que abre
	and a			;4c45   ; quita el acarreo antes de restar
	sbc hl,de		;4c46   ; la X del rodillo que abre - DE
	jr nz,mira_si_abre_el_paso		;4c48   ; no: si Mad Mix esta pegado a el
	ld hl,(04ca1h)		;4c4a   ; la Y del rodillo que abre
	sbc hl,bc		;4c4d   ; la Y del rodillo que abre - BC
	jr nz,mira_si_abre_el_paso		;4c4f   ; no: si Mad Mix esta pegado a el
	ld hl,(03e93h)		;4c51   ; la X de Mad Mix
	ld bc,0fffah		;4c54   ; 6 menos, al sumarlo
	add hl,bc			;4c57   ; la X de Mad Mix + 6 menos, al sumarlo
	ex de,hl			;4c58   ; HL pasa a DE: la X de Mad Mix
	ld hl,(03e95h)		;4c59   ; la Y de Mad Mix
	add hl,bc			;4c5c   ; la Y de Mad Mix + 6 menos, al sumarlo
	ld c,l			;4c5d   ; la Y de Mad Mix, byte bajo, a C
	ld b,h			;4c5e   ; la Y de Mad Mix, byte alto, a B
rodillo_a_su_sitio_nuevo:		; Rodillo a su sitio nuevo
	ld (ix+000h),e		;4c5f   ; guarda la X del rodillo
	ld (ix+001h),d		;4c62   ; guarda la X, byte alto
	ld (ix+002h),c		;4c65   ; guarda la Y del rodillo
	ld (ix+003h),b		;4c68   ; guarda la Y, byte alto
	ld a,001h		;4c6b   ; 1, para si esta empujando un rodillo
	ld (03fa9h),a		;4c6d   ; guarda si esta empujando un rodillo
mira_si_abre_el_paso:		; Si Mad Mix esta pegado a el
	ld hl,(03e93h)		;4c70   ; la X de Mad Mix
	inc hl			;4c73   ; HL al byte siguiente de la X de Mad Mix
	inc hl			;4c74   ; HL al byte siguiente de la X de Mad Mix
	xor a			;4c75   ; A a cero, y sin acarreo
	sbc hl,de		;4c76   ; la X de Mad Mix - DE
	jr nz,mira_si_abre_el_paso_1		;4c78   ; no: adelante, a 0x4C85: la X del rodillo que abre
	ld hl,(03e95h)		;4c7a   ; la Y de Mad Mix
	inc hl			;4c7d   ; HL al byte siguiente de la Y de Mad Mix
	inc hl			;4c7e   ; HL al byte siguiente de la Y de Mad Mix
	sbc hl,bc		;4c7f   ; la Y de Mad Mix - BC
	jr nz,mira_si_abre_el_paso_1		;4c81   ; no: adelante, a 0x4C85: la X del rodillo que abre
	or 001h		;4c83   ; A, con los bits de 1 puestos
mira_si_abre_el_paso_1:
	ld hl,(04c9fh)		;4c85   ; la X del rodillo que abre
	dec hl			;4c88   ; HL, al byte de antes de la X del rodillo que abre
	dec hl			;4c89   ; HL, al byte de antes de la X del rodillo que abre
	sbc hl,de		;4c8a   ; la X del rodillo que abre - DE
	jr nz,mira_si_abre_el_paso_2		;4c8c   ; no: adelante, a 0x4C99: si el rodillo abre el paso
	ld hl,(04ca1h)		;4c8e   ; la Y del rodillo que abre
	dec hl			;4c91   ; HL, al byte de antes de la Y del rodillo que abre
	dec hl			;4c92   ; HL, al byte de antes de la Y del rodillo que abre
	sbc hl,bc		;4c93   ; la Y del rodillo que abre - BC
	jr nz,mira_si_abre_el_paso_2		;4c95   ; no: adelante, a 0x4C99: si el rodillo abre el paso
	or 001h		;4c97   ; A, con los bits de 1 puestos
mira_si_abre_el_paso_2:
	ld hl,03fa8h		;4c99   ; si el rodillo abre el paso
	or (hl)			;4c9c   ; A, junto con si el rodillo abre el paso
	ld (hl),a			;4c9d   ; lo guarda en si el rodillo abre el paso
	ret			;4c9e   ; fin de mira_si_abre_el_paso

; ----------------------------------------------------------------------
; DATOS variables_4C9F: la X del rodillo que abre; la Y del rodillo que abre
;   0x4c9f..0x4ca3  (4 bytes)
DATA_variables_4C9F:
	defb 000h,000h,000h,000h	; 4c9f

; ======================================================================
; CODIGO 0x4ca3..0x4edf  (572 bytes)
; ======================================================================


mueve_las_bolas_de_piedra:		; Las que se empujan
	ld a,004h		;4ca3   ; 4, para que clase de bicho se mira
	ld (03fb9h),a		;4ca5   ; guarda que clase de bicho se mira
	ld ix,03f47h		;4ca8   ; las bolas de piedra
	ld a,(03f46h)		;4cac   ; cuantas bolas de piedra
	and a			;4caf   ; es cero? (cuantas bolas de piedra)
	ret z			;4cb0   ; sale de mueve_las_bolas_de_piedra si es cero: cuantas bolas de piedra
	ld b,a			;4cb1
mueve_las_bolas_de_piedra_1:
	push bc			;4cb2   ; guarda BC mientras llama a una_bola_de_piedra y donde_se_ve
	call una_bola_de_piedra		;4cb3   ; si la tocas, sale rodando
	ld a,000h		;4cb6
	push bc			;4cb8   ; guarda BC mientras llama a donde_se_ve
	push de			;4cb9   ; guarda DE, que saldra en HL
	call donde_se_ve		;4cba   ; de sitio del mundo a sitio de la ventana
	pop hl			;4cbd   ; HL, con lo que habia en DE
	pop bc			;4cbe   ; BC otra vez: mad Mix y ese sitio, con acarreo
	jr c,mueve_las_bolas_de_piedra_3		;4cbf   ; si: adelante, a 0x4CE9
	push de			;4cc1   ; guarda DE mientras llama a se_tocan y muere
	ex de,hl			;4cc2   ; HL pasa a DE, y al reves
	call se_tocan		;4cc3   ; mad Mix y ese sitio, con acarreo
	jr nc,mueve_las_bolas_de_piedra_2		;4cc6   ; no: adelante, a 0x4CDC: que dibujo le toca
	ld a,(03f93h)		;4cc8   ; la altura de Mad Mix
	neg		;4ccb   ; la altura de Mad Mix, con el signo cambiado
	cp 008h		;4ccd   ; la altura de Mad Mix: 8?
	jr nc,mueve_las_bolas_de_piedra_2		;4ccf   ; no: adelante, a 0x4CDC: que dibujo le toca
	ld a,(ix+006h)		;4cd1   ; hacia donde rueda; 0, parada
	and a			;4cd4   ; es cero? (hacia donde rueda; 0, parada)
	jr z,mueve_las_bolas_de_piedra_2		;4cd5   ; si: adelante, a 0x4CDC: que dibujo le toca
	ld c,001h		;4cd7
	call muere		;4cd9   ; C, de que
mueve_las_bolas_de_piedra_2:
	pop de			;4cdc   ; DE otra vez: que dibujo le toca
	ld a,d			;4cdd
	add a,006h		;4cde   ; A + 6
	ld d,a			;4ce0
	ld a,(ix+007h)		;4ce1   ; que dibujo le toca
	ld c,001h		;4ce4
	call apunta_una_figura		;4ce6   ; en la lista, por orden de fondo
mueve_las_bolas_de_piedra_3:
	ld bc,00008h		;4ce9   ; 8: para sumarlo
	add ix,bc		;4cec   ; IX, 8 mas: a lo que sigue
	pop bc			;4cee   ; BC otra vez, como en 0x4CB2
	djnz mueve_las_bolas_de_piedra_1		;4cef   ; repite desde 0x4CB2, B vueltas: si la tocas, sale rodando
	ret			;4cf1   ; fin de mueve_las_bolas_de_piedra
una_bola_de_piedra:		; Si la tocas, sale rodando
	ld e,(ix+000h)		;4cf2   ; la X de la bola de piedra
	ld d,(ix+001h)		;4cf5   ; la X, byte alto
	ld c,(ix+002h)		;4cf8   ; la Y de la bola de piedra
	ld b,(ix+003h)		;4cfb   ; la Y, byte alto
	ld a,(ix+006h)		;4cfe   ; hacia donde rueda; 0, parada
	and a			;4d01   ; es cero? (hacia donde rueda; 0, parada)
	jr nz,sigue_rodando		;4d02   ; no: cada vez mas despacio
	call esta_pegado_a_mad_mix		;4d04   ; para empujar
	jr c,una_bola_de_piedra_1		;4d07   ; si: adelante, a 0x4D0A: el sonido pedido
	ret			;4d09   ; fin de una_bola_de_piedra
una_bola_de_piedra_1:
	ld a,00ch		;4d0a   ; 0x0C, para el sonido pedido
	ld (0a7ddh),a		;4d0c   ; guarda el sonido pedido
	ld a,(03f92h)		;4d0f   ; hacia donde va Mad Mix
	ld (ix+006h),a		;4d12   ; guarda hacia donde rueda; 0, parada
	ld hl,04edfh		;4d15   ; pasos por vuelta
	ld (ix+004h),l		;4d18   ; guarda por donde va su lista de pasos
	ld (ix+005h),h		;4d1b   ; guarda su lista de pasos, byte alto
sigue_rodando:		; Cada vez mas despacio
	ld l,(ix+004h)		;4d1e   ; por donde va su lista de pasos
	ld h,(ix+005h)		;4d21   ; su lista de pasos, byte alto
	ld a,(hl)			;4d24   ; lee pasos por vuelta
	cp 080h		;4d25   ; 0x80?
	jr z,acaba_en_una_casilla		;4d27   ; si: no se queda entre dos
	inc hl			;4d29   ; HL al byte siguiente de pasos por vuelta
	ld (ix+004h),l		;4d2a   ; guarda por donde va su lista de pasos
	ld (ix+005h),h		;4d2d   ; guarda su lista de pasos, byte alto
paso_y_dibujo_de_la_bola:		; Paso y dibujo de la bola
	call rueda		;4d30   ; B pasos, rebotando
	push bc			;4d33   ; guarda BC: hace falta para otra cosa (por donde va su lista de pasos)
	ld l,(ix+004h)		;4d34   ; por donde va su lista de pasos
	ld h,(ix+005h)		;4d37   ; su lista de pasos, byte alto
	ld bc,00011h		;4d3a   ; 17: para sumarlo
	add hl,bc			;4d3d   ; HL + 17
	ld a,(ix+006h)		;4d3e   ; hacia donde rueda; 0, parada
	bit 0,a		;4d41   ; bit 0 de hacia donde rueda; 0, parada?
	jr nz,paso_y_dibujo_de_la_bola_1		;4d43   ; si: adelante, a 0x4D50: que dibujo le toca
	add hl,bc			;4d45   ; 17 + 17
	bit 1,a		;4d46   ; bit 1 de hacia donde rueda; 0, parada?
	jr nz,paso_y_dibujo_de_la_bola_1		;4d48   ; si: adelante, a 0x4D50: que dibujo le toca
	add hl,bc			;4d4a   ; 17 + 17
	bit 2,a		;4d4b   ; bit 2 de hacia donde rueda; 0, parada?
	jr nz,paso_y_dibujo_de_la_bola_1		;4d4d   ; si: adelante, a 0x4D50: que dibujo le toca
	add hl,bc			;4d4f   ; 17 + 17
paso_y_dibujo_de_la_bola_1:
	ld a,(hl)			;4d50   ; lee el byte que toca: que dibujo le toca
	ld (ix+007h),a		;4d51   ; guarda que dibujo le toca
	pop bc			;4d54   ; BC otra vez, como en 0x4D33
	ret			;4d55   ; fin de paso_y_dibujo_de_la_bola
acaba_en_una_casilla:		; No se queda entre dos
	ld a,c			;4d56   ; la Y de la bola de piedra, a A
	and 00fh		;4d57   ; la Y de la bola de piedra: solo los bits de 0x0F
	ld a,001h		;4d59
	jr nz,paso_y_dibujo_de_la_bola		;4d5b   ; no: paso y dibujo de la bola
	ld a,e			;4d5d   ; la X de la bola de piedra, a A
	and 00fh		;4d5e   ; la X de la bola de piedra: solo los bits de 0x0F
	ld a,001h		;4d60
	jr nz,paso_y_dibujo_de_la_bola		;4d62   ; no: paso y dibujo de la bola
	ld (ix+006h),000h		;4d64   ; hacia donde rueda; 0, parada, a cero
	ret			;4d68   ; fin de acaba_en_una_casilla
rueda:		; B pasos, rebotando
	and a			;4d69   ; mira si A es cero
	ret z			;4d6a   ; sale de rueda si es cero
	ld l,c			;4d6b
	ld h,b			;4d6c
	ld b,a			;4d6d
rueda_1:
	push bc			;4d6e   ; guarda BC mientras llama a salidas_para_un_bicho y rebota
	ld (ix+000h),e		;4d6f   ; guarda la X de la bola de piedra
	ld (ix+001h),d		;4d72   ; guarda la X, byte alto
	ld (ix+002h),l		;4d75   ; guarda la Y de la bola de piedra
	ld (ix+003h),h		;4d78   ; guarda la Y, byte alto
	ld c,l			;4d7b
	ld b,h			;4d7c
	push de			;4d7d   ; guarda DE mientras llama a salidas_para_un_bicho
	call salidas_para_un_bicho		;4d7e   ; las cuatro casillas del cruce
	pop de			;4d81   ; DE otra vez: hacia donde rueda; 0, parada
	ld c,a			;4d82
	and (ix+006h)		;4d83   ; hacia donde rueda; 0, parada
	call z,rebota		;4d86   ; hacia una salida al azar
	ld bc,00002h		;4d89
	ld a,(ix+006h)		;4d8c   ; hacia donde rueda; 0, parada
	call anda		;4d8f   ; B pasos hacia las direcciones de A
	ld l,c			;4d92
	ld h,b			;4d93
	pop bc			;4d94   ; BC otra vez: la X de la bola de piedra
	djnz rueda_1		;4d95   ; repite desde 0x4D6E, B vueltas: la X de la bola de piedra
	ld c,l			;4d97
	ld b,h			;4d98
	ld (ix+000h),e		;4d99   ; guarda la X de la bola de piedra
	ld (ix+001h),d		;4d9c   ; guarda la X, byte alto
	ld (ix+002h),c		;4d9f   ; guarda la Y de la bola de piedra
	ld (ix+003h),b		;4da2   ; guarda la Y, byte alto
	ret			;4da5   ; fin de rueda
rebota:		; Hacia una salida al azar
	push hl			;4da6   ; guarda HL mientras llama a numero_al_azar
	push bc			;4da7   ; guarda BC mientras llama a numero_al_azar
	ld a,(ix+006h)		;4da8   ; hacia donde rueda; 0, parada
	and a			;4dab   ; es cero? (hacia donde rueda; 0, parada)
	ld b,00fh		;4dac   ; 15 vueltas
	jr z,rebota_3		;4dae   ; si: adelante, a 0x4DC5: con el registro R y el de antes
	ld b,003h		;4db0   ; 3 vueltas
	and b			;4db2   ; A, solo lo comun con 3 vueltas
	jr z,rebota_2		;4db3   ; si: adelante, a 0x4DBA: hacia donde rueda; 0, parada
	ld b,00ch		;4db5   ; 12 vueltas
	ld a,014h		;4db7
rebota_1:
	ex af,af'			;4db9   ; guarda A en el otro juego: hacia donde rueda; 0, parada
rebota_2:
	ld a,(ix+006h)		;4dba   ; hacia donde rueda; 0, parada
	or b			;4dbd   ; hacia donde rueda; 0, parada, junto con 12 vueltas
	ld b,a			;4dbe   ; hacia donde rueda; 0, parada, a B
	ld a,(03f8ch)		;4dbf   ; por donde hay paso
	xor 00fh		;4dc2   ; por donde hay paso, con los bits de 0x0F del reves
	or b			;4dc4   ; por donde hay paso, junto con hacia donde rueda; 0, parada
rebota_3:
	call numero_al_azar		;4dc5   ; con el registro R y el de antes
	and c			;4dc8
	and b			;4dc9
	ld hl,04f34h		;4dca   ; rumbo entre los que haya
	add a,l			;4dcd   ; HL + A, sin tocar otros registros: rumbo entre los que haya
	ld l,a			;4dce   ; L, ya sumado
	adc a,h			;4dcf   ; el acarreo pasa a H
	sub l			;4dd0   ; sin contar L dos veces
	ld h,a			;4dd1   ; H, ya sumado: HL listo
	ld a,(hl)			;4dd2   ; lee el byte que toca
	and a			;4dd3   ; mira si A es cero
	jr nz,rebota_4		;4dd4   ; no: adelante, a 0x4DDA: hacia donde rueda; 0, parada
	ex af,af'			;4dd6   ; recupera el A guardado
	dec a			;4dd7
	jr nz,rebota_1		;4dd8   ; no: atras, a 0x4DB9: hacia donde rueda; 0, parada
rebota_4:
	pop bc			;4dda   ; BC otra vez: hacia donde rueda; 0, parada
	ld (ix+006h),a		;4ddb   ; guarda hacia donde rueda; 0, parada
	pop hl			;4dde   ; HL otra vez: el sonido pedido
	ld a,00ch		;4ddf   ; 0x0C, para el sonido pedido
	ld (0a7ddh),a		;4de1   ; guarda el sonido pedido
	ret			;4de4   ; fin de rebota
anda_un_bicho:		; B pasos, eligiendo en cada cruce
	and a			;4de5   ; mira si A es cero
	ret z			;4de6   ; sale de anda_un_bicho si es cero
	ld l,c			;4de7
	ld h,b			;4de8
	ld b,a			;4de9
anda_un_bicho_1:
	push bc			;4dea   ; guarda BC mientras llama a salidas_para_un_bicho y elige_rumbo_de_bicho
	ld (ix+000h),e		;4deb   ; guarda la X del bicho
	ld (ix+001h),d		;4dee   ; guarda la X, byte alto
	ld (ix+002h),l		;4df1   ; guarda la Y del bicho
	ld (ix+003h),h		;4df4   ; guarda la Y, byte alto
	ld c,l			;4df7
	ld b,h			;4df8
	push de			;4df9   ; guarda DE mientras llama a salidas_para_un_bicho
	call salidas_para_un_bicho		;4dfa   ; las cuatro casillas del cruce
	pop de			;4dfd   ; DE otra vez: hacia Mad Mix o huyendo, y a veces al azar
	ld c,a			;4dfe
	call elige_rumbo_de_bicho		;4dff   ; hacia Mad Mix o huyendo, y a veces al azar
	ld bc,00001h		;4e02
	ld a,(ix+006h)		;4e05   ; hacia donde va
	call anda		;4e08   ; B pasos hacia las direcciones de A
	ld l,c			;4e0b
	ld h,b			;4e0c
	pop bc			;4e0d   ; BC otra vez: la X del bicho
	djnz anda_un_bicho_1		;4e0e   ; repite desde 0x4DEA, B vueltas: la X del bicho
	ld c,l			;4e10
	ld b,h			;4e11
	ld (ix+000h),e		;4e12   ; guarda la X del bicho
	ld (ix+001h),d		;4e15   ; guarda la X, byte alto
	ld (ix+002h),c		;4e18   ; guarda la Y del bicho
	ld (ix+003h),b		;4e1b   ; guarda la Y, byte alto
	ret			;4e1e   ; fin de anda_un_bicho
elige_rumbo_de_bicho:		; Hacia Mad Mix o huyendo, y a veces al azar
	ld b,003h		;4e1f
	and b			;4e21
	jr z,elige_rumbo_de_bicho_1		;4e22   ; si: adelante, a 0x4E26: dos bits
	ld b,00ch		;4e24
elige_rumbo_de_bicho_1:
	ld a,c			;4e26
	and b			;4e27
	ret z			;4e28   ; sale de elige_rumbo_de_bicho si es cero
	push hl			;4e29   ; guarda HL mientras llama a hacia_donde_esta_mad_mix y numero_al_azar
	call hacia_donde_esta_mad_mix		;4e2a   ; dos bits
	jr c,no_da_la_vuelta		;4e2d   ; si: de las salidas quita la de atras
	call numero_al_azar		;4e2f   ; con el registro R y el de antes
	ld b,a			;4e32
	ld a,(03e9bh)		;4e33   ; las dos ultimas cifras son iguales en los nueve niveles: esto da siempre lo mismo
	and 003h		;4e36   ; cada cuanto plantan o entierran: solo los bits de 3
	or 004h		;4e38   ; cada cuanto plantan o entierran, con los bits de 4 puestos
	rrca			;4e3a   ; cada cuanto plantan o entierran: gira a la derecha
	rrca			;4e3b   ; cada cuanto plantan o entierran: gira a la derecha
	rrca			;4e3c   ; cada cuanto plantan o entierran: gira a la derecha
	and b			;4e3d   ; cada cuanto plantan o entierran, solo lo comun con B
	jr z,sigue_a_mad_mix		;4e3e   ; si: sigue a mad mix
no_da_la_vuelta:		; De las salidas quita la de atras
	ld a,(ix+006h)		;4e40   ; hacia donde va
	ld h,a			;4e43   ; hacia donde va, a H
	ld l,003h		;4e44
	and l			;4e46   ; hacia donde va, solo lo comun con L
	jr nz,no_da_la_vuelta_1		;4e47   ; no: adelante, a 0x4E4B
	ld l,00ch		;4e49
no_da_la_vuelta_1:
	ld a,h			;4e4b   ; hacia donde va, a A
	xor l			;4e4c   ; hacia donde va, comparado, bit a bit, con L
	cpl			;4e4d
	and b			;4e4e   ; hacia donde va, solo lo comun con B
	ld b,a			;4e4f   ; hacia donde va, a B
	ld a,b			;4e50   ; hacia donde va, a A
	and c			;4e51   ; hacia donde va, solo lo comun con C
	and 00fh		;4e52   ; hacia donde va: solo los bits de 0x0F
	ld hl,04f34h		;4e54   ; rumbo entre los que haya
	add a,l			;4e57   ; HL + A, sin tocar otros registros: rumbo entre los que haya
	ld l,a			;4e58   ; L, ya sumado
	adc a,h			;4e59   ; el acarreo pasa a H
	sub l			;4e5a   ; sin contar L dos veces
	ld h,a			;4e5b   ; H, ya sumado: HL listo
	ld a,(hl)			;4e5c   ; lee el byte que toca: hacia donde va
	ld (ix+006h),a		;4e5d   ; guarda hacia donde va
	pop hl			;4e60   ; HL otra vez, como en 0x4E29
	ret			;4e61   ; fin de no_da_la_vuelta
sigue_a_mad_mix:		; Sigue a mad mix
	ex af,af'			;4e62   ; guarda A en el otro juego: con el registro R y el de antes
	ld b,a			;4e63
	call numero_al_azar		;4e64   ; con el registro R y el de antes
	and b			;4e67
	jr z,no_da_la_vuelta		;4e68   ; si: de las salidas quita la de atras
	ld b,a			;4e6a
	jr no_da_la_vuelta		;4e6b   ; de las salidas quita la de atras
hacia_donde_esta_mad_mix:		; Dos bits; con acarreo, en la misma fila
	push hl			;4e6d   ; guarda HL: hace falta para otra cosa (la Y de Mad Mix)
	push bc			;4e6e   ; guarda BC: hace falta para otra cosa (la Y de Mad Mix)
	ld bc,(03e95h)		;4e6f   ; la Y de Mad Mix
	xor a			;4e73   ; A a cero, y sin acarreo
	sbc hl,bc		;4e74   ; HL - la Y de Mad Mix
	push hl			;4e76   ; guarda HL, que saldra en BC
	ld a,001h		;4e77
	jr nc,hacia_donde_esta_mad_mix_1		;4e79   ; no: adelante, a 0x4E7D: la X de Mad Mix
	ld a,002h		;4e7b
hacia_donde_esta_mad_mix_1:
	ld l,e			;4e7d
	ld h,d			;4e7e
	ld bc,(03e93h)		;4e7f   ; la X de Mad Mix
	or 008h		;4e83   ; A, con los bits de 8 puestos
	sbc hl,bc		;4e85   ; HL - la X de Mad Mix
	jr nc,hacia_donde_esta_mad_mix_2		;4e87   ; no: adelante, a 0x4E8B
	xor 00ch		;4e89   ; A, con los bits de 0x0C del reves
hacia_donde_esta_mad_mix_2:
	pop bc			;4e8b   ; BC, con lo que habia en HL
	sbc hl,bc		;4e8c   ; HL - BC
	pop bc			;4e8e   ; BC otra vez, como en 0x4E6E
	pop hl			;4e8f   ; HL otra vez, como en 0x4E6D
	push af			;4e90   ; guarda A y banderas: hace falta para otra cosa
	ex af,af'			;4e91   ; guarda A en el otro juego
	pop af			;4e92   ; A y banderas otra vez, como en 0x4E90
	jr nz,hacia_donde_esta_mad_mix_3		;4e93   ; no: adelante, a 0x4E9D
	ld b,a			;4e95
	ld a,r		;4e96   ; un numero al azar: el registro R
	and 003h		;4e98   ; un numero al azar: solo los bits de 3
	ret z			;4e9a   ; sale de hacia_donde_esta_mad_mix si es cero
	scf			;4e9b   ; acarreo: hacia_donde_esta_mad_mix dice que no
	ret			;4e9c   ; sale con acarreo de hacia_donde_esta_mad_mix
hacia_donde_esta_mad_mix_3:
	and a			;4e9d   ; sale sin acarreo, y con Z si A es cero
	ret			;4e9e   ; sale con Z si A es cero, y sin acarreo de hacia_donde_esta_mad_mix
esta_pegado_a_mad_mix:		; Para empujar; con acarreo, si
	ld a,(03f93h)		;4e9f   ; la altura de Mad Mix
	neg		;4ea2   ; la altura de Mad Mix, con el signo cambiado
	cp 008h		;4ea4   ; la altura de Mad Mix: 8?
	jr nc,esta_pegado_a_mad_mix_1		;4ea6   ; no: adelante, a 0x4EDD
	ld hl,(03e93h)		;4ea8   ; la X de Mad Mix
	push hl			;4eab   ; guarda HL: hace falta para otra cosa
	inc hl			;4eac   ; HL al byte siguiente de la X de Mad Mix
	inc hl			;4ead   ; HL al byte siguiente de la X de Mad Mix
	inc hl			;4eae   ; HL al byte siguiente de la X de Mad Mix
	and a			;4eaf   ; quita el acarreo antes de restar
	sbc hl,de		;4eb0   ; la X de Mad Mix - DE
	pop hl			;4eb2   ; HL otra vez, como en 0x4EAB
	jr c,esta_pegado_a_mad_mix_1		;4eb3   ; si: adelante, a 0x4EDD
	dec hl			;4eb5   ; HL, al byte de antes
	dec hl			;4eb6   ; HL, al byte de antes
	dec hl			;4eb7   ; HL, al byte de antes
	dec hl			;4eb8   ; HL, al byte de antes
	dec hl			;4eb9   ; HL, al byte de antes
	dec hl			;4eba   ; HL, al byte de antes
	dec hl			;4ebb   ; HL, al byte de antes
	dec hl			;4ebc   ; HL, al byte de antes
	sbc hl,de		;4ebd   ; HL - DE
	jr nc,esta_pegado_a_mad_mix_1		;4ebf   ; no: adelante, a 0x4EDD
	ld hl,(03e95h)		;4ec1   ; la Y de Mad Mix
	push hl			;4ec4   ; guarda HL: hace falta para otra cosa
	inc hl			;4ec5   ; HL al byte siguiente de la Y de Mad Mix
	inc hl			;4ec6   ; HL al byte siguiente de la Y de Mad Mix
	inc hl			;4ec7   ; HL al byte siguiente de la Y de Mad Mix
	inc hl			;4ec8   ; HL al byte siguiente de la Y de Mad Mix
	and a			;4ec9   ; quita el acarreo antes de restar
	sbc hl,bc		;4eca   ; la Y de Mad Mix - BC
	pop hl			;4ecc   ; HL otra vez, como en 0x4EC4
	jr c,esta_pegado_a_mad_mix_1		;4ecd   ; si: adelante, a 0x4EDD
	dec hl			;4ecf   ; HL, al byte de antes
	dec hl			;4ed0   ; HL, al byte de antes
	dec hl			;4ed1   ; HL, al byte de antes
	dec hl			;4ed2   ; HL, al byte de antes
	dec hl			;4ed3   ; HL, al byte de antes
	dec hl			;4ed4   ; HL, al byte de antes
	dec hl			;4ed5   ; HL, al byte de antes
	dec hl			;4ed6   ; HL, al byte de antes
	sbc hl,bc		;4ed7   ; HL - BC
	jr nc,esta_pegado_a_mad_mix_1		;4ed9   ; no: adelante, a 0x4EDD
	scf			;4edb   ; acarreo: esta_pegado_a_mad_mix dice que no
	ret			;4edc   ; sale con acarreo de esta_pegado_a_mad_mix
esta_pegado_a_mad_mix_1:
	and a			;4edd   ; sale sin acarreo, y con Z si A es cero
	ret			;4ede   ; sale con Z si A es cero, y sin acarreo de esta_pegado_a_mad_mix

; ----------------------------------------------------------------------
; DATOS como_se_frena_la_bola: Pasos por vuelta
;   0x4edf..0x4ef0  (17 bytes)
DATA_como_se_frena_la_bola:
	defb 004h,004h,003h,003h,003h,002h,002h,002h,002h,001h,001h,001h,001h,001h,001h,001h	; 4edf  ................
	defb 080h	; 4eef

; ----------------------------------------------------------------------
; DATOS dibujos_de_la_bola: Diecisiete por direccion
;   0x4ef0..0x4f34  (68 bytes)
DATA_dibujos_de_la_bola:
	defb 020h,01fh,01dh,020h,01eh,020h,020h,01fh,01eh,01dh,020h,020h,020h,020h,01fh,01eh	; 4ef0   .. .  ...    ..
	defb 01dh,01fh,020h,01dh,01fh,020h,01dh,01eh,01fh,020h,020h,01dh,01eh,01fh,020h,020h	; 4f00  .. .. ...  ...  
	defb 020h,01dh,09fh,0a0h,09dh,09fh,0a0h,09dh,09eh,09fh,0a0h,0a0h,09dh,09eh,09fh,0a0h	; 4f10   ...............
	defb 0a0h,0a0h,09dh,0a0h,09fh,09dh,0a0h,09eh,0a0h,0a0h,09fh,09eh,09dh,0a0h,0a0h,0a0h	; 4f20  ................
	defb 0a0h,09fh,09eh,09dh	; 4f30

; ----------------------------------------------------------------------
; DATOS rumbo_entre_los_que_haya: Rumbo entre los que haya
;   0x4f34..0x4f44  (16 bytes)
DATA_rumbo_entre_los_que_haya:
	defb 000h,001h,002h,001h,004h,004h,002h,002h,008h,008h,002h,001h,004h,004h,004h,008h	; 4f34  ................

; ======================================================================
; CODIGO 0x4f44..0x509a  (342 bytes)
; ======================================================================


se_tocan:		; Mad Mix y ese sitio, con acarreo; A, si esta detras
	ld hl,(03e93h)		;4f44   ; la X de Mad Mix
	dec hl			;4f47   ; HL, al byte de antes de la X de Mad Mix
	dec hl			;4f48   ; HL, al byte de antes de la X de Mad Mix
	dec hl			;4f49   ; HL, al byte de antes de la X de Mad Mix
	dec hl			;4f4a   ; HL, al byte de antes de la X de Mad Mix
	dec hl			;4f4b   ; HL, al byte de antes de la X de Mad Mix
	dec hl			;4f4c   ; HL, al byte de antes de la X de Mad Mix
	dec hl			;4f4d   ; HL, al byte de antes de la X de Mad Mix
	dec hl			;4f4e   ; HL, al byte de antes de la X de Mad Mix
	and a			;4f4f   ; quita el acarreo antes de restar
	sbc hl,de		;4f50   ; la X de Mad Mix - DE
	jr nc,se_tocan_3		;4f52   ; no: adelante, a 0x4F98
	ld hl,(03e93h)		;4f54   ; la X de Mad Mix
	inc hl			;4f57   ; HL al byte siguiente de la X de Mad Mix
	inc hl			;4f58   ; HL al byte siguiente de la X de Mad Mix
	inc hl			;4f59   ; HL al byte siguiente de la X de Mad Mix
	inc hl			;4f5a   ; HL al byte siguiente de la X de Mad Mix
	inc hl			;4f5b   ; HL al byte siguiente de la X de Mad Mix
	inc hl			;4f5c   ; HL al byte siguiente de la X de Mad Mix
	inc hl			;4f5d   ; HL al byte siguiente de la X de Mad Mix
	inc hl			;4f5e   ; HL al byte siguiente de la X de Mad Mix
	sbc hl,de		;4f5f   ; la X de Mad Mix - DE
	jr c,se_tocan_3		;4f61   ; si: adelante, a 0x4F98
	ld hl,(03e95h)		;4f63   ; la Y de Mad Mix
	dec hl			;4f66   ; HL, al byte de antes de la Y de Mad Mix
	dec hl			;4f67   ; HL, al byte de antes de la Y de Mad Mix
	dec hl			;4f68   ; HL, al byte de antes de la Y de Mad Mix
	dec hl			;4f69   ; HL, al byte de antes de la Y de Mad Mix
	and a			;4f6a   ; quita el acarreo antes de restar
	sbc hl,bc		;4f6b   ; la Y de Mad Mix - BC
	jr nc,se_tocan_3		;4f6d   ; no: adelante, a 0x4F98
	ld hl,(03e95h)		;4f6f   ; la Y de Mad Mix
	inc hl			;4f72   ; HL al byte siguiente de la Y de Mad Mix
	inc hl			;4f73   ; HL al byte siguiente de la Y de Mad Mix
	inc hl			;4f74   ; HL al byte siguiente de la Y de Mad Mix
	inc hl			;4f75   ; HL al byte siguiente de la Y de Mad Mix
	inc hl			;4f76   ; HL al byte siguiente de la Y de Mad Mix
	inc hl			;4f77   ; HL al byte siguiente de la Y de Mad Mix
	inc hl			;4f78   ; HL al byte siguiente de la Y de Mad Mix
	inc hl			;4f79   ; HL al byte siguiente de la Y de Mad Mix
	sbc hl,bc		;4f7a   ; la Y de Mad Mix - BC
	jr c,se_tocan_3		;4f7c   ; si: adelante, a 0x4F98
	ld a,(03fb9h)		;4f7e   ; que clase de bicho se mira
	cp 004h		;4f81   ; que clase de bicho se mira: 4?
	jr z,se_tocan_1		;4f83   ; si: adelante, a 0x4F8D: la Y de Mad Mix
	ld a,(ix+005h)		;4f85   ; lo que le queda de aplastado
	or (ix+007h)		;4f88   ; lo que le falta para salir del pozo
	jr nz,se_tocan_3		;4f8b   ; no: adelante, a 0x4F98
se_tocan_1:
	ld hl,(03e95h)		;4f8d   ; la Y de Mad Mix
	xor a			;4f90   ; A a cero, y sin acarreo
	sbc hl,bc		;4f91   ; la Y de Mad Mix - BC
	jr nc,se_tocan_2		;4f93   ; no: adelante, a 0x4F96
	inc a			;4f95
se_tocan_2:
	scf			;4f96   ; acarreo: se_tocan dice que no
	ret			;4f97   ; sale con acarreo de se_tocan
se_tocan_3:
	xor a			;4f98   ; A a cero y Z
	ret			;4f99   ; sale con A a cero y Z de se_tocan
mueve_la_vida_extra:		; La pompa con patas
	ld a,(03f2bh)		;4f9a   ; el estado de la vida extra
	and a			;4f9d   ; es cero? (el estado de la vida extra)
	ret z			;4f9e   ; sale de mueve_la_vida_extra si es cero: el estado de la vida extra
	ld de,(03f2ch)		;4f9f   ; el sitio de la vida extra
	ld bc,(03f2eh)		;4fa3   ; la Y de la vida extra
	dec a			;4fa7
	jr nz,huye_la_vida_extra		;4fa8   ; no: hay que ponerse justo encima
	ld a,000h		;4faa
	push bc			;4fac   ; guarda BC mientras llama a donde_se_ve
	push de			;4fad   ; guarda DE, que saldra en HL
	call donde_se_ve		;4fae   ; de sitio del mundo a sitio de la ventana
	pop hl			;4fb1   ; HL, con lo que habia en DE
	pop bc			;4fb2   ; BC otra vez: mad Mix y ese sitio, con acarreo
	jr c,pinta_la_vida_extra_4		;4fb3   ; si: adelante, a 0x5025: lo que le queda a la vida extra
	push de			;4fb5   ; guarda DE mientras llama a se_tocan
	ex de,hl			;4fb6   ; HL pasa a DE, y al reves
	call se_tocan		;4fb7   ; mad Mix y ese sitio, con acarreo
	pop de			;4fba   ; DE otra vez: la altura de Mad Mix
	ld c,a			;4fbb
	jr nc,pinta_la_vida_extra		;4fbc   ; no: da saltitos
	ld a,(03f93h)		;4fbe   ; la altura de Mad Mix
	neg		;4fc1   ; la altura de Mad Mix, con el signo cambiado
	cp 008h		;4fc3   ; la altura de Mad Mix: 8?
	jr nc,pinta_la_vida_extra		;4fc5   ; no: da saltitos
	ld a,d			;4fc7
	add a,008h		;4fc8   ; A + 8
	ld d,a			;4fca
	ld a,022h		;4fcb
	ld c,002h		;4fcd
	call apunta_una_figura		;4fcf   ; en la lista, por orden de fondo
	xor a			;4fd2   ; A a cero, para si la vida extra ha pasado justo por debajo
	ld (0509bh),a		;4fd3   ; guarda si la vida extra ha pasado justo por debajo
	ld a,002h		;4fd6   ; 2, para el estado de la vida extra
	ld (03f2bh),a		;4fd8   ; guarda el estado de la vida extra
	ld a,(03f92h)		;4fdb   ; hacia donde va Mad Mix
	ld (03f32h),a		;4fde   ; guarda hacia donde va la vida extra
	ld a,005h		;4fe1   ; 5, para el sonido pedido
	ld (0a7ddh),a		;4fe3   ; guarda el sonido pedido
	ld a,002h		;4fe6
	ld de,(03f2ch)		;4fe8   ; el sitio de la vida extra
	ld bc,(03f2eh)		;4fec   ; la Y de la vida extra
	jr huye_la_vida_extra_1		;4ff0   ; adelante, a 0x5028: lo que le queda a la vida extra
pinta_la_vida_extra:		; Da saltitos
	ld a,d			;4ff2
	add a,008h		;4ff3   ; A + 8
	ld d,a			;4ff5
	ld a,021h		;4ff6
	ld c,002h		;4ff8
	call apunta_una_figura		;4ffa   ; en la lista, por orden de fondo
	ld hl,0509dh		;4ffd   ; saltitos de la vida extra
pinta_la_vida_extra_1:
	ld a,(03f91h)		;5000   ; el paso de la animacion
	and 007h		;5003   ; el paso de la animacion: solo los bits de 7
	add a,l			;5005   ; HL + A, sin tocar otros registros: saltitos de la vida extra
	ld l,a			;5006   ; L, ya sumado
	adc a,h			;5007   ; el acarreo pasa a H
	sub l			;5008   ; sin contar L dos veces
	ld h,a			;5009   ; H, ya sumado: HL listo
	ld a,d			;500a
	add a,(hl)			;500b
	ld d,a			;500c
	ld a,(03f32h)		;500d   ; hacia donde va la vida extra
	ld b,a			;5010   ; hacia donde va la vida extra, a B
	and 009h		;5011   ; hacia donde va la vida extra: solo los bits de 9
	ld a,b			;5013   ; hacia donde va la vida extra, a A
	ld b,025h		;5014
	jr z,pinta_la_vida_extra_2		;5016   ; si: adelante, a 0x5019
	inc b			;5018
pinta_la_vida_extra_2:
	and 00ch		;5019   ; hacia donde va la vida extra: solo los bits de 0x0C
	ld a,b			;501b
	jr z,pinta_la_vida_extra_3		;501c   ; si: adelante, a 0x5020: en la lista, por orden de fondo
	or 080h		;501e   ; A, con los bits de 0x80 puestos
pinta_la_vida_extra_3:
	ld c,001h		;5020
	call apunta_una_figura		;5022   ; en la lista, por orden de fondo
pinta_la_vida_extra_4:
	ret			;5025   ; fin de pinta_la_vida_extra
huye_la_vida_extra:		; Hay que ponerse justo encima
	ld a,001h		;5026
huye_la_vida_extra_1:
	ld hl,(03f30h)		;5028   ; lo que le queda a la vida extra
	dec hl			;502b   ; HL, al byte de antes de lo que le queda a la vida extra
	ld (03f30h),hl		;502c   ; guarda lo que le queda a la vida extra
	and a			;502f   ; quita el acarreo antes de restar
	adc hl,hl		;5030   ; lo que le queda a la vida extra + lo que le queda a la vida extra
	jr nz,huye_la_vida_extra_2		;5032   ; no: adelante, a 0x5039: el sitio de la vida extra
	xor a			;5034   ; A a cero, para el estado de la vida extra
	ld (03f2bh),a		;5035   ; guarda el estado de la vida extra
	ret			;5038   ; fin de huye_la_vida_extra
huye_la_vida_extra_2:
	ld ix,03f2ch		;5039   ; el sitio de la vida extra
	call rueda		;503d   ; B pasos, rebotando
	ld a,000h		;5040
	push bc			;5042   ; guarda BC mientras llama a donde_se_ve
	push de			;5043   ; guarda DE, que saldra en HL
	call donde_se_ve		;5044   ; de sitio del mundo a sitio de la ventana
	pop hl			;5047   ; HL, con lo que habia en DE
	pop bc			;5048   ; BC otra vez, como en 0x5042
	ret c			;5049   ; sale de huye_la_vida_extra si hay acarreo: de sitio del mundo a sitio de la ventana
	ld a,e			;504a
	cp 060h		;504b   ; 0x60?
	jr c,huye_la_vida_extra_3		;504d   ; si: adelante, a 0x5058: solo si esta en medio de la ventana
	cp 084h		;504f   ; 0x84?
	jr nc,huye_la_vida_extra_3		;5051   ; no: adelante, a 0x5058: solo si esta en medio de la ventana
	ld a,001h		;5053   ; 1, para si la vida extra ha pasado justo por debajo
	ld (0509bh),a		;5055   ; guarda si la vida extra ha pasado justo por debajo
huye_la_vida_extra_3:
	push de			;5058   ; solo si esta en medio de la ventana, debajo de Mad Mix: con rozarla no basta
	ex de,hl			;5059   ; HL pasa a DE: solo si esta en medio de la ventana
	call se_tocan		;505a   ; mad Mix y ese sitio, con acarreo
	pop de			;505d   ; DE otra vez: la altura de Mad Mix
	ld c,a			;505e
	jr nc,huye_la_vida_extra_4		;505f   ; no: adelante, a 0x5094: saltitos al huir
	ld a,(03f93h)		;5061   ; la altura de Mad Mix
	neg		;5064   ; la altura de Mad Mix, con el signo cambiado
	cp 008h		;5066   ; la altura de Mad Mix: 8?
	jr nc,huye_la_vida_extra_4		;5068   ; no: adelante, a 0x5094: saltitos al huir
	ld a,(0509bh)		;506a   ; si la vida extra ha pasado justo por debajo
	and a			;506d   ; es cero? (si la vida extra ha pasado justo por debajo)
	jr z,huye_la_vida_extra_4		;506e   ; si: adelante, a 0x5094: saltitos al huir
	ld hl,00001h		;5070   ; se acaba
	ld (03f30h),hl		;5073   ; guarda lo que le queda a la vida extra
	ld hl,03e78h		;5076   ; las vidas
	ld a,(hl)			;5079   ; lee las vidas
	cp 004h		;507a   ; hasta cuatro
	jr nc,huye_la_vida_extra_4		;507c   ; no: adelante, a 0x5094: saltitos al huir
	inc (hl)			;507e   ; las vidas + 1
	ld a,007h		;507f   ; 7, para el color del borde, dentro del ld
	ld (0559dh),a		;5081   ; guarda el color del borde, dentro del ld
	ld a,004h		;5084   ; 4, para el sonido pedido
	ld (0a7ddh),a		;5086   ; guarda el sonido pedido
	call pinta_las_vidas		;5089   ; hasta cuatro caras, abajo
	xor a			;508c   ; A a cero, para el que esta en IX, con la lista A
	ld ix,03f2ch		;508d   ; el sitio de la vida extra
	call revienta		;5091   ; el que esta en IX, con la lista A
huye_la_vida_extra_4:
	ld hl,050a5h		;5094   ; saltitos al huir
	jp pinta_la_vida_extra_1		;5097   ; atras, a 0x5000: el paso de la animacion

; ----------------------------------------------------------------------
; DATOS suelto_509A: Un ret al que no se llega
;   0x509a..0x509b  (1 bytes)
DATA_suelto_509A:
	defb 0c9h	; 509a

; ----------------------------------------------------------------------
; DATOS variables_509B: si la vida extra ha pasado justo por debajo; si el de
;   la prisa ha pasado justo por debajo
;   0x509b..0x509d  (2 bytes)
DATA_variables_509B:
	defb 000h,000h	; 509b

; ----------------------------------------------------------------------
; DATOS saltitos_de_la_vida_extra: Saltitos de la vida extra
;   0x509d..0x50a5  (8 bytes)
DATA_saltitos_de_la_vida_extra:
	defb 005h,005h,004h,004h,003h,003h,004h,004h	; 509d  ........

; ----------------------------------------------------------------------
; DATOS saltitos_al_huir: Saltitos al huir
;   0x50a5..0x50ad  (8 bytes)
DATA_saltitos_al_huir:
	defb 005h,006h,008h,00bh,00fh,00bh,008h,006h	; 50a5  ........

; ======================================================================
; CODIGO 0x50ad..0x51a2  (245 bytes)
; ======================================================================


mueve_al_de_la_prisa:		; El que sale cada tantas bolas
	ld a,004h		;50ad   ; 4, para que clase de bicho se mira
	ld (03fb9h),a		;50af   ; guarda que clase de bicho se mira
	ld a,(03fb5h)		;50b2   ; el estado del de la prisa
	and a			;50b5   ; es cero? (el estado del de la prisa)
	ret z			;50b6   ; sale de mueve_al_de_la_prisa si es cero: el estado del de la prisa
	dec a			;50b7
	ld de,(051a2h)		;50b8   ; el sitio del de la prisa
	ld bc,(051a4h)		;50bc   ; la Y del de la prisa
	jr nz,mira_si_deja_una_bola		;50c0   ; no: al irse, en suelo vacio
	ld a,(03f92h)		;50c2   ; hacia donde va Mad Mix
	ld (051a8h),a		;50c5   ; guarda hacia donde va el de la prisa
	ld a,096h		;50c8   ; ciento cincuenta vueltas
	ld (03fb6h),a		;50ca   ; guarda lo que le queda al de la prisa
	ld de,(03e93h)		;50cd   ; la X de Mad Mix
	ld bc,(03e95h)		;50d1   ; la Y de Mad Mix
	ld (051a2h),de		;50d5   ; guarda el sitio del de la prisa
	ld (051a4h),bc		;50d9   ; guarda la Y del de la prisa
	ld a,002h		;50dd   ; 2, para el estado del de la prisa
	ld (03fb5h),a		;50df   ; guarda el estado del de la prisa
	ld a,003h		;50e2
	jr gasta_su_tiempo		;50e4   ; ciento cincuenta vueltas
mira_si_deja_una_bola:		; Al irse, en suelo vacio
	ld a,(03fb6h)		;50e6   ; lo que le queda al de la prisa
	cp 014h		;50e9   ; lo que le queda al de la prisa: 0x14?
	jr nc,mira_si_deja_una_bola_1		;50eb   ; no: adelante, a 0x5106: lo que le queda al de la prisa
	ld a,e			;50ed   ; el sitio del de la prisa, byte bajo, a A
	and 00fh		;50ee   ; el sitio del de la prisa, byte bajo: solo los bits de 0x0F
	cp 008h		;50f0   ; el sitio del de la prisa, byte bajo: 8?
	jr nz,mira_si_deja_una_bola_1		;50f2   ; no: adelante, a 0x5106: lo que le queda al de la prisa
	call casilla_del_sitio		;50f4   ; HL, la de DE, BC
	ld a,(hl)			;50f7   ; lee el byte que toca
	and a			;50f8   ; mira si A es cero
	jr nz,mira_si_deja_una_bola_1		;50f9   ; no: adelante, a 0x5106: lo que le queda al de la prisa
	ld (hl),001h		;50fb   ; donde se habia comido, deja otra
	ld hl,(03e8bh)		;50fd   ; las bolas comidas
	dec hl			;5100   ; HL, al byte de antes de las bolas comidas
	ld (03e8bh),hl		;5101   ; guarda las bolas comidas
	jr se_va_el_de_la_prisa		;5104   ; revienta sin puntos
mira_si_deja_una_bola_1:
	ld a,001h		;5106   ; 1, para lo que le queda al de la prisa
gasta_su_tiempo:		; Ciento cincuenta vueltas
	ld l,a			;5108
	ld a,(03fb6h)		;5109   ; lo que le queda al de la prisa
	dec a			;510c   ; lo que le queda al de la prisa - 1
	ld (03fb6h),a		;510d   ; guarda lo que le queda al de la prisa
	ld a,l			;5110
	jr nz,corre_el_de_la_prisa		;5111   ; no: si lo alcanzas, corres tu
se_va_el_de_la_prisa:		; Revienta sin puntos
	xor a			;5113   ; A a cero, para el estado del de la prisa
	ld (03fb5h),a		;5114   ; guarda el estado del de la prisa
	ld ix,051a2h		;5117   ; el sitio del de la prisa
	jp revienta		;511b   ; el que esta en IX, con la lista A
corre_el_de_la_prisa:		; Si lo alcanzas, corres tu
	ld ix,051a2h		;511e   ; el sitio del de la prisa
	call rueda		;5122   ; B pasos, rebotando
	ld a,000h		;5125
	push bc			;5127   ; guarda BC mientras llama a donde_se_ve
	push de			;5128   ; guarda DE, que saldra en HL
	call donde_se_ve		;5129   ; de sitio del mundo a sitio de la ventana
	pop hl			;512c   ; HL, con lo que habia en DE
	pop bc			;512d   ; BC otra vez: mad Mix y ese sitio, con acarreo
	ret c			;512e   ; sale de corre_el_de_la_prisa si hay acarreo: de sitio del mundo a sitio de la ventana
	push de			;512f   ; guarda DE mientras llama a se_tocan
	ex de,hl			;5130   ; HL pasa a DE, y al reves
	call se_tocan		;5131   ; mad Mix y ese sitio, con acarreo
	pop de			;5134   ; DE otra vez: la altura de Mad Mix
	ld c,a			;5135
	jr nc,corre_el_de_la_prisa_1		;5136   ; no: adelante, a 0x514F
	ld a,(03f93h)		;5138   ; la altura de Mad Mix
	neg		;513b   ; la altura de Mad Mix, con el signo cambiado
	cp 008h		;513d   ; la altura de Mad Mix: 8?
	jr nc,corre_el_de_la_prisa_1		;513f   ; no: adelante, a 0x514F
	ld a,(0509ch)		;5141   ; si el de la prisa ha pasado justo por debajo
	and a			;5144   ; es cero? (si el de la prisa ha pasado justo por debajo)
	jr z,corre_el_de_la_prisa_1		;5145   ; si: adelante, a 0x514F
	ld a,(03e99h)		;5147   ; lo mismo que dura el poder
	ld (03fa7h),a		;514a   ; guarda lo que queda de prisa
	jr se_va_el_de_la_prisa		;514d   ; revienta sin puntos
corre_el_de_la_prisa_1:
	ld a,e			;514f
	cp 060h		;5150   ; 0x60?
	jr c,pinta_al_de_la_prisa		;5152   ; si: pinta al de la prisa
	cp 084h		;5154   ; 0x84?
	jr nc,pinta_al_de_la_prisa		;5156   ; no: pinta al de la prisa
	ld a,001h		;5158   ; 1, para si el de la prisa ha pasado justo por debajo
	ld (0509ch),a		;515a   ; guarda si el de la prisa ha pasado justo por debajo
pinta_al_de_la_prisa:		; Pinta al de la prisa
	ld a,0ffh		;515d
	ld c,003h		;515f
	call apunta_una_figura		;5161   ; en la lista, por orden de fondo
	ld a,d			;5164
	add a,00eh		;5165   ; A + 0x0E
	ld d,a			;5167
	ld a,(051a8h)		;5168   ; hacia donde va el de la prisa
	ld b,a			;516b   ; hacia donde va el de la prisa, a B
	and 009h		;516c   ; hacia donde va el de la prisa: solo los bits de 9
	ld hl,051a9h		;516e   ; de frente
	jr nz,pinta_al_de_la_prisa_1		;5171   ; no: adelante, a 0x5176
	ld hl,051b2h		;5173   ; dibujos del de la prisa de espaldas
pinta_al_de_la_prisa_1:
	ld a,b			;5176   ; hacia donde va el de la prisa, a A
	and 00ah		;5177   ; hacia donde va el de la prisa: solo los bits de 0x0A
	ld b,000h		;5179
	jr z,pinta_al_de_la_prisa_2		;517b   ; si: adelante, a 0x517F: de la misma figura
	ld b,080h		;517d
pinta_al_de_la_prisa_2:
	ld a,(hl)			;517f   ; lee dibujos del de la prisa de espaldas
	xor b			;5180   ; dibujos del de la prisa de espaldas, comparado, bit a bit, con B
	push hl			;5181   ; guarda HL mientras llama a apunta_otra_parte
	call apunta_otra_parte		;5182   ; de la misma figura
	pop hl			;5185   ; HL otra vez, como en 0x5181
	inc hl			;5186   ; HL al byte siguiente, para la proxima
	ld a,d			;5187
	add a,008h		;5188   ; A + 8
	ld d,a			;518a
	ld a,(03fb7h)		;518b   ; el paso del de la prisa
	inc a			;518e   ; el paso del de la prisa + 1
	cp 005h		;518f   ; el paso del de la prisa: 5?
	jr c,pinta_al_de_la_prisa_3		;5191   ; si: adelante, a 0x5194: el paso del de la prisa
	xor a			;5193   ; A a cero, para el paso del de la prisa
pinta_al_de_la_prisa_3:
	ld (03fb7h),a		;5194   ; guarda el paso del de la prisa
	add a,l			;5197   ; HL + A, sin tocar otros registros
	ld l,a			;5198   ; L, ya sumado
	adc a,h			;5199   ; el acarreo pasa a H
	sub l			;519a   ; sin contar L dos veces
	ld h,a			;519b   ; H, ya sumado: HL listo
	ld a,(hl)			;519c   ; lee el byte que toca
	xor b			;519d
	call apunta_otra_parte		;519e   ; de la misma figura
	ret			;51a1   ; fin de pinta_al_de_la_prisa

; ----------------------------------------------------------------------
; DATOS variables_51A2: el sitio del de la prisa; la Y del de la prisa
;   0x51a2..0x51a6  (4 bytes)
DATA_variables_51A2:
	defb 000h,000h,000h,000h	; 51a2

; ----------------------------------------------------------------------
; DATOS suelto_51A6: Suelto 51a6
;   0x51a6..0x51a8  (2 bytes)
DATA_suelto_51A6:
	defb 000h,000h	; 51a6

; ----------------------------------------------------------------------
; DATOS var_51A8: Hacia donde va el de la prisa
;   0x51a8..0x51a9  (1 bytes)
DATA_var_51A8:
	defb 000h	; 51a8

; ----------------------------------------------------------------------
; DATOS dibujos_del_de_la_prisa: De frente
;   0x51a9..0x51b2  (9 bytes)
DATA_dibujos_del_de_la_prisa:
	defb 028h,029h,02ah,02bh,02ch,02dh,029h,029h,029h	; 51a9  ()*+,-)))

; ----------------------------------------------------------------------
; DATOS dibujos_del_de_la_prisa_de_espaldas: Dibujos del de la prisa de
;   espaldas
;   0x51b2..0x51bb  (9 bytes)
DATA_dibujos_del_de_la_prisa_de_espaldas:
	defb 027h,029h,02ah,02bh,02ch,02dh,029h,029h,029h	; 51b2  ')*+,-)))

; ======================================================================
; CODIGO 0x51bb..0x52ac  (241 bytes)
; ======================================================================


mueve_las_macetas:		; Con una encima del pozo no sale nadie
	xor a			;51bb   ; A a cero, para si un pozo esta tapado
	ld (03fb0h),a		;51bc   ; guarda si un pozo esta tapado
	ld ix,03f68h		;51bf   ; las macetas
	ld a,(03f67h)		;51c3   ; cuantas macetas
	and a			;51c6   ; es cero? (cuantas macetas)
	ret z			;51c7   ; sale de mueve_las_macetas si es cero: cuantas macetas
	ld b,a			;51c8
mueve_las_macetas_1:
	push bc			;51c9   ; guarda BC mientras llama a una_maceta y donde_se_ve
	ld a,(ix+007h)		;51ca   ; la altura; 0x80, se ha ido
	cp 080h		;51cd   ; la altura; 0x80, se ha ido: 0x80?
	jr z,mueve_las_macetas_2		;51cf   ; si: adelante, a 0x51F3
	call una_maceta		;51d1   ; se empuja
	ld a,(ix+007h)		;51d4   ; la altura; 0x80, se ha ido
	add a,006h		;51d7   ; la altura; 0x80, se ha ido + 6
	push bc			;51d9   ; guarda BC mientras llama a donde_se_ve
	push de			;51da   ; guarda DE, que saldra en HL
	call donde_se_ve		;51db   ; de sitio del mundo a sitio de la ventana
	pop hl			;51de   ; HL, con lo que habia en DE
	pop bc			;51df   ; BC otra vez: mad Mix y ese sitio, con acarreo
	jr c,mueve_las_macetas_2		;51e0   ; si: adelante, a 0x51F3
	push de			;51e2   ; guarda DE mientras llama a se_tocan
	ex de,hl			;51e3   ; HL pasa a DE, y al reves
	call se_tocan		;51e4   ; mad Mix y ese sitio, con acarreo
	pop de			;51e7   ; DE otra vez, como en 0x51E2
	ld a,d			;51e8
	add a,000h		;51e9   ; A + 0
	ld d,a			;51eb
	ld a,02eh		;51ec
	ld c,001h		;51ee
	call apunta_una_figura		;51f0   ; en la lista, por orden de fondo
mueve_las_macetas_2:
	ld bc,00008h		;51f3   ; 8: para sumarlo
	add ix,bc		;51f6   ; IX, 8 mas: a lo que sigue
	pop bc			;51f8   ; BC otra vez, como en 0x51C9
	djnz mueve_las_macetas_1		;51f9   ; repite desde 0x51C9, B vueltas: la altura; 0x80, se ha ido
	ret			;51fb   ; fin de mueve_las_macetas
una_maceta:		; Se empuja; en el pozo se queda y al final salta por los aires
	ld e,(ix+000h)		;51fc   ; la X de la maceta
	ld d,(ix+001h)		;51ff   ; la X, byte alto
	ld c,(ix+002h)		;5202   ; la Y de la maceta
	ld b,(ix+003h)		;5205   ; la Y, byte alto
	ld a,(ix+007h)		;5208   ; la altura; 0x80, se ha ido
	and a			;520b   ; es cero? (la altura; 0x80, se ha ido)
	jr nz,maceta_en_el_pozo		;520c   ; no: su lista de tiempos y alturas
	ld a,(052ach)		;520e   ; la cuenta de la maceta
	and a			;5211   ; es cero? (la cuenta de la maceta)
	jr nz,mira_si_la_empujan		;5212   ; no: mira si la empujan
	ld hl,(03f33h)		;5214   ; justo encima del pozo
	and a			;5217   ; quita el acarreo antes de restar
	sbc hl,de		;5218   ; la X del primer pozo - DE
	jr nz,una_maceta_1		;521a   ; no: adelante, a 0x5224: la X del segundo pozo
	ld hl,(03f35h)		;521c   ; la Y del primer pozo
	and a			;521f   ; quita el acarreo antes de restar
	sbc hl,bc		;5220   ; la Y del primer pozo - BC
	jr z,encaja_en_el_pozo		;5222   ; si: encaja en el pozo
una_maceta_1:
	ld hl,(03f37h)		;5224   ; la X del segundo pozo
	and a			;5227   ; quita el acarreo antes de restar
	sbc hl,de		;5228   ; la X del segundo pozo - DE
	jr nz,mira_si_la_empujan		;522a   ; no: mira si la empujan
	ld hl,(03f39h)		;522c   ; la Y del segundo pozo
	and a			;522f   ; quita el acarreo antes de restar
	sbc hl,bc		;5230   ; la Y del segundo pozo - BC
	jr nz,mira_si_la_empujan		;5232   ; no: mira si la empujan
encaja_en_el_pozo:		; Encaja en el pozo
	ld a,003h		;5234   ; 3, para el sonido pedido
	ld (0a7ddh),a		;5236   ; guarda el sonido pedido
	ld hl,052b3h		;5239   ; cuanto dura y a que altura
	jr paso_de_la_maceta		;523c   ; paso de la maceta
mira_si_la_empujan:		; Mira si la empujan
	ld a,(ix+006h)		;523e   ; hacia donde la empujan
	and a			;5241   ; es cero? (hacia donde la empujan)
	jr nz,mira_si_la_empujan_1		;5242   ; no: adelante, a 0x5260: por donde va su lista
	ld a,(03f93h)		;5244   ; la altura de Mad Mix
	neg		;5247   ; la altura de Mad Mix, con el signo cambiado
	cp 00ah		;5249   ; la altura de Mad Mix: 0x0A?
	ret nc			;524b   ; sale de mira_si_la_empujan si es mayor o igual (la altura de Mad Mix)
	call esta_pegado_a_mad_mix		;524c   ; para empujar
	ret nc			;524f   ; sale de mira_si_la_empujan si esta_pegado_a_mad_mix vuelve con NC
	ld a,(03f92h)		;5250   ; hacia donde va Mad Mix
	ld (ix+006h),a		;5253   ; guarda hacia donde la empujan
	ld hl,052adh		;5256   ; pasos por vuelta
	ld a,00ch		;5259   ; 0x0C, para el sonido pedido
	ld (0a7ddh),a		;525b   ; guarda el sonido pedido
	jr mira_si_la_empujan_2		;525e   ; adelante, a 0x5266: por donde va su lista
mira_si_la_empujan_1:
	ld l,(ix+004h)		;5260   ; por donde va su lista
	ld h,(ix+005h)		;5263   ; su lista, byte alto
mira_si_la_empujan_2:
	ld a,(hl)			;5266   ; lee pasos por vuelta
	cp 080h		;5267   ; 0x80?
	jr z,mira_si_la_empujan_4		;5269   ; si: adelante, a 0x5275
	inc hl			;526b   ; HL al byte siguiente de pasos por vuelta
	ld (ix+004h),l		;526c   ; guarda por donde va su lista
	ld (ix+005h),h		;526f   ; guarda su lista, byte alto
mira_si_la_empujan_3:
	jp rueda		;5272   ; B pasos, rebotando
mira_si_la_empujan_4:
	ld a,c			;5275   ; la Y de la maceta, a A
	and 00fh		;5276   ; la Y de la maceta: solo los bits de 0x0F
	ld a,001h		;5278   ; 1, para hacia donde la empujan
	jr nz,mira_si_la_empujan_3		;527a   ; no: atras, a 0x5272: B pasos, rebotando
	ld a,e			;527c   ; la X de la maceta, a A
	and 00fh		;527d   ; la X de la maceta: solo los bits de 0x0F
	ld a,001h		;527f   ; 1, para hacia donde la empujan
	jr nz,mira_si_la_empujan_3		;5281   ; no: atras, a 0x5272: B pasos, rebotando
	xor a			;5283   ; A a cero, para hacia donde la empujan
	ld (ix+006h),a		;5284   ; guarda hacia donde la empujan
	ld (052ach),a		;5287   ; guarda la cuenta de la maceta
	ret			;528a   ; fin de mira_si_la_empujan
maceta_en_el_pozo:		; Su lista de tiempos y alturas
	ld a,001h		;528b   ; 1, para si un pozo esta tapado
	ld (03fb0h),a		;528d   ; guarda si un pozo esta tapado
	ld hl,052ach		;5290   ; la cuenta de la maceta
	dec (hl)			;5293   ; la cuenta de la maceta - 1
	ret nz			;5294   ; sale de maceta_en_el_pozo si no es cero: la cuenta de la maceta
	ld l,(ix+004h)		;5295   ; por donde va su lista
	ld h,(ix+005h)		;5298   ; su lista, byte alto
paso_de_la_maceta:		; Paso de la maceta
	ld a,(hl)			;529b   ; lee la cuenta de la maceta
	ld (052ach),a		;529c   ; guarda la cuenta de la maceta
	inc hl			;529f   ; HL al byte siguiente de la cuenta de la maceta
	ld a,(hl)			;52a0   ; lee la cuenta de la maceta
	inc hl			;52a1   ; HL al byte siguiente de la cuenta de la maceta
	ld (ix+004h),l		;52a2   ; guarda por donde va su lista
	ld (ix+005h),h		;52a5   ; guarda su lista, byte alto
	ld (ix+007h),a		;52a8   ; guarda la altura; 0x80, se ha ido
	ret			;52ab   ; fin de paso_de_la_maceta

; ----------------------------------------------------------------------
; DATOS var_52AC: La cuenta de la maceta
;   0x52ac..0x52ad  (1 bytes)
DATA_var_52AC:
	defb 000h	; 52ac

; ----------------------------------------------------------------------
; DATOS empujon_a_la_maceta: Pasos por vuelta
;   0x52ad..0x52b3  (6 bytes)
DATA_empujon_a_la_maceta:
	defb 003h,002h,001h,001h,001h,080h	; 52ad

; ----------------------------------------------------------------------
; DATOS maceta_en_el_pozo_paso_a_paso: Cuanto dura y a que altura
;   0x52b3..0x5303  (80 bytes)
DATA_maceta_en_el_pozo_paso_a_paso:
	defb 001h,004h,001h,008h,001h,00ah,001h,00bh,050h,00ch,001h,00ah,001h,00bh,028h,00ch	; 52b3  ........P.....(.
	defb 001h,00ah,001h,00bh,028h,00ch,001h,00ah,001h,00bh,028h,00ch,001h,00ah,001h,00bh	; 52c3  ....(.....(.....
	defb 028h,00ch,001h,006h,001h,004h,001h,006h,03ch,00ch,001h,006h,001h,004h,001h,006h	; 52d3  (.......<.......
	defb 03ch,00ch,001h,006h,001h,004h,001h,006h,03ch,00ch,001h,0ech,001h,0d4h,001h,0c0h	; 52e3  <.......<.......
	defb 001h,0b0h,001h,0a4h,001h,09ch,001h,094h,001h,090h,001h,08fh,001h,08dh,000h,080h	; 52f3  ................

; ======================================================================
; CODIGO 0x5303..0x5399  (150 bytes)
; ======================================================================


pinta_el_pozo:		; El que este mas cerca de la vista
	ld de,(03f37h)		;5303   ; la X del segundo pozo
	ld bc,(03f39h)		;5307   ; la Y del segundo pozo
	ld a,d			;530b   ; la X del segundo pozo, byte alto, a A
	and a			;530c   ; mira si A es cero
	call nz,pinta_el_pozo_1		;530d   ; adelante, a 0x5318: de sitio del mundo a sitio de la ventana
	ld de,(03f33h)		;5310   ; la X del primer pozo
	ld bc,(03f35h)		;5314   ; la Y del primer pozo
pinta_el_pozo_1:
	ld a,018h		;5318
	push bc			;531a   ; guarda BC mientras llama a donde_se_ve
	push de			;531b   ; guarda DE, que saldra en HL
	call donde_se_ve		;531c   ; de sitio del mundo a sitio de la ventana
	pop hl			;531f   ; HL, con lo que habia en DE
	pop bc			;5320   ; BC otra vez: con su mascara
	jr c,pinta_el_pozo_2		;5321   ; si: adelante, a 0x532A: lo que queda de guante
	ld c,001h		;5323
	ld a,02fh		;5325
	call pinta_una_figura		;5327   ; con su mascara
pinta_el_pozo_2:
	ret			;532a   ; fin de pinta_el_pozo
pinta_el_guante:		; Y el muelle
	ld hl,03fach		;532b   ; lo que queda de guante
	ld a,(hl)			;532e   ; lee lo que queda de guante
	and a			;532f   ; mira si A es cero
	ret z			;5330   ; sale de pinta_el_guante si es cero
	dec (hl)			;5331   ; lo que queda de guante - 1
	call salta_con_el_guante		;5332   ; mad Mix, por los aires
	ld de,(03e93h)		;5335   ; la X de Mad Mix
	ld bc,(03e95h)		;5339   ; la Y de Mad Mix
	ld a,000h		;533d
	push bc			;533f   ; guarda BC mientras llama a donde_se_ve
	push de			;5340   ; guarda DE, que saldra en HL
	call donde_se_ve		;5341   ; de sitio del mundo a sitio de la ventana
	pop hl			;5344   ; HL, con lo que habia en DE
	pop bc			;5345   ; BC otra vez, como en 0x533F
	jr c,pinta_el_guante_1		;5346   ; si: adelante, a 0x5377: salto con el guante
	push de			;5348   ; guarda DE mientras llama a apunta_una_figura y apunta_otra_parte
	ld c,000h		;5349
	ld a,d			;534b
	add a,010h		;534c   ; A + 0x10
	ld d,a			;534e
	ld a,031h		;534f
	ld c,003h		;5351
	call apunta_una_figura		;5353   ; en la lista, por orden de fondo
	ld a,d			;5356
	add a,008h		;5357   ; A + 8
	ld d,a			;5359
	ld a,031h		;535a
	call apunta_otra_parte		;535c   ; de la misma figura
	pop de			;535f   ; DE otra vez: lo que queda de guante
	ld a,(03fach)		;5360   ; lo que queda de guante
	ld l,a			;5363   ; lo que queda de guante, a L
	ld a,014h		;5364   ; 0x14 menos lo que queda de guante
	sub l			;5366   ; 0x14 menos lo que queda de guante - lo que queda de guante
	ld hl,053aeh		;5367   ; temblor del guante
	add a,l			;536a   ; HL + A, sin tocar otros registros: temblor del guante
	ld l,a			;536b   ; L, ya sumado
	adc a,h			;536c   ; el acarreo pasa a H
	sub l			;536d   ; sin contar L dos veces
	ld h,a			;536e   ; H, ya sumado: HL listo
	ld a,d			;536f
	add a,(hl)			;5370
	ld d,a			;5371
	ld a,030h		;5372
	call apunta_otra_parte		;5374   ; de la misma figura
pinta_el_guante_1:
	ret			;5377   ; fin de pinta_el_guante
salta_con_el_guante:		; Mad Mix, por los aires
	ld a,014h		;5378   ; 0x14 menos .
	sub (hl)			;537a   ; 0x14 menos . - .
	push af			;537b   ; guarda A y banderas: hace falta para otra cosa (salto con el guante)
	ld hl,05399h		;537c   ; salto con el guante
	add a,l			;537f   ; HL + A, sin tocar otros registros: salto con el guante
	ld l,a			;5380   ; L, ya sumado
	adc a,h			;5381   ; el acarreo pasa a H
	sub l			;5382   ; sin contar L dos veces
	ld h,a			;5383   ; H, ya sumado: HL listo
	ld a,(03f90h)		;5384   ; la linea en que se pinta el pie
	sub (hl)			;5387   ; la linea en que se pinta el pie - .
	ld (03f90h),a		;5388   ; guarda la linea en que se pinta el pie
	pop af			;538b   ; A y banderas otra vez, como en 0x537B
	ld hl,054dah		;538c
	add a,l			;538f   ; HL + A, sin tocar otros registros
	ld l,a			;5390   ; L, ya sumado
	adc a,h			;5391   ; el acarreo pasa a H
	sub l			;5392   ; sin contar L dos veces
	ld h,a			;5393   ; H, ya sumado: HL listo
	ld a,(hl)			;5394   ; lee el byte que toca: que dibujo del cuerpo toca
	ld (03f9dh),a		;5395   ; guarda que dibujo del cuerpo toca
	ret			;5398   ; fin de salta_con_el_guante

; ----------------------------------------------------------------------
; DATOS salto_con_el_guante: Salto con el guante
;   0x5399..0x53ae  (21 bytes)
DATA_salto_con_el_guante:
	defb 01ah,018h,016h,012h,00fh,00ch,008h,004h,001h,000h,000h,000h,000h,000h,000h,000h	; 5399  ................
	defb 000h,000h,000h,000h,0c9h	; 53a9

; ----------------------------------------------------------------------
; DATOS temblor_del_guante: Temblor del guante
;   0x53ae..0x53c4  (22 bytes)
DATA_temblor_del_guante:
	defb 0fch,004h,0fdh,003h,0feh,002h,0feh,002h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h	; 53ae  ................
	defb 000h,000h,000h,000h,000h,000h	; 53be

; ======================================================================
; CODIGO 0x53c4..0x54bd  (249 bytes)
; ======================================================================


toca_a_uno_malo:		; Con el poder es el quien revienta
	ld a,(03fa5h)		;53c4   ; lo que queda de poder
	and a			;53c7   ; es cero? (lo que queda de poder)
	jr nz,revienta_el_malo		;53c8   ; no: revienta el malo
	ld c,002h		;53ca
	jp muere		;53cc   ; C, de que
revienta_el_malo:		; Revienta el malo
	jp devuelve_al_pozo		;53cf   ; revienta, y volvera a salir de uno de los dos
muere:		; C, de que: 0 punietazo, 1 aplastado, 2 bicho
	ld a,(03fadh)		;53d2   ; lo que queda de muerte
	and a			;53d5   ; es cero? (lo que queda de muerte)
	ret nz			;53d6   ; ya se estaba muriendo
	xor a			;53d7   ; A a cero, para por donde hay paso
	ld (03f8ch),a		;53d8   ; guarda por donde hay paso
	ld (03f92h),a		;53db   ; guarda hacia donde va Mad Mix
	ld a,c			;53de
	ld (03faeh),a		;53df   ; guarda de que muere
	ld a,(03fa2h)		;53e2   ; si esta en el aire
	and a			;53e5   ; es cero? (si esta en el aire)
	jr z,empieza_a_morir		;53e6   ; si: cuanto dura cada muerte
	ld a,001h		;53e8   ; 1, para si muere al llegar al suelo
	ld (03fafh),a		;53ea   ; guarda si muere al llegar al suelo
	ret			;53ed   ; fin de muere
empieza_a_morir:		; Cuanto dura cada muerte
	ld a,(03faeh)		;53ee   ; de que muere
	cp 001h		;53f1   ; de que muere: 1?
	ld a,024h		;53f3   ; bicho, 36 vueltas
	jr nc,empieza_a_morir_1		;53f5   ; no: adelante, a 0x53FD: lo que queda de muerte
	ld a,012h		;53f7   ; aplastado, 18
	jr z,empieza_a_morir_1		;53f9   ; si: adelante, a 0x53FD: lo que queda de muerte
	ld a,011h		;53fb   ; punietazo, 17
empieza_a_morir_1:
	ld (03fadh),a		;53fd   ; guarda lo que queda de muerte
	ld a,03ch		;5400   ; 0x3C, para la linea en que se pinta el cuerpo
	ld (03f8dh),a		;5402   ; guarda la linea en que se pinta el cuerpo
	ret			;5405   ; fin de empieza_a_morir
anima_la_muerte:		; Y al acabar, una vida menos
	ld hl,03fadh		;5406   ; lo que queda de muerte
	ld a,(hl)			;5409   ; lee lo que queda de muerte
	and a			;540a   ; mira si A es cero
	ret z			;540b   ; sale de anima_la_muerte si es cero
	dec (hl)			;540c   ; lo que queda de muerte - 1
	jr z,pierde_una_vida		;540d   ; si: salvo con la clave
	ld a,001h		;540f   ; 1, para el gesto
	ld (03f9bh),a		;5411   ; guarda el gesto
	ld a,(03faeh)		;5414   ; de que muere
	cp 001h		;5417   ; de que muere: 1?
	jr z,muere_aplastado		;5419   ; si: hecho una torta
	jr nc,muere_pinchado		;541b   ; no: se hincha y sale volando
	ret			;541d   ; fin de anima_la_muerte
muere_pinchado:		; Se hincha y sale volando
	ld a,024h		;541e   ; 0x24 menos lo que queda de muerte
	sub (hl)			;5420   ; 0x24 menos lo que queda de muerte - lo que queda de muerte
	ld hl,054cah		;5421   ; altura y tres partes, 36 vueltas
	add a,l			;5424   ; HL + A, sin tocar otros registros: altura y tres partes, 36 vueltas
	ld l,a			;5425   ; L, ya sumado
	adc a,h			;5426   ; el acarreo pasa a H
	sub l			;5427   ; sin contar L dos veces
	ld h,a			;5428   ; H, ya sumado: HL listo
	ld a,(hl)			;5429   ; lee el byte que toca: que dibujo del cuerpo toca
	ld (03f9dh),a		;542a   ; guarda que dibujo del cuerpo toca
	ld bc,00024h		;542d   ; 36: para sumarlo
	add hl,bc			;5430   ; HL + 36
	jp pinta_las_tres_partes		;5431   ; cada una a su altura
pierde_una_vida:		; Salvo con la clave
	ld hl,03e78h		;5434   ; las vidas
	ld a,(hl)			;5437   ; lee las vidas
	and a			;5438   ; mira si A es cero
	jp z,se_acaba_la_partida		;5439   ; si: GAME OVER, y otra sin volver a poner los dibujos de los tres primeros
	ld a,(01002h)		;543c   ; la marca de la clave SPABILAO
	cp 056h		;543f   ; la marca de la clave: 0x56?
	jr z,pierde_una_vida_1		;5441   ; con ella no se resta
	dec (hl)			;5443   ; las vidas - 1
pierde_una_vida_1:
	pop hl			;5444   ; saca HL, que se guardo antes de llegar aqui
	jp empieza_una_vida		;5445   ; todos a su sitio, y READY
muere_aplastado:		; Hecho una torta
	ld c,003h		;5448
	ld d,c			;544a
	ld a,0ffh		;544b
	call apunta_una_figura		;544d   ; en la lista, por orden de fondo
	ld d,03ch		;5450
	ld e,074h		;5452
	ld a,03ch		;5454
	call apunta_otra_parte		;5456   ; de la misma figura
	ld e,084h		;5459
	ld a,03dh		;545b
	jp apunta_otra_parte		;545d   ; de la misma figura
mira_si_ha_acabado:		; Todas las bolas: OK, y el nivel siguiente
	ld hl,(03e8bh)		;5460   ; las bolas comidas
	ld de,(03e8dh)		;5463   ; las bolas que hay que comer
	and a			;5467   ; quita el acarreo antes de restar
	sbc hl,de		;5468   ; las bolas comidas - las bolas que hay que comer
	ret nz			;546a   ; aun quedan bolas
	pop hl			;546b   ; saca HL, que se guardo antes de llegar aqui
	call ensenia_la_ventana		;546c   ; en la interrupcion no
	call calla_la_musica		;546f   ; las tres voces, a nada
	ld ix,06788h		;5472   ; tres lineas
	call escribe_los_textos		;5476   ; columna, linea y texto, hasta un 0xFF
	call espera_que_pulse		;5479   ; que suelte y que apriete algo
	ld hl,03e8ah		;547c   ; el nivel
	ld a,(hl)			;547f   ; lee el nivel
	inc (hl)			;5480   ; el nivel + 1
	cp 008h		;5481   ; los niveles van de 0 a 8
	jr nz,nivel_siguiente		;5483   ; no: tras el 9, el 1
	ld (hl),000h		;5485   ; 0, en el nivel
nivel_siguiente:		; Tras el 9, el 1; cada tres cambian los dibujos
	ld a,(hl)			;5487   ; lee el nivel
	and a			;5488   ; mira si A es cero
	jr z,nivel_siguiente_1		;5489   ; si: adelante, a 0x5498: A
	cp 003h		;548b   ; cambia de grupo tras el 3
	ld a,001h		;548d
	jr z,nivel_siguiente_1		;548f   ; si: adelante, a 0x5498: A
	ld a,(hl)			;5491   ; lee el nivel
	cp 006h		;5492   ; y tras el 6
	jr nz,nivel_siguiente_2		;5494   ; no: adelante, a 0x54A7: su ficha, su laberinto y sus bolas
	ld a,002h		;5496
nivel_siguiente_1:
	call pon_el_conjunto		;5498   ; A
	ld a,(01001h)		;549b   ; nadie lo pone: con un 1, GAME OVER volveria al principio del grupo
	and a			;549e   ; es cero? (nadie lo pone)
	jr z,nivel_siguiente_2		;549f   ; si: adelante, a 0x54A7: su ficha, su laberinto y sus bolas
	ld a,(03e8ah)		;54a1   ; el nivel
	ld (03e89h),a		;54a4   ; guarda el nivel por el que se empieza
nivel_siguiente_2:
	jp empieza_un_nivel		;54a7   ; su ficha, su laberinto y sus bolas
se_acaba_la_partida:		; GAME OVER, y otra sin volver a poner los dibujos de los tres primeros
	call espera_que_suelte		;54aa   ; todo
	call borra_la_pantalla		;54ad   ; los colores, en negro
	ld ix,054bdh		;54b0   ; columna, linea, color y letras
	call escribe_los_textos		;54b4   ; columna, linea y texto, hasta un 0xFF
	call espera_que_pulse		;54b7   ; que suelte y que apriete algo
	jp partida_nueva		;54ba   ; sin devolver los dibujos del castillo: si acabas en el 4 o mas, STAGE 1 es otro laberinto

; ----------------------------------------------------------------------
; DATOS texto_game_over: Columna, linea, color y letras
;   0x54bd..0x54ca  (13 bytes)
DATA_texto_game_over:
	defb 00bh,00ch,050h,047h,041h,04dh,045h,020h,04fh,056h,045h,0d2h,0ffh	; 54bd  ..PGAME OVE..

; ----------------------------------------------------------------------
; DATOS muerte_pinchado: Altura y tres partes, 36 vueltas
;   0x54ca..0x555a  (144 bytes)
DATA_muerte_pinchado:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 54ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0fdh,0fah,0f6h,0f8h,0f9h,0f8h,0f6h	; 54da  ................
	defb 0f7h,0f6h,0f6h,0f6h,008h,006h,086h,088h,008h,006h,086h,088h,008h,006h,086h,088h	; 54ea  ................
	defb 008h,006h,086h,088h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; 54fa  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,066h,064h,0e4h,066h,066h,064h,0e4h,066h	; 550a  ........fd.ffd.f
	defb 05dh,05ch,0dch,0ddh,05dh,05ch,0dch,0ddh,05fh,05eh,0deh,0dfh,05fh,05eh,0deh,0dfh	; 551a  ]\..]\.._^.._^..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,009h,007h,087h,089h	; 552a  ................
	defb 009h,007h,087h,089h,009h,007h,087h,089h,009h,007h,087h,089h,009h,009h,009h,009h	; 553a  ................
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h	; 554a  ................

; ======================================================================
; CODIGO 0x555a..0x5569  (15 bytes)
; ======================================================================


ensenia_la_ventana:		; En la interrupcion no: aqui mismo
	ei			;555a   ; vuelven las interrupciones, y con ellas la musica
	ld a,001h		;555b   ; 1, para un cero, por si hay que ensenar
	ld (05569h),a		;555d   ; guarda un cero, por si hay que ensenar
	ld a,(05569h)		;5560   ; un cero, por si hay que ensenar
	and a			;5563   ; es cero? (un cero, por si hay que ensenar)
	call manda_la_ventana		;5564   ; dieciocho filas
	ei			;5567   ; vuelven las interrupciones, y con ellas la musica
	ret			;5568   ; fin de ensenia_la_ventana

; ----------------------------------------------------------------------
; DATOS var_5569: Un cero, por si hay que ensenar
;   0x5569..0x556a  (1 bytes)
DATA_var_5569:
	defb 000h	; 5569

; ======================================================================
; CODIGO 0x556a..0x5595  (43 bytes)
; ======================================================================


interrupcion:		; Musica y sonidos
	di			;556a   ; sin interrupciones mientras: al VDP
	push af			;556b   ; guarda A y banderas mientras llama a toca_la_musica y suena_lo_pedido
	in a,(099h)		;556c   ; al VDP
	and a			;556e   ; es cero? (al VDP)
	jp p,interrupcion_1		;556f   ; segun el signo, adelante
	push bc			;5572   ; guarda BC mientras llama a toca_la_musica y suena_lo_pedido
	push de			;5573   ; guarda DE mientras llama a toca_la_musica y suena_lo_pedido
	push hl			;5574   ; guarda HL mientras llama a toca_la_musica y suena_lo_pedido
	push ix		;5575   ; guarda IX mientras llama a toca_la_musica y suena_lo_pedido
	push iy		;5577   ; guarda IY mientras llama a toca_la_musica y suena_lo_pedido
	ex af,af'			;5579   ; guarda A en el otro juego
	exx			;557a   ; cambia al otro juego de registros
	push af			;557b   ; guarda A y banderas mientras llama a toca_la_musica y suena_lo_pedido
	push bc			;557c   ; guarda BC mientras llama a toca_la_musica y suena_lo_pedido
	push de			;557d   ; guarda DE mientras llama a toca_la_musica y suena_lo_pedido
	push hl			;557e   ; guarda HL mientras llama a toca_la_musica y suena_lo_pedido
	call toca_la_musica		;557f   ; las tres voces, la envolvente del ruido y al PSG
	call suena_lo_pedido		;5582   ; un sonido por su numero
	pop hl			;5585   ; HL otra vez, como en 0x557E
	pop de			;5586   ; DE otra vez, como en 0x557D
	pop bc			;5587   ; BC otra vez, como en 0x557C
	pop af			;5588   ; A y banderas otra vez, como en 0x557B
	exx			;5589   ; vuelve a los de antes
	ex af,af'			;558a   ; recupera el A guardado
	pop iy		;558b   ; IY otra vez, como en 0x5577
	pop ix		;558d   ; IX otra vez, como en 0x5575
	pop hl			;558f   ; HL otra vez, como en 0x5574
	pop de			;5590   ; DE otra vez, como en 0x5573
	pop bc			;5591   ; BC otra vez, como en 0x5572
interrupcion_1:
	pop af			;5592   ; A y banderas otra vez, como en 0x556B
	ei			;5593   ; vuelven las interrupciones, y con ellas la musica
	ret			;5594   ; fin de interrupcion

; ----------------------------------------------------------------------
; DATOS resto_del_color_del_borde: Un trozo de rutina
;   0x5595..0x559c  (7 bytes)
DATA_resto_del_color_del_borde:
	defb 0d3h,099h,03eh,087h,0d3h,099h,0c9h	; 5595

; ----------------------------------------------------------------------
; DATOS suelto_559C: Se guarda un 7 en 0x559D y nadie lo lee
;   0x559c..0x55a1  (5 bytes)
DATA_suelto_559C:
	defb 000h,000h,000h,000h,070h	; 559c

; ======================================================================
; CODIGO 0x55a1..0x572e  (397 bytes)
; ======================================================================


pinta_una_figura:		; Con su mascara; el bit 7, del reves
	cp 0ffh		;55a1   ; es 0xFF?
	ret z			;55a3   ; sale de pinta_una_figura si es igual
	push af			;55a4   ; guarda A y banderas: hace falta para otra cosa (ciento cinco)
	res 7,a		;55a5   ; quita el bit 7 de A
	add a,a			;55a7   ; de doble en doble, hasta por 2
	ld c,a			;55a8
	ld b,000h		;55a9   ; B a cero: solo cuenta C
	ld hl,0653ah		;55ab   ; ciento cinco
	add hl,bc			;55ae   ; ciento cinco + BC
	add hl,bc			;55af   ; ciento cinco + BC
	ld b,(hl)			;55b0   ; B, de ciento cinco
	inc hl			;55b1   ; HL al byte siguiente de ciento cinco
	ld c,(hl)			;55b2   ; C, de ciento cinco
	inc hl			;55b3   ; HL al byte siguiente de ciento cinco
	ld a,(hl)			;55b4   ; lee ciento cinco
	inc hl			;55b5   ; HL al byte siguiente de ciento cinco
	ld h,(hl)			;55b6   ; H, de ciento cinco
	ld l,a			;55b7   ; ciento cinco, a L
	pop af			;55b8   ; A y banderas otra vez: salta
	and a			;55b9   ; mira si A es cero
	jp m,pinta_del_reves		;55ba   ; salta: de derecha a izquierda, y girando cada byte
	jp pinta_del_derecho		;55bd   ; si se sale por arriba o por abajo, solo lo que cabe
pinta_del_derecho:		; Si se sale por arriba o por abajo, solo lo que cabe
	call recorta_por_arriba		;55c0   ; cuantas lineas se ven
	ret z			;55c3   ; sale de pinta_del_derecho si recorta_por_arriba vuelve con Z
	cp 090h		;55c4   ; 0x90?
	ret nc			;55c6   ; sale de pinta_del_derecho si es mayor o igual (cuantas lineas se ven)
	ld a,b			;55c7
	add a,d			;55c8
	sub 090h		;55c9   ; A - 0x90
	jr c,pinta_del_derecho_1		;55cb   ; si: adelante, a 0x55D3: lo que falta hasta la linea siguiente
	push bc			;55cd   ; guarda BC: hace falta para otra cosa
	ld c,a			;55ce
	ld a,b			;55cf
	sub c			;55d0
	pop bc			;55d1   ; BC otra vez: lo que falta hasta la linea siguiente
	ld b,a			;55d2
pinta_del_derecho_1:
	ld a,020h		;55d3   ; 0x20 menos C
	sub c			;55d5   ; 0x20 menos C - C
	ld (05602h),a		;55d6   ; guarda lo que falta hasta la linea siguiente, dentro del ld
	inc a			;55d9
	ld (05656h),a		;55da   ; guarda lo que falta hasta la linea siguiente, dentro del ld
	push bc			;55dd   ; guarda BC mientras llama a linea_del_bufer
	ld b,d			;55de
	ld c,e			;55df
	ex de,hl			;55e0   ; HL pasa a DE, y al reves
	call linea_del_bufer		;55e1   ; HL, el byte de la linea B y la columna C
	bit 2,c		;55e4   ; bit 2 de C?
	pop bc			;55e6   ; BC otra vez, como en 0x55DD
	ex de,hl			;55e7   ; HL pasa a DE, y al reves
	jp nz,linea_corrida		;55e8   ; no: cuatro puntos a la derecha
linea_en_su_sitio:		; Tres bytes, sin correr
	push bc			;55eb   ; guarda BC: hace falta para otra cosa
	ld a,(de)			;55ec   ; lee el byte que toca
	and (hl)			;55ed
	inc hl			;55ee   ; HL al byte siguiente, que es el que toca
	or (hl)			;55ef
	ld (de),a			;55f0   ; lo guarda donde apunta DE
	inc hl			;55f1   ; HL al byte siguiente, para la proxima
	inc de			;55f2   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;55f3   ; lee el byte que toca
	and (hl)			;55f4
	inc hl			;55f5   ; HL al byte siguiente, que es el que toca
	or (hl)			;55f6
	ld (de),a			;55f7   ; lo guarda donde apunta DE
	inc hl			;55f8   ; HL al byte siguiente, para la proxima
	inc de			;55f9   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;55fa   ; lee el byte que toca
	and (hl)			;55fb
	inc hl			;55fc   ; HL al byte siguiente, que es el que toca
	or (hl)			;55fd
	ld (de),a			;55fe   ; lo guarda donde apunta DE
	inc hl			;55ff   ; HL al byte siguiente, para la proxima
	inc de			;5600   ; DE al byte siguiente, para la proxima
	ld bc,00000h		;5601   ; 0: para sumarlo
	ex de,hl			;5604   ; HL pasa a DE, y al reves
	add hl,bc			;5605   ; HL + 0
	ex de,hl			;5606   ; HL pasa a DE, y al reves
	pop bc			;5607   ; BC otra vez, como en 0x55EB
	djnz linea_en_su_sitio		;5608   ; repite desde 0x55EB, B vueltas
	ret			;560a   ; fin de linea_en_su_sitio
linea_corrida:		; Cuatro puntos a la derecha
	push bc			;560b   ; guarda BC: hace falta para otra cosa
	push de			;560c   ; guarda DE, que saldra en HL
	ld a,(hl)			;560d   ; lee el byte que toca
	ex af,af'			;560e   ; guarda A en el otro juego
	inc hl			;560f   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;5610
	inc hl			;5611   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;5612
	inc hl			;5613   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;5614
	inc hl			;5615   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;5616
	inc hl			;5617   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;5618   ; lee el byte que toca
	inc hl			;5619   ; HL al byte siguiente, para la proxima
	ex (sp),hl			;561a
	and a			;561b   ; mira si A es cero
	rr d		;561c   ; D: a la derecha, con el acarreo
	rr e		;561e   ; E: a la derecha, con el acarreo
	rra			;5620   ; A: a la derecha: el bit 0 sale al acarreo
	rr d		;5621   ; D: a la derecha, con el acarreo
	rr e		;5623   ; E: a la derecha, con el acarreo
	rra			;5625   ; A: a la derecha: el bit 0 sale al acarreo
	rr d		;5626   ; D: a la derecha, con el acarreo
	rr e		;5628   ; E: a la derecha, con el acarreo
	rra			;562a   ; A: a la derecha: el bit 0 sale al acarreo
	rr d		;562b   ; D: a la derecha, con el acarreo
	rr e		;562d   ; E: a la derecha, con el acarreo
	rra			;562f   ; A: a la derecha: el bit 0 sale al acarreo
	ex af,af'			;5630   ; recupera el A guardado
	scf			;5631   ; acarreo: linea_corrida dice que no
	rra			;5632   ; A: a la derecha: el bit 0 sale al acarreo
	rr b		;5633   ; B: a la derecha, con el acarreo
	rr c		;5635   ; C: a la derecha, con el acarreo
	rra			;5637   ; A: a la derecha: el bit 0 sale al acarreo
	rr b		;5638   ; B: a la derecha, con el acarreo
	rr c		;563a   ; C: a la derecha, con el acarreo
	rra			;563c   ; A: a la derecha: el bit 0 sale al acarreo
	rr b		;563d   ; B: a la derecha, con el acarreo
	rr c		;563f   ; C: a la derecha, con el acarreo
	rra			;5641   ; A: a la derecha: el bit 0 sale al acarreo
	rr b		;5642   ; B: a la derecha, con el acarreo
	rr c		;5644   ; C: a la derecha, con el acarreo
	and (hl)			;5646
	or d			;5647
	ld (hl),a			;5648   ; lo guarda donde apunta HL
	inc l			;5649
	ld a,b			;564a
	and (hl)			;564b
	or e			;564c
	ld (hl),a			;564d   ; lo guarda donde apunta HL
	inc l			;564e
	ex af,af'			;564f   ; guarda A en el otro juego
	ld b,a			;5650
	ld a,c			;5651
	and (hl)			;5652
	or b			;5653
	ld (hl),a			;5654   ; lo guarda donde apunta HL
	ld bc,00000h		;5655   ; 0: para sumarlo
	add hl,bc			;5658   ; HL + 0
	ex de,hl			;5659   ; HL pasa a DE, y al reves
	pop hl			;565a   ; HL, con lo que habia en DE
	pop bc			;565b   ; BC otra vez, como en 0x560B
	djnz linea_corrida		;565c   ; repite desde 0x560B, B vueltas
	ret			;565e   ; fin de linea_corrida
pinta_del_reves:		; De derecha a izquierda, y girando cada byte
	ld a,e			;565f
	sub 004h		;5660   ; A - 4
	ld e,a			;5662
	call recorta_por_arriba		;5663   ; cuantas lineas se ven
	ret z			;5666   ; sale de pinta_del_reves si recorta_por_arriba vuelve con Z
	ld a,d			;5667
	cp 090h		;5668   ; 0x90?
	ret nc			;566a   ; sale de pinta_del_reves si es mayor o igual
	ld a,b			;566b
	add a,d			;566c
	sub 090h		;566d   ; A - 0x90
	jr c,pinta_del_reves_1		;566f   ; si: adelante, a 0x5677: lo que falta hasta la linea siguiente
	push bc			;5671   ; guarda BC: hace falta para otra cosa
	ld c,a			;5672
	ld a,b			;5673
	sub c			;5674
	pop bc			;5675   ; BC otra vez: lo que falta hasta la linea siguiente
	ld b,a			;5676
pinta_del_reves_1:
	ld a,020h		;5677   ; 0x20, para lo que falta hasta la linea siguiente
	add a,c			;5679   ; 0x20 + C
	ld (056b8h),a		;567a   ; guarda lo que falta hasta la linea siguiente, dentro del ld
	dec a			;567d
	ld (05725h),a		;567e   ; guarda lo que falta hasta la linea siguiente, dentro del ld
	push bc			;5681   ; guarda BC, que saldra en A y banderas
	ld b,d			;5682
	ld a,010h		;5683
	add a,e			;5685
	ld c,a			;5686
	ex de,hl			;5687   ; HL pasa a DE, y al reves
	call linea_del_bufer		;5688   ; HL, el byte de la linea B y la columna C
	pop af			;568b   ; A y banderas, con lo que habia en BC
	bit 2,c		;568c   ; bit 2 de C?
	ex de,hl			;568e   ; HL pasa a DE, y al reves
	jp nz,linea_del_reves_1		;568f   ; no: adelante, a 0x56C6
	exx			;5692   ; cambia al otro juego de registros: la pila mientras se pinta
	ld b,a			;5693
	exx			;5694   ; vuelve a los de antes: la pila mientras se pinta
	di			;5695   ; sin interrupciones mientras: la pila mientras se pinta
	ld (0572eh),sp		;5696   ; guarda la pila mientras se pinta
	ld sp,hl			;569a
	exx			;569b   ; cambia al otro juego de registros
linea_del_reves:		; Tres bytes, con la pila
	exx			;569c   ; cambia al otro juego de registros
	ld h,0cah		;569d
	pop bc			;569f   ; saca BC, que se guardo antes de llegar aqui
	ld l,c			;56a0
	ld a,(de)			;56a1   ; lee el byte que toca
	and (hl)			;56a2
	ld l,b			;56a3
	or (hl)			;56a4
	ld (de),a			;56a5   ; lo guarda donde apunta DE
	dec de			;56a6   ; DE, al byte de antes
	pop bc			;56a7   ; saca BC, que se guardo antes de llegar aqui
	ld l,c			;56a8
	ld a,(de)			;56a9   ; lee el byte que toca
	and (hl)			;56aa
	ld l,b			;56ab
	or (hl)			;56ac
	ld (de),a			;56ad   ; lo guarda donde apunta DE
	dec de			;56ae   ; DE, al byte de antes
	pop bc			;56af   ; saca BC, que se guardo antes de llegar aqui
	ld l,c			;56b0
	ld a,(de)			;56b1   ; lee el byte que toca
	and (hl)			;56b2
	ld l,b			;56b3
	or (hl)			;56b4
	ld (de),a			;56b5   ; lo guarda donde apunta DE
	dec de			;56b6   ; DE, al byte de antes
	ld bc,00000h		;56b7   ; 0: para sumarlo
	ex de,hl			;56ba   ; HL pasa a DE, y al reves
	add hl,bc			;56bb   ; HL + 0
	ex de,hl			;56bc   ; HL pasa a DE, y al reves
	exx			;56bd   ; vuelve a los de antes: la pila mientras se pinta
	djnz linea_del_reves		;56be   ; repite desde 0x569C, B vueltas
	ld sp,(0572eh)		;56c0   ; la pila mientras se pinta
	ei			;56c4   ; vuelven las interrupciones, y con ellas la musica
	ret			;56c5   ; fin de linea_del_reves
linea_del_reves_1:
	inc de			;56c6   ; DE al byte siguiente, para la proxima
	ld b,a			;56c7
linea_del_reves_corrida:		; Cuatro puntos
	push bc			;56c8   ; guarda BC: hace falta para otra cosa
	push de			;56c9   ; guarda DE, que saldra en HL
	ld a,(hl)			;56ca   ; lee el byte que toca
	ex af,af'			;56cb   ; guarda A en el otro juego
	inc hl			;56cc   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;56cd
	inc hl			;56ce   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;56cf
	inc hl			;56d0   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;56d1
	inc hl			;56d2   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;56d3
	inc hl			;56d4   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;56d5   ; lee el byte que toca
	inc hl			;56d6   ; HL al byte siguiente, para la proxima
	ex (sp),hl			;56d7
	and a			;56d8   ; mira si A es cero
	rr d		;56d9   ; D: a la derecha, con el acarreo
	rr e		;56db   ; E: a la derecha, con el acarreo
	rra			;56dd   ; A: a la derecha: el bit 0 sale al acarreo
	rr d		;56de   ; D: a la derecha, con el acarreo
	rr e		;56e0   ; E: a la derecha, con el acarreo
	rra			;56e2   ; A: a la derecha: el bit 0 sale al acarreo
	rr d		;56e3   ; D: a la derecha, con el acarreo
	rr e		;56e5   ; E: a la derecha, con el acarreo
	rra			;56e7   ; A: a la derecha: el bit 0 sale al acarreo
	rr d		;56e8   ; D: a la derecha, con el acarreo
	rr e		;56ea   ; E: a la derecha, con el acarreo
	rra			;56ec   ; A: a la derecha: el bit 0 sale al acarreo
	ex af,af'			;56ed   ; recupera el A guardado
	scf			;56ee   ; acarreo: linea_del_reves_corrida dice que no
	rra			;56ef   ; A: a la derecha: el bit 0 sale al acarreo
	rr b		;56f0   ; B: a la derecha, con el acarreo
	rr c		;56f2   ; C: a la derecha, con el acarreo
	rra			;56f4   ; A: a la derecha: el bit 0 sale al acarreo
	rr b		;56f5   ; B: a la derecha, con el acarreo
	rr c		;56f7   ; C: a la derecha, con el acarreo
	rra			;56f9   ; A: a la derecha: el bit 0 sale al acarreo
	rr b		;56fa   ; B: a la derecha, con el acarreo
	rr c		;56fc   ; C: a la derecha, con el acarreo
	rra			;56fe   ; A: a la derecha: el bit 0 sale al acarreo
	rr b		;56ff   ; B: a la derecha, con el acarreo
	rr c		;5701   ; C: a la derecha, con el acarreo
	push hl			;5703   ; guarda HL: hace falta para otra cosa
	ld h,0cah		;5704
	ld l,b			;5706
	ld b,(hl)			;5707
	ld l,c			;5708
	ld c,(hl)			;5709
	ld l,e			;570a
	ld e,(hl)			;570b
	ld l,d			;570c
	ld d,(hl)			;570d
	ld l,a			;570e
	ld a,(hl)			;570f   ; lee el byte que toca
	ex af,af'			;5710   ; guarda A en el otro juego
	ld l,a			;5711
	ld a,(hl)			;5712   ; lee el byte que toca
	ex af,af'			;5713   ; recupera el A guardado
	pop hl			;5714   ; HL otra vez, como en 0x5703
	and (hl)			;5715
	or d			;5716
	ld (hl),a			;5717   ; lo guarda donde apunta HL
	dec l			;5718
	ld a,b			;5719
	and (hl)			;571a
	or e			;571b
	ld (hl),a			;571c   ; lo guarda donde apunta HL
	dec l			;571d
	ex af,af'			;571e   ; guarda A en el otro juego
	ld b,a			;571f
	ld a,c			;5720
	and (hl)			;5721
	or b			;5722
	ld (hl),a			;5723   ; lo guarda donde apunta HL
	ld bc,00000h		;5724   ; 0: para sumarlo
	add hl,bc			;5727   ; HL + 0
	ex de,hl			;5728   ; HL pasa a DE, y al reves
	pop hl			;5729   ; HL, con lo que habia en DE
	pop bc			;572a   ; BC otra vez, como en 0x56C8
	djnz linea_del_reves_corrida		;572b   ; repite desde 0x56C8, B vueltas
	ret			;572d   ; fin de linea_del_reves_corrida

; ----------------------------------------------------------------------
; DATOS var_572E: La pila mientras se pinta
;   0x572e..0x5730  (2 bytes)
DATA_var_572E:
	defb 000h,000h	; 572e

; ======================================================================
; CODIGO 0x5730..0x578b  (91 bytes)
; ======================================================================


recorta_por_arriba:		; Cuantas lineas se ven
	ld a,b			;5730
	neg		;5731   ; A, con el signo cambiado
	cp d			;5733
	ld a,d			;5734
	ret nc			;5735   ; sale de recorta_por_arriba si no hay acarreo
	push bc			;5736   ; guarda BC: el bucle lo gasta
	neg		;5737   ; A, con el signo cambiado
	ld b,c			;5739
	sla b		;573a   ; B: x 2
	ld c,a			;573c
recorta_por_arriba_1:
	push bc			;573d   ; guarda BC: hace falta para otra cosa
	ld b,000h		;573e   ; B a cero: solo cuenta C
	add hl,bc			;5740   ; HL + BC
	pop bc			;5741   ; BC otra vez, como en 0x573D
	djnz recorta_por_arriba_1		;5742   ; repite desde 0x573D, B vueltas
	ld a,d			;5744
	pop bc			;5745   ; BC otra vez, como en 0x5736
	add a,b			;5746
	ld b,a			;5747
	ld d,000h		;5748
	ret			;574a   ; fin de recorta_por_arriba
linea_del_bufer:		; HL, el byte de la linea B y la columna C
	ld l,b			;574b
	ld h,000h		;574c   ; H a cero, para multiplicar solo L
	add hl,hl			;574e   ; HL x 2, y quedan 4
	add hl,hl			;574f   ; HL x 2, y quedan 3
	add hl,hl			;5750   ; HL x 2, y quedan 2
	add hl,hl			;5751   ; HL x 2, y quedan 1
	add hl,hl			;5752   ; HL x 2, y ya esta
	ld a,c			;5753
	and 0f8h		;5754   ; A: solo los bits de 0xF8
	rrca			;5756   ; A: gira a la derecha
	rrca			;5757   ; A: gira a la derecha
	rrca			;5758   ; A: gira a la derecha
	add a,l			;5759
	ld l,a			;575a
	ld a,0b7h		;575b
	adc a,h			;575d   ; A + H a cero, para multiplicar solo L
	ld h,a			;575e
	ret			;575f   ; fin de linea_del_bufer
linea_del_bufer_de_antes:		; Con la correccion de la ventana; nadie la llama
	ld l,b			;5760
	ld h,000h		;5761   ; H a cero, para multiplicar solo L
	add hl,hl			;5763   ; HL x 2, y quedan 4
	add hl,hl			;5764   ; HL x 2, y quedan 3
	add hl,hl			;5765   ; HL x 2, y quedan 2
	add hl,hl			;5766   ; HL x 2, y quedan 1
	add hl,hl			;5767   ; HL x 2, y ya esta
	ld a,c			;5768
	and 0f8h		;5769   ; A: solo los bits de 0xF8
	rrca			;576b   ; A: gira a la derecha
	rrca			;576c   ; A: gira a la derecha
	rrca			;576d   ; A: gira a la derecha
	add a,l			;576e
	ld l,a			;576f
	ld a,(0578bh)		;5770   ; lo que se corre la ventana
	add a,l			;5773   ; lo que se corre la ventana + L
	ld l,a			;5774
	ld a,0b7h		;5775
	adc a,h			;5777   ; A + H a cero, para multiplicar solo L
	ld h,a			;5778
	ret			;5779   ; fin de linea_del_bufer_de_antes
desplaza_la_ventana:		; Lo que se corre el bufer entre casilla y casilla
	ld a,e			;577a
	and 018h		;577b   ; A: solo los bits de 0x18
	rrca			;577d   ; A: gira a la derecha
	rrca			;577e   ; A: gira a la derecha
	rrca			;577f   ; A: gira a la derecha
	neg		;5780   ; A, con el signo cambiado
	ld hl,0b704h		;5782   ; la ventana en el bufer
	add a,l			;5785   ; A + la ventana en el bufer, byte bajo
	ld l,a			;5786
	ld (0578bh),a		;5787   ; guarda lo que se corre la ventana
	ret			;578a   ; fin de desplaza_la_ventana

; ----------------------------------------------------------------------
; DATOS var_578B: Lo que se corre la ventana
;   0x578b..0x578c  (1 bytes)
DATA_var_578B:
	defb 000h	; 578b

; ======================================================================
; CODIGO 0x578c..0x594b  (447 bytes)
; ======================================================================


lee_el_mando:		; E: fuego, arriba, abajo, izquierda, derecha y pausa
	ld a,(01000h)		;578c   ; si se juega con la palanca
	and a			;578f   ; es cero? (si se juega con la palanca)
	jr z,lee_el_teclado		;5790   ; si: las cinco
	jp lee_la_palanca		;5792   ; el registro 14 del PSG, y lo ordena igual que el teclado
lee_el_teclado:		; Las cinco
	ld ix,01003h		;5795   ; las teclas del juego
	ld e,000h		;5799
	ld b,005h		;579b   ; 5 vueltas
una_del_mando:		; Bit a bit
	call mira_una_tecla		;579d   ; Z si esta pulsada
	jr nz,una_del_mando_1		;57a0   ; no: adelante, a 0x57A8
	scf			;57a2   ; acarreo: una_del_mando dice que no
	rl e		;57a3   ; E: a la izquierda, con el acarreo
	jp una_del_mando_2		;57a5   ; adelante, a 0x57AB: la tecla de pausa
una_del_mando_1:
	and a			;57a8   ; mira si A es cero
	rl e		;57a9   ; E: a la izquierda, con el acarreo
una_del_mando_2:
	inc ix		;57ab   ; IX al byte siguiente: la tecla de pausa
	inc ix		;57ad   ; IX al byte siguiente: la tecla de pausa
	djnz una_del_mando		;57af   ; repite desde 0x579D, 5 vueltas: Z si esta pulsada
lee_la_pausa:		; Siempre del teclado
	ld ix,0100dh		;57b1   ; la tecla de pausa
	call mira_una_tecla		;57b5   ; Z si esta pulsada
	jr nz,lee_la_pausa_1		;57b8   ; no: adelante, a 0x57BC
	set 5,e		;57ba   ; pone el bit 5 de E
lee_la_pausa_1:
	ld a,e			;57bc
	ei			;57bd   ; vuelven las interrupciones, y con ellas la musica
	ret			;57be   ; fin de lee_la_pausa
mira_una_tecla:		; Z si esta pulsada
	ld a,(ix+000h)		;57bf   ; la fila de la tecla
	di			;57c2   ; sin interrupciones mientras: que fila del teclado
	out (0aah),a		;57c3   ; que fila del teclado
	in a,(0a9h)		;57c5   ; la fila del teclado
	ei			;57c7   ; vuelven las interrupciones, y con ellas la musica
	and (ix+001h)		;57c8   ; el bit de la tecla
	ret			;57cb   ; fin de mira_una_tecla
lee_la_palanca:		; El registro 14 del PSG, y lo ordena igual que el teclado
	ld a,007h		;57cc
	out (0a0h),a		;57ce   ; elige el registro del PSG
	in a,(0a2h)		;57d0   ; lee del PSG
	or 0c0h		;57d2   ; A, con los bits de 0xC0 puestos
	push af			;57d4   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;57d5
	out (0a0h),a		;57d7   ; elige el registro del PSG
	pop af			;57d9   ; A y banderas otra vez: su valor
	out (0a1h),a		;57da   ; su valor
	ld a,00eh		;57dc
	out (0a0h),a		;57de   ; elige el registro del PSG
	in a,(0a2h)		;57e0   ; lee del PSG
	ld e,000h		;57e2
	rra			;57e4   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_1		;57e5   ; si: adelante, a 0x57E9
	set 3,e		;57e7   ; pone el bit 3 de E
lee_la_palanca_1:
	rra			;57e9   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_2		;57ea   ; si: adelante, a 0x57EE
	set 2,e		;57ec   ; pone el bit 2 de E
lee_la_palanca_2:
	rra			;57ee   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_3		;57ef   ; si: adelante, a 0x57F3
	set 1,e		;57f1   ; pone el bit 1 de E
lee_la_palanca_3:
	rra			;57f3   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_4		;57f4   ; si: adelante, a 0x57F8
	set 0,e		;57f6   ; pone el bit 0 de E
lee_la_palanca_4:
	rra			;57f8   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_5		;57f9   ; si: adelante, a 0x57FD
	set 4,e		;57fb   ; pone el bit 4 de E
lee_la_palanca_5:
	ld a,e			;57fd
	jr lee_la_pausa		;57fe   ; siempre del teclado
espera_que_apriete:		; Fuego, una direccion o una tecla cualquiera
	ei			;5800   ; vuelven las interrupciones, y con ellas la musica
	halt			;5801
	call lee_el_mando		;5802   ; E
	and 01fh		;5805   ; A: solo los bits de 0x1F
	ret nz			;5807   ; sale de espera_que_apriete si no es cero: E
	call hay_tecla		;5808   ; mira las nueve filas
	jr z,espera_que_apriete		;580b   ; si: fuego, una direccion o una tecla cualquiera
	ret			;580d   ; fin de espera_que_apriete
espera_que_suelte:		; Todo
	ei			;580e   ; vuelven las interrupciones, y con ellas la musica
	halt			;580f
	call lee_el_mando		;5810   ; E
	and 01fh		;5813   ; A: solo los bits de 0x1F
	jr nz,espera_que_suelte		;5815   ; no: todo
	call hay_tecla		;5817   ; mira las nueve filas
	jr nz,espera_que_suelte		;581a   ; no: todo
	ret			;581c   ; fin de espera_que_suelte
fila_del_teclado_de_antes:		; Nadie la llama
	push bc			;581d   ; guarda BC: hace falta para otra cosa (que fila del teclado)
	ld c,a			;581e
	in a,(0aah)		;581f   ; que fila del teclado
	and 0f0h		;5821   ; A: solo los bits de 0xF0
	add a,c			;5823
	out (0aah),a		;5824   ; que fila del teclado
	in a,(0a9h)		;5826   ; la fila del teclado
	ei			;5828   ; vuelven las interrupciones, y con ellas la musica
	pop bc			;5829   ; BC otra vez, como en 0x581D
	ret			;582a   ; fin de fila_del_teclado_de_antes
hay_tecla:		; Mira las nueve filas; Z si no hay ninguna
	ld c,000h		;582b
hay_tecla_1:
	in a,(0aah)		;582d   ; que fila del teclado
	and 0f0h		;582f   ; A: solo los bits de 0xF0
	add a,c			;5831
	out (0aah),a		;5832   ; que fila del teclado
	in a,(0a9h)		;5834   ; la fila del teclado
	cp 0ffh		;5836   ; es 0xFF? (la fila del teclado)
	ret nz			;5838   ; sale de hay_tecla si no es igual (la fila del teclado)
	inc c			;5839
	ld a,009h		;583a
	cp c			;583c
	ret z			;583d   ; sale de hay_tecla si es igual
	jr hay_tecla_1		;583e   ; atras, a 0x582D: que fila del teclado
ensenia_un_dibujo:		; D filas de E casillas, de la memoria a la VRAM
	push hl			;5840   ; guarda HL, que saldra en DE
	call casilla_a_vram		;5841   ; de B y C a HL
	ld a,d			;5844
	ld c,e			;5845
	add a,a			;5846   ; de doble en doble, hasta por 8
	add a,a			;5847   ; de doble en doble, hasta por 8
	add a,a			;5848   ; de doble en doble, hasta por 8
	ld b,a			;5849
	pop de			;584a   ; DE, con lo que habia en HL
ensenia_un_dibujo_1:
	push bc			;584b   ; guarda BC mientras llama a un_byte_a_vram y linea_siguiente_en_la_vram
	push hl			;584c   ; guarda HL mientras llama a un_byte_a_vram
	ld b,000h		;584d
ensenia_un_dibujo_2:
	push bc			;584f   ; guarda BC mientras llama a un_byte_a_vram
	ld a,(de)			;5850   ; lee el byte que toca: A, en HL
	call un_byte_a_vram		;5851   ; A, en HL
	ld c,040h		;5854
	add hl,bc			;5856   ; HL + BC
	inc de			;5857   ; DE al byte siguiente, para la proxima
	pop bc			;5858   ; BC otra vez: al acabar una casilla pasa a la de al lado
	dec c			;5859
	jp nz,ensenia_un_dibujo_2		;585a   ; no: atras, a 0x584F: A, en HL
	pop hl			;585d   ; HL otra vez: al acabar una casilla pasa a la de al lado
	call linea_siguiente_en_la_vram		;585e   ; al acabar una casilla pasa a la de al lado
	pop bc			;5861   ; BC otra vez, como en 0x584B
	djnz ensenia_un_dibujo_1		;5862   ; repite desde 0x584B, B vueltas
	ret			;5864   ; fin de ensenia_un_dibujo
linea_siguiente_en_la_vram:		; Al acabar una casilla pasa a la de al lado
	inc l			;5865
	ld a,l			;5866
	and 03fh		;5867   ; A: solo los bits de 0x3F
	ret nz			;5869   ; sale de linea_siguiente_en_la_vram si no es cero
	ld a,l			;586a
	sub 040h		;586b   ; A - 0x40
	ld l,a			;586d
	ld a,h			;586e
	add a,008h		;586f   ; A + 8
	ld h,a			;5871
	ret			;5872   ; fin de linea_siguiente_en_la_vram
casilla_a_vram:		; De B y C a HL
	push af			;5873   ; guarda A y banderas: hace falta para otra cosa
	ld a,c			;5874
	and 0f8h		;5875   ; A: solo los bits de 0xF8
	ld l,a			;5877
	ld h,000h		;5878   ; H a cero, para multiplicar solo L
	add hl,hl			;587a   ; HL x 2, y quedan 2
	add hl,hl			;587b   ; HL x 2, y quedan 1
	add hl,hl			;587c   ; HL x 2, y ya esta
	ld a,b			;587d
	and 03fh		;587e   ; A: solo los bits de 0x3F
	or l			;5880
	ld l,a			;5881
	ld a,b			;5882
	and 0c0h		;5883   ; A: solo los bits de 0xC0
	rrca			;5885   ; A: gira a la derecha
	rrca			;5886   ; A: gira a la derecha
	rrca			;5887   ; A: gira a la derecha
	or h			;5888   ; A, junto con H a cero, para multiplicar solo L
	ld h,a			;5889
	pop af			;588a   ; A y banderas otra vez, como en 0x5873
	ret			;588b   ; fin de casilla_a_vram
colores_de_un_dibujo:		; Los del Spectrum, pasados a los del MSX
	push hl			;588c   ; guarda HL mientras llama a casilla_a_vram
	push de			;588d   ; guarda DE, que saldra en BC
	call casilla_a_vram		;588e   ; de B y C a HL
	ld de,02000h		;5891   ; 8192: para sumarlo
	add hl,de			;5894   ; HL + 8192
	ex de,hl			;5895   ; HL pasa a DE, y al reves
	pop bc			;5896   ; BC, con lo que habia en DE
	pop hl			;5897   ; HL otra vez, como en 0x588C
colores_de_un_dibujo_1:
	push bc			;5898   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	push de			;5899   ; guarda DE mientras llama a color_del_msx y llena_la_vram
colores_de_un_dibujo_2:
	push bc			;589a   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	ld a,(hl)			;589b   ; lee el byte que toca: el color del Spectrum que hay en A
	call color_del_msx		;589c   ; el color del Spectrum que hay en A, traducido
	ex de,hl			;589f   ; HL pasa a DE: el color del Spectrum que hay en A, traducido
	ld bc,00008h		;58a0
	call llena_la_vram		;58a3   ; BC bytes con el valor de A
	ld bc,00040h		;58a6   ; 64: para sumarlo
	add hl,bc			;58a9   ; HL + 64
	ex de,hl			;58aa   ; HL pasa a DE, y al reves
	inc hl			;58ab   ; HL al byte siguiente, para la proxima
	pop bc			;58ac   ; BC otra vez, como en 0x589A
	dec c			;58ad
	jp nz,colores_de_un_dibujo_2		;58ae   ; no: atras, a 0x589A: el color del Spectrum que hay en A
	pop de			;58b1   ; DE otra vez: al acabar una casilla pasa a la de al lado
	ld bc,00007h		;58b2   ; 7: para sumarlo
	ex de,hl			;58b5   ; HL pasa a DE, y al reves
	add hl,bc			;58b6   ; HL + 7
	call linea_siguiente_en_la_vram		;58b7   ; al acabar una casilla pasa a la de al lado
	ex de,hl			;58ba   ; HL pasa a DE: al acabar una casilla pasa a la de al lado
	pop bc			;58bb   ; BC otra vez, como en 0x5898
	djnz colores_de_un_dibujo_1		;58bc   ; repite desde 0x5898, B vueltas: el color del Spectrum que hay en A
	ret			;58be   ; fin de colores_de_un_dibujo
borra_todo_de_antes:		; Nadie la llama
	call borra_la_pantalla		;58bf   ; los colores, en negro
	ld hl,00000h		;58c2
	ld a,000h		;58c5
	ld bc,01800h		;58c7
	call llena_la_vram		;58ca   ; BC bytes con el valor de A
	ld hl,01b00h		;58cd
	call suelto_apaga_los_sprites		;58d0   ; dentro de la que nadie llama
	ret			;58d3   ; fin de borra_todo_de_antes
suelto_apaga_los_sprites:		; Dentro de la que nadie llama
	ld a,0d0h		;58d4
	call un_byte_a_vram		;58d6   ; A, en HL
	ret			;58d9   ; fin de suelto_apaga_los_sprites
borra_la_pantalla:		; Los colores, en negro
	xor a			;58da   ; A a cero, para el color del Spectrum que hay en A, traducido
	call color_del_msx		;58db   ; el color del Spectrum que hay en A, traducido
	ld hl,02000h		;58de
	ld bc,01800h		;58e1
	call llena_la_vram		;58e4   ; BC bytes con el valor de A
	ret			;58e7   ; fin de borra_la_pantalla
escribe_los_textos:		; Columna, linea y texto, hasta un 0xFF
	ld a,(ix+000h)		;58e8   ; la columna del texto, o el final
	cp 0ffh		;58eb   ; es 0xFF? (la columna del texto, o el final)
	ret z			;58ed   ; sale de escribe_los_textos si es igual (la columna del texto, o el final)
	add a,a			;58ee   ; x 8: la columna del texto, o el final
	add a,a			;58ef   ; x 8: la columna del texto, o el final
	add a,a			;58f0   ; x 8: la columna del texto, o el final
	ld c,a			;58f1   ; sigue la cuenta del sitio en la tabla
	ld a,(ix+001h)		;58f2   ; la linea del texto
	add a,a			;58f5   ; x 8: la linea del texto
	add a,a			;58f6   ; x 8: la linea del texto
	add a,a			;58f7   ; x 8: la linea del texto
	ld b,a			;58f8   ; sigue la cuenta del sitio en la tabla
	push ix		;58f9   ; IX pasa a DE
	pop de			;58fb   ; y ya esta en DE
	inc de			;58fc   ; DE al byte siguiente, para la proxima
	inc de			;58fd   ; DE al byte siguiente, para la proxima
	call escribe_un_texto		;58fe   ; el color, y letras hasta la que lleva el bit 7
	push de			;5901   ; DE pasa a IX
	pop ix		;5902   ; y ya esta en IX
	jr escribe_los_textos		;5904   ; columna, linea y texto, hasta un 0xFF
una_letra:		; Sus ocho puntos y su color
	push hl			;5906   ; guarda HL, que saldra en DE
	ld de,057b9h		;5907
	cp 041h		;590a   ; 0x41?
	jr nc,una_letra_1		;590c   ; no: adelante, a 0x5918
	ld de,059e9h		;590e
	cp 020h		;5911   ; 0x20?
	jr z,una_letra_1		;5913   ; si: adelante, a 0x5918
	ld de,l5919h		;5915   ; 22809: para sumarlo
una_letra_1:
	ld l,a			;5918
L_5919:
	ld h,000h		;5919   ; H a cero, para multiplicar solo L
	add hl,hl			;591b   ; HL x 2, y quedan 2
	add hl,hl			;591c   ; HL x 2, y quedan 1
	add hl,hl			;591d   ; HL x 2, y ya esta
	add hl,de			;591e   ; HL + 22809
	pop de			;591f   ; DE, con lo que habia en HL
	push de			;5920   ; guarda DE, que saldra en HL
	ld bc,00008h		;5921
	call copia_a_vram		;5924   ; BC bytes de HL a DE
	pop hl			;5927   ; HL, con lo que habia en DE
	ld a,h			;5928
	add a,020h		;5929   ; A + 0x20
	ld h,a			;592b
	exx			;592c   ; cambia al otro juego de registros
	ld a,c			;592d
	exx			;592e   ; vuelve a los de antes
	push de			;592f   ; guarda DE mientras llama a copia_a_vram
	and 03fh		;5930   ; A: solo los bits de 0x3F
	bit 0,a		;5932   ; bit 0 de A?
	jr z,una_letra_2		;5934   ; no: adelante, a 0x5938: nueve juegos de ocho lineas
	ld a,040h		;5936   ; 0x40 menos L
una_letra_2:
	ex de,hl			;5938   ; HL pasa a DE, y al reves
	ld hl,0594bh		;5939   ; nueve juegos de ocho lineas
	and 0f8h		;593c   ; 0x40 menos L: solo los bits de 0xF8
	add a,l			;593e   ; HL + A, sin tocar otros registros: nueve juegos de ocho lineas
	ld l,a			;593f   ; L, ya sumado
	adc a,h			;5940   ; el acarreo pasa a H
	sub l			;5941   ; sin contar L dos veces
	ld h,a			;5942   ; H, ya sumado: HL listo
	ld bc,00008h		;5943
	call copia_a_vram		;5946   ; BC bytes de HL a DE
	pop de			;5949   ; DE otra vez, como en 0x592F
	ret			;594a   ; fin de una_letra

; ----------------------------------------------------------------------
; DATOS colores_de_las_letras: Nueve juegos de ocho lineas
;   0x594b..0x5993  (72 bytes)
DATA_colores_de_las_letras:
	defb 015h,017h,01eh,01fh,01eh,017h,015h,015h,015h,017h,01eh,01fh,01eh,017h,015h,015h	; 594b  ................
	defb 016h,018h,019h,01ah,019h,018h,016h,016h,018h,019h,01ah,01fh,01ah,019h,018h,018h	; 595b  ................
	defb 01ch,012h,013h,01ah,013h,012h,01ch,01ch,015h,017h,01eh,01fh,01eh,017h,015h,015h	; 596b  ................
	defb 018h,019h,01ah,01fh,01ah,019h,018h,018h,015h,017h,01eh,01fh,01eh,017h,015h,015h	; 597b  ................
	defb 045h,047h,04eh,04fh,04eh,047h,045h,045h	; 598b  EGNONGEE

; ======================================================================
; CODIGO 0x5993..0x59c1  (46 bytes)
; ======================================================================


escribe_un_texto:		; El color, y letras hasta la que lleva el bit 7
	call casilla_a_vram		;5993   ; de B y C a HL
	ld a,(de)			;5996   ; lee el byte que toca
	exx			;5997   ; cambia al otro juego de registros
	ld c,a			;5998
	exx			;5999   ; vuelve a los de antes
	inc de			;599a   ; DE al byte siguiente, que es el que toca
escribe_un_texto_1:
	ld a,(de)			;599b   ; lee el byte que toca
	res 7,a		;599c   ; quita el bit 7 de A
	push hl			;599e   ; guarda HL mientras llama a una_letra
	push de			;599f   ; guarda DE mientras llama a una_letra
	call una_letra		;59a0   ; sus ocho puntos y su color
	pop de			;59a3   ; DE otra vez, como en 0x599F
	pop hl			;59a4   ; HL otra vez, como en 0x599E
	ld bc,00040h		;59a5   ; 64: para sumarlo
	ld a,h			;59a8
	or 007h		;59a9   ; A, con los bits de 7 puestos
	add hl,bc			;59ab   ; HL + 64
	cp h			;59ac   ; A, contra 64, byte alto
	jr nc,escribe_un_texto_2		;59ad   ; no: adelante, a 0x59BA
	res 6,l		;59af   ; quita el bit 6 de 64, byte bajo
	res 7,l		;59b1   ; quita el bit 7 de 64, byte bajo
	and 018h		;59b3   ; A: solo los bits de 0x18
	ld h,a			;59b5
	ld a,008h		;59b6
	add a,l			;59b8
	ld l,a			;59b9
escribe_un_texto_2:
	ld a,(de)			;59ba   ; lee el byte que toca
	inc de			;59bb   ; DE al byte siguiente, para la proxima
	bit 7,a		;59bc   ; bit 7 de A?
	jr z,escribe_un_texto_1		;59be   ; no: atras, a 0x599B: sus ocho puntos y su color
	ret			;59c0   ; fin de escribe_un_texto

; ----------------------------------------------------------------------
; DATOS letras: De la A a la Z, las cifras y el espacio, ocho bytes cada una
;   0x59c1..0x5af1  (304 bytes)
DATA_letras:
	defb 0efh,0c7h,0c7h,083h,083h,001h,001h,011h,003h,001h,001h,001h,003h,001h,001h,003h	; 59c1  ................
	defb 0c3h,081h,003h,007h,00fh,007h,081h,0c3h,007h,003h,003h,001h,001h,003h,003h,007h	; 59d1  ................
	defb 001h,001h,007h,003h,003h,007h,001h,001h,001h,001h,007h,007h,003h,003h,007h,007h	; 59e1  ................
	defb 0c3h,081h,001h,007h,001h,001h,081h,0c3h,011h,011h,001h,001h,001h,001h,011h,011h	; 59f1  ................
	defb 081h,081h,0c3h,0c3h,0c3h,0c3h,081h,081h,0f1h,0f1h,0f1h,0f1h,011h,001h,001h,083h	; 5a01  ................
	defb 009h,009h,009h,001h,007h,003h,009h,009h,00fh,00fh,00fh,00fh,00fh,00fh,001h,001h	; 5a11  ................
	defb 039h,039h,011h,011h,001h,001h,001h,001h,039h,019h,009h,001h,001h,001h,001h,001h	; 5a21  99......9.......
	defb 083h,001h,001h,001h,001h,001h,001h,083h,003h,001h,001h,001h,001h,003h,00fh,00fh	; 5a31  ................
	defb 083h,001h,001h,001h,001h,00bh,001h,085h,003h,001h,001h,001h,001h,003h,009h,009h	; 5a41  ................
	defb 083h,001h,001h,003h,081h,001h,001h,083h,001h,001h,001h,083h,083h,083h,083h,083h	; 5a51  ................
	defb 011h,011h,011h,001h,001h,001h,001h,083h,011h,011h,011h,011h,001h,001h,083h,0c7h	; 5a61  ................
	defb 039h,039h,029h,029h,001h,001h,001h,093h,011h,001h,001h,001h,083h,001h,001h,011h	; 5a71  99))............
	defb 011h,011h,001h,083h,083h,0c7h,0c7h,0c7h,001h,001h,001h,0c1h,083h,007h,001h,001h	; 5a81  ................
	defb 0c7h,039h,019h,009h,001h,001h,001h,001h,083h,001h,001h,011h,011h,001h,001h,083h	; 5a91  .9..............
	defb 0c3h,083h,083h,0c3h,0c3h,0c3h,081h,081h,083h,001h,001h,021h,0c3h,087h,001h,001h	; 5aa1  ...........!....
	defb 083h,001h,031h,0c3h,0c1h,031h,001h,083h,0e3h,0c3h,083h,003h,003h,001h,001h,0e3h	; 5ab1  ..1..1..........
	defb 001h,001h,00fh,003h,001h,0c1h,001h,003h,083h,001h,001h,00fh,003h,001h,001h,083h	; 5ac1  ................
	defb 001h,001h,001h,0c1h,0c3h,087h,087h,087h,083h,001h,001h,083h,001h,001h,001h,083h	; 5ad1  ................
	defb 083h,001h,001h,001h,081h,071h,001h,083h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ae1  .....q..........

; ======================================================================
; CODIGO 0x5af1..0x5b00  (15 bytes)
; ======================================================================


numero_al_azar:		; Con el registro R y el de antes
	push hl			;5af1   ; guarda HL: hace falta para otra cosa (al azar de antes)
	ld hl,(05b00h)		;5af2   ; el numero al azar de antes
	ld a,r		;5af5   ; un numero al azar: el registro R
	rrca			;5af7   ; un numero al azar: gira a la derecha
	adc a,l			;5af8   ; un numero al azar + el numero al azar de antes, byte bajo
	xor (hl)			;5af9   ; un numero al azar + el numero al, comparado, bit a bit, con el numero al azar de antes
	ld l,a			;5afa   ; un numero al azar + el numero al azar de antes, a L
	ld (05b00h),hl		;5afb   ; guarda el numero al azar de antes
	pop hl			;5afe   ; HL otra vez, como en 0x5AF1
	ret			;5aff   ; fin de numero_al_azar

; ----------------------------------------------------------------------
; DATOS var_5B00: El numero al azar de antes
;   0x5b00..0x5b02  (2 bytes)
DATA_var_5B00:
	defb 000h,000h	; 5b00

; ======================================================================
; CODIGO 0x5b02..0x5c7b  (377 bytes)
; ======================================================================


pinta_el_marco:		; Las torres, columna a columna: cuantos y que byte
	ei			;5b02   ; vuelven las interrupciones, y con ellas la musica
	halt			;5b03
	call borra_la_pantalla		;5b04   ; los colores, en negro
	ld de,04000h		;5b07
	ld hl,0a8efh		;5b0a   ; 1
	ld bc,006f1h		;5b0d
	di			;5b10   ; sin interrupciones: va a usar la pila o el VDP
pinta_el_marco_1:
	push bc			;5b11   ; guarda BC mientras llama a byte_del_marco
	ld c,(hl)			;5b12   ; C, byte bajo de 1
	inc hl			;5b13   ; HL al byte siguiente de 1
	ld b,(hl)			;5b14   ; B, byte alto de 1
	inc hl			;5b15   ; HL al byte siguiente de 1
	push hl			;5b16   ; guarda HL mientras llama a byte_del_marco
pinta_el_marco_2:
	call byte_del_marco		;5b17   ; en la linea D y la columna E
	inc de			;5b1a   ; DE al byte siguiente, para la proxima
	djnz pinta_el_marco_2		;5b1b   ; repite desde 0x5B17, B vueltas: en la linea D y la columna E
	pop hl			;5b1d   ; HL otra vez, como en 0x5B16
	pop bc			;5b1e   ; BC otra vez, como en 0x5B11
	dec bc			;5b1f   ; BC, una vuelta menos
	ld a,b			;5b20   ; queda algo en BC?
	or c			;5b21   ; cero si los dos bytes de BC lo son
	jr nz,pinta_el_marco_1		;5b22   ; no: atras, a 0x5B11
	ret			;5b24   ; fin de pinta_el_marco
byte_del_marco:		; En la linea D y la columna E
	ld l,e			;5b25
	ld h,000h		;5b26   ; H a cero, para multiplicar solo L
	rlc l		;5b28   ; L: gira a la izquierda
	rlc l		;5b2a   ; L: gira a la izquierda
	rlc l		;5b2c   ; L: gira a la izquierda
	add hl,hl			;5b2e   ; HL x 2, y quedan 2
	add hl,hl			;5b2f   ; HL x 2, y quedan 1
	add hl,hl			;5b30   ; HL x 2, y ya esta
	ld a,d			;5b31
	and 007h		;5b32   ; A: solo los bits de 7
	or l			;5b34
	ld l,a			;5b35
	ld a,d			;5b36
	and 018h		;5b37   ; A: solo los bits de 0x18
	or h			;5b39   ; A, junto con H a cero, para multiplicar solo L
	ld h,a			;5b3a
	ld a,c			;5b3b
	jp un_byte_a_vram		;5b3c   ; A, en HL
colorea_el_marco:		; Cuantas casillas y que color
	ld de,05800h		;5b3f   ; la rutina: fuego, una direccion o una tecla cualquiera
	ld hl,060aeh		;5b42   ; 157 parejas
	ld bc,0009dh		;5b45
colorea_el_marco_1:
	push bc			;5b48   ; guarda BC mientras llama a color_del_msx y una_casilla_de_color
	ld a,(hl)			;5b49   ; lee 157 parejas
	call color_del_msx		;5b4a   ; el color del Spectrum que hay en A, traducido
	ld c,a			;5b4d
	inc hl			;5b4e   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;5b4f
	inc hl			;5b50   ; HL al byte siguiente, para la proxima
	push hl			;5b51   ; guarda HL mientras llama a una_casilla_de_color
colorea_el_marco_2:
	push bc			;5b52   ; guarda BC mientras llama a una_casilla_de_color
	call una_casilla_de_color		;5b53   ; sus ocho lineas
	inc de			;5b56   ; DE al byte siguiente, para la proxima
	pop bc			;5b57   ; BC otra vez, como en 0x5B52
	djnz colorea_el_marco_2		;5b58   ; repite desde 0x5B52, B vueltas: sus ocho lineas
	pop hl			;5b5a   ; HL otra vez, como en 0x5B51
	pop bc			;5b5b   ; BC otra vez, como en 0x5B48
	dec bc			;5b5c   ; BC, una vuelta menos
	ld a,b			;5b5d   ; queda algo en BC?
	or c			;5b5e   ; cero si los dos bytes de BC lo son
	jr nz,colorea_el_marco_1		;5b5f   ; no: atras, a 0x5B48: el color del Spectrum que hay en A
	ret			;5b61   ; fin de colorea_el_marco
una_casilla_de_color:		; Sus ocho lineas
	ld l,e			;5b62
	ld h,004h		;5b63
	rlc l		;5b65   ; L: gira a la izquierda
	rlc l		;5b67   ; L: gira a la izquierda
	rlc l		;5b69   ; L: gira a la izquierda
	add hl,hl			;5b6b   ; HL x 2, y quedan 2
	add hl,hl			;5b6c   ; HL x 2, y quedan 1
	add hl,hl			;5b6d   ; HL x 2, y ya esta
	ld a,d			;5b6e
	and 003h		;5b6f   ; A: solo los bits de 3
	add a,a			;5b71   ; de doble en doble, hasta por 8
	add a,a			;5b72   ; de doble en doble, hasta por 8
	add a,a			;5b73   ; de doble en doble, hasta por 8
	or h			;5b74
	ld h,a			;5b75
	ld a,c			;5b76
	ld bc,00008h		;5b77
	jp llena_la_vram		;5b7a   ; BC bytes con el valor de A
manda_la_ventana:		; Dieciocho filas: arriba, medio y abajo
	call colorea_la_ventana		;5b7d   ; solo si ha cambiado el color
	ld hl,0b704h		;5b80   ; la ventana en el bufer
	ld b,018h		;5b83   ; 24 bytes: la ventana son 192 puntos
	ld de,00110h		;5b85
	ld a,006h		;5b88
	push hl			;5b8a   ; guarda HL mientras llama a manda_parte_de_un_tercio
	call manda_parte_de_un_tercio		;5b8b   ; por columnas, A filas
	pop hl			;5b8e   ; HL otra vez: 24 vueltas
	ld de,00600h		;5b8f   ; 1536: para sumarlo
	add hl,de			;5b92   ; HL + 1536
	push hl			;5b93   ; guarda HL mientras llama a manda_un_tercio_entero
	ld b,018h		;5b94   ; 24 vueltas
	ld de,00900h		;5b96
	call manda_un_tercio_entero		;5b99   ; por columnas, ocho filas
	pop hl			;5b9c   ; HL otra vez: 24 vueltas
	ld de,00800h		;5b9d   ; 2048: para sumarlo
	add hl,de			;5ba0   ; HL + 2048
	ld b,018h		;5ba1   ; 24 vueltas
	ld de,01100h		;5ba3
	ld a,004h		;5ba6
	jp manda_parte_de_un_tercio		;5ba8   ; por columnas, A filas
manda_un_tercio_entero:		; Por columnas, ocho filas
	push bc			;5bab   ; guarda BC mientras llama a apunta_para_escribir
	push de			;5bac   ; guarda DE, que saldra en HL
	push hl			;5bad   ; guarda HL, que saldra en DE
	ex de,hl			;5bae   ; HL pasa a DE, y al reves
	di			;5baf   ; sin interrupciones mientras: HL, la direccion de la VRAM
	call apunta_para_escribir		;5bb0   ; HL, la direccion de la VRAM
	ei			;5bb3   ; vuelven las interrupciones, y con ellas la musica
	ex de,hl			;5bb4   ; HL pasa a DE: HL, la direccion de la VRAM
	ld bc,00020h		;5bb5   ; 32: para sumarlo
	ld a,008h		;5bb8
manda_un_tercio_entero_1:
	ex af,af'			;5bba   ; guarda A en el otro juego: a la VRAM
	ld a,(hl)			;5bbb   ; lee el byte que toca: a la VRAM
	out (098h),a		;5bbc   ; a la VRAM
	add hl,bc			;5bbe   ; HL + 32
	ld a,(hl)			;5bbf   ; lee el byte que toca: a la VRAM
	out (098h),a		;5bc0   ; a la VRAM
	add hl,bc			;5bc2   ; 32 + 32
	ld a,(hl)			;5bc3   ; lee el byte que toca: a la VRAM
	out (098h),a		;5bc4   ; a la VRAM
	add hl,bc			;5bc6   ; 32 + 32
	ld a,(hl)			;5bc7   ; lee el byte que toca: a la VRAM
	out (098h),a		;5bc8   ; a la VRAM
	add hl,bc			;5bca   ; 32 + 32
	ld a,(hl)			;5bcb   ; lee el byte que toca: a la VRAM
	out (098h),a		;5bcc   ; a la VRAM
	add hl,bc			;5bce   ; 32 + 32
	ld a,(hl)			;5bcf   ; lee el byte que toca: a la VRAM
	out (098h),a		;5bd0   ; a la VRAM
	add hl,bc			;5bd2   ; 32 + 32
	ld a,(hl)			;5bd3   ; lee el byte que toca: a la VRAM
	out (098h),a		;5bd4   ; a la VRAM
	add hl,bc			;5bd6   ; 32 + 32
	ld a,(hl)			;5bd7   ; lee el byte que toca: a la VRAM
	out (098h),a		;5bd8   ; a la VRAM
	add hl,bc			;5bda   ; 32 + 32
	ex af,af'			;5bdb   ; recupera el A guardado
	dec a			;5bdc
	jp nz,manda_un_tercio_entero_1		;5bdd   ; no: atras, a 0x5BBA: a la VRAM
	pop de			;5be0   ; DE, con lo que habia en HL
	pop hl			;5be1   ; HL, con lo que habia en DE
	ld bc,00040h		;5be2   ; 64: para sumarlo
	add hl,bc			;5be5   ; HL + 64
	ex de,hl			;5be6   ; HL pasa a DE, y al reves
	inc hl			;5be7   ; HL al byte siguiente, para la proxima
	pop bc			;5be8   ; BC otra vez, como en 0x5BAB
	djnz manda_un_tercio_entero		;5be9   ; repite desde 0x5BAB, 24 vueltas
	ret			;5beb   ; fin de manda_un_tercio_entero
manda_parte_de_un_tercio:		; Por columnas, A filas
	push bc			;5bec   ; guarda BC mientras llama a apunta_para_escribir
	push de			;5bed   ; guarda DE, que saldra en HL
	push hl			;5bee   ; guarda HL, que saldra en DE
	push af			;5bef   ; guarda A y banderas mientras llama a apunta_para_escribir
	ex de,hl			;5bf0   ; HL pasa a DE, y al reves
	di			;5bf1   ; sin interrupciones mientras: HL, la direccion de la VRAM
	call apunta_para_escribir		;5bf2   ; HL, la direccion de la VRAM
	ei			;5bf5   ; vuelven las interrupciones, y con ellas la musica
	ex de,hl			;5bf6   ; HL pasa a DE: HL, la direccion de la VRAM
	ld bc,00020h		;5bf7   ; 32: para sumarlo
	pop af			;5bfa   ; A y banderas otra vez: a la VRAM
	push af			;5bfb   ; guarda A y banderas: hace falta para otra cosa (a la VRAM)
manda_parte_de_un_tercio_1:
	ex af,af'			;5bfc   ; guarda A en el otro juego: a la VRAM
	ld a,(hl)			;5bfd   ; lee el byte que toca: a la VRAM
	out (098h),a		;5bfe   ; a la VRAM
	add hl,bc			;5c00   ; HL + 32
	ld a,(hl)			;5c01   ; lee el byte que toca: a la VRAM
	out (098h),a		;5c02   ; a la VRAM
	add hl,bc			;5c04   ; 32 + 32
	ld a,(hl)			;5c05   ; lee el byte que toca: a la VRAM
	out (098h),a		;5c06   ; a la VRAM
	add hl,bc			;5c08   ; 32 + 32
	ld a,(hl)			;5c09   ; lee el byte que toca: a la VRAM
	out (098h),a		;5c0a   ; a la VRAM
	add hl,bc			;5c0c   ; 32 + 32
	ld a,(hl)			;5c0d   ; lee el byte que toca: a la VRAM
	out (098h),a		;5c0e   ; a la VRAM
	add hl,bc			;5c10   ; 32 + 32
	ld a,(hl)			;5c11   ; lee el byte que toca: a la VRAM
	out (098h),a		;5c12   ; a la VRAM
	add hl,bc			;5c14   ; 32 + 32
	ld a,(hl)			;5c15   ; lee el byte que toca: a la VRAM
	out (098h),a		;5c16   ; a la VRAM
	add hl,bc			;5c18   ; 32 + 32
	ld a,(hl)			;5c19   ; lee el byte que toca: a la VRAM
	out (098h),a		;5c1a   ; a la VRAM
	add hl,bc			;5c1c   ; 32 + 32
	ex af,af'			;5c1d   ; recupera el A guardado
	dec a			;5c1e
	jp nz,manda_parte_de_un_tercio_1		;5c1f   ; no: atras, a 0x5BFC: a la VRAM
	pop af			;5c22   ; A y banderas otra vez, como en 0x5BFB
	pop de			;5c23   ; DE, con lo que habia en HL
	pop hl			;5c24   ; HL, con lo que habia en DE
	ld bc,00040h		;5c25   ; 64: para sumarlo
	add hl,bc			;5c28   ; HL + 64
	ex de,hl			;5c29   ; HL pasa a DE, y al reves
	inc hl			;5c2a   ; HL al byte siguiente, para la proxima
	pop bc			;5c2b   ; BC otra vez, como en 0x5BEC
	dec b			;5c2c
	jp nz,manda_parte_de_un_tercio		;5c2d   ; no: por columnas, A filas
	ret			;5c30   ; fin de manda_parte_de_un_tercio
colorea_la_ventana:		; Solo si ha cambiado el color
	di			;5c31   ; sin interrupciones mientras: si hay que volver a dar los colores
	ld hl,05c7bh		;5c32   ; si hay que volver a dar los colores
	ld a,(hl)			;5c35   ; lee si hay que volver a dar los colores
	ld (hl),000h		;5c36   ; 0, en si hay que volver a dar los colores
	and a			;5c38   ; mira si A es cero
	ld a,(03e8fh)		;5c39   ; el color del laberinto
	ld hl,05c7ch		;5c3c   ; el color que se ve
	jr nz,colorea_la_ventana_1		;5c3f   ; no: adelante, a 0x5C43: el color del Spectrum que hay en A
	cp (hl)			;5c41   ; el color del laberinto, contra el color que se ve
	ret z			;5c42   ; sale de colorea_la_ventana si es igual
colorea_la_ventana_1:
	ld (hl),a			;5c43   ; lo guarda en el color que se ve
	call color_del_msx		;5c44   ; el color del Spectrum que hay en A, traducido
	push af			;5c47   ; guarda A y banderas mientras llama a cuadro_de_un_color
	ld b,018h		;5c48
	ld hl,02110h		;5c4a
	ld de,00030h		;5c4d
	call cuadro_de_un_color		;5c50   ; dieciocho columnas
	pop af			;5c53   ; A y banderas otra vez: BC bytes con el valor de A
	push af			;5c54   ; guarda A y banderas mientras llama a llena_la_vram
	ld hl,02900h		;5c55
	ld bc,00600h		;5c58
	call llena_la_vram		;5c5b   ; BC bytes con el valor de A
	pop af			;5c5e   ; A y banderas otra vez, como en 0x5C54
	ld b,018h		;5c5f
	ld hl,03100h		;5c61
	ld de,00020h		;5c64
cuadro_de_un_color:		; Dieciocho columnas
	push bc			;5c67   ; guarda BC mientras llama a llena_la_vram
	push hl			;5c68   ; guarda HL mientras llama a llena_la_vram
	push af			;5c69   ; guarda A y banderas mientras llama a llena_la_vram
	ld c,e			;5c6a
	ld b,d			;5c6b
	call llena_la_vram		;5c6c   ; BC bytes con el valor de A
	pop af			;5c6f   ; A y banderas otra vez, como en 0x5C69
	pop hl			;5c70   ; HL otra vez, como en 0x5C68
	ld bc,00040h		;5c71   ; 64: para sumarlo
	add hl,bc			;5c74   ; HL + 64
	pop bc			;5c75   ; BC otra vez, como en 0x5C67
	dec b			;5c76
	jp nz,cuadro_de_un_color		;5c77   ; no: dieciocho columnas
	ret			;5c7a   ; fin de cuadro_de_un_color

; ----------------------------------------------------------------------
; DATOS variables_5C7B: si hay que volver a dar los colores; el color que se
;   ve
;   0x5c7b..0x5c7d  (2 bytes)
DATA_variables_5C7B:
	defb 000h,000h	; 5c7b

; ======================================================================
; CODIGO 0x5c7d..0x60a0  (1059 bytes)
; ======================================================================


pinta_el_laberinto:		; En el bufer, y corrido cuatro puntos si hace falta
	call coloca_la_ventana		;5c7d   ; siempre con Mad Mix en el centro
	call casilla_de_la_ventana		;5c80   ; HL, la de la esquina
	push hl			;5c83   ; HL pasa a IX
	pop ix		;5c84   ; y ya esta en IX
	call desplaza_la_ventana		;5c86   ; lo que se corre la ventana entre casilla y casilla
	bit 2,e		;5c89   ; bit 2 de E?
	ex de,hl			;5c8b   ; HL pasa a DE: lo que se corre la ventana entre casilla
	jp nz,pinta_el_laberinto_corrido		;5c8c   ; no: con las losetas de cinco bytes
	ld h,009h		;5c8f
	push bc			;5c91   ; guarda BC mientras llama a filas_a_medias y filas_enteras
	ld a,c			;5c92
	neg		;5c93   ; A, con el signo cambiado
	and 00fh		;5c95   ; A: solo los bits de 0x0F
	ld b,a			;5c97
	ld a,c			;5c98
	and 00fh		;5c99   ; A: solo los bits de 0x0F
	add a,a			;5c9b   ; de doble en doble, hasta por 4
	add a,a			;5c9c   ; de doble en doble, hasta por 4
	ld c,a			;5c9d
	call nz,filas_a_medias		;5c9e   ; las lineas de la primera o de la ultima fila
	call filas_enteras		;5ca1   ; siete losetas de ancho
	pop bc			;5ca4   ; BC otra vez, como en 0x5C91
	ld a,c			;5ca5
	and 00fh		;5ca6   ; A: solo los bits de 0x0F
	ld b,a			;5ca8
	ld c,000h		;5ca9
	jp nz,filas_a_medias		;5cab   ; no: las lineas de la primera o de la ultima fila
	ret			;5cae   ; fin de pinta_el_laberinto
filas_a_medias:		; Las lineas de la primera o de la ultima fila
	push ix		;5caf   ; guarda IX, que saldra en HL
	push de			;5cb1   ; guarda DE mientras llama a dibujo_de_la_loseta y columna_siguiente
	ld a,b			;5cb2
	ex af,af'			;5cb3   ; guarda A en el otro juego: 7 vueltas
	ld b,007h		;5cb4   ; 7 vueltas
filas_a_medias_1:
	push bc			;5cb6   ; guarda BC mientras llama a dibujo_de_la_loseta y columna_siguiente
	push de			;5cb7   ; guarda DE mientras llama a dibujo_de_la_loseta y columna_siguiente
	ld a,c			;5cb8
	push af			;5cb9   ; guarda A y banderas mientras llama a dibujo_de_la_loseta
	call dibujo_de_la_loseta		;5cba   ; HL, sus 64 bytes
	pop af			;5cbd   ; A y banderas otra vez, como en 0x5CB9
	add a,l			;5cbe   ; HL + A, sin tocar otros registros
	ld l,a			;5cbf   ; L, ya sumado
	adc a,h			;5cc0   ; el acarreo pasa a H
	sub l			;5cc1   ; sin contar L dos veces
	ld h,a			;5cc2   ; H, ya sumado: HL listo
	ex af,af'			;5cc3   ; recupera el A guardado
	push af			;5cc4   ; guarda A y banderas: hace falta para otra cosa
	ld bc,000ffh		;5cc5
filas_a_medias_2:
	ldi		;5cc8   ; copia un byte
	ldi		;5cca   ; copia un byte
	ldi		;5ccc   ; copia un byte
	ldi		;5cce   ; copia un byte
	ld c,01ch		;5cd0
	ex de,hl			;5cd2   ; HL pasa a DE, y al reves
	add hl,bc			;5cd3   ; HL + BC
	ex de,hl			;5cd4   ; HL pasa a DE, y al reves
	dec a			;5cd5
	jp nz,filas_a_medias_2		;5cd6   ; no: atras, a 0x5CC8
	pop af			;5cd9   ; A y banderas otra vez: tras la 63 vuelve a la 0
	ex af,af'			;5cda   ; guarda A en el otro juego: tras la 63 vuelve a la 0
	call columna_siguiente		;5cdb   ; tras la 63 vuelve a la 0
	pop de			;5cde   ; DE otra vez, como en 0x5CB7
	inc e			;5cdf
	inc e			;5ce0
	inc e			;5ce1
	inc e			;5ce2
	pop bc			;5ce3   ; BC otra vez, como en 0x5CB6
	djnz filas_a_medias_1		;5ce4   ; repite desde 0x5CB6, 7 vueltas: HL, sus 64 bytes
	pop de			;5ce6   ; DE otra vez, como en 0x5CB1
	ex af,af'			;5ce7   ; recupera el A guardado
	ld l,a			;5ce8
	ld h,000h		;5ce9   ; H a cero, para multiplicar solo L
	add hl,hl			;5ceb   ; HL x 2, y quedan 4
	add hl,hl			;5cec   ; HL x 2, y quedan 3
	add hl,hl			;5ced   ; HL x 2, y quedan 2
	add hl,hl			;5cee   ; HL x 2, y quedan 1
	add hl,hl			;5cef   ; HL x 2, y ya esta
	add hl,de			;5cf0   ; HL + DE
	ex de,hl			;5cf1   ; HL pasa a DE, y al reves
	pop hl			;5cf2   ; HL, con lo que habia en IX
	ld bc,00040h		;5cf3   ; 64: para sumarlo
	add hl,bc			;5cf6   ; HL + 64
	push hl			;5cf7   ; HL pasa a IX
	pop ix		;5cf8   ; y ya esta en IX
	ld h,008h		;5cfa
	ret			;5cfc   ; fin de filas_a_medias
filas_enteras:		; Siete losetas de ancho
	ld b,h			;5cfd
	ld c,007h		;5cfe
filas_enteras_1:
	push bc			;5d00   ; guarda BC mientras llama a dibujo_de_la_loseta y columna_siguiente
	push ix		;5d01   ; guarda IX, que saldra en HL
	push de			;5d03   ; guarda DE, que saldra en HL
	ld a,c			;5d04
una_loseta:		; Dieciseis lineas de cuatro bytes
	ex af,af'			;5d05   ; guarda A en el otro juego: HL, sus 64 bytes
	push de			;5d06   ; guarda DE mientras llama a dibujo_de_la_loseta
	call dibujo_de_la_loseta		;5d07   ; HL, sus 64 bytes
	ld bc,000ffh		;5d0a
	ldi		;5d0d   ; copia un byte
	ldi		;5d0f   ; copia un byte
	ldi		;5d11   ; copia un byte
	ldi		;5d13   ; copia un byte
	ld c,01ch		;5d15
	ex de,hl			;5d17   ; HL pasa a DE, y al reves
	add hl,bc			;5d18   ; HL + BC
	ex de,hl			;5d19   ; HL pasa a DE, y al reves
	ldi		;5d1a   ; copia un byte
	ldi		;5d1c   ; copia un byte
	ldi		;5d1e   ; copia un byte
	ldi		;5d20   ; copia un byte
	ld c,01ch		;5d22
	ex de,hl			;5d24   ; HL pasa a DE, y al reves
	add hl,bc			;5d25   ; HL + BC
	ex de,hl			;5d26   ; HL pasa a DE, y al reves
	ldi		;5d27   ; copia un byte
	ldi		;5d29   ; copia un byte
	ldi		;5d2b   ; copia un byte
	ldi		;5d2d   ; copia un byte
	ld c,01ch		;5d2f
	ex de,hl			;5d31   ; HL pasa a DE, y al reves
	add hl,bc			;5d32   ; HL + BC
	ex de,hl			;5d33   ; HL pasa a DE, y al reves
	ldi		;5d34   ; copia un byte
	ldi		;5d36   ; copia un byte
	ldi		;5d38   ; copia un byte
	ldi		;5d3a   ; copia un byte
	ld c,01ch		;5d3c
	ex de,hl			;5d3e   ; HL pasa a DE, y al reves
	add hl,bc			;5d3f   ; HL + BC
	ex de,hl			;5d40   ; HL pasa a DE, y al reves
	ldi		;5d41   ; copia un byte
	ldi		;5d43   ; copia un byte
	ldi		;5d45   ; copia un byte
	ldi		;5d47   ; copia un byte
	ld c,01ch		;5d49
	ex de,hl			;5d4b   ; HL pasa a DE, y al reves
	add hl,bc			;5d4c   ; HL + BC
	ex de,hl			;5d4d   ; HL pasa a DE, y al reves
	ldi		;5d4e   ; copia un byte
	ldi		;5d50   ; copia un byte
	ldi		;5d52   ; copia un byte
	ldi		;5d54   ; copia un byte
	ld c,01ch		;5d56
	ex de,hl			;5d58   ; HL pasa a DE, y al reves
	add hl,bc			;5d59   ; HL + BC
	ex de,hl			;5d5a   ; HL pasa a DE, y al reves
	ldi		;5d5b   ; copia un byte
	ldi		;5d5d   ; copia un byte
	ldi		;5d5f   ; copia un byte
	ldi		;5d61   ; copia un byte
	ld c,01ch		;5d63
	ex de,hl			;5d65   ; HL pasa a DE, y al reves
	add hl,bc			;5d66   ; HL + BC
	ex de,hl			;5d67   ; HL pasa a DE, y al reves
	ldi		;5d68   ; copia un byte
	ldi		;5d6a   ; copia un byte
	ldi		;5d6c   ; copia un byte
	ldi		;5d6e   ; copia un byte
	ld c,01ch		;5d70
	ex de,hl			;5d72   ; HL pasa a DE, y al reves
	add hl,bc			;5d73   ; HL + BC
	ex de,hl			;5d74   ; HL pasa a DE, y al reves
	ldi		;5d75   ; copia un byte
	ldi		;5d77   ; copia un byte
	ldi		;5d79   ; copia un byte
	ldi		;5d7b   ; copia un byte
	ld c,01ch		;5d7d
	ex de,hl			;5d7f   ; HL pasa a DE, y al reves
	add hl,bc			;5d80   ; HL + BC
	ex de,hl			;5d81   ; HL pasa a DE, y al reves
	ldi		;5d82   ; copia un byte
	ldi		;5d84   ; copia un byte
	ldi		;5d86   ; copia un byte
	ldi		;5d88   ; copia un byte
	ld c,01ch		;5d8a
	ex de,hl			;5d8c   ; HL pasa a DE, y al reves
	add hl,bc			;5d8d   ; HL + BC
	ex de,hl			;5d8e   ; HL pasa a DE, y al reves
	ldi		;5d8f   ; copia un byte
	ldi		;5d91   ; copia un byte
	ldi		;5d93   ; copia un byte
	ldi		;5d95   ; copia un byte
	ld c,01ch		;5d97
	ex de,hl			;5d99   ; HL pasa a DE, y al reves
	add hl,bc			;5d9a   ; HL + BC
	ex de,hl			;5d9b   ; HL pasa a DE, y al reves
	ldi		;5d9c   ; copia un byte
	ldi		;5d9e   ; copia un byte
	ldi		;5da0   ; copia un byte
	ldi		;5da2   ; copia un byte
	ld c,01ch		;5da4
	ex de,hl			;5da6   ; HL pasa a DE, y al reves
	add hl,bc			;5da7   ; HL + BC
	ex de,hl			;5da8   ; HL pasa a DE, y al reves
	ldi		;5da9   ; copia un byte
	ldi		;5dab   ; copia un byte
	ldi		;5dad   ; copia un byte
	ldi		;5daf   ; copia un byte
	ld c,01ch		;5db1
	ex de,hl			;5db3   ; HL pasa a DE, y al reves
	add hl,bc			;5db4   ; HL + BC
	ex de,hl			;5db5   ; HL pasa a DE, y al reves
	ldi		;5db6   ; copia un byte
	ldi		;5db8   ; copia un byte
	ldi		;5dba   ; copia un byte
	ldi		;5dbc   ; copia un byte
	ld c,01ch		;5dbe
	ex de,hl			;5dc0   ; HL pasa a DE, y al reves
	add hl,bc			;5dc1   ; HL + BC
	ex de,hl			;5dc2   ; HL pasa a DE, y al reves
	ldi		;5dc3   ; copia un byte
	ldi		;5dc5   ; copia un byte
	ldi		;5dc7   ; copia un byte
	ldi		;5dc9   ; copia un byte
	ld c,01ch		;5dcb
	ex de,hl			;5dcd   ; HL pasa a DE, y al reves
	add hl,bc			;5dce   ; HL + BC
	ex de,hl			;5dcf   ; HL pasa a DE, y al reves
	ldi		;5dd0   ; copia un byte
	ldi		;5dd2   ; copia un byte
	ldi		;5dd4   ; copia un byte
	ldi		;5dd6   ; copia un byte
	ld c,01ch		;5dd8
	ex de,hl			;5dda   ; HL pasa a DE, y al reves
	add hl,bc			;5ddb   ; HL + BC
	ex de,hl			;5ddc   ; HL pasa a DE, y al reves
	pop de			;5ddd   ; DE otra vez: tras la 63 vuelve a la 0
	ld a,e			;5dde
	add a,004h		;5ddf   ; A + 4
	ld e,a			;5de1
	call columna_siguiente		;5de2   ; tras la 63 vuelve a la 0
	ex af,af'			;5de5   ; recupera el A guardado
	dec a			;5de6
	jp nz,una_loseta		;5de7   ; no: dieciseis lineas de cuatro bytes
	pop hl			;5dea   ; HL, con lo que habia en DE
	ld de,00200h		;5deb   ; 512: para sumarlo
	add hl,de			;5dee   ; HL + 512
	ex de,hl			;5def   ; HL pasa a DE, y al reves
	pop hl			;5df0   ; HL, con lo que habia en IX
	ld bc,00040h		;5df1   ; 64: para sumarlo
	add hl,bc			;5df4   ; HL + 64
	push hl			;5df5   ; HL pasa a IX
	pop ix		;5df6   ; y ya esta en IX
	pop bc			;5df8   ; BC otra vez, como en 0x5D00
	dec b			;5df9
	jp nz,filas_enteras_1		;5dfa   ; no: atras, a 0x5D00
	ret			;5dfd   ; fin de una_loseta
pinta_el_laberinto_corrido:		; Con las losetas de cinco bytes
	dec de			;5dfe   ; DE, al byte de antes
	ld h,009h		;5dff
	push bc			;5e01   ; guarda BC mientras llama a filas_a_medias_corridas y filas_enteras_corridas
	ld a,c			;5e02
	neg		;5e03   ; A, con el signo cambiado
	and 00fh		;5e05   ; A: solo los bits de 0x0F
	ld b,a			;5e07
	ld a,c			;5e08
	and 00fh		;5e09   ; A: solo los bits de 0x0F
	ld c,a			;5e0b
	add a,a			;5e0c   ; de doble en doble, hasta por 4
	add a,a			;5e0d   ; de doble en doble, hasta por 4
	add a,c			;5e0e
	ld c,a			;5e0f
	call nz,filas_a_medias_corridas		;5e10   ; filas a medias corridas
	call filas_enteras_corridas		;5e13   ; filas enteras corridas
	pop bc			;5e16   ; BC otra vez, como en 0x5E01
	ld a,c			;5e17
	and 00fh		;5e18   ; A: solo los bits de 0x0F
	ld b,a			;5e1a
	ld c,000h		;5e1b
	jp nz,filas_a_medias_corridas		;5e1d   ; no: filas a medias corridas
	ret			;5e20   ; fin de pinta_el_laberinto_corrido
dibujo_de_la_loseta:		; HL, sus 64 bytes
	ld a,(ix+000h)		;5e21   ; que loseta
	ld hl,0cb00h		;5e24   ; que loseta se ve por cada una
	add a,l			;5e27   ; que loseta + que loseta se ve por cada una, byte bajo
	ld l,a			;5e28   ; que loseta + que loseta se ve por cada una, a L
	ld h,(hl)			;5e29
	ld l,000h		;5e2a
	srl h		;5e2c   ; entre 2: que loseta se ve por cada
	rr l		;5e2e   ; L: a la derecha, con el acarreo
	srl h		;5e30   ; H: entre 2
	rr l		;5e32   ; L: a la derecha, con el acarreo
	ld bc,(067c6h)		;5e34   ; las losetas de estos tres niveles
	add hl,bc			;5e38   ; HL + las losetas de estos tres niveles
	ret			;5e39   ; fin de dibujo_de_la_loseta
filas_a_medias_corridas:		; Filas a medias corridas
	push ix		;5e3a   ; guarda IX, que saldra en HL
	push de			;5e3c   ; guarda DE mientras llama a dibujo_de_la_loseta_corrida y columna_siguiente
	ld a,b			;5e3d
	ex af,af'			;5e3e   ; guarda A en el otro juego: 7 vueltas
	ld b,007h		;5e3f   ; 7 vueltas
filas_a_medias_corridas_1:
	push bc			;5e41   ; guarda BC mientras llama a dibujo_de_la_loseta_corrida y columna_siguiente
	push de			;5e42   ; guarda DE mientras llama a dibujo_de_la_loseta_corrida y columna_siguiente
	ld a,c			;5e43
	push af			;5e44   ; guarda A y banderas mientras llama a dibujo_de_la_loseta_corrida
	call dibujo_de_la_loseta_corrida		;5e45   ; HL, sus 80 bytes
	pop af			;5e48   ; A y banderas otra vez, como en 0x5E44
	add a,l			;5e49   ; HL + A, sin tocar otros registros
	ld l,a			;5e4a   ; L, ya sumado
	adc a,h			;5e4b   ; el acarreo pasa a H
	sub l			;5e4c   ; sin contar L dos veces
	ld h,a			;5e4d   ; H, ya sumado: HL listo
	ex de,hl			;5e4e   ; HL pasa a DE, y al reves
	ex af,af'			;5e4f   ; recupera el A guardado
	push af			;5e50   ; guarda A y banderas: hace falta para otra cosa
	ld bc,000ffh		;5e51
filas_a_medias_corridas_2:
	ex af,af'			;5e54   ; guarda A en el otro juego
	ld a,(de)			;5e55   ; lee el byte que toca
	or (hl)			;5e56
	ld (hl),a			;5e57   ; lo guarda donde apunta HL
	inc hl			;5e58   ; HL al byte siguiente, para la proxima
	ex de,hl			;5e59   ; HL pasa a DE, y al reves
	inc hl			;5e5a   ; HL al byte siguiente, para la proxima
	ldi		;5e5b   ; copia un byte
	ldi		;5e5d   ; copia un byte
	ldi		;5e5f   ; copia un byte
	ldi		;5e61   ; copia un byte
	ld c,01bh		;5e63
	ex de,hl			;5e65   ; HL pasa a DE, y al reves
	add hl,bc			;5e66   ; HL + BC
	ex af,af'			;5e67   ; recupera el A guardado
	dec a			;5e68
	jp nz,filas_a_medias_corridas_2		;5e69   ; no: atras, a 0x5E54
	pop af			;5e6c   ; A y banderas otra vez: tras la 63 vuelve a la 0
	ex af,af'			;5e6d   ; guarda A en el otro juego: tras la 63 vuelve a la 0
	call columna_siguiente		;5e6e   ; tras la 63 vuelve a la 0
	pop de			;5e71   ; DE otra vez, como en 0x5E42
	inc e			;5e72
	inc e			;5e73
	inc e			;5e74
	inc e			;5e75
	pop bc			;5e76   ; BC otra vez, como en 0x5E41
	djnz filas_a_medias_corridas_1		;5e77   ; repite desde 0x5E41, 7 vueltas: HL, sus 80 bytes
	pop de			;5e79   ; DE otra vez, como en 0x5E3C
	ex af,af'			;5e7a   ; recupera el A guardado
	ld l,a			;5e7b
	ld h,000h		;5e7c   ; H a cero, para multiplicar solo L
	add hl,hl			;5e7e   ; HL x 2, y quedan 4
	add hl,hl			;5e7f   ; HL x 2, y quedan 3
	add hl,hl			;5e80   ; HL x 2, y quedan 2
	add hl,hl			;5e81   ; HL x 2, y quedan 1
	add hl,hl			;5e82   ; HL x 2, y ya esta
	add hl,de			;5e83   ; HL + DE
	ex de,hl			;5e84   ; HL pasa a DE, y al reves
	pop hl			;5e85   ; HL, con lo que habia en IX
	ld bc,00040h		;5e86   ; 64: para sumarlo
	add hl,bc			;5e89   ; HL + 64
	push hl			;5e8a   ; HL pasa a IX
	pop ix		;5e8b   ; y ya esta en IX
	ld h,008h		;5e8d
	ret			;5e8f   ; fin de filas_a_medias_corridas
filas_enteras_corridas:		; Filas enteras corridas
	ld b,h			;5e90
	ld c,007h		;5e91
filas_enteras_corridas_1:
	push bc			;5e93   ; guarda BC mientras llama a dibujo_de_la_loseta_corrida y columna_siguiente
	push ix		;5e94   ; guarda IX, que saldra en HL
	push de			;5e96   ; guarda DE, que saldra en HL
	ld a,c			;5e97
una_loseta_corrida:		; Dieciseis lineas de cinco bytes; la primera se junta con la de al lado
	ex af,af'			;5e98   ; guarda A en el otro juego: HL, sus 80 bytes
	push de			;5e99   ; guarda DE mientras llama a dibujo_de_la_loseta_corrida y columna_siguiente
	call dibujo_de_la_loseta_corrida		;5e9a   ; HL, sus 80 bytes
	ex de,hl			;5e9d   ; HL pasa a DE: HL, sus 80 bytes
	ld bc,000ffh		;5e9e
	ld a,(de)			;5ea1   ; lee el byte que toca
	or (hl)			;5ea2
	ld (hl),a			;5ea3   ; lo guarda donde apunta HL
	inc hl			;5ea4   ; HL al byte siguiente, para la proxima
	ex de,hl			;5ea5   ; HL pasa a DE, y al reves
	inc hl			;5ea6   ; HL al byte siguiente, para la proxima
	ldi		;5ea7   ; copia un byte
	ldi		;5ea9   ; copia un byte
	ldi		;5eab   ; copia un byte
	ldi		;5ead   ; copia un byte
	ex de,hl			;5eaf   ; HL pasa a DE, y al reves
	ld c,01bh		;5eb0
	add hl,bc			;5eb2   ; HL + BC
	ld a,(de)			;5eb3   ; lee el byte que toca
	or (hl)			;5eb4
	ld (hl),a			;5eb5   ; lo guarda donde apunta HL
	inc hl			;5eb6   ; HL al byte siguiente, para la proxima
	ex de,hl			;5eb7   ; HL pasa a DE, y al reves
	inc hl			;5eb8   ; HL al byte siguiente, para la proxima
	ldi		;5eb9   ; copia un byte
	ldi		;5ebb   ; copia un byte
	ldi		;5ebd   ; copia un byte
	ldi		;5ebf   ; copia un byte
	ex de,hl			;5ec1   ; HL pasa a DE, y al reves
	ld c,01bh		;5ec2
	add hl,bc			;5ec4   ; HL + BC
	ld a,(de)			;5ec5   ; lee el byte que toca
	or (hl)			;5ec6
	ld (hl),a			;5ec7   ; lo guarda donde apunta HL
	inc hl			;5ec8   ; HL al byte siguiente, para la proxima
	ex de,hl			;5ec9   ; HL pasa a DE, y al reves
	inc hl			;5eca   ; HL al byte siguiente, para la proxima
	ldi		;5ecb   ; copia un byte
	ldi		;5ecd   ; copia un byte
	ldi		;5ecf   ; copia un byte
	ldi		;5ed1   ; copia un byte
	ex de,hl			;5ed3   ; HL pasa a DE, y al reves
	ld c,01bh		;5ed4
	add hl,bc			;5ed6   ; HL + BC
	ld a,(de)			;5ed7   ; lee el byte que toca
	or (hl)			;5ed8
	ld (hl),a			;5ed9   ; lo guarda donde apunta HL
	inc hl			;5eda   ; HL al byte siguiente, para la proxima
	ex de,hl			;5edb   ; HL pasa a DE, y al reves
	inc hl			;5edc   ; HL al byte siguiente, para la proxima
	ldi		;5edd   ; copia un byte
	ldi		;5edf   ; copia un byte
	ldi		;5ee1   ; copia un byte
	ldi		;5ee3   ; copia un byte
	ex de,hl			;5ee5   ; HL pasa a DE, y al reves
	ld c,01bh		;5ee6
	add hl,bc			;5ee8   ; HL + BC
	ld a,(de)			;5ee9   ; lee el byte que toca
	or (hl)			;5eea
	ld (hl),a			;5eeb   ; lo guarda donde apunta HL
	inc hl			;5eec   ; HL al byte siguiente, para la proxima
	ex de,hl			;5eed   ; HL pasa a DE, y al reves
	inc hl			;5eee   ; HL al byte siguiente, para la proxima
	ldi		;5eef   ; copia un byte
	ldi		;5ef1   ; copia un byte
	ldi		;5ef3   ; copia un byte
	ldi		;5ef5   ; copia un byte
	ex de,hl			;5ef7   ; HL pasa a DE, y al reves
	ld c,01bh		;5ef8
	add hl,bc			;5efa   ; HL + BC
	ld a,(de)			;5efb   ; lee el byte que toca
	or (hl)			;5efc
	ld (hl),a			;5efd   ; lo guarda donde apunta HL
	inc hl			;5efe   ; HL al byte siguiente, para la proxima
	ex de,hl			;5eff   ; HL pasa a DE, y al reves
	inc hl			;5f00   ; HL al byte siguiente, para la proxima
	ldi		;5f01   ; copia un byte
	ldi		;5f03   ; copia un byte
	ldi		;5f05   ; copia un byte
	ldi		;5f07   ; copia un byte
	ex de,hl			;5f09   ; HL pasa a DE, y al reves
	ld c,01bh		;5f0a
	add hl,bc			;5f0c   ; HL + BC
	ld a,(de)			;5f0d   ; lee el byte que toca
	or (hl)			;5f0e
	ld (hl),a			;5f0f   ; lo guarda donde apunta HL
	inc hl			;5f10   ; HL al byte siguiente, para la proxima
	ex de,hl			;5f11   ; HL pasa a DE, y al reves
	inc hl			;5f12   ; HL al byte siguiente, para la proxima
	ldi		;5f13   ; copia un byte
	ldi		;5f15   ; copia un byte
	ldi		;5f17   ; copia un byte
	ldi		;5f19   ; copia un byte
	ex de,hl			;5f1b   ; HL pasa a DE, y al reves
	ld c,01bh		;5f1c
	add hl,bc			;5f1e   ; HL + BC
	ld a,(de)			;5f1f   ; lee el byte que toca
	or (hl)			;5f20
	ld (hl),a			;5f21   ; lo guarda donde apunta HL
	inc hl			;5f22   ; HL al byte siguiente, para la proxima
	ex de,hl			;5f23   ; HL pasa a DE, y al reves
	inc hl			;5f24   ; HL al byte siguiente, para la proxima
	ldi		;5f25   ; copia un byte
	ldi		;5f27   ; copia un byte
	ldi		;5f29   ; copia un byte
	ldi		;5f2b   ; copia un byte
	ex de,hl			;5f2d   ; HL pasa a DE, y al reves
	ld c,01bh		;5f2e
	add hl,bc			;5f30   ; HL + BC
	ld a,(de)			;5f31   ; lee el byte que toca
	or (hl)			;5f32
	ld (hl),a			;5f33   ; lo guarda donde apunta HL
	inc hl			;5f34   ; HL al byte siguiente, para la proxima
	ex de,hl			;5f35   ; HL pasa a DE, y al reves
	inc hl			;5f36   ; HL al byte siguiente, para la proxima
	ldi		;5f37   ; copia un byte
	ldi		;5f39   ; copia un byte
	ldi		;5f3b   ; copia un byte
	ldi		;5f3d   ; copia un byte
	ex de,hl			;5f3f   ; HL pasa a DE, y al reves
	ld c,01bh		;5f40
	add hl,bc			;5f42   ; HL + BC
	ld a,(de)			;5f43   ; lee el byte que toca
	or (hl)			;5f44
	ld (hl),a			;5f45   ; lo guarda donde apunta HL
	inc hl			;5f46   ; HL al byte siguiente, para la proxima
	ex de,hl			;5f47   ; HL pasa a DE, y al reves
	inc hl			;5f48   ; HL al byte siguiente, para la proxima
	ldi		;5f49   ; copia un byte
	ldi		;5f4b   ; copia un byte
	ldi		;5f4d   ; copia un byte
	ldi		;5f4f   ; copia un byte
	ex de,hl			;5f51   ; HL pasa a DE, y al reves
	ld c,01bh		;5f52
	add hl,bc			;5f54   ; HL + BC
	ld a,(de)			;5f55   ; lee el byte que toca
	or (hl)			;5f56
	ld (hl),a			;5f57   ; lo guarda donde apunta HL
	inc hl			;5f58   ; HL al byte siguiente, para la proxima
	ex de,hl			;5f59   ; HL pasa a DE, y al reves
	inc hl			;5f5a   ; HL al byte siguiente, para la proxima
	ldi		;5f5b   ; copia un byte
	ldi		;5f5d   ; copia un byte
	ldi		;5f5f   ; copia un byte
	ldi		;5f61   ; copia un byte
	ex de,hl			;5f63   ; HL pasa a DE, y al reves
	ld c,01bh		;5f64
	add hl,bc			;5f66   ; HL + BC
	ld a,(de)			;5f67   ; lee el byte que toca
	or (hl)			;5f68
	ld (hl),a			;5f69   ; lo guarda donde apunta HL
	inc hl			;5f6a   ; HL al byte siguiente, para la proxima
	ex de,hl			;5f6b   ; HL pasa a DE, y al reves
	inc hl			;5f6c   ; HL al byte siguiente, para la proxima
	ldi		;5f6d   ; copia un byte
	ldi		;5f6f   ; copia un byte
	ldi		;5f71   ; copia un byte
	ldi		;5f73   ; copia un byte
	ex de,hl			;5f75   ; HL pasa a DE, y al reves
	ld c,01bh		;5f76
	add hl,bc			;5f78   ; HL + BC
	ld a,(de)			;5f79   ; lee el byte que toca
	or (hl)			;5f7a
	ld (hl),a			;5f7b   ; lo guarda donde apunta HL
	inc hl			;5f7c   ; HL al byte siguiente, para la proxima
	ex de,hl			;5f7d   ; HL pasa a DE, y al reves
	inc hl			;5f7e   ; HL al byte siguiente, para la proxima
	ldi		;5f7f   ; copia un byte
	ldi		;5f81   ; copia un byte
	ldi		;5f83   ; copia un byte
	ldi		;5f85   ; copia un byte
	ex de,hl			;5f87   ; HL pasa a DE, y al reves
	ld c,01bh		;5f88
	add hl,bc			;5f8a   ; HL + BC
	ld a,(de)			;5f8b   ; lee el byte que toca
	or (hl)			;5f8c
	ld (hl),a			;5f8d   ; lo guarda donde apunta HL
	inc hl			;5f8e   ; HL al byte siguiente, para la proxima
	ex de,hl			;5f8f   ; HL pasa a DE, y al reves
	inc hl			;5f90   ; HL al byte siguiente, para la proxima
	ldi		;5f91   ; copia un byte
	ldi		;5f93   ; copia un byte
	ldi		;5f95   ; copia un byte
	ldi		;5f97   ; copia un byte
	ex de,hl			;5f99   ; HL pasa a DE, y al reves
	ld c,01bh		;5f9a
	add hl,bc			;5f9c   ; HL + BC
	ld a,(de)			;5f9d   ; lee el byte que toca
	or (hl)			;5f9e
	ld (hl),a			;5f9f   ; lo guarda donde apunta HL
	inc hl			;5fa0   ; HL al byte siguiente, para la proxima
	ex de,hl			;5fa1   ; HL pasa a DE, y al reves
	inc hl			;5fa2   ; HL al byte siguiente, para la proxima
	ldi		;5fa3   ; copia un byte
	ldi		;5fa5   ; copia un byte
	ldi		;5fa7   ; copia un byte
	ldi		;5fa9   ; copia un byte
	ex de,hl			;5fab   ; HL pasa a DE, y al reves
	ld c,01bh		;5fac
	add hl,bc			;5fae   ; HL + BC
	ld a,(de)			;5faf   ; lee el byte que toca
	or (hl)			;5fb0
	ld (hl),a			;5fb1   ; lo guarda donde apunta HL
	inc hl			;5fb2   ; HL al byte siguiente, para la proxima
	ex de,hl			;5fb3   ; HL pasa a DE, y al reves
	inc hl			;5fb4   ; HL al byte siguiente, para la proxima
	ldi		;5fb5   ; copia un byte
	ldi		;5fb7   ; copia un byte
	ldi		;5fb9   ; copia un byte
	ldi		;5fbb   ; copia un byte
	ex de,hl			;5fbd   ; HL pasa a DE, y al reves
	ld c,01bh		;5fbe
	add hl,bc			;5fc0   ; HL + BC
	call columna_siguiente		;5fc1   ; tras la 63 vuelve a la 0
	pop de			;5fc4   ; DE otra vez, como en 0x5E99
	ld a,e			;5fc5
	add a,004h		;5fc6   ; A + 4
	ld e,a			;5fc8
	ex af,af'			;5fc9   ; recupera el A guardado
	dec a			;5fca
	jp nz,una_loseta_corrida		;5fcb   ; no: dieciseis lineas de cinco bytes
	pop hl			;5fce   ; HL, con lo que habia en DE
	ld de,00200h		;5fcf   ; 512: para sumarlo
	add hl,de			;5fd2   ; HL + 512
	ex de,hl			;5fd3   ; HL pasa a DE, y al reves
	pop hl			;5fd4   ; HL, con lo que habia en IX
	ld bc,00040h		;5fd5   ; 64: para sumarlo
	add hl,bc			;5fd8   ; HL + 64
	push hl			;5fd9   ; HL pasa a IX
	pop ix		;5fda   ; y ya esta en IX
	pop bc			;5fdc   ; BC otra vez, como en 0x5E93
	dec b			;5fdd
	jp nz,filas_enteras_corridas_1		;5fde   ; no: atras, a 0x5E93
	ret			;5fe1   ; fin de una_loseta_corrida
dibujo_de_la_loseta_corrida:		; HL, sus 80 bytes
	ld a,(ix+000h)		;5fe2   ; que loseta
	ld hl,0cb00h		;5fe5   ; que loseta se ve por cada una
	add a,l			;5fe8   ; que loseta + que loseta se ve por cada una, byte bajo
	ld l,a			;5fe9   ; que loseta + que loseta se ve por cada una, a L
	ld h,(hl)			;5fea
	ld l,000h		;5feb
	srl h		;5fed   ; entre 2: que loseta se ve por cada
	rr l		;5fef   ; L: a la derecha, con el acarreo
	srl h		;5ff1   ; H: entre 2
	rr l		;5ff3   ; L: a la derecha, con el acarreo
	ld c,l			;5ff5
	ld b,h			;5ff6
	srl h		;5ff7   ; H: entre 2
	rr l		;5ff9   ; L: a la derecha, con el acarreo
	srl h		;5ffb   ; H: entre 2
	rr l		;5ffd   ; L: a la derecha, con el acarreo
	add hl,bc			;5fff   ; HL + BC
	ld bc,0cb39h		;6000   ; las losetas corridas
	add hl,bc			;6003   ; HL + las losetas corridas
	ret			;6004   ; fin de dibujo_de_la_loseta_corrida
casilla_de_la_ventana:		; HL, la de la esquina
	ld a,d			;6005
	and 007h		;6006   ; A: solo los bits de 7
	ld d,a			;6008
	push de			;6009   ; guarda DE: hace falta para otra cosa
	ld a,c			;600a
	and 0f0h		;600b   ; A: solo los bits de 0xF0
	ld l,a			;600d
	ld h,b			;600e
	add hl,hl			;600f   ; HL x 2, y quedan 1
	add hl,hl			;6010   ; HL x 2, y ya esta
	srl d		;6011   ; D: entre 2
	rr e		;6013   ; E: a la derecha, con el acarreo
	srl d		;6015   ; D: entre 2
	rr e		;6017   ; E: a la derecha, con el acarreo
	srl d		;6019   ; D: entre 2
	rr e		;601b   ; E: a la derecha, con el acarreo
	srl d		;601d   ; D: entre 2
	rr e		;601f   ; E: a la derecha, con el acarreo
	srl d		;6021   ; D: entre 2
	rr e		;6023   ; E: a la derecha, con el acarreo
	add hl,de			;6025   ; HL + DE
	ld de,0a900h		;6026   ; las casillas del laberinto
	add hl,de			;6029   ; HL + las casillas del laberinto
	pop de			;602a   ; DE otra vez, como en 0x6009
	ret			;602b   ; fin de casilla_de_la_ventana
casilla_del_sitio:		; HL, la de DE, BC
	push de			;602c   ; guarda DE: hace falta para otra cosa
	ld a,d			;602d
	and 003h		;602e   ; A: solo los bits de 3
	ld d,a			;6030
	ld a,c			;6031
	and 0f0h		;6032   ; A: solo los bits de 0xF0
	ld l,a			;6034
	ld h,b			;6035
	add hl,hl			;6036   ; HL x 2, y quedan 1
	add hl,hl			;6037   ; HL x 2, y ya esta
	srl d		;6038   ; D: entre 2
	rr e		;603a   ; E: a la derecha, con el acarreo
	srl d		;603c   ; D: entre 2
	rr e		;603e   ; E: a la derecha, con el acarreo
	srl d		;6040   ; D: entre 2
	rr e		;6042   ; E: a la derecha, con el acarreo
	srl d		;6044   ; D: entre 2
	rr e		;6046   ; E: a la derecha, con el acarreo
	add hl,de			;6048   ; HL + DE
	ld de,0a900h		;6049   ; las casillas del laberinto
	add hl,de			;604c   ; HL + las casillas del laberinto
	pop de			;604d   ; DE otra vez, como en 0x602C
	and a			;604e   ; sale sin acarreo, y con Z si A es cero
	ret			;604f   ; sale con Z si A es cero, y sin acarreo de casilla_del_sitio
columna_siguiente:		; Tras la 63 vuelve a la 0
	defb 0ddh,07dh	;ld a,ixl		;6050
	cpl			;6052
	and 03fh		;6053   ; A: solo los bits de 0x3F
	jp nz,a_la_columna_de_al_lado		;6055   ; no: A la columna de al lado
	defb 0ddh,07dh	;ld a,ixl		;6058
	and 0c0h		;605a   ; A: solo los bits de 0xC0
	defb 0ddh,06fh	;ld ixl,a		;605c
	ret			;605e   ; fin de columna_siguiente
a_la_columna_de_al_lado:		; A la columna de al lado
	inc ix		;605f   ; IX al byte siguiente
	ret			;6061   ; fin de a_la_columna_de_al_lado
pinta_las_estrellas:		; Sesenta, donde solo hay negro
	ld a,03ch		;6062   ; sesenta
	ld ix,042e1h		;6064   ; sesenta
una_estrella:		; Mira que no haya nada alrededor
	ex af,af'			;6068   ; guarda A en el otro juego: la columna de la estrella
	ld c,(ix+000h)		;6069   ; la columna de la estrella
	ld b,(ix+001h)		;606c   ; la linea de la estrella
	call linea_del_bufer		;606f   ; HL, el byte de la linea B y la columna C
	ex de,hl			;6072   ; HL pasa a DE: HL, el byte de la linea B y la columna C
	ld a,c			;6073
	and 007h		;6074   ; A: solo los bits de 7
	add a,a			;6076   ; de doble en doble, hasta por 2
	ld hl,060a0h		;6077   ; lo que tiene que estar negro, y el punto
	add a,l			;607a   ; HL + A, sin tocar otros registros: lo que tiene que estar negro, y el punto
	ld l,a			;607b   ; L, ya sumado
	adc a,h			;607c   ; el acarreo pasa a H
	sub l			;607d   ; sin contar L dos veces
	ld h,a			;607e   ; H, ya sumado: HL listo
	ld a,(hl)			;607f   ; lee el byte que toca
	inc hl			;6080   ; HL al byte siguiente, que es el que toca
	ld l,(hl)			;6081
	ld h,a			;6082
	ex de,hl			;6083   ; HL pasa a DE, y al reves
	ld a,(hl)			;6084   ; lee el byte que toca
	ld bc,00020h		;6085   ; 32: para sumarlo
	add hl,bc			;6088   ; HL + 32
	and (hl)			;6089   ; A, solo lo comun con 32
	add hl,bc			;608a   ; 32 + 32
	and (hl)			;608b   ; A, solo lo comun con 32
	sbc hl,bc		;608c   ; 32 - 32
	cpl			;608e
	and d			;608f
	jp nz,una_estrella_1		;6090   ; no: adelante, a 0x6096
	ld a,(hl)			;6093   ; lee el byte que toca
	xor e			;6094   ; 32, comparado, bit a bit, con E
	ld (hl),a			;6095   ; lo guarda donde apunta HL
una_estrella_1:
	inc ix		;6096   ; IX al byte siguiente
	inc ix		;6098   ; IX al byte siguiente
	ex af,af'			;609a   ; recupera el A guardado
	dec a			;609b
	jp nz,una_estrella		;609c   ; no: mira que no haya nada alrededor
	ret			;609f   ; fin de una_estrella

; ----------------------------------------------------------------------
; DATOS los_dos_puntos_de_cada_estrella: Lo que tiene que estar negro, y el
;   punto
;   0x60a0..0x60ae  (14 bytes)
DATA_los_dos_puntos_de_cada_estrella:
	defb 0e0h,040h,070h,020h,038h,010h,01ch,008h,00eh,004h,007h,002h,01ch,008h	; 60a0  .@p 8.........

; ----------------------------------------------------------------------
; DATOS colores_del_marco: 157 parejas: color del Spectrum y cuantas casillas
;   0x60ae..0x61e8  (314 bytes)
DATA_colores_del_marco:
	defb 038h,001h,078h,002h,038h,001h,058h,00ch,030h,00ch,038h,001h,078h,002h,038h,001h	; 60ae  8.x.8.X.0.8.x.8.
	defb 068h,002h,078h,001h,068h,01ah,038h,001h,068h,001h,028h,002h,068h,001h,038h,001h	; 60be  h.x.h.8.h.(.h.8.
	defb 068h,01ah,038h,001h,068h,001h,028h,002h,068h,001h,038h,001h,068h,01ah,038h,001h	; 60ce  h.8.h.(.h.8.h.8.
	defb 068h,001h,028h,002h,068h,001h,038h,001h,068h,01ah,038h,001h,068h,001h,028h,002h	; 60de  h.(.h.8.h.8.h.(.
	defb 068h,001h,038h,001h,068h,01ah,038h,001h,068h,001h,028h,002h,068h,001h,038h,001h	; 60ee  h.8.h.8.h.(.h.8.
	defb 068h,01ah,038h,001h,068h,001h,028h,002h,068h,001h,038h,001h,068h,01ah,038h,001h	; 60fe  h.8.h.(.h.8.h.8.
	defb 068h,001h,028h,002h,068h,001h,038h,001h,068h,01ah,038h,001h,068h,001h,028h,002h	; 610e  h.(.h.8.h.8.h.(.
	defb 068h,001h,038h,001h,068h,01ah,038h,001h,068h,001h,028h,002h,068h,001h,038h,001h	; 611e  h.8.h.8.h.(.h.8.
	defb 068h,01ah,038h,001h,068h,001h,028h,002h,068h,001h,038h,001h,068h,01ah,038h,001h	; 612e  h.8.h.(.h.8.h.8.
	defb 068h,001h,028h,002h,068h,001h,038h,001h,068h,01ah,038h,001h,068h,001h,028h,002h	; 613e  h.(.h.8.h.8.h.(.
	defb 068h,001h,038h,001h,068h,01ah,038h,001h,068h,001h,028h,002h,068h,001h,038h,001h	; 614e  h.8.h.8.h.(.h.8.
	defb 068h,01ah,038h,001h,068h,001h,028h,002h,068h,001h,038h,001h,068h,01ah,038h,001h	; 615e  h.8.h.(.h.8.h.8.
	defb 068h,001h,028h,002h,068h,001h,038h,001h,068h,01ah,038h,001h,068h,001h,028h,002h	; 616e  h.(.h.8.h.8.h.(.
	defb 068h,001h,038h,001h,068h,01ah,038h,001h,068h,001h,028h,002h,068h,001h,038h,001h	; 617e  h.8.h.8.h.(.h.8.
	defb 068h,01ah,038h,001h,068h,001h,028h,002h,068h,001h,038h,001h,068h,01ah,038h,001h	; 618e  h.8.h.(.h.8.h.8.
	defb 068h,001h,028h,002h,068h,001h,038h,001h,078h,01ah,038h,001h,068h,001h,028h,002h	; 619e  h.(.h.8.x.8.h.(.
	defb 038h,001h,078h,002h,018h,003h,058h,001h,018h,001h,038h,002h,000h,011h,078h,002h	; 61ae  8.x...X...8...x.
	defb 068h,001h,028h,002h,038h,001h,078h,002h,018h,001h,010h,001h,050h,002h,058h,001h	; 61be  h.(.8.x.....P.X.
	defb 030h,002h,000h,011h,078h,002h,068h,001h,028h,002h,038h,001h,078h,001h,038h,008h	; 61ce  0...x.h.(.8.x.8.
	defb 000h,011h,038h,001h,078h,001h,038h,001h,028h,001h	; 61de  ..8.x.8.(.

; ======================================================================
; CODIGO 0x61e8..0x620c  (36 bytes)
; ======================================================================


prepara_la_pantalla:		; SCREEN 2, con la VRAM limpia
	call manda_los_registros		;61e8   ; los ocho del VDP
	call borra_los_puntos		;61eb   ; los 16 KB
	call llena_los_nombres		;61ee   ; por columnas de ocho casillas
	ld b,0f1h		;61f1
	call llena_los_colores		;61f3   ; todos con el valor de B
	jp enciende_la_pantalla		;61f6   ; el registro 1
manda_los_registros:		; Los ocho del VDP
	ld c,099h		;61f9
	ld hl,0620ch		;61fb   ; del 7 al 0
	ld b,008h		;61fe
manda_los_registros_1:
	outi		;6200
	ld a,b			;6202
	or 080h		;6203   ; A, con los bits de 0x80 puestos
	out (c),a		;6205
	and 07fh		;6207   ; A: solo los bits de 0x7F
	jr nz,manda_los_registros_1		;6209   ; no: atras, a 0x6200
	ret			;620b   ; fin de manda_los_registros

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Del 7 al 0
;   0x620c..0x6214  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 620c  ..6.....

; ======================================================================
; CODIGO 0x6214..0x62cb  (183 bytes)
; ======================================================================


borra_los_puntos:		; Los 16 KB
	ld hl,00000h		;6214
	ld de,04000h		;6217
	ld b,000h		;621a   ; 0 vueltas
	jr llena_los_colores_1		;621c   ; adelante, a 0x6224: HL, la direccion de la VRAM
llena_los_colores:		; Todos con el valor de B
	ld hl,02000h		;621e
	ld de,01800h		;6221
llena_los_colores_1:
	call apunta_para_escribir		;6224   ; HL, la direccion de la VRAM
	ld c,098h		;6227
llena_los_colores_2:
	out (c),b		;6229
	dec de			;622b   ; DE, una vuelta menos
	ld a,d			;622c   ; queda algo en DE?
	or e			;622d   ; cero si los dos bytes de DE lo son
	jr nz,llena_los_colores_2		;622e   ; no: atras, a 0x6229
	ret			;6230   ; fin de llena_los_colores
llena_los_nombres:		; Por columnas de ocho casillas
	ld hl,01800h		;6231
	call apunta_para_escribir		;6234   ; HL, la direccion de la VRAM
	ld a,098h		;6237
	ld b,003h		;6239   ; 3 vueltas
llena_los_nombres_1:
	xor a			;623b   ; A a cero, y sin acarreo
llena_los_nombres_2:
	out (c),a		;623c
	add a,008h		;623e   ; A + 8
	jr nc,llena_los_nombres_2		;6240   ; no: atras, a 0x623C
	inc a			;6242
	cp 008h		;6243   ; 8?
	jr nz,llena_los_nombres_2		;6245   ; no: atras, a 0x623C
	djnz llena_los_nombres_1		;6247   ; repite desde 0x623B, 3 vueltas
	ret			;6249   ; fin de llena_los_nombres
enciende_la_pantalla:		; El registro 1
	ld c,099h		;624a
	ld b,0e2h		;624c
	out (c),b		;624e
	ld b,081h		;6250
	out (c),b		;6252
	ret			;6254   ; fin de enciende_la_pantalla
llena_la_vram:		; BC bytes con el valor de A
	di			;6255   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;6256   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;6257   ; HL, la direccion de la VRAM
	ei			;625a   ; vuelven las interrupciones, y con ellas la musica
llena_la_vram_1:
	ex af,af'			;625b   ; recupera el A guardado: a la VRAM
	out (098h),a		;625c   ; a la VRAM
	ex af,af'			;625e   ; guarda A en el otro juego
	dec bc			;625f   ; BC, una vuelta menos
	ld a,b			;6260   ; queda algo en BC?
	or c			;6261   ; cero si los dos bytes de BC lo son
	jr nz,llena_la_vram_1		;6262   ; no: atras, a 0x625B: a la VRAM
	ret			;6264   ; fin de llena_la_vram
un_byte_a_vram:		; A, en HL
	ex af,af'			;6265   ; guarda A en el otro juego: HL, la direccion de la VRAM
	di			;6266   ; sin interrupciones mientras: HL, la direccion de la VRAM
	call apunta_para_escribir		;6267   ; HL, la direccion de la VRAM
	ei			;626a   ; vuelven las interrupciones, y con ellas la musica
	ex af,af'			;626b   ; recupera el A guardado: a la VRAM
	out (098h),a		;626c   ; a la VRAM
	ei			;626e   ; vuelven las interrupciones, y con ellas la musica
	ret			;626f   ; fin de un_byte_a_vram
lee_la_vram_de_antes:		; Nadie la llama
	di			;6270   ; sin interrupciones mientras: solo la usa la que nadie llama
	ex af,af'			;6271   ; guarda A en el otro juego: solo la usa la que nadie llama
	call apunta_para_leer		;6272   ; solo la usa la que nadie llama
	ex af,af'			;6275   ; recupera el A guardado: a la VRAM
	in a,(098h)		;6276   ; a la VRAM
	ei			;6278   ; vuelven las interrupciones, y con ellas la musica
	ret			;6279   ; fin de lee_la_vram_de_antes
copia_a_vram:		; BC bytes de HL a DE
	di			;627a   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;627b   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;627c   ; HL, la direccion de la VRAM
	ei			;627f   ; vuelven las interrupciones, y con ellas la musica
	ex de,hl			;6280   ; HL pasa a DE: HL, la direccion de la VRAM
copia_a_vram_1:
	ld a,(hl)			;6281   ; lee el byte que toca: a la VRAM
	out (098h),a		;6282   ; a la VRAM
	inc hl			;6284   ; HL al byte siguiente, para la proxima
	dec bc			;6285   ; BC, una vuelta menos
	ld a,b			;6286   ; queda algo en BC?
	or c			;6287   ; cero si los dos bytes de BC lo son
	jp nz,copia_a_vram_1		;6288   ; no: atras, a 0x6281: a la VRAM
	ret			;628b   ; fin de copia_a_vram
copia_a_vram_de_antes:		; Nadie la llama
	di			;628c   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;628d   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;628e   ; HL, la direccion de la VRAM
	ex de,hl			;6291   ; HL pasa a DE: HL, la direccion de la VRAM
copia_a_vram_de_antes_1:
	ld a,(hl)			;6292   ; lee el byte que toca: a la VRAM
	out (098h),a		;6293   ; a la VRAM
	inc hl			;6295   ; HL al byte siguiente, para la proxima
	dec bc			;6296   ; BC, una vuelta menos
	ld a,b			;6297   ; queda algo en BC?
	or c			;6298   ; cero si los dos bytes de BC lo son
	jp nz,copia_a_vram_de_antes_1		;6299   ; no: atras, a 0x6292: a la VRAM
	ret			;629c   ; fin de copia_a_vram_de_antes
apunta_para_escribir:		; HL, la direccion de la VRAM
	ld a,l			;629d
	out (099h),a		;629e   ; al VDP
	ld a,h			;62a0
	and 03fh		;62a1   ; solo 14 bits de direccion
	or 040h		;62a3   ; bit 6: es para escribir
	out (099h),a		;62a5   ; al VDP
	ex (sp),hl			;62a7   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;62a8   ; tiempo muerto: el VDP no va mas deprisa
	ret			;62a9   ; fin de apunta_para_escribir
apunta_para_leer:		; Solo la usa la que nadie llama
	ld a,l			;62aa
	out (099h),a		;62ab   ; al VDP
	ld a,h			;62ad
	and 03fh		;62ae   ; solo 14 bits de direccion
	out (099h),a		;62b0   ; al VDP
	ex (sp),hl			;62b2   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;62b3   ; tiempo muerto: el VDP no va mas deprisa
	ret			;62b4   ; fin de apunta_para_leer
apunta_para_leer_1:
	ld a,e			;62b5   ; la direccion de la VRAM, byte bajo
	out (099h),a		;62b6   ; al VDP
	ld a,d			;62b8   ; la direccion de la VRAM, byte alto
	and 03fh		;62b9   ; solo 14 bits de direccion
	or 040h		;62bb   ; bit 6: es para escribir
	out (099h),a		;62bd   ; al VDP
	ex (sp),hl			;62bf   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;62c0   ; tiempo muerto: el VDP no va mas deprisa
	ret			;62c1   ; fin de apunta_para_leer
color_del_msx:		; El color del Spectrum que hay en A, traducido
	push hl			;62c2   ; guarda HL: hace falta para otra cosa (el byte de color del MSX para cada uno)
	ld hl,06300h		;62c3   ; el byte de color del MSX para cada uno de los 128 del Spectrum
	add a,l			;62c6   ; A + el byte de color del MSX para cada uno
	ld l,a			;62c7
	ld a,(hl)			;62c8   ; lee el byte que toca
	pop hl			;62c9   ; HL otra vez, como en 0x62C2
	ret			;62ca   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS resto_62CB: Un trozo de apunta_para_leer
;   0x62cb..0x62d1  (6 bytes)
DATA_resto_62CB:
	defb 03fh,0d3h,099h,0e3h,0e3h,0c9h	; 62cb

; ======================================================================
; CODIGO 0x62d1..0x62e7  (22 bytes)
; ======================================================================


apunta_para_escribir_de:		; Con DE; nadie la llama
	ld a,e			;62d1   ; la direccion de la VRAM, byte bajo
	out (099h),a		;62d2   ; al VDP
	ld a,d			;62d4   ; la direccion de la VRAM, byte alto
	and 03fh		;62d5   ; solo 14 bits de direccion
	or 040h		;62d7   ; bit 6: es para escribir
	out (099h),a		;62d9   ; al VDP
	ex (sp),hl			;62db   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;62dc   ; tiempo muerto: el VDP no va mas deprisa
	ret			;62dd   ; fin de apunta_para_escribir_de
apunta_para_escribir_de_1:
	push hl			;62de   ; guarda HL: hace falta para otra cosa (el byte de color del MSX para cada uno)
	ld hl,06300h		;62df   ; el byte de color del MSX para cada uno de los 128 del Spectrum
	add a,l			;62e2   ; A + el byte de color del MSX para cada uno
	ld l,a			;62e3
	ld a,(hl)			;62e4   ; lee el byte que toca
	pop hl			;62e5   ; HL otra vez, como en 0x62DE
	ret			;62e6   ; fin de apunta_para_escribir_de

; ----------------------------------------------------------------------
; DATOS relleno_62E7: Relleno 62e7
;   0x62e7..0x6300  (25 bytes)
DATA_relleno_62E7:
	defb 055h,049h,055h,049h,055h,049h,055h,049h,055h,049h,055h,049h,055h,049h,055h,049h	; 62e7  UIUIUIUIUIUIUIUI
	defb 055h,049h,055h,049h,055h,049h,055h,049h,055h	; 62f7  UIUIUIUIU

; ----------------------------------------------------------------------
; DATOS colores_del_msx: El byte de color del MSX para cada uno de los 128 del
;   Spectrum
;   0x6300..0x6380  (128 bytes)
DATA_colores_del_msx:
	defb 011h,041h,061h,0d1h,0c1h,051h,0a1h,0e1h,014h,044h,064h,0d4h,0c4h,054h,0a4h,0e4h	; 6300  .Aa..Q...Dd..T..
	defb 016h,046h,066h,0d6h,0c6h,056h,0a6h,0e6h,01dh,04dh,06dh,0ddh,0cdh,05dh,0adh,0edh	; 6310  .Ff..V...Mm..]..
	defb 01ch,04ch,06ch,0dch,0cch,05ch,0ach,0ech,015h,045h,065h,0d5h,0c5h,055h,0a5h,0e5h	; 6320  .Ll..\...Ee..U..
	defb 01ah,04ah,06ah,0dah,0cah,05ah,0aah,0eah,01eh,04eh,06eh,0deh,0ceh,05eh,0aeh,0eeh	; 6330  .Jj..Z...Nn..^..
	defb 011h,041h,061h,081h,021h,071h,0b1h,0f1h,014h,044h,064h,084h,024h,074h,0b4h,0f4h	; 6340  .Aa.!q...Dd.$t..
	defb 016h,046h,066h,086h,026h,076h,0b6h,0f6h,018h,048h,068h,088h,028h,078h,0b8h,0f8h	; 6350  .Ff.&v...Hh.(x..
	defb 012h,042h,062h,082h,022h,072h,0b2h,0f2h,017h,047h,067h,087h,027h,077h,0b7h,0f7h	; 6360  .Bb."r...Gg.'w..
	defb 01bh,04bh,06bh,08bh,02bh,07bh,0bbh,0fbh,01fh,04fh,06fh,08fh,02fh,07fh,0bfh,0ffh	; 6370  .Kk.+{...Oo./...

; ======================================================================
; CODIGO 0x6380..0x6465  (229 bytes)
; ======================================================================


mueve_las_momias:		; Las bolas vendadas
	ld a,005h		;6380   ; 5, para que clase de bicho se mira
	ld (03fb9h),a		;6382   ; guarda que clase de bicho se mira
	ld ix,03f00h		;6385   ; las momias
	ld a,(03effh)		;6389   ; cuantas momias
	and a			;638c   ; es cero? (cuantas momias)
	ret z			;638d   ; sale de mueve_las_momias si es cero: cuantas momias
	ld b,a			;638e
una_momia:		; No mata: empuja; pero entre dos, si
	push bc			;638f   ; guarda BC: se saca mas adelante, en otra parte
	ld a,002h		;6390
	exx			;6392   ; cambia al otro juego de registros: lo que le falta por salir, o un paso
	ld h,002h		;6393
	exx			;6395   ; vuelve a los de antes: lo que le falta por salir, o un paso
	call mueve_un_bicho		;6396   ; lo que le falta por salir, o un paso
	jp c,momia_siguiente		;6399   ; si: momia siguiente
	jr nz,una_momia_1		;639c   ; no: adelante, a 0x63A4: de sitio del mundo a sitio de la ventana
	ld a,(03fb3h)		;639e   ; lo que baja la momia al empujar
	exx			;63a1   ; cambia al otro juego de registros
	ld c,a			;63a2   ; lo que baja la momia al empujar, a C
	exx			;63a3   ; vuelve a los de antes: de sitio del mundo a sitio de la ventana
una_momia_1:
	push bc			;63a4   ; guarda BC mientras llama a donde_se_ve
	push de			;63a5   ; guarda DE, que saldra en HL
	call donde_se_ve		;63a6   ; de sitio del mundo a sitio de la ventana
	pop hl			;63a9   ; HL, con lo que habia en DE
	pop bc			;63aa   ; BC otra vez: mad Mix y ese sitio, con acarreo
	jp c,momia_siguiente		;63ab   ; si: momia siguiente
	push de			;63ae   ; guarda DE: se saca mas adelante, en otra parte
	ex de,hl			;63af   ; HL pasa a DE, y al reves
	call se_tocan		;63b0   ; mad Mix y ese sitio, con acarreo
	ld c,a			;63b3
	jr nc,pinta_la_momia		;63b4   ; no: pinta la momia
	ld a,(03fa5h)		;63b6   ; lo que queda de poder
	and a			;63b9   ; es cero? (lo que queda de poder)
	jr z,una_momia_2		;63ba   ; si: adelante, a 0x63CD: lo que queda del empujon de la momia
	ld a,(03f93h)		;63bc   ; la altura de Mad Mix
	neg		;63bf   ; la altura de Mad Mix, con el signo cambiado
	cp 008h		;63c1   ; la altura de Mad Mix: 8?
	jr nc,pinta_la_momia		;63c3   ; no: pinta la momia
	ld a,003h		;63c5
	ex af,af'			;63c7   ; guarda A en el otro juego: revienta, y volvera a salir de uno de los dos
	call devuelve_al_pozo		;63c8   ; revienta, y volvera a salir de uno de los dos
	jr pinta_la_momia		;63cb   ; pinta la momia
una_momia_2:
	ld hl,03fb2h		;63cd   ; lo que queda del empujon de la momia
	ld a,(hl)			;63d0   ; lee lo que queda del empujon de la momia
	and a			;63d1   ; mira si A es cero
	jr z,empuja_la_momia		;63d2   ; si: tres vueltas en su direccion
	ld a,(03f99h)		;63d4   ; hacia donde lo empujan
	cp (ix+006h)		;63d7   ; hacia donde va
	jr z,empuja_la_momia		;63da   ; si: tres vueltas en su direccion
	ld c,002h		;63dc
	call muere		;63de   ; C, de que
	jr pinta_la_momia		;63e1   ; pinta la momia
empuja_la_momia:		; Tres vueltas en su direccion
	ld (hl),003h		;63e3   ; 3, en lo que queda del empujon de la momia
	ld a,(ix+006h)		;63e5   ; hacia donde va
	ld (03f99h),a		;63e8   ; guarda hacia donde lo empujan
	ld a,003h		;63eb   ; 3, para cuantas vueltas lo empujan
	ld (03f9ah),a		;63ed   ; guarda cuantas vueltas lo empujan
	ld a,00bh		;63f0   ; 0x0B, para el sonido pedido
	ld (0a7ddh),a		;63f2   ; guarda el sonido pedido
pinta_la_momia:		; Pinta la momia
	pop de			;63f5   ; saca DE, que se guardo antes de llegar aqui
	ld a,(ix+006h)		;63f6   ; hacia donde va
	ld b,a			;63f9   ; hacia donde va, a B
	and 006h		;63fa   ; hacia donde va: solo los bits de 6
	ld hl,06469h		;63fc   ; de frente y de espaldas
	jr nz,pinta_la_momia_1		;63ff   ; no: adelante, a 0x6404
	ld hl,0646dh		;6401
pinta_la_momia_1:
	ld a,b			;6404   ; hacia donde va, a A
	and 00ah		;6405   ; hacia donde va: solo los bits de 0x0A
	ld b,000h		;6407
	jr z,pinta_la_momia_2		;6409   ; si: adelante, a 0x640D: lo que le falta para salir del pozo
	ld b,080h		;640b
pinta_la_momia_2:
	ld c,002h		;640d
	ld a,(ix+007h)		;640f   ; lo que le falta para salir del pozo
	and a			;6412   ; es cero? (lo que le falta para salir del pozo)
	jr z,pinta_la_momia_3		;6413   ; si: adelante, a 0x6416: el paso de los pies
	dec c			;6415
pinta_la_momia_3:
	ld a,(04b86h)		;6416   ; el paso de los pies
	add a,l			;6419   ; HL + A, sin tocar otros registros
	ld l,a			;641a   ; L, ya sumado
	adc a,h			;641b   ; el acarreo pasa a H
	sub l			;641c   ; sin contar L dos veces
	ld h,a			;641d   ; H, ya sumado: HL listo
	ld a,(hl)			;641e   ; lee el byte que toca
	xor b			;641f
	call apunta_una_figura		;6420   ; en la lista, por orden de fondo
	ld a,d			;6423
	exx			;6424   ; cambia al otro juego de registros
	sub c			;6425
	exx			;6426   ; vuelve a los de antes
	add a,014h		;6427   ; A + 0x14
	ld d,a			;6429
	ld a,e			;642a
	sub 004h		;642b   ; A - 4
	ld e,a			;642d
	ld a,(ix+007h)		;642e   ; lo que le falta para salir del pozo
	and a			;6431   ; es cero? (lo que le falta para salir del pozo)
	ld a,014h		;6432
	call z,apunta_otra_parte		;6434   ; de la misma figura
momia_siguiente:		; Momia siguiente
	ld bc,00008h		;6437   ; 8: para sumarlo
	add ix,bc		;643a   ; IX, 8 mas: a lo que sigue
	pop bc			;643c   ; saca BC, que se guardo antes de llegar aqui
	dec b			;643d
	jp nz,una_momia		;643e   ; no: no mata
	ld hl,03fb2h		;6441   ; lo que queda del empujon de la momia
	ld a,(03fa5h)		;6444   ; lo que queda de poder
	and a			;6447   ; es cero? (lo que queda de poder)
	ld a,000h		;6448   ; 0, para lo que baja la momia al empujar
	jr nz,momia_siguiente_1		;644a   ; no: adelante, a 0x644F: lo que baja la momia al empujar
	ld a,(03f93h)		;644c   ; la altura de Mad Mix
momia_siguiente_1:
	ld (03fb3h),a		;644f   ; guarda lo que baja la momia al empujar
	ld a,(hl)			;6452   ; lee lo que queda del empujon de la momia
	and a			;6453   ; mira si A es cero
	ret z			;6454   ; sale de momia_siguiente si es cero
	dec (hl)			;6455   ; lo que queda del empujon de la momia - 1
	xor 003h		;6456   ; A, con los bits de 3 del reves
	ld hl,06465h		;6458   ; pasos de la momia
	add a,l			;645b   ; HL + A, sin tocar otros registros: pasos de la momia
	ld l,a			;645c   ; L, ya sumado
	adc a,h			;645d   ; el acarreo pasa a H
	sub l			;645e   ; sin contar L dos veces
	ld h,a			;645f   ; H, ya sumado: HL listo
	ld a,(hl)			;6460   ; lee el byte que toca: los pasos de esta vuelta
	ld (03f8eh),a		;6461   ; guarda los pasos de esta vuelta
	ret			;6464   ; fin de momia_siguiente

; ----------------------------------------------------------------------
; DATOS pasos_de_la_momia: Pasos de la momia
;   0x6465..0x6469  (4 bytes)
DATA_pasos_de_la_momia:
	defb 004h,002h,002h,002h	; 6465

; ----------------------------------------------------------------------
; DATOS dibujos_de_la_momia: De frente y de espaldas
;   0x6469..0x6471  (8 bytes)
DATA_dibujos_de_la_momia:
	defb 067h,067h,067h,067h,068h,068h,068h,068h	; 6469  gggghhhh

; ======================================================================
; CODIGO 0x6471..0x64c8  (87 bytes)
; ======================================================================


apunta_una_figura:		; En la lista, por orden de fondo: C, cuantas partes
	ld hl,03fb8h		;6471   ; cuantas figuras hay apuntadas
	push af			;6474   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld a,(hl)			;6475   ; lee cuantas figuras hay apuntadas
	inc (hl)			;6476   ; cuantas figuras hay apuntadas + 1
	ld hl,0dcb9h		;6477   ; la lista de figuras por pintar
	and a			;647a   ; mira si A es cero
	jr z,es_la_ultima		;647b   ; si: es la ultima
	push de			;647d   ; guarda DE: el bucle lo gasta
	push bc			;647e   ; guarda BC: el bucle lo gasta
	ld b,a			;647f
	ld a,d			;6480
	ld de,00002h		;6481   ; 2: para sumarlo
busca_su_sitio:		; Detras de las que esten mas abajo
	add hl,de			;6484   ; HL + DE
	ld de,0000ch		;6485   ; 12: para sumarlo
	cp (hl)			;6488
	jr c,abre_hueco		;6489   ; si: corre el resto de la lista
	djnz busca_su_sitio		;648b   ; repite desde 0x6484, B vueltas
	ld de,0000ah		;648d   ; 10: para sumarlo
	add hl,de			;6490   ; HL + 10
	pop bc			;6491   ; BC otra vez, como en 0x647E
	pop de			;6492   ; DE otra vez, como en 0x647D
	jr es_la_ultima		;6493   ; es la ultima
abre_hueco:		; Corre el resto de la lista
	dec hl			;6495   ; HL, al byte de antes
	dec hl			;6496   ; HL, al byte de antes
	push hl			;6497   ; guarda HL: hace falta para otra cosa
	ld de,0000ch		;6498   ; 12: para sumarlo
	add hl,de			;649b   ; HL + 12
	ex de,hl			;649c   ; HL pasa a DE: la lista de figuras por pintar
	pop hl			;649d   ; HL otra vez, como en 0x6497
	ld a,b			;649e
	inc a			;649f
	add a,a			;64a0   ; de doble en doble, hasta por 4
	add a,a			;64a1   ; de doble en doble, hasta por 4
	ld c,a			;64a2
	add a,a			;64a3   ; de doble en doble, hasta por 2
	add a,c			;64a4
	ld c,a			;64a5
	ld b,000h		;64a6   ; B a cero: solo cuenta C
	push hl			;64a8   ; guarda HL: hace falta para otra cosa
	add hl,bc			;64a9   ; HL + BC
	ex de,hl			;64aa   ; HL pasa a DE, y al reves
	add hl,bc			;64ab   ; 12 + BC
	ex de,hl			;64ac   ; HL pasa a DE, y al reves
	dec de			;64ad   ; DE, al byte de antes de 12
	dec hl			;64ae   ; HL, al byte de antes
	lddr		;64af
	pop hl			;64b1   ; HL otra vez, como en 0x64A8
	pop bc			;64b2   ; saca BC, que se guardo antes de llegar aqui
	pop de			;64b3   ; saca DE, que se guardo antes de llegar aqui
es_la_ultima:		; Es la ultima
	pop af			;64b4   ; saca A y banderas, que se guardo antes de llegar aqui
	jr guarda_la_parte		;64b5   ; donde y cual
apunta_otra_parte:		; De la misma figura
	ld hl,(064c8h)		;64b7   ; el hueco siguiente de la lista de figuras
	ld c,001h		;64ba   ; 1, para C en la lista de figuras por pintar
guarda_la_parte:		; Donde y cual
	ld (hl),c			;64bc   ; guarda C en la lista de figuras por pintar
	inc hl			;64bd   ; HL al byte siguiente de el hueco siguiente de la lista de figuras
	ld (hl),e			;64be   ; guarda E en la lista de figuras por pintar
	inc hl			;64bf   ; HL al byte siguiente de el hueco siguiente de la lista de figuras
	ld (hl),d			;64c0   ; guarda D en la lista de figuras por pintar
	inc hl			;64c1   ; HL al byte siguiente de el hueco siguiente de la lista de figuras
	ld (hl),a			;64c2   ; lo guarda en el hueco siguiente de la lista de figuras
	inc hl			;64c3   ; HL al byte siguiente de el hueco siguiente de la lista de figuras
	ld (064c8h),hl		;64c4   ; guarda el hueco siguiente de la lista de figuras
	ret			;64c7   ; fin de guarda_la_parte

; ----------------------------------------------------------------------
; DATOS var_64C8: El hueco siguiente de la lista de figuras
;   0x64c8..0x64ca  (2 bytes)
DATA_var_64C8:
	defb 000h,000h	; 64c8

; ======================================================================
; CODIGO 0x64ca..0x653a  (112 bytes)
; ======================================================================


pinta_las_apuntadas:		; Solo las que estan por encima de la linea C
	ld hl,03fb8h		;64ca   ; cuantas figuras hay apuntadas
	ld a,(hl)			;64cd   ; lee cuantas figuras hay apuntadas
	and a			;64ce   ; mira si A es cero
	ret z			;64cf   ; sale de pinta_las_apuntadas si es cero
	ld hl,0dcb9h		;64d0   ; la lista de figuras por pintar
	ld b,a			;64d3
una_apuntada:		; Una apuntada
	push bc			;64d4   ; guarda BC mientras llama a pinta_sus_partes
	push hl			;64d5   ; guarda HL mientras llama a pinta_sus_partes
	ld b,(hl)			;64d6
	inc hl			;64d7   ; HL al byte siguiente de la lista de figuras por pintar
	ld e,(hl)			;64d8   ; E, byte bajo de la lista de figuras por pintar
	inc hl			;64d9   ; HL al byte siguiente de la lista de figuras por pintar
	ld d,(hl)			;64da   ; D, byte alto de la lista de figuras por pintar
	ld a,d			;64db
	add a,018h		;64dc   ; A + 0x18
	cp c			;64de
	inc hl			;64df   ; HL al byte siguiente de la lista de figuras por pintar
	ld a,(hl)			;64e0   ; lee la lista de figuras por pintar
	call c,pinta_sus_partes		;64e1   ; Y la marca como ya pintada
	pop hl			;64e4   ; HL otra vez, como en 0x64D5
	ld bc,0000ch		;64e5   ; 12: para sumarlo
	add hl,bc			;64e8   ; HL + 12
	pop bc			;64e9   ; BC otra vez, como en 0x64D4
	djnz una_apuntada		;64ea   ; repite desde 0x64D4, B vueltas
	ret			;64ec   ; fin de una_apuntada
pinta_sus_partes:		; Y la marca como ya pintada
	push bc			;64ed   ; guarda BC mientras llama a pinta_una_figura
	dec hl			;64ee   ; HL, al byte de antes
	ld (hl),090h		;64ef
	inc hl			;64f1   ; HL al byte siguiente, para la proxima
	push hl			;64f2   ; guarda HL mientras llama a pinta_una_figura
	cp 0ffh		;64f3   ; es 0xFF?
	call nz,pinta_una_figura		;64f5   ; con su mascara
	pop hl			;64f8   ; HL otra vez, como en 0x64F2
	pop bc			;64f9   ; BC otra vez, como en 0x64ED
	ld a,b			;64fa
	sub 001h		;64fb   ; A - 1
	ld b,a			;64fd
	ret z			;64fe   ; sale de pinta_sus_partes si es cero
	ret c			;64ff   ; sale de pinta_sus_partes si hay acarreo
	inc hl			;6500   ; HL al byte siguiente, para la proxima
	inc hl			;6501   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;6502   ; E, byte bajo de la direccion leida
	inc hl			;6503   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;6504   ; D, byte alto de la direccion leida
	ld a,d			;6505
	cp c			;6506
	inc hl			;6507   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;6508   ; lee el byte que toca: Y la marca como ya pintada
	jr pinta_sus_partes		;6509   ; Y la marca como ya pintada
descomprime_el_laberinto:		; Un cero y N son N ceros
	push hl			;650b   ; HL pasa a IX
	pop ix		;650c   ; y ya esta en IX
	ld hl,0b700h		;650e   ; el bufer de la ventana
un_byte_del_laberinto:		; Un byte del laberinto
	ld a,(ix+000h)		;6511   ; el byte siguiente
	and a			;6514   ; es cero? (el byte siguiente)
	jr z,unos_ceros		;6515   ; si: unos ceros
	ld (hl),a			;6517   ; lo guarda en el bufer de la ventana
	inc hl			;6518   ; HL al byte siguiente de el bufer de la ventana
un_byte_del_laberinto_1:
	inc ix		;6519   ; IX al byte siguiente
	dec bc			;651b   ; BC, al byte de antes
	jr un_byte_del_laberinto		;651c   ; un byte del laberinto
unos_ceros:		; Unos ceros
	ld d,a			;651e
	inc ix		;651f   ; IX al byte siguiente: cuantos ceros
	ld a,(ix+000h)		;6521   ; cuantos ceros
	and a			;6524   ; es cero? (cuantos ceros)
	jr z,acaba_el_laberinto		;6525   ; si: quinientos ceros detras
unos_ceros_1:
	ld (hl),d			;6527
	inc hl			;6528   ; HL al byte siguiente de el bufer de la ventana
	dec a			;6529
	jp nz,unos_ceros_1		;652a   ; no: atras, a 0x6527
	jr un_byte_del_laberinto_1		;652d   ; atras, a 0x6519
acaba_el_laberinto:		; Quinientos ceros detras
	ld (hl),000h		;652f
	ld e,l			;6531
	ld d,h			;6532
	inc de			;6533   ; DE al byte siguiente, para la proxima
	ld bc,001f4h		;6534   ; 500 bytes
	ldir		;6537   ; copia el bufer de la ventana
	ret			;6539   ; fin de acaba_el_laberinto

; ----------------------------------------------------------------------
; DATOS tabla_de_dibujos: Ciento cinco: lineas, tres bytes de ancho y donde
;   esta
;   0x653a..0x66de  (420 bytes)
DATA_tabla_de_dibujos:
	defb 018h,003h,065h,010h,018h,003h,0f5h,010h,018h,003h,085h,011h,018h,003h,015h,012h	; 653a  ..e.............
	defb 018h,003h,0a5h,012h,018h,003h,035h,013h,008h,003h,0c5h,013h,008h,003h,0f5h,013h	; 654a  ......5.........
	defb 008h,003h,025h,014h,008h,003h,055h,014h,008h,003h,085h,014h,008h,003h,0b5h,014h	; 655a  ..%...U.........
	defb 008h,003h,0e5h,014h,008h,003h,015h,015h,008h,003h,045h,015h,008h,003h,075h,015h	; 656a  ..........E...u.
	defb 008h,003h,0a5h,015h,008h,003h,0d5h,015h,008h,003h,005h,016h,008h,003h,035h,016h	; 657a  ..............5.
	defb 008h,003h,065h,016h,008h,003h,095h,016h,008h,003h,0c5h,016h,008h,003h,0f5h,016h	; 658a  ..e.............
	defb 008h,003h,025h,017h,018h,003h,055h,017h,018h,003h,0e5h,017h,018h,003h,075h,018h	; 659a  ..%...U.......u.
	defb 018h,003h,005h,019h,018h,003h,095h,019h,018h,003h,025h,01ah,018h,003h,0b5h,01ah	; 65aa  ..........%.....
	defb 018h,003h,045h,01bh,018h,003h,0d5h,01bh,018h,003h,065h,01ch,018h,003h,0f5h,01ch	; 65ba  ..E.......e.....
	defb 018h,003h,085h,01dh,010h,003h,015h,01eh,010h,003h,075h,01eh,008h,003h,0d5h,01eh	; 65ca  ..........u.....
	defb 008h,003h,005h,01fh,008h,003h,035h,01fh,008h,003h,065h,01fh,008h,003h,095h,01fh	; 65da  ......5...e.....
	defb 008h,003h,0c5h,01fh,008h,003h,0f5h,01fh,018h,003h,025h,020h,020h,003h,0b5h,020h	; 65ea  ..........%  .. 
	defb 018h,003h,075h,021h,008h,003h,005h,022h,008h,003h,035h,022h,008h,003h,065h,022h	; 65fa  ..u!..."..5"..e"
	defb 008h,003h,095h,022h,008h,003h,0c5h,022h,008h,003h,0f5h,022h,008h,003h,025h,023h	; 660a  ..."..."..."..%#
	defb 010h,003h,055h,023h,010h,003h,0b5h,023h,018h,003h,015h,024h,018h,003h,0a5h,024h	; 661a  ..U#...#...$...$
	defb 018h,003h,035h,025h,018h,003h,0c5h,025h,010h,003h,055h,026h,010h,003h,0b5h,026h	; 662a  ..5%...%..U&...&
	defb 008h,003h,015h,027h,008h,003h,045h,027h,008h,003h,075h,027h,008h,003h,015h,027h	; 663a  ...'..E'..u'...'
	defb 008h,003h,045h,027h,008h,003h,075h,027h,010h,003h,0a5h,027h,010h,003h,005h,028h	; 664a  ..E'..u'...'...(
	defb 010h,003h,065h,028h,010h,003h,0c5h,028h,010h,003h,025h,029h,010h,003h,085h,029h	; 665a  ..e(...(..%)...)
	defb 018h,003h,0e5h,029h,018h,003h,075h,02ah,010h,003h,005h,02bh,008h,003h,065h,02bh	; 666a  ...)..u*...+..e+
	defb 008h,003h,095h,02bh,010h,003h,0c5h,02bh,010h,003h,025h,02ch,010h,003h,085h,02ch	; 667a  ...+...+..%,...,
	defb 010h,003h,0e5h,02ch,010h,003h,045h,02dh,010h,003h,0a5h,02dh,018h,003h,005h,02eh	; 668a  ...,..E-...-....
	defb 001h,003h,095h,02eh,020h,003h,095h,02eh,001h,003h,055h,02fh,020h,003h,055h,02fh	; 669a  .... .....U/ .U/
	defb 018h,003h,015h,030h,018h,003h,0a5h,030h,018h,003h,035h,031h,018h,003h,0c5h,031h	; 66aa  ...0...0..51...1
	defb 018h,003h,055h,032h,018h,003h,0e5h,032h,018h,003h,075h,033h,018h,003h,005h,034h	; 66ba  ..U2...2..u3...4
	defb 018h,003h,095h,034h,018h,003h,025h,035h,018h,003h,0b5h,035h,018h,003h,045h,036h	; 66ca  ...4..%5...5..E6
	defb 018h,003h,0d5h,036h	; 66da

; ======================================================================
; CODIGO 0x66de..0x66f6  (24 bytes)
; ======================================================================


pon_el_conjunto:		; A: 0, 1 o 2; losetas, bloques y fichas
	ld hl,066f6h		;66de   ; fichas, bloques, losetas, y a cero lo que se alarga el poder
	cp 001h		;66e1   ; 1?
	jr c,pon_el_conjunto_1		;66e3   ; si: adelante, a 0x66ED: las fichas de estos tres niveles
	ld hl,066ffh		;66e5
	jr z,pon_el_conjunto_1		;66e8   ; si: adelante, a 0x66ED: las fichas de estos tres niveles
	ld hl,06708h		;66ea
pon_el_conjunto_1:
	ld de,067c2h		;66ed   ; las fichas de estos tres niveles
	ld bc,00009h		;66f0   ; 9 bytes
	ldir		;66f3   ; copia BC bytes de HL a DE en: las fichas de estos tres niveles
	ret			;66f5   ; fin de pon_el_conjunto

; ----------------------------------------------------------------------
; DATOS los_tres_grupos_de_niveles: Fichas, bloques, losetas, y a cero lo que
;   se alarga el poder
;   0x66f6..0x6711  (27 bytes)
DATA_los_tres_grupos_de_niveles:
	defb 014h,07dh,0f4h,079h,0cbh,067h,000h,000h,000h,02bh,094h,08bh,091h,00bh,080h,000h	; 66f6  .}.y.g...+......
	defb 000h,000h,0ddh,09ah,0f4h,079h,0cbh,067h,000h,000h,000h	; 6706  .....y.g...

; ======================================================================
; CODIGO 0x6711..0x6750  (63 bytes)
; ======================================================================


corre_las_losetas:		; Copia de las 56 corrida cuatro puntos, para ir de medio byte en medio byte
	ld a,004h		;6711
	ex af,af'			;6713   ; guarda A en el otro juego: 56 losetas
	ld a,038h		;6714
	ld hl,(067c6h)		;6716   ; 56 losetas
	ld de,0cb39h		;6719   ; las losetas corridas
una_loseta_a_correr:		; Una loseta a correr
	push af			;671c   ; guarda A y banderas: el bucle lo gasta
	push de			;671d   ; guarda DE: el bucle lo gasta
	ld a,010h		;671e
una_loseta_a_correr_1:
	ld bc,00004h		;6720   ; cuatro bytes, y uno a cero por la derecha
	ldir		;6723   ; copia las losetas de estos tres niveles en: las losetas corridas
	ex de,hl			;6725   ; HL pasa a DE: las losetas de estos tres niveles
	ld (hl),000h		;6726
	ex de,hl			;6728   ; HL pasa a DE, y al reves
	inc de			;6729   ; DE al byte siguiente, para la proxima
	dec a			;672a
	jr nz,una_loseta_a_correr_1		;672b   ; no: atras, a 0x6720: cuatro bytes, y uno a cero por la derecha
	ld bc,00050h		;672d
	pop de			;6730   ; DE otra vez, como en 0x671D
	ex de,hl			;6731   ; HL pasa a DE, y al reves
	ex af,af'			;6732   ; guarda A en el otro juego
	push af			;6733   ; guarda A y banderas: el bucle lo gasta
un_punto_a_la_derecha:		; Las ochenta posiciones
	push af			;6734   ; guarda A y banderas: el bucle lo gasta
	push hl			;6735   ; guarda HL: el bucle lo gasta
	push bc			;6736   ; guarda BC: el bucle lo gasta
	inc b			;6737
	and a			;6738   ; mira si A es cero
un_punto_a_la_derecha_1:
	rr (hl)		;6739   ; .: a la derecha, con el acarreo
	inc hl			;673b   ; HL al byte siguiente, para la proxima
	dec c			;673c
	jr nz,un_punto_a_la_derecha_1		;673d   ; no: atras, a 0x6739
	djnz un_punto_a_la_derecha_1		;673f   ; repite desde 0x6739, B vueltas
	pop bc			;6741   ; BC otra vez, como en 0x6736
	pop hl			;6742   ; HL otra vez, como en 0x6735
	pop af			;6743   ; A y banderas otra vez, como en 0x6734
	dec a			;6744
	jr nz,un_punto_a_la_derecha		;6745   ; no: las ochenta posiciones
	add hl,bc			;6747   ; HL + BC
	pop af			;6748   ; A y banderas otra vez, como en 0x6733
	ex af,af'			;6749   ; guarda A en el otro juego
	ex de,hl			;674a   ; HL pasa a DE, y al reves
	pop af			;674b   ; A y banderas otra vez, como en 0x671C
	dec a			;674c
	jr nz,una_loseta_a_correr		;674d   ; no: una loseta a correr
	ret			;674f   ; fin de un_punto_a_la_derecha

; ----------------------------------------------------------------------
; DATOS texto_press_fire: Columna, linea, color y letras
;   0x6750..0x6769  (25 bytes)
DATA_texto_press_fire:
	defb 006h,00bh,060h,020h,050h,052h,045h,053h,053h,020h,046h,049h,052h,045h,020h,054h	; 6750  ..` PRESS FIRE T
	defb 04fh,020h,053h,054h,041h,052h,054h,0a0h,0ffh	; 6760  O START..

; ----------------------------------------------------------------------
; DATOS texto_ready: Tres lineas
;   0x6769..0x6788  (31 bytes)
DATA_texto_ready:
	defb 00ch,00ch,071h,020h,020h,020h,020h,020h,020h,0a0h,00ch,00dh,071h,020h,052h,045h	; 6769  ..q      ...q RE
	defb 041h,044h,059h,0a0h,00ch,00eh,071h,020h,020h,020h,020h,020h,020h,0a0h,0ffh	; 6779  ADY...q      ..

; ----------------------------------------------------------------------
; DATOS texto_ok: Tres lineas
;   0x6788..0x67a4  (28 bytes)
DATA_texto_ok:
	defb 00dh,00ch,071h,020h,020h,020h,020h,020h,0a0h,00dh,00dh,071h,020h,020h,04fh,04bh	; 6788  ..q     ...q  OK
	defb 020h,0a0h,00dh,00eh,071h,020h,020h,020h,020h,020h,0a0h,0ffh	; 6798   ...q     ..

; ----------------------------------------------------------------------
; DATOS texto_score: Columna, linea, color y letras
;   0x67a4..0x67ac  (8 bytes)
DATA_texto_score:
	defb 00ah,000h,058h,053h,043h,04fh,052h,0c5h	; 67a4  ..XSCOR.

; ----------------------------------------------------------------------
; DATOS texto_de_los_puntos: Seis cifras; la ultima siempre es 0
;   0x67ac..0x67b6  (10 bytes)
DATA_texto_de_los_puntos:
	defb 010h,000h,050h,030h,030h,030h,030h,030h,0b0h,0ffh	; 67ac  ..P00000..

; ----------------------------------------------------------------------
; DATOS texto_stage: Y el numero
;   0x67b6..0x67c1  (11 bytes)
DATA_texto_stage:
	defb 00dh,00ch,050h,053h,054h,041h,047h,045h,020h,030h,0a0h	; 67b6  ..PSTAGE 0.

; ----------------------------------------------------------------------
; DATOS suelto_67C1: Un espacio con el bit 7
;   0x67c1..0x67c2  (1 bytes)
DATA_suelto_67C1:
	defb 0ffh	; 67c1

; ----------------------------------------------------------------------
; DATOS grupo_en_curso: Fichas, bloques, losetas y lo que se alarga el poder
;   0x67c2..0x67ca  (8 bytes)
DATA_grupo_en_curso:
	defb 014h,07dh,0f4h,079h,0cbh,067h,000h,000h	; 67c2  .}.y.g..

; ----------------------------------------------------------------------
; DATOS partidas_jugadas: A cero cada vez que cambia el grupo
;   0x67ca..0x67cb  (1 bytes)
DATA_partidas_jugadas:
	defb 000h	; 67ca

; ----------------------------------------------------------------------
; DATOS losetas_del_castillo: Cincuenta y seis, de 32 por 16 puntos; niveles 1
;   a 3 y 7 a 9
;   0x67cb..0x75cb  (3584 bytes)
DATA_losetas_del_castillo:
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 67cb  ......0.......0.
	defb 000h,00ch,00ch,000h,000h,030h,003h,000h,000h,0c0h,000h,0c0h,003h,000h,000h,030h	; 67db  .....0.........0
	defb 00ch,000h,000h,00ch,030h,000h,000h,003h,0c0h,000h,000h,000h,030h,000h,000h,003h	; 67eb  ....0.......0...
	defb 00ch,000h,000h,00ch,003h,000h,000h,030h,000h,0c0h,000h,0c0h,000h,030h,003h,000h	; 67fb  .......0.....0..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,002h,030h,000h	; 680b  ......0.......0.
	defb 000h,00dh,0cch,000h,000h,033h,023h,000h,000h,0c6h,050h,0c0h,003h,006h,050h,030h	; 681b  .....3#...P...P0
	defb 00ch,006h,010h,00ch,030h,003h,020h,003h,0c0h,001h,0c0h,000h,030h,003h,020h,003h	; 682b  ....0. .....0. .
	defb 00ch,002h,000h,00ch,003h,002h,010h,030h,000h,0c0h,000h,0c0h,000h,030h,0c3h,000h	; 683b  .......0.....0..
	defb 000h,00fh,08ch,000h,000h,01ch,070h,000h,000h,060h,08ch,000h,001h,081h,043h,000h	; 684b  ......p..`....C.
	defb 0c6h,020h,080h,0c0h,03ch,001h,000h,030h,06ah,000h,001h,04ch,0d4h,000h,002h,083h	; 685b  . ..<..0j..L....
	defb 080h,002h,000h,001h,0c2h,020h,010h,007h,0e8h,040h,000h,01bh,0d4h,022h,080h,065h	; 686b  ..... ...@...".e
	defb 0ebh,005h,001h,001h,0ddh,0c2h,086h,029h,0aah,0a8h,010h,011h,0d5h,055h,060h,023h	; 687b  .......).....U`#
	defb 0aah,0aah,0c1h,001h,0f5h,055h,084h,005h,0eah,0aah,08ah,003h,0d5h,055h,084h,017h	; 688b  .....U.......U..
	defb 0eah,0aah,0a0h,0aeh,07dh,054h,0c5h,058h,0beh,0aah,0a2h,0e0h,057h,0d5h,0d5h,080h	; 689b  ....}T.X....W...
	defb 0abh,0eah,0aeh,008h,055h,0fdh,0d9h,004h,0abh,0ffh,0e2h,000h,055h,0d7h,081h,000h	; 68ab  ....U.......U...
	defb 0aah,0aah,0c0h,000h,055h,0d5h,070h,000h,0abh,0aah,0ach,004h,0d5h,055h,057h,008h	; 68bb  ....U.p......UW.
	defb 0abh,04fh,082h,000h,05ch,01ch,071h,000h,0b0h,060h,08ch,024h,0c1h,081h,043h,008h	; 68cb  .O..\.q..`.$..C.
	defb 0c6h,020h,080h,0d7h,0bch,001h,000h,03ch,0eah,000h,001h,04eh,0d4h,000h,002h,083h	; 68db  . .....<...N....
	defb 080h,002h,000h,001h,0c2h,020h,010h,007h,0e8h,040h,000h,01bh,0d4h,022h,080h,065h	; 68eb  ..... ...@...".e
	defb 0ebh,005h,001h,001h,0ddh,0c2h,086h,029h,0aah,0a8h,010h,011h,0d5h,055h,060h,023h	; 68fb  .......).....U`#
	defb 000h,00fh,0cch,000h,000h,01ch,038h,000h,000h,060h,006h,000h,001h,0c0h,081h,080h	; 690b  ......8..`......
	defb 006h,0a8h,000h,063h,038h,050h,000h,01ch,060h,002h,000h,086h,080h,000h,002h,001h	; 691b  ...c8P..`.......
	defb 080h,000h,005h,021h,0e0h,050h,00ah,007h,0e8h,028h,000h,019h,0d6h,000h,000h,061h	; 692b  ...!.P...(.....a
	defb 0ach,082h,001h,009h,0d5h,040h,006h,001h,0aah,0a8h,010h,001h,0d5h,056h,040h,001h	; 693b  .....@.......V@.
	defb 0eah,0abh,0a0h,003h,0d5h,055h,041h,041h,0eah,0abh,0a2h,083h,0f5h,055h,000h,015h	; 694b  .....UAA.....U..
	defb 06ah,0abh,088h,00bh,01fh,057h,000h,05ch,006h,0afh,04ah,0b0h,001h,0d5h,0c5h,0e1h	; 695b  j....W.\..J.....
	defb 010h,06bh,0abh,0d2h,000h,01fh,05dh,0a0h,000h,007h,0b0h,0c0h,080h,081h,0c0h,0e0h	; 696b  .k....].........
	defb 041h,003h,020h,0c2h,080h,00ch,011h,094h,000h,020h,020h,0c1h,008h,080h,000h,0eah	; 697b  A. ......  .....
	defb 0abh,00fh,084h,0a3h,0dch,01ch,071h,0dch,0b0h,060h,08ch,0b0h,0c9h,080h,043h,0c0h	; 698b  ......q..`....C.
	defb 006h,020h,000h,0c0h,03ch,001h,000h,030h,06ah,000h,001h,04ch,0d4h,028h,002h,083h	; 699b  . ..<..0j..L.(..
	defb 080h,010h,020h,001h,0c2h,020h,010h,007h,0e8h,000h,000h,01bh,0d4h,000h,080h,065h	; 69ab  .. .. .........e
	defb 0ebh,005h,001h,001h,0ddh,0c2h,086h,001h,0aah,0a8h,010h,011h,0d5h,055h,061h,023h	; 69bb  .............Ua#
	defb 0ebh,0abh,0eah,0eah,035h,05eh,03dh,07dh,08fh,0b0h,006h,0afh,023h,0c1h,021h,0d7h	; 69cb  ....5^=}....#.!.
	defb 003h,002h,080h,06ah,00ch,001h,000h,0bdh,030h,000h,000h,056h,0c0h,010h,002h,001h	; 69db  ...j....0..V....
	defb 080h,020h,005h,001h,0e0h,050h,002h,007h,0e8h,000h,000h,011h,0d6h,001h,000h,061h	; 69eb  . ...P.........a
	defb 0ach,082h,001h,009h,0d5h,040h,006h,001h,0aah,0a8h,010h,001h,0d5h,056h,040h,001h	; 69fb  .....@.......V@.
	defb 0ebh,0aah,0aah,0fah,0fdh,0d5h,055h,05fh,0ffh,0aah,0aah,0afh,0ffh,0d5h,055h,055h	; 6a0b  ......U_......UU
	defb 0ffh,0eah,0aah,0aah,0ffh,0f5h,055h,055h,0ffh,0feh,0aah,0aah,0ffh,0ffh,055h,055h	; 6a1b  ......UU......UU
	defb 0ffh,0ffh,0eah,0aah,0ffh,0ffh,0fdh,055h,0ffh,0ffh,0feh,0aah,0ffh,0ffh,0ffh,0d5h	; 6a2b  .......U........
	defb 0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh	; 6a3b  ................
	defb 0d3h,040h,020h,0d7h,0ach,080h,040h,0edh,0f0h,040h,020h,0ffh,0c8h,000h,005h,0ffh	; 6a4b  .@ ...@..@ .....
	defb 014h,088h,02bh,0ffh,008h,010h,05fh,0ffh,000h,002h,0bfh,0ffh,000h,005h,0ffh,0ffh	; 6a5b  ..+..._.........
	defb 010h,02bh,0ffh,0ffh,021h,05fh,0ffh,0ffh,082h,0bfh,0ffh,0ffh,011h,0ffh,0ffh,0ffh	; 6a6b  .+..!_..........
	defb 0abh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6a7b  ...._...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,07fh,0ffh,0ffh,0e0h,08fh,0ffh,0ffh,080h,003h,0ffh	; 6a8b  ................
	defb 0feh,000h,020h,0ffh,0f8h,000h,010h,03ch,0e0h,010h,000h,00eh,080h,000h,000h,003h	; 6a9b  .. ....<........
	defb 080h,000h,004h,021h,0e0h,050h,00ah,007h,0e8h,028h,014h,019h,0d6h,000h,000h,061h	; 6aab  ...!.P...(.....a
	defb 0aah,082h,001h,009h,0d5h,040h,006h,001h,0bah,0a8h,010h,001h,0d5h,056h,040h,001h	; 6abb  .....@.......V@.
	defb 0abh,000h,000h,000h,05ch,020h,008h,000h,0b0h,000h,011h,004h,0c0h,080h,008h,008h	; 6acb  ....\ ..........
	defb 0c1h,040h,000h,057h,0a0h,000h,010h,0ach,080h,000h,029h,070h,0c0h,000h,016h,0c0h	; 6adb  .@.W......)p....
	defb 088h,000h,00bh,0e9h,0c0h,010h,05dh,0d0h,080h,002h,0b0h,0a0h,0c0h,005h,0c0h,080h	; 6aeb  ......].........
	defb 0a0h,02bh,000h,0c4h,0c0h,05ch,000h,082h,0a2h,0bah,000h,0a4h,0d5h,0d4h,000h,0c0h	; 6afb  .+...\..........
	defb 0d3h,008h,004h,0e0h,0ach,000h,002h,0c0h,0f0h,008h,004h,0aah,0c8h,080h,000h,0d5h	; 6b0b  ................
	defb 014h,000h,000h,0efh,008h,000h,004h,0bch,000h,000h,002h,0f0h,000h,000h,005h,0c0h	; 6b1b  ................
	defb 000h,029h,02bh,000h,010h,050h,05ch,000h,020h,000h,0b0h,000h,010h,005h,0c4h,000h	; 6b2b  .)+..P\. .......
	defb 020h,02bh,080h,020h,000h,01dh,041h,000h,002h,0b2h,082h,080h,005h,0c1h,001h,000h	; 6b3b   +. ..A.........
	defb 0ebh,0aah,0aah,0eah,035h,0d5h,055h,07dh,08fh,0aah,0aah,0afh,053h,0d5h,055h,057h	; 6b4b  ....5.U}....S.UW
	defb 008h,0eah,0aah,0aah,001h,035h,055h,055h,021h,0ceh,0aah,0aah,003h,023h,055h,055h	; 6b5b  .....5UU!....#UU
	defb 00ch,054h,0eah,0aah,031h,02ah,035h,055h,0c1h,001h,04eh,0aah,030h,022h,0a3h,055h	; 6b6b  .T..1*5U..N.0".U
	defb 00ch,002h,014h,0eah,003h,000h,002h,035h,000h,0c2h,020h,0ceh,000h,030h,003h,023h	; 6b7b  .......5.. ..0.#
	defb 0d3h,008h,000h,0d7h,0ach,000h,080h,0ech,0f0h,008h,040h,0f2h,0c8h,080h,085h,0c5h	; 6b8b  ..........@.....
	defb 014h,000h,02bh,010h,008h,000h,05fh,0c2h,000h,000h,0b0h,0c0h,000h,005h,0cah,030h	; 6b9b  ..+..._........0
	defb 000h,02bh,014h,08ch,021h,05ch,040h,0c3h,042h,0b1h,044h,080h,011h,0cah,000h,0c3h	; 6bab  .+..!\@.B.D.....
	defb 0abh,010h,040h,08ch,05fh,000h,000h,030h,0b0h,0d2h,000h,0c0h,0c2h,030h,003h,000h	; 6bbb  ..@._..0.....0..
	defb 0aah,0aah,0abh,0eah,055h,055h,055h,07dh,0eah,0aah,0aah,0bfh,0d5h,055h,055h,057h	; 6bcb  ....UUU}.....UUW
	defb 0eah,0aah,0aah,0adh,07dh,055h,055h,057h,0beh,0aah,0aah,0abh,057h,055h,055h,055h	; 6bdb  ....}UUW....WUUU
	defb 0abh,0eah,0aah,0abh,055h,0fdh,055h,055h,0aah,0ffh,0aah,0abh,055h,0d7h,0d5h,057h	; 6beb  ....U.UU....U..W
	defb 0aah,0eah,0fah,0abh,055h,0d5h,07dh,055h,0abh,0aah,0afh,0abh,055h,0d5h,055h,0f7h	; 6bfb  ....U.}U....U.U.
	defb 0abh,0eah,0abh,0eah,055h,0d5h,055h,07dh,0aah,0eah,0aah,0afh,0d5h,0d5h,055h,057h	; 6c0b  ....U.U}......UW
	defb 06ah,0aah,0aah,0aah,0fdh,0d5h,055h,055h,0bfh,0aah,0aah,0aah,057h,0d5h,055h,055h	; 6c1b  j.....UU....W.UU
	defb 0abh,0eah,0aah,0aah,055h,07dh,055h,055h,0aah,0beh,0aah,0aah,055h,057h,0d5h,055h	; 6c2b  ....U}UU....UW.U
	defb 0aah,0abh,0fah,0aah,055h,055h,07fh,055h,0aah,0aah,0afh,0aah,055h,055h,055h,0f5h	; 6c3b  ....UU.U....UUU.
	defb 03ch,03fh,075h,007h,09eh,035h,0aeh,02ch,074h,028h,0f5h,058h,0c6h,0a0h,03eh,0e0h	; 6c4b  <?u..5.,t(.X..>.
	defb 085h,060h,08fh,084h,007h,0a1h,063h,00ch,08eh,020h,0b4h,0c4h,018h,061h,0ech,030h	; 6c5b  .`....c.. ...a.0
	defb 034h,0a0h,075h,00ch,030h,021h,01eh,0c3h,028h,020h,027h,000h,031h,060h,054h,003h	; 6c6b  4.u.0!..( '.1`T.
	defb 0aah,080h,020h,00ch,077h,020h,004h,030h,0b8h,0c0h,000h,0c0h,0c2h,030h,003h,000h	; 6c7b  .. .w .0.....0..
	defb 018h,03fh,0d6h,0cch,014h,07fh,0ffh,005h,039h,0beh,0deh,094h,0feh,03fh,065h,005h	; 6c8b  .?......9....?e.
	defb 04eh,07eh,0d6h,00fh,085h,03fh,06ch,09ch,0c6h,03fh,0d6h,071h,0a5h,07fh,06dh,0e2h	; 6c9b  N~...?l..?.q..m.
	defb 047h,0beh,0bfh,029h,09eh,03fh,055h,060h,078h,0beh,0a6h,020h,0a1h,03fh,055h,024h	; 6cab  G..).?U`x.. .?U$
	defb 0f0h,03fh,0eeh,078h,0a2h,0beh,0b4h,0cdh,075h,0ffh,07fh,026h,0abh,07eh,0aeh,005h	; 6cbb  .?.x....u..&.~..
	defb 0abh,020h,010h,080h,0dch,00eh,0f8h,0c8h,0f2h,01dh,0a4h,0a4h,0c8h,02bh,04eh,0c0h	; 6ccb  . ...........+N.
	defb 014h,051h,09bh,0e3h,008h,061h,011h,09eh,002h,053h,099h,049h,000h,0e5h,022h,00ah	; 6cdb  .Q...a...S.I..".
	defb 001h,0b1h,0f6h,098h,011h,00bh,0fdh,030h,023h,086h,0dch,0e0h,013h,00fh,0efh,020h	; 6ceb  .......0#...... 
	defb 02fh,08fh,07eh,0a4h,018h,0ffh,0adh,021h,015h,01fh,056h,0f2h,058h,01fh,0efh,059h	; 6cfb  /.~....!..V.X..Y
	defb 0b4h,07fh,0fch,0a8h,051h,0dfh,05ch,008h,0bah,08eh,0b6h,08ah,0efh,01fh,0fbh,055h	; 6d0b  ....Q.\........U
	defb 0c2h,0b7h,0d1h,0bfh,08bh,0c4h,094h,0edh,091h,008h,089h,0d3h,0c1h,0a8h,0cfh,0a1h	; 6d1b  ................
	defb 0a1h,04ah,086h,011h,0c0h,0bdh,0c4h,001h,0a4h,077h,0ach,041h,0d0h,005h,0d8h,022h	; 6d2b  .J.......w.A..."
	defb 0e0h,02bh,070h,041h,0c1h,05ch,000h,0a3h,0aah,0b0h,084h,001h,0d5h,0c0h,002h,001h	; 6d3b  .+pA.\..........
	defb 0abh,000h,000h,000h,05ch,020h,000h,000h,0b0h,000h,000h,000h,0c0h,080h,040h,000h	; 6d4b  ....\ ........@.
	defb 0c1h,040h,000h,003h,0a0h,000h,090h,00ch,080h,000h,090h,020h,0c0h,001h,088h,0c0h	; 6d5b  .@......... ....
	defb 0a8h,001h,02bh,089h,0c0h,021h,068h,080h,0e0h,001h,030h,000h,0c0h,000h,0a0h,080h	; 6d6b  ..+..!h...0.....
	defb 0a0h,000h,018h,004h,0d0h,004h,0e4h,082h,0a0h,031h,08ch,084h,0d4h,081h,05ch,040h	; 6d7b  .........1....\@
	defb 0fbh,001h,0e4h,080h,0dch,000h,084h,000h,0f0h,000h,09ch,002h,0c8h,001h,0f8h,005h	; 6d8b  ................
	defb 014h,081h,06ch,083h,008h,006h,05ah,004h,000h,09ah,068h,0b0h,000h,014h,0c8h,0c0h	; 6d9b  ..l...Z...h.....
	defb 000h,030h,0eah,000h,010h,011h,0c8h,000h,020h,031h,0a8h,000h,010h,052h,0b0h,020h	; 6dab  .0...... 1...R. 
	defb 020h,030h,090h,000h,000h,011h,080h,000h,000h,036h,000h,010h,050h,058h,000h,000h	; 6dbb   0.......6..PX..
	defb 013h,000h,02ch,000h,0ach,004h,0b0h,000h,0f0h,008h,060h,000h,0c8h,080h,0b0h,000h	; 6dcb  ..,.......`.....
	defb 014h,000h,02ch,000h,008h,000h,063h,000h,000h,000h,0a0h,0c0h,000h,005h,0c0h,030h	; 6ddb  ..,...c........0
	defb 000h,02bh,020h,00ch,021h,05ch,060h,003h,042h,0b0h,020h,000h,011h,0cah,060h,003h	; 6deb  .+ .!\`.B. ...`.
	defb 0abh,012h,020h,00ch,05fh,000h,080h,030h,0b0h,0d0h,000h,0c0h,0c2h,030h,003h,000h	; 6dfb  .. ._..0.....0..
	defb 000h,00dh,0aah,0c0h,000h,003h,055h,070h,000h,001h,0aah,0ach,000h,003h,055h,057h	; 6e0b  ......Up......UW
	defb 000h,00dh,0aah,0abh,000h,031h,055h,055h,000h,0c1h,0aah,0aah,003h,001h,0d5h,055h	; 6e1b  .....1UU.......U
	defb 00ch,000h,0eah,0aah,030h,000h,035h,055h,0c0h,001h,00eh,0aah,030h,001h,0a3h,055h	; 6e2b  ....0.5U....0..U
	defb 00ch,001h,084h,0eah,003h,001h,024h,035h,000h,0c0h,080h,0ceh,000h,031h,013h,003h	; 6e3b  ......$5.....1..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,07fh,0ffh,0ffh,0e0h,08fh,0ffh,0ffh,080h,003h,0ffh	; 6e4b  ................
	defb 0feh,000h,020h,0ffh,038h,000h,010h,03fh,060h,010h,000h,00fh,080h,000h,000h,003h	; 6e5b  .. .8..?`.......
	defb 080h,000h,004h,021h,0e0h,050h,00ah,007h,0e8h,028h,014h,019h,0d6h,000h,000h,061h	; 6e6b  ...!.P...(.....a
	defb 0aah,082h,001h,009h,0d5h,040h,006h,001h,0bah,0a8h,010h,001h,0d5h,056h,040h,001h	; 6e7b  .....@.......V@.
	defb 0aah,0afh,08ch,001h,0d5h,05ch,070h,001h,0aah,0e0h,08ch,001h,0d5h,081h,043h,001h	; 6e8b  .....\p.......C.
	defb 0eeh,020h,080h,0c3h,03ch,001h,000h,03ch,06ah,000h,001h,04eh,0d4h,000h,002h,083h	; 6e9b  . ..<..<j..N....
	defb 080h,002h,000h,001h,0c2h,008h,010h,007h,0e8h,000h,000h,01bh,0d4h,022h,080h,065h	; 6eab  .............".e
	defb 0ebh,005h,001h,001h,0ddh,0c2h,086h,029h,0aah,0a8h,010h,011h,0d5h,055h,060h,023h	; 6ebb  .......).....U`#
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,0c0h,003h,030h,000h	; 6ecb  ......0.......0.
	defb 030h,00ch,00ch,000h,01ch,030h,003h,000h,02bh,0c0h,000h,0c0h,010h,0c0h,000h,030h	; 6edb  0....0..+......0
	defb 024h,030h,000h,00ch,000h,00ch,000h,003h,000h,003h,000h,000h,000h,000h,0c0h,003h	; 6eeb  $0..............
	defb 000h,083h,0a0h,00ch,081h,00dh,020h,030h,000h,030h,020h,0c0h,000h,0c4h,023h,000h	; 6efb  ...... 0.0 ...#.
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,003h	; 6f0b  ......0.......0.
	defb 000h,00ch,00ch,00ch,000h,030h,003h,030h,000h,0c0h,000h,0e8h,003h,000h,003h,050h	; 6f1b  .....0.0.......P
	defb 00ch,000h,00ch,020h,030h,000h,030h,000h,0c0h,000h,042h,000h,030h,000h,084h,000h	; 6f2b  ... 0.0...B.0...
	defb 00ch,001h,0c0h,000h,003h,001h,0f0h,020h,000h,0c1h,0ach,000h,000h,031h,057h,000h	; 6f3b  ....... .....1W.
	defb 0aah,0afh,0abh,0eah,055h,05ch,075h,07dh,0eah,0e0h,08eh,0bfh,0d5h,081h,043h,057h	; 6f4b  ....U\u}......CW
	defb 0eeh,020h,080h,0edh,07ch,001h,000h,037h,0eah,000h,001h,04fh,0d4h,000h,002h,083h	; 6f5b  . ..|..7...O....
	defb 080h,002h,000h,001h,0c2h,020h,010h,007h,0e8h,040h,000h,01bh,0d4h,022h,080h,065h	; 6f6b  ..... ...@...".e
	defb 0ebh,005h,001h,001h,0ddh,0c2h,086h,029h,0aah,0a8h,010h,011h,0d5h,055h,060h,023h	; 6f7b  .......).....U`#
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6f8b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6f9b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6fab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6fbb  ................
	defb 000h,00ch,0ech,000h,000h,003h,018h,000h,000h,006h,034h,000h,000h,00ch,01ah,000h	; 6fcb  ..........4.....
	defb 000h,00ch,00ah,000h,000h,018h,001h,000h,000h,0d8h,009h,040h,003h,018h,001h,030h	; 6fdb  ...........@...0
	defb 00ch,00ch,002h,00ch,030h,00ch,002h,003h,0c0h,006h,004h,000h,030h,00bh,09ah,003h	; 6feb  ....0.......0...
	defb 00ch,000h,0e2h,00ch,003h,010h,000h,030h,000h,0d0h,002h,0c0h,000h,030h,007h,000h	; 6ffb  .......0.....0..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,002h,030h,000h	; 700b  ......0.......0.
	defb 000h,00dh,0cch,000h,000h,033h,023h,000h,000h,0c7h,090h,0c0h,003h,007h,0d0h,030h	; 701b  .....3#........0
	defb 00ch,007h,0d0h,00ch,030h,003h,0a0h,003h,0c0h,001h,0c0h,000h,030h,003h,020h,003h	; 702b  ....0.......0. .
	defb 00ch,007h,0d0h,00ch,003h,000h,0d0h,030h,000h,0c3h,080h,0c0h,000h,031h,0c3h,000h	; 703b  .......0.....1..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 704b  ......0.......0.
	defb 000h,00ch,00ch,000h,000h,030h,003h,000h,000h,0c0h,000h,0c0h,003h,000h,000h,030h	; 705b  .....0.........0
	defb 00ch,001h,0e0h,00ch,030h,006h,038h,003h,0c0h,00dh,0fch,000h,030h,007h,018h,003h	; 706b  ....0.8.....0...
	defb 00ch,001h,0e0h,00ch,003h,000h,000h,030h,000h,0c0h,000h,0c0h,000h,030h,003h,000h	; 707b  .......0.....0..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 708b  ......0.......0.
	defb 000h,00ch,00ch,000h,000h,030h,003h,000h,000h,0c0h,000h,0c0h,003h,001h,0c0h,030h	; 709b  .....0.........0
	defb 00ch,003h,030h,00ch,030h,006h,058h,003h,0c0h,00fh,01ch,000h,030h,007h,0f8h,003h	; 70ab  ..0.0.X.....0...
	defb 00ch,001h,0e0h,00ch,003h,000h,010h,030h,000h,0c0h,0c0h,0c0h,000h,030h,003h,000h	; 70bb  .......0.....0..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 70cb  ......0.......0.
	defb 000h,00dh,0cch,000h,000h,033h,023h,000h,000h,0c6h,050h,0c0h,003h,006h,050h,030h	; 70db  .....3#...P...P0
	defb 00ch,006h,010h,00ch,030h,007h,038h,003h,0c0h,00dh,0fch,000h,030h,007h,0f8h,003h	; 70eb  ....0.8.....0...
	defb 00ch,005h,0e0h,00ch,003h,004h,010h,030h,000h,0c0h,000h,0c0h,000h,030h,0c3h,000h	; 70fb  .......0.....0..
	defb 000h,00dh,0cch,000h,000h,003h,030h,000h,000h,006h,050h,000h,000h,006h,050h,000h	; 710b  ......0...P...P.
	defb 000h,006h,01ch,000h,000h,033h,023h,000h,000h,0c1h,0c0h,0c0h,003h,000h,000h,030h	; 711b  .....3#........0
	defb 00ch,001h,0e0h,00ch,030h,006h,0f8h,003h,0c0h,00dh,07ch,000h,030h,006h,0f8h,003h	; 712b  ....0.....|.0...
	defb 00ch,001h,0e0h,00ch,003h,001h,080h,030h,000h,0c2h,020h,0c0h,000h,034h,013h,000h	; 713b  .......0.. ..4..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,03bh,030h,000h	; 714b  ......0......;0.
	defb 000h,0e6h,00ch,000h,001h,07dh,083h,000h,001h,07ch,060h,0c0h,002h,07eh,018h,030h	; 715b  .....}...|`..~.0
	defb 00eh,07eh,016h,00ch,031h,0beh,01dh,083h,0c0h,07eh,00fh,0e0h,032h,01fh,00fh,053h	; 716b  .~..1....~..2..S
	defb 00ch,027h,00eh,04ch,003h,019h,08dh,070h,001h,0ceh,068h,0c0h,000h,034h,01fh,000h	; 717b  .'.L...p..h..4..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,03bh,030h,000h	; 718b  ......0......;0.
	defb 000h,0d6h,00ch,000h,001h,0f1h,083h,000h,001h,0f0h,060h,0c0h,003h,0f8h,058h,030h	; 719b  ..........`...X0
	defb 00eh,0f8h,066h,00ch,031h,0f8h,07dh,083h,0c2h,07ch,03fh,0e0h,033h,09ch,03fh,093h	; 71ab  ..f.1.}..|?.3.?.
	defb 00dh,0e6h,03eh,05ch,003h,0f9h,09fh,070h,000h,0c4h,078h,0c0h,000h,030h,01fh,000h	; 71bb  ..>\...p..x..0..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,03bh,030h,000h	; 71cb  ......0......;0.
	defb 000h,0c6h,00ch,000h,001h,0c1h,083h,000h,001h,0c1h,060h,0c0h,003h,0e1h,098h,030h	; 71db  ..........`....0
	defb 00fh,0e1h,0eeh,00ch,031h,0e0h,0f9h,083h,0c2h,070h,0fch,0e0h,033h,098h,0ffh,093h	; 71eb  ....1....p..3...
	defb 00dh,0e6h,07eh,0ach,003h,081h,0feh,070h,000h,0c0h,079h,0c0h,000h,030h,09fh,000h	; 71fb  ..~....p..y..0..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,03bh,030h,000h	; 720b  ......0......;0.
	defb 000h,0c6h,00ch,000h,001h,005h,083h,000h,001h,006h,060h,0c0h,003h,087h,0d8h,030h	; 721b  ..........`....0
	defb 00fh,087h,0e6h,00ch,031h,0c3h,0e1h,083h,0c2h,073h,0e1h,0e0h,033h,09bh,0f3h,033h	; 722b  ....1....s..3..3
	defb 00fh,006h,0f6h,0ach,003h,001h,0f4h,070h,001h,0c2h,07bh,0c0h,000h,031h,09fh,000h	; 723b  .......p..{..1..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 724b  ......0.......0.
	defb 000h,00ch,00ch,000h,000h,03fh,0ffh,000h,000h,0e4h,081h,0c0h,003h,0a0h,009h,070h	; 725b  .....?.........p
	defb 00dh,064h,005h,0ach,031h,020h,011h,063h,0c1h,0a8h,081h,0a0h,031h,03fh,0ffh,063h	; 726b  .d..1 .c....1?.c
	defb 00dh,06ah,0a9h,0ach,003h,0e0h,001h,0f0h,000h,0e5h,055h,0c0h,000h,03fh,0ffh,000h	; 727b  .j........U..?..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 728b  ......0.......0.
	defb 000h,00ch,00ch,000h,000h,030h,003h,000h,000h,0c0h,000h,0c0h,003h,000h,000h,030h	; 729b  .....0.........0
	defb 00ch,001h,0e0h,00ch,030h,006h,038h,003h,0c0h,00dh,07ch,000h,030h,006h,0f8h,003h	; 72ab  ....0.8...|.0...
	defb 00ch,001h,0e0h,00ch,003h,000h,000h,030h,000h,0c0h,000h,0c0h,000h,030h,003h,000h	; 72bb  .......0.....0..
	defb 000h,00ch,074h,000h,000h,003h,098h,000h,000h,001h,028h,000h,000h,002h,09ch,000h	; 72cb  ..t.......(.....
	defb 000h,00ch,0b2h,060h,000h,010h,023h,0b0h,000h,0d8h,0a6h,050h,003h,006h,0f5h,010h	; 72db  ...`..#....P....
	defb 00ch,001h,09dh,009h,030h,000h,004h,004h,0c0h,000h,004h,08ah,030h,000h,006h,067h	; 72eb  ....0.......0..g
	defb 00ch,000h,001h,0dch,003h,000h,000h,030h,000h,0c0h,000h,0c0h,000h,030h,003h,000h	; 72fb  .......0.....0..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 730b  ......0.......0.
	defb 000h,00ch,00ch,000h,000h,030h,003h,000h,000h,0c0h,000h,0c0h,003h,000h,000h,030h	; 731b  .....0.........0
	defb 00ch,000h,000h,00ch,030h,000h,000h,003h,0c0h,000h,000h,000h,030h,000h,000h,003h	; 732b  ....0.......0...
	defb 00ch,000h,000h,00ch,003h,000h,000h,031h,000h,0c0h,000h,0ceh,000h,030h,003h,031h	; 733b  .......1.....0.1
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 734b  ......0.......0.
	defb 000h,00ch,00ch,000h,000h,030h,003h,000h,000h,0c0h,000h,0c0h,003h,000h,000h,030h	; 735b  .....0.........0
	defb 00ch,000h,000h,00ch,030h,000h,000h,003h,0c0h,000h,000h,000h,030h,000h,000h,003h	; 736b  ....0.......0...
	defb 00ch,000h,000h,00ch,0e3h,000h,000h,030h,01ch,0c0h,000h,0c0h,0e7h,030h,003h,000h	; 737b  .......0.....0..
	defb 000h,00ch,00ch,04eh,000h,003h,030h,0b3h,000h,000h,0c0h,0eeh,080h,002h,070h,0dbh	; 738b  ...N..0.......p.
	defb 060h,009h,0e4h,06eh,018h,027h,0f9h,03bh,006h,09fh,0feh,04eh,001h,0ffh,0ffh,091h	; 739b  `..n.'.;...N....
	defb 000h,07fh,0fdh,0e4h,000h,03fh,0f3h,0f9h,000h,01fh,0cfh,00eh,000h,03fh,09eh,003h	; 73ab  .....?.......?..
	defb 000h,02fh,0cfh,000h,000h,057h,033h,080h,000h,0ebh,008h,0c0h,000h,0c5h,023h,030h	; 73bb  ./...W3.......#0
	defb 01dh,08ch,00ch,000h,0f7h,0c3h,030h,000h,05fh,0c0h,0c0h,000h,0f7h,0c3h,090h,001h	; 73cb  ......0._.......
	defb 03fh,089h,0e4h,006h,0ffh,027h,0f9h,018h,0fch,09fh,0feh,068h,0e2h,07fh,0ffh,0d0h	; 73db  ?....'.....h....
	defb 009h,09fh,0ffh,0c0h,026h,027h,0ffh,020h,0d9h,019h,0feh,000h,0e0h,00ch,0ffh,050h	; 73eb  ....&'. .......P
	defb 0c4h,019h,0fdh,088h,080h,006h,07fh,014h,080h,018h,076h,0c0h,080h,060h,06dh,004h	; 73fb  ..........v..`m.
	defb 003h,041h,0d8h,080h,014h,0a2h,0c6h,021h,040h,055h,051h,088h,082h,002h,0d8h,063h	; 740b  .A.....!@UQ....c
	defb 0c8h,010h,05bh,019h,072h,010h,03bh,084h,0a9h,004h,0bah,0a2h,05eh,0a5h,072h,0aah	; 741b  ..[.r.;.....^.r.
	defb 0bdh,048h,0d8h,0b2h,054h,085h,0beh,02ah,0aah,02bh,055h,08ah,056h,05eh,024h,062h	; 742b  .H..T..*.+U.V^$b
	defb 0abh,0b5h,003h,01ah,055h,07ah,051h,0c6h,0afh,0e8h,0b1h,071h,055h,0d0h,043h,01fh	; 743b  ....UzQ....qU.C.
	defb 0d1h,080h,07eh,0a8h,046h,008h,059h,012h,018h,000h,06ah,0bbh,060h,020h,0d5h,0d7h	; 744b  ..~.F.Y...j.` ..
	defb 0c0h,041h,0bbh,08ah,081h,007h,055h,05dh,083h,00bh,0a2h,0beh,086h,00eh,0f5h,057h	; 745b  .A....U].......W
	defb 08ch,01dh,0eah,08ch,098h,097h,0b7h,05eh,081h,01ah,0feh,0ach,082h,035h,05fh,0dah	; 746b  .......^.....5_.
	defb 080h,05ah,0adh,0e4h,091h,0bfh,046h,0c0h,0c7h,0d6h,0eah,0a0h,07ch,0adh,094h,0c0h	; 747b  .Z....F.....|...
	defb 0abh,08ah,00fh,087h,055h,0cdh,005h,0e1h,0aah,0e6h,02bh,0fbh,0d5h,0c5h,016h,0feh	; 748b  ....U.....+.....
	defb 0eah,0b0h,048h,0bfh,075h,0dah,091h,057h,0ffh,0ach,000h,0abh,05fh,0d4h,020h,004h	; 749b  ..H.u..W...._. .
	defb 0abh,0ebh,004h,0c2h,055h,0fdh,000h,068h,0aah,0bfh,0a2h,0a4h,055h,056h,0d4h,048h	; 74ab  ....U..h....UV.H
	defb 0aah,0abh,0eah,022h,055h,055h,07dh,004h,0aah,0aah,0afh,022h,055h,055h,055h,0d0h	; 74bb  ..."UU}...."UUU.
	defb 0f0h,09eh,0ach,0e0h,0c3h,075h,016h,0c0h,06eh,0bah,088h,0aah,03dh,056h,051h,0d5h	; 74cb  .....u..n...=VQ.
	defb 0feh,0eah,0a4h,0efh,0ffh,055h,052h,0bch,0eah,0aah,0c1h,0f0h,095h,046h,0cbh,0c0h	; 74db  .....UR......F..
	defb 02ah,0cch,097h,000h,081h,055h,02ch,000h,012h,0a2h,070h,000h,059h,057h,0c4h,000h	; 74eb  *....U,...p.YW..
	defb 0a2h,08bh,080h,020h,048h,05dh,041h,000h,002h,0b2h,082h,080h,025h,0c1h,001h,000h	; 74fb  ... H]A.....%...
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 750b  ......0.......0.
	defb 000h,00ch,0cch,000h,000h,033h,0f3h,000h,000h,0c6h,018h,0c0h,003h,011h,0e2h,030h	; 751b  .....3.........0
	defb 00ch,0c7h,0f8h,0cch,033h,08eh,01ch,073h,0cfh,09ch,0ceh,07ch,033h,08eh,01ch,073h	; 752b  ....3..s...|3..s
	defb 00ch,0c7h,0f8h,0cch,003h,011h,0e2h,030h,000h,0c6h,018h,0c0h,000h,033h,0f3h,000h	; 753b  .......0.....3..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 754b  ......0.......0.
	defb 000h,00ch,0dch,000h,000h,03bh,0f3h,000h,000h,0cfh,0ebh,0c0h,003h,017h,0f7h,030h	; 755b  .....;.........0
	defb 00ch,0cbh,0fch,0cch,033h,0b7h,0fch,073h,0cfh,09fh,0fah,07ch,033h,0bfh,0feh,073h	; 756b  ....3..s...|3..s
	defb 00ch,0ddh,0ffh,0cch,003h,011h,0e6h,030h,000h,0c6h,0b8h,0c0h,000h,033h,0f3h,000h	; 757b  .......0.....3..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 758b  ......0.......0.
	defb 000h,00ch,00ch,000h,000h,03fh,0ffh,000h,000h,0ffh,0ffh,0c0h,003h,0ffh,0ffh,0f0h	; 759b  .....?..........
	defb 00dh,0ffh,0ffh,0ech,031h,0ffh,0ffh,0e3h,0c1h,0e4h,081h,0e0h,031h,0a0h,009h,063h	; 75ab  ....1.......1..c
	defb 00dh,0e4h,005h,0ech,003h,0e0h,011h,0f0h,000h,0e8h,081h,0c0h,000h,03fh,0ffh,000h	; 75bb  .............?..

; ----------------------------------------------------------------------
; DATOS laberinto_del_nivel_3: Bloques; un cero y N son N ceros
;   0x75cb..0x7751  (390 bytes)
DATA_laberinto_del_nivel_3:
	defb 000h,030h,00ch,00dh,000h,01dh,00ch,00bh,00eh,00dh,000h,01bh,00ch,03eh,00ah,00fh	; 75cb  .0...........>..
	defb 00eh,00dh,000h,019h,00ch,03eh,03fh,01eh,01dh,00fh,00eh,00dh,000h,017h,00ch,03eh	; 75db  .....>?........>
	defb 03fh,01eh,013h,012h,01dh,00fh,00eh,00dh,000h,015h,00ch,03eh,03fh,01eh,020h,01ch	; 75eb  ?..........>?. .
	defb 02bh,040h,01dh,00fh,00eh,00dh,000h,013h,00ch,03eh,03dh,01eh,013h,01fh,044h,043h	; 75fb  +@.......>=...DC
	defb 041h,012h,01dh,00fh,00eh,00dh,000h,011h,00ch,03eh,03dh,047h,013h,01ch,020h,045h	; 760b  A........>=G.. E
	defb 042h,040h,02bh,012h,01dh,00fh,00eh,00dh,000h,00fh,00ch,03eh,03dh,01eh,04fh,04eh	; 761b  B@+........>=.ON
	defb 013h,01fh,044h,043h,041h,012h,030h,02eh,01dh,00fh,00eh,00dh,000h,00dh,00ch,03eh	; 762b  ..DCA.0........>
	defb 03fh,01eh,013h,01ch,04fh,04eh,013h,045h,042h,012h,030h,02eh,02bh,012h,01dh,00fh	; 763b  ?...ON.EB.0.+...
	defb 00eh,00dh,000h,00bh,00ch,00bh,03fh,01eh,01dh,01ch,01dh,01ch,04fh,04eh,027h,012h	; 764b  ......?.....ON'.
	defb 030h,02eh,02bh,01eh,02bh,01eh,01dh,00fh,00eh,00dh,000h,009h,015h,00bh,00ah,01eh	; 765b  0.+.+...........
	defb 013h,01eh,013h,01eh,013h,01ch,04fh,04eh,030h,02eh,028h,012h,01dh,012h,01dh,012h	; 766b  ......ON0.(.....
	defb 01dh,00fh,00eh,01ah,000h,008h,017h,014h,01eh,01dh,01bh,01dh,01bh,01dh,01bh,01dh	; 767b  ................
	defb 03bh,046h,047h,014h,01eh,03ch,01eh,03ch,01eh,014h,01eh,01dh,01bh,019h,000h,008h	; 768b  ;FG..<.<........
	defb 016h,00eh,013h,01eh,02bh,01eh,02bh,01eh,028h,012h,04ah,049h,04fh,04eh,013h,01ch	; 769b  ....+.+.(.JION..
	defb 01dh,01ch,01dh,01ch,01dh,012h,00bh,018h,000h,009h,010h,00eh,013h,01eh,01dh,012h	; 76ab  ................
	defb 01dh,012h,04ah,049h,02bh,029h,04fh,04eh,013h,01eh,013h,01eh,01dh,012h,00bh,011h	; 76bb  ..JI+)ON........
	defb 000h,00bh,010h,00eh,013h,01eh,02bh,012h,04ah,049h,02bh,040h,020h,01ch,04fh,04eh	; 76cb  ......+.JI+@ .ON
	defb 013h,01ch,01dh,012h,00bh,011h,000h,00dh,010h,00eh,013h,01eh,04ah,049h,02bh,043h	; 76db  ............JI+C
	defb 041h,01fh,044h,01ch,04fh,04eh,01dh,012h,00bh,011h,000h,00fh,010h,00eh,013h,01eh	; 76eb  A.D.ON..........
	defb 02bh,012h,042h,040h,020h,045h,013h,01ch,046h,012h,00bh,011h,000h,011h,010h,00eh	; 76fb  +.B@ E..F.......
	defb 013h,01eh,02bh,043h,041h,01fh,044h,01ch,01dh,012h,00bh,011h,000h,013h,010h,00eh	; 770b  ..+CA.D.........
	defb 013h,01eh,042h,012h,013h,045h,01dh,012h,00bh,011h,000h,015h,010h,00eh,013h,01eh	; 771b  ..B..E..........
	defb 02bh,01ch,01dh,012h,00bh,011h,000h,017h,010h,00eh,013h,01eh,01dh,012h,00bh,011h	; 772b  +...............
	defb 000h,019h,010h,00eh,038h,039h,00bh,011h,000h,01bh,010h,036h,037h,011h,000h,01dh	; 773b  ....89.....67...
	defb 010h,011h,000h,04eh,000h,000h	; 774b

; ----------------------------------------------------------------------
; DATOS laberinto_del_nivel_2: Bloques; un cero y N son N ceros
;   0x7751..0x78d8  (391 bytes)
DATA_laberinto_del_nivel_2:
	defb 000h,030h,00ch,00dh,000h,01dh,00ch,00bh,00eh,00dh,000h,01bh,00ch,00bh,00ah,00fh	; 7751  .0..............
	defb 00eh,00dh,000h,019h,00ch,00bh,00ah,026h,013h,00fh,00eh,00dh,000h,017h,00ch,00bh	; 7761  .......&........
	defb 00ah,01eh,023h,021h,01dh,00fh,00eh,00dh,000h,015h,00ch,069h,00ah,040h,013h,01ch	; 7771  ..#!.......i.@..
	defb 054h,01eh,013h,00fh,00eh,00dh,000h,013h,00ch,00bh,068h,01dh,041h,01ch,020h,01fh	; 7781  T.........h.A. .
	defb 056h,01ch,020h,00fh,061h,00dh,000h,011h,00ch,00bh,00ah,043h,01eh,06bh,020h,01fh	; 7791  V. .a......C.k .
	defb 067h,045h,013h,01fh,01eh,060h,00eh,00dh,000h,00fh,00ch,00bh,054h,01eh,042h,043h	; 77a1  gE...`......T.BC
	defb 064h,01fh,065h,066h,058h,01ch,050h,01dh,044h,00fh,00eh,00dh,000h,00dh,00ch,00bh	; 77b1  d.efX.P.D.......
	defb 00ah,01fh,056h,01eh,042h,01eh,013h,045h,063h,042h,043h,01ch,013h,045h,013h,00fh	; 77c1  ..V.B..EcBC..E..
	defb 00eh,00dh,000h,00bh,00ch,00bh,054h,06ah,01dh,055h,01dh,012h,013h,01ch,013h,064h	; 77d1  ......Tj.U.....d
	defb 01eh,042h,067h,01ch,020h,01ch,01dh,00fh,00eh,00dh,000h,009h,015h,00bh,00ah,01fh	; 77e1  .Bg. ...........
	defb 044h,012h,02bh,01eh,02bh,01ch,01dh,01ch,050h,01dh,065h,066h,058h,01fh,044h,012h	; 77f1  D.+.+...P.efX.D.
	defb 013h,00fh,00eh,01ah,000h,008h,017h,014h,01eh,013h,045h,02bh,01eh,013h,012h,01dh	; 7801  ..........E+....
	defb 012h,013h,01ch,013h,045h,063h,042h,044h,045h,023h,021h,01dh,01bh,019h,000h,008h	; 7811  ....EcBDE#!.....
	defb 016h,00eh,013h,01ch,01dh,012h,013h,01ch,054h,01eh,023h,021h,01dh,01ch,01dh,064h	; 7821  ........T.#!...d
	defb 056h,045h,013h,01ch,02bh,026h,00bh,018h,000h,009h,010h,00eh,013h,01eh,023h,051h	; 7831  VE..+&........#Q
	defb 01dh,01fh,06ch,04eh,02bh,01eh,013h,01eh,01dh,059h,01dh,05bh,01dh,012h,00bh,011h	; 7841  ..lN+....Y.[....
	defb 000h,00bh,010h,00eh,013h,01ch,054h,01eh,05ch,06dh,044h,012h,01dh,01bh,01dh,043h	; 7851  ......T.\mD....C
	defb 045h,01dh,041h,012h,00bh,011h,000h,00dh,010h,00eh,013h,01fh,01eh,05dh,01dh,045h	; 7861  E.A..........].E
	defb 014h,01eh,02bh,01eh,042h,043h,01eh,05ah,00bh,011h,000h,00fh,010h,00eh,050h,01dh	; 7871  ..+.BC.Z......P.
	defb 044h,012h,013h,01ch,01dh,012h,053h,01eh,042h,012h,00bh,011h,000h,011h,010h,00eh	; 7881  D.....S.B.......
	defb 013h,045h,023h,021h,01dh,012h,02bh,01fh,056h,012h,00bh,011h,000h,013h,010h,00eh	; 7891  .E#!..+.V.......
	defb 013h,01ch,02bh,01eh,054h,01eh,01dh,055h,00bh,011h,000h,015h,010h,00eh,013h,01eh	; 78a1  ..+.T..U........
	defb 013h,01fh,056h,026h,00bh,011h,000h,017h,010h,00eh,013h,01ch,01dh,055h,00bh,011h	; 78b1  ..V&.........U..
	defb 000h,019h,010h,00eh,038h,039h,00bh,011h,000h,01bh,010h,036h,037h,011h,000h,01dh	; 78c1  ....89.....67...
	defb 010h,011h,000h,02eh,000h,000h,000h	; 78d1

; ----------------------------------------------------------------------
; DATOS laberinto_del_nivel_1: Bloques; un cero y N son N ceros
;   0x78d8..0x79f4  (284 bytes)
DATA_laberinto_del_nivel_1:
	defb 000h,050h,00ch,00dh,000h,01dh,00ch,02bh,01ch,00dh,000h,01bh,00ch,02bh,044h,06eh	; 78d8  .P.....+.....+Dn
	defb 01ch,00dh,000h,019h,077h,02bh,056h,045h,057h,06fh,01ch,074h,000h,017h,00ch,05dh	; 78e8  ....w+VEWo.t...]
	defb 020h,045h,053h,01fh,044h,01eh,05dh,00dh,000h,015h,015h,02bh,076h,01fh,067h,01fh	; 78f8   ES.D.]....+v.g.
	defb 044h,045h,013h,043h,01ch,01ah,000h,014h,07eh,013h,045h,06bh,05dh,075h,055h,01dh	; 7908  DE.C....~.Ek]uU.
	defb 01ch,042h,012h,070h,000h,015h,022h,013h,064h,044h,012h,03ch,01eh,01dh,012h,071h	; 7918  .B.p..".dD.<...q
	defb 000h,017h,022h,058h,045h,02bh,01ch,01dh,065h,071h,000h,017h,00ch,063h,042h,067h	; 7928  .."XE+..eq...cBg
	defb 01eh,01dh,067h,045h,063h,00dh,000h,015h,00ch,02bh,064h,065h,066h,038h,039h,066h	; 7938  ..gEc....+def89f
	defb 058h,064h,01ch,00dh,000h,013h,00ch,02bh,012h,01dh,045h,00dh,078h,079h,00ch,042h	; 7948  Xd.....+..E.xy.B
	defb 01eh,013h,01ch,00dh,000h,012h,014h,01eh,014h,01eh,01dh,01bh,000h,002h,014h,01eh	; 7958  ................
	defb 01dh,01bh,01dh,01bh,000h,012h,022h,027h,01ch,01dh,065h,071h,00ch,00dh,022h,058h	; 7968  ......"'..eq.."X
	defb 01eh,02bh,026h,071h,000h,013h,022h,013h,067h,045h,063h,02bh,01ch,063h,042h,067h	; 7978  .+&q..".gEc+.cBg
	defb 012h,071h,000h,015h,022h,066h,058h,064h,012h,01dh,064h,065h,066h,071h,000h,017h	; 7988  .q.."fXd..defq..
	defb 00ch,042h,085h,02bh,056h,06eh,045h,00dh,000h,017h,00ch,02bh,01eh,05dh,01dh,045h	; 7998  .B.+VnE....+.].E
	defb 042h,044h,01ch,00dh,000h,015h,015h,02bh,065h,01dh,056h,01eh,01dh,067h,045h,020h	; 79a8  BD.....+e.V..gE 
	defb 01ch,01ah,000h,014h,07eh,013h,045h,01dh,086h,01dh,040h,05dh,020h,01fh,012h,070h	; 79b8  ....~.E...@] ..p
	defb 000h,015h,022h,013h,07fh,045h,01dh,041h,044h,081h,012h,071h,000h,017h,022h,050h	; 79c8  .."..E.AD..q.."P
	defb 01dh,044h,043h,045h,05ah,071h,000h,019h,022h,013h,045h,042h,012h,071h,000h,01bh	; 79d8  .DCEZq..".EB.q..
	defb 022h,083h,082h,071h,000h,01dh,078h,079h,000h,04eh,000h,000h	; 79e8  "..q..xy.N..

; ----------------------------------------------------------------------
; DATOS bloques_del_castillo: Doscientos, de cuatro losetas
;   0x79f4..0x7d14  (800 bytes)
DATA_bloques_del_castillo:
	defb 01fh,01fh,01fh,01fh,001h,001h,001h,001h,001h,001h,001h,020h,001h,020h,001h,001h	; 79f4  ........... . ..
	defb 020h,001h,001h,001h,001h,001h,020h,001h,001h,001h,001h,02ch,001h,02ch,001h,001h	; 7a04   ..... ....,.,..
	defb 02ch,001h,001h,001h,001h,001h,02ch,001h,00ch,00fh,00fh,001h,006h,00dh,00dh,00ch	; 7a14  ,.....,.........
	defb 01fh,00bh,00bh,006h,01ah,01fh,003h,01ah,011h,003h,010h,011h,00eh,010h,001h,00eh	; 7a24  ................
	defb 009h,010h,01fh,009h,00ch,00ah,00ah,01fh,001h,005h,005h,006h,002h,001h,003h,002h	; 7a34  ................
	defb 01bh,00fh,003h,002h,01fh,00bh,01fh,01bh,01fh,010h,01fh,009h,01fh,003h,01fh,011h	; 7a44  ................
	defb 00ch,01fh,00ah,01fh,006h,01fh,00dh,01fh,01ah,01fh,01bh,01fh,00eh,01bh,005h,006h	; 7a54  ................
	defb 00eh,003h,001h,00eh,01ch,001h,018h,001h,001h,01dh,001h,019h,00eh,018h,001h,001h	; 7a64  ................
	defb 002h,001h,003h,01ch,009h,01bh,00bh,006h,009h,003h,01fh,009h,01bh,00ah,003h,01ah	; 7a74  ................
	defb 00ch,00fh,00fh,020h,00eh,010h,020h,00eh,020h,005h,005h,006h,002h,020h,003h,002h	; 7a84  ... .. . .... ..
	defb 006h,00fh,00fh,020h,00eh,003h,020h,00eh,002h,020h,003h,01ch,006h,00fh,00fh,001h	; 7a94  ... .. .. ......
	defb 00ch,00fh,00fh,026h,00eh,010h,02ch,00eh,026h,005h,005h,006h,002h,02ch,003h,002h	; 7aa4  ...&..,.&....,..
	defb 006h,00fh,00fh,026h,00eh,003h,02ch,00eh,01ch,001h,018h,026h,026h,01dh,001h,019h	; 7ab4  ...&..,....&&...
	defb 00eh,018h,001h,026h,002h,02ch,003h,01ch,011h,031h,010h,033h,032h,00dh,034h,00ch	; 7ac4  ...&.,...1.32.4.
	defb 002h,02dh,003h,02fh,02eh,005h,030h,006h,001h,01dh,035h,019h,00eh,01eh,005h,006h	; 7ad4  .-./..0...5.....
	defb 004h,00fh,003h,002h,013h,00fh,012h,001h,006h,00dh,014h,00ch,015h,00fh,00fh,001h	; 7ae4  ................
	defb 001h,005h,01dh,006h,019h,00fh,001h,001h,006h,018h,00fh,001h,001h,001h,005h,01ch	; 7af4  ................
	defb 001h,001h,01dh,002h,019h,003h,001h,00eh,01ch,02ch,018h,001h,001h,01dh,02ch,019h	; 7b04  .........,....,.
	defb 00ch,00fh,00fh,029h,029h,005h,005h,006h,006h,00fh,00fh,029h,01ch,001h,018h,029h	; 7b14  ...))......)...)
	defb 029h,01dh,001h,019h,00eh,018h,001h,029h,00eh,003h,000h,00eh,002h,000h,003h,002h	; 7b24  )......)........
	defb 002h,005h,003h,01bh,009h,004h,00bh,006h,000h,002h,005h,006h,002h,001h,003h,01ch	; 7b34  ................
	defb 01bh,00fh,003h,01ch,019h,01bh,005h,006h,001h,001h,01dh,002h,01bh,018h,003h,01ch	; 7b44  ................
	defb 002h,001h,01bh,01ch,019h,004h,01dh,01bh,002h,005h,004h,006h,00eh,01bh,01dh,006h	; 7b54  ................
	defb 002h,001h,01bh,002h,006h,003h,00fh,00eh,002h,001h,006h,001h,00eh,01eh,01dh,006h	; 7b64  ................
	defb 006h,010h,00fh,00eh,011h,003h,01eh,011h,01bh,018h,003h,002h,01ah,00bh,003h,006h	; 7b74  ................
	defb 00eh,00fh,001h,001h,001h,005h,01dh,01bh,006h,003h,00ah,009h,001h,001h,005h,002h	; 7b84  ................
	defb 00ch,003h,00fh,00eh,006h,00dh,00dh,004h,020h,01dh,001h,019h,002h,002h,003h,006h	; 7b94  ........ .......
	defb 001h,001h,01dh,01ch,019h,018h,001h,001h,035h,001h,005h,01ch,035h,001h,001h,001h	; 7ba4  ........5...5...
	defb 006h,01fh,00ah,01fh,006h,00ah,00ah,01fh,01bh,01fh,003h,01ah,01fh,01fh,00bh,01ah	; 7bb4  ................
	defb 01ah,01fh,01bh,01ah,01ch,035h,018h,001h,020h,001h,01dh,002h,01fh,00bh,00bh,004h	; 7bc4  .....5.. .......
	defb 009h,031h,01fh,009h,032h,00ah,00ah,01fh,01fh,01bh,00bh,006h,006h,00fh,00fh,035h	; 7bd4  .1..2..........5
	defb 009h,00ah,01fh,01fh,01bh,00ah,01bh,01fh,01fh,003h,01fh,009h,001h,001h,001h,035h	; 7be4  ...............5
	defb 01fh,00bh,00bh,01bh,00eh,018h,001h,020h,02eh,005h,030h,006h,002h,02dh,003h,02fh	; 7bf4  ....... ..0..-./
	defb 009h,01bh,01fh,01bh,001h,005h,005h,01bh,019h,01bh,01dh,01bh,001h,035h,001h,001h	; 7c04  .............5..
	defb 00eh,003h,035h,00eh,00eh,010h,035h,00eh,00ch,00fh,00fh,035h,01ch,001h,018h,020h	; 7c14  ..5...5....5... 
	defb 019h,00fh,020h,001h,00eh,01eh,005h,006h,019h,01bh,01dh,006h,01ah,00bh,003h,01bh	; 7c24  .. .............
	defb 01bh,00fh,01bh,005h,02fh,030h,031h,032h,00eh,00fh,02dh,02eh,01fh,00bh,01fh,01bh	; 7c34  ..../012..-.....
	defb 035h,000h,020h,035h,00eh,018h,020h,001h,006h,018h,00fh,000h,002h,000h,01bh,01ch	; 7c44  5. 5.. .........
	defb 019h,00fh,02dh,02eh,035h,005h,005h,006h,035h,020h,000h,035h,00eh,003h,035h,00eh	; 7c54  ..-.5...5 .5..5.
	defb 026h,035h,035h,026h,026h,035h,000h,026h,000h,035h,035h,026h,026h,035h,000h,026h	; 7c64  &55&&5.&.55&&5.&
	defb 026h,035h,035h,000h,000h,000h,035h,000h,000h,035h,035h,000h,000h,035h,020h,000h	; 7c74  &55...5..55..5 .
	defb 029h,035h,035h,000h,006h,00fh,00fh,029h,029h,035h,035h,029h,002h,035h,003h,002h	; 7c84  )55....))55).5..
	defb 029h,000h,035h,029h,019h,00fh,02ch,000h,035h,001h,001h,001h,035h,005h,01dh,01bh	; 7c94  ).5)..,.5...5...
	defb 035h,005h,005h,006h,001h,001h,005h,01ch,02ch,000h,001h,000h,000h,001h,001h,000h	; 7ca4  5.......,.......
	defb 035h,001h,001h,02ch,002h,000h,003h,01ch,001h,001h,000h,001h,001h,000h,01dh,002h	; 7cb4  5..,............
	defb 002h,000h,01bh,01ch,035h,000h,000h,035h,00eh,003h,001h,00eh,020h,001h,001h,035h	; 7cc4  ....5..5.... ..5
	defb 006h,00fh,00fh,029h,026h,005h,005h,006h,006h,00fh,00fh,02ah,01ch,001h,018h,02ah	; 7cd4  ...)&......*...*
	defb 02ah,005h,005h,006h,02ah,01dh,001h,019h,035h,001h,035h,035h,020h,035h,035h,035h	; 7ce4  *...*...5.55 555
	defb 035h,035h,035h,035h,035h,035h,001h,035h,035h,035h,035h,020h,035h,001h,001h,035h	; 7cf4  555555.5555 5..5
	defb 001h,001h,02dh,02eh,00eh,018h,035h,001h,001h,001h,035h,001h,001h,035h,01dh,002h	; 7d04  ..-...5...5..5..

; ----------------------------------------------------------------------
; DATOS fichas_de_los_niveles_1_a_3: 253 bytes cada una
;   0x7d14..0x800b  (759 bytes)
DATA_fichas_de_los_niveles_1_a_3:
	defb 078h,01ch,0d8h,078h,020h,002h,050h,001h,013h,001h,0d2h,064h,007h,003h,010h,002h	; 7d14  x..x .P....d....
	defb 000h,001h,000h,000h,001h,001h,020h,002h,030h,003h,000h,000h,002h,064h,020h,002h	; 7d24  ...... .0....d .
	defb 090h,001h,000h,000h,001h,0fah,020h,002h,030h,003h,032h,000h,000h,000h,000h,0c0h	; 7d34  ...... .0.2.....
	defb 002h,0b0h,001h,000h,000h,001h,001h,020h,002h,030h,003h,000h,000h,001h,032h,020h	; 7d44  ....... .0....2 
	defb 002h,090h,001h,000h,000h,001h,0fah,020h,002h,030h,003h,032h,000h,000h,0ffh,002h	; 7d54  ....... .0.2....
	defb 020h,002h,030h,003h,000h,000h,001h,050h,020h,002h,090h,001h,000h,000h,001h,03ah	; 7d64   .0....P ......:
	defb 020h,002h,030h,003h,000h,000h,001h,0fah,020h,002h,090h,001h,032h,000h,000h,000h	; 7d74   .0..... ...2...
	defb 002h,090h,001h,0e0h,001h,000h,000h,001h,001h,020h,002h,090h,001h,000h,000h,001h	; 7d84  ......... ......
	defb 011h,020h,002h,090h,001h,000h,000h,001h,0fch,000h,020h,002h,030h,003h,000h,000h	; 7d94  . ........ .0...
	defb 001h,00ah,000h,020h,002h,090h,001h,000h,000h,001h,032h,000h,001h,020h,002h,0f0h	; 7da4  ... ......2.. ..
	defb 002h,05eh,001h,000h,020h,002h,090h,001h,020h,002h,030h,003h,000h,098h,001h,048h	; 7db4  .^.. ... .0....H
	defb 001h,0a8h,002h,058h,002h,000h,000h,000h,070h,001h,0e0h,001h,000h,000h,000h,01dh	; 7dc4  ...X....p.......
	defb 000h,003h,0f0h,001h,000h,000h,000h,01dh,000h,000h,000h,000h,000h,000h,000h,01dh	; 7dd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,002h,0e0h,000h,000h,000h,000h	; 7de4  .........0......
	defb 000h,020h,002h,050h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7df4  . .P............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,01eh,064h,096h,0b4h,070h,01bh,051h	; 7e04  ..........d..p.Q
	defb 077h,020h,002h,0b0h,001h,01dh,001h,096h,064h,007h,004h,020h,002h,0f0h,002h,000h	; 7e14  w ......d.. ....
	defb 000h,001h,028h,020h,002h,0f0h,002h,000h,000h,002h,064h,020h,002h,0f0h,002h,000h	; 7e24  ..( ......d ....
	defb 000h,001h,0fah,020h,002h,0f0h,002h,032h,000h,000h,000h,001h,0f0h,001h,080h,001h	; 7e34  ... ...2........
	defb 000h,000h,004h,001h,020h,002h,0f0h,002h,000h,000h,001h,032h,020h,002h,0f0h,002h	; 7e44  .... ......2 ...
	defb 000h,000h,001h,0fah,020h,002h,0f0h,002h,032h,000h,000h,0ffh,002h,020h,002h,0f0h	; 7e54  .... ...2.... ..
	defb 002h,000h,000h,001h,050h,020h,002h,0f0h,002h,000h,000h,001h,03ah,020h,002h,0f0h	; 7e64  ....P ......: ..
	defb 002h,000h,000h,001h,0fah,020h,002h,0f0h,002h,032h,000h,000h,000h,003h,020h,002h	; 7e74  ..... ...2.... .
	defb 0f0h,002h,000h,000h,001h,011h,020h,002h,0f0h,002h,000h,000h,001h,078h,020h,002h	; 7e84  ...... ......x .
	defb 0f0h,002h,000h,000h,001h,0fch,000h,020h,002h,0f0h,002h,000h,000h,001h,00ah,000h	; 7e94  ....... ........
	defb 020h,002h,0f0h,002h,000h,000h,001h,032h,000h,001h,020h,002h,0b0h,002h,090h,001h	; 7ea4   ......2.. .....
	defb 000h,020h,002h,0f0h,002h,000h,000h,000h,000h,000h,098h,001h,028h,001h,0a8h,002h	; 7eb4  . ..........(...
	defb 038h,002h,000h,000h,003h,010h,002h,0a0h,001h,000h,000h,000h,01dh,030h,002h,0c0h	; 7ec4  8............0..
	defb 001h,000h,000h,000h,01dh,0c0h,001h,010h,002h,000h,000h,000h,01dh,000h,000h,000h	; 7ed4  ................
	defb 000h,000h,000h,000h,000h,000h,0e0h,001h,0f0h,001h,000h,000h,000h,000h,0c0h,002h	; 7ee4  ................
	defb 0d0h,001h,000h,000h,000h,000h,050h,002h,080h,001h,000h,000h,000h,000h,090h,001h	; 7ef4  ......P.........
	defb 040h,002h,000h,000h,000h,000h,00ah,050h,08ch,0beh,068h,01bh,0cbh,075h,020h,002h	; 7f04  @......P..h..u .
	defb 0b0h,002h,00eh,001h,0b4h,064h,007h,002h,020h,002h,0f0h,002h,000h,000h,001h,028h	; 7f14  .....d.. ......(
	defb 020h,002h,0f0h,002h,000h,000h,002h,064h,020h,002h,0f0h,002h,000h,000h,001h,0fah	; 7f24   ......d .......
	defb 020h,002h,0f0h,002h,032h,000h,000h,000h,000h,020h,002h,0f0h,002h,000h,000h,001h	; 7f34   ...2.... ......
	defb 096h,020h,002h,0f0h,002h,000h,000h,001h,032h,020h,002h,0f0h,002h,000h,000h,001h	; 7f44  . ......2 ......
	defb 0fah,020h,002h,0f0h,002h,032h,000h,000h,0ffh,001h,020h,002h,0f0h,002h,000h,000h	; 7f54  . ...2.... .....
	defb 001h,050h,020h,002h,0f0h,002h,000h,000h,001h,03ah,020h,002h,0f0h,002h,000h,000h	; 7f64  .P ......: .....
	defb 001h,0fah,020h,002h,0f0h,002h,032h,000h,000h,000h,002h,020h,002h,0f0h,002h,000h	; 7f74  .. ...2.... ....
	defb 000h,001h,011h,020h,002h,0f0h,002h,000h,000h,001h,078h,020h,002h,0f0h,002h,000h	; 7f84  ... ......x ....
	defb 000h,001h,0fch,001h,020h,002h,0f0h,002h,000h,000h,001h,0ffh,000h,020h,002h,0f0h	; 7f94  .... ........ ..
	defb 002h,000h,000h,001h,032h,000h,001h,020h,002h,0b0h,001h,090h,001h,000h,020h,002h	; 7fa4  ....2.. ...... .
	defb 0f0h,002h,000h,000h,000h,000h,002h,098h,001h,028h,001h,0a8h,002h,038h,002h,000h	; 7fb4  .........(...8..
	defb 000h,000h,050h,001h,080h,001h,000h,000h,000h,01dh,080h,002h,010h,002h,000h,000h	; 7fc4  ..P.............
	defb 000h,01dh,080h,002h,010h,002h,000h,000h,000h,01dh,080h,002h,010h,002h,000h,000h	; 7fd4  ................
	defb 000h,01dh,002h,010h,002h,0e0h,002h,000h,000h,000h,000h,030h,002h,080h,002h,000h	; 7fe4  ...........0....
	defb 000h,000h,000h,0c0h,001h,0d0h,000h,000h,000h,000h,000h,0c0h,001h,0d0h,000h,000h	; 7ff4  ................
	defb 000h,000h,000h,01eh,05ah,0a0h,0dch	; 8004

; ----------------------------------------------------------------------
; DATOS losetas_de_la_montania: Cincuenta y seis; niveles 4 a 6
;   0x800b..0x8e0b  (3584 bytes)
DATA_losetas_de_la_montania:
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 800b  ......0.......0.
	defb 000h,00ch,00ch,000h,000h,030h,003h,000h,000h,0c0h,000h,0c0h,003h,000h,000h,030h	; 801b  .....0.........0
	defb 00ch,000h,000h,00ch,030h,000h,000h,003h,0c0h,000h,000h,000h,030h,000h,000h,003h	; 802b  ....0.......0...
	defb 00ch,000h,000h,00ch,003h,000h,000h,030h,000h,0c0h,000h,0c0h,000h,030h,003h,000h	; 803b  .......0.....0..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,002h,030h,000h	; 804b  ......0.......0.
	defb 000h,00dh,0cch,000h,000h,033h,023h,000h,000h,0c6h,050h,0c0h,003h,006h,050h,030h	; 805b  .....3#...P...P0
	defb 00ch,006h,010h,00ch,030h,003h,020h,003h,0c0h,001h,0c0h,000h,030h,003h,020h,003h	; 806b  ....0. .....0. .
	defb 00ch,002h,000h,00ch,003h,002h,010h,030h,000h,0c0h,000h,0c0h,000h,030h,0c3h,000h	; 807b  .......0.....0..
	defb 000h,00ch,00ch,000h,080h,003h,030h,000h,040h,000h,0c0h,000h,020h,003h,030h,000h	; 808b  ......0.@... .0.
	defb 010h,00ch,00ch,000h,008h,030h,003h,000h,044h,0c0h,000h,0c0h,023h,000h,000h,030h	; 809b  .....0..D...#..0
	defb 041h,000h,000h,00ch,001h,080h,000h,003h,000h,0c0h,000h,000h,000h,020h,000h,003h	; 80ab  A............ ..
	defb 000h,010h,007h,00ch,000h,078h,01ah,0f0h,001h,086h,061h,030h,006h,001h,080h,00ch	; 80bb  .....x....a0....
	defb 018h,006h,000h,003h,060h,018h,040h,000h,080h,03eh,000h,003h,010h,057h,088h,008h	; 80cb  ....`.@..>...W..
	defb 020h,0eah,0e4h,030h,011h,0d5h,058h,080h,043h,0aah,0aeh,000h,006h,0d5h,054h,000h	; 80db   ..0..X.C.....T.
	defb 00fh,0aah,0ach,002h,01dh,055h,054h,000h,03ah,0aah,0a8h,000h,07dh,055h,054h,000h	; 80eb  .....UT.:...}UT.
	defb 0eah,0aah,0a8h,040h,0f5h,055h,054h,000h,07ah,0aah,0a8h,000h,0afh,055h,054h,000h	; 80fb  ...@.UT.z....UT.
	defb 0d7h,0aah,0ach,002h,03ah,0f5h,054h,004h,04dh,07ah,0a0h,001h,0a3h,0bfh,054h,056h	; 810b  ....:.T.Mz....TV
	defb 054h,0f7h,0aeh,0b8h,02ah,03ah,0f5h,060h,015h,0cdh,07fh,082h,02bh,0a3h,0aeh,000h	; 811b  T...*:.`....+...
	defb 00dh,054h,0d7h,000h,032h,0aah,03ah,0c0h,0c5h,055h,04dh,072h,032h,0aah,0a3h,0ach	; 812b  .T..2.:..UMr2...
	defb 00ch,045h,050h,0d7h,003h,02ah,0a4h,03ah,000h,0c1h,050h,0cdh,002h,032h,023h,003h	; 813b  .EP..*.:..P..2#.
	defb 000h,00ch,00ch,000h,000h,003h,030h,001h,000h,000h,0c0h,003h,000h,003h,030h,007h	; 814b  ......0.......0.
	defb 000h,00ch,00ch,00eh,000h,030h,003h,01dh,000h,0c0h,000h,0fah,003h,000h,000h,07dh	; 815b  .....0.........}
	defb 00ch,000h,000h,0eah,030h,000h,001h,0d5h,0c0h,000h,002h,0aah,030h,000h,007h,055h	; 816b  ....0.......0..U
	defb 00ch,0e0h,00eh,0aah,003h,018h,017h,055h,00ch,006h,061h,0eah,030h,045h,080h,075h	; 817b  .......U..a.0E.u
	defb 0c0h,080h,060h,01ah,000h,000h,010h,007h,0c0h,000h,068h,001h,070h,001h,084h,010h	; 818b  ..`.......h.p...
	defb 0ach,004h,002h,000h,057h,018h,081h,001h,0aah,0e0h,001h,080h,055h,064h,000h,041h	; 819b  ....W.......Ud.A
	defb 0aah,0a2h,000h,020h,055h,064h,000h,010h,0aah,0a0h,000h,008h,055h,040h,000h,004h	; 81ab  ... Ud......U@..
	defb 0aah,0a0h,000h,003h,055h,060h,000h,003h,0aah,0a0h,000h,02ch,055h,040h,000h,030h	; 81bb  ....U`.....,U@.0
	defb 0c0h,080h,060h,01ah,000h,000h,010h,007h,0c0h,000h,068h,001h,070h,001h,084h,010h	; 81cb  ..`.......h.p...
	defb 0ach,004h,002h,000h,057h,018h,081h,001h,0aah,0e0h,001h,080h,055h,064h,000h,041h	; 81db  ....W.......Ud.A
	defb 0aah,0a2h,000h,020h,055h,064h,000h,010h,0aah,0a0h,000h,008h,055h,040h,000h,004h	; 81eb  ... Ud......U@..
	defb 0aah,0a0h,007h,002h,055h,060h,018h,0c3h,0aah,0a0h,060h,03ch,055h,041h,080h,00ch	; 81fb  ....U`....`<UA..
	defb 018h,006h,000h,003h,060h,018h,000h,000h,080h,03eh,000h,003h,010h,057h,088h,008h	; 820b  ....`....>...W..
	defb 020h,0eah,0e4h,060h,011h,0d5h,058h,080h,043h,0aah,0aeh,000h,006h,0d5h,054h,000h	; 821b   ..`..X.C.....T.
	defb 00fh,0aah,0ach,000h,01dh,055h,054h,000h,03ah,0aah,0a8h,000h,07dh,055h,054h,000h	; 822b  .....UT.:...}UT.
	defb 0eah,0eah,0a8h,040h,0f7h,01dh,054h,000h,07ch,006h,0a8h,000h,0b0h,001h,0d4h,000h	; 823b  ...@..T.|.......
	defb 0d7h,0aah,0ach,002h,0fah,0f5h,054h,004h,0fdh,07ah,0a0h,001h,0ffh,0bfh,054h,056h	; 824b  ......T..z....TV
	defb 0ffh,0f7h,0aeh,0b8h,0ffh,0fah,0f5h,060h,0ffh,0fdh,07fh,082h,0ffh,0ffh,0aeh,000h	; 825b  .......`........
	defb 0ffh,0ffh,0d7h,000h,0ffh,0ffh,0fah,0c0h,0ffh,0ffh,0fdh,072h,0ffh,0ffh,0ffh,0ach	; 826b  ...........r....
	defb 0ffh,0ffh,0ffh,0d7h,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh	; 827b  ................
	defb 0aah,080h,000h,0c3h,055h,060h,003h,00fh,0aah,0a0h,04ch,03fh,075h,040h,0b4h,0ffh	; 828b  ....U`....L?u@..
	defb 01ah,0a5h,0c7h,0ffh,007h,04bh,00fh,0ffh,081h,0ach,03fh,0ffh,000h,070h,0ffh,0ffh	; 829b  .....K....?..p..
	defb 000h,0c3h,0ffh,0ffh,00bh,00fh,0ffh,0ffh,00ch,03fh,0ffh,0ffh,030h,0ffh,0ffh,0ffh	; 82ab  .........?..0...
	defb 0c3h,0ffh,0ffh,0ffh,00fh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 82bb  ........?.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fdh	; 82cb  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0ddh	; 82db  ................
	defb 0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,0d5h,0ffh,0ffh,0feh,0aah,0ffh,0ffh,0ffh,055h	; 82eb  ...............U
	defb 0ffh,0ffh,0feh,0aah,0ffh,01fh,0f7h,055h,0fch,007h,0e1h,0eah,0f0h,045h,080h,075h	; 82fb  .......U.....E.u
	defb 0abh,000h,000h,000h,05ch,020h,008h,000h,0b0h,000h,011h,004h,0c0h,080h,008h,008h	; 830b  ....\ ..........
	defb 0c1h,040h,000h,057h,0a0h,000h,010h,0ach,080h,000h,029h,070h,0c0h,000h,016h,0c0h	; 831b  .@.W......)p....
	defb 0a8h,000h,00bh,0e9h,0c0h,010h,05dh,0d0h,0e0h,002h,0b0h,0a0h,0c0h,005h,0c0h,080h	; 832b  ......].........
	defb 0a0h,02bh,000h,0c4h,0d0h,05ch,000h,082h,0a2h,0bah,000h,0a4h,0d5h,0d4h,000h,0c0h	; 833b  .+...\..........
	defb 0d3h,008h,004h,0e0h,0ach,000h,002h,0c0h,0f0h,008h,004h,0aah,0c8h,080h,000h,0d5h	; 834b  ................
	defb 014h,000h,000h,0efh,008h,000h,004h,0bch,000h,000h,002h,0f0h,000h,000h,015h,0c0h	; 835b  ................
	defb 000h,028h,02bh,000h,010h,051h,05ch,000h,020h,002h,0b0h,000h,010h,015h,0c4h,000h	; 836b  .(+..Q\. .......
	defb 020h,02bh,080h,020h,001h,05dh,041h,000h,00ah,0b2h,082h,080h,055h,0c1h,001h,000h	; 837b   +. .]A.....U...
	defb 0d7h,0aah,0ach,002h,03ah,0f5h,054h,004h,04dh,07ah,0a0h,001h,0a3h,0bfh,054h,056h	; 838b  ....:.T.Mz....TV
	defb 054h,0f7h,0aeh,0b8h,02ah,03ah,0f5h,060h,015h,0cdh,07fh,082h,02bh,0a3h,0aeh,000h	; 839b  T...*:.`....+...
	defb 00dh,054h,0d7h,000h,032h,0aah,03ah,0c0h,0c5h,055h,04dh,072h,032h,0aah,0a3h,0ach	; 83ab  .T..2.:..UMr2...
	defb 00ch,045h,050h,0d7h,003h,02ah,0a4h,03ah,000h,0c1h,050h,0cdh,002h,032h,023h,003h	; 83bb  .EP..*.:..P..2#.
	defb 0aah,080h,000h,0c3h,055h,060h,003h,00ch,0aah,0a0h,04ch,031h,075h,040h,0b4h,0c1h	; 83cb  ....U`....L1u@..
	defb 01ah,0a5h,0c7h,000h,007h,04bh,00fh,002h,081h,0ach,030h,0c0h,000h,070h,0c0h,034h	; 83db  .....K....0..p.4
	defb 000h,0c3h,000h,00ch,00bh,00ch,000h,003h,00ch,030h,000h,008h,030h,0c0h,000h,003h	; 83eb  .........0..0...
	defb 0c3h,000h,000h,01ch,00fh,000h,000h,030h,030h,0c0h,000h,0c0h,0c0h,030h,003h,000h	; 83fb  .......00....0..
	defb 0aah,0aah,0abh,0eah,0f5h,055h,055h,0fdh,0eah,0aah,0aah,0beh,0d5h,055h,055h,057h	; 840b  .....UU......UUW
	defb 0eah,0aah,0aah,0afh,07dh,055h,055h,057h,0feh,0aah,0aah,0abh,05fh,055h,055h,057h	; 841b  ....}UUW...._UUW
	defb 0abh,0eah,0aah,0aah,055h,0fdh,055h,057h,0aah,0ffh,0aah,0aah,055h,0d7h,0d5h,057h	; 842b  ....U.UW....U..W
	defb 0aah,0eah,0fah,0abh,055h,0d5h,07dh,057h,0abh,0aah,0afh,0aah,055h,0d5h,055h,0f7h	; 843b  ....U.}W....U.U.
	defb 0abh,0eah,0abh,0eah,055h,0d5h,055h,07dh,0aah,0eah,0aah,0afh,0d5h,0d5h,055h,057h	; 844b  ....U.U}......UW
	defb 0eah,0aah,0aah,0aah,075h,0d5h,055h,055h,0ffh,0aah,0aah,0aah,05fh,0d5h,055h,055h	; 845b  ....u.UU...._.UU
	defb 0abh,0eah,0aah,0aah,055h,0fdh,055h,055h,0aah,0beh,0aah,0aah,055h,057h,0d5h,055h	; 846b  ....U.UU....UW.U
	defb 0aah,0abh,0fah,0aah,055h,055h,07fh,055h,0aah,0aah,0afh,0aah,055h,055h,055h,0f5h	; 847b  ....UU.U....UUU.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fdh	; 848b  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0ddh	; 849b  ................
	defb 0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,0d5h,0ffh,0ffh,0feh,0aah,0ffh,0ffh,0ffh,055h	; 84ab  ...............U
	defb 0ffh,0ffh,0feh,0aah,0ffh,0ffh,0f7h,055h,0ffh,0ffh,0c1h,0eah,0ffh,0ffh,000h,075h	; 84bb  .......U.......u
	defb 0ffh,0fch,080h,01ah,0ffh,0f1h,000h,026h,0ffh,0c0h,000h,001h,0ffh,0ech,000h,000h	; 84cb  .......&........
	defb 0ffh,0d7h,000h,000h,0ffh,0fah,0c0h,000h,0ffh,0fdh,070h,002h,0ffh,0ffh,0ach,000h	; 84db  ..........p.....
	defb 0ffh,0ffh,0d7h,000h,0ffh,0ffh,0fah,0c0h,0ffh,0ffh,0fdh,072h,0ffh,0ffh,0ffh,0ach	; 84eb  ...........r....
	defb 0ffh,0ffh,0ffh,0d7h,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh	; 84fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh	; 850b  ............?...
	defb 01fh,0ffh,0ffh,0ffh,00fh,0ffh,0ffh,0ffh,047h,0ffh,0ffh,0ffh,023h,0ffh,0ffh,0ffh	; 851b  ........G...#...
	defb 041h,0ffh,0ffh,0ffh,001h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h,03fh,0ffh,0ffh	; 852b  A............?..
	defb 000h,01fh,0ffh,0ffh,000h,07fh,0ffh,0ffh,001h,087h,0ffh,0ffh,006h,001h,0ffh,0ffh	; 853b  ................
	defb 01ah,000h,07fh,0ffh,060h,000h,01fh,0ffh,080h,000h,00fh,0ffh,000h,000h,037h,0ffh	; 854b  ....`.........7.
	defb 000h,000h,0c7h,0ffh,000h,002h,00fh,0ffh,000h,00ch,03fh,0ffh,000h,070h,0ffh,0ffh	; 855b  ..........?..p..
	defb 000h,0c3h,0ffh,0ffh,00bh,00fh,0ffh,0ffh,00dh,03fh,0ffh,0ffh,031h,0ffh,0ffh,0ffh	; 856b  .........?..1...
	defb 083h,0ffh,0ffh,0ffh,00fh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 857b  ........?.......
	defb 0c0h,000h,068h,000h,000h,000h,014h,040h,0c0h,000h,06ch,0a1h,070h,001h,084h,046h	; 858b  ..h....@..l.p..F
	defb 0ach,006h,002h,030h,057h,018h,081h,060h,0aah,0e0h,001h,080h,055h,064h,000h,040h	; 859b  ...0W..`....Ud.@
	defb 0aah,0a2h,000h,021h,055h,064h,000h,010h,0aah,0a0h,000h,008h,055h,040h,000h,004h	; 85ab  ...!Ud......U@..
	defb 0aah,0a0h,000h,003h,055h,060h,000h,003h,0aah,0a0h,000h,02ch,055h,040h,000h,030h	; 85bb  ....U`.....,U@.0
	defb 0aah,0a6h,000h,043h,055h,058h,040h,080h,0eah,0beh,000h,003h,075h,057h,088h,008h	; 85cb  ...CUX@.....uW..
	defb 01ah,0eah,0e4h,030h,007h,0d5h,058h,080h,003h,0aah,0aeh,000h,006h,0d5h,054h,000h	; 85db  ...0..X.......T.
	defb 00fh,0aah,0ach,002h,01dh,055h,054h,000h,03ah,0aah,0a8h,000h,07dh,055h,054h,000h	; 85eb  .....UT.:...}UT.
	defb 0eah,0aah,0a8h,040h,0f5h,055h,054h,000h,07ah,0aah,0a8h,000h,0afh,055h,054h,000h	; 85fb  ...@.UT.z....UT.
	defb 008h,000h,06ch,000h,020h,000h,018h,000h,080h,000h,008h,000h,000h,000h,0b8h,000h	; 860b  ..l. ...........
	defb 004h,000h,0cch,000h,000h,003h,00bh,000h,000h,00ch,030h,0c0h,0a0h,030h,0c0h,030h	; 861b  ..........0..0.0
	defb 040h,0c3h,000h,00ch,083h,00ch,000h,003h,00ch,030h,000h,000h,030h,0c0h,000h,003h	; 862b  @........0..0...
	defb 0c3h,000h,000h,00ch,00fh,000h,000h,030h,030h,0c0h,000h,0c0h,0c0h,030h,003h,000h	; 863b  .......00....0..
	defb 000h,00eh,000h,01eh,000h,018h,000h,007h,000h,070h,004h,081h,000h,0ach,002h,000h	; 864b  .........p......
	defb 000h,0d7h,004h,000h,000h,03ah,0c0h,008h,000h,0cdh,070h,000h,003h,023h,0ach,000h	; 865b  .....:....p..#..
	defb 00ch,014h,0d7h,000h,030h,002h,03ah,0c0h,0c0h,001h,04dh,072h,030h,000h,023h,0ach	; 866b  ....0.:...Mr0.#.
	defb 00ch,000h,008h,0d7h,003h,000h,005h,03ah,000h,0c0h,000h,0cdh,000h,030h,003h,013h	; 867b  .......:.....0..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh	; 868b  ............?...
	defb 01fh,0ffh,0ffh,0ffh,00fh,0ffh,0ffh,0ffh,047h,0ffh,0ffh,0ffh,023h,0ffh,0ffh,0ffh	; 869b  ........G...#...
	defb 041h,0ffh,0ffh,0ffh,001h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h,03fh,0ffh,0ffh	; 86ab  A............?..
	defb 000h,01fh,0ffh,0ffh,000h,07fh,0fah,0ffh,001h,087h,0e1h,03fh,006h,001h,080h,00fh	; 86bb  ...........?....
	defb 018h,006h,000h,003h,060h,018h,000h,000h,080h,03eh,000h,003h,010h,057h,088h,008h	; 86cb  ....`....>...W..
	defb 020h,0eah,0e4h,060h,011h,0d5h,058h,080h,043h,0aah,0aeh,000h,006h,0d5h,054h,000h	; 86db   ..`..X.C.....T.
	defb 00fh,0aah,0ach,000h,01dh,055h,054h,000h,03ah,0aah,0a8h,000h,07dh,055h,054h,000h	; 86eb  .....UT.:...}UT.
	defb 0eah,0eah,0a8h,040h,0f7h,01dh,054h,000h,07ch,006h,0a8h,000h,0b0h,001h,0d4h,000h	; 86fb  ...@..T.|.......
	defb 000h,00ch,00ch,000h,080h,003h,030h,000h,040h,000h,0c0h,000h,020h,003h,030h,000h	; 870b  ......0.@... .0.
	defb 010h,00ch,00ch,000h,008h,030h,003h,000h,044h,0c0h,000h,0c0h,023h,000h,000h,030h	; 871b  .....0..D...#..0
	defb 041h,000h,000h,00ch,001h,080h,000h,003h,000h,0c0h,000h,000h,000h,020h,000h,003h	; 872b  A............ ..
	defb 000h,010h,000h,00ch,000h,078h,000h,030h,004h,086h,000h,0c0h,006h,001h,083h,000h	; 873b  .....x.0........
	defb 000h,00ch,00ch,000h,000h,003h,030h,001h,000h,000h,0c0h,003h,000h,003h,030h,007h	; 874b  ......0.......0.
	defb 000h,00ch,00ch,00eh,000h,030h,003h,01dh,000h,0c0h,000h,0fah,003h,000h,000h,07dh	; 875b  .....0.........}
	defb 00ch,000h,000h,0eah,030h,000h,001h,0d5h,0c0h,000h,002h,0aah,030h,000h,007h,055h	; 876b  ....0.......0..U
	defb 00ch,000h,00eh,0aah,003h,000h,017h,055h,000h,0c0h,061h,0eah,000h,031h,080h,075h	; 877b  .......U..a..1.u
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 878b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 879b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 87ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 87bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 87cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 87db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 87eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 87fb  ................
	defb 000h,00ch,0ech,000h,000h,003h,018h,000h,000h,006h,034h,000h,000h,00ch,01ah,000h	; 880b  ..........4.....
	defb 000h,00ch,00ah,000h,000h,018h,001h,000h,000h,0d8h,009h,040h,003h,018h,001h,030h	; 881b  ...........@...0
	defb 00ch,00ch,002h,00ch,030h,00ch,002h,003h,0c0h,006h,004h,000h,030h,00bh,09ah,003h	; 882b  ....0.......0...
	defb 00ch,000h,0e2h,00ch,003h,010h,000h,030h,000h,0d0h,002h,0c0h,000h,030h,007h,000h	; 883b  .......0.....0..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,002h,030h,000h	; 884b  ......0.......0.
	defb 000h,00dh,0cch,000h,000h,033h,023h,000h,000h,0c7h,090h,0c0h,003h,007h,0d0h,030h	; 885b  .....3#........0
	defb 00ch,007h,0d0h,00ch,030h,003h,0a0h,003h,0c0h,001h,0c0h,000h,030h,003h,020h,003h	; 886b  ....0.......0. .
	defb 00ch,007h,0d0h,00ch,003h,000h,0d0h,030h,000h,0c3h,080h,0c0h,000h,031h,0c3h,000h	; 887b  .......0.....1..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 888b  ......0.......0.
	defb 000h,00ch,00ch,000h,000h,030h,003h,000h,000h,0c0h,000h,0c0h,003h,000h,000h,030h	; 889b  .....0.........0
	defb 00ch,001h,0e0h,00ch,030h,006h,038h,003h,0c0h,00dh,0fch,000h,030h,007h,018h,003h	; 88ab  ....0.8.....0...
	defb 00ch,001h,0e0h,00ch,003h,000h,000h,030h,000h,0c0h,000h,0c0h,000h,030h,003h,000h	; 88bb  .......0.....0..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 88cb  ......0.......0.
	defb 000h,00ch,00ch,000h,000h,030h,003h,000h,000h,0c0h,000h,0c0h,003h,001h,0c0h,030h	; 88db  .....0.........0
	defb 00ch,003h,030h,00ch,030h,006h,058h,003h,0c0h,00fh,01ch,000h,030h,007h,0f8h,003h	; 88eb  ..0.0.X.....0...
	defb 00ch,001h,0e0h,00ch,003h,000h,010h,030h,000h,0c0h,0c0h,0c0h,000h,030h,003h,000h	; 88fb  .......0.....0..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 890b  ......0.......0.
	defb 000h,00dh,0cch,000h,000h,033h,023h,000h,000h,0c6h,050h,0c0h,003h,006h,050h,030h	; 891b  .....3#...P...P0
	defb 00ch,006h,010h,00ch,030h,007h,038h,003h,0c0h,00dh,0fch,000h,030h,007h,0f8h,003h	; 892b  ....0.8.....0...
	defb 00ch,005h,0e0h,00ch,003h,004h,010h,030h,000h,0c0h,000h,0c0h,000h,030h,0c3h,000h	; 893b  .......0.....0..
	defb 000h,00dh,0cch,000h,000h,003h,030h,000h,000h,006h,050h,000h,000h,006h,050h,000h	; 894b  ......0...P...P.
	defb 000h,006h,01ch,000h,000h,033h,023h,000h,000h,0c1h,0c0h,0c0h,003h,000h,000h,030h	; 895b  .....3#........0
	defb 00ch,001h,0e0h,00ch,030h,006h,0f8h,003h,0c0h,00dh,07ch,000h,030h,006h,0f8h,003h	; 896b  ....0.....|.0...
	defb 00ch,001h,0e0h,00ch,003h,001h,080h,030h,000h,0c2h,020h,0c0h,000h,034h,013h,000h	; 897b  .......0.. ..4..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,03bh,030h,000h	; 898b  ......0......;0.
	defb 000h,0e6h,00ch,000h,001h,07dh,083h,000h,001h,07ch,060h,0c0h,002h,07eh,018h,030h	; 899b  .....}...|`..~.0
	defb 00eh,07eh,016h,00ch,031h,0beh,01dh,083h,0c0h,07eh,00fh,0e0h,032h,01fh,00fh,053h	; 89ab  .~..1....~..2..S
	defb 00ch,027h,00eh,04ch,003h,019h,08dh,070h,001h,0ceh,068h,0c0h,000h,034h,01fh,000h	; 89bb  .'.L...p..h..4..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,03bh,030h,000h	; 89cb  ......0......;0.
	defb 000h,0d6h,00ch,000h,001h,0f1h,083h,000h,001h,0f0h,060h,0c0h,003h,0f8h,058h,030h	; 89db  ..........`...X0
	defb 00eh,0f8h,066h,00ch,031h,0f8h,07dh,083h,0c2h,07ch,03fh,0e0h,033h,09ch,03fh,093h	; 89eb  ..f.1.}..|?.3.?.
	defb 00dh,0e6h,03eh,05ch,003h,0f9h,09fh,070h,000h,0c4h,078h,0c0h,000h,030h,01fh,000h	; 89fb  ..>\...p..x..0..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,03bh,030h,000h	; 8a0b  ......0......;0.
	defb 000h,0c6h,00ch,000h,001h,0c1h,083h,000h,001h,0c1h,060h,0c0h,003h,0e1h,098h,030h	; 8a1b  ..........`....0
	defb 00fh,0e1h,0eeh,00ch,031h,0e0h,0f9h,083h,0c2h,070h,0fch,0e0h,033h,098h,0ffh,093h	; 8a2b  ....1....p..3...
	defb 00dh,0e6h,07eh,0ach,003h,081h,0feh,070h,000h,0c0h,079h,0c0h,000h,030h,09fh,000h	; 8a3b  ..~....p..y..0..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,03bh,030h,000h	; 8a4b  ......0......;0.
	defb 000h,0c6h,00ch,000h,001h,005h,083h,000h,001h,006h,060h,0c0h,003h,087h,0d8h,030h	; 8a5b  ..........`....0
	defb 00fh,087h,0e6h,00ch,031h,0c3h,0e1h,083h,0c2h,073h,0e1h,0e0h,033h,09bh,0f3h,033h	; 8a6b  ....1....s..3..3
	defb 00fh,006h,0f6h,0ach,003h,001h,0f4h,070h,001h,0c2h,07bh,0c0h,000h,031h,09fh,000h	; 8a7b  .......p..{..1..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 8a8b  ......0.......0.
	defb 000h,00ch,00ch,000h,000h,03fh,0ffh,000h,000h,0e4h,081h,0c0h,003h,0a0h,009h,070h	; 8a9b  .....?.........p
	defb 00dh,064h,005h,0ach,031h,020h,011h,063h,0c1h,0a8h,081h,0a0h,031h,03fh,0ffh,063h	; 8aab  .d..1 .c....1?.c
	defb 00dh,06ah,0a9h,0ach,003h,0e0h,001h,0f0h,000h,0e5h,055h,0c0h,000h,03fh,0ffh,000h	; 8abb  .j........U..?..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 8acb  ......0.......0.
	defb 000h,00ch,00ch,000h,000h,030h,003h,000h,000h,0c0h,000h,0c0h,003h,000h,000h,030h	; 8adb  .....0.........0
	defb 00ch,001h,0e0h,00ch,030h,006h,038h,003h,0c0h,00dh,07ch,000h,030h,006h,0f8h,003h	; 8aeb  ....0.8...|.0...
	defb 00ch,001h,0e0h,00ch,003h,000h,000h,030h,000h,0c0h,000h,0c0h,000h,030h,003h,000h	; 8afb  .......0.....0..
	defb 000h,00ch,074h,000h,000h,003h,098h,000h,000h,001h,028h,000h,000h,002h,09ch,000h	; 8b0b  ..t.......(.....
	defb 000h,00ch,0b2h,060h,000h,010h,023h,0b0h,000h,0d8h,0a6h,050h,003h,006h,0f5h,010h	; 8b1b  ...`..#....P....
	defb 00ch,001h,09dh,009h,030h,000h,004h,004h,0c0h,000h,004h,08ah,030h,000h,006h,067h	; 8b2b  ....0.......0..g
	defb 00ch,000h,001h,0dch,003h,000h,000h,030h,000h,0c0h,000h,0c0h,000h,030h,003h,000h	; 8b3b  .......0.....0..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 8b4b  ......0.......0.
	defb 000h,00ch,00ch,000h,000h,030h,003h,000h,000h,0c0h,000h,0c0h,003h,000h,000h,030h	; 8b5b  .....0.........0
	defb 00ch,000h,000h,00ch,030h,000h,000h,003h,0c0h,000h,000h,000h,030h,000h,000h,003h	; 8b6b  ....0.......0...
	defb 00ch,000h,000h,00ch,003h,000h,000h,031h,000h,0c0h,000h,0ceh,000h,030h,003h,031h	; 8b7b  .......1.....0.1
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 8b8b  ......0.......0.
	defb 000h,00ch,00ch,000h,000h,030h,003h,000h,000h,0c0h,000h,0c0h,003h,000h,000h,030h	; 8b9b  .....0.........0
	defb 00ch,000h,000h,00ch,030h,000h,000h,003h,0c0h,000h,000h,000h,030h,000h,000h,003h	; 8bab  ....0.......0...
	defb 00ch,000h,000h,00ch,0e3h,000h,000h,030h,01ch,0c0h,000h,0c0h,0e7h,030h,003h,000h	; 8bbb  .......0.....0..
	defb 000h,00ch,00ch,04eh,000h,003h,030h,0b3h,000h,000h,0c0h,0eeh,080h,002h,070h,0dbh	; 8bcb  ...N..0.......p.
	defb 060h,009h,0e4h,06eh,018h,027h,0f9h,03bh,006h,09fh,0feh,04eh,001h,0ffh,0ffh,091h	; 8bdb  `..n.'.;...N....
	defb 000h,07fh,0fdh,0e4h,000h,03fh,0f3h,0f9h,000h,01fh,0cfh,00eh,000h,03fh,09eh,003h	; 8beb  .....?.......?..
	defb 000h,02fh,0cfh,000h,000h,057h,033h,080h,000h,0ebh,008h,0c0h,000h,0c5h,023h,030h	; 8bfb  ./...W3.......#0
	defb 01dh,08ch,00ch,000h,0f7h,0c3h,030h,000h,05fh,0c0h,0c0h,000h,0f7h,0c3h,090h,001h	; 8c0b  ......0._.......
	defb 03fh,089h,0e4h,006h,0ffh,027h,0f9h,018h,0fch,09fh,0feh,068h,0e2h,07fh,0ffh,0d0h	; 8c1b  ?....'.....h....
	defb 009h,09fh,0ffh,0c0h,026h,027h,0ffh,020h,0d9h,019h,0feh,000h,0e0h,00ch,0ffh,050h	; 8c2b  ....&'. .......P
	defb 0c4h,019h,0fdh,088h,080h,006h,07fh,014h,080h,018h,076h,0c0h,080h,060h,06dh,004h	; 8c3b  ..........v..`m.
	defb 018h,004h,0d8h,080h,060h,01bh,046h,021h,080h,03dh,051h,088h,010h,056h,0d8h,063h	; 8c4b  ....`.F!.=Q..V.c
	defb 020h,0ebh,05bh,019h,011h,0dch,03bh,084h,043h,0b2h,0bah,0a2h,006h,0c0h,072h,0aah	; 8c5b   .[...;.C.....r.
	defb 00fh,0b8h,058h,0b2h,01dh,055h,03eh,02ah,03ah,0aah,055h,08ah,07dh,055h,024h,062h	; 8c6b  ..X..U>*:.U.}U$b
	defb 0eah,0aah,003h,01ah,0f5h,054h,051h,0c6h,07ah,0aah,0b1h,071h,0afh,055h,043h,01fh	; 8c7b  .....TQ.z..q.UC.
	defb 0d1h,080h,062h,01ah,046h,009h,070h,007h,018h,000h,0e8h,001h,060h,022h,094h,010h	; 8c8b  ..b.F.p.....`"..
	defb 0c0h,045h,04eh,000h,081h,017h,0b9h,001h,083h,00bh,029h,080h,086h,02eh,0e0h,041h	; 8c9b  .EN.......)....A
	defb 08ch,09dh,060h,020h,098h,0f7h,0b0h,010h,081h,0dah,018h,008h,082h,0b5h,000h,004h	; 8cab  ..` ............
	defb 085h,05ah,000h,003h,09bh,0bfh,000h,003h,0d7h,0d6h,000h,02ch,07ch,0ach,000h,030h	; 8cbb  .Z.........,|..0
	defb 0d7h,0aah,0e4h,002h,0fah,0f5h,058h,004h,0fdh,07ah,0aah,001h,0ffh,0bfh,054h,056h	; 8ccb  ......X..z....TV
	defb 0ffh,0f7h,0aeh,0b8h,0ffh,0fah,0f5h,060h,0ffh,0fdh,07fh,082h,0ffh,0ffh,0aeh,000h	; 8cdb  .......`........
	defb 0ffh,0ffh,0d7h,000h,0ffh,0ffh,0fah,0c0h,0ffh,0ffh,0fdh,072h,0ffh,0ffh,0ffh,0ach	; 8ceb  ...........r....
	defb 0ffh,0ffh,0ffh,0d7h,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh	; 8cfb  ................
	defb 0bfh,050h,000h,0c3h,055h,0e0h,003h,00fh,0aeh,0b0h,04ch,03fh,075h,040h,0b4h,0ffh	; 8d0b  .P..U.....L?u@..
	defb 01ah,0a5h,0c7h,0ffh,007h,04bh,00fh,0ffh,081h,0ach,03fh,0ffh,000h,070h,0ffh,0ffh	; 8d1b  .....K....?..p..
	defb 000h,0c3h,0ffh,0ffh,00bh,00fh,0ffh,0ffh,00ch,03fh,0ffh,0ffh,030h,0ffh,0ffh,0ffh	; 8d2b  .........?..0...
	defb 0c3h,0ffh,0ffh,0ffh,00fh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d3b  ........?.......
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 8d4b  ......0.......0.
	defb 000h,00ch,0cch,000h,000h,033h,0f3h,000h,000h,0c6h,018h,0c0h,003h,011h,0e2h,030h	; 8d5b  .....3.........0
	defb 00ch,0c7h,0f8h,0cch,033h,08eh,01ch,073h,0cfh,09ch,0ceh,07ch,033h,08eh,01ch,073h	; 8d6b  ....3..s...|3..s
	defb 00ch,0c7h,0f8h,0cch,003h,011h,0e2h,030h,000h,0c6h,018h,0c0h,000h,033h,0f3h,000h	; 8d7b  .......0.....3..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 8d8b  ......0.......0.
	defb 000h,00ch,0dch,000h,000h,03bh,0f3h,000h,000h,0cfh,0ebh,0c0h,003h,017h,0f7h,030h	; 8d9b  .....;.........0
	defb 00ch,0cbh,0fch,0cch,033h,0b7h,0fch,073h,0cfh,09fh,0fah,07ch,033h,0bfh,0feh,073h	; 8dab  ....3..s...|3..s
	defb 00ch,0ddh,0ffh,0cch,003h,011h,0e6h,030h,000h,0c6h,0b8h,0c0h,000h,033h,0f3h,000h	; 8dbb  .......0.....3..
	defb 000h,00ch,00ch,000h,000h,003h,030h,000h,000h,000h,0c0h,000h,000h,003h,030h,000h	; 8dcb  ......0.......0.
	defb 000h,00ch,00ch,000h,000h,03fh,0ffh,000h,000h,0ffh,0ffh,0c0h,003h,0ffh,0ffh,0f0h	; 8ddb  .....?..........
	defb 00dh,0ffh,0ffh,0ech,031h,0ffh,0ffh,0e3h,0c1h,0e4h,081h,0e0h,031h,0a0h,009h,063h	; 8deb  ....1.......1..c
	defb 00dh,0e4h,005h,0ech,003h,0e0h,011h,0f0h,000h,0e8h,081h,0c0h,000h,03fh,0ffh,000h	; 8dfb  .............?..

; ----------------------------------------------------------------------
; DATOS laberinto_del_nivel_4: Bloques; un cero y N son N ceros
;   0x8e0b..0x8f51  (326 bytes)
DATA_laberinto_del_nivel_4:
	defb 000h,04dh,00ch,00dh,000h,008h,00ch,00dh,000h,013h,00ch,00ah,00fh,00dh,000h,006h	; 8e0b  .M..............
	defb 00ch,00ah,00fh,00dh,000h,011h,00ch,00ah,01eh,01dh,00fh,00dh,000h,004h,00ch,00ah	; 8e1b  ................
	defb 01eh,013h,00fh,00dh,000h,00fh,016h,014h,01eh,013h,012h,01dh,01bh,018h,000h,002h	; 8e2b  ................
	defb 016h,014h,01eh,01dh,01bh,01dh,03bh,018h,000h,00fh,021h,01dh,00fh,00ah,047h,023h	; 8e3b  ......;...!...G#
	defb 000h,004h,010h,013h,01eh,00ah,01eh,023h,000h,00dh,00ch,00dh,00ch,00ah,012h,013h	; 8e4b  .......#........
	defb 012h,097h,096h,00dh,00ch,00dh,000h,002h,010h,013h,012h,013h,00fh,00dh,00ch,00dh	; 8e5b  ................
	defb 000h,009h,00ch,00ah,01ch,00ah,012h,019h,010h,011h,010h,097h,096h,00ah,01ch,00dh	; 8e6b  ................
	defb 000h,002h,010h,011h,022h,013h,00fh,00ah,00fh,00dh,000h,007h,00ch,00ah,01eh,013h	; 8e7b  ...."...........
	defb 01eh,023h,000h,004h,021h,046h,012h,099h,00fh,00dh,000h,004h,021h,01dh,012h,01dh	; 8e8b  .#..!F......!...
	defb 00fh,00dh,018h,000h,004h,016h,014h,01eh,075h,01bh,032h,01bh,018h,000h,002h,016h	; 8e9b  ........u.2.....
	defb 014h,01eh,02ch,02eh,01dh,01bh,018h,000h,002h,016h,014h,01eh,014h,03ah,08bh,01bh	; 8eab  ..,..........:..
	defb 000h,006h,010h,013h,01eh,00ah,01eh,023h,000h,004h,010h,013h,033h,00ah,047h,023h	; 8ebb  .......#....3.G#
	defb 000h,004h,021h,01dh,01ch,01dh,012h,011h,000h,007h,010h,013h,012h,013h,00fh,00dh	; 8ecb  ..!.............
	defb 00ch,00dh,000h,002h,010h,013h,012h,097h,096h,00dh,00ch,00dh,00ch,00ah,012h,013h	; 8edb  ................
	defb 012h,011h,000h,009h,010h,011h,010h,013h,00fh,00ah,01ch,00dh,000h,002h,010h,011h	; 8eeb  ................
	defb 010h,097h,096h,02bh,00fh,00ah,012h,011h,010h,011h,000h,00dh,021h,01dh,012h,013h	; 8efb  ...+........!...
	defb 00fh,00dh,000h,004h,021h,046h,012h,013h,01eh,023h,000h,00fh,016h,014h,01eh,00ah	; 8f0b  ....!F...#......
	defb 00fh,01dh,01bh,018h,000h,002h,016h,014h,01eh,00ah,01ch,01dh,01bh,018h,000h,00fh	; 8f1b  ................
	defb 010h,013h,01eh,01dh,012h,011h,000h,004h,010h,013h,01eh,01dh,012h,011h,000h,011h	; 8f2b  ................
	defb 010h,038h,039h,011h,000h,006h,010h,083h,082h,011h,000h,013h,036h,037h,000h,008h	; 8f3b  .89.........67..
	defb 078h,079h,000h,047h,000h,000h	; 8f4b

; ----------------------------------------------------------------------
; DATOS laberinto_del_nivel_5: Bloques; un cero y N son N ceros
;   0x8f51..0x906d  (284 bytes)
DATA_laberinto_del_nivel_5:
	defb 000h,04bh,00ch,00dh,000h,007h,073h,000h,015h,00ch,00ah,00fh,00dh,000h,005h,00ch	; 8f51  .K....s.........
	defb 060h,00dh,000h,013h,00ch,00ah,01eh,013h,00fh,00dh,000h,003h,00ch,00ah,043h,00fh	; 8f61  `.............C.
	defb 00dh,000h,011h,00ch,00ah,01eh,035h,096h,013h,00fh,00dh,000h,001h,00ch,00ah,01eh	; 8f71  ......5.........
	defb 042h,043h,00fh,00dh,000h,00fh,015h,054h,01eh,058h,01ch,097h,096h,013h,00fh,063h	; 8f81  BC.....T.X.....c
	defb 00ah,01eh,013h,012h,042h,043h,00fh,00dh,000h,00dh,00ch,00eh,03fh,01eh,03fh,043h	; 8f91  ....BC......?.?C
	defb 01ch,097h,096h,013h,064h,040h,01dh,01bh,00ah,01eh,042h,043h,00fh,00dh,000h,00bh	; 8fa1  ....d@....BC....
	defb 00ch,00ah,064h,01eh,013h,012h,042h,043h,01ch,097h,02dh,01dh,041h,040h,00ah,01eh	; 8fb1  ..d...BC..-.A@..
	defb 013h,012h,094h,043h,00fh,00dh,000h,009h,016h,014h,01eh,050h,01dh,01bh,07bh,049h	; 8fc1  ...C.......P..{I
	defb 042h,043h,01ch,01dh,01eh,013h,041h,040h,01dh,03bh,028h,09fh,042h,043h,00fh,09ah	; 8fd1  BC....A@.;(.BC..
	defb 000h,009h,010h,013h,064h,040h,07bh,026h,08dh,01eh,042h,043h,01eh,013h,02dh,013h	; 8fe1  ....d@{&..BC..-.
	defb 041h,040h,07bh,012h,014h,01eh,03fh,012h,070h,000h,00ah,010h,013h,041h,098h,00ah	; 8ff1  A@{...?.p....A..
	defb 00fh,01dh,012h,042h,043h,00fh,097h,096h,013h,041h,098h,00ah,00fh,01dh,012h,011h	; 9001  ...BC....A......
	defb 000h,00ch,010h,013h,041h,040h,01dh,012h,08dh,01eh,042h,067h,00fh,097h,096h,013h	; 9011  ....A@....Bg....
	defb 041h,040h,01dh,012h,011h,000h,00eh,010h,013h,041h,040h,00ah,00fh,01dh,012h,066h	; 9021  A@.......A@....f
	defb 013h,00fh,097h,096h,020h,041h,012h,011h,000h,010h,010h,013h,041h,040h,01dh,012h	; 9031  .... A......A@..
	defb 019h,000h,001h,010h,013h,00fh,03ch,093h,012h,011h,000h,012h,010h,013h,090h,012h	; 9041  ......<.........
	defb 019h,000h,003h,010h,013h,092h,012h,011h,000h,014h,010h,08fh,019h,000h,005h,010h	; 9051  ................
	defb 08fh,011h,000h,016h,091h,000h,007h,07ch,000h,02bh,000h,000h	; 9061  .......|.+..

; ----------------------------------------------------------------------
; DATOS laberinto_del_nivel_6: Bloques; un cero y N son N ceros
;   0x906d..0x918b  (286 bytes)
DATA_laberinto_del_nivel_6:
	defb 000h,04bh,00ch,00dh,000h,008h,00ch,00dh,000h,013h,00ch,08ah,00fh,00dh,000h,006h	; 906d  .K..............
	defb 00ch,00ah,089h,00dh,000h,011h,00ch,00ah,01eh,01dh,00fh,00dh,000h,004h,00ch,00ah	; 907d  ................
	defb 01eh,01dh,00fh,00dh,000h,00fh,00ch,014h,01eh,013h,012h,01dh,00fh,00dh,000h,002h	; 908d  ................
	defb 00ch,00ah,01eh,013h,012h,01dh,03bh,00dh,000h,00dh,00ch,03dh,01ch,01dh,00fh,02bh	; 909d  ......;....=...+
	defb 01eh,01dh,05fh,00dh,00ch,054h,01eh,01dh,01ch,02bh,01eh,02bh,00fh,00dh,000h,00bh	; 90ad  .._..T...+.+....
	defb 00ch,00ah,012h,013h,01eh,013h,012h,01dh,044h,08ch,00fh,00ah,081h,043h,01eh,013h	; 90bd  ........D....C..
	defb 012h,01dh,012h,013h,00fh,00dh,000h,009h,016h,014h,03eh,07bh,01ch,01dh,01ch,02bh	; 90cd  ..........>{...+
	defb 044h,045h,01dh,001h,001h,01eh,042h,043h,01ch,02bh,01eh,02bh,088h,08bh,01bh,018h	; 90dd  DE....BC.+.+....
	defb 000h,009h,010h,0a2h,0a3h,013h,01eh,013h,043h,045h,05ch,01eh,013h,012h,01dh,085h	; 90ed  ........CE\.....
	defb 042h,044h,012h,01dh,012h,09eh,09ch,011h,000h,00bh,010h,0a2h,0a1h,013h,01ch,042h	; 90fd  BD.............B
	defb 01eh,05dh,013h,01ch,02bh,012h,05dh,01dh,045h,02bh,012h,0a0h,09ch,011h,000h,00dh	; 910d  .]..+.].E+......
	defb 010h,0a2h,0a1h,01dh,01eh,01dh,043h,01ch,01dh,01eh,02bh,044h,01eh,01dh,01eh,0a0h	; 911d  ......C...+D....
	defb 09ch,011h,000h,00fh,010h,0a2h,0a3h,013h,012h,042h,087h,012h,013h,06fh,045h,013h	; 912d  .........B...oE.
	defb 012h,09eh,09ch,011h,000h,011h,010h,0a2h,0a1h,02bh,001h,065h,071h,022h,058h,001h	; 913d  .........+.eq"X.
	defb 01ch,0a0h,09ch,011h,000h,013h,010h,0a2h,0a3h,013h,051h,00dh,00ch,03fh,012h,09eh	; 914d  ..........Q..?..
	defb 09ch,011h,000h,015h,010h,0a2h,0a1h,013h,01ch,02bh,012h,0a0h,09ch,011h,000h,017h	; 915d  .........+......
	defb 010h,0a2h,0a1h,013h,012h,0a0h,09ch,011h,000h,019h,010h,0a2h,0a1h,0a0h,09ch,011h	; 916d  ................
	defb 000h,01bh,010h,038h,039h,011h,000h,01dh,036h,037h,000h,04eh,000h,000h	; 917d  ...89...67.N..

; ----------------------------------------------------------------------
; DATOS bloques_de_la_montania: Ciento sesenta y ocho, de cuatro losetas
;   0x918b..0x942b  (672 bytes)
DATA_bloques_de_la_montania:
	defb 01fh,01fh,01fh,01fh,001h,001h,001h,001h,001h,001h,001h,020h,001h,020h,001h,001h	; 918b  ........... . ..
	defb 020h,001h,001h,001h,001h,001h,020h,001h,001h,001h,001h,02ch,001h,02ch,001h,001h	; 919b   ..... ....,.,..
	defb 02ch,001h,001h,001h,001h,001h,02ch,001h,006h,00fh,00fh,001h,01fh,01fh,01fh,01fh	; 91ab  ,.....,.........
	defb 01fh,00bh,00bh,006h,01ah,01fh,003h,01ah,007h,008h,017h,016h,00eh,003h,001h,00eh	; 91bb  ................
	defb 009h,003h,01fh,009h,006h,00ah,00ah,01fh,001h,005h,005h,006h,002h,001h,003h,002h	; 91cb  ................
	defb 007h,00fh,017h,002h,01fh,00bh,00bh,007h,01fh,012h,01fh,013h,013h,003h,01fh,009h	; 91db  ................
	defb 014h,01fh,015h,01fh,006h,00ah,00ah,01fh,01ah,01fh,01bh,01ah,00eh,01bh,005h,016h	; 91eb  ................
	defb 00eh,003h,001h,00eh,01ch,001h,018h,001h,001h,01dh,001h,019h,00eh,018h,001h,001h	; 91fb  ................
	defb 002h,001h,003h,01ch,009h,01bh,00bh,016h,009h,003h,01fh,009h,007h,00ah,017h,01ah	; 920b  ................
	defb 006h,00fh,00fh,020h,00eh,003h,020h,00eh,020h,005h,005h,006h,002h,020h,003h,002h	; 921b  ... .. . .... ..
	defb 006h,00fh,00fh,020h,00eh,003h,020h,00eh,002h,020h,003h,01ch,006h,00fh,00fh,001h	; 922b  ... .. .. ......
	defb 006h,00fh,00fh,026h,00eh,003h,02ch,00eh,026h,005h,005h,006h,002h,02ch,003h,002h	; 923b  ...&..,.&....,..
	defb 006h,00fh,00fh,026h,00eh,003h,02ch,00eh,01ch,001h,018h,020h,026h,01dh,001h,019h	; 924b  ...&..,.... &...
	defb 00eh,018h,001h,026h,002h,02ch,003h,01ch,009h,031h,01eh,009h,032h,00ah,00ah,01eh	; 925b  ...&.,...1..2...
	defb 002h,02dh,003h,02fh,02eh,005h,030h,006h,001h,01dh,035h,019h,00eh,008h,005h,016h	; 926b  .-./..0...5.....
	defb 002h,000h,003h,01ch,006h,00fh,00fh,001h,001h,01dh,020h,019h,016h,018h,00fh,001h	; 927b  .......... .....
	defb 001h,005h,01dh,006h,019h,00fh,001h,001h,006h,018h,00fh,001h,001h,001h,005h,01ch	; 928b  ................
	defb 001h,001h,01dh,002h,019h,003h,001h,00eh,01ch,02ch,018h,001h,001h,01dh,02ch,019h	; 929b  .........,....,.
	defb 006h,00fh,00fh,029h,029h,005h,005h,006h,006h,00fh,00fh,029h,01ch,001h,018h,029h	; 92ab  ...))......)...)
	defb 029h,01dh,001h,019h,00eh,018h,001h,029h,00eh,003h,000h,00eh,002h,000h,003h,002h	; 92bb  )......)........
	defb 002h,005h,003h,006h,019h,017h,001h,004h,000h,005h,005h,006h,002h,001h,003h,01ch	; 92cb  ................
	defb 007h,00fh,017h,01ch,019h,01bh,005h,016h,001h,001h,01dh,002h,00eh,018h,001h,02ah	; 92db  ...............*
	defb 002h,001h,01bh,01ch,01eh,01eh,01eh,01eh,002h,005h,003h,006h,00eh,01bh,01dh,016h	; 92eb  ................
	defb 002h,001h,01bh,002h,006h,017h,00fh,00eh,01eh,01eh,01eh,01eh,00eh,01bh,01dh,016h	; 92fb  ................
	defb 006h,003h,00fh,00eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01ah,00bh,003h,006h	; 930b  ................
	defb 00eh,00fh,001h,001h,001h,005h,01dh,007h,006h,003h,00ah,009h,001h,001h,005h,002h	; 931b  ................
	defb 006h,003h,00fh,00eh,01eh,01eh,01eh,01eh,020h,01dh,001h,019h,01eh,01eh,01eh,01eh	; 932b  ........ .......
	defb 001h,001h,01dh,01ch,019h,018h,001h,001h,035h,001h,005h,01ch,035h,001h,001h,001h	; 933b  ........5...5...
	defb 006h,015h,00ah,01fh,006h,00ah,00ah,01fh,01eh,01fh,01eh,01eh,01fh,01fh,00bh,01ah	; 934b  ................
	defb 01ah,01fh,01bh,01ah,01ch,035h,018h,001h,020h,001h,01dh,002h,01fh,00bh,00bh,006h	; 935b  .....5.. .......
	defb 009h,031h,01fh,009h,032h,00ah,00ah,01fh,01fh,01eh,01eh,01eh,006h,00fh,00fh,035h	; 936b  .1..2..........5
	defb 009h,00ah,01fh,01fh,01eh,01eh,01eh,01eh,013h,003h,01fh,009h,001h,001h,001h,035h	; 937b  ...............5
	defb 01fh,01eh,01eh,01eh,00eh,018h,001h,020h,02eh,005h,030h,006h,002h,02dh,003h,02fh	; 938b  ....... ..0..-./
	defb 01eh,01eh,01fh,01eh,001h,005h,005h,007h,01eh,01eh,01eh,01eh,001h,035h,001h,001h	; 939b  .............5..
	defb 00eh,003h,035h,00eh,00eh,003h,035h,00eh,006h,00fh,00fh,035h,01ch,001h,018h,020h	; 93ab  ..5...5....5... 
	defb 019h,00fh,020h,001h,007h,00fh,017h,002h,02ah,005h,01dh,006h,02fh,030h,031h,032h	; 93bb  .. .....*.../012
	defb 019h,00fh,02dh,02eh,009h,00ah,01eh,01eh,00eh,018h,02dh,02eh,00eh,018h,02ch,001h	; 93cb  ..-.......-...,.
	defb 006h,018h,00fh,026h,006h,00ah,00ah,01eh,004h,003h,000h,004h,002h,000h,003h,002h	; 93db  ...&............
	defb 029h,005h,01dh,006h,01ch,000h,018h,026h,01ah,01eh,01bh,014h,019h,00fh,001h,02ah	; 93eb  )......&.......*
	defb 02ah,005h,005h,006h,006h,018h,00fh,02ah,01ch,001h,018h,02ah,035h,005h,005h,006h	; 93fb  *......*...*5...
	defb 006h,00fh,00fh,02ah,004h,003h,02ah,004h,002h,02ah,003h,002h,001h,01dh,02ah,019h	; 940b  ...*..*..*....*.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 941b  ................

; ----------------------------------------------------------------------
; DATOS fichas_de_los_niveles_4_a_6: 253 bytes cada una
;   0x942b..0x9722  (759 bytes)
DATA_fichas_de_los_niveles_4_a_6:
	defb 068h,014h,00bh,08eh,000h,003h,070h,000h,013h,001h,096h,096h,00fh,001h,000h,003h	; 942b  h.....p.........
	defb 0f0h,000h,000h,000h,001h,001h,0c0h,001h,030h,002h,000h,000h,002h,064h,000h,003h	; 943b  ........0....d..
	defb 030h,002h,000h,000h,001h,0fah,0c0h,001h,030h,002h,032h,000h,000h,000h,001h,0a0h	; 944b  0.......0.2.....
	defb 003h,010h,001h,000h,000h,001h,001h,0c0h,001h,030h,002h,000h,000h,001h,032h,000h	; 945b  .........0....2.
	defb 003h,030h,002h,000h,000h,001h,0fah,0c0h,001h,030h,002h,032h,000h,000h,0ffh,001h	; 946b  .0.......0.2....
	defb 040h,003h,0b0h,000h,000h,000h,001h,001h,000h,003h,030h,002h,000h,000h,001h,03ah	; 947b  @.........0....:
	defb 0c0h,001h,030h,002h,000h,000h,001h,0fah,000h,003h,030h,002h,032h,000h,000h,000h	; 948b  ..0.......0.2...
	defb 002h,000h,003h,030h,002h,000h,000h,001h,001h,0c0h,001h,030h,002h,000h,000h,001h	; 949b  ...0.......0....
	defb 046h,000h,003h,030h,002h,000h,000h,001h,0fch,001h,0c0h,001h,030h,002h,000h,000h	; 94ab  F..0........0...
	defb 001h,0f0h,000h,000h,003h,030h,002h,000h,000h,001h,032h,000h,000h,020h,002h,0f0h	; 94bb  .....0....2.. ..
	defb 002h,05eh,001h,000h,000h,003h,030h,002h,0c0h,001h,030h,002h,002h,018h,002h,008h	; 94cb  .^....0...0.....
	defb 001h,0b0h,002h,0a0h,001h,000h,000h,002h,0f0h,002h,0a0h,000h,000h,000h,000h,01dh	; 94db  ................
	defb 0d0h,001h,0a0h,000h,000h,000h,000h,01dh,000h,000h,000h,000h,000h,000h,000h,01dh	; 94eb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,010h,003h,000h,002h,000h,000h,000h	; 94fb  ................
	defb 000h,0d0h,001h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 950b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,03ch,082h,000h,038h,01bh,051h	; 951b  ..........<..8.Q
	defb 08fh,010h,002h,080h,001h,0d3h,000h,0ffh,064h,00fh,002h,0c0h,001h,0b0h,000h,000h	; 952b  ........d.......
	defb 000h,001h,001h,060h,002h,0b0h,000h,000h,000h,001h,001h,090h,002h,000h,002h,000h	; 953b  ...`............
	defb 000h,001h,0fah,090h,001h,000h,002h,032h,000h,000h,000h,002h,090h,002h,000h,002h	; 954b  .......2........
	defb 000h,000h,001h,028h,090h,001h,000h,002h,000h,000h,001h,064h,090h,002h,000h,002h	; 955b  ...(.......d....
	defb 000h,000h,001h,0fah,090h,001h,000h,002h,032h,000h,000h,0ffh,002h,090h,001h,000h	; 956b  ........2.......
	defb 002h,000h,000h,001h,00fh,090h,002h,000h,002h,000h,000h,001h,00fh,090h,001h,000h	; 957b  ................
	defb 002h,000h,000h,001h,0fah,090h,002h,000h,002h,032h,000h,000h,000h,000h,090h,002h	; 958b  .........2......
	defb 000h,002h,000h,000h,001h,011h,090h,001h,000h,002h,000h,000h,001h,078h,090h,002h	; 959b  .............x..
	defb 000h,002h,000h,000h,001h,0fch,002h,090h,002h,000h,002h,000h,000h,001h,0b4h,000h	; 95ab  ................
	defb 090h,001h,000h,002h,000h,000h,001h,0f0h,000h,001h,010h,002h,000h,001h,0f4h,001h	; 95bb  ................
	defb 000h,090h,002h,000h,002h,090h,001h,000h,002h,002h,0b0h,001h,0e0h,000h,068h,002h	; 95cb  ..............h.
	defb 098h,001h,000h,000h,000h,070h,001h,0e0h,001h,000h,000h,000h,01dh,000h,003h,0f0h	; 95db  .....p..........
	defb 001h,000h,000h,000h,01dh,000h,000h,000h,000h,000h,000h,000h,01dh,000h,000h,000h	; 95eb  ................
	defb 000h,000h,000h,000h,000h,002h,0eah,002h,07ah,001h,000h,000h,000h,000h,06ah,001h	; 95fb  ........z.....j.
	defb 07ah,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 960b  z...............
	defb 000h,000h,000h,000h,000h,000h,01eh,050h,08ch,000h,030h,01bh,06dh,090h,020h,002h	; 961b  .......P..0.m. .
	defb 010h,002h,0cbh,000h,0c8h,064h,007h,004h,070h,002h,0c0h,001h,000h,000h,002h,001h	; 962b  .....d..p.......
	defb 0d0h,001h,0c0h,001h,000h,000h,001h,001h,020h,002h,050h,002h,000h,000h,001h,01eh	; 963b  ........ .P.....
	defb 000h,000h,000h,000h,000h,000h,002h,046h,000h,020h,002h,050h,002h,000h,000h,001h	; 964b  .......F. .P....
	defb 096h,000h,000h,000h,000h,000h,000h,001h,032h,020h,002h,050h,002h,000h,000h,001h	; 965b  ........2 .P....
	defb 0fah,000h,000h,000h,000h,032h,000h,000h,0ffh,002h,020h,002h,070h,001h,000h,000h	; 966b  .....2.... .p...
	defb 001h,001h,020h,002h,050h,002h,000h,000h,002h,028h,000h,000h,000h,000h,000h,000h	; 967b  .. .P....(......
	defb 001h,0fah,020h,002h,050h,002h,032h,000h,000h,000h,003h,0f0h,002h,0e0h,000h,000h	; 968b  .. .P.2.........
	defb 000h,004h,001h,050h,001h,0e0h,000h,000h,000h,008h,001h,020h,002h,050h,002h,000h	; 969b  ...P....... .P..
	defb 000h,001h,017h,000h,000h,000h,000h,000h,000h,000h,001h,00ah,000h,020h,002h,050h	; 96ab  ............. .P
	defb 002h,000h,000h,001h,032h,000h,001h,020h,002h,030h,001h,05eh,001h,000h,020h,002h	; 96bb  ....2.. .0.^.. .
	defb 050h,002h,000h,000h,000h,000h,000h,098h,001h,048h,001h,0a8h,002h,058h,002h,000h	; 96cb  P........H...X..
	defb 000h,000h,070h,001h,0e0h,001h,000h,000h,000h,01dh,000h,003h,0f0h,001h,000h,000h	; 96db  ..p.............
	defb 000h,01dh,000h,000h,000h,000h,000h,000h,000h,01dh,000h,000h,000h,000h,000h,000h	; 96eb  ................
	defb 000h,000h,000h,030h,002h,0e0h,000h,000h,000h,000h,000h,020h,002h,050h,002h,000h	; 96fb  ...0....... .P..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 970b  ................
	defb 000h,000h,000h,014h,046h,078h,0aah	; 971b

; ----------------------------------------------------------------------
; DATOS laberinto_del_nivel_7: Bloques; un cero y N son N ceros
;   0x9722..0x9841  (287 bytes)
DATA_laberinto_del_nivel_7:
	defb 000h,051h,00ch,00dh,000h,01dh,00ch,02bh,01ch,00dh,000h,01bh,00ch,02bh,012h,013h	; 9722  .Q.....+.....+..
	defb 01ch,00dh,000h,019h,00ch,02bh,01eh,02bh,01ch,01dh,01ch,00dh,000h,017h,00ch,054h	; 9732  .....+.+.......T
	defb 01eh,020h,01eh,01dh,040h,01dh,01ch,00dh,000h,015h,00ch,02bh,01fh,056h,01fh,044h	; 9742  . ..@......+.V.D
	defb 043h,041h,012h,020h,088h,00dh,000h,014h,014h,01eh,01dh,08eh,020h,045h,042h,040h	; 9752  CA. ........ EB@
	defb 02bh,01fh,043h,01ch,00dh,000h,011h,073h,000h,001h,022h,058h,07fh,041h,01fh,043h	; 9762  +.C....s.."X.A.C
	defb 001h,041h,03ah,05ah,057h,001h,01ch,00dh,000h,00fh,00ch,05dh,00dh,00ch,042h,067h	; 9772  .A:ZW......]..Bg
	defb 01eh,050h,042h,01eh,05ch,01eh,02bh,01fh,085h,01dh,01ch,00dh,000h,00dh,00ch,02bh	; 9782  .PB.\.+........+
	defb 067h,01ch,02bh,012h,066h,013h,01ch,01dh,012h,066h,058h,01eh,05ah,014h,001h,044h	; 9792  g.+.f....fX.Z..D
	defb 01ch,00dh,000h,00ch,014h,01eh,05dh,01dh,01eh,023h,000h,001h,021h,01dh,01eh,023h	; 97a2  ......]..#..!..#
	defb 00ch,042h,01eh,090h,08dh,01dh,08eh,08bh,01bh,000h,00ch,022h,013h,0c4h,012h,013h	; 97b2  .B........."....
	defb 01ch,063h,02bh,085h,01dh,05bh,02bh,0c7h,01eh,05dh,014h,001h,041h,012h,071h,000h	; 97c2  .c+..[+..]..A.q.
	defb 00dh,022h,091h,071h,022h,058h,064h,01eh,05dh,020h,041h,0c6h,08eh,013h,043h,01ch	; 97d2  .".q"Xd.] A...C.
	defb 01dh,012h,071h,000h,00fh,07ch,000h,001h,00ch,042h,087h,044h,043h,01fh,03ah,013h	; 97e2  ..q..|...B.DC.:.
	defb 041h,01ch,057h,087h,012h,071h,000h,012h,014h,01eh,01dh,08eh,042h,040h,053h,01ch	; 97f2  A.W..q......B@S.
	defb 050h,01dh,0c5h,012h,071h,000h,013h,022h,013h,043h,041h,043h,041h,01fh,044h,01ch	; 9802  P...q..".CACA.D.
	defb 01dh,012h,071h,000h,015h,022h,062h,01eh,042h,01eh,01dh,045h,075h,012h,071h,000h	; 9812  ..q.."b.B..Eu.q.
	defb 017h,022h,013h,01eh,013h,012h,01dh,012h,071h,000h,019h,022h,013h,01ch,02bh,012h	; 9822  ."......q.."..+.
	defb 071h,000h,01bh,022h,038h,039h,071h,000h,01dh,078h,079h,000h,04dh,000h,000h	; 9832  q.."89q..xy.M..

; ----------------------------------------------------------------------
; DATOS laberinto_del_nivel_8: Bloques; un cero y N son N ceros
;   0x9841..0x99bd  (380 bytes)
DATA_laberinto_del_nivel_8:
	defb 000h,051h,00ch,00dh,000h,01dh,00ch,0b8h,01ch,00dh,000h,01bh,00ch,0b8h,0bch,013h	; 9841  .Q..............
	defb 01ch,00dh,000h,019h,00ch,0b8h,01eh,02bh,01ch,01dh,01ch,00dh,000h,017h,00ch,0b8h	; 9851  .......+........
	defb 0bch,0bbh,02eh,013h,01eh,01dh,01ch,00dh,000h,015h,00ch,0b8h,0bdh,0bah,033h,02bh	; 9861  ..............3+
	defb 01ch,01dh,012h,013h,088h,00dh,000h,013h,00ch,0b8h,0bch,01dh,02eh,01dh,012h,013h	; 9871  ................
	defb 01eh,023h,021h,01dh,01bh,000h,012h,00ch,0b8h,0bdh,0bah,033h,02bh,01eh,07bh,088h	; 9881  .#!........3+.{.
	defb 01dh,01ch,02bh,012h,071h,000h,011h,00ch,0b8h,0bch,0bbh,02eh,01dh,012h,01dh,067h	; 9891  ..+.q..........g
	defb 001h,040h,01dh,01eh,023h,000h,003h,073h,000h,00dh,00ch,0b8h,0bdh,0bah,033h,02bh	; 98a1  .@..#..s......3+
	defb 01eh,02bh,012h,066h,013h,098h,012h,013h,01ch,00dh,000h,001h,00ch,05dh,00dh,000h	; 98b1  .+.f.........]..
	defb 00bh,00ch,0b8h,0bch,0bbh,02eh,01dh,012h,01dh,012h,071h,000h,001h,022h,091h,071h	; 98c1  ..........q..".q
	defb 022h,013h,01ch,063h,02bh,07fh,029h,074h,000h,009h,093h,02bh,01eh,0bah,033h,02bh	; 98d1  "..c+.)t...+..3+
	defb 01eh,02bh,012h,071h,000h,003h,07ch,000h,002h,022h,097h,064h,012h,01dh,012h,05dh	; 98e1  .+.q..|..".d...]
	defb 00dh,000h,008h,07eh,013h,094h,02eh,01dh,012h,01dh,012h,071h,000h,007h,00ch,096h	; 98f1  ...~.......q....
	defb 01eh,02bh,01eh,0bah,09ah,01ch,01ah,000h,008h,022h,050h,02bh,01eh,02bh,01eh,023h	; 9901  .+......."P+.+.#
	defb 000h,003h,073h,000h,003h,00ch,02bh,012h,01dh,012h,0bbh,049h,01dh,012h,070h,000h	; 9911  ..s...+....I..p.
	defb 009h,022h,027h,06fh,012h,013h,01ch,00dh,000h,001h,00ch,05dh,00dh,000h,001h,00ch	; 9921  ."'o.......]....
	defb 02bh,01eh,02bh,01eh,0bah,04ch,0bah,0b9h,071h,000h,00bh,022h,06bh,071h,022h,013h	; 9931  +.+..L..q.."kq".
	defb 01ch,063h,02bh,043h,01ch,063h,02bh,012h,01dh,012h,0bbh,049h,0bbh,0b9h,071h,000h	; 9941  .c+C.c+....I..q.
	defb 00dh,07ch,000h,002h,022h,097h,064h,01eh,042h,001h,064h,01eh,02bh,01eh,0bah,04ch	; 9951  .|..".d.B.d.+..L
	defb 0bah,0b9h,071h,000h,011h,00ch,096h,012h,013h,01eh,013h,099h,01dh,012h,0bbh,049h	; 9961  ..q............I
	defb 0bbh,0b9h,071h,000h,012h,03ch,01eh,023h,021h,01dh,01ch,02bh,01eh,0bah,04ch,0bah	; 9971  ..q..<.#!..+..L.
	defb 0b9h,071h,000h,013h,022h,013h,01ch,02bh,01eh,013h,012h,0bbh,049h,0bbh,0b9h,071h	; 9981  .q.."..+....I..q
	defb 000h,015h,022h,013h,01eh,01dh,01ch,0bah,04ch,0bah,0b9h,071h,000h,017h,022h,013h	; 9991  ..".....L..q..".
	defb 01eh,013h,049h,0bbh,0b9h,071h,000h,019h,022h,013h,01ch,0bah,0b9h,071h,000h,01bh	; 99a1  ..I..q.."....q..
	defb 022h,038h,039h,071h,000h,01dh,078h,079h,000h,04ch,000h,000h	; 99b1  "89q..xy.L..

; ----------------------------------------------------------------------
; DATOS laberinto_del_nivel_9: Bloques; un cero y N son N ceros
;   0x99bd..0x9add  (288 bytes)
DATA_laberinto_del_nivel_9:
	defb 000h,047h,00ch,00dh,000h,006h,00ch,00dh,000h,015h,00ch,02bh,09bh,00dh,000h,004h	; 99bd  .G.........+....
	defb 00ch,07bh,088h,00dh,000h,013h,00ch,02bh,09eh,09ch,09bh,00dh,000h,002h,00ch,07bh	; 99cd  .{.....+.......{
	defb 0c0h,0c0h,088h,00dh,000h,011h,00ch,0a5h,0a3h,09fh,09ch,09ch,09bh,00dh,00ch,07bh	; 99dd  ...............{
	defb 0c0h,0c2h,0c1h,0b7h,0b6h,00dh,000h,00fh,015h,0a5h,0a6h,0a4h,0a2h,0a1h,0a0h,09dh	; 99ed  ................
	defb 09bh,02bh,0c1h,0b7h,0c3h,0c3h,0bfh,0beh,029h,01ah,000h,00eh,07eh,0a7h,0a6h,0a8h	; 99fd  .+......)...~...
	defb 0a2h,0a2h,0a2h,0a2h,06fh,0c3h,0c3h,0c3h,0c3h,0aah,0c0h,0c0h,0ach,070h,000h,00fh	; 9a0d  ....o........p..
	defb 022h,0a7h,0a6h,0a3h,0a2h,0a2h,0a2h,012h,01dh,0c3h,0c3h,0c3h,0c1h,0c0h,0ach,071h	; 9a1d  "..............q
	defb 000h,011h,022h,0a7h,0a4h,0a2h,0a2h,012h,02bh,044h,001h,0c3h,0c3h,0bfh,0ach,071h	; 9a2d  ..".....+D.....q
	defb 000h,013h,022h,058h,0a2h,012h,02bh,044h,045h,01dh,043h,06fh,0abh,071h,000h,014h	; 9a3d  .."X..+DE.Co.q..
	defb 00ch,042h,047h,02bh,044h,045h,01dh,012h,042h,001h,045h,00dh,000h,013h,00ch,02bh	; 9a4d  .BG+DE..B.E....+
	defb 01eh,0b1h,0b2h,045h,01dh,012h,02bh,001h,040h,01dh,01ch,00dh,000h,011h,00ch,02bh	; 9a5d  ...E..+.@......+
	defb 012h,013h,01fh,0b3h,0b2h,040h,02bh,001h,043h,041h,012h,013h,01ch,00dh,000h,00fh	; 9a6d  .....@+.CA......
	defb 015h,02bh,065h,071h,022h,058h,045h,0b4h,0a9h,001h,065h,042h,065h,071h,022h,058h	; 9a7d  .+eq"XE...eBeq"X
	defb 01ch,01ah,000h,00eh,07eh,013h,045h,00dh,00ch,042h,01eh,042h,012h,013h,045h,01dh	; 9a8d  ....~.E..B.B..E.
	defb 045h,00dh,00ch,042h,012h,070h,000h,00fh,022h,013h,01ch,02bh,012h,01dh,012h,071h	; 9a9d  E..B.p.."..+...q
	defb 022h,013h,01eh,013h,01ch,02bh,012h,071h,000h,011h,022h,013h,01eh,02bh,012h,071h	; 9aad  "....+.q.."..+.q
	defb 000h,002h,022h,013h,01ch,01dh,012h,071h,000h,013h,022h,038h,039h,071h,000h,004h	; 9abd  .."....q.."89q..
	defb 022h,038h,039h,071h,000h,015h,078h,079h,000h,006h,078h,079h,000h,04fh,000h,000h	; 9acd  "89q..xy..xy.O..

; ----------------------------------------------------------------------
; DATOS fichas_de_los_niveles_7_a_9: 253 bytes cada una
;   0x9add..0x9dd4  (759 bytes)
DATA_fichas_de_los_niveles_7_a_9:
	defb 068h,018h,022h,097h,050h,001h,0c0h,001h,013h,001h,096h,096h,00fh,003h,0b8h,001h	; 9add  h.".P...........
	defb 058h,001h,000h,000h,002h,001h,050h,001h,0c0h,001h,000h,000h,002h,034h,040h,002h	; 9aed  X.....P......4@.
	defb 0b0h,002h,000h,000h,001h,0fah,050h,001h,0c0h,001h,032h,000h,000h,000h,002h,0c0h	; 9afd  ......P...2.....
	defb 001h,0d0h,001h,000h,000h,008h,001h,050h,001h,0c0h,001h,000h,000h,001h,044h,040h	; 9b0d  .......P......D@
	defb 002h,0b0h,002h,000h,000h,001h,0fah,050h,001h,0c0h,001h,032h,000h,000h,0ffh,001h	; 9b1d  .......P...2....
	defb 050h,001h,0c0h,001h,000h,000h,001h,038h,040h,002h,0b0h,002h,000h,000h,001h,03ah	; 9b2d  P......8@......:
	defb 050h,001h,0c0h,001h,000h,000h,001h,0fah,040h,002h,0b0h,002h,032h,000h,000h,000h	; 9b3d  P.......@...2...
	defb 002h,040h,002h,0b0h,002h,000h,000h,001h,00ch,050h,002h,060h,001h,000h,000h,001h	; 9b4d  .@.......P.`....
	defb 001h,040h,002h,0b0h,002h,000h,000h,001h,0fch,001h,040h,002h,0b0h,002h,000h,000h	; 9b5d  .@........@.....
	defb 001h,0f0h,000h,040h,002h,0b0h,002h,000h,000h,001h,032h,000h,001h,0c0h,002h,0d0h	; 9b6d  ...@......2.....
	defb 001h,0c8h,000h,000h,040h,002h,0b0h,002h,050h,001h,0c0h,001h,000h,018h,002h,008h	; 9b7d  ....@...P.......
	defb 001h,0b0h,002h,0a0h,001h,000h,000h,001h,050h,002h,0c0h,000h,000h,000h,000h,01dh	; 9b8d  ........P.......
	defb 0d0h,001h,0a0h,000h,000h,000h,000h,01dh,000h,000h,000h,000h,000h,000h,000h,01dh	; 9b9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,040h,002h,070h,002h,000h,000h,000h	; 9bad  .........@.p....
	defb 000h,040h,002h,030h,002h,000h,000h,000h,000h,050h,001h,0a0h,001h,000h,000h,000h	; 9bbd  .@.0.....P......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,050h,078h,0c8h,000h,038h,01ch,041h	; 9bcd  .........Px..8.A
	defb 098h,040h,002h,030h,001h,0d3h,000h,0ffh,064h,00fh,003h,040h,002h,050h,001h,000h	; 9bdd  .@.0....d..@.P..
	defb 000h,008h,001h,0c0h,001h,070h,001h,000h,000h,001h,001h,0e0h,002h,030h,002h,000h	; 9bed  .....p.......0..
	defb 000h,001h,001h,070h,002h,080h,001h,032h,000h,000h,000h,004h,0a0h,001h,0b0h,002h	; 9bfd  ...p...2........
	defb 000h,000h,002h,001h,0d0h,001h,060h,001h,000h,000h,001h,001h,060h,002h,030h,003h	; 9c0d  ......`.....`.0.
	defb 000h,000h,001h,0dch,070h,002h,080h,001h,000h,000h,000h,0ffh,004h,070h,002h,080h	; 9c1d  ....p........p..
	defb 001h,000h,000h,001h,00fh,060h,002h,030h,003h,000h,000h,001h,02dh,070h,002h,080h	; 9c2d  .....`.0....-p..
	defb 001h,000h,000h,001h,0c8h,060h,002h,030h,003h,032h,000h,000h,000h,000h,060h,002h	; 9c3d  .....`.0.2....`.
	defb 030h,003h,000h,000h,001h,011h,070h,002h,080h,001h,000h,000h,001h,078h,060h,002h	; 9c4d  0.....p......x`.
	defb 030h,003h,000h,000h,001h,0fch,000h,060h,002h,030h,003h,000h,000h,001h,0b4h,000h	; 9c5d  0......`.0......
	defb 070h,002h,080h,001h,000h,000h,001h,0f0h,000h,001h,010h,002h,000h,001h,0f4h,001h	; 9c6d  p...............
	defb 000h,060h,002h,030h,003h,070h,002h,080h,001h,000h,0b0h,001h,0e0h,000h,068h,002h	; 9c7d  .`.0.p........h.
	defb 098h,001h,000h,000h,002h,050h,002h,060h,002h,000h,000h,000h,01dh,070h,002h,0c0h	; 9c8d  .....P.`.....p..
	defb 000h,000h,000h,000h,01dh,000h,000h,000h,000h,000h,000h,000h,01dh,000h,000h,000h	; 9c9d  ................
	defb 000h,000h,000h,000h,000h,002h,030h,002h,000h,001h,000h,000h,000h,000h,030h,002h	; 9cad  ......0.......0.
	defb 0c0h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cbd  ................
	defb 000h,000h,000h,000h,000h,000h,014h,046h,0b4h,0d2h,030h,01ah,0bdh,099h,080h,001h	; 9ccd  .......F..0.....
	defb 0d0h,001h,0cbh,000h,064h,0fah,003h,004h,0a0h,001h,0b0h,001h,000h,000h,002h,001h	; 9cdd  ....d...........
	defb 0a0h,001h,0f0h,001h,000h,000h,008h,001h,050h,001h,0c0h,001h,000h,000h,004h,001h	; 9ced  ........P.......
	defb 050h,001h,000h,002h,000h,000h,001h,001h,002h,020h,001h,010h,001h,000h,000h,001h	; 9cfd  P........ ......
	defb 001h,0e0h,001h,010h,001h,000h,000h,001h,001h,000h,001h,050h,002h,000h,000h,001h	; 9d0d  ...........P....
	defb 0fah,000h,002h,050h,002h,032h,000h,000h,0ffh,002h,020h,002h,070h,001h,000h,000h	; 9d1d  ...P.2.... .p...
	defb 001h,001h,000h,001h,050h,002h,000h,000h,002h,028h,000h,002h,050h,002h,000h,000h	; 9d2d  ....P....(..P...
	defb 001h,0fah,000h,001h,050h,002h,032h,000h,000h,000h,003h,0f0h,002h,0e0h,000h,000h	; 9d3d  ....P.2.........
	defb 000h,004h,001h,050h,001h,0e0h,000h,000h,000h,008h,001h,000h,001h,050h,002h,000h	; 9d4d  ...P.........P..
	defb 000h,001h,017h,002h,000h,002h,050h,002h,000h,000h,001h,0c8h,000h,000h,001h,050h	; 9d5d  ......P........P
	defb 002h,000h,000h,001h,0c8h,000h,001h,070h,002h,0e0h,000h,058h,002h,000h,000h,001h	; 9d6d  .......p...X....
	defb 050h,002h,000h,002h,050h,002h,001h,040h,001h,0b0h,001h,0a8h,002h,058h,002h,000h	; 9d7d  P...P..@.....X..
	defb 000h,002h,048h,001h,008h,001h,000h,000h,000h,01dh,0e0h,001h,030h,001h,000h,000h	; 9d8d  ..H.........0...
	defb 000h,01dh,000h,000h,000h,000h,000h,000h,000h,01dh,000h,000h,000h,000h,000h,000h	; 9d9d  ................
	defb 000h,000h,002h,000h,001h,050h,001h,000h,000h,000h,000h,0d0h,001h,0e0h,001h,000h	; 9dad  .....P..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9dbd  ................
	defb 000h,000h,000h,014h,046h,078h,0aah	; 9dcd

; ======================================================================
; CODIGO 0x9dd4..0xa216  (1090 bytes)
; ======================================================================


empieza_la_musica:		; Sus tres voces
	call calla_la_musica		;9dd4   ; las tres voces, a nada
	xor a			;9dd7   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,0a6d2h		;9dd8   ; la partitura, primera voz
	call prepara_la_voz		;9ddb   ; borra la ficha de la voz A y le apunta la partitura DE
	ld a,001h		;9dde
	ld de,0a701h		;9de0   ; la partitura, segunda voz
	call prepara_la_voz		;9de3   ; borra la ficha de la voz A y le apunta la partitura DE
	ld a,002h		;9de6
	ld de,0a730h		;9de8   ; la partitura, tercera voz
	call prepara_la_voz		;9deb   ; borra la ficha de la voz A y le apunta la partitura DE
	ret			;9dee   ; fin de empieza_la_musica
calla_la_musica:		; Las tres voces, a nada
	di			;9def   ; sin interrupciones mientras: borra la ficha de la voz A y le apunta
	xor a			;9df0   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,00000h		;9df1
	call prepara_la_voz		;9df4   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;9df7
	call prepara_la_voz		;9df8   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;9dfb
	call prepara_la_voz		;9dfc   ; borra la ficha de la voz A y le apunta la partitura DE
	call toca_la_musica		;9dff   ; las tres voces, la envolvente del ruido y al PSG
	ei			;9e02   ; vuelven las interrupciones, y con ellas la musica
	ret			;9e03   ; fin de calla_la_musica
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;9e04   ; guarda A y banderas mientras llama a multiplica
	push de			;9e05   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;9e06
	call multiplica		;9e09   ; HL = A por DE
	ld de,0a301h		;9e0c   ; las fichas de las voces
	add hl,de			;9e0f   ; HL + las fichas de las voces
	push hl			;9e10   ; guarda HL: el bucle lo gasta
	xor a			;9e11   ; A a cero, y sin acarreo
	ld b,02eh		;9e12   ; 46 vueltas
prepara_la_voz_1:
	ld (hl),a			;9e14   ; lo guarda donde apunta HL
	inc hl			;9e15   ; HL al byte siguiente, para la proxima
	djnz prepara_la_voz_1		;9e16   ; repite desde 0x9E14, 46 vueltas
	pop hl			;9e18   ; HL otra vez, como en 0x9E10
	pop de			;9e19   ; DE otra vez, como en 0x9E05
	ld (hl),e			;9e1a
	inc hl			;9e1b   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9e1c
	inc hl			;9e1d   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;9e1e
	inc hl			;9e1f   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9e20
	pop af			;9e21   ; A y banderas otra vez, como en 0x9E04
	ret			;9e22   ; fin de prepara_la_voz
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;9e23   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld b,003h		;9e24
	xor a			;9e26   ; A a cero, y sin acarreo
	ld ix,0a301h		;9e27   ; las fichas de las voces
	ld de,0a2f6h		;9e2b   ; la copia de los registros del PSG
	ld hl,0a2feh		;9e2e   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;9e31   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push hl			;9e32   ; guarda HL mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push de			;9e33   ; guarda DE mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push bc			;9e34   ; guarda BC mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld (0a2f4h),a		;9e35   ; guarda que voz es
	ld a,(ix+004h)		;9e38   ; lo que queda de la nota
	or (ix+005h)		;9e3b   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;9e3e   ; no: un cuadro menos de esta nota
	xor a			;9e41   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;9e42   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;9e45   ; por donde va la partitura
	ld b,(ix+003h)		;9e48   ; por donde va, byte alto
	ld a,b			;9e4b   ; BC es cero? (por donde va, byte alto)
	or c			;9e4c   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;9e4d   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Una nota, o una orden si el byte pasa de 0x7F
	ld a,(bc)			;9e50
	cp 080h		;9e51   ; 0x80?
	jp c,es_una_nota		;9e53   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;9e56   ; A - 0x80
	ld hl,0a2d6h		;9e58   ; la rutina de cada orden, de 0x80 a 0x8E
	call elemento_de_la_tabla		;9e5b   ; HL, la palabra A de la tabla HL
	jp (hl)			;9e5e   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;9e5f   ; guarda A y banderas mientras llama a transporte_de_la_voz
	call transporte_de_la_voz		;9e60   ; HL, donde se guarda
	pop af			;9e63   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;9e64
	ld hl,0a216h		;9e65   ; el periodo del PSG para cada nota, 96
	call elemento_de_la_tabla		;9e68   ; HL, la palabra A de la tabla HL
	ld (ix+00ah),l		;9e6b   ; guarda el periodo
	ld (ix+00bh),h		;9e6e   ; guarda el periodo, byte alto
	inc bc			;9e71   ; BC, uno mas
empieza_la_nota:		; Enciende el canal y arranca las envolventes
	ld a,(ix+008h)		;9e72   ; si hay tono o ruido
	call mezcla_del_canal		;9e75   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;9e78   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;9e7b   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;9e7f   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;9e82   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;9e86   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Guarda por donde va y pone la duracion
	ld (ix+002h),c		;9e8a   ; guarda por donde va la partitura
	ld (ix+003h),b		;9e8d   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;9e90   ; la duracion de las notas
	ld h,(ix+007h)		;9e93   ; la duracion, byte alto
	ld (ix+004h),l		;9e96   ; guarda lo que queda de la nota
	ld (ix+005h),h		;9e99   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;9e9c   ; lo que queda de la nota
	ld h,(ix+005h)		;9e9f   ; lo que queda, byte alto
	dec hl			;9ea2   ; HL, al byte de antes
	ld (ix+004h),l		;9ea3   ; guarda lo que queda de la nota
	ld (ix+005h),h		;9ea6   ; guarda lo que queda, byte alto
	push ix		;9ea9   ; IX pasa a IY
	pop iy		;9eab   ; y ya esta en IY
	ld d,002h		;9ead
	ld c,000h		;9eaf
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;9eb1   ; espera del volumen
	or a			;9eb4   ; espera del volumen: es cero?
	jr z,paso_de_volumen_1		;9eb5   ; si: adelante, a 0x9EBE: escalones de volumen que quedan
	dec a			;9eb7   ; espera del volumen - 1
	ld (iy+00ch),a		;9eb8   ; guarda espera del volumen
	inc c			;9ebb
	jr paso_de_volumen_3		;9ebc   ; adelante, a 0x9EDF: bit 0 de que envolventes dan vueltas
paso_de_volumen_1:
	ld a,(iy+00eh)		;9ebe   ; escalones de volumen que quedan
	or a			;9ec1   ; escalones de volumen que quedan: es cero?
	jr z,paso_de_volumen_2		;9ec2   ; si: adelante, a 0x9EDA
	dec a			;9ec4   ; escalones de volumen que quedan - 1
	ld (iy+00eh),a		;9ec5   ; guarda escalones de volumen que quedan
	ld a,(ix+02ah)		;9ec8   ; lo que suma la envolvente al volumen
	add a,(iy+01bh)		;9ecb   ; lo que suma cada escalon de volumen
	ld (ix+02ah),a		;9ece   ; guarda lo que suma la envolvente al volumen
	ld a,(iy+020h)		;9ed1   ; cuadros por escalon de volumen
	ld (iy+00ch),a		;9ed4   ; guarda espera del volumen
	inc c			;9ed7
	jr paso_de_volumen_3		;9ed8   ; adelante, a 0x9EDF: bit 0 de que envolventes dan vueltas
paso_de_volumen_2:
	inc iy		;9eda   ; IY al byte siguiente
	dec d			;9edc
	jr nz,paso_de_volumen		;9edd   ; no: una de las dos partes de la envolvente de volumen
paso_de_volumen_3:
	ld a,c			;9edf
	or a			;9ee0   ; A es cero?
	jr nz,paso_de_volumen_4		;9ee1   ; no: adelante, a 0x9EEA: espera del tono
	bit 0,(ix+02dh)		;9ee3   ; bit 0 de que envolventes dan vueltas?
	call nz,arranca_el_volumen		;9ee7   ; carga las dos partes de la envolvente de volumen
paso_de_volumen_4:
	push ix		;9eea   ; IX pasa a IY
	pop iy		;9eec   ; y ya esta en IY
	ld d,003h		;9eee
	ld c,000h		;9ef0
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;9ef2   ; espera del tono
	or a			;9ef5   ; espera del tono: es cero?
	jr z,paso_de_tono_1		;9ef6   ; si: adelante, a 0x9EFF: escalones de tono que quedan
	dec a			;9ef8   ; espera del tono - 1
	ld (iy+010h),a		;9ef9   ; guarda espera del tono
	inc c			;9efc
	jr paso_de_tono_5		;9efd   ; adelante, a 0x9F4A: bit 1 de que envolventes dan vueltas
paso_de_tono_1:
	ld a,(iy+013h)		;9eff   ; escalones de tono que quedan
	or a			;9f02   ; escalones de tono que quedan: es cero?
	jr z,paso_de_tono_4		;9f03   ; si: adelante, a 0x9F45
	dec a			;9f05   ; escalones de tono que quedan - 1
	ld (iy+013h),a		;9f06   ; guarda escalones de tono que quedan
	ld a,(iy+01dh)		;9f09   ; lo que suma cada escalon de tono
	or a			;9f0c   ; lo que suma cada escalon de tono: es cero?
	jp p,paso_de_tono_2		;9f0d   ; segun el signo, adelante
	ld a,(iy+01dh)		;9f10   ; lo que suma cada escalon de tono
	cpl			;9f13
	inc a			;9f14   ; lo que suma cada escalon de tono + 1
	ld e,a			;9f15   ; lo que suma cada escalon de tono, a E
	ld a,(ix+02bh)		;9f16   ; lo que suma la envolvente al periodo
	sub e			;9f19   ; lo que suma la envolvente al periodo - lo que suma cada escalon de tono
	ld (ix+02bh),a		;9f1a   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;9f1d   ; lo que suma al periodo, byte alto
	sbc a,000h		;9f20   ; lo que suma al periodo, byte alto - 0, con el acarreo
	and 00fh		;9f22   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;9f24   ; guarda lo que suma al periodo, byte alto
	jr paso_de_tono_3		;9f27   ; adelante, a 0x9F3C: cuadros por escalon de tono
paso_de_tono_2:
	ld a,(ix+02bh)		;9f29   ; lo que suma la envolvente al periodo
	add a,(iy+01dh)		;9f2c   ; lo que suma cada escalon de tono
	ld (ix+02bh),a		;9f2f   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;9f32   ; lo que suma al periodo, byte alto
	adc a,000h		;9f35   ; lo que suma al periodo, byte alto + 0, con el acarreo
	and 00fh		;9f37   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;9f39   ; guarda lo que suma al periodo, byte alto
paso_de_tono_3:
	ld a,(iy+022h)		;9f3c   ; cuadros por escalon de tono
	ld (iy+010h),a		;9f3f   ; guarda espera del tono
	inc c			;9f42
	jr paso_de_tono_5		;9f43   ; adelante, a 0x9F4A: bit 1 de que envolventes dan vueltas
paso_de_tono_4:
	inc iy		;9f45   ; IY al byte siguiente
	dec d			;9f47
	jr nz,paso_de_tono		;9f48   ; no: una de las tres partes de la envolvente de tono
paso_de_tono_5:
	ld a,c			;9f4a
	or a			;9f4b   ; A es cero?
	jr nz,saca_la_voz		;9f4c   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;9f4e   ; bit 1 de que envolventes dan vueltas?
	call nz,arranca_el_tono		;9f52   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;9f55   ; BC otra vez: el volumen
	pop de			;9f56   ; DE otra vez: el volumen
	pop hl			;9f57   ; HL otra vez: el volumen
	ld a,(ix+009h)		;9f58   ; el volumen
	add a,(ix+02ah)		;9f5b   ; lo que suma la envolvente al volumen
	and 00fh		;9f5e   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;9f60   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;9f61   ; el periodo
	add a,(ix+02bh)		;9f64   ; lo que suma la envolvente al periodo
	ld (de),a			;9f67   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;9f68   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;9f69   ; el periodo, byte alto
	adc a,(ix+02ch)		;9f6c   ; lo que suma al periodo, byte alto
	ld (de),a			;9f6f   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;9f70   ; DE al byte siguiente, para la proxima
	push de			;9f71   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;9f72   ; 46: para sumarlo
	add ix,de		;9f75   ; IX, 46 mas: a lo que sigue
	pop de			;9f77   ; DE otra vez, como en 0x9F71
	pop af			;9f78   ; A y banderas otra vez, como en 0x9E31
	inc a			;9f79
	inc hl			;9f7a   ; HL al byte siguiente, para la proxima
	dec b			;9f7b
	jp nz,una_voz		;9f7c   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,0a38bh		;9f7f   ; las cuentas del ruido
	ld d,002h		;9f83
	ld c,000h		;9f85
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;9f87   ; espera del ruido
	or a			;9f8a   ; espera del ruido: es cero?
	jr z,envolvente_del_ruido_1		;9f8b   ; si: adelante, a 0x9F94: escalones del ruido que quedan
	dec a			;9f8d   ; espera del ruido - 1
	ld (iy+000h),a		;9f8e   ; guarda espera del ruido
	inc c			;9f91
	jr envolvente_del_ruido_3		;9f92   ; adelante, a 0x9FB5: que envolventes se repiten
envolvente_del_ruido_1:
	ld a,(iy+002h)		;9f94   ; escalones del ruido que quedan
	or a			;9f97   ; escalones del ruido que quedan: es cero?
	jr z,envolvente_del_ruido_2		;9f98   ; si: adelante, a 0x9FB0
	dec a			;9f9a   ; escalones del ruido que quedan - 1
	ld (iy+002h),a		;9f9b   ; guarda escalones del ruido que quedan
	ld a,(0a397h)		;9f9e   ; lo que suma su envolvente
	add a,(iy+006h)		;9fa1   ; lo que suma cada escalon de ruido
	ld (0a397h),a		;9fa4   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;9fa7   ; cuadros por escalon de ruido
	ld (iy+000h),a		;9faa   ; guarda espera del ruido
	inc c			;9fad
	jr envolvente_del_ruido_3		;9fae   ; adelante, a 0x9FB5: que envolventes se repiten
envolvente_del_ruido_2:
	inc iy		;9fb0   ; IY al byte siguiente
	dec d			;9fb2
	jr nz,envolvente_del_ruido		;9fb3   ; no: mueve el periodo del ruido
envolvente_del_ruido_3:
	ld a,c			;9fb5
	or a			;9fb6   ; A es cero?
	jr nz,envolvente_del_ruido_4		;9fb7   ; no: adelante, a 0x9FC1: el ruido de base
	ld a,(0a395h)		;9fb9   ; que envolventes se repiten
	bit 2,a		;9fbc   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;9fbe   ; carga las dos partes de la envolvente del ruido
envolvente_del_ruido_4:
	ld a,(0a396h)		;9fc1   ; el ruido de base
	ld e,a			;9fc4   ; el ruido de base, a E
	ld a,(0a397h)		;9fc5   ; lo que suma su envolvente
	add a,e			;9fc8   ; lo que suma su envolvente + el ruido de base
	ld (0a2fch),a		;9fc9   ; guarda el periodo del ruido
	call manda_al_psg		;9fcc   ; los once primeros registros, de la copia al PSG
	pop af			;9fcf   ; A y banderas otra vez, como en 0x9E23
	ret			;9fd0   ; fin de envolvente_del_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;9fd1   ; guarda IX: hace falta para otra cosa (cuadros por escalon de volumen)
	ld d,002h		;9fd3
arranca_el_volumen_1:
	ld a,(ix+020h)		;9fd5   ; cuadros por escalon de volumen
	ld (ix+00ch),a		;9fd8   ; guarda espera del volumen
	ld a,(ix+016h)		;9fdb   ; cuantos escalones de volumen
	ld (ix+00eh),a		;9fde   ; guarda escalones de volumen que quedan
	inc ix		;9fe1   ; IX al byte siguiente
	dec d			;9fe3
	jr nz,arranca_el_volumen_1		;9fe4   ; no: atras, a 0x9FD5: cuadros por escalon de volumen
	pop ix		;9fe6   ; IX otra vez, como en 0x9FD1
	ret			;9fe8   ; fin de arranca_el_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;9fe9
	push ix		;9feb   ; guarda IX: hace falta para otra cosa (cuadros por escalon de tono)
arranca_el_tono_1:
	ld a,(ix+022h)		;9fed   ; cuadros por escalon de tono
	ld (ix+010h),a		;9ff0   ; guarda espera del tono
	ld a,(ix+018h)		;9ff3   ; cuantos escalones de tono
	ld (ix+013h),a		;9ff6   ; guarda escalones de tono que quedan
	inc ix		;9ff9   ; IX al byte siguiente
	dec d			;9ffb
	jr nz,arranca_el_tono_1		;9ffc   ; no: atras, a 0x9FED: cuadros por escalon de tono
	pop ix		;9ffe   ; IX otra vez, como en 0x9FEB
	ret			;a000   ; fin de arranca_el_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;a001
	push iy		;a003   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,0a38bh		;a005   ; las cuentas del ruido
arranca_el_ruido_1:
	ld a,(iy+008h)		;a009   ; cuadros por escalon de ruido
	ld (iy+000h),a		;a00c   ; guarda espera del ruido
	ld a,(iy+004h)		;a00f   ; cuantos escalones de ruido
	ld (iy+002h),a		;a012   ; guarda escalones del ruido que quedan
	inc iy		;a015   ; IY al byte siguiente
	dec d			;a017
	jr nz,arranca_el_ruido_1		;a018   ; no: atras, a 0xA009: cuadros por escalon de ruido
	pop iy		;a01a   ; IY otra vez, como en 0xA003
	ret			;a01c   ; fin de arranca_el_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;a01d   ; BC, uno mas
	ld a,(bc)			;a01e
	ld (ix+009h),a		;a01f   ; guarda el volumen
	inc bc			;a022   ; BC, uno mas
	jp lee_la_partitura		;a023   ; una nota, o una orden si el byte pasa de 0x7F
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;a026   ; BC, uno mas
	ld a,(bc)			;a027
	ld de,(0a2f5h)		;a028   ; el tempo
	ld d,000h		;a02c
	call multiplica		;a02e   ; HL = A por DE
	ld (ix+006h),l		;a031   ; guarda la duracion de las notas
	ld (ix+007h),h		;a034   ; guarda la duracion, byte alto
	inc bc			;a037   ; BC, uno mas
	jp lee_la_partitura		;a038   ; una nota, o una orden si el byte pasa de 0x7F
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;a03b   ; BC, uno mas
	ld a,(bc)			;a03c
	and 009h		;a03d   ; A: solo los bits de 9
	ld (ix+008h),a		;a03f   ; guarda si hay tono o ruido
	inc bc			;a042   ; BC, uno mas
	jp lee_la_partitura		;a043   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin:		; Calla la voz
	push ix		;a046   ; IX pasa a HL
	pop hl			;a048   ; y ya esta en HL
	xor a			;a049   ; A a cero, y sin acarreo
	ld b,02eh		;a04a   ; 46 vueltas
orden_fin_1:
	ld (hl),a			;a04c   ; lo guarda donde apunta HL
	inc hl			;a04d   ; HL al byte siguiente, para la proxima
	djnz orden_fin_1		;a04e   ; repite desde 0xA04C, 46 vueltas: que voz es
	ld a,(0a2f4h)		;a050   ; que voz es
	ld hl,0a398h		;a053   ; que voz lleva el ruido
	xor (hl)			;a056   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;a057   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,0a38bh		;a05a   ; las cuentas del ruido
	ld de,0a38ch		;a05d   ; la espera del ruido, parte 2
	ld bc,0000ah		;a060   ; 10 bytes
	ld (hl),a			;a063   ; lo guarda en las cuentas del ruido
	ldir		;a064   ; copia las cuentas del ruido en: la espera del ruido, parte 2
	inc de			;a066   ; DE al byte siguiente de la espera del ruido, parte 2
	ld (de),a			;a067   ; lo guarda en la espera del ruido, parte 2
	jp saca_la_voz		;a068   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;a06b   ; BC, uno mas
	ld a,(bc)			;a06c
	push bc			;a06d   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;a06e
	call multiplica		;a071   ; HL = A por DE
	ld bc,00bb8h		;a074
	push hl			;a077   ; HL pasa a DE
	pop de			;a078   ; y ya esta en DE
	call divide		;a079   ; BC entre DE
	ld a,c			;a07c
	ld (0a2f5h),a		;a07d   ; guarda el tempo
	pop bc			;a080   ; BC otra vez, como en 0xA06D
	inc bc			;a081   ; BC, uno mas
	jp lee_la_partitura		;a082   ; una nota, o una orden si el byte pasa de 0x7F
orden_ruido:		; Fija el periodo del ruido
	inc bc			;a085   ; BC, uno mas
	ld a,(bc)			;a086
	push af			;a087   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;a088   ; A: solo los bits de 0x1F
	ld (0a396h),a		;a08a   ; guarda el ruido de base
	call arranca_el_ruido		;a08d   ; carga las dos partes de la envolvente del ruido
	pop af			;a090   ; A y banderas otra vez: salta
	inc bc			;a091   ; BC, uno mas
	or a			;a092   ; sin acarreo
	jp m,lee_la_partitura		;a093   ; salta: una nota, o una orden si el byte pasa de 0x7F
	jp empieza_la_nota		;a096   ; enciende el canal y arranca las envolventes
orden_silencio:		; Espera sin tocar
	inc bc			;a099   ; BC, uno mas
	jp deja_la_partitura		;a09a   ; guarda por donde va y pone la duracion
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;a09d   ; el principio de la partitura
	ld b,(ix+001h)		;a0a0   ; el principio, byte alto
	ld (ix+002h),c		;a0a3   ; guarda por donde va la partitura
	ld (ix+003h),b		;a0a6   ; guarda por donde va, byte alto
	jp lee_la_partitura		;a0a9   ; una nota, o una orden si el byte pasa de 0x7F
orden_ligadura:		; Suma varias duraciones
	inc bc			;a0ac   ; BC, uno mas
	ld a,(bc)			;a0ad
	inc bc			;a0ae   ; BC, uno mas
	ld de,00000h		;a0af
orden_ligadura_1:
	push af			;a0b2   ; guarda A y banderas mientras llama a multiplica
	ld a,(bc)			;a0b3
	push de			;a0b4   ; guarda DE mientras llama a multiplica
	ld de,(0a2f5h)		;a0b5   ; el tempo
	ld d,000h		;a0b9
	call multiplica		;a0bb   ; HL = A por DE
	pop de			;a0be   ; DE otra vez, como en 0xA0B4
	add hl,de			;a0bf   ; HL + DE
	ex de,hl			;a0c0   ; HL pasa a DE, y al reves
	inc bc			;a0c1   ; BC, uno mas
	pop af			;a0c2   ; A y banderas otra vez: la duracion de las notas
	dec a			;a0c3
	jr nz,orden_ligadura_1		;a0c4   ; no: atras, a 0xA0B2: el tempo
	ld (ix+006h),l		;a0c6   ; guarda la duracion de las notas
	ld (ix+007h),h		;a0c9   ; guarda la duracion, byte alto
	jp lee_la_partitura		;a0cc   ; una nota, o una orden si el byte pasa de 0x7F
orden_dan_vueltas:		; Marca que envolventes se repiten
	inc bc			;a0cf   ; BC, uno mas
	ld a,(bc)			;a0d0
	ld e,a			;a0d1
	or (ix+02dh)		;a0d2   ; que envolventes dan vueltas
	ld (ix+02dh),a		;a0d5   ; guarda que envolventes dan vueltas
	ld a,(0a395h)		;a0d8   ; que envolventes se repiten
	or e			;a0db   ; que envolventes se repiten, junto con E
	ld (0a395h),a		;a0dc   ; guarda que envolventes se repiten
	inc bc			;a0df   ; BC, uno mas
	jp lee_la_partitura		;a0e0   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;a0e3   ; BC, uno mas
	res 0,(ix+02dh)		;a0e4   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;a0e8   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;a0ec
	ld de,0000fh		;a0ed
	call multiplica		;a0f0   ; HL = A por DE
	ld de,0a3a2h		;a0f3   ; siete, de quince bytes
	add hl,de			;a0f6   ; HL + siete, de quince bytes
	push ix		;a0f7   ; guarda IX: hace falta para otra cosa (cuantos escalones de volumen)
	ld d,00fh		;a0f9
orden_instrumento_1:
	ld a,(hl)			;a0fb   ; lee el byte que toca: cuantos escalones de volumen
	ld (ix+016h),a		;a0fc   ; guarda cuantos escalones de volumen
	inc hl			;a0ff   ; HL al byte siguiente, para la proxima
	inc ix		;a100   ; IX al byte siguiente: espera del volumen, a cero
	dec d			;a102
	jp nz,orden_instrumento_1		;a103   ; no: atras, a 0xA0FB: cuantos escalones de volumen
	pop ix		;a106   ; IX otra vez: espera del volumen, a cero
	inc bc			;a108   ; BC, uno mas
	ld (ix+00ch),000h		;a109   ; espera del volumen, a cero
	ld (ix+00dh),000h		;a10d   ; espera del volumen, parte 2, a cero
	ld (ix+010h),000h		;a111   ; espera del tono, a cero
	ld (ix+011h),000h		;a115   ; espera del tono, parte 2, a cero
	ld (ix+012h),000h		;a119   ; espera del tono, parte 3, a cero
	ld (ix+02ah),000h		;a11d   ; lo que suma la envolvente al volumen, a cero
	ld (ix+02bh),000h		;a121   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;a125   ; lo que suma al periodo, byte alto, a cero
	jp lee_la_partitura		;a129   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;a12c   ; BC, uno mas
	ld a,(0a395h)		;a12d   ; que envolventes se repiten
	res 2,a		;a130   ; quita el bit 2 de que envolventes se repiten
	ld (0a395h),a		;a132   ; guarda que envolventes se repiten
	ld a,(bc)			;a135
	ld de,00006h		;a136
	call multiplica		;a139   ; HL = A por DE
	ld de,0a40bh		;a13c   ; dos, de seis bytes
	add hl,de			;a13f   ; HL + dos, de seis bytes
	ld iy,0a38bh		;a140   ; las cuentas del ruido
	ld (iy+000h),000h		;a144   ; espera del ruido, a cero
	ld (iy+001h),000h		;a148   ; espera del ruido, parte 2, a cero
	ld d,006h		;a14c
orden_instrumento_de_ruido_1:
	ld a,(hl)			;a14e   ; lee el byte que toca: cuantos escalones de ruido
	ld (iy+004h),a		;a14f   ; guarda cuantos escalones de ruido
	inc hl			;a152   ; HL al byte siguiente, para la proxima
	inc iy		;a153   ; IY al byte siguiente
	dec d			;a155
	jr nz,orden_instrumento_de_ruido_1		;a156   ; no: atras, a 0xA14E: cuantos escalones de ruido
	xor a			;a158   ; A a cero, para lo que suma su envolvente
	ld (0a397h),a		;a159   ; guarda lo que suma su envolvente
	inc bc			;a15c   ; BC, uno mas
	ld a,(0a2f4h)		;a15d   ; que voz es
	ld (0a398h),a		;a160   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;a163   ; una nota, o una orden si el byte pasa de 0x7F
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;a166   ; guarda DE: hace falta para otra cosa (que voz es)
	cpl			;a167
	ld e,a			;a168
	ld d,009h		;a169
	ld a,(0a2f4h)		;a16b   ; que voz es
mezcla_del_canal_1:
	dec a			;a16e   ; que voz es - 1
	jp m,mezcla_del_canal_2		;a16f   ; segun el signo, adelante
	scf			;a172   ; acarreo: mezcla_del_canal dice que no
	rl e		;a173   ; E: a la izquierda, con el acarreo
	sla d		;a175   ; D: x 2
	jr mezcla_del_canal_1		;a177   ; atras, a 0xA16E
mezcla_del_canal_2:
	ld a,(0a2fdh)		;a179   ; la mezcla de los canales
	or d			;a17c   ; la mezcla de los canales, junto con D
	and e			;a17d   ; la mezcla de los canales, solo lo comun con E
	ld (0a2fdh),a		;a17e   ; guarda la mezcla de los canales
	pop de			;a181   ; DE otra vez, como en 0xA166
	ret			;a182   ; fin de mezcla_del_canal
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(0a2f4h)		;a183   ; que voz es
	inc bc			;a186   ; BC, uno mas
	add a,a			;a187   ; x 2: que voz es
	ld l,a			;a188   ; que voz es + que voz es, a L
	ld h,000h		;a189
	ld a,(bc)			;a18b
	inc bc			;a18c   ; BC, uno mas
	ld de,0a399h		;a18d   ; por donde seguir en cada voz
	add hl,de			;a190   ; HL + por donde seguir en cada voz
	ld (hl),c			;a191   ; guarda C en por donde seguir en cada voz
	inc hl			;a192   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;a193   ; guarda B en por donde seguir en cada voz
	ld hl,0a417h		;a194   ; siete
	call elemento_de_la_tabla		;a197   ; HL, la palabra A de la tabla HL
	ld b,h			;a19a
	ld c,l			;a19b
	jp lee_la_partitura		;a19c   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(0a2f4h)		;a19f   ; que voz es
	add a,a			;a1a2   ; x 2: que voz es
	ld l,a			;a1a3   ; que voz es + que voz es, a L
	ld h,000h		;a1a4
	ld de,0a399h		;a1a6   ; por donde seguir en cada voz
	add hl,de			;a1a9   ; HL + por donde seguir en cada voz
	ld c,(hl)			;a1aa   ; C, byte bajo de la direccion leida
	inc hl			;a1ab   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;a1ac   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;a1ad   ; una nota, o una orden si el byte pasa de 0x7F
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;a1b0   ; BC, uno mas
	call transporte_de_la_voz		;a1b1   ; HL, donde se guarda
	ld a,(bc)			;a1b4
	inc bc			;a1b5   ; BC, uno mas
	ld (hl),a			;a1b6   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;a1b7   ; una nota, o una orden si el byte pasa de 0x7F
transporte_de_la_voz:		; HL, donde se guarda
	ld a,(0a2f4h)		;a1ba   ; que voz es
	ld l,a			;a1bd   ; que voz es, a L
	ld h,000h		;a1be
	ld de,0a39fh		;a1c0   ; el transporte de cada voz
	add hl,de			;a1c3   ; HL + el transporte de cada voz
	ret			;a1c4   ; fin de transporte_de_la_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;a1c5
	and a			;a1c8   ; mira si A es cero
	ret z			;a1c9   ; sale de multiplica si es cero
	push bc			;a1ca   ; guarda BC: el bucle lo gasta
	ld b,008h		;a1cb   ; 8 vueltas
multiplica_1:
	srl a		;a1cd   ; A: entre 2
	jr nc,multiplica_2		;a1cf   ; no: adelante, a 0xA1D2
	add hl,de			;a1d1   ; HL + DE
multiplica_2:
	sla e		;a1d2   ; E: x 2
	rl d		;a1d4   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;a1d6   ; repite desde 0xA1CD, 8 vueltas
	pop bc			;a1d8   ; BC otra vez, como en 0xA1CA
	ret			;a1d9   ; fin de multiplica
divide:		; BC entre DE
	push af			;a1da   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;a1db
	ld a,b			;a1de
	ld b,010h		;a1df   ; 16 vueltas
divide_1:
	rl c		;a1e1   ; C: a la izquierda, con el acarreo
	rla			;a1e3   ; A: a la izquierda, con el acarreo
	adc hl,hl		;a1e4   ; HL + HL
	sbc hl,de		;a1e6   ; HL - DE
	jr nc,divide_2		;a1e8   ; no: adelante, a 0xA1EB
	add hl,de			;a1ea   ; HL + DE
divide_2:
	ccf			;a1eb   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz divide_1		;a1ec   ; repite desde 0xA1E1, 16 vueltas
	rl c		;a1ee   ; C: a la izquierda, con el acarreo
	rla			;a1f0   ; A: a la izquierda, con el acarreo
	ld b,a			;a1f1
	pop af			;a1f2   ; A y banderas otra vez, como en 0xA1DA
	ret			;a1f3   ; fin de divide
elemento_de_la_tabla:		; HL, la palabra A de la tabla HL
	push af			;a1f4   ; guarda A y banderas: hace falta para otra cosa
	add a,a			;a1f5   ; de doble en doble, hasta por 2
	add a,l			;a1f6
	ld l,a			;a1f7
	jr nc,elemento_de_la_tabla_1		;a1f8   ; no: adelante, a 0xA1FB
	inc h			;a1fa
elemento_de_la_tabla_1:
	ld a,(hl)			;a1fb   ; lee el byte que toca
	inc hl			;a1fc   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;a1fd
	ld l,a			;a1fe
	pop af			;a1ff   ; A y banderas otra vez, como en 0xA1F4
	ret			;a200   ; fin de elemento_de_la_tabla
manda_al_psg:		; Los once primeros registros, de la copia al PSG
	ld hl,0a2f6h		;a201   ; la copia de los registros del PSG
	ld a,000h		;a204
	ld d,00bh		;a206
manda_al_psg_1:
	push af			;a208   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld c,(hl)			;a209   ; C, de la copia de los registros del PSG
	out (0a0h),a		;a20a   ; elige el registro del PSG
	ld a,c			;a20c   ; la copia de los registros del PSG, a A
	out (0a1h),a		;a20d   ; su valor
	pop af			;a20f   ; A y banderas otra vez, como en 0xA208
	inc a			;a210
	inc hl			;a211   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;a212
	jr nz,manda_al_psg_1		;a213   ; no: atras, a 0xA208: elige el registro del PSG
	ret			;a215   ; fin de manda_al_psg

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0xa216..0xa2d6  (192 bytes)
DATA_periodos:
	defb 05dh,00dh,09dh,00ch,0e7h,00bh,03ch,00bh,09bh,00ah,003h,00ah,073h,009h,0ebh,008h	; a216  ].....<.....s...
	defb 06bh,008h,0f2h,007h,080h,007h,014h,007h,0aeh,006h,04eh,006h,0f4h,005h,09eh,005h	; a226  k.........N.....
	defb 04dh,005h,001h,005h,0b9h,004h,075h,004h,035h,004h,0f9h,003h,0c0h,003h,08ah,003h	; a236  M.....u.5.......
	defb 057h,003h,027h,003h,0fah,002h,0cfh,002h,0a7h,002h,081h,002h,05dh,002h,03bh,002h	; a246  W.'.........].;.
	defb 01bh,002h,0fch,001h,0e0h,001h,0c5h,001h,0ach,001h,094h,001h,07dh,001h,068h,001h	; a256  ............}.h.
	defb 053h,001h,040h,001h,02eh,001h,01dh,001h,00dh,001h,0feh,000h,0f0h,000h,0e2h,000h	; a266  S.@.............
	defb 0d6h,000h,0cah,000h,0beh,000h,0b4h,000h,0aah,000h,0a0h,000h,097h,000h,08fh,000h	; a276  ................
	defb 087h,000h,07fh,000h,078h,000h,071h,000h,06bh,000h,065h,000h,05fh,000h,05ah,000h	; a286  ....x.q.k.e._.Z.
	defb 055h,000h,050h,000h,04ch,000h,047h,000h,043h,000h,040h,000h,03ch,000h,039h,000h	; a296  U.P.L.G.C.@.<.9.
	defb 035h,000h,032h,000h,030h,000h,02dh,000h,02ah,000h,028h,000h,026h,000h,024h,000h	; a2a6  5.2.0.-.*.(.&.$.
	defb 022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h,018h,000h,016h,000h	; a2b6  ". .............
	defb 015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h,00fh,000h,00eh,000h	; a2c6  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0xa2d6..0xa2f4  (30 bytes)
DATA_ordenes_de_la_musica:
	defb 01dh,0a0h,03bh,0a0h,09dh,0a0h,026h,0a0h,099h,0a0h,06bh,0a0h,0ach,0a0h,0e3h,0a0h	; a2d6  ..;...&...k.....
	defb 085h,0a0h,02ch,0a1h,0cfh,0a0h,046h,0a0h,083h,0a1h,09fh,0a1h,0b0h,0a1h	; a2e6  ..,...F.......

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz, el tempo, los registros del PSG y las
;   tres fichas de 46 bytes
;   0xa2f4..0xa3a2  (174 bytes)
DATA_estado_de_la_musica:
	defb 03ch,00bh,09bh,00ah,003h,00ah,073h,009h,0ebh,008h,06bh,008h,0f2h,007h,080h,007h	; a2f4  <.....s...k.....
	defb 014h,007h,0aeh,006h,04eh,006h,0f4h,005h,09eh,005h,04dh,005h,001h,005h,0b9h,004h	; a304  ....N.....M.....
	defb 075h,004h,035h,004h,0f9h,003h,0c0h,003h,08ah,003h,057h,003h,027h,003h,0fah,002h	; a314  u.5.......W.'...
	defb 0cfh,002h,0a7h,002h,081h,002h,05dh,002h,03bh,002h,01bh,002h,0fch,001h,0e0h,001h	; a324  ......].;.......
	defb 0c5h,001h,0ach,001h,094h,001h,07dh,001h,068h,001h,053h,001h,040h,001h,02eh,001h	; a334  ......}.h.S.@...
	defb 01dh,001h,00dh,001h,0feh,000h,0f0h,000h,0e2h,000h,0d6h,000h,0cah,000h,0beh,000h	; a344  ................
	defb 0b4h,000h,0aah,000h,0a0h,000h,097h,000h,08fh,000h,087h,000h,07fh,000h,078h,000h	; a354  ..............x.
	defb 071h,000h,06bh,000h,065h,000h,05fh,000h,05ah,000h,055h,000h,050h,000h,04ch,000h	; a364  q.k.e._.Z.U.P.L.
	defb 047h,000h,043h,000h,040h,000h,03ch,000h,039h,000h,035h,000h,032h,000h,030h,000h	; a374  G.C.@.<.9.5.2.0.
	defb 02dh,000h,02ah,000h,028h,000h,026h,000h,024h,000h,022h,000h,020h,000h,01eh,000h	; a384  -.*.(.&.$.". ...
	defb 01ch,000h,01bh,000h,019h,000h,018h,000h,016h,000h,015h,000h,014h,000h	; a394  ..............

; ----------------------------------------------------------------------
; DATOS instrumentos: Siete, de quince bytes
;   0xa3a2..0xa40b  (105 bytes)
DATA_instrumentos:
	defb 007h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah	; a3a2  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,003h,000h,000h,000h,000h,003h,00ah	; a3b2  ................
	defb 000h,000h,000h,0feh,0ffh,000h,000h,000h,001h,002h,000h,000h,000h,001h,001h,000h	; a3c2  ................
	defb 000h,000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h	; a3d2  ................
	defb 000h,004h,0fch,003h,0fdh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; a3e2  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h,002h,001h,000h,000h,000h,0feh	; a3f2  ................
	defb 001h,000h,000h,000h,002h,001h,000h,000h,000h	; a402  .........

; ----------------------------------------------------------------------
; DATOS ruidos: Dos, de seis bytes
;   0xa40b..0xa417  (12 bytes)
DATA_ruidos:
	defb 00ah,000h,000h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h	; a40b  ............

; ----------------------------------------------------------------------
; DATOS donde_empieza_cada_frase: Siete; las demas entradas llevan a la
;   primera voz
;   0xa417..0xa441  (42 bytes)
DATA_donde_empieza_cada_frase:
	defb 041h,0a4h,06ah,0a4h,093h,0a4h,0dch,0a4h,025h,0a5h,0a0h,0a5h,009h,0a6h,0d2h,0a6h	; a417  A.j.....%.......
	defb 0d2h,0a6h,0d2h,0a6h,0d2h,0a6h,0d2h,0a6h,0d2h,0a6h,0d2h,0a6h,0d2h,0a6h,0d2h,0a6h	; a427  ................
	defb 0d2h,0a6h,0d2h,0a6h,0d2h,0a6h,0d2h,0a6h,0d2h,0a6h	; a437  ..........

; ----------------------------------------------------------------------
; DATOS frases_de_la_musica: Las siete
;   0xa441..0xa6d2  (657 bytes)
DATA_frases_de_la_musica:
	defb 087h,001h,081h,001h,080h,006h,083h,00ch,024h,026h,027h,026h,024h,026h,027h,024h	; a441  ........$&'&$&'$
	defb 029h,02bh,02ch,02bh,029h,02bh,02ch,029h,023h,024h,026h,024h,023h,024h,026h,023h	; a451  )+,+)+,)#$&$#$&#
	defb 024h,026h,027h,024h,026h,027h,029h,026h,08dh,087h,001h,081h,001h,080h,006h,083h	; a461  $&'$&')&........
	defb 00ch,033h,032h,030h,032h,033h,032h,030h,033h,038h,037h,035h,037h,038h,037h,035h	; a471  .320232038757875
	defb 038h,032h,030h,02fh,030h,032h,030h,02fh,032h,033h,032h,030h,033h,035h,033h,032h	; a481  820/020/23203532
	defb 035h,08dh,087h,006h,081h,001h,080h,007h,083h,006h,01fh,024h,027h,02bh,030h,033h	; a491  5..........$'+03
	defb 037h,03ch,037h,033h,030h,02bh,027h,024h,01fh,01bh,01dh,024h,029h,02bh,030h,035h	; a4a1  7<730+'$...$)+05
	defb 038h,03ch,038h,035h,030h,02bh,029h,024h,01dh,018h,01fh,023h,026h,02bh,02fh,032h	; a4b1  8<850+)$...#&+/2
	defb 037h,03bh,037h,032h,02fh,02bh,026h,023h,01fh,01ah,01fh,024h,027h,02bh,030h,033h	; a4c1  7;72/+&#...$'+03
	defb 037h,03ch,01dh,020h,023h,026h,029h,02ch,02fh,032h,08dh,087h,001h,081h,001h,080h	; a4d1  7<. #&),/2......
	defb 006h,083h,006h,02bh,024h,02bh,024h,02bh,024h,02bh,024h,02bh,024h,02bh,024h,02bh	; a4e1  ...+$+$+$+$+$+$+
	defb 024h,02bh,024h,02bh,024h,02bh,024h,02bh,024h,02bh,024h,029h,023h,029h,023h,029h	; a4f1  $+$+$+$+$+$)#)#)
	defb 023h,029h,023h,02ch,026h,02ch,026h,02ch,026h,02ch,026h,02bh,027h,02bh,027h,02bh	; a501  #)#,&,&,&,&+'+'+
	defb 027h,02bh,027h,029h,026h,029h,026h,029h,026h,029h,026h,02bh,024h,02bh,024h,02bh	; a511  '+')&)&)&)&+$+$+
	defb 024h,02bh,024h,08dh,087h,001h,081h,001h,080h,007h,083h,00ch,030h,03ch,083h,006h	; a521  $+$.........0<..
	defb 038h,083h,00ch,037h,083h,006h,033h,032h,083h,00ch,030h,083h,006h,02fh,083h,018h	; a531  8..7..32..0../..
	defb 030h,083h,003h,033h,032h,030h,032h,033h,032h,030h,032h,033h,032h,030h,032h,033h	; a541  0..3202320232023
	defb 032h,030h,032h,083h,006h,033h,083h,00ch,032h,083h,006h,031h,083h,00ch,032h,033h	; a551  202..3..2..1..23
	defb 083h,003h,035h,037h,038h,037h,035h,037h,038h,037h,035h,037h,038h,037h,035h,037h	; a561  ..57875787578757
	defb 038h,037h,033h,035h,037h,035h,033h,035h,037h,035h,033h,035h,037h,035h,033h,035h	; a571  8735753575357535
	defb 037h,035h,032h,033h,035h,033h,032h,033h,035h,033h,032h,033h,035h,033h,032h,033h	; a581  7523532353235323
	defb 035h,033h,083h,006h,032h,083h,00ch,030h,083h,006h,02fh,083h,018h,030h,08dh,087h	; a591  53..2..0../..0..
	defb 001h,081h,001h,080h,006h,083h,006h,02bh,024h,02bh,024h,02bh,024h,02bh,024h,02bh	; a5a1  .......+$+$+$+$+
	defb 024h,02bh,024h,026h,01fh,026h,01fh,026h,01fh,026h,01fh,026h,01fh,026h,01fh,030h	; a5b1  $+$&.&.&.&.&.&.0
	defb 029h,030h,029h,030h,029h,030h,029h,030h,029h,030h,029h,026h,01fh,026h,01fh,026h	; a5c1  )0)0)0)0)0)&.&.&
	defb 01fh,026h,01fh,028h,01fh,029h,01fh,02bh,024h,028h,024h,02bh,024h,028h,024h,02bh	; a5d1  .&.(.).+$($+$($+
	defb 024h,028h,024h,026h,01fh,023h,01fh,026h,01fh,023h,01fh,026h,01fh,023h,01fh,030h	; a5e1  $($&.#.&.#.&.#.0
	defb 029h,02dh,029h,030h,029h,02dh,029h,030h,029h,02dh,029h,026h,01fh,023h,01fh,028h	; a5f1  )-)0)-)0)-)&.#.(
	defb 01fh,024h,01fh,029h,01fh,026h,01fh,08dh,087h,001h,081h,001h,080h,007h,083h,003h	; a601  .$.).&..........
	defb 03ch,03bh,039h,03bh,039h,037h,039h,037h,035h,037h,035h,034h,035h,034h,032h,034h	; a611  <;9;979757545424
	defb 032h,030h,032h,030h,02fh,030h,02fh,02dh,02bh,02dh,02fh,02dh,02fh,030h,02fh,030h	; a621  2020/0/-+-/-/0/0
	defb 032h,030h,032h,034h,032h,034h,035h,034h,035h,037h,035h,037h,039h,037h,039h,03bh	; a631  202424545757979;
	defb 048h,045h,047h,043h,045h,041h,043h,040h,041h,03eh,040h,03ch,03eh,03bh,03ch,039h	; a641  HEGCEAC@A>@<>;<9
	defb 032h,037h,039h,035h,037h,034h,035h,032h,02bh,02dh,02fh,02dh,02fh,030h,02fh,030h	; a651  27957452+-/-/0/0
	defb 032h,030h,032h,034h,032h,034h,035h,034h,035h,037h,035h,037h,039h,037h,039h,03bh	; a661  202424545757979;
	defb 03ch,034h,037h,030h,03ch,034h,037h,030h,03ch,034h,037h,030h,03ch,034h,037h,030h	; a671  <470<470<470<470
	defb 03ch,03bh,039h,037h,035h,034h,032h,030h,037h,02fh,032h,02bh,037h,02fh,032h,02bh	; a681  <;9754207/2+7/2+
	defb 037h,02fh,032h,02bh,037h,02fh,032h,02bh,037h,035h,034h,032h,030h,02fh,02dh,02bh	; a691  7/2+7/2+75420/-+
	defb 041h,039h,03ch,035h,041h,039h,03ch,035h,041h,039h,03ch,035h,041h,039h,03ch,035h	; a6a1  A9<5A9<5A9<5A9<5
	defb 041h,040h,03eh,03ch,03bh,039h,037h,035h,037h,02fh,032h,02bh,037h,02fh,032h,02bh	; a6b1  A@><;9757/2+7/2+
	defb 037h,02fh,032h,02bh,037h,02fh,032h,02bh,037h,035h,034h,032h,030h,02fh,02dh,02bh	; a6c1  7/2+7/2+75420/-+
	defb 08dh	; a6d1

; ----------------------------------------------------------------------
; DATOS musica_voz_1: La partitura, primera voz
;   0xa6d2..0xa701  (47 bytes)
DATA_musica_voz_1:
	defb 085h,064h,08eh,000h,08ch,000h,08ch,000h,08ch,000h,08ch,003h,08ch,003h,08eh,001h	; a6d2  .d..............
	defb 08ch,003h,08ch,003h,08eh,000h,08ch,000h,08ch,000h,08ch,000h,08ch,003h,08ch,003h	; a6e2  ................
	defb 08eh,001h,08ch,003h,08ch,003h,08eh,000h,08ch,005h,08ch,005h,08ch,005h,082h	; a6f2  ...............

; ----------------------------------------------------------------------
; DATOS musica_voz_2: La partitura, segunda voz
;   0xa701..0xa730  (47 bytes)
DATA_musica_voz_2:
	defb 085h,064h,08eh,000h,08ch,001h,08ch,001h,08ch,001h,08ch,004h,08ch,004h,08eh,001h	; a701  .d..............
	defb 08ch,004h,08ch,004h,08eh,000h,08ch,001h,08ch,001h,08ch,001h,08ch,004h,08ch,004h	; a711  ................
	defb 08eh,001h,08ch,004h,08ch,004h,08eh,000h,08ch,006h,08ch,006h,08ch,006h,082h	; a721  ...............

; ----------------------------------------------------------------------
; DATOS musica_voz_3: La partitura, tercera voz
;   0xa730..0xa777  (71 bytes)
DATA_musica_voz_3:
	defb 085h,064h,08eh,000h,08ch,002h,08eh,00ch,08ch,002h,08eh,018h,08ch,002h,08eh,00ch	; a730  .d..............
	defb 08ch,003h,08eh,018h,08ch,003h,08eh,00dh,08ch,003h,08eh,019h,08ch,003h,08eh,000h	; a740  ................
	defb 08ch,002h,08eh,00ch,08ch,002h,08eh,018h,08ch,002h,08eh,00ch,08ch,003h,08eh,018h	; a750  ................
	defb 08ch,003h,08eh,00dh,08ch,003h,08eh,019h,08ch,003h,08eh,00ch,08ch,006h,08eh,018h	; a760  ................
	defb 08ch,006h,08eh,024h,08ch,006h,082h	; a770

; ======================================================================
; CODIGO 0xa777..0xa790  (25 bytes)
; ======================================================================


mira_la_v:		; Quita y pone la musica
	ld a,0f5h		;a777   ; la fila de la V
	out (0aah),a		;a779   ; que fila del teclado
	in a,(0a9h)		;a77b   ; la fila del teclado
	and 008h		;a77d   ; su tecla
	ret nz			;a77f   ; sale de mira_la_v si no es cero: su tecla
	ld hl,0a790h		;a780   ; si la musica esta quitada
	call espera_que_suelte		;a783   ; todo
	ld a,001h		;a786   ; 1, para entre 0 y 1
	xor (hl)			;a788   ; 1, para entre 0 y 1, comparado, bit a bit, con .
	ld (hl),a			;a789   ; entre 0 y 1
	jp nz,calla_la_musica		;a78a   ; no: las tres voces, a nada
	jp empieza_la_musica		;a78d   ; sus tres voces

; ----------------------------------------------------------------------
; DATOS var_A790: Si la musica esta quitada
;   0xa790..0xa791  (1 bytes)
DATA_var_A790:
	defb 000h	; a790

; ======================================================================
; CODIGO 0xa791..0xa7b0  (31 bytes)
; ======================================================================


suena_lo_pedido:		; Un sonido por su numero
	ld hl,0a7ddh		;a791   ; el sonido pedido
	ld a,(hl)			;a794   ; lee el sonido pedido
	cp 0ffh		;a795   ; 0xFF: ninguno
	jr z,suena_lo_pedido_1		;a797   ; si: adelante, a 0xA7AF: los bytes girados
	ld (hl),0ffh		;a799   ; 0xFF, en el sonido pedido
	ld hl,0a7b0h		;a79b   ; quince
	ld b,a			;a79e   ; el sonido pedido, a B
	add a,a			;a79f   ; x 2: el sonido pedido
	add a,b			;a7a0   ; y se le suma B, para llegar al sitio
	add a,l			;a7a1   ; y se le suma L, para llegar al sitio
	ld l,a			;a7a2   ; sigue la cuenta del sitio en la tabla
	ld a,h			;a7a3
	adc a,000h		;a7a4   ; A + 0, con el acarreo
	ld h,a			;a7a6
	ld a,(hl)			;a7a7   ; lee el byte que toca
	inc hl			;a7a8   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;a7a9   ; E, byte bajo: borra la ficha de la voz A y le apunta
	inc hl			;a7aa   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;a7ab   ; D, byte alto: borra la ficha de la voz A y le apunta
	call prepara_la_voz		;a7ac   ; borra la ficha de la voz A y le apunta la partitura DE
suena_lo_pedido_1:
	ret			;a7af   ; fin de suena_lo_pedido

; ----------------------------------------------------------------------
; DATOS sonidos: Quince: la voz y la partitura
;   0xa7b0..0xa7dd  (45 bytes)
DATA_sonidos:
	defb 000h,046h,0a8h,000h,0c1h,0a8h,000h,02bh,0a8h,000h,009h,0a8h,000h,0cfh,0a8h,000h	; a7b0  .F.....+........
	defb 0efh,0a7h,000h,0a3h,0a8h,000h,009h,0a8h,000h,0fch,0a7h,000h,075h,0a8h,000h,0deh	; a7c0  ............u...
	defb 0a7h,000h,054h,0a8h,000h,01ah,0a8h,000h,0d2h,0a6h,000h,086h,0a8h	; a7d0  ..T..........

; ----------------------------------------------------------------------
; DATOS var_A7DD: El sonido pedido
;   0xa7dd..0xa7de  (1 bytes)
DATA_var_A7DD:
	defb 0ffh	; a7dd

; ----------------------------------------------------------------------
; DATOS partituras_de_los_sonidos: Partituras de los sonidos
;   0xa7de..0xa8de  (256 bytes)
DATA_partituras_de_los_sonidos:
	defb 085h,064h,081h,009h,087h,000h,080h,00fh,083h,001h,019h,081h,001h,083h,001h,028h	; a7de  .d.............(
	defb 08bh,085h,064h,083h,002h,081h,008h,080h,00fh,089h,000h,088h,05ah,08bh,085h,064h	; a7ee  ..d.........Z..d
	defb 083h,006h,081h,008h,080h,00fh,089h,000h,088h,03ch,08bh,085h,064h,081h,009h,087h	; a7fe  .........<..d...
	defb 000h,080h,00fh,083h,001h,019h,081h,001h,083h,001h,00ah,08bh,085h,064h,081h,009h	; a80e  .............d..
	defb 087h,000h,080h,00fh,083h,001h,019h,081h,001h,083h,001h,032h,08bh,085h,064h,083h	; a81e  ...........2..d.
	defb 001h,081h,008h,080h,00fh,088h,019h,083h,00ah,080h,00ah,087h,000h,088h,01fh,081h	; a82e  ................
	defb 001h,080h,007h,087h,00ch,083h,002h,08bh,08eh,000h,085h,064h,083h,004h,081h,001h	; a83e  ...........d....
	defb 080h,00fh,087h,00eh,032h,08bh,085h,064h,081h,009h,087h,000h,080h,00fh,083h,001h	; a84e  ....2..d........
	defb 019h,081h,001h,083h,002h,014h,08bh,085h,064h,08eh,000h,08ch,00bh,08bh,085h,064h	; a85e  ........d......d
	defb 08eh,000h,08ch,000h,08ch,00ch,08bh,085h,064h,081h,009h,087h,000h,080h,00fh,083h	; a86e  ........d.......
	defb 001h,029h,081h,001h,083h,001h,02eh,08bh,085h,064h,081h,001h,080h,00dh,087h,000h	; a87e  .).......d......
	defb 083h,004h,08eh,00ch,00ch,013h,018h,010h,000h,007h,00ch,010h,000h,00ch,013h,007h	; a88e  ................
	defb 000h,007h,00ch,084h,08bh,085h,064h,081h,001h,087h,00ch,083h,00ah,080h,002h,03ch	; a89e  ......d........<
	defb 081h,001h,080h,009h,087h,00ch,083h,004h,030h,030h,028h,034h,083h,007h,030h,083h	; a8ae  ........00(4..0.
	defb 005h,02ch,08bh,085h,064h,083h,001h,081h,001h,080h,00ah,087h,001h,032h,03ch,046h	; a8be  .,..d........2<F
	defb 08bh,08eh,000h,085h,064h,083h,004h,081h,001h,080h,00fh,087h,00eh,01eh,028h,08bh	; a8ce  ....d.........(.

; ======================================================================
; CODIGO 0xa8de..0xa8ef  (17 bytes)
; ======================================================================


tabla_de_bytes_girados:		; 256, en 0xCA00
	ld hl,0ca00h		;a8de   ; los bytes girados
tabla_de_bytes_girados_1:
	ld c,l			;a8e1   ; los bytes girados, byte bajo, a C
	ld b,008h		;a8e2   ; 8 vueltas
tabla_de_bytes_girados_2:
	rr c		;a8e4   ; los bytes girados, byte bajo: a la derecha, con el acarreo
	rl a		;a8e6   ; A: a la izquierda, con el acarreo
	djnz tabla_de_bytes_girados_2		;a8e8   ; repite desde 0xA8E4, 8 vueltas
	ld (hl),a			;a8ea   ; lo guarda en los bytes girados
	inc l			;a8eb   ; los bytes girados, byte bajo + 1
	jr nz,tabla_de_bytes_girados_1		;a8ec   ; no: atras, a 0xA8E1: 8 vueltas
	ret			;a8ee   ; fin de tabla_de_bytes_girados

; ----------------------------------------------------------------------
; DATOS marco: 1.777 parejas: cuantos y que byte, columna a columna
;   0xa8ef..0xb6d1  (3554 bytes)
DATA_marco:
	defb 067h,001h,03eh,001h,03ch,001h,0e6h,001h,0ffh,018h,067h,001h,03ch,001h,07ch,001h	; a8ef  g.>.<.....g.<.|.
	defb 0e6h,001h,05dh,001h,0a4h,001h,000h,002h,0ffh,018h,000h,002h,025h,001h,0bah,001h	; a8ff  ..].........%...
	defb 0dfh,001h,06bh,001h,097h,001h,06ah,001h,000h,018h,056h,001h,0e9h,001h,0d6h,001h	; a90f  ..k...j...V.....
	defb 0fbh,001h,0deh,001h,05fh,001h,0cbh,001h,0fah,001h,000h,018h,05fh,001h,0d3h,001h	; a91f  ...._......._...
	defb 0fah,001h,07bh,001h,0cah,001h,04dh,001h,0d2h,001h,012h,001h,000h,018h,048h,001h	; a92f  ..{...M.......H.
	defb 04bh,001h,0b2h,001h,053h,001h,05ah,001h,0d4h,001h,01bh,001h,04ah,001h,000h,018h	; a93f  K...S.Z.....J...
	defb 052h,001h,0d8h,001h,02bh,001h,05ah,001h,015h,001h,052h,001h,005h,001h,028h,001h	; a94f  R...+.Z...R...(.
	defb 000h,018h,014h,001h,0a0h,001h,04ah,001h,0a8h,001h,0c2h,001h,008h,002h,012h,001h	; a95f  ......J.........
	defb 000h,018h,048h,001h,010h,002h,043h,001h,0ffh,00ah,0c3h,003h,083h,001h,081h,001h	; a96f  ..H...C.........
	defb 0ffh,001h,0c3h,005h,0ffh,00bh,06ah,001h,058h,001h,030h,001h,084h,001h,0ffh,018h	; a97f  ......j.X.0.....
	defb 021h,001h,00ch,001h,01ah,001h,056h,001h,0d6h,001h,0bdh,001h,021h,001h,00ah,001h	; a98f  !.....V.....!...
	defb 000h,018h,050h,001h,084h,001h,0bdh,001h,06bh,001h,07fh,001h,0fch,001h,07fh,001h	; a99f  ..P.....k.......
	defb 0feh,001h,000h,018h,07fh,001h,0feh,001h,03fh,001h,0feh,001h,05bh,001h,065h,001h	; a9af  ........?...[.e.
	defb 0feh,001h,05ah,001h,000h,018h,05ah,001h,07fh,001h,0a6h,001h,0dah,001h,0ffh,001h	; a9bf  ..Z...Z.........
	defb 0cfh,001h,0fdh,001h,0aah,001h,000h,018h,055h,001h,0bfh,001h,0f3h,001h,0ffh,004h	; a9cf  ........U.......
	defb 0feh,001h,000h,018h,07fh,001h,0ffh,003h,0d6h,001h,0a8h,001h,000h,001h,05ah,001h	; a9df  ..............Z.
	defb 000h,018h,05ah,001h,000h,001h,015h,001h,06bh,001h,046h,001h,054h,001h,018h,001h	; a9ef  ..Z.....k.F.T...
	defb 066h,001h,0ffh,006h,089h,005h,0ffh,001h,089h,005h,0ffh,007h,066h,001h,018h,001h	; a9ff  f...........f...
	defb 02ah,001h,062h,001h,0d7h,001h,03ch,001h,079h,001h,0ceh,001h,0ffh,018h,073h,001h	; aa0f  *.b...<.y.....s.
	defb 09eh,001h,03ch,001h,0ebh,001h,0d2h,001h,059h,001h,015h,001h,002h,001h,000h,018h	; aa1f  ..<.....Y.......
	defb 040h,001h,0a8h,001h,09ah,001h,04bh,001h,0d2h,001h,0b4h,001h,028h,001h,082h,001h	; aa2f  @.....K.....(...
	defb 000h,018h,041h,001h,014h,001h,02dh,001h,04bh,001h,076h,001h,0fdh,001h,0d2h,001h	; aa3f  ..A...-.K.v.....
	defb 0dah,001h,000h,018h,05bh,001h,04bh,001h,0bfh,001h,06eh,001h,0dbh,001h,0fdh,001h	; aa4f  ....[.K...n.....
	defb 0a9h,001h,05eh,001h,000h,018h,07ah,001h,095h,001h,0bfh,001h,0dbh,001h,0ffh,001h	; aa5f  ..^...z.........
	defb 0feh,001h,0edh,001h,0d6h,001h,000h,018h,06bh,001h,0b7h,001h,07fh,001h,0ffh,001h	; aa6f  ........k.......
	defb 0dah,001h,0ceh,001h,028h,001h,09ah,001h,000h,018h,059h,001h,014h,001h,073h,001h	; aa7f  ....(.....Y...s.
	defb 05bh,001h,05eh,001h,09ch,001h,03ch,001h,047h,001h,0ffh,006h,01fh,002h,019h,001h	; aa8f  [.^...<.G.......
	defb 0c9h,001h,0cfh,001h,0ffh,001h,011h,005h,0ffh,007h,0e2h,001h,03ch,001h,039h,001h	; aa9f  ............<.9.
	defb 07ah,001h,06fh,001h,0beh,001h,0fdh,001h,0efh,001h,0ffh,018h,0f7h,001h,0bfh,001h	; aaaf  z.o.............
	defb 07dh,001h,0f6h,001h,0ffh,001h,0fbh,001h,09bh,001h,0beh,001h,000h,018h,07dh,001h	; aabf  }.............}.
	defb 0d9h,001h,0dfh,001h,0ffh,001h,056h,001h,0e2h,001h,044h,001h,08ah,001h,000h,018h	; aacf  ......V...D.....
	defb 051h,001h,022h,001h,047h,001h,06ah,001h,0dbh,001h,06dh,001h,0f5h,001h,05ah,001h	; aadf  Q.".G.j...m...Z.
	defb 000h,018h,05ah,001h,0afh,001h,0b6h,001h,0dbh,001h,0ffh,002h,0dbh,001h,0beh,001h	; aaef  ..Z.............
	defb 000h,018h,07dh,001h,0dbh,001h,0ffh,002h,0f7h,001h,055h,001h,050h,001h,0a2h,001h	; aaff  ..}.......U.P...
	defb 000h,018h,045h,001h,00ah,001h,0aah,001h,0efh,001h,0deh,001h,0adh,001h,04dh,001h	; ab0f  ..E...........M.
	defb 0fah,001h,000h,018h,05fh,001h,0b2h,001h,0b5h,001h,07bh,001h,0deh,001h,0d4h,001h	; ab1f  ...._.....{.....
	defb 018h,001h,065h,001h,0ffh,006h,083h,001h,01fh,001h,019h,001h,0c3h,002h,0ffh,001h	; ab2f  ..e.............
	defb 009h,005h,0ffh,007h,0a6h,001h,018h,001h,02bh,001h,07bh,001h,0efh,001h,03ch,001h	; ab3f  ........+.{...<.
	defb 079h,001h,0cdh,001h,0ffh,018h,0b3h,001h,09eh,001h,03ch,001h,0f7h,001h,0fch,001h	; ab4f  y.........<.....
	defb 090h,001h,008h,001h,012h,001h,000h,018h,048h,001h,010h,001h,009h,001h,03fh,001h	; ab5f  ........H.....?.
	defb 077h,001h,0e3h,001h,0c4h,001h,0aah,001h,000h,018h,055h,001h,023h,001h,0c7h,001h	; ab6f  w.........U.#...
	defb 0eeh,001h,07fh,001h,0c5h,001h,0d3h,001h,0deh,001h,000h,018h,07bh,001h,0cbh,001h	; ab7f  ............{...
	defb 0a3h,001h,0feh,001h,0cah,001h,008h,002h,012h,001h,000h,018h,048h,001h,010h,002h	; ab8f  ............H...
	defb 053h,001h,0deh,001h,0f2h,001h,082h,001h,08ah,001h,000h,018h,051h,001h,041h,001h	; ab9f  S...........Q.A.
	defb 04fh,001h,07bh,001h,0f5h,001h,05eh,001h,0aah,001h,0beh,001h,000h,018h,07dh,001h	; abaf  O.{...^.......}.
	defb 055h,001h,07ah,001h,0afh,001h,0b6h,001h,09ch,001h,03ch,001h,046h,001h,0ffh,006h	; abbf  U.z.......<.F...
	defb 0f1h,001h,01fh,001h,011h,001h,093h,001h,09fh,001h,0ffh,001h,011h,005h,0ffh,007h	; abcf  ................
	defb 062h,001h,03ch,001h,039h,001h,06dh,001h,0bdh,001h,0efh,002h,0ffh,01ah,0f7h,002h	; abdf  b.<.9.m.........
	defb 0bdh,001h,0d7h,001h,054h,001h,000h,001h,05ah,001h,000h,018h,05ah,001h,000h,001h	; abef  ....T...Z...Z...
	defb 02ah,001h,0ebh,001h,0deh,001h,0b7h,001h,06eh,001h,01ah,001h,000h,018h,058h,001h	; abff  *.......n.....X.
	defb 076h,001h,0edh,001h,07bh,001h,07fh,001h,0e5h,001h,0ffh,001h,0feh,001h,000h,018h	; ac0f  v...{...........
	defb 07fh,001h,0ffh,001h,0a7h,001h,0feh,001h,0ffh,003h,0feh,001h,000h,018h,07fh,001h	; ac1f  ................
	defb 0ffh,003h,0f7h,001h,054h,001h,00ah,001h,01ah,001h,000h,018h,058h,001h,050h,001h	; ac2f  ....T.......X.P.
	defb 02ah,001h,0efh,001h,0ffh,002h,0efh,001h,0feh,001h,000h,018h,07fh,001h,0f7h,001h	; ac3f  *...............
	defb 0ffh,002h,07dh,001h,0a1h,001h,083h,001h,010h,001h,0ffh,006h,013h,003h,099h,001h	; ac4f  ..}.............
	defb 091h,001h,0ffh,001h,013h,005h,0ffh,007h,008h,001h,0c1h,001h,085h,001h,0beh,001h	; ac5f  ................
	defb 0afh,001h,03ch,001h,079h,001h,04bh,001h,0ffh,018h,0d2h,001h,09eh,001h,03ch,001h	; ac6f  ..<.y.K.......<.
	defb 0f5h,001h,0dfh,001h,096h,001h,088h,001h,0dah,001h,000h,018h,05bh,001h,011h,001h	; ac7f  ............[...
	defb 069h,001h,0fbh,001h,076h,001h,0bdh,001h,0dah,001h,0beh,001h,000h,018h,07dh,001h	; ac8f  i...v.........}.
	defb 05bh,001h,0bdh,001h,06eh,001h,048h,001h,0fdh,001h,0d3h,001h,00eh,001h,000h,018h	; ac9f  [...n.H.........
	defb 070h,001h,0cbh,001h,0bfh,001h,012h,001h,099h,001h,002h,001h,001h,001h,00ah,001h	; acaf  p...............
	defb 000h,018h,050h,001h,080h,001h,040h,001h,099h,001h,0dfh,001h,0dah,001h,096h,001h	; acbf  ..P...@.........
	defb 0beh,001h,000h,018h,07dh,001h,069h,001h,05bh,001h,0fbh,001h,0cah,001h,040h,001h	; accf  ....}.i.[.....@.
	defb 082h,001h,05eh,001h,000h,018h,07ah,001h,041h,001h,002h,001h,053h,001h,07fh,001h	; acdf  ..^...z.A...S...
	defb 0d1h,001h,083h,001h,010h,001h,0ffh,006h,087h,003h,019h,001h,001h,001h,0ffh,001h	; acef  ................
	defb 087h,005h,0ffh,007h,008h,001h,0c1h,001h,08bh,001h,0feh,001h,0fbh,001h,0efh,002h	; acff  ................
	defb 0fah,001h,000h,018h,05fh,001h,0f7h,002h,0dfh,001h,0f7h,001h,0d5h,001h,045h,001h	; ad0f  ...._.........E.
	defb 05eh,001h,000h,018h,07ah,001h,0a2h,001h,0abh,001h,0efh,001h,07fh,001h,0e5h,001h	; ad1f  ^...z...........
	defb 0f7h,001h,0deh,001h,000h,018h,07bh,001h,0efh,001h,0a7h,001h,0feh,001h,0dbh,001h	; ad2f  ......{.........
	defb 0e7h,001h,0f5h,001h,00ah,001h,000h,018h,050h,001h,0afh,001h,0e7h,001h,0dbh,001h	; ad3f  ........P.......
	defb 0bfh,001h,0a6h,001h,0bbh,001h,0feh,001h,000h,018h,07fh,001h,0ddh,001h,065h,001h	; ad4f  ..............e.
	defb 0fdh,001h,0ffh,002h,0bfh,001h,0deh,001h,000h,018h,07bh,001h,0fdh,001h,0ffh,002h	; ad5f  ..........{.....
	defb 0dfh,001h,020h,001h,004h,001h,0eah,001h,000h,018h,057h,001h,020h,001h,004h,001h	; ad6f  .. .......W. ...
	defb 0fbh,001h,0d7h,001h,0ech,001h,097h,001h,0eah,001h,000h,018h,057h,001h,0e9h,001h	; ad7f  ............W...
	defb 037h,001h,0ebh,001h,0f7h,001h,0b5h,001h,0bch,001h,0feh,001h,000h,018h,07fh,001h	; ad8f  7...............
	defb 03dh,001h,0adh,001h,0efh,001h,0dah,001h,050h,001h,001h,001h,00ah,001h,000h,018h	; ad9f  =.......P.......
	defb 050h,001h,080h,001h,00ah,001h,05bh,001h,0fbh,001h,0adh,001h,045h,001h,05eh,001h	; adaf  P.....[.....E.^.
	defb 000h,018h,07ah,001h,0a2h,001h,0b5h,001h,0dfh,001h,0ffh,001h,0feh,001h,0fdh,001h	; adbf  ..z.............
	defb 0feh,001h,000h,018h,07fh,001h,0bfh,001h,07fh,001h,0ffh,001h,0d9h,001h,048h,001h	; adcf  ..............H.
	defb 041h,001h,02ah,001h,000h,018h,054h,001h,082h,001h,012h,001h,09bh,001h,0d5h,001h	; addf  A.*...T.........
	defb 04bh,001h,04ah,001h,0b6h,001h,000h,018h,06dh,001h,052h,001h,0d2h,001h,0abh,001h	; adef  K.J.....m.R.....
	defb 0ffh,001h,0fdh,001h,0bfh,001h,0deh,001h,000h,018h,07bh,001h,0fdh,001h,0bfh,001h	; adff  ..........{.....
	defb 0ffh,001h,0f7h,001h,032h,001h,08ch,001h,0fah,001h,000h,018h,05fh,001h,031h,001h	; ae0f  ....2......._.1.
	defb 04ch,001h,0efh,001h,0dfh,001h,018h,001h,008h,001h,0eah,001h,000h,018h,057h,001h	; ae1f  L.............W.
	defb 010h,001h,018h,001h,0fbh,001h,0dbh,001h,058h,001h,083h,001h,04ah,001h,000h,018h	; ae2f  ........X...J...
	defb 052h,001h,0c1h,001h,01ah,001h,0dbh,001h,0dfh,001h,04eh,001h,08bh,001h,0fah,001h	; ae3f  R.........N.....
	defb 000h,018h,05fh,001h,0d1h,001h,072h,001h,0fbh,001h,0e3h,001h,008h,002h,012h,001h	; ae4f  .._...r.........
	defb 000h,018h,048h,001h,010h,002h,0c7h,001h,0dbh,001h,0ddh,001h,004h,001h,06ah,001h	; ae5f  ..H...........j.
	defb 000h,018h,056h,001h,020h,001h,0bbh,001h,0dbh,001h,0fdh,001h,0adh,001h,0abh,001h	; ae6f  ..V. ...........
	defb 0beh,001h,000h,018h,07dh,001h,0d5h,001h,0b5h,001h,0bfh,001h,0c2h,001h,008h,002h	; ae7f  ....}...........
	defb 012h,001h,000h,018h,048h,001h,010h,002h,043h,001h,0ffh,001h,09fh,001h,0c8h,001h	; ae8f  ....H...C.......
	defb 0eeh,001h,000h,018h,077h,001h,013h,001h,0f9h,001h,0ffh,001h,0d7h,001h,034h,001h	; ae9f  ....w.........4.
	defb 00ch,001h,0eah,001h,000h,018h,057h,001h,030h,001h,02ch,001h,0ebh,001h,0feh,001h	; aeaf  ......W.0.,.....
	defb 0f2h,001h,091h,001h,0aah,001h,000h,018h,055h,001h,089h,001h,04fh,001h,07fh,001h	; aebf  ........U...O...
	defb 0ffh,002h,0dfh,001h,0feh,001h,000h,018h,07fh,001h,0fbh,001h,0ffh,002h,0cah,001h	; aecf  ................
	defb 028h,002h,09ah,001h,000h,018h,059h,001h,014h,002h,053h,001h,0fah,001h,0dah,001h	; aedf  (.....Y...S.....
	defb 059h,001h,04ah,001h,000h,018h,052h,001h,09ah,001h,05bh,001h,05fh,001h,0ffh,003h	; aeef  Y.J...R...[._...
	defb 0feh,001h,000h,018h,07fh,001h,0ffh,003h,0dah,001h,0ach,001h,000h,001h,05ah,001h	; aeff  ..............Z.
	defb 000h,018h,05ah,001h,000h,001h,035h,001h,05bh,001h,0d7h,001h,020h,001h,084h,001h	; af0f  ..Z...5.[... ...
	defb 0fah,001h,000h,018h,05fh,001h,021h,001h,004h,001h,0ebh,001h,0ffh,001h,0feh,001h	; af1f  ...._.!.........
	defb 02bh,001h,0fah,001h,000h,018h,05fh,001h,0d4h,001h,07fh,001h,0ffh,001h,0dbh,001h	; af2f  +....._.........
	defb 05dh,001h,0a9h,001h,05eh,001h,000h,018h,07ah,001h,095h,001h,0bah,001h,0dbh,001h	; af3f  ]...^...z.......
	defb 0e8h,001h,040h,001h,081h,001h,00eh,001h,000h,018h,070h,001h,081h,001h,002h,001h	; af4f  ..@.......p.....
	defb 017h,001h,0d6h,001h,09bh,001h,041h,001h,05ah,001h,000h,018h,05ah,001h,082h,001h	; af5f  ......A.Z...Z...
	defb 0d9h,001h,06bh,001h,0dbh,001h,055h,002h,0eeh,001h,000h,018h,077h,001h,0aah,002h	; af6f  ..k...U.....w...
	defb 0dbh,001h,0c8h,001h,040h,001h,041h,001h,00eh,001h,000h,018h,070h,001h,082h,001h	; af7f  ....@.A.....p...
	defb 002h,001h,013h,001h,0feh,001h,0cah,001h,028h,001h,0dah,001h,000h,018h,05bh,001h	; af8f  ........(.....[.
	defb 014h,001h,053h,001h,07fh,001h,0dfh,001h,0e8h,001h,007h,001h,0eah,001h,000h,018h	; af9f  ..S.............
	defb 057h,001h,0e0h,001h,017h,001h,0fbh,001h,0e0h,001h,06dh,001h,04eh,001h,006h,001h	; afaf  W.........m.N...
	defb 000h,018h,060h,001h,072h,001h,0b6h,001h,007h,001h,0ffh,001h,0fbh,001h,0dbh,001h	; afbf  ..`.r...........
	defb 0beh,001h,000h,018h,07dh,001h,0dbh,001h,0dfh,001h,0ffh,001h,0dbh,001h,040h,001h	; afcf  ....}.........@.
	defb 001h,001h,02ah,001h,000h,018h,054h,001h,080h,001h,002h,001h,0dbh,001h,0fah,001h	; afdf  ..*...T.........
	defb 0aah,001h,0abh,001h,0dah,001h,000h,018h,05bh,001h,0d5h,001h,055h,001h,05fh,001h	; afef  ........[...U._.
	defb 0ffh,001h,0feh,001h,0ffh,001h,0feh,001h,000h,018h,07fh,001h,0ffh,001h,07fh,001h	; afff  ................
	defb 0ffh,001h,0d9h,001h,040h,001h,041h,001h,00ah,001h,000h,018h,050h,001h,082h,001h	; b00f  ....@.A.....P...
	defb 002h,001h,09bh,001h,0dah,001h,0ach,001h,04dh,001h,05ah,001h,000h,018h,05ah,001h	; b01f  ........M.Z...Z.
	defb 0b2h,001h,035h,001h,05bh,001h,0f7h,001h,032h,001h,084h,001h,0fah,001h,000h,018h	; b02f  ..5.[...2.......
	defb 05fh,001h,021h,001h,04ch,001h,0efh,001h,0f5h,001h,05fh,001h,0aah,001h,0d6h,001h	; b03f  _.!.L....._.....
	defb 000h,018h,06bh,001h,055h,001h,0fah,001h,0afh,001h,0e2h,001h,008h,002h,012h,001h	; b04f  ..k.U...........
	defb 000h,018h,048h,001h,010h,002h,047h,001h,0dah,001h,0d4h,001h,084h,001h,00ah,001h	; b05f  ..H...G.........
	defb 000h,018h,050h,001h,021h,001h,02bh,001h,05bh,001h,0d7h,001h,0dbh,001h,0cah,001h	; b06f  ..P.!.+.[.......
	defb 0dah,001h,000h,018h,05bh,001h,053h,001h,0dbh,001h,0ebh,001h,0c4h,001h,088h,001h	; b07f  ....[.S.........
	defb 008h,001h,022h,001h,000h,018h,044h,001h,010h,001h,011h,001h,023h,001h,0dbh,001h	; b08f  .."...D.....#...
	defb 054h,001h,011h,001h,04eh,001h,000h,018h,072h,001h,088h,001h,02ah,001h,0dbh,001h	; b09f  T...N...r...*...
	defb 0feh,001h,0deh,001h,0abh,001h,0deh,001h,000h,018h,07bh,001h,0d5h,001h,07bh,001h	; b0af  ..........{...{.
	defb 07fh,001h,0d7h,001h,06ch,001h,00eh,001h,0eah,001h,000h,018h,057h,001h,070h,001h	; b0bf  ....l.......W.p.
	defb 036h,001h,0ebh,001h,0ffh,001h,0f7h,001h,0efh,001h,0feh,001h,000h,018h,07fh,001h	; b0cf  6...............
	defb 0f7h,001h,0efh,001h,0ffh,001h,0dbh,001h,0ach,001h,008h,001h,05ah,001h,000h,018h	; b0df  ............Z...
	defb 05ah,001h,010h,001h,035h,001h,0dbh,001h,0fdh,001h,07ah,001h,0d1h,001h,0aah,001h	; b0ef  Z...5.....z.....
	defb 000h,018h,055h,001h,08bh,001h,05eh,001h,0bfh,001h,0ffh,001h,0f6h,001h,0efh,001h	; b0ff  ..U...^.........
	defb 07eh,001h,000h,018h,07eh,001h,0f7h,001h,06fh,001h,0ffh,001h,0cch,001h,008h,001h	; b10f  ~...~...o.......
	defb 000h,001h,0aah,001h,000h,018h,055h,001h,000h,001h,010h,001h,033h,001h,0ffh,001h	; b11f  ......U.....3...
	defb 058h,001h,055h,001h,0aah,001h,000h,018h,055h,001h,0aah,001h,01ah,001h,0ffh,002h	; b12f  X.U.....U.......
	defb 0f7h,001h,0efh,001h,0feh,001h,000h,018h,07fh,001h,0f7h,001h,0efh,001h,0ffh,002h	; b13f  ................
	defb 0fah,001h,097h,001h,0eeh,001h,000h,018h,077h,001h,0e9h,001h,05fh,001h,0ffh,001h	; b14f  ........w..._...
	defb 0c8h,001h,040h,001h,081h,001h,00eh,001h,000h,018h,070h,001h,081h,001h,002h,001h	; b15f  ..@.......p.....
	defb 013h,001h,0deh,001h,0ceh,001h,008h,001h,0dah,001h,000h,018h,05bh,001h,010h,001h	; b16f  ............[...
	defb 073h,001h,07bh,001h,0dah,001h,06ch,001h,0a9h,001h,06eh,001h,000h,018h,076h,001h	; b17f  s.{...l...n...v.
	defb 095h,001h,036h,001h,05bh,001h,0c8h,001h,040h,001h,041h,001h,00eh,001h,000h,018h	; b18f  ..6.[...@.A.....
	defb 070h,001h,082h,001h,002h,001h,013h,001h,0ddh,001h,02ah,001h,0a9h,001h,03ah,001h	; b19f  p.........*...:.
	defb 000h,018h,05ch,001h,095h,001h,054h,001h,0bbh,001h,0dah,001h,0d5h,001h,07bh,001h	; b1af  ..\...T.......{.
	defb 06ah,001h,000h,018h,056h,001h,0deh,001h,0abh,001h,05bh,001h,0c8h,001h,040h,001h	; b1bf  j...V.....[...@.
	defb 081h,001h,00eh,001h,000h,018h,070h,001h,081h,001h,002h,001h,013h,001h,0dah,001h	; b1cf  ......p.........
	defb 050h,001h,001h,001h,00ah,001h,000h,018h,050h,001h,080h,001h,00ah,001h,05bh,001h	; b1df  P.......P.....[.
	defb 0fbh,001h,0adh,001h,045h,001h,05eh,001h,000h,018h,07ah,001h,0a2h,001h,0b5h,001h	; b1ef  ....E.^...z.....
	defb 0dfh,001h,0ffh,001h,0fdh,001h,0bfh,001h,0deh,001h,000h,018h,07bh,001h,0fdh,001h	; b1ff  ............{...
	defb 0bfh,001h,0ffh,001h,0dah,001h,050h,001h,001h,001h,00ah,001h,000h,018h,050h,001h	; b20f  ......P.......P.
	defb 080h,001h,00ah,001h,05bh,001h,0dbh,001h,0adh,001h,045h,001h,05eh,001h,000h,018h	; b21f  ....[.....E.^...
	defb 07ah,001h,0a2h,001h,0b5h,001h,0dbh,001h,0ffh,001h,0fbh,001h,0beh,001h,001h,001h	; b22f  z...............
	defb 0ffh,001h,01fh,001h,0ffh,016h,080h,001h,07dh,001h,0dfh,001h,0ffh,001h,0dah,001h	; b23f  ........}.......
	defb 03fh,001h,0f8h,001h,01fh,001h,0fch,001h,046h,001h,021h,001h,088h,001h,0c7h,001h	; b24f  ?.......F.!.....
	defb 0ffh,013h,0f8h,001h,01fh,001h,0fch,001h,05bh,001h,0feh,001h,07fh,001h,0feh,001h	; b25f  ........[.......
	defb 05fh,001h,0ffh,005h,0fbh,001h,0ffh,012h,0fah,001h,07fh,001h,0feh,001h,07fh,001h	; b26f  _...............
	defb 0dbh,001h,058h,001h,083h,001h,04ah,001h,000h,018h,052h,001h,0c1h,001h,01ah,001h	; b27f  ..X...J...R.....
	defb 0dbh,001h,0dfh,001h,04eh,001h,08bh,001h,0fah,001h,000h,018h,05fh,001h,0d1h,001h	; b28f  ....N......._...
	defb 072h,001h,0fbh,001h,0d2h,001h,008h,002h,012h,001h,000h,018h,048h,001h,010h,002h	; b29f  r...........H...
	defb 04bh,001h,0dbh,001h,058h,001h,083h,001h,04ah,001h,000h,018h,052h,001h,0c1h,001h	; b2af  K...X...J...R...
	defb 01ah,001h,0dbh,001h,0dfh,001h,04ah,001h,08bh,001h,0fbh,001h,0ffh,018h,0dfh,001h	; b2bf  ......J.........
	defb 0d1h,001h,052h,001h,0fbh,001h,0e3h,001h,015h,001h,07eh,001h,023h,001h,0ffh,001h	; b2cf  ..R.......~.#...
	defb 01fh,001h,0ffh,016h,0c4h,001h,07eh,001h,0a8h,001h,0c7h,001h,0dah,001h,07fh,001h	; b2df  ......~.........
	defb 0f0h,001h,001h,001h,0fch,001h,046h,001h,021h,001h,088h,001h,0c7h,001h,0bbh,001h	; b2ef  ......F.!.......
	defb 0bfh,001h,0ffh,011h,080h,001h,00fh,001h,0feh,001h,05bh,001h,0bah,001h,081h,001h	; b2ff  ..........[.....
	defb 009h,001h,0ffh,006h,0bfh,002h,0ffh,012h,090h,001h,081h,001h,05dh,001h,0feh,001h	; b30f  ............]...
	defb 0f2h,001h,091h,001h,0aah,001h,000h,018h,055h,001h,089h,001h,04fh,001h,07fh,001h	; b31f  ........U...O...
	defb 0ffh,002h,0dfh,001h,0feh,001h,000h,018h,07fh,001h,0fbh,001h,0ffh,002h,0dah,001h	; b32f  ................
	defb 0ach,001h,000h,001h,05ah,001h,000h,018h,05ah,001h,000h,001h,035h,001h,05bh,001h	; b33f  ....Z...Z...5.[.
	defb 0feh,001h,0f2h,001h,091h,001h,0aah,001h,000h,018h,055h,001h,089h,001h,04fh,001h	; b34f  ..........U...O.
	defb 07fh,001h,0ffh,020h,0cah,001h,05ah,001h,0ach,001h,052h,001h,0f0h,001h,000h,001h	; b35f  ... ..Z...R.....
	defb 01fh,001h,0ffh,015h,04ah,001h,035h,001h,05ah,001h,053h,001h,0fah,001h,03eh,001h	; b36f  ....J.5.Z.S...>.
	defb 0b0h,001h,001h,001h,0fch,001h,020h,001h,040h,001h,01ch,001h,00fh,001h,0fbh,001h	; b37f  ...... .@.......
	defb 0ffh,012h,080h,001h,00dh,001h,07ch,001h,05fh,001h,0ffh,009h,0fbh,001h,0ffh,016h	; b38f  ......|._.......
	defb 0dbh,001h,05dh,001h,0a9h,001h,05eh,001h,000h,018h,07ah,001h,095h,001h,0bah,001h	; b39f  ..]...^...z.....
	defb 0dbh,001h,0e8h,001h,040h,001h,081h,001h,00eh,001h,000h,018h,070h,001h,081h,001h	; b3af  ....@.......p...
	defb 002h,001h,017h,001h,0deh,001h,0ceh,001h,028h,001h,0dah,001h,000h,018h,05bh,001h	; b3bf  ........(.....[.
	defb 014h,001h,073h,001h,07bh,001h,0dbh,001h,05dh,001h,0a9h,001h,05eh,001h,000h,018h	; b3cf  ..s.{...]...^...
	defb 07ah,001h,095h,001h,0bah,001h,0dbh,001h,0e8h,001h,02ch,001h,099h,001h,00fh,001h	; b3df  z.........,.....
	defb 0ffh,018h,0f0h,001h,099h,001h,034h,001h,017h,001h,0d7h,001h,030h,001h,00ch,001h	; b3ef  ......4.....0...
	defb 04bh,001h,0f0h,001h,006h,001h,01fh,001h,0ffh,015h,0d2h,001h,030h,001h,00ch,001h	; b3ff  K...........0...
	defb 0ebh,001h,0dfh,001h,0ffh,001h,0c0h,001h,001h,001h,0feh,001h,019h,001h,082h,001h	; b40f  ................
	defb 03eh,001h,01fh,001h,0eah,001h,0ffh,012h,080h,001h,003h,001h,0ffh,001h,0fbh,001h	; b41f  >...............
	defb 0a8h,001h,013h,001h,011h,001h,002h,001h,0ffh,018h,040h,001h,088h,001h,0c8h,001h	; b42f  ..........@.....
	defb 015h,001h,0ffh,001h,0fbh,001h,0dbh,001h,0beh,001h,000h,018h,07dh,001h,0dbh,001h	; b43f  ............}...
	defb 0dfh,001h,0ffh,001h,0dbh,001h,040h,001h,001h,001h,02ah,001h,000h,018h,054h,001h	; b44f  ......@...*...T.
	defb 080h,001h,002h,001h,0dbh,001h,0dah,001h,0adh,001h,04dh,001h,05ah,001h,000h,018h	; b45f  ..........M.Z...
	defb 05ah,001h,0b2h,001h,0b5h,001h,05bh,001h,0ffh,001h,0fbh,001h,0dbh,001h,0beh,001h	; b46f  Z.....[.........
	defb 000h,018h,07dh,001h,0dbh,001h,0dfh,001h,0ffh,001h,0fbh,001h,078h,001h,08fh,001h	; b47f  ..}.........x...
	defb 02bh,001h,0ffh,018h,0d4h,001h,0f1h,001h,01eh,001h,0dfh,001h,0fbh,001h,0fah,001h	; b48f  +...............
	defb 0ach,001h,059h,001h,0feh,001h,019h,001h,0e2h,001h,03eh,001h,01fh,001h,0ffh,013h	; b49f  ..Y.......>.....
	defb 09ah,001h,035h,001h,05fh,001h,0dfh,001h,0ffh,001h,03fh,001h,020h,001h,003h,001h	; b4af  ..5._.....?. ...
	defb 0feh,001h,006h,001h,007h,001h,0ffh,002h,0f1h,001h,0ffh,012h,0c0h,001h,004h,001h	; b4bf  ................
	defb 0fch,001h,0ffh,001h,076h,001h,081h,001h,080h,001h,000h,001h,0ffh,005h,0fbh,001h	; b4cf  ....v...........
	defb 0ffh,012h,000h,001h,001h,001h,081h,001h,06eh,001h,0e2h,001h,008h,002h,012h,001h	; b4df  ........n.......
	defb 000h,018h,048h,001h,010h,002h,047h,001h,0dah,001h,0d4h,001h,084h,001h,00ah,001h	; b4ef  ..H...G.........
	defb 000h,018h,050h,001h,021h,001h,02bh,001h,05bh,001h,0feh,001h,0dfh,001h,0abh,001h	; b4ff  ..P.!.+.[.......
	defb 0deh,001h,000h,018h,07bh,001h,0d5h,001h,0fbh,001h,07fh,001h,0d2h,001h,009h,001h	; b50f  ....{...........
	defb 008h,001h,012h,001h,000h,018h,048h,001h,010h,001h,090h,001h,04bh,001h,0dah,001h	; b51f  ......H.....K...
	defb 0cbh,001h,0d2h,001h,0ffh,01ah,04bh,001h,0d3h,001h,05bh,001h,0d5h,001h,028h,001h	; b52f  ......K...[...(.
	defb 038h,001h,030h,001h,0fch,001h,020h,001h,060h,001h,01ch,001h,00fh,001h,0ffh,013h	; b53f  8.0... .`.......
	defb 00ch,001h,01ch,001h,014h,001h,0abh,001h,0c5h,001h,03fh,001h,080h,001h,003h,001h	; b54f  ..........?.....
	defb 0ffh,001h,002h,001h,00eh,001h,092h,001h,024h,001h,010h,001h,05fh,001h,0ffh,011h	; b55f  ........$..._...
	defb 0c0h,001h,001h,001h,0fch,001h,0a3h,001h,07dh,001h,069h,001h,054h,001h,040h,001h	; b56f  ........}.i.T.@.
	defb 07fh,001h,0ffh,017h,002h,001h,02ah,001h,096h,001h,0beh,001h,0dbh,001h,0ach,001h	; b57f  ......*.........
	defb 048h,001h,05ah,001h,000h,018h,05ah,001h,012h,001h,035h,001h,0dbh,001h,0fdh,001h	; b58f  H.Z...Z...5.....
	defb 07ah,001h,0d1h,001h,0aah,001h,000h,018h,055h,001h,08bh,001h,05eh,001h,0bfh,001h	; b59f  z.......U...^...
	defb 0ffh,001h,0f7h,001h,0efh,001h,0feh,001h,000h,018h,07fh,001h,0f7h,001h,0efh,001h	; b5af  ................
	defb 0ffh,001h,0fbh,001h,0ach,001h,088h,001h,05ah,001h,000h,018h,05ah,001h,011h,001h	; b5bf  ........Z...Z...
	defb 035h,001h,0dfh,001h,0fdh,001h,097h,001h,0e1h,001h,0c7h,001h,0ffh,018h,0e3h,001h	; b5cf  5...............
	defb 087h,001h,0e9h,001h,0bfh,001h,0ffh,001h,07ah,001h,0a8h,001h,000h,001h,0fch,001h	; b5df  ........z.......
	defb 046h,001h,021h,001h,088h,001h,0c7h,001h,0ffh,013h,000h,001h,015h,001h,05eh,001h	; b5ef  F.!...........^.
	defb 0ffh,001h,0cdh,001h,0f9h,001h,0e8h,001h,027h,001h,0f5h,001h,082h,001h,014h,001h	; b5ff  ........'.......
	defb 023h,001h,054h,001h,0a9h,001h,0ffh,012h,0e4h,001h,017h,001h,09fh,001h,0b3h,001h	; b60f  #.T.............
	defb 0a6h,001h,0d6h,001h,0aah,001h,0a4h,001h,0ffh,018h,025h,001h,055h,001h,06bh,001h	; b61f  ..........%.U.k.
	defb 065h,001h,0deh,001h,0c8h,001h,008h,001h,0dah,001h,000h,018h,05bh,001h,010h,001h	; b62f  e...........[...
	defb 013h,001h,07bh,001h,0dah,001h,06ch,001h,0a9h,001h,06eh,001h,000h,018h,076h,001h	; b63f  ..{...l...n...v.
	defb 095h,001h,036h,001h,05bh,001h,0c8h,001h,040h,001h,081h,001h,00eh,001h,000h,018h	; b64f  ..6.[...@.......
	defb 070h,001h,081h,001h,002h,001h,013h,001h,0deh,001h,0c8h,001h,008h,001h,0dah,001h	; b65f  p...............
	defb 000h,018h,05bh,001h,010h,001h,013h,001h,07bh,001h,0dah,001h,08eh,001h,0f3h,001h	; b66f  ..[.....{.......
	defb 001h,001h,0ffh,018h,080h,001h,0cfh,001h,071h,001h,05bh,001h,0cbh,001h,0fah,001h	; b67f  ........q.[.....
	defb 0b8h,001h,021h,001h,0fch,001h,046h,001h,021h,001h,088h,001h,0c7h,001h,0fbh,001h	; b68f  ..!...F.!.......
	defb 0ffh,012h,084h,001h,01dh,001h,05fh,001h,0d3h,001h,0dfh,001h,038h,001h,032h,001h	; b69f  ......_.....8.2.
	defb 02fh,001h,0ffh,001h,0e2h,001h,07ah,001h,084h,001h,049h,001h,0bah,001h,0ffh,012h	; b6af  /.....z...I.....
	defb 0f4h,001h,04ch,001h,01ch,001h,0fbh,001h,0ffh,004h,07fh,001h,0ffh,004h,0fbh,001h	; b6bf  ..L.............
	defb 0ffh,016h	; b6cf

; ----------------------------------------------------------------------
; DATOS suelto_B6D1: Suelto b6d1
;   0xb6d1..0xb6d2  (1 bytes)
DATA_suelto_B6D1:
	defb 007h	; b6d1

; ======================================================================
; CODIGO 0xb6d2..0xb6e5  (19 bytes)
; ======================================================================


pon_la_interrupcion:		; Un jp a la nuestra en 0x0038
	ld a,0c3h		;b6d2
	ld hl,0556ah		;b6d4   ; la rutina: musica y sonidos
	ld (00038h),a		;b6d7
	ld (00039h),hl		;b6da
	im 1		;b6dd
	call calla_la_musica		;b6df   ; las tres voces, a nada
	ret			;b6e2   ; fin de pon_la_interrupcion
suelto_vuelve:		; Nadie lo llama
	ei			;b6e3   ; vuelven las interrupciones, y con ellas la musica
	ret			;b6e4   ; fin de suelto_vuelve

; ----------------------------------------------------------------------
; DATOS relleno_B6E5: Todo a 0x1F
;   0xb6e5..0xb704  (31 bytes)
DATA_relleno_B6E5:
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; b6e5  ................
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; b6f5  ...............

; ----------------------------------------------------------------------
; DATOS bufer_de_la_ventana: Aqui empieza; en la cinta trae un trozo de otra
;   cosa
;   0xb704..0xb72c  (40 bytes)
DATA_bufer_de_la_ventana:
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; b704  ................
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,009h,031h,032h,00ah	; b714  .............12.
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; b724  ........

; ==========================================================================
; MAD MIX 2 - MSX (Topo Soft) - los creditos y el menu
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x01000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l11bah:	equ 0x011ba

; ----------------------------------------------------------------------
; DATOS eleccion: El mando, si se sigue por donde ibas, y la marca de la
;   clave; el juego lo lee ahi
;   0x1000..0x1003  (3 bytes)
DATA_eleccion:
	defb 000h,000h,000h	; 1000

; ----------------------------------------------------------------------
; DATOS teclas_del_juego: Fila y bit: espacio, Q, A, O y P
;   0x1003..0x100d  (10 bytes)
DATA_teclas_del_juego:
	defb 0f8h,001h,0f4h,040h,0f2h,040h,0f4h,010h,0f4h,020h	; 1003  ...@.@... 

; ----------------------------------------------------------------------
; DATOS tecla_de_pausa: Fila y bit: la H
;   0x100d..0x100f  (2 bytes)
DATA_tecla_de_pausa:
	defb 0f3h,020h	; 100d

; ----------------------------------------------------------------------
; DATOS sin_usar_100F: Todo a 0xFF
;   0x100f..0x1043  (52 bytes)
DATA_sin_usar_100F:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 100f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 101f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 102f  ................
	defb 0ffh,000h,000h,000h	; 103f

; ----------------------------------------------------------------------
; DATOS hueco_1043: A cero
;   0x1043..0x1060  (29 bytes)
DATA_hueco_1043:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1043  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1053  .............

; ======================================================================
; CODIGO 0x1060..0x11d5  (373 bytes)
; ======================================================================


L_1060:
	jp empieza		;1060   ; PARA EL CASETE, los creditos y el menu
linea_siguiente_en_la_vram:		; Al acabar una casilla pasa a la de al lado
	inc l			;1063
	ld a,l			;1064
	and 03fh		;1065   ; A: solo los bits de 0x3F
	ret nz			;1067   ; sale de linea_siguiente_en_la_vram si no es cero
	ld a,l			;1068
	sub 040h		;1069   ; A - 0x40
	ld l,a			;106b
	ld a,h			;106c
	add a,008h		;106d   ; A + 8
	ld h,a			;106f
	ret			;1070   ; fin de linea_siguiente_en_la_vram
casilla_a_vram:		; De la linea B y la columna C, en puntos, a HL
	push af			;1071   ; guarda A y banderas: hace falta para otra cosa
	ld a,c			;1072
	and 0f8h		;1073   ; A: solo los bits de 0xF8
	ld l,a			;1075
	ld h,000h		;1076   ; H a cero, para multiplicar solo L
	add hl,hl			;1078   ; HL x 2, y quedan 2
	add hl,hl			;1079   ; HL x 2, y quedan 1
	add hl,hl			;107a   ; HL x 2, y ya esta
	ld a,b			;107b
	and 03fh		;107c   ; A: solo los bits de 0x3F
	or l			;107e
	ld l,a			;107f
	ld a,b			;1080
	and 0c0h		;1081   ; A: solo los bits de 0xC0
	rrca			;1083   ; A: gira a la derecha
	rrca			;1084   ; A: gira a la derecha
	rrca			;1085   ; A: gira a la derecha
	or h			;1086   ; A, junto con H a cero, para multiplicar solo L
	ld h,a			;1087
	pop af			;1088   ; A y banderas otra vez, como en 0x1071
	ret			;1089   ; fin de casilla_a_vram
ensenia_un_dibujo:		; D filas de E casillas, de la memoria a la VRAM
	di			;108a   ; sin interrupciones mientras: de la linea B y la columna C, en puntos, a HL
	push hl			;108b   ; guarda HL, que saldra en DE
	call casilla_a_vram		;108c   ; de la linea B y la columna C, en puntos, a HL
	ld a,d			;108f
	ld c,e			;1090
	add a,a			;1091   ; de doble en doble, hasta por 8
	add a,a			;1092   ; de doble en doble, hasta por 8
	add a,a			;1093   ; de doble en doble, hasta por 8
	ld b,a			;1094
	pop de			;1095   ; DE, con lo que habia en HL
ensenia_un_dibujo_1:
	push bc			;1096   ; guarda BC mientras llama a un_byte_a_vram y linea_siguiente_en_la_vram
	push hl			;1097   ; guarda HL mientras llama a un_byte_a_vram
	ld b,000h		;1098   ; 0 vueltas
ensenia_un_dibujo_2:
	push bc			;109a   ; guarda BC mientras llama a un_byte_a_vram
	ld a,(de)			;109b   ; lee el byte que toca: A, en HL
	call un_byte_a_vram		;109c   ; A, en HL
	ld c,040h		;109f
	add hl,bc			;10a1   ; HL + BC
	inc de			;10a2   ; DE al byte siguiente, para la proxima
	pop bc			;10a3   ; BC otra vez: al acabar una casilla pasa a la de al lado
	dec c			;10a4
	jp nz,ensenia_un_dibujo_2		;10a5   ; no: atras, a 0x109A: A, en HL
	pop hl			;10a8   ; HL otra vez: al acabar una casilla pasa a la de al lado
	call linea_siguiente_en_la_vram		;10a9   ; al acabar una casilla pasa a la de al lado
	pop bc			;10ac   ; BC otra vez, como en 0x1096
	djnz ensenia_un_dibujo_1		;10ad   ; repite desde 0x1096, B vueltas: 0 vueltas
	ret			;10af   ; fin de ensenia_un_dibujo
mando_de_antes:		; Teclado o palanca; lo tiene el juego, aqui nadie lo llama
	ld a,(01000h)		;10b0   ; si se juega con la palanca
	and a			;10b3   ; es cero? (si se juega con la palanca)
	jr z,mando_de_antes_1		;10b4   ; si: adelante, a 0x10B9: las teclas del juego
	jp palanca_de_antes		;10b6   ; lee la palanca
mando_de_antes_1:
	ld ix,01003h		;10b9   ; las teclas del juego
	ld e,000h		;10bd
	ld b,005h		;10bf   ; 5 vueltas
mira_las_cinco:		; B parejas de fila y bit
	call mira_una_tecla		;10c1   ; Z si esta pulsada
	jr nz,no_esta_pulsada		;10c4   ; no: mete un cero
	scf			;10c6   ; acarreo: mira_las_cinco dice que no
	rl e		;10c7   ; E: a la izquierda, con el acarreo
	jp tecla_siguiente		;10c9   ; de la lista de fila y bit
no_esta_pulsada:		; Mete un cero
	and a			;10cc   ; mira si A es cero
	rl e		;10cd   ; E: a la izquierda, con el acarreo
tecla_siguiente:		; De la lista de fila y bit
	inc ix		;10cf   ; IX al byte siguiente: la tecla de pausa
	inc ix		;10d1   ; IX al byte siguiente: la tecla de pausa
	djnz mira_las_cinco		;10d3   ; repite desde 0x10C1, 5 vueltas: Z si esta pulsada
tecla_siguiente_1:
	ld ix,0100dh		;10d5   ; la tecla de pausa
	call mira_una_tecla		;10d9   ; Z si esta pulsada
	jr nz,tecla_siguiente_2		;10dc   ; no: adelante, a 0x10E0
	set 5,e		;10de   ; pone el bit 5 de E
tecla_siguiente_2:
	ld a,e			;10e0
	ret			;10e1   ; fin de tecla_siguiente
mira_una_tecla:		; Z si esta pulsada
	ld a,(ix+000h)		;10e2   ; la fila de la tecla
	out (0aah),a		;10e5   ; que fila del teclado
	in a,(0a9h)		;10e7   ; la fila del teclado
	and (ix+001h)		;10e9   ; el bit de la tecla
	ret			;10ec   ; fin de mira_una_tecla
palanca_de_antes:		; Lee la palanca; aqui nadie lo llama
	ld a,007h		;10ed
	out (0a0h),a		;10ef   ; elige el registro del PSG
	in a,(0a2h)		;10f1   ; lee del PSG
	or 0c0h		;10f3   ; A, con los bits de 0xC0 puestos
	push af			;10f5   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;10f6
	out (0a0h),a		;10f8   ; elige el registro del PSG
	pop af			;10fa   ; A y banderas otra vez, como en 0x10F5
	nop			;10fb
	ld e,000h		;10fc
	rra			;10fe   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,palanca_de_antes_1		;10ff   ; si: adelante, a 0x1103
	set 3,e		;1101   ; pone el bit 3 de E
palanca_de_antes_1:
	rra			;1103   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,palanca_de_antes_2		;1104   ; si: adelante, a 0x1108
	set 2,e		;1106   ; pone el bit 2 de E
palanca_de_antes_2:
	rra			;1108   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,palanca_de_antes_3		;1109   ; si: adelante, a 0x110D
	set 1,e		;110b   ; pone el bit 1 de E
palanca_de_antes_3:
	rra			;110d   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,palanca_de_antes_4		;110e   ; si: adelante, a 0x1112
	set 0,e		;1110   ; pone el bit 0 de E
palanca_de_antes_4:
	rra			;1112   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,palanca_de_antes_5		;1113   ; si: adelante, a 0x1117
	set 4,e		;1115   ; pone el bit 4 de E
palanca_de_antes_5:
	ld a,e			;1117
	jr tecla_siguiente_1		;1118   ; atras, a 0x10D5: la tecla de pausa
espera_una_tecla:		; Cualquiera
	call hay_alguna_tecla		;111a   ; mira las nueve filas
	jr z,espera_una_tecla		;111d   ; si: cualquiera
	ret			;111f   ; fin de espera_una_tecla
espera_que_suelten:		; Todas
	call hay_alguna_tecla		;1120   ; mira las nueve filas
	jr nz,espera_que_suelten		;1123   ; no: todas
	ret			;1125   ; fin de espera_que_suelten
fila_de_antes:		; Lee una fila del teclado; nadie lo llama
	push bc			;1126   ; guarda BC: hace falta para otra cosa (que fila del teclado)
	ld c,a			;1127
	di			;1128   ; sin interrupciones mientras: que fila del teclado
	in a,(0aah)		;1129   ; que fila del teclado
	and 0f0h		;112b   ; A: solo los bits de 0xF0
	add a,c			;112d
	out (0aah),a		;112e   ; que fila del teclado
	in a,(0a9h)		;1130   ; la fila del teclado
	ei			;1132   ; vuelven las interrupciones, y con ellas la musica
	pop bc			;1133   ; BC otra vez, como en 0x1126
	ret			;1134   ; fin de fila_de_antes
hay_alguna_tecla:		; Mira las nueve filas; Z si no hay ninguna
	ld c,000h		;1135
hay_alguna_tecla_1:
	in a,(0aah)		;1137   ; que fila del teclado
	and 0f0h		;1139   ; A: solo los bits de 0xF0
	add a,c			;113b
	out (0aah),a		;113c   ; que fila del teclado
	in a,(0a9h)		;113e   ; la fila del teclado
	cp 0ffh		;1140   ; es 0xFF? (la fila del teclado)
	ret nz			;1142   ; sale de hay_alguna_tecla si no es igual (la fila del teclado)
	inc c			;1143
	ld a,009h		;1144
	cp c			;1146
	ret z			;1147   ; sale de hay_alguna_tecla si es igual
	jr hay_alguna_tecla_1		;1148   ; atras, a 0x1137: que fila del teclado
borra_la_pantalla:		; Puntos y colores
	xor a			;114a   ; A a cero, para el color del Spectrum que hay en A, traducido
	call color_del_msx		;114b   ; el color del Spectrum que hay en A, traducido
	ld hl,02000h		;114e
	ld bc,01800h		;1151
	call llena_la_vram		;1154   ; BC bytes con el valor de A
	ld hl,00000h		;1157
	ld a,h			;115a
	ld bc,01800h		;115b
	call llena_la_vram		;115e   ; BC bytes con el valor de A
	ret			;1161   ; fin de borra_la_pantalla
escribe_un_texto:		; El color, y letras hasta la que lleva el bit 7
	call casilla_a_vram		;1162   ; de la linea B y la columna C, en puntos, a HL
	ld a,(de)			;1165   ; lee el byte que toca
	exx			;1166   ; cambia al otro juego de registros
	ld c,a			;1167
	exx			;1168   ; vuelve a los de antes
	inc de			;1169   ; DE al byte siguiente, que es el que toca
escribe_un_texto_1:
	ld a,(de)			;116a   ; lee el byte que toca
	res 7,a		;116b   ; quita el bit 7 de A
	push hl			;116d   ; guarda HL mientras llama a una_letra
	push de			;116e   ; guarda DE mientras llama a una_letra
	call una_letra		;116f   ; sus ocho puntos y su color
	pop de			;1172   ; DE otra vez, como en 0x116E
	pop hl			;1173   ; HL otra vez, como en 0x116D
	ld bc,00040h		;1174   ; 64: para sumarlo
	ld a,h			;1177
	or 007h		;1178   ; A, con los bits de 7 puestos
	add hl,bc			;117a   ; HL + 64
	cp h			;117b   ; A, contra 64, byte alto
	jr nc,escribe_un_texto_2		;117c   ; no: adelante, a 0x1189
	res 6,l		;117e   ; quita el bit 6 de 64, byte bajo
	res 7,l		;1180   ; quita el bit 7 de 64, byte bajo
	and 018h		;1182   ; A: solo los bits de 0x18
	ld h,a			;1184
	ld a,008h		;1185
	add a,l			;1187
	ld l,a			;1188
escribe_un_texto_2:
	ld a,(de)			;1189   ; lee el byte que toca
	inc de			;118a   ; DE al byte siguiente, para la proxima
	bit 7,a		;118b   ; bit 7 de A?
	jr z,escribe_un_texto_1		;118d   ; no: atras, a 0x116A: sus ocho puntos y su color
	ret			;118f   ; fin de escribe_un_texto
una_letra:		; Sus ocho puntos y su color
	push hl			;1190   ; guarda HL, que saldra en DE
	ld de,0105ah		;1191
	cp 041h		;1194   ; 0x41?
	jr nc,una_letra_1		;1196   ; no: adelante, a 0x11A2
	ld de,0128ah		;1198
	cp 020h		;119b   ; 0x20?
	jr z,una_letra_1		;119d   ; si: adelante, a 0x11A2
	ld de,l11bah		;119f   ; 4538: para sumarlo
una_letra_1:
	ld l,a			;11a2
	ld h,000h		;11a3   ; H a cero, para multiplicar solo L
	add hl,hl			;11a5   ; HL x 2, y quedan 2
	add hl,hl			;11a6   ; HL x 2, y quedan 1
	add hl,hl			;11a7   ; HL x 2, y ya esta
	add hl,de			;11a8   ; HL + 4538
	pop de			;11a9   ; DE, con lo que habia en HL
	push de			;11aa   ; guarda DE, que saldra en HL
	ld bc,00008h		;11ab
	call copia_a_vram		;11ae   ; BC bytes de HL a DE
	pop hl			;11b1   ; HL, con lo que habia en DE
	ld a,h			;11b2
	add a,020h		;11b3   ; A + 0x20
	ld h,a			;11b5
	exx			;11b6   ; cambia al otro juego de registros
	ld a,c			;11b7
	exx			;11b8   ; vuelve a los de antes
	push de			;11b9   ; guarda DE mientras llama a copia_a_vram
L_11BA:
	and 03fh		;11ba   ; A: solo los bits de 0x3F
	bit 0,a		;11bc   ; bit 0 de A?
	jr z,una_letra_2		;11be   ; no: adelante, a 0x11C2: nueve juegos de ocho lineas
	ld a,040h		;11c0   ; 0x40 menos L
una_letra_2:
	ex de,hl			;11c2   ; HL pasa a DE, y al reves
	ld hl,011d5h		;11c3   ; nueve juegos de ocho lineas
	and 0f8h		;11c6   ; 0x40 menos L: solo los bits de 0xF8
	add a,l			;11c8   ; HL + A, sin tocar otros registros: nueve juegos de ocho lineas
	ld l,a			;11c9   ; L, ya sumado
	adc a,h			;11ca   ; el acarreo pasa a H
	sub l			;11cb   ; sin contar L dos veces
	ld h,a			;11cc   ; H, ya sumado: HL listo
	ld bc,00008h		;11cd
	call copia_a_vram		;11d0   ; BC bytes de HL a DE
	pop de			;11d3   ; DE otra vez, como en 0x11B9
	ret			;11d4   ; fin de una_letra

; ----------------------------------------------------------------------
; DATOS colores_de_las_letras: Nueve juegos de ocho lineas
;   0x11d5..0x121d  (72 bytes)
DATA_colores_de_las_letras:
	defb 015h,017h,01eh,01fh,01eh,017h,015h,015h,015h,017h,01eh,01fh,01eh,017h,015h,015h	; 11d5  ................
	defb 016h,018h,019h,01ah,019h,018h,016h,016h,018h,019h,01ah,01fh,01ah,019h,018h,018h	; 11e5  ................
	defb 01ch,012h,013h,01ah,013h,012h,01ch,01ch,015h,017h,01eh,01fh,01eh,017h,015h,015h	; 11f5  ................
	defb 018h,019h,01ah,01fh,01ah,019h,018h,018h,015h,017h,01eh,01fh,01eh,017h,015h,015h	; 1205  ................
	defb 045h,047h,04eh,04fh,04eh,047h,045h,045h	; 1215  EGNONGEE

; ======================================================================
; CODIGO 0x121d..0x1262  (69 bytes)
; ======================================================================


escribe_los_textos:		; Columna, linea y texto, hasta un 0xFF
	ld a,(ix+000h)		;121d   ; la columna del texto, o el final
	cp 0ffh		;1220   ; es 0xFF? (la columna del texto, o el final)
	ret z			;1222   ; sale de escribe_los_textos si es igual (la columna del texto, o el final)
	add a,a			;1223   ; x 8: la columna del texto, o el final
	add a,a			;1224   ; x 8: la columna del texto, o el final
	add a,a			;1225   ; x 8: la columna del texto, o el final
	ld c,a			;1226   ; sigue la cuenta del sitio en la tabla
	ld a,(ix+001h)		;1227   ; la linea del texto
	add a,a			;122a   ; x 8: la linea del texto
	add a,a			;122b   ; x 8: la linea del texto
	add a,a			;122c   ; x 8: la linea del texto
	ld b,a			;122d   ; sigue la cuenta del sitio en la tabla
	push ix		;122e   ; IX pasa a DE
	pop de			;1230   ; y ya esta en DE
	inc de			;1231   ; DE al byte siguiente, para la proxima
	inc de			;1232   ; DE al byte siguiente, para la proxima
	call escribe_un_texto		;1233   ; el color, y letras hasta la que lleva el bit 7
	push de			;1236   ; DE pasa a IX
	pop ix		;1237   ; y ya esta en IX
	jr escribe_los_textos		;1239   ; columna, linea y texto, hasta un 0xFF
colores_de_un_dibujo:		; Los del Spectrum, pasados a los del MSX
	push bc			;123b   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	push de			;123c   ; guarda DE mientras llama a color_del_msx y llena_la_vram
colores_de_un_dibujo_1:
	push bc			;123d   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	ld a,(hl)			;123e   ; lee el byte que toca: el color del Spectrum que hay en A
	call color_del_msx		;123f   ; el color del Spectrum que hay en A, traducido
	ex de,hl			;1242   ; HL pasa a DE: el color del Spectrum que hay en A, traducido
	ld bc,00008h		;1243
	call llena_la_vram		;1246   ; BC bytes con el valor de A
	ld bc,00040h		;1249   ; 64: para sumarlo
	add hl,bc			;124c   ; HL + 64
	ex de,hl			;124d   ; HL pasa a DE, y al reves
	inc hl			;124e   ; HL al byte siguiente, para la proxima
	pop bc			;124f   ; BC otra vez, como en 0x123D
	dec c			;1250
	jp nz,colores_de_un_dibujo_1		;1251   ; no: atras, a 0x123D: el color del Spectrum que hay en A
	pop de			;1254   ; DE otra vez: al acabar una casilla pasa a la de al lado
	ld bc,00007h		;1255   ; 7: para sumarlo
	ex de,hl			;1258   ; HL pasa a DE, y al reves
	add hl,bc			;1259   ; HL + 7
	call linea_siguiente_en_la_vram		;125a   ; al acabar una casilla pasa a la de al lado
	ex de,hl			;125d   ; HL pasa a DE: al acabar una casilla pasa a la de al lado
	pop bc			;125e   ; BC otra vez, como en 0x123B
	djnz colores_de_un_dibujo		;125f   ; repite desde 0x123B, B vueltas: el color del Spectrum que hay en A
	ret			;1261   ; fin de colores_de_un_dibujo

; ----------------------------------------------------------------------
; DATOS letras: Los dos puntos, las cifras y de la A a la Z, ocho bytes cada
;   una
;   0x1262..0x1392  (304 bytes)
DATA_letras:
	defb 0efh,0c7h,0c7h,083h,083h,001h,001h,011h,003h,001h,001h,001h,003h,001h,001h,003h	; 1262  ................
	defb 0c3h,081h,003h,007h,00fh,007h,081h,0c3h,007h,003h,003h,001h,001h,003h,003h,007h	; 1272  ................
	defb 001h,001h,007h,003h,003h,007h,001h,001h,001h,001h,007h,007h,003h,003h,007h,007h	; 1282  ................
	defb 0c3h,081h,001h,007h,001h,001h,081h,0c3h,011h,011h,001h,001h,001h,001h,011h,011h	; 1292  ................
	defb 081h,081h,0c3h,0c3h,0c3h,0c3h,081h,081h,0f1h,0f1h,0f1h,0f1h,011h,001h,001h,083h	; 12a2  ................
	defb 009h,009h,009h,001h,007h,003h,009h,009h,00fh,00fh,00fh,00fh,00fh,00fh,001h,001h	; 12b2  ................
	defb 039h,039h,011h,011h,001h,001h,001h,001h,039h,019h,009h,001h,001h,001h,001h,001h	; 12c2  99......9.......
	defb 083h,001h,001h,001h,001h,001h,001h,083h,003h,001h,001h,001h,001h,003h,00fh,00fh	; 12d2  ................
	defb 083h,001h,001h,001h,001h,00bh,001h,085h,003h,001h,001h,001h,001h,003h,009h,009h	; 12e2  ................
	defb 083h,001h,001h,003h,081h,001h,001h,083h,001h,001h,001h,083h,083h,083h,083h,083h	; 12f2  ................
	defb 011h,011h,011h,001h,001h,001h,001h,083h,011h,011h,011h,011h,001h,001h,083h,0c7h	; 1302  ................
	defb 039h,039h,029h,029h,001h,001h,001h,093h,011h,001h,001h,001h,083h,001h,001h,011h	; 1312  99))............
	defb 011h,011h,001h,083h,083h,0c7h,0c7h,0c7h,001h,001h,001h,0c1h,083h,007h,001h,001h	; 1322  ................
	defb 0c7h,039h,019h,009h,001h,001h,001h,001h,083h,001h,001h,011h,011h,001h,001h,083h	; 1332  .9..............
	defb 0c3h,083h,083h,0c3h,0c3h,0c3h,081h,081h,083h,001h,001h,021h,0c3h,087h,001h,001h	; 1342  ...........!....
	defb 083h,001h,031h,0c3h,0c1h,031h,001h,083h,0e3h,0c3h,083h,003h,003h,001h,001h,0e3h	; 1352  ..1..1..........
	defb 001h,001h,00fh,003h,001h,0c1h,001h,003h,083h,001h,001h,00fh,003h,001h,001h,083h	; 1362  ................
	defb 001h,001h,001h,0c1h,0c3h,087h,087h,087h,083h,001h,001h,083h,001h,001h,001h,083h	; 1372  ................
	defb 083h,001h,001h,001h,081h,071h,001h,083h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1382  .....q..........

; ======================================================================
; CODIGO 0x1392..0x13d9  (71 bytes)
; ======================================================================


mira_la_clave:		; Ocho teclas seguidas en los creditos; si falla una, vuelve
	ei			;1392   ; las interrupciones, puestas: los halt esperan al cuadro
	ld ix,013d9h		;1393   ; fila y bit de S, P, A, B, I, L, A y O
	ld b,008h		;1397   ; 8 vueltas
	jr tecla_de_la_clave		;1399   ; compara su fila entera del teclado
mira_la_clave_1:
	call espera_una_tecla		;139b   ; hasta que se pulse la siguiente
tecla_de_la_clave:		; Compara su fila entera del teclado
	ei			;139e   ; vuelven las interrupciones, y con ellas la musica
	halt			;139f
	ld a,(ix+000h)		;13a0   ; la fila de la tecla
	di			;13a3   ; sin interrupciones mientras: que fila del teclado
	out (0aah),a		;13a4   ; que fila del teclado
	in a,(0a9h)		;13a6   ; la fila del teclado
	ei			;13a8   ; vuelven las interrupciones, y con ellas la musica
	cpl			;13a9   ; las filas van al reves: 0 es pulsada
	cp (ix+001h)		;13aa   ; tiene que estar esa y ninguna otra de su fila
	jr nz,no_es_la_clave		;13ad   ; no: sin hacer nada
	inc ix		;13af   ; IX al byte siguiente
	inc ix		;13b1   ; IX al byte siguiente
	call espera_que_suelten		;13b3   ; todas
	ld a,004h		;13b6   ; rojo oscuro
	call destello		;13b8   ; pone el borde de ese color diez cuadros
	djnz mira_la_clave_1		;13bb   ; van ocho bien: S, P, A, B, I, L, A, O
	ld a,006h		;13bd
	call destello		;13bf   ; pone el borde de ese color diez cuadros
	ld a,056h		;13c2   ; 0x56 es la marca que el juego compara antes de quitar una vida
	ld (01002h),a		;13c4   ; guarda la marca de la clave
	ret			;13c7   ; fin de tecla_de_la_clave
no_es_la_clave:		; Sin hacer nada
	ret			;13c8   ; la que se ha tocado no era la que tocaba
destello:		; Pone el borde de ese color diez cuadros
	push bc			;13c9   ; guarda BC mientras llama a color_del_borde
	call color_del_borde		;13ca   ; registro 7
	ei			;13cd   ; vuelven las interrupciones, y con ellas la musica
	ld b,00ah		;13ce   ; 10 vueltas
destello_1:
	halt			;13d0
	djnz destello_1		;13d1   ; repite desde 0x13D0, 10 vueltas: registro 7
	xor a			;13d3   ; A a cero, para registro 7
	call color_del_borde		;13d4   ; registro 7
	pop bc			;13d7   ; BC otra vez, como en 0x13C9
	ret			;13d8   ; fin de destello

; ----------------------------------------------------------------------
; DATOS clave: Fila y bit de S, P, A, B, I, L, A y O
;   0x13d9..0x13e9  (16 bytes)
DATA_clave:
	defb 0f5h,001h,0f4h,020h,0f2h,040h,0f2h,080h,0f3h,040h,0f4h,002h,0f2h,040h,0f4h,010h	; 13d9  ... .@...@...@..

; ----------------------------------------------------------------------
; DATOS texto_para_el_casete: Columna, linea, color y letras
;   0x13e9..0x13fb  (18 bytes)
DATA_texto_para_el_casete:
	defb 009h,006h,010h,050h,041h,052h,041h,020h,045h,04ch,020h,043h,041h,053h,045h,054h	; 13e9  ...PARA EL CASET
	defb 0c5h,0ffh	; 13f9

; ----------------------------------------------------------------------
; DATOS texto_del_titulo: EN EL CASTILLO DE LOS FANTASMAS
;   0x13fb..0x142a  (47 bytes)
DATA_texto_del_titulo:
	defb 008h,008h,010h,020h,020h,020h,020h,020h,020h,045h,04eh,020h,020h,020h,0a0h,001h	; 13fb  ...      EN   ..
	defb 00ah,010h,045h,04ch,020h,043h,041h,053h,054h,049h,04ch,04ch,04fh,020h,044h,045h	; 140b  ..EL CASTILLO DE
	defb 020h,04ch,04fh,053h,020h,046h,041h,04eh,054h,041h,053h,04dh,041h,0d3h,0ffh	; 141b   LOS FANTASMA..

; ----------------------------------------------------------------------
; DATOS texto_pon_el_casete: Columna, linea, color y letras
;   0x142a..0x1447  (29 bytes)
DATA_texto_pon_el_casete:
	defb 004h,006h,070h,050h,04fh,04eh,020h,045h,04eh,020h,04dh,041h,052h,043h,048h,041h	; 142a  ..pPON EN MARCHA
	defb 020h,045h,04ch,020h,043h,041h,053h,045h,054h,045h,020h,0a0h,0ffh	; 143a   EL CASETE ..

; ======================================================================
; CODIGO 0x1447..0x146b  (36 bytes)
; ======================================================================


prepara_la_pantalla:		; SCREEN 2, con la VRAM limpia
	call manda_los_registros		;1447   ; los ocho del VDP
	call borra_los_puntos		;144a   ; los 16 KB
	call llena_los_nombres		;144d   ; por columnas de ocho casillas
	ld b,0f1h		;1450
	call llena_los_colores		;1452   ; todos con el valor de B
	jp enciende_la_pantalla		;1455   ; el registro 1
manda_los_registros:		; Los ocho del VDP
	ld c,099h		;1458
	ld hl,0146bh		;145a   ; del 7 al 0
	ld b,008h		;145d
manda_los_registros_1:
	outi		;145f
	ld a,b			;1461
	or 080h		;1462   ; A, con los bits de 0x80 puestos
	out (c),a		;1464
	and 07fh		;1466   ; A: solo los bits de 0x7F
	jr nz,manda_los_registros_1		;1468   ; no: atras, a 0x145F
	ret			;146a   ; fin de manda_los_registros

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Del 7 al 0
;   0x146b..0x1473  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 146b  ..6.....

; ======================================================================
; CODIGO 0x1473..0x1516  (163 bytes)
; ======================================================================


borra_los_puntos:		; Los 16 KB
	ld hl,00000h		;1473
	ld de,04000h		;1476
	ld b,000h		;1479   ; 0 vueltas
	jr llena_los_colores_1		;147b   ; adelante, a 0x1483: HL, la direccion de la VRAM
llena_los_colores:		; Todos con el valor de B
	ld hl,02000h		;147d
	ld de,01800h		;1480
llena_los_colores_1:
	call apunta_para_escribir		;1483   ; HL, la direccion de la VRAM
	ld c,098h		;1486
llena_los_colores_2:
	out (c),b		;1488
	dec de			;148a   ; DE, una vuelta menos
	ld a,d			;148b   ; queda algo en DE?
	or e			;148c   ; cero si los dos bytes de DE lo son
	jr nz,llena_los_colores_2		;148d   ; no: atras, a 0x1488
	ret			;148f   ; fin de llena_los_colores
llena_los_nombres:		; Por columnas de ocho casillas: asi un dibujo se manda seguido de arriba abajo
	ld hl,01800h		;1490
	call apunta_para_escribir		;1493   ; HL, la direccion de la VRAM
	ld a,098h		;1496
	ld b,003h		;1498   ; 3 vueltas
llena_los_nombres_1:
	xor a			;149a   ; A a cero, y sin acarreo
llena_los_nombres_2:
	out (c),a		;149b
	add a,008h		;149d   ; A + 8
	jr nc,llena_los_nombres_2		;149f   ; no: atras, a 0x149B
	inc a			;14a1
	cp 008h		;14a2   ; 8?
	jr nz,llena_los_nombres_2		;14a4   ; no: atras, a 0x149B
	djnz llena_los_nombres_1		;14a6   ; repite desde 0x149A, 3 vueltas
	ret			;14a8   ; fin de llena_los_nombres
enciende_la_pantalla:		; El registro 1
	ld c,099h		;14a9
	ld b,0e2h		;14ab
	out (c),b		;14ad
	ld b,081h		;14af
	out (c),b		;14b1
	ret			;14b3   ; fin de enciende_la_pantalla
llena_la_vram:		; BC bytes con el valor de A
	di			;14b4   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;14b5   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;14b6   ; HL, la direccion de la VRAM
	ei			;14b9   ; vuelven las interrupciones, y con ellas la musica
llena_la_vram_1:
	ex af,af'			;14ba   ; recupera el A guardado: a la VRAM
	out (098h),a		;14bb   ; a la VRAM
	ex af,af'			;14bd   ; guarda A en el otro juego
	nop			;14be
	nop			;14bf
	dec bc			;14c0   ; BC, una vuelta menos
	ld a,b			;14c1   ; queda algo en BC?
	or c			;14c2   ; cero si los dos bytes de BC lo son
	jr nz,llena_la_vram_1		;14c3   ; no: atras, a 0x14BA: a la VRAM
	ret			;14c5   ; fin de llena_la_vram
un_byte_a_vram:		; A, en HL
	di			;14c6   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;14c7   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;14c8   ; HL, la direccion de la VRAM
	ex af,af'			;14cb   ; recupera el A guardado: a la VRAM
	out (098h),a		;14cc   ; a la VRAM
	ei			;14ce   ; vuelven las interrupciones, y con ellas la musica
	ret			;14cf   ; fin de un_byte_a_vram
copia_a_vram:		; BC bytes de HL a DE
	di			;14d0   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;14d1   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;14d2   ; HL, la direccion de la VRAM
	ex de,hl			;14d5   ; HL pasa a DE: HL, la direccion de la VRAM
	ei			;14d6   ; vuelven las interrupciones, y con ellas la musica
copia_a_vram_1:
	ld a,(hl)			;14d7   ; lee el byte que toca: a la VRAM
	out (098h),a		;14d8   ; a la VRAM
	inc hl			;14da   ; HL al byte siguiente, para la proxima
	dec bc			;14db   ; BC, una vuelta menos
	ld a,b			;14dc   ; queda algo en BC?
	or c			;14dd   ; cero si los dos bytes de BC lo son
	jp nz,copia_a_vram_1		;14de   ; no: atras, a 0x14D7: a la VRAM
	ret			;14e1   ; fin de copia_a_vram
a_la_vram_de_antes:		; Igual que copia_a_vram; nadie lo llama
	di			;14e2   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;14e3   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;14e4   ; HL, la direccion de la VRAM
	ex de,hl			;14e7   ; HL pasa a DE: HL, la direccion de la VRAM
a_la_vram_de_antes_1:
	ld a,(hl)			;14e8   ; lee el byte que toca: a la VRAM
	out (098h),a		;14e9   ; a la VRAM
	inc hl			;14eb   ; HL al byte siguiente, para la proxima
	dec bc			;14ec   ; BC, una vuelta menos
	ld a,b			;14ed   ; queda algo en BC?
	or c			;14ee   ; cero si los dos bytes de BC lo son
	jp nz,a_la_vram_de_antes_1		;14ef   ; no: atras, a 0x14E8: a la VRAM
	ret			;14f2   ; fin de a_la_vram_de_antes
apunta_para_escribir:		; HL, la direccion de la VRAM
	ld a,l			;14f3
	out (099h),a		;14f4   ; al VDP
	ld a,h			;14f6
	and 03fh		;14f7   ; solo 14 bits de direccion
	or 040h		;14f9   ; bit 6: es para escribir
	out (099h),a		;14fb   ; al VDP
	ex (sp),hl			;14fd   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;14fe   ; tiempo muerto: el VDP no va mas deprisa
	ret			;14ff   ; fin de apunta_para_escribir
apunta_para_escribir_de:		; Como apunta_para_escribir, con DE; nadie lo llama
	ld a,e			;1500   ; la direccion de la VRAM, byte bajo
	out (099h),a		;1501   ; al VDP
	ld a,d			;1503   ; la direccion de la VRAM, byte alto
	and 03fh		;1504   ; solo 14 bits de direccion
	or 040h		;1506   ; bit 6: es para escribir
	out (099h),a		;1508   ; al VDP
	ex (sp),hl			;150a   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;150b   ; tiempo muerto: el VDP no va mas deprisa
	ret			;150c   ; fin de apunta_para_escribir_de
color_del_msx:		; El color del Spectrum que hay en A, traducido
	push hl			;150d   ; guarda HL: hace falta para otra cosa (el byte de color del MSX para cada uno)
	ld hl,01600h		;150e   ; el byte de color del MSX para cada uno de los 128 del Spectrum
	add a,l			;1511   ; A + el byte de color del MSX para cada uno
	ld l,a			;1512
	ld a,(hl)			;1513   ; lee el byte que toca
	pop hl			;1514   ; HL otra vez, como en 0x150D
	ret			;1515   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS resto_del_juego_1516: Lo mismo que hay ahi en el juego: se quedo en la
;   memoria al hacer la cinta
;   0x1516..0x1600  (234 bytes)
DATA_resto_del_juego_1516:
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0f9h,000h,0ffh,000h,0ffh,000h,0f6h,006h,0ffh	; 1516  ................
	defb 000h,0ffh,000h,0f9h,009h,0ffh,000h,0ffh,000h,0ffh,00fh,0ffh,000h,0ffh,000h,0fbh	; 1526  ................
	defb 00bh,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 1536  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,07fh,000h,0ffh,000h,0fdh,001h,0bfh	; 1546  ................
	defb 080h,0ffh,000h,0fah,002h,05fh,040h,0ffh,000h,0feh,002h,05fh,040h,0ffh,000h,0feh	; 1556  ....._@...._@...
	defb 002h,05fh,040h,0ffh,000h,0ffh,001h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 1566  ._@.............
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh	; 1576  ..............`.
	defb 000h,0ffh,000h,097h,090h,0ffh,000h,0feh,000h,097h,090h,0ffh,000h,0feh,000h,097h	; 1586  ................
	defb 090h,0ffh,000h,0ffh,000h,06fh,060h,0ffh,000h,0ffh,000h,09fh,000h,0ffh,000h,0ffh	; 1596  .....o`.........
	defb 000h,0ffh,000h,0ffh,000h,0feh,000h,07fh,000h,0ffh,000h,0fdh,001h,0ffh,080h,0ffh	; 15a6  ................
	defb 000h,0feh,002h,07fh,040h,0ffh,000h,0feh,002h,07fh,040h,0ffh,000h,0feh,002h,07fh	; 15b6  ....@.....@.....
	defb 040h,0ffh,000h,0ffh,001h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 15c6  @...............
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0f9h,000h,0ffh,000h,0ffh,000h,0f6h,006h,0ffh	; 15d6  ................
	defb 000h,0ffh,000h,0f9h,009h,0ffh,000h,0ffh,000h,0f9h,009h,0ffh,000h,0ffh,000h,0f9h	; 15e6  ................
	defb 009h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh	; 15f6  ..........

; ----------------------------------------------------------------------
; DATOS colores_del_msx: El byte de color del MSX para cada uno de los 128 del
;   Spectrum
;   0x1600..0x1680  (128 bytes)
DATA_colores_del_msx:
	defb 011h,041h,061h,0d1h,0c1h,051h,0a1h,0e1h,014h,044h,064h,0d4h,0c4h,054h,0a4h,0e4h	; 1600  .Aa..Q...Dd..T..
	defb 016h,046h,066h,0d6h,0c6h,056h,0a6h,0e6h,01dh,04dh,06dh,0ddh,0cdh,05dh,0adh,0edh	; 1610  .Ff..V...Mm..]..
	defb 01ch,04ch,06ch,0dch,0cch,05ch,0ach,0ech,015h,045h,065h,0d5h,0c5h,055h,0a5h,0e5h	; 1620  .Ll..\...Ee..U..
	defb 01ah,04ah,06ah,0dah,0cah,05ah,0aah,0eah,01eh,04eh,06eh,0deh,0ceh,05eh,0aeh,0eeh	; 1630  .Jj..Z...Nn..^..
	defb 011h,041h,091h,081h,021h,071h,0b1h,0f1h,014h,044h,094h,084h,024h,074h,0b4h,0f4h	; 1640  .A..!q...D..$t..
	defb 019h,049h,099h,089h,029h,079h,0b9h,0f9h,018h,048h,098h,088h,028h,078h,0b8h,0f8h	; 1650  .I..)y...H..(x..
	defb 012h,042h,092h,082h,022h,072h,0b2h,0f2h,017h,047h,097h,087h,027h,077h,0b7h,0f7h	; 1660  .B.."r...G..'w..
	defb 01bh,04bh,09bh,08bh,02bh,07bh,0bbh,0fbh,01fh,04fh,09fh,08fh,02fh,07fh,0bfh,0ffh	; 1670  .K..+{...O../...

; ======================================================================
; CODIGO 0x1680..0x16c1  (65 bytes)
; ======================================================================


pon_la_interrupcion:		; En 0x0038, y calla las voces
	ld a,0c3h		;1680
	ld hl,interrupcion_del_menu		;1682   ; la rutina: solo la musica
	ld (00038h),a		;1685
	ld (00039h),hl		;1688
	im 1		;168b
	call calla_la_musica		;168d   ; las tres voces, a nada
	ei			;1690   ; vuelven las interrupciones, y con ellas la musica
	ret			;1691   ; fin de pon_la_interrupcion
interrupcion_del_menu:		; Solo la musica
	di			;1692   ; sin interrupciones mientras: al VDP
	push af			;1693   ; guarda A y banderas mientras llama a toca_la_musica
	in a,(099h)		;1694   ; al VDP
	and a			;1696   ; es cero? (al VDP)
	jp p,interrupcion_del_menu_1		;1697   ; segun el signo, adelante
	push hl			;169a   ; guarda HL mientras llama a toca_la_musica
	push de			;169b   ; guarda DE mientras llama a toca_la_musica
	push bc			;169c   ; guarda BC mientras llama a toca_la_musica
	exx			;169d   ; cambia al otro juego de registros
	ex af,af'			;169e   ; guarda A en el otro juego
	push af			;169f   ; guarda A y banderas mientras llama a toca_la_musica
	push hl			;16a0   ; guarda HL mientras llama a toca_la_musica
	push de			;16a1   ; guarda DE mientras llama a toca_la_musica
	push bc			;16a2   ; guarda BC mientras llama a toca_la_musica
	push ix		;16a3   ; guarda IX mientras llama a toca_la_musica
	push iy		;16a5   ; guarda IY mientras llama a toca_la_musica
	call toca_la_musica		;16a7   ; las tres voces, la envolvente del ruido y al PSG
	pop iy		;16aa   ; IY otra vez, como en 0x16A5
	pop ix		;16ac   ; IX otra vez, como en 0x16A3
	pop bc			;16ae   ; BC otra vez, como en 0x16A2
	pop de			;16af   ; DE otra vez, como en 0x16A1
	pop hl			;16b0   ; HL otra vez, como en 0x16A0
	pop af			;16b1   ; A y banderas otra vez, como en 0x169F
	ex af,af'			;16b2   ; recupera el A guardado
	exx			;16b3   ; vuelve a los de antes
	pop bc			;16b4   ; BC otra vez, como en 0x169C
	pop de			;16b5   ; DE otra vez, como en 0x169B
	pop hl			;16b6   ; HL otra vez, como en 0x169A
interrupcion_del_menu_1:
	pop af			;16b7   ; A y banderas otra vez, como en 0x1693
	ei			;16b8   ; vuelven las interrupciones, y con ellas la musica
	ret			;16b9   ; fin de interrupcion_del_menu
color_del_borde:		; Registro 7
	out (099h),a		;16ba   ; al VDP
	ld a,087h		;16bc
	out (099h),a		;16be   ; al VDP
	ret			;16c0   ; fin de color_del_borde

; ----------------------------------------------------------------------
; DATOS hueco_16C1: A cero
;   0x16c1..0x16c2  (1 bytes)
DATA_hueco_16C1:
	defb 000h	; 16c1

; ======================================================================
; CODIGO 0x16c2..0x176b  (169 bytes)
; ======================================================================


empieza:		; PARA EL CASETE, los creditos y el menu
	ld (0176dh),sp		;16c2   ; la pila del lector, para volver a el
	ld sp,00fffh		;16c6   ; la del menu, por debajo de 0x1000
	call prepara_la_pantalla		;16c9   ; SCREEN 2, con la VRAM limpia
	call pon_la_interrupcion		;16cc   ; en 0x0038, y calla las voces
	call empieza_la_musica		;16cf   ; sus tres voces
	ei			;16d2   ; vuelven las interrupciones, y con ellas la musica
	xor a			;16d3   ; A a cero, para puntos y colores
	call borra_la_pantalla		;16d4   ; puntos y colores
	ld ix,013e9h		;16d7   ; columna, linea, color y letras
	call escribe_los_textos		;16db   ; columna, linea y texto, hasta un 0xFF
	call espera_un_rato		;16de   ; sesenta y cuatro cuadros, o hasta que se toca algo
	call espera_un_rato		;16e1   ; sesenta y cuatro cuadros, o hasta que se toca algo
creditos:		; El rotulo y quien lo hizo, hasta que se toca algo
	xor a			;16e4   ; A a cero, para puntos y colores
	call borra_la_pantalla		;16e5   ; puntos y colores
	ld hl,0184ah		;16e8   ; el MAD MIX 2, 8 filas de 13 casillas
	ld b,000h		;16eb   ; B y C: columna 9 de la pantalla, arriba del todo
	ld c,048h		;16ed
	ld d,008h		;16ef
	ld e,00dh		;16f1   ; el rotulo: 13 casillas de ancho
	push de			;16f3   ; guarda DE, que saldra en BC
	call ensenia_un_dibujo		;16f4   ; D filas de E casillas, de la memoria a la VRAM
	pop bc			;16f7   ; BC, con lo que habia en DE
	ld hl,01b8ah		;16f8   ; del Spectrum
	ld de,02240h		;16fb
	call colores_de_un_dibujo		;16fe   ; los del Spectrum, pasados a los del MSX
	call espera_un_rato		;1701   ; sesenta y cuatro cuadros, o hasta que se toca algo
	ld ix,013fbh		;1704   ; EN EL CASTILLO DE LOS FANTASMAS
	call escribe_los_textos		;1708   ; columna, linea y texto, hasta un 0xFF
	call espera_un_rato		;170b   ; sesenta y cuatro cuadros, o hasta que se toca algo
	ld ix,017b8h		;170e   ; programa, graficos y musica
	call escribe_los_textos		;1712   ; columna, linea y texto, hasta un 0xFF
	call espera_un_rato		;1715   ; sesenta y cuatro cuadros, o hasta que se toca algo
	call espera_un_rato		;1718   ; sesenta y cuatro cuadros, o hasta que se toca algo
	call espera_un_rato		;171b   ; sesenta y cuatro cuadros, o hasta que se toca algo
	call espera_un_rato		;171e   ; sesenta y cuatro cuadros, o hasta que se toca algo
	call espera_un_rato		;1721   ; sesenta y cuatro cuadros, o hasta que se toca algo
	xor a			;1724   ; A a cero, para puntos y colores
	call borra_la_pantalla		;1725   ; puntos y colores
menu:		; Teclado o palanca, elegir teclas y empezar
	call pon_el_mando_elegido		;1728   ; copia TECLADO o JOYSTICK dentro del menu
	call espera_que_suelten		;172b   ; todas
	ld hl,00080h		;172e   ; 128 vueltas sin tocar nada
mira_el_menu:		; Si no se toca nada en un rato, vuelven los creditos
	ld (0176bh),hl		;1731   ; guarda la cuenta para que vuelvan los creditos
	ld ix,01805h		;1734   ; lo elegido se copia dentro
	call han_tocado_algo_1		;1738   ; adelante, a 0x2132: el principio de la partitura
	call mira_el_1_al_5		;173b   ; las opciones del menu, un bit por cada una
	bit 0,e		;173e   ; el 1 y el 0 van en bits distintos de E
	jp nz,empieza_el_juego		;1740   ; el 0: a jugar
	bit 3,e		;1743   ; bit 3 de E?
	jr z,mira_el_menu_1		;1745   ; no: adelante, a 0x1751: el 1: cambia entre teclado y palanca
	xor a			;1747   ; A a cero, para puntos y colores
	call borra_la_pantalla		;1748   ; puntos y colores
	call redefine_y_vuelve_al_teclado		;174b   ; el 2: elegir teclas
	jp menu		;174e   ; teclado o palanca, elegir teclas y empezar
mira_el_menu_1:
	bit 4,e		;1751   ; bit 4 de E?
	jr z,se_cansa_de_esperar		;1753   ; no: descuenta y sigue
	ld hl,01000h		;1755   ; el 1: cambia entre teclado y palanca
	ld a,(hl)			;1758   ; lee si se juega con la palanca
	inc a			;1759   ; si se juega con la palanca + 1
	and 001h		;175a   ; entre 0 y 1
	ld (hl),a			;175c   ; lo guarda en si se juega con la palanca
	jr menu		;175d   ; teclado o palanca, elegir teclas y empezar
se_cansa_de_esperar:		; Descuenta y sigue
	ld hl,(0176bh)		;175f   ; la cuenta para que vuelvan los creditos
	dec hl			;1762   ; HL, al byte de antes de la cuenta para que vuelvan los creditos
	ld a,h			;1763   ; queda algo en HL?
	or l			;1764   ; cero si los dos bytes de HL lo son
	jp nz,mira_el_menu		;1765   ; no: si no se toca nada en un rato, vuelven los creditos
	jp creditos		;1768   ; el rotulo y quien lo hizo, hasta que se toca algo

; ----------------------------------------------------------------------
; DATOS variables_176B: la cuenta para que vuelvan los creditos; la pila del
;   lector
;   0x176b..0x176f  (4 bytes)
DATA_variables_176B:
	defb 000h,000h,000h,000h	; 176b

; ======================================================================
; CODIGO 0x176f..0x17b8  (73 bytes)
; ======================================================================


pon_el_mando_elegido:		; Copia TECLADO o JOYSTICK dentro del menu
	ld a,(01000h)		;176f   ; si se juega con la palanca
	ld hl,01836h		;1772   ; TECLADO y JOYSTICK
	ld bc,0000ah		;1775   ; diez letras cada uno
	and a			;1778   ; es cero? (si se juega con la palanca)
	jr z,pon_el_mando_elegido_2		;1779   ; si: adelante, a 0x177F: lo elegido se copia dentro
pon_el_mando_elegido_1:
	add hl,bc			;177b   ; salta los diez de TECLADO
	dec a			;177c
	jr nz,pon_el_mando_elegido_1		;177d   ; no: atras, a 0x177B: salta los diez de TECLADO
pon_el_mando_elegido_2:
	ld de,01808h		;177f
	ldir		;1782   ; copia TECLADO y JOYSTICK
	ld ix,01805h		;1784   ; lo elegido se copia dentro
	call han_tocado_algo_1		;1788   ; adelante, a 0x2132: el principio de la partitura
	ret			;178b   ; fin de pon_el_mando_elegido
empieza_el_juego:		; Pide el casete, ensenia el dibujo y vuelve al lector
	call calla_la_musica		;178c   ; sin musica desde aqui
	xor a			;178f   ; A a cero, para puntos y colores
	call borra_la_pantalla		;1790   ; puntos y colores
	ld ix,0142ah		;1793   ; PON EN MARCHA EL CASETE
	call escribe_los_textos		;1797   ; columna, linea y texto, hasta un 0xFF
	call espera_un_rato		;179a   ; sesenta y cuatro cuadros, o hasta que se toca algo
	call pantalla_de_mientras_carga		;179d   ; el dibujo en blanco y negro que se queda hasta que entra el juego
	di			;17a0   ; sin interrupciones mientras: y el lector sigue con las dos mitades
	ld sp,(0176dh)		;17a1   ; y el lector sigue con las dos mitades del juego
	ret			;17a5   ; fin de empieza_el_juego
espera_un_rato:		; Sesenta y cuatro cuadros, o hasta que se toca algo
	ei			;17a6   ; vuelven las interrupciones, y con ellas la musica
	ld b,064h		;17a7   ; poco mas de un segundo
espera_un_rato_1:
	halt			;17a9
	call hay_alguna_tecla		;17aa   ; mira las nueve filas
	jr nz,han_tocado_algo		;17ad   ; no: puede ser la clave
	djnz espera_un_rato_1		;17af   ; repite desde 0x17A9, 100 vueltas: mira las nueve filas
	ret			;17b1   ; fin de espera_un_rato
han_tocado_algo:		; Puede ser la clave
	call mira_la_clave		;17b2   ; ocho teclas seguidas en los creditos
	jp espera_que_suelten		;17b5   ; todas

; ----------------------------------------------------------------------
; DATOS texto_de_los_creditos: Programa, graficos y musica
;   0x17b8..0x1805  (77 bytes)
DATA_texto_de_los_creditos:
	defb 009h,00eh,038h,020h,020h,050h,052h,04fh,047h,052h,041h,04dh,0c1h,009h,00fh,078h	; 17b8  ..8  PROGRAM...x
	defb 052h,041h,046h,041h,059h,04fh,020h,047h,04fh,04dh,045h,0dah,009h,012h,020h,020h	; 17c8  RAFAYO GOME...  
	defb 020h,047h,052h,041h,046h,049h,043h,04fh,053h,0a0h,009h,013h,060h,020h,020h,020h	; 17d8   GRAFICOS...`   
	defb 020h,041h,043h,045h,0a0h,009h,015h,018h,020h,020h,020h,04dh,055h,053h,049h,043h	; 17e8   ACE....   MUSIC
	defb 041h,0a0h,009h,016h,058h,020h,020h,020h,020h,054h,050h,0cdh,0ffh	; 17f8  A...X    TP..

; ----------------------------------------------------------------------
; DATOS texto_del_menu: Lo elegido se copia dentro
;   0x1805..0x1836  (49 bytes)
DATA_texto_del_menu:
	defb 005h,006h,050h,031h,020h,054h,045h,043h,04ch,041h,044h,04fh,0a0h,005h,00bh,070h	; 1805  ..P1 TECLADO...p
	defb 032h,020h,052h,045h,044h,045h,046h,049h,04eh,0c5h,005h,00eh,070h,020h,020h,054h	; 1815  2 REDEFIN...p  T
	defb 045h,043h,04ch,041h,053h,0a0h,005h,013h,060h,030h,020h,053h,054h,041h,052h,0d4h	; 1825  ECLAS...`0 STAR.
	defb 0ffh	; 1835

; ----------------------------------------------------------------------
; DATOS los_dos_mandos: TECLADO y JOYSTICK
;   0x1836..0x184a  (20 bytes)
DATA_los_dos_mandos:
	defb 031h,020h,054h,045h,043h,04ch,041h,044h,04fh,0a0h,031h,020h,04ah,04fh,059h,053h	; 1836  1 TECLADO.1 JOYS
	defb 054h,049h,043h,0cbh	; 1846

; ----------------------------------------------------------------------
; DATOS rotulo: El MAD MIX 2, 8 filas de 13 casillas
;   0x184a..0x1b8a  (832 bytes)
DATA_rotulo:
	defb 0ffh,0ffh,0ffh,0ffh,0c1h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 184a  ................
	defb 0ffh,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,03fh	; 185a  ...............?
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,03fh,0ffh,0ffh,0f7h	; 186a  ............?...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,01fh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh	; 187a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0f0h,000h,01fh,0ffh,0ffh,0c7h,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh	; 188a  ................
	defb 0ffh,0f8h,000h,01fh,0ffh,0ffh,087h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0f8h,008h	; 189a  .......?........
	defb 00fh,0ffh,0ffh,006h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0fch,078h,00fh,0ffh,0ffh	; 18aa  ....?.......x...
	defb 004h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0fdh,0e0h,00fh,0ffh,0fdh,004h,03fh,0ffh	; 18ba  .?............?.
	defb 0ffh,0ffh,0ffh,0ffh,0f8h,07fh,080h,00fh,0ffh,0f9h,004h,03fh,0cfh,0ffh,0ffh,0ffh	; 18ca  ...........?....
	defb 0ffh,0f8h,03eh,000h,00fh,0ffh,0f1h,004h,03fh,083h,0ffh,0ffh,0ffh,0ffh,0f8h,01eh	; 18da  ..>.....?.......
	defb 000h,01fh,0ffh,0e1h,004h,03fh,083h,0ffh,0ffh,0ffh,0bfh,0f8h,00fh,000h,01fh,0ffh	; 18ea  .....?..........
	defb 0c1h,004h,03fh,003h,03fh,0ffh,0ffh,09fh,0f8h,027h,000h,03fh,0ffh,081h,004h,03fh	; 18fa  ..?.?....'.?...?
	defb 007h,00fh,0ffh,0f7h,08fh,0f8h,0e3h,080h,0ffh,0ffh,0e1h,004h,03eh,007h,007h,0ffh	; 190a  ............>...
	defb 0f3h,087h,0fbh,081h,087h,00fh,0ffh,0f9h,004h,03eh,00fh,087h,0ffh,0f1h,083h,0ffh	; 191a  .........>......
	defb 000h,0dfh,00fh,0ffh,0ffh,004h,03ch,00fh,087h,0ffh,0f0h,083h,0f9h,0c0h,07fh,00fh	; 192a  ......<.........
	defb 0ffh,0ffh,084h,03ch,01fh,083h,0ffh,0f0h,082h,0f8h,071h,0ffh,01fh,0ffh,0ffh,0e4h	; 193a  ...<......q.....
	defb 038h,01fh,0c3h,0ffh,0f0h,082h,078h,01fh,0ffh,01fh,0feh,0ffh,0fch,038h,03fh,0c3h	; 194a  8.....x......8?.
	defb 0f7h,0f0h,082h,038h,01fh,0ffh,01fh,0feh,0ffh,0feh,030h,03fh,0c7h,087h,0f0h,082h	; 195a  ...8......0?....
	defb 018h,07fh,0ffh,01fh,0feh,0ffh,0ffh,0b0h,07fh,0fch,00fh,0f0h,082h,008h,0ffh,0ffh	; 196a  ................
	defb 03fh,0fch,0ffh,0ffh,0e0h,07fh,0e0h,00fh,0f0h,082h,00fh,000h,0ffh,0f1h,01fh,0ffh	; 197a  ?...............
	defb 0ffh,0f8h,0ffh,000h,01fh,0f0h,082h,03fh,000h,0ffh,0c1h,007h,0ffh,0ffh,0feh,0f8h	; 198a  .......?........
	defb 000h,01fh,0f0h,082h,0ffh,000h,0ffh,001h,001h,0ffh,0ffh,0ffh,080h,000h,0ffh,0f0h	; 199a  ................
	defb 083h,0ffh,000h,0feh,001h,000h,0ffh,0ffh,0ffh,0e0h,000h,07fh,0f0h,08fh,0ffh,000h	; 19aa  ................
	defb 0fch,001h,000h,07fh,0ffh,0ffh,0f8h,070h,07fh,0f0h,0bfh,0ffh,000h,0fch,001h,000h	; 19ba  .......p........
	defb 07fh,0ffh,0ffh,0ffh,0f0h,0ffh,0f0h,0ffh,0ffh,000h,0f8h,001h,000h,03fh,0ffh,0ffh	; 19ca  .............?..
	defb 0ffh,0f8h,0ffh,0f3h,0ffh,0ffh,000h,0f8h,001h,000h,03fh,0ffh,0ffh,0ffh,0f8h,0ffh	; 19da  ..........?.....
	defb 0f0h,000h,000h,000h,0f0h,001h,000h,01fh,0ffh,0ffh,0ffh,0f8h,0ffh,0fch,000h,000h	; 19ea  ................
	defb 000h,0f0h,001h,000h,01fh,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,000h,000h,000h,0f0h,001h	; 19fa  ................
	defb 000h,01fh,0ffh,0ffh,0ffh,0c0h,0ffh,0ffh,0c0h,000h,000h,0f0h,001h,000h,01fh,0ffh	; 1a0a  ................
	defb 0ffh,0feh,000h,0ffh,0ffh,0f8h,000h,000h,0ffh,0ffh,000h,03fh,0ffh,0ffh,0f0h,000h	; 1a1a  ...........?....
	defb 0ffh,0ffh,0feh,000h,000h,0ffh,0ffh,000h,03fh,0ffh,0ffh,080h,000h,0ffh,0ffh,0ffh	; 1a2a  ........?.......
	defb 0c0h,000h,0ffh,0feh,000h,03fh,0ffh,0fch,000h,000h,0ffh,0ffh,0ffh,0f0h,000h,0ffh	; 1a3a  .....?..........
	defb 0feh,000h,07fh,0ffh,0e0h,000h,000h,0ffh,0ffh,0ffh,0feh,000h,042h,0fch,000h,0dfh	; 1a4a  ............B...
	defb 0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,085h,015h,0f8h,000h,0edh,0f8h,0ffh,0ffh	; 1a5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0abh,0f8h,001h,0bah,080h,0ffh,0ffh,0ffh,0ffh,0ffh	; 1a6a  ................
	defb 0ffh,0ffh,0fdh,05eh,0f0h,003h,054h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1a7a  ...^..T.........
	defb 0afh,0e0h,003h,0a0h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e7h,0e0h,007h	; 1a8a  ................
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0c0h,00fh,000h,000h,0ffh	; 1a9a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,00fh,000h,000h,0ffh,0ffh,0ffh,0ffh	; 1aaa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,080h,010h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1aba  ................
	defb 0ffh,0ffh,000h,020h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h	; 1aca  ... ............
	defb 020h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,040h,01fh,0ffh	; 1ada   ............@..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,080h,01fh,0ffh,0ffh,0ffh,0ffh	; 1aea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,080h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1afa  ................
	defb 0ffh,0ffh,0f8h,001h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h	; 1b0a  ................
	defb 002h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1b1a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,03fh,0ffh,0ffh,0ffh	; 1b2a  ............?...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,010h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1b3a  ................
	defb 0ffh,0ffh,0ffh,0ffh,081h,04fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1b4a  .....O..........
	defb 0ffh,0eah,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh	; 1b5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh	; 1b6a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1b7a  ................

; ----------------------------------------------------------------------
; DATOS colores_del_rotulo: Del Spectrum
;   0x1b8a..0x1bf2  (104 bytes)
DATA_colores_del_rotulo:
	defb 078h,078h,078h,078h,078h,078h,068h,078h,078h,070h,078h,078h,078h,078h,068h,078h	; 1b8a  xxxxxxhxxpxxxxhx
	defb 068h,078h,078h,068h,068h,078h,070h,070h,078h,078h,078h,068h,078h,069h,079h,048h	; 1b9a  hxxhhxppxxxhxiyH
	defb 048h,069h,079h,070h,070h,078h,070h,078h,069h,079h,048h,071h,071h,079h,079h,071h	; 1baa  HiyppxpxiyHqqyyq
	defb 071h,071h,071h,070h,048h,048h,048h,048h,071h,070h,078h,079h,071h,041h,041h,041h	; 1bba  qqqpHHHHqpxyqAAA
	defb 078h,078h,078h,048h,048h,008h,078h,078h,041h,041h,078h,078h,078h,078h,078h,078h	; 1bca  xxxHH.xxAAxxxxxx
	defb 078h,078h,078h,078h,070h,070h,078h,078h,078h,078h,078h,078h,078h,078h,078h,048h	; 1bda  xxxxppxxxxxxxxxH
	defb 048h,048h,048h,078h,078h,078h,078h,078h	; 1bea  HHHxxxxx

; ----------------------------------------------------------------------
; DATOS letras_grandes: De la A a la Z, 32 bytes cada una
;   0x1bf2..0x1f32  (832 bytes)
DATA_letras_grandes:
	defb 0ffh,0ffh,0fch,03fh,0fch,03fh,0f8h,01fh,0f8h,01fh,0f0h,00fh,0f0h,00fh,0e0h,007h	; 1bf2  ...?.?..........
	defb 0e0h,007h,0c0h,003h,0c0h,003h,087h,0e1h,082h,001h,081h,001h,080h,081h,0ffh,0ffh	; 1c02  ................
	defb 0ffh,0ffh,080h,00fh,080h,007h,080h,003h,080h,001h,0ffh,001h,080h,003h,080h,007h	; 1c12  ................
	defb 080h,007h,080h,003h,0ffh,001h,080h,001h,080h,003h,080h,007h,080h,00fh,0ffh,0ffh	; 1c22  ................
	defb 0ffh,0ffh,0f8h,01fh,0e0h,007h,0c0h,003h,0c0h,00fh,080h,03fh,080h,0ffh,083h,0ffh	; 1c32  ...........?....
	defb 083h,0ffh,080h,0ffh,080h,03fh,0c0h,00fh,0c0h,003h,0e0h,007h,0f8h,01fh,0ffh,0ffh	; 1c42  .....?..........
	defb 0ffh,0ffh,080h,00fh,080h,007h,080h,003h,080h,001h,080h,001h,080h,001h,080h,001h	; 1c52  ................
	defb 0ffh,001h,080h,001h,080h,001h,080h,001h,080h,003h,080h,007h,080h,00fh,0ffh,0ffh	; 1c62  ................
	defb 0ffh,0ffh,080h,07fh,080h,07fh,080h,07fh,0ffh,0ffh,083h,0ffh,082h,01fh,082h,01fh	; 1c72  ................
	defb 082h,01fh,082h,01fh,083h,0ffh,083h,0ffh,080h,001h,080h,001h,080h,001h,0ffh,0ffh	; 1c82  ................
	defb 0ffh,0ffh,080h,001h,080h,001h,080h,001h,0ffh,0ffh,083h,0ffh,082h,01fh,082h,01fh	; 1c92  ................
	defb 082h,01fh,082h,01fh,083h,0ffh,083h,0ffh,083h,0ffh,083h,0ffh,083h,0ffh,0ffh,0ffh	; 1ca2  ................
	defb 0ffh,0ffh,0f0h,00fh,0e0h,00fh,0c0h,00fh,080h,00fh,080h,00fh,080h,00fh,080h,00fh	; 1cb2  ................
	defb 081h,0ffh,081h,001h,081h,001h,080h,001h,0c0h,001h,0e0h,001h,0f0h,001h,0ffh,0ffh	; 1cc2  ................
	defb 0ffh,0ffh,083h,0c1h,083h,0c1h,083h,0c1h,083h,0c1h,083h,0c1h,082h,041h,082h,041h	; 1cd2  .............A.A
	defb 082h,041h,082h,041h,083h,0c1h,083h,0c1h,083h,0c1h,083h,0c1h,083h,0c1h,0ffh,0ffh	; 1ce2  .A.A............
	defb 0ffh,0ffh,0f8h,01fh,0f8h,01fh,0f8h,01fh,0f8h,01fh,0ffh,0ffh,0f8h,01fh,0f8h,01fh	; 1cf2  ................
	defb 0f8h,01fh,0f8h,01fh,0f8h,01fh,0f8h,01fh,0f8h,01fh,0f8h,01fh,0f8h,01fh,0ffh,0ffh	; 1d02  ................
	defb 0ffh,0ffh,0ffh,081h,0ffh,081h,0ffh,081h,0ffh,081h,0ffh,0ffh,0ffh,081h,0ffh,081h	; 1d12  ................
	defb 083h,081h,083h,081h,081h,001h,080h,001h,0c0h,003h,0e0h,007h,0f0h,00fh,0ffh,0ffh	; 1d22  ................
	defb 0ffh,0ffh,081h,081h,081h,081h,081h,001h,081h,003h,081h,007h,081h,00fh,081h,01fh	; 1d32  ................
	defb 081h,03fh,081h,04fh,081h,087h,081h,003h,081h,001h,081h,081h,081h,081h,0ffh,0ffh	; 1d42  .?.O............
	defb 0ffh,0ffh,081h,0ffh,081h,0ffh,081h,0ffh,081h,0ffh,0ffh,0ffh,081h,0ffh,081h,0ffh	; 1d52  ................
	defb 081h,0ffh,081h,0ffh,081h,0ffh,081h,0ffh,080h,001h,080h,001h,080h,001h,0ffh,0ffh	; 1d62  ................
	defb 0ffh,0ffh,0f1h,0cfh,0f0h,08fh,0e0h,087h,0e1h,007h,0e1h,007h,0e1h,007h,0e1h,007h	; 1d72  ................
	defb 0c1h,00bh,0c2h,00bh,0c2h,013h,0c2h,013h,084h,011h,084h,021h,084h,021h,0ffh,0ffh	; 1d82  ...........!.!..
	defb 0ffh,0ffh,087h,081h,083h,081h,081h,081h,080h,081h,0c0h,041h,0a0h,021h,090h,011h	; 1d92  ...........A.!..
	defb 088h,009h,084h,005h,082h,003h,081h,001h,081h,081h,081h,0c1h,081h,0e1h,0ffh,0ffh	; 1da2  ................
	defb 0ffh,0ffh,0f0h,00fh,0e0h,007h,0c0h,003h,080h,001h,081h,081h,081h,081h,081h,081h	; 1db2  ................
	defb 081h,081h,081h,081h,081h,081h,080h,001h,0c0h,003h,0e0h,007h,0f0h,00fh,0ffh,0ffh	; 1dc2  ................
	defb 0ffh,0ffh,080h,00fh,080h,007h,080h,003h,080h,001h,0ffh,081h,082h,003h,082h,007h	; 1dd2  ................
	defb 082h,00fh,083h,0ffh,083h,0ffh,083h,0ffh,083h,0ffh,083h,0ffh,083h,0ffh,0ffh,0ffh	; 1de2  ................
	defb 0ffh,0ffh,0f0h,00fh,0e0h,007h,0c0h,003h,080h,001h,081h,081h,081h,081h,081h,081h	; 1df2  ................
	defb 081h,081h,081h,081h,081h,0bfh,080h,021h,0c0h,021h,0e0h,021h,0f0h,021h,0ffh,0ffh	; 1e02  .......!.!.!.!..
	defb 0ffh,0ffh,080h,00fh,080h,007h,080h,003h,080h,001h,0ffh,081h,082h,003h,082h,007h	; 1e12  ................
	defb 082h,00fh,082h,007h,082h,003h,083h,003h,083h,081h,083h,081h,083h,0c1h,0ffh,0ffh	; 1e22  ................
	defb 0ffh,0ffh,0f0h,00fh,0e0h,007h,0c0h,003h,080h,001h,080h,001h,0c0h,0ffh,0e0h,00fh	; 1e32  ................
	defb 0f0h,007h,0ffh,003h,080h,001h,080h,001h,0c0h,003h,0e0h,007h,0f0h,00fh,0ffh,0ffh	; 1e42  ................
	defb 0ffh,0ffh,080h,001h,080h,001h,080h,001h,080h,001h,080h,001h,0ffh,0ffh,0f8h,01fh	; 1e52  ................
	defb 0f8h,01fh,0f8h,01fh,0f8h,01fh,0f8h,01fh,0f8h,01fh,0f8h,01fh,0f8h,01fh,0ffh,0ffh	; 1e62  ................
	defb 0ffh,0ffh,081h,003h,081h,003h,081h,003h,081h,003h,081h,003h,081h,003h,080h,003h	; 1e72  ................
	defb 080h,003h,080h,003h,080h,003h,080h,003h,0c0h,007h,0e0h,00fh,0f0h,01fh,0ffh,0ffh	; 1e82  ................
	defb 0ffh,0ffh,081h,081h,081h,081h,081h,081h,081h,081h,0c1h,003h,0c2h,003h,0e4h,007h	; 1e92  ................
	defb 0e8h,007h,0f0h,00fh,0f0h,00fh,0f8h,01fh,0f8h,01fh,0fch,03fh,0fch,03fh,0ffh,0ffh	; 1ea2  ...........?.?..
	defb 0ffh,0ffh,084h,021h,084h,021h,084h,011h,0c2h,013h,0c2h,013h,0c2h,00bh,0c1h,00bh	; 1eb2  ...!.!..........
	defb 0e1h,007h,0e1h,007h,0e1h,007h,0e1h,007h,0e0h,087h,0f0h,08fh,0f1h,0cfh,0ffh,0ffh	; 1ec2  ................
	defb 0ffh,0ffh,087h,0e1h,083h,0c1h,081h,081h,0c1h,001h,0e2h,001h,0f4h,003h,0f8h,007h	; 1ed2  ................
	defb 0f0h,00fh,0e0h,017h,0c0h,023h,080h,041h,080h,081h,081h,0c1h,081h,0e1h,0ffh,0ffh	; 1ee2  .....#.A........
	defb 0ffh,0ffh,087h,0f1h,083h,0e1h,081h,0c1h,0c0h,081h,0e1h,003h,0f2h,007h,0fch,00fh	; 1ef2  ................
	defb 0fch,01fh,0fch,02fh,0fch,04fh,0fch,08fh,0fdh,00fh,0feh,00fh,0fch,00fh,0ffh,0ffh	; 1f02  .../.O..........
	defb 0ffh,0ffh,080h,041h,080h,081h,081h,001h,082h,001h,084h,001h,0f8h,003h,0f0h,007h	; 1f12  ...A............
	defb 0e0h,00fh,0c0h,01fh,080h,021h,080h,041h,080h,081h,081h,001h,082h,001h,0ffh,0ffh	; 1f22  .....!.A........

; ----------------------------------------------------------------------
; DATOS letras_grandes_que_faltan: Lo que cae entre la Z y las cifras
;   0x1f32..0x2112  (480 bytes)
DATA_letras_grandes_que_faltan:
	defb 03fh,0fch,07fh,0feh,0ffh,0ffh,0ffh,0ffh,080h,003h,080h,003h,080h,00fh,080h,03fh	; 1f32  ?..............?
	defb 080h,05fh,081h,007h,086h,001h,09fh,083h,0ffh,0efh,0ffh,0ffh,07fh,0feh,03fh,0fch	; 1f42  ._............?.
	defb 03fh,0fch,07fh,0feh,0ffh,0ffh,0f7h,0ffh,0c1h,0f9h,080h,061h,0e0h,081h,0fah,001h	; 1f52  ?..........a....
	defb 0fch,001h,0f0h,001h,0c0h,001h,0c0h,001h,0ffh,0ffh,0ffh,0ffh,07fh,0feh,03fh,0fch	; 1f62  ..............?.
	defb 03fh,0fch,07fh,0feh,0ffh,0ffh,0ffh,0efh,09fh,083h,086h,001h,081h,007h,080h,05fh	; 1f72  ?.............._
	defb 080h,03fh,080h,00fh,080h,003h,080h,003h,0ffh,0ffh,0ffh,0ffh,07fh,0feh,03fh,0fch	; 1f82  .?............?.
	defb 03fh,0fch,07fh,0feh,0ffh,0ffh,0ffh,0ffh,0c0h,001h,0c0h,001h,0f0h,001h,0fch,001h	; 1f92  ?...............
	defb 0fah,001h,0e0h,081h,080h,061h,0c1h,0f9h,0f7h,0ffh,0ffh,0ffh,07fh,0feh,03fh,0fch	; 1fa2  .....a........?.
	defb 0ffh,0ffh,0f0h,00fh,0e0h,007h,0c0h,003h,080h,001h,081h,081h,081h,081h,081h,081h	; 1fb2  ................
	defb 081h,081h,081h,081h,081h,081h,080h,001h,0c0h,003h,0e0h,007h,0f0h,00fh,0ffh,0ffh	; 1fc2  ................
	defb 0ffh,0ffh,0f8h,00fh,0f0h,00fh,0e0h,00fh,0e0h,00fh,0e0h,00fh,0e0h,00fh,0f8h,00fh	; 1fd2  ................
	defb 0f8h,00fh,0f8h,00fh,0f8h,00fh,0f8h,00fh,0f8h,00fh,0f8h,00fh,0f8h,00fh,0ffh,0ffh	; 1fe2  ................
	defb 0ffh,0ffh,0f0h,00fh,0e0h,007h,0c0h,003h,080h,001h,080h,001h,0f8h,003h,0f0h,007h	; 1ff2  ................
	defb 0e0h,00fh,0c0h,01fh,080h,001h,080h,001h,080h,001h,080h,001h,080h,001h,0ffh,0ffh	; 2002  ................
	defb 0ffh,0ffh,080h,00fh,080h,007h,080h,003h,0f8h,001h,0f8h,001h,0c0h,003h,0c0h,007h	; 2012  ................
	defb 0c0h,007h,0c0h,003h,0f8h,001h,0f8h,001h,080h,003h,080h,007h,080h,00fh,0ffh,0ffh	; 2022  ................
	defb 0ffh,0ffh,0feh,007h,0fch,007h,0f8h,007h,0f0h,007h,0e0h,007h,0c0h,007h,081h,007h	; 2032  ................
	defb 083h,007h,080h,001h,080h,001h,080h,001h,080h,001h,0ffh,007h,0ffh,007h,0ffh,0ffh	; 2042  ................
	defb 0ffh,0ffh,080h,001h,080h,001h,080h,001h,080h,001h,080h,001h,080h,07fh,080h,00fh	; 2052  ................
	defb 080h,007h,0f8h,003h,080h,001h,080h,001h,0c0h,003h,0e0h,007h,0f0h,00fh,0ffh,0ffh	; 2062  ................
	defb 0ffh,0ffh,0f0h,00fh,0e0h,007h,0c0h,003h,080h,001h,080h,001h,080h,07fh,080h,07fh	; 2072  ................
	defb 080h,001h,083h,001h,083h,001h,080h,001h,0c0h,003h,0e0h,007h,0f0h,00fh,0ffh,0ffh	; 2082  ................
	defb 0ffh,0ffh,080h,001h,080h,001h,080h,001h,080h,001h,080h,001h,0feh,003h,0fch,007h	; 2092  ................
	defb 0f8h,00fh,0f8h,01fh,0f8h,01fh,0f8h,01fh,0f8h,01fh,0f8h,01fh,0f8h,01fh,0ffh,0ffh	; 20a2  ................
	defb 0ffh,0ffh,0f0h,00fh,0e0h,007h,0c0h,003h,081h,081h,081h,081h,0c0h,003h,0e0h,007h	; 20b2  ................
	defb 0c0h,003h,081h,081h,081h,081h,080h,001h,0c0h,003h,0e0h,007h,0f0h,00fh,0ffh,0ffh	; 20c2  ................
	defb 0ffh,0ffh,0f0h,00fh,0e0h,007h,0c0h,003h,080h,001h,081h,081h,081h,081h,080h,001h	; 20d2  ................
	defb 080h,001h,0fch,001h,0fch,001h,080h,001h,0c0h,003h,0e0h,007h,0f0h,00fh,0ffh,0ffh	; 20e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 20f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,03fh,0fch,03fh,0fch,03fh,0fch,03fh,0ffh,0ffh	; 2102  .......?.?.?.?..

; ----------------------------------------------------------------------
; DATOS espacio_grande: En blanco
;   0x2112..0x2132  (32 bytes)
DATA_espacio_grande:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2112  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2122  ................

; ======================================================================
; CODIGO 0x2132..0x2609  (1239 bytes)
; ======================================================================


han_tocado_algo_1:
	ld a,(ix+000h)		;2132   ; el principio de la partitura
	cp 0ffh		;2135   ; es 0xFF? (el principio de la partitura)
	ret z			;2137   ; sale de han_tocado_algo si es igual (el principio de la partitura)
	add a,a			;2138   ; x 8: el principio de la partitura
	add a,a			;2139   ; x 8: el principio de la partitura
	add a,a			;213a   ; x 8: el principio de la partitura
	ld c,a			;213b   ; el principio de la partitura + el principio de la, a C
	ld a,(ix+001h)		;213c   ; el principio, byte alto
	add a,a			;213f   ; x 8: el principio, byte alto
	add a,a			;2140   ; x 8: el principio, byte alto
	add a,a			;2141   ; x 8: el principio, byte alto
	ld b,a			;2142   ; sigue la cuenta del sitio en la tabla
	push ix		;2143   ; IX pasa a DE
	pop de			;2145   ; y ya esta en DE
	inc de			;2146   ; DE al byte siguiente, para la proxima
	inc de			;2147   ; DE al byte siguiente, para la proxima
	call han_tocado_algo_5		;2148   ; adelante, a 0x21AB: de la linea B y la columna C
	push de			;214b   ; DE pasa a IX
	pop ix		;214c   ; y ya esta en IX
	jr han_tocado_algo_1		;214e   ; atras, a 0x2132: el principio de la partitura
han_tocado_algo_2:
	push hl			;2150   ; guarda HL: hace falta para otra cosa
	ld de,013d2h		;2151
	cp 041h		;2154   ; 0x41?
	jr nc,han_tocado_algo_3		;2156   ; no: adelante, a 0x2162
	ld de,01d12h		;2158
	cp 020h		;215b   ; 0x20?
	jr z,han_tocado_algo_3		;215d   ; si: adelante, a 0x2162
	ld de,019b2h		;215f
han_tocado_algo_3:
	ld l,a			;2162
	ld h,000h		;2163   ; H a cero, para multiplicar solo L
	add hl,hl			;2165   ; HL x 2, y quedan 4
	add hl,hl			;2166   ; HL x 2, y quedan 3
	add hl,hl			;2167   ; HL x 2, y quedan 2
	add hl,hl			;2168   ; HL x 2, y quedan 1
	add hl,hl			;2169   ; HL x 2, y ya esta
	add hl,de			;216a   ; HL + DE
	ex de,hl			;216b   ; HL pasa a DE, y al reves
	pop hl			;216c   ; HL otra vez, como en 0x2150
	push hl			;216d   ; guarda HL: hace falta para otra cosa
	ld b,010h		;216e
	ld c,002h		;2170
	ex af,af'			;2172   ; guarda A en el otro juego
	push af			;2173   ; guarda A y banderas: hace falta para otra cosa
	call ensenia_un_dibujo_1		;2174   ; atras, a 0x1096: 0 vueltas
	pop af			;2177   ; A y banderas otra vez, como en 0x2173
	ex af,af'			;2178   ; recupera el A guardado
	pop hl			;2179   ; HL otra vez, como en 0x216D
	ld a,h			;217a
	add a,020h		;217b   ; A + 0x20
	ld h,a			;217d
	ex af,af'			;217e   ; guarda A en el otro juego
	push af			;217f   ; guarda A y banderas: hace falta para otra cosa
	or 040h		;2180   ; A, con los bits de 0x40 puestos
	push hl			;2182   ; guarda HL: hace falta para otra cosa
	call han_tocado_algo_4		;2183   ; adelante, a 0x2195: el color del Spectrum que hay en A
	pop hl			;2186   ; HL otra vez, como en 0x2182
	ld bc,00008h		;2187   ; 8: para sumarlo
	add hl,bc			;218a   ; HL + 8
	pop af			;218b   ; A y banderas otra vez, como en 0x217F
	push af			;218c   ; guarda A y banderas: hace falta para otra cosa
	res 6,a		;218d   ; quita el bit 6 de A
	call han_tocado_algo_4		;218f   ; adelante, a 0x2195: el color del Spectrum que hay en A
	pop af			;2192   ; A y banderas otra vez, como en 0x218C
	ex af,af'			;2193   ; recupera el A guardado
	ret			;2194   ; fin de han_tocado_algo
han_tocado_algo_4:
	call color_del_msx		;2195   ; el color del Spectrum que hay en A, traducido
	ld bc,00008h		;2198
	push af			;219b   ; guarda A y banderas mientras llama a llena_la_vram
	call llena_la_vram		;219c   ; BC bytes con el valor de A
	pop af			;219f   ; A y banderas otra vez: BC bytes con el valor de A
	ld bc,00040h		;21a0   ; 64: para sumarlo
	add hl,bc			;21a3   ; HL + 64
	ld bc,00008h		;21a4
	call llena_la_vram		;21a7   ; BC bytes con el valor de A
	ret			;21aa   ; fin de han_tocado_algo
han_tocado_algo_5:
	call casilla_a_vram		;21ab   ; de la linea B y la columna C, en puntos, a HL
	ex af,af'			;21ae   ; guarda A en el otro juego
	ld a,(de)			;21af   ; lee el byte que toca
	ex af,af'			;21b0   ; recupera el A guardado
	inc de			;21b1   ; DE al byte siguiente, que es el que toca
han_tocado_algo_6:
	ld a,(de)			;21b2   ; lee el byte que toca
	res 7,a		;21b3   ; quita el bit 7 de A
	push hl			;21b5   ; guarda HL: hace falta para otra cosa
	push de			;21b6   ; guarda DE: hace falta para otra cosa
	call han_tocado_algo_2		;21b7   ; atras, a 0x2150
	pop de			;21ba   ; DE otra vez, como en 0x21B6
	pop hl			;21bb   ; HL otra vez, como en 0x21B5
	ld bc,00080h		;21bc   ; 128: para sumarlo
	add hl,bc			;21bf   ; HL + 128
	ld a,(de)			;21c0   ; lee el byte que toca
	inc de			;21c1   ; DE al byte siguiente, para la proxima
	bit 7,a		;21c2   ; bit 7 de A?
	jr z,han_tocado_algo_6		;21c4   ; no: atras, a 0x21B2
	ret			;21c6   ; fin de han_tocado_algo
empieza_la_musica:		; Sus tres voces
	call calla_la_musica		;21c7   ; las tres voces, a nada
	xor a			;21ca   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,02ac5h		;21cb   ; la partitura, primera voz
	call prepara_la_voz		;21ce   ; borra la ficha de la voz A y le apunta la partitura DE
	ld a,001h		;21d1
	ld de,02af4h		;21d3   ; la partitura, segunda voz
	call prepara_la_voz		;21d6   ; borra la ficha de la voz A y le apunta la partitura DE
	ld a,002h		;21d9
	ld de,02b23h		;21db   ; la partitura, tercera voz
	call prepara_la_voz		;21de   ; borra la ficha de la voz A y le apunta la partitura DE
	ret			;21e1   ; fin de empieza_la_musica
calla_la_musica:		; Las tres voces, a nada
	di			;21e2   ; sin interrupciones mientras: borra la ficha de la voz A y le apunta
	xor a			;21e3   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,00000h		;21e4
	call prepara_la_voz		;21e7   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;21ea
	call prepara_la_voz		;21eb   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;21ee
	call prepara_la_voz		;21ef   ; borra la ficha de la voz A y le apunta la partitura DE
	call toca_la_musica		;21f2   ; las tres voces, la envolvente del ruido y al PSG
	ei			;21f5   ; vuelven las interrupciones, y con ellas la musica
	ret			;21f6   ; fin de calla_la_musica
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;21f7   ; guarda A y banderas mientras llama a multiplica
	push de			;21f8   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;21f9
	call multiplica		;21fc   ; HL = A por DE
	ld de,026f4h		;21ff   ; las fichas de las voces
	add hl,de			;2202   ; HL + las fichas de las voces
	push hl			;2203   ; guarda HL: el bucle lo gasta
	xor a			;2204   ; A a cero, y sin acarreo
	ld b,02eh		;2205   ; 46 vueltas
prepara_la_voz_1:
	ld (hl),a			;2207   ; lo guarda donde apunta HL
	inc hl			;2208   ; HL al byte siguiente, para la proxima
	djnz prepara_la_voz_1		;2209   ; repite desde 0x2207, 46 vueltas
	pop hl			;220b   ; HL otra vez, como en 0x2203
	pop de			;220c   ; DE otra vez, como en 0x21F8
	ld (hl),e			;220d
	inc hl			;220e   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;220f
	inc hl			;2210   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;2211
	inc hl			;2212   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;2213
	pop af			;2214   ; A y banderas otra vez, como en 0x21F7
	ret			;2215   ; fin de prepara_la_voz
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;2216   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld b,003h		;2217
	xor a			;2219   ; A a cero, y sin acarreo
	ld ix,026f4h		;221a   ; las fichas de las voces
	ld de,026e9h		;221e   ; la copia de los registros del PSG
	ld hl,026f1h		;2221   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;2224   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push hl			;2225   ; guarda HL mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push de			;2226   ; guarda DE mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push bc			;2227   ; guarda BC mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld (026e7h),a		;2228   ; guarda que voz es
	ld a,(ix+004h)		;222b   ; lo que queda de la nota
	or (ix+005h)		;222e   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;2231   ; no: un cuadro menos de esta nota
	xor a			;2234   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;2235   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;2238   ; por donde va la partitura
	ld b,(ix+003h)		;223b   ; por donde va, byte alto
	ld a,b			;223e   ; BC es cero? (por donde va, byte alto)
	or c			;223f   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;2240   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Una nota, o una orden si el byte pasa de 0x7F
	ld a,(bc)			;2243
	cp 080h		;2244   ; 0x80?
	jp c,es_una_nota		;2246   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;2249   ; A - 0x80
	ld hl,026c9h		;224b   ; la rutina de cada orden, de 0x80 a 0x8E
	call elemento_de_la_tabla		;224e   ; HL, la palabra A de la tabla HL
	jp (hl)			;2251   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;2252   ; guarda A y banderas mientras llama a transporte_de_la_voz
	call transporte_de_la_voz		;2253   ; HL, donde se guarda
	pop af			;2256   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;2257
	ld hl,02609h		;2258   ; el periodo del PSG para cada nota, 96
	call elemento_de_la_tabla		;225b   ; HL, la palabra A de la tabla HL
	ld (ix+00ah),l		;225e   ; guarda el periodo
	ld (ix+00bh),h		;2261   ; guarda el periodo, byte alto
	inc bc			;2264   ; BC, uno mas
empieza_la_nota:		; Enciende el canal y arranca las envolventes
	ld a,(ix+008h)		;2265   ; si hay tono o ruido
	call mezcla_del_canal		;2268   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;226b   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;226e   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;2272   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;2275   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;2279   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Guarda por donde va y pone la duracion
	ld (ix+002h),c		;227d   ; guarda por donde va la partitura
	ld (ix+003h),b		;2280   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;2283   ; la duracion de las notas
	ld h,(ix+007h)		;2286   ; la duracion, byte alto
	ld (ix+004h),l		;2289   ; guarda lo que queda de la nota
	ld (ix+005h),h		;228c   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;228f   ; lo que queda de la nota
	ld h,(ix+005h)		;2292   ; lo que queda, byte alto
	dec hl			;2295   ; HL, al byte de antes
	ld (ix+004h),l		;2296   ; guarda lo que queda de la nota
	ld (ix+005h),h		;2299   ; guarda lo que queda, byte alto
	push ix		;229c   ; IX pasa a IY
	pop iy		;229e   ; y ya esta en IY
	ld d,002h		;22a0
	ld c,000h		;22a2
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;22a4   ; espera del volumen
	or a			;22a7   ; espera del volumen: es cero?
	jr z,paso_de_volumen_1		;22a8   ; si: adelante, a 0x22B1: escalones de volumen que quedan
	dec a			;22aa   ; espera del volumen - 1
	ld (iy+00ch),a		;22ab   ; guarda espera del volumen
	inc c			;22ae
	jr paso_de_volumen_3		;22af   ; adelante, a 0x22D2: bit 0 de que envolventes dan vueltas
paso_de_volumen_1:
	ld a,(iy+00eh)		;22b1   ; escalones de volumen que quedan
	or a			;22b4   ; escalones de volumen que quedan: es cero?
	jr z,paso_de_volumen_2		;22b5   ; si: adelante, a 0x22CD
	dec a			;22b7   ; escalones de volumen que quedan - 1
	ld (iy+00eh),a		;22b8   ; guarda escalones de volumen que quedan
	ld a,(ix+02ah)		;22bb   ; lo que suma la envolvente al volumen
	add a,(iy+01bh)		;22be   ; lo que suma cada escalon de volumen
	ld (ix+02ah),a		;22c1   ; guarda lo que suma la envolvente al volumen
	ld a,(iy+020h)		;22c4   ; cuadros por escalon de volumen
	ld (iy+00ch),a		;22c7   ; guarda espera del volumen
	inc c			;22ca
	jr paso_de_volumen_3		;22cb   ; adelante, a 0x22D2: bit 0 de que envolventes dan vueltas
paso_de_volumen_2:
	inc iy		;22cd   ; IY al byte siguiente
	dec d			;22cf
	jr nz,paso_de_volumen		;22d0   ; no: una de las dos partes de la envolvente de volumen
paso_de_volumen_3:
	ld a,c			;22d2
	or a			;22d3   ; A es cero?
	jr nz,paso_de_volumen_4		;22d4   ; no: adelante, a 0x22DD: espera del tono
	bit 0,(ix+02dh)		;22d6   ; bit 0 de que envolventes dan vueltas?
	call nz,arranca_el_volumen		;22da   ; carga las dos partes de la envolvente de volumen
paso_de_volumen_4:
	push ix		;22dd   ; IX pasa a IY
	pop iy		;22df   ; y ya esta en IY
	ld d,003h		;22e1
	ld c,000h		;22e3
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;22e5   ; espera del tono
	or a			;22e8   ; espera del tono: es cero?
	jr z,paso_de_tono_1		;22e9   ; si: adelante, a 0x22F2: escalones de tono que quedan
	dec a			;22eb   ; espera del tono - 1
	ld (iy+010h),a		;22ec   ; guarda espera del tono
	inc c			;22ef
	jr paso_de_tono_5		;22f0   ; adelante, a 0x233D: bit 1 de que envolventes dan vueltas
paso_de_tono_1:
	ld a,(iy+013h)		;22f2   ; escalones de tono que quedan
	or a			;22f5   ; escalones de tono que quedan: es cero?
	jr z,paso_de_tono_4		;22f6   ; si: adelante, a 0x2338
	dec a			;22f8   ; escalones de tono que quedan - 1
	ld (iy+013h),a		;22f9   ; guarda escalones de tono que quedan
	ld a,(iy+01dh)		;22fc   ; lo que suma cada escalon de tono
	or a			;22ff   ; lo que suma cada escalon de tono: es cero?
	jp p,paso_de_tono_2		;2300   ; segun el signo, adelante
	ld a,(iy+01dh)		;2303   ; lo que suma cada escalon de tono
	cpl			;2306
	inc a			;2307   ; lo que suma cada escalon de tono + 1
	ld e,a			;2308   ; lo que suma cada escalon de tono, a E
	ld a,(ix+02bh)		;2309   ; lo que suma la envolvente al periodo
	sub e			;230c   ; lo que suma la envolvente al periodo - lo que suma cada escalon de tono
	ld (ix+02bh),a		;230d   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;2310   ; lo que suma al periodo, byte alto
	sbc a,000h		;2313   ; lo que suma al periodo, byte alto - 0, con el acarreo
	and 00fh		;2315   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;2317   ; guarda lo que suma al periodo, byte alto
	jr paso_de_tono_3		;231a   ; adelante, a 0x232F: cuadros por escalon de tono
paso_de_tono_2:
	ld a,(ix+02bh)		;231c   ; lo que suma la envolvente al periodo
	add a,(iy+01dh)		;231f   ; lo que suma cada escalon de tono
	ld (ix+02bh),a		;2322   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;2325   ; lo que suma al periodo, byte alto
	adc a,000h		;2328   ; lo que suma al periodo, byte alto + 0, con el acarreo
	and 00fh		;232a   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;232c   ; guarda lo que suma al periodo, byte alto
paso_de_tono_3:
	ld a,(iy+022h)		;232f   ; cuadros por escalon de tono
	ld (iy+010h),a		;2332   ; guarda espera del tono
	inc c			;2335
	jr paso_de_tono_5		;2336   ; adelante, a 0x233D: bit 1 de que envolventes dan vueltas
paso_de_tono_4:
	inc iy		;2338   ; IY al byte siguiente
	dec d			;233a
	jr nz,paso_de_tono		;233b   ; no: una de las tres partes de la envolvente de tono
paso_de_tono_5:
	ld a,c			;233d
	or a			;233e   ; A es cero?
	jr nz,saca_la_voz		;233f   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;2341   ; bit 1 de que envolventes dan vueltas?
	call nz,arranca_el_tono		;2345   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;2348   ; BC otra vez: el volumen
	pop de			;2349   ; DE otra vez: el volumen
	pop hl			;234a   ; HL otra vez: el volumen
	ld a,(ix+009h)		;234b   ; el volumen
	add a,(ix+02ah)		;234e   ; lo que suma la envolvente al volumen
	and 00fh		;2351   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;2353   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;2354   ; el periodo
	add a,(ix+02bh)		;2357   ; lo que suma la envolvente al periodo
	ld (de),a			;235a   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;235b   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;235c   ; el periodo, byte alto
	adc a,(ix+02ch)		;235f   ; lo que suma al periodo, byte alto
	ld (de),a			;2362   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;2363   ; DE al byte siguiente, para la proxima
	push de			;2364   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;2365   ; 46: para sumarlo
	add ix,de		;2368   ; IX, 46 mas: a lo que sigue
	pop de			;236a   ; DE otra vez, como en 0x2364
	pop af			;236b   ; A y banderas otra vez, como en 0x2224
	inc a			;236c
	inc hl			;236d   ; HL al byte siguiente, para la proxima
	dec b			;236e
	jp nz,una_voz		;236f   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,0277eh		;2372   ; las cuentas del ruido
	ld d,002h		;2376
	ld c,000h		;2378
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;237a   ; espera del ruido
	or a			;237d   ; espera del ruido: es cero?
	jr z,envolvente_del_ruido_1		;237e   ; si: adelante, a 0x2387: escalones del ruido que quedan
	dec a			;2380   ; espera del ruido - 1
	ld (iy+000h),a		;2381   ; guarda espera del ruido
	inc c			;2384
	jr envolvente_del_ruido_3		;2385   ; adelante, a 0x23A8: que envolventes se repiten
envolvente_del_ruido_1:
	ld a,(iy+002h)		;2387   ; escalones del ruido que quedan
	or a			;238a   ; escalones del ruido que quedan: es cero?
	jr z,envolvente_del_ruido_2		;238b   ; si: adelante, a 0x23A3
	dec a			;238d   ; escalones del ruido que quedan - 1
	ld (iy+002h),a		;238e   ; guarda escalones del ruido que quedan
	ld a,(0278ah)		;2391   ; lo que suma su envolvente
	add a,(iy+006h)		;2394   ; lo que suma cada escalon de ruido
	ld (0278ah),a		;2397   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;239a   ; cuadros por escalon de ruido
	ld (iy+000h),a		;239d   ; guarda espera del ruido
	inc c			;23a0
	jr envolvente_del_ruido_3		;23a1   ; adelante, a 0x23A8: que envolventes se repiten
envolvente_del_ruido_2:
	inc iy		;23a3   ; IY al byte siguiente
	dec d			;23a5
	jr nz,envolvente_del_ruido		;23a6   ; no: mueve el periodo del ruido
envolvente_del_ruido_3:
	ld a,c			;23a8
	or a			;23a9   ; A es cero?
	jr nz,envolvente_del_ruido_4		;23aa   ; no: adelante, a 0x23B4: el ruido de base
	ld a,(02788h)		;23ac   ; que envolventes se repiten
	bit 2,a		;23af   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;23b1   ; carga las dos partes de la envolvente del ruido
envolvente_del_ruido_4:
	ld a,(02789h)		;23b4   ; el ruido de base
	ld e,a			;23b7   ; el ruido de base, a E
	ld a,(0278ah)		;23b8   ; lo que suma su envolvente
	add a,e			;23bb   ; lo que suma su envolvente + el ruido de base
	ld (026efh),a		;23bc   ; guarda el periodo del ruido
	call manda_al_psg		;23bf   ; los once primeros registros, de la copia al PSG
	pop af			;23c2   ; A y banderas otra vez, como en 0x2216
	ret			;23c3   ; fin de envolvente_del_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;23c4   ; guarda IX: hace falta para otra cosa (cuadros por escalon de volumen)
	ld d,002h		;23c6
arranca_el_volumen_1:
	ld a,(ix+020h)		;23c8   ; cuadros por escalon de volumen
	ld (ix+00ch),a		;23cb   ; guarda espera del volumen
	ld a,(ix+016h)		;23ce   ; cuantos escalones de volumen
	ld (ix+00eh),a		;23d1   ; guarda escalones de volumen que quedan
	inc ix		;23d4   ; IX al byte siguiente
	dec d			;23d6
	jr nz,arranca_el_volumen_1		;23d7   ; no: atras, a 0x23C8: cuadros por escalon de volumen
	pop ix		;23d9   ; IX otra vez, como en 0x23C4
	ret			;23db   ; fin de arranca_el_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;23dc
	push ix		;23de   ; guarda IX: hace falta para otra cosa (cuadros por escalon de tono)
arranca_el_tono_1:
	ld a,(ix+022h)		;23e0   ; cuadros por escalon de tono
	ld (ix+010h),a		;23e3   ; guarda espera del tono
	ld a,(ix+018h)		;23e6   ; cuantos escalones de tono
	ld (ix+013h),a		;23e9   ; guarda escalones de tono que quedan
	inc ix		;23ec   ; IX al byte siguiente
	dec d			;23ee
	jr nz,arranca_el_tono_1		;23ef   ; no: atras, a 0x23E0: cuadros por escalon de tono
	pop ix		;23f1   ; IX otra vez, como en 0x23DE
	ret			;23f3   ; fin de arranca_el_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;23f4
	push iy		;23f6   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,0277eh		;23f8   ; las cuentas del ruido
arranca_el_ruido_1:
	ld a,(iy+008h)		;23fc   ; cuadros por escalon de ruido
	ld (iy+000h),a		;23ff   ; guarda espera del ruido
	ld a,(iy+004h)		;2402   ; cuantos escalones de ruido
	ld (iy+002h),a		;2405   ; guarda escalones del ruido que quedan
	inc iy		;2408   ; IY al byte siguiente
	dec d			;240a
	jr nz,arranca_el_ruido_1		;240b   ; no: atras, a 0x23FC: cuadros por escalon de ruido
	pop iy		;240d   ; IY otra vez, como en 0x23F6
	ret			;240f   ; fin de arranca_el_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;2410   ; BC, uno mas
	ld a,(bc)			;2411
	ld (ix+009h),a		;2412   ; guarda el volumen
	inc bc			;2415   ; BC, uno mas
	jp lee_la_partitura		;2416   ; una nota, o una orden si el byte pasa de 0x7F
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;2419   ; BC, uno mas
	ld a,(bc)			;241a
	ld de,(026e8h)		;241b   ; el tempo
	ld d,000h		;241f
	call multiplica		;2421   ; HL = A por DE
	ld (ix+006h),l		;2424   ; guarda la duracion de las notas
	ld (ix+007h),h		;2427   ; guarda la duracion, byte alto
	inc bc			;242a   ; BC, uno mas
	jp lee_la_partitura		;242b   ; una nota, o una orden si el byte pasa de 0x7F
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;242e   ; BC, uno mas
	ld a,(bc)			;242f
	and 009h		;2430   ; A: solo los bits de 9
	ld (ix+008h),a		;2432   ; guarda si hay tono o ruido
	inc bc			;2435   ; BC, uno mas
	jp lee_la_partitura		;2436   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin:		; Calla la voz
	push ix		;2439   ; IX pasa a HL
	pop hl			;243b   ; y ya esta en HL
	xor a			;243c   ; A a cero, y sin acarreo
	ld b,02eh		;243d   ; 46 vueltas
orden_fin_1:
	ld (hl),a			;243f   ; lo guarda donde apunta HL
	inc hl			;2440   ; HL al byte siguiente, para la proxima
	djnz orden_fin_1		;2441   ; repite desde 0x243F, 46 vueltas: que voz es
	ld a,(026e7h)		;2443   ; que voz es
	ld hl,0278bh		;2446   ; que voz lleva el ruido
	xor (hl)			;2449   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;244a   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,0277eh		;244d   ; las cuentas del ruido
	ld de,0277fh		;2450
	ld bc,0000ah		;2453   ; 10 bytes
	ld (hl),a			;2456   ; lo guarda en las cuentas del ruido
	ldir		;2457   ; copia las cuentas del ruido
	inc de			;2459   ; DE al byte siguiente, que es el que toca
	ld (de),a			;245a   ; lo guarda donde apunta DE
	jp saca_la_voz		;245b   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;245e   ; BC, uno mas
	ld a,(bc)			;245f
	push bc			;2460   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;2461
	call multiplica		;2464   ; HL = A por DE
	ld bc,00bb8h		;2467
	push hl			;246a   ; HL pasa a DE
	pop de			;246b   ; y ya esta en DE
	call divide		;246c   ; BC entre DE
	ld a,c			;246f
	ld (026e8h),a		;2470   ; guarda el tempo
	pop bc			;2473   ; BC otra vez, como en 0x2460
	inc bc			;2474   ; BC, uno mas
	jp lee_la_partitura		;2475   ; una nota, o una orden si el byte pasa de 0x7F
orden_ruido:		; Fija el periodo del ruido
	inc bc			;2478   ; BC, uno mas
	ld a,(bc)			;2479
	push af			;247a   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;247b   ; A: solo los bits de 0x1F
	ld (02789h),a		;247d   ; guarda el ruido de base
	call arranca_el_ruido		;2480   ; carga las dos partes de la envolvente del ruido
	pop af			;2483   ; A y banderas otra vez: salta
	inc bc			;2484   ; BC, uno mas
	or a			;2485   ; sin acarreo
	jp m,lee_la_partitura		;2486   ; salta: una nota, o una orden si el byte pasa de 0x7F
	jp empieza_la_nota		;2489   ; enciende el canal y arranca las envolventes
orden_silencio:		; Espera sin tocar
	inc bc			;248c   ; BC, uno mas
	jp deja_la_partitura		;248d   ; guarda por donde va y pone la duracion
orden_desde_el_principio:		; La partitura otra vez desde el comienzo
	ld c,(ix+000h)		;2490   ; el principio de la partitura
	ld b,(ix+001h)		;2493   ; el principio, byte alto
	ld (ix+002h),c		;2496   ; guarda por donde va la partitura
	ld (ix+003h),b		;2499   ; guarda por donde va, byte alto
	jp lee_la_partitura		;249c   ; una nota, o una orden si el byte pasa de 0x7F
orden_ligadura:		; Suma varias duraciones
	inc bc			;249f   ; BC, uno mas
	ld a,(bc)			;24a0
	inc bc			;24a1   ; BC, uno mas
	ld de,00000h		;24a2
orden_ligadura_1:
	push af			;24a5   ; guarda A y banderas mientras llama a multiplica
	ld a,(bc)			;24a6
	push de			;24a7   ; guarda DE mientras llama a multiplica
	ld de,(026e8h)		;24a8   ; el tempo
	ld d,000h		;24ac
	call multiplica		;24ae   ; HL = A por DE
	pop de			;24b1   ; DE otra vez, como en 0x24A7
	add hl,de			;24b2   ; HL + DE
	ex de,hl			;24b3   ; HL pasa a DE, y al reves
	inc bc			;24b4   ; BC, uno mas
	pop af			;24b5   ; A y banderas otra vez: la duracion de las notas
	dec a			;24b6
	jr nz,orden_ligadura_1		;24b7   ; no: atras, a 0x24A5: el tempo
	ld (ix+006h),l		;24b9   ; guarda la duracion de las notas
	ld (ix+007h),h		;24bc   ; guarda la duracion, byte alto
	jp lee_la_partitura		;24bf   ; una nota, o una orden si el byte pasa de 0x7F
orden_dan_vueltas:		; Marca que envolventes se repiten
	inc bc			;24c2   ; BC, uno mas
	ld a,(bc)			;24c3
	ld e,a			;24c4
	or (ix+02dh)		;24c5   ; que envolventes dan vueltas
	ld (ix+02dh),a		;24c8   ; guarda que envolventes dan vueltas
	ld a,(02788h)		;24cb   ; que envolventes se repiten
	or e			;24ce   ; que envolventes se repiten, junto con E
	ld (02788h),a		;24cf   ; guarda que envolventes se repiten
	inc bc			;24d2   ; BC, uno mas
	jp lee_la_partitura		;24d3   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;24d6   ; BC, uno mas
	res 0,(ix+02dh)		;24d7   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;24db   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;24df
	ld de,0000fh		;24e0
	call multiplica		;24e3   ; HL = A por DE
	ld de,02795h		;24e6   ; siete, de quince bytes
	add hl,de			;24e9   ; HL + siete, de quince bytes
	push ix		;24ea   ; guarda IX: hace falta para otra cosa (cuantos escalones de volumen)
	ld d,00fh		;24ec
orden_instrumento_1:
	ld a,(hl)			;24ee   ; lee el byte que toca: cuantos escalones de volumen
	ld (ix+016h),a		;24ef   ; guarda cuantos escalones de volumen
	inc hl			;24f2   ; HL al byte siguiente, para la proxima
	inc ix		;24f3   ; IX al byte siguiente: espera del volumen, a cero
	dec d			;24f5
	jp nz,orden_instrumento_1		;24f6   ; no: atras, a 0x24EE: cuantos escalones de volumen
	pop ix		;24f9   ; IX otra vez: espera del volumen, a cero
	inc bc			;24fb   ; BC, uno mas
	ld (ix+00ch),000h		;24fc   ; espera del volumen, a cero
	ld (ix+00dh),000h		;2500   ; espera del volumen, parte 2, a cero
	ld (ix+010h),000h		;2504   ; espera del tono, a cero
	ld (ix+011h),000h		;2508   ; espera del tono, parte 2, a cero
	ld (ix+012h),000h		;250c   ; espera del tono, parte 3, a cero
	ld (ix+02ah),000h		;2510   ; lo que suma la envolvente al volumen, a cero
	ld (ix+02bh),000h		;2514   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;2518   ; lo que suma al periodo, byte alto, a cero
	jp lee_la_partitura		;251c   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;251f   ; BC, uno mas
	ld a,(02788h)		;2520   ; que envolventes se repiten
	res 2,a		;2523   ; quita el bit 2 de que envolventes se repiten
	ld (02788h),a		;2525   ; guarda que envolventes se repiten
	ld a,(bc)			;2528
	ld de,00006h		;2529
	call multiplica		;252c   ; HL = A por DE
	ld de,027feh		;252f   ; dos, de seis bytes
	add hl,de			;2532   ; HL + dos, de seis bytes
	ld iy,0277eh		;2533   ; las cuentas del ruido
	ld (iy+000h),000h		;2537   ; espera del ruido, a cero
	ld (iy+001h),000h		;253b   ; espera del ruido, parte 2, a cero
	ld d,006h		;253f
orden_instrumento_de_ruido_1:
	ld a,(hl)			;2541   ; lee el byte que toca: cuantos escalones de ruido
	ld (iy+004h),a		;2542   ; guarda cuantos escalones de ruido
	inc hl			;2545   ; HL al byte siguiente, para la proxima
	inc iy		;2546   ; IY al byte siguiente
	dec d			;2548
	jr nz,orden_instrumento_de_ruido_1		;2549   ; no: atras, a 0x2541: cuantos escalones de ruido
	xor a			;254b   ; A a cero, para lo que suma su envolvente
	ld (0278ah),a		;254c   ; guarda lo que suma su envolvente
	inc bc			;254f   ; BC, uno mas
	ld a,(026e7h)		;2550   ; que voz es
	ld (0278bh),a		;2553   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;2556   ; una nota, o una orden si el byte pasa de 0x7F
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;2559   ; guarda DE: hace falta para otra cosa (que voz es)
	cpl			;255a
	ld e,a			;255b
	ld d,009h		;255c
	ld a,(026e7h)		;255e   ; que voz es
mezcla_del_canal_1:
	dec a			;2561   ; que voz es - 1
	jp m,mezcla_del_canal_2		;2562   ; segun el signo, adelante
	scf			;2565   ; acarreo: mezcla_del_canal dice que no
	rl e		;2566   ; E: a la izquierda, con el acarreo
	sla d		;2568   ; D: x 2
	jr mezcla_del_canal_1		;256a   ; atras, a 0x2561
mezcla_del_canal_2:
	ld a,(026f0h)		;256c   ; la mezcla de los canales
	or d			;256f   ; la mezcla de los canales, junto con D
	and e			;2570   ; la mezcla de los canales, solo lo comun con E
	ld (026f0h),a		;2571   ; guarda la mezcla de los canales
	pop de			;2574   ; DE otra vez, como en 0x2559
	ret			;2575   ; fin de mezcla_del_canal
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(026e7h)		;2576   ; que voz es
	inc bc			;2579   ; BC, uno mas
	add a,a			;257a   ; x 2: que voz es
	ld l,a			;257b   ; que voz es + que voz es, a L
	ld h,000h		;257c
	ld a,(bc)			;257e
	inc bc			;257f   ; BC, uno mas
	ld de,0278ch		;2580   ; por donde seguir en cada voz
	add hl,de			;2583   ; HL + por donde seguir en cada voz
	ld (hl),c			;2584   ; guarda C en por donde seguir en cada voz
	inc hl			;2585   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;2586   ; guarda B en por donde seguir en cada voz
	ld hl,0280ah		;2587   ; siete
	call elemento_de_la_tabla		;258a   ; HL, la palabra A de la tabla HL
	ld b,h			;258d
	ld c,l			;258e
	jp lee_la_partitura		;258f   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin_de_frase:		; Sigue donde estaba antes de la frase
	ld a,(026e7h)		;2592   ; que voz es
	add a,a			;2595   ; x 2: que voz es
	ld l,a			;2596   ; que voz es + que voz es, a L
	ld h,000h		;2597
	ld de,0278ch		;2599   ; por donde seguir en cada voz
	add hl,de			;259c   ; HL + por donde seguir en cada voz
	ld c,(hl)			;259d   ; C, byte bajo de la direccion leida
	inc hl			;259e   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;259f   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;25a0   ; una nota, o una orden si el byte pasa de 0x7F
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;25a3   ; BC, uno mas
	call transporte_de_la_voz		;25a4   ; HL, donde se guarda
	ld a,(bc)			;25a7
	inc bc			;25a8   ; BC, uno mas
	ld (hl),a			;25a9   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;25aa   ; una nota, o una orden si el byte pasa de 0x7F
transporte_de_la_voz:		; HL, donde se guarda
	ld a,(026e7h)		;25ad   ; que voz es
	ld l,a			;25b0   ; que voz es, a L
	ld h,000h		;25b1
	ld de,02792h		;25b3   ; el transporte de cada voz
	add hl,de			;25b6   ; HL + el transporte de cada voz
	ret			;25b7   ; fin de transporte_de_la_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;25b8
	and a			;25bb   ; mira si A es cero
	ret z			;25bc   ; sale de multiplica si es cero
	push bc			;25bd   ; guarda BC: el bucle lo gasta
	ld b,008h		;25be   ; 8 vueltas
multiplica_1:
	srl a		;25c0   ; A: entre 2
	jr nc,multiplica_2		;25c2   ; no: adelante, a 0x25C5
	add hl,de			;25c4   ; HL + DE
multiplica_2:
	sla e		;25c5   ; E: x 2
	rl d		;25c7   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;25c9   ; repite desde 0x25C0, 8 vueltas
	pop bc			;25cb   ; BC otra vez, como en 0x25BD
	ret			;25cc   ; fin de multiplica
divide:		; BC entre DE
	push af			;25cd   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;25ce
	ld a,b			;25d1
	ld b,010h		;25d2   ; 16 vueltas
divide_1:
	rl c		;25d4   ; C: a la izquierda, con el acarreo
	rla			;25d6   ; A: a la izquierda, con el acarreo
	adc hl,hl		;25d7   ; HL + HL
	sbc hl,de		;25d9   ; HL - DE
	jr nc,divide_2		;25db   ; no: adelante, a 0x25DE
	add hl,de			;25dd   ; HL + DE
divide_2:
	ccf			;25de   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz divide_1		;25df   ; repite desde 0x25D4, 16 vueltas
	rl c		;25e1   ; C: a la izquierda, con el acarreo
	rla			;25e3   ; A: a la izquierda, con el acarreo
	ld b,a			;25e4
	pop af			;25e5   ; A y banderas otra vez, como en 0x25CD
	ret			;25e6   ; fin de divide
elemento_de_la_tabla:		; HL, la palabra A de la tabla HL
	push af			;25e7   ; guarda A y banderas: hace falta para otra cosa
	add a,a			;25e8   ; de doble en doble, hasta por 2
	add a,l			;25e9
	ld l,a			;25ea
	jr nc,elemento_de_la_tabla_1		;25eb   ; no: adelante, a 0x25EE
	inc h			;25ed
elemento_de_la_tabla_1:
	ld a,(hl)			;25ee   ; lee el byte que toca
	inc hl			;25ef   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;25f0
	ld l,a			;25f1
	pop af			;25f2   ; A y banderas otra vez, como en 0x25E7
	ret			;25f3   ; fin de elemento_de_la_tabla
manda_al_psg:		; Los once primeros registros, de la copia al PSG
	ld hl,026e9h		;25f4   ; la copia de los registros del PSG
	ld a,000h		;25f7
	ld d,00bh		;25f9
manda_al_psg_1:
	push af			;25fb   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld c,(hl)			;25fc   ; C, de la copia de los registros del PSG
	out (0a0h),a		;25fd   ; elige el registro del PSG
	ld a,c			;25ff   ; la copia de los registros del PSG, a A
	out (0a1h),a		;2600   ; su valor
	pop af			;2602   ; A y banderas otra vez, como en 0x25FB
	inc a			;2603
	inc hl			;2604   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;2605
	jr nz,manda_al_psg_1		;2606   ; no: atras, a 0x25FB: elige el registro del PSG
	ret			;2608   ; fin de manda_al_psg

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0x2609..0x26c9  (192 bytes)
DATA_periodos:
	defb 05dh,00dh,09dh,00ch,0e7h,00bh,03ch,00bh,09bh,00ah,003h,00ah,073h,009h,0ebh,008h	; 2609  ].....<.....s...
	defb 06bh,008h,0f2h,007h,080h,007h,014h,007h,0aeh,006h,04eh,006h,0f4h,005h,09eh,005h	; 2619  k.........N.....
	defb 04dh,005h,001h,005h,0b9h,004h,075h,004h,035h,004h,0f9h,003h,0c0h,003h,08ah,003h	; 2629  M.....u.5.......
	defb 057h,003h,027h,003h,0fah,002h,0cfh,002h,0a7h,002h,081h,002h,05dh,002h,03bh,002h	; 2639  W.'.........].;.
	defb 01bh,002h,0fch,001h,0e0h,001h,0c5h,001h,0ach,001h,094h,001h,07dh,001h,068h,001h	; 2649  ............}.h.
	defb 053h,001h,040h,001h,02eh,001h,01dh,001h,00dh,001h,0feh,000h,0f0h,000h,0e2h,000h	; 2659  S.@.............
	defb 0d6h,000h,0cah,000h,0beh,000h,0b4h,000h,0aah,000h,0a0h,000h,097h,000h,08fh,000h	; 2669  ................
	defb 087h,000h,07fh,000h,078h,000h,071h,000h,06bh,000h,065h,000h,05fh,000h,05ah,000h	; 2679  ....x.q.k.e._.Z.
	defb 055h,000h,050h,000h,04ch,000h,047h,000h,043h,000h,040h,000h,03ch,000h,039h,000h	; 2689  U.P.L.G.C.@.<.9.
	defb 035h,000h,032h,000h,030h,000h,02dh,000h,02ah,000h,028h,000h,026h,000h,024h,000h	; 2699  5.2.0.-.*.(.&.$.
	defb 022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h,018h,000h,016h,000h	; 26a9  ". .............
	defb 015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h,00fh,000h,00eh,000h	; 26b9  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0x26c9..0x26e7  (30 bytes)
DATA_ordenes_de_la_musica:
	defb 010h,024h,02eh,024h,090h,024h,019h,024h,08ch,024h,05eh,024h,09fh,024h,0d6h,024h	; 26c9  .$.$.$.$.$^$.$.$
	defb 078h,024h,01fh,025h,0c2h,024h,039h,024h,076h,025h,092h,025h,0a3h,025h	; 26d9  x$.%.$9$v%.%.%

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz, el tempo, los registros del PSG y las
;   tres fichas de 46 bytes
;   0x26e7..0x2795  (174 bytes)
DATA_estado_de_la_musica:
	defb 000h,000h,0cfh,0adh,04ah,02ch,04eh,028h,003h,005h,003h,0f9h,05bh,029h,01bh,009h	; 26e7  ....J,N(....[)..
	defb 0a0h,061h,0bch,060h,0a0h,020h,020h,020h,0c0h,0e0h,060h,050h,078h,058h,068h,074h	; 26f7  .a.`.   ..`PxXht
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,01bh,01dh,016h,002h,001h,01bh,002h	; 2707  ................
	defb 006h,017h,00fh,00eh,01eh,01eh,01eh,01eh,00eh,01bh,01dh,016h,006h,003h,00fh,00eh	; 2717  ................
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01ah,00bh,003h,006h,00eh,00fh,001h,001h	; 2727  ................
	defb 001h,005h,01dh,007h,006h,003h,00ah,009h,001h,001h,005h,002h,006h,003h,00fh,00eh	; 2737  ................
	defb 01eh,01eh,01eh,01eh,020h,01dh,001h,019h,01eh,01eh,01eh,01eh,001h,001h,01dh,01ch	; 2747  .... ...........
	defb 019h,018h,001h,001h,035h,001h,005h,01ch,035h,001h,001h,001h,006h,015h,00ah,01fh	; 2757  ....5...5.......
	defb 006h,00ah,00ah,01fh,01eh,01fh,01eh,01eh,01fh,01fh,00bh,01ah,01ah,01fh,01bh,01ah	; 2767  ................
	defb 01ch,035h,018h,001h,020h,001h,01dh,002h,01fh,00bh,00bh,006h,009h,031h,01fh,009h	; 2777  .5.. ........1..
	defb 032h,00ah,00ah,01fh,01fh,01eh,01eh,01eh,006h,00fh,00fh,035h,009h,00ah	; 2787  2..........5..

; ----------------------------------------------------------------------
; DATOS instrumentos: Siete, de quince bytes
;   0x2795..0x27fe  (105 bytes)
DATA_instrumentos:
	defb 007h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah	; 2795  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,003h,000h,000h,000h,000h,003h,00ah	; 27a5  ................
	defb 000h,000h,000h,0feh,0ffh,000h,000h,000h,001h,002h,000h,000h,000h,001h,001h,000h	; 27b5  ................
	defb 000h,000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h	; 27c5  ................
	defb 000h,004h,0fch,003h,0fdh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; 27d5  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h,002h,001h,000h,000h,000h,0feh	; 27e5  ................
	defb 001h,000h,000h,000h,002h,001h,000h,000h,000h	; 27f5  .........

; ----------------------------------------------------------------------
; DATOS ruidos: Dos, de seis bytes
;   0x27fe..0x280a  (12 bytes)
DATA_ruidos:
	defb 00ah,000h,000h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h	; 27fe  ............

; ----------------------------------------------------------------------
; DATOS donde_empieza_cada_frase: Siete; las demas entradas llevan a la
;   primera voz
;   0x280a..0x2834  (42 bytes)
DATA_donde_empieza_cada_frase:
	defb 034h,028h,05dh,028h,086h,028h,0cfh,028h,018h,029h,093h,029h,0fch,029h,0c5h,02ah	; 280a  4(](.(.(.).).).*
	defb 0c5h,02ah,0c5h,02ah,0c5h,02ah,0c5h,02ah,0c5h,02ah,0c5h,02ah,0c5h,02ah,0c5h,02ah	; 281a  .*.*.*.*.*.*.*.*
	defb 0c5h,02ah,0c5h,02ah,0c5h,02ah,0c5h,02ah,0c5h,02ah	; 282a  .*.*.*.*.*

; ----------------------------------------------------------------------
; DATOS frases_de_la_musica: Las siete
;   0x2834..0x2ac5  (657 bytes)
DATA_frases_de_la_musica:
	defb 087h,001h,081h,001h,080h,00dh,083h,00ch,024h,026h,027h,026h,024h,026h,027h,024h	; 2834  ........$&'&$&'$
	defb 029h,02bh,02ch,02bh,029h,02bh,02ch,029h,023h,024h,026h,024h,023h,024h,026h,023h	; 2844  )+,+)+,)#$&$#$&#
	defb 024h,026h,027h,024h,026h,027h,029h,026h,08dh,087h,001h,081h,001h,080h,00dh,083h	; 2854  $&'$&')&........
	defb 00ch,033h,032h,030h,032h,033h,032h,030h,033h,038h,037h,035h,037h,038h,037h,035h	; 2864  .320232038757875
	defb 038h,032h,030h,02fh,030h,032h,030h,02fh,032h,033h,032h,030h,033h,035h,033h,032h	; 2874  820/020/23203532
	defb 035h,08dh,087h,006h,081h,001h,080h,00fh,083h,006h,01fh,024h,027h,02bh,030h,033h	; 2884  5..........$'+03
	defb 037h,03ch,037h,033h,030h,02bh,027h,024h,01fh,01bh,01dh,024h,029h,02bh,030h,035h	; 2894  7<730+'$...$)+05
	defb 038h,03ch,038h,035h,030h,02bh,029h,024h,01dh,018h,01fh,023h,026h,02bh,02fh,032h	; 28a4  8<850+)$...#&+/2
	defb 037h,03bh,037h,032h,02fh,02bh,026h,023h,01fh,01ah,01fh,024h,027h,02bh,030h,033h	; 28b4  7;72/+&#...$'+03
	defb 037h,03ch,01dh,020h,023h,026h,029h,02ch,02fh,032h,08dh,087h,001h,081h,001h,080h	; 28c4  7<. #&),/2......
	defb 00dh,083h,006h,02bh,024h,02bh,024h,02bh,024h,02bh,024h,02bh,024h,02bh,024h,02bh	; 28d4  ...+$+$+$+$+$+$+
	defb 024h,02bh,024h,02bh,024h,02bh,024h,02bh,024h,02bh,024h,029h,023h,029h,023h,029h	; 28e4  $+$+$+$+$+$)#)#)
	defb 023h,029h,023h,02ch,026h,02ch,026h,02ch,026h,02ch,026h,02bh,027h,02bh,027h,02bh	; 28f4  #)#,&,&,&,&+'+'+
	defb 027h,02bh,027h,029h,026h,029h,026h,029h,026h,029h,026h,02bh,024h,02bh,024h,02bh	; 2904  '+')&)&)&)&+$+$+
	defb 024h,02bh,024h,08dh,087h,001h,081h,001h,080h,00fh,083h,00ch,030h,03ch,083h,006h	; 2914  $+$.........0<..
	defb 038h,083h,00ch,037h,083h,006h,033h,032h,083h,00ch,030h,083h,006h,02fh,083h,018h	; 2924  8..7..32..0../..
	defb 030h,083h,003h,033h,032h,030h,032h,033h,032h,030h,032h,033h,032h,030h,032h,033h	; 2934  0..3202320232023
	defb 032h,030h,032h,083h,006h,033h,083h,00ch,032h,083h,006h,031h,083h,00ch,032h,033h	; 2944  202..3..2..1..23
	defb 083h,003h,035h,037h,038h,037h,035h,037h,038h,037h,035h,037h,038h,037h,035h,037h	; 2954  ..57875787578757
	defb 038h,037h,033h,035h,037h,035h,033h,035h,037h,035h,033h,035h,037h,035h,033h,035h	; 2964  8735753575357535
	defb 037h,035h,032h,033h,035h,033h,032h,033h,035h,033h,032h,033h,035h,033h,032h,033h	; 2974  7523532353235323
	defb 035h,033h,083h,006h,032h,083h,00ch,030h,083h,006h,02fh,083h,018h,030h,08dh,087h	; 2984  53..2..0../..0..
	defb 001h,081h,001h,080h,00dh,083h,006h,02bh,024h,02bh,024h,02bh,024h,02bh,024h,02bh	; 2994  .......+$+$+$+$+
	defb 024h,02bh,024h,026h,01fh,026h,01fh,026h,01fh,026h,01fh,026h,01fh,026h,01fh,030h	; 29a4  $+$&.&.&.&.&.&.0
	defb 029h,030h,029h,030h,029h,030h,029h,030h,029h,030h,029h,026h,01fh,026h,01fh,026h	; 29b4  )0)0)0)0)0)&.&.&
	defb 01fh,026h,01fh,028h,01fh,029h,01fh,02bh,024h,028h,024h,02bh,024h,028h,024h,02bh	; 29c4  .&.(.).+$($+$($+
	defb 024h,028h,024h,026h,01fh,023h,01fh,026h,01fh,023h,01fh,026h,01fh,023h,01fh,030h	; 29d4  $($&.#.&.#.&.#.0
	defb 029h,02dh,029h,030h,029h,02dh,029h,030h,029h,02dh,029h,026h,01fh,023h,01fh,028h	; 29e4  )-)0)-)0)-)&.#.(
	defb 01fh,024h,01fh,029h,01fh,026h,01fh,08dh,087h,001h,081h,001h,080h,00eh,083h,003h	; 29f4  .$.).&..........
	defb 03ch,03bh,039h,03bh,039h,037h,039h,037h,035h,037h,035h,034h,035h,034h,032h,034h	; 2a04  <;9;979757545424
	defb 032h,030h,032h,030h,02fh,030h,02fh,02dh,02bh,02dh,02fh,02dh,02fh,030h,02fh,030h	; 2a14  2020/0/-+-/-/0/0
	defb 032h,030h,032h,034h,032h,034h,035h,034h,035h,037h,035h,037h,039h,037h,039h,03bh	; 2a24  202424545757979;
	defb 048h,045h,047h,043h,045h,041h,043h,040h,041h,03eh,040h,03ch,03eh,03bh,03ch,039h	; 2a34  HEGCEAC@A>@<>;<9
	defb 032h,037h,039h,035h,037h,034h,035h,032h,02bh,02dh,02fh,02dh,02fh,030h,02fh,030h	; 2a44  27957452+-/-/0/0
	defb 032h,030h,032h,034h,032h,034h,035h,034h,035h,037h,035h,037h,039h,037h,039h,03bh	; 2a54  202424545757979;
	defb 03ch,034h,037h,030h,03ch,034h,037h,030h,03ch,034h,037h,030h,03ch,034h,037h,030h	; 2a64  <470<470<470<470
	defb 03ch,03bh,039h,037h,035h,034h,032h,030h,037h,02fh,032h,02bh,037h,02fh,032h,02bh	; 2a74  <;9754207/2+7/2+
	defb 037h,02fh,032h,02bh,037h,02fh,032h,02bh,037h,035h,034h,032h,030h,02fh,02dh,02bh	; 2a84  7/2+7/2+75420/-+
	defb 041h,039h,03ch,035h,041h,039h,03ch,035h,041h,039h,03ch,035h,041h,039h,03ch,035h	; 2a94  A9<5A9<5A9<5A9<5
	defb 041h,040h,03eh,03ch,03bh,039h,037h,035h,037h,02fh,032h,02bh,037h,02fh,032h,02bh	; 2aa4  A@><;9757/2+7/2+
	defb 037h,02fh,032h,02bh,037h,02fh,032h,02bh,037h,035h,034h,032h,030h,02fh,02dh,02bh	; 2ab4  7/2+7/2+75420/-+
	defb 08dh	; 2ac4

; ----------------------------------------------------------------------
; DATOS musica_voz_1: La partitura, primera voz
;   0x2ac5..0x2af4  (47 bytes)
DATA_musica_voz_1:
	defb 085h,064h,08eh,000h,08ch,000h,08ch,000h,08ch,000h,08ch,003h,08ch,003h,08eh,001h	; 2ac5  .d..............
	defb 08ch,003h,08ch,003h,08eh,000h,08ch,000h,08ch,000h,08ch,000h,08ch,003h,08ch,003h	; 2ad5  ................
	defb 08eh,001h,08ch,003h,08ch,003h,08eh,000h,08ch,005h,08ch,005h,08ch,005h,082h	; 2ae5  ...............

; ----------------------------------------------------------------------
; DATOS musica_voz_2: La partitura, segunda voz
;   0x2af4..0x2b23  (47 bytes)
DATA_musica_voz_2:
	defb 085h,064h,08eh,000h,08ch,001h,08ch,001h,08ch,001h,08ch,004h,08ch,004h,08eh,001h	; 2af4  .d..............
	defb 08ch,004h,08ch,004h,08eh,000h,08ch,001h,08ch,001h,08ch,001h,08ch,004h,08ch,004h	; 2b04  ................
	defb 08eh,001h,08ch,004h,08ch,004h,08eh,000h,08ch,006h,08ch,006h,08ch,006h,082h	; 2b14  ...............

; ----------------------------------------------------------------------
; DATOS musica_voz_3: La partitura, tercera voz
;   0x2b23..0x2b6a  (71 bytes)
DATA_musica_voz_3:
	defb 085h,064h,08eh,000h,08ch,002h,08eh,00ch,08ch,002h,08eh,018h,08ch,002h,08eh,00ch	; 2b23  .d..............
	defb 08ch,003h,08eh,018h,08ch,003h,08eh,00dh,08ch,003h,08eh,019h,08ch,003h,08eh,000h	; 2b33  ................
	defb 08ch,002h,08eh,00ch,08ch,002h,08eh,018h,08ch,002h,08eh,00ch,08ch,003h,08eh,018h	; 2b43  ................
	defb 08ch,003h,08eh,00dh,08ch,003h,08eh,019h,08ch,003h,08eh,00ch,08ch,006h,08eh,018h	; 2b53  ................
	defb 08ch,006h,08eh,024h,08ch,006h,082h	; 2b63

; ======================================================================
; CODIGO 0x2b6a..0x2b86  (28 bytes)
; ======================================================================


redefine_y_vuelve_al_teclado:		; Las teclas nuevas valen para el teclado, asi que lo elige
	call redefine_las_teclas		;2b6a   ; seis
	ld a,000h		;2b6d   ; 0, para si se juega con la palanca
	ld (01000h),a		;2b6f   ; guarda si se juega con la palanca
	ret			;2b72   ; fin de redefine_y_vuelve_al_teclado
mira_el_1_al_5:		; Las opciones del menu, un bit por cada una
	ld ix,02b86h		;2b73   ; fila y bit del 1, 2, 3, 4 y 0
	push hl			;2b77   ; guarda HL mientras llama a mira_las_cinco
	ld hl,02b90h		;2b78   ; un byte a cero
	ld (hl),000h		;2b7b   ; 0, en un byte a cero
	ld e,000h		;2b7d
	ld b,005h		;2b7f
	call mira_las_cinco		;2b81   ; B parejas de fila y bit
	pop hl			;2b84   ; HL otra vez, como en 0x2B77
	ret			;2b85   ; fin de mira_el_1_al_5

; ----------------------------------------------------------------------
; DATOS teclas_del_menu: Fila y bit del 1, 2, 3, 4 y 0
;   0x2b86..0x2b90  (10 bytes)
DATA_teclas_del_menu:
	defb 0f0h,002h,0f0h,004h,0f0h,008h,0f0h,010h,0f0h,001h	; 2b86  ..........

; ----------------------------------------------------------------------
; DATOS cero_2B90: Se pone a cero y nadie lo mira
;   0x2b90..0x2b91  (1 bytes)
DATA_cero_2B90:
	defb 000h	; 2b90

; ======================================================================
; CODIGO 0x2b91..0x2cbf  (302 bytes)
; ======================================================================


redefine_las_teclas:		; Seis: pausa, fuego, arriba, abajo, izquierda y derecha
	call borra_la_pantalla		;2b91   ; puntos y colores
	call empieza_a_apuntar		;2b94   ; quita las marcas del teclado
	ld b,040h		;2b97
	ld c,030h		;2b99
	call casilla_a_vram		;2b9b   ; de la linea B y la columna C, en puntos, a HL
	ld de,02cc6h		;2b9e
	call han_tocado_algo_5		;2ba1   ; atras, a 0x21AB: de la linea B y la columna C
	call pide_una_tecla		;2ba4   ; la apunta con su fila y su bit
	ld a,078h		;2ba7
	ex af,af'			;2ba9   ; guarda A en el otro juego: la tecla pulsada
	ld a,(02e81h)		;2baa   ; la tecla pulsada
	ld b,058h		;2bad
	ld c,030h		;2baf
	call casilla_a_vram		;2bb1   ; de la linea B y la columna C, en puntos, a HL
	cp 024h		;2bb4   ; 0x24?
	push af			;2bb6   ; guarda A y banderas mientras llama a nombre_de_una_tecla
	call c,nombre_de_una_tecla		;2bb7   ; escribe el de las que no son una letra
	pop af			;2bba   ; A y banderas otra vez: una cuenta de 65536, y pantalla limpia
	jr c,redefine_las_teclas_1		;2bbb   ; si: adelante, a 0x2BC0: una cuenta de 65536, y pantalla limpia
	call han_tocado_algo_2		;2bbd   ; atras, a 0x2150
redefine_las_teclas_1:
	call espera_y_borra		;2bc0   ; una cuenta de 65536, y pantalla limpia
	ld b,040h		;2bc3
	ld c,030h		;2bc5
	call casilla_a_vram		;2bc7   ; de la linea B y la columna C, en puntos, a HL
	ld de,02ccdh		;2bca
	call han_tocado_algo_5		;2bcd   ; atras, a 0x21AB: de la linea B y la columna C
	call pide_una_tecla		;2bd0   ; la apunta con su fila y su bit
	ld a,078h		;2bd3
	ex af,af'			;2bd5   ; recupera el A guardado: la tecla pulsada
	ld a,(02e81h)		;2bd6   ; la tecla pulsada
	ld b,058h		;2bd9
	ld c,030h		;2bdb
	call casilla_a_vram		;2bdd   ; de la linea B y la columna C, en puntos, a HL
	cp 024h		;2be0   ; 0x24?
	push af			;2be2   ; guarda A y banderas mientras llama a nombre_de_una_tecla
	call c,nombre_de_una_tecla		;2be3   ; escribe el de las que no son una letra
	pop af			;2be6   ; A y banderas otra vez: una cuenta de 65536, y pantalla limpia
	jr c,redefine_las_teclas_2		;2be7   ; si: adelante, a 0x2BEC: una cuenta de 65536, y pantalla limpia
	call han_tocado_algo_2		;2be9   ; atras, a 0x2150
redefine_las_teclas_2:
	call espera_y_borra		;2bec   ; una cuenta de 65536, y pantalla limpia
	ld b,040h		;2bef
	ld c,030h		;2bf1
	call casilla_a_vram		;2bf3   ; de la linea B y la columna C, en puntos, a HL
	ld de,02cd7h		;2bf6
	call han_tocado_algo_5		;2bf9   ; atras, a 0x21AB: de la linea B y la columna C
	call pide_una_tecla		;2bfc   ; la apunta con su fila y su bit
	ld a,078h		;2bff
	ex af,af'			;2c01   ; guarda A en el otro juego: la tecla pulsada
	ld a,(02e81h)		;2c02   ; la tecla pulsada
	ld b,058h		;2c05
	ld c,030h		;2c07
	call casilla_a_vram		;2c09   ; de la linea B y la columna C, en puntos, a HL
	cp 024h		;2c0c   ; 0x24?
	push af			;2c0e   ; guarda A y banderas mientras llama a nombre_de_una_tecla
	call c,nombre_de_una_tecla		;2c0f   ; escribe el de las que no son una letra
	pop af			;2c12   ; A y banderas otra vez: una cuenta de 65536, y pantalla limpia
	jr c,redefine_las_teclas_3		;2c13   ; si: adelante, a 0x2C18: una cuenta de 65536, y pantalla limpia
	call han_tocado_algo_2		;2c15   ; atras, a 0x2150
redefine_las_teclas_3:
	call espera_y_borra		;2c18   ; una cuenta de 65536, y pantalla limpia
	ld b,040h		;2c1b
	ld c,030h		;2c1d
	call casilla_a_vram		;2c1f   ; de la linea B y la columna C, en puntos, a HL
	ld de,02ce1h		;2c22
	call han_tocado_algo_5		;2c25   ; atras, a 0x21AB: de la linea B y la columna C
	call pide_una_tecla		;2c28   ; la apunta con su fila y su bit
	ld a,078h		;2c2b
	ex af,af'			;2c2d   ; recupera el A guardado: la tecla pulsada
	ld a,(02e81h)		;2c2e   ; la tecla pulsada
	ld b,058h		;2c31   ; 88 vueltas
	ld c,030h		;2c33
	call casilla_a_vram		;2c35   ; de la linea B y la columna C, en puntos, a HL
	cp 024h		;2c38   ; 0x24?
	push af			;2c3a   ; guarda A y banderas mientras llama a nombre_de_una_tecla
	call c,nombre_de_una_tecla		;2c3b   ; escribe el de las que no son una letra
	pop af			;2c3e   ; A y banderas otra vez: una cuenta de 65536, y pantalla limpia
	jr c,redefine_las_teclas_4		;2c3f   ; si: adelante, a 0x2C44: una cuenta de 65536, y pantalla limpia
	call han_tocado_algo_2		;2c41   ; atras, a 0x2150
redefine_las_teclas_4:
	call espera_y_borra		;2c44   ; una cuenta de 65536, y pantalla limpia
	ld b,040h		;2c47   ; 64 vueltas
	ld c,030h		;2c49
	call casilla_a_vram		;2c4b   ; de la linea B y la columna C, en puntos, a HL
	ld de,02ceeh		;2c4e
	call han_tocado_algo_5		;2c51   ; atras, a 0x21AB: de la linea B y la columna C
	call pide_una_tecla		;2c54   ; la apunta con su fila y su bit
	ld a,078h		;2c57
	ex af,af'			;2c59   ; guarda A en el otro juego: la tecla pulsada
	ld a,(02e81h)		;2c5a   ; la tecla pulsada
	ld b,058h		;2c5d   ; 88 vueltas
	ld c,030h		;2c5f
	call casilla_a_vram		;2c61   ; de la linea B y la columna C, en puntos, a HL
	cp 024h		;2c64   ; 0x24?
	push af			;2c66   ; guarda A y banderas mientras llama a nombre_de_una_tecla
	call c,nombre_de_una_tecla		;2c67   ; escribe el de las que no son una letra
	pop af			;2c6a   ; A y banderas otra vez: una cuenta de 65536, y pantalla limpia
	jr c,redefine_las_teclas_5		;2c6b   ; si: adelante, a 0x2C70: una cuenta de 65536, y pantalla limpia
	call han_tocado_algo_2		;2c6d   ; atras, a 0x2150
redefine_las_teclas_5:
	call espera_y_borra		;2c70   ; una cuenta de 65536, y pantalla limpia
	ld b,040h		;2c73   ; 64 vueltas
	ld c,030h		;2c75
	call casilla_a_vram		;2c77   ; de la linea B y la columna C, en puntos, a HL
	ld de,02cbfh		;2c7a   ; PAUSA, FUEGO, ARRIBA, ABAJO, IZQUIERDA y DERECHA
	call han_tocado_algo_5		;2c7d   ; atras, a 0x21AB: de la linea B y la columna C
	call pide_una_tecla		;2c80   ; la apunta con su fila y su bit
	ld a,078h		;2c83
	ex af,af'			;2c85   ; recupera el A guardado: la tecla pulsada
	ld a,(02e81h)		;2c86   ; la tecla pulsada
	ld b,058h		;2c89   ; 88 vueltas
	ld c,030h		;2c8b
	call casilla_a_vram		;2c8d   ; de la linea B y la columna C, en puntos, a HL
	cp 024h		;2c90   ; 0x24?
	push af			;2c92   ; guarda A y banderas mientras llama a nombre_de_una_tecla
	call c,nombre_de_una_tecla		;2c93   ; escribe el de las que no son una letra
	pop af			;2c96   ; A y banderas otra vez, como en 0x2C92
	jr c,acaba_de_elegir_teclas		;2c97   ; si: borra y vuelve
	call han_tocado_algo_2		;2c99   ; atras, a 0x2150
acaba_de_elegir_teclas:		; Borra y vuelve
	jp espera_y_borra		;2c9c   ; una cuenta de 65536, y pantalla limpia
nombre_de_una_tecla:		; Escribe el de las que no son una letra
	ld d,000h		;2c9f
	push hl			;2ca1   ; guarda HL: el bucle lo gasta
	push bc			;2ca2   ; guarda BC: el bucle lo gasta
	ld b,a			;2ca3
	ld hl,02d1bh		;2ca4   ; cuantas letras, color y nombre
nombre_de_una_tecla_1:
	ld e,(hl)			;2ca7   ; E, de cuantas letras, color y nombre
	inc e			;2ca8   ; cuantas letras, color y nombre + 1
	inc e			;2ca9   ; cuantas letras, color y nombre + 1
	add hl,de			;2caa   ; cuantas letras, color y nombre + DE
	djnz nombre_de_una_tecla_1		;2cab   ; repite desde 0x2CA7, B vueltas
	ex de,hl			;2cad   ; HL pasa a DE: cuantas letras, color y nombre
	inc de			;2cae   ; DE al byte siguiente, para la proxima
	pop bc			;2caf   ; BC otra vez, como en 0x2CA2
	pop hl			;2cb0   ; HL otra vez, como en 0x2CA1
	jp han_tocado_algo_5		;2cb1   ; atras, a 0x21AB: de la linea B y la columna C
espera_y_borra:		; Una cuenta de 65536, y pantalla limpia
	ld bc,00000h		;2cb4
espera_y_borra_1:
	dec bc			;2cb7   ; BC, una vuelta menos
	ld a,b			;2cb8   ; queda algo en BC?
	or c			;2cb9   ; cero si los dos bytes de BC lo son
	jr nz,espera_y_borra_1		;2cba   ; no: atras, a 0x2CB7
	jp borra_la_pantalla		;2cbc   ; puntos y colores

; ----------------------------------------------------------------------
; DATOS rotulos_de_las_teclas: PAUSA, FUEGO, ARRIBA, ABAJO, IZQUIERDA y
;   DERECHA
;   0x2cbf..0x2d1b  (92 bytes)
DATA_rotulos_de_las_teclas:
	defb 020h,050h,041h,055h,053h,041h,0a0h,010h,046h,055h,045h,047h,04fh,0a0h,028h,05bh	; 2cbf   PAUSA..FUEGO.([
	defb 020h,041h,052h,052h,049h,042h,041h,0a0h,028h,05ch,020h,041h,042h,041h,04ah,04fh	; 2ccf   ARRIBA.(\ ABAJO
	defb 020h,0a0h,028h,05dh,020h,049h,05ah,051h,055h,049h,045h,052h,044h,041h,0a0h,028h	; 2cdf   .(] IZQUIERDA.(
	defb 05eh,020h,044h,045h,052h,045h,043h,048h,041h,0a0h,078h,045h,053h,050h,041h,043h	; 2cef  ^ DERECHA.xESPAC
	defb 049h,04fh,0a0h,078h,053h,020h,053h,048h,049h,046h,054h,0a0h,078h,043h,020h,053h	; 2cff  IO.xS SHIFT.xC S
	defb 048h,049h,046h,054h,0a0h,078h,045h,04eh,054h,045h,052h,0a0h	; 2d0f  HIFT.xENTER.

; ----------------------------------------------------------------------
; DATOS nombres_de_las_teclas: Cuantas letras, color y nombre
;   0x2d1b..0x2de5  (202 bytes)
DATA_nombres_de_las_teclas:
	defb 001h,001h,001h,005h,078h,053h,048h,049h,046h,0d4h,004h,078h,043h,054h,052h,0cch	; 2d1b  ....xSHIF..xCTR.
	defb 005h,078h,047h,052h,041h,050h,0c8h,004h,078h,043h,041h,050h,0d3h,001h,078h,0a0h	; 2d2b  .xGRAP..xCAP..x.
	defb 003h,078h,046h,020h,0b1h,003h,078h,046h,020h,0b2h,003h,078h,046h,020h,0b3h,003h	; 2d3b  .xF ..xF ..xF ..
	defb 078h,046h,020h,0b4h,003h,078h,046h,020h,0b5h,006h,078h,045h,053h,043h,041h,050h	; 2d4b  xF ..xF ..xESCAP
	defb 0c5h,003h,078h,054h,041h,0c2h,004h,078h,053h,054h,04fh,0d0h,002h,078h,042h,0d3h	; 2d5b  ..xTA..xSTO..xB.
	defb 006h,078h,053h,045h,04ch,045h,043h,0d4h,005h,078h,045h,04eh,054h,045h,0d2h,007h	; 2d6b  .xSELEC..xENTE..
	defb 078h,053h,050h,041h,043h,045h,020h,0a0h,004h,078h,048h,04fh,04dh,0c5h,003h,078h	; 2d7b  xSPACE ..xHOM..x
	defb 049h,04eh,0d3h,003h,078h,044h,045h,0cch,00bh,078h,043h,055h,052h,053h,04fh,052h	; 2d8b  IN..xDE..xCURSOR
	defb 020h,049h,05ah,051h,0a0h,00bh,078h,043h,055h,052h,053h,04fh,052h,020h,041h,052h	; 2d9b   IZQ..xCURSOR AR
	defb 052h,0a0h,00bh,078h,043h,055h,052h,053h,04fh,052h,020h,041h,042h,04ah,0a0h,00bh	; 2dab  R..xCURSOR ABJ..
	defb 078h,043h,055h,052h,053h,04fh,052h,020h,044h,043h,048h,0a0h,001h,078h,0a0h,001h	; 2dbb  xCURSOR DCH..x..
	defb 078h,0a0h,001h,078h,0a0h,001h,078h,0a0h,001h,078h,0a0h,001h,078h,0a0h,001h,078h	; 2dcb  x..x..x..x..x..x
	defb 0a0h,001h,078h,0a0h,001h,078h,0a0h,001h,078h,0a0h	; 2ddb  ..x..x..x.

; ======================================================================
; CODIGO 0x2de5..0x2e37  (82 bytes)
; ======================================================================


empieza_a_apuntar:		; Quita las marcas del teclado
	ld hl,01003h		;2de5   ; las teclas del juego
	ld (02e7fh),hl		;2de8   ; guarda donde se apunta la tecla
	ld hl,02e37h		;2deb   ; las 72 teclas, por filas
	ld b,048h		;2dee   ; 72 vueltas
empieza_a_apuntar_1:
	res 7,(hl)		;2df0   ; quita el bit 7 de las 72 teclas, por filas
	inc hl			;2df2   ; HL al byte siguiente de las 72 teclas, por filas
	djnz empieza_a_apuntar_1		;2df3   ; repite desde 0x2DF0, 72 vueltas
	ret			;2df5   ; fin de empieza_a_apuntar
pide_una_tecla:		; La apunta con su fila y su bit; si ya se ha usado, pide otra
	ld hl,(02e7fh)		;2df6   ; donde se apunta la tecla
	call espera_que_suelten		;2df9   ; todas
pide_una_tecla_1:
	ld de,0f000h		;2dfc
pide_una_tecla_2:
	ld a,d			;2dff
	out (0aah),a		;2e00   ; que fila del teclado
	in a,(0a9h)		;2e02   ; la fila del teclado
	ld b,008h		;2e04   ; 8 vueltas
pide_una_tecla_3:
	rrca			;2e06   ; A: gira a la derecha
	jr nc,pide_una_tecla_4		;2e07   ; no: adelante, a 0x2E14
	inc e			;2e09
	djnz pide_una_tecla_3		;2e0a   ; repite desde 0x2E06, 8 vueltas
	inc d			;2e0c
	ld a,d			;2e0d
	cp 0f9h		;2e0e   ; 0xF9?
	jr nz,pide_una_tecla_2		;2e10   ; no: atras, a 0x2DFF: que fila del teclado
	jr pide_una_tecla_1		;2e12   ; atras, a 0x2DFC: que fila del teclado
pide_una_tecla_4:
	ld a,000h		;2e14   ; 0, para guardarlo donde apunta HL
	scf			;2e16   ; acarreo: pide_una_tecla dice que no
pide_una_tecla_5:
	rra			;2e17   ; 0, para guardarlo donde apunta HL: a la derecha: el bit 0 sale al acarreo
	djnz pide_una_tecla_5		;2e18   ; repite desde 0x2E17, B vueltas
	ld (hl),d			;2e1a
	inc hl			;2e1b   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2e1c   ; lo guarda donde apunta HL
	inc hl			;2e1d   ; HL al byte siguiente, para la proxima
	push hl			;2e1e   ; guarda HL: hace falta para otra cosa (las 72 teclas, por filas)
	ld d,000h		;2e1f   ; D a cero: solo cuenta E
	ld hl,02e37h		;2e21   ; las 72 teclas, por filas
	add hl,de			;2e24   ; las 72 teclas, por filas + DE
	ld a,(hl)			;2e25   ; lee las 72 teclas, por filas
	bit 7,a		;2e26   ; bit 7 de las 72 teclas, por filas?
	jr z,pide_una_tecla_6		;2e28   ; no: adelante, a 0x2E2D: la tecla pulsada
	pop hl			;2e2a   ; HL otra vez, como en 0x2E1E
	jr pide_una_tecla		;2e2b   ; la apunta con su fila y su bit
pide_una_tecla_6:
	ld (02e81h),a		;2e2d   ; guarda la tecla pulsada
	set 7,(hl)		;2e30   ; pone el bit 7 de las 72 teclas, por filas
	pop hl			;2e32   ; saca HL, que se guardo antes de llegar aqui
	ld (02e7fh),hl		;2e33   ; guarda donde se apunta la tecla
	ret			;2e36   ; fin de pide_una_tecla

; ----------------------------------------------------------------------
; DATOS teclado: Las 72 teclas, por filas; con el bit 7, ya elegida
;   0x2e37..0x2e7f  (72 bytes)
DATA_teclado:
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,02dh,03dh,05ch,07bh,07dh,03bh	; 2e37  0123456789-=\{};
	defb 03ah,020h,02ch,02eh,02fh,05eh,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah	; 2e47  : ,./^ABCDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah	; 2e57  KLMNOPQRSTUVWXYZ
	defb 001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h	; 2e67  ................
	defb 011h,012h,013h,014h,015h,016h,017h,018h	; 2e77  ........

; ----------------------------------------------------------------------
; DATOS variables_2E7F: donde se apunta la tecla; la tecla pulsada
;   0x2e7f..0x2e82  (3 bytes)
DATA_variables_2E7F:
	defb 000h,000h,000h	; 2e7f

; ======================================================================
; CODIGO 0x2e82..0x2f08  (134 bytes)
; ======================================================================


pantalla_de_mientras_carga:		; El dibujo en blanco y negro que se queda hasta que entra el juego
	di			;2e82   ; sin interrupciones mientras: el registro 1
	call apaga_la_pantalla		;2e83   ; el registro 1
	ld hl,01800h		;2e86
	ld a,l			;2e89
	out (099h),a		;2e8a   ; al VDP
	ld a,h			;2e8c
	and 03fh		;2e8d   ; solo 14 bits de direccion
	or 040h		;2e8f   ; bit 6: es para escribir
	out (099h),a		;2e91   ; al VDP
	ex (sp),hl			;2e93   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;2e94   ; tiempo muerto: el VDP no va mas deprisa
	ld bc,00000h		;2e95
pantalla_de_mientras_carga_1:
	ld a,c			;2e98
	out (098h),a		;2e99   ; a la VRAM
	inc bc			;2e9b   ; BC, uno mas
	ld a,b			;2e9c
	cp 003h		;2e9d   ; 3?
	jr nz,pantalla_de_mientras_carga_1		;2e9f   ; no: atras, a 0x2E98: a la VRAM
	ld hl,02f1dh		;2ea1   ; 6
	ld de,00000h		;2ea4
	ld bc,01800h		;2ea7
	ex de,hl			;2eaa   ; HL pasa a DE: 6
	ld a,l			;2eab
	out (099h),a		;2eac   ; al VDP
	ld a,h			;2eae
	and 03fh		;2eaf   ; solo 14 bits de direccion
	or 040h		;2eb1   ; bit 6: es para escribir
	out (099h),a		;2eb3   ; al VDP
	ex (sp),hl			;2eb5   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;2eb6   ; tiempo muerto: el VDP no va mas deprisa
	ex de,hl			;2eb7   ; HL pasa a DE, y al reves
pantalla_de_mientras_carga_2:
	ld a,(hl)			;2eb8   ; lee el byte que toca: a la VRAM
	out (098h),a		;2eb9   ; a la VRAM
	inc hl			;2ebb   ; HL al byte siguiente, para la proxima
	dec bc			;2ebc   ; BC, una vuelta menos
	ld a,b			;2ebd   ; queda algo en BC?
	or c			;2ebe   ; cero si los dos bytes de BC lo son
	jr nz,pantalla_de_mientras_carga_2		;2ebf   ; no: atras, a 0x2EB8: a la VRAM
	ld a,001h		;2ec1
	ld b,a			;2ec3
	ld c,007h		;2ec4
	ld a,b			;2ec6
	out (099h),a		;2ec7   ; al VDP
	ld a,c			;2ec9
	or 080h		;2eca   ; A, con los bits de 0x80 puestos
	out (099h),a		;2ecc   ; al VDP
	ld a,038h		;2ece
	call color_del_msx		;2ed0   ; el color del Spectrum que hay en A, traducido
	ld hl,02000h		;2ed3
	ld bc,01800h		;2ed6
	di			;2ed9   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;2eda   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;2edb   ; HL, la direccion de la VRAM
pantalla_de_mientras_carga_3:
	ex af,af'			;2ede   ; recupera el A guardado: a la VRAM
	out (098h),a		;2edf   ; a la VRAM
	ex af,af'			;2ee1   ; guarda A en el otro juego
	nop			;2ee2
	nop			;2ee3
	dec bc			;2ee4   ; BC, una vuelta menos
	ld a,b			;2ee5   ; queda algo en BC?
	or c			;2ee6   ; cero si los dos bytes de BC lo son
	jr nz,pantalla_de_mientras_carga_3		;2ee7   ; no: atras, a 0x2EDE: a la VRAM
	jp enciende_al_acabar_el_cuadro		;2ee9   ; el registro 1
apaga_la_pantalla:		; El registro 1
	in a,(099h)		;2eec   ; al VDP
	ld a,0a2h		;2eee
	out (099h),a		;2ef0   ; al VDP
	ld a,081h		;2ef2
	out (099h),a		;2ef4   ; al VDP
	ret			;2ef6   ; fin de apaga_la_pantalla
enciende_al_acabar_el_cuadro:		; El registro 1
	in a,(099h)		;2ef7   ; al VDP
	and a			;2ef9   ; es cero? (al VDP)
	jp p,enciende_al_acabar_el_cuadro		;2efa   ; salta: el registro 1
	in a,(099h)		;2efd   ; al VDP
	ld a,0e2h		;2eff
	out (099h),a		;2f01   ; al VDP
	ld a,081h		;2f03
	out (099h),a		;2f05   ; al VDP
	ret			;2f07   ; fin de enciende_al_acabar_el_cuadro

; ----------------------------------------------------------------------
; DATOS resto_2F08: Un trozo de las rutinas de encender la pantalla
;   0x2f08..0x2f1d  (21 bytes)
DATA_resto_2F08:
	defb 03eh,0a2h,032h,014h,02fh,0c9h,03eh,0e2h,032h,014h,02fh,0c9h,0e2h,002h,0e2h,006h	; 2f08  >.2./.>.2./.....
	defb 080h,000h,036h,007h,011h	; 2f18

; ----------------------------------------------------------------------
; DATOS puntos_de_la_pantalla_de_mientras_carga: 6.144 bytes
;   0x2f1d..0x471d  (6144 bytes)
DATA_puntos_de_la_pantalla_de_mientras_carga:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h	; 2f3d  ................
	defb 000h,000h,000h,000h,000h,000h,00ah,0f0h,000h,000h,000h,000h,007h,00ch,000h,000h	; 2f4d  ................
	defb 000h,002h,00fh,038h,080h,000h,000h,000h,000h,0d4h,000h,000h,000h,000h,000h,000h	; 2f5d  ...8............
	defb 0bdh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,00eh	; 2f6d  ................
	defb 000h,002h,004h,008h,030h,0c0h,080h,010h,020h,0cch,0c2h,081h,0c0h,080h,0c0h,09fh	; 2f7d  ....0... .......
	defb 0c0h,0c8h,044h,0c0h,070h,029h,018h,009h,046h,006h,037h,07ah,0e0h,040h,0c0h,07eh	; 2f8d  ..D.p)..F.7z.@.~
	defb 080h,010h,029h,0f7h,000h,000h,000h,0ffh,020h,020h,05bh,0a5h,000h,000h,000h,0ffh	; 2f9d  ..).....  [.....
	defb 000h,00ah,0d4h,03bh,000h,000h,000h,0efh,000h,000h,0a7h,0d2h,000h,000h,000h,07fh	; 2fad  ...;............
	defb 080h,080h,0ffh,094h,000h,000h,000h,0ffh,000h,000h,078h,02dh,000h,000h,000h,0ffh	; 2fbd  ..........x-....
	defb 000h,000h,0dfh,0eeh,000h,000h,000h,0ffh,004h,001h,0ffh,057h,000h,000h,000h,0ffh	; 2fcd  ...........W....
	defb 000h,080h,040h,0f0h,07ch,056h,06bh,0a1h,000h,008h,006h,001h,000h,000h,000h,080h	; 2fdd  ..@.|Vk.........
	defb 000h,000h,000h,000h,020h,010h,00ch,001h,000h,000h,000h,000h,000h,000h,000h,0c0h	; 2fed  .... ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ffd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 300d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 301d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 302d  ................
	defb 000h,000h,001h,002h,008h,000h,000h,000h,019h,050h,000h,000h,000h,000h,000h,000h	; 303d  .........P......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 304d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 305d  ................
	defb 000h,000h,000h,001h,006h,00ch,073h,023h,01ch,038h,0c0h,0c0h,080h,080h,080h,000h	; 306d  ......s#.8......
	defb 008h,010h,008h,000h,008h,008h,00bh,000h,05ah,094h,056h,085h,056h,094h,0d6h,0f4h	; 307d  ........Z.V.V...
	defb 0c4h,038h,003h,001h,0e0h,0fch,0f7h,0a8h,03fh,01bh,09dh,060h,01fh,001h,080h,0c8h	; 308d  .8......?..`....
	defb 0edh,0c4h,02dh,070h,020h,0f0h,01fh,001h,05ah,080h,0fah,000h,000h,000h,0ffh,0a1h	; 309d  ..-p ...Z.......
	defb 0d0h,000h,0dch,000h,000h,000h,0feh,02fh,001h,052h,081h,042h,084h,00ah,0ffh,040h	; 30ad  ......./.R.B...@
	defb 06fh,010h,027h,084h,006h,004h,0ffh,004h,052h,000h,072h,000h,000h,000h,07fh,000h	; 30bd  o.'.....R.r.....
	defb 090h,002h,090h,018h,010h,030h,0f7h,072h,00bh,017h,0bdh,013h,003h,006h,098h,017h	; 30cd  .....0.r........
	defb 080h,0a1h,078h,0fdh,088h,01ch,06eh,0e7h,0c0h,070h,0ach,016h,003h,005h,000h,000h	; 30dd  ..x...n..p......
	defb 000h,000h,000h,000h,000h,080h,040h,0b0h,0a0h,040h,022h,008h,007h,000h,000h,000h	; 30ed  ......@..@".....
	defb 000h,000h,000h,000h,000h,0e0h,018h,008h,000h,000h,000h,000h,000h,000h,000h,000h	; 30fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 310d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	; 311d  ................
	defb 000h,000h,001h,006h,038h,000h,080h,038h,000h,000h,000h,000h,000h,000h,000h,000h	; 312d  ....8..8........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 313d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,004h,008h,091h	; 314d  ................
	defb 000h,000h,0c1h,080h,080h,083h,088h,020h,021h,084h,028h,010h,0e0h,0c0h,040h,080h	; 315d  ....... !.(...@.
	defb 007h,005h,009h,009h,011h,011h,021h,0c1h,000h,000h,080h,000h,080h,000h,000h,0b4h	; 316d  ......!.........
	defb 008h,000h,000h,008h,008h,000h,000h,008h,036h,014h,012h,014h,000h,014h,014h,006h	; 317d  ........6.......
	defb 0c4h,0a9h,0c2h,0a9h,042h,0a8h,0a9h,040h,0cfh,0cah,0d9h,048h,0d1h,048h,0c8h,0d4h	; 318d  ....B..@...H.H..
	defb 0c1h,0bdh,02dh,0d5h,02dh,055h,055h,02dh,05bh,080h,000h,000h,000h,000h,000h,000h	; 319d  ..-.-UU-[.......
	defb 0feh,000h,000h,000h,000h,000h,001h,01eh,0e7h,000h,000h,000h,001h,006h,09ch,0a8h	; 31ad  ................
	defb 0fbh,000h,000h,02ch,050h,0b0h,020h,050h,033h,000h,000h,000h,000h,000h,000h,000h	; 31bd  ...,P. P3.......
	defb 0fch,000h,000h,000h,000h,000h,000h,0dch,0e3h,012h,000h,012h,000h,012h,012h,001h	; 31cd  ................
	defb 04fh,087h,04eh,0a7h,00eh,025h,0a7h,00eh,000h,080h,080h,000h,040h,060h,060h,0f0h	; 31dd  O.N..%......@``.
	defb 048h,004h,083h,005h,003h,000h,000h,000h,000h,000h,000h,000h,080h,0c0h,070h,098h	; 31ed  H.............p.
	defb 00eh,000h,000h,000h,000h,000h,000h,000h,000h,040h,020h,038h,006h,003h,000h,000h	; 31fd  .........@ 8....
	defb 000h,000h,000h,000h,000h,000h,070h,00ch,000h,000h,000h,000h,000h,000h,000h,000h	; 320d  ......p.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,004h,000h,001h,063h,0bdh,090h,080h	; 321d  ............c...
	defb 010h,028h,014h,0c0h,08ch,070h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 322d  .(...p..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,008h,010h	; 323d  ................
	defb 000h,006h,018h,000h,080h,000h,000h,000h,011h,021h,020h,040h,041h,041h,041h,086h	; 324d  .........! @AAA.
	defb 000h,001h,002h,006h,006h,004h,008h,088h,080h,001h,003h,007h,004h,009h,010h,019h	; 325d  ................
	defb 09fh,01bh,000h,000h,000h,0e0h,0b8h,017h,00eh,083h,002h,000h,002h,003h,002h,081h	; 326d  ................
	defb 000h,0c0h,0ach,007h,00ah,001h,000h,000h,014h,016h,014h,092h,0f5h,05ah,034h,016h	; 327d  .............Z4.
	defb 0a0h,0c2h,0fdh,00fh,000h,000h,080h,070h,04ah,0d0h,0cah,0cch,04fh,000h,000h,000h	; 328d  .......pJ...O...
	defb 095h,00dh,055h,00dh,015h,0f5h,00dh,003h,000h,000h,001h,000h,001h,001h,001h,011h	; 329d  ..U.............
	defb 069h,0d0h,0a1h,0c0h,041h,080h,040h,080h,0c0h,0a3h,00eh,0bch,014h,000h,000h,000h	; 32ad  i...A.@.........
	defb 0e8h,044h,030h,03bh,010h,00fh,000h,000h,00bh,01eh,0b4h,020h,060h,0c0h,080h,002h	; 32bd  .D0;....... `...
	defb 07ch,0a4h,00ah,001h,000h,000h,020h,0d4h,012h,001h,013h,0e1h,044h,0e8h,063h,023h	; 32cd  |..... .....D.c#
	defb 0a7h,04eh,0f0h,000h,007h,06bh,0bfh,06ah,0b0h,010h,030h,0d0h,0b8h,0fch,038h,054h	; 32dd  .N...k.j..0...8T
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,00eh,015h,009h,000h,002h,000h,000h	; 32ed  ................
	defb 000h,000h,020h,0c0h,0a0h,050h,020h,010h,000h,000h,000h,000h,000h,000h,000h,000h	; 32fd  .. ..P .........
	defb 002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 330d  ................
	defb 021h,001h,001h,000h,003h,004h,002h,004h,052h,0a5h,000h,0e8h,060h,001h,000h,001h	; 331d  !.......R...`...
	defb 000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 332d  .@..............
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,040h,000h,000h,000h,000h,080h,000h	; 333d  .........@......
	defb 000h,001h,007h,004h,000h,000h,000h,000h,098h,020h,080h,088h,080h,040h,050h,040h	; 334d  ......... ...@P@
	defb 088h,080h,080h,080h,000h,020h,030h,0c9h,010h,021h,054h,06fh,080h,083h,080h,000h	; 335d  ..... 0..!To....
	defb 00ah,000h,000h,000h,000h,000h,000h,000h,07ah,0b5h,002h,003h,002h,000h,002h,003h	; 336d  ........z.......
	defb 000h,000h,000h,000h,000h,000h,000h,0a5h,016h,002h,014h,01ah,014h,016h,004h,056h	; 337d  ...............V
	defb 06fh,04ah,041h,060h,051h,040h,061h,040h,0cfh,0cch,049h,0e4h,048h,0c8h,048h,0c4h	; 338d  oJA`Q@a@..I.H.H.
	defb 003h,0f9h,05dh,02dh,01ch,00dh,014h,00dh,023h,07eh,02ch,04ah,03ch,078h,0c1h,043h	; 339d  ..]-....#~,J<x.C
	defb 000h,080h,007h,01ch,070h,0c0h,080h,000h,000h,03fh,080h,000h,000h,000h,000h,000h	; 33ad  ....p....?......
	defb 000h,070h,006h,000h,000h,000h,00ch,020h,001h,003h,001h,0c0h,030h,008h,004h,002h	; 33bd  .p..... ....0...
	defb 0f8h,08dh,046h,0a3h,07ah,017h,00ah,015h,007h,000h,006h,000h,096h,038h,036h,02dh	; 33cd  ..F.z........86-
	defb 0a8h,06ah,02ah,068h,02dh,06ah,06fh,06ch,034h,056h,070h,036h,071h,0b2h,0e1h,00eh	; 33dd  .j*h-jol4Vp6q...
	defb 000h,000h,000h,000h,000h,000h,000h,080h,001h,000h,000h,000h,000h,000h,000h,000h	; 33ed  ................
	defb 010h,008h,000h,004h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,040h	; 33fd  ...............@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 340d  ................
	defb 000h,004h,007h,00ah,000h,000h,004h,006h,000h,001h,040h,040h,000h,012h,080h,012h	; 341d  ..........@@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,004h,006h,000h,002h,001h	; 342d  ................
	defb 00bh,01dh,058h,000h,010h,000h,020h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 343d  ..X... @........
	defb 000h,000h,000h,000h,000h,020h,000h,000h,051h,052h,045h,02fh,025h,024h,028h,021h	; 344d  ..... ..QRE/%$(!
	defb 028h,0c9h,0d3h,095h,025h,059h,0a1h,04ah,000h,000h,000h,001h,001h,0d4h,002h,006h	; 345d  (...%Y.J........
	defb 000h,000h,000h,000h,000h,0fdh,050h,000h,002h,000h,000h,002h,003h,0beh,013h,002h	; 346d  ......P.........
	defb 05fh,003h,012h,002h,003h,002h,003h,002h,0f4h,014h,015h,011h,014h,004h,014h,010h	; 347d  _...............
	defb 042h,03fh,081h,000h,000h,0ebh,0f0h,0c0h,0cch,0c9h,0cfh,000h,000h,0cfh,0e5h,04ah	; 348d  B?.............J
	defb 014h,02dh,0feh,003h,002h,0f6h,03dh,0f4h,086h,0cch,098h,017h,031h,021h,061h,060h	; 349d  .-....=.....1!a`
	defb 000h,000h,000h,0c0h,038h,086h,00fh,09ah,000h,001h,042h,020h,000h,008h,089h,066h	; 34ad  ....8.....B ...f
	defb 080h,000h,000h,007h,01ch,078h,0b4h,024h,001h,000h,0fah,0a0h,020h,020h,040h,040h	; 34bd  .....x.$....  @@
	defb 002h,085h,042h,001h,022h,010h,010h,008h,0e7h,0edh,0dch,077h,0e7h,046h,0e0h,0c6h	; 34cd  ..B."......w.F..
	defb 0a0h,000h,005h,0a7h,0eeh,026h,06eh,024h,008h,016h,071h,071h,053h,071h,073h,011h	; 34dd  .....&n$..qqSqs.
	defb 0c0h,0c0h,0c0h,0c0h,060h,0b0h,060h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; 34ed  ....`.`0........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,020h,004h,000h,002h,000h,001h	; 34fd  .........  .....
	defb 000h,004h,001h,000h,001h,000h,000h,000h,000h,000h,000h,080h,000h,080h,000h,000h	; 350d  ................
	defb 004h,00eh,004h,006h,004h,002h,004h,002h,000h,002h,020h,002h,080h,000h,024h,000h	; 351d  .......... ...$.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,017h,005h,042h,000h,006h,024h,000h,030h	; 352d  ..........B..$.0
	defb 010h,018h,090h,018h,018h,008h,024h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 353d  ......$@........
	defb 000h,000h,000h,000h,003h,001h,001h,000h,021h,054h,04ah,0f2h,03ah,00fh,0e4h,094h	; 354d  ........!TJ.:...
	defb 05ah,07ah,072h,052h,0a4h,01ch,08ch,01bh,004h,004h,000h,004h,003h,000h,009h,0feh	; 355d  ZzrR............
	defb 008h,000h,008h,008h,007h,03ch,0c0h,003h,003h,002h,003h,03fh,0e0h,000h,00fh,0f6h	; 356d  .....<.....?....
	defb 000h,002h,081h,0feh,009h,0f2h,081h,003h,014h,034h,0d4h,094h,014h,014h,004h,094h	; 357d  .........4......
	defb 0a0h,0e0h,0d0h,0a0h,0c0h,0a0h,078h,0ffh,0ech,048h,06ch,048h,048h,048h,0e8h,04fh	; 358d  ......x..HlHHH.O
	defb 02ah,01ch,018h,054h,0b8h,0d0h,068h,0d4h,0c0h,0c0h,0c0h,080h,080h,080h,000h,080h	; 359d  *..T..h.........
	defb 092h,04ch,031h,00eh,000h,000h,007h,078h,021h,040h,080h,000h,000h,000h,0ffh,000h	; 35ad  .L1....x!@......
	defb 018h,0c3h,03ch,000h,000h,000h,0ffh,000h,080h,000h,000h,000h,000h,000h,000h,0f8h	; 35bd  ..<.............
	defb 009h,008h,004h,004h,064h,014h,004h,060h,020h,094h,004h,044h,020h,086h,003h,017h	; 35cd  ....d..` ..D ...
	defb 066h,064h,026h,066h,065h,0a6h,0efh,080h,037h,031h,017h,031h,051h,031h,0f3h,005h	; 35dd  fd&fe...71.1Q1..
	defb 0b8h,03ch,0b4h,02ah,0a7h,021h,022h,021h,000h,000h,000h,000h,000h,080h,080h,040h	; 35ed  .<.*.!"!.......@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 35fd  ................
	defb 080h,000h,040h,020h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 360d  ..@ ............
	defb 004h,002h,006h,002h,006h,002h,004h,042h,004h,000h,020h,000h,000h,000h,000h,010h	; 361d  .......B.. .....
	defb 000h,000h,000h,001h,040h,090h,000h,000h,010h,008h,006h,005h,000h,004h,010h,000h	; 362d  ....@...........
	defb 000h,008h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,001h,000h,001h,002h	; 363d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,072h,09ah,0c0h,078h,061h,040h,060h,050h	; 364d  ........r..xa@`P
	defb 000h,053h,020h,040h,020h,040h,000h,04fh,000h,0f7h,004h,004h,000h,002h,0ffh,000h	; 365d  .S @ @.O........
	defb 01eh,0ech,010h,024h,040h,084h,086h,004h,002h,003h,002h,003h,001h,00eh,030h,040h	; 366d  ...$@.........0@
	defb 001h,003h,081h,050h,0f7h,01ch,004h,002h,056h,0b5h,016h,015h,097h,057h,02eh,02fh	; 367d  ...P....V....W./
	defb 0c0h,080h,000h,080h,014h,0f9h,02fh,013h,03fh,01ah,030h,0c0h,0a0h,090h,0e0h,040h	; 368d  ....../.?.0....@
	defb 028h,0c0h,000h,008h,000h,000h,000h,000h,091h,01fh,089h,08ch,08ch,084h,044h,044h	; 369d  (.............DD
	defb 090h,020h,020h,0a0h,0c0h,040h,000h,000h,000h,01eh,031h,062h,060h,060h,031h,0deh	; 36ad  .  ..@....1b``1.
	defb 000h,000h,000h,080h,0f6h,080h,000h,000h,017h,009h,00ah,00ah,004h,038h,046h,0c3h	; 36bd  .............8F.
	defb 0c4h,0c0h,044h,040h,044h,040h,0a8h,0f8h,058h,0f0h,027h,016h,03ch,054h,01ch,014h	; 36cd  ..D@D@..X.'.<T..
	defb 000h,000h,0cfh,0adh,04ah,02ch,04eh,028h,003h,005h,003h,0f9h,05bh,029h,01bh,009h	; 36dd  ....J,N(....[)..
	defb 0a0h,061h,0bch,060h,0a0h,020h,020h,020h,0c0h,0e0h,060h,050h,078h,058h,068h,074h	; 36ed  .a.`.   ..`PxXht
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 36fd  ................
	defb 004h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h	; 370d  ................
	defb 002h,000h,000h,000h,000h,000h,000h,000h,000h,038h,040h,000h,000h,000h,000h,000h	; 371d  .........8@.....
	defb 000h,020h,001h,000h,010h,000h,001h,000h,000h,000h,000h,010h,080h,000h,000h,000h	; 372d  . ..............
	defb 000h,010h,002h,0a0h,002h,004h,008h,000h,012h,080h,002h,008h,000h,080h,002h,001h	; 373d  ................
	defb 010h,048h,000h,040h,020h,000h,020h,000h,024h,01ah,01fh,008h,008h,004h,022h,021h	; 374d  .H.@ . .$....."!
	defb 0b8h,0c8h,006h,044h,044h,008h,08ah,091h,000h,000h,080h,080h,080h,000h,080h,02bh	; 375d  ...DD..........+
	defb 001h,006h,008h,010h,013h,024h,049h,0fdh,080h,000h,000h,0c0h,070h,04ch,0c6h,089h	; 376d  .....$I.....pL..
	defb 000h,000h,001h,001h,008h,004h,000h,002h,03eh,01dh,011h,019h,093h,083h,0cdh,07eh	; 377d  ........>......~
	defb 081h,045h,089h,0c0h,080h,060h,0a3h,0d7h,081h,001h,042h,0e7h,066h,0fdh,0eah,0b8h	; 378d  .E...`....B.f...
	defb 080h,008h,094h,028h,0f6h,0abh,076h,003h,046h,042h,022h,021h,091h,010h,088h,008h	; 379d  ...(..v.FB"!....
	defb 001h,002h,000h,008h,000h,0b0h,0a8h,068h,000h,000h,000h,000h,000h,000h,000h,000h	; 37ad  .......h........
	defb 000h,000h,001h,001h,001h,002h,004h,006h,021h,070h,08ch,000h,0e0h,050h,000h,040h	; 37bd  ........!p...P.@
	defb 048h,014h,008h,000h,000h,000h,000h,080h,026h,025h,007h,000h,010h,038h,0e7h,025h	; 37cd  H.......&%...8.%
	defb 02ch,06ch,0aah,0edh,00fh,000h,000h,0eeh,019h,00bh,019h,00bh,0d9h,07bh,001h,002h	; 37dd  ,l...........{..
	defb 020h,038h,023h,020h,020h,020h,020h,020h,056h,062h,036h,0e3h,051h,021h,050h,060h	; 37ed   8#     Vb6.Q!P`
	defb 000h,000h,000h,000h,000h,080h,080h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 37fd  .......@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 380d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,010h,020h,040h,000h,000h,000h,000h,000h	; 381d  ......... @.....
	defb 000h,002h,000h,000h,000h,008h,010h,000h,002h,002h,000h,000h,000h,052h,00fh,047h	; 382d  .............R.G
	defb 000h,000h,000h,000h,000h,070h,0c8h,090h,000h,001h,000h,020h,000h,009h,000h,000h	; 383d  .....p..... ....
	defb 000h,040h,000h,000h,020h,000h,014h,00ah,029h,060h,060h,050h,020h,060h,000h,040h	; 384d  .@.. ...)``P `.@
	defb 0a3h,0c1h,001h,001h,000h,001h,000h,001h,0feh,00ch,014h,004h,012h,00ah,011h,009h	; 385d  ................
	defb 023h,001h,000h,000h,000h,000h,000h,000h,003h,0a6h,0a4h,04ch,04bh,02bh,028h,034h	; 386d  #..........LK+(4
	defb 080h,080h,082h,082h,042h,064h,044h,0a4h,03ch,04dh,005h,04eh,074h,0eeh,0b4h,0ceh	; 387d  ....BdD.<M.Nt...
	defb 0f8h,040h,000h,007h,0bdh,054h,061h,040h,010h,000h,001h,0e6h,04ch,0e4h,04eh,0e4h	; 388d  .@...Ta@....L.N.
	defb 003h,029h,0f5h,09dh,04dh,015h,00dh,015h,0a4h,0f2h,007h,00dh,006h,002h,001h,000h	; 389d  .)..M...........
	defb 034h,00fh,000h,080h,0e0h,058h,03fh,096h,07fh,080h,000h,007h,018h,000h,000h,060h	; 38ad  4....X?........`
	defb 0f3h,00fh,000h,040h,000h,001h,000h,000h,0e0h,018h,00fh,007h,005h,01ah,0afh,052h	; 38bd  ...@...........R
	defb 001h,016h,0e0h,0c0h,0c0h,000h,060h,0b0h,026h,024h,004h,024h,004h,024h,024h,025h	; 38cd  ......`.&$.$.$$%
	defb 0adh,06ah,02ch,06ch,02ch,06ah,02ch,068h,0f1h,0b3h,071h,032h,071h,053h,035h,052h	; 38dd  .j,l,j,h..q2qS5R
	defb 000h,020h,020h,020h,038h,023h,022h,022h,000h,020h,020h,030h,020h,0e0h,020h,020h	; 38ed  .   8#"".  0 .  
	defb 0e0h,050h,028h,010h,038h,01ch,014h,00ah,000h,000h,000h,000h,000h,000h,000h,000h	; 38fd  .P(.8...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 390d  ................
	defb 000h,010h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h	; 391d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,02dh,010h,025h,020h,02ch,0bdh,030h,039h	; 392d  ........-.% ,.09
	defb 0c8h,081h,080h,080h,040h,040h,021h,010h,010h,009h,000h,008h,010h,050h,080h,050h	; 393d  ....@@!......P.P
	defb 080h,000h,080h,000h,001h,002h,004h,004h,000h,000h,000h,0f0h,00eh,001h,000h,020h	; 394d  ............... 
	defb 000h,001h,000h,000h,01fh,0e0h,00fh,03fh,018h,00fh,015h,069h,088h,0c0h,0ffh,0ffh	; 395d  .......?...i....
	defb 080h,0c0h,0a0h,0d8h,0c4h,021h,0c0h,0b0h,01fh,013h,008h,000h,002h,009h,00ch,008h	; 396d  .....!..........
	defb 048h,028h,040h,068h,050h,000h,000h,000h,094h,0dch,094h,05dh,016h,01ch,006h,043h	; 397d  H(@hP......]...C
	defb 0e1h,040h,0bfh,0c0h,04bh,000h,000h,000h,04ch,0e7h,04dh,0dbh,030h,01ah,00fh,0c6h	; 398d  .@..K...L.M.0...
	defb 085h,039h,0f1h,003h,0ffh,0e0h,000h,000h,003h,002h,005h,058h,0f0h,03dh,01bh,00ch	; 399d  .9.........X.=..
	defb 003h,080h,000h,000h,0a1h,06bh,0d5h,000h,006h,080h,040h,0a0h,040h,0c0h,000h,000h	; 39ad  .....k....@.@...
	defb 098h,001h,008h,018h,004h,018h,006h,004h,084h,000h,000h,000h,000h,000h,000h,005h	; 39bd  ................
	defb 050h,02ch,01ch,037h,058h,03ch,0c4h,040h,006h,027h,020h,0b0h,00fh,000h,029h,000h	; 39cd  P,.7X<.@.' ...).
	defb 0ach,0eah,06dh,003h,090h,069h,002h,000h,035h,012h,031h,0f0h,001h,043h,0e1h,01fh	; 39dd  ..m..i..5.1..C..
	defb 022h,026h,034h,026h,030h,030h,060h,0f0h,020h,021h,0b0h,0a0h,007h,018h,060h,080h	; 39ed  "&4&00`. !....`.
	defb 007h,00ah,005h,00ah,0e0h,01fh,004h,010h,000h,000h,000h,000h,080h,000h,080h,040h	; 39fd  ...............@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a0d  ................
	defb 000h,000h,000h,020h,004h,000h,010h,020h,000h,000h,000h,000h,080h,000h,000h,040h	; 3a1d  ... ... .......@
	defb 000h,000h,000h,000h,000h,000h,000h,001h,030h,029h,030h,034h,030h,03ch,012h,038h	; 3a2d  ........0)040<.8
	defb 035h,012h,091h,052h,090h,050h,091h,01ah,088h,014h,088h,004h,080h,040h,028h,004h	; 3a3d  5..R.P.......@(.
	defb 004h,004h,004h,002h,002h,001h,001h,001h,030h,020h,010h,020h,000h,000h,008h,080h	; 3a4d  ........0 . ....
	defb 03fh,03eh,035h,01bh,033h,010h,030h,010h,0ffh,0dfh,08bh,0d6h,026h,060h,020h,040h	; 3a5d  ?>5.3.0.....&` @
	defb 0ech,0feh,07bh,0ffh,0ffh,0bfh,00bh,017h,010h,020h,088h,0c0h,0d4h,0e2h,0c8h,0f1h	; 3a6d  ..{...... ......
	defb 000h,003h,001h,007h,002h,007h,002h,004h,0f1h,099h,010h,023h,0bdh,008h,021h,042h	; 3a7d  ...........#..!B
	defb 00eh,0a0h,0c0h,0c1h,072h,020h,030h,098h,004h,018h,020h,080h,000h,000h,000h,000h	; 3a8d  ....r 0... .....
	defb 000h,070h,02ch,012h,009h,008h,004h,004h,004h,004h,042h,001h,000h,083h,08ch,090h	; 3a9d  .p,.......B.....
	defb 000h,003h,040h,028h,0feh,009h,010h,009h,000h,010h,000h,0dah,005h,0c0h,0b0h,01ch	; 3aad  ..@(............
	defb 026h,004h,000h,09ch,06ah,018h,028h,030h,003h,0cah,034h,001h,000h,080h,000h,000h	; 3abd  &...j.(0..4.....
	defb 084h,000h,004h,0feh,014h,000h,004h,002h,000h,000h,000h,057h,029h,000h,000h,000h	; 3acd  ...........W)...
	defb 008h,004h,002h,0f7h,002h,001h,003h,001h,000h,008h,010h,07fh,002h,000h,080h,001h	; 3add  ................
	defb 011h,002h,004h,0d4h,09fh,060h,0c0h,0c3h,000h,000h,001h,03fh,0c6h,018h,061h,087h	; 3aed  .....`.....?..a.
	defb 020h,000h,081h,006h,00ah,073h,0d3h,09ah,040h,0c0h,080h,080h,080h,040h,060h,060h	; 3afd   ....s..@....@``
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b0d  ................
	defb 000h,001h,000h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b1d  ...A............
	defb 060h,080h,04ah,015h,000h,000h,000h,000h,018h,0b5h,018h,019h,010h,035h,01ch,009h	; 3b2d  `.J..........5..
	defb 090h,018h,014h,010h,0b1h,018h,030h,0c8h,021h,000h,000h,010h,088h,050h,000h,004h	; 3b3d  ......0.!....P..
	defb 000h,084h,004h,000h,008h,010h,020h,020h,0c0h,0a4h,084h,040h,043h,023h,003h,020h	; 3b4d  ......  ...@C#. 
	defb 010h,010h,020h,030h,0aah,07fh,0f1h,060h,020h,000h,040h,040h,041h,080h,084h,09fh	; 3b5d  .. 0...` .@@A...
	defb 00eh,005h,00bh,015h,00bh,005h,01bh,085h,09ch,08ah,084h,082h,081h,042h,081h,082h	; 3b6d  .............B..
	defb 00ch,006h,004h,00eh,004h,006h,003h,005h,0a4h,04ah,004h,090h,029h,012h,041h,088h	; 3b7d  .........J..).A.
	defb 00ch,08fh,014h,036h,012h,0a3h,071h,021h,000h,000h,0e0h,018h,006h,001h,000h,001h	; 3b8d  ...6..q!........
	defb 004h,002h,000h,002h,003h,01fh,063h,081h,062h,051h,0c2h,084h,08dh,0ceh,098h,0e0h	; 3b9d  ......c.bQ......
	defb 090h,028h,030h,041h,002h,007h,00ch,01ah,023h,082h,085h,018h,0a1h,090h,0b3h,04dh	; 3bad  .(0A....#......M
	defb 010h,080h,050h,0c0h,060h,060h,060h,0c0h,000h,000h,002h,001h,002h,000h,000h,010h	; 3bbd  ..P.```.........
	defb 000h,002h,000h,000h,013h,022h,001h,022h,000h,000h,000h,002h,000h,000h,008h,000h	; 3bcd  ....."."........
	defb 002h,000h,000h,080h,000h,000h,000h,000h,082h,001h,043h,0c3h,046h,088h,020h,047h	; 3bdd  ..........C.F. G
	defb 0bch,003h,00ch,010h,020h,000h,040h,000h,079h,083h,006h,004h,00ch,014h,026h,083h	; 3bed  .... .@.y.....&.
	defb 01bh,054h,0d6h,025h,024h,047h,086h,04ch,091h,013h,01ch,0f8h,0b0h,020h,040h,040h	; 3bfd  .T.%$G.L..... @@
	defb 0e0h,010h,008h,008h,008h,008h,010h,010h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c1d  ................
	defb 000h,000h,000h,002h,000h,000h,000h,000h,010h,005h,002h,000h,001h,000h,000h,000h	; 3c2d  ................
	defb 081h,000h,020h,000h,000h,000h,002h,000h,020h,000h,0a0h,080h,000h,001h,000h,002h	; 3c3d  .. ..... .......
	defb 040h,000h,000h,000h,080h,000h,000h,000h,000h,010h,000h,009h,001h,007h,018h,020h	; 3c4d  @.............. 
	defb 06dh,07eh,0e1h,040h,041h,0e0h,03ah,01fh,02fh,019h,030h,0b6h,056h,028h,0bch,0a7h	; 3c5d  m~.@A.:./.0.V(..
	defb 0efh,0b5h,0fbh,0d7h,064h,068h,0ebh,06ch,0b9h,0cch,035h,0e4h,079h,021h,020h,040h	; 3c6d  ....dh.l..5.y! @
	defb 003h,016h,03ah,042h,061h,010h,009h,084h,0d4h,079h,05ch,02fh,015h,02bh,006h,004h	; 3c7d  ..:Ba....y\/.+..
	defb 0b0h,060h,091h,01eh,0f0h,080h,000h,000h,006h,088h,0d0h,020h,040h,046h,08ah,08ch	; 3c8d  .`......... @F..
	defb 000h,006h,009h,018h,016h,03dh,07eh,07bh,002h,007h,0f8h,002h,0adh,040h,005h,0feh	; 3c9d  .....=~{.....@..
	defb 0c0h,000h,052h,083h,024h,058h,0e8h,000h,011h,032h,0cdh,006h,01eh,024h,044h,0a5h	; 3cad  ..R.$X...2...$D.
	defb 0e3h,0a0h,020h,019h,038h,0e4h,083h,086h,02ah,004h,000h,000h,000h,000h,0ceh,000h	; 3cbd  .. .8...*.......
	defb 0d2h,002h,005h,002h,001h,002h,081h,038h,000h,000h,000h,000h,000h,003h,00ch,010h	; 3ccd  .......8........
	defb 000h,001h,003h,01eh,0e5h,00fh,030h,081h,098h,080h,040h,080h,040h,0b0h,07eh,083h	; 3cdd  ......0...@.@.~.
	defb 000h,011h,020h,040h,082h,000h,001h,0f6h,003h,002h,004h,008h,030h,040h,0c0h,020h	; 3ced  .. @........0@. 
	defb 098h,028h,048h,010h,011h,020h,041h,042h,080h,000h,080h,000h,000h,080h,001h,001h	; 3cfd  .(H.. AB........
	defb 030h,030h,05fh,050h,093h,090h,020h,020h,000h,000h,080h,0f0h,00ch,002h,000h,001h	; 3d0d  00_P..  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ah,004h,004h,000h,008h,008h,000h,050h	; 3d3d  ...............P
	defb 000h,003h,00ch,010h,020h,040h,040h,080h,070h,0c6h,070h,01eh,011h,01dh,00ah,00ah	; 3d4d  .... @@.p.p.....
	defb 030h,000h,040h,000h,0feh,081h,04ch,053h,0f2h,039h,008h,004h,002h,0e0h,011h,0a9h	; 3d5d  0.@...LS.9......
	defb 024h,022h,043h,040h,043h,094h,014h,017h,080h,080h,040h,040h,020h,020h,040h,080h	; 3d6d  $"C@C.....@@  @.
	defb 00ch,002h,047h,018h,020h,040h,040h,083h,028h,0f0h,000h,000h,000h,01fh,0ffh,077h	; 3d7d  ..G. @@.(......w
	defb 001h,001h,001h,003h,004h,0feh,0ffh,0f7h,014h,014h,077h,0b2h,052h,081h,081h,0c1h	; 3d8d  ..........w.R...
	defb 056h,07fh,0c0h,000h,002h,00dh,013h,027h,080h,0c0h,061h,03eh,0e5h,0f0h,0dch,013h	; 3d9d  V......'..a>....
	defb 003h,01ch,0ebh,08eh,020h,00dh,07bh,0c4h,068h,041h,04ah,08dh,077h,0b9h,042h,0d5h	; 3dad  .... .{.hAJ.w.B.
	defb 014h,059h,018h,0ech,0b4h,02ch,034h,0cfh,080h,014h,040h,002h,004h,000h,000h,000h	; 3dbd  .Y...,4...@.....
	defb 006h,000h,006h,010h,060h,001h,000h,000h,061h,082h,000h,000h,000h,000h,000h,001h	; 3dcd  ....`...a.......
	defb 000h,000h,000h,002h,004h,010h,080h,040h,01ch,020h,080h,001h,002h,010h,020h,080h	; 3ddd  .......@. .... .
	defb 018h,020h,040h,000h,000h,000h,000h,000h,010h,009h,008h,008h,010h,010h,012h,022h	; 3ded  . @............"
	defb 080h,000h,000h,000h,040h,080h,003h,018h,002h,004h,004h,008h,008h,008h,010h,010h	; 3dfd  ....@...........
	defb 020h,020h,040h,040h,040h,040h,040h,040h,000h,000h,000h,000h,000h,001h,001h,012h	; 3e0d    @@@@@@........
	defb 000h,000h,000h,000h,001h,001h,003h,005h,01fh,062h,0c0h,080h,050h,05eh,092h,025h	; 3e1d  .........b..P^.%
	defb 000h,0c0h,020h,030h,018h,004h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e2d  .. 0............
	defb 000h,001h,000h,001h,002h,001h,003h,03fh,0a0h,040h,0c0h,080h,081h,00bh,07ch,088h	; 3e3d  .......?.@....|.
	defb 080h,080h,080h,081h,0a2h,062h,0a2h,047h,016h,012h,021h,0f0h,00ch,002h,001h,000h	; 3e4d  .....b.G..!.....
	defb 032h,032h,0d2h,00dh,020h,040h,080h,081h,054h,04ch,04ah,0aah,010h,002h,002h,000h	; 3e5d  22.. @..TLJ.....
	defb 005h,086h,007h,007h,08ch,098h,088h,008h,000h,000h,0c0h,000h,040h,0c0h,079h,09dh	; 3e6d  ............@.y.
	defb 086h,084h,09fh,07ch,0feh,0feh,0ffh,0ffh,05eh,00bh,095h,0e0h,03dh,0cfh,0b7h,0fbh	; 3e7d  ...|....^...=...
	defb 0eeh,0ech,0f8h,078h,010h,040h,0a0h,0c0h,039h,005h,003h,003h,00dh,019h,063h,006h	; 3e8d  ...x.@..9.....c.
	defb 04dh,0cfh,07eh,01bh,00eh,007h,007h,003h,08ch,012h,0e1h,0d2h,08dh,08ah,064h,0f6h	; 3e9d  M.~...........d.
	defb 00eh,056h,0f9h,004h,00eh,0d9h,0b2h,076h,066h,0a5h,0ceh,0e4h,073h,0a4h,046h,088h	; 3ead  .V.....vf...s.F.
	defb 011h,08bh,075h,0dch,0b4h,02dh,00fh,03fh,000h,070h,0e8h,0dch,0eah,0d4h,0a5h,023h	; 3ebd  ..u..-.?.p.....#
	defb 000h,004h,000h,000h,040h,0b4h,07eh,0c3h,002h,001h,086h,084h,00ah,010h,00ah,014h	; 3ecd  ....@.~.........
	defb 081h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3edd  ................
	defb 000h,000h,000h,000h,000h,001h,000h,000h,034h,024h,000h,041h,001h,002h,086h,086h	; 3eed  ........4$.A....
	defb 060h,0f8h,086h,001h,018h,020h,000h,082h,010h,010h,009h,086h,07ch,00ch,00ch,004h	; 3efd  `.... ......|...
	defb 080h,080h,000h,000h,000h,008h,000h,000h,012h,024h,008h,010h,020h,020h,040h,080h	; 3f0d  .........$..  @.
	defb 004h,006h,006h,003h,001h,001h,001h,000h,0ddh,023h,045h,098h,03fh,060h,078h,0c4h	; 3f1d  .........#E.?`x.
	defb 080h,000h,000h,0c0h,080h,030h,008h,000h,017h,0bdh,052h,005h,000h,000h,010h,00fh	; 3f2d  .....0....R.....
	defb 0e0h,060h,020h,010h,030h,010h,010h,0f1h,000h,000h,000h,014h,02ah,017h,07ch,040h	; 3f3d  .` .0.......*.|@
	defb 019h,012h,014h,0a5h,068h,0d2h,010h,018h,000h,080h,080h,000h,004h,004h,002h,000h	; 3f4d  ....h...........
	defb 040h,020h,020h,010h,008h,00eh,009h,009h,001h,001h,001h,007h,009h,0d5h,023h,026h	; 3f5d  @  ...........#&
	defb 00bh,00bh,04ah,04ch,00eh,084h,00eh,08ch,0a3h,003h,017h,017h,017h,017h,017h,003h	; 3f6d  ..JL............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f6h,0fch,0f4h,0e6h,0f3h,0f7h,0fch,0feh	; 3f7d  ................
	defb 000h,004h,002h,040h,080h,000h,000h,000h,079h,041h,045h,0a2h,07ch,086h,001h,00ch	; 3f8d  ...@....yAE.|...
	defb 003h,081h,041h,021h,021h,010h,010h,090h,063h,061h,019h,0b7h,0fbh,0e7h,0bbh,0ffh	; 3f9d  ..A!!...ca......
	defb 044h,02dh,05fh,042h,0d8h,0a3h,0cfh,03fh,089h,0deh,073h,04eh,0f4h,0ffh,090h,0feh	; 3fad  D-_B...?..sN....
	defb 0e5h,0f4h,088h,005h,00bh,0e6h,068h,036h,0d8h,0bdh,0e3h,080h,0c0h,0a1h,076h,09ch	; 3fbd  ......h6......v.
	defb 08ch,038h,0c0h,002h,015h,048h,080h,008h,0c0h,020h,010h,008h,044h,0a4h,012h,002h	; 3fcd  .8...H... ..D...
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,002h,008h,000h,020h,040h,000h	; 3fdd  ............. @.
	defb 000h,010h,011h,001h,003h,042h,044h,048h,088h,080h,020h,020h,020h,040h,040h,000h	; 3fed  .....BDH..   @@.
	defb 000h,004h,008h,008h,008h,000h,000h,000h,004h,004h,004h,004h,004h,006h,004h,004h	; 3ffd  ................
	defb 003h,00dh,062h,080h,004h,008h,010h,020h,000h,000h,000h,000h,000h,000h,000h,000h	; 400d  ..b.... ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07fh,021h,02bh,012h,00eh,000h,000h,000h	; 401d  .........!+.....
	defb 080h,060h,01fh,000h,000h,000h,000h,000h,071h,080h,000h,000h,001h,002h,011h,003h	; 402d  .`......q.......
	defb 017h,0b8h,060h,0a0h,040h,080h,080h,000h,080h,000h,000h,000h,000h,000h,000h,000h	; 403d  ..`.@...........
	defb 010h,010h,008h,008h,004h,003h,000h,000h,002h,000h,000h,001h,001h,0c0h,03fh,003h	; 404d  ..............?.
	defb 005h,007h,0c3h,03bh,055h,0afh,0c7h,043h,0b8h,0d4h,023h,011h,019h,088h,00ah,0c0h	; 405d  ...;U..C..#.....
	defb 0dah,077h,012h,013h,013h,081h,0d3h,001h,013h,003h,017h,00dh,01dh,018h,014h,014h	; 406d  .w..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,05fh,0f7h,0ffh,0fah,0feh,0feh,0ffh,0ffh,0fdh	; 407d  ......._........
	defb 000h,006h,091h,0bch,0a2h,0d5h,051h,011h,0e2h,041h,050h,0a0h,0afh,0b4h,0a0h,003h	; 408d  ......Q..AP.....
	defb 0a0h,040h,060h,021h,021h,0c9h,091h,08bh,0d6h,0bdh,0d2h,0bbh,0eeh,0a5h,012h,0afh	; 409d  .@`!!...........
	defb 036h,0ebh,067h,0abh,05ch,039h,0e3h,04bh,0cfh,07ah,0bfh,08ch,04dh,0dbh,0ddh,07ch	; 40ad  6.g.\9.K.z..M..|
	defb 07fh,0ceh,0c3h,084h,081h,080h,000h,000h,008h,030h,0c0h,000h,000h,000h,001h,007h	; 40bd  .........0......
	defb 014h,008h,000h,005h,046h,0a3h,0c4h,022h,002h,002h,002h,081h,071h,0cch,032h,00eh	; 40cd  ....F.."....q.2.
	defb 001h,006h,018h,010h,020h,080h,080h,080h,004h,001h,004h,002h,002h,001h,002h,002h	; 40dd  .... ...........
	defb 080h,010h,000h,020h,021h,010h,008h,000h,001h,000h,081h,080h,009h,000h,000h,000h	; 40ed  ... !...........
	defb 010h,001h,018h,001h,000h,002h,002h,000h,008h,008h,008h,008h,009h,00ah,02ch,028h	; 40fd  ..............,(
	defb 040h,040h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 410d  @@..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 411d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,002h,005h,00eh,033h,048h,09ah	; 412d  .............3H.
	defb 000h,000h,000h,0f0h,018h,004h,084h,082h,000h,000h,000h,000h,000h,001h,006h,00ch	; 413d  ................
	defb 000h,001h,007h,004h,03ch,0c2h,001h,001h,03eh,0c1h,043h,042h,022h,01fh,05ch,016h	; 414d  ....<...>.CB".\.
	defb 020h,010h,010h,008h,0ech,0ach,00ah,001h,080h,080h,000h,000h,000h,000h,000h,000h	; 415d   ...............
	defb 00bh,009h,00ah,009h,009h,008h,009h,009h,016h,033h,012h,073h,011h,0d0h,0f0h,090h	; 416d  .........3.s....
	defb 03fh,01fh,087h,040h,070h,08eh,041h,024h,0fdh,0feh,0ffh,0ffh,07fh,03eh,000h,0c8h	; 417d  ?..@p.A$.....>..
	defb 091h,092h,0ech,0c1h,0a2h,01ch,000h,002h,046h,04eh,055h,054h,07ah,0f0h,0cfh,09fh	; 418d  ........FNUTz...
	defb 083h,083h,097h,0cfh,07fh,0bdh,096h,011h,0feh,0b4h,047h,014h,04eh,0bfh,0c4h,06eh	; 419d  ..........G.N..n
	defb 097h,02eh,09ah,0b3h,0deh,0f7h,06dh,057h,0a1h,0aah,07dh,07ah,0bfh,0f7h,04dh,0a7h	; 41ad  ......mW..}z..M.
	defb 002h,010h,023h,008h,050h,040h,080h,0c0h,005h,008h,008h,090h,053h,053h,010h,050h	; 41bd  ..#.P@......SS.P
	defb 092h,051h,052h,037h,026h,02bh,029h,0c5h,036h,035h,081h,063h,09eh,040h,047h,0cch	; 41cd  .QR7&+).65.c.@G.
	defb 040h,040h,020h,020h,020h,040h,080h,001h,004h,008h,010h,027h,070h,040h,080h,000h	; 41dd  @@   @.....'p@..
	defb 002h,000h,000h,000h,003h,000h,030h,080h,000h,0efh,000h,000h,0b3h,000h,000h,000h	; 41ed  ......0.........
	defb 002h,0e6h,01ch,007h,000h,0c0h,0a0h,068h,02ah,048h,010h,010h,010h,020h,020h,040h	; 41fd  .......h*H...  @
	defb 0e9h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h	; 420d  ................
	defb 000h,000h,000h,000h,000h,040h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 421d  .....@ .........
	defb 001h,001h,003h,002h,003h,002h,002h,003h,062h,00dh,0c1h,016h,0c0h,013h,0d8h,001h	; 422d  ........b.......
	defb 002h,002h,042h,0a0h,0a2h,080h,042h,0d2h,018h,031h,021h,020h,040h,0a3h,0fah,06eh	; 423d  ..B...B..1! @..n
	defb 000h,040h,0a0h,0c0h,0f8h,007h,000h,000h,088h,04ah,031h,000h,001h,0f0h,02ch,007h	; 424d  .@.......J1...,.
	defb 048h,04dh,048h,045h,05bh,0b0h,070h,0c7h,050h,0bfh,0f5h,061h,0c0h,040h,040h,040h	; 425d  HMHE[.p.P..a.@@@
	defb 00dh,0fbh,0b8h,000h,004h,007h,007h,00dh,028h,098h,028h,038h,04ch,0d4h,0dah,09eh	; 426d  ........(.(8L...
	defb 020h,011h,008h,00ch,006h,001h,000h,000h,018h,00ch,087h,07bh,010h,0c0h,0b0h,008h	; 427d   ..........{....
	defb 002h,006h,009h,0f1h,0c0h,001h,001h,01fh,0f0h,040h,03fh,011h,0f2h,0e5h,02fh,0f5h	; 428d  .........@?.../.
	defb 01dh,038h,0f4h,069h,051h,0b7h,0e8h,078h,02ch,093h,09bh,0d6h,080h,0f4h,005h,047h	; 429d  .8.iQ..x,......G
	defb 00ah,0feh,06eh,058h,073h,0d6h,0abh,06ch,09ah,07eh,062h,0cfh,09ch,032h,043h,087h	; 42ad  ..nXs..l.~b..2C.
	defb 080h,042h,0c6h,0cah,098h,0fah,072h,0f2h,00fh,080h,080h,0c0h,061h,03eh,024h,002h	; 42bd  .B....r.....a>$.
	defb 003h,000h,060h,080h,047h,0d9h,069h,0e6h,006h,005h,00eh,0b7h,067h,0bfh,095h,0cbh	; 42cd  ..`.G.i.....g...
	defb 080h,040h,01ch,02fh,021h,020h,09fh,07ah,001h,070h,0eeh,0beh,0f2h,006h,0abh,0ffh	; 42dd  .@./! .z.p......
	defb 000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,000h,000h,000h,040h,000h,0e0h	; 42ed  ....... .....@..
	defb 027h,000h,018h,008h,014h,000h,00fh,03dh,080h,000h,000h,000h,000h,000h,0f8h,05dh	; 42fd  '......=.......]
	defb 000h,000h,010h,018h,018h,028h,078h,0fch,000h,000h,000h,000h,000h,000h,000h,070h	; 430d  .....(x........p
	defb 050h,02ch,002h,059h,066h,001h,040h,01ch,000h,000h,000h,080h,020h,098h,044h,031h	; 431d  P,.Yf.@..... .D1
	defb 001h,001h,003h,001h,002h,001h,000h,081h,064h,088h,004h,0e0h,080h,092h,0e2h,041h	; 432d  ........d......A
	defb 023h,0e1h,029h,080h,010h,014h,065h,082h,054h,0a4h,04ch,03ch,094h,088h,008h,005h	; 433d  #.)...e.T.L<....
	defb 001h,002h,004h,00ch,018h,014h,029h,05eh,000h,000h,000h,000h,000h,000h,008h,0f3h	; 434d  ......)^........
	defb 04ah,000h,030h,001h,002h,004h,008h,048h,0c0h,020h,0e0h,0a0h,020h,020h,090h,00ch	; 435d  J.0....H. ..  ..
	defb 008h,008h,01dh,010h,032h,026h,064h,0f8h,06bh,040h,062h,01bh,01bh,001h,000h,0dfh	; 436d  ....2&d.k@b.....
	defb 000h,080h,0c1h,0e6h,01ch,000h,000h,000h,03fh,05ah,084h,003h,000h,07ch,033h,04eh	; 437d  ........?Z...|3N
	defb 0e1h,004h,000h,07ch,023h,005h,0a0h,040h,020h,00ah,0b4h,063h,0c6h,015h,058h,074h	; 438d  ...|#..@ ..c..Xt
	defb 0f3h,0b8h,0feh,039h,094h,001h,056h,0ach,025h,019h,00fh,055h,095h,051h,0c8h,0f8h	; 439d  ...9..V.%..U.Q..
	defb 06dh,0f7h,05ah,0ceh,067h,076h,010h,00eh,09eh,02ch,038h,0f0h,050h,070h,051h,0ceh	; 43ad  m.Z.gv...,8.PpQ.
	defb 0b6h,027h,00eh,037h,03dh,02ch,0b3h,06eh,0fah,0f1h,0edh,04fh,0c5h,0e3h,03fh,032h	; 43bd  .'.7=,.n...O..?2
	defb 07ah,039h,02eh,0e4h,078h,098h,038h,0c7h,081h,001h,007h,018h,030h,020h,002h,08dh	; 43cd  z9..x.8.....0 ..
	defb 080h,0c0h,0e0h,020h,020h,000h,0a1h,060h,001h,054h,008h,000h,009h,000h,000h,006h	; 43dd  ...  ..`.T......
	defb 0c3h,004h,00bh,014h,038h,0e0h,000h,010h,018h,0e4h,033h,01dh,006h,006h,00ch,00eh	; 43ed  ....8.....3.....
	defb 06ah,0d4h,0aah,004h,080h,000h,000h,040h,023h,006h,02ch,030h,062h,03ch,06bh,034h	; 43fd  j......@#.,0b<k4
	defb 006h,005h,071h,0cdh,064h,029h,011h,001h,0d0h,090h,0d0h,030h,0a0h,0c0h,080h,040h	; 440d  ..q.d).....0...@
	defb 043h,000h,000h,000h,000h,000h,000h,000h,00ch,0e3h,010h,00ch,003h,000h,000h,000h	; 441d  C...............
	defb 000h,021h,093h,045h,02eh,0ach,058h,030h,0a6h,098h,006h,001h,000h,000h,000h,000h	; 442d  .!.E..X0........
	defb 002h,041h,000h,003h,09ch,0e0h,049h,070h,004h,012h,0c1h,020h,099h,069h,014h,036h	; 443d  .A....Ip... .i.6
	defb 015h,000h,008h,000h,000h,000h,000h,000h,020h,080h,000h,000h,000h,000h,000h,000h	; 444d  ........ .......
	defb 010h,013h,02ah,02bh,024h,043h,040h,040h,0c3h,030h,0c0h,028h,0c1h,092h,07eh,004h	; 445d  ..*+$C@@.0.(..~.
	defb 0a0h,078h,060h,080h,000h,000h,000h,001h,00ch,00ch,000h,020h,000h,040h,080h,000h	; 446d  .x`........ .@..
	defb 000h,000h,000h,003h,006h,044h,004h,004h,041h,02eh,074h,080h,024h,024h,000h,088h	; 447d  .....D..A.t.$$..
	defb 0ebh,050h,050h,0a0h,0a5h,020h,092h,0b1h,0cbh,086h,006h,06ch,0b4h,04ah,084h,04ah	; 448d  .PP.. .....l.J.J
	defb 091h,006h,018h,0f4h,003h,05ch,028h,087h,0a0h,0c4h,080h,011h,008h,024h,000h,084h	; 449d  .....\(......$..
	defb 023h,0d2h,000h,000h,000h,000h,000h,000h,04eh,039h,00dh,00ah,006h,002h,003h,000h	; 44ad  #.......N9......
	defb 08dh,0ffh,001h,000h,06fh,0c0h,080h,000h,0bdh,0efh,07fh,02ch,0c6h,02ch,000h,007h	; 44bd  ....o......,.,..
	defb 0c0h,0c0h,0f1h,07eh,0b7h,0f8h,09fh,007h,01eh,0ebh,080h,080h,0fch,057h,0a1h,0fch	; 44cd  ...~.........W..
	defb 0e0h,0c0h,000h,000h,001h,003h,0cdh,03bh,000h,000h,07ch,047h,0e1h,0bdh,00ch,01fh	; 44dd  .......;..|G....
	defb 000h,000h,071h,0a3h,083h,012h,037h,0e2h,01ch,039h,06bh,03ch,000h,080h,080h,000h	; 44ed  ..q...7..9k<....
	defb 080h,000h,000h,0f0h,01fh,000h,000h,000h,00fh,002h,015h,06fh,080h,000h,080h,000h	; 44fd  ...........o....
	defb 0c3h,0ech,06eh,0d7h,02dh,003h,000h,000h,000h,000h,000h,080h,060h,0c0h,040h,000h	; 450d  ..n.-.......`.@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 451d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h	; 452d  ................
	defb 026h,018h,00dh,043h,080h,000h,000h,000h,004h,04ch,018h,0e0h,000h,060h,000h,000h	; 453d  &..C.....L...`..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 454d  ................
	defb 020h,018h,007h,000h,000h,000h,000h,000h,018h,0e0h,000h,000h,000h,000h,000h,000h	; 455d   ...............
	defb 002h,004h,000h,008h,010h,018h,030h,020h,000h,000h,000h,000h,000h,000h,000h,000h	; 456d  ......0 ........
	defb 004h,006h,003h,000h,000h,000h,000h,000h,0d5h,0b6h,0d2h,06dh,048h,024h,023h,01ch	; 457d  ...........mH$#.
	defb 0f8h,0deh,027h,021h,0c0h,038h,087h,078h,029h,070h,0fah,014h,023h,040h,080h,000h	; 458d  ..'!.8.x)p..#@..
	defb 019h,033h,05bh,0f4h,000h,004h,000h,008h,008h,098h,008h,012h,0a0h,000h,000h,001h	; 459d  .3[.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 45ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h	; 45bd  ................
	defb 0c1h,078h,01ch,003h,000h,040h,000h,000h,080h,081h,0e3h,000h,0f0h,05ch,081h,000h	; 45cd  .x...@.......\..
	defb 0deh,027h,088h,03fh,058h,079h,0a0h,000h,015h,0fch,01bh,0a9h,070h,0d8h,078h,00ch	; 45dd  .'.?Xy......p.x.
	defb 001h,000h,080h,070h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 45ed  ...p............
	defb 000h,000h,000h,004h,000h,000h,000h,000h,020h,060h,030h,050h,028h,018h,00ch,004h	; 45fd  ........ `0P(...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 460d  ................
	defb 000h,000h,000h,000h,041h,000h,000h,000h,000h,000h,000h,000h,084h,000h,000h,000h	; 461d  ....A...........
	defb 000h,000h,000h,000h,03eh,000h,000h,000h,000h,008h,000h,000h,040h,000h,000h,000h	; 462d  ....>.......@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,000h,000h,000h,000h	; 463d  ................
	defb 000h,000h,000h,0a0h,040h,000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h	; 464d  ....@.......@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,041h,000h,004h,008h,000h	; 465d  ...........A....
	defb 040h,0a0h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 466d  @.@.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 467d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 468d  ................
	defb 00ch,008h,015h,018h,018h,030h,018h,000h,004h,080h,000h,080h,088h,000h,000h,000h	; 469d  .....0..........
	defb 000h,000h,000h,028h,000h,000h,000h,000h,000h,000h,000h,0deh,000h,000h,000h,000h	; 46ad  ...(............
	defb 000h,000h,090h,03fh,000h,000h,000h,000h,000h,000h,094h,07bh,000h,000h,000h,000h	; 46bd  ...?.......{....
	defb 000h,000h,054h,0beh,000h,000h,000h,000h,040h,080h,0ceh,0f5h,040h,080h,000h,000h	; 46cd  ..T.....@...@...
	defb 000h,000h,004h,06eh,000h,000h,000h,000h,002h,000h,0a0h,072h,000h,000h,000h,000h	; 46dd  ...n.......r....
	defb 000h,000h,049h,0b7h,000h,000h,000h,000h,000h,000h,040h,0b8h,000h,000h,000h,000h	; 46ed  ..I.......@.....
	defb 000h,000h,000h,002h,000h,000h,000h,000h,00ch,00ah,006h,002h,000h,001h,000h,000h	; 46fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 470d  ................

; ----------------------------------------------------------------------
; DATOS resto_del_juego_471D: 690 bytes iguales a los que tiene ahi el juego
;   0x471d..0x49d0  (691 bytes)
DATA_resto_del_juego_471D:
	defb 0fbh,0c9h,0f5h,0ddh,07eh,004h,0a7h,028h,01fh,03ah,085h,04bh,0e6h,007h,020h,018h	; 471d  ....~..(.:.K.. .
	defb 0ddh,035h,004h,028h,013h,0cdh,02ch,060h,0d5h,0ebh,0ddh,07eh,004h,021h,066h,047h	; 472d  .5.(..,`...~.!fG
	defb 085h,06fh,08ch,095h,067h,0edh,0a0h,0d1h,0f1h,0c9h,0ddh,07eh,004h,0a7h,0c0h,079h	; 473d  .o..g......~...y
	defb 0b3h,0e6h,00fh,0feh,008h,0c0h,03ah,09bh,03eh,06fh,0edh,05fh,0a5h,0c0h,0cdh,02ch	; 474d  ......:.>o._...,
	defb 060h,07eh,0a7h,0c0h,0ddh,036h,004h,005h,0c9h,021h,021h,021h,021h,021h,021h,021h	; 475d  `~...6...!!!!!!!
	defb 021h,038h,032h,033h,034h,033h,039h,035h,036h,037h,036h,001h,003h,004h,004h,004h	; 476d  !8234395676.....
	defb 003h,001h,0feh,0fbh,0f9h,0f8h,0f8h,0f8h,0f9h,0fbh,0feh,03eh,002h,032h,0b9h,03fh	; 477d  ...........>.2.?
	defb 0ddh,021h,0dfh,03eh,03ah,0deh,03eh,0a7h,0c8h,047h,0c5h,03eh,002h,0d9h,026h,002h	; 478d  .!.>:.>..G.>..&.
	defb 0d9h,0cdh,0dfh,049h,0dah,056h,048h,020h,00fh,03ah,085h,04bh,00fh,0e6h,003h,021h	; 479d  ...I.VH .:.K...!
	defb 086h,048h,085h,06fh,08ch,095h,067h,07eh,0c5h,0d5h,0cdh,089h,042h,0e1h,0c1h,0dah	; 47ad  .H.o..g~....B...
	defb 056h,048h,0d5h,0ebh,0cdh,044h,04fh,04fh,030h,03ch,03ah,093h,03fh,0edh,044h,0feh	; 47bd  VH...DOO0<:.?.D.
	defb 008h,030h,033h,03ah,0a5h,03fh,0a7h,028h,008h,03eh,003h,008h,0cdh,039h,04ah,018h	; 47cd  .03:.?.(.>...9J.
	defb 025h,021h,0b1h,03fh,07eh,0a7h,020h,01eh,036h,00fh,0ddh,07eh,006h,032h,099h,03fh	; 47dd  %!.?~. .6..~.2.?
	defb 03eh,00eh,032h,09ah,03fh,03eh,00bh,032h,0ddh,0a7h,03ah,0a2h,03fh,0a7h,020h,006h	; 47ed  >.2.?>.2..:.?. .
	defb 021h,0dah,03dh,022h,0a1h,03fh,0d1h,07ah,0c6h,008h,057h,0ddh,07eh,006h,047h,0e6h	; 47fd  !.=".?.z..W.~.G.
	defb 006h,021h,08ah,048h,020h,003h,021h,08fh,048h,078h,0e6h,00ah,006h,000h,028h,002h	; 480d  .!.H .!.Hx....(.
	defb 006h,080h,0ddh,07eh,005h,0a7h,028h,016h,0d5h,00eh,002h,051h,03eh,0ffh,0cdh,071h	; 481d  ...~..(....Q>..q
	defb 064h,0d1h,07ah,0c6h,002h,057h,03eh,0d7h,0a8h,0cdh,0b7h,064h,018h,01bh,07eh,0a8h	; 482d  d.z..W>....d..~.
	defb 0e5h,00eh,002h,0cdh,071h,064h,0e1h,023h,07ah,0c6h,008h,057h,03ah,086h,04bh,085h	; 483d  ....qd.#z..W:.K.
	defb 06fh,08ch,095h,067h,07eh,0a8h,0cdh,0b7h,064h,001h,008h,000h,0ddh,009h,0c1h,005h	; 484d  o..g~...d.......
	defb 0c2h,097h,047h,021h,0b1h,03fh,07eh,0a7h,0c8h,035h,0eeh,00fh,021h,076h,048h,085h	; 485d  ..G!.?~..5..!vH.
	defb 06fh,08ch,095h,067h,07eh,032h,08eh,03fh,0c9h,008h,008h,006h,006h,006h,004h,004h	; 486d  o..g~2.?........
	defb 004h,004h,002h,004h,002h,004h,002h,002h,002h,0fbh,0fch,0fdh,0fch,04fh,051h,052h	; 487d  .............OQR
	defb 053h,052h,050h,054h,055h,056h,055h,03eh,000h,032h,0b9h,03fh,0ddh,021h,019h,03fh	; 488d  SRPTUVU>.2.?.!.?
	defb 03ah,018h,03fh,0a7h,0c8h,047h,0c5h,0ddh,07eh,004h,0a7h,03eh,002h,028h,001h,0afh	; 489d  :.?..G..~..>.(..
	defb 0d9h,026h,000h,0d9h,0cdh,0dfh,049h,0cdh,079h,049h,0dah,06eh,049h,020h,028h,0ddh	; 48ad  .&....I.yI.nI (.
	defb 07eh,008h,0a7h,028h,014h,03dh,0ddh,077h,008h,020h,005h,032h,085h,04bh,018h,00ch	; 48bd  ~..(.=.w. .2.K..
	defb 06fh,03eh,008h,095h,021h,0d6h,049h,018h,008h,03ah,085h,04bh,0e6h,007h,021h,0ceh	; 48cd  o>..!.I..:.K..!.
	defb 049h,085h,06fh,08ch,095h,067h,07eh,0d9h,04fh,0d9h,0c5h,0d5h,0cdh,089h,042h,0e1h	; 48dd  I.o..g~.O.....B.
	defb 0c1h,038h,07eh,0d5h,0ebh,0cdh,044h,04fh,030h,01dh,03ah,093h,03fh,04fh,0d9h,079h	; 48ed  .8~...DO0.:.?O.y
	defb 0d9h,0edh,044h,081h,0feh,012h,038h,004h,0feh,0f2h,038h,00bh,03ah,0a5h,03fh,0a7h	; 48fd  ..D...8...8.:.?.
	defb 020h,005h,00eh,002h,0cdh,0d2h,053h,0d9h,079h,0d9h,0feh,0feh,020h,005h,03eh,002h	; 490d   .....S.y... .>.
	defb 032h,0ddh,0a7h,0d1h,0ddh,07eh,006h,047h,0e6h,006h,021h,0c4h,049h,020h,003h,021h	; 491d  2....~.G..!.I .!
	defb 0c9h,049h,078h,0e6h,00ah,006h,000h,028h,002h,006h,080h,0ddh,07eh,007h,0a7h,00eh	; 492d  .Ix....(....~...
	defb 003h,028h,001h,00dh,0e5h,0d5h,07ah,0c6h,008h,057h,07eh,0a8h,0cdh,071h,064h,0d1h	; 493d  .(....z..W~..qd.
	defb 0d5h,07ah,0d9h,091h,0d9h,0c6h,014h,057h,0ddh,07eh,007h,0a7h,03eh,014h,0cch,0b7h	; 494d  .z.....W.~..>...
	defb 064h,0d1h,0e1h,023h,03ah,086h,04bh,085h,06fh,08ch,095h,067h,07eh,0a8h,0cdh,0b7h	; 495d  d..#:.K.o..g~...
	defb 064h,001h,009h,000h,0ddh,009h,0c1h,005h,0c2h,0a3h,048h,0c9h,0f5h,0ddh,07eh,004h	; 496d  d.........H...~.
	defb 0a7h,020h,01dh,079h,0b3h,0e6h,00fh,0feh,008h,020h,034h,0cdh,02ch,060h,07eh,0feh	; 497d  . .y..... 4.,`~.
	defb 001h,020h,02ch,03ah,09bh,03eh,06fh,0edh,05fh,0a5h,020h,023h,0ddh,036h,004h,005h	; 498d  . ,:.>o._. #.6..
	defb 03ah,085h,04bh,0e6h,007h,020h,018h,0ddh,035h,004h,028h,013h,0cdh,02ch,060h,0d5h	; 499d  :.K.. ..5.(..,`.
	defb 0ebh,0ddh,07eh,004h,021h,0beh,049h,085h,06fh,08ch,095h,067h,0edh,0a0h,0d1h,0f1h	; 49ad  ..~.!.I.o..g....
	defb 0c9h,02fh,022h,022h,023h,024h,024h,058h,059h,059h,059h,059h,05ah,05bh,05bh,05bh	; 49bd  ./""#$$XYYYYZ[[[
	defb 05bh,0feh,0f8h	; 49cd

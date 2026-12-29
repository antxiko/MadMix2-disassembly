; ==========================================================================
; MAD MIX 2 - MSX (Topo Soft) - el lector de cinta
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00100


; ======================================================================
; CODIGO 0x0100..0x022e  (302 bytes)
; ======================================================================


lee_los_cinco_bloques:		; Un anuncio, la presentacion, los creditos con el menu y las dos mitades del juego
	ld ix,088b8h		;0100   ; la rutina: el anuncio o la presentacion recien leidos
	ld de,01cf9h		;0104
	ld a,0ffh		;0107
	scf			;0109   ; acarreo: lee_los_cinco_bloques dice que no
	call lee_un_bloque		;010a   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jp nc,se_borra_y_se_para		;010d   ; no: si la cinta falla
	call 0a581h		;0110   ; ensenia el anuncio
	ld ix,088b8h		;0113   ; la rutina: el anuncio o la presentacion recien leidos
	ld de,01b8bh		;0117
	ld a,0ffh		;011a
	scf			;011c   ; acarreo: lee_los_cinco_bloques dice que no
	call lee_un_bloque		;011d   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jp nc,se_borra_y_se_para		;0120   ; no: si la cinta falla
	call 088b8h		;0123   ; el anuncio o la presentacion recien leidos
	ld ix,01000h		;0126
	ld de,039d0h		;012a
	ld a,0ffh		;012d
	scf			;012f   ; acarreo: lee_los_cinco_bloques dice que no
	call lee_un_bloque		;0130   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jp nc,se_borra_y_se_para		;0133   ; no: si la cinta falla
	call 01060h		;0136   ; los creditos y el menu; la segunda vez, el juego
	ld ix,01060h		;0139   ; la rutina: los creditos y el menu; la segunda vez, el juego
	ld de,04e20h		;013d
	ld a,0ffh		;0140
	scf			;0142   ; acarreo: lee_los_cinco_bloques dice que no
	call lee_un_bloque		;0143   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jp nc,se_borra_y_se_para		;0146   ; no: si la cinta falla
	ld ix,05e80h		;0149
	ld de,058ach		;014d
	ld a,0ffh		;0150
	scf			;0152   ; acarreo: lee_los_cinco_bloques dice que no
	call lee_un_bloque		;0153   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jp nc,se_borra_y_se_para		;0156   ; no: si la cinta falla
	jp 01060h		;0159   ; los creditos y el menu; la segunda vez, el juego
lee_un_bloque:		; La LD-BYTES del Spectrum, con los puertos del MSX
	ld hl,acaba_de_leer		;015c   ; la rutina: para el motor y deja el borde como estaba
	push hl			;015f   ; guarda HL: se saca mas adelante, en otra parte
	push af			;0160   ; guarda A y banderas: hace falta para otra cosa (el motor del casete)
	ld a,008h		;0161
	out (0abh),a		;0163   ; el motor del casete
	ld a,007h		;0165
	out (0a0h),a		;0167   ; elige el registro del PSG
	in a,(0a2h)		;0169   ; lee del PSG
	ld (0022eh),a		;016b   ; A cero
	ld a,007h		;016e
	out (0a0h),a		;0170   ; elige el registro del PSG
	ld a,0bfh		;0172
	out (0a1h),a		;0174   ; su valor
	ld a,00eh		;0176
	out (0a0h),a		;0178   ; elige el registro del PSG
	pop af			;017a   ; A y banderas otra vez, como en 0x0160
	inc d			;017b
	ex af,af'			;017c   ; guarda A en el otro juego
	dec d			;017d
	di			;017e   ; sin interrupciones mientras: de la senal del casete
	ld a,005h		;017f
	ld c,a			;0181
	cp a			;0182
lee_un_bloque_1:
	call espera_un_cambio		;0183   ; de la senal del casete, y mueve el color del borde
	jr nc,lee_un_bloque_1		;0186   ; no: atras, a 0x0183: de la senal del casete
	ld hl,00415h		;0188
lee_un_bloque_2:
	djnz lee_un_bloque_2		;018b   ; repite desde 0x018B, B vueltas
	dec hl			;018d
	ld a,h			;018e   ; queda algo en HL?
	or l			;018f   ; cero si los dos bytes de HL lo son
	jr nz,lee_un_bloque_2		;0190   ; no: atras, a 0x018B
	call espera_dos_cambios		;0192   ; un pulso entero de la cinta
	jr nc,lee_un_bloque_1		;0195   ; no: atras, a 0x0183: de la senal del casete
lee_un_bloque_3:
	ld b,09ch		;0197
	call espera_dos_cambios		;0199   ; un pulso entero de la cinta
	jr nc,lee_un_bloque_1		;019c   ; no: atras, a 0x0183: de la senal del casete
	ld a,0c6h		;019e
	cp b			;01a0
	jr nc,lee_un_bloque_1		;01a1   ; no: atras, a 0x0183: de la senal del casete
	inc h			;01a3
	jr nz,lee_un_bloque_3		;01a4   ; no: atras, a 0x0197: un pulso entero de la cinta
lee_un_bloque_4:
	ld b,0c9h		;01a6
	call espera_un_cambio		;01a8   ; de la senal del casete, y mueve el color del borde
	jr nc,lee_un_bloque_1		;01ab   ; no: atras, a 0x0183: de la senal del casete
	ld a,b			;01ad
	cp 0d4h		;01ae
	jr nc,lee_un_bloque_4		;01b0   ; no: atras, a 0x01A6: de la senal del casete
	call espera_un_cambio		;01b2   ; de la senal del casete, y mueve el color del borde
	ret nc			;01b5   ; sale de lee_un_bloque si espera_un_cambio vuelve con NC
	ld h,000h		;01b6
	ld b,0b0h		;01b8
	jr lee_un_bloque_9		;01ba   ; adelante, a 0x01D4: un pulso entero de la cinta
lee_un_bloque_5:
	ex af,af'			;01bc   ; recupera el A guardado
	jr nz,lee_un_bloque_6		;01bd   ; no: adelante, a 0x01C4
	ld (ix+000h),l		;01bf
	jr lee_un_bloque_7		;01c2   ; adelante, a 0x01CE
lee_un_bloque_6:
	rr c		;01c4
	xor l			;01c6
	ret nz			;01c7   ; sale de lee_un_bloque si no es cero
	ld a,c			;01c8
	rla			;01c9
	ld c,a			;01ca
	inc de			;01cb   ; DE al byte siguiente, para la proxima
	jr lee_un_bloque_8		;01cc   ; adelante, a 0x01D0: un pulso entero de la cinta
lee_un_bloque_7:
	inc ix		;01ce   ; IX al byte siguiente
lee_un_bloque_8:
	dec de			;01d0
	ex af,af'			;01d1   ; guarda A en el otro juego: un pulso entero de la cinta
	ld b,0b2h		;01d2
lee_un_bloque_9:
	ld l,001h		;01d4
lee_un_bloque_10:
	call espera_dos_cambios		;01d6   ; un pulso entero de la cinta
	ret nc			;01d9   ; sale de lee_un_bloque si espera_dos_cambios vuelve con NC
	ld a,0cbh		;01da
	cp b			;01dc
	rl l		;01dd
	ld b,0b0h		;01df
	jp nc,lee_un_bloque_10		;01e1   ; no: atras, a 0x01D6: un pulso entero de la cinta
	ld a,h			;01e4
	xor l			;01e5
	ld h,a			;01e6
	ld a,d			;01e7   ; DE es cero?
	or e			;01e8   ; cero si los dos bytes de DE lo son
	jr nz,lee_un_bloque_5		;01e9   ; no: atras, a 0x01BC
	ld a,h			;01eb
	cp 001h		;01ec
	ret			;01ee   ; sale con las banderas de esa comparacion de lee_un_bloque
espera_dos_cambios:		; Un pulso entero de la cinta
	call espera_un_cambio		;01ef   ; de la senal del casete, y mueve el color del borde
	ret nc			;01f2   ; sale de espera_dos_cambios si espera_un_cambio vuelve con NC
espera_un_cambio:		; De la senal del casete, y mueve el color del borde
	ld a,016h		;01f3
espera_un_cambio_1:
	dec a			;01f5
	jr nz,espera_un_cambio_1		;01f6   ; no: atras, a 0x01F5
	and a			;01f8   ; mira si A es cero
espera_un_cambio_2:
	inc b			;01f9
	nop			;01fa
	ret z			;01fb   ; sale de espera_un_cambio si es cero
	ld a,000h		;01fc
	in a,(0a2h)		;01fe   ; lee del PSG
	cpl			;0200
	xor c			;0201
	and 080h		;0202
	jp z,espera_un_cambio_2		;0204   ; si: atras, a 0x01F9
	ld a,c			;0207
	cpl			;0208
	ld c,a			;0209
	ld a,r		;020a
	and 00fh		;020c
	out (099h),a		;020e   ; al VDP
	ld a,087h		;0210
	out (099h),a		;0212   ; al VDP
	scf			;0214   ; acarreo: espera_un_cambio dice que no
	ret			;0215   ; sale con acarreo de espera_un_cambio
acaba_de_leer:		; Para el motor y deja el borde como estaba
	ld e,013h		;0216
	ld a,009h		;0218
	out (0abh),a		;021a   ; el motor del casete
	ld a,007h		;021c
	out (0a0h),a		;021e   ; elige el registro del PSG
	ld a,(0022eh)		;0220   ; A cero
	out (0a1h),a		;0223   ; su valor
	ld a,001h		;0225
	out (099h),a		;0227   ; al VDP
	ld a,087h		;0229
	out (099h),a		;022b   ; al VDP
	ret			;022d   ; fin de acaba_de_leer

; ----------------------------------------------------------------------
; DATOS hueco_022E: A cero
;   0x022e..0x022f  (1 bytes)
DATA_hueco_022E:
	defb 000h	; 022e

; ======================================================================
; CODIGO 0x022f..0x0248  (25 bytes)
; ======================================================================


se_borra_y_se_para:		; Si la cinta falla: borra la memoria y se queda ahi
	ld hl,00100h		;022f   ; la rutina: un anuncio, la presentacion, los creditos con el menu y las dos mitades del juego
	ld de,00101h		;0232
	ld bc,0012fh		;0235
	ldir		;0238   ; copia un anuncio
	ld hl,00248h		;023a   ; A cero
	ld de,00249h		;023d
	ld bc,0fdb7h		;0240
	ldir		;0243   ; copia A cero
se_borra_y_se_para_1:
	jp se_borra_y_se_para_1		;0245   ; adelante, a 0x0245

; ----------------------------------------------------------------------
; DATOS hueco_0248: A cero
;   0x0248..0x0249  (1 bytes)
DATA_hueco_0248:
	defb 000h	; 0248

; ==========================================================================
; MAD MIX 2 - MSX (Topo Soft) - la presentacion de Topo Soft
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x088b8


; ======================================================================
; CODIGO 0x88b8..0x8999  (225 bytes)
; ======================================================================


presentacion:		; El logotipo, letra a letra
	jp empieza_la_presentacion		;88b8   ; prepara los dibujos corridos y mueve las bolas
casillas_de_antes:		; Nadie la llama
	di			;88bb   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ld hl,01800h		;88bc
	call apunta_para_escribir		;88bf   ; HL, la direccion de la VRAM
	ld d,000h		;88c2
	ld bc,00800h		;88c4
casillas_de_antes_1:
	ld a,d			;88c7
	out (098h),a		;88c8   ; a la VRAM
	inc d			;88ca
	dec bc			;88cb   ; BC, una vuelta menos
	ld a,b			;88cc   ; queda algo en BC?
	or c			;88cd   ; cero si los dos bytes de BC lo son
	jr nz,casillas_de_antes_1		;88ce   ; no: atras, a 0x88C7: a la VRAM
	ret			;88d0   ; fin de casillas_de_antes
empieza_la_presentacion:		; Prepara los dibujos corridos y mueve las bolas
	di			;88d1   ; sin interrupciones mientras: registros, puntos, casillas y colores
	call prepara_la_pantalla		;88d2   ; registros, puntos, casillas y colores
	ld hl,08f13h		;88d5
	ld de,0a443h		;88d8
	call prepara_un_dibujo		;88db   ; con su mascara, y corrido 2, 4 y 6 puntos
	ld hl,09999h		;88de
	ld de,0ac0bh		;88e1
	call prepara_un_dibujo		;88e4   ; con su mascara, y corrido 2, 4 y 6 puntos
	ld hl,09b7bh		;88e7
	ld de,0b483h		;88ea
	call prepara_un_dibujo		;88ed   ; con su mascara, y corrido 2, 4 y 6 puntos
	xor a			;88f0   ; A a cero, y sin acarreo
	ld (08dech),a		;88f1
	ld (08debh),a		;88f4
	ld ix,08ca8h		;88f7   ; ocho fichas de veinte bytes
	ld (08dedh),ix		;88fb
	ld hl,08b79h		;88ff   ; la rutina: sube la imagen que ya esta hecha
	call pon_la_interrupcion		;8902   ; HL, en 0x0038
empieza_la_presentacion_1:
	ld b,004h		;8905
	call mueve_las_piezas		;8907   ; cada una, segun su lista
empieza_la_presentacion_2:
	ld a,(08debh)		;890a
	and a			;890d   ; mira si A es cero
	jr nz,empieza_la_presentacion_2		;890e   ; no: atras, a 0x890A: borra el bufer
	call borra_el_bufer		;8910   ; borra el bufer
	ld b,004h		;8913
	call donde_va_cada_pieza		;8915   ; donde va cada pieza
	ld b,004h		;8918
	call pinta_las_piezas		;891a   ; pinta las piezas
	ld b,004h		;891d
	call mira_si_han_llegado_todas		;891f   ; mira si han llegado todas
	ld a,(08dech)		;8922
	and a			;8925   ; mira si A es cero
	jr nz,empieza_la_presentacion_3		;8926   ; no: adelante, a 0x892F
	ld a,0ffh		;8928
	ld (08debh),a		;892a
	jr empieza_la_presentacion_1		;892d   ; atras, a 0x8905: cada una, segun su lista
empieza_la_presentacion_3:
	ld a,(08debh)		;892f
	and a			;8932   ; mira si A es cero
	jr nz,empieza_la_presentacion_3		;8933   ; no: atras, a 0x892F
	xor a			;8935   ; A a cero, y sin acarreo
	ld (08debh),a		;8936
	ld (08dech),a		;8939
empieza_la_presentacion_4:
	ld b,008h		;893c
	call mueve_las_piezas		;893e   ; cada una, segun su lista
empieza_la_presentacion_5:
	ld a,(08debh)		;8941
	and a			;8944   ; mira si A es cero
	jr nz,empieza_la_presentacion_5		;8945   ; no: atras, a 0x8941: borra el bufer
	call borra_el_bufer		;8947   ; borra el bufer
	ld b,008h		;894a
	call donde_va_cada_pieza		;894c   ; donde va cada pieza
	ld b,008h		;894f
	call pinta_las_piezas		;8951   ; pinta las piezas
	ld b,008h		;8954
	call mira_si_han_llegado_todas		;8956   ; mira si han llegado todas
	ld a,(08dech)		;8959
	and a			;895c   ; mira si A es cero
	jr nz,empieza_la_presentacion_6		;895d   ; no: adelante, a 0x8966
	ld a,0ffh		;895f
	ld (08debh),a		;8961
	jr empieza_la_presentacion_4		;8964   ; atras, a 0x893C: cada una, segun su lista
empieza_la_presentacion_6:
	ld a,(08debh)		;8966
	and a			;8969   ; mira si A es cero
	jr nz,empieza_la_presentacion_6		;896a   ; no: atras, a 0x8966
	xor a			;896c   ; A a cero, y sin acarreo
	ld (08debh),a		;896d
	ld (08deah),a		;8970   ; estado de la presentacion
empieza_la_presentacion_7:
	ld a,(08debh)		;8973
	and a			;8976   ; mira si A es cero
	jr nz,empieza_la_presentacion_7		;8977   ; no: atras, a 0x8973: pinta el letrero que gira
	call pinta_el_letrero_que_gira		;8979   ; pinta el letrero que gira
	ld b,008h		;897c
	call pinta_las_piezas		;897e   ; pinta las piezas
	ld a,0ffh		;8981
	ld (08debh),a		;8983
	ld a,(08deah)		;8986   ; estado de la presentacion
	inc a			;8989
	ld (08deah),a		;898a   ; estado de la presentacion
	cp 003h		;898d
	jr nz,empieza_la_presentacion_7		;898f   ; no: atras, a 0x8973: pinta el letrero que gira
empieza_la_presentacion_8:
	ld a,(08debh)		;8991
	and a			;8994   ; mira si A es cero
	jr nz,empieza_la_presentacion_8		;8995   ; no: atras, a 0x8991
	di			;8997   ; sin interrupciones: va a usar la pila o el VDP
	ret			;8998   ; fin de empieza_la_presentacion

; ----------------------------------------------------------------------
; DATOS relleno_8999: Relleno entre rutinas
;   0x8999..0x899b  (2 bytes)
DATA_relleno_8999:
	defb 000h,000h	; 8999

; ======================================================================
; CODIGO 0x899b..0x8a74  (217 bytes)
; ======================================================================


prepara_un_dibujo:		; Con su mascara, y corrido 2, 4 y 6 puntos
	ld a,(hl)			;899b   ; lee el byte que toca: relleno entre rutinas
	ld (08999h),a		;899c   ; relleno entre rutinas
	ld (de),a			;899f   ; lo guarda donde apunta DE: relleno entre rutinas
	inc de			;89a0   ; DE al byte siguiente, para la proxima
	inc hl			;89a1   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;89a2   ; lee el byte que toca
	ld (de),a			;89a3   ; lo guarda donde apunta DE
	add a,a			;89a4   ; dos bytes por punto: mascara y dibujo
	ld (0899ah),a		;89a5
	inc hl			;89a8   ; HL al byte siguiente, para la proxima
	inc de			;89a9   ; DE al byte siguiente, para la proxima
	push hl			;89aa   ; guarda HL: el bucle lo gasta
	ld a,(08999h)		;89ab   ; relleno entre rutinas
	ld b,a			;89ae
prepara_un_dibujo_1:
	push hl			;89af   ; guarda HL: hace falta para otra cosa (dos bytes por punto: mascara y dibujo)
	ld a,(0899ah)		;89b0
	ld c,a			;89b3
	srl c		;89b4   ; dos bytes por punto: mascara y dibujo
prepara_un_dibujo_2:
	push hl			;89b6   ; guarda HL: hace falta para otra cosa
	push bc			;89b7   ; guarda BC: hace falta para otra cosa (dos bytes por punto: mascara y dibujo)
	ldi		;89b8
	dec hl			;89ba
	ld a,(0899ah)		;89bb
	ld c,a			;89be
	srl c		;89bf   ; dos bytes por punto: mascara y dibujo
	ld b,000h		;89c1
	add hl,bc			;89c3
	ldi		;89c4
	pop bc			;89c6   ; BC otra vez, como en 0x89B7
	pop hl			;89c7   ; HL otra vez, como en 0x89B6
	inc hl			;89c8   ; HL al byte siguiente, para la proxima
	dec c			;89c9
	jr nz,prepara_un_dibujo_2		;89ca   ; no: atras, a 0x89B6
	pop hl			;89cc   ; HL otra vez, como en 0x89AF
	ld a,(0899ah)		;89cd
	add a,l			;89d0
	ld l,a			;89d1
	ld a,000h		;89d2
	adc a,h			;89d4
	ld h,a			;89d5
	djnz prepara_un_dibujo_1		;89d6   ; repite desde 0x89AF, B vueltas: dos bytes por punto: mascara y dibujo
	pop hl			;89d8   ; HL otra vez, como en 0x89AA
	ld a,002h		;89d9
prepara_un_dibujo_3:
	push hl			;89db   ; guarda HL mientras llama a corre_un_dibujo
	push af			;89dc   ; guarda A y banderas mientras llama a corre_un_dibujo
	ex af,af'			;89dd   ; guarda A en el otro juego: dos puntos a la derecha
	call corre_un_dibujo		;89de   ; dos puntos a la derecha
	pop af			;89e1   ; A y banderas otra vez, como en 0x89DC
	pop hl			;89e2   ; HL otra vez, como en 0x89DB
	add a,002h		;89e3
	cp 008h		;89e5
	jr nz,prepara_un_dibujo_3		;89e7   ; no: atras, a 0x89DB: dos puntos a la derecha
	ret			;89e9   ; fin de prepara_un_dibujo
corre_un_dibujo:		; Dos puntos a la derecha
	ld a,(08999h)		;89ea   ; relleno entre rutinas
	ld b,a			;89ed
	ld (de),a			;89ee   ; lo guarda donde apunta DE: relleno entre rutinas
	inc de			;89ef   ; DE al byte siguiente, para la proxima
	ld a,(0899ah)		;89f0
	srl a		;89f3   ; la mitad: mascara y dibujo van aparte
	inc a			;89f5
	ld (de),a			;89f6   ; lo guarda donde apunta DE: la mitad: mascara y dibujo van aparte
	inc de			;89f7   ; DE al byte siguiente, para la proxima
	ld c,a			;89f8
corre_un_dibujo_1:
	push bc			;89f9   ; guarda BC mientras llama a corre_la_mascara y corre_los_puntos
	push hl			;89fa   ; guarda HL mientras llama a corre_la_mascara y corre_los_puntos
	push de			;89fb   ; guarda DE mientras llama a corre_la_mascara y corre_los_puntos
	ex af,af'			;89fc   ; guarda A en el otro juego
	ld b,a			;89fd
	ex af,af'			;89fe   ; recupera el A guardado: linea a medias
	push bc			;89ff   ; guarda BC: el bucle lo gasta
	ld de,08a74h		;8a00   ; linea a medias
	push de			;8a03   ; guarda DE: el bucle lo gasta
	dec c			;8a04
	ld b,000h		;8a05   ; 0 vueltas
	push bc			;8a07   ; guarda BC: el bucle lo gasta
	ldir		;8a08   ; copia BC bytes de HL a DE en: linea a medias
	ex de,hl			;8a0a   ; HL pasa a DE, y al reves
	ld (hl),0ffh		;8a0b
	inc hl			;8a0d   ; HL al byte siguiente, para la proxima
	pop bc			;8a0e   ; BC otra vez, como en 0x8A07
	ex de,hl			;8a0f   ; HL pasa a DE, y al reves
	ldir		;8a10   ; copia BC bytes de HL a DE
	xor a			;8a12   ; A a cero, para un punto, metiendo unos
	ld (de),a			;8a13   ; lo guarda donde apunta DE
	pop de			;8a14   ; DE otra vez: un punto, metiendo unos
	pop bc			;8a15   ; BC otra vez: un punto, metiendo unos
	push bc			;8a16   ; guarda BC mientras llama a corre_la_mascara
corre_un_dibujo_2:
	push bc			;8a17   ; guarda BC mientras llama a corre_la_mascara
	call corre_la_mascara		;8a18   ; un punto, metiendo unos
	pop bc			;8a1b   ; BC otra vez, como en 0x8A17
	djnz corre_un_dibujo_2		;8a1c   ; repite desde 0x8A17, B vueltas: un punto, metiendo unos
	pop bc			;8a1e   ; BC otra vez, como en 0x8A16
	ld l,c			;8a1f
	ld h,000h		;8a20
	add hl,de			;8a22
	ex de,hl			;8a23   ; HL pasa a DE, y al reves
corre_un_dibujo_3:
	push bc			;8a24   ; guarda BC mientras llama a corre_los_puntos
	call corre_los_puntos		;8a25   ; un punto, metiendo ceros
	pop bc			;8a28   ; BC otra vez: linea a medias
	djnz corre_un_dibujo_3		;8a29   ; repite desde 0x8A24, B vueltas: un punto, metiendo ceros
	pop de			;8a2b   ; DE otra vez: linea a medias
	ld hl,08a74h		;8a2c   ; linea a medias
	ld a,(0899ah)		;8a2f
	ld c,a			;8a32
	srl c		;8a33   ; entre 2: linea a medias
	inc c			;8a35
corre_un_dibujo_4:
	push hl			;8a36   ; guarda HL: hace falta para otra cosa
	push bc			;8a37   ; guarda BC: hace falta para otra cosa (la mitad: mascara y dibujo van aparte)
	ldi		;8a38
	dec hl			;8a3a
	ld a,(0899ah)		;8a3b
	ld c,a			;8a3e
	srl c		;8a3f   ; la mitad: mascara y dibujo van aparte
	inc c			;8a41
	ld b,000h		;8a42
	add hl,bc			;8a44
	ldi		;8a45
	pop bc			;8a47   ; BC otra vez, como en 0x8A37
	pop hl			;8a48   ; HL otra vez, como en 0x8A36
	inc hl			;8a49   ; HL al byte siguiente, para la proxima
	dec c			;8a4a
	jr nz,corre_un_dibujo_4		;8a4b   ; no: atras, a 0x8A36
	pop hl			;8a4d   ; HL otra vez, como en 0x89FA
	ld a,(0899ah)		;8a4e
	add a,l			;8a51
	ld l,a			;8a52
	ld a,000h		;8a53
	adc a,h			;8a55
	ld h,a			;8a56
	pop bc			;8a57   ; BC otra vez, como en 0x89F9
	dec b			;8a58
	jp nz,corre_un_dibujo_1		;8a59   ; no: atras, a 0x89F9
	ret			;8a5c   ; fin de corre_un_dibujo
corre_la_mascara:		; Un punto, metiendo unos
	push de			;8a5d   ; guarda DE: hace falta para otra cosa
	scf			;8a5e   ; acarreo: corre_la_mascara dice que no
corre_la_mascara_1:
	ld a,(de)			;8a5f   ; lee el byte que toca
	rra			;8a60
	ld (de),a			;8a61   ; lo guarda donde apunta DE
	inc de			;8a62   ; DE al byte siguiente, para la proxima
	dec c			;8a63
	jr nz,corre_la_mascara_1		;8a64   ; no: atras, a 0x8A5F
	pop de			;8a66   ; DE otra vez, como en 0x8A5D
	ret			;8a67   ; fin de corre_la_mascara
corre_los_puntos:		; Un punto, metiendo ceros
	push de			;8a68   ; guarda DE: hace falta para otra cosa
	and a			;8a69   ; mira si A es cero
corre_los_puntos_1:
	ld a,(de)			;8a6a   ; lee el byte que toca
	rr a		;8a6b
	ld (de),a			;8a6d   ; lo guarda donde apunta DE
	inc de			;8a6e   ; DE al byte siguiente, para la proxima
	dec c			;8a6f
	jr nz,corre_los_puntos_1		;8a70   ; no: atras, a 0x8A6A
	pop de			;8a72   ; DE otra vez, como en 0x8A68
	ret			;8a73   ; fin de corre_los_puntos

; ----------------------------------------------------------------------
; DATOS linea_a_medias: Linea a medias
;   0x8a74..0x8a96  (34 bytes)
DATA_linea_a_medias:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a84  ................
	defb 000h,000h	; 8a94

; ======================================================================
; CODIGO 0x8a96..0x8ad5  (63 bytes)
; ======================================================================


pinta_el_letrero_que_gira:		; Pinta el letrero que gira
	ld a,(08deah)		;8a96   ; estado de la presentacion
	add a,a			;8a99   ; x 4: estado de la presentacion
	add a,a			;8a9a   ; x 4: estado de la presentacion
	ld e,a			;8a9b
	ld d,000h		;8a9c
	ld hl,08ad5h		;8a9e   ; donde esta cada uno
	add hl,de			;8aa1
	ld b,(hl)			;8aa2
	inc hl			;8aa3   ; HL al byte siguiente de donde esta cada uno
	ld c,(hl)			;8aa4
	inc hl			;8aa5   ; HL al byte siguiente de donde esta cada uno
	push hl			;8aa6   ; guarda HL mientras llama a linea_del_bufer
	call linea_del_bufer		;8aa7   ; HL, el byte de la linea B y la columna C
	ex de,hl			;8aaa   ; HL pasa a DE: HL, el byte de la linea B y la columna C
	pop hl			;8aab   ; HL otra vez: HL = lo que hay en HL
	call lee_la_palabra		;8aac   ; HL = lo que hay en HL
	ld b,(hl)			;8aaf
	inc hl			;8ab0   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;8ab1
	inc hl			;8ab2   ; HL al byte siguiente, para la proxima
	ld a,020h		;8ab3
	sub c			;8ab5
	ld (08acbh),a		;8ab6   ; lo escribe dentro de la instruccion de 0x8ACA
	ld a,c			;8ab9
	ld (08ac2h),a		;8aba   ; lo escribe dentro de la instruccion de 0x8AC1
pinta_el_letrero_que_gira_1:
	ld a,d			;8abd
	cp 0ddh		;8abe
	ret nc			;8ac0   ; sale de pinta_el_letrero_que_gira si es mayor o igual
	ld c,000h		;8ac1   ; el numero se escribe aqui desde 0x8ABA
pinta_el_letrero_que_gira_2:
	ld a,(hl)			;8ac3   ; lee el byte que toca
	ld (de),a			;8ac4   ; lo guarda donde apunta DE
	inc hl			;8ac5   ; HL al byte siguiente, para la proxima
	inc e			;8ac6
	dec c			;8ac7
	jr nz,pinta_el_letrero_que_gira_2		;8ac8   ; no: atras, a 0x8AC3
	ld a,000h		;8aca   ; el numero se escribe aqui desde 0x8AB6
	add a,e			;8acc
	ld e,a			;8acd
	ld a,000h		;8ace
	adc a,d			;8ad0
	ld d,a			;8ad1
	djnz pinta_el_letrero_que_gira_1		;8ad2   ; repite desde 0x8ABD, B vueltas
	ret			;8ad4   ; fin de pinta_el_letrero_que_gira

; ----------------------------------------------------------------------
; DATOS letrero_que_gira: Donde esta cada uno
;   0x8ad5..0x8ae1  (12 bytes)
DATA_letrero_que_gira:
	defb 055h,060h,00dh,09dh,05dh,028h,08fh,09dh,065h,020h,0f1h,09fh	; 8ad5  U`..](..e ..

; ======================================================================
; CODIGO 0x8ae1..0x8b5b  (122 bytes)
; ======================================================================


mueve_las_piezas:		; Cada una, segun su lista
	ld ix,(08dedh)		;8ae1
	ld de,00014h		;8ae5
mueve_las_piezas_1:
	exx			;8ae8   ; cambia al otro juego de registros
	ld l,(ix+008h)		;8ae9
	ld h,(ix+009h)		;8aec
	ld a,(hl)			;8aef   ; lee el byte que toca
	cp 0ffh		;8af0   ; es 0xFF?
	jr z,mueve_las_piezas_2		;8af2   ; si: adelante, a 0x8B02
	call mueve_en_vertical		;8af4   ; mueve en vertical
	inc hl			;8af7   ; HL al byte siguiente, para la proxima
	call mueve_en_horizontal		;8af8   ; mueve en horizontal
	inc hl			;8afb   ; HL al byte siguiente, para la proxima
	ld (ix+008h),l		;8afc
	ld (ix+009h),h		;8aff
mueve_las_piezas_2:
	exx			;8b02   ; vuelve a los de antes
	add ix,de		;8b03   ; IX + DE
	djnz mueve_las_piezas_1		;8b05   ; repite desde 0x8AE8, B vueltas
	ret			;8b07   ; fin de mueve_las_piezas
mueve_en_vertical:		; Mueve en vertical
	bit 7,a		;8b08
	jr nz,mueve_en_vertical_1		;8b0a   ; no: adelante, a 0x8B13
	add a,(ix+000h)		;8b0c
	ld (ix+000h),a		;8b0f
	ret			;8b12   ; fin de mueve_en_vertical
mueve_en_vertical_1:
	and 07fh		;8b13
	ld c,a			;8b15
	ld a,(ix+000h)		;8b16
	sub c			;8b19
	ld (ix+000h),a		;8b1a
	ret			;8b1d   ; fin de mueve_en_vertical
mueve_en_horizontal:		; Mueve en horizontal
	ld a,(hl)			;8b1e   ; lee el byte que toca
	bit 7,a		;8b1f
	jr nz,mueve_en_horizontal_1		;8b21   ; no: adelante, a 0x8B2A
	add a,(ix+001h)		;8b23
	ld (ix+001h),a		;8b26
	ret			;8b29   ; fin de mueve_en_horizontal
mueve_en_horizontal_1:
	and 07fh		;8b2a
	ld c,a			;8b2c
	ld a,(ix+001h)		;8b2d
	sub c			;8b30
	ld (ix+001h),a		;8b31
	ret			;8b34   ; fin de mueve_en_horizontal
mira_si_han_llegado_todas:		; Mira si han llegado todas
	ld ix,(08dedh)		;8b35
	ld de,00014h		;8b39
	ld a,b			;8b3c
	ld (08b5bh),a		;8b3d   ; cuantas piezas
	ld c,000h		;8b40
mira_si_han_llegado_todas_1:
	ld l,(ix+008h)		;8b42
	ld h,(ix+009h)		;8b45
	ld a,(hl)			;8b48   ; lee el byte que toca
	cp 0ffh		;8b49   ; es 0xFF?
	jr nz,mira_si_han_llegado_todas_2		;8b4b   ; no: adelante, a 0x8B4E: cuantas piezas
	inc c			;8b4d
mira_si_han_llegado_todas_2:
	add ix,de		;8b4e   ; IX + DE
	djnz mira_si_han_llegado_todas_1		;8b50   ; repite desde 0x8B42, B vueltas
	ld a,(08b5bh)		;8b52   ; cuantas piezas
	cp c			;8b55
	ret nz			;8b56   ; sale de mira_si_han_llegado_todas si no es igual (cuantas piezas)
	ld (08dech),a		;8b57
	ret			;8b5a   ; fin de mira_si_han_llegado_todas

; ----------------------------------------------------------------------
; DATOS cuantas_piezas: Cuantas piezas
;   0x8b5b..0x8b5c  (1 bytes)
DATA_cuantas_piezas:
	defb 000h	; 8b5b

; ======================================================================
; CODIGO 0x8b5c..0x8ca8  (332 bytes)
; ======================================================================


donde_va_cada_pieza:		; Donde va cada pieza
	ld ix,(08dedh)		;8b5c
	ld de,00014h		;8b60
donde_va_cada_pieza_1:
	exx			;8b63   ; cambia al otro juego de registros: HL, el byte de la linea B y la columna C
	ld b,(ix+000h)		;8b64
	ld c,(ix+001h)		;8b67
	call linea_del_bufer		;8b6a   ; HL, el byte de la linea B y la columna C
	ld (ix+004h),l		;8b6d
	ld (ix+005h),h		;8b70
	exx			;8b73   ; vuelve a los de antes
	add ix,de		;8b74   ; IX + DE
	djnz donde_va_cada_pieza_1		;8b76   ; repite desde 0x8B63, B vueltas: HL, el byte de la linea B y la columna C
	ret			;8b78   ; fin de donde_va_cada_pieza
interrupcion_de_la_presentacion:		; Sube la imagen que ya esta hecha
	di			;8b79   ; sin interrupciones mientras: al VDP
	push af			;8b7a   ; guarda A y banderas mientras llama a sube_la_imagen
	in a,(099h)		;8b7b   ; al VDP
	and a			;8b7d   ; es cero? (al VDP)
	jp p,interrupcion_de_la_presentacion_1		;8b7e   ; segun el signo, adelante
	ld a,(08debh)		;8b81
	and a			;8b84   ; mira si A es cero
	jr z,interrupcion_de_la_presentacion_1		;8b85   ; si: adelante, a 0x8B94
	push bc			;8b87   ; guarda BC mientras llama a sube_la_imagen
	push de			;8b88   ; guarda DE mientras llama a sube_la_imagen
	push hl			;8b89   ; guarda HL mientras llama a sube_la_imagen
	xor a			;8b8a   ; A a cero, y sin acarreo
	ld (08debh),a		;8b8b
	call sube_la_imagen		;8b8e   ; del bufer a la VRAM
	pop hl			;8b91   ; HL otra vez, como en 0x8B89
	pop de			;8b92   ; DE otra vez, como en 0x8B88
	pop bc			;8b93   ; BC otra vez, como en 0x8B87
interrupcion_de_la_presentacion_1:
	pop af			;8b94   ; A y banderas otra vez, como en 0x8B7A
	ei			;8b95   ; vuelven las interrupciones, y con ellas la musica
	reti		;8b96
donde_va_cada_pieza_de_antes:		; Copia de la otra; nadie la llama
	ld ix,(08dedh)		;8b98
	ld de,00014h		;8b9c
donde_va_cada_pieza_de_antes_1:
	exx			;8b9f   ; cambia al otro juego de registros: HL, el byte de la linea B y la columna C
	ld b,(ix+000h)		;8ba0
	ld c,(ix+001h)		;8ba3
	call linea_del_bufer		;8ba6   ; HL, el byte de la linea B y la columna C
	ld (ix+004h),l		;8ba9
	ld (ix+005h),h		;8bac
	exx			;8baf   ; vuelve a los de antes
	add ix,de		;8bb0   ; IX + DE
	djnz donde_va_cada_pieza_de_antes_1		;8bb2   ; repite desde 0x8B9F, B vueltas: HL, el byte de la linea B y la columna C
	ret			;8bb4   ; fin de donde_va_cada_pieza_de_antes
linea_del_bufer:		; HL, el byte de la linea B y la columna C
	ld a,0e8h		;8bb5
	sub b			;8bb7
	ld l,a			;8bb8
	ld h,000h		;8bb9
	ld b,h			;8bbb
	add hl,hl			;8bbc   ; treinta y dos bytes por linea, y ocho puntos por columna
	add hl,hl			;8bbd   ; treinta y dos bytes por linea, y ocho puntos por columna
	add hl,hl			;8bbe   ; treinta y dos bytes por linea, y ocho puntos por columna
	add hl,hl			;8bbf   ; treinta y dos bytes por linea, y ocho puntos por columna
	add hl,hl			;8bc0   ; treinta y dos bytes por linea, y ocho puntos por columna
	srl c		;8bc1   ; treinta y dos bytes por linea, y ocho puntos por columna
	srl c		;8bc3   ; treinta y dos bytes por linea, y ocho puntos por columna
	srl c		;8bc5   ; treinta y dos bytes por linea, y ocho puntos por columna
	add hl,bc			;8bc7
	ld de,0b800h		;8bc8
	add hl,de			;8bcb
	ret			;8bcc   ; fin de linea_del_bufer
pinta_las_piezas:		; Pinta las piezas
	ld ix,(08dedh)		;8bcd
	ld de,00014h		;8bd1
pinta_las_piezas_1:
	exx			;8bd4   ; cambia al otro juego de registros
	push ix		;8bd5   ; IX pasa a HL
	pop hl			;8bd7   ; y ya esta en HL
	ld de,0000ch		;8bd8
	add hl,de			;8bdb
	ld a,(ix+001h)		;8bdc
	and 007h		;8bdf
	ld e,a			;8be1
	ld d,000h		;8be2
	add hl,de			;8be4
	call lee_la_palabra		;8be5   ; HL = lo que hay en HL
	ld e,(ix+00ah)		;8be8
	ld d,(ix+00bh)		;8beb
	add hl,de			;8bee
	ld e,(ix+004h)		;8bef
	ld d,(ix+005h)		;8bf2
	call pinta_con_mascara		;8bf5   ; con la pila, que va mas deprisa
	exx			;8bf8   ; vuelve a los de antes
	add ix,de		;8bf9   ; IX + DE
	djnz pinta_las_piezas_1		;8bfb   ; repite desde 0x8BD4, B vueltas
	ret			;8bfd   ; fin de pinta_las_piezas
lee_la_palabra:		; HL = lo que hay en HL
	ld a,(hl)			;8bfe   ; lee el byte que toca
	inc hl			;8bff   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;8c00
	ld l,a			;8c01
	ret			;8c02   ; fin de lee_la_palabra
pinta_con_mascara:		; Con la pila, que va mas deprisa
	ld (08df1h),sp		;8c03
	di			;8c07   ; sin interrupciones: va a usar la pila o el VDP
	ld b,(hl)			;8c08
	inc hl			;8c09   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;8c0a
	ld a,020h		;8c0b
	sub (hl)			;8c0d
	ld (08c2ah),a		;8c0e   ; lo escribe dentro de la instruccion de 0x8C29
	ld a,c			;8c11
	inc hl			;8c12   ; HL al byte siguiente, para la proxima
	ld (08c1eh),a		;8c13   ; lo escribe dentro de la instruccion de 0x8C1D
	ld sp,hl			;8c16
	ex de,hl			;8c17   ; HL pasa a DE, y al reves
pinta_con_mascara_1:
	ld a,h			;8c18
	cp 0ddh		;8c19
	jr nc,pinta_con_mascara_3		;8c1b   ; no: adelante, a 0x8C2F
	ld c,000h		;8c1d   ; el numero se escribe aqui desde 0x8C13
pinta_con_mascara_2:
	ld a,(hl)			;8c1f   ; lee el byte que toca
	pop de			;8c20   ; saca DE, que se guardo antes de llegar aqui
	and e			;8c21
	or d			;8c22
	ld (hl),a			;8c23   ; lo guarda donde apunta HL
	inc l			;8c24
	dec c			;8c25
	jp nz,pinta_con_mascara_2		;8c26   ; no: atras, a 0x8C1F
	ld de,00000h		;8c29   ; el numero se escribe aqui desde 0x8C0E
	add hl,de			;8c2c
	djnz pinta_con_mascara_1		;8c2d   ; repite desde 0x8C18, B vueltas
pinta_con_mascara_3:
	ld sp,(08df1h)		;8c2f
	ei			;8c33   ; vuelven las interrupciones, y con ellas la musica
	ret			;8c34   ; fin de pinta_con_mascara
sube_la_imagen:		; Del bufer a la VRAM
	ld de,0bd00h		;8c35
	ld hl,00000h		;8c38
	call sube_la_imagen_1		;8c3b   ; adelante, a 0x8C4D: 32 vueltas
	ld de,0c500h		;8c3e
	ld hl,00800h		;8c41
	call sube_la_imagen_1		;8c44   ; adelante, a 0x8C4D: 32 vueltas
	ld de,0cd00h		;8c47
	ld hl,01000h		;8c4a
sube_la_imagen_1:
	ld b,020h		;8c4d   ; 32 vueltas
sube_la_imagen_2:
	call apunta_para_escribir		;8c4f   ; HL, la direccion de la VRAM
	push hl			;8c52   ; guarda HL: hace falta para otra cosa (a la VRAM)
	push de			;8c53   ; guarda DE: hace falta para otra cosa (a la VRAM)
	ld c,040h		;8c54
sube_la_imagen_3:
	ld a,(de)			;8c56   ; lee el byte que toca: a la VRAM
	out (098h),a		;8c57   ; a la VRAM
	ld a,e			;8c59
	add a,020h		;8c5a
	ld e,a			;8c5c
	ld a,000h		;8c5d
	adc a,d			;8c5f
	ld d,a			;8c60
	dec c			;8c61
	jp nz,sube_la_imagen_3		;8c62   ; no: atras, a 0x8C56: a la VRAM
	pop de			;8c65   ; DE otra vez, como en 0x8C53
	inc e			;8c66
	pop hl			;8c67   ; HL otra vez, como en 0x8C52
	ld a,l			;8c68
	add a,040h		;8c69
	ld l,a			;8c6b
	ld a,000h		;8c6c
	adc a,h			;8c6e
	ld h,a			;8c6f
	djnz sube_la_imagen_2		;8c70   ; repite desde 0x8C4F, 32 vueltas: HL, la direccion de la VRAM
	ret			;8c72   ; fin de sube_la_imagen
borra_el_bufer:		; Borra el bufer
	di			;8c73   ; sin interrupciones mientras: 96 vueltas
	ld (08df1h),sp		;8c74
	ld sp,0d500h		;8c78
	ld de,00000h		;8c7b
	ld b,060h		;8c7e   ; 96 vueltas
borra_el_bufer_1:
	push de			;8c80   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c81   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c82   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c83   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c84   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c85   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c86   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c87   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c88   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c89   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c8a   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c8b   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c8c   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c8d   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c8e   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c8f   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c90   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c91   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c92   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c93   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c94   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c95   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c96   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c97   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c98   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c99   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c9a   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c9b   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c9c   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c9d   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c9e   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8c9f   ; guarda DE: se saca mas adelante, en otra parte
	djnz borra_el_bufer_1		;8ca0   ; repite desde 0x8C80, 96 vueltas
	ld sp,(08df1h)		;8ca2
	ei			;8ca6   ; vuelven las interrupciones, y con ellas la musica
	ret			;8ca7   ; fin de borra_el_bufer

; ----------------------------------------------------------------------
; DATOS piezas_del_logotipo: Ocho fichas de veinte bytes
;   0x8ca8..0x8d48  (160 bytes)
DATA_piezas_del_logotipo:
	defb 06fh,064h,020h,007h,000h,000h,000h,000h,0f3h,08dh,043h,0a4h,000h,000h,0c2h,001h	; 8ca8  od .......C.....
	defb 0c4h,003h,0c6h,005h,06fh,064h,020h,007h,000h,000h,000h,000h,020h,08eh,043h,0a4h	; 8cb8  ....od ..... .C.
	defb 000h,000h,0c2h,001h,0c4h,003h,0c6h,005h,06fh,064h,020h,007h,000h,000h,000h,000h	; 8cc8  ........od .....
	defb 04dh,08eh,043h,0a4h,000h,000h,0c2h,001h,0c4h,003h,0c6h,005h,06fh,064h,020h,007h	; 8cd8  M.C.........od .
	defb 000h,000h,000h,000h,07ah,08eh,043h,0a4h,000h,000h,0c2h,001h,0c4h,003h,0c6h,005h	; 8ce8  ....z.C.........
	defb 0e7h,028h,028h,00eh,000h,000h,000h,000h,0a7h,08eh,0d5h,090h,000h,000h,000h,000h	; 8cf8  .((.............
	defb 000h,000h,000h,000h,000h,028h,028h,00eh,000h,000h,000h,000h,0bch,08eh,037h,095h	; 8d08  .....((.......7.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07fh,0d0h,028h,006h,000h,000h,000h,000h	; 8d18  ..........(.....
	defb 0eeh,08eh,00bh,0ach,000h,000h,0e2h,001h,014h,004h,046h,006h,07fh,000h,028h,005h	; 8d28  ..........F...(.
	defb 000h,000h,000h,000h,0d9h,08eh,083h,0b4h,000h,000h,092h,001h,074h,003h,056h,005h	; 8d38  ............t.V.

; ======================================================================
; CODIGO 0x8d48..0x8d84  (60 bytes)
; ======================================================================


apunta_para_escribir:		; HL, la direccion de la VRAM
	push af			;8d48   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	in a,(099h)		;8d49   ; al VDP
	ld a,l			;8d4b
	out (099h),a		;8d4c   ; al VDP
	ld a,h			;8d4e
	and 07fh		;8d4f
	or 040h		;8d51
	out (099h),a		;8d53   ; al VDP
	pop af			;8d55   ; A y banderas otra vez, como en 0x8D48
	nop			;8d56
	nop			;8d57
	nop			;8d58
	nop			;8d59
	nop			;8d5a
	nop			;8d5b
	nop			;8d5c
	nop			;8d5d
	nop			;8d5e
	ret			;8d5f   ; fin de apunta_para_escribir
prepara_la_pantalla:		; Registros, puntos, casillas y colores
	call pon_los_registros		;8d60   ; los ocho del VDP
	call borra_los_puntos		;8d63   ; A cero
	call casillas_en_orden		;8d66   ; por columnas dentro de cada tercio
	ld b,051h		;8d69
	call llena_los_colores		;8d6b   ; con el valor B
	jp enciende_la_pantalla		;8d6e   ; registro 1
pon_los_registros:		; Los ocho del VDP
	ld c,099h		;8d71
	ld hl,08d84h		;8d73   ; del 7 al 0
	ld b,008h		;8d76
pon_los_registros_1:
	outi		;8d78
	ld a,b			;8d7a
	or 080h		;8d7b
	out (c),a		;8d7d
	and 07fh		;8d7f
	jr nz,pon_los_registros_1		;8d81   ; no: atras, a 0x8D78
	ret			;8d83   ; fin de pon_los_registros

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Del 7 al 0
;   0x8d84..0x8d8c  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 8d84  ..6.....

; ======================================================================
; CODIGO 0x8d8c..0x8dea  (94 bytes)
; ======================================================================


borra_los_puntos:		; A cero
	ld hl,00000h		;8d8c
	ld de,04000h		;8d8f
	ld b,000h		;8d92   ; 0 vueltas
	jr llena_de_un_valor		;8d94   ; DE veces B, desde HL
llena_los_colores:		; Con el valor B
	ld hl,02000h		;8d96
	ld de,01800h		;8d99
llena_de_un_valor:		; DE veces B, desde HL
	call apunta_para_escribir		;8d9c   ; HL, la direccion de la VRAM
	ld c,098h		;8d9f
llena_de_un_valor_1:
	out (c),b		;8da1
	dec de			;8da3   ; DE, una vuelta menos
	ld a,d			;8da4   ; queda algo en DE?
	or e			;8da5   ; cero si los dos bytes de DE lo son
	jr nz,llena_de_un_valor_1		;8da6   ; no: atras, a 0x8DA1
casillas_en_orden:		; Por columnas dentro de cada tercio
	ld hl,01800h		;8da8
	call apunta_para_escribir		;8dab   ; HL, la direccion de la VRAM
	ld c,098h		;8dae
	ld b,003h		;8db0   ; 3 vueltas
casillas_en_orden_1:
	xor a			;8db2   ; A a cero, y sin acarreo
casillas_en_orden_2:
	out (c),a		;8db3
	add a,008h		;8db5
	jr nc,casillas_en_orden_2		;8db7   ; no: atras, a 0x8DB3
	inc a			;8db9
	cp 008h		;8dba
	jr nz,casillas_en_orden_2		;8dbc   ; no: atras, a 0x8DB3
	djnz casillas_en_orden_1		;8dbe   ; repite desde 0x8DB2, 3 vueltas
	ret			;8dc0   ; fin de casillas_en_orden
enciende_la_pantalla:		; Registro 1
	ld c,099h		;8dc1
	ld b,0e2h		;8dc3
	out (c),b		;8dc5
	ld b,081h		;8dc7
	out (c),b		;8dc9
	ret			;8dcb   ; fin de enciende_la_pantalla
suelto_8DCC:		; Nadie lo llama
	ld hl,04000h		;8dcc
	ld de,04001h		;8dcf
	ld bc,01800h		;8dd2
	ld (hl),l			;8dd5
	ldir		;8dd6   ; copia BC bytes de HL a DE
	ld (hl),a			;8dd8   ; lo guarda donde apunta HL
	ld bc,002ffh		;8dd9
	ldir		;8ddc   ; copia BC bytes de HL a DE
	ret			;8dde   ; fin de suelto_8DCC
pon_la_interrupcion:		; HL, en 0x0038
	di			;8ddf   ; sin interrupciones: va a usar la pila o el VDP
	ld a,0c3h		;8de0
	ld (00038h),a		;8de2
	ld (00039h),hl		;8de5
	ei			;8de8   ; vuelven las interrupciones, y con ellas la musica
	ret			;8de9   ; fin de pon_la_interrupcion

; ----------------------------------------------------------------------
; DATOS estado_de_la_presentacion: Estado de la presentacion
;   0x8dea..0x8df3  (9 bytes)
DATA_estado_de_la_presentacion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8dea  .........

; ----------------------------------------------------------------------
; DATOS dibujos_del_logotipo: Y las listas de como se mueve cada pieza
;   0x8df3..0xa443  (5712 bytes)
DATA_dibujos_del_logotipo:
	defb 000h,000h,000h,000h,004h,084h,004h,084h,004h,084h,004h,084h,004h,084h,004h,084h	; 8df3  ................
	defb 004h,084h,004h,084h,004h,084h,004h,084h,004h,084h,004h,084h,004h,084h,004h,084h	; 8e03  ................
	defb 004h,084h,004h,084h,004h,084h,004h,084h,004h,084h,004h,084h,0ffh,000h,000h,000h	; 8e13  ................
	defb 000h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 8e23  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 8e33  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,0ffh,000h,000h,000h,000h,084h,084h	; 8e43  ................
	defb 084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h	; 8e53  ................
	defb 084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h	; 8e63  ................
	defb 084h,084h,084h,084h,084h,084h,0ffh,000h,000h,000h,000h,084h,004h,084h,004h,084h	; 8e73  ................
	defb 004h,084h,004h,084h,004h,084h,004h,084h,004h,084h,004h,084h,004h,084h,004h,084h	; 8e83  ................
	defb 004h,084h,004h,084h,004h,084h,004h,084h,004h,084h,004h,084h,004h,084h,004h,084h	; 8e93  ................
	defb 004h,084h,004h,0ffh,088h,000h,088h,000h,088h,000h,088h,000h,088h,000h,088h,000h	; 8ea3  ................
	defb 088h,000h,088h,000h,088h,000h,088h,000h,0ffh,008h,000h,008h,000h,008h,000h,008h	; 8eb3  ................
	defb 000h,008h,000h,008h,000h,008h,000h,008h,000h,008h,000h,008h,000h,008h,000h,008h	; 8ec3  ................
	defb 000h,008h,000h,007h,000h,0ffh,000h,008h,000h,008h,000h,008h,000h,008h,000h,008h	; 8ed3  ................
	defb 000h,008h,000h,008h,000h,008h,000h,008h,000h,086h,0ffh,000h,088h,000h,088h,000h	; 8ee3  ................
	defb 088h,000h,088h,000h,088h,000h,088h,000h,088h,000h,088h,000h,088h,000h,088h,000h	; 8ef3  ................
	defb 088h,000h,088h,000h,088h,000h,008h,000h,008h,000h,008h,000h,008h,000h,006h,0ffh	; 8f03  ................
	defb 020h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h	; 8f13   ...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,087h	; 8f23  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,003h,0ffh,0ffh	; 8f33  ................
	defb 0ffh,0ffh,0ffh,000h,078h,000h,000h,000h,000h,000h,0ffh,003h,0ffh,0ffh,0ffh,0ffh	; 8f43  ....x...........
	defb 0ffh,000h,078h,000h,000h,000h,000h,000h,0feh,007h,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 8f53  ..x.............
	defb 0f0h,000h,000h,000h,000h,000h,0e0h,000h,001h,0ffh,0ffh,0ffh,0ffh,000h,0f0h,000h	; 8f63  ................
	defb 000h,000h,000h,000h,0c0h,000h,000h,0ffh,0ffh,0ffh,0ffh,01fh,0ffh,0feh,000h,000h	; 8f73  ................
	defb 000h,000h,0c0h,000h,000h,023h,0f8h,07fh,0ffh,01fh,0feh,01eh,000h,000h,000h,000h	; 8f83  .....#..........
	defb 0e0h,000h,000h,001h,0f0h,03fh,0ffh,000h,0f1h,0e1h,0dch,007h,080h,000h,0fch,000h	; 8f93  .....?..........
	defb 000h,000h,0e0h,01fh,0ffh,001h,0f3h,0f1h,0feh,00fh,0c0h,000h,0fch,000h,000h,000h	; 8fa3  ................
	defb 000h,00fh,0ffh,001h,0e7h,039h,0e7h,01ch,0e0h,000h,0fch,000h,000h,000h,000h,007h	; 8fb3  .....9..........
	defb 0ffh,001h,0efh,03dh,0e7h,0bch,0f0h,000h,0f8h,000h,000h,000h,000h,007h,0ffh,003h	; 8fc3  ...=............
	defb 0efh,03dh,0e7h,0bch,0f0h,000h,0f8h,000h,000h,000h,000h,007h,07fh,003h,0efh,03dh	; 8fd3  .=.............=
	defb 0e7h,0bch,0f0h,000h,0f8h,000h,000h,000h,000h,006h,03fh,003h,0efh,03dh,0e7h,0bch	; 8fe3  ..........?..=..
	defb 0f0h,080h,0f8h,000h,000h,000h,000h,006h,037h,003h,0f7h,039h,0e7h,01ch,0e0h,000h	; 8ff3  ........7..9....
	defb 0fch,000h,000h,000h,0e0h,002h,023h,001h,0f3h,0f3h,0feh,00fh,0c8h,088h,0fch,000h	; 9003  ......#.........
	defb 000h,001h,0f0h,030h,007h,001h,0f9h,0e7h,0dch,007h,084h,080h,0fch,000h,000h,000h	; 9013  ...0............
	defb 000h,018h,00fh,001h,0feh,00fh,080h,000h,002h,0a0h,080h,000h,000h,000h,000h,000h	; 9023  ................
	defb 001h,000h,0ffh,07fh,02fh,06fh,0e1h,040h,000h,000h,000h,000h,000h,000h,000h,07eh	; 9033  ..../o.@.......~
	defb 07eh,0fch,055h,0d2h,06eh,0bah,080h,000h,000h,000h,000h,000h,001h,000h,01eh,0f0h	; 9043  ~.U.n...........
	defb 0abh,042h,081h,040h,0ffh,0e0h,00fh,000h,000h,078h,00fh,000h,000h,000h,000h,000h	; 9053  .B.@.....x......
	defb 002h,0a0h,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,007h,000h,000h,000h,000h,000h,000h,080h	; 9063  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0e2h,023h,000h,000h,000h,000h,000h,008h,088h,0ffh,0ffh	; 9073  ......#.........
	defb 0ffh,0ffh,0ffh,0f6h,037h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 9083  ....7...........
	defb 0ffh,0feh,03fh,000h,000h,000h,000h,000h,000h,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 9093  ..?.............
	defb 03fh,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,03fh,000h	; 90a3  ?.............?.
	defb 000h,000h,000h,000h,000h,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,03fh,000h,000h,000h	; 90b3  ............?...
	defb 000h,000h,000h,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,000h,000h,000h,000h,000h	; 90c3  ................
	defb 000h,000h,028h,00eh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 90d3  ..(.............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 90e3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 90f3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9103  ................
	defb 0c0h,03fh,000h,0ffh,01fh,0e0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9113  .?..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c0h,020h,000h,000h	; 9123  ............. ..
	defb 01fh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9133  . ..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,06fh,000h,0ffh,01fh,0a0h,0ffh,000h	; 9143  .........o......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9153  ................
	defb 0ffh,000h,0ffh,000h,080h,04fh,000h,0ffh,01fh,0a0h,0ffh,000h,0ffh,000h,0ffh,000h	; 9163  .....O..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9173  ................
	defb 080h,05dh,000h,0dfh,01fh,0a0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9183  .]..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,05fh,000h,0ffh	; 9193  ............._..
	defb 01fh,0a0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 91a3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0dbh,000h,0ffh,01fh,0a0h,0ffh,000h	; 91b3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 91c3  ................
	defb 0ffh,000h,0ffh,000h,000h,09fh,000h,0ffh,01fh,020h,0ffh,000h,0ffh,000h,0ffh,000h	; 91d3  ......... ......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 91e3  ................
	defb 000h,0b2h,000h,0ffh,01fh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 91f3  .....`..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0bdh,000h,0ffh	; 9203  ................
	defb 03fh,040h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9213  ?@..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,001h,000h,0bfh,000h,0ffh,03fh,040h,0ffh,000h	; 9223  ............?@..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9233  ................
	defb 0ffh,000h,0feh,001h,000h,03fh,000h,0feh,03fh,040h,0ffh,000h,0ffh,000h,0ffh,000h	; 9243  .....?..?@......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,001h	; 9253  ................
	defb 000h,07fh,000h,0feh,03fh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9263  ....?...........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,001h,000h,07fh,000h,0feh	; 9273  ................
	defb 07fh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9283  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fch,003h,000h,07fh,000h,0feh,07fh,080h,0ffh,000h	; 9293  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 92a3  ................
	defb 0ffh,000h,0fch,002h,000h,07fh,000h,07ch,07fh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 92b3  .......|........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e0h,01fh,000h,0feh	; 92c3  ................
	defb 000h,0feh,000h,0fdh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,001h,0feh,0ffh,000h	; 92d3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e0h,010h,000h,000h,000h,0ffh,000h,0ech	; 92e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,0ffh,000h,0ffh,000h,0ffh,000h	; 92f3  ................
	defb 0ffh,000h,0ffh,000h,0c0h,037h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9303  .....7..........
	defb 000h,0ffh,000h,0ffh,001h,0fah,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9313  ................
	defb 0c0h,027h,000h,0fdh,000h,0f7h,000h,0bfh,000h,0f7h,000h,0ffh,000h,0efh,000h,0ffh	; 9323  .'..............
	defb 001h,0fah,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c0h,02fh,000h,0f6h	; 9333  ............./..
	defb 000h,0dfh,000h,0efh,000h,0ffh,000h,0ffh,000h,0beh,000h,0fdh,001h,0eah,0ffh,000h	; 9343  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,06fh,000h,0ffh,000h,0ffh,000h,0d7h	; 9353  .........o......
	defb 000h,0dfh,000h,0ffh,000h,0ffh,000h,07fh,001h,0fah,0ffh,000h,0ffh,000h,0ffh,000h	; 9363  ................
	defb 0ffh,000h,0ffh,000h,080h,04fh,000h,0fbh,000h,0ffh,000h,0ffh,000h,07fh,000h,0c0h	; 9373  .....O..........
	defb 000h,007h,000h,0fbh,001h,0f2h,0ffh,000h,0f8h,007h,001h,0feh,0ffh,000h,0ffh,000h	; 9383  ................
	defb 080h,05fh,000h,0ffh,000h,0efh,000h,0f7h,000h,0fch,000h,000h,000h,000h,000h,0f7h	; 9393  ._..............
	defb 000h,0b7h,000h,0ffh,000h,0fch,000h,003h,01fh,0e0h,0ffh,000h,080h,05fh,000h,0ffh	; 93a3  ............._..
	defb 000h,077h,000h,0ffh,000h,0c0h,000h,000h,000h,000h,000h,01fh,000h,0f0h,000h,000h	; 93b3  .w..............
	defb 000h,031h,000h,0f8h,007h,038h,0ffh,000h,080h,040h,000h,003h,000h,0ffh,000h,0e8h	; 93c3  .1...8...@......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,000h,0ffh,000h,0a7h,000h,0dfh	; 93d3  ................
	defb 003h,08ch,0ffh,000h,080h,07fh,000h,0fah,000h,0beh,000h,0fbh,000h,080h,000h,000h	; 93e3  ................
	defb 000h,000h,000h,00fh,000h,0fbh,000h,0ffh,000h,08fh,000h,0ffh,001h,0e6h,0ffh,000h	; 93f3  ................
	defb 0ffh,000h,0f0h,00bh,000h,07bh,000h,0f3h,000h,000h,000h,000h,000h,000h,000h,006h	; 9403  .....{..........
	defb 000h,00bh,000h,0ffh,000h,09bh,000h,0ffh,000h,0f3h,0ffh,000h,0ffh,000h,0f0h,00bh	; 9413  ................
	defb 000h,0f7h,000h,0f6h,000h,000h,000h,000h,000h,000h,000h,003h,000h,00bh,000h,0fdh	; 9423  ................
	defb 000h,0b5h,000h,0efh,000h,0f9h,07fh,080h,0ffh,000h,0f0h,00bh,000h,0dfh,000h,0f4h	; 9433  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,01bh,000h,0f7h,000h,0ffh,000h,0ffh	; 9443  ................
	defb 000h,0fch,07fh,080h,0ffh,000h,0e0h,01bh,000h,0ffh,000h,0f0h,000h,000h,000h,000h	; 9453  ................
	defb 000h,000h,000h,001h,000h,093h,000h,0ffh,000h,07dh,000h,0ffh,000h,0feh,03fh,0c0h	; 9463  .........}....?.
	defb 0ffh,000h,0e0h,013h,000h,0dfh,000h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; 9473  ................
	defb 000h,097h,000h,0f7h,000h,0ffh,000h,0ffh,000h,0feh,01fh,040h,0ffh,000h,0e0h,017h	; 9483  ...........@....
	defb 000h,0f7h,000h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0d7h,000h,0ffh	; 9493  ................
	defb 000h,0f8h,000h,03fh,000h,0feh,01fh,040h,0ffh,000h,0e0h,017h,000h,0ffh,000h,0e0h	; 94a3  ...?...@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,057h,000h,0ffh,000h,0f3h,000h,09fh	; 94b3  .........W......
	defb 000h,0ebh,0ffh,040h,0ffh,000h,0c0h,036h,000h,0efh,000h,0e0h,000h,000h,000h,000h	; 94c3  ...@...6........
	defb 000h,000h,000h,000h,000h,077h,000h,0f7h,001h,0e6h,000h,0dfh,000h,0bfh,0ffh,060h	; 94d3  .....w.........`
	defb 0ffh,000h,0c0h,027h,000h,0ffh,000h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; 94e3  ...'............
	defb 000h,027h,000h,0f6h,003h,0ech,080h,04fh,000h,0ffh,0ffh,020h,0ffh,000h,0c0h,02fh	; 94f3  .'.....O... .../
	defb 000h,0ffh,000h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02fh,000h,0efh	; 9503  ............./..
	defb 007h,0c8h,080h,06fh,000h,0f7h,07fh,0a0h,0ffh,000h,0c0h,02fh,000h,0bfh,000h,0c0h	; 9513  ...o......./....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,0feh,007h,0d8h,0c0h,02fh	; 9523  .............../
	defb 000h,0bfh,07fh,0a0h,028h,00eh,0ffh,000h,0c0h,02fh,000h,0ffh,000h,040h,000h,000h	; 9533  ....(..../...@..
	defb 000h,000h,000h,000h,000h,000h,000h,00fh,000h,0bfh,00fh,090h,0c0h,02fh,000h,0f7h	; 9543  ............./..
	defb 07fh,0a0h,0ffh,000h,080h,06fh,000h,0fbh,000h,0c0h,000h,000h,000h,000h,000h,000h	; 9553  .....o..........
	defb 000h,000h,000h,00fh,000h,0fdh,00fh,0b0h,0c0h,02fh,000h,0deh,07fh,0a0h,0ffh,000h	; 9563  ........./......
	defb 080h,04fh,000h,0f7h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01eh	; 9573  .O..............
	defb 000h,0ffh,00fh,0b0h,080h,06bh,000h,0bfh,07fh,0a0h,0ffh,000h,080h,05fh,000h,0dfh	; 9583  .....k......._..
	defb 000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,000h,0f7h,00fh,090h	; 9593  ................
	defb 080h,04fh,000h,0efh,07fh,0a0h,0ffh,000h,080h,05fh,000h,0ffh,000h,080h,000h,000h	; 95a3  .O......._......
	defb 000h,000h,000h,000h,000h,000h,000h,01fh,000h,0efh,00fh,0d0h,000h,0dfh,000h,0ffh	; 95b3  ................
	defb 07fh,0a0h,0ffh,000h,080h,05fh,000h,0feh,000h,0c0h,000h,000h,000h,000h,000h,000h	; 95c3  ....._..........
	defb 000h,000h,000h,01fh,000h,0ffh,007h,0d8h,000h,09fh,000h,0ffh,07fh,0a0h,0ffh,000h	; 95d3  ................
	defb 080h,05eh,000h,0bfh,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01dh	; 95e3  .^...@..........
	defb 000h,0ffh,006h,0c9h,000h,0bfh,000h,0ffh,0ffh,020h,0ffh,000h,080h,05fh,000h,0ffh	; 95f3  ......... ..._..
	defb 000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03eh,000h,0efh,000h,0efh	; 9603  ...........>....
	defb 000h,03eh,000h,0ffh,0ffh,060h,0ffh,000h,080h,05fh,000h,0ffh,000h,0e0h,000h,000h	; 9613  .>...`..._......
	defb 000h,000h,000h,000h,000h,000h,000h,03fh,000h,0ffh,000h,0e6h,000h,07fh,000h,07fh	; 9623  .......?........
	defb 01fh,040h,0ffh,000h,080h,05eh,000h,0bfh,000h,0e0h,000h,000h,000h,000h,000h,000h	; 9633  .@...^..........
	defb 000h,000h,000h,07fh,000h,0feh,000h,0f0h,000h,0efh,000h,0feh,01fh,040h,0ffh,000h	; 9643  .............@..
	defb 080h,05fh,000h,0ffh,000h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07eh	; 9653  ._.............~
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,03fh,0c0h,0ffh,000h,080h,05eh,000h,0ffh	; 9663  ........?....^..
	defb 000h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh	; 9673  ................
	defb 000h,0fbh,000h,0fch,07fh,080h,0ffh,000h,080h,04fh,000h,0ffh,000h,0f0h,000h,000h	; 9683  .........O......
	defb 000h,000h,000h,000h,000h,000h,000h,0efh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f9h	; 9693  ................
	defb 07fh,080h,0ffh,000h,080h,04fh,000h,0ffh,000h,0f8h,000h,000h,000h,000h,000h,000h	; 96a3  .....O..........
	defb 000h,001h,000h,0fdh,000h,0ffh,000h,0fdh,000h,0b7h,000h,0fbh,0ffh,000h,0ffh,000h	; 96b3  ................
	defb 080h,06fh,000h,0ffh,000h,0f8h,000h,000h,000h,000h,000h,000h,000h,003h,000h,0f7h	; 96c3  .o..............
	defb 000h,0fdh,000h,0ffh,000h,0ffh,001h,0f2h,0ffh,000h,0ffh,000h,0c0h,02fh,000h,0ffh	; 96d3  ............./..
	defb 000h,0fch,000h,000h,000h,000h,000h,000h,000h,002h,000h,0ffh,000h,0f9h,000h,0d9h	; 96e3  ................
	defb 000h,0ffh,001h,0e6h,0ffh,000h,0ffh,000h,0c0h,027h,000h,0ffh,000h,076h,000h,000h	; 96f3  .........'...v..
	defb 000h,000h,000h,000h,000h,007h,000h,0ffh,000h,0f8h,000h,0feh,000h,0bfh,003h,08ch	; 9703  ................
	defb 0ffh,000h,0ffh,000h,0c0h,037h,000h,07fh,000h,0ffh,000h,000h,000h,000h,000h,000h	; 9713  .....7..........
	defb 000h,00fh,000h,0ffh,000h,0fah,000h,07dh,000h,0ffh,007h,038h,0ffh,000h,0ffh,000h	; 9723  .......}...8....
	defb 0e0h,015h,000h,0efh,000h,0ddh,000h,0c0h,000h,000h,000h,000h,000h,03dh,000h,07fh	; 9733  .............=..
	defb 000h,0f3h,000h,01fh,000h,0fch,01fh,060h,0ffh,000h,0ffh,000h,0e0h,013h,000h,0ffh	; 9743  .......`........
	defb 000h,0ffh,000h,0e0h,000h,000h,000h,000h,000h,07fh,000h,0ffh,000h,0f7h,000h,0c7h	; 9753  ................
	defb 000h,0c1h,03fh,0c0h,0ffh,000h,0ffh,000h,0e0h,01bh,000h,0dfh,000h,0bbh,000h,0fch	; 9763  ..?.............
	defb 000h,000h,000h,003h,000h,0ffh,000h,0ffh,003h,0e4h,080h,070h,000h,01fh,0ffh,000h	; 9773  ...........p....
	defb 0ffh,000h,0ffh,000h,0f0h,009h,000h,0fdh,000h,0dfh,000h,0b3h,000h,000h,000h,03dh	; 9783  ...............=
	defb 000h,0f7h,000h,0ffh,003h,0cch,0e0h,01fh,00fh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h	; 9793  ................
	defb 0f0h,00dh,000h,0bbh,000h,0ffh,000h,0ffh,000h,03fh,000h,0dfh,000h,0ffh,000h,0ffh	; 97a3  .........?......
	defb 007h,0d8h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,004h,000h,0eeh	; 97b3  ................
	defb 000h,0dbh,000h,0ffh,000h,03fh,000h,07fh,000h,0efh,000h,0efh,00fh,090h,0ffh,000h	; 97c3  .....?..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,006h,000h,07fh,000h,0f7h,000h,0feh	; 97d3  ................
	defb 000h,03dh,000h,0fdh,000h,0bfh,000h,0b9h,00fh,030h,0ffh,000h,0ffh,000h,0ffh,000h	; 97e3  .=.......0......
	defb 0ffh,000h,0ffh,000h,0fch,003h,000h,07dh,000h,0ffh,000h,0fah,000h,06bh,000h,0dfh	; 97f3  .......}.....k..
	defb 000h,0ffh,000h,0dbh,01fh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9803  .....`..........
	defb 0feh,001h,000h,037h,000h,07fh,000h,0eeh,000h,07eh,000h,0ffh,000h,0ffh,000h,0feh	; 9813  ...7.....~......
	defb 03fh,040h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,001h,000h,09fh	; 9823  ?@..............
	defb 000h,0ffh,000h,0feh,000h,07fh,000h,0ffh,000h,0ffh,000h,0fch,03fh,0c0h,0ffh,000h	; 9833  ............?...
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0cdh,000h,067h,000h,0feh	; 9843  .............g..
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0d9h,07fh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 9853  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,080h,067h,000h,0ffh,000h,0fch,000h,076h,000h,0ffh	; 9863  .......g.....v..
	defb 000h,07fh,000h,0e3h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9873  ................
	defb 0ffh,000h,0c0h,031h,000h,0ffh,000h,0fch,000h,0dfh,000h,0ffh,000h,0ffh,001h,0ceh	; 9883  ...1............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e0h,01ch	; 9893  ................
	defb 000h,0ffh,000h,0dch,000h,0ffh,000h,0ffh,000h,0ffh,007h,018h,0ffh,000h,0ffh,000h	; 98a3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,006h,000h,02dh,000h,0f4h	; 98b3  .............-..
	defb 000h,0ffh,000h,0feh,000h,0fch,00fh,070h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 98c3  .......p........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fch,003h,000h,08fh,000h,0cch,000h,0efh,000h,0ffh	; 98d3  ................
	defb 000h,0f1h,03fh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 98e3  ..?.............
	defb 0ffh,000h,0ffh,000h,000h,0e0h,000h,0fch,000h,0f6h,000h,0ffh,000h,087h,0ffh,000h	; 98f3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9903  ................
	defb 0c0h,03eh,000h,000h,000h,0ffh,000h,0f8h,003h,03ch,0ffh,000h,0ffh,000h,0ffh,000h	; 9913  .>.......<......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fch,003h,000h,0feh	; 9923  ................
	defb 000h,000h,000h,003h,01fh,0e0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9933  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fch,003h,000h,0ffh,001h,0feh	; 9943  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9953  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9963  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9973  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9983  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,028h,006h,0ffh,0ffh,0c0h,001h,0ffh,0ffh,000h,000h	; 9993  ......(.........
	defb 03fh,0feh,000h,000h,0ffh,0fch,000h,000h,01fh,0ffh,000h,003h,0e0h,003h,0e0h,000h	; 99a3  ?...............
	defb 0ffh,0e0h,000h,000h,007h,0ffh,000h,01eh,00fh,0f8h,038h,000h,0ffh,080h,000h,000h	; 99b3  ..........8.....
	defb 003h,0ffh,000h,070h,0ffh,0ffh,08ch,000h,0ffh,000h,000h,000h,001h,0ffh,000h,0c7h	; 99c3  ...p............
	defb 0ffh,0ffh,0e6h,000h,0feh,000h,000h,000h,000h,0ffh,001h,09fh,0fbh,07fh,0f3h,000h	; 99d3  ................
	defb 0fch,000h,000h,000h,000h,07fh,003h,037h,0efh,0ffh,0f9h,080h,0f8h,000h,000h,000h	; 99e3  .......7........
	defb 000h,07fh,006h,07eh,0feh,0bfh,0fch,080h,0f8h,000h,000h,000h,000h,03fh,004h,0efh	; 99f3  ...~.........?..
	defb 0ffh,0ffh,0feh,0c0h,0f0h,000h,000h,000h,000h,03fh,00dh,0fdh,0ffh,0ffh,07eh,040h	; 9a03  .........?....~@
	defb 0f0h,000h,000h,000h,000h,01fh,019h,0f6h,0feh,03eh,0ffh,060h,0f0h,000h,000h,000h	; 9a13  .........>.`....
	defb 000h,01fh,013h,0ffh,0fch,09fh,0ffh,020h,0f0h,000h,000h,000h,000h,01fh,013h,0ffh	; 9a23  ....... ........
	defb 0f9h,0deh,0fbh,0a0h,0f0h,000h,000h,080h,000h,01fh,033h,0ffh,0f3h,04fh,0f7h,0a0h	; 9a33  ..........3..O..
	defb 0f0h,000h,001h,080h,000h,01fh,023h,0bfh,0f6h,06fh,0feh,0a0h,0f0h,000h,003h,0c0h	; 9a43  ......#..o......
	defb 000h,01fh,026h,0fbh,0e4h,02dh,0dfh,0a0h,0f0h,000h,003h,0c0h,000h,01fh,027h,0ffh	; 9a53  ..&..-........'.
	defb 0ech,02eh,0bfh,0a0h,0f0h,000h,007h,080h,000h,01fh,025h,0ffh,0c8h,06fh,0feh,0a0h	; 9a63  ..........%..o..
	defb 0f0h,000h,007h,080h,000h,01fh,027h,0ffh,0d8h,04fh,0f5h,0a0h,0f0h,000h,007h,000h	; 9a73  ......'..O......
	defb 000h,01fh,027h,0ffh,0d8h,0dfh,0ffh,0a0h,0f0h,000h,007h,000h,000h,01fh,027h,0ffh	; 9a83  ..'...........'.
	defb 0c8h,09fh,0bfh,0a0h,0f0h,000h,006h,000h,000h,01fh,027h,0ffh,0e9h,0bfh,0fbh,020h	; 9a93  ..........'.... 
	defb 0f0h,000h,000h,000h,000h,01fh,033h,0bfh,0efh,03fh,07fh,060h,0f0h,000h,000h,000h	; 9aa3  ......3..?.`....
	defb 000h,03fh,013h,0f7h,0e6h,07fh,0ffh,040h,0f0h,000h,000h,000h,000h,03fh,019h,05fh	; 9ab3  .?.....@.....?._
	defb 070h,0ffh,0feh,040h,0f0h,000h,000h,000h,000h,03fh,00dh,0ffh,0ffh,0ffh,0feh,0c0h	; 9ac3  p..@.....?......
	defb 0f8h,000h,000h,000h,000h,07fh,004h,0feh,0ffh,0ffh,0fch,080h,0f8h,000h,000h,000h	; 9ad3  ................
	defb 000h,07fh,006h,05fh,0ffh,0dfh,0f9h,080h,0fch,000h,000h,000h,000h,0ffh,003h,07dh	; 9ae3  ..._...........}
	defb 0ffh,0ffh,0fbh,000h,0feh,000h,000h,000h,001h,0ffh,001h,03fh,0dfh,0fdh,0f2h,000h	; 9af3  ...........?....
	defb 0feh,000h,000h,000h,001h,0ffh,001h,09fh,0ffh,0dfh,0e6h,000h,0ffh,000h,000h,000h	; 9b03  ................
	defb 003h,0ffh,000h,0cfh,0fdh,07fh,0cch,000h,0ffh,080h,000h,000h,007h,0ffh,000h,063h	; 9b13  ...............c
	defb 0ffh,0ffh,098h,000h,0ffh,0c0h,000h,000h,00fh,0ffh,000h,038h,0f7h,0f4h,030h,000h	; 9b23  ...........8..0.
	defb 0ffh,0f0h,000h,000h,01fh,0ffh,000h,00eh,01fh,041h,0e0h,000h,0ffh,0fch,000h,000h	; 9b33  .........A......
	defb 0ffh,0ffh,000h,003h,0c0h,01fh,000h,000h,0ffh,0ffh,080h,00fh,0ffh,0ffh,000h,000h	; 9b43  ................
	defb 07fh,0f0h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; 9b53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 9b63  ................
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,028h,005h,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 9b73  ........(.......
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh	; 9b83  ................
	defb 080h,03fh,0ffh,000h,000h,07fh,0c0h,000h,0ffh,0f8h,000h,003h,0ffh,000h,007h,0ffh	; 9b93  .?..............
	defb 0fch,000h,0ffh,0c0h,000h,000h,0ffh,000h,03dh,0ffh,0ffh,000h,0ffh,000h,000h,000h	; 9ba3  ........=.......
	defb 07fh,000h,0dfh,07fh,0ffh,080h,0feh,000h,000h,000h,03fh,001h,0ffh,0ffh,0bfh,0c0h	; 9bb3  ..........?.....
	defb 0fch,000h,000h,000h,01fh,003h,0ffh,0fbh,0efh,0e0h,0f8h,000h,000h,000h,00fh,007h	; 9bc3  ................
	defb 0f6h,0ffh,07fh,0f0h,0f0h,000h,000h,000h,00fh,00fh,0dfh,0ffh,0ffh,0f0h,0f0h,000h	; 9bd3  ................
	defb 000h,000h,007h,00fh,0efh,0e3h,0efh,0f8h,0e0h,000h,000h,000h,007h,01fh,0ffh,0c9h	; 9be3  ................
	defb 0ffh,0d8h,0e0h,000h,000h,000h,003h,01fh,0ffh,09dh,0efh,0ech,0e0h,000h,008h,000h	; 9bf3  ................
	defb 003h,01fh,0ffh,034h,0ffh,074h,0e0h,000h,018h,000h,003h,017h,0ffh,066h,0ffh,0f4h	; 9c03  ...4.t.......f..
	defb 0e0h,000h,03ch,000h,003h,01fh,0beh,042h,0ddh,0fch,0c0h,000h,03ch,000h,003h,03fh	; 9c13  ..<....B....<..?
	defb 0feh,0c2h,0f7h,0fch,0c0h,000h,078h,000h,003h,03fh,0fch,086h,0ffh,0f4h,0c0h,000h	; 9c23  ......x..?......
	defb 078h,000h,003h,03fh,0fdh,084h,0feh,0dch,0c0h,000h,070h,000h,003h,03fh,0fdh,08dh	; 9c33  x..?......p..?..
	defb 0ffh,0fch,0c0h,000h,070h,000h,003h,03fh,0fch,089h,0fbh,07ch,0c0h,000h,060h,000h	; 9c43  ....p..?...|..`.
	defb 003h,03fh,0feh,09bh,0ffh,0fch,0c0h,000h,000h,000h,007h,03fh,0feh,0f3h,0f7h,0b8h	; 9c53  .?.........?....
	defb 0e0h,000h,000h,000h,007h,01fh,07eh,067h,0ffh,0f8h,0e0h,000h,000h,000h,007h,01fh	; 9c63  ......~g........
	defb 0f7h,00fh,0ffh,078h,0f0h,000h,000h,000h,00fh,00fh,0ffh,0ffh,0feh,0f0h,0f0h,000h	; 9c73  ...x............
	defb 000h,000h,00fh,00fh,07eh,0ffh,0ffh,0f0h,0f8h,000h,000h,000h,01fh,006h,0ebh,0ffh	; 9c83  ....~...........
	defb 0ffh,0e0h,0fch,000h,000h,000h,03fh,003h,0ffh,0ffh,0ffh,0c0h,0fch,000h,000h,000h	; 9c93  ......?.........
	defb 03fh,003h,0ffh,07fh,0dfh,0c0h,0feh,000h,000h,000h,07fh,001h,07fh,0ffh,0ffh,080h	; 9ca3  ?...............
	defb 0ffh,000h,000h,000h,0ffh,000h,0efh,0bbh,0ffh,000h,0ffh,080h,000h,003h,0ffh,000h	; 9cb3  ................
	defb 07fh,0ffh,0d4h,000h,0ffh,0e0h,000h,007h,0ffh,000h,01dh,07fh,078h,000h,0ffh,0f8h	; 9cc3  ............x...
	defb 000h,01fh,0ffh,000h,007h,0bfh,0e0h,000h,0ffh,0ffh,001h,0ffh,0ffh,000h,000h,0feh	; 9cd3  ................
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 9ce3  ................
	defb 0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	; 9cf3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,010h,008h,000h,000h,000h,000h	; 9d03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d13  ................
	defb 000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d23  ................
	defb 000h,000h,049h,000h,000h,000h,000h,000h,000h,000h,02ah,000h,000h,0a1h,077h,0ffh	; 9d33  ..I.......*...w.
	defb 0eeh,0f7h,015h,000h,000h,000h,000h,000h,000h,000h,02ah,000h,000h,000h,000h,000h	; 9d43  ..........*.....
	defb 024h,0b4h,049h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h	; 9d53  $.I.............
	defb 000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d63  ................
	defb 000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d73  ................
	defb 000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,013h,000h,02bh	; 9d83  ............ ..+
	defb 0dfh,0bbh,083h,0dfh,0f0h,07ah,0ffh,0e6h,03fh,0f8h,0c0h,000h,070h,0fah,00fh,000h	; 9d93  .....z..?...p...
	defb 000h,000h,027h,0ffh,0ffh,0c0h,07fh,000h,0ffh,0ffh,0efh,08fh,083h,080h,000h,01eh	; 9da3  ..'.............
	defb 000h,0f8h,000h,000h,000h,037h,0bfh,077h,0f8h,000h,007h,0ffh,0ffh,0c8h,0e0h,03eh	; 9db3  .....7.w.......>
	defb 000h,000h,003h,0ffh,083h,000h,000h,000h,013h,0fbh,0bfh,066h,000h,07bh,0efh,0ffh	; 9dc3  ...........f.{..
	defb 098h,03fh,0e0h,000h,000h,000h,000h,007h,080h,000h,000h,01bh,077h,0ffh,0feh,07fh	; 9dd3  .?..........w...
	defb 0bfh,0ffh,0ffh,0b0h,000h,000h,000h,000h,000h,000h,004h,080h,000h,000h,009h,0ddh	; 9de3  ................
	defb 0b7h,0feh,07eh,0ffh,0dfh,0dfh,020h,000h,000h,000h,000h,000h,000h,004h,080h,000h	; 9df3  ..~... .........
	defb 000h,00ch,0ffh,0efh,0fch,07bh,0fbh,07fh,072h,060h,000h,000h,000h,000h,000h,001h	; 9e03  .....{..r`......
	defb 0c4h,08eh,000h,000h,006h,0fbh,0ffh,0f4h,0d7h,0bfh,0ffh,0b6h,0c0h,000h,000h,000h	; 9e13  ................
	defb 000h,000h,002h,024h,091h,000h,000h,002h,06eh,0ffh,0dch,0fdh,0ffh,0ffh,0fch,080h	; 9e23  ...$....n.......
	defb 000h,000h,000h,000h,000h,002h,0d4h,0adh,000h,000h,003h,03fh,0ffh,0fch,0ffh,0ffh	; 9e33  ...........?....
	defb 0ffh,0f9h,080h,000h,000h,000h,000h,000h,001h,0ach,0d6h,000h,000h,001h,0dah,0cfh	; 9e43  ................
	defb 0fch,0ffh,0ffh,0ffh,0b3h,000h,000h,000h,000h,000h,000h,000h,0d4h,0ach,000h,000h	; 9e53  ................
	defb 000h,00fh,0ffh,0f8h,0edh,0feh,0ffh,0c0h,000h,000h,000h,000h,020h,0c0h,041h,02ch	; 9e63  ............ .A,
	defb 0d0h,000h,07fh,0ffh,0e3h,0ffh,0f9h,0bfh,0ffh,0ffh,084h,0b7h,0efh,07fh,0efh,0dfh	; 9e73  ................
	defb 03fh,0beh,0f3h,03fh,0c0h,07fh,0ffh,039h,0ffh,0b9h,0ffh,0ffh,0feh,01fh,0ffh,0ffh	; 9e83  ?..?...9........
	defb 0ffh,0ffh,0ffh,0ffh,0feh,007h,080h,020h,000h,000h,00ch,05bh,0e9h,0ffh,0fdh,0f8h	; 9e93  ....... ...[....
	defb 040h,000h,000h,000h,000h,000h,000h,001h,0fbh,03fh,0c0h,000h,000h,007h,01fh,099h	; 9ea3  @........?......
	defb 0dfh,0ffh,0e0h,0bbh,04fh,07fh,0ffh,0c0h,0d0h,0b3h,02eh,02ch,0d0h,000h,000h,000h	; 9eb3  ....O......,....
	defb 001h,0c1h,0f9h,0edh,0ffh,000h,095h,0bdh,0fdh,0ffh,0dfh,0dfh,0b6h,02eh,058h,078h	; 9ec3  ..............Xx
	defb 000h,000h,000h,000h,07ch,001h,0ffh,0f0h,07fh,000h,000h,000h,000h,020h,060h,0c8h	; 9ed3  ....|........ `.
	defb 033h,0ach,0d6h,000h,000h,000h,000h,007h,0fch,000h,007h,0c0h,0ffh,0ffh,0ffh,0ffh	; 9ee3  3...............
	defb 0dfh,09fh,038h,01fh,05ch,0fbh,000h,000h,000h,000h,000h,007h,0ffh,0fch,000h,000h	; 9ef3  ..8.\...........
	defb 000h,000h,000h,000h,000h,000h,002h,024h,091h,000h,000h,000h,000h,000h,000h,000h	; 9f03  .......$........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0c4h,08eh,000h,000h,000h,000h	; 9f13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,080h,000h	; 9f23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f33  ................
	defb 004h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f43  ................
	defb 000h,000h,000h,004h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f53  ................
	defb 000h,000h,000h,000h,000h,000h,004h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f63  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,080h,000h,000h,000h,000h,000h	; 9f73  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,080h,000h,000h	; 9f83  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h	; 9f93  ................
	defb 080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9fa3  ................
	defb 000h,000h,004h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9fb3  ................
	defb 000h,000h,000h,000h,000h,004h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9fc3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,080h,000h,000h,000h,000h,000h,000h	; 9fd3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,000h,000h,030h,017h	; 9fe3  ..............0.
	defb 000h,000h,05fh,0ffh,0e3h,0dfh,0bfh,0ffh,0fch,07eh,0ffh,0ffh,0ffh,0feh,0d3h,0fbh	; 9ff3  .._......~......
	defb 0ffh,0ffh,0f2h,000h,01ch,000h,000h,000h,000h,05eh,0ffh,0f1h,0bah,0ffh,0ffh,0f8h	; a003  .........^......
	defb 0ffh,0ffh,0ffh,0fbh,0fch,099h,07fh,0ffh,07fh,0e6h,000h,036h,000h,000h,000h,000h	; a013  ...........6....
	defb 04fh,0ffh,0f0h,0ffh,0ffh,0ffh,0f0h,0efh,0ffh,0ffh,0ffh,0f9h,08dh,0f7h,0ffh,0ffh	; a023  O...............
	defb 0ech,000h,02ah,000h,000h,000h,000h,04fh,0ffh,0f8h,0ffh,0dfh,0f7h,0f1h,0fdh,0ffh	; a033  ..*....O........
	defb 0fdh,0b7h,0fbh,004h,0ffh,07fh,0f7h,0c8h,000h,02ah,000h,000h,000h,000h,06fh,0ffh	; a043  .........*....o.
	defb 0f8h,05fh,0ffh,0ffh,0e3h,0f7h,0fdh,0ffh,0ffh,0f2h,006h,07fh,0ffh,07fh,098h,000h	; a053  ._..............
	defb 02ah,000h,000h,000h,000h,02fh,0ffh,0fch,03bh,0eeh,0ffh,0c2h,0ffh,0f9h,0d9h,0ffh	; a063  *..../..;.......
	defb 0e6h,003h,03fh,0f5h,0ffh,030h,000h,02ah,000h,000h,000h,000h,027h,0ffh,076h,01fh	; a073  ..?..0.*....'.v.
	defb 0ffh,0f5h,007h,0ffh,0f8h,0feh,0bfh,08ch,001h,08fh,0ffh,0feh,060h,000h,02ah,000h	; a083  ............`.*.
	defb 000h,000h,000h,037h,07fh,0ffh,007h,05fh,0deh,00fh,0ffh,0fah,07dh,0ffh,038h,000h	; a093  ...7..._....}.8.
	defb 0e3h,0dfh,0d0h,0c0h,07ch,02ah,000h,000h,000h,000h,015h,0efh,0ddh,0c1h,0efh,0f8h	; a0a3  ....|*..........
	defb 03dh,07fh,0f3h,01fh,0fch,060h,000h,038h,07dh,007h,080h,046h,02ah,03eh,000h,000h	; a0b3  =....`.8}..F*>..
	defb 000h,013h,0ffh,0ffh,0e0h,03fh,080h,07fh,0ffh,0f7h,0c7h,0c1h,0c0h,000h,00fh,000h	; a0c3  .....?..........
	defb 07ch,000h,05bh,02ah,062h,000h,000h,000h,01bh,0dfh,0bbh,0fch,000h,003h,0ffh,0ffh	; a0d3  |.[*b...........
	defb 0e4h,070h,01fh,000h,000h,001h,0ffh,0c0h,000h,06dh,0aah,0dah,000h,000h,000h,009h	; a0e3  .p.......m......
	defb 0fdh,0dfh,0b3h,000h,03dh,0f7h,0ffh,0cch,01fh,0f0h,000h,000h,000h,000h,000h,000h	; a0f3  ....=...........
	defb 036h,0ebh,0b6h,000h,000h,000h,00dh,0bbh,0ffh,0ffh,03fh,0dfh,0ffh,0ffh,0d8h,000h	; a103  6.........?.....
	defb 000h,000h,000h,000h,000h,000h,000h,01bh,06bh,06ch,000h,000h,000h,004h,0eeh,0dbh	; a113  ........kl......
	defb 0ffh,03fh,07fh,0efh,0efh,090h,000h,000h,000h,000h,000h,000h,000h,000h,00dh,0aah	; a123  .?..............
	defb 0d8h,000h,000h,000h,006h,07fh,0f7h,0feh,03dh,0fdh,0bfh,0b9h,03fh,0ffh,0ffh,0ffh	; a133  ........=...?...
	defb 0ffh,0ffh,09fh,09fh,0e7h,0e6h,0c9h,0b0h,000h,000h,000h,003h,07dh,0ffh,0fah,06bh	; a143  ............}..k
	defb 0dfh,0ffh,0dbh,000h,000h,000h,000h,000h,000h,060h,060h,018h,013h,06bh,060h,000h	; a153  .........``..k`.
	defb 07fh,0ffh,0ffh,037h,07fh,0eeh,07eh,0ffh,0ffh,0feh,02ah,0abh,0bbh,0efh,0ffh,0bfh	; a163  ...7..~...*.....
	defb 09fh,09fh,0e7h,0efh,0beh,0ffh,0e0h,040h,000h,000h,01fh,0ffh,0feh,07fh,0ffh,0ffh	; a173  .......@........
	defb 0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,000h,030h,05fh,0ffh	; a183  .............0_.
	defb 0ffh,0edh,067h,0feh,07fh,0ffh,0ffh,0d9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a193  ..g.............
	defb 0ffh,0ffh,0ffh,0ffh,0d0h,040h,000h,000h,007h,0ffh,0fch,076h,0ffh,07fh,0e0h,000h	; a1a3  .....@.....v....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,000h,030h,07fh,0ffh,0ffh,0f1h	; a1b3  ...........0....
	defb 0ffh,0fch,0dfh,0ffh,0ffh,0c2h,08ah,08ah,0aeh,0f7h,0ffh,03fh,0b0h,0dfh,07dh,0bfh	; a1c3  ...........?..}.
	defb 0beh,0ffh,0e0h,000h,000h,000h,01ch,0ffh,0dch,0ffh,0ffh,0ffh,005h,055h,057h,0dfh	; a1d3  .............UW.
	defb 0ffh,0ffh,001h,0b0h,0d8h,0c5h,0a3h,06bh,060h,000h,000h,000h,000h,006h,02dh,0f4h	; a1e3  .......k`.....-.
	defb 0ffh,0feh,0fch,022h,0abh,0beh,0ffh,0bfh,0deh,07fh,0bfh,0dbh,085h,0a6h,0c9h,0b0h	; a1f3  ..."............
	defb 000h,000h,000h,000h,003h,08fh,0cch,0efh,0ffh,0f0h,055h,0deh,0efh,0dfh,0ffh,0feh	; a203  ..........U.....
	defb 07fh,01fh,09ah,005h,0adh,0aah,0d8h,000h,000h,000h,000h,000h,0e0h,0fch,0f6h,0ffh	; a213  ................
	defb 080h,000h,000h,000h,000h,000h,001h,080h,0e0h,066h,006h,07bh,06bh,06ch,000h,000h	; a223  .........f.{kl..
	defb 000h,000h,000h,03eh,000h,0ffh,0f8h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,07fh,01fh	; a233  ...>...?........
	defb 09ch,003h,0f6h,0ebh,0b6h,000h,000h,000h,000h,000h,003h,0feh,000h,003h,0e0h,000h	; a243  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,02dh,0aah,0dah,000h,000h,000h,000h	; a253  .........-......
	defb 000h,000h,003h,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a263  ................
	defb 023h,02ah,062h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a273  #*b.............
	defb 000h,000h,000h,000h,000h,000h,000h,03eh,02ah,03eh,000h,000h,000h,000h,000h,000h	; a283  .......>*>......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah	; a293  ...............*
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a2a3  ................
	defb 000h,000h,000h,000h,000h,000h,02ah,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a2b3  ......*.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,000h,000h	; a2c3  .............*..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a2d3  ................
	defb 000h,000h,000h,000h,02ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a2e3  ....*...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,000h,000h,000h,000h	; a2f3  ...........*....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a303  ................
	defb 000h,000h,02ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a313  ..*.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,000h,000h,000h,000h,000h,000h	; a323  .........*......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a333  ................
	defb 02ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a343  *...............
	defb 000h,000h,000h,000h,000h,000h,000h,02ah,000h,000h,000h,000h,000h,000h,000h,000h	; a353  .......*........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,000h	; a363  ..............*.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a373  ................
	defb 000h,000h,000h,000h,000h,02ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a383  .....*..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,000h,000h,000h	; a393  ............*...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3a3  ................
	defb 000h,000h,000h,02ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3b3  ...*............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,000h,000h,000h,000h,000h	; a3c3  ..........*.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3d3  ................
	defb 000h,02ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3e3  .*..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,022h,000h,000h,000h,000h,000h,000h,000h	; a3f3  ........".......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch	; a403  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a413  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a423  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a433  ................

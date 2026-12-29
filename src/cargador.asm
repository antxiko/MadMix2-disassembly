; ==========================================================================
; MAD MIX 2 - MSX (Topo Soft) - el que busca la RAM
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c350


; ======================================================================
; CODIGO 0xc350..0xc366  (22 bytes)
; ======================================================================


busca_la_ram_y_sigue:		; Si no hay 64 KB, vuelve al BASIC y lo dice
	ld (0c366h),sp		;c350   ; A cero
	ld sp,busca_la_ram_y_sigue		;c354   ; la rutina: si no hay 64 KB, vuelve al BASIC y lo dice
	call busca_la_ram		;c357   ; en las paginas 0, 1 y 2
	ld a,(0c457h)		;c35a
	and a			;c35d   ; mira si A es cero
	jr z,$+10		;c35e   ; si: adelante, a 0xC368: ram en la pagina 2
	ld sp,(0c366h)		;c360   ; A cero
	ei			;c364   ; vuelven las interrupciones, y con ellas la musica
	ret			;c365   ; fin de busca_la_ram_y_sigue

; ----------------------------------------------------------------------
; DATOS hueco_C366: A cero
;   0xc366..0xc368  (2 bytes)
DATA_hueco_C366:
	defb 000h,000h	; c366

; ======================================================================
; CODIGO 0xc368..0xc453  (235 bytes)
; ======================================================================


busca_la_ram_y_sigue_1:
	call ram_en_la_pagina_2		;c368   ; ram en la pagina 2
	call ram_en_la_pagina_1		;c36b   ; ram en la pagina 1
	call ram_en_la_pagina_0		;c36e   ; ram en la pagina 0
	ld sp,0fffeh		;c371
	ld hl,0c4d1h		;c374
	ld de,00100h		;c377   ; la rutina: el lector, que se ha mudado ahi
	ld bc,00148h		;c37a
	push de			;c37d   ; guarda DE: se saca mas adelante, en otra parte
	ldir		;c37e   ; copia BC bytes de HL a DE en: la rutina
	ret			;c380   ; fin de busca_la_ram_y_sigue
ram_0_de_antes:		; Nadie la llama
	ld hl,0c454h		;c381
	jr ram_en_la_pagina_2_1		;c384   ; adelante, a 0xC39F
ram_1_de_antes:		; Nadie la llama
	ld hl,0c454h		;c386
	jr ram_en_la_pagina_2_2		;c389   ; adelante, a 0xC3A5
ram_2_de_antes:		; Nadie la llama
	ld hl,0c454h		;c38b
	jr ram_en_la_pagina_2_3		;c38e   ; adelante, a 0xC3AB
ram_en_la_pagina_0:		; Ram en la pagina 0
	ld hl,0c456h		;c390
	jr ram_en_la_pagina_2_1		;c393   ; adelante, a 0xC39F
ram_en_la_pagina_1:		; Ram en la pagina 1
	ld hl,0c456h		;c395
	jr ram_en_la_pagina_2_2		;c398   ; adelante, a 0xC3A5
ram_en_la_pagina_2:		; Ram en la pagina 2
	ld hl,0c456h		;c39a
	jr ram_en_la_pagina_2_3		;c39d   ; adelante, a 0xC3AB
ram_en_la_pagina_2_1:
	ld d,003h		;c39f
	ld e,0fch		;c3a1
	jr cambia_de_ranura		;c3a3   ; la secundaria y la primaria, solo los bits de esa pagina
ram_en_la_pagina_2_2:
	ld d,00ch		;c3a5
	ld e,0f3h		;c3a7
	jr cambia_de_ranura		;c3a9   ; la secundaria y la primaria, solo los bits de esa pagina
ram_en_la_pagina_2_3:
	ld d,030h		;c3ab
	ld e,0cfh		;c3ad
cambia_de_ranura:		; La secundaria y la primaria, solo los bits de esa pagina
	di			;c3af   ; sin interrupciones: va a usar la pila o el VDP
	ld a,(hl)			;c3b0   ; lee el byte que toca
	and d			;c3b1
	ld b,a			;c3b2
	ld a,(0ffffh)		;c3b3
	cpl			;c3b6
	and e			;c3b7
	or b			;c3b8
	ld (0ffffh),a		;c3b9
	dec hl			;c3bc
	ld a,(hl)			;c3bd   ; lee el byte que toca
	and d			;c3be
	ld b,a			;c3bf
	in a,(0a8h)		;c3c0   ; las ranuras de las cuatro paginas
	and e			;c3c2
	or b			;c3c3
	out (0a8h),a		;c3c4   ; las ranuras de las cuatro paginas
	ret			;c3c6   ; fin de cambia_de_ranura
busca_la_ram:		; En las paginas 0, 1 y 2
	di			;c3c7   ; sin interrupciones mientras: las que hay
	xor a			;c3c8   ; A a cero, y sin acarreo
	ld (0c457h),a		;c3c9
	ld a,(08000h)		;c3cc
	push af			;c3cf   ; guarda A y banderas mientras llama a guarda_las_ranuras y busca_en_una_pagina
	call guarda_las_ranuras		;c3d0   ; las que hay
	ld hl,00024h		;c3d3
	ld (0c434h),hl		;c3d6   ; lo escribe dentro de la instruccion de 0xC433
	ld hl,04000h		;c3d9
	call busca_en_una_pagina		;c3dc   ; prueba las dieciseis ranuras
	ld hl,08000h		;c3df
	call busca_en_una_pagina		;c3e2   ; prueba las dieciseis ranuras
	ld a,(0c457h)		;c3e5
	and a			;c3e8   ; mira si A es cero
	jp nz,busca_la_ram_1		;c3e9   ; no: adelante, a 0xC406: en que ranura esta la RAM de cada pagina
	ld hl,0c458h		;c3ec   ; lo que se copia a 0xAF00
	ld de,0af00h		;c3ef
	ld bc,00078h		;c3f2
	ldir		;c3f5   ; copia lo que se copia
	ld hl,0af00h		;c3f7
	ld (0c434h),hl		;c3fa   ; lo escribe dentro de la instruccion de 0xC433
	ld hl,00000h		;c3fd
	call busca_en_una_pagina		;c400   ; prueba las dieciseis ranuras
	call guarda_las_nuevas		;c403   ; las de la RAM
busca_la_ram_1:
	ld a,(0c453h)		;c406   ; en que ranura esta la RAM de cada pagina
	out (0a8h),a		;c409   ; las ranuras de las cuatro paginas
	ld a,(0c454h)		;c40b
	ld (0ffffh),a		;c40e
	pop af			;c411   ; A y banderas otra vez, como en 0xC3CF
	ld (08000h),a		;c412
	ret			;c415   ; fin de busca_la_ram
guarda_las_ranuras:		; Las que hay
	ld hl,0c453h		;c416   ; en que ranura esta la RAM de cada pagina
	jr guarda_las_nuevas_1		;c419   ; adelante, a 0xC41E: las ranuras de las cuatro paginas
guarda_las_nuevas:		; Las de la RAM
	ld hl,0c455h		;c41b
guarda_las_nuevas_1:
	in a,(0a8h)		;c41e   ; las ranuras de las cuatro paginas
	ld (hl),a			;c420   ; lo guarda donde apunta HL: las ranuras de las cuatro paginas
	inc hl			;c421   ; HL al byte siguiente, que es el que toca
	ld a,(0ffffh)		;c422
	cpl			;c425
	ld (hl),a			;c426   ; lo guarda donde apunta HL
	ret			;c427   ; fin de guarda_las_nuevas
busca_en_una_pagina:		; Prueba las dieciseis ranuras
	ld a,080h		;c428
	ld c,004h		;c42a
busca_en_una_pagina_1:
	and 083h		;c42c
	ld b,004h		;c42e   ; 4 vueltas
busca_en_una_pagina_2:
	push af			;c430   ; guarda A y banderas mientras llama a la BIOS
	push bc			;c431   ; guarda BC mientras llama a la BIOS
	push hl			;c432   ; guarda HL mientras llama a la BIOS
	call 00024h		;c433   ; BIOS ENASLT - Switches to specified slot and page definitively
	pop hl			;c436   ; HL otra vez, como en 0xC432
	ld a,(hl)			;c437   ; lee el byte que toca
	cpl			;c438
	ld (hl),a			;c439   ; lo guarda donde apunta HL
	ld a,(hl)			;c43a   ; lee el byte que toca
	ld c,a			;c43b
	cpl			;c43c
	ld (hl),a			;c43d   ; lo guarda donde apunta HL
	ld a,(hl)			;c43e   ; lee el byte que toca
	cp c			;c43f
	jr nz,busca_en_una_pagina_3		;c440   ; no: adelante, a 0xC450
	pop bc			;c442   ; BC otra vez, como en 0xC431
	pop af			;c443   ; A y banderas otra vez, como en 0xC430
	add a,004h		;c444
	djnz busca_en_una_pagina_2		;c446   ; repite desde 0xC430, 4 vueltas
	inc a			;c448
	dec c			;c449
	jr nz,busca_en_una_pagina_1		;c44a   ; no: atras, a 0xC42C: 4 vueltas
	ld (0c457h),a		;c44c
	ret			;c44f   ; fin de busca_en_una_pagina
busca_en_una_pagina_3:
	pop bc			;c450   ; saca BC, que se guardo antes de llegar aqui
	pop af			;c451   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;c452   ; fin de busca_en_una_pagina

; ----------------------------------------------------------------------
; DATOS ranuras_encontradas: En que ranura esta la RAM de cada pagina
;   0xc453..0xc458  (5 bytes)
DATA_ranuras_encontradas:
	defb 000h,000h,000h,000h,000h	; c453

; ----------------------------------------------------------------------
; DATOS buscador_mudado: Lo que se copia a 0xAF00: la ENASLT de la BIOS, para
;   poder cambiar la pagina 0
;   0xc458..0xc4d1  (121 bytes)
DATA_buscador_mudado:
	defb 0cdh,020h,0afh,0fah,00dh,0afh,0dbh,0a8h,0a1h,0b0h,0d3h,0a8h,0c9h,0e5h,0cdh,044h	; c458  . .............D
	defb 0afh,04fh,006h,000h,07dh,0a4h,0b2h,021h,0c5h,0fch,009h,077h,0e1h,079h,018h,0e0h	; c468  .O..}..!...w.y..
	defb 0f5h,07ch,007h,007h,0e6h,003h,05fh,03eh,0c0h,007h,007h,01dh,0f2h,029h,0afh,05fh	; c478  .|...._>.....)._
	defb 02fh,04fh,0f1h,0f5h,0e6h,003h,03ch,047h,03eh,0abh,0c6h,055h,010h,0fch,057h,0a3h	; c488  /O....<G>..U..W.
	defb 047h,0f1h,0a7h,0c9h,0f5h,07ah,0e6h,0c0h,04fh,0f1h,0f5h,057h,0dbh,0a8h,047h,0e6h	; c498  G....z..O..W..G.
	defb 03fh,0b1h,0d3h,0a8h,07ah,00fh,00fh,0e6h,003h,057h,03eh,0abh,0c6h,055h,015h,0f2h	; c4a8  ?...z....W>..U..
	defb 05ch,0afh,0a3h,057h,07bh,02fh,067h,03ah,0ffh,0ffh,02fh,06fh,0a4h,0b2h,032h,0ffh	; c4b8  \..W{/g:../o..2.
	defb 0ffh,078h,0d3h,0a8h,0f1h,0e6h,003h,0c9h,000h	; c4c8  .x.......

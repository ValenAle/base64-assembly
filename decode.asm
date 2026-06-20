global main

section .data
    secuenciaImprmibleB db  "+PrT"
    largoSecuenciaB         db      0x04 ; 4d
    TablaConversion         db      "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

section .bss
    secuenciaBinariaB               resb    24

section .text
    main:
        mov rbx, 0   ; recorre secuenciaImprmibleB
	mov r8, 0    ; acumula 24 bits
	mov r12, 0   ; cuenta de 0 a 3

    loop_ImprimibleB:
	cmp bl, byte [largoSecuenciaB]
	jae fin
	mov al, [secuenciaImprmibleB + rbx]
	mov rbp, 0 ; recorre TablaConversion

	loop_tablaConversion:
		mov dl, [TablaConversion + rbp]
		cmp al, dl
		je encontrado

		inc rbp
		cmp rbp, 64
		jl loop_tablaConversion

		jmp sumar_indice

    encontrado:
        movzx r9d, bpl

	cmp r12, 0
	je primer_indice
	cmp r12, 1
	je segundo_indice
	cmp r12, 2
	je tercer_indice
	cmp r12, 3
	je cuarto_indice

    ; agrupar 24 bits
    primer_indice:
	shl r9d, 18
	or r8, r9
	inc r12
	jmp sumar_indice

    segundo_indice:
	shl r9d, 12
	or r8, r9
	inc r12
	jmp sumar_indice

    tercer_indice:
	shl r9d, 6
	or r8, r9
	inc r12
	jmp sumar_indice

    cuarto_indice:
	or r8, r9

	mov r12, 0
	mov r8, 0
	jmp sumar_indice       
	
    sumar_indice:
        inc rbx
	jmp loop_ImprimibleB

    fin:
        ret
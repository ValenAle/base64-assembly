global main

section .data
    secuenciaImprmibleB db  "vhyAHZucgTUuznwTDciGQ8m4TuvUIyjU"
    largoSecuenciaB         db      0x20 ; 32d
    TablaConversion         db      "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

section .bss
    secuenciaBinariaB               resb    24

section .text
    main:
        mov rbx, 0   ; recorre secuenciaImprmibleB
	mov r8, 0    ; acumula 24 bits
	mov r12, 0   ; cuenta de 0 a 3
	mov r13, 0   ; recorre secuenciaBinariaB

    loop_ImprimibleB:
	cmp rbx, [largoSecuenciaB]
	jae fin
	mov al, [secuenciaImprmibleB + rbx]
	mov r15, 0 ; recorre TablaConversion

	loop_tablaConversion:
		mov dl, [TablaConversion + r15]
		cmp al, dl
		je encontrado

		inc r15
		cmp r15, 64
		jl loop_tablaConversion

		jmp sumar_indice

    encontrado:
        xor r9, r9
	mov r9b, r15b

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

	; extraer bytes
	mov r10, r8
	shr r10, 16
	mov [secuenciaBinariaB + r13], r10b

	mov r10, r8
	shr r10, 8
	mov [secuenciaBinariaB + r13 + 1], r10b

	mov r10, r8
	mov [secuenciaBinariaB + r13 + 2], r10b

	add r13, 3

	mov r12, 0
	mov r8, 0
	jmp sumar_indice       
	
    sumar_indice:
        inc rbx
	jmp loop_ImprimibleB

    fin:
        ret
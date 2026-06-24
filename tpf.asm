; Integrantes: Gino Bonansea, Valentina Martel
global	main

section	.data
	secuenciaBinariaA	db	0xC4, 0x94, 0x37, 0x95, 0x63, 0xA2, 0x1D, 0x3C 
						db	0x86, 0xFC, 0x22, 0xA9, 0x3D, 0x7C, 0xA4, 0x51 
						db	0x63, 0x7C, 0x29, 0x04, 0x93, 0xBB, 0x65, 0x18 
	largoSecuenciaA		db	0x18 ; 24d

	secuenciaImprmibleB db	"vhyAHZucgTUuznwTDciGQ8m4TuvUIyjU"
	largoSecuenciaB		db	0x20 ; 32d

	TablaConversion		db	"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	
; Casos de prueba:
; SecuenciaBinariaDePrueba db	0x73, 0x38, 0xE7, 0xF7, 0x34, 0x2C, 0x4F, 0x92
;						   db	0x49, 0x55, 0xE5, 0x9F, 0x8E, 0xF2, 0x75, 0x5A 
;						   db	0xD3, 0xC5, 0x53, 0x65, 0x68, 0x52, 0x78, 0x3F
; SecuenciaImprimibleCodificada	db	"czjn9zQsT5JJVeWfjvJ1WtPFU2VoUng/"

; SecuenciaImprimibleDePrueba db "Qy2A2dhEivizBySXb/09gX+tk/2ExnYb"
; SecuenciaBinariaDecodificada	db	0x43, 0x2D, 0x80, 0xD9, 0xD8, 0x44, 0x8A, 0xF8 
;								db	0xB3, 0x07, 0x24, 0x97, 0x6F, 0xFD, 0x3D, 0x81 
;								db	0x7F, 0xAD, 0x93, 0xFD, 0x84, 0xC6, 0x76, 0x1B
 
; Un codificador/decodificador online se puede encontrar en https://www.rapidtables.com/web/tools/base64-encode.html
	
section	.bss
	secuenciaImprimibleA	resb	32
	secuenciaBinariaB		resb	24
	
section	.text

main:
codificacion:
               ;rax->guarda la agrupacion de 3 bytes(secuencia de 24 bits)
		mov rsi, 0
		mov cl, [largoSecuenciaA]
		mov rdx, 0 ; rdx -> ire copiando en su parte baja el caracter de la tabla correspondiente al numero
		mov rdi, 0

procesarSecuenciaBinaria:
		cmp cl, 0
		je decodificacion

        mov rax, 0
        mov al, [secuenciaBinariaA + rsi]
        shl rax, 8
        mov al, [secuenciaBinariaA + rsi + 1]
        shl rax, 8
        mov al, [secuenciaBinariaA + rsi + 2]

		mov r8, rax ; r8-> primer grupo de 6 bits
		shr r8, 18

		mov r9, rax ; r9-> segundo grupo de 6 bits
		shl r9, 46
		shr r9, 58

		mov r10, rax ; r10-> tercer grupo de 6 bits
		shl r10, 52
		shr r10, 58

		mov r11, rax ; r11-> cuarto grupo de 6 bits
		shl r11, 58
		shr r11, 58

		mov dl, [TablaConversion + r8]
		mov [secuenciaImprimibleA + rdi], dl
		inc rdi

		mov dl, [TablaConversion + r9]
		mov [secuenciaImprimibleA + rdi], dl
		inc rdi
		
		mov dl, [TablaConversion + r10]
		mov [secuenciaImprimibleA + rdi], dl
		inc rdi

		mov dl, [TablaConversion + r11]
		mov [secuenciaImprimibleA + rdi], dl
		inc rdi

		add rsi, 3
		sub cl, 3
		jmp procesarSecuenciaBinaria

decodificacion:
        mov rbx, 0   
	mov r8, 0    
	mov r12, 0   
	mov r13, 0   
    
    ; convertir caracteres
    loop_ImprimibleB:
	cmp rbx, [largoSecuenciaB]
	jae fin
	mov al, [secuenciaImprmibleB + rbx]
	mov r15, 0 

	loop_tablaConversion:
		mov dl, [TablaConversion + r15]
		cmp al, dl
		je encontrado

		inc r15
		cmp r15, 64
		jl loop_tablaConversion

		jmp sumar_indice

    encontrado:
	mov r9, r15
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
	shl r9, 18
	or r8, r9
	inc r12
	jmp sumar_indice

    segundo_indice:
	shl r9, 12
	or r8, r9
	inc r12
	jmp sumar_indice

    tercer_indice:
	shl r9, 6
	or r8, r9
	inc r12
	jmp sumar_indice

    cuarto_indice:
	or r8, r9
	; extraer bytes
	mov r10, r8
	shr r10, 16
	mov [secuenciaBinariaB + r13], r10

	mov r10, r8
	shr r10, 8
	mov [secuenciaBinariaB + r13 + 1], r10

	mov r10, r8
	mov [secuenciaBinariaB + r13 + 2], r10

	add r13, 3
	mov r12, 0
	mov r8, 0
	jmp sumar_indice       
	
    sumar_indice:
        inc rbx
	jmp loop_ImprimibleB


fin:
	ret
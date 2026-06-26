section .data
	string  db "25112048 PRASAD LAXMAN SUTAR M MCA",10
		db "25112030 AMOL SDFSD PATANGRAO M MCA",10
		db "25111020 YASH ASDS GADE F MSC",10,0

section .text
	global main

main:
	xor ecx,ecx
	mov ebx,string

back:
	cmp byte[ebx],' '
	jz next
	inc ebx
	jmp back
next:
	inc ebx
	mov esi,ebx
back1:
	cmp byte[ebx],' '
	jz next1
	inc ebx
	jmp back1
next1:
	mov edx,ebx
	sub edx,esi
	inc ebx
	mov esi,ebx
	mov ecx,esi
back2:
	cmp byte[ebx],' '
	jz next2
	inc ebx
	jmp back2
next2:
        inc ebx
back3:
        cmp byte[ebx],' '
        jz next3
        inc ebx
        jmp back3
next3:
        inc ebx
	cmp byte[ebx],'M'
	jz printn
	ret

printn:
	mov eax,4
	mov ebx,1
	mov ecx,esi
	int 0x80
	
	ret

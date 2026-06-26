section .data
	string db "low level assembly programming",10,0
	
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
back1:
	cmp byte[ebx],' '
	jz next1
	inc ebx
	jmp back1
next1:
	inc ebx
	mov esi,ebx
back2:
	cmp byte[ebx],' '
	jz next2
	inc ebx
	jmp back2
next2:
	mov edx,ebx
	sub edx,esi
	mov eax,4
	mov ebx,1
	mov ecx,esi
	int 0x80
	ret


section .data
	string db "i am praasad",0
	len equ $-string-1
		
section .bss 
	string2 resb len

section .text
	global main
	extern puts
main:
	mov esi,string
	mov edi,string2
	mov ecx,len
	add edi,len-1
	std
lp:
	movsb
	inc esi
	inc esi
	loop lp
	cld
	push string2
	call puts
	add esp,4
	ret

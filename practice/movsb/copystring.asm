section .data
	string db "i am praasad",0
	len equ $-string-1
		
section .bss 
	string2 resd len

section .text
	global main
	extern puts
main:
	mov esi,string
	mov edi,string2
	mov ecx,len
lp:
	movsb
	loop lp
	push string2
	call puts
	add esp,4
	ret

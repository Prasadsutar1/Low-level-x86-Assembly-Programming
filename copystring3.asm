section .data
	Sstring db "this is my string",0
	len equ $-Sstring

section .bss
	Dstring resb len

section .text
	global main
	extern puts
main:
	mov ecx,len
	mov esi,Sstring
	mov edi,Dstring
	rep movsb ;; this copies entire string of length from esi to esi, it automatically increases both esi and edi and repeats until ecx = 0
	
	push Dstring
	call puts
	add esp,4
	ret
	

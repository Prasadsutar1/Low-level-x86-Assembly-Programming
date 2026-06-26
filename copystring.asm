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
lp:
	movsb ;; edi = esi one byte at a time
	loop lp ;;  check ecx jmp if not 0
endp:
	push Dstring
	call puts
	add esp,4
	ret
	

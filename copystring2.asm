section .data
	Sstring db "this",0 
	len equ $-Sstring

section .bss
	Dstring resb len

section .text
	global main
	extern puts
main:
	mov ecx,len
	dec ecx
	dec ecx
	mov esi,Sstring
	mov edi,Dstring
	add esi,ecx
	add edi,ecx
lp:
	std
	movsb
	loop lp
	;;dec ecx
	;;cmp ecx,0
	;;jz endp
	;;jmp lp

endp:
	push Dstring
	call puts
	add esp,4
	ret
	

	section .data
		Sstring db "this is something",0
		len equ $-Sstring-2
	section .bss
		Dstring resb len
	section .text
		global main
	main:
		mov esi,Sstring
		mov edi,Dstring
		mov ecx,len
        add esi,ecx
        add ecx,1
		
	lp:	xor eax,eax
		std
		lodsb
		cld
		stosb
		loop lp
		mov eax,4
		mov ebx,1
		mov ecx,Dstring
		int 0x80
		ret
		
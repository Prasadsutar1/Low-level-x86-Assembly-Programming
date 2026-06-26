section .data
	string db "this is something",10,0
	len equ $-string-2

section .bss
	dstring resb len

section .text
	global main
	extern printf

main:
	mov esi, string
	mov edi, dstring
	add esi,len-1
	mov ecx,len
	
lp:
	xor eax,eax
	std
	lodsb
	cld  
	stosb
	loop lp
	
	mov eax,4
	mov ebx,1
	mov ecx,dstring
	int 0x80
	ret

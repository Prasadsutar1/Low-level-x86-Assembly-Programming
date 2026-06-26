%macro concat 5
	mov esi,%1
	mov edi,%5
	mov ecx,%2
	repnz movsb
	mov esi,%3
	mov ecx,%4
	repnz movsb
%endmacro

section .data
	string1 db "First",0
	len1 equ $-string1-1
	string2 db "Second",0
	len2 equ $-string2-1

section .bss
	string3 resb 100
	

section .text
	global main
	extern puts
main:
	concat string1,len1,string2,len2,string3
	push string3
	call puts 
	add esp,4
	ret

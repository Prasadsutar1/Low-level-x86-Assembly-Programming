%macro concat 5
	mov esi,%1
	mov edi,%5
	mov ecx,%2
	repnz movsb
	mov esi,%3
	mov ecx,%4
	repnz movsb
%endmacro

%macro rstr 3
	mov ecx,%3
	mov esi,%1
	mov edi,%2
	add esi,ecx
	dec esi

%%lp: 	std
	lodsb
	cld 
	stosb
	loop %%lp	
%endmacro

%macro getlength 1
	mov ecx,edi
	mov eax,%1
	sub ecx,eax
%endmacro
	
section .data
	string1 db "First",0
	len1 equ $-string1-1
	string2 db "Second",0
	len2 equ $-string2-1

section .bss
	string3 resb 100
	string4 resb 100

section .text
	global main
	extern puts
main:
	concat string1,len1,string2,len2,string3
	push string3
	call puts 
	add esp,4

	getlength string32
	rstr string3,string4,ecx
	push string4
	call puts
	add esp,4
	
	ret

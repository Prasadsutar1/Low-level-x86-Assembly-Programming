section .data
	char db 'r'
	string db "this is string rrrrr d",0
	len equ $-string-1
section .text
	global main

%macro srchoccstr 3
	mov edi,%1
	mov al,%2
	xor ebx,ebx
	mov ecx,%3
%%lp:
	repnz scasb
	inc ebx
	cmp byte[edi],0
	jnz %%lp
%endmacro

main:	
	mov ecx,len
	srchoccstr string,byte[char],ecx
	mov eax,ebx
	ret

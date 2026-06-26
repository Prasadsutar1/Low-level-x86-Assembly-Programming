%macro max 2
	mov eax,%1
	mov ebx,%2
	cmp eax,ebx
	jg %%mx
	mov eax,ebx
%%mx:
%endmacro

section .text
	global main

main:
	max 4,5
	max 9,4
	ret

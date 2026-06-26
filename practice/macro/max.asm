%macro max 2 
	mov eax,%1
	mov ebx,%2
	cmp eax,ebx
	jg %%skip
	mov eax,ebx
%%skip:
%endmacro


section .data
	a dd 10
	b dd 20
	
section .text
	global main
	
main:
	max [a],[b]
	ret

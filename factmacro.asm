%macro fact 1
	mov ecx,%1
	mov eax,1

%%lp:	xor edx,edx
	mul ecx
	loop %%lp
%endmacro

section .data
	msg db "factorial is %d",10,0

section .text
	global main
	extern printf

main:
	fact 5
	push eax
	push msg
	call printf
	add esp,8
	
	fact 6
	push eax
	push msg
	call printf
	add esp,8
	
	ret

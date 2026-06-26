section .data
	a dd 10 
	b dd 20 
	msg db "value of a is %d",10,0
	msg1 db "value of b is %d",10,0
	msg2 fb "addition of %d and %d is %d",10,0
section .bss
	c resd 1
section .text
	global main
	extern printf

main:
	mov eax,dword[a]
	mov ebx,dword[b]
	pusha
	push eax 
	call printf
	add esp,8 
	popa
	
	pusha
	push ebx
	call printf
	add esp,8
	popa

	
	add eax,ebx
	

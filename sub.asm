section data
	a dd 10; a is variable dd is used because d means double 4 byte
	b dd 20; same b is variable dd is for 4 byte
	msg db "subtraction of %d and %d is %d",10,0 ; msg is variable stores string which is array of char therefore db b means 1 byte
	

section .bss ; all variables which should only be declaraed not initialized are declared here
	c resd 1; c is variable for c reserve 1 d means 4 byte

section .text; a
	global main
	extern printf; printf is other language function thats why we are importing that langauges function so extern printf is used


main:
	mov eax,dword[a];  dword means value in a if only a is used a it will give the address
	mov ebx, dword[b]
	sub eax,ebx
	mov dword[c],eax
	

	push dword[c]
	push dword[b]
	push dword[a]
	push msg
	call printf
	add esp, 16; 16 is used for 4 pushes 1 push is 4 byte thus 4 pushes = 16 
	ret; return

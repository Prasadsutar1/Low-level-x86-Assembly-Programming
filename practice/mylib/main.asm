%macro printer 1
	push eax
	push %1
	call printf
	add esp,8
%endmacro

%macro caller 1
	push dword[size]
	push array
	call %1
	add esp,8

%endmacro

section .data
	array dd 1,2,3,4,5,6
	size dd 6
	msg1 db "addition of elements are %d",10,0
	msg2 db "max of them is %d",10,0	
	msg3 db "min is %d",10,0

section .text
	global main
	extern printf, mymax, mysum, mymin, myfact

main:
	caller mysum
	printer msg1

	caller mymax	
	printer msg2

	caller mymin
	printer msg3
		
	ret
	
	


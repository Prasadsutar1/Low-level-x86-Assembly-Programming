section .data
	msg db "Reverse number is %d",10,0
	
section .text
	global main
	extern compute,printf

main:
	mov eax,147
	push eax
	call compute
	add esp,4
	
	push eax
	push msg
	call printf
	add esp,8
	
	ret

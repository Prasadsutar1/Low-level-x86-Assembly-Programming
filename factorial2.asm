section .text
	global main
	extern myfact
	
main:
	push ebp
	mov ebp,esp
	
	mov esi,4
	push esi
	call myfact
	add esp,4

	mov esp,ebp	
	pop ebp
	ret

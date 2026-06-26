section .data
	Array dd 10,20,30,40,50,5
	size dd 5
	msg db "Addition is %d",10,0
	msg1 db "Max is %d",10,0
	msg2 db "Min is %d",10,0	

section .text
	global main
	extern printf,mysum,max,min
main:
	push ebp
	mov ebp,esp
	
	push dword[size]
	push Array
	call mysum
	add esp,8
	push eax
	push msg
	call printf
	add esp,8
	
	push dword[size]
	push Array
	call max
	add esp,8
	
	push eax
	push msg1
	call printf
	add esp,8
	

	push dword[size]
	push Array
	call min
	add esp,8
	
	push eax
	push msg2
	call printf
	add esp,8

	mov esp,ebp
	pop ebp
	ret


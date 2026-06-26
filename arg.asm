section .data
	msg db "Number of arguments are %d",10,0
	error db "number of arguments  are less than 3",10,0
	msg1 db "value of argument is %d",10,0

section .bss 
	first resb 1
	second resd 1
	third resd 1

section .text
	global main
	extern puts,printf,atoi

main:
	push ebp
	mov ebp,esp
	mov edx,dword[ebp+12] ; edx = *argv
	mov ecx,dword[edx+12]
	mov ebx,dword[ebp+8]; argc

;	cmp ebx,3
;	jz lp
;	pusha
;	push error
;	call puts
;	add esp,4
;	popa

	pusha
	push ebx
	push msg
	call printf
	add esp,8
	popa 
	
	push ecx
	call puts
	add esp,4

	mov esp,ebp
	pop ebp
	ret

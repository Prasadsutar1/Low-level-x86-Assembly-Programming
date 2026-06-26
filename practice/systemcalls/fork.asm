section .data
	msg db "printing it twice",10,0
	len equ $-msg-2
section .text
	global main

main:
	mov eax,2
	int 0x80
	
	mov esi,len
	
	mov eax,4
	mov ebx,1
	mov ecx,msg
	mov edx,esi

	int 0x80
	
	ret

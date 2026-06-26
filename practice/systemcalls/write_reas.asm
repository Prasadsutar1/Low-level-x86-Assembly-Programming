section .data
	msg db "enter something",10,0

section .bss
	buffer resb 10

section .text
	global main
	

main:
	mov eax,4
	mov ebx,1
	mov ecx,msg
	mov edx,15
	int 0x80
	
	
	mov eax,3
	mov ebx,0
	mov ecx,buffer
	mov edx,10
	int 0x80
	
	mov eax,4
	mov ebx,1
	mov ecx,buffer
	mov edx,10
	int 0x80

	ret

section .data
	string db "low level assembly programming",10,0
	len equ $-string
section .text
	global main
	

main:
	mov eax,4
	mov ebx,1
	mov ecx,string
	mov edx,len
	int 0x80

	ret
	

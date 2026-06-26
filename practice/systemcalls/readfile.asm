section .data
	file db "text.txt",0

section .bss
	buffer resb 100
section .text
	global main
	
main:
	mov eax,5
	mov ebx,file
	mov ecx,0
	mov edx,0
	int 0x80

	mov edi,eax
	
	mov eax,3
	mov ebx,edi
	mov ecx,buffer
	mov edx,100
	int 0x80
	
	mov edx,eax
	
	mov eax,4
	mov ebx,1
	mov ecx,buffer
	int 0x80

	mov eax,6
	mov ebx,edi
	int 0x80
	
	mov eax,1
	mov ebx,0
	int 0x80
	
	ret
	

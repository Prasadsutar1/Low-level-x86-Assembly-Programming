section .data
	msg db "max is %d",10,0


section .bss
	first resd 1
	second resd 1
	third resd 1

section .text
	global main
	extern printf,puts,atoi
	
main:
	push ebp
	mov ebp,esp
	mov edx,dword[ebp+12]
	mov ecx,dword[edx+4];
	mov esi,dword[edx+8];
	
	
	mov dword[first],ecx
	mov dword[second],esi
		
	push ecx
	call atoi
	add esp,4
	
	mov dword[first],eax
	
		
	push esi
	call atoi
	add esp,4
	
	mov dword[second],eax
	
	mov ecx,dword[first]
	cmp ecx,eax
	jge max
	jmp endl	
max:
	mov eax,ecx
	
endl:	push eax
	push msg
	call printf
	add esp,8

	mov esp,ebp
	pop ebp
	
	ret

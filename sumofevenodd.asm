section .data
	array dd 10, 11, 12, 13 ,14, 15,16,17,18,19,-1
	msg db "sum of even are %d and odd are %d",10,0

section .bss
	two resd 1
	
	
section .text
	global main
	extern printf

main:
	mov dword[two],2
	mov ebx,array
	xor esi,esi
	xor edi,edi
	
lp : 	mov eax,dword[ebx]
	cmp eax,-1
	jz endp
	xor edx,edx
	div dword[two]
	cmp edx,0
	jnz odd
	add edi,dword[ebx]
	jmp even
	
odd:
	add esi,dword[ebx]
	
even: 	add ebx,4
	jmp lp

endp :
	push esi
	push edi
	push msg
	call printf
	add esp,12
	ret

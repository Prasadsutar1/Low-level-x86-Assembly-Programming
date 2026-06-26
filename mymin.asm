section .text
	global min
min:
	push ebp
	mov ebp,esp
	xor eax,eax
	xor ecx,ecx
	mov esi,dword[ebp+8]
	mov eax,dword[esi]
	add esi,4

lp2: 	cmp eax,dword[esi]
	jge next
	
next2:	inc ecx
	cmp ecx,dword[ebp+12]
	jz endp
	add esi,4
	jmp lp2
	
next:
	mov eax,dword[esi]
	jmp next2

endp:
	add esp,esp
	pop ebp
	ret

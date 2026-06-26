section .text
	global mysum

mysum: 	push ebp
	mov ebp,esp
	xor eax,eax
	xor ecx,ecx
	mov esi,dword[ebp+8]

lp:	add eax,dword[esi]
	inc ecx
	cmp ecx,dword[ebp+12]
	jz endp
	add esi,4
	jmp lp

endp:		 
	mov esp,ebp
	pop ebp
	ret


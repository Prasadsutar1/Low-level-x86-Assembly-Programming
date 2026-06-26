section .text
	global mysum
	
mysum:
	push ebp
	mov ebp,esp
	
	mov esi, [ebp+8]
	xor eax,eax
	mov ecx, [ebp+12]
lp:
	cmp ecx, 0
	jz endp
	add eax,[esi]
	add esi,4
	dec ecx
	jmp lp

endp:
	mov esp,ebp
	pop ebp
	ret

section .text
	global mymin

mymin:
	push ebp
	mov ebp, esp
	
	mov esi,[ebp+8]
	mov ecx,[ebp+12]	
	mov eax,[esi]

lp:
	dec ecx
	jz endp
	add esi,4
	cmp eax,[esi]
	jg moves
	jmp lp

moves:
	mov eax,[esi]
	jmp lp
	
endp:	mov esp,ebp
	pop ebp
	ret

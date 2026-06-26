section .data
	msg db "%d ",0
section .text
	global main
	extern puts
main:
	push ebp
	mov ebp,esp

	mov esi,[ebp+12]
	mov eax,[ebp+8]
	dec eax
	mov ecx,eax
	mov ebx,4
	mul ebx
	add esi,eax
lp:
	push esi
	push ecx
	push dword[esi]
	call puts
	add esp,4
	pop ecx
	pop esi
	sub esi,4
	loop lp
	
	mov esp,ebp
	pop ebp
	ret

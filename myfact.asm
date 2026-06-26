
section .text
	global myfact

myfact:
	push ebp
	mov ebp,esp

	mov eax,[ebp+8]
	mov esi,eax
	
lp:
	dec esi
	mul esi
	cmp esi,1
	jnz lp
	mov esp,ebp
	pop ebp
	ret

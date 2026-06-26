section .data
	Array dd 10,20,30,40,50,5
	size dd 5
	msg db "Addition is %d",10,0
	msg1 db "Max is %d",10,0
	msg2 db "Min is %d",10,0	
section .text
	global main, myfun
	extern printf
main:
	push ebp
	mov ebp,esp
	push dword[size]
	push Array
	call myfun
	add esp,8
	push eax
	push msg
	call printf
	add esp,8
	
	push dword[size]
	push Array
	call max
	add esp,8
	
	push eax
	push msg1
	call printf
	add esp,8
	

	push dword[size]
	push Array
	call min
	add esp,8
	
	push eax
	push msg2
	call printf
	add esp,8

	mov esp,ebp
	pop ebp
	ret

myfun: 	push ebp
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

max:
	push ebp
	mov ebp,esp
	xor eax,eax
	xor ecx,ecx
	mov esi,dword[ebp+8]
	mov eax,dword[esi]
	add esi,4

lp2: 	cmp eax,dword[esi]
	jle next
	
next2:	inc ecx
	cmp ecx,dword[ebp+12]
	jz endp
	add esi,4
	jmp lp2
	
next:
	mov eax,dword[esi]
	jmp next2

min:
	push ebp
	mov ebp,esp
	xor eax,eax
	xor ecx,ecx
	mov esi,dword[ebp+8]
	mov eax,dword[esi]
	add esi,4

lp3: 	cmp eax,dword[esi]
	jge next	

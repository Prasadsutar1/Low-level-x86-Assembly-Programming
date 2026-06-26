section .data
	msg db "no of arguments are not 5",10,0
	msg1 db "%d ",0
section .bss
	arr resd 100
	n resd 1
	temp resd 1
section .text
	global main
	extern printf,atoi
main:
	push ebp
	mov ebp,esp

	mov eax, [ebp+8]
	cmp eax,6
	jne lessarg
	jmp endp

lessarg:
	push msg
	call printf
	add esp,4
	jmp endpp	

endp:
	mov edi,arr
	mov esi,[ebp+12]
	add esi,4 ; skip argv[0]
	mov ecx,5

lp:
	push ecx	
	push dword[esi]
	call atoi
	add esp,4
	
	mov dword[edi],eax
	
	add edi,4
	add esi,4
	pop ecx
	loop lp

	mov ecx,5
	mov edi,arr
lp2:
	push ecx	
	push dword[edi]
	push msg1
	call printf
	add esp,8
	add edi,4
	pop ecx
	loop lp2		
	;; now we have taken elements from command line into the array	
;; sorting logic
;; for(i = 0; i < n-1; i++)
;;	for(j = 0; j < n - i - 1; i++)
;;		if(a[j] > a[j+1]) swap

	mov ecx,0 ;; i = ecx and j = esi
bubble:
	cmp ecx,4
	je endpp	
	mov esi,0
		
innerloop:
	mov eax,4
	sub eax,ecx
	cmp esi,eax
	jz gotob
	mov edi,arr
	mov eax, esi
	mov ebx,4
	mul ebx
	add edi,eax
	mov eax, [edi]
	mov ebx, [edi+4]
	cmp eax,ebx
	jg swap
	inc esi
	jmp innerloop

swap:
	mov [edi],ebx
	mov [edi+4],eax
	inc esi
	jmp innerloop
		
gotob:
	inc ecx
	jmp bubble
endpp:	
	mov ecx,5
	mov edi,arr
lp3:
	push ecx	
	push dword[edi]
	push msg1
	call printf
	add esp,8
	add edi,4
	pop ecx
	loop lp3		
	mov esp,ebp
	pop ebp
	ret

;; thought i added two arrays and then stored into array 3 but now to print it we use %d which needs four bytes so we made eax = 0 
;; then added 1 byte into al so whole eax became the same as al now i can print it in loop 


section .data
	array1 db 1,2,3,4,5
	array2 db 1,2,3,4,5
	msg db "%d ",0
section .bss
	array3 resb 5

section .text
	global main
	extern printf

main:
	mov edi,array1
	mov esi,array2
	mov edx,array3
	mov ecx,5

lp:	xor eax,eax
	mov al,byte[edi]
	add al,byte[esi]

	mov byte[edx],al ;; added one byte 
	
	inc edi
	inc esi
	inc edx

	loop lp
	mov edx,array3
	mov ecx,5
display:
	xor eax,eax
	add al,byte[edx]
	push ecx
	push edx
	push eax
	push msg
	call printf
	add esp,8
	
	pop edx
	inc edx
	pop ecx
	loop display
	ret
	


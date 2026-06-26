section .data
	char1 db 'Low Level Assembly'
	len equ $
	newline db 10

section .bss
	char2 resb 1
	char3 resb 1
	
section .text
	global main
	extern sleep
	extern system
main:
	mov esi,char1
	mov edi,char2

get:	mov al,byte[esi]
	cmp al,32
	jz pri
	cmp al,97
	jge small
	add al,32
	jmp pri

small:  sub al,32

pri:	mov byte[edi],al
	mov eax,4
	mov ebx,1
	mov ecx,edi
	int 0x80
	inc esi
	inc edi
	cmp esi,len
	jnz get

end:	
	mov eax,4
	mov ebx,1
	mov ecx,newline
	mov edx,1
	int 0x80
;;	mov eax,1
;;	push eax
;;	call sleep
;;	add esp,4

	mov esi,char2
	mov edi,char1
	jmp get
	ret

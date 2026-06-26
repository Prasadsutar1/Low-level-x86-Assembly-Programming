section .data
	char1 db 'Low Level Assembly'
	len equ $
	newline db 10

section .bss
	char2 resb 1
	
section .text
	global main

main:
	mov esi,char1

get:	mov al,byte[esi]
	cmp al,32
	jz pri
	cmp al,97
	jge small
	add al,32
	jmp pri

small:  sub al,32

pri:	mov byte[char2],al
	mov eax,4
	mov ebx,1
	mov ecx,char2
	int 0x80
	inc esi
	cmp esi,len
	jnz get

end:	
	mov eax,4
	mov ebx,1
	mov ecx,newline
	mov edx,1
	int 0x80
	ret

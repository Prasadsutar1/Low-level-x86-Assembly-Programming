section .data
	string db "yash sonawane",0
	curr equ $-2
	len equ $-string-1
	msg db "%c",0

section .bss
	string2 resb len

section .text
	global main
	extern printf

main:
	mov esi,curr 		;; pointing end of string
	mov edi,string2 	;; start of storing string
	mov ecx,len 		;; length of the whole string
	
lp :	std 			;; making esi --
	lodsb 			;; loading esi into al
	cld 			;; making edi ++
	stosb 			;; storing al into edi
	loop lp 		;; if ecx = 0 stop else run loop
	
	mov eax,4		;; making write system call
	mov ebx,1		
	mov ecx,string2
	mov edx,len
	int 0x80
	ret

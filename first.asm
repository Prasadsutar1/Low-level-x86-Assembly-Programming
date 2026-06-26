;; int a = 10;
;;; int b = 20;
;;; int c;
;;; main()
;;	{
;;; c = a + b;
;; printf("%d",c)
;; }
;; it takes two numbers and adds the two numbers and stores value in c variable

section .data
	a dd 10
	b dd 10
	msg db "addition valus is %d\n",0

section .bss
	c resd 1

section .text
	global main
	extern printf

main:
	mov eax,dword[a]
	mov ebx,dword[b]
	add eax, ebx
	mov dword[c],eax


	push dword[c]
	push msg
	call printf
	add esp,8
	ret	

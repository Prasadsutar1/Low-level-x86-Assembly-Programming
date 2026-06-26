section .data
	a dq 10.5
	b dq 15.5
	msg db "answer is %f\n",10,0
section .bss
	c resq 1
section .text
	global main
	extern printf

main:
	fld qword[a]
	fld qword[b]
	fadd st0,st1
	fstp qword[c]
	
	push dword[c+4]
	push dword[c]
	push msg
	call printf
	add esp,12

	ret
	

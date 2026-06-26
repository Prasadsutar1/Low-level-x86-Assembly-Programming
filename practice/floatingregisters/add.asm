section .data
	first dq 20.0
	second dq 31.32
	msg db "%f is sum",10,0
section .bss
	sum resq 1

section .text
	global main
	
	extern printf
main:
	fld qword [first]
	fld qword [second]
	fadd st1
	fstp qword[sum]

	push dword[sum+4]
	push dword[sum]
	push msg
	call printf
	add esp,12
	ret

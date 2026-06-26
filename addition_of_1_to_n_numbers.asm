section .data
	msg db "%d",0
	msg1 db "enter a number",0
	msg2 db "addition of 1 to %d is %d",10,0
	
section .bss
	n resd 1
	sum resd 1
	
section .text
	global main
	extern printf,scanf
main: 
	push msg1
	call printf
	add esp,4
	
	push n
	push msg
	call scanf
	add esp,8
	
	xor ecx,ecx
	mov eax,dword[n]
	
lp:	add ecx, eax
	dec eax
	cmp eax,0
	jnz lp
	mov dword[sum],ecx

	push dword[sum]
	push dword[n]
	push msg2
	call printf
	add esp,12
	ret

	
	
	
	
	
	

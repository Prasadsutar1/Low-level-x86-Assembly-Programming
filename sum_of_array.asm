section .data
	Array dd 10,30,34,23,57
	msg db "addition is %d",10,0
section .bss
	sum resd 1
	
section .text
	global main
	extern printf

main:
	mov dword[sum],0
	xor ecx,ecx
	mov ebx,Array
	mov edx,1
loop:
	mov eax,dword[ebx]
	add ebx,4
	add dword[sum],eax
	inc edx
	cmp edx,4
	jmp loop

endp:
	mov eax , dword[sum]

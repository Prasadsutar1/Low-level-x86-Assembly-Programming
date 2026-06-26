		section .data
			a dd 10
			b dd 10
			msg db "multiplication valus of %d and %d is %d",10,0

		section .bss
			c resd 1

		section .text
			global main
			extern printf

		main:
			mov eax,dword[a]
			mov ebx,dword[b]
			mov edx,23
			mul ebx
			ret	

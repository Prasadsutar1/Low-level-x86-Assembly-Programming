section .text
	global main
	
main:
	mov eax,1
	mov ecx,5
	
lp:	mul ecx
	dec ecx
	jnz lp
	ret


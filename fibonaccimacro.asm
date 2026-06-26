%macro fibonacci 1
	mov ecx,%1
	mov ebx,1
	mov eax,0
	
%%lp:
	pusha
	push eax
	push msg
	call printf
	add esp,8
	popa

	mov edi,ebx
	add ebx,eax
	mov eax,edi
	loop %%lp

%endmacro

section .data
	msg db "%d ",0
	newline db 10,0

section .text
	global main
	extern printf
main:
	fibonacci 5
	pusha 
	push newline
	call printf
	add esp,4
	popa

	fibonacci 7
	
        pusha
        mov eax,4
        mov ebx,1
        mov ecx,newline
        mov edx,1
        int 0x80
        popa

	fibonacci 2
	pusha
        mov eax,4
        mov ebx,1
        mov ecx,newline
        mov edx,1
        int 0x80
        popa

	fibonacci 1
pusha
        mov eax,4
        mov ebx,1
        mov ecx,newline
        mov edx,1
        int 0x80
        popa

	fibonacci 10
	ret

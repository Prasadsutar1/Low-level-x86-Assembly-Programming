
 %macro Addition 2
	mov eax, %1
	mov ebx, %2
	add eax,ebx
%endmacro

section .data
	ten dd 10
	twenty dd 20
section .text
	global main

main:
	mov eax,10
	mov edx,40
	Addition eax,edx
	mov ecx,100
	mov edi,410
	Addition ecx,edi
	Addition 210,320
	Addition eax,340
	Addition dword[ten],dword[twenty]
	ret

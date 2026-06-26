section .data
	database db "25112048 PRASAD LAXMAN SUTAR M MCA",10
		db "25112040 RIYA ANIL JADHAV M MCA",10
		db "25111042 YASH SDFSD GADE M MSC",10
		db "25112049 AMOL SANTOSH PANTANGRAO M MCA",10,0
	
	len equ $-database

section .text
	global main
	
main:
	mov ecx,len
	mov edi,database
	mov al,' ' ;; this is inside because becoz of write system we put 4 in eax so al changes thats we to add space in al again we do this
lp:
	repnz scasb ;; repeat until first letter of first name
	
	mov esi,edi ;; store the address of first letter in the esi
	repnz scasb ;; repeat until of the first name
	mov edx,edi ;; store the end address in edx
	sub edx,esi ;; end address - first address = length we are  storing in edx
	
	repnz scasb
	repnz scasb
	repnz scasb ;;  by doing this we are skipping three spaces
	
	inc edi
	inc edi ;; going to last letter as we have to only compare wheather it is MCA or MCS that is A or S
	
	cmp byte[edi],'A'
	jnz next
	
	push ecx ;; pushing and poping eax and ecx so that some things should not change after write system call
	push eax
	
	mov eax,4 ;; write system call
	mov ebx,1 ;;  by adding 1 we are sayin gstdout
	mov ecx,esi ;; storing address of first name start letter in ecx and length is already in edx so nothing to do more
	int 0x80 ;; calling systemcall
	
	pop eax
	pop ecx

next:	inc edi
	cmp byte[edi],10 ;; comparing if its 10 if yes then inc edi and then start again if no then it will be 0 so go to end
	jnz end
	inc edi
	jmp lp
end:
	ret

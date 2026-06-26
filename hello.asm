section .data
	filename db  "dummmy.txt",0
section .bss
	buff resb 100
	
section .text
	global _start
	
_start:
	mov eax,5
	mov ebx,filename
	mov ecx,0
	int 80h
	
	mov esi,eax
	mov ebx
	mov ecx,buff
	mov edx,100
	int 80h
	
	mov edx,eax
	
		
	
;;	mov eax,3 
;;	mov ebx,0
;;;	mov ecx,n
;	mov edx,10
;	int 80h
;	
;	mov edx,eax
;;	
;	mov eax,4
	mov ebx,1
;;	mov ecx,n
;	int 80h
;
;	mov eax,1
;	xor ebx,ebx
;	int 80h 
	ret	

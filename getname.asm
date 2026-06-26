section .data
    Sstring db "35,prasad laxman sutar,0,MCA",10
    db "25,Navnath laxman sutar,1,MCA",10
    db "25,yashraj laxman sutar,0,MCA",10
    db "35,Amol laxman sutar,0,MCA",0
    len equ $-Sstring
    newl db 10

section .bss
    printstring resb len
    temp resd 1

section .text
    global main

main:
    ;; edi is pointer going straight for now
    mov edi,Sstring
   
gos: mov al,","
    repne scasb
    mov esi,edi

    mov al," "
    repne scasb
    mov edx,edi

    sub edx,esi;;storing the length of name
    mov al,","
    repne scasb
    ;; storing the current pointer in temp because edi is using somewhere else
    mov [temp],edi

    cmp byte[edi],'0'
    jnz again
    add esi,edx  ;;edx is storing the length for now
    dec esi
    push ecx
    mov edi,printstring ;; edi is pointing at starting of printstring
    mov ecx,edx ;; storing the length in ecx

lp:	xor eax,eax
	std
	lodsb
	cld
	stosb
	loop lp	;; this lp is used to store reverse in printstring

    mov eax,4
    mov ebx,1
    mov ecx,printstring
    int 0x80


    mov eax,4 ;; for nextline
    mov ebx,1
    mov ecx,newl
    mov edx,1
    int 0x80
    pop ecx

again:    
    mov edi,dword[temp]
    mov al,10
    repne scasb

    cmp byte[edi],0
    jz endp
    jmp gos

endp: 
    ret

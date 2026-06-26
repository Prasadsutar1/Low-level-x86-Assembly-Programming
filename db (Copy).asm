section .data
      database  db "2511101,Ramesh p Kale,M,msc,2025",10
                db "2511102,Prasad Laxman Sutar,M,mca,2025",10
                db "2511103,amol patangrao,M,mca,2025",10
                db "2511104,yashraj gade,M,msc,2025",10
                db "2511105,pallavi sutar,F,msc,2025",10,0
    len equ $-database
    cmpc db "msc",0
    newl db 10

section .bss
    fname resd 1

section .text
    global main
    extern puts

main:
    mov edi,database ;; pointer which is traversing
    mov ecx,len
pagain:

    mov al,"," ;; for checking
    repne scasb


    mov dword[fname],edi ;; storing names first address into esi
    mov edx,edi
    mov al," "
    repne scasb
    push edi
    sub edi,edx
    mov edx,edi
    pop edi

    mov al,"," ;; going till msc
    repne scasb
    repne scasb
    mov esi,cmpc
    push ecx
    mov ecx,3
    repe cmpsb
    jnz next
    mov eax,4
    mov ebx,1
    mov ecx,dword[fname]
    int 0x80


    mov eax,4
    mov ebx,1
    mov ecx,newl
    mov edx,1
    int 80h
    jmp next

next:
    pop ecx
    mov al,10
    repne scasb
    cmp byte[edi],0 ;; byte is used
    jnz pagain
    ret

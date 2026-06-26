section .data
        array dd 10,11,12,13,14,15,16,17,18,21
        msg db "add of numberes div by 3 is %d",10,0

section .bss
        three resd 1

section .text
        global main
        extern printf

main:
        mov dword[three],3
        mov ebx,array
        xor esi,esi
        xor ecx,ecx

lp:
        mov eax,dword[ebx]
        cmp ecx,10
        jz endp
        xor edx,edx
        div dword[three]
        add ecx,1
        cmp edx,0
        jnz yes
        add ebx,4
        jmp lp

yes:
        add esi,dword[ebx]
        add ebx,4
        jmp lp

endp:
        push esi
        push msg
        call printf
        add esp,8
        ret


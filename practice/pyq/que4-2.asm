section .data
        msg db "no of arguments are not 5",10,0
        msg1 db "%d ",0
section .bss
        arr resd 100
        n resd 1
        temp resd 1
section .text
        global main
        extern printf,atoi
main:
        push ebp
        mov ebp,esp

        mov eax, [ebp+8]
        cmp eax,6
        jne lessarg
        jmp endp

lessarg:
        push msg
        call printf
        add esp,4
        jmp endpp

endp:
        mov edi,arr
        mov esi,[ebp+12]
        add esi,4 ; skip argv[0]
        mov ecx,5

lp:
        push ecx
        push dword[esi]
        call atoi
        add esp,4

        mov dword[edi],eax

        add edi,4
        add esi,4
        pop ecx
        loop lp

        mov ecx,5
        mov edi,arr
lp2:
        push ecx
        push dword[edi]
        push msg1
        call printf
        add esp,8
        add edi,4
        pop ecx
        loop lp2

endpp:  mov esp,ebp
        pop ebp
        ret


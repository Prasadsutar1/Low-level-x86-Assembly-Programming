section .data
    string db "this is the first string",10
           db "this is the next line",10
           db "and then this is the next of the next line",0
    len equ $-string

    msg db "count is %d",10,0

section .text
    global main
    extern printf

main:
    mov edi, string
    mov ecx, len
    xor esi, esi        ; count = 0

scan:
    mov al, ' '
    repne scasb         ; find space

    jne done            ; if not found → exit

    inc esi             ; found one space
    jmp scan
done:
    inc esi             ; last word = spaces + 1
			;  now two spaces are left because of newline therefore how many newlines are there that many spacevs 

    mov edi, string
    mov ecx, len
    

scan2: 
	mov al, 10
	repne scasb
	jne endp
	inc esi
	jmp scan2	
	
endp:    push esi
    push msg
    call printf
    add esp, 8
    ret

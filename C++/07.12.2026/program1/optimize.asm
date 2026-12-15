
default rel

global main
extern printf
extern scanf

section .data
    prompt_n    db "Dati n=", 0
    prompt_m    db "Dati m=", 0
    input_fmt   db "%d", 0
    output_fmt  db "i=%d", 10, 0
    result_fmt  db "K=%d", 10, 0

section .bss
    n   resd 1
    m   resd 1

section .text

main:
    push rbp
    mov rbp, rsp
    push r12
    push r13
    push r14
    push r15

    ; Read n
    lea rdi, [prompt_n]
    xor eax, eax
    call printf

    lea rdi, [input_fmt]
    lea rsi, [n]
    xor eax, eax
    call scanf

    ; Read m
    lea rdi, [prompt_m]
    xor eax, eax
    call printf

    lea rdi, [input_fmt]
    lea rsi, [m]
    xor eax, eax
    call scanf

    mov r12d, [n]       ; n
    mov r13d, [m]       ; m
    xor r14d, r14d      ; i = 0
    xor r15d, r15d      ; K = 0

.loop:
    cmp r14d, r12d
    jg .done

    ; Calculate digit sum
    mov eax, r14d
    xor r10d, r10d

.digit_loop:
    xor edx, edx
    mov ecx, 10
    div ecx

    add r10d, edx

    test eax, eax
    jnz .digit_loop

    ; Check whether digit sum == m
    cmp r10d, r13d
    jne .next

    ; Print solution
    lea rdi, [output_fmt]
    mov esi, r14d
    xor eax, eax
    call printf

    inc r15d

.next:
    inc r14d
    jmp .loop

.done:
    lea rdi, [result_fmt]
    mov esi, r15d
    xor eax, eax
    call printf

    xor eax, eax

    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

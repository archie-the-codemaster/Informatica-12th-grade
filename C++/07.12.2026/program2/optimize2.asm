
default rel

global main
extern printf
extern scanf

section .data
    prompt_n    db "Dati n=", 0
    prompt_p    db "P[%d]=", 0
    prompt_xy   db "Dati coordonatele x, y ale punctelor", 10, 0
    input_int   db "%d", 0
    input_xy    db "%lf %lf", 0
    output_fmt  db "Solutia: PA=(%g, %g)", 10, "         PB=(%g, %g)", 10, 0

section .bss
    n       resd 1
    P       resq 62       ; 31 points * 2 doubles
    dmax    resq 1
    PA      resq 2
    PB      resq 2

section .text

main:
    push rbp
    mov rbp, rsp
    push r12
    push r13
    push r14
    sub rsp, 8

    ; Read n
    lea rdi, [prompt_n]
    xor eax, eax
    call printf

    lea rdi, [input_int]
    lea rsi, [n]
    xor eax, eax
    call scanf

    mov r14d, [n]

    ; Print coordinate instructions
    lea rdi, [prompt_xy]
    xor eax, eax
    call printf

    ; Read points
    mov r12d, 1

.read_loop:
    cmp r12d, r14d
    jg .read_done

    lea rdi, [prompt_p]
    mov esi, r12d
    xor eax, eax
    call printf

    ; Calculate address of P[j]
    mov eax, r12d
    shl rax, 4
    lea rsi, [P + rax]

    lea rdi, [input_xy]
    xor eax, eax
    call scanf

    inc r12d
    jmp .read_loop

.read_done:
    mov qword [dmax], 0

    ; Outer loop: j = 1 .. n-1
    mov r12d, 1

.outer_loop:
    cmp r12d, r14d
    jge .finished

    ; Inner loop: m = j+1 .. n
    lea r13d, [r12d + 1]

.inner_loop:
    cmp r13d, r14d
    jg .next_outer

    ; Address of P[j]
    mov eax, r12d
    shl rax, 4
    lea rdx, [P + rax]

    ; Address of P[m]
    mov ecx, r13d
    shl rcx, 4
    lea rcx, [P + rcx]

    ; Calculate (xj - xm)^2
    movsd xmm0, [rdx]
    subsd xmm0, [rcx]
    mulsd xmm0, xmm0

    ; Calculate (yj - ym)^2
    movsd xmm2, [rdx + 8]
    subsd xmm2, [rcx + 8]
    mulsd xmm2, xmm2

    ; Squared distance
    addsd xmm0, xmm2

    ; Compare against current maximum
    ucomisd xmm0, [dmax]
    jbe .skip_update

    ; Update maximum
    movsd [dmax], xmm0

    ; PA = P[j]
    movsd xmm1, [rdx]
    movsd [PA], xmm1

    movsd xmm1, [rdx + 8]
    movsd [PA + 8], xmm1

    ; PB = P[m]
    movsd xmm1, [rcx]
    movsd [PB], xmm1

    movsd xmm1, [rcx + 8]
    movsd [PB + 8], xmm1

.skip_update:
    inc r13d
    jmp .inner_loop

.next_outer:
    inc r12d
    jmp .outer_loop

.finished:
    ; Print PA and PB
    lea rdi, [output_fmt]

    movsd xmm0, [PA]
    movsd xmm1, [PA + 8]
    movsd xmm2, [PB]
    movsd xmm3, [PB + 8]

    mov eax, 4
    call printf

    xor eax, eax

    add rsp, 8
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

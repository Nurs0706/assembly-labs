; =====================================================================
;  Задание 5. Стек, вызовы функций, взаимодействие с C++
;  ФИО: ____________________   Группа: ______   Вариант: __
; =====================================================================
%include "abi.inc"

extern hash_v                   ; функция варианта (t5_var.asm)
extern on_tamper                ; функция на C++ (main.cpp)

section .text
global fact_rec, apply_sum, check_integrity

; uint64_t fact_rec(uint64_t n)  - рекурсивный факториал (ПРИМЕР, уже написана)
fact_rec:
    push    rbp                 ; пролог: сохраняем RBP вызывающей функции
    mov     rbp, rsp            ; RBP - база кадра стека
    push    rbx                 ; RBX - callee-saved, сохраняем
    sub     rsp, 8 + SHADOW     ; выравнивание на 16 + теневая область

    mov     rbx, ARG1           ; n переживёт вызов в RBX
    mov     eax, 1
    cmp     rbx, 1
    jbe     .done               ; n <= 1 -> 1
    lea     ARG1, [rbx - 1]
    call    fact_rec            ; rax = (n-1)!
    imul    rax, rbx            ; rax = n * (n-1)!
.done:
    mov     rbx, [rbp - 8]      ; восстанавливаем RBX
    mov     rsp, rbp            ; эпилог
    pop     rbp
    ret

; int64_t apply_sum(const int32_t* a, size_t n, int64_t (*f)(int32_t))
;   сумма f(a[i]) по всем i; f - функция на C++
apply_sum:
    push rbx
    push r12
    push r13
    push r14
    push r15

    mov rbx, ARG1
    mov r12, ARG2
    mov r13, ARG3
    xor r14, r14
    xor r15, r15

.loop:
    cmp r15, r12
    jae .done

    mov ARG1d, dword [rbx + r15*4]
    call r13
    add r14, rax

    inc r15
    jmp .loop

.done:
    mov rax, r14

    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

check_integrity:
    push r12
    mov r12d, ARG3d

    call hash_v
    cmp eax, r12d
    jne tamper_handler

    mov eax, 1 
    pop r12
    ret

tamper_handler:
    mov ARG1d, eax
    mov ARG2d, r12d
    call on_tamper
    xor eax, eax
    pop r12
    ret

; =====================================================================
;  Задание 3. Флаги, ветвления, циклы
;  ФИО: ____________________   Группа: ______   Вариант: __
; =====================================================================
%include "abi.inc"

section .text
global my_abs, max3, gcd, checked_add

; int64_t my_abs(int64_t x)  - модуль числа (ПРИМЕР, уже написана)
my_abs:
    mov     rax, ARG1
    test    rax, rax            ; SF = знак x
    jns     .done               ; x >= 0 - ничего не делаем
    neg     rax                 ; x < 0  - меняем знак
.done:
    ret

; int64_t max3(int64_t a, int64_t b, int64_t c)  - без условных переходов (CMOVcc)
max3:
    mov rax, ARG1
    cmp rax, ARG2
    cmovl rax, ARG2
    cmp rax, ARG3
    cmovl rax, ARG3
    ret

; uint64_t gcd(uint64_t a, uint64_t b)  - НОД, алгоритм Евклида с DIV
gcd:
    mov rax, ARG1
    mov rcx, ARG2

.loop:
    test rcx, rcx
    jz .done
    
    xor rdx, rdx
    div rcx

    mov rax, rcx
    mov rcx, rdx

    jmp .loop

.done:
    ret

; int checked_add(int64_t a, int64_t b, int64_t* out)
;   1 - сумма записана в *out; 0 - знаковое переполнение, *out не трогать
checked_add:
    mov rax, ARG1
    add rax, ARG2
    jo .overflow
    mov [ARG3], rax
    mov eax, 1
    ret

.overflow:
    xor eax, eax
    ret

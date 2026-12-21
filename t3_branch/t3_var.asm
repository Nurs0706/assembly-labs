; =====================================================================
;  Задание 3. Индивидуальная функция  uint64_t t3_var(uint64_t n)
;  ФИО: ____________________   Группа: ______   Вариант: __
;  Условие своего варианта возьмите из таблицы в методических указаниях.
; =====================================================================
%include "abi.inc"

section .text
global t3_var

t3_var:
    mov rax, 1
    mov rcx, ARG1

.loop:
    test rcx, rcx
    jz .done
    mul rcx
    test rdx, rdx 
    jnz .overflow
    dec rcx
    jmp .loop
.overflow:
    xor eax, eax
    ret

.done:
   ret

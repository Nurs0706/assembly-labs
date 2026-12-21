; =====================================================================
;  Задание 5. Хеш-функция варианта  uint32_t hash_v(const uint8_t* p, size_t n)
;  ФИО: ____________________   Группа: ______   Вариант: __
;  Алгоритм своего варианта возьмите из таблицы в методических указаниях.
; =====================================================================
%include "abi.inc"

section .text
global hash_v

hash_v:
    mov r10, ARG1
    mov r11, ARG2
    mov eax, 5381

.loop:
    test r11, r11
    jz .done 
    movzx edx, byte [r10]
    imul eax, eax, 33
    add eax, edx
    inc r10 
    dec r11
    jmp .loop

.done:
    ret

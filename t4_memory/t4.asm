; =====================================================================
;  Задание 4. Память, массивы, строки
;  ФИО: ____________________   Группа: ______   Вариант: __
; =====================================================================
%include "abi.inc"

section .rodata
hex_digits  db  "0123456789abcdef"

section .text
global arr_sum, my_strlen, xor_buf, to_hex

; int64_t arr_sum(const int32_t* a, size_t n)  (ПРИМЕР, уже написана)
arr_sum:
    xor     eax, eax            ; сумма
    xor     r10d, r10d          ; i = 0
.loop:
    cmp     r10, ARG2
    jae     .done               ; i >= n
    movsxd  r11, dword [ARG1 + r10*4]   ; a[i] со знаком -> 64 бита
    add     rax, r11
    inc     r10
    jmp     .loop
.done:
    ret

; size_t my_strlen(const char* s)
my_strlen:
    mov r10, ARG1
    mov rax, ARG1
.loop:
    cmp byte [rax], 0 
    je .done
    inc rax 
    jmp .loop
.done:
    sub rax, r10
    ret

; void xor_buf(uint8_t* buf, size_t n, uint8_t key)  - buf[i] ^= key
xor_buf:
    test ARG2, ARG2
    jz .done 
    mov r10, ARG1
    mov r11, ARG2
    mov al, ARG3b
.loop:
    xor byte [r10], al
    inc r10
    dec r11
    jnz .loop
.done:
    ret

; voild to_hex(const uint8_t* scr, size_t n, char* dst)
to_hex:
    mov r10, ARG1
    mov r11, ARG2
    mov r8, ARG3
    lea r9, [rel hex_digits]

.loop:
    test r11, r11
    jz .done 

    movzx eax, byte [r10]

    mov ecx, eax
    shr ecx, 4 
    mov dl, [r9 + rcx]
    mov [r8], dl

    and eax, 0x0F
    mov cl, [r9 + rax]
    mov [r8 + 1], cl
   
    inc r10
    add r8, 2
    dec r11
    jmp .loop

.done:
    mov byte [r8], 0
    ret

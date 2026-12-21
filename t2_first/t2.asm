; =====================================================================
;  Задание 2. Первые функции на ассемблере
;  ФИО: ____________________   Группа: ______   Вариант: __
; =====================================================================
%include "abi.inc"

section .text
global sum3, mul10, low32, sext32, poly

; =====================================================================
;  Задание 2. Первые функции на ассемблере
;  ФИО: ____________________   Группа: ______   Вариант: __
; =====================================================================
%include "abi.inc"

section .text
global sum3, mul10, low32, sext32, poly

; int64_t sum3(int64_t a, int64_t b, int64_t c)  ->  a + b + c
; ПРИМЕР: функция уже написана, разберите её построчно.
sum3:
    mov     rax, ARG1           ; rax = a
    add     rax, ARG2           ; rax += b
    add     rax, ARG3           ; rax += c
    ret                         ; результат - в RAX

; int64_t mul10(int64_t x)  ->  10*x, не используя MUL/IMUL
mul10:
lea rax, [ARG1 + ARG1*4]
add rax, rax
ret

; uint64_t low32(uint64_t x)  ->  младшие 32 бита x (старшие - нули)
low32:
mov eax, ARG1d
ret

; int64_t sext32(int32_t x)  ->  x, расширенное со знаком до 64 бит
sext32:
movsxd rax, ARG1d
ret
; int64_t poly(int64_t x)  ->  A*x*x + B*x + C
; Впишите коэффициенты своего варианта (таблица в методических указаниях)
POLY_A equ 3
POLY_B equ -5
POLY_C equ 7
poly:
mov rax, ARG1
imul rax, POLY_A
add rax, POLY_B
imul rax, ARG1
add rax, POLY_C
ret

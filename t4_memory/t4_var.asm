; =====================================================================
;  Задание 4. Индивидуальная функция
;  ФИО: ____________________   Группа: ______   Вариант: __
;  Здесь заготовки для всех вариантов. Выполняйте ТОЛЬКО блок своего
;  варианта (номер варианта задаётся в CMakeLists.txt: set(VARIANT ...)),
;  остальные блоки можно удалить.
; =====================================================================
%include "abi.inc"

section .text

%if VARIANT == 1
; size_t count_byte(const uint8_t* p, size_t n, uint8_t b)
global count_byte
count_byte:
    xor eax, eax
    test ARG2, ARG2
    jz .done 

    mov r10, ARG1
    mov r11, ARG2
    mov dl, ARG3b

.loop:
    cmp byte [r10], dl
    jne .skip
    inc rax

.skip:
    inc r10
    dec r11
    jnz .loop

.done:
    ret

%elif VARIANT == 2
; size_t argmax_i32(const int32_t* a, size_t n)
global argmax_i32
argmax_i32:
    ; TODO
    xor     eax, eax
    ret

%elif VARIANT == 3
; void reverse_i32(int32_t* a, size_t n)
global reverse_i32
reverse_i32:
    ; TODO
    xor     eax, eax
    ret

%elif VARIANT == 4
; void to_upper(char* s)
global to_upper
to_upper:
    ; TODO
    xor     eax, eax
    ret

%elif VARIANT == 5
; size_t count_words(const char* s)
global count_words
count_words:
    ; TODO
    xor     eax, eax
    ret

%elif VARIANT == 6
; int my_memcmp(const uint8_t* a, const uint8_t* b, size_t n)
global my_memcmp
my_memcmp:
    ; TODO
    xor     eax, eax
    ret

%elif VARIANT == 7
; void caesar(char* s, uint8_t k)
global caesar
caesar:
    ; TODO
    xor     eax, eax
    ret

%elif VARIANT == 8
; size_t count_digits_str(const char* s)
global count_digits_str
count_digits_str:
    ; TODO
    xor     eax, eax
    ret

%elif VARIANT == 9
; size_t replace_byte(uint8_t* p, size_t n, uint8_t from, uint8_t to)
global replace_byte
replace_byte:
    ; TODO
    xor     eax, eax
    ret

%elif VARIANT == 10
; int is_palindrome(const char* s)
global is_palindrome
is_palindrome:
    ; TODO
    xor     eax, eax
    ret

%endif

; this program reads characters from standard input until
; the end of the line and calculates the sum of all
; encountered digits. after reading the line, the program
; should print as many asterisks as the resulting sum

global _start

section .data
star        db      "*"
star_len    equ     $-star

new_line    db      10
nl_len      equ     $-new_line

section .bss
char        resb    1
char_len    equ     $-char

section .text
_start:
    xor     esi, esi        ; stores the total sum

mainlp:
    mov     eax, 3          ; read call
    mov     ebx, 0          ; standart input
    mov     ecx, char
    mov     edx, char_len
    int     80h

    cmp     eax, 1          ; we check the input
    jne     print_stars     ;  result for errors

    mov     al, [char]

	cmp     al, 10          ; new line check
    je      print_stars

	cmp     al, 48          ; the ascii code of the
    jl      mainlp          ;  character must be
    cmp     al, 57          ;  between 48[0] and
    jg      mainlp          ;  57[9]

    sub     al, 48          ; if you subtract 48 from the ascii
    add     esi, eax        ;  code of a digit character from
                            ;  0 to 9 you get the numeric value
                            ;  of that digit
	jmp     mainlp

print_stars:
	cmp     esi, 0          ; the number of entered characters
	je      qmainlp         ;  must be greater than 0

    mov     ebx, 1          ; standart output
    mov     ecx, star
    mov     edx, star_len
lp: mov     eax, 4          ; write call
    int     80h
    dec     esi
    jnz     lp

    mov     ecx, new_line   ; we add a new line
    mov     edx, nl_len     ;  at the end
    mov     eax, 4          ; write call
    int     80h

qmainlp:
    mov     eax, 1          ; _exit call
    mov     ebx, 0          ; success code
    int     80h

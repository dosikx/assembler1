section .data
    byte_value     db 0x2A
    word_value     dw 0x1234
    dword_value    dd 0x12345678
    qword_value    dq 0x1122334455667788

    first_number   dq 125
    second_number  dw 8
    signed_number  dq -37

    MULTIPLIER equ 3

section .bss
    stored_byte    resq 1
    stored_word    resq 1
    stored_dword   resq 1
    stored_qword   resq 1
    stored_first   resq 1
    stored_second  resq 1

    addition_result       resq 1
    subtraction_result    resq 1
    multiplication_result resq 1
    division_quotient     resq 1
    division_remainder    resq 1
    signed_result         resq 1

section .text
global main

main:

    ; Store different data types

    movzx rax, byte [byte_value]
    mov [stored_byte], rax

    movzx rax, word [word_value]
    mov [stored_word], rax

    mov eax, [dword_value]
    mov [stored_dword], rax

    mov rax, [qword_value]
    mov [stored_qword], rax

    mov rax, [first_number]
    mov [stored_first], rax

    movzx rax, word [second_number]
    mov [stored_second], rax

    ; Task 1 - addition

    mov rax, [first_number]
    add rax, [stored_second]
    mov [addition_result], rax

    ; Task 2 - subtraction

    mov rax, [first_number]
    sub rax, [stored_second]
    mov [subtraction_result], rax

    ; Task 3 - multiplication

    mov rax, [first_number]
    imul rax, [stored_second]
    mov [multiplication_result], rax

    ; Task 4 - division

    mov rax, [first_number]
    xor rdx, rdx
    div qword [stored_second]

    mov [division_quotient], rax
    mov [division_remainder], rdx

    ; Task 5 - signed arithmetic

    mov rax, [signed_number]
    add rax, [stored_second]
    mov [signed_result], rax

    xor eax, eax
    ret
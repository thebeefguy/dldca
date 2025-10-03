section .data
    shifted_disk db "Shifted disk "
    from_str db " from "
    to_str db " to "
    a_rod db 'A'
    b_rod db 'B'
    c_rod db 'C'
    newline db 10
    shifted_len equ 13
    from_len equ 6
    to_len equ 4
    buffer db 100 dup(0) ; Output buffer for result string

section .bss
    input_buf resb 20  ; Reserve 20 bytes for input
    num resq 1         ; 64-bit integer

section .text
    global printNum
    global hanoi
    global _start 
    global printFromAndTo

printNum:
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; Start of your code ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Write code to print an arbitary number stored in rax
    mov r11, 99;

.loop:
    mov rcx, 10;
    xor  rdx, rdx;
    div rcx;

    add dl, '0';
    mov [buffer+r11], dl;

    sub r11, 1;

    cmp rax, 0;
    jne .loop;

.print:
    mov rdi, 1;
    lea rsi, [buffer+r11+1];
    mov rdx, 99;
    sub rdx, r11;
    mov rax, 1;
    syscall;
    ret
    

printShifted:
    mov rdi, 1
    mov rsi, shifted_disk
    mov rdx, shifted_len
    mov rax, 1
    syscall
    ret
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;  End of your code  ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

printFromAndTo:
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; Start of your code ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Write code to print " from " *rax " to " *rdi
    mov r9, rax;
    mov r10, rdi;

    mov rdi, 1;
    mov rsi, from_str;
    mov rdx, 6;
    mov rax, 1;
    syscall;

    mov rdi, 1;
    mov rsi, r9;
    mov rdx, 1;
    mov rax, 1;
    syscall;

    mov rdi, 1;
    mov rsi, to_str;
    mov rdx, 4;
    mov rax, 1;
    syscall

    mov rdi, 1;
    mov rsi, r10;
    mov rdx, 1;
    mov rax, 1;
    syscall

    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    mov rax, 1
    syscall
    ret

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;  End of your code  ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
hanoi:
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; Start of your code ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; C code for function
;;;; void hanoi(int n, char from, char to, char aux) {
;;;;     if (n == 1) {
;;;;         printf("Shifted disk 1 from %c to %c\n", from, to);
;;;;         return;
;;;;     }
;;;;     hanoi(n - 1, from, aux, to);
;;;;     printf("Shifted disk %d from %c to %c\n", n, from, to);
;;;;     hanoi(n - 1, aux, to, from);
;;;; }

    push r12
    push r13
    push r14
    push r15

    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov r15, rcx
    
    cmp r12, 1;
    jne .recurse

    call printShifted
    mov rax, r12       
    call printNum      

    mov rax, r13
    mov rdi, r14 
    call printFromAndTo;

    pop r15
    pop r14
    pop r13
    pop r12

    ret


.recurse:

    mov rdi, r12
    sub rdi, 1;
    mov rsi, r13
    mov rcx, r14 
    mov rdx, r15 
    call hanoi

    call printShifted
    mov rax, r12       
    call printNum      

    mov rsi, r15
    mov rax, r13
    mov rdi, r14 
    call printFromAndTo;

    mov rdi, r12
    sub rdi, 1;
    mov rsi, r15
    mov rdx, r14
    mov rcx, r13
    call hanoi

    pop r15
    pop r14
    pop r13
    pop r12

    ret

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;  End of your code  ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

_start:
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; Start of your code ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Write code to take in number as input, then call hanoi(num, 'A','B','C')
    mov rdi, 0
    mov rsi, input_buf
    mov rdx, 20
    mov rax, 0
    syscall

        ; The below code simply converts input string to a number, don't worry about it
    mov rsi, input_buf  ; rsi points to buffer
    xor rax, rax        ; accumulator = 0

.convert1:
    movzx rcx, byte [rsi] ; load byte
    cmp rcx, 10           ; check for newline
    je .done1
    sub rcx, '0'          ; convert ASCII to digit
    imul rax, rax, 10
    add rax, rcx
    inc rsi
    jmp .convert1

.done1:
    mov rdi, rax    
    mov rsi, a_rod    
    mov rdx, b_rod    ; 
    mov rcx, c_rod    ;
    call hanoi
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;  End of your code  ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
    mov     rax, 60         ; syscall: exit
    xor     rdi, rdi        ; status 0
    syscall

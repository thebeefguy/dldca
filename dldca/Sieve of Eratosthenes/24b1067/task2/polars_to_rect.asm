section .data

complex1:
    complex1_name db 'a'
    complex1_pad  db 7 dup(0)  
    complex1_real dq 1.0
    complex1_img  dq 2.5

complex2:
    complex2_name db 'b'
    complex2_pad  db 7 dup(0)  
    complex2_real dq 3.5
    complex2_img  dq 4.0

polar_complx:
    polar_complx_name db 'c'
    polar_complx_pad db 7 dup(0)
    polar_complx_mag dq 10.0
    polar_complx_ang dq 0.0001

fmt db "%s => %f %f", 10, 0     ;
label_polar2rect db "Testing polars to rectangular",0
label_exp db "Testing exp",0
label_sin db "Testing sin",0
label_cos db "Testing cos",0

;;;;;;;;;;;;;
six dq 6.0
two dq 2.0
one dq 1.0
temp dq 0.0
temp_padding dq 0.0
temp2 dq 120.0
temp3 dq 5040.0
temp4 dq 24.0
temp5 dq 720.0
;;;; Fill other constants needed 
;;;;;;;;;;;;;

temp_cmplx:
    temp_name db 'r'
    temp_pad  db 7 dup(0)
    temp_real dq 0.0
    temp_img  dq 0.0

section .text
    default rel
    extern print_cmplx,print_float
    global main

main:
    push rbp
    
    ; --- Test: Polar to Rectangular ---
    lea rdi, [polar_complx]         ; pointer to input polar struct
    lea rsi, [temp_cmplx]     ; pointer to output rect struct
    
    call polars_to_rect

    lea rdi, [label_polar2rect]
    lea rsi, [temp_cmplx]
    call print_cmplx          ; should show converted rectangular form

    ; --- Test: exp ---
    movups xmm0, [two]
    mov rdi, 0x6

    call exp

    movups [temp],xmm0 
    lea rdi, [label_exp]
    lea rsi , [temp]
    call print_float

    ; --- Test: sin ---
    movups xmm0, [two]

    call sin

    movups [temp],xmm0 
    lea rdi, [label_sin]
    lea rsi , [temp]
    call print_float

    ; --- Test: cos ---
    movups xmm0, [two]
    call cos

    movups [temp],xmm0 
    lea rdi, [label_cos]
    lea rsi , [temp]
    call print_float

    mov     rax, 60         ; syscall: exit
    xor     rdi, rdi        ; status 0
    syscall

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; FILL FUNCTIONS BELOW ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; -----------------------------------
polars_to_rect:
    push rbp
    push rdi
    movq xmm3, qword [rdi+16]
    movq xmm0, xmm3
    call sin
    movq xmm5, qword [rdi+8]
    mulsd xmm5, xmm0
    movq qword [rsi+16], xmm5
    
    movq xmm3, qword [rdi+16]
    movq xmm0, xmm3
    call cos
    movq xmm5, qword [rdi+8]
    mulsd xmm5, xmm0
    movq qword [rsi+8], xmm5
    pop rdi
    pop rbp
    ret 
;-------------------------------------------------
exp:
    push rbp
    push rbx
    movsd xmm1, [one]
    mov rbx, rdi
.ex:
    cmp rbx, 0
    jg .exp_loop
    movsd xmm0, xmm1
    pop rbx
    pop rbp
    ret
.exp_loop:
    sub rbx, 1
    mulsd xmm1, xmm0
    jmp .ex
;-------------------------------------------------
sin:
    push rbp
    push rdi
    movsd xmm5, xmm0
    movsd xmm4, xmm0
    mov rdi, 3
    call exp
    divsd xmm0, [six]
    subsd xmm5, xmm0

    movsd xmm0, xmm4
    mov rdi, 5
    call exp
    divsd xmm0, [temp2]
    addsd xmm5, xmm0
    
    movsd xmm0, xmm4
    mov rdi, 7
    call exp
    divsd xmm0, [temp3]
    subsd xmm5, xmm0
    
    movsd xmm0, xmm5
    pop rdi
    pop rbp
    ret
 
cos:
    push rbp
    push rdi
    movsd xmm5, [one]
    movsd xmm4, xmm0
    mov rdi, 2
    call exp
    divsd xmm0, [two]
    subsd xmm5, xmm0

    movsd xmm0, xmm4
    mov rdi, 4
    call exp
    divsd xmm0, [temp4]
    addsd xmm5, xmm0
    
    movsd xmm0, xmm4
    mov rdi, 6
    call exp
    divsd xmm0, [temp5]
    subsd xmm5, xmm0
    
    movsd xmm0, xmm5
    pop rdi
    pop rbp
    ret
;-------------------------------------------------
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; CODE ENDS HERE ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

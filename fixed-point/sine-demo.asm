; sine-demo.asm
; Demonstration of Program 14.0, Sine-Cosine Subroutine
; LGP-30 Subroutine Manual, 10-5-1960, Page 18
; We'll input the argument with an .atedeposit
; and read the result with .atqexamine

    .equ sincos_addr 0t2000 ; load address of fixed-point sine-cosine program
    .equ sin 0              ; relative addr of entry point for sin function
    .equ cos 4              ; relative addr of entry point for cos function
    .equ ret 49             ; relative address of return instr
    
.locn 500                   ; above the program input routine which takes 263 words
start:
    b input_arg
    r sincos_addr+ret       ; plant the return address
    u sincos_addr+sin       ; entry point for sin
    h result
    z 0                     ; stop so that we can view the result
    b input_arg
    r sincos_addr+ret       ; plant the return address
    u sincos_addr+cos       ; entry point for cos
    h result
    z 0                     ; stop so that we can view the result
    
.locn 600
input_arg:
    .word 0                 ; input arg IN DEGREES will go here
result:
    .word 0                 ; result will go here

    .locn sincos_addr       ; load address and relocation modifier tt = 20, ss = 0

    .end start

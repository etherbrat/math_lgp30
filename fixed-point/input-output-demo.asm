; Demonstration of Input Subroutine 11.2
; LGP-30 Subroutine Manual 10-5-1960, Page 13
; and Output Subroutine 12.0a
; LGP-30 Subroutine Manual 10-5-1960, Page 14
; This subroutine will load at 0t0500
; The input data must load at 0t0600

    .equ input_addr 0t2000      ; load address of input subroutine (3 sectors)
    .equ input_ret 8            ; relative address of return instr
    .equ output_addr 0t2300     ; load address of output subroutine (2 sectors)
    .equ output_ret 12          ; relative address of return instr
    
    .locn 0t0500                ; above the program input routine which takes 263 words
start:
    r input_addr+input_ret      ; plant the return address
    u input_addr                ; entry point input
    b input_arg                 ; bring the single word that was just loaded
    r output_addr+output_ret    ; plant the return address
    u output_addr               ; entry point for output
    .word shl(3,2)              ; code 3 in the sector field indicates q=10
    z 0                         ; done
    
    .locn 0t0600
input_arg:
    .word 0                     ; input must be deposited here

    .locn input_addr            ; input subroutine loads here
    .locn output_addr           ; output subroutine loads here

    .end start

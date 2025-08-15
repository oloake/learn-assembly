.globl _start
.section .text

_start:
    # Base
    movq $2, %rbx
    
    # Exponent
    movq $3, %rcx

    # Store acc
    movq $1, %rax

mainloop:
    # Add zero for init
    addq $0, %rcx

    # If we exponent is now zero it is done
    jz complete

    # If not, multiply with base
    mulq %rbx

    # Decrease counter
    decq %rcx
    
    # Jump back
    jmp mainloop

complete:
    # Move accumulated value so it can be returned
    movq %rax, %rdi
    
    # call exit syscall
    movq $60, %rax
    syscall


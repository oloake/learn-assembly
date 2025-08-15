.globl _start
.section .text
_start:
    # base
    movq $2, %rbx
    
    # exponent
    movq $4, %rcx

    # store acc
    movq $1, %rax

    # If exp is zero then done
    cmpq $0, %rcx
    je complete

mainloop:
    # Multiply rax with base
    mulq %rbx
    
    # Decrement rcx counter, if not zero go back to mainloop
    loopq mainloop

complete:
    movq %rax, %rdi

    movq $60, %rax
    syscall

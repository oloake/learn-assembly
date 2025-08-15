.globl _start

.section .data

numberofnumbers:
    .quad 7

mynumbers:
    .quad 5, 20, 33, 80, 52, 10, 1

.section .text
_start:
    # Move count into counter
    movq numberofnumbers, %rcx

    # put address of first number
    movq $mynumbers, %rbx

    # rdi holds the current highest
    movq $0, %rdi

    # Check we are done if there are no numbers
    cmp $0, %rcx
    je endloop

myloop:
    # Get next value
    movq (%rbx), %rax
    # Check if it is not bigger
    cmp %rdi, %rax
    jbe loopcontrol

    # If it is bigger, store the value
    movq %rax, %rdi

loopcontrol:
    # Point to the next value by adding 8 bytes (size of quadword)
    addq $8, %rbx
    # Decrement %rcx and do until it is 0
    loopq myloop

endloop:
    movq $60, %rax
    syscall
    

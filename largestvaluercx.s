.globl _start

.section .data

numberofnumbers:
    .quad 7

mynumbers:
    .quad 5, 20, 33, 80, 52, 10, 1

.section .text
_start:

    movq numberofnumbers, %rcx
    # %rdi holds the highest
    movq $0, %rdi

    # No numbers then stop
    cmp $0, %rcx
    je endloop

myloop:

    # Get next number indexed by %rcx and put in accumulator
    # The subtraction from my numbers is done at assembly time.
    # This us because %rcx goes from 1 to 7, not 0 to 6. Remember mynumbers is the address.
    movq mynumbers-8(, %rcx, 8), %rax
    
    # If not bigger go to end of loop
    cmp %rdi, %rax
    jbe loopcontrol

    # Otherwise, store value 
    movq %rax, %rdi

loopcontrol:
    
    # Decrement %rcx until it is 0. 
    loopq myloop

endloop:
    # We are done
    movq $60, %rax
    syscall

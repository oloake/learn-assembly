.globl _start

.section .data

numberofnumbers:
    .quad 7

mynumbers:
    .quad 5, 20, 33, 80, 52, 10, 1

.section .text
_start:
    # Set the numbers in counter
    movq numberofnumbers, %rcx
    # Index of the first element is 0
    movq $0, %rbx
    # rdi holds the highest
    movq $0, %rdi

    # If no numbers stop
    cmp $0, %rcx
    je endloop

myloop:
    # Get the next number. Index is in rbx, 8 is quad size
    movq mynumbers(, %rbx, 8), %rax
    # If not bigger, go to end of loop
    cmp %rdi, %rax
    jbe loopcontrol
    # Otherwhise set rdi
    movq %rax, %rdi

loopcontrol:
    # Increase index
    incq %rbx
    # Decrement rcx until 0
    loopq myloop

endloop:
    movq $60, %rax
    syscall
    

    

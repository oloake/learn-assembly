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
    # rdi holds the highest
    movq $0, %rdi

    # If no numbers stop
    cmp $0, %rcx
    je endloop

myloop:
   
    # Get the next number. Index is in rcx, 8 is quad size
    # The "-8" subtraction is done at assembly - not by the CPU.
    # rcx is 1-7, not 0-6.
    movq mynumbers-8(, %rcx, 8), %rax
    # If not bigger, go to end of loop
    cmp %rdi, %rax
    jbe loopcontrol
    # Otherwhise set rdi
    movq %rax, %rdi

loopcontrol:
    # Decrement rcx until 0
    loopq myloop

endloop:
    movq $60, %rax
    syscall
    

 

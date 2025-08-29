.globl _start
.section .text
_start:
    # Initialize the registers
    
    # Point to first record
    leaq people, %rbx

    # Record count
    movq numpeople, %rcx

    # Tallest value found will be in %rdi
    movq $0, %rdi

    # Precondition check
    # If no records then done
    cmpq $0, %rcx
    je finish

    # Main loop
mainloop:
    # %rbx points to the whole struct.
    # Grab height field ans store in %rax
    movq HEIGHT_OFFSET(%rbx), %rax

    # If less or equal to tallest yet, go to next one
    cmp %rdi, %rax
    jbe endloop

    # Otherwise, copy value
    movq %rax, %rdi

endloop:
    # Move %rbx to point to next record.
    addq $PERSON_RECORD_SIZE, %rbx
    
    # Decrement %rcx and do it again
    loopq mainloop

finish:
    movq $60, %rax
    syscall

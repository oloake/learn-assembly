.globl _start
.section .text
_start:
    # Initialize registers
    
    # Pointer to first record
    leaq people, %rbx

    # Total record count
    movq numpeople, %rcx

    # Brown hair count
    movq $0, %rdi

    # Precondition check

    # If no records we are done
    cmpq $0, %rcx
    je finish

    # Main loop
mainloop:
    # Check if hair is brown. 2 = brown.
    cmpq $2, HAIR_OFFSET(%rbx)
    # No? - go to next
    jne endloop
    # Yes? - Increment count
    incq %rdi

endloop:
    addq $PERSON_RECORD_SIZE, %rbx
    loopq mainloop

finish:
    movq $60, %rax
    syscall

.globl _start

.section .data
mytext:
    .ascii "This is a string of characters.\0"

.section .text
_start:
    # Init
    # Move pointer to string into %rbx
    movq $mytext, %rbx

    # Count starts at 0
    movq $0, %rdi

mainloop:
    # Get next byte
    movb (%rbx), %al
    
    # If we have hit the end we are done
    cmpb $0, %al
    je finish

    # Go to next byte if it is not a-z (lower case)
    cmpb $'a', %al
    jb loopcontrol

    cmpb $'z', %al
    ja loopcontrol

    # Lower case!
    incq %rdi

loopcontrol:
    # Next byte
    incq %rbx

    # Repeat
    jmp mainloop

finish:
    movq $60, %rax
    syscall
  

    .globl sumOfPowers
sumOfPowers:
    # access the stack 
    push %rbp
    mov %rsp, %rbp 

    # let %rcx be our pointer (int i = 1) and %rax be the value we return (sum)
    mov $1, %rcx
    mov $0, %rax

start:
    # see if i has exceeded n 
    cmp %rdi, %rcx
    # finish the program and return sum
    jg end

    # make a copy of i
    mov %rcx, %rdx
    # multiple i by itself for i^2
    imul %rcx, %rdx
    # add the result of i^2 to the sum
    add %rdx, %rax

    # increment i (i++)
    inc %rcx
    # jump back to the start for new i
    jmp start

end: 
    # return value 
    pop %rbp
    ret
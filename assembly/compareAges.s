	.globl compareAges 

compareAges:
	# access the stack 
	push %rbp
	mov %rsp, %rbp

	# copy the value of the age at 4 bytes from input 1 (based on main customer layout)
	mov 4(%rdi), %rcx

	# copy the value of the age at 4 bytes from input 2
	mov 4(%rsi), %rdx

	# compare the two ages 
	cmp %rdx, %rcx

	# they are not equal jump to not equal
	# use jne because it either is or isnt
	jne fail 

	# they are then assign 1 for the return value 
	mov $1, %rax

	# jump to end of program 
	jmp end

fail:
	# they are not equal assign 0 to return value 
	mov $0, %rax

end:
	# return value 
	pop %rbp
	ret 


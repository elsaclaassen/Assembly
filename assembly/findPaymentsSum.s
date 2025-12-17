	.globl findPaymentsSum

findPaymentsSum:
	# access the stack 
	push %rbp
	mov %rsp, %rbp

	# create a value to keep track of payments (sum)
	mov $0, %rax

	# from main we know there are 5 payments possible so hoild each payment at each index position
	mov 8(%rdi, 0, 4), %rdx
	#add it to the sum
	add %rdx, %rax

	mov 8(%rdi, 1, 4), %rdx
	add %rdx, %rax

	mov 8(%rdi, 2, 4), %rdx
	add %rdx, %rax

	mov 8(%rdi, 3, 4), %rdx
	add %rdx, %rax

	mov 8(%rdi, 4, 4), %rdx
	add %rdx, %rax
	
	# return value
	pop %rbp
	ret






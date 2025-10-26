#Date: October 24th 2025

.global main
.text
main:	
	mov 8(%rsi), %rdi # move argv[0] to rdi. Just the first character. 8 because need to skip argv[0] because it has name of file
	call atoi
	mov %rax, %r8 #gets the input, number, and puts it into r8
	mov $0, %r9 #int i = 0
top_outer_loop:
	cmp %r8, %r9
	jge end_outer_loop # jump if i < n
	mov $0, %r10 # int j = 0
top_inner_loop:
	cmp %r9, %r10
	jg end_inner_loop # jump if j <= i
	mov $1, %rdi # writing to stdin
	mov $star, %rsi # string
	mov $1, %rdx # string is one character
	mov $1, %rax # write syscall is 1
	syscall
	inc %r10
	jmp top_inner_loop
end_inner_loop:
	mov $newline, %rsi # argument that changed from last syscall
	mov $1, %rax # this also changed
	syscall
	inc %r9
	jmp top_outer_loop
end_outer_loop:
	mov $finito, %rsi
	mov $7, %rdx #finito is 6 characters
	syscall
	mov $0, %rax #return 0
	ret

.data
star: .ascii "*"

newline: .ascii "\n"

finito: .ascii "Finito\n"






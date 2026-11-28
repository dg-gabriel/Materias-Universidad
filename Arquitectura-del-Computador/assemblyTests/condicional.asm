.data

spc: .asciiz "\n"
msgi: .asciiz "Se cumplio el if\n"
msge: .asciiz "Se cumplio el else\n"

.text

main:
	li $t0, 5		#x
	li $t1, 2		#y
	addi $t0, $t0,1 	#x += 1
	
	sub $t3,$t0,$t1		#z = x-y
	
	li $v0, 1		#printf(" ",x)
	move $a0, $t0
	syscall
	
	li $v0, 4		#printf("\n")
	la $a0,spc
	syscall
	
	li $v0, 1		#printf(" ",y)
	move $a0, $t3
	syscall
	
	li $v0, 4		#printf("\n")
	la $a0,spc
	syscall
	
	slt $t3, $t1,$t0	#if(x > y)
	beq $t3,$zero,else
	
	li $v0, 4		#printf("Se cumplio if")
	la $a0,msgi
	syscall
	
	move $t2,$t0
	j fin_if
	
	else:			#else
		li $v0, 4	#printf("se cumplio el else")
		la $a0,msge
		syscall
		move $t2,$t1
	
	fin_if:
		li $v0, 10 	#return 0
		syscall
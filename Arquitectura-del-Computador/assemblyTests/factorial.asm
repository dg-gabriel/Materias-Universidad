.data


.text
main:
	li $a0,5
	jal fact

	move $t0,$v0
	
	li $v0,1
	move $a0,$t0
	syscall
	
	li $v0,10
	syscall


fact:
	li $t1,1
	
	beq $a0,$t1,skip
	addi $sp,$sp,-8
	sw $a0,4($sp)
	sw $ra,0($sp)
	
	add $a0,$a0,-1
	jal fact
	
	lw $a0,4($sp)
	lw $ra,0($sp)
	addi $sp,$sp,8
	
	mul $v0,$a0,$v0
	
	jr $ra
	skip:
	li $v0,1
	jr $ra
	
	
	
	
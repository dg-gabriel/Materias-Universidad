.data

msg: .asciiz "Ingrese dos nros a sumar\n"

.text
.globl main

main:	
	li $v0,4
	la $a0,msg
	syscall
	
	li $v0,5
	syscall
	move $a0,$v0
	
	li $v0,5
	syscall
	move $a1,$v0
	
	jal suma
	
	move $t0,$v0
	
	li $v0,1
	move $a0,$t0
	syscall
	
	li $v0, 10		
	syscall

suma:

	addi $sp,$sp,-4
	sw $ra,0($sp)
	
	add $v0,$a0,$a1
	
	lw $ra,0($sp)
	addi $sp,$sp,4
	jr $ra

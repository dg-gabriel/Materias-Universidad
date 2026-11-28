.data
msg: .asciiz "Acumulado de x:"

.text

main:
	li $t0,0		# x = 0 
	li $t1,5		# n = 4

while:	
	slt $t2, $t0, $t1	# x < 4 ?
	beq $t2,$zero, fin	
	
	addi $t0,$t0,2		# i++
	
	j while
	
fin:
	
	li $v0,4
	la $a0,msg
	syscall
	
	li $v0,1		#print(i)
	move $a0,$t0
	syscall
	
	li $v0, 10
	syscall

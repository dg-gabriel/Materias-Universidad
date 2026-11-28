.data
msg: .asciiz "Resultado: "

.text

main:
	#a = 14 b = 9
	li $t0, 14
	li $t1, 9
	
	# t3 = 1 if a < b
	slt $t3,$t0,$t1
	beq $t3,$zero, fin_if
	
	li $t2,1
	
	fin_if:
	
	# print("Resultado: ") 
	li $v0, 4 
	la $a0, msg 
	syscall 
	
	# print(c) 
	li $v0, 1 
	move $a0, $t2 
	syscall
		
	#return 
	li $v0, 10
	syscall

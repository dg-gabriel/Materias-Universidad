.data

a: .space 20	#5 enteros * 4 bytes

space: .asciiz " "
msg: .asciiz "Ingrese un nro: "

.text
main:	
	li $t0,0		# i = 0
	la $t3,a		# base de a
	li $t5,5		# limite
	
# FOR 1: LLENAR EL ARREGLO	
leer:
	slt $t1,$t0,$t5		# for i = 0 to 5	
	beq $t1,$zero,imprimir	# if i > 5 jump to imprimir
	
	li $v0,4		# print("ingrese un nro")
	la $a0,msg
	syscall
	
	li $v0,5		# scan(nro)
	syscall
	
	sll $t2,$t0,2		# i * 4
	add $t4,$t3,$t2		# &a[i]

	sw $v0,0($t4)		# a[i] = nro
	
	addi $t0,$t0,1		# i++
	j leer
	
# FOR 2: IMPRIMIR EL ARREGLO
imprimir:
	li $t0,0		# reiniciar
	
loop:
	slt $t1,$t0,$t5		# for i = 0 to 5
	beq $t1,$zero,fin	# if i > 5 jump to fin
	
	sll $t2,$t0,2		# i * 4
	add $t4,$t3,$t2		# &a[i]
	lw $t6,0($t4)		# t6 = a[i]
	
	li $v0,1		# print(t6)
	move $a0,$t6
	syscall
	
	li $v0,4		# print(" ")
	la $a0,space
	syscall
	
	addi $t0,$t0,1		# i++
	j loop
	
fin:
	
	li $v0, 10		# return
	syscall

.data

array: .word 10,20,30,40,50
size: .word 5
msg: .asciiz "El nro mayor del arreglo es: "

.text
main:
	la $s0,array	# cargar la base del arreglo
	lw $t0,size	# cargar el tamaño para usarlo de indice
	li $s1,0	# mayor en nro bajito
	
loop:
	beq $t0,$zero,fin
	
	lw $t1,0($s0)	# cargar nro actual
	
	ble $
	
	li $v0,1	# imprime el espacio
	move $a0,$t1
	syscall
	
	li $v0,4	#imprime el elemento i del arreglo +1
	la $a0,space
	syscall
	
	sw $t1,0($s0)	# guarda el elemento + 1 en la misma posicion
	
	addi $s0,$s0,4	# avanzar el puntero 4 bytes
	
	addi $t0,$t0,-1	# disminuye hasta llegar a cero
	j loop
fin:
			
	li $v0,10
	syscall